import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/room/ui/widgets/call_view.dart';
import 'package:flutter_background/flutter_background.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/core/util/exts.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:permission_handler/permission_handler.dart';

class ControlsWidget extends StatefulWidget {
  const ControlsWidget(
    this.room,
    this.participant, {
    super.key,
    this.onFullScreen,
    this.wide = false,
  });

  //
  final Room room;
  final LocalParticipant participant;
  final VoidCallback? onFullScreen;

  /// Tablets: screen sharing sits in the row instead of under More.
  final bool wide;

  @override
  State<StatefulWidget> createState() => _ControlsWidgetState();
}

class _ControlsWidgetState extends State<ControlsWidget> {
  @override
  void initState() {
    super.initState();
    participant.addListener(_onChange);
  }

  @override
  void dispose() {
    participant.removeListener(_onChange);
    super.dispose();
  }

  LocalParticipant get participant => widget.participant;

  void _onChange() {
    // trigger refresh
    setState(() {});
  }

  bool get isMuted => participant.isMuted;

  void _disableAudio() async {
    await participant.setMicrophoneEnabled(false);
  }

  Future<void> _enableAudio() async {
    await participant.setMicrophoneEnabled(true);
  }

  void _disableVideo() async {
    await participant.setCameraEnabled(
      false,
    );
  }

  void _enableVideo() async {
    if (await Permission.camera.isGranted) {
      await participant.setCameraEnabled(
        true,
      );
    } else {
      await Permission.camera.request();
    }
  }

  void _onFullScreen() {
    widget.onFullScreen?.call();
  }

  void _enableScreenShare() async {
    // Read localized texts before any await.
    final sharingTitle = S.of(context).screenSharingTitle;
    final sharingText = S.of(context).screenSharingText;
    final notSupportedText = S.of(context).screenShareNotSupported;

    if (lkPlatformIsDesktop()) {
      try {
        final source = await showDialog<DesktopCapturerSource>(
          context: context,
          builder: (context) => ScreenSelectDialog(),
        );

        if (source == null) return;

        var track = await LocalVideoTrack.createScreenShareTrack(
          ScreenShareCaptureOptions(sourceId: source.id, maxFrameRate: 15.0),
        );
        await participant.publishVideoTrack(track);
      } catch (e) {
        print('could not publish video: $e');
      }
      return;
    }
    if (lkPlatformIs(PlatformType.android)) {
      // Android specific
      final hasCapturePermission = await Helper.requestCapturePermission();
      if (!hasCapturePermission) return;

      requestBackgroundPermission([bool isRetry = false]) async {
        // Required for android screenshare.
        try {
          var hasPermissions = await FlutterBackground.hasPermissions;

          if (!isRetry) {
            final androidConfig = FlutterBackgroundAndroidConfig(
              notificationTitle: sharingTitle,
              notificationText: sharingText,
              notificationImportance: AndroidNotificationImportance.normal,
              notificationIcon: AndroidResource(name: 'livekit_ic_launcher', defType: 'mipmap'),
            );

            hasPermissions = await FlutterBackground.initialize(androidConfig: androidConfig);
          }
          if (hasPermissions && !FlutterBackground.isBackgroundExecutionEnabled) {
            await FlutterBackground.enableBackgroundExecution();
          }
        } catch (e) {
          if (!isRetry) {
            return await Future<void>.delayed(const Duration(seconds: 1), () => requestBackgroundPermission(true));
          }
          print('could not publish video: $e');
        }
      }

      await requestBackgroundPermission();
    }

    if (lkPlatformIsWebMobile()) {
      await context.showErrorDialog(notSupportedText);
      return;
    }
    await participant.setScreenShareEnabled(true, captureScreenAudio: true);
  }

  void _disableScreenShare() async {
    await participant.setScreenShareEnabled(false);

    if (Platform.isAndroid) {
      try {
        await FlutterBackground.disableBackgroundExecution();
      } catch (error) {
        print('error disabling screen share: $error');
      }
    }
  }

  void _onTapDisconnect() async {
    // Same outcome as before: disconnect only after confirmation.
    await NoteMessage.showCheckDialog(
      context,
      text: S.of(context).endCallConfirm,
      description: S.of(context).endCallConfirmDescription,
      textButton: S.of(context).endCall,
      image: Symbols.call_end_rounded,
      destructive: true,
      onConfirm: () => widget.room.disconnect(),
    );
  }

  /// Requested to speak in this session (display only).
  bool _requestSent = false;

  /// A round call button (`.cbtn`); [off] marks a muted mic or camera.
  Widget _control({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onPressed,
    bool off = false,
    bool end = false,
    bool active = false,
  }) {
    final Color bg = end
        ? CallColors.end
        : off
        ? const Color(0x33E5484D)
        : active
        ? CallColors.avatarBg
        : CallColors.button;
    final Color fg = end
        ? Colors.white
        : off
        ? const Color(0xFFFF8A8D)
        : active
        ? CallColors.accent
        : CallColors.ink;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: Material(
          color: bg,
          shape: end ? const StadiumBorder() : const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: end ? 72 : 56,
              height: 56,
              child: Center(
                child: DsIcon(icon, color: fg, filled: off || active),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Quick messages, full screen and (phones) screen sharing.
  Future<void> _more() async {
    final s = S.of(context);
    final room = context.read<RoomCubit>();
    final canPublish = participant.permissions.canPublish;
    final sharing = participant.isScreenShareEnabled();
    final picked = await showDsSheet<VoidCallback>(
      context: context,
      title: s.lxMore,
      builder: (context) => DsRowGroup(
        children: [
          if (canPublish && !widget.wide)
            DsListRow(
              small: true,
              icon: sharing ? Symbols.stop_screen_share_rounded : Symbols.present_to_all_rounded,
              title: sharing ? s.stopShare : s.shareScreen,
              chevron: false,
              onTap: () => Navigator.pop(context, sharing ? _disableScreenShare : _enableScreenShare),
            ),
          if (widget.onFullScreen != null)
            DsListRow(
              small: true,
              icon: Symbols.fullscreen_rounded,
              title: s.fullscreen,
              chevron: false,
              onTap: () => Navigator.pop(context, _onFullScreen),
            ),
          for (final e in NotesMessages.values)
            DsListRow(
              small: true,
              icon: e.icon,
              title: e.label,
              chevron: false,
              onTap: () => Navigator.pop(context, () => room.sendMessage(e.name)),
            ),
        ],
      ),
    );
    picked?.call();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<RoomCubit, RoomInitial>(
      builder: (context, state) {
        final end = _control(
          icon: Symbols.call_end_rounded,
          tooltip: s.lxLeave,
          onPressed: _onTapDisconnect,
          end: true,
        );
        final more = _control(icon: Symbols.more_horiz_rounded, tooltip: s.lxMore, onPressed: _more);
        final List<Widget> children;

        if (state.isSuspend) {
          children = [end];
        } else if (!participant.permissions.canPublish) {
          // Listen only: ask to speak, more, leave.
          children = [
            _control(
              icon: Symbols.front_hand_rounded,
              tooltip: _requestSent ? s.requestSent : s.requestToSpeak,
              active: _requestSent,
              onPressed: state.loadingPermissions
                  ? null
                  : () {
                      context.read<RoomCubit>().raiseHand();
                      setState(() => _requestSent = true);
                    },
            ),
            more,
            end,
          ];
        } else {
          final mic = participant.isMicrophoneEnabled();
          final cam = participant.isCameraEnabled();
          final sharing = participant.isScreenShareEnabled();
          children = [
            _control(
              icon: mic ? Symbols.mic_rounded : Symbols.mic_off_rounded,
              tooltip: mic ? s.muteMic : s.unmuteMic,
              off: !mic,
              onPressed: mic ? _disableAudio : _enableAudio,
            ),
            _control(
              icon: cam ? Symbols.videocam_rounded : Symbols.videocam_off_rounded,
              tooltip: cam ? s.cameraOff : s.cameraOn,
              off: !cam,
              onPressed: cam ? _disableVideo : _enableVideo,
            ),
            if (widget.wide)
              _control(
                icon: sharing ? Symbols.stop_screen_share_rounded : Symbols.present_to_all_rounded,
                tooltip: sharing ? s.stopShare : s.shareScreen,
                active: sharing,
                onPressed: sharing ? _disableScreenShare : _enableScreenShare,
              ),
            more,
            end,
          ];
        }

        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 14,
          runSpacing: 14,
          children: children,
        );
      },
    );
  }
}

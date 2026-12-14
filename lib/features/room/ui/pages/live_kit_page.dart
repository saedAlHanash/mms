import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:mms/core/api_manager/api_service.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/room/ui/widgets/call_view.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/features/check_in/bloc/check_in_cubit/check_in_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/room/bloc/user_control_cubit/user_control_cubit.dart';

import 'package:mms/generated/l10n.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:mms/features/room/bloc/my_status_cubit/my_status_cubit.dart';
import 'package:mms/features/room/ui/widgets/controls.dart';
import 'package:mms/features/room/ui/widgets/users/dynamic_user.dart';

class LiveKitPage extends StatefulWidget {
  const LiveKitPage({
    super.key,
    required this.isOpen,
    required this.link,
    required this.token,
    this.title = '',
    this.live,
    this.onMinimize,
    this.pane = false,
  });

  final bool isOpen;
  final String link;
  final String token;

  /// The meeting's title and how long it has run, for the call's header.
  final String title;
  final String? live;

  /// Back to the meeting (phones); the call keeps running.
  final VoidCallback? onMinimize;

  /// Tablets: the call fills the live screen's end pane (no header).
  final bool pane;

  @override
  State<LiveKitPage> createState() => _LiveKitPageState();
}

class _LiveKitPageState extends State<LiveKitPage> {
  var controller = TextEditingController(text: AppSharedPreference.getTokenVC);

  // Future<void> getToken() async {
  //   final dId = await getDeviceIdAsync();
  //   final r = await APIService().callApi(
  //     url: 'GetJoinToken',
  //     type: ApiType.post,
  //     hostName: 'coretik-be.coretech-mena.com',
  //     additional: '/api/v1/Index/',
  //     body: {
  //       "identity": "$dId",
  //       "name": "${dId}user",
  //       "videoGrants": {
  //         "canPublish": false,
  //         "canPublishData": true,
  //         "canSubscribe": true,
  //         "room": "s1",
  //         "roomAdmin": false,
  //         "roomCreate": true,
  //         "roomJoin": true,
  //         "roomList": false,
  //       },
  //       "attributes": {
  //         "type": "2",
  //         // "imageUrl": ""
  //       },
  //     },
  //   );
  //   final token = r.jsonBodyPure['token'];
  //   AppSharedPreference.cashTokenVC(token);
  //   controller.text = token;
  //   context.read<MyStatusCubit>().fetchMyStatus(
  //     context.read<RoomCubit>().state.result.localParticipant?.identity ?? '',
  //   );
  // }

  void showFullScreenDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, _, __) {
        return BlocBuilder<RoomCubit, RoomInitial>(
          builder: (context, state) {
            return _Temp(item: state.selectedParticipant!);
          },
        );
      },
    );
  }

  Future<void> _connect(Meeting result) async {
    // Records the remote arrival, like the web (online / hybrid meetings only).
    if (result.mode == MeetingMode.online || result.mode == MeetingMode.hybrid) {
      unawaited(CheckInCubit.joinOnline(result.id));
    }

    loggerObject.w('''
    attendeeOnlineToken: ${result.attendeeOnlineToken}
onlineMeetingUrl: ${result.onlineMeetingUrl}
    ''');
    context.read<RoomCubit>()
      ..setToken(result.attendeeOnlineToken)
      ..setUrl(result.onlineMeetingUrl);

    await context.read<RoomCubit>().connect();
    context.read<MyStatusCubit>().fetchMyStatus(
      context.read<RoomCubit>().state.result.localParticipant?.identity ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingCubit, MeetingInitial>(
      builder: (context, mState) {
        return BlocBuilder<RoomCubit, RoomInitial>(
          builder: (context, state) {
            return BlocListener<MyStatusCubit, MyStatusInitial>(
              listenWhen: (p, c) => c.statuses.done,
              listener: (context, sState) {
                if (sState.result.state.isBlock) {
                  context.read<RoomCubit>().disconnect();
                  return;
                }
                switch ((sState.result.state.canPublish, sState.result.state.canSubscribe)) {
                  //suspended
                  case (false, false):
                    if (state.result.localParticipant?.permissions.isSuspend ?? true) return;
                    context.read<UserControlCubit>().suspend(state.result.localParticipant!.identity);
                    break;
                  //only listen
                  case (false, true):
                    if (state.result.localParticipant?.permissions.isSilence ?? true) return;
                    context.read<UserControlCubit>().revoke(state.result.localParticipant!, PermissionType.speak);
                    break;
                  //only speak
                  case (true, false):
                    break;
                  //normal
                  case (true, true):
                    if (state.result.localParticipant?.permissions.isAll ?? true) return;
                    context.read<UserControlCubit>().grant(state.result.localParticipant!, PermissionType.both);
                    break;
                }
              },
              child: !widget.isOpen ? const SizedBox.shrink() : _call(context, mState.result, state),
            );
          },
        );
      },
    );
  }

  /// The call (N20, TN6): the header (phones), the people in it, the
  /// controls; before joining, a prompt to join.
  Widget _call(BuildContext context, Meeting meeting, RoomInitial state) {
    final s = S.of(context);
    final connected = !state.result.connectionState.isDisconnected;
    final local = state.result.localParticipant;
    final Widget stage = connected
        ? CallStage(columns: widget.pane ? 3 : 2)
        : Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(color: CallColors.tile, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: const DsIcon(Symbols.videocam_rounded, size: 32, color: CallColors.accent),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      s.joinOnlineHint,
                      textAlign: TextAlign.center,
                      style: DsText.sub.copyWith(color: CallColors.muted),
                    ),
                    const SizedBox(height: 20),
                    DsButton(
                      label: s.connect,
                      icon: Symbols.videocam_rounded,
                      loading: state.loading,
                      onPressed: state.loading ? null : () => _connect(meeting),
                    ),
                  ],
                ),
              ),
            ),
          );
    return ColoredBox(
      color: CallColors.bg,
      child: SafeArea(
        top: !widget.pane,
        bottom: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!widget.pane && widget.onMinimize != null)
              CallHeader(title: widget.title, live: widget.live, onMinimize: widget.onMinimize!),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(widget.pane ? 20 : 12, widget.pane ? 20 : 4, widget.pane ? 20 : 12, 12),
                child: stage,
              ),
            ),
            if (local != null && state.result.connectionState.isConnected)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: ControlsWidget(
                  state.result,
                  local,
                  wide: widget.pane,
                  onFullScreen: state.selectedParticipant == null ? null : showFullScreenDialog,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Temp extends StatelessWidget {
  const _Temp({required this.item});

  final Participant item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CallColors.bg,
      body: SafeArea(
        child: SizedBox(
          height: 1.0.sh,
          width: 1.0.sw,
          child: RotatedBox(
            quarterTurns: 1, // تدوير للشاشة (90 درجة)
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: DynamicUser(participant: item),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:flutter/material.dart' hide ConnectionState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:mms/features/room/ui/widgets/users/dynamic_user.dart';
import 'package:mms/generated/l10n.dart';

/// The call's own colours: it is always dark (N20).
abstract final class CallColors {
  static const bg = Color(0xFF0E1116);
  static const tile = Color(0xFF1F262F);
  static const button = Color(0xFF2C343E);
  static const ink = Color(0xFFE6EBF1);
  static const muted = Color(0xFF9AA5B3);
  static const avatarBg = Color(0xFF2C4A4B);
  static const accent = Color(0xFF5ED6CB);
  static const end = Color(0xFFE5484D);
  static const liveBg = Color(0xFF3A2A22);
  static const liveFg = Color(0xFFF59E6B);
}

/// Who is in the call: the chosen (or speaking) person large on top, the
/// others in two columns under it (three on tablets). Tap a tile to put it
/// on top.
class CallStage extends StatelessWidget {
  const CallStage({super.key, this.columns = 2});

  final int columns;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<RoomCubit, RoomInitial>(
      builder: (context, state) {
        if (state.result.localParticipant?.isSuspend == true) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const DsIcon(Symbols.pause_circle_rounded, size: 40, color: CallColors.liveFg),
                  const SizedBox(height: 12),
                  Text(
                    s.connectionSuspendedTitle,
                    textAlign: TextAlign.center,
                    style: DsText.rowTitle.copyWith(color: CallColors.ink),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.yourConnectionHasBeenSuspendedByTheAdminButYou,
                    textAlign: TextAlign.center,
                    style: DsText.sub.copyWith(color: CallColors.muted),
                  ),
                ],
              ),
            ),
          );
        }
        final top = state.selectedParticipant;
        if (top == null) return const SizedBox.shrink();
        final rest = state.participantTracksWithoutSelected;
        final room = columns * 2;
        final shown = rest.length > room ? rest.take(room - 1).toList() : rest;
        final more = rest.length - shown.length;
        final tiles = <Widget>[
          for (final p in shown)
            CallTile(
              participant: p,
              onTap: () => context.read<RoomCubit>().selectParticipant(p.identity),
            ),
          if (more > 0) _MoreTile(count: more),
        ];
        final rows = <Widget>[
          for (var i = 0; i < tiles.length; i += columns)
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < columns; j++) ...[
                    if (j > 0) const SizedBox(width: 8),
                    Expanded(child: i + j < tiles.length ? tiles[i + j] : const SizedBox.shrink()),
                  ],
                ],
              ),
            ),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: math.max(2, rows.length),
              child: CallTile(participant: top, big: true),
            ),
            for (final r in rows) ...[const SizedBox(height: 8), r],
          ],
        );
      },
    );
  }
}

/// A person in the call (`.tile`): their video or initials, the name with a
/// muted mic, and a teal ring while they speak.
class CallTile extends StatefulWidget {
  const CallTile({super.key, required this.participant, this.big = false, this.onTap});

  final Participant participant;
  final bool big;
  final VoidCallback? onTap;

  @override
  State<CallTile> createState() => _CallTileState();
}

class _CallTileState extends State<CallTile> {
  @override
  void initState() {
    super.initState();
    widget.participant.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant CallTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.participant != widget.participant) {
      oldWidget.participant.removeListener(_changed);
      widget.participant.addListener(_changed);
    }
  }

  @override
  void dispose() {
    widget.participant.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.participant;
    final me = p is LocalParticipant;
    final name = me ? S.of(context).lxYou : p.displayName;
    final muted = !p.isMicrophoneEnabled();
    final avatar = widget.big ? 88.0 : 40.0;
    return Semantics(
      button: widget.onTap != null,
      label: name,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          foregroundDecoration: p.isSpeaking
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: CallColors.accent, width: 3),
                )
              : null,
          decoration: BoxDecoration(color: CallColors.tile, borderRadius: BorderRadius.circular(18)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (p.videoActive)
                DynamicUser(participant: p)
              else
                Center(
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final size = math.min(avatar, math.min(box.maxWidth, box.maxHeight) * .6);
                      return DsAvatar(
                        name: p.displayName,
                        size: size,
                        background: CallColors.avatarBg,
                        foreground: CallColors.accent,
                      );
                    },
                  ),
                ),
              PositionedDirectional(
                start: 10,
                bottom: 10,
                end: 10,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0x73000000), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (p.isSpeaking)
                          const Padding(
                            padding: EdgeInsetsDirectional.only(end: 4),
                            child: DsIcon(Symbols.graphic_eq_rounded, size: 16, color: Colors.white),
                          )
                        else if (muted)
                          const Padding(
                            padding: EdgeInsetsDirectional.only(end: 4),
                            child: DsIcon(Symbols.mic_off_rounded, size: 16, color: Colors.white),
                          ),
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: DsText.small.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: CallColors.tile, borderRadius: BorderRadius.circular(18)),
      alignment: Alignment.center,
      child: Text('+$count', style: DsText.cardTitle.copyWith(color: CallColors.ink)),
    );
  }
}

/// The call's top line (phones): back to the meeting, its title and who is
/// in the call, and the live clock.
class CallHeader extends StatelessWidget {
  const CallHeader({super.key, required this.title, required this.onMinimize, this.live});

  final String title;
  final VoidCallback onMinimize;

  /// "38 min" since the meeting started.
  final String? live;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<RoomCubit, RoomInitial>(
      builder: (context, room) {
        final n = room.result.connectionState == ConnectionState.connected
            ? room.result.remoteParticipants.length + 1
            : 0;
        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Row(
            children: [
              DsIconButton(
                icon: Symbols.keyboard_arrow_down_rounded,
                tooltip: s.lxBackToMeeting,
                color: CallColors.ink,
                onPressed: onMinimize,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: DsText.rowTitle.copyWith(color: CallColors.ink),
                    ),
                    Text(
                      n > 0 ? s.lxInCall(n) : s.lxNotJoined,
                      style: DsText.small.copyWith(color: CallColors.muted, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              if (live != null)
                Container(
                  height: 28,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(color: CallColors.liveBg, borderRadius: BorderRadius.circular(999)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const DsPulseDot(),
                      const SizedBox(width: 6),
                      Text(live!, style: DsText.label.copyWith(color: CallColors.liveFg, height: 1.2)),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

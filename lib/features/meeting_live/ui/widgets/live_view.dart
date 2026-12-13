import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_card.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_code_entry.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/meeting_hub/bloc/meeting_hub_cubit/meeting_hub_cubit.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/data/response/meeting_live_response.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_clock.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/quorum/data/response/quorum_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The running meeting (S6), shown on the meeting page in place of the
/// pass: the quorum ring, the item on screen with its time ring and the
/// agenda strip, who is speaking (or "you have the floor"), the queue with
/// points of order first, and asking for the floor. The chair and the
/// secretary (`canControl`) also get the timer, item and speaker controls.
class LiveView extends StatelessWidget {
  const LiveView({super.key, required this.meeting, this.toast});

  final Meeting meeting;

  /// A moment shown on top (a vote was opened).
  final Widget? toast;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingLiveCubit, MeetingLiveInitial>(
      builder: (context, state) {
        final live = state.result;
        final children = <Widget>[
          ?toast,
          const _OffBanner(),
          ?_CheckInStrip.of(context, meeting),
        ];

        if (live.isEmpty) {
          children.add(
            state.statuses == CubitStatuses.error
                ? McCard(
                    roomy: true,
                    child: _EmptyLine(icon: Symbols.cast_rounded, title: S.of(context).lvNoItem),
                  )
                : const Column(
                    children: [
                      McSkel(height: 96, radius: 20),
                      SizedBox(height: 14),
                      McSkel(height: 220, radius: 20),
                    ],
                  ),
          );
        } else {
          final me = AppProvider.getParty.id;
          final mine = live.myRequest;
          final myTurn = mine != null && mine.state == SpeakerRequestState.speaking;
          final isChair = meeting.callerMembershipType?.isChair ?? false;
          children.addAll([
            if (live.quorum case final q?) _QuorumCard(quorum: q),
            if (live.quorum case final q? when q.chairRequired && !q.chairPresent)
              _Note(
                icon: Symbols.person_pin_circle_rounded,
                tone: McTone.warn,
                text: isChair ? S.of(context).lvChairReqYou : S.of(context).lvChairReq,
              ),
            _OnScreenCard(live: live, since: state.fetchedAt, sending: state.sending),
            if (myTurn)
              _YourTurnCard(me: mine, since: state.fetchedAt, next: live.waiting.firstOrNull?.name)
            else
              _SpeakingCard(live: live, meeting: meeting, since: state.fetchedAt, sending: state.sending),
            if (live.waiting.isNotEmpty)
              _Queue(live: live, meeting: meeting, myId: me, sending: state.sending),
            if (!live.canControl && !myTurn) _FloorActions(live: live, sending: state.sending),
          ]);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0 && children[i] is! _OffBanner) const SizedBox(height: 14),
              McRise(step: math.min(i, 6), child: children[i]),
            ],
          ],
        );
      },
    );
  }
}

// ------------------------------------------------------------- moments --

/// "A vote was opened": the topic, a Vote button and a bar that shrinks
/// until the toast goes away.
class LiveVoteToast extends StatefulWidget {
  const LiveVoteToast({super.key, required this.topic, required this.onVote, required this.onDone});

  final String topic;
  final VoidCallback onVote;
  final VoidCallback onDone;

  @override
  State<LiveVoteToast> createState() => _LiveVoteToastState();
}

class _LiveVoteToastState extends State<LiveVoteToast> with SingleTickerProviderStateMixin {
  late final _bar = AnimationController(vsync: this, duration: const Duration(seconds: 8))
    ..forward().whenComplete(() {
      if (mounted) widget.onDone();
    });

  @override
  void initState() {
    super.initState();
    HapticFeedback.mediumImpact();
  }

  @override
  void dispose() {
    _bar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Semantics(
      liveRegion: true,
      child: Container(
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Color.alphaBlend(c.ok.withValues(alpha: .4), c.line)),
          boxShadow: c.isDark
              ? const [BoxShadow(color: Color(0x80000000), offset: Offset(0, 18), blurRadius: 36)]
              : const [BoxShadow(color: Color(0x2E101828), offset: Offset(0, 18), blurRadius: 36)],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 14),
              child: Row(
                children: [
                  const McTile(Symbols.how_to_vote_rounded, tone: McTone.ok, size: McTileSize.sm),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DrawableText(text: s.lvVoteOpened, size: 11.5, fontWeight: FontWeight.w700, color: c.ok),
                        DrawableText(text: widget.topic, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _Pill(text: s.lvVote, onTap: widget.onVote, bg: c.ok, fg: c.isDark ? c.bg : Colors.white),
                ],
              ),
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: AnimatedBuilder(
                animation: _bar,
                builder: (context, _) => Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: 1 - _bar.value,
                    child: Container(height: 3, color: c.ok),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Live updates dropped: a red line with Retry.
class _OffBanner extends StatelessWidget {
  const _OffBanner();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingHubCubit, MeetingHubInitial>(
      buildWhen: (p, n) => p.status != n.status,
      builder: (context, hub) {
        if (hub.status != HubStatus.disconnected) return const SizedBox.shrink();
        final c = context.mc;
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Material(
            color: c.badSoft,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => context.read<MeetingHubCubit>().retry(),
              child: Container(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 10, 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: c.bad.withValues(alpha: .3)),
                ),
                child: Row(
                  children: [
                    McIcon(Symbols.wifi_off_rounded, color: c.bad),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DrawableText(
                        text: S.of(context).lvOff,
                        size: 13,
                        fontWeight: FontWeight.w600,
                        color: c.ink2,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _Pill(
                      text: S.of(context).lvRetry,
                      icon: Symbols.refresh_rounded,
                      onTap: () => context.read<MeetingHubCubit>().retry(),
                      fg: c.bad,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// While the meeting runs: check in to the hall (members not checked in
/// yet) or show the hall code (the secretary).
class _CheckInStrip extends StatelessWidget {
  const _CheckInStrip({required this.meeting, required this.code});

  final Meeting meeting;
  final bool code;

  static Widget? of(BuildContext context, Meeting m) {
    if (CheckInCodeEntry.showsFor(m) && (m.callerMembershipType?.isSecretary ?? false)) {
      return _CheckInStrip(meeting: m, code: true);
    }
    if (!CheckInCard.showsFor(m)) return null;
    final me = m.attendeesList.firstWhereOrNull((e) => e.partyId == AppProvider.getParty.id);
    if (me?.checkedInAt != null) return null;
    return _CheckInStrip(meeting: m, code: false);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return McCard(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 10, 10),
      child: Row(
        children: [
          McTile(code ? Symbols.qr_code_2_rounded : Symbols.qr_code_scanner_rounded, size: McTileSize.sm),
          const SizedBox(width: 12),
          Expanded(
            child: DrawableText(
              text: code ? s.mtHallQr : s.mtCheckIn,
              size: 14,
              fontWeight: FontWeight.w700,
              color: c.ink,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 120,
            child: _SolidPill(
              text: code ? s.lvOpen : s.mtCheckIn,
              icon: code ? Symbols.qr_code_2_rounded : Symbols.qr_code_scanner_rounded,
              onTap: () async {
                final cubit = context.read<MeetingCubit>();
                await context.pushNamed(
                  code ? RouteName.checkInCode : RouteName.checkIn,
                  queryParameters: {RouteParam.id: meeting.id},
                );
                if (!code) cubit.getData(newData: true);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------- quorum --

class _QuorumCard extends StatelessWidget {
  const _QuorumCard({required this.quorum});

  final MeetingQuorum quorum;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final q = quorum;
    final rule = q.hasRule;
    final met = !rule || q.met;
    final color = !rule ? c.pIco : (met ? c.ok : c.bad);
    final value = !rule || q.required <= 0 ? 1.0 : (q.present / q.required).clamp(0.0, 1.0);
    return McCard(
      roomy: true,
      child: Row(
        children: [
          McRing(
            size: 58,
            stroke: 6,
            value: value,
            color: color,
            child: DrawableText(text: '${q.present}', size: 18, fontWeight: FontWeight.w800, color: c.ink),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(
                  text: !rule
                      ? s.lvPresentN(q.present)
                      : (q.met ? s.lvQuorumMet(q.present, q.required) : s.lvQuorumNotMet(q.present, q.required)),
                  size: 14.5,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                ),
                const SizedBox(height: 3),
                DrawableText(
                  text: rule ? s.lvQuorumSub(q.present, q.required) : s.lvNoRule,
                  size: 12.5,
                  color: c.muted,
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 10,
                  runSpacing: 2,
                  children: [
                    _IconText(icon: Symbols.location_on_rounded, color: c.pIco, text: s.lvInHallN(q.presentInHall)),
                    _IconText(icon: Symbols.videocam_rounded, color: c.a, text: s.lvRemoteN(q.presentRemote)),
                  ],
                ),
              ],
            ),
          ),
          if (rule) ...[
            const SizedBox(width: 8),
            McChip(
              met ? s.lvMet : s.lvNotMet,
              tone: met ? McTone.ok : McTone.bad,
              icon: met ? Symbols.verified_rounded : Symbols.error_rounded,
            ),
          ],
        ],
      ),
    );
  }
}

// ------------------------------------------------------------ on screen --

class _OnScreenCard extends StatelessWidget {
  const _OnScreenCard({required this.live, required this.since, required this.sending});

  final MeetingLiveState live;
  final DateTime since;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final item = live.currentItem;
    final index = item == null ? -1 : live.items.indexWhere((e) => e.id == item.id);
    final timer = item?.timer;

    return _AccentCard(
      accent: c.a,
      child: LiveTicker(
        running: timer?.running ?? false,
        since: since,
        builder: (context, passed) {
          // Seconds now: counting down (negative once over) or up.
          final int secs;
          if (timer == null) {
            secs = 0;
          } else if (timer.countsUp) {
            secs = timer.elapsedSeconds + passed;
          } else {
            secs = timer.remainingSeconds - passed;
          }
          final over = timer != null && !timer.countsUp && secs < 0;
          final paused = timer != null && !timer.running;
          final ringColor = over ? c.bad : (paused ? c.warn : c.a);
          final allotted = timer?.allottedSeconds ?? 0;
          final value = timer == null || timer.countsUp || allotted <= 0 ? 1.0 : (secs / allotted).clamp(0.0, 1.0);
          final spent = timer == null || allotted <= 0
              ? 0.0
              : ((timer.elapsedSeconds + (timer.running ? passed : 0)) / allotted).clamp(0.0, 1.0);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: _Label(icon: Symbols.cast_rounded, color: c.a, text: s.lvOnScreen)),
                  if (timer != null)
                    McChip(
                      over ? s.lvOver : (paused ? s.lvPaused : s.lvRunning),
                      tone: over ? McTone.bad : (paused ? McTone.warn : McTone.ok),
                      dot: true,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              if (item == null)
                _EmptyLine(icon: Symbols.cast_rounded, title: s.lvNoItem, sub: s.lvNoItemSub)
              else ...[
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: c.a,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [BoxShadow(color: c.a.withValues(alpha: .34), offset: const Offset(0, 8), blurRadius: 18)],
                      ),
                      alignment: Alignment.center,
                      child: DrawableText(
                        text: index >= 0 ? '${index + 1}' : '•',
                        size: 20,
                        fontWeight: FontWeight.w800,
                        color: c.isDark ? c.bg : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: DrawableText(text: item.title, size: 16, fontWeight: FontWeight.w800, color: c.ink, maxLines: 4),
                    ),
                    const SizedBox(width: 10),
                    Semantics(
                      label: '${LiveClockFormat.format(secs)} ${allotted > 0 ? s.lvOf(LiveClockFormat.format(allotted)) : ''}',
                      excludeSemantics: true,
                      child: McRing(
                        size: 84,
                        stroke: 7,
                        value: value,
                        color: ringColor,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: DrawableText(
                                text: LiveClockFormat.format(secs),
                                size: 17,
                                fontWeight: FontWeight.w800,
                                color: over ? c.bad : c.ink,
                              ),
                            ),
                            DrawableText(
                              text: timer!.countsUp ? s.lvElapsed : s.lvOf(LiveClockFormat.format(allotted)),
                              size: 10.5,
                              fontWeight: FontWeight.w600,
                              color: c.muted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (live.items.length > 1) ...[
                  const SizedBox(height: 14),
                  ExcludeSemantics(
                    child: Row(
                      children: [
                        for (var i = 0; i < live.items.length; i++) ...[
                          if (i > 0) const SizedBox(width: 5),
                          Expanded(
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: i < index ? Color.alphaBlend(c.a.withValues(alpha: .45), c.sub) : c.sub,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              alignment: AlignmentDirectional.centerStart,
                              child: i == index
                                  ? FractionallySizedBox(
                                      widthFactor: math.max(spent, .06),
                                      child: Container(
                                        decoration: BoxDecoration(color: c.a, borderRadius: BorderRadius.circular(99)),
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (live.nextItem case final next?) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      McIcon(Symbols.skip_next_rounded, size: 18, color: c.faint, mirror: true),
                      const SizedBox(width: 8),
                      DrawableText(text: s.lvNext, size: 12.5, color: c.muted),
                      const SizedBox(width: 4),
                      Expanded(
                        child: DrawableText(
                          text: next.title,
                          size: 12.5,
                          fontWeight: FontWeight.w700,
                          color: c.ink2,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
              if (live.canControl) _ItemControls(live: live, sending: sending),
            ],
          );
        },
      ),
    );
  }
}

class _ItemControls extends StatelessWidget {
  const _ItemControls({required this.live, required this.sending});

  final MeetingLiveState live;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final item = live.currentItem;
    VoidCallback? when(VoidCallback f) => sending ? null : f;

    if (item == null) {
      return Padding(
        padding: const EdgeInsets.only(top: 14),
        child: McCtaButton(
          text: s.lvPutOn,
          icon: Symbols.cast_rounded,
          enabled: !sending && live.items.isNotEmpty,
          onTap: () => _pickItem(context, live),
        ),
      );
    }

    final running = item.timer.running;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 14),
        _Dashed(color: c.line2),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CtlButton(
              icon: Symbols.remove_rounded,
              label: s.lvLess,
              onTap: when(() => cubit.setTimer(LiveTimerAction.addTime, seconds: -60)),
            ),
            _CtlButton(
              icon: running ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
              label: running ? s.lvPause : s.lvStart,
              primary: true,
              onTap: when(() => cubit.setTimer(running ? LiveTimerAction.pause : LiveTimerAction.start)),
            ),
            _CtlButton(
              icon: Symbols.replay_rounded,
              label: s.lvReset,
              onTap: when(() => _confirmReset(context, cubit)),
            ),
            _CtlButton(
              icon: Symbols.add_rounded,
              label: s.lvMore,
              onTap: when(() => cubit.setTimer(LiveTimerAction.addTime, seconds: 60)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: McPillButton(
                text: s.lvChange,
                icon: Symbols.swap_vert_rounded,
                height: 44,
                off: sending,
                onTap: when(() => _pickItem(context, live)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: McPillButton(
                text: s.lvClear,
                icon: Symbols.cancel_presentation_rounded,
                height: 44,
                off: sending,
                onTap: when(() => cubit.setCurrentItem(null)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Future<void> _confirmReset(BuildContext context, MeetingLiveCubit cubit) async {
    final s = S.of(context);
    final ok = await showMcSheet<bool>(
      context,
      title: s.lvResetQ,
      icon: Symbols.replay_rounded,
      tone: McTone.warn,
      child: DrawableText(text: s.lvResetSub, size: 13.5, color: context.mc.ink2),
      footer: Builder(
        builder: (context) => _SheetButtons(
          go: s.lvReset,
          goIcon: Symbols.replay_rounded,
          tone: McTone.warn,
          onGo: () => Navigator.pop(context, true),
        ),
      ),
    );
    if (ok == true) await cubit.setTimer(LiveTimerAction.reset);
  }

  static Future<void> _pickItem(BuildContext context, MeetingLiveState live) async {
    final cubit = context.read<MeetingLiveCubit>();
    final picked = await showMcSheet<_Picked>(
      context,
      title: S.of(context).lvPickTitle,
      subtitle: S.of(context).lvPickSub,
      icon: Symbols.cast_rounded,
      tone: McTone.a,
      child: _PickItem(live: live),
    );
    if (picked == null) return;
    await cubit.setCurrentItem(picked.id);
  }
}

/// The result of the item sheet: an item, or null to clear the screen.
class _Picked {
  const _Picked(this.id);

  final String? id;
}

class _PickItem extends StatefulWidget {
  const _PickItem({required this.live});

  final MeetingLiveState live;

  @override
  State<_PickItem> createState() => _PickItemState();
}

class _PickItemState extends State<_PickItem> {
  late String? _id = widget.live.currentItem?.id ?? widget.live.nextItem?.id;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final live = widget.live;
    final current = live.currentItem?.id;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < live.items.length; i++)
          Builder(
            builder: (context) {
              final item = live.items[i];
              final on = item.id == _id;
              final t = item.timer;
              final sub = item.id == current
                  ? s.lvNowOn
                  : (t.elapsedSeconds > 0 && !t.countsUp && t.remainingSeconds <= 0
                        ? s.lvDone
                        : (t.allottedSeconds > 0 ? s.lvMinN(t.allottedSeconds ~/ 60) : ''));
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: on ? c.aSoft : c.sub,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => setState(() => _id = item.id),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: on ? c.a : Colors.transparent, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: on ? c.a : c.surf,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: DrawableText(
                              text: '${i + 1}',
                              size: 13,
                              fontWeight: FontWeight.w800,
                              color: on ? (c.isDark ? c.bg : Colors.white) : c.ink2,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DrawableText(text: item.title, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                                if (sub.isNotEmpty) DrawableText(text: sub, size: 12, color: c.muted),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          McIcon(
                            on ? Symbols.radio_button_checked_rounded : Symbols.radio_button_unchecked_rounded,
                            color: on ? c.a : c.faint,
                            fill: on,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        const SizedBox(height: 8),
        if (current != null) ...[
          McPillButton(
            text: s.lvClear,
            icon: Symbols.cancel_presentation_rounded,
            height: 44,
            ghost: true,
            onTap: () => Navigator.pop(context, const _Picked(null)),
          ),
          const SizedBox(height: 12),
        ],
        _SheetButtons(
          go: s.lvPutOnScreen,
          goIcon: Symbols.cast_rounded,
          onGo: _id == null ? null : () => Navigator.pop(context, _Picked(_id)),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------- speaking --

class _SpeakingCard extends StatelessWidget {
  const _SpeakingCard({required this.live, required this.meeting, required this.since, required this.sending});

  final MeetingLiveState live;
  final Meeting meeting;
  final DateTime since;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final speaker = live.speaking;
    final cubit = context.read<MeetingLiveCubit>();
    final limit = speaker?.limitSeconds ?? live.speakerLimitSeconds;

    return McCard(
      roomy: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: _Label(icon: Symbols.record_voice_over_rounded, color: c.ok, text: s.lvSpeaking)),
              if (speaker != null && limit > 0)
                McChip(s.lvEach(LiveClockFormat.format(limit)), tone: McTone.muted, icon: Symbols.timer_rounded, line: true),
            ],
          ),
          const SizedBox(height: 14),
          if (speaker == null)
            _EmptyLine(icon: Symbols.mic_off_rounded, title: s.lvNobody, sub: s.lvNobodySub)
          else ...[
            Row(
              children: [
                _SpeakerAvatar(name: speaker.name),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DrawableText(
                        text: speaker.partyId == AppProvider.getParty.id ? '${speaker.name} · ${s.lvYou}' : speaker.name,
                        size: 15,
                        fontWeight: FontWeight.w700,
                        color: c.ink,
                        maxLines: 2,
                      ),
                      DrawableText(
                        text: speaker.isPointOfOrder ? s.lvPoo : _whereOf(context, meeting, speaker.partyId),
                        size: 12.5,
                        color: c.muted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _Wave(color: c.ok),
              ],
            ),
            if (speaker.remainingSeconds case final remaining?)
              LiveTicker(
                running: true,
                since: since,
                builder: (context, passed) {
                  final left = remaining - passed;
                  final value = limit <= 0 ? 0.0 : (left / limit).clamp(0.0, 1.0);
                  final over = left < 0;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: SizedBox(
                          height: 8,
                          child: Stack(
                            children: [
                              Positioned.fill(child: ColoredBox(color: c.sub)),
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: FractionallySizedBox(
                                  widthFactor: value,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: over ? c.bad : c.ok,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          DrawableText(text: '${s.lvLeft} ', size: 12, fontWeight: FontWeight.w600, color: c.muted),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: DrawableText(
                              text: LiveClockFormat.format(left),
                              size: 12,
                              fontWeight: FontWeight.w800,
                              color: over ? c.bad : c.ink,
                            ),
                          ),
                          const Spacer(),
                          if (limit > 0) ...[
                            DrawableText(text: '${s.lvOfShort} ', size: 12, fontWeight: FontWeight.w600, color: c.muted),
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: DrawableText(
                                text: LiveClockFormat.format(limit),
                                size: 12,
                                fontWeight: FontWeight.w600,
                                color: c.muted,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  );
                },
              ),
          ],
          if (live.canControl && (speaker != null || live.waiting.isNotEmpty)) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                if (speaker != null) ...[
                  Expanded(
                    child: McPillButton(
                      text: s.lvEndTurn,
                      icon: Symbols.voice_over_off_rounded,
                      height: 44,
                      off: sending,
                      onTap: sending ? null : cubit.endSpeaker,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: _SolidPill(
                    text: s.lvNextSpk,
                    icon: Symbols.skip_next_rounded,
                    onTap: sending || live.waiting.isEmpty ? null : cubit.nextSpeaker,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// "You have the floor": a big ring with the time left.
class _YourTurnCard extends StatelessWidget {
  const _YourTurnCard({required this.me, required this.since, required this.next});

  final LiveSpeaker me;
  final DateTime since;
  final String? next;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final limit = me.limitSeconds;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.ok, width: 2),
          boxShadow: [BoxShadow(color: c.ok.withValues(alpha: .22), offset: const Offset(0, 16), blurRadius: 34)],
        ),
        child: Column(
          children: [
            LiveTicker(
              running: me.remainingSeconds != null,
              since: since,
              builder: (context, passed) {
                final left = (me.remainingSeconds ?? 0) - passed;
                return McRing(
                  size: 118,
                  stroke: 8,
                  value: limit <= 0 || me.remainingSeconds == null ? 1 : (left / limit).clamp(0.0, 1.0),
                  color: left < 0 ? c.bad : c.ok,
                  track: c.okSoft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      McIcon(Symbols.mic_rounded, size: 26, color: c.ok, fill: true),
                      if (me.remainingSeconds != null)
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: DrawableText(
                            text: LiveClockFormat.format(left),
                            size: 22,
                            fontWeight: FontWeight.w800,
                            color: left < 0 ? c.bad : c.ink,
                          ),
                        ),
                      DrawableText(
                        text: limit > 0 ? s.lvLeftOf(LiveClockFormat.format(limit)) : s.lvNoLimitTurn,
                        size: 11,
                        fontWeight: FontWeight.w600,
                        color: c.muted,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            DrawableText(text: s.lvYourTurn, size: 19, fontWeight: FontWeight.w800, color: c.ink),
            const SizedBox(height: 4),
            DrawableText(
              text: next == null ? s.lvYourTurnSub : s.lvYourTurnNext(next!),
              size: 13,
              color: c.muted,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- queue --

class _Queue extends StatelessWidget {
  const _Queue({required this.live, required this.meeting, required this.myId, required this.sending});

  final MeetingLiveState live;
  final Meeting meeting;
  final String myId;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final limit = live.speakerLimitSeconds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CommitteeSectionHeader(
          icon: Symbols.front_hand_rounded,
          title: s.lvWaiting,
          tone: McTone.s,
          count: live.waiting.length,
          action: live.canControl
              ? McPillButton(
                  text: s.lvPerSpk(limit == 0 ? s.lvNoLimit : s.lvMinN((limit / 60).round())),
                  icon: Symbols.timer_rounded,
                  off: sending,
                  onTap: sending ? null : () => _setLimit(context, limit),
                )
              : null,
        ),
        McCard(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              for (var i = 0; i < live.waiting.length; i++)
                _QueueRow(
                  place: i + 1,
                  request: live.waiting[i],
                  where: _whereOf(context, meeting, live.waiting[i].partyId),
                  me: live.waiting[i].partyId == myId,
                  canControl: live.canControl,
                  sending: sending,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _setLimit(BuildContext context, int current) async {
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final seconds = await showMcSheet<int>(
      context,
      title: s.lvLimitTitle,
      subtitle: s.lvLimitSub(current == 0 ? s.lvNoLimit : s.lvMinN((current / 60).round())),
      icon: Symbols.timer_rounded,
      child: _LimitPicker(current: current),
    );
    if (seconds != null && seconds != current) await cubit.setSpeakerLimit(seconds);
  }
}

class _QueueRow extends StatelessWidget {
  const _QueueRow({
    required this.place,
    required this.request,
    required this.where,
    required this.me,
    required this.canControl,
    required this.sending,
  });

  final int place;
  final LiveSpeaker request;
  final String where;
  final bool me;
  final bool canControl;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final po = request.isPointOfOrder;
    final (plBg, plFg) = me
        ? (c.btn, c.onBtn)
        : (po ? (c.s, c.isDark ? c.bg : Colors.white) : (c.sub, c.ink2));
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: me ? c.pSoft.withValues(alpha: .7) : null,
        borderRadius: BorderRadius.circular(14),
        border: me ? Border.all(color: c.pBright, width: 1.5) : null,
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(color: plBg, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: DrawableText(text: '$place', size: 12, fontWeight: FontWeight.w800, color: plFg),
          ),
          const SizedBox(width: 10),
          CommitteeAvatar(name: request.name, size: 40, tone: po ? McTone.s : McTone.p),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: request.name, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1),
                if (where.isNotEmpty) DrawableText(text: where, size: 12, color: c.muted),
                if (po) ...[
                  const SizedBox(height: 3),
                  McChip(s.lvPoo, tone: McTone.s, icon: Symbols.priority_high_rounded),
                ],
              ],
            ),
          ),
          if (me) ...[const SizedBox(width: 6), McChip(s.lvYou, tone: McTone.p)],
          if (canControl && place == 1) ...[
            const SizedBox(width: 6),
            Tooltip(
              message: s.lvGiveFloor,
              child: Material(
                color: c.btn,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: sending ? null : () => cubit.giveFloor(request.id),
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(child: McIcon(Symbols.mic_rounded, size: 20, color: c.onBtn, fill: true)),
                  ),
                ),
              ),
            ),
          ],
          if (canControl)
            IconButton(
              tooltip: s.lvMoreActions,
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              onPressed: sending ? null : () => _rowSheet(context, cubit),
              icon: McIcon(Symbols.more_vert_rounded, color: c.muted),
            ),
        ],
      ),
    );
  }

  Future<void> _rowSheet(BuildContext context, MeetingLiveCubit cubit) async {
    final s = S.of(context);
    final action = await showMcSheet<int>(
      context,
      title: s.lvRowTitle,
      subtitle: request.isPointOfOrder ? s.lvRowSub : null,
      icon: Symbols.front_hand_rounded,
      tone: McTone.s,
      child: Builder(
        builder: (context) {
          final c = context.mc;
          Widget row(int i, IconData icon, McTone tone, String title, String sub, {bool primary = false}) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: primary ? c.pSoft : c.sub,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Navigator.pop(context, i),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      McTile(icon, tone: tone, size: McTileSize.sm),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DrawableText(
                              text: title,
                              size: 14,
                              fontWeight: FontWeight.w700,
                              color: tone == McTone.bad ? c.bad : c.ink,
                            ),
                            DrawableText(text: sub, size: 12, color: c.muted),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    CommitteeAvatar(name: request.name, size: 44),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DrawableText(text: request.name, size: 15, fontWeight: FontWeight.w700, color: c.ink),
                          if (where.isNotEmpty) DrawableText(text: where, size: 12, color: c.muted),
                        ],
                      ),
                    ),
                    if (request.isPointOfOrder) McChip(s.lvPoo, tone: McTone.s, icon: Symbols.priority_high_rounded),
                  ],
                ),
              ),
              row(0, Symbols.mic_rounded, McTone.p, s.lvGiveFloorT, s.lvGiveFloorS(request.name), primary: true),
              row(1, Symbols.skip_next_rounded, McTone.warn, s.lvSkip, s.lvSkipS),
              row(2, Symbols.person_remove_rounded, McTone.bad, s.lvWithdrawFor, s.lvWithdrawForS),
            ],
          );
        },
      ),
    );
    switch (action) {
      case 0:
        await cubit.giveFloor(request.id);
      case 1:
        await cubit.skipSpeaker(request.id);
      case 2:
        await cubit.withdrawFor(request.id);
    }
  }
}

class _LimitPicker extends StatefulWidget {
  const _LimitPicker({required this.current});

  final int current;

  @override
  State<_LimitPicker> createState() => _LimitPickerState();
}

class _LimitPickerState extends State<_LimitPicker> {
  static const _options = [0, 60, 120, 180, 300, 600];
  late int _value = widget.current;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
          child: Row(
            children: [
              McIcon(Symbols.info_rounded, size: 18, color: c.pIco),
              const SizedBox(width: 8),
              Expanded(child: DrawableText(text: s.lvLimitHint, size: 12.5, color: c.ink2)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, box) {
            final w = (box.maxWidth - 16) / 3;
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final o in _options)
                  SizedBox(
                    width: w,
                    child: Semantics(
                      selected: o == _value,
                      button: true,
                      child: Material(
                        color: o == _value ? c.btn : c.sub,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => setState(() => _value = o),
                          child: SizedBox(
                            height: 64,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (o == 0)
                                  McIcon(Symbols.all_inclusive_rounded, color: o == _value ? c.onBtn : c.ink)
                                else
                                  DrawableText(
                                    text: '${o ~/ 60}',
                                    size: 20,
                                    fontWeight: FontWeight.w800,
                                    color: o == _value ? c.onBtn : c.ink,
                                  ),
                                DrawableText(
                                  text: o == 0 ? s.lvNoLimit : s.lvMinN(o ~/ 60).replaceAll('${o ~/ 60}', '').trim(),
                                  size: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: o == _value ? c.onBtn : c.muted,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        _SheetButtons(go: s.lvSet, goIcon: Symbols.check_rounded, onGo: () => Navigator.pop(context, _value)),
      ],
    );
  }
}

// ---------------------------------------------------------------- floor --

class _FloorActions extends StatelessWidget {
  const _FloorActions({required this.live, required this.sending});

  final MeetingLiveState live;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final mine = live.myRequest;

    if (mine != null && mine.state == SpeakerRequestState.waiting) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.pBright, width: 1.5),
          boxShadow: c.shadow,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: c.pSoft, borderRadius: BorderRadius.circular(14)),
              alignment: Alignment.center,
              child: McIcon(Symbols.hourglass_top_rounded, color: c.p),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrawableText(
                    text: live.myPlace > 0 ? s.lvYourPlace(live.myPlace) : s.liveRequestSent,
                    size: 14,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                  DrawableText(text: s.lvSentWait, size: 12, color: c.muted),
                ],
              ),
            ),
            const SizedBox(width: 8),
            McPillButton(
              text: s.lvWithdraw,
              icon: Symbols.undo_rounded,
              height: 44,
              off: sending,
              onTap: sending ? null : cubit.withdrawFloor,
            ),
          ],
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          flex: 12,
          child: _BigButton(
            text: s.lvAsk,
            icon: Symbols.front_hand_rounded,
            primary: true,
            onTap: sending ? null : () => cubit.requestFloor(pointOfOrder: false),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 10,
          child: _BigButton(
            text: s.lvPoo,
            icon: Symbols.priority_high_rounded,
            onTap: sending ? null : () => cubit.requestFloor(pointOfOrder: true),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- parts --

/// "In the hall" / "Online" for an attendee, from their check-in.
String _whereOf(BuildContext context, Meeting meeting, String partyId) {
  final s = S.of(context);
  final a = meeting.attendeesList.firstWhereOrNull((e) => e.partyId == partyId);
  if (a == null) return '';
  if (a.checkedInAt != null) return s.lvInHall;
  if (a.hasAttended) return s.lvOnlineL;
  return s.lvMember;
}

/// Rebuilds every second while [running], with the seconds passed since
/// [since] (the time the live state arrived).
class LiveTicker extends StatefulWidget {
  const LiveTicker({super.key, required this.running, required this.since, required this.builder});

  final bool running;
  final DateTime since;
  final Widget Function(BuildContext context, int passed) builder;

  @override
  State<LiveTicker> createState() => _LiveTickerState();
}

class _LiveTickerState extends State<LiveTicker> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(covariant LiveTicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.running != widget.running) _sync();
  }

  void _sync() {
    _timer?.cancel();
    _timer = widget.running
        ? Timer.periodic(const Duration(seconds: 1), (_) {
            if (mounted) setState(() {});
          })
        : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final passed = widget.running ? math.max(0, DateTime.now().difference(widget.since).inSeconds) : 0;
    return widget.builder(context, passed);
  }
}

/// A round progress ring with [child] in the middle; it fills clockwise
/// from the top (the other way in Arabic).
class McRing extends StatelessWidget {
  const McRing({
    super.key,
    required this.size,
    required this.stroke,
    required this.value,
    required this.color,
    this.track,
    this.child,
  });

  final double size;
  final double stroke;
  final double value;
  final Color color;
  final Color? track;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final still = MediaQuery.disableAnimationsOf(context);
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: value.clamp(0.0, 1.0)),
        duration: still ? Duration.zero : const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, v, child) => CustomPaint(
          painter: _RingPainter(v, color, track ?? c.sub, stroke * size / 64, rtl),
          child: Center(child: child),
        ),
        child: child,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color, this.track, this.stroke, this.rtl);

  final double value;
  final Color color;
  final Color track;
  final double stroke;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2 - stroke / 2 - size.width * 2.5 / 64;
    final center = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: center, radius: r);
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = track,
    );
    if (value <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      (rtl ? -1 : 1) * 2 * math.pi * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.value != value || old.color != color || old.track != track || old.rtl != rtl || old.stroke != stroke;
}

/// A card with a coloured bar across its top (`.os6`).
class _AccentCard extends StatelessWidget {
  const _AccentCard({required this.accent, required this.child});

  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color.alphaBlend(accent.withValues(alpha: .26), c.line)),
        boxShadow: c.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 4, color: accent),
          Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 16), child: child),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    return Row(
      children: [
        McIcon(icon, size: 18, color: color),
        const SizedBox(width: 7),
        Flexible(
          child: DrawableText(
            text: ar ? text : text.toUpperCase(),
            size: ar ? 12.5 : 12,
            fontWeight: FontWeight.w700,
            color: c.muted,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}

class _EmptyLine extends StatelessWidget {
  const _EmptyLine({required this.icon, required this.title, this.sub});

  final IconData icon;
  final String title;
  final String? sub;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      children: [
        CustomPaint(
          painter: _DashedCircle(c.line2),
          child: SizedBox(width: 52, height: 52, child: Center(child: McIcon(icon, color: c.faint))),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DrawableText(text: title, size: 14.5, fontWeight: FontWeight.w700, color: c.ink2),
              if (sub != null) DrawableText(text: sub!, size: 12.5, color: c.muted),
            ],
          ),
        ),
      ],
    );
  }
}

class _DashedCircle extends CustomPainter {
  _DashedCircle(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = color;
    final r = size.width / 2 - 1;
    const n = 18;
    for (var i = 0; i < n; i++) {
      final a = 2 * math.pi * i / n;
      canvas.drawArc(Rect.fromCircle(center: size.center(Offset.zero), radius: r), a, math.pi / n, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCircle old) => old.color != color;
}

class _Dashed extends StatelessWidget {
  const _Dashed({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final n = (box.maxWidth / 9).floor();
      return Row(
        children: [
          for (var i = 0; i < n; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(child: Container(height: 1, color: color)),
          ],
        ],
      );
    },
  );
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.tone, required this.text});

  final IconData icon;
  final McTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McIcon(icon, size: 18, color: strong),
          const SizedBox(width: 8),
          Expanded(child: DrawableText(text: text, size: 12.5, color: c.ink2)),
        ],
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  const _IconText({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      McIcon(icon, size: 15, color: color),
      const SizedBox(width: 4),
      DrawableText(text: text, size: 12, fontWeight: FontWeight.w600, color: context.mc.ink2),
    ],
  );
}

/// The speaker's avatar with a green ring and a mic badge.
class _SpeakerAvatar extends StatelessWidget {
  const _SpeakerAvatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.ok, width: 2.5)),
            child: CommitteeAvatar(name: name, size: 47, tone: McTone.s),
          ),
          PositionedDirectional(
            end: -2,
            bottom: -1,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: c.ok,
                shape: BoxShape.circle,
                border: Border.all(color: c.surf, width: 2),
              ),
              alignment: Alignment.center,
              child: McIcon(Symbols.mic_rounded, size: 13, color: c.isDark ? c.bg : Colors.white, fill: true),
            ),
          ),
        ],
      ),
    );
  }
}

/// A small voice wave that moves while someone speaks.
class _Wave extends StatefulWidget {
  const _Wave({required this.color});

  final Color color;

  @override
  State<_Wave> createState() => _WaveState();
}

class _WaveState extends State<_Wave> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
  static const _h = [12.0, 24.0, 30.0, 18.0, 26.0, 14.0];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: 30,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < _h.length; i++) ...[
                if (i > 0) const SizedBox(width: 3),
                Container(
                  width: 4,
                  height: _c.isAnimating
                      ? _h[i] * (.45 + .55 * (0.5 + 0.5 * math.sin(2 * math.pi * _c.value + i * 1.1)))
                      : _h[i],
                  decoration: BoxDecoration(color: widget.color, borderRadius: BorderRadius.circular(99)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A chair control: a 48 tile with the label under it.
class _CtlButton extends StatelessWidget {
  const _CtlButton({required this.icon, required this.label, required this.onTap, this.primary = false});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Expanded(
      child: Semantics(
        button: true,
        enabled: onTap != null,
        label: label,
        excludeSemantics: true,
        child: Opacity(
          opacity: onTap == null ? .5 : 1,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: primary ? c.btn : c.sub,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: primary
                          ? [BoxShadow(color: c.btn.withValues(alpha: .32), offset: const Offset(0, 8), blurRadius: 18)]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: McIcon(icon, color: primary ? c.onBtn : c.ink, fill: primary),
                  ),
                  const SizedBox(height: 6),
                  DrawableText(
                    text: label,
                    size: 11.5,
                    fontWeight: primary ? FontWeight.w700 : FontWeight.w600,
                    color: primary ? c.ink : c.ink2,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A filled pill (the main action in a pair).
class _SolidPill extends StatelessWidget {
  const _SolidPill({required this.text, required this.icon, required this.onTap});

  final String text;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Opacity(
      opacity: onTap == null ? .5 : 1,
      child: Material(
        color: c.btn,
        borderRadius: BorderRadius.circular(99),
        child: InkWell(
          borderRadius: BorderRadius.circular(99),
          onTap: onTap,
          child: SizedBox(
            height: 44,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                McIcon(icon, size: 18, color: c.onBtn, mirror: true),
                const SizedBox(width: 6),
                Flexible(
                  child: DrawableText(text: text, size: 13, fontWeight: FontWeight.w700, color: c.onBtn, maxLines: 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A small pill used on banners and toasts.
class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.onTap, this.icon, this.bg, this.fg});

  final String text;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? bg;
  final Color? fg;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final color = fg ?? c.p;
    return Material(
      color: bg ?? c.surf,
      borderRadius: BorderRadius.circular(99),
      child: InkWell(
        borderRadius: BorderRadius.circular(99),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[McIcon(icon!, size: 17, color: color), const SizedBox(width: 5)],
                DrawableText(text: text, size: 13, fontWeight: FontWeight.w700, color: color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Ask to Speak / Point of Order (`.flb6 .mbtn`).
class _BigButton extends StatelessWidget {
  const _BigButton({required this.text, required this.icon, required this.onTap, this.primary = false});

  final String text;
  final IconData icon;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final radius = BorderRadius.circular(16);
    return Opacity(
      opacity: onTap == null ? .6 : 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: primary
              ? [BoxShadow(color: c.btn.withValues(alpha: .26), offset: const Offset(0, 10), blurRadius: 22)]
              : null,
        ),
        child: Material(
          color: primary ? c.btn : c.surf,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: primary ? BorderSide.none : BorderSide(color: c.line2),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: SizedBox(
              height: 52,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  McIcon(icon, size: 20, color: primary ? c.onBtn : c.s, fill: primary),
                  const SizedBox(width: 8),
                  Flexible(
                    child: DrawableText(
                      text: text,
                      size: 14,
                      fontWeight: FontWeight.w700,
                      color: primary ? c.onBtn : c.ink,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Cancel + the sheet's main action.
class _SheetButtons extends StatelessWidget {
  const _SheetButtons({required this.go, required this.goIcon, required this.onGo, this.tone});

  final String go;
  final IconData goIcon;
  final VoidCallback? onGo;
  final McTone? tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (_, strong) = tone == null ? (null, c.btn) : c.tone(tone!);
    final onStrong = tone == null ? c.onBtn : (c.isDark ? c.bg : Colors.white);
    return Row(
      children: [
        Expanded(
          child: McPillButton(
            text: S.of(context).lvCancel,
            height: 48,
            ghost: true,
            onTap: () => Navigator.pop(context),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: Opacity(
            opacity: onGo == null ? .5 : 1,
            child: Material(
              color: strong,
              borderRadius: BorderRadius.circular(99),
              child: InkWell(
                borderRadius: BorderRadius.circular(99),
                onTap: onGo,
                child: SizedBox(
                  height: 48,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      McIcon(goIcon, size: 19, color: onStrong),
                      const SizedBox(width: 6),
                      Flexible(
                        child: DrawableText(text: go, size: 14, fontWeight: FontWeight.w700, color: onStrong, maxLines: 1),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------------- band --

/// The live-updates state on the band: Live, Reconnecting… or Offline
/// (tap to retry).
class LiveHubChip extends StatelessWidget {
  const LiveHubChip({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingHubCubit, MeetingHubInitial>(
      buildWhen: (p, n) => p.status != n.status,
      builder: (context, hub) {
        final c = context.mc;
        final s = S.of(context);
        final (label, dot) = switch (hub.status) {
          HubStatus.connected => (s.lvLive, c.ok),
          HubStatus.connecting || HubStatus.reconnecting => (s.lvReconnecting, c.warn),
          HubStatus.disconnected => (s.lvOffline, c.bad),
        };
        final offline = hub.status == HubStatus.disconnected;
        return Semantics(
          button: offline,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(99),
            onTap: offline ? () => context.read<MeetingHubCubit>().retry() : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Center(
                child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .14),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: Colors.white.withValues(alpha: .22)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _LiveDot(color: dot, pulse: hub.status == HubStatus.connected),
                      const SizedBox(width: 7),
                      DrawableText(text: label, size: 12, fontWeight: FontWeight.w700, color: Colors.white),
                      if (offline) ...[
                        const SizedBox(width: 4),
                        McIcon(Symbols.refresh_rounded, size: 15, color: Colors.white.withValues(alpha: .9)),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// "● Live · 14:32 | committee" on the band, with a clock that ticks.
class LiveBandPill extends StatefulWidget {
  const LiveBandPill({super.key, required this.committee});

  final String committee;

  @override
  State<LiveBandPill> createState() => _LiveBandPillState();
}

class _LiveBandPillState extends State<LiveBandPill> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final now = TimeOfDay.now();
    final clock = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final line = Colors.white.withValues(alpha: .35);
    return Container(
      constraints: const BoxConstraints(minHeight: 30),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: .22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LiveDot(color: c.ok, pulse: true),
          const SizedBox(width: 7),
          DrawableText(text: '${S.of(context).lvLive} · ', size: 12, fontWeight: FontWeight.w700, color: Colors.white),
          Directionality(
            textDirection: TextDirection.ltr,
            child: DrawableText(text: clock, size: 12, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          if (widget.committee.isNotEmpty) ...[
            Container(width: 1, height: 14, margin: const EdgeInsets.symmetric(horizontal: 10), color: line),
            McIcon(Symbols.groups_rounded, size: 15, color: Colors.white.withValues(alpha: .9), fill: true),
            const SizedBox(width: 5),
            Flexible(
              child: DrawableText(
                text: widget.committee,
                size: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                maxLines: 1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A status dot that breathes while live.
class _LiveDot extends StatefulWidget {
  const _LiveDot({required this.color, this.pulse = false});

  final Color color;
  final bool pulse;

  @override
  State<_LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<_LiveDot> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _LiveDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    if (widget.pulse && !MediaQuery.disableAnimationsOf(context)) {
      if (!_c.isAnimating) _c.repeat();
    } else {
      _c.stop();
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: .45 * (1 - _c.value)),
              spreadRadius: 6 * _c.value,
            ),
          ],
        ),
      ),
    );
  }
}

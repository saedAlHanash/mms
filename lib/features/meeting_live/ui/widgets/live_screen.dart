import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/data/response/meeting_live_response.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_clock.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart' show LiveTicker;
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_view.dart';
import 'package:mms/generated/l10n.dart';

/// What the live screen can open; the page wires each to the app.
class LiveActions {
  const LiveActions({
    required this.onBack,
    this.onVotes,
    this.onCheckIn,
    this.onShowQr,
    this.onOpenCall,
    this.onRetry,
    this.onDismissVote,
  });

  /// To the meeting's details (the meeting keeps running).
  final VoidCallback onBack;
  final VoidCallback? onVotes;
  final VoidCallback? onCheckIn;
  final VoidCallback? onShowQr;

  /// Opens the online call (phones); null when the meeting has none.
  final VoidCallback? onOpenCall;

  /// Live updates dropped: reconnect.
  final VoidCallback? onRetry;
  final VoidCallback? onDismissVote;
}

/// The running meeting (N5 on phones, TN6 on tablets): the item on screen
/// with its clock, who has the floor and for how long, the open vote, the
/// next item, and asking for the floor. The chair and the secretary
/// (`canControl`) get the queue with "Give floor", Pause and Next item, and
/// the rest of their controls under ⋮.
class LiveScreen extends StatelessWidget {
  const LiveScreen({
    super.key,
    required this.meeting,
    required this.actions,
    this.offline = false,
    this.callConnected = false,
    this.callPane,
    this.checkIn = false,
    this.showQr = false,
    this.voteTopic,
  });

  final Meeting meeting;
  final LiveActions actions;

  /// Live updates dropped (the hub is disconnected).
  final bool offline;

  /// The user is in the online call.
  final bool callConnected;

  /// Tablets: the call in the end pane (null when the meeting has none).
  final Widget? callPane;

  /// The user still has to check in to the hall.
  final bool checkIn;

  /// The secretary can show the hall QR.
  final bool showQr;

  /// A vote was just opened.
  final String? voteTopic;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingLiveCubit, MeetingLiveInitial>(
      builder: (context, state) {
        final wide = DsLayout.isWide(context);
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) actions.onBack();
          },
          child: Scaffold(
            backgroundColor: context.ds.bg,
            appBar: wide ? null : _phoneTop(context, state.result),
            body: wide ? _tablet(context, state) : _phone(context, state),
            bottomNavigationBar: wide || state.result.isEmpty ? null : _bar(context, state, wide: false),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------- phone --

  PreferredSizeWidget _phoneTop(BuildContext context, MeetingLiveState live) {
    final s = S.of(context);
    return DsTopBar(
      onBack: actions.onBack,
      middle: _LivePill(meeting: meeting),
      actions: [
        if (actions.onOpenCall != null)
          DsIconButton(
            icon: Symbols.videocam_rounded,
            tooltip: s.lxVideo,
            dot: callConnected,
            onPressed: actions.onOpenCall,
          ),
        if (live.canControl)
          DsIconButton(icon: Symbols.more_vert_rounded, tooltip: s.lxControls, onPressed: () => _controls(context)),
      ],
    );
  }

  Widget _phone(BuildContext context, MeetingLiveInitial state) {
    final live = state.result;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      children: [
        ..._notes(context),
        _title(context, live, size: 22),
        const SizedBox(height: 18),
        ..._body(context, state, wide: false),
      ],
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(BuildContext context, MeetingLiveInitial state) {
    final c = context.ds;
    final s = S.of(context);
    final live = state.result;
    final bar = live.isEmpty ? null : _bar(context, state, wide: true);
    final top = MediaQuery.paddingOf(context).top;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(20, top + 14, 20, 14),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(bottom: BorderSide(color: c.line)),
          ),
          child: Row(
            children: [
              DsBackButton(onPressed: actions.onBack),
              const SizedBox(width: 14),
              Expanded(child: _title(context, live, size: 17)),
              const SizedBox(width: 14),
              _LivePill(meeting: meeting),
              if (live.canControl) ...[
                const SizedBox(width: 8),
                DsIconButton(
                  icon: Symbols.more_vert_rounded,
                  tooltip: s.lxControls,
                  onPressed: () => _controls(context),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 420,
                decoration: BoxDecoration(
                  border: BorderDirectional(end: BorderSide(color: c.line)),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    ..._notes(context),
                    ..._body(context, state, wide: true),
                    if (bar != null) ...[const SizedBox(height: 16), bar],
                    if (live.items.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      DsSection(
                        title: s.lxAgenda,
                        child: _AgendaList(live: live),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child:
                    callPane ??
                    Center(
                      child: DsEmptyState(icon: Symbols.meeting_room_rounded, title: s.lxRoomOnly, neutral: true),
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------------- body --

  /// "7 of 9 present · quorum met" under the title.
  Widget _title(BuildContext context, MeetingLiveState live, {required double size}) {
    final c = context.ds;
    final s = S.of(context);
    final q = live.quorum;
    final sub = q == null
        ? meeting.committeeName
        : [s.lxPresent(q.present, q.base), if (q.hasRule) q.met ? s.mgQuorumMet : s.mgQuorumNotMet].join(' · ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            meeting.title,
            maxLines: size < 20 ? 1 : null,
            overflow: size < 20 ? TextOverflow.ellipsis : null,
            style: DsText.screenTitle.copyWith(fontSize: size, color: c.ink),
          ),
        ),
        if (sub.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(sub, style: (size < 20 ? DsText.rowDetail : DsText.sub).copyWith(color: c.muted)),
        ],
      ],
    );
  }

  /// Dropped updates, the vote that just opened, the chair's absence and the hall check in.
  List<Widget> _notes(BuildContext context) {
    final s = S.of(context);
    final live = context.read<MeetingLiveCubit>().state.result;
    final q = live.quorum;
    final isChair = meeting.callerMembershipType?.isChair ?? false;
    final notes = <Widget>[
      if (offline)
        _NoteRow(
          icon: Symbols.wifi_off_rounded,
          text: s.lxOffline,
          action: s.lxRetry,
          onTap: actions.onRetry,
          warn: true,
        ),
      if (voteTopic != null)
        _NoteRow(
          icon: Symbols.how_to_vote_rounded,
          text: s.lxVoteOpened(voteTopic!),
          action: s.lxVoteNow,
          onTap: actions.onVotes,
          onClose: actions.onDismissVote,
        ),
      if (q != null && q.chairRequired && !q.chairPresent)
        DsNote(
          icon: Symbols.person_pin_circle_rounded,
          tone: DsTone.warn,
          text: isChair ? s.lvChairReqYou : s.lvChairReq,
        ),
      if (showQr)
        _NoteRow(icon: Symbols.qr_code_2_rounded, text: s.lxHallQr, action: s.mgShowQr, onTap: actions.onShowQr)
      else if (checkIn)
        _NoteRow(
          icon: Symbols.qr_code_scanner_rounded,
          text: s.lxCheckIn,
          action: s.mgCheckIn,
          onTap: actions.onCheckIn,
        ),
    ];
    return [
      for (final n in notes) ...[n, const SizedBox(height: 14)],
    ];
  }

  List<Widget> _body(BuildContext context, MeetingLiveInitial state, {required bool wide}) {
    final s = S.of(context);
    final live = state.result;
    if (live.isEmpty) {
      return [
        if (state.statuses == CubitStatuses.error)
          DsCard(
            child: DsEmptyState(icon: Symbols.cast_rounded, title: s.lvNoItem, neutral: true),
          )
        else ...const [DsSkeleton(height: 180, radius: 16), SizedBox(height: 16), DsSkeleton(height: 120, radius: 16)],
      ];
    }
    final poll = meetingPolls(meeting).firstWhereOrNull((p) => p.status == PollStatus.open && p.meOptionVote == null);
    final next = live.nextItem;
    final nextIndex = next == null ? -1 : live.items.indexWhere((e) => e.id == next.id);
    return [
      _NowCard(live: live, since: state.fetchedAt),
      if (live.canControl && live.waiting.isNotEmpty) ...[
        const SizedBox(height: 18),
        DsSection(
          title: s.lxQueue(live.waiting.length),
          child: DsRowGroup(
            children: [
              for (final (i, w) in live.waiting.indexed)
                _QueueRow(number: i + 1, speaker: w, since: state.fetchedAt, sending: state.sending),
            ],
          ),
        ),
      ],
      if (!live.canControl && poll != null) ...[
        const SizedBox(height: 18),
        _VoteCard(topic: poll.topic, onVote: actions.onVotes, wide: wide),
      ],
      if (next != null && !wide) ...[
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.lxNext, style: DsText.label.copyWith(color: context.ds.muted)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                nextIndex >= 0 ? '${nextIndex + 1} · ${next.title}' : next.title,
                style: DsText.sub.copyWith(color: context.ds.muted),
              ),
            ),
          ],
        ),
      ],
    ];
  }

  // ------------------------------------------------------------------ bar --

  /// Members: ask for the floor or a point of order; their place in line;
  /// "You have the floor". Leads: pause the item's clock and move on.
  Widget _bar(BuildContext context, MeetingLiveInitial state, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final live = state.result;
    final sending = state.sending;
    final Widget body;

    if (live.canControl) {
      final item = live.currentItem;
      final running = item?.timer.running ?? false;
      final pause = DsButton.secondary(
        label: running ? s.lxPause : s.lxResume,
        icon: running ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
        onPressed: item == null || sending
            ? null
            : () => cubit.setTimer(running ? LiveTimerAction.pause : LiveTimerAction.start),
      );
      final next = DsButton(
        label: s.lxNextItem,
        icon: Symbols.skip_next_rounded,
        onPressed: live.nextItem == null || sending ? null : () => cubit.setCurrentItem(live.nextItem!.id),
      );
      body = Row(
        children: [
          Expanded(child: pause),
          const SizedBox(width: 10),
          Expanded(child: next),
        ],
      );
    } else {
      final mine = live.myRequest;
      if (mine != null && mine.state == SpeakerRequestState.speaking) {
        final limit = mine.limitSeconds;
        body = Row(
          children: [
            DsIcon(Symbols.mic_rounded, color: c.primary, filled: true),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(s.lxYourTurn, style: DsText.rowTitle.copyWith(color: c.ink)),
                  Text(
                    limit > 0 ? s.lxYourTurnSub : s.lxYourTurnNoLimit,
                    style: DsText.rowDetail.copyWith(color: c.muted),
                  ),
                ],
              ),
            ),
            if (limit > 0 && mine.remainingSeconds != null)
              _Clock(seconds: mine.remainingSeconds!, since: state.fetchedAt, running: true),
          ],
        );
      } else if (mine != null && mine.state == SpeakerRequestState.waiting) {
        body = Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    live.myPlace > 0 ? s.lxPlace(live.myPlace) : s.lxRequestSent,
                    style: DsText.rowTitle.copyWith(color: c.ink),
                  ),
                  Text(s.lxPlaceSub, style: DsText.rowDetail.copyWith(color: c.muted)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            DsButton.secondary(
              label: s.mgCancel,
              expand: false,
              onPressed: sending ? null : cubit.withdrawFloor,
            ),
          ],
        );
      } else {
        final order = DsButton.secondary(
          label: s.lxPointOfOrder,
          icon: Symbols.front_hand_rounded,
          onPressed: sending ? null : () => cubit.requestFloor(pointOfOrder: true),
        );
        final ask = wide
            ? DsButton.secondary(
                label: s.lxAsk,
                icon: Symbols.record_voice_over_rounded,
                onPressed: sending ? null : () => cubit.requestFloor(pointOfOrder: false),
              )
            : DsButton(
                label: s.lxAsk,
                icon: Symbols.record_voice_over_rounded,
                onPressed: sending ? null : () => cubit.requestFloor(pointOfOrder: false),
              );
        body = Row(
          children: [
            Expanded(child: order),
            const SizedBox(width: 10),
            Expanded(child: ask),
          ],
        );
      }
    }
    return wide ? body : DsBottomBar(child: body);
  }

  // ------------------------------------------------------------- controls --

  /// The chair's and the secretary's other controls.
  Future<void> _controls(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    final live = cubit.state.result;
    final item = live.currentItem;
    final speaking = live.speaking;
    final acts = <(IconData, String, Future<void> Function())>[
      (Symbols.list_alt_rounded, s.lxPickItem, () => _pickItem(context, cubit)),
      if (item != null) ...[
        (Symbols.add_rounded, s.lxAddMinute, () => cubit.setTimer(LiveTimerAction.addTime, seconds: 60)),
        (Symbols.remove_rounded, s.lxTakeMinute, () => cubit.setTimer(LiveTimerAction.addTime, seconds: -60)),
        (Symbols.restart_alt_rounded, s.lxResetTimer, () => cubit.setTimer(LiveTimerAction.reset)),
        (Symbols.cancel_presentation_rounded, s.lxClearItem, () => cubit.setCurrentItem(null)),
      ],
      if (live.waiting.isNotEmpty) (Symbols.skip_next_rounded, s.lxNextSpeaker, cubit.nextSpeaker),
      if (speaking != null) (Symbols.mic_off_rounded, s.lxEndSpeaker, cubit.endSpeaker),
      (Symbols.timer_rounded, s.lxSpeakerLimit, () => _pickLimit(context, cubit)),
    ];
    final picked = await showDsSheet<Future<void> Function()>(
      context: context,
      title: s.lxControls,
      builder: (context) => DsRowGroup(
        children: [
          for (final (icon, label, go) in acts)
            DsListRow(small: true, icon: icon, title: label, chevron: false, onTap: () => Navigator.pop(context, go)),
        ],
      ),
    );
    await picked?.call();
  }

  Future<void> _pickItem(BuildContext context, MeetingLiveCubit cubit) async {
    final s = S.of(context);
    final live = cubit.state.result;
    final picked = await showDsSheet<String>(
      context: context,
      title: s.lxPickItem,
      builder: (context) => ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .6),
        child: SingleChildScrollView(
          child: DsRowGroup(
            children: [
              for (final (i, item) in live.items.indexed)
                DsListRow(
                  small: true,
                  leading: DsNumberCircle('${i + 1}'),
                  title: item.title,
                  trailing: item.id == live.currentItem?.id
                      ? DsIcon.small(Symbols.check_rounded, color: context.ds.primary)
                      : null,
                  onTap: () => Navigator.pop(context, item.id),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null && picked != live.currentItem?.id) await cubit.setCurrentItem(picked);
  }

  Future<void> _pickLimit(BuildContext context, MeetingLiveCubit cubit) async {
    final s = S.of(context);
    final current = cubit.state.result.speakerLimitSeconds;
    final picked = await showDsSheet<int>(
      context: context,
      title: s.lxSpeakerLimit,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final seconds in const [0, 60, 120, 180, 300, 600])
            DsOption(
              label: seconds == 0 ? s.lxNoLimit : s.mgDurM(seconds ~/ 60),
              selected: seconds == current,
              onTap: () => Navigator.pop(context, seconds),
            ),
        ],
      ),
    );
    if (picked != null && picked != current) await cubit.setSpeakerLimit(picked);
  }
}

// ----------------------------------------------------------------- parts --

/// A clock that ticks locally between live-state refreshes: [seconds] at
/// [since], down by default or up when [countUp]; below zero it turns red.
class _Clock extends StatelessWidget {
  const _Clock({
    required this.seconds,
    required this.since,
    required this.running,
    this.countUp = false,
    this.style,
    this.color,
  });

  final int seconds;
  final DateTime since;
  final bool running;
  final bool countUp;
  final TextStyle? style;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return LiveTicker(
      running: running,
      since: since,
      builder: (context, passed) {
        final value = countUp ? seconds + passed : seconds - passed;
        return Text(
          LiveClockFormat.format(value),
          textDirection: TextDirection.ltr,
          style: (style ?? DsText.rowTitle).copyWith(
            color: value < 0 ? c.live : (color ?? c.ink),
            fontFeatures: DsText.tabular,
          ),
        );
      },
    );
  }
}

/// "● Live · 38 min", counted from the meeting's start.
class _LivePill extends StatelessWidget {
  const _LivePill({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final from = meeting.fromDate?.toLocal();
    return LiveTicker(
      running: true,
      since: DateTime.now(),
      builder: (context, _) {
        final mins = from == null ? -1 : DateTime.now().difference(from).inMinutes;
        return DsPill(
          label: mins < 0 ? s.mgLive : s.lxLiveFor(meetingDuration(context, Duration(minutes: mins))),
          live: true,
        );
      },
    );
  }
}

/// A line on a soft card with one action ("Retry", "Vote now", "Check in").
class _NoteRow extends StatelessWidget {
  const _NoteRow({
    required this.icon,
    required this.text,
    required this.action,
    required this.onTap,
    this.onClose,
    this.warn = false,
  });

  final IconData icon;
  final String text;
  final String action;
  final VoidCallback? onTap;
  final VoidCallback? onClose;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final fg = warn ? c.live : c.primary;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8),
      decoration: BoxDecoration(
        color: warn ? c.liveSoft : c.primarySoft,
        borderRadius: BorderRadius.circular(DsRadius.card),
      ),
      child: Row(
        children: [
          DsIcon(icon, color: fg),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: DsText.sub.copyWith(color: c.ink)),
          ),
          const SizedBox(width: 8),
          if (onTap != null) DsLink(label: action, onTap: onTap!),
          if (onClose != null)
            DsIconButton(
              icon: Symbols.close_rounded,
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: onClose,
            ),
        ],
      ),
    );
  }
}

/// The item on screen and who has the floor: "Item 2 of 7", its title and
/// clock; the speaker's initials, name, "08:42 / 15:00" and the track.
class _NowCard extends StatelessWidget {
  const _NowCard({required this.live, required this.since});

  final MeetingLiveState live;
  final DateTime since;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final item = live.currentItem;
    final index = item == null ? -1 : live.items.indexWhere((e) => e.id == item.id);
    final speaker = live.speaking;
    final me = speaker != null && speaker.partyId == AppProvider.getParty.id;
    return DsCard(
      padding: const EdgeInsets.all(20),
      borderColor: me ? c.primary : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (item == null)
            Text(s.lvNoItem, style: DsText.rowTitle.copyWith(color: c.muted))
          else ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    index >= 0 ? s.lxItemOf(index + 1, live.items.length) : s.lxOnScreen,
                    style: DsText.label.copyWith(color: c.muted),
                  ),
                ),
                _ItemClock(timer: item.timer, since: since),
              ],
            ),
            const SizedBox(height: 4),
            Semantics(
              header: true,
              child: Text(item.title, style: DsText.cardTitle.copyWith(color: c.ink)),
            ),
          ],
          const SizedBox(height: 16),
          Divider(height: 1, thickness: 1, color: c.line),
          const SizedBox(height: 16),
          if (speaker == null)
            Row(
              children: [
                DsIcon(Symbols.mic_off_rounded, color: c.faint),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.lvNobody, style: DsText.rowTitle.copyWith(color: c.ink)),
                      Text(s.lvNobodySub, style: DsText.rowDetail.copyWith(color: c.muted)),
                    ],
                  ),
                ),
              ],
            )
          else
            _Speaker(speaker: speaker, me: me, since: since, fallbackLimit: live.speakerLimitSeconds),
        ],
      ),
    );
  }
}

class _ItemClock extends StatelessWidget {
  const _ItemClock({required this.timer, required this.since});

  final LiveTimer timer;
  final DateTime since;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DsIcon.small(timer.running ? Symbols.timer_rounded : Symbols.pause_circle_rounded, color: c.muted),
        const SizedBox(width: 4),
        _Clock(
          seconds: timer.countsUp ? timer.elapsedSeconds : timer.remainingSeconds,
          since: since,
          running: timer.running,
          countUp: timer.countsUp,
          style: DsText.rowDetail,
          color: c.muted,
        ),
      ],
    );
  }
}

class _Speaker extends StatelessWidget {
  const _Speaker({required this.speaker, required this.me, required this.since, required this.fallbackLimit});

  final LiveSpeaker speaker;
  final bool me;
  final DateTime since;
  final int fallbackLimit;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final limit = speaker.limitSeconds > 0 ? speaker.limitSeconds : fallbackLimit;
    final remaining = speaker.remainingSeconds;
    return LiveTicker(
      running: remaining != null && limit > 0,
      since: since,
      builder: (context, passed) {
        final left = remaining == null ? null : remaining - passed;
        final used = left == null ? null : (limit - left < 0 ? 0 : limit - left);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                DsAvatar(name: speaker.name),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(me ? s.lxYou : speaker.name, style: DsText.rowTitle.copyWith(color: c.ink)),
                      Text(
                        me ? s.lxYourTurn : (speaker.isPointOfOrder ? s.lxPointOfOrder : s.lxSpeakingNow),
                        style: DsText.rowDetail.copyWith(color: me ? c.primary : c.muted),
                      ),
                    ],
                  ),
                ),
                if (used != null && limit > 0)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: LiveClockFormat.format(used)),
                        TextSpan(
                          text: ' / ${LiveClockFormat.format(limit)}',
                          style: TextStyle(fontWeight: FontWeight.w400, color: c.muted),
                        ),
                      ],
                    ),
                    textDirection: TextDirection.ltr,
                    style: DsText.rowTitle.copyWith(
                      color: left != null && left < 0 ? c.live : c.ink,
                      fontFeatures: DsText.tabular,
                    ),
                  ),
              ],
            ),
            if (used != null && limit > 0) ...[
              const SizedBox(height: 16),
              DsProgressTrack(
                value: (used / limit).clamp(0, 1).toDouble(),
                color: left != null && left < 0 ? c.live : null,
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Someone waiting for the floor (leads): give it, or skip or withdraw from the row's sheet.
class _QueueRow extends StatelessWidget {
  const _QueueRow({required this.number, required this.speaker, required this.since, required this.sending});

  final int number;
  final LiveSpeaker speaker;
  final DateTime since;
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<MeetingLiveCubit>();
    return DsListRow(
      small: true,
      leading: DsNumberCircle('$number'),
      title: speaker.name,
      subtitle: speaker.isPointOfOrder ? s.lxPointOfOrder : s.lxWaiting,
      trailing: DsButton.secondary(
        label: s.lxGiveFloor,
        small: true,
        expand: false,
        onPressed: sending ? null : () => cubit.giveFloor(speaker.id),
      ),
      onTap: sending ? null : () => _more(context, cubit),
    );
  }

  Future<void> _more(BuildContext context, MeetingLiveCubit cubit) async {
    final s = S.of(context);
    final picked = await showDsSheet<Future<void> Function()>(
      context: context,
      title: speaker.name,
      builder: (context) => DsRowGroup(
        children: [
          DsListRow(
            small: true,
            icon: Symbols.record_voice_over_rounded,
            title: s.lxGiveFloor,
            chevron: false,
            onTap: () => Navigator.pop(context, () => cubit.giveFloor(speaker.id)),
          ),
          DsListRow(
            small: true,
            icon: Symbols.redo_rounded,
            title: s.lxSkip,
            chevron: false,
            onTap: () => Navigator.pop(context, () => cubit.skipSpeaker(speaker.id)),
          ),
          DsListRow(
            small: true,
            icon: Symbols.person_remove_rounded,
            title: s.lxRemove,
            chevron: false,
            onTap: () => Navigator.pop(context, () => cubit.withdrawFor(speaker.id)),
          ),
        ],
      ),
    );
    await picked?.call();
  }
}

/// "Vote open": the topic and Vote now.
class _VoteCard extends StatelessWidget {
  const _VoteCard({required this.topic, required this.onVote, required this.wide});

  final String topic;
  final VoidCallback? onVote;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return DsCard(
      padding: const EdgeInsets.all(20),
      borderColor: wide ? c.primary : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DsIcon(Symbols.how_to_vote_rounded, color: c.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.lxVoteOpen, style: DsText.label.copyWith(color: c.primary)),
                    const SizedBox(height: 2),
                    Text(
                      topic,
                      style: DsText.body.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: c.ink,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          wide
              ? DsButton(label: s.lxVoteNow, onPressed: onVote)
              : DsButton.secondary(label: s.lxVoteNow, onPressed: onVote),
        ],
      ),
    );
  }
}

/// The agenda on tablets: done, on screen, still to come.
class _AgendaList extends StatelessWidget {
  const _AgendaList({required this.live});

  final MeetingLiveState live;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final current = live.items.indexWhere((e) => e.id == live.currentItem?.id);
    return DsRowGroup(
      children: [
        for (final (i, item) in live.items.indexed)
          Container(
            color: i == current ? c.primarySoft : null,
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                DsIcon.small(
                  i < current
                      ? Symbols.check_circle_rounded
                      : (i == current ? Symbols.play_circle_rounded : Symbols.radio_button_unchecked_rounded),
                  color: i <= current ? c.primary : c.faint,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    '${i + 1} · ${item.title}',
                    style: DsText.sub.copyWith(
                      color: i < current ? c.muted : c.ink,
                      fontWeight: i == current ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/in_app_notification.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/small_widgets.dart';
import 'package:mms/features/absence/ui/widgets/absence_requests_section.dart';
import 'package:mms/features/agenda_request/bloc/my_agenda_requests_cubit/my_agenda_requests_cubit.dart';
import 'package:mms/features/agenda_request/bloc/review_agenda_requests_cubit/review_agenda_requests_cubit.dart';
import 'package:mms/features/agenda_request/ui/widgets/agenda_requests_section.dart';
import 'package:mms/features/agenda_request/ui/widgets/review_requests_section.dart';
import 'package:mms/features/agendas/bloc/add_comment_cubit/add_comment_cubit.dart';
import 'package:mms/features/agendas/data/response/agendas_response.dart';
import 'package:mms/features/agendas/ui/widgets/comment_btn.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_card.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_code_entry.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/decision/ui/widgets/decisions_section.dart';
import 'package:mms/features/hall_service/bloc/hall_services_cubit/hall_services_cubit.dart';
import 'package:mms/features/hall_service/ui/widgets/hall_services_section.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/interest/bloc/meeting_interests_cubit/meeting_interests_cubit.dart';
import 'package:mms/features/interest/ui/widgets/interest_widgets.dart';
import 'package:mms/features/meeting_hub/bloc/meeting_hub_cubit/meeting_hub_cubit.dart';
import 'package:mms/features/meeting_hub/ui/widgets/hub_widgets.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart';
import 'package:mms/features/meetings/bloc/add_absence_cubit/add_absence_cubit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/absent_widget.dart';
import 'package:mms/features/meetings/ui/widgets/discussions_tree.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_screen.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_view.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/ui/widgets/minutes_section.dart';
import 'package:mms/features/quorum/bloc/quorum_cubit/quorum_cubit.dart';
import 'package:mms/features/quorum/ui/widgets/quorum_card.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:mms/features/room/ui/pages/live_kit_page.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/services/pip.dart';

/// The meeting (N4 / TN5). This page keeps the meeting's live wiring (hub
/// messages, the live state, PiP during a call, the secretary's and the
/// chair's data) and hands what to show to [MeetingScreen]. While the
/// meeting runs, the live view sits under the details and the online call
/// in a dock at the bottom.
class MeetingPage extends StatefulWidget {
  const MeetingPage({super.key});

  @override
  State<MeetingPage> createState() => _MeetingPageState();
}

class _MeetingPageState extends State<MeetingPage> with WidgetsBindingObserver {
  MeetingCubit get _meetingCubit => context.read<MeetingCubit>();

  MeetingHubCubit get _hubCubit => context.read<MeetingHubCubit>();

  MeetingLiveCubit get _liveCubit => context.read<MeetingLiveCubit>();

  /// Whether the online call panel is open ("Join" opens it).
  final _callOpen = ValueNotifier(false);

  /// The topic of a vote that was just opened (the toast on the live view).
  String? _voteTopic;
  int _voteSeq = 0;

  /// The live state is followed only while the meeting is running.
  void _syncLive(Meeting meeting) {
    meeting.status == MeetingStatus.running ? _liveCubit.start(meeting.id) : _liveCubit.stop();
    // Outside the live panel, refresh the quorum with every reload (attendance may have changed).
    if (QuorumCard.showsFor(meeting)) context.read<QuorumCubit>().getData(meetingId: meeting.id);
    // Secretary tools.
    if (ReviewRequestsSection.showsFor(meeting)) {
      context.read<ReviewAgendaRequestsCubit>().getData(meetingId: meeting.id);
    }
    if (HallServicesSection.showsFor(meeting)) {
      context.read<HallServicesCubit>().getData(meetingId: meeting.id, hallId: meeting.hallId);
    }
    if (MinutesSection.showsFor(meeting)) {
      context.read<MinutesCubit>().getData(
        minuteId: meeting.minutes.effectiveId,
        isLead: meeting.callerMembershipType?.isLead ?? false,
      );
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
    PipService.init();
    // The call may already be connected when the page opens (the room is app-wide).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncPip(context.read<RoomCubit>().state);
    });
  }

  /// PiP is armed only while this page is open and the online call is connected.
  Future<void> _syncPip(RoomInitial room) async {
    final shouldArm = room.result.connectionState.isConnected;
    if (shouldArm == PipService.isArmed) return;
    shouldArm ? await PipService.arm() : await PipService.disarm();
    if (mounted) setState(() {}); // back-button behaviour depends on it
  }

  @override
  void dispose() {
    InAppNotification.hide();
    PipService.disarm();
    _callOpen.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case .paused:
        // Keep live updates while the call can run in PiP; otherwise the OS
        // would drop the socket anyway, so close it and resync on resume.
        if (!PipService.isArmed) await _hubCubit.pause();
      case .resumed:
        await _hubCubit.resume();
      default:
        break;
    }
  }

  void _openVotes() => context.pushNamed(RouteName.votes, extra: _meetingCubit);

  Future<void> _checkIn(Meeting m) async {
    final cubit = _meetingCubit;
    await context.pushNamed(RouteName.checkIn, queryParameters: {RouteParam.id: m.id});
    if (mounted) cubit.getData(newData: true);
  }

  Future<bool> _sendAbsence(Meeting m, String reason) async {
    final s = S.of(context);
    final ok = await context.read<AddAbsenceCubit>().addAbsence(meetingId: m.id, comment: reason);
    if (ok && mounted) NoteMessage.showSuccessSnackBar(message: s.mgAbsSent, context: context);
    return ok;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MeetingCubit, MeetingInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) {
            AppProvider.setMeeting = state.result;
            _syncLive(state.result);
          },
        ),
        BlocListener<AddAbsenceCubit, AddAbsenceInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) {
            context.read<MeetingCubit>().getData(newData: true);
          },
        ),
        // Arm / disarm PiP with the online call.
        BlocListener<RoomCubit, RoomInitial>(listener: (context, state) => _syncPip(state)),
        // Live update received: apply it and show an in-app banner.
        BlocListener<MeetingHubCubit, MeetingHubInitial>(
          listenWhen: (p, c) => p.messageId != c.messageId && c.lastMessage != null,
          listener: (context, state) {
            final message = state.lastMessage!;
            if (message.event == SocketEvents.liveStateUpdated) {
              _liveCubit.onLiveUpdated();
              return;
            }
            _meetingCubit.applyHubMessage(message);
            // While the meeting runs, an opened vote shows on the live view.
            if (message.event == SocketEvents.pollStatusUpdated &&
                _meetingCubit.state.result.status == MeetingStatus.running &&
                int.tryParse('${message.data['status']}') == 1) {
              setState(() {
                _voteTopic = '${message.data['topic'] ?? ''}';
                _voteSeq++;
              });
              return;
            }
            showHubNotification(context, message);
          },
        ),
        // Reconnected / resumed: refetch what was missed.
        BlocListener<MeetingHubCubit, MeetingHubInitial>(
          listenWhen: (p, c) => p.resyncId != c.resyncId,
          listener: (context, state) {
            _meetingCubit.getData(newData: true);
            _liveCubit.getData();
            context.read<MeetingInterestsCubit>().getData();
            context.read<MyAgendaRequestsCubit>().getData();
          },
        ),
      ],
      child: BlocBuilder<RoomCubit, RoomInitial>(
        builder: (context, _) => BlocBuilder<MeetingCubit, MeetingInitial>(
          builder: (context, state) {
            final m = state.result;
            if (state.loading && m.id.isEmpty) return const _MeetingSkeleton();
            return _screen(context, m, state.loading);
          },
        ),
      ),
    );
  }

  Widget _screen(BuildContext context, Meeting m, bool loading) {
    final running = m.status == MeetingStatus.running;
    final done = meetingIsDone(m);
    final role = m.callerMembershipType;
    final me = m.attendeesList.firstWhereOrNull((e) => e.partyId == AppProvider.getParty.id);
    final committee = context.watch<MyCommitteesCubit>().state.result.firstWhereOrNull((e) => e.id == m.committeeId);
    final quorum = context.watch<QuorumCubit>().state.result;
    final mine = context.watch<MyAgendaRequestsCubit>().state.result;
    final review = context.watch<ReviewAgendaRequestsCubit>().state;
    final tools =
        CheckInCodeEntry.showsFor(m) ||
        ReviewRequestsSection.showsFor(m) ||
        AbsenceRequestsSection.showsFor(m) ||
        HallServicesSection.showsFor(m);
    final toolsBadge = (role?.isSecretary ?? false)
        ? review.pendingCount
        : m.absenceRequests.where((e) => e.absenceStatus == AbsenceStatus.pending).length;
    final minutesPath = m.minutes.media?.savedPath ?? '';
    final joinable = m.mode != MeetingMode.inPerson && (m.mode != null || m.onlineMeetingUrl.isNotEmpty);

    return MeetingScreen(
      meeting: m,
      committee: committee,
      loading: loading,
      onRefresh: () => _meetingCubit.getData(newData: true),
      quorumMet: !done || quorum.isEmpty || !quorum.hasRule ? null : (quorum.recordedMet ?? quorum.met),
      leaveBlocked: PipService.canEnter,
      requestsCount: mine.length,
      showRequests: AgendaRequestsSection.canPropose(m) || mine.isNotEmpty,
      showTools: tools,
      toolsBadge: tools ? toolsBadge : 0,
      showQuorum: QuorumCard.showsFor(m) && !done,
      showRecords: DecisionsSection.showsFor(m) || MinutesSection.showsFor(m),
      checkedInAt: me?.checkedInAt,
      canCheckIn: CheckInCard.showsFor(m),
      canJoin: joinable,
      canShowQr: CheckInCodeEntry.showsFor(m),
      canAbsence: AbsentWidget.showsFor(m),
      live: running
          ? LiveView(
              meeting: m,
              toast: _voteTopic == null
                  ? null
                  : LiveVoteToast(
                      key: ValueKey(_voteSeq),
                      topic: _voteTopic!,
                      onVote: () {
                        setState(() => _voteTopic = null);
                        _openVotes();
                      },
                      onDone: () => setState(() => _voteTopic = null),
                    ),
            )
          : null,
      dock: running ? _VideoCall(open: _callOpen) : null,
      actions: MeetingActions(
        onCheckIn: () => _checkIn(m),
        onJoin: running ? () => _callOpen.value = true : null,
        onShowQr: () => context.pushNamed(RouteName.checkInCode, queryParameters: {RouteParam.id: m.id}),
        onVotes: _openVotes,
        onAbsence: (reason) => _sendAbsence(m, reason),
        onOpenFile: LauncherHelper.openPage,
        onDownloadMinutes: minutesPath.isEmpty ? null : () => LauncherHelper.openPage(minutesPath),
        onLeave: () async {
          if (!PipService.canEnter) return false;
          return PipService.enter();
        },
      ),
      partBuilder: (context, part) => _part(context, m, part),
    );
  }

  Widget _part(BuildContext context, Meeting m, MeetingPart part) {
    final s = S.of(context);
    Widget empty(IconData icon, String title) => DsCard(
      child: DsEmptyState(icon: icon, title: title),
    );
    switch (part.kind) {
      case MeetingPartKind.item:
        return _AgendaItemPart(
          agenda: part.agenda!,
          number: part.number,
          canDeclare: m.status != MeetingStatus.archived && m.status != MeetingStatus.canceled,
        );
      case MeetingPartKind.records:
        final parts = [
          if (DecisionsSection.showsFor(m)) DecisionsSection(meeting: m),
          if (MinutesSection.showsFor(m)) MinutesSection(meeting: m),
        ];
        if (parts.isEmpty) return empty(Symbols.gavel_rounded, s.mgNoRecords);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: parts);
      case MeetingPartKind.tools:
        final parts = [
          if (CheckInCodeEntry.showsFor(m)) CheckInCodeEntry(meeting: m),
          if (ReviewRequestsSection.showsFor(m)) ReviewRequestsSection(meeting: m),
          if (AbsenceRequestsSection.showsFor(m)) AbsenceRequestsSection(meeting: m),
          if (HallServicesSection.showsFor(m)) HallServicesSection(meeting: m),
        ];
        if (parts.isEmpty) return empty(Symbols.tune_rounded, s.mgNoTools);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, p) in parts.indexed) ...[if (i > 0) const SizedBox(height: 16), p],
          ],
        );
      case MeetingPartKind.requests:
        return AgendaRequestsSection(meeting: m);
      case MeetingPartKind.discussions:
        return DiscussionsTree(discussions: m.discussions);
      case MeetingPartKind.quorum:
        return QuorumCard(meeting: m);
    }
  }
}

/// An agenda item opened from the list: its time, notes and sub-items, the
/// user's comment and the comment and conflict-of-interest actions.
class _AgendaItemPart extends StatelessWidget {
  const _AgendaItemPart({required this.agenda, required this.number, required this.canDeclare});

  final Agenda agenda;
  final String number;
  final bool canDeclare;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final from = agenda.fromDate?.toLocal();
    final to = agenda.toDate?.toLocal();
    final time = [
      if (from != null) homeDate(from, 'HH:mm', 'en'),
      if (to != null) homeDate(to, 'HH:mm', 'en'),
    ].join(' – ');
    return BlocBuilder<AddCommentCubit, AddCommentInitial>(
      buildWhen: (p, n) => n.done,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DsNumberCircle(number),
              const SizedBox(width: 14),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(agenda.title, style: DsText.cardTitle.copyWith(color: c.ink)),
                ),
              ),
            ],
          ),
          if (time.isNotEmpty) ...[
            const SizedBox(height: 16),
            DsInfoLine(icon: Symbols.schedule_rounded, text: time, textDirection: TextDirection.ltr),
          ],
          if (agenda.description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(agenda.description, style: DsText.body.copyWith(color: c.ink2)),
          ],
          if (agenda.childrenItems.isNotEmpty) ...[
            const SizedBox(height: 20),
            DsSectionHeader(s.mgSubItems),
            const SizedBox(height: 12),
            DsRowGroup(
              children: [
                for (final (i, sub) in agenda.childrenItems.indexed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(
                              '$number.${i + 1}',
                              textDirection: TextDirection.ltr,
                              style: DsText.label.copyWith(color: c.muted, fontFeatures: DsText.tabular),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                sub.title,
                                style: DsText.body.copyWith(color: c.ink, fontWeight: FontWeight.w500),
                              ),
                            ),
                            CommentBtn(agenda: sub, number: '$number.${i + 1}', deep: 1),
                          ],
                        ),
                        if (sub.myComment case final mine?) CommentBubble(text: mine.text),
                        InterestAction(agenda: sub, number: '$number.${i + 1}', canDeclare: canDeclare),
                      ],
                    ),
                  ),
              ],
            ),
          ],
          if (agenda.myComment case final mine?) ...[const SizedBox(height: 16), CommentBubble(text: mine.text)],
          const SizedBox(height: 16),
          DsCard(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
            child: Row(
              children: [
                if (agenda.comments.isNotEmpty) ...[
                  Text(s.mgCommentsN(agenda.comments.length), style: DsText.rowDetail.copyWith(color: c.muted)),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: InterestAction(agenda: agenda, number: number, canDeclare: canDeclare),
                ),
                CommentBtn(agenda: agenda, number: number),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoCall extends StatefulWidget {
  const _VideoCall({required this.open});

  /// Shared with the page so the pass's "Join" can open the panel.
  final ValueNotifier<bool> open;

  @override
  State<_VideoCall> createState() => _VideoCallState();
}

class _VideoCallState extends State<_VideoCall> {
  bool get isOpen => widget.open.value;

  set isOpen(bool v) => widget.open.value = v;

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    widget.open.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant _VideoCall oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.open != widget.open) {
      oldWidget.open.removeListener(_changed);
      widget.open.addListener(_changed);
    }
  }

  @override
  void dispose() {
    widget.open.removeListener(_changed);
    super.dispose();
  }

  /// Status chip of the online panel, derived from the room state only.
  (String, McTone) _status(BuildContext context, RoomInitial room) {
    final s = S.of(context);
    final local = room.result.localParticipant;
    if (!room.result.connectionState.isConnected || local == null) return (s.lvNotConnected, McTone.muted);
    if (local.permissions.isSuspend) return (s.lvSuspended, McTone.warn);
    if (!local.permissions.canPublish) return (s.lvListenOnly, McTone.warn);
    return (s.lvConnected, McTone.ok);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return BlocBuilder<MeetingCubit, MeetingInitial>(
      builder: (context, state) {
        // The chair and the secretary get the host token (mute, remove, share).
        final isHost = state.result.callerMembershipType?.isLead ?? false;

        return BlocBuilder<RoomCubit, RoomInitial>(
          builder: (context, room) {
            final connected = room.result.connectionState.isConnected;
            final inCall = connected ? room.result.remoteParticipants.length + 1 : 0;
            final (label, tone) = _status(context, room);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!isOpen)
                  // Collapsed: the dark dock (`.dock6`).
                  SafeArea(
                    top: false,
                    minimum: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
                        decoration: BoxDecoration(
                          color: c.hero,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: c.shadowLg,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(color: c.heroChip, borderRadius: BorderRadius.circular(14)),
                              alignment: Alignment.center,
                              child: McIcon(Symbols.videocam_rounded, color: c.heroInk, fill: true),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  DrawableText(
                                    text: s.lvOnline,
                                    size: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: c.heroInk,
                                    maxLines: 1,
                                  ),
                                  DrawableText(
                                    text: connected ? s.lvInCall(inCall) : s.lvNotJoined,
                                    size: 12,
                                    color: c.heroMuted,
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Material(
                              color: c.heroBtn,
                              borderRadius: BorderRadius.circular(99),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(99),
                                onTap: () => setState(() => isOpen = true),
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      McIcon(
                                        connected ? Symbols.open_in_full_rounded : Symbols.video_call_rounded,
                                        size: 18,
                                        color: c.heroBtnInk,
                                      ),
                                      const SizedBox(width: 6),
                                      DrawableText(
                                        text: connected ? s.lvOpen : (isHost ? s.lvJoinHost : s.lvJoin),
                                        size: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: c.heroBtnInk,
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
                  )
                else
                  // Open: collapse, title and the call's state.
                  Container(
                    padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 16, 4),
                    decoration: BoxDecoration(
                      color: c.surf,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                      boxShadow: c.shadowLg,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: s.lvCollapse,
                          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                          onPressed: () => setState(() => isOpen = false),
                          icon: McIcon(Symbols.keyboard_arrow_down_rounded, color: c.ink2),
                        ),
                        Expanded(
                          child: DrawableText(
                            text: s.lvOnline,
                            size: 15.5,
                            fontWeight: FontWeight.w700,
                            color: c.ink,
                            maxLines: 1,
                          ),
                        ),
                        Flexible(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            alignment: WrapAlignment.end,
                            children: [
                              if (isHost) McChip(s.lvHost, tone: McTone.p, icon: Symbols.star_rounded),
                              if (connected)
                                McChip(s.lvInCall(inCall), tone: McTone.muted, icon: Symbols.group_rounded),
                              McChip(label, tone: tone, dot: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                // The LiveKit panel stays mounted (same as before) and shows itself when open.
                Container(
                  color: c.surf,
                  padding: isOpen ? const EdgeInsets.fromLTRB(16, 4, 16, 16) : EdgeInsets.zero,
                  child: LiveKitPage(
                    isOpen: isOpen,
                    link: state.result.onlineMeetingUrl,
                    token: state.result.joinToken,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _MeetingSkeleton extends StatelessWidget {
  const _MeetingSkeleton();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.ds.bg,
      appBar: const DsTopBar(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        children: const [
          Align(alignment: AlignmentDirectional.centerStart, child: DsSkeleton(width: 140, height: 28, radius: 999)),
          SizedBox(height: 14),
          DsSkeleton(height: 28),
          SizedBox(height: 8),
          DsSkeleton(width: 160, height: 16),
          SizedBox(height: 24),
          DsSkeleton(height: 18),
          SizedBox(height: 12),
          DsSkeleton(height: 18),
          SizedBox(height: 24),
          DsSkeleton(height: 48, radius: 12),
          SizedBox(height: 20),
          DsSkeleton(height: 300, radius: 16),
        ],
      ),
    );
  }
}

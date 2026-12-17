import 'package:collection/collection.dart';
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
import 'package:mms/features/decision/bloc/decision_reservation_cubit/decision_reservation_cubit.dart';
import 'package:mms/features/hall_service/bloc/hall_services_cubit/hall_services_cubit.dart';
import 'package:mms/features/hall_service/ui/widgets/hall_services_section.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/interest/bloc/meeting_interests_cubit/meeting_interests_cubit.dart';
import 'package:mms/features/interest/ui/widgets/interest_widgets.dart';
import 'package:mms/features/meeting_hub/bloc/meeting_hub_cubit/meeting_hub_cubit.dart';
import 'package:mms/features/meeting_hub/ui/widgets/hub_widgets.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_screen.dart';
import 'package:mms/features/meetings/bloc/add_absence_cubit/add_absence_cubit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/absent_widget.dart';
import 'package:mms/features/meetings/ui/widgets/discussions_tree.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_screen.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_view.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/ui/widgets/records_screen.dart';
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

  /// Phones: whether the online call covers the live screen ("Join" opens it).
  bool _callOpen = false;

  /// While the meeting runs, back on the live screen shows the meeting's details.
  bool _details = false;

  /// The topic of a vote that was just opened (the toast on the live view).
  String? _voteTopic;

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
    if (RecordsScreen.hasMinutes(meeting)) {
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

  /// The meeting's votes, or one of them straight away.
  void _openVotes([String? pollId]) => context.pushNamed(
    RouteName.votes,
    queryParameters: {RouteParam.id: ?pollId},
    extra: _meetingCubit,
  );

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
            if (m.status != MeetingStatus.running) return _screen(context, m, state.loading);
            return _running(context, m, state.loading);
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
      recordsBuilder: RecordsScreen.showsFor(m) ? (context, onBack) => _records(context, m, onBack) : null,
      checkedInAt: me?.checkedInAt,
      canCheckIn: CheckInCard.showsFor(m),
      canJoin: joinable,
      canShowQr: CheckInCodeEntry.showsFor(m),
      canAbsence: AbsentWidget.showsFor(m),
      live: running ? _BackToLive(onTap: () => setState(() => _details = false)) : null,
      actions: MeetingActions(
        onCheckIn: () => _checkIn(m),
        onJoin: running ? _openCall : null,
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

  void _openCall() => setState(() {
    _details = false;
    _callOpen = true;
  });

  /// "Live · 38 min" for the call's header.
  String? _liveFor(Meeting m) {
    final from = m.fromDate?.toLocal();
    if (from == null) return null;
    final mins = DateTime.now().difference(from).inMinutes;
    return mins < 0 ? null : meetingDuration(context, Duration(minutes: mins));
  }

  LiveKitPage _call(Meeting m, {required bool open, bool pane = false}) => LiveKitPage(
    isOpen: open,
    pane: pane,
    link: m.onlineMeetingUrl,
    token: m.joinToken,
    title: m.title,
    live: _liveFor(m),
    onMinimize: () => setState(() => _callOpen = false),
  );

  /// The running meeting: the live screen (N5, TN6) with the call, or the
  /// details. The call stays mounted so its permission listener keeps working.
  Widget _running(BuildContext context, Meeting m, bool loading) {
    final wide = DsLayout.isWide(context);
    final joinable = m.mode != MeetingMode.inPerson && (m.mode != null || m.onlineMeetingUrl.isNotEmpty);
    final connected = context.watch<RoomCubit>().state.result.connectionState.isConnected;
    final hub = context.watch<MeetingHubCubit>().state.status;
    final me = m.attendeesList.firstWhereOrNull((e) => e.partyId == AppProvider.getParty.id);
    final paneCall = wide && !_details && joinable;
    final Widget body = _details
        ? _screen(context, m, loading)
        : LiveScreen(
            meeting: m,
            offline: hub == HubStatus.disconnected,
            callConnected: connected,
            callPane: paneCall ? _call(m, open: true, pane: true) : null,
            showQr: CheckInCodeEntry.showsFor(m) && (m.callerMembershipType?.isSecretary ?? false),
            checkIn: CheckInCard.showsFor(m) && me?.checkedInAt == null,
            voteTopic: _voteTopic,
            actions: LiveActions(
              onBack: () => setState(() => _details = true),
              onVotes: () {
                setState(() => _voteTopic = null);
                // Straight to the vote when only one is waiting.
                final waiting = meetingPolls(m).where((p) => p.status == PollStatus.open && p.meOptionVote == null);
                _openVotes(waiting.length == 1 ? waiting.first.id : null);
              },
              onCheckIn: () => _checkIn(m),
              onShowQr: () => context.pushNamed(RouteName.checkInCode, queryParameters: {RouteParam.id: m.id}),
              onOpenCall: joinable && !wide ? _openCall : null,
              onRetry: _hubCubit.retry,
              onDismissVote: () => setState(() => _voteTopic = null),
            ),
          );
    if (paneCall) return body;
    final open = _callOpen && !wide && !_details;
    return PopScope(
      canPop: !open,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && open) setState(() => _callOpen = false);
      },
      child: Stack(
        children: [
          Positioned.fill(child: body),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !open,
              child: _call(m, open: open),
            ),
          ),
        ],
      ),
    );
  }

  /// The minutes (approve, reject) and the decisions (reserve, withdraw).
  Widget _records(BuildContext context, Meeting m, VoidCallback onBack) {
    final minutes = context.read<MinutesCubit>();
    final decisions = context.read<DecisionReservationCubit>();

    Future<bool> reload(Future<bool> saved) async {
      if (!await saved) return false;
      if (mounted) _meetingCubit.getData(newData: true);
      return true;
    }

    return BlocBuilder<MinutesCubit, MinutesInitial>(
      builder: (context, state) => BlocBuilder<DecisionReservationCubit, DecisionReservationInitial>(
        builder: (context, reservation) => RecordsScreen(
          meeting: m,
          minutes: state,
          busyDecisionId: reservation.busyId,
          onBack: onBack,
          onRefresh: () => _meetingCubit.getData(newData: true),
          actions: RecordsActions(
            onApprove: () => minutes.answer(isApproved: true),
            onReject: (reason) => minutes.answer(isApproved: false, reason: reason),
            onReserve: (d, reason) => reload(decisions.reserve(d.id, reason: reason)),
            onWithdraw: (d) => reload(decisions.withdraw(d.id)),
            onOpenFile: LauncherHelper.openPage,
          ),
        ),
      ),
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

/// While the meeting runs, on its details: back to the live screen.
class _BackToLive extends StatelessWidget {
  const _BackToLive({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return DsRowGroup(
      children: [
        DsListRow(
          leading: const DsPulseDot(),
          title: s.lxBackToLive,
          subtitle: s.lxBackToLiveSub,
          titleColor: c.live,
          onTap: onTap,
        ),
      ],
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

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/in_app_notification.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/agenda_request/bloc/my_agenda_requests_cubit/my_agenda_requests_cubit.dart';
import 'package:mms/features/agenda_request/bloc/review_agenda_requests_cubit/review_agenda_requests_cubit.dart';
import 'package:mms/features/agenda_request/ui/widgets/review_requests_section.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/hall_service/bloc/hall_services_cubit/hall_services_cubit.dart';
import 'package:mms/features/hall_service/ui/widgets/hall_services_section.dart';
import 'package:mms/features/interest/bloc/meeting_interests_cubit/meeting_interests_cubit.dart';
import 'package:mms/features/meeting_hub/bloc/meeting_hub_cubit/meeting_hub_cubit.dart';
import 'package:mms/features/meeting_hub/ui/widgets/hub_widgets.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart';
import 'package:mms/features/meetings/bloc/add_absence_cubit/add_absence_cubit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_pass.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_tabs.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/ui/widgets/minutes_section.dart';
import 'package:mms/features/quorum/bloc/quorum_cubit/quorum_cubit.dart';
import 'package:mms/features/quorum/ui/widgets/quorum_card.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:mms/features/room/ui/pages/live_kit_page.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/services/pip.dart';

/// The meeting (S5): the band with the title, committee and state, the
/// "pass" on its edge (date, time, place, mode, countdown and the role's
/// actions), then tabs that stay on top while scrolling. Before and during
/// the meeting: agenda, people, files, votes (and the lead tools); after
/// it: decisions, minutes, agenda and people. While it runs (S6) the band
/// shows the live state and the clock, the live view takes the pass's
/// place, and the online call sits in a dock at the bottom.
class MeetingPage extends StatefulWidget {
  const MeetingPage({super.key});

  @override
  State<MeetingPage> createState() => _MeetingPageState();
}

class _MeetingPageState extends State<MeetingPage> with WidgetsBindingObserver {
  MeetingCubit get _meetingCubit => context.read<MeetingCubit>();

  MeetingHubCubit get _hubCubit => context.read<MeetingHubCubit>();

  MeetingLiveCubit get _liveCubit => context.read<MeetingLiveCubit>();

  /// The tab the user picked (null: the first tab of the meeting's state).
  MeetingTab? _tab;

  /// Whether the online call panel is open (the pass's "Join" opens it).
  final _callOpen = ValueNotifier(false);

  final _tabsKey = GlobalKey();

  /// The topic of a vote that was just opened (the toast on the live view).
  String? _voteTopic;
  int _voteSeq = 0;

  /// Shows [tab] and scrolls the page so the tabs sit on top.
  void _goTo(MeetingTab tab) {
    HapticFeedback.selectionClick();
    setState(() => _tab = tab);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _tabsKey.currentContext;
      if (ctx == null || !ctx.mounted) return;
      Scrollable.ensureVisible(
        ctx,
        duration: MediaQuery.disableAnimationsOf(ctx) ? Duration.zero : const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    });
  }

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
        builder: (context, state) {
          return PopScope(
            // During a call, back minimises the meeting into PiP instead of leaving it.
            canPop: !PipService.canEnter,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;
              final entered = await PipService.enter();
              if (!entered && context.mounted) Navigator.of(context).pop(result);
            },
            child: Scaffold(
              backgroundColor: context.mc.bg,
              body: BlocBuilder<MeetingCubit, MeetingInitial>(
                builder: (context, state) {
                  final item = state.result;
                  if (state.loading && item.id.isEmpty) return const _MeetingSkeleton();
                  final isRunning = item.status == MeetingStatus.running;
                  final all = meetingTabsFor(item);
                  // Tablet: people and files sit in a column beside the tabs.
                  final wide = context.wide;
                  final side = wide
                      ? [
                          for (final t in const [MeetingTab.people, MeetingTab.files])
                            if (all.contains(t)) t,
                        ]
                      : const <MeetingTab>[];
                  final tabs = [
                    for (final t in all)
                      if (!side.contains(t)) t,
                  ];
                  final tab = _tab != null && tabs.contains(_tab) ? _tab! : tabs.first;
                  final pad = wide ? 24.0 : McLayout.gutter(context);
                  final quorum = QuorumCard.showsFor(item);

                  return Stack(
                    children: [
                      RefreshWidget(
                        onRefresh: () => context.read<MeetingCubit>().getData(newData: true),
                        isLoading: state.loading,
                        child: CustomScrollView(
                          slivers: [
                            SliverToBoxAdapter(
                              child: McOverlap(
                                overlap: 42,
                                top: _band(item),
                                bottom: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: wide ? 24 : 16),
                                  child: isRunning
                                      ? LiveView(
                                          meeting: item,
                                          toast: _voteTopic == null
                                              ? null
                                              : LiveVoteToast(
                                                  key: ValueKey(_voteSeq),
                                                  topic: _voteTopic!,
                                                  onVote: () {
                                                    setState(() => _voteTopic = null);
                                                    _goTo(MeetingTab.votes);
                                                  },
                                                  onDone: () => setState(() => _voteTopic = null),
                                                ),
                                        )
                                      : McRise(
                                          step: 3,
                                          child: MeetingPass(
                                            meeting: item,
                                            tabs: tabs,
                                            onTab: _goTo,
                                            onJoin: () => _callOpen.value = true,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            // While it runs, the live view has its own quorum ring.
                            if (quorum && !isRunning)
                              SliverPadding(
                                padding: EdgeInsets.fromLTRB(pad, 6, pad, 0),
                                sliver: SliverToBoxAdapter(child: QuorumCard(meeting: item)),
                              ),
                            if (isRunning) const SliverToBoxAdapter(child: SizedBox(height: 6)),
                            McStickyTabs(
                              label: S.of(context).mtSections,
                              child: KeyedSubtree(
                                key: _tabsKey,
                                child: McTabs(
                                  index: tabs.indexOf(tab),
                                  onChanged: (i) {
                                    HapticFeedback.selectionClick();
                                    setState(() => _tab = tabs[i]);
                                  },
                                  items: [for (final t in tabs) meetingTabItem(context, item, t)],
                                ),
                              ),
                            ),
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(
                                pad,
                                0,
                                pad,
                                MediaQuery.paddingOf(context).bottom + (isRunning ? 120 : 28),
                              ),
                              sliver: SliverToBoxAdapter(
                                child: _withSide(
                                  item,
                                  side,
                                  AnimatedSwitcher(
                                    duration: MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 260),
                                    transitionBuilder: (child, a) => FadeTransition(
                                      opacity: a,
                                      child: SlideTransition(
                                        position: Tween(begin: const Offset(0, .03), end: Offset.zero).animate(a),
                                        child: child,
                                      ),
                                    ),
                                    layoutBuilder: (current, previous) => Stack(
                                      alignment: Alignment.topCenter,
                                      children: [...previous, ?current],
                                    ),
                                    child: KeyedSubtree(
                                      key: ValueKey(tab),
                                      child: MeetingTabPanel(meeting: item, tab: tab),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isRunning)
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: _VideoCall(open: _callOpen),
                        ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  /// The tab's panel, with [side] panels in a column beside it on a tablet.
  Widget _withSide(Meeting item, List<MeetingTab> side, Widget panel) {
    if (side.isEmpty) return panel;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: McTwoColumns(
        gap: 20,
        start: panel,
        end: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, t) in side.indexed) ...[
              if (i > 0) const SizedBox(height: 18),
              Builder(
                builder: (context) {
                  final info = meetingTabItem(context, item, t);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        McTile(info.icon, size: McTileSize.sm),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DrawableText(
                            text: info.label,
                            size: 16,
                            fontWeight: FontWeight.w700,
                            color: context.mc.ink,
                          ),
                        ),
                        if ((info.count ?? 0) > 0) McCount(info.count!, tone: McTone.p),
                      ],
                    ),
                  );
                },
              ),
              MeetingTabPanel(meeting: item, tab: t),
            ],
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- band --

  Widget _band(Meeting item) {
    final c = context.mc;
    final role = item.callerMembershipType;
    final (_, strong) = c.tone(role == null ? McTone.p : committeeTone(role));
    final (_, statusIcon, statusLabel) = meetingStatusChip(context, item, DateTime.now());
    final running = item.status == MeetingStatus.running;
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (running)
            McHeroBar(title: S.of(context).lvTitle, actions: const [LiveHubChip()])
          else
            McHeroBar(title: S.of(context).meeting),
          const SizedBox(height: 12),
          Row(
            children: [
              McRise(
                step: 1,
                pop: true,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: c.surf,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [BoxShadow(color: Color(0x2E000000), offset: Offset(0, 10), blurRadius: 22)],
                  ),
                  alignment: Alignment.center,
                  child: McIcon(
                    role == null ? Symbols.event_rounded : committeeIcon(role),
                    size: 30,
                    color: strong,
                    fill: true,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: McRise(
                  step: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: DrawableText(
                          text: item.title,
                          size: 21,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (running)
                        LiveBandPill(committee: item.committeeName)
                      else
                        McGlassPill(
                          items: [
                            if (item.committeeName.isNotEmpty) (Symbols.groups_rounded, item.committeeName),
                            (statusIcon, statusLabel),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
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
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        McOverlap(
          overlap: 42,
          top: McHeroBand(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                McHeroBar(title: S.of(context).meeting),
                const SizedBox(height: 12),
                const SizedBox(height: 64),
              ],
            ),
          ),
          bottom: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: McSkel(height: 380, radius: 26),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: Column(
            children: [
              McSkel(height: 96, radius: 24),
              SizedBox(height: 14),
              McSkel(height: 120, radius: 20),
              SizedBox(height: 10),
              McSkel(height: 120, radius: 20),
            ],
          ),
        ),
      ],
    );
  }
}

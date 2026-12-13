import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/home/ui/widgets/bottom_nav_widget.dart';
import 'package:mms/features/home/ui/widgets/home_cards.dart';
import 'package:mms/features/home/ui/widgets/home_header.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The Home tab (S2): the band with the greeting, three counters on its
/// edge, the next meeting (today, live or the next one), what needs the
/// user and their committees. Pull down to refresh everything.
class HomeTab extends StatefulWidget {
  const HomeTab({super.key, required this.onCalendar, required this.onSettings});

  /// Switch to the Calendar tab.
  final VoidCallback onCalendar;

  /// Switch to the Settings tab.
  final VoidCallback onSettings;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final _cardKey = GlobalKey();

  void _refresh() {
    context.read<MyCommitteesCubit>().getData(newData: true);
    context.read<MeetingsCubit>().getData(newData: true);
    context.read<NotificationsCubit>().getData(newData: true);
    context.read<LoggedPartyCubit>().getData(newData: true);
  }

  /// Opens a meeting, growing it out of the card when the card is on screen.
  void _openMeeting(String id, {bool fromCard = false}) {
    Rect? rect;
    if (fromCard) {
      final box = _cardKey.currentContext?.findRenderObject() as RenderBox?;
      if (box != null && box.hasSize) rect = box.localToGlobal(Offset.zero) & box.size;
    }
    context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: id}, extra: rect);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
      builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
        builder: (context, meetingsState) {
          final data = _HomeData(
            committees: committeesState.result,
            meetings: meetingsState.result,
            myId: AppProvider.getParty.id,
          );
          final loading = committeesState.loading || meetingsState.loading;
          final firstLoad = committeesState.loading && committeesState.result.isEmpty;
          final empty = !firstLoad && committeesState.result.isEmpty;
          return RefreshWidget(
            onRefresh: _refresh,
            isLoading: loading,
            child: ListView(
              padding: EdgeInsets.only(bottom: homeNavBarSpace + 8),
              children: [
                McOverlap(
                  overlap: 48,
                  top: HomeHeader(empty: empty),
                  bottom: Padding(
                    padding: EdgeInsets.symmetric(horizontal: _side),
                    child: empty ? _emptyBody() : _counters(data, firstLoad),
                  ),
                ),
                if (!empty) ...[
                  const SizedBox(height: 16),
                  if (firstLoad) const _Skeleton() else ..._sections(data),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  /// Side padding: wider on a tablet page.
  double get _side => context.wide ? 24 : 16;

  Widget _counters(_HomeData data, bool loading) {
    final s = S.of(context);
    return McRise(
      step: 3,
      child: McCounterRow(
        children: [
          McCounterCard(
            icon: Symbols.event_rounded,
            value: loading ? 0 : data.todayCount,
            label: s.homeStatToday,
            onTap: widget.onCalendar,
          ),
          McCounterCard(
            icon: Symbols.pending_actions_rounded,
            value: loading ? 0 : data.todos(context, _openMeeting).length,
            label: s.homeStatWaiting,
            tone: McTone.s,
            delay: const Duration(milliseconds: 100),
          ),
          McCounterCard(
            icon: Symbols.groups_rounded,
            value: data.committees.length,
            label: s.homeStatCommittees,
            tone: McTone.a,
            onTap: () => context.pushNamed(RouteName.myCommittees),
            delay: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  List<Widget> _sections(_HomeData data) {
    final c = context.mc;
    final s = S.of(context);
    final next = data.nextMeeting;
    final todos = data.todos(context, _openMeeting);
    Widget pad(Widget w) => Padding(padding: EdgeInsets.symmetric(horizontal: _side), child: w);
    final attention = [
      McRise(
        step: 5,
        child: HomeSectionHeader(
          icon: Symbols.notifications_active_rounded,
          title: s.homeAttention,
          color: c.s,
          count: todos.length,
        ),
      ),
      const SizedBox(height: 10),
    ];
    final committees = [
      McRise(
        step: 6,
        child: HomeSectionHeader(
          icon: Symbols.groups_rounded,
          title: s.homeMyCommittees,
          count: data.committees.length,
          countTone: McTone.p,
          action: s.homeCalendar,
          onAction: widget.onCalendar,
        ),
      ),
      const SizedBox(height: 10),
      for (var i = 0; i < data.committees.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: McRise(step: 7 + i, child: _committee(data, data.committees[i], i)),
        ),
    ];
    if (context.wide) {
      // Tablet: the meeting across, then what's waiting beside the committees.
      return [
        if (next != null)
          pad(
            McRise(
              step: 4,
              child: KeyedSubtree(
                key: _cardKey,
                child: HomeMeetingCard(
                  meeting: next.$1,
                  kind: next.$2,
                  onOpen: () => _openMeeting(next.$1.id, fromCard: true),
                  onCheckIn: () => context.pushNamed(RouteName.checkIn, queryParameters: {RouteParam.id: next.$1.id}),
                  onCalendar: widget.onCalendar,
                ),
              ),
            ),
          ),
        const SizedBox(height: 22),
        pad(
          McTwoColumns(
            gap: 22,
            start: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...attention,
                if (todos.isEmpty) const McRise(step: 6, child: HomeCaughtUp()) else HomeTodoList(items: todos),
              ],
            ),
            end: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: committees),
          ),
        ),
      ];
    }
    return [
      if (next != null)
        pad(
          McRise(
            step: 4,
            child: KeyedSubtree(
              key: _cardKey,
              child: HomeMeetingCard(
                meeting: next.$1,
                kind: next.$2,
                onOpen: () => _openMeeting(next.$1.id, fromCard: true),
                onCheckIn: () => context.pushNamed(RouteName.checkIn, queryParameters: {RouteParam.id: next.$1.id}),
                onCalendar: widget.onCalendar,
              ),
            ),
          ),
        ),
      const SizedBox(height: 20),
      pad(
        McRise(
          step: 5,
          child: HomeSectionHeader(
            icon: Symbols.notifications_active_rounded,
            title: s.homeAttention,
            color: c.s,
            count: todos.length,
          ),
        ),
      ),
      const SizedBox(height: 10),
      if (todos.isEmpty) pad(const McRise(step: 6, child: HomeCaughtUp())) else HomeTodoCarousel(items: todos),
      const SizedBox(height: 20),
      pad(
        McRise(
          step: 6,
          child: HomeSectionHeader(
            icon: Symbols.groups_rounded,
            title: s.homeMyCommittees,
            count: data.committees.length,
            countTone: McTone.p,
            action: s.homeCalendar,
            onAction: widget.onCalendar,
          ),
        ),
      ),
      const SizedBox(height: 10),
      for (var i = 0; i < data.committees.length; i++)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: McRise(step: 7 + i, child: _committee(data, data.committees[i], i)),
        ),
    ];
  }

  Widget _committee(_HomeData data, Committee item, int i) {
    final year = data.yearOf(item.id);
    return HomeCommitteeCard(
      name: item.name,
      role: item.member.membershipType,
      members: item.members.length,
      tone: committeeTone(item.member.membershipType),
      held: year.$1,
      total: year.$2,
      next: data.nextOf(item.id),
      onTap: () {
        AppProvider.setCommittee = item;
        context.pushNamed(RouteName.committeePage, queryParameters: {RouteParam.id: item.id});
      },
    );
  }

  Widget _emptyBody() {
    return HomeEmptyCommittees(
      onRefresh: _refresh,
      onProfile: () => context.pushNamed(RouteName.profile),
      onNotifications: widget.onSettings,
    );
  }
}

/// What Home shows, worked out from the meetings and committees already
/// loaded for the user.
class _HomeData {
  _HomeData({required this.committees, required List<Meeting> meetings, required this.myId})
      : meetings = meetings.where((m) => m.status != MeetingStatus.canceled).toList();

  final List<Committee> committees;
  final List<Meeting> meetings;
  final String myId;
  final DateTime now = DateTime.now();

  static const _open = {MeetingStatus.planned, MeetingStatus.scheduled};

  bool _sameDay(DateTime? d) => d != null && DateUtils.isSameDay(d.toLocal(), now);

  int get todayCount => meetings.where((m) => _sameDay(m.fromDate)).length;

  /// The meeting the card shows: the one running now, else the next one
  /// today, else the next one after today.
  (Meeting, HomeMeetingKind)? get nextMeeting {
    final live = meetings.where((m) => m.status == MeetingStatus.running).firstOrNull;
    if (live != null) return (live, HomeMeetingKind.live);
    final ahead = meetings
        .where((m) => _open.contains(m.status) && m.fromDate != null)
        .where((m) => (m.toDate ?? m.fromDate!).toLocal().isAfter(now))
        .toList()
      ..sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
    if (ahead.isEmpty) return null;
    final first = ahead.first;
    return (first, _sameDay(first.fromDate) ? HomeMeetingKind.today : HomeMeetingKind.upcoming);
  }

  late final _byCommittee = CommitteeMeetings(meetings);

  /// This year's meetings of a committee: (held, all).
  (int, int) yearOf(String committeeId) => _byCommittee.year(committeeId);

  DateTime? nextOf(String committeeId) => _byCommittee.next(committeeId);

  /// Open votes and the user's unfinished tasks.
  List<HomeTodo> todos(BuildContext context, void Function(String id) open) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final list = <HomeTodo>[];
    for (final m in meetings) {
      if (m.status == MeetingStatus.archived) continue;
      final votes = m.polls.where((p) => p.status == PollStatus.open).length;
      if (votes > 0) {
        list.add(
          HomeTodo(
            icon: Symbols.how_to_vote_rounded,
            tone: McTone.a,
            type: s.homeMeetingVote,
            title: s.homeVotesOpen(votes),
            sub: [m.title, m.committeeName].where((e) => e.isNotEmpty).join(' · '),
            due: m.fromDate == null ? '' : DateFormat('d MMM, HH:mm', lang).format(m.fromDate!.toLocal()),
            action: s.homeVote,
            urgent: true,
            onTap: () => open(m.id),
          ),
        );
      }
    }
    for (final m in meetings) {
      for (final t in m.tasks) {
        final status = MeetingTaskStatus.fromIndex(t.taskStatus);
        if (status != MeetingTaskStatus.onHold && status != MeetingTaskStatus.inProgress) continue;
        if (!t.memberTasks.any((e) => e.party?.id == myId)) continue;
        final due = t.dueDate?.toLocal();
        list.add(
          HomeTodo(
            icon: Symbols.task_alt_rounded,
            tone: McTone.warn,
            type: s.homeTask,
            title: t.name.isNotEmpty ? t.name : t.description,
            sub: [t.meetingName.isNotEmpty ? t.meetingName : m.title, m.committeeName].where((e) => e.isNotEmpty).join(' · '),
            due: due == null ? s.homeNoDue : s.homeDue(DateFormat('d MMM', lang).format(due)),
            action: s.homeOpen,
            urgent: due != null && due.difference(now).inDays < 2,
            onTap: () => open(m.id),
          ),
        );
      }
    }
    return list;
  }
}

/// Grey placeholders while Home loads for the first time.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          McCard(
            roomy: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                McSkel(width: 90, height: 22, radius: 99),
                SizedBox(height: 12),
                McSkel(height: 16),
                SizedBox(height: 8),
                McSkel(width: 180, height: 14),
                SizedBox(height: 16),
                McSkel(height: 56, radius: 17),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (var i = 0; i < 2; i++) ...[
            McCard(
              roomy: true,
              child: Row(
                children: const [
                  McSkel(width: 40, height: 40, radius: 12),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [McSkel(height: 14), SizedBox(height: 8), McSkel(width: 120, height: 12)],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

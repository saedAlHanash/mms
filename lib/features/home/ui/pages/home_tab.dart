import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The Home tab (N2, TN2): today's date and the greeting, the next meeting
/// (live, today or the next one), what needs the user and, on tablets, the
/// week. A new member with no committees gets the welcome instead. Pull
/// down to refresh everything.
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

  void _checkIn(String id) => context.pushNamed(RouteName.checkIn, queryParameters: {RouteParam.id: id});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
      builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
        builder: (context, meetingsState) {
          final data = HomeData(
            committees: committeesState.result,
            meetings: meetingsState.result,
            myId: AppProvider.getParty.id,
          );
          final firstLoad = committeesState.loading && committeesState.result.isEmpty;
          final empty = !firstLoad && committeesState.result.isEmpty;
          final wide = DsLayout.isWide(context);
          final top = MediaQuery.paddingOf(context).top;
          return ColoredBox(
            color: context.ds.bg,
            child: RefreshWidget(
              onRefresh: _refresh,
              isLoading: committeesState.loading || meetingsState.loading,
              child: ListView(
                padding: wide ? EdgeInsets.fromLTRB(32, top + 28, 32, 28) : EdgeInsets.fromLTRB(20, top + 20, 20, 24),
                children: wide ? _tablet(data, firstLoad, empty) : _phone(data, firstLoad, empty),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _phone(HomeData data, bool firstLoad, bool empty) {
    const gap = SizedBox(height: 28);
    return [
      _Header(empty: empty),
      gap,
      if (firstLoad)
        const _Skeleton()
      else if (empty)
        ..._empty()
      else ...[
        if (_meeting(data, wide: false) case final meeting?) ...[meeting, gap],
        _needs(data),
      ],
    ];
  }

  List<Widget> _tablet(HomeData data, bool firstLoad, bool empty) {
    final start = firstLoad
        ? [const _Skeleton()]
        : empty
        ? _empty()
        : [
            if (_meeting(data, wide: true) case final meeting?) ...[meeting, const SizedBox(height: 24)],
            _needs(data),
          ];
    return [
      _Header(empty: empty, wide: true),
      const SizedBox(height: 24),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 135,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: start),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 100,
            child: _Week(
              meetings: firstLoad ? const [] : data.week,
              onOpen: _openMeeting,
              onCalendar: widget.onCalendar,
            ),
          ),
        ],
      ),
    ];
  }

  /// The meeting section, or null when nothing is coming up.
  Widget? _meeting(HomeData data, {required bool wide}) {
    final next = data.nextMeeting;
    if (next == null) return null;
    final s = S.of(context);
    final (meeting, kind) = next;
    final card = KeyedSubtree(
      key: _cardKey,
      child: kind == HomeCardKind.upcoming
          ? _UpcomingCard(meeting: meeting, onOpen: () => _openMeeting(meeting.id, fromCard: true))
          : _MeetingCard(
              meeting: meeting,
              live: kind == HomeCardKind.live,
              wide: wide,
              now: data.now,
              onOpen: () => _openMeeting(meeting.id, fromCard: true),
              onCheckIn: () => _checkIn(meeting.id),
            ),
    );
    return DsSection(
      title: kind == HomeCardKind.live ? s.hmNowH : s.hmNextH,
      gap: wide ? 10 : 12,
      child: card,
    );
  }

  Widget _needs(HomeData data) {
    final s = S.of(context);
    final tasks = data.tasks(s, Localizations.localeOf(context).languageCode);
    if (tasks.isEmpty) {
      return DsSection(
        title: s.hmNeeds,
        child: DsCard(
          child: DsEmptyState(
            icon: Symbols.task_alt_rounded,
            title: s.hmCaughtT,
            message: s.hmCaughtS,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          ),
        ),
      );
    }
    return DsSection(
      title: s.hmNeedsCount(tasks.length),
      action: DsLink(label: s.hmSeeAll, onTap: () => context.pushNamed(RouteName.notifications)),
      child: DsCard(
        child: DsRowGroup(
          children: [
            for (final t in tasks.take(3))
              DsListRow(icon: t.icon, title: t.title, subtitle: t.sub, onTap: () => _openMeeting(t.meetingId)),
          ],
        ),
      ),
    );
  }

  /// A new member: what Home will show once a secretary adds them, and two
  /// things to do meanwhile.
  List<Widget> _empty() {
    final s = S.of(context);
    return [
      DsCard(
        child: DsEmptyState(
          icon: Symbols.diversity_3_rounded,
          title: s.hmEmptyT,
          message: s.hmEmptyS,
          action: DsButton.secondary(
            label: s.hmRefresh,
            icon: Symbols.refresh_rounded,
            small: true,
            expand: false,
            onPressed: _refresh,
          ),
        ),
      ),
      const SizedBox(height: 28),
      DsSection(
        title: s.hmWaitH,
        child: DsCard(
          child: DsRowGroup(
            children: [
              DsListRow(
                icon: Symbols.badge_rounded,
                title: s.hmProfileT,
                subtitle: s.hmProfileS,
                onTap: () => context.pushNamed(RouteName.profile),
              ),
              DsListRow(
                icon: Symbols.notifications_rounded,
                title: s.hmNotifT,
                subtitle: s.hmNotifS,
                onTap: widget.onSettings,
              ),
            ],
          ),
        ),
      ),
    ];
  }
}

/// Today's date (Gregorian and Hijri), the greeting and, on phones, the bell.
class _Header extends StatelessWidget {
  const _Header({required this.empty, this.wide = false});

  /// No committees yet: "Welcome" instead of the time of day.
  final bool empty;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    return BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
      builder: (context, _) {
        final party = AppProvider.getParty;
        final first = party.firstName.trim().isNotEmpty ? party.firstName.trim() : party.name.trim();
        final now = DateTime.now();
        final greet = empty
            ? s.hmWelcome(first)
            : now.hour < 12
            ? s.hmGoodMorning(first)
            : now.hour < 17
            ? s.hmGoodAfternoon(first)
            : s.hmGoodEvening(first);
        final text = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              homeToday(now, lang, long: wide),
              style: (wide ? DsText.sub : DsText.rowDetail).copyWith(color: c.muted),
            ),
            SizedBox(height: wide ? 2 : 4),
            Semantics(
              header: true,
              child: Text(
                greet,
                style: (wide ? DsText.tabletTitle : DsText.screenTitle.copyWith(height: 1.25)).copyWith(color: c.ink),
              ),
            ),
          ],
        );
        // Tablets have the bell on the rail.
        if (wide) return text;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: text),
            const SizedBox(width: 12),
            BlocBuilder<NotificationsCubit, NotificationsInitial>(
              builder: (context, state) => DsIconButton(
                icon: Symbols.notifications_rounded,
                tooltip: s.hmNotifNew(state.unreadCount),
                dot: state.unreadCount > 0,
                onPressed: () => context.pushNamed(RouteName.notifications),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The next meeting today, or the one running now (with the live border).
class _MeetingCard extends StatelessWidget {
  const _MeetingCard({
    required this.meeting,
    required this.live,
    required this.wide,
    required this.now,
    required this.onOpen,
    required this.onCheckIn,
  });

  final Meeting meeting;
  final bool live;
  final bool wide;
  final DateTime now;
  final VoidCallback onOpen;
  final VoidCallback onCheckIn;

  String _startsIn(S s) {
    final from = meeting.fromDate?.toLocal();
    if (from == null) return s.hmToday;
    final minutes = from.difference(now).inMinutes;
    if (minutes <= 0) return s.hmStartingNow;
    if (minutes < 60) return s.hmStartsInMin(minutes);
    return s.hmStartsInHours(minutes ~/ 60);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final from = meeting.fromDate?.toLocal();
    final time = homeTimeRange(meeting);
    final place = homeMeetingPlace(meeting);
    final sub = wide && meeting.agendaItems.isNotEmpty ? '$place · ${s.hmItems(meeting.agendaItems.length)}' : place;
    final checkIn = !live && homeCanCheckIn(meeting);
    final join = homeCanJoin(meeting);

    final buttons = <Widget>[
      if (live) DsButton(label: s.hmOpenMeeting, onPressed: onOpen),
      if (checkIn) DsButton(label: s.hmCheckIn, icon: Symbols.qr_code_scanner_rounded, onPressed: onCheckIn),
      if (join)
        DsButton(
          label: s.hmJoin,
          icon: Symbols.videocam_rounded,
          kind: live || checkIn ? DsButtonKind.secondary : DsButtonKind.primary,
          onPressed: onOpen,
        ),
    ];

    return DsCard(
      padding: EdgeInsets.all(wide ? 24 : 20),
      borderColor: live ? c.live : null,
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (live)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: DsPill(
                label: s.hmLiveFor(from == null ? 0 : math.max(0, now.difference(from).inMinutes)),
                live: true,
              ),
            )
          else
            // Wraps under the pill with long words or large text.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                DsPill(label: _startsIn(s), icon: Symbols.schedule_rounded),
                if (time.isNotEmpty)
                  Text(
                    time,
                    textDirection: TextDirection.ltr,
                    style: (wide ? DsText.sub.copyWith(fontSize: 15, fontWeight: FontWeight.w600) : DsText.sub)
                        .copyWith(color: c.muted, fontFeatures: DsText.tabular),
                  ),
              ],
            ),
          SizedBox(height: wide ? 18 : 16),
          Text(
            meeting.title,
            style: DsText.cardTitle.copyWith(fontSize: wide ? 22 : 19, height: 1.3, color: c.ink),
          ),
          if (sub.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(sub, style: (wide ? DsText.body : DsText.sub).copyWith(color: c.muted)),
          ],
          if (wide && meeting.attendeesList.isNotEmpty) ...[
            const SizedBox(height: 18),
            _Faces(names: [for (final a in meeting.attendeesList) a.fullName]),
          ],
          if (buttons.isNotEmpty) ...[
            SizedBox(height: wide ? 18 : 16),
            Row(
              children: [
                for (final (i, b) in buttons.indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: b),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Up to five invitees' initials, overlapping, and how many are invited.
class _Faces extends StatelessWidget {
  const _Faces({required this.names});

  final List<String> names;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final shown = names.take(5).toList();
    return Row(
      children: [
        ExcludeSemantics(
          child: SizedBox(
            width: 32 + (shown.length - 1) * 18,
            height: 32,
            child: Stack(
              children: [
                for (final (i, name) in shown.indexed)
                  PositionedDirectional(
                    start: i * 18.0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: c.surface, spreadRadius: 2)],
                      ),
                      child: DsAvatar(name: name, size: 32),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(S.of(context).hmInvited(names.length), style: DsText.rowDetail.copyWith(color: c.muted)),
        ),
      ],
    );
  }
}

/// The next meeting when none is today: the date tile, the title and when.
class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({required this.meeting, required this.onOpen});

  final Meeting meeting;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final from = meeting.fromDate!.toLocal();
    final sub = [
      homeDate(from, 'EEE d MMM', lang),
      homeDate(from, 'HH:mm', 'en'),
      if (meeting.callerMembershipType == MembershipType.chair) s.hmYouChair else meeting.committeeName,
    ].where((e) => e.isNotEmpty).join(' · ');
    return DsCard(
      onTap: onOpen,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 52,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(color: c.primarySoft, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Text(
                  homeDate(from, 'MMM', lang),
                  style: DsText.small.copyWith(fontWeight: FontWeight.w600, color: c.primary),
                ),
                Text(
                  '${from.day}',
                  style: DsText.stat.copyWith(
                    fontSize: 20,
                    height: 1.1,
                    color: c.primary,
                    fontFeatures: DsText.tabular,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meeting.title, style: DsText.rowTitle.copyWith(color: c.ink)),
                const SizedBox(height: 2),
                Text(sub, style: DsText.rowDetail.copyWith(color: c.muted)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          DsIcon(Symbols.chevron_right_rounded, color: c.faint),
        ],
      ),
    );
  }
}

/// Tablet: the meetings of the next seven days and the way to the calendar.
class _Week extends StatelessWidget {
  const _Week({required this.meetings, required this.onOpen, required this.onCalendar});

  final List<Meeting> meetings;
  final void Function(String id) onOpen;
  final VoidCallback onCalendar;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final today = DateTime.now();
    return DsSection(
      title: s.hmWeekH,
      gap: 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DsCard(
            child: meetings.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(s.hmWeekEmpty, style: DsText.rowDetail.copyWith(color: c.muted)),
                  )
                : DsRowGroup(
                    children: [
                      for (final m in meetings.take(6))
                        Builder(
                          builder: (context) {
                            final from = m.fromDate!.toLocal();
                            final color = DateUtils.isSameDay(from, today) ? c.primary : c.ink;
                            return DsListRow(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              chevron: false,
                              onTap: () => onOpen(m.id),
                              leading: SizedBox(
                                width: 44,
                                child: Column(
                                  children: [
                                    Text(
                                      homeDate(from, 'EEE', lang),
                                      style: DsText.small.copyWith(fontWeight: FontWeight.w600, color: color),
                                    ),
                                    Text(
                                      '${from.day}',
                                      style: DsText.stat.copyWith(
                                        fontSize: 20,
                                        height: 1.2,
                                        color: color,
                                        fontFeatures: DsText.tabular,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              title: m.title,
                              subtitle: [
                                homeDate(from, 'HH:mm', 'en'),
                                m.committeeName,
                              ].where((e) => e.isNotEmpty).join(' · '),
                            );
                          },
                        ),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          DsButton.secondary(label: s.hmOpenCal, icon: Symbols.calendar_month_rounded, onPressed: onCalendar),
        ],
      ),
    );
  }
}

/// Grey placeholders while Home loads for the first time.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(alignment: AlignmentDirectional.centerStart, child: DsSkeleton(width: 110)),
        const SizedBox(height: 12),
        const DsCard(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DsSkeleton(width: 140, height: 28, radius: 999),
              SizedBox(height: 16),
              DsSkeleton(height: 20),
              SizedBox(height: 8),
              DsSkeleton(width: 200),
              SizedBox(height: 16),
              DsSkeleton(height: 52, radius: 14),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Align(alignment: AlignmentDirectional.centerStart, child: DsSkeleton(width: 90)),
        const SizedBox(height: 12),
        DsCard(
          child: Column(
            children: [
              for (var i = 0; i < 3; i++)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      DsSkeleton(width: 24, height: 24),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [DsSkeleton(), SizedBox(height: 8), DsSkeleton(width: 160, height: 12)],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/home/ui/widgets/bottom_nav_widget.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/calendar_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Home "Calendar" tab (S4): all the user's meetings, filtered by committee.
class CalenderScreen extends StatelessWidget {
  const CalenderScreen({super.key});

  @override
  Widget build(BuildContext context) => const _CalendarView(committeeId: null);
}

/// One committee's calendar, opened from its page. Its [MeetingsCubit] is
/// already filtered to the committee.
class CalenderMeetingPage extends StatelessWidget {
  const CalenderMeetingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = context.read<MeetingsCubit>().state.filterRequest.filters['committeeId']?.val.toString() ?? '';
    return Scaffold(backgroundColor: context.mc.bg, body: _CalendarView(committeeId: id));
  }
}

class _CalendarView extends StatefulWidget {
  const _CalendarView({required this.committeeId});

  /// Null on the Calendar tab.
  final String? committeeId;

  @override
  State<_CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<_CalendarView> {
  late DateTime _day = calDay(DateTime.now());
  late DateTime _month = DateTime(_day.year, _day.month);

  /// The chosen committee on the tab; null shows all.
  String? _filter;

  bool get _tab => widget.committeeId == null;

  void _show(DateTime day) => setState(() {
        _day = calDay(day);
        _month = DateTime(day.year, day.month);
      });

  void _moveMonth(int by) => setState(() => _month = DateTime(_month.year, _month.month + by));

  /// Each committee keeps one colour: its place among the user's committees.
  Color _colorOf(String committeeId, List<Committee> committees) {
    final c = context.mc;
    final palette = [c.pBright, c.a, c.s, c.ok, c.warn, c.pIco, c.bad];
    final i = committees.indexWhere((e) => e.id == committeeId);
    return palette[(i < 0 ? 0 : i) % palette.length];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
      builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
        builder: (context, state) {
          final committees = committeesState.result;
          final all = state.result.where((m) => m.fromDate != null).toList();
          final shown = _tab && _filter != null ? all.where((m) => m.committeeId == _filter).toList() : all;

          final byDay = <DateTime, List<Meeting>>{};
          for (final m in shown) {
            (byDay[calDay(m.fromDate!.toLocal())] ??= []).add(m);
          }
          for (final list in byDay.values) {
            list.sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
          }
          List<Color> dots(DateTime d) =>
              (byDay[calDay(d)] ?? const <Meeting>[]).map((m) => _colorOf(m.committeeId, committees)).toSet().toList();

          final now = DateTime.now();
          final upcoming = shown.where((m) => m.fromDate!.toLocal().isAfter(now) && m.status != MeetingStatus.canceled).toList()
            ..sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
          final next = upcoming.firstOrNull;
          final dayList = byDay[_day] ?? const <Meeting>[];
          final firstLoad = state.loading && state.result.isEmpty;
          final day = firstLoad
              ? const Column(children: [McSkel(height: 110, radius: 20), SizedBox(height: 10), McSkel(height: 110, radius: 20)])
              : dayList.isEmpty
                  ? McRise(
                      key: ValueKey('empty$_day'),
                      step: 3,
                      child: CalEmptyDay(
                        day: _day,
                        next: next,
                        onNext: next == null ? null : () => _show(next.fromDate!.toLocal()),
                      ),
                    )
                  : _agenda(dayList, committees);

          if (context.wide) {
            // Tablet: the month beside the chosen day's meetings.
            return RefreshWidget(
              isLoading: state.loading,
              onRefresh: () => context.read<MeetingsCubit>().getData(newData: true),
              child: ListView(
                padding: EdgeInsets.only(bottom: _tab ? homeNavBarSpace + 8 : MediaQuery.paddingOf(context).bottom + 24),
                children: [
                  McOverlap(
                    overlap: 40,
                    top: _band(committees, all, next),
                    bottom: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: McTwoColumns(
                        gap: 22,
                        startFlex: 100,
                        endFlex: 100,
                        start: McRise(step: 2, child: _monthCard(dots, committees, all)),
                        end: Padding(padding: const EdgeInsets.only(top: 56), child: day),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: () => context.read<MeetingsCubit>().getData(newData: true),
            child: ListView(
              padding: EdgeInsets.only(bottom: _tab ? homeNavBarSpace + 8 : MediaQuery.paddingOf(context).bottom + 24),
              children: [
                McOverlap(
                  overlap: 40,
                  top: _band(committees, all, next),
                  bottom: Padding(
                    padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
                    child: McRise(step: 2, child: _monthCard(dots, committees, all)),
                  ),
                ),
                const SizedBox(height: 18),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
                  child: firstLoad
                      ? const Column(children: [McSkel(height: 110, radius: 20), SizedBox(height: 10), McSkel(height: 110, radius: 20)])
                      : dayList.isEmpty
                          ? McRise(
                              key: ValueKey('empty$_day'),
                              step: 3,
                              child: CalEmptyDay(
                                day: _day,
                                next: next,
                                onNext: next == null ? null : () => _show(next.fromDate!.toLocal()),
                              ),
                            )
                          : _agenda(dayList, committees),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _band(List<Committee> committees, List<Meeting> all, Meeting? next) {
    final s = S.of(context);
    final c = context.mc;
    final top = MediaQuery.paddingOf(context).top;
    final today = _TodayChip(onTap: () => _show(DateTime.now()));
    if (!_tab) {
      final name = committees.where((e) => e.id == widget.committeeId).firstOrNull?.name;
      return McHeroBand(
        padding: EdgeInsets.fromLTRB(16, top + 6, 16, 58),
        child: McHeroBar(title: s.calCommitteeTitle, subtitle: name, actions: [today]),
      );
    }
    final filters = [
      CalFilter(id: null, label: s.cmtAll, icon: Symbols.apps_rounded, color: c.btn, count: all.length),
      for (final cm in committees)
        CalFilter(
          id: cm.id,
          label: cm.name,
          icon: committeeIcon(cm.member.membershipType),
          color: _colorOf(cm.id, committees),
          count: all.where((m) => m.committeeId == cm.id).length,
        ),
    ];
    return McHeroBand(
      padding: EdgeInsets.fromLTRB(16, top + 6, 16, 58),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        header: true,
                        child: DrawableText(text: s.navCalendar, size: 22, fontWeight: FontWeight.w800, color: c.heroInk),
                      ),
                      const SizedBox(height: 2),
                      DrawableText(
                        text: s.calSub(committees.length),
                        size: 12.5,
                        fontWeight: FontWeight.w500,
                        color: c.heroMuted,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
                McGlassButton(
                  icon: Symbols.event_rounded,
                  tooltip: s.calGoTo,
                  onTap: () => _goTo(next),
                ),
                const SizedBox(width: 8),
                today,
              ],
            ),
          ),
          if (committees.length > 1) ...[
            const SizedBox(height: 14),
            McRise(
              step: 1,
              child: CalFilterTrack(
                items: filters,
                selected: _filter,
                onChanged: (id) => setState(() => _filter = id),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _goTo(Meeting? next) async {
    final state = context.read<MeetingsCubit>().state;
    final committees = context.read<MyCommitteesCubit>().state.result;
    final days = <DateTime, Set<String>>{};
    for (final m in state.result) {
      if (m.fromDate == null || (_filter != null && m.committeeId != _filter)) continue;
      (days[calDay(m.fromDate!.toLocal())] ??= {}).add(m.committeeId);
    }
    final picked = await showCalGoToSheet(
      context,
      initial: _day,
      dots: (d) => (days[calDay(d)] ?? const <String>{}).map((id) => _colorOf(id, committees)).toList(),
      nextMeeting: next?.fromDate?.toLocal(),
    );
    if (picked != null && mounted) _show(picked);
  }

  Future<void> _chooseMonth(List<Committee> committees, List<Meeting> all) async {
    final months = <int, Set<String>>{};
    for (final m in all) {
      final d = m.fromDate!.toLocal();
      (months[d.year * 12 + d.month] ??= {}).add(m.committeeId);
    }
    final ids = {for (final s in months.values) ...s};
    final picked = await showCalMonthSheet(
      context,
      initial: _month,
      dots: (y, m) => (months[y * 12 + m] ?? const <String>{}).map((id) => _colorOf(id, committees)).toList(),
      legend: [
        for (final cm in committees)
          if (ids.contains(cm.id) && (_tab || cm.id == widget.committeeId)) (name: cm.name, color: _colorOf(cm.id, committees)),
      ],
    );
    if (picked == null || !mounted) return;
    final today = DateTime.now();
    // Land on today in this month, else the first day.
    _show(picked.year == today.year && picked.month == today.month ? today : picked);
  }

  Widget _monthCard(CalDots dots, List<Committee> committees, List<Meeting> all) {
    final c = context.mc;
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.line),
        boxShadow: c.isDark
            ? const [
                BoxShadow(color: Color(0x80000000), offset: Offset(0, 1), blurRadius: 2),
                BoxShadow(color: Color(0x6B000000), offset: Offset(0, 16), blurRadius: 36),
              ]
            : const [BoxShadow(color: Color(0x1F101828), offset: Offset(0, 18), blurRadius: 40)],
      ),
      child: Column(
        children: [
          CalMonthBar(
            month: _month,
            onPrev: () => _moveMonth(-1),
            onNext: () => _moveMonth(1),
            onTitle: () => _chooseMonth(committees, all),
          ),
          const SizedBox(height: 8),
          CalMonthGrid(
            month: _month,
            selected: _day,
            dots: dots,
            onPick: _show,
            onSwipe: _moveMonth,
          ),
        ],
      ),
    );
  }

  Widget _agenda(List<Meeting> list, List<Committee> committees) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final label = DateFormat('EEE d MMM', lang).format(_day);
    final title = DateUtils.isSameDay(_day, DateTime.now()) ? s.calDayToday(label) : label;
    return Column(
      key: ValueKey('agenda$_day'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        McRise(
          step: 3,
          child: CommitteeSectionHeader(icon: Symbols.event_note_rounded, title: title, count: list.length),
        ),
        const SizedBox(height: 10),
        for (var i = 0; i < list.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: McRise(
              step: 4 + i,
              child: CalAgendaCard(
                meeting: list[i],
                color: _colorOf(list[i].committeeId, committees),
                showCommittee: _tab,
                onTap: (rect) => context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: list[i].id}, extra: rect),
              ),
            ),
          ),
      ],
    );
  }
}

/// "Today" on the band: a glass chip with the icon.
class _TodayChip extends StatelessWidget {
  const _TodayChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: 44,
          child: Center(
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: Colors.white.withValues(alpha: .22)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const McIcon(Symbols.today_rounded, size: 16, color: Colors.white),
                  const SizedBox(width: 5),
                  DrawableText(text: S.of(context).today, size: 12.5, fontWeight: FontWeight.w700, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

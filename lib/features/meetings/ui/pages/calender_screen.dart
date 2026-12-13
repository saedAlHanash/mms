import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/hijri.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// The Calendar tab (N7, TN4): the month, with a dot (or the titles, on
/// tablets) on days that have meetings, and the chosen day's meetings.
/// Filter by committee; tap the month to pick another.
class CalenderScreen extends StatelessWidget {
  const CalenderScreen({super.key});

  @override
  Widget build(BuildContext context) => const CalendarView();
}

/// One committee's meetings, opened from its page. Its [MeetingsCubit] is
/// already filtered to the committee.
class CalenderMeetingPage extends StatelessWidget {
  const CalenderMeetingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = context.read<MeetingsCubit>().state.filterRequest.filters['committeeId']?.val.toString() ?? '';
    return Scaffold(
      backgroundColor: context.ds.bg,
      appBar: const DsTopBar(),
      body: CalendarView(committeeId: id),
    );
  }
}

class CalendarView extends StatefulWidget {
  const CalendarView({super.key, this.committeeId, this.today});

  /// Null on the Calendar tab.
  final String? committeeId;

  /// For tests; defaults to now.
  final DateTime? today;

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  late final DateTime _today = _dateOnly(widget.today ?? DateTime.now());
  late DateTime _day = _today;
  late DateTime _month = DateTime(_today.year, _today.month);

  /// Committees the user hid with the filter.
  final Set<String> _hidden = {};

  bool get _tab => widget.committeeId == null;

  String get _lang => Localizations.localeOf(context).languageCode;

  void _show(DateTime day) => setState(() {
    _day = _dateOnly(day);
    _month = DateTime(day.year, day.month);
  });

  void _moveMonth(int by) => setState(() => _month = DateTime(_month.year, _month.month + by));

  void _refresh() => context.read<MeetingsCubit>().getData(newData: true);

  void _open(Meeting m) => context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: m.id});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
      builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
        builder: (context, state) {
          final committees = committeesState.result;
          final shown = state.result.where((m) => m.fromDate != null && !_hidden.contains(m.committeeId)).toList();
          final byDay = <DateTime, List<Meeting>>{};
          for (final m in shown) {
            (byDay[_dateOnly(m.fromDate!.toLocal())] ??= []).add(m);
          }
          for (final list in byDay.values) {
            list.sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
          }
          final data = _Data(
            committees: committees,
            byDay: byDay,
            loading: state.loading && state.result.isEmpty,
            busy: state.loading,
          );
          return DsLayout.isWide(context) ? _tablet(data) : _phone(data);
        },
      ),
    );
  }

  // ------------------------------------------------------------- shared --

  /// The days on screen: whole weeks from Sunday.
  List<DateTime> _cells() {
    final first = DateTime(_month.year, _month.month);
    final lead = first.weekday % 7;
    final count = DateUtils.getDaysInMonth(_month.year, _month.month);
    final weeks = ((lead + count) / 7).ceil();
    return [for (var i = 0; i < weeks * 7; i++) DateTime(_month.year, _month.month, 1 - lead + i)];
  }

  String _monthTitle() => homeDate(_month, 'MMMM y', _lang);

  String _dayTitle({required bool long}) => homeDate(_day, long || _lang == 'ar' ? 'EEEE d MMMM' : 'EEE d MMM', _lang);

  String _dayLabel(DateTime d, bool has) {
    final label = homeDate(d, 'd MMMM', _lang);
    return has ? S.of(context).clHasMeetings(label) : label;
  }

  List<String> _weekdays({required bool long}) {
    final s = S.of(context);
    if (long && _lang == 'ar') {
      // 1 Nov 2026 is a Sunday.
      return [for (var i = 0; i < 7; i++) DateFormat('EEEE', 'ar').format(DateTime(2026, 11, 1 + i))];
    }
    return [s.clWd0, s.clWd1, s.clWd2, s.clWd3, s.clWd4, s.clWd5, s.clWd6];
  }

  /// Swipe sideways to change month (the way the page reads).
  Widget _swipe(Widget child) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 200) return;
        _moveMonth((v < 0) != rtl ? 1 : -1);
      },
      child: child,
    );
  }

  /// What the committees filter keeps: committees on, and "Show N".
  Future<void> _filter(List<Committee> committees) async {
    final s = S.of(context);
    final picked = await showDsSheet<Set<String>>(
      context: context,
      title: s.clFilterTitle,
      builder: (sheet) {
        final hidden = {..._hidden};
        return StatefulBuilder(
          builder: (sheet, setSheet) {
            final c = sheet.ds;
            final on = committees.where((e) => !hidden.contains(e.id)).length;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DsRowGroup(
                  children: [
                    for (final cm in committees)
                      Semantics(
                        checked: !hidden.contains(cm.id),
                        child: DsListRow(
                          small: true,
                          title: cm.name,
                          trailing: DsIcon(
                            hidden.contains(cm.id)
                                ? Symbols.check_box_outline_blank_rounded
                                : Symbols.check_box_rounded,
                            filled: !hidden.contains(cm.id),
                            color: hidden.contains(cm.id) ? c.faint : c.primary,
                          ),
                          onTap: () =>
                              setSheet(() => hidden.contains(cm.id) ? hidden.remove(cm.id) : hidden.add(cm.id)),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                DsButton(label: s.clShowN(on), onPressed: on == 0 ? null : () => Navigator.pop(sheet, hidden)),
              ],
            );
          },
        );
      },
    );
    if (picked != null && mounted)
      setState(
        () => _hidden
          ..clear()
          ..addAll(picked),
      );
  }

  Future<void> _pickMonth() async {
    final s = S.of(context);
    final lang = _lang;
    final picked = await showDsSheet<DateTime>(
      context: context,
      builder: (sheet) {
        var year = _month.year;
        return StatefulBuilder(
          builder: (sheet, setSheet) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                label: s.clPickMonth,
                child: Row(
                  children: [
                    DsIconButton(
                      icon: Symbols.chevron_left_rounded,
                      tooltip: s.clPrevYear,
                      onPressed: () => setSheet(() => year--),
                    ),
                    Expanded(
                      child: Text(
                        '$year',
                        textAlign: TextAlign.center,
                        style: DsText.cardTitle.copyWith(color: sheet.ds.ink, fontFeatures: DsText.tabular),
                      ),
                    ),
                    DsIconButton(
                      icon: Symbols.chevron_right_rounded,
                      tooltip: s.clNextYear,
                      onPressed: () => setSheet(() => year++),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              DsMonthGrid(
                labels: [
                  for (var m = 1; m <= 12; m++) homeDate(DateTime(2026, m), lang == 'ar' ? 'MMMM' : 'MMM', lang),
                ],
                selected: year == _month.year ? _month.month - 1 : -1,
                onSelect: (i) => Navigator.pop(sheet, DateTime(year, i + 1)),
              ),
            ],
          ),
        );
      },
    );
    if (picked == null || !mounted) return;
    // Land on today in this month, else the first day.
    _show(picked.year == _today.year && picked.month == _today.month ? _today : picked);
  }

  /// "Today" on the tab, or the committee's name on its page.
  String? _committeeName(List<Committee> committees) =>
      committees.where((e) => e.id == widget.committeeId).firstOrNull?.name;

  String _sub(Meeting m) {
    final status = switch (m.status) {
      MeetingStatus.canceled || MeetingStatus.postponed => m.status.realName,
      _ => '',
    };
    final place = m.location.address.isNotEmpty ? m.location.address : m.meetingPlace;
    return joinParts([if (_tab) m.committeeName else place, status]);
  }

  // -------------------------------------------------------------- phone --

  Widget _phone(_Data data) {
    final c = context.ds;
    final s = S.of(context);
    final top = _tab ? MediaQuery.paddingOf(context).top : 0.0;
    final list = data.byDay[_day] ?? const <Meeting>[];
    return ColoredBox(
      color: c.bg,
      child: RefreshWidget(
        isLoading: data.busy,
        onRefresh: _refresh,
        child: ListView(
          padding: EdgeInsets.fromLTRB(20, top + (_tab ? 24 : 4), 20, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      _tab ? s.clTitle : s.cmMeetings,
                      style: DsText.screenTitle.copyWith(color: c.ink),
                    ),
                  ),
                ),
                DsLink(label: s.clToday, onTap: () => _show(_today)),
                if (_tab && data.committees.length > 1) ...[
                  const SizedBox(width: 4),
                  DsIconButton(
                    icon: Symbols.filter_list_rounded,
                    tooltip: s.clFilter,
                    dot: _hidden.isNotEmpty,
                    onPressed: () => _filter(data.committees),
                  ),
                ],
              ],
            ),
            if (!_tab && _committeeName(data.committees) != null) ...[
              const SizedBox(height: 4),
              Text(_committeeName(data.committees)!, style: DsText.body.copyWith(color: c.muted)),
            ],
            const SizedBox(height: 16),
            DsCard(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: Column(
                children: [
                  _monthBar(),
                  const SizedBox(height: 8),
                  _swipe(
                    Column(
                      children: [
                        DsWeekdayRow(labels: _weekdays(long: false)),
                        const SizedBox(height: 4),
                        _phoneGrid(data),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            DsSectionHeader(_dayTitle(long: false)),
            const SizedBox(height: 10),
            if (data.loading)
              const DsSkeleton(height: 140, radius: 16)
            else if (list.isEmpty)
              DsCard(
                child: DsEmptyState(
                  neutral: true,
                  icon: Symbols.event_available_rounded,
                  title: s.clFreeTitle,
                  message: s.clFreeSub,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                ),
              )
            else
              DsRowGroup(
                children: [for (final m in list) _PhoneMeeting(meeting: m, sub: _sub(m), onTap: () => _open(m))],
              ),
          ],
        ),
      ),
    );
  }

  Widget _monthBar() {
    final c = context.ds;
    final s = S.of(context);
    return Row(
      children: [
        DsIconButton(icon: Symbols.chevron_left_rounded, tooltip: s.clPrev, onPressed: () => _moveMonth(-1)),
        Expanded(
          child: Semantics(
            button: true,
            label: '${_monthTitle()}, ${Hijri.monthSpan(_month, _lang)}',
            hint: s.clPickMonth,
            excludeSemantics: true,
            child: InkWell(
              onTap: _pickMonth,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _monthTitle(),
                          style: DsText.topTitle.copyWith(fontWeight: FontWeight.w700, color: c.ink),
                        ),
                        const SizedBox(width: 2),
                        DsIcon(Symbols.expand_more_rounded, size: 18, color: c.ink),
                      ],
                    ),
                    Text(
                      Hijri.monthSpan(_month, _lang),
                      style: DsText.small.copyWith(color: c.muted, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        DsIconButton(icon: Symbols.chevron_right_rounded, tooltip: s.clNext, onPressed: () => _moveMonth(1)),
      ],
    );
  }

  Widget _phoneGrid(_Data data) {
    final cells = _cells();
    return Column(
      children: [
        for (var w = 0; w < cells.length ~/ 7; w++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                for (final d in cells.skip(w * 7).take(7))
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final out = d.month != _month.month;
                        final has = !out && (data.byDay[d]?.isNotEmpty ?? false);
                        return DsDayCell(
                          label: '${d.day}',
                          hasEvent: has,
                          today: d == _today,
                          selected: !out && d == _day,
                          outside: out,
                          semanticLabel: _dayLabel(d, has),
                          onTap: () => _show(d),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  // ------------------------------------------------------------- tablet --

  Widget _tablet(_Data data) {
    final c = context.ds;
    final s = S.of(context);
    final top = _tab ? MediaQuery.paddingOf(context).top : 0.0;
    final list = data.byDay[_day] ?? const <Meeting>[];
    final cells = _cells();
    final weeks = cells.length ~/ 7;
    final name = _committeeName(data.committees);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ColoredBox(
            color: c.bg,
            child: Padding(
              padding: EdgeInsets.fromLTRB(28, top + 24, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          button: true,
                          hint: s.clPickMonth,
                          child: InkWell(
                            onTap: _pickMonth,
                            borderRadius: BorderRadius.circular(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (name != null)
                                  Text(s.clCommitteeSub(name), style: DsText.label.copyWith(color: c.muted)),
                                Text(_monthTitle(), style: DsText.tabletTitle.copyWith(color: c.ink)),
                                Text(Hijri.monthSpan(_month, _lang), style: DsText.rowDetail.copyWith(color: c.muted)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      DsIconButton(
                        icon: Symbols.chevron_left_rounded,
                        tooltip: s.clPrev,
                        onPressed: () => _moveMonth(-1),
                      ),
                      const SizedBox(width: 4),
                      DsButton.secondary(label: s.clToday, small: true, expand: false, onPressed: () => _show(_today)),
                      const SizedBox(width: 4),
                      DsIconButton(
                        icon: Symbols.chevron_right_rounded,
                        tooltip: s.clNext,
                        onPressed: () => _moveMonth(1),
                      ),
                    ],
                  ),
                  if (_tab && data.committees.length > 1) ...[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final cm in data.committees)
                          DsChip(
                            label: cm.name,
                            selected: !_hidden.contains(cm.id),
                            onTap: () =>
                                setState(() => _hidden.contains(cm.id) ? _hidden.remove(cm.id) : _hidden.add(cm.id)),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Expanded(
                    child: DsCard(
                      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                      child: _swipe(
                        LayoutBuilder(
                          builder: (context, box) {
                            final h = ((box.maxHeight - 28) / weeks).clamp(56.0, 108.0);
                            return SingleChildScrollView(
                              physics: const ClampingScrollPhysics(),
                              child: Column(
                                children: [
                                  DsWeekdayRow(labels: _weekdays(long: true)),
                                  for (var w = 0; w < weeks; w++)
                                    Row(
                                      children: [
                                        for (final d in cells.skip(w * 7).take(7))
                                          Expanded(child: _largeCell(data, d, h)),
                                      ],
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          width: 340,
          decoration: BoxDecoration(
            color: c.surface,
            border: BorderDirectional(start: BorderSide(color: c.line)),
          ),
          child: RefreshWidget(
            isLoading: data.busy,
            onRefresh: _refresh,
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, top + 24, 20, 16),
              children: [
                Semantics(
                  header: true,
                  child: Text(_dayTitle(long: true), style: DsText.cardTitle.copyWith(fontSize: 20, color: c.ink)),
                ),
                if (list.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(s.clMeetingsN(list.length), style: DsText.rowDetail.copyWith(color: c.muted)),
                ],
                const SizedBox(height: 16),
                if (data.loading)
                  const DsSkeleton(height: 140, radius: 16)
                else if (list.isEmpty)
                  DsEmptyState(
                    neutral: true,
                    icon: Symbols.event_available_rounded,
                    title: s.clFreeTitle,
                    message: s.clFreeSubTablet,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 40),
                  )
                else
                  for (final m in list) ...[
                    _TabletMeeting(meeting: m, sub: _tab ? m.committeeName : null, onTap: () => _open(m)),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _largeCell(_Data data, DateTime d, double height) {
    final out = d.month != _month.month;
    final list = out ? const <Meeting>[] : (data.byDay[d] ?? const <Meeting>[]);
    return DsDayCellLarge(
      label: '${d.day}',
      events: [for (final m in list) m.title.isNotEmpty ? m.title : m.committeeName],
      today: d == _today,
      selected: !out && d == _day,
      outside: out,
      height: height,
      semanticLabel: _dayLabel(d, list.isNotEmpty),
      onTap: () => _show(d),
    );
  }
}

class _Data {
  const _Data({required this.committees, required this.byDay, required this.loading, required this.busy});

  final List<Committee> committees;
  final Map<DateTime, List<Meeting>> byDay;

  /// First load: nothing to show yet.
  final bool loading;

  /// Any load, for the refresh indicator.
  final bool busy;
}

/// A meeting on the phone list (`.row`): start over end, title, committee.
class _PhoneMeeting extends StatelessWidget {
  const _PhoneMeeting({required this.meeting, required this.sub, required this.onTap});

  final Meeting meeting;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final from = meeting.fromDate?.toLocal();
    final to = meeting.toDate?.toLocal();
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(
                width: 52,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (from != null)
                        Text(
                          homeDate(from, 'HH:mm', 'en'),
                          style: DsText.sub.copyWith(
                            fontWeight: FontWeight.w600,
                            color: c.ink,
                            fontFeatures: DsText.tabular,
                          ),
                        ),
                      if (to != null)
                        Text(
                          homeDate(to, 'HH:mm', 'en'),
                          style: DsText.rowDetail.copyWith(color: c.muted, fontFeatures: DsText.tabular),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(meeting.title, style: DsText.rowTitle.copyWith(color: c.ink)),
                    if (sub.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(sub, style: DsText.rowDetail.copyWith(color: c.muted)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              DsIcon(Symbols.chevron_right_rounded, color: c.faint),
            ],
          ),
        ),
      ),
    );
  }
}

/// A meeting card beside the month (TN4): the time in the accent, title,
/// committee and place, with the accent edge on the start side.
class _TabletMeeting extends StatelessWidget {
  const _TabletMeeting({required this.meeting, required this.onTap, this.sub});

  final Meeting meeting;
  final String? sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final place = meeting.location.address.isNotEmpty ? meeting.location.address : meeting.meetingPlace;
    final status = switch (meeting.status) {
      MeetingStatus.canceled || MeetingStatus.postponed => meeting.status.realName,
      _ => '',
    };
    return DsCard(
      onTap: onTap,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: c.primary),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '\u2066${homeTimeRange(meeting)}\u2069',
                      style: DsText.label.copyWith(color: c.primary, fontFeatures: DsText.tabular),
                    ),
                    const SizedBox(height: 8),
                    Text(meeting.title, style: DsText.rowTitle.copyWith(fontSize: 16, color: c.ink)),
                    if ((sub ?? '').isNotEmpty || status.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(joinParts([sub ?? '', status]), style: DsText.rowDetail.copyWith(color: c.muted)),
                    ],
                    if (place.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          DsIcon(Symbols.location_on_rounded, size: 18, color: c.muted),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(place, style: DsText.rowDetail.copyWith(color: c.muted)),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

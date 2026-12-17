import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/annual_report/bloc/annual_report_cubit/annual_report_cubit.dart';
import 'package:mms/features/annual_report/data/response/annual_report_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/compliance/bloc/compliance_cubit/compliance_cubit.dart';
import 'package:mms/features/compliance/data/response/compliance_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/workload/bloc/workload_cubit/workload_cubit.dart';
import 'package:mms/features/workload/data/response/workload_response.dart';
import 'package:mms/generated/l10n.dart';

enum ReportTab { attendance, workload, annual }

/// A held meeting the user was invited to.
class MyMeeting {
  const MyMeeting({required this.id, required this.title, required this.date, required this.attended});

  final String id;
  final String title;
  final DateTime date;
  final bool attended;

  /// The user's meetings of a committee in [year], oldest first.
  static List<MyMeeting> of(List<Meeting> meetings, {required String committeeId, required int year}) {
    final myId = AppProvider.getParty.id;
    return [
      for (final m in meetings)
        if (m.committeeId == committeeId && (m.status == MeetingStatus.completed || m.status == MeetingStatus.archived))
          if (m.fromDate?.toLocal() case final date? when date.year == year)
            if (m.attendeesList.where((a) => a.partyId == myId).firstOrNull case final me?)
              MyMeeting(id: m.id, title: m.title, date: date, attended: me.hasAttended),
    ]..sort((a, b) => a.date.compareTo(b.date));
  }
}

/// What the reports screen can do.
class ReportsActions {
  const ReportsActions({
    required this.onYear,
    required this.onRefresh,
    required this.onMemberTasks,
    required this.onOpenMeeting,
    required this.onOpenCirculation,
  });

  final ValueChanged<int> onYear;
  final Future<void> Function() onRefresh;

  /// Shows one member's tasks.
  final ValueChanged<WorkloadRow> onMemberTasks;
  final ValueChanged<String> onOpenMeeting;
  final ValueChanged<String> onOpenCirculation;
}

/// The lists behind the annual report's figures.
enum _Part { meetings, decisions, circulations }

/// A committee's reports. A member sees their own attendance and tasks (N11);
/// the chair and the secretary see everyone's attendance, the workload and the
/// year (N26, TN10).
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({
    super.key,
    required this.committeeName,
    required this.lead,
    required this.compliance,
    required this.workload,
    required this.annual,
    required this.myMeetings,
    required this.actions,
    this.initialTab = ReportTab.attendance,
    this.onBack,
  });

  final String committeeName;

  /// Chairs the committee or is its secretary.
  final bool lead;
  final ComplianceInitial compliance;
  final WorkloadInitial workload;

  /// Null for members: the server gives it to the leads only.
  final AnnualReportInitial? annual;
  final List<MyMeeting> myMeetings;
  final ReportsActions actions;
  final ReportTab initialTab;

  /// Leaves the page; pops it by default.
  final VoidCallback? onBack;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  late ReportTab _tab = widget.initialTab == ReportTab.annual && widget.annual == null
      ? ReportTab.attendance
      : widget.initialTab;

  /// The opened list of the annual report (tablets always show one).
  _Part? _part;

  int get _year => widget.compliance.year;

  ComplianceStatus get _attendance => widget.compliance.result;

  Workload get _work => widget.workload.result;

  /// A delegate or an admin gets everyone's rows without leading the committee.
  bool get _everyone => widget.lead || _attendance.members.any((e) => !_isMe(e.partyId)) || _work.members.length > 1;

  bool _isMe(String partyId) => partyId.isNotEmpty && partyId == AppProvider.getParty.id;

  /// The workload is always today's.
  bool get _hasYear => _tab != ReportTab.workload;

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  void _pickTab(ReportTab tab) {
    HapticFeedback.selectionClick();
    setState(() {
      _tab = tab;
      _part = null;
    });
  }

  Future<void> _pickYear() async {
    final now = DateTime.now().year;
    final year = await showDsSheet<int>(
      context: context,
      title: S.of(context).rtPickYear,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var y = now; y > now - 8; y--) ...[
            if (y < now) const SizedBox(height: 8),
            DsOption(label: '$y', selected: y == _year, onTap: () => Navigator.pop(sheet, y)),
          ],
        ],
      ),
    );
    if (year == null || year == _year || !mounted) return;
    setState(() => _part = null);
    widget.actions.onYear(year);
  }

  // --------------------------------------------------------------- layout --

  @override
  Widget build(BuildContext context) {
    final wide = DsLayout.isWide(context);
    final part = wide ? null : _part;
    return PopScope(
      canPop: part == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _part = null);
      },
      child: Scaffold(
        backgroundColor: context.ds.bg,
        appBar: wide ? null : _phoneBar(context, part),
        body: RefreshIndicator(
          onRefresh: widget.actions.onRefresh,
          color: context.ds.primary,
          child: ListView(
            key: ValueKey(part),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: wide
                ? EdgeInsets.fromLTRB(
                    32,
                    20 + MediaQuery.paddingOf(context).top,
                    32,
                    28 + MediaQuery.paddingOf(context).bottom,
                  )
                : EdgeInsets.fromLTRB(20, 4, 20, 24 + MediaQuery.paddingOf(context).bottom),
            children: part != null ? [_partList(context, part)] : _content(context, wide: wide),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _phoneBar(BuildContext context, _Part? part) {
    final s = S.of(context);
    if (part != null) return DsTopBar(title: _partName(s, part), onBack: () => setState(() => _part = null));
    return DsTopBar(
      onBack: _leave,
      actions: [if (_hasYear) DsIconButton(icon: Symbols.event_rounded, tooltip: s.rtPickYear, onPressed: _pickYear)],
    );
  }

  List<Widget> _content(BuildContext context, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final everyone = _everyone;
    final title = everyone ? s.rtTitle : s.cmMyReports;
    // Tablets show the member's attendance and tasks side by side.
    final tabs = !(wide && !everyone);

    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: (wide ? DsText.tabletTitle : DsText.screenTitle).copyWith(color: c.ink)),
        ),
        const SizedBox(height: 2),
        Text(
          joinParts([widget.committeeName, if (!wide) '${_hasYear ? _year : DateTime.now().year}']),
          style: DsText.sub.copyWith(color: c.muted),
        ),
      ],
    );

    return [
      if (wide)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DsBackButton(onPressed: _leave),
            const SizedBox(width: 4),
            Expanded(
              child: Padding(padding: const EdgeInsets.only(top: 5), child: head),
            ),
            if (_hasYear || !tabs)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Semantics(
                  label: s.rtPickYear,
                  child: DsChip(label: '$_year', icon: Symbols.event_rounded, selected: false, onTap: _pickYear),
                ),
              ),
          ],
        )
      else
        head,
      const SizedBox(height: 20),
      if (tabs) ...[
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: wide ? 480 : double.infinity),
            child: _segments(context, everyone: everyone),
          ),
        ),
        const SizedBox(height: 20),
        ...switch (_tab) {
          ReportTab.attendance => everyone ? _team(context, wide: wide) : _mine(context),
          ReportTab.workload => everyone ? _load(context, wide: wide) : _myTasks(context),
          ReportTab.annual => _annual(context, wide: wide),
        },
      ] else
        _columns(
          [
            DsLabel(s.myAttendance),
            const SizedBox(height: 10),
            ..._mine(context),
          ],
          [
            DsLabel(_tasksLabel(s)),
            const SizedBox(height: 10),
            ..._myTasks(context),
          ],
        ),
    ];
  }

  Widget _segments(BuildContext context, {required bool everyone}) {
    final s = S.of(context);
    return DsSegmented<ReportTab>(
      segments: everyone
          ? [
              (ReportTab.attendance, s.rtAttendance),
              (ReportTab.workload, s.rtWorkload),
              if (widget.annual != null) (ReportTab.annual, s.rtAnnual),
            ]
          : [(ReportTab.attendance, s.myAttendance), (ReportTab.workload, _tasksLabel(s))],
      value: _tab,
      onChanged: _pickTab,
    );
  }

  Widget _columns(List<Widget> start, List<Widget> end) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: start),
      ),
      const SizedBox(width: 20),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: end),
      ),
    ],
  );

  /// The skeleton or the error of a report that isn't there; null once it is.
  List<Widget>? _missing(BuildContext context, AbstractState state, {required bool blank, required String title}) {
    final s = S.of(context);
    if (blank && (state.statuses == CubitStatuses.error || state.statuses == CubitStatuses.done)) {
      return [
        DsCard(
          child: DsEmptyState(
            icon: Symbols.cloud_off_rounded,
            title: title,
            message: s.crNfS,
            neutral: true,
            action: DsButton.secondary(
              label: s.retry,
              icon: Symbols.refresh_rounded,
              small: true,
              expand: false,
              onPressed: () => widget.actions.onRefresh(),
            ),
          ),
        ),
      ];
    }
    if (!blank) return null;
    return const [
      DsSkeleton(height: 92, radius: 16),
      SizedBox(height: 16),
      DsSkeleton(height: 260, radius: 16),
    ];
  }

  /// Figures side by side with a line between them; [columns] per row.
  Widget _stats(List<(String value, String label, bool warn)> stats, {int? columns}) {
    final c = context.ds;
    final per = columns ?? stats.length;
    return DsCard(
      child: Column(
        children: [
          for (var r = 0; r < stats.length; r += per) ...[
            if (r > 0) Divider(height: 1, thickness: 1, color: c.line),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = r; i < math.min(r + per, stats.length); i++) ...[
                    if (i > r) VerticalDivider(width: 1, thickness: 1, color: c.line),
                    Expanded(
                      child: DsStat(value: stats[i].$1, label: stats[i].$2, valueColor: stats[i].$3 ? c.live : null),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _day(DateTime date) => homeDate(date, 'd MMM', Localizations.localeOf(context).languageCode);

  // ----------------------------------------------------------- attendance --

  List<Widget>? _noAttendance(BuildContext context) => _missing(
    context,
    widget.compliance,
    // Another year is on its way.
    blank: _attendance.isEmpty || (widget.compliance.loading && _attendance.year != _year),
    title: S.of(context).attendanceUnavailable,
  );

  ComplianceLevel _level(ComplianceMember m) => _attendance.rule.hasRule ? m.level : ComplianceLevel.ok;

  /// "Absence limit: 3 a year, 2 in a row"; empty without one.
  String _limit(S s) {
    final rule = _attendance.rule;
    if (!rule.hasRule) return '';
    final parts = [
      if (rule.maxAbsencesPerYear case final n?) s.rtPerYear(n),
      if (rule.maxAbsencesInRow case final n?) s.rtInRow(n),
    ];
    final comma = Localizations.localeOf(context).languageCode == 'ar' ? '، ' : ', ';
    return parts.isEmpty ? '' : s.rtLimitIs(parts.join(comma));
  }

  /// The year's meetings against the committee's minimum.
  Widget _meetingsCard(BuildContext context) {
    final s = S.of(context);
    final data = _attendance;
    final min = data.rule.minMeetingsPerYear;
    final behind = data.meetingsLevel != ComplianceLevel.ok;
    return DsCard(
      child: DsListRow(
        small: true,
        icon: Symbols.event_rounded,
        title: s.rtMeetingsIn('$_year'),
        subtitle: joinParts([
          s.rtHeldN(data.meetingsHeld),
          if (data.meetingsScheduled > 0) s.rtScheduledN(data.meetingsScheduled),
          if (min != null) s.rtMinN(min),
          if (min != null && data.meetingsMissing > 0) s.rtMissingN(data.meetingsMissing),
        ]),
        trailing: min == null
            ? null
            : DsTag(label: data.meetingsLevel.meetingsLabel, tone: behind ? DsTone.warn : DsTone.primary),
      ),
    );
  }

  /// A member's own year (N11 "My attendance").
  List<Widget> _mine(BuildContext context) {
    if (_noAttendance(context) case final missing?) return missing;
    final c = context.ds;
    final s = S.of(context);
    final me = _attendance.members.firstOrNull;
    final meetings = widget.myMeetings;
    final limit = _limit(s);
    if (me == null || (me.invited == 0 && meetings.isEmpty)) {
      return [
        DsCard(
          child: DsEmptyState(
            icon: Symbols.event_available_rounded,
            title: s.rtNoMeetingsT,
            message: s.rtNoMeetingsS,
            neutral: true,
          ),
        ),
        const SizedBox(height: 16),
        _meetingsCard(context),
      ];
    }
    final level = _level(me);
    final more = [
      if (me.absences > 0) s.rtAbsences(me.absences),
      if (me.excused > 0) s.excusedCount(me.excused),
      if (me.absencesInRow > 1) s.absencesInRow(me.absencesInRow),
    ];
    return [
      DsCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.rcOfN(me.attended, me.invited),
              style: DsText.big.copyWith(color: level == ComplianceLevel.ok ? c.ink : c.live),
            ),
            const SizedBox(height: 4),
            Text(
              joinParts([
                s.rtAttended('$_year'),
                if (limit.isNotEmpty)
                  switch (level) {
                    ComplianceLevel.ok => s.rtWithin,
                    ComplianceLevel.warning => s.rtNear,
                    ComplianceLevel.reached => s.rtOver,
                  },
              ]),
              style: DsText.sub.copyWith(color: c.muted),
            ),
            if (more.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(joinParts(more), style: DsText.sub.copyWith(color: c.muted)),
            ],
          ],
        ),
      ),
      if (meetings.isNotEmpty) ...[
        const SizedBox(height: 16),
        DsRowGroup(
          children: [
            for (final m in meetings)
              DsListRow(
                small: true,
                leading: DsIcon(
                  m.attended ? Symbols.check_circle_rounded : Symbols.cancel_rounded,
                  filled: m.attended,
                  color: m.attended ? c.primary : c.faint,
                  semanticLabel: m.attended ? null : s.rtMissed,
                ),
                title: m.title,
                trailing: Text(_day(m.date), style: DsText.sub.copyWith(color: c.muted)),
                chevron: false,
                onTap: () => widget.actions.onOpenMeeting(m.id),
              ),
          ],
        ),
      ],
      const SizedBox(height: 16),
      _meetingsCard(context),
      if (limit.isNotEmpty) ...[
        const SizedBox(height: 16),
        DsInfoLine.small(icon: Symbols.info_rounded, text: limit),
      ],
    ];
  }

  /// Everyone's attendance (N26, TN10 "Attendance").
  List<Widget> _team(BuildContext context, {required bool wide}) {
    if (_noAttendance(context) case final missing?) return missing;
    final s = S.of(context);
    final data = _attendance;
    final invited = data.members.fold(0, (sum, e) => sum + e.invited);
    final attended = data.members.fold(0, (sum, e) => sum + e.attended);
    final risk = data.rule.hasRule ? data.atRisk : const <ComplianceMember>[];
    // Those near the limit first, then as the server lists them.
    final members = [...risk, ...data.members.where((e) => !risk.contains(e))];

    final stats = [
      (invited == 0 ? '–' : '${(attended * 100 / invited).round()}%', s.rtAvg, false),
      if (wide) ('${data.meetingsHeld}', s.rtHeld, false),
      ('${risk.length}', s.rtRisk, risk.isNotEmpty),
      if (wide) ('${data.meetingsScheduled}', s.rtScheduled, false),
    ];
    final people = members.isEmpty
        ? DsCard(
            child: DsEmptyState(icon: Symbols.group_rounded, title: s.attendanceUnavailable, neutral: true),
          )
        : DsRowGroup(children: [for (final m in members) _attendanceRow(context, m)]);
    final limit = _limit(s);
    final Widget? note = risk.isNotEmpty
        ? DsNote(
            icon: Symbols.warning_rounded,
            tone: DsTone.warn,
            text: [
              risk.length == 1
                  ? s.rtRiskOne(risk.first.name, risk.first.absences, risk.first.invited)
                  : s.rtRiskMany(risk.length),
              limit,
            ].where((e) => e.isNotEmpty).join(' '),
          )
        : !data.rule.hasRule
        ? DsInfoLine.small(icon: Symbols.info_rounded, text: s.noComplianceRule)
        : limit.isEmpty
        ? null
        : DsInfoLine.small(icon: Symbols.info_rounded, text: limit);

    if (!wide) {
      return [
        _stats(stats),
        const SizedBox(height: 16),
        people,
        if (note != null) ...[const SizedBox(height: 16), note],
        const SizedBox(height: 16),
        _meetingsCard(context),
      ];
    }
    final annual = widget.annual?.result;
    final held = [
      if (annual != null && annual.year == _year)
        for (final m in annual.meetings)
          if (m.invited > 0 && (m.status == MeetingStatus.completed || m.status == MeetingStatus.archived)) m,
    ];
    return [
      _stats(stats),
      const SizedBox(height: 20),
      _columns(
        [DsLabel(s.rtByMember), const SizedBox(height: 10), people],
        [
          if (held.isNotEmpty) ...[
            DsLabel(s.rtByMeeting),
            const SizedBox(height: 10),
            DsRowGroup(
              children: [
                for (final m in held)
                  DsListRow(
                    small: true,
                    title: m.title,
                    subtitle: m.fromDate == null ? null : _day(m.fromDate!),
                    trailing: Text(
                      '\u2066${m.attended}/${m.invited}\u2069',
                      style: DsText.sub.copyWith(color: context.ds.muted, fontFeatures: DsText.tabular),
                    ),
                    chevron: false,
                    onTap: m.id.isEmpty ? null : () => widget.actions.onOpenMeeting(m.id),
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],
          _meetingsCard(context),
          if (note != null) ...[const SizedBox(height: 20), note],
        ],
      ),
    ];
  }

  Widget _attendanceRow(BuildContext context, ComplianceMember m) {
    final c = context.ds;
    final s = S.of(context);
    final rate = m.attendanceRate;
    final level = _level(m);
    final color = level == ComplianceLevel.ok ? c.primary : c.live;
    final detail = [
      if (level != ComplianceLevel.ok) level.label,
      if (m.absences > 0) s.rtAbsences(m.absences),
      if (m.excused > 0) s.excusedCount(m.excused),
      if (m.absencesInRow > 1) s.absencesInRow(m.absencesInRow),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _isMe(m.partyId) ? s.voNameYou(m.name) : m.name,
                  style: DsText.rowTitle.copyWith(color: c.ink, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                rate == null ? '–' : '$rate%',
                style: DsText.rowTitle.copyWith(color: color, fontFeatures: DsText.tabular),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ExcludeSemantics(
            child: DsProgressTrack(value: (rate ?? 0) / 100, color: color),
          ),
          if (detail.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(joinParts(detail), style: DsText.rowDetail.copyWith(color: c.muted)),
          ],
        ],
      ),
    );
  }

  // ------------------------------------------------------------- workload --

  List<Widget>? _noWorkload(BuildContext context) => _missing(
    context,
    widget.workload,
    blank: _work.isEmpty && widget.workload.statuses != CubitStatuses.done,
    title: S.of(context).workloadUnavailable,
  );

  WorkloadRow? get _myRow => _work.members.where((e) => e.isMe).firstOrNull;

  /// "My tasks · 5".
  String _tasksLabel(S s) {
    final row = _myRow;
    final loaded = row != null && widget.workload.tasksPartyId == row.partyId && !widget.workload.tasksLoading;
    final n = loaded && widget.workload.tasksError.isEmpty ? widget.workload.tasks.length : row?.open ?? 0;
    return n == 0 ? s.myTasks : '${s.myTasks} · $n';
  }

  /// A member's own tasks (N11 "My tasks").
  List<Widget> _myTasks(BuildContext context) {
    if (_noWorkload(context) case final missing?) return missing;
    final s = S.of(context);
    final row = _myRow;
    return [
      ReportTasks(
        state: widget.workload,
        partyId: row?.partyId,
        onOpenMeeting: widget.actions.onOpenMeeting,
        onRetry: () => widget.actions.onRefresh(),
      ),
      if (row != null && row.completedThisYear > 0) ...[
        const SizedBox(height: 16),
        DsInfoLine.small(icon: Symbols.task_alt_rounded, text: s.rtDoneN(row.completedThisYear)),
      ],
    ];
  }

  /// Everyone's tasks (N26, TN10 "Workload").
  List<Widget> _load(BuildContext context, {required bool wide}) {
    if (_noWorkload(context) case final missing?) return missing;
    final c = context.ds;
    final s = S.of(context);
    if (_work.members.isEmpty) {
      return [
        DsCard(
          child: DsEmptyState(
            icon: Symbols.task_alt_rounded,
            title: s.noWorkload,
            message: s.noWorkloadDescription,
            neutral: true,
          ),
        ),
      ];
    }
    final done = _work.members.fold(0, (sum, e) => sum + e.completedThisYear);
    final most = _work.members.fold(1, (m, e) => math.max(m, e.completedThisYear + e.open));
    return [
      _stats([
        ('${_work.openTasks}', s.rtOpen, false),
        ('${_work.overdueTasks}', s.rtOverdue, _work.overdueTasks > 0),
        ('$done', s.rtDone, false),
        if (wide) ('${_work.unassigned}', s.rtNoOwner, false),
      ]),
      const SizedBox(height: 16),
      DsRowGroup(
        children: [
          for (final row in _work.members)
            DsListRow(
              small: true,
              leading: DsAvatar(name: row.name, size: 36),
              title: row.isMe ? s.voNameYou(row.name) : row.name,
              subtitle: joinParts([s.cmOpenTasks(row.open), if (row.dueSoon > 0) s.rtSoonN(row.dueSoon)]),
              trailing: !wide
                  ? (row.overdue > 0 ? DsTag(label: s.rtOverdueN(row.overdue), tone: DsTone.warn) : null)
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(
                          child: SizedBox(width: 220, child: _loadBar(c, row, most)),
                        ),
                        SizedBox(
                          width: 130,
                          child: row.overdue == 0
                              ? null
                              : Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: DsTag(label: s.rtOverdueN(row.overdue), tone: DsTone.warn),
                                ),
                        ),
                      ],
                    ),
              chevron: true,
              onTap: () => widget.actions.onMemberTasks(row),
            ),
        ],
      ),
      if (!wide && _work.unassigned > 0) ...[
        const SizedBox(height: 16),
        DsInfoLine.small(icon: Symbols.person_off_rounded, text: s.rtNoOwnerN(_work.unassigned)),
      ],
    ];
  }

  /// Done, open and overdue, against the busiest member.
  Widget _loadBar(DsColors c, WorkloadRow row, int most) {
    final parts = [
      (row.completedThisYear, c.primary),
      (math.max(0, row.open - row.overdue), c.primary.withValues(alpha: .3)),
      (row.overdue, c.live),
    ].where((e) => e.$1 > 0).toList();
    final rest = most - parts.fold<int>(0, (sum, e) => sum + e.$1);
    return Row(
      children: [
        for (final (i, (n, color)) in parts.indexed) ...[
          if (i > 0) const SizedBox(width: 3),
          Expanded(
            flex: n,
            child: Container(
              height: 10,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
            ),
          ),
        ],
        if (rest > 0) Spacer(flex: rest),
      ],
    );
  }

  // --------------------------------------------------------------- annual --

  String _partName(S s, _Part part) => switch (part) {
    _Part.meetings => s.rpMeetingsTab,
    _Part.decisions => s.rpDecisionsTab,
    _Part.circulations => s.rpCircsTab,
  };

  List<Widget> _annual(BuildContext context, {required bool wide}) {
    final state = widget.annual!;
    final data = state.result;
    final s = S.of(context);
    final missing = _missing(
      context,
      state,
      blank: data.isEmpty || (state.loading && data.year != state.year),
      title: s.reportUnavailable,
    );
    if (missing != null) return missing;

    final sum = data.summary;
    final min = sum.minMeetings;
    final stats = [
      ('${sum.meetingsHeld}', s.rtHeld, false),
      ('${sum.decisions}', s.rtDecisions, false),
      ('${sum.circulationsApproved}', s.rtCircs, false),
      (sum.executionRate == null ? '–' : '${sum.executionRate}%', s.rtCarried, false),
    ];
    final shown = wide ? _part ?? _Part.decisions : null;
    final rows = [
      (
        _Part.meetings,
        Symbols.event_rounded,
        '${s.rpMeetingsTab} · ${data.meetings.length}',
        joinParts([
          s.rtHeldN(sum.meetingsHeld),
          if (sum.meetingsScheduled > 0) s.rtScheduledN(sum.meetingsScheduled),
          if (min != null) s.rtMinN(min),
        ]),
        sum.meetingsLevel != ComplianceLevel.ok,
      ),
      (
        _Part.decisions,
        Symbols.gavel_rounded,
        '${s.rpDecisionsTab} · ${data.decisions.length}',
        joinParts([
          s.rtCarriedN(sum.decisionsDone),
          if (sum.decisionsOverdue > 0) s.rtOverdueN(sum.decisionsOverdue),
        ]),
        sum.decisionsOverdue > 0,
      ),
      (
        _Part.circulations,
        Symbols.forward_to_inbox_rounded,
        '${s.rpCircsTab} · ${data.circulations.length}',
        s.rtHeldApproved(sum.circulationsApproved),
        false,
      ),
      (
        null,
        Symbols.task_alt_rounded,
        '${s.rpOpenTasks} · ${sum.openTasks}',
        s.rtOverdueN(sum.overdueTasks),
        sum.overdueTasks > 0,
      ),
    ];
    Widget row((_Part?, IconData, String, String, bool) e, {required bool card}) {
      final (part, icon, title, detail, late) = e;
      final on = card && part != null && part == shown;
      return DsListRow(
        leading: DsIcon(icon, color: on ? context.ds.primary : context.ds.muted),
        title: title,
        subtitle: detail,
        trailing: late ? DsIcon(Symbols.warning_rounded, color: context.ds.live) : null,
        chevron: !card || part == null,
        onTap: part == null
            ? () => _pickTab(ReportTab.workload)
            : () {
                HapticFeedback.selectionClick();
                setState(() => _part = part);
              },
      );
    }

    final built = data.generatedAt;
    return [
      _stats(stats, columns: wide ? 4 : 2),
      SizedBox(height: wide ? 20 : 16),
      if (wide)
        for (var i = 0; i < rows.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final e in rows.skip(i).take(2)) ...[
                  if (e != rows[i]) const SizedBox(width: 12),
                  Expanded(
                    child: Semantics(
                      selected: e.$1 != null && e.$1 == shown,
                      child: DsCard(
                        borderColor: e.$1 != null && e.$1 == shown ? context.ds.primary : null,
                        child: row(e, card: true),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ]
      else
        DsRowGroup(children: [for (final e in rows) row(e, card: false)]),
      if (shown != null) ...[
        const SizedBox(height: 20),
        DsSection(title: _partName(s, shown), child: _partList(context, shown)),
      ],
      if (built != null) ...[
        const SizedBox(height: 16),
        DsInfoLine.small(
          icon: Symbols.update_rounded,
          text: s.reportGeneratedAt('${_day(built)} \u2066${homeDate(built, 'HH:mm', 'en')}\u2069'),
        ),
      ],
    ];
  }

  Widget _partList(BuildContext context, _Part part) {
    final s = S.of(context);
    final data = widget.annual?.result ?? AnnualReport.empty;
    final rows = switch (part) {
      _Part.meetings => [for (final m in data.meetings) _meetingRow(context, m)],
      _Part.decisions => [for (final d in data.decisions) _decisionRow(context, d)],
      _Part.circulations => [for (final x in data.circulations) _circulationRow(context, x)],
    };
    if (rows.isNotEmpty) return DsRowGroup(children: rows);
    return DsCard(
      child: DsEmptyState(
        icon: switch (part) {
          _Part.meetings => Symbols.event_rounded,
          _Part.decisions => Symbols.gavel_rounded,
          _Part.circulations => Symbols.forward_to_inbox_rounded,
        },
        title: switch (part) {
          _Part.meetings => s.rpNoMeetings,
          _Part.decisions => s.rpNoDecisions,
          _Part.circulations => s.rpNoCircs,
        },
        neutral: true,
      ),
    );
  }

  Widget _meetingRow(BuildContext context, AnnualMeeting m) {
    final s = S.of(context);
    final held = m.status == MeetingStatus.completed || m.status == MeetingStatus.archived;
    return DsListRow(
      title: m.title,
      subtitle: joinParts([
        if (m.fromDate != null) _day(m.fromDate!),
        if (held && m.invited > 0) s.attendedOf(m.attended, m.invited),
      ]),
      trailing: held ? null : DsTag(label: m.status.realName),
      chevron: m.id.isNotEmpty,
      onTap: m.id.isEmpty ? null : () => widget.actions.onOpenMeeting(m.id),
    );
  }

  Widget _decisionRow(BuildContext context, AnnualDecision d) {
    final c = context.ds;
    final s = S.of(context);
    final late = d.overdue > 0;
    return InkWell(
      onTap: d.meetingId.isEmpty ? null : () => widget.actions.onOpenMeeting(d.meetingId),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              joinParts([if (d.numberLabel.isNotEmpty) '#${d.numberLabel}', d.meetingTitle]),
              style: DsText.label.copyWith(color: c.muted),
            ),
            const SizedBox(height: 4),
            Text(d.statement.isEmpty ? '—' : d.statement, style: DsText.body.copyWith(color: c.ink)),
            const SizedBox(height: 8),
            if (d.tasks > 0) ...[
              DsProgressTrack(value: d.progress / 100, color: late ? c.live : c.primary),
              const SizedBox(height: 6),
            ],
            Text(
              d.tasks == 0
                  ? s.noTasksForDecision
                  : joinParts([s.tasksDoneOf(d.completed, d.tasks), if (late) s.rtOverdueN(d.overdue)]),
              style: DsText.rowDetail.copyWith(color: late ? c.live : c.muted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circulationRow(BuildContext context, AnnualCirculation x) {
    final s = S.of(context);
    final (icon, label) = switch (x.outcome) {
      CirculationOutcome.approved => (Symbols.check_circle_rounded, s.voPassed),
      CirculationOutcome.rejected => (Symbols.cancel_rounded, s.voRejected),
      null => (Symbols.lock_rounded, ''),
    };
    return DsListRow(
      icon: icon,
      title: x.title,
      subtitle: joinParts([label, if (x.numberLabel.isNotEmpty) '#${x.numberLabel}']),
      onTap: x.id.isEmpty ? null : () => widget.actions.onOpenCirculation(x.id),
    );
  }
}

/// One member's tasks: overdue first, then by due date. Opens their meeting.
class ReportTasks extends StatelessWidget {
  const ReportTasks({
    super.key,
    required this.state,
    required this.partyId,
    required this.onOpenMeeting,
    required this.onRetry,
    this.mine = true,
  });

  final WorkloadInitial state;

  /// Whose tasks; null when the member has none at all.
  final String? partyId;
  final ValueChanged<String> onOpenMeeting;
  final VoidCallback onRetry;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    if (partyId != null && (state.tasksLoading || state.tasksPartyId != partyId)) {
      return const DsSkeleton(height: 200, radius: 16);
    }
    if (partyId != null && state.tasksError.isNotEmpty) {
      return DsCard(
        child: DsEmptyState(
          icon: Symbols.cloud_off_rounded,
          title: s.rtTasksFail,
          message: s.crNfS,
          neutral: true,
          action: DsButton.secondary(
            label: s.retry,
            icon: Symbols.refresh_rounded,
            small: true,
            expand: false,
            onPressed: onRetry,
          ),
        ),
      );
    }
    final tasks = partyId == null ? const <WorkloadTask>[] : state.tasks;
    if (tasks.isEmpty) {
      return DsCard(
        child: DsEmptyState(
          icon: Symbols.task_alt_rounded,
          title: mine ? s.rtNoTasksT : s.rpNoTasksMember,
          message: mine ? s.rtNoTasksS : null,
        ),
      );
    }
    return DsRowGroup(
      children: [
        for (final t in tasks)
          InkWell(
            onTap: t.meetingId.isEmpty ? null : () => onOpenMeeting(t.meetingId),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsIcon(Symbols.task_alt_rounded, color: c.muted),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: DsText.rowTitle.copyWith(color: c.ink)),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (t.overdue) DsTag(label: s.rtLate, tone: DsTone.warn),
                            Text(
                              joinParts([
                                if (t.dueDate case final due?)
                                  t.overdue
                                      ? s.rtWasDue(homeDate(due, 'd MMM', lang))
                                      : s.rtDue(homeDate(due, 'd MMM', lang)),
                                if (t.status != MeetingTaskStatus.inProgress) t.status.label,
                                t.code,
                              ]),
                              style: DsText.rowDetail.copyWith(color: c.muted),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (t.meetingId.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    DsIcon(Symbols.chevron_right_rounded, color: c.faint),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

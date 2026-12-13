import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/annual_report/bloc/annual_report_cubit/annual_report_cubit.dart';
import 'package:mms/features/annual_report/data/response/annual_report_response.dart';
import 'package:mms/features/committees/ui/widgets/report_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The committee's year for the chair and the secretary (S10): rings for
/// meetings, attendance and execution, a grid of figures, then the
/// decisions, meetings and circulations in tabs; when it was built.
class AnnualReportPage extends StatefulWidget {
  const AnnualReportPage({super.key, this.committeeName = ''});

  final String committeeName;

  @override
  State<AnnualReportPage> createState() => _AnnualReportPageState();
}

class _AnnualReportPageState extends State<AnnualReportPage> {
  int? _tab;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<AnnualReportCubit>();
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<AnnualReportCubit, AnnualReportInitial>(
        builder: (context, state) {
          final data = state.result;

          final Widget content;
          if (state.loading && data.isEmpty) {
            content = const ReportSkeleton();
          } else if (data.isEmpty) {
            content = McEmpty(
              icon: Symbols.cloud_off_rounded,
              tone: McTone.bad,
              title: s.reportUnavailable,
              text: s.crNfS,
              actionText: s.retry,
              onAction: cubit.getData,
            );
          } else {
            final counts = [data.decisions.length, data.meetings.length, data.circulations.length];
            final tab = _tab ?? math.max(0, counts.indexWhere((n) => n > 0));
            final Widget list = switch (tab) {
              0 => _Rows(
                  empty: s.rpNoDecisions,
                  icon: Symbols.approval_rounded,
                  children: [for (final d in data.decisions) _DecisionRow(decision: d)],
                ),
              1 => _Rows(
                  empty: s.rpNoMeetings,
                  icon: Symbols.groups_rounded,
                  children: [for (final m in data.meetings) _MeetingRow(meeting: m)],
                ),
              _ => _Rows(
                  empty: s.rpNoCircs,
                  icon: Symbols.forward_to_inbox_rounded,
                  children: [for (final x in data.circulations) _CirculationRow(item: x)],
                ),
            };
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McRise(step: 1, child: _Summary(summary: data.summary)),
                const SizedBox(height: 16),
                Semantics(
                  label: s.rpSections,
                  container: true,
                  child: McTabs(
                    index: tab,
                    onChanged: (i) {
                      HapticFeedback.selectionClick();
                      setState(() => _tab = i);
                    },
                    items: [
                      McTabItem(label: s.rpDecisionsTab, icon: Symbols.approval_rounded, color: c.pIco, count: counts[0]),
                      McTabItem(label: s.rpMeetingsTab, icon: Symbols.groups_rounded, color: c.a, count: counts[1]),
                      McTabItem(label: s.rpCircsTab, icon: Symbols.forward_to_inbox_rounded, color: c.s, count: counts[2]),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                KeyedSubtree(key: ValueKey(tab), child: list),
              ],
            );
          }

          final built = data.generatedAt;
          final facts = <(IconData?, String)>[
            if (data.isEmpty)
              (Symbols.insights_rounded, s.rpMeetingsInsights)
            else ...[
              (Symbols.approval_rounded, s.crCountN(data.decisions.length)),
              if (built != null)
                (Symbols.update_rounded, s.reportGeneratedAt(DateFormat.MMMd(locale).add_jm().format(built))),
            ],
          ];

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: cubit.getData,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: ReportBand(
                    title: s.committeeReport,
                    icon: Symbols.insights_rounded,
                    name: data.name.isNotEmpty ? data.name : widget.committeeName,
                    facts: facts,
                    year: state.year,
                    onYear: (y) {
                      HapticFeedback.selectionClick();
                      setState(() => _tab = null);
                      cubit.getData(year: y);
                    },
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(McLayout.gutter(context), 16, McLayout.gutter(context), MediaQuery.paddingOf(context).bottom + 28),
                  sliver: SliverToBoxAdapter(child: content),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// -------------------------------------------------------------- summary --

/// Three rings, six figures and the warnings (`.kp10`).
class _Summary extends StatelessWidget {
  const _Summary({required this.summary});

  final AnnualSummary summary;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final min = summary.minMeetings;
    final held = summary.meetingsHeld;
    final meetVal = min != null && min > 0
        ? held / min
        : (held + summary.meetingsScheduled == 0 ? 0.0 : held / (held + summary.meetingsScheduled));
    final rings = [
      (meetVal, min != null ? '$held/$min' : '$held', c.pBright, s.rpMeetingsHeld),
      ((summary.attendanceRate ?? 0) / 100, summary.attendanceRate == null ? '–' : '${summary.attendanceRate}%', c.a, s.rpAttendance),
      ((summary.executionRate ?? 0) / 100, summary.executionRate == null ? '–' : '${summary.executionRate}%', c.ok, s.rpCarriedOut),
    ];
    final stats = [
      (Symbols.event_upcoming_rounded, McTone.a, summary.meetingsScheduled, s.meetingsScheduledLabel),
      (Symbols.approval_rounded, McTone.p, summary.decisions, s.rpDecisionsTab),
      (Symbols.assignment_late_rounded, McTone.bad, summary.decisionsOverdue, s.rpOverdueDecisions),
      (Symbols.assignment_rounded, McTone.p, summary.openTasks, s.rpOpenTasks),
      (Symbols.alarm_rounded, McTone.bad, summary.overdueTasks, s.rpOverdueTasks),
      (Symbols.forward_to_inbox_rounded, McTone.s, summary.circulationsApproved, s.rpApprovedCirc),
    ];
    final levelTone = switch (summary.meetingsLevel) {
      ComplianceLevel.ok => McTone.ok,
      ComplianceLevel.warning => McTone.warn,
      ComplianceLevel.reached => McTone.bad,
    };

    Widget stat((IconData, McTone, int, String) e) {
      final (icon, tone, n, label) = e;
      final (_, strong) = c.tone(tone);
      return Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            McTile(icon, tone: tone, size: McTileSize.sm),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrawableText(
                    text: '$n',
                    size: 18,
                    fontWeight: FontWeight.w800,
                    color: n == 0 ? c.faint : (tone == McTone.bad ? strong : c.ink),
                  ),
                  DrawableText(text: label, size: 11, fontWeight: FontWeight.w600, color: c.muted, maxLines: 2),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, (v, text, color, label)) in rings.indexed)
                Expanded(
                  child: McRise(
                    step: i + 1,
                    pop: true,
                    child: Semantics(
                      label: '$label $text',
                      excludeSemantics: true,
                      child: Column(
                        children: [
                          ReportRing(value: v.clamp(0.0, 1.0), text: text, color: color, size: 74),
                          const SizedBox(height: 6),
                          DrawableText(
                            text: label,
                            size: 11.5,
                            fontWeight: FontWeight.w600,
                            color: c.muted,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          for (var r = 0; r < stats.length; r += 2) ...[
            if (r > 0) const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: stat(stats[r])),
                const SizedBox(width: 8),
                Expanded(child: stat(stats[r + 1])),
              ],
            ),
          ],
          if (min != null || summary.membersAtLimit > 0) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (min != null) McChip(summary.meetingsLevel.meetingsLabel, tone: levelTone, dot: true),
                if (summary.membersAtLimit > 0)
                  McChip(
                    s.membersAtLimit(summary.membersAtLimit),
                    tone: McTone.bad,
                    icon: Symbols.person_alert_rounded,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------- rows --

class _Rows extends StatelessWidget {
  const _Rows({required this.children, required this.empty, required this.icon});

  final List<Widget> children;
  final String empty;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return McEmpty(icon: icon, tone: McTone.muted, title: empty);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: McRise(step: math.min(i + 1, 7), child: child),
          ),
      ],
    );
  }
}

/// A decision (`.dr10`): number, meeting, text and how far its tasks went.
class _DecisionRow extends StatelessWidget {
  const _DecisionRow({required this.decision});

  final AnnualDecision decision;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final d = decision;
    final done = d.tasks > 0 && d.progress >= 100;
    final color = d.overdue > 0 ? c.warn : (done ? c.ok : c.pBright);
    final (lineIcon, lineColor) = d.overdue > 0
        ? (Symbols.assignment_late_rounded, c.warn)
        : (done ? (Symbols.task_alt_rounded, c.ok) : (Symbols.checklist_rounded, c.muted));

    return McCard(
      padding: const EdgeInsets.all(14),
      onTap: d.meetingId.isEmpty
          ? null
          : () => context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: d.meetingId}),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (d.numberLabel.isNotEmpty) ...[
                _Badge(icon: Symbols.approval_rounded, text: d.numberLabel),
                const SizedBox(width: 8),
              ],
              if (d.meetingTitle.isNotEmpty)
                Expanded(
                  child: DrawableText(
                    text: d.meetingTitle,
                    size: 12,
                    fontWeight: FontWeight.w600,
                    color: c.muted,
                    maxLines: 1,
                    drawablePadding: 4,
                    drawableStart: McIcon(Symbols.event_rounded, size: 15, color: c.faint),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          DrawableText(
            text: d.statement.isEmpty ? '—' : d.statement,
            size: 13.5,
            fontWeight: FontWeight.w600,
            color: c.ink,
            matchParent: true,
            maxLines: 4,
          ),
          const SizedBox(height: 10),
          if (d.tasks > 0) ...[
            Row(
              children: [
                Expanded(child: _Bar(value: d.progress / 100, color: color)),
                const SizedBox(width: 10),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: DrawableText(text: '${d.progress}%', size: 13, fontWeight: FontWeight.w800, color: color),
                ),
              ],
            ),
            const SizedBox(height: 6),
            DrawableText(
              text: d.overdue > 0
                  ? s.rpTasksOverdueTail(d.completed, d.tasks, d.overdue)
                  : s.tasksDoneOf(d.completed, d.tasks),
              size: 12,
              fontWeight: FontWeight.w600,
              color: lineColor,
              drawablePadding: 5,
              drawableStart: McIcon(lineIcon, size: 15, color: lineColor),
            ),
          ] else
            DrawableText(
              text: s.noTasksForDecision,
              size: 12,
              fontWeight: FontWeight.w600,
              color: c.muted,
              drawablePadding: 5,
              drawableStart: McIcon(Symbols.link_off_rounded, size: 15, color: c.faint),
            ),
        ],
      ),
    );
  }
}

/// A meeting (`.mt10r`): date, title, attendance or when, status.
class _MeetingRow extends StatelessWidget {
  const _MeetingRow({required this.meeting});

  final AnnualMeeting meeting;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final m = meeting;
    final date = m.fromDate;
    final upcoming = m.status == MeetingStatus.planned || m.status == MeetingStatus.scheduled;
    final tone = switch (m.status) {
      MeetingStatus.planned || MeetingStatus.scheduled => McTone.p,
      MeetingStatus.running => McTone.ok,
      MeetingStatus.postponed => McTone.warn,
      MeetingStatus.canceled => McTone.bad,
      MeetingStatus.completed || MeetingStatus.archived => McTone.a,
    };

    return McCard(
      padding: const EdgeInsets.all(12),
      onTap: m.id.isEmpty ? null : () => context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: m.id}),
      child: Row(
        children: [
          if (date != null) McDateBlock(date: date, color: upcoming ? c.pIco : c.a) else McTile(Symbols.event_rounded, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: m.title, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                const SizedBox(height: 5),
                if (!upcoming && m.invited > 0) ...[
                  DrawableText(
                    text: s.attendedOf(m.attended, m.invited),
                    size: 12,
                    fontWeight: FontWeight.w600,
                    color: c.ink2,
                    drawablePadding: 4,
                    drawableStart: McIcon(Symbols.how_to_reg_rounded, size: 15, color: c.muted),
                  ),
                  const SizedBox(height: 5),
                  _Bar(value: m.attended / m.invited, color: c.a, height: 5),
                ] else if (date != null)
                  DrawableText(
                    text: DateFormat.EEEE(locale).add_jm().format(date),
                    size: 12,
                    fontWeight: FontWeight.w600,
                    color: c.ink2,
                    drawablePadding: 4,
                    drawableStart: McIcon(Symbols.schedule_rounded, size: 15, color: c.muted),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          McChip(m.status.realName, tone: tone),
        ],
      ),
    );
  }
}

/// A circulation (`.ci10`): outcome tile, number, title, outcome.
class _CirculationRow extends StatelessWidget {
  const _CirculationRow({required this.item});

  final AnnualCirculation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final outcome = item.outcome;
    final approved = outcome == CirculationOutcome.approved;
    final tone = outcome == null ? McTone.muted : (approved ? McTone.ok : McTone.bad);

    return McCard(
      padding: const EdgeInsets.all(12),
      onTap: item.id.isEmpty
          ? null
          : () => context.pushNamed(RouteName.circulation, queryParameters: {RouteParam.id: item.id}),
      child: Row(
        children: [
          McTile(
            outcome == null ? Symbols.lock_rounded : (approved ? Symbols.verified_rounded : Symbols.block_rounded),
            tone: tone,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.numberLabel.isNotEmpty) ...[
                  _Badge(icon: Symbols.tag_rounded, text: item.numberLabel),
                  const SizedBox(height: 5),
                ],
                DrawableText(text: item.title, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 3),
              ],
            ),
          ),
          if (outcome != null) ...[
            const SizedBox(width: 8),
            McChip(outcome.label, tone: tone),
          ],
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: c.pSoft, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          McIcon(icon, size: 14, color: c.pIco),
          const SizedBox(width: 3),
          Directionality(
            textDirection: TextDirection.ltr,
            child: DrawableText(text: text, size: 12, fontWeight: FontWeight.w800, color: c.p),
          ),
        ],
      ),
    );
  }
}

/// A rounded progress bar (`.pb10`).
class _Bar extends StatelessWidget {
  const _Bar({required this.value, required this.color, this.height = 8});

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final still = MediaQuery.disableAnimationsOf(context);
    return ExcludeSemantics(
      child: Container(
        height: height,
        decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(99)),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? value : 0, end: value.clamp(0.0, 1.0)),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: v,
            child: DecoratedBox(
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}

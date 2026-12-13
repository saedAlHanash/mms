import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/committees/ui/widgets/report_kit.dart';
import 'package:mms/features/workload/bloc/workload_cubit/workload_cubit.dart';
import 'package:mms/features/workload/data/response/workload_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// A committee's workload (S10): totals, then the members from the busiest,
/// each with a bar of overdue / due this week / the rest and a red edge
/// when something is overdue; a member's tasks open in a sheet. A plain
/// member sees their own figures and tasks.
class WorkloadPage extends StatefulWidget {
  const WorkloadPage({super.key, this.committeeName = ''});

  final String committeeName;

  @override
  State<WorkloadPage> createState() => _WorkloadPageState();
}

class _WorkloadPageState extends State<WorkloadPage> {
  /// Whose tasks were asked for on the "mine" view.
  String _asked = '';

  void _askMine(Workload data) {
    if (!data.onlyMine) return;
    final id = data.members.first.partyId;
    if (_asked == id) return;
    _asked = id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<WorkloadCubit>().getTasks(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<WorkloadCubit>();

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<WorkloadCubit, WorkloadInitial>(
        builder: (context, state) {
          final data = state.result;
          final mine = data.onlyMine;
          _askMine(data);

          final Widget content;
          if (state.loading && data.isEmpty) {
            content = const ReportSkeleton();
          } else if (state.statuses == CubitStatuses.error && data.isEmpty) {
            content = McEmpty(
              icon: Symbols.cloud_off_rounded,
              tone: McTone.bad,
              title: s.workloadUnavailable,
              text: s.crNfS,
              actionText: s.retry,
              onAction: cubit.getData,
            );
          } else if (data.members.isEmpty) {
            content = McEmpty(
              icon: Symbols.assignment_ind_rounded,
              tone: McTone.p,
              title: s.noWorkload,
              text: s.noWorkloadDescription,
            );
          } else if (mine) {
            content = _Mine(row: data.members.first, state: state);
          } else {
            final maxOpen = data.members.fold<int>(1, (m, e) => math.max(m, e.open));
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McCounterRow(
                  children: [
                    McCounterCard(
                      icon: Symbols.assignment_rounded,
                      value: data.openTasks,
                      label: s.workloadOpen,
                      tone: McTone.p,
                    ),
                    McCounterCard(
                      icon: Symbols.assignment_late_rounded,
                      value: data.overdueTasks,
                      label: s.workloadOverdue,
                      tone: McTone.bad,
                      delay: const Duration(milliseconds: 80),
                    ),
                    McCounterCard(
                      icon: Symbols.person_off_rounded,
                      value: data.unassigned,
                      label: s.workloadUnassigned,
                      tone: McTone.muted,
                      delay: const Duration(milliseconds: 160),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                CommitteeSectionHeader(
                  icon: Symbols.groups_rounded,
                  title: s.members,
                  count: data.members.length,
                ),
                const SizedBox(height: 10),
                McCardGrid(
                  children: [
                    for (final (i, row) in data.members.indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: McRise(
                          step: math.min(i + 2, 8),
                          child: _MemberCard(row: row, maxOpen: maxOpen, onTap: () => _showTasks(context, cubit, row)),
                        ),
                      ),
                  ],
                ),
              ],
            );
          }

          final facts = <(IconData?, String)>[
            if (mine)
              (Symbols.person_rounded, s.rpYourTasks)
            else if (data.members.isEmpty)
              (Symbols.assignment_ind_rounded, s.rpPerMember)
            else ...[
              (Symbols.groups_rounded, s.membersCount(data.members.length)),
              (Symbols.assignment_rounded, s.rpOpenTasksN(data.openTasks)),
            ],
          ];

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: () {
              _asked = '';
              return cubit.getData();
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: ReportBand(
                    title: s.workload,
                    icon: Symbols.assignment_ind_rounded,
                    name: widget.committeeName,
                    facts: facts,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    McLayout.gutter(context, max: 1040),
                    16,
                    McLayout.gutter(context, max: 1040),
                    MediaQuery.paddingOf(context).bottom + 28,
                  ),
                  sliver: SliverToBoxAdapter(child: content),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _showTasks(BuildContext context, WorkloadCubit cubit, WorkloadRow row) {
    final s = S.of(context);
    cubit.getTasks(row.partyId);
    return showMcSheet<void>(
      context,
      title: row.isMe ? s.myTasks : s.tasksOf(row.name),
      subtitle: s.rpTasksSub(row.open, row.overdue, row.dueSoon),
      icon: Symbols.assignment_ind_rounded,
      tone: row.overdue > 0 ? McTone.bad : McTone.p,
      child: BlocProvider.value(value: cubit, child: const _TaskList(inSheet: true)),
    );
  }
}

// --------------------------------------------------------------- member --

/// One member (`.wr10`): avatar, name, role, the bar and four figures.
class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.row, required this.maxOpen, required this.onTap});

  final WorkloadRow row;
  final int maxOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final late = row.overdue > 0;
    final rest = math.max(0, row.open - row.overdue - row.dueSoon);

    return McCard(
      onTap: onTap,
      edge: late ? c.bad : null,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CommitteeAvatar(name: row.name, tone: committeeTone(row.membershipType), size: 42),
              const SizedBox(width: 10),
              Expanded(
                child: DrawableText(
                  text: row.isMe ? '${row.name} (${s.you})' : row.name,
                  size: 14.5,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                  maxLines: 1,
                ),
              ),
              RoleChip(row.membershipType),
              const SizedBox(width: 4),
              McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true),
            ],
          ),
          const SizedBox(height: 12),
          _LoadBar(overdue: row.overdue, soon: row.dueSoon, rest: rest, max: maxOpen),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ReportFigure(value: row.open, label: s.workloadOpen, color: c.ink),
              ),
              Expanded(
                child: ReportFigure(value: row.overdue, label: s.workloadOverdue, color: c.bad),
              ),
              Expanded(
                child: ReportFigure(value: row.dueSoon, label: s.rpThisWeek, color: c.warn),
              ),
              Expanded(
                child: ReportFigure(value: row.completedThisYear, label: s.rpDoneYear, color: c.ok),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Overdue, due this week and the rest, against the busiest member (`.lb10`).
class _LoadBar extends StatelessWidget {
  const _LoadBar({required this.overdue, required this.soon, required this.rest, required this.max});

  final int overdue, soon, rest, max;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final parts = [(overdue, c.bad), (soon, c.warn), (rest, c.pBright)].where((e) => e.$1 > 0).toList();
    final used = overdue + soon + rest;
    final still = MediaQuery.disableAnimationsOf(context);

    return ExcludeSemantics(
      child: Container(
        height: 8,
        decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(99)),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          builder: (context, t, _) => FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: (used / math.max(1, max)).clamp(0.0, 1.0) * t,
            child: Row(
              children: [
                for (final (i, (n, color)) in parts.indexed) ...[
                  if (i > 0) const SizedBox(width: 2),
                  Expanded(
                    flex: n,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------- mine --

/// A member's own figures and tasks (`.me10`).
class _Mine extends StatelessWidget {
  const _Mine({required this.row, required this.state});

  final WorkloadRow row;
  final WorkloadInitial state;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final figs = [
      (Symbols.assignment_rounded, McTone.p, row.open, s.workloadOpen),
      (Symbols.assignment_late_rounded, McTone.bad, row.overdue, s.workloadOverdue),
      (Symbols.event_upcoming_rounded, McTone.warn, row.dueSoon, s.rpDueWeek),
      (Symbols.task_alt_rounded, McTone.ok, row.completedThisYear, s.rpDoneYear),
    ];

    Widget tile((IconData, McTone, int, String) f) {
      final (icon, tone, n, label) = f;
      final (soft, strong) = c.tone(tone);
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: soft.withValues(alpha: .55), borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            McTile(icon, tone: tone, size: McTileSize.sm),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrawableText(text: '$n', size: 20, fontWeight: FontWeight.w800, color: n == 0 ? c.faint : strong),
                  DrawableText(text: label, size: 11, fontWeight: FontWeight.w600, color: c.muted, maxLines: 2),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        McRise(
          step: 1,
          child: McCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CommitteeAvatar(name: row.name, tone: committeeTone(row.membershipType), size: 44),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DrawableText(
                            text: '${row.name} (${s.you})',
                            size: 15,
                            fontWeight: FontWeight.w700,
                            color: c.ink,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 4),
                          RoleChip(row.membershipType),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: tile(figs[0])),
                    const SizedBox(width: 8),
                    Expanded(child: tile(figs[1])),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: tile(figs[2])),
                    const SizedBox(width: 8),
                    Expanded(child: tile(figs[3])),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        CommitteeSectionHeader(
          icon: Symbols.assignment_rounded,
          title: s.myTasks,
          count: state.tasksLoading ? null : state.tasks.length,
        ),
        const SizedBox(height: 10),
        const _TaskList(),
      ],
    );
  }
}

// ---------------------------------------------------------------- tasks --

/// The tasks loaded into the cubit: overdue first, then by due date (`.tk10l`).
class _TaskList extends StatelessWidget {
  const _TaskList({this.inSheet = false});

  final bool inSheet;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<WorkloadCubit, WorkloadInitial>(
      buildWhen: (p, n) => p.tasks != n.tasks || p.tasksLoading != n.tasksLoading || p.tasksError != n.tasksError,
      builder: (context, state) {
        if (state.tasksLoading) {
          return const Column(
            children: [
              McSkel(height: 84, radius: 18),
              SizedBox(height: 8),
              McSkel(height: 84, radius: 18),
            ],
          );
        }
        if (state.tasks.isEmpty) {
          return McEmpty(
            icon: state.tasksError.isNotEmpty ? Symbols.cloud_off_rounded : Symbols.task_alt_rounded,
            tone: state.tasksError.isNotEmpty ? McTone.bad : McTone.ok,
            title: state.tasksError.isNotEmpty ? state.tasksError : s.rpNoTasksMember,
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, task) in state.tasks.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: McRise(
                  step: math.min(i + 1, 6),
                  child: _TaskTile(task: task, inSheet: inSheet),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// A task (`.tk10`): its state tile, code and status, name and when it's due;
/// opens its meeting.
class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task, required this.inSheet});

  final WorkloadTask task;
  final bool inSheet;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final due = task.dueDate;
    final soon = !task.overdue && due != null && due.difference(DateTime.now()).inDays < 7;
    final (tone, icon, dueIcon) = task.overdue
        ? (McTone.bad, Symbols.assignment_late_rounded, Symbols.event_busy_rounded)
        : soon
        ? (McTone.warn, Symbols.event_upcoming_rounded, Symbols.event_upcoming_rounded)
        : (McTone.p, Symbols.assignment_rounded, Symbols.event_rounded);
    final dueColor = task.overdue ? c.bad : (soon ? c.warn : c.muted);
    final statusTone = switch (task.status) {
      MeetingTaskStatus.onHold => McTone.warn,
      MeetingTaskStatus.inProgress => McTone.p,
      MeetingTaskStatus.cancelled => McTone.muted,
      MeetingTaskStatus.completed => McTone.ok,
    };
    final canOpen = task.meetingId.isNotEmpty;

    return McCard(
      edge: task.overdue ? c.bad : null,
      padding: const EdgeInsets.all(12),
      onTap: canOpen
          ? () {
              if (inSheet) Navigator.of(context).pop();
              context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: task.meetingId});
            }
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McTile(icon, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (task.code.isNotEmpty) ...[
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: DrawableText(text: task.code, size: 11.5, fontWeight: FontWeight.w800, color: c.muted),
                      ),
                      const SizedBox(width: 6),
                    ],
                    McChip(task.status.label, tone: statusTone),
                  ],
                ),
                const SizedBox(height: 5),
                DrawableText(text: task.name, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 3),
                if (due != null) ...[
                  const SizedBox(height: 5),
                  DrawableText(
                    text: task.overdue
                        ? s.rpOverdueDue(DateFormat.yMMMd(locale).format(due))
                        : s.dueOn(DateFormat.yMMMd(locale).format(due)),
                    size: 12,
                    fontWeight: FontWeight.w700,
                    color: dueColor,
                    drawablePadding: 5,
                    drawableStart: McIcon(dueIcon, size: 15, color: dueColor),
                  ),
                ],
              ],
            ),
          ),
          if (canOpen) ...[
            const SizedBox(width: 4),
            McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true),
          ],
        ],
      ),
    );
  }
}

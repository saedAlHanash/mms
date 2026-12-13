import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/committees/bloc/committee_cubit/committee_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/delegation/ui/widgets/delegation_widgets.dart';
import 'package:mms/features/documents/data/response/documents_response.dart';
import 'package:mms/features/goals/data/response/goals_response.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The committee (S3): the band with its name, the user's role and when it
/// was formed, four counters on the band's edge (members, this year's
/// meetings, circulations, attendance) and tabs that stay on top while
/// scrolling: overview, goals, documents and the tools (lead tools for the
/// chair and secretary).
class CommitteePage extends StatefulWidget {
  const CommitteePage({super.key});

  @override
  State<CommitteePage> createState() => _CommitteePageState();
}

enum _Tab { overview, goals, docs, tools }

class _CommitteePageState extends State<CommitteePage> {
  _Tab? _tab;

  Future<void> _refresh() async {
    context.read<DelegationsCubit>().getData();
    context.read<CirculationsCubit>().getData();
    context.read<MeetingsCubit>().getData(newData: true);
    await context.read<CommitteeCubit>().getData(newData: true);
  }

  String get _lang => Localizations.localeOf(context).languageCode;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<CommitteeCubit, CommitteeInitial>(
        builder: (context, state) {
          final item = state.result;
          if (state.loading && item.id.isEmpty) return const _Skeleton();
          final lead = item.member.membershipType.isLead;
          final tab = _tab ?? (lead ? _Tab.tools : _Tab.overview);
          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: _refresh,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: McOverlap(
                    overlap: 44,
                    top: _band(item),
                    bottom: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: McRise(step: 3, child: _counters(item)),
                    ),
                  ),
                ),
                // Tablet: every section at once, the tools in their own column.
                if (!context.wide) McStickyTabs(label: S.of(context).cmtSections, child: _tabs(item, tab)),
                SliverPadding(
                  padding: context.wide
                      ? EdgeInsets.fromLTRB(24, 18, 24, MediaQuery.paddingOf(context).bottom + 28)
                      : EdgeInsets.fromLTRB(McLayout.gutter(context), 0, McLayout.gutter(context), MediaQuery.paddingOf(context).bottom + 28),
                  sliver: SliverToBoxAdapter(
                    child: context.wide ? _dashboard(item) : AnimatedSwitcher(
                      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 260),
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
                      child: KeyedSubtree(key: ValueKey(tab), child: _panel(item, tab)),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------- band --

  Widget _band(Committee item) {
    final c = context.mc;
    final s = S.of(context);
    final role = item.member.membershipType;
    final (_, strong) = c.tone(committeeTone(role));
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(
            title: s.cmtTitle,
            actions: [
              McGlassButton(
                icon: Symbols.calendar_month_rounded,
                tooltip: s.meetings,
                onTap: () => _openMeetings(item),
              ),
            ],
          ),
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
                  child: McIcon(committeeIcon(role), size: 30, color: strong, fill: true),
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
                          text: item.name,
                          size: 22,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      McGlassPill(
                        items: [
                          (roleIcon(role), role.name),
                          if (item.formationDate != null)
                            (
                              Symbols.event_rounded,
                              s.cmtFormed(DateFormat('d MMM y', _lang).format(item.formationDate!.toLocal())),
                            ),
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

  // ------------------------------------------------------------ counters --

  Widget _counters(Committee item) {
    final s = S.of(context);
    final lead = item.member.membershipType.isLead;
    return BlocBuilder<MeetingsCubit, MeetingsInitial>(
      builder: (context, meetingsState) => BlocBuilder<CirculationsCubit, CirculationsInitial>(
        builder: (context, circulations) {
          final data = CommitteeMeetings(meetingsState.result);
          final now = data.now;

          final leads = item.members.where((m) => m.membershipType.isLead).length;
          final rest = item.members.length - leads;

          final year = data.year(item.id);
          final next = data.next(item.id);
          final String nextText;
          if (next == null) {
            nextText = s.cmtNoNext;
          } else if (DateUtils.isSameDay(next, now)) {
            nextText = s.cmtNextToday(DateFormat('HH:mm', _lang).format(next));
          } else {
            nextText = s.cmtNextOn(DateFormat('d MMM', _lang).format(next));
          }

          final awaiting = circulations.awaitingMyVote;
          final open = circulations.result.where((e) => e.status == CirculationStatus.open).length;

          final (came, of) = data.attendance(item.id, myId: AppProvider.getParty.id, everyone: lead);
          final pct = of == 0 ? 0 : (came * 100 / of).round();
          final String attendSub;
          if (of == 0) {
            attendSub = s.cmtNoneHeld;
          } else if (lead) {
            attendSub = s.cmtCommitteeAvg;
          } else {
            attendSub = s.cmtAttendedOf('$came', '$of');
          }

          return Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: McCounterCard(
                      icon: Symbols.group_rounded,
                      value: item.members.length,
                      label: s.members,
                      sub: s.cmtLeadsAndMembers(s.cmtLeads(leads), s.homeMembers(rest)),
                      onTap: () => context.pushNamed(RouteName.committeeMembers, extra: item),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: McCounterCard(
                      icon: Symbols.calendar_month_rounded,
                      value: year.$2,
                      label: s.cmtMeetingsIn('${now.year}'),
                      sub: nextText,
                      tone: McTone.a,
                      delay: const Duration(milliseconds: 100),
                      onTap: () => _openMeetings(item),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: McCounterCard(
                      icon: Symbols.how_to_vote_rounded,
                      value: awaiting > 0 ? awaiting : open,
                      label: s.cmtCirculations,
                      sub: awaiting > 0 ? s.cmtWaitingVote : (open > 0 ? s.cmtOpenVotes : s.cmtNoneOpen),
                      tone: McTone.s,
                      delay: const Duration(milliseconds: 200),
                      onTap: () => _openCirculations(item),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: McCounterCard(
                      icon: Symbols.event_available_rounded,
                      value: pct,
                      suffix: '%',
                      label: s.cmtAttendance,
                      sub: attendSub,
                      tone: of > 0 && pct < 75 ? McTone.warn : McTone.ok,
                      delay: const Duration(milliseconds: 300),
                      onTap: () => context.pushNamed(RouteName.compliance, queryParameters: {RouteParam.id: item.id, RouteParam.name: item.name}),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void _openMeetings(Committee item) {
    context.pushNamed(
      RouteName.calenderMeetings,
      extra: FilterRequest(filters: {'committeeId': Filter(name: 'committeeId', val: item.id)}),
    );
  }

  Future<void> _openCirculations(Committee item) async {
    final cubit = context.read<CirculationsCubit>();
    await context.pushNamed(
      RouteName.circulations,
      queryParameters: {RouteParam.id: item.id, RouteParam.name: item.name},
    );
    cubit.getData();
  }

  // ---------------------------------------------------------------- tabs --

  Widget _tabs(Committee item, _Tab tab) {
    final c = context.mc;
    final s = S.of(context);
    final lead = item.member.membershipType.isLead;
    return McTabs(
      index: tab.index,
      onChanged: (i) {
        HapticFeedback.selectionClick();
        setState(() => _tab = _Tab.values[i]);
      },
      items: [
        McTabItem(label: s.cmtOverview, icon: Symbols.space_dashboard_rounded, color: c.pIco),
        McTabItem(label: s.cmtGoals, icon: Symbols.target_rounded, color: c.ok, count: item.goals.length),
        McTabItem(label: s.cmtDocs, icon: Symbols.folder_copy_rounded, color: c.s, count: item.documents.length),
        McTabItem(
          label: lead ? s.cmtLeadTools : s.cmtTools,
          icon: lead ? Symbols.crown_rounded : Symbols.widgets_rounded,
          color: c.a,
        ),
      ],
    );
  }

  /// Tablet: overview, goals and documents beside the tools.
  Widget _dashboard(Committee item) {
    final s = S.of(context);
    final lead = item.member.membershipType.isLead;
    Widget header(IconData icon, String title, McTone tone, [int? count]) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CommitteeSectionHeader(icon: icon, title: title, tone: tone, count: count),
    );
    return McTwoColumns(
      gap: 22,
      startFlex: 112,
      start: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header(Symbols.space_dashboard_rounded, s.cmtOverview, McTone.p),
          _overview(item),
          const SizedBox(height: 20),
          header(Symbols.target_rounded, s.cmtGoals, McTone.ok, item.goals.length),
          _goals(item),
          const SizedBox(height: 20),
          header(Symbols.folder_copy_rounded, s.cmtDocs, McTone.s, item.documents.length),
          _docs(item),
        ],
      ),
      end: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header(lead ? Symbols.crown_rounded : Symbols.widgets_rounded, lead ? s.cmtLeadTools : s.cmtTools, McTone.a),
          _tools(item),
        ],
      ),
    );
  }

  Widget _panel(Committee item, _Tab tab) => switch (tab) {
        _Tab.overview => _overview(item),
        _Tab.goals => _goals(item),
        _Tab.docs => _docs(item),
        _Tab.tools => _tools(item),
      };

  Widget _overview(Committee item) {
    final c = context.mc;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ActingAsBanner(),
        McCard(
          roomy: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DrawableText(text: s.cmtDescription, size: 12.5, fontWeight: FontWeight.w700, color: c.muted),
              const SizedBox(height: 6),
              _ExpandableText(text: item.description, emptyText: s.noCommitteeDescription),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
                decoration: BoxDecoration(
                  color: c.sub,
                  borderRadius: BorderRadius.circular(14),
                  border: BorderDirectional(start: BorderSide(color: c.pBright, width: 3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    McIcon(Symbols.format_quote_rounded, color: c.pIco, fill: true),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DrawableText(text: s.cmtStatement, size: 11.5, fontWeight: FontWeight.w700, color: c.muted),
                          const SizedBox(height: 3),
                          DrawableText(
                            text: item.statement.trim().isEmpty ? s.noCommitteeStatement : item.statement,
                            size: 13.5,
                            fontWeight: item.statement.trim().isEmpty ? FontWeight.w400 : FontWeight.w600,
                            color: item.statement.trim().isEmpty ? c.muted : c.ink,
                          ),
                        ],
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

  Widget _goals(Committee item) {
    final s = S.of(context);
    if (item.goals.isEmpty) {
      return McEmpty(icon: Symbols.target_rounded, tone: McTone.ok, title: s.noGoalsYet, text: s.noGoalsYetDescription);
    }
    return Column(
      children: [
        for (var i = 0; i < item.goals.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: McRise(step: i, child: _GoalCard(goal: item.goals[i])),
          ),
      ],
    );
  }

  Widget _docs(Committee item) {
    final s = S.of(context);
    if (item.documents.isEmpty) {
      return McEmpty(
        icon: Symbols.folder_copy_rounded,
        tone: McTone.s,
        title: s.noDocumentsYet,
        text: s.noDocumentsYetDescription,
      );
    }
    return McRise(
      child: CommitteeRowsCard(children: [for (final d in item.documents) _DocumentRow(document: d)]),
    );
  }

  Widget _tools(Committee item) {
    final s = S.of(context);
    final lead = item.member.membershipType.isLead;
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      builder: (context, delegations) {
        // Leads, and a delegate with the Decisions scope, answer recommendations.
        final acting = delegations.actingAs;
        final answers = lead || (acting != null && acting.scopes & DelegationScope.decisions.flag != 0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            McRise(
              child: CommitteeRowsCard(
                children: [
                  _ToolRow(
                    icon: Symbols.event_available_rounded,
                    tone: lead ? McTone.warn : McTone.ok,
                    title: lead ? s.cmtToolCompliance : s.cmtToolMyAttendance,
                    sub: lead ? s.cmtToolComplianceSub : s.cmtToolMyAttendanceSub,
                    onTap: () => context.pushNamed(RouteName.compliance, queryParameters: {RouteParam.id: item.id, RouteParam.name: item.name}),
                  ),
                  // The annual report is for the chair and the secretary.
                  if (lead)
                    _ToolRow(
                      icon: Symbols.insights_rounded,
                      tone: McTone.a,
                      title: s.cmtToolReport,
                      sub: s.cmtToolReportSub,
                      onTap: () => context.pushNamed(RouteName.annualReport, queryParameters: {RouteParam.id: item.id, RouteParam.name: item.name}),
                    ),
                  _ToolRow(
                    icon: Symbols.assignment_ind_rounded,
                    tone: McTone.p,
                    title: s.cmtToolWorkload,
                    sub: s.cmtToolWorkloadSub,
                    onTap: () => context.pushNamed(RouteName.workload, queryParameters: {RouteParam.id: item.id, RouteParam.name: item.name}),
                  ),
                  _ToolRow(
                    icon: Symbols.recommend_rounded,
                    tone: McTone.s,
                    title: s.cmtToolRecs,
                    sub: answers ? s.cmtToolRecsLeadSub : s.cmtToolRecsSub,
                    onTap: () => context.pushNamed(
                      RouteName.recommendations,
                      queryParameters: {RouteParam.id: item.id, 'lead': answers ? '1' : '0'},
                    ),
                  ),
                ],
              ),
            ),
            McRise(step: 1, child: DelegationsSection(committee: item)),
          ],
        );
      },
    );
  }
}

// ----------------------------------------------------------------- rows --

class _ToolRow extends StatelessWidget {
  const _ToolRow({required this.icon, required this.tone, required this.title, required this.sub, required this.onTap});

  final IconData icon;
  final McTone tone;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              McTile(icon, tone: tone, size: McTileSize.sm),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DrawableText(text: title, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1),
                    DrawableText(text: sub, size: 12, color: c.muted, maxLines: 2),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true),
            ],
          ),
        ),
      ),
    );
  }
}

class _DocumentRow extends StatelessWidget {
  const _DocumentRow({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final mime = document.media.mime.toLowerCase();
    final name = document.name.isNotEmpty ? document.name : document.media.originalFileName;
    final ext = name.contains('.') ? name.split('.').last : document.media.fileName.split('.').last;
    final (icon, tone) = switch (mime) {
      _ when mime.contains('pdf') => (Symbols.picture_as_pdf_rounded, McTone.bad),
      _ when mime.startsWith('image') => (Symbols.image_rounded, McTone.p),
      _ when mime.contains('sheet') || mime.contains('excel') => (Symbols.table_chart_rounded, McTone.ok),
      _ => (Symbols.description_rounded, McTone.a),
    };
    final (soft, strong) = c.tone(tone);
    final lang = Localizations.localeOf(context).languageCode;
    final date = document.documentDate == null ? null : DateFormat('d MMM y', lang).format(document.documentDate!.toLocal());
    final published = document.isPublished;
    final meta = [
      if (ext.isNotEmpty && ext.length <= 5) ext.toUpperCase(),
      ?date,
      if (!published) s.cmtDocNotPublished,
    ].join(' · ');
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(11)),
              alignment: Alignment.center,
              child: McIcon(icon, size: 20, color: strong),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DrawableText(text: name, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                  if (meta.isNotEmpty) DrawableText(text: meta, size: 12, color: c.muted, maxLines: 1),
                ],
              ),
            ),
            const SizedBox(width: 8),
            CommitteeRoundButton(
              icon: Symbols.download_rounded,
              tooltip: s.download,
              onTap: published ? () => LauncherHelper.openPage(document.media.savedPath) : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// A goal (`.cmc.gl`): a ring with how much of its time has passed (from
/// its first task's start to its date), its name, dates and tasks. Tap to
/// see the tasks.
class _GoalCard extends StatefulWidget {
  const _GoalCard({required this.goal});

  final Goal goal;

  @override
  State<_GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends State<_GoalCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final g = widget.goal;
    final lang = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat('d MMM y', lang);
    final now = DateTime.now();

    final starts = g.tasks.map((t) => t.startDate).whereType<DateTime>().toList()..sort();
    final ends = g.tasks.map((t) => t.dueDate).whereType<DateTime>().toList()..sort();
    final start = starts.firstOrNull?.toLocal();
    final end = (g.goalDate ?? ends.lastOrNull)?.toLocal();

    int? pct;
    if (start != null && end != null && end.isAfter(start)) {
      pct = (now.difference(start).inMinutes * 100 / end.difference(start).inMinutes).round().clamp(0, 100);
    } else if (end != null) {
      pct = now.isAfter(end) ? 100 : null;
    }
    final overdue = end != null && now.isAfter(end);
    final color = overdue || (pct ?? 0) >= 85 ? c.warn : ((pct ?? 0) >= 50 ? c.a : c.ok);

    final dates = switch ((start, end)) {
      (final a?, final b?) => '${fmt.format(a)} ← ${fmt.format(b)}',
      (null, final b?) => fmt.format(b),
      _ => s.cmtGoalNoDate,
    };
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final datesText = rtl ? dates : dates.replaceAll('←', '→');

    return McCard(
      roomy: true,
      onTap: g.tasks.isEmpty ? null : () => setState(() => _open = !_open),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Semantics(
                label: pct == null ? null : '${s.cmtGoalRing} $pct%',
                child: ExcludeSemantics(child: _Ring(value: (pct ?? 0) / 100, color: color, text: pct == null ? '–' : '$pct%')),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(text: g.name, size: 14.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        McIcon(Symbols.date_range_rounded, size: 15, color: c.muted),
                        const SizedBox(width: 4),
                        Flexible(child: DrawableText(text: datesText, size: 12, color: c.muted, maxLines: 1)),
                      ],
                    ),
                    const SizedBox(height: 3),
                    DrawableText(
                      text: [
                        s.cmtGoalTasks(g.tasks.length),
                        if (overdue) s.cmtGoalOverdue else if (pct != null) s.cmtGoalTimeUsed('$pct'),
                      ].join(' · '),
                      size: 12,
                      fontWeight: FontWeight.w600,
                      color: overdue ? c.warn : c.ink2,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              if (g.tasks.isNotEmpty)
                AnimatedRotation(
                  turns: _open ? .5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: McIcon(Symbols.expand_more_rounded, color: c.faint),
                ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Column(
                      children: [
                        for (final t in g.tasks) _TaskLine(task: t, fmt: fmt),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _TaskLine extends StatelessWidget {
  const _TaskLine({required this.task, required this.fmt});

  final Task task;
  final DateFormat fmt;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final due = task.dueDate?.toLocal();
    final late = due != null && DateTime.now().isAfter(due);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Container(width: 7, height: 7, decoration: BoxDecoration(color: c.line2, shape: BoxShape.circle)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: DrawableText(
              text: task.name.isNotEmpty ? task.name : task.description,
              size: 13,
              color: c.ink2,
              maxLines: 2,
            ),
          ),
          if (due != null) ...[
            const SizedBox(width: 8),
            DrawableText(text: fmt.format(due), size: 11.5, fontWeight: FontWeight.w600, color: late ? c.warn : c.muted),
          ],
        ],
      ),
    );
  }
}

/// The goal ring (`.gring`): a track and an arc that fills on first show.
class _Ring extends StatelessWidget {
  const _Ring({required this.value, required this.color, required this.text});

  final double value;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return SizedBox(
      width: 54,
      height: 54,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 1400),
        curve: const Cubic(.2, .8, .2, 1),
        builder: (_, v, child) => CustomPaint(painter: _RingPainter(v, color, c.sub), child: child),
        child: Center(child: DrawableText(text: text, size: 12.5, fontWeight: FontWeight.w800, color: c.ink)),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color, this.track);

  final double value;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 6.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = track);
    if (value > 0) canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * value, false, paint..color = color);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.value != value || old.color != color || old.track != track;
}

/// Text clamped to four lines with "Show more / Show less" when longer.
class _ExpandableText extends StatefulWidget {
  const _ExpandableText({required this.text, required this.emptyText});

  final String text;
  final String emptyText;

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  static const _maxLines = 4;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    if (widget.text.trim().isEmpty) {
      return DrawableText(text: widget.emptyText, size: 13.5, color: c.muted, matchParent: true);
    }
    final style = TextStyle(fontSize: 13.5, height: 1.6, color: c.ink2);
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: _maxLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              alignment: Alignment.topCenter,
              child: DrawableText(
                text: widget.text,
                style: Theme.of(context).textTheme.bodyMedium?.merge(style),
                maxLines: _expanded ? null : _maxLines,
                matchParent: true,
              ),
            ),
            if (overflows || _expanded)
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                style: TextButton.styleFrom(minimumSize: const Size(44, 44), padding: EdgeInsets.zero),
                child: DrawableText(
                  text: _expanded ? S.of(context).showLess : S.of(context).showMore,
                  size: 13,
                  fontWeight: FontWeight.w700,
                  color: c.pIco,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        McOverlap(
          overlap: 44,
          top: McHeroBand(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                McHeroBar(title: S.of(context).cmtTitle),
                const SizedBox(height: 12),
                const SizedBox(height: 64),
              ],
            ),
          ),
          bottom: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(children: [Expanded(child: McSkel(height: 120, radius: 16)), SizedBox(width: 10), Expanded(child: McSkel(height: 120, radius: 16))]),
                SizedBox(height: 10),
                Row(children: [Expanded(child: McSkel(height: 120, radius: 16)), SizedBox(width: 10), Expanded(child: McSkel(height: 120, radius: 16))]),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: Column(
            children: [
              McSkel(height: 96, radius: 24),
              SizedBox(height: 14),
              McSkel(height: 180, radius: 20),
            ],
          ),
        ),
      ],
    );
  }
}

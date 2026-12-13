import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/pages/committee_info_page.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/delegation/ui/pages/delegation_pages.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Where the committee rows go. The same rows sit on the phone committee
/// screen (N8) and in the tablet detail pane (TN3).
abstract final class CommitteeNav {
  static Map<String, String> _q(Committee c) => {RouteParam.id: c.id, RouteParam.name: c.name};

  static void meeting(BuildContext context, String id) =>
      context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: id});

  static void meetings(BuildContext context, Committee c) => context.pushNamed(
    RouteName.calenderMeetings,
    extra: FilterRequest(
      filters: {'committeeId': Filter(name: 'committeeId', val: c.id)},
    ),
  );

  static Future<void> circulations(BuildContext context, Committee c) async {
    final cubit = context.read<CirculationsCubit>();
    await context.pushNamed(RouteName.circulations, queryParameters: _q(c));
    cubit.getData();
  }

  static void members(BuildContext context, Committee c) => context.pushNamed(RouteName.committeeMembers, extra: c);

  static void info(BuildContext context, Committee c) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => CommitteeInfoPage(committee: c)));

  static void compliance(BuildContext context, Committee c) =>
      context.pushNamed(RouteName.compliance, queryParameters: _q(c));

  static void workload(BuildContext context, Committee c) =>
      context.pushNamed(RouteName.workload, queryParameters: _q(c));

  static void annualReport(BuildContext context, Committee c) =>
      context.pushNamed(RouteName.annualReport, queryParameters: _q(c));

  /// Leads, and a delegate with the Decisions area, answer recommendations.
  static void recommendations(BuildContext context, Committee c) {
    final acting = context.read<DelegationsCubit>().state.actingAs;
    final answers =
        c.member.membershipType.isLead || (acting != null && acting.scopes & DelegationScope.decisions.flag != 0);
    context.pushNamed(RouteName.recommendations, queryParameters: {RouteParam.id: c.id, 'lead': answers ? '1' : '0'});
  }

  /// The delegations list, or straight to the form when there are none.
  static void delegations(BuildContext context, Committee c) {
    final cubit = context.read<DelegationsCubit>();
    final page = cubit.state.result.isEmpty && c.member.membershipType.isLead
        ? AddDelegationPage(committee: c)
        : DelegationsPage(committee: c);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: delegationRoute),
        builder: (_) => BlocProvider.value(value: cubit, child: page),
      ),
    );
  }

  /// A member's reports: their attendance and the workload.
  static void myReports(BuildContext context, Committee c) {
    final s = S.of(context);
    showDsSheet<void>(
      context: context,
      title: s.cmMyReports,
      builder: (sheet) => DsRowGroup(
        children: [
          DsListRow(
            icon: Symbols.fact_check_rounded,
            title: s.cmMyAttendanceTitle,
            subtitle: s.cmMyAttendanceSub,
            onTap: () {
              Navigator.pop(sheet);
              compliance(context, c);
            },
          ),
          DsListRow(
            icon: Symbols.work_rounded,
            title: s.cmWorkload,
            subtitle: s.cmWorkloadSub,
            onTap: () {
              Navigator.pop(sheet);
              workload(context, c);
            },
          ),
        ],
      ),
    );
  }

  /// The committee's description and statement (the more menu).
  static void about(BuildContext context, Committee c) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    showDsSheet<void>(
      context: context,
      title: s.cmAbout,
      builder: (sheet) {
        final ds = sheet.ds;
        Widget block(String label, String text, String empty) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DsLabel(label),
            const SizedBox(height: 6),
            Text(
              text.trim().isEmpty ? empty : text.trim(),
              style: DsText.body.copyWith(color: text.trim().isEmpty ? ds.muted : ds.ink),
            ),
          ],
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(c.name, style: DsText.rowTitle.copyWith(color: ds.ink)),
            if (c.formationDate != null) ...[
              const SizedBox(height: 2),
              Text(
                s.cmFormed(homeDate(c.formationDate!.toLocal(), 'd MMMM y', lang)),
                style: DsText.rowDetail.copyWith(color: ds.muted),
              ),
            ],
            const SizedBox(height: 20),
            block(s.cmtDescription, c.description, s.noCommitteeDescription),
            const SizedBox(height: 16),
            block(s.cmtStatement, c.statement, s.noCommitteeStatement),
          ],
        );
      },
    );
  }
}

/// The next meeting as a card row: "Next meeting", its title and when.
class CommitteeNextCard extends StatelessWidget {
  const CommitteeNextCard({super.key, required this.view, this.wide = false});

  final CommitteeView view;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final next = view.next;
    return DsCard(
      onTap: next == null ? null : () => CommitteeNav.meeting(context, next.id),
      padding: wide
          ? const EdgeInsets.symmetric(horizontal: 20, vertical: 18)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          DsIcon(Symbols.event_rounded, color: c.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.cmNextMeeting, style: DsText.label.copyWith(color: c.muted)),
                const SizedBox(height: 2),
                Text(
                  next == null ? s.cmNoneTitle : (next.title.isNotEmpty ? next.title : view.committee.name),
                  style: DsText.rowTitle.copyWith(color: c.ink),
                ),
                const SizedBox(height: 2),
                Text(view.nextDetail(s, lang), style: DsText.rowDetail.copyWith(color: c.muted)),
              ],
            ),
          ),
          if (next != null) ...[const SizedBox(width: 8), DsIcon(Symbols.chevron_right_rounded, color: c.faint)],
        ],
      ),
    );
  }
}

/// A committee row (`.row.sm`): icon, 15/500 label, a count or a badge.
class CommitteeRow extends StatelessWidget {
  const CommitteeRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
    this.badge = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// A muted count at the end ("9").
  final String? value;

  /// The filled count, for things waiting on the user.
  final int badge;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              DsIcon(icon, color: c.muted),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: DsText.body.copyWith(fontWeight: FontWeight.w500, color: c.ink, height: 1.35),
                ),
              ),
              if (badge > 0) ...[const SizedBox(width: 8), DsCountBadge(badge)],
              if (badge == 0 && value != null && value!.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(value!, style: DsText.sub.copyWith(color: c.muted)),
              ],
              const SizedBox(width: 8),
              DsIcon(Symbols.chevron_right_rounded, color: c.faint),
            ],
          ),
        ),
      ),
    );
  }
}

/// The chair's tools (N8 chair view): compliance, workload, the annual
/// report and delegations.
class CommitteeLeadTools extends StatelessWidget {
  const CommitteeLeadTools({super.key, required this.view});

  final CommitteeView view;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final committee = view.committee;
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      builder: (context, state) {
        final active = state.result.where((e) => e.state == DelegationState.active).length;
        return DsRowGroup(
          children: [
            DsListRow(
              small: true,
              icon: Symbols.fact_check_rounded,
              title: s.cmCompliance,
              subtitle: s.cmComplianceSub,
              onTap: () => CommitteeNav.compliance(context, committee),
            ),
            DsListRow(
              small: true,
              icon: Symbols.work_rounded,
              title: s.cmWorkload,
              subtitle: s.cmOpenTasks(view.openTasks),
              onTap: () => CommitteeNav.workload(context, committee),
            ),
            DsListRow(
              small: true,
              icon: Symbols.summarize_rounded,
              title: s.cmAnnual,
              subtitle: s.cmAnnualSub,
              onTap: () => CommitteeNav.annualReport(context, committee),
            ),
            DsListRow(
              small: true,
              icon: Symbols.supervisor_account_rounded,
              title: s.cmDelegations,
              subtitle: active > 0 ? s.cmDelegationsActive(active) : s.cmDelegationsSub,
              onTap: () => CommitteeNav.delegations(context, committee),
            ),
          ],
        );
      },
    );
  }
}

/// The committee rows (N8 "Committee"): meetings, records, circulation,
/// recommendations, then members, goals and reports where they apply.
class CommitteeRows extends StatelessWidget {
  const CommitteeRows({super.key, required this.view, this.withMembers = true});

  final CommitteeView view;

  /// Tablets show the members in their own card.
  final bool withMembers;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final committee = view.committee;
    return BlocBuilder<CirculationsCubit, CirculationsInitial>(
      builder: (context, circulations) => BlocBuilder<DelegationsCubit, DelegationsInitial>(
        builder: (context, delegations) => DsRowGroup(
          children: [
            CommitteeRow(
              icon: Symbols.event_rounded,
              label: s.cmMeetings,
              value: '${view.meetingsThisYear}',
              onTap: () => CommitteeNav.meetings(context, committee),
            ),
            CommitteeRow(
              icon: Symbols.gavel_rounded,
              label: s.cmRecords,
              onTap: () => CommitteeNav.meetings(context, committee),
            ),
            CommitteeRow(
              icon: Symbols.forward_to_inbox_rounded,
              label: s.cmCirculation,
              badge: circulations.awaitingMyVote,
              onTap: () => CommitteeNav.circulations(context, committee),
            ),
            CommitteeRow(
              icon: Symbols.lightbulb_rounded,
              label: s.cmRecs,
              onTap: () => CommitteeNav.recommendations(context, committee),
            ),
            if (withMembers)
              CommitteeRow(
                icon: Symbols.group_rounded,
                label: s.cmMembersRow,
                value: '${committee.members.length}',
                onTap: () => CommitteeNav.members(context, committee),
              ),
            CommitteeRow(
              icon: Symbols.flag_rounded,
              label: s.cmGoalsDocs,
              onTap: () => CommitteeNav.info(context, committee),
            ),
            // A delegate (not a lead) still sees what was handed to them.
            if (!view.lead && delegations.result.isNotEmpty)
              CommitteeRow(
                icon: Symbols.supervisor_account_rounded,
                label: s.cmDelegations,
                onTap: () => CommitteeNav.delegations(context, committee),
              ),
            if (!view.lead)
              CommitteeRow(
                icon: Symbols.bar_chart_rounded,
                label: withMembers ? s.cmMyReports : s.cmReports,
                onTap: () => CommitteeNav.myReports(context, committee),
              ),
          ],
        ),
      ),
    );
  }
}

/// "You are acting as secretary until …" when someone handed their role to
/// the user.
class CommitteeActingNote extends StatelessWidget {
  const CommitteeActingNote({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      builder: (context, state) {
        final acting = state.actingAs;
        if (acting == null) return const SizedBox.shrink();
        final s = S.of(context);
        final lang = Localizations.localeOf(context).languageCode;
        final until = acting.endsAt?.toLocal();
        final title = until == null
            ? s.actingAs(acting.role.name)
            : s.actingAsUntil(acting.role.name, homeDate(until, 'd MMM y', lang));
        return DsNote(
          icon: Symbols.supervisor_account_rounded,
          tone: DsTone.primary,
          text: '$title · ${s.delegatedBy(acting.fromName)}',
        );
      },
    );
  }
}

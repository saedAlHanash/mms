import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/dashed_border.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/committees/ui/widgets/report_kit.dart';
import 'package:mms/features/compliance/bloc/compliance_cubit/compliance_cubit.dart';
import 'package:mms/features/compliance/data/response/compliance_response.dart';
import 'package:mms/generated/l10n.dart';

/// A committee's attendance for a year (S10): the year's meetings against
/// the minimum (on track / behind / short), then "At risk" and "All members"
/// for the leads, or "My attendance" for a member.
class CompliancePage extends StatefulWidget {
  const CompliancePage({super.key, this.committeeName = ''});

  final String committeeName;

  @override
  State<CompliancePage> createState() => _CompliancePageState();
}

class _CompliancePageState extends State<CompliancePage> {
  /// The tab the user picked (null: at risk when anyone is).
  int? _tab;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<ComplianceCubit>();

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<ComplianceCubit, ComplianceInitial>(
        builder: (context, state) {
          final data = state.result;
          final me = AppProvider.getParty.id;
          final onlyMine = data.members.length <= 1 && data.members.every((e) => e.partyId == me);
          final atRisk = onlyMine ? const <ComplianceMember>[] : data.atRisk;

          final Widget content;
          if (state.loading && data.isEmpty) {
            content = const ReportSkeleton();
          } else if (state.statuses == CubitStatuses.error && data.isEmpty) {
            content = McEmpty(
              icon: Symbols.cloud_off_rounded,
              tone: McTone.bad,
              title: s.attendanceUnavailable,
              text: s.crNfS,
              actionText: s.retry,
              onAction: cubit.getData,
            );
          } else {
            final tab = _tab ?? (atRisk.isNotEmpty ? 0 : 1);
            final list = onlyMine ? data.members : (tab == 0 ? atRisk : data.members);
            final noneAtRisk = !onlyMine && tab == 0;
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McRise(step: 1, child: _MeetingsCard(data: data)),
                const SizedBox(height: 16),
                if (onlyMine)
                  CommitteeSectionHeader(icon: Symbols.person_rounded, title: s.myAttendance)
                else
                  McTabs(
                    index: tab,
                    onChanged: (i) {
                      HapticFeedback.selectionClick();
                      setState(() => _tab = i);
                    },
                    items: [
                      McTabItem(
                        label: s.rpAtRisk,
                        icon: Symbols.person_alert_rounded,
                        color: c.bad,
                        count: atRisk.length,
                      ),
                      McTabItem(
                        label: s.allMembers,
                        icon: Symbols.groups_rounded,
                        color: c.pIco,
                        count: data.members.length,
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                if (list.isEmpty)
                  McEmpty(
                    icon: noneAtRisk ? Symbols.verified_user_rounded : Symbols.groups_rounded,
                    tone: noneAtRisk ? McTone.ok : McTone.muted,
                    title: noneAtRisk ? s.rpNoneAtRisk : s.attendanceUnavailable,
                  )
                else
                  McCardGrid(
                    children: [
                      for (final (i, m) in list.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: McRise(
                            key: ValueKey('${tab}_${m.partyId}'),
                            step: math.min(i + 2, 8),
                            child: _MemberCard(member: m, rule: data.rule, me: m.partyId == me),
                          ),
                        ),
                    ],
                  ),
              ],
            );
          }

          final facts = <(IconData?, String)>[
            if (onlyMine)
              (Symbols.person_rounded, s.rpYourAttendance)
            else ...[
              (Symbols.event_available_rounded, s.rpHeldN(data.meetingsHeld)),
              if (atRisk.isNotEmpty) (Symbols.person_alert_rounded, s.rpAtRiskN(atRisk.length)),
            ],
          ];

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: cubit.getData,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: ReportBand(
                    title: s.attendanceCompliance,
                    icon: Symbols.event_available_rounded,
                    name: widget.committeeName,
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
}

/// The year's meetings against the minimum (`.mm10`): a slot per meeting
/// (held, scheduled, still missing), the figures and what's missing.
class _MeetingsCard extends StatelessWidget {
  const _MeetingsCard({required this.data});

  final ComplianceStatus data;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final min = data.rule.minMeetingsPerYear;
    final levelTone = switch (data.meetingsLevel) {
      ComplianceLevel.ok => McTone.ok,
      ComplianceLevel.warning => McTone.warn,
      ComplianceLevel.reached => McTone.bad,
    };
    final held = data.meetingsHeld;
    final sched = data.meetingsScheduled;
    final slots = math.min(24, math.max(min ?? 0, held + sched));
    final warn = data.rule.hasRule && !data.meetingsOnTrack;
    final figs = [
      (c.pBright, '$held', s.meetingsHeld),
      (c.a, '$sched', s.meetingsScheduledLabel),
      (c.line2, min == null ? '–' : '$min', s.meetingsMinimum),
    ];

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const McTile(Symbols.event_available_rounded, tone: McTone.p, size: McTileSize.sm),
              const SizedBox(width: 10),
              Expanded(
                child: DrawableText(text: s.meetingsThisYear, size: 15, fontWeight: FontWeight.w700, color: c.ink),
              ),
              if (min != null) McChip(data.meetingsLevel.meetingsLabel, tone: levelTone, dot: true),
            ],
          ),
          if (slots > 0) ...[
            const SizedBox(height: 14),
            ExcludeSemantics(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (var i = 0; i < slots; i++)
                    McRise(
                      step: math.min(i + 1, 8),
                      pop: true,
                      child: _Slot(kind: i < held ? 0 : (i < held + sched ? 1 : 2)),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              for (final (i, (color, n, label)) in figs.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                    decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DrawableText(text: n, size: 20, fontWeight: FontWeight.w800, color: c.ink),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: DrawableText(
                                text: label,
                                size: 11,
                                fontWeight: FontWeight.w600,
                                color: c.muted,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          if ((min != null && data.meetingsMissing > 0) || !data.rule.hasRule) ...[
            const SizedBox(height: 12),
            DrawableText(
              text: data.rule.hasRule ? s.meetingsMissing(data.meetingsMissing) : s.noComplianceRule,
              size: 12.5,
              fontWeight: FontWeight.w600,
              color: warn ? c.warn : c.muted,
              matchParent: true,
              drawablePadding: 6,
              drawableStart: McIcon(Symbols.info_rounded, size: 16, color: warn ? c.warn : c.faint),
            ),
          ],
        ],
      ),
    );
  }
}

/// 0 held, 1 scheduled, 2 missing (`.sl10 > span`).
class _Slot extends StatelessWidget {
  const _Slot({required this.kind});

  final int kind;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (bg, fg, icon) = switch (kind) {
      0 => (c.pBright, Colors.white, Symbols.check_rounded),
      1 => (c.aSoft, c.a, Symbols.schedule_rounded),
      _ => (Colors.transparent, c.faint, Symbols.add_rounded),
    };
    final box = Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      alignment: Alignment.center,
      child: McIcon(icon, size: 20, color: fg, fill: kind == 0),
    );
    return kind == 2 ? DashedBorder(color: c.line2, radius: 12, strokeWidth: 1.5, child: box) : box;
  }
}

/// A member's attendance (`.mr10`): the rate as a ring, name, role, level
/// and the details; at-risk members get a coloured edge.
class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.member, required this.rule, required this.me});

  final ComplianceMember member;
  final ComplianceRule rule;
  final bool me;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rate = member.attendanceRate;
    final level = rule.hasRule ? member.level : ComplianceLevel.ok;
    final color = switch (level) {
      ComplianceLevel.reached => c.bad,
      ComplianceLevel.warning => c.warn,
      ComplianceLevel.ok => rate == 100 ? c.ok : c.pBright,
    };
    final details = [
      (Symbols.how_to_reg_rounded, s.attendedOf(member.attended, member.invited), false),
      (Symbols.event_busy_rounded, s.absencesCount(member.absences), level == ComplianceLevel.reached),
      if (member.excused > 0) (Symbols.verified_user_rounded, s.excusedCount(member.excused), false),
      if (member.absencesInRow > 1) (Symbols.repeat_rounded, s.absencesInRow(member.absencesInRow), true),
    ];

    return McCard(
      edge: level == ComplianceLevel.ok ? null : color,
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReportRing(value: (rate ?? 0) / 100, text: rate == null ? '–' : '$rate%', color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(
                  text: me ? '${member.name} (${s.you})' : member.name,
                  size: 14.5,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                  maxLines: 2,
                ),
                if (!member.membershipType.isMember || level != ComplianceLevel.ok) ...[
                  const SizedBox(height: 5),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (!member.membershipType.isMember) RoleChip(member.membershipType),
                      if (level != ComplianceLevel.ok)
                        McChip(
                          level.label,
                          tone: level == ComplianceLevel.reached ? McTone.bad : McTone.warn,
                          dot: true,
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  children: [
                    for (final (icon, text, bad) in details)
                      DrawableText(
                        text: text,
                        size: 12,
                        fontWeight: FontWeight.w600,
                        color: bad ? c.bad : c.ink2,
                        drawablePadding: 4,
                        drawableStart: McIcon(icon, size: 15, color: bad ? c.bad : c.muted),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

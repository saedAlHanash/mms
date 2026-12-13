import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/decision/bloc/decision_reservation_cubit/decision_reservation_cubit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/generated/l10n.dart';

/// The meeting's decisions (S8). Members reserve on a published decision
/// (with a reason) and may withdraw it; the chair and the secretary also see
/// unpublished decisions and who reserved and why (like the web, they don't
/// reserve themselves).
class DecisionsSection extends StatelessWidget {
  const DecisionsSection({super.key, required this.meeting});

  final Meeting meeting;

  static bool showsFor(Meeting meeting) => meeting.decisions.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final isLead = meeting.callerMembershipType?.isLead ?? false;
    final canReserve = !isLead && meeting.status != MeetingStatus.archived && meeting.status != MeetingStatus.canceled;
    final decisions = [
      for (final d in meeting.decisions)
        if (isLead || d.isPublished) d,
    ];
    if (decisions.isEmpty) {
      final s = S.of(context);
      return McEmpty(icon: Symbols.approval_rounded, tone: McTone.p, title: s.rdNoDecisions, text: s.rdNoDecisionsSub);
    }

    return BlocBuilder<DecisionReservationCubit, DecisionReservationInitial>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < decisions.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: McRise(
                  step: math.min(i + 1, 6),
                  child: _DecisionCard(
                    decision: decisions[i],
                    item: meeting.agendaItems.firstWhereOrNull((e) => e.id == decisions[i].agendaItemId)?.title ?? '',
                    isLead: isLead,
                    canReserve: canReserve && decisions[i].isPublished,
                    busy: state.busyId == decisions[i].id,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _DecisionCard extends StatelessWidget {
  const _DecisionCard({
    required this.decision,
    required this.item,
    required this.isLead,
    required this.canReserve,
    required this.busy,
  });

  final Decision decision;

  /// The agenda item the decision came from ('' when unknown).
  final String item;
  final bool isLead;
  final bool canReserve;
  final bool busy;

  Future<void> _reserve(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<DecisionReservationCubit>();
    final meetingCubit = context.read<MeetingCubit>();
    final reason = await showMcTextSheet(
      context,
      title: s.rdReserveQ,
      subtitle: decision.numberLabel.isEmpty ? null : '#${decision.numberLabel}',
      icon: Symbols.feedback_rounded,
      tone: McTone.warn,
      quote: decision.statement,
      label: s.rdReserveWhy,
      hint: s.rdLeadsSee,
      go: s.rdReserve,
      goIcon: Symbols.feedback_rounded,
      goTone: McTone.warn,
    );
    if (reason == null || reason.isEmpty) return;
    if (await cubit.reserve(decision.id, reason: reason) && context.mounted) {
      HapticFeedback.mediumImpact();
      McToast.show(context, title: s.rdReserved, tone: McTone.warn, icon: Symbols.feedback_rounded);
      meetingCubit.getData(newData: true);
    }
  }

  Future<void> _withdraw(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<DecisionReservationCubit>();
    final meetingCubit = context.read<MeetingCubit>();
    final ok = await showMcConfirmSheet(
      context,
      title: s.rdWithdrawQ,
      text: decision.statement,
      go: s.rdWithdraw,
      icon: Symbols.undo_rounded,
    );
    if (!ok || !context.mounted) return;
    if (await cubit.withdraw(decision.id) && context.mounted) {
      McToast.show(context, title: s.rdWithdrawn);
      meetingCubit.getData(newData: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final mine = decision.myReservation;
    final others = decision.reservations;
    final unpublished = !decision.isPublished;

    return Container(
      decoration: BoxDecoration(
        color: unpublished ? Color.lerp(c.surf, c.sub, .45) : c.surf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: unpublished ? c.line2 : c.line),
        boxShadow: unpublished ? null : c.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            top: 0,
            bottom: 0,
            start: 0,
            width: 4,
            child: ColoredBox(color: unpublished ? c.line2 : c.pBright),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    if (unpublished)
                      _NumberBadge(icon: Symbols.lock_rounded, text: s.rdUnpublished, muted: true)
                    else if (decision.numberLabel.isNotEmpty)
                      _NumberBadge(icon: Symbols.approval_rounded, text: '#${decision.numberLabel}'),
                    const Spacer(),
                    if (others.isNotEmpty)
                      McChip(s.rdReservationsN(others.length), tone: McTone.warn, icon: Symbols.feedback_rounded),
                  ],
                ),
                const SizedBox(height: 10),
                DrawableText(
                  text: decision.statement,
                  size: 14,
                  fontWeight: FontWeight.w600,
                  color: c.ink,
                  matchParent: true,
                ),
                if (item.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      McIcon(Symbols.view_timeline_rounded, size: 16, color: c.a),
                      const SizedBox(width: 6),
                      Expanded(
                        child: DrawableText(
                          text: item,
                          size: 12,
                          fontWeight: FontWeight.w600,
                          color: c.muted,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ],
                // Your reservation, with its reason under the decision.
                if (!isLead && mine != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: c.warnSoft, borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(color: c.surf, borderRadius: BorderRadius.circular(10)),
                          alignment: Alignment.center,
                          child: McIcon(Symbols.feedback_rounded, size: 18, color: c.warn),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DrawableText(text: s.rdYourRes, size: 12.5, fontWeight: FontWeight.w800, color: c.warn),
                              if (mine.reason.isNotEmpty)
                                DrawableText(text: mine.reason, size: 13, color: c.ink2, maxLines: 6),
                            ],
                          ),
                        ),
                        if (canReserve) ...[
                          const SizedBox(width: 8),
                          _BusyPill(
                            text: s.rdWithdraw,
                            icon: Symbols.undo_rounded,
                            busy: busy,
                            danger: true,
                            onTap: () => _withdraw(context),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                // The chair and the secretary see who reserved and why.
                if (isLead && others.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DrawableText(text: s.rdWhoRes, size: 11.5, fontWeight: FontWeight.w700, color: c.muted),
                        for (final r in others) ...[
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommitteeAvatar(name: r.name, size: 32, tone: McTone.warn),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    DrawableText(text: r.name, size: 13.5, fontWeight: FontWeight.w600, color: c.ink),
                                    if (r.reason.isNotEmpty)
                                      DrawableText(text: r.reason, size: 12, color: c.muted, maxLines: 6),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (canReserve && mine == null) ...[
                  const SizedBox(height: 12),
                  const McDashed(),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (decision.date case final d?) ...[
                        McIcon(Symbols.event_rounded, size: 15, color: c.muted),
                        const SizedBox(width: 5),
                        DrawableText(
                          text: DateFormat('d MMM y', Localizations.localeOf(context).languageCode).format(d.toLocal()),
                          size: 12,
                          fontWeight: FontWeight.w600,
                          color: c.muted,
                        ),
                      ],
                      const Spacer(),
                      _BusyPill(
                        text: s.rdReserve,
                        icon: Symbols.feedback_rounded,
                        busy: busy,
                        onTap: () => _reserve(context),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "#41/2026" with a seal, or "Unpublished" with a lock (`.no8`).
class _NumberBadge extends StatelessWidget {
  const _NumberBadge({required this.icon, required this.text, this.muted = false});

  final IconData icon;
  final String text;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final fg = muted ? c.muted : c.p;
    return McRise(
      pop: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 28),
        padding: const EdgeInsetsDirectional.fromSTEB(9, 0, 11, 0),
        decoration: BoxDecoration(color: muted ? c.sub : c.pSoft, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            McIcon(icon, size: 16, color: fg, fill: true),
            const SizedBox(width: 6),
            Directionality(
              textDirection: muted ? Directionality.of(context) : TextDirection.ltr,
              child: DrawableText(
                text: text,
                size: muted ? 12 : 13,
                fontWeight: muted ? FontWeight.w700 : FontWeight.w800,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small outlined pill that shows a loader while its request runs.
class _BusyPill extends StatelessWidget {
  const _BusyPill({
    required this.text,
    required this.icon,
    required this.busy,
    required this.onTap,
    this.danger = false,
  });

  final String text;
  final IconData icon;
  final bool busy;
  final bool danger;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final fg = danger ? c.bad : c.p;
    return Material(
      color: c.surf,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99), side: BorderSide(color: c.line2)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: busy ? null : onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (busy) McLogoLoader(size: 16, color: fg) else McIcon(icon, size: 17, color: fg),
                const SizedBox(width: 6),
                DrawableText(text: text, size: 12.5, fontWeight: FontWeight.w700, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

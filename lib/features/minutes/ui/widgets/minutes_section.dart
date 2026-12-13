import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/data/response/minute_approval_response.dart';
import 'package:mms/generated/l10n.dart';

/// The meeting's minutes (S8): the file, the approvals ring (approved,
/// rejected, pending), the deadline and the chair-last rule, my answer
/// (approve, or reject with what to correct), and for the chair and the
/// secretary everyone's answers.
class MinutesSection extends StatelessWidget {
  const MinutesSection({super.key, required this.meeting});

  final Meeting meeting;

  static bool showsFor(Meeting meeting) => meeting.minutes.effectiveId.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final minutes = meeting.minutes;
    final role = meeting.callerMembershipType;

    return BlocBuilder<MinutesCubit, MinutesInitial>(
      builder: (context, state) {
        final path = state.result;
        final isFinal = minutes.isPublished || (path?.isFinal ?? false);
        final file = minutes.media?.savedPath ?? '';
        final children = <Widget>[
          Row(
            children: [
              const McTile(Symbols.contract_rounded, tone: McTone.s, size: McTileSize.sm),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(text: s.rdMinutes, size: 15, fontWeight: FontWeight.w700, color: c.ink),
                    if (minutes.name.isNotEmpty || minutes.date != null)
                      DrawableText(
                        text: minutes.name.isNotEmpty
                            ? minutes.name
                            : DateFormat('d MMM y', Localizations.localeOf(context).languageCode).format(minutes.date!),
                        size: 12.5,
                        color: c.muted,
                        maxLines: 2,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              McChip(
                isFinal ? s.rdConfirmed : s.rdUnderReview,
                tone: isFinal ? McTone.ok : McTone.warn,
                dot: true,
              ),
            ],
          ),
          if (file.isNotEmpty) _FileRow(name: minutes.name, path: file),
          if (state.statuses == CubitStatuses.loading && path == null)
            const McSkel(height: 124, radius: 16)
          else if (path != null) ...[
            _Progress(path: path, isFinal: isFinal),
            if (!isFinal && role != MembershipType.secretary)
              _MyAnswer(path: path, answer: state.myAnswer, isChair: role?.isChair ?? false, sending: state.sending),
            if (state.isLead && state.approvals.isNotEmpty) _Approvals(items: state.approvals, chairId: path.chairPartyId),
          ],
        ];

        return McCard(
          roomy: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const SizedBox(height: 14),
                children[i],
              ],
            ],
          ),
        );
      },
    );
  }
}

/// The minutes file (`.fl8`).
class _FileRow extends StatelessWidget {
  const _FileRow({required this.name, required this.path});

  final String name;
  final String path;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final ext = path.split('?').first.split('.').last.toUpperCase();
    final label = ext.length <= 4 && ext.isNotEmpty ? ext : 'PDF';
    return Material(
      color: c.sub,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: c.line)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => LauncherHelper.openPage(path),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 46,
                decoration: BoxDecoration(
                  color: c.bad,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [BoxShadow(color: c.bad.withValues(alpha: .25), offset: const Offset(0, 6), blurRadius: 14)],
                ),
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.only(bottom: 7),
                child: DrawableText(text: label, size: 11, fontWeight: FontWeight.w800, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(
                      text: name.isNotEmpty ? name : s.rdMinutes,
                      size: 13,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                      maxLines: 2,
                    ),
                    DrawableText(text: s.rdOpenMin, size: 12, fontWeight: FontWeight.w700, color: c.p),
                  ],
                ),
              ),
              McIcon(Symbols.open_in_new_rounded, size: 20, color: c.pIco),
            ],
          ),
        ),
      ),
    );
  }
}

/// The approvals ring with "3 of 8 approved", the counts, the deadline and
/// the chair-last rule (`.pr8`).
class _Progress extends StatelessWidget {
  const _Progress({required this.path, required this.isFinal});

  final MinuteApprovalPath path;
  final bool isFinal;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final total = math.max(path.approvers, 1);
    final deadline = path.approvalDeadline;
    final lang = Localizations.localeOf(context).languageCode;

    final (IconData lineIcon, String lineText, Color lineColor) = isFinal
        ? (Symbols.verified_rounded, s.rdConfirmedClosed, c.ok)
        : path.closed
        ? (Symbols.event_busy_rounded, s.rdClosed, c.bad)
        : deadline != null
        ? (Symbols.event_rounded, s.rdAnswerBy(DateFormat('EEE d MMM y, HH:mm', lang).format(deadline)), c.muted)
        : (Symbols.event_rounded, '', c.muted);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.line),
      ),
      child: Row(
        children: [
          Semantics(
            label: s.rdApprovedOf(path.approved, path.approvers),
            excludeSemantics: true,
            child: _Ring(
              size: 96,
              approved: path.approved / total,
              rejected: path.rejected / total,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: DrawableText(
                      text: '${path.approved}/${path.approvers}',
                      size: 21,
                      fontWeight: FontWeight.w800,
                      color: c.ink,
                    ),
                  ),
                  DrawableText(text: s.rdApprovedW, size: 10.5, fontWeight: FontWeight.w600, color: c.muted),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(
                  text: s.rdApprovedOf(path.approved, path.approvers),
                  size: 15,
                  fontWeight: FontWeight.w800,
                  color: c.ink,
                ),
                if (path.rejected > 0 || path.pending > 0) ...[
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (path.rejected > 0) McChip(s.rdRejectedN(path.rejected), tone: McTone.bad),
                      if (path.pending > 0) McChip(s.rdPendingN(path.pending), tone: McTone.warn),
                    ],
                  ),
                ],
                if (lineText.isNotEmpty) ...[
                  const SizedBox(height: 7),
                  _Line(icon: lineIcon, text: lineText, color: lineColor),
                ],
                if (path.chairApprovesLast && !isFinal) ...[
                  const SizedBox(height: 5),
                  _Line(icon: Symbols.star_rounded, text: s.rdChairLast, color: c.muted),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text, required this.color});

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        McIcon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Expanded(child: DrawableText(text: text, size: 12, fontWeight: FontWeight.w600, color: color)),
      ],
    );
  }
}

/// My answer, and Approve / Reject while answers are taken (`.ma8`).
class _MyAnswer extends StatelessWidget {
  const _MyAnswer({required this.path, required this.answer, required this.isChair, required this.sending});

  final MinuteApprovalPath path;
  final MinuteApproval? answer;
  final bool isChair;
  final bool sending;

  Future<void> _reject(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<MinutesCubit>();
    final reason = await showMcTextSheet(
      context,
      title: s.rdRejectMinQ,
      icon: Symbols.close_rounded,
      tone: McTone.s,
      label: s.rdFixWhat,
      hint: s.rdLeadsSee,
      go: s.rdReject,
      goIcon: Symbols.close_rounded,
      goTone: McTone.bad,
    );
    if (reason == null || reason.isEmpty) return;
    final ok = await cubit.answer(isApproved: false, reason: reason);
    if (ok && context.mounted) McToast.show(context, title: s.rdMinRejected, tone: McTone.warn);
  }

  Future<void> _approve(BuildContext context) async {
    final s = S.of(context);
    final ok = await context.read<MinutesCubit>().answer(isApproved: true);
    if (ok && context.mounted) {
      HapticFeedback.mediumImpact();
      McToast.show(context, title: s.rdMinApproved, icon: Symbols.task_alt_rounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    // With "chair approves last", the chair waits for everyone else (rejecting is always allowed).
    final chairWaits = isChair && path.chairApprovesLast && !path.chairsTurn;
    final mine = answer?.isApproved;
    final (McTone tone, String label) = switch (mine) {
      true => (McTone.ok, s.rdYouApproved),
      false => (McTone.bad, s.rdYouRejected),
      null => (McTone.warn, s.rdNoAnswer),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const McDashed(),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: DrawableText(text: s.rdYourAnswer, size: 13, fontWeight: FontWeight.w700, color: c.muted),
            ),
            McChip(label, tone: tone, dot: true),
          ],
        ),
        if (mine == false && (answer?.reason.isNotEmpty ?? false)) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: c.badSoft, borderRadius: BorderRadius.circular(12)),
            child: DrawableText(text: s.rdYourReason(answer!.reason), size: 12.5, color: c.ink2),
          ),
        ],
        if (chairWaits) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: c.warnSoft, borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                McIcon(Symbols.hourglass_top_rounded, size: 18, color: c.warn),
                const SizedBox(width: 8),
                Expanded(child: DrawableText(text: s.rdChairWaits, size: 12.5, color: c.ink2)),
              ],
            ),
          ),
        ],
        if (path.open) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _AnswerButton(
                  text: s.rdReject,
                  icon: Symbols.close_rounded,
                  danger: true,
                  onTap: sending || mine == false ? null : () => _reject(context),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _AnswerButton(
                  text: s.rdApprove,
                  icon: Symbols.check_rounded,
                  loading: sending,
                  onTap: sending || chairWaits || mine == true ? null : () => _approve(context),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _AnswerButton extends StatelessWidget {
  const _AnswerButton({
    required this.text,
    required this.icon,
    required this.onTap,
    this.danger = false,
    this.loading = false,
  });

  final String text;
  final IconData icon;
  final VoidCallback? onTap;
  final bool danger;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (bg, fg) = danger ? (c.badSoft, c.bad) : (c.btn, c.onBtn);
    return Opacity(
      opacity: onTap == null && !loading ? .45 : 1,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: SizedBox(
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (loading) McLogoLoader(size: 18, color: fg) else McIcon(icon, size: 20, color: fg),
                const SizedBox(width: 8),
                DrawableText(text: text, size: 14, fontWeight: FontWeight.w700, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Everyone's answers, for the chair and the secretary (`.ap8`).
class _Approvals extends StatelessWidget {
  const _Approvals({required this.items, required this.chairId});

  final List<MinuteApproval> items;
  final String chairId;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final me = AppProvider.getParty.id;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const McDashed(),
        const SizedBox(height: 14),
        DrawableText(text: s.rdAnswers, size: 11.5, fontWeight: FontWeight.w700, color: c.muted),
        for (final (i, item) in items.indexed)
          McRise(
            step: math.min(i, 8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommitteeAvatar(
                      name: item.name,
                      size: 34,
                      tone: item.partyId == chairId ? McTone.a : (item.partyId == me ? McTone.p : McTone.s),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: DrawableText(
                                  text: item.name,
                                  size: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: c.ink,
                                  maxLines: 1,
                                ),
                              ),
                              if (item.partyId == chairId) ...[
                                const SizedBox(width: 4),
                                McIcon(Symbols.star_rounded, size: 14, color: c.a, fill: true),
                              ],
                            ],
                          ),
                          if (item.reason.isNotEmpty)
                            DrawableText(text: item.reason, size: 12, color: c.muted, maxLines: 6),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    switch (item.isApproved) {
                      true => McChip(s.rdApprovedState, tone: McTone.ok),
                      false => McChip(s.rdRejectedState, tone: McTone.bad),
                      null => McChip(s.rdNoAnswerOther, tone: McTone.muted),
                    },
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Approved (green) then rejected (red) around a track; draws itself.
class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.approved, required this.rejected, required this.child});

  final double size;
  final double approved;
  final double rejected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final still = MediaQuery.disableAnimationsOf(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: still ? 1 : 0, end: 1),
        duration: const Duration(milliseconds: 1100),
        curve: Curves.easeOutCubic,
        builder: (context, t, child) => CustomPaint(
          painter: _RingPainter(t, approved, rejected, c.ok, c.bad, c.sub, rtl),
          child: Center(child: child),
        ),
        child: child,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.t, this.approved, this.rejected, this.ok, this.bad, this.track, this.rtl);

  final double t;
  final double approved;
  final double rejected;
  final Color ok;
  final Color bad;
  final Color track;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 13 / 120;
    final r = size.width * 48 / 120;
    final center = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: center, radius: r);
    Paint p(Color color) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = color;
    canvas.drawCircle(center, r, p(track));
    final dir = rtl ? -1.0 : 1.0;
    final gap = approved > 0 && rejected > 0 ? .01 : 0.0;
    final a = (approved * t).clamp(0.0, 1.0);
    if (a > 0) {
      canvas.drawArc(rect, -math.pi / 2, dir * 2 * math.pi * math.max(0, a - gap), false, p(ok));
    }
    final rj = ((t - .35) / .65).clamp(0.0, 1.0) * rejected;
    if (rj > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2 + dir * 2 * math.pi * approved,
        dir * 2 * math.pi * math.max(0, rj - gap),
        false,
        p(bad),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.t != t || old.approved != approved || old.rejected != rejected || old.track != track || old.rtl != rtl;
}

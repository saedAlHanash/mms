import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/circulation/bloc/circulation_cubit/circulation_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_widgets.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/generated/l10n.dart';

/// One decision by circulation (S9): when it closes, its text and file, my
/// vote (or why I can't vote), the approval gauge against the half line,
/// and each vote with its reason.
class CirculationPage extends StatelessWidget {
  const CirculationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<CirculationCubit, CirculationInitial>(
        buildWhen: (p, n) => p.result != n.result || p.statuses != n.statuses,
        builder: (context, state) {
          final item = state.result;
          final cubit = context.read<CirculationCubit>();

          if (item.isEmpty) {
            final failed = state.statuses == CubitStatuses.error;
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: McHeroBand(child: McHeroBar(title: s.circulation))),
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverToBoxAdapter(
                    child: failed
                        ? McEmpty(
                            icon: Symbols.cloud_off_rounded,
                            tone: McTone.bad,
                            title: s.circulationNotFound,
                            text: s.crNfS,
                            actionText: s.retry,
                            onAction: cubit.getData,
                          )
                        : const Column(
                            children: [
                              McSkel(height: 150, radius: 22),
                              SizedBox(height: 14),
                              McSkel(height: 180, radius: 22),
                              SizedBox(height: 14),
                              McSkel(height: 260, radius: 22),
                            ],
                          ),
                  ),
                ),
              ],
            );
          }

          final open = item.status == CirculationStatus.open;
          final passed = crPassed(item);
          // Tablet: the text and your vote beside the tally and who voted.
          final aside = <Widget>[
            if (item.status != CirculationStatus.draft) _TallyCard(item: item),
            if (item.votes.isNotEmpty || item.pendingVoters.isNotEmpty) _VotesCard(item: item),
          ];
          Widget stack(List<Widget> list, int from) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, card) in list.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: McRise(step: math.min(i + from, 7), child: card),
                ),
            ],
          );
          final cards = <Widget>[
            _TextCard(item: item),
            if (open && item.canVote && !passed)
              // Keyed so the form resets to the server's vote after a refresh.
              _VoteCard(key: ValueKey('${item.myChoice}-${item.myReason}'), item: item)
            else if (open)
              _Notice(
                bad: item.canVote,
                icon: item.canVote ? Symbols.timer_off_rounded : Symbols.info_rounded,
                title: item.canVote ? s.crClosedT : s.crNotVoterT,
                text: item.canVote ? s.circulationVotingClosed : s.notACirculationVoter,
              ),
            if (!context.wide) ...aside,
          ];

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: cubit.getData,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: McOverlap(
                    overlap: 40,
                    top: _Band(item: item),
                    bottom: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: McRise(step: 2, child: _WhenCard(item: item)),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    McLayout.gutter(context, max: 1040),
                    14,
                    McLayout.gutter(context, max: 1040),
                    MediaQuery.paddingOf(context).bottom + 28,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: context.wide && aside.isNotEmpty
                        ? McTwoColumns(gap: 18, start: stack(cards, 3), end: stack(aside, 4))
                        : stack(cards, 3),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ----------------------------------------------------------------- band --

class _Band extends StatelessWidget {
  const _Band({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(title: s.circulation),
          const SizedBox(height: 12),
          Row(
            children: [
              McRise(
                step: 1,
                pop: true,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: c.surf,
                    borderRadius: BorderRadius.circular(19),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: .18), offset: const Offset(0, 10), blurRadius: 22),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.published_with_changes_rounded, size: 28, color: c.pIco, fill: true),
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
                          text: item.title,
                          size: 18,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      McGlassPill(
                        items: [
                          (Symbols.how_to_vote_rounded, s.votesCount(item.voters - item.pending, item.voters)),
                          if (item.numberLabel.isNotEmpty) (Symbols.tag_rounded, item.numberLabel),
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
}

// ----------------------------------------------------------------- when --

/// The deadline, the state, then a countdown while open or when it closed (`.wh9`).
class _WhenCard extends StatelessWidget {
  const _WhenCard({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final deadline = item.deadline;
    final open = item.status == CirculationStatus.open;

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (deadline != null)
                McDateBlock(date: deadline)
              else
                McTile(Symbols.all_inclusive_rounded, tone: McTone.muted),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(
                      text: deadline == null ? s.noDeadline : DateFormat.EEEE(locale).format(deadline),
                      size: 14.5,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                    ),
                    if (deadline != null)
                      DrawableText(
                        text: s.crDeadlineAt(DateFormat.jm(locale).format(deadline)),
                        size: 12.5,
                        color: c.muted,
                      ),
                  ],
                ),
              ),
              McChip(item.status.label, tone: crStatusTone(item.status), dot: true),
            ],
          ),
          if (open && deadline != null) ...[
            const SizedBox(height: 14),
            CrTicker(builder: (context) => _Countdown(item: item)),
          ],
          if (item.status == CirculationStatus.closed) ...[
            const SizedBox(height: 14),
            _ClosedBox(item: item),
          ],
        ],
      ),
    );
  }
}

/// Days / hours / minutes left (`.cdb9`); red zeros once it passed.
class _Countdown extends StatelessWidget {
  const _Countdown({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final passed = crPassed(item);
    final left = passed ? Duration.zero : item.deadline!.difference(DateTime.now());
    final units = [
      (left.inDays, s.crDays),
      (left.inHours % 24, s.crHours),
      (left.inMinutes % 60, s.crMinutes),
    ];
    final ink = passed ? c.bad : c.p;
    final bg = passed ? c.badSoft : c.pSoft;

    return Container(
      padding: const EdgeInsets.only(top: 14),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DrawableText(
            text: passed ? s.deadlinePassed : s.crClosesIn,
            size: 12,
            fontWeight: FontWeight.w700,
            color: passed ? c.bad : c.muted,
            drawablePadding: 6,
            drawableStart: McIcon(
              passed ? Symbols.timer_off_rounded : Symbols.timer_rounded,
              size: 16,
              color: passed ? c.bad : c.pIco,
            ),
          ),
          const SizedBox(height: 8),
          Semantics(
            label: passed ? s.deadlinePassed : '${s.crClosesIn} ${crLeft(context, left)}',
            excludeSemantics: true,
            child: Row(
              children: [
                for (final (i, (n, label)) in units.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(4, 10, 4, 9),
                      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        children: [
                          DrawableText(
                            text: n.toString().padLeft(2, '0'),
                            size: 26,
                            fontWeight: FontWeight.w800,
                            color: passed ? ink.withValues(alpha: .75) : ink,
                          ),
                          DrawableText(text: label, size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                        ],
                      ),
                    ),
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

/// "Closed · Approved", when, and the number (`.cl9`).
class _ClosedBox extends StatelessWidget {
  const _ClosedBox({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final outcome = item.outcome;
    final rejected = outcome == CirculationOutcome.rejected;
    final tone = outcome == null ? McTone.muted : (rejected ? McTone.bad : McTone.ok);
    final closedAt = item.closedAt;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          McTile(rejected ? Symbols.block_rounded : Symbols.verified_rounded, tone: tone),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(
                  text: outcome == null ? item.status.label : s.crClosedOn(outcome.label),
                  size: 12,
                  fontWeight: FontWeight.w600,
                  color: c.muted,
                ),
                if (closedAt != null)
                  DrawableText(
                    text: DateFormat.yMMMd(locale).add_jm().format(closedAt),
                    size: 14,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
              ],
            ),
          ),
          if (item.numberLabel.isNotEmpty) CrNumber(item.numberLabel, large: true),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------- text --

/// The decision text as a quote, and its file (`.tx9`).
class _TextCard extends StatelessWidget {
  const _TextCard({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrCardTitle(icon: Symbols.description_rounded, title: s.decisionText, tone: McTone.s),
          const SizedBox(height: 12),
          Stack(
            clipBehavior: Clip.none,
            children: [
              PositionedDirectional(
                top: -10,
                start: 0,
                child: ExcludeSemantics(
                  child: Transform.flip(
                    flipX: rtl,
                    child: DrawableText(
                      text: '“',
                      size: 46,
                      fontWeight: FontWeight.w800,
                      color: c.s.withValues(alpha: .55),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 30, top: 2),
                child: DrawableText(
                  text: item.statement.isEmpty ? '—' : item.statement,
                  size: 14.5,
                  fontWeight: FontWeight.w500,
                  color: c.ink,
                  matchParent: true,
                  style: TextStyle(fontSize: 14.5, height: 1.7, fontWeight: FontWeight.w500, color: c.ink),
                ),
              ),
            ],
          ),
          if (item.hasAttachment) ...[
            const SizedBox(height: 14),
            _FileRow(name: item.mediaName.isEmpty ? s.attachment : item.mediaName),
          ],
        ],
      ),
    );
  }
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final ext = name.contains('.') ? name.split('.').last.toUpperCase() : '';
    final badge = ext.isNotEmpty && ext.length <= 4 ? ext : 'PDF';

    return BlocBuilder<CirculationCubit, CirculationInitial>(
      buildWhen: (p, n) => p.openingFile != n.openingFile,
      builder: (context, state) {
        return Material(
          color: c.sub,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: c.line)),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: state.openingFile ? null : context.read<CirculationCubit>().openAttachment,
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
                    child: DrawableText(text: badge, size: 11, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DrawableText(text: name, size: 13, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                        DrawableText(text: s.crOpenFile, size: 12, fontWeight: FontWeight.w700, color: c.p),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: state.openingFile
                        ? McLogoLoader(size: 20, color: c.pIco)
                        : McIcon(Symbols.open_in_new_rounded, size: 20, color: c.pIco),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ----------------------------------------------------------------- vote --

/// Approve / Reject / Abstain with an optional reason (`.vt9`). "Change vote"
/// is enabled only when the choice or the reason changed.
class _VoteCard extends StatefulWidget {
  const _VoteCard({super.key, required this.item});

  final Circulation item;

  @override
  State<_VoteCard> createState() => _VoteCardState();
}

class _VoteCardState extends State<_VoteCard> {
  late CirculationChoice? _choice = widget.item.myChoice;
  late final _reason = TextEditingController(text: widget.item.myReason)..addListener(_changedText);

  void _changedText() => setState(() {});

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  bool get _changed =>
      _choice != null && (_choice != widget.item.myChoice || _reason.text.trim() != widget.item.myReason.trim());

  Future<void> _submit() async {
    final choice = _choice;
    if (choice == null) return;
    FocusScope.of(context).unfocus();
    final updated = await context.read<CirculationCubit>().vote(choice, reason: _reason.text.trim());
    if (updated != null && mounted) {
      HapticFeedback.mediumImpact();
      McToast.show(
        context,
        title: S.of(context).circulationVoteSaved,
        message: choice.label,
        tone: McTone.ok,
        icon: Symbols.task_alt_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final mine = widget.item.myChoice;

    return McCard(
      padding: const EdgeInsets.all(14),
      edge: mine == null ? c.pBright : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrCardTitle(icon: Symbols.how_to_vote_rounded, title: s.yourVote),
          if (mine != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(color: c.pSoft, borderRadius: BorderRadius.circular(12)),
              child: DrawableText(
                text: s.youVotedCanChange(mine.label),
                size: 12.5,
                fontWeight: FontWeight.w600,
                color: c.ink2,
                matchParent: true,
                drawablePadding: 8,
                drawableStart: McIcon(Symbols.edit_rounded, size: 17, color: c.pIco),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Semantics(
            label: s.yourVote,
            container: true,
            child: Row(
              children: [
                for (final (i, choice) in CirculationChoice.values.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _ChoiceTile(
                      choice: choice,
                      picked: _choice == choice,
                      mine: mine == choice,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _choice = choice);
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          McTextArea(
            controller: _reason,
            label: s.reasonOptional,
            hint: s.circulationReasonHint,
            maxLength: 500,
            minLines: 2,
            maxLines: 5,
          ),
          const SizedBox(height: 14),
          BlocBuilder<CirculationCubit, CirculationInitial>(
            buildWhen: (p, n) => p.voting != n.voting,
            builder: (context, state) => McSheetButtons(
              go: mine == null ? s.submitVote : s.changeVote,
              goIcon: mine == null ? Symbols.how_to_vote_rounded : Symbols.edit_rounded,
              tone: McTone.p,
              loading: state.voting != null,
              onGo: _changed ? _submit : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({required this.choice, required this.picked, required this.mine, required this.onTap});

  final CirculationChoice choice;
  final bool picked;
  final bool mine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final color = choice.color(c);
    final soft = choice.soft(c);
    final radius = BorderRadius.circular(16);

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: picked,
      button: true,
      label: choice.label,
      excludeSemantics: true,
      child: Material(
        color: picked ? soft : c.surf,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            constraints: const BoxConstraints(minHeight: 96),
            padding: const EdgeInsets.fromLTRB(6, 12, 6, 10),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: picked ? color : c.line, width: picked ? 2 : 1),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: picked ? color : soft, borderRadius: BorderRadius.circular(13)),
                      alignment: Alignment.center,
                      child: McIcon(choice.sym, size: 21, color: picked ? Colors.white : color, fill: picked),
                    ),
                    const SizedBox(height: 7),
                    DrawableText(
                      text: choice.label,
                      size: 13,
                      fontWeight: picked ? FontWeight.w800 : FontWeight.w600,
                      color: picked ? c.ink : c.ink2,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                    if (mine && !picked) ...[
                      const SizedBox(height: 2),
                      DrawableText(text: s.yourVote, size: 10.5, fontWeight: FontWeight.w700, color: color),
                    ],
                  ],
                ),
                if (picked)
                  PositionedDirectional(
                    top: -4,
                    end: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: const McIcon(Symbols.check_rounded, size: 14, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Not a voter, or the deadline passed (`.nt9`).
class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.title, required this.text, this.bad = false});

  final IconData icon;
  final String title;
  final String text;
  final bool bad;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McCard(
      padding: const EdgeInsets.all(14),
      edge: bad ? c.bad : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McTile(icon, tone: bad ? McTone.bad : McTone.muted, size: McTileSize.sm),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: title, size: 14, fontWeight: FontWeight.w700, color: bad ? c.bad : c.ink),
                const SizedBox(height: 2),
                DrawableText(text: text, size: 12.5, color: c.muted, matchParent: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- tally --

/// The approval gauge against the half line, the vote bar and the counts (`.tl9`).
class _TallyCard extends StatelessWidget {
  const _TallyCard({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final closed = item.status == CirculationStatus.closed;
    final total = item.totalWeight <= 0 ? 1.0 : item.totalWeight;
    final ratio = (item.approveWeight / total).clamp(0.0, 1.0);
    final passing = item.approveWeight * 2 > item.totalWeight;
    final pct = (ratio * 100).round();
    final counts = [
      (c.ok, CirculationChoice.approve.label, item.approved),
      (c.bad, CirculationChoice.reject.label, item.rejected),
      (c.faint, CirculationChoice.abstain.label, item.abstained),
      (c.line2, s.notVotedYet, item.pending),
    ];

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrCardTitle(
            icon: closed ? Symbols.verified_rounded : Symbols.monitoring_rounded,
            title: closed ? s.circulationResult : s.tallySoFar,
            tone: McTone.a,
          ),
          const SizedBox(height: 26),
          Semantics(
            label: '${s.crApproval} $pct%',
            excludeSemantics: true,
            child: Center(child: _Gauge(value: ratio, color: passing ? c.ok : c.pBright, pct: pct, passing: passing)),
          ),
          const SizedBox(height: 4),
          Center(
            child: DrawableText(
              text: s.crApproveOf(item.approved, item.voters),
              size: 12.5,
              fontWeight: FontWeight.w700,
              color: c.ink2,
            ),
          ),
          const SizedBox(height: 14),
          CrSegBar.of(item, height: 10),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final (i, (color, label, n)) in counts.indexed) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 7),
                    decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                size: 10.5,
                                fontWeight: FontWeight.w600,
                                color: c.muted,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                        DrawableText(text: '$n', size: 18, fontWeight: FontWeight.w800, color: c.ink),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          DrawableText(
            text: s.approvalNeedsHalf,
            size: 12,
            color: c.muted,
            matchParent: true,
            drawablePadding: 6,
            drawableStart: McIcon(Symbols.info_rounded, size: 16, color: c.faint),
          ),
        ],
      ),
    );
  }
}

/// A half-circle gauge with a tick at 50% (`.gg9`).
class _Gauge extends StatelessWidget {
  const _Gauge({required this.value, required this.color, required this.pct, required this.passing});

  final double value;
  final Color color;
  final int pct;
  final bool passing;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final still = MediaQuery.disableAnimationsOf(context);

    return SizedBox(
      width: 220,
      height: 128,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: still ? value : 0, end: value),
              duration: const Duration(milliseconds: 1100),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => CustomPaint(painter: _GaugePainter(v, color, c.sub, c.ink2, rtl)),
            ),
          ),
          Positioned(
            top: -20,
            left: 0,
            right: 0,
            child: Center(
              child: DrawableText(text: '50%', size: 10.5, fontWeight: FontWeight.w800, color: c.ink2),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              children: [
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: DrawableText(
                    text: '$pct%',
                    size: 34,
                    fontWeight: FontWeight.w800,
                    color: passing ? c.ok : c.ink,
                  ),
                ),
                DrawableText(text: s.crApproval, size: 12, fontWeight: FontWeight.w600, color: c.muted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  _GaugePainter(this.value, this.color, this.track, this.tick, this.rtl);

  final double value;
  final Color color;
  final Color track;
  final Color tick;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 14.0;
    final r = size.width / 2 - stroke / 2 - 4;
    final center = Offset(size.width / 2, r + stroke / 2 + 2);
    final rect = Rect.fromCircle(center: center, radius: r);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, math.pi, math.pi, false, base..color = track);
    if (value > 0) {
      // From the start side over the top.
      canvas.drawArc(rect, rtl ? 0 : math.pi, (rtl ? -1 : 1) * math.pi * value, false, base..color = color);
    }
    canvas.drawLine(
      Offset(center.dx, center.dy - r - stroke / 2 - 4),
      Offset(center.dx, center.dy - r + stroke / 2 + 2),
      Paint()
        ..color = tick
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.value != value || old.color != color || old.track != track || old.rtl != rtl || old.tick != tick;
}

// ---------------------------------------------------------------- votes --

/// Each vote with its reason, mine highlighted, then who hasn't voted (`.vs9`).
class _VotesCard extends StatelessWidget {
  const _VotesCard({required this.item});

  final Circulation item;

  static const _tones = [McTone.a, McTone.s, McTone.p];

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final myId = AppProvider.getParty.id;
    String name(String id, String name) => id == myId ? '$name (${s.you})' : name;

    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrCardTitle(icon: Symbols.groups_rounded, title: s.circulationVotes(item.votes.length), tone: McTone.s),
          const SizedBox(height: 10),
          if (item.votes.isEmpty)
            DrawableText(text: s.crNoReasons, size: 13, color: c.muted)
          else
            for (final (i, vote) in item.votes.indexed)
              _VoteRow(
                vote: vote,
                name: name(vote.partyId, vote.name),
                me: vote.partyId == myId,
                first: i == 0,
                tone: _tones[i % _tones.length],
              ),
          if (item.pendingVoters.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line2))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DrawableText(
                    text: s.notVotedYetCount(item.pendingVoters.length),
                    size: 12,
                    fontWeight: FontWeight.w700,
                    color: c.muted,
                    drawablePadding: 5,
                    drawableStart: McIcon(Symbols.hourglass_top_rounded, size: 16, color: c.muted),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final (i, voter) in item.pendingVoters.indexed)
                        Container(
                          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 10, 4),
                          decoration: BoxDecoration(
                            color: voter.partyId == myId ? c.pSoft : c.sub,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CommitteeAvatar(name: voter.name, tone: _tones[i % _tones.length], size: 24),
                              const SizedBox(width: 6),
                              DrawableText(
                                text: name(voter.partyId, voter.name),
                                size: 12.5,
                                fontWeight: FontWeight.w600,
                                color: c.ink2,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _VoteRow extends StatelessWidget {
  const _VoteRow({required this.vote, required this.name, required this.me, required this.first, required this.tone});

  final CirculationVote vote;
  final String name;
  final bool me;
  final bool first;
  final McTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final choice = vote.choice;
    final color = choice?.color(c) ?? c.muted;
    const tight = Radius.circular(4);
    const round = Radius.circular(14);

    return Container(
      margin: me ? const EdgeInsets.symmetric(vertical: 2) : EdgeInsets.zero,
      padding: EdgeInsets.symmetric(horizontal: me ? 10 : 0, vertical: 10),
      decoration: BoxDecoration(
        color: me ? c.pSoft.withValues(alpha: .5) : null,
        borderRadius: me ? BorderRadius.circular(14) : null,
        border: first || me ? null : Border(top: BorderSide(color: c.line)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CommitteeAvatar(name: vote.name, tone: tone, size: 38),
              if (choice != null)
                PositionedDirectional(
                  bottom: -4,
                  end: -6,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(color: c.surf, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: McIcon(choice.sym, size: 10, color: Colors.white, fill: true),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DrawableText(text: name, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1),
                    ),
                    if (choice != null)
                      DrawableText(text: choice.label, size: 12, fontWeight: FontWeight.w700, color: color),
                  ],
                ),
                if (vote.reason.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                    decoration: BoxDecoration(
                      color: me ? c.surf : c.sub,
                      borderRadius: BorderRadius.only(
                        topLeft: rtl ? round : tight,
                        topRight: rtl ? tight : round,
                        bottomLeft: round,
                        bottomRight: round,
                      ),
                    ),
                    child: DrawableText(text: vote.reason, size: 12.5, color: c.ink2),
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

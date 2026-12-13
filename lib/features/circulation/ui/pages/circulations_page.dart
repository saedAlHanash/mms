import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_widgets.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart' show McRing;
import 'package:mms/features/meetings/ui/widgets/calendar_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// A committee's decisions by circulation (S9): filters on the band, the
/// decision awaiting my vote as a big card, then the rest with their votes
/// as a thin bar.
class CirculationsPage extends StatelessWidget {
  const CirculationsPage({super.key, this.committeeName = ''});

  final String committeeName;

  static const _filterIds = {
    'open': CirculationStatus.open,
    'closed': CirculationStatus.closed,
    'withdrawn': CirculationStatus.withdrawn,
  };

  Future<void> _open(BuildContext context, Circulation item) async {
    final cubit = context.read<CirculationsCubit>();
    await context.pushNamed(RouteName.circulation, queryParameters: {RouteParam.id: item.id});
    // A vote may have changed it.
    cubit.getData();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<CirculationsCubit>();

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<CirculationsCubit, CirculationsInitial>(
        builder: (context, state) {
          final list = state.result;
          final filter = state.statusFilter;
          final featured = filter == null || filter == CirculationStatus.open
              ? list.where((e) => e.awaitsMyVote).firstOrNull
              : null;
          final rest = [
            for (final e in list)
              if (e.id != featured?.id) e,
          ];

          final Widget content;
          if (state.loading && list.isEmpty) {
            content = const Column(
              children: [
                McSkel(height: 300, radius: 24),
                SizedBox(height: 14),
                McSkel(height: 150, radius: 20),
                SizedBox(height: 12),
                McSkel(height: 150, radius: 20),
              ],
            );
          } else if (state.statuses == CubitStatuses.error && list.isEmpty) {
            content = McEmpty(
              icon: Symbols.cloud_off_rounded,
              tone: McTone.bad,
              title: s.circulationNotFound,
              text: s.crNfS,
              actionText: s.retry,
              onAction: cubit.getData,
            );
          } else if (list.isEmpty) {
            content = McEmpty(
              icon: Symbols.published_with_changes_rounded,
              tone: McTone.p,
              title: filter == null ? s.noCirculations : s.crEmptyFilter,
              text: filter == null ? s.noCirculationsDescription : null,
            );
          } else {
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (featured != null) ...[
                  McRise(
                    step: 1,
                    child: _Featured(item: featured, onTap: () => _open(context, featured)),
                  ),
                  const SizedBox(height: 18),
                ],
                if (rest.isNotEmpty) ...[
                  if (featured != null) ...[
                    CommitteeSectionHeader(
                      icon: Symbols.inventory_2_rounded,
                      title: s.crMore,
                      tone: McTone.a,
                      count: rest.length,
                    ),
                    const SizedBox(height: 10),
                  ],
                  McCardGrid(
                    children: [
                      for (final (i, item) in rest.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: McRise(
                            key: ValueKey(item.id),
                            step: math.min(i + 2, 7),
                            child: _Card(item: item, onTap: () => _open(context, item)),
                          ),
                        ),
                    ],
                  ),
                ],
                if (state.hasMore)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Center(child: McLogoLoader(size: 28)),
                  ),
              ],
            );
          }

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: cubit.getData,
            child: NotificationListener<ScrollNotification>(
              onNotification: (n) {
                if (n.metrics.extentAfter < 300) cubit.loadMore();
                return false;
              },
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _band(context, state)),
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
            ),
          );
        },
      ),
    );
  }

  Widget _band(BuildContext context, CirculationsInitial state) {
    final c = context.mc;
    final s = S.of(context);
    final awaiting = state.awaitingMyVote;
    final loaded = !state.loading || state.result.isNotEmpty;
    final selected = _filterIds.entries.where((e) => e.value == state.statusFilter).firstOrNull?.key;
    int count(String? id) => id == selected && loaded ? state.totalCount : 0;

    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          McHeroBar(title: s.circulations),
          const SizedBox(height: 12),
          Row(
            children: [
              McRise(step: 1, pop: true, child: const _HeroIcon()),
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
                          text: committeeName.isNotEmpty ? committeeName : s.circulations,
                          size: 20,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      McGlassPill(
                        items: [
                          if (state.result.isEmpty || state.statusFilter != null)
                            (Symbols.how_to_vote_rounded, s.crSub)
                          else
                            (Symbols.forward_to_inbox_rounded, s.crCountN(state.totalCount)),
                          if (awaiting > 0) (Symbols.how_to_vote_rounded, s.crAwaitingN(awaiting)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          McRise(
            step: 3,
            child: CalFilterTrack(
              label: s.crFilterBy,
              countText: s.crCountN,
              selected: selected,
              onChanged: (id) {
                HapticFeedback.selectionClick();
                context.read<CirculationsCubit>().setFilter(_filterIds[id]);
              },
              items: [
                CalFilter(id: null, label: s.all, icon: Symbols.apps_rounded, color: c.pIco, count: count(null)),
                CalFilter(
                  id: 'open',
                  label: CirculationStatus.open.label,
                  icon: Symbols.lock_open_rounded,
                  color: c.ok,
                  count: count('open'),
                ),
                CalFilter(
                  id: 'closed',
                  label: CirculationStatus.closed.label,
                  icon: Symbols.lock_rounded,
                  color: c.a,
                  count: count('closed'),
                ),
                CalFilter(
                  id: 'withdrawn',
                  label: CirculationStatus.withdrawn.label,
                  icon: Symbols.undo_rounded,
                  color: c.muted,
                  count: count('withdrawn'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The white tile on the band.
class _HeroIcon extends StatelessWidget {
  const _HeroIcon();

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .18), offset: const Offset(0, 10), blurRadius: 22)],
      ),
      alignment: Alignment.center,
      child: McIcon(Symbols.published_with_changes_rounded, size: 30, color: c.pIco, fill: true),
    );
  }
}

// ------------------------------------------------------------- featured --

/// The open decision waiting for my vote (`.fe9`): time left as a ring and
/// a row of ticks, who voted so far, and "Vote now".
class _Featured extends StatelessWidget {
  const _Featured({required this.item, required this.onTap});

  final Circulation item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final voted = item.voters - item.pending;

    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Color.alphaBlend(c.pBright.withValues(alpha: .45), c.line)),
        boxShadow: c.shadowLg,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              PositionedDirectional(
                top: -60,
                end: -60,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: c.pSoft.withValues(alpha: .7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        McChip(s.awaitingYourVote, tone: McTone.p, dot: true),
                        const Spacer(),
                        McChip(CirculationStatus.open.label, tone: McTone.ok, dot: true),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DrawableText(text: item.title, size: 17, fontWeight: FontWeight.w800, color: c.ink, maxLines: 3),
                    if (item.statement.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      DrawableText(text: item.statement, size: 13, color: c.muted, maxLines: 3),
                    ],
                    const SizedBox(height: 12),
                    if (item.deadline != null) ...[
                      CrTicker(builder: (context) => _TimeLeft(item: item)),
                      const SizedBox(height: 12),
                    ],
                    Row(
                      children: [
                        _VoterDots(voted: voted, total: item.voters),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DrawableText(
                                text: s.votesCount(voted, item.voters),
                                size: 13,
                                fontWeight: FontWeight.w700,
                                color: c.ink,
                              ),
                              DrawableText(text: s.crYouNotVoted, size: 12, color: c.muted),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _GoButton(text: s.crVoteNow, onTap: onTap),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Closes in 2d 5h" with a ring of the time left and twelve ticks (`.fc9`).
class _TimeLeft extends StatelessWidget {
  const _TimeLeft({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final deadline = item.deadline!;
    final now = DateTime.now();
    final start = item.openedAt ?? item.created ?? now;
    final span = deadline.difference(start).inSeconds;
    final left = deadline.difference(now);
    final frac = span <= 0 ? 0.0 : (left.inSeconds / span).clamp(0.0, 1.0);
    final urgent = crUrgent(item);
    final color = urgent ? c.warn : c.pIco;
    final on = (frac * 12).ceil();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          McRing(
            size: 44,
            stroke: 6,
            value: frac,
            color: color,
            track: c.line,
            child: McIcon(Symbols.timer_rounded, size: 18, color: color, fill: true),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: s.crClosesIn, size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                DrawableText(
                  text: crLeft(context, left),
                  size: 20,
                  fontWeight: FontWeight.w800,
                  color: urgent ? c.warn : c.ink,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          ExcludeSemantics(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 12; i++) ...[
                  if (i > 0) const SizedBox(width: 3),
                  Container(
                    width: 4,
                    height: i < on ? 28 : 22,
                    decoration: BoxDecoration(
                      color: i < on ? color : c.line2,
                      borderRadius: BorderRadius.circular(99),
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

/// One dot per voter, filled for those who voted (`.fv .stk`).
class _VoterDots extends StatelessWidget {
  const _VoterDots({required this.voted, required this.total});

  final int voted;
  final int total;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McRing(
      size: 44,
      stroke: 6,
      value: total <= 0 ? 0 : voted / total,
      color: c.p,
      track: c.sub,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DrawableText(text: '$voted/$total', size: 11, fontWeight: FontWeight.w800, color: c.ink),
      ),
    );
  }
}

/// Full-width solid button with an arrow chip at its end (`.go9`).
class _GoButton extends StatelessWidget {
  const _GoButton({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Material(
      color: c.btn,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          height: 50,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                const SizedBox(width: 30),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      McIcon(Symbols.how_to_vote_rounded, size: 20, color: c.onBtn, fill: true),
                      const SizedBox(width: 8),
                      DrawableText(text: text, size: 14.5, fontWeight: FontWeight.w700, color: c.onBtn),
                    ],
                  ),
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: c.onBtn.withValues(alpha: .18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.arrow_forward_rounded, size: 19, color: c.onBtn, mirror: true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------- card --

/// A compact decision (`.cc9`): state tile, chips, title, the vote bar,
/// then time left or the turnout, and my vote.
class _Card extends StatelessWidget {
  const _Card({required this.item, required this.onTap});

  final Circulation item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final (tone, icon) = crState(item);
    final withdrawn = item.status == CirculationStatus.withdrawn;
    final open = item.status == CirculationStatus.open;

    return McCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Opacity(
        opacity: withdrawn ? .78 : 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                McTile(icon, tone: tone),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                McChip(item.status.label, tone: crStatusTone(item.status), dot: true),
                                if (item.outcome case final outcome?)
                                  McChip(
                                    outcome.label,
                                    tone: outcome == CirculationOutcome.approved ? McTone.ok : McTone.bad,
                                  ),
                              ],
                            ),
                          ),
                          if (item.numberLabel.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            CrNumber(item.numberLabel),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      DrawableText(
                        text: item.title,
                        size: 14.5,
                        fontWeight: FontWeight.w700,
                        color: c.ink,
                        maxLines: 2,
                      ),
                      if (item.statement.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        DrawableText(text: item.statement, size: 12.5, color: c.muted, maxLines: 2),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            CrSegBar.of(item),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                if (open)
                  CrTicker(builder: (context) => _LeftText(item: item))
                else
                  DrawableText(
                    text: s.votesCount(item.voters - item.pending, item.voters),
                    size: 12.5,
                    fontWeight: FontWeight.w700,
                    color: c.ink2,
                    drawablePadding: 5,
                    drawableStart: McIcon(Symbols.how_to_vote_rounded, size: 17, color: c.muted),
                  ),
                if (item.myChoice case final mine?) McChip(s.yourVoteIs(mine.label), tone: mine.tone, icon: mine.sym),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "Closes in 18h 20m" (amber under a day), "Deadline passed" or "No deadline".
class _LeftText extends StatelessWidget {
  const _LeftText({required this.item});

  final Circulation item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final deadline = item.deadline;
    final passed = crPassed(item);
    final urgent = crUrgent(item);
    final (text, color, icon) = deadline == null
        ? (s.noDeadline, c.muted, Symbols.all_inclusive_rounded)
        : passed
        ? (s.deadlinePassed, c.bad, Symbols.timer_off_rounded)
        : (
            '${s.crClosesIn} ${crLeft(context, deadline.difference(DateTime.now()))}',
            urgent ? c.warn : c.ink2,
            Symbols.timer_rounded,
          );
    return DrawableText(
      text: text,
      size: 12.5,
      fontWeight: FontWeight.w700,
      color: color,
      drawablePadding: 5,
      drawableStart: McIcon(icon, size: 17, color: urgent || passed ? color : c.pIco),
    );
  }
}

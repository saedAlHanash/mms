import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_pass.dart';
import 'package:mms/features/poll/bloc/option_voters_cubit/option_voters_cubit.dart';
import 'package:mms/features/poll/data/response/poll_response.dart';
import 'package:mms/features/vote/bloc/create_vote_cubit/create_vote_cubit.dart';
import 'package:mms/features/vote/data/request/create_vote_request.dart';
import 'package:mms/generated/l10n.dart';

/// Votes and polls (S7): the meeting on the band, three counters (awaiting
/// you, you voted, results), then the polls and the published results.
/// For/against/abstain polls show three big tiles; other polls show rows.
/// A vote can be changed while the poll is open; objecting or abstaining
/// asks for a reason. Drafts are for the chair and the secretary.
class VotesPage extends StatefulWidget {
  const VotesPage({super.key});

  @override
  State<VotesPage> createState() => _VotesPageState();
}

class _VotesPageState extends State<VotesPage> {
  int _tab = 0;

  /// The poll the user just voted on (its card glows and its check draws).
  String? _justVoted;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      body: BlocListener<CreateVoteCubit, CreateVoteInitial>(
        listenWhen: (p, n) => p.statuses != n.statuses && n.statuses == CubitStatuses.done,
        listener: (context, state) {
          final meeting = context.read<MeetingCubit>().state.result;
          final poll = meeting.polls.firstWhereOrNull((e) => e.id == state.mRequest.pollId);
          final option = poll?.options.firstWhereOrNull((e) => e.id == state.mRequest.pollOptionId);
          HapticFeedback.mediumImpact();
          McToast.show(
            context,
            title: s.vtRecorded,
            message: [?option?.option, ?poll?.topic].join(' · '),
            icon: Symbols.task_alt_rounded,
          );
          setState(() => _justVoted = state.mRequest.pollId);
          context.read<MeetingCubit>().getData(newData: true);
        },
        child: BlocBuilder<MeetingCubit, MeetingInitial>(
          builder: (context, state) {
            final m = state.result;
            final isLead = m.callerMembershipType?.isLead ?? false;
            // Drafts only for the chair and the secretary; a copy, so the meeting's own list stays whole.
            final polls = m.polls.where((e) => isLead || e.status != PollStatus.pending).toList()
              ..sort((a, b) => a.status.index.compareTo(b.status.index));
            final results = m.pollResults;
            final awaiting = polls.where((e) => e.status == PollStatus.open && e.meOptionVote == null).length;
            final voted = polls.where((e) => e.meOptionVote != null).length;

            final Widget content;
            if (state.loading && m.id.isEmpty) {
              content = const Column(
                children: [
                  McSkel(height: 56, radius: 18),
                  SizedBox(height: 14),
                  McSkel(height: 260, radius: 20),
                  SizedBox(height: 12),
                  McSkel(height: 220, radius: 20),
                ],
              );
            } else if (polls.isEmpty && results.isEmpty) {
              content = McEmpty(
                icon: Symbols.how_to_vote_rounded,
                tone: McTone.a,
                title: s.vtEmptyT,
                text: s.vtEmptyS,
              );
            } else {
              content = context.wide
                  // Tablet: the polls beside the published results.
                  ? McTwoColumns(
                      gap: 20,
                      start: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CommitteeSectionHeader(icon: Symbols.ballot_rounded, title: s.vtPolls, count: polls.length),
                          const SizedBox(height: 10),
                          _pollsList(polls, isLead),
                        ],
                      ),
                      end: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CommitteeSectionHeader(
                            icon: Symbols.donut_large_rounded,
                            title: s.vtPublished,
                            tone: McTone.a,
                            count: results.length,
                          ),
                          const SizedBox(height: 10),
                          _resultsList(m, results),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        McTabs(
                          index: _tab,
                          onChanged: (i) {
                            HapticFeedback.selectionClick();
                            setState(() => _tab = i);
                          },
                          items: [
                            McTabItem(
                              label: s.vtPolls,
                              icon: Symbols.ballot_rounded,
                              color: c.pIco,
                              count: polls.length,
                            ),
                            McTabItem(
                              label: s.vtPublished,
                              icon: Symbols.donut_large_rounded,
                              color: c.a,
                              count: results.length,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        AnimatedSwitcher(
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 260),
                          layoutBuilder: (current, previous) => Stack(
                            alignment: Alignment.topCenter,
                            children: [...previous, ?current],
                          ),
                          child: KeyedSubtree(
                            key: ValueKey(_tab),
                            child: _tab == 0 ? _pollsList(polls, isLead) : _resultsList(m, results),
                          ),
                        ),
                      ],
                    );
            }

            return RefreshWidget(
              onRefresh: () => context.read<MeetingCubit>().getData(newData: true),
              isLoading: state.loading,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: McOverlap(
                      overlap: 40,
                      top: _band(m),
                      bottom: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: McCounterRow(
                          children: [
                            McCounterCard(
                              icon: Symbols.pending_actions_rounded,
                              value: awaiting,
                              label: s.vtAwaiting,
                              tone: McTone.warn,
                              onTap: () => setState(() => _tab = 0),
                            ),
                            McCounterCard(
                              icon: Symbols.task_alt_rounded,
                              value: voted,
                              label: s.vtVoted,
                              tone: McTone.ok,
                              delay: const Duration(milliseconds: 80),
                              onTap: () => setState(() => _tab = 0),
                            ),
                            McCounterCard(
                              icon: Symbols.donut_large_rounded,
                              value: results.length,
                              label: s.vtResults,
                              tone: McTone.a,
                              delay: const Duration(milliseconds: 160),
                              onTap: () => setState(() => _tab = 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      McLayout.gutter(context, max: 1040),
                      18,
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
      ),
    );
  }

  Widget _pollsList(List<Poll> polls, bool isLead) {
    final s = S.of(context);
    if (polls.isEmpty) {
      return McEmpty(icon: Symbols.ballot_rounded, tone: McTone.p, title: s.vtNoPolls, text: s.vtNoPollsSub);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < polls.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: McRise(
              step: math.min(i + 1, 6),
              child: _PollCard(
                key: ValueKey(polls[i].id),
                poll: polls[i],
                isLead: isLead,
                justVoted: polls[i].id == _justVoted,
              ),
            ),
          ),
      ],
    );
  }

  Widget _resultsList(Meeting m, List<PollResult> results) {
    final s = S.of(context);
    if (results.isEmpty) {
      return McEmpty(icon: Symbols.donut_large_rounded, tone: McTone.a, title: s.vtNoResults, text: s.vtNoResultsSub);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < results.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: McRise(
              step: math.min(i + 1, 6),
              child: _ResultCard(
                result: results[i],
                poll: m.polls.firstWhereOrNull((e) => e.id == results[i].id),
              ),
            ),
          ),
      ],
    );
  }

  Widget _band(Meeting m) {
    final c = context.mc;
    final (_, statusIcon, statusLabel) = meetingStatusChip(context, m, DateTime.now());
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(title: S.of(context).vtTitle),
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
                  child: McIcon(Symbols.how_to_vote_rounded, size: 30, color: c.p, fill: true),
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
                          text: m.title,
                          size: 20,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      McGlassPill(
                        items: [
                          if (m.committeeName.isNotEmpty) (Symbols.groups_rounded, m.committeeName),
                          (statusIcon, statusLabel),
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

// ----------------------------------------------------------------- poll --

/// Icon and colours of an option by its kind (for / against / abstain).
(IconData, Color strong, Color soft) _kindLook(McColors c, VoteOptionKind kind, int i) => switch (kind) {
  VoteOptionKind.inFavor => (Symbols.thumb_up_rounded, c.ok, c.okSoft),
  VoteOptionKind.against => (Symbols.thumb_down_rounded, c.bad, c.badSoft),
  VoteOptionKind.abstain => (Symbols.do_not_disturb_on_rounded, c.muted, c.sub),
  VoteOptionKind.other => switch (i % 4) {
    0 => (Symbols.radio_button_checked_rounded, c.a, c.aSoft),
    1 => (Symbols.radio_button_checked_rounded, c.pIco, c.pSoft),
    2 => (Symbols.radio_button_checked_rounded, c.s, c.sSoft),
    _ => (Symbols.radio_button_checked_rounded, c.warn, c.warnSoft),
  },
};

class _PollCard extends StatefulWidget {
  const _PollCard({super.key, required this.poll, required this.isLead, required this.justVoted});

  final Poll poll;
  final bool isLead;
  final bool justVoted;

  @override
  State<_PollCard> createState() => _PollCardState();
}

class _PollCardState extends State<_PollCard> {
  /// A choice not sent yet (null: none, or the same as the recorded vote).
  String? _pick;
  final _reason = TextEditingController();

  Poll get poll => widget.poll;

  @override
  void didUpdateWidget(covariant _PollCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The vote went through: the pick is now the recorded vote.
    if (_pick != null && poll.meOptionVote?.id == _pick) {
      _pick = null;
      _reason.clear();
    }
    if (poll.status != PollStatus.open) _pick = null;
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  bool get _isYesNo {
    final kinds = poll.options.map((e) => e.kind).toSet();
    return poll.options.length >= 2 &&
        poll.options.length <= 3 &&
        kinds.length == poll.options.length &&
        !kinds.contains(VoteOptionKind.other);
  }

  void _choose(Option o) {
    if (poll.status != PollStatus.open) return;
    HapticFeedback.selectionClick();
    setState(() => _pick = o.id == poll.meOptionVote?.id ? null : o.id);
  }

  void _send(Option? mine) {
    final picked = poll.options.firstWhereOrNull((e) => e.id == _pick);
    if (picked == null) return;
    final reason = _reason.text.trim();
    context.read<CreateVoteCubit>().createVote(
      request: CreateVoteRequest(
        pollId: poll.id,
        pollOptionId: picked.id,
        id: mine?.voteId,
        reason: picked.kind.asksReason && reason.isNotEmpty ? reason : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final mine = poll.meOptionVote;
    final open = poll.status == PollStatus.open;
    final changing = _pick != null;
    final selected = _pick ?? mine?.id;
    final picked = poll.options.firstWhereOrNull((e) => e.id == _pick);
    final voters = poll.options.fold(0, (sum, e) => sum + e.voters.length);

    final (McTone tone, IconData icon, Color accent, String status) = switch (poll.status) {
      PollStatus.open => (McTone.ok, Symbols.how_to_vote_rounded, c.ok, s.vtOpen),
      PollStatus.closed => (McTone.muted, Symbols.lock_rounded, c.line2, s.vtClosed),
      PollStatus.pending => (McTone.warn, Symbols.edit_note_rounded, c.warn, s.vtDraft),
    };

    String kick = '';
    if (poll.date case final d?) {
      final local = d.toLocal();
      kick = open
          ? s.vtOpenedAt(DateFormat('HH:mm').format(local))
          : DateFormat('d MMM · HH:mm', Localizations.localeOf(context).languageCode).format(local);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      decoration: BoxDecoration(
        color: poll.status == PollStatus.closed ? Color.lerp(c.surf, c.sub, .45) : c.surf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.justVoted && mine != null ? Color.alphaBlend(c.ok.withValues(alpha: .45), c.surf) : c.line,
          width: widget.justVoted && mine != null ? 2 : 1,
        ),
        boxShadow: c.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(top: 0, bottom: 0, start: 0, width: 4, child: ColoredBox(color: accent)),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    McTile(icon, tone: tone, size: McTileSize.sm),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (kick.isNotEmpty)
                            DrawableText(text: kick, size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                          DrawableText(text: poll.topic, size: 14.5, fontWeight: FontWeight.w700, color: c.ink),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    McChip(status, tone: tone, dot: true),
                  ],
                ),
                if (poll.status == PollStatus.pending) ...[
                  const SizedBox(height: 12),
                  _Note(icon: Symbols.lock_person_rounded, tone: McTone.warn, text: s.vtDraftNote),
                ],
                const SizedBox(height: 12),
                Semantics(
                  label: poll.topic,
                  explicitChildNodes: true,
                  child: _isYesNo
                      ? Row(
                          children: [
                            for (var i = 0; i < poll.options.length; i++) ...[
                              if (i > 0) const SizedBox(width: 8),
                              Expanded(
                                child: _YesNoTile(
                                  option: poll.options[i],
                                  index: i,
                                  open: open,
                                  picked: open && poll.options[i].id == selected,
                                  mine: poll.options[i].id == mine?.id,
                                  showCheck: changing && poll.options[i].id == _pick,
                                  onTap: () => _choose(poll.options[i]),
                                ),
                              ),
                            ],
                          ],
                        )
                      : Column(
                          children: [
                            for (var i = 0; i < poll.options.length; i++)
                              Padding(
                                padding: EdgeInsets.only(top: i == 0 ? 0 : 8),
                                child: _RowOption(
                                  option: poll.options[i],
                                  open: open,
                                  selected: poll.options[i].id == selected,
                                  mine: poll.options[i].id == mine?.id,
                                  onTap: () => _choose(poll.options[i]),
                                ),
                              ),
                          ],
                        ),
                ),
                if (open && picked != null && picked.kind.asksReason) ...[
                  const SizedBox(height: 12),
                  _ReasonField(controller: _reason),
                ],
                const SizedBox(height: 12),
                const _Dashed(),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 56),
                  child: Row(
                    children: [
                      McIcon(Symbols.group_rounded, size: 17, color: c.muted),
                      const SizedBox(width: 6),
                      Expanded(
                        child: DrawableText(
                          text: s.vtVotedN(voters),
                          size: 12.5,
                          fontWeight: FontWeight.w600,
                          color: c.muted,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _action(context, mine, open, changing),
                    ],
                  ),
                ),
                if (open && mine != null && !changing)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      McIcon(Symbols.edit_rounded, size: 15, color: c.pIco),
                      const SizedBox(width: 6),
                      Expanded(
                        child: DrawableText(text: s.vtEditHint, size: 12, color: c.muted),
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

  Widget _action(BuildContext context, Option? mine, bool open, bool changing) {
    final c = context.mc;
    final s = S.of(context);
    switch (poll.status) {
      case PollStatus.pending:
        return _Muted(icon: Symbols.schedule_rounded, text: s.vtNotYet);
      case PollStatus.closed:
        if (widget.isLead) {
          return McPillButton(
            text: s.vtWhoVoted,
            icon: Symbols.groups_rounded,
            height: 44,
            onTap: () => showWhoVoted(
              context,
              topic: poll.topic,
              options: [for (final (i, o) in poll.options.indexed) (o.id, o.option, o.kind, i)],
            ),
          );
        }
        return _Muted(icon: Symbols.lock_clock_rounded, text: s.vtEnded);
      case PollStatus.open:
        if (mine != null && !changing) {
          return Semantics(
            liveRegion: true,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _DrawnCheck(size: 22, color: c.ok, animate: widget.justVoted),
                const SizedBox(width: 7),
                DrawableText(text: s.vtRecorded, size: 13, fontWeight: FontWeight.w700, color: c.ok),
              ],
            ),
          );
        }
        return BlocBuilder<CreateVoteCubit, CreateVoteInitial>(
          buildWhen: (p, n) => n.mRequest.pollId == poll.id || p.mRequest.pollId == poll.id,
          builder: (context, state) {
            final loading = state.statuses == CubitStatuses.loading && state.mRequest.pollId == poll.id;
            return _SolidButton(
              text: mine == null ? s.vtVote : s.vtEditVote,
              icon: Symbols.how_to_vote_rounded,
              loading: loading,
              onTap: _pick == null || loading ? null : () => _send(mine),
            );
          },
        );
    }
  }
}

/// For / against / abstain as a big tile (`.yn7`).
class _YesNoTile extends StatelessWidget {
  const _YesNoTile({
    required this.option,
    required this.index,
    required this.open,
    required this.picked,
    required this.mine,
    required this.showCheck,
    required this.onTap,
  });

  final Option option;
  final int index;
  final bool open;
  final bool picked;
  final bool mine;
  final bool showCheck;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final (icon, oc, os) = _kindLook(c, option.kind, index);
    final on = picked;
    final off = !open;
    final onColor = c.isDark ? c.bg : Colors.white;
    final radius = BorderRadius.circular(16);

    final Color bg;
    final Color border;
    if (on) {
      bg = Color.alphaBlend(oc.withValues(alpha: .07), c.surf);
      border = oc;
    } else if (off) {
      bg = mine ? c.surf : Colors.transparent;
      border = c.line2;
    } else {
      bg = c.surf;
      border = c.line2;
    }

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: on || mine,
      enabled: open,
      label: mine ? '${option.option}, ${s.vtYourVote}' : option.option,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: on
              ? [
                  BoxShadow(color: oc.withValues(alpha: .16), spreadRadius: 3),
                  BoxShadow(color: oc.withValues(alpha: .14), offset: const Offset(0, 10), blurRadius: 20),
                ]
              : null,
        ),
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: border, width: 1.5),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: open ? onTap : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 96),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 12, 4, 11),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: on ? oc : (off ? (mine ? oc.withValues(alpha: .75) : c.sub) : os),
                            ),
                            alignment: Alignment.center,
                            child: McIcon(
                              icon,
                              size: 22,
                              color: on || (off && mine) ? onColor : (off ? c.faint : oc),
                              fill: on || mine,
                            ),
                          ),
                          const SizedBox(height: 6),
                          DrawableText(
                            text: option.option,
                            size: 12.5,
                            fontWeight: FontWeight.w700,
                            color: off && !mine ? c.muted : c.ink,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                          ),
                          if (mine) ...[
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                              decoration: BoxDecoration(
                                color: off ? c.sub : Color.alphaBlend(oc.withValues(alpha: .14), c.surf),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: DrawableText(
                                text: s.vtYourVote,
                                size: 10.5,
                                fontWeight: FontWeight.w800,
                                color: off ? c.ink2 : oc,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (showCheck)
                    PositionedDirectional(
                      top: 6,
                      end: 6,
                      child: McRise(
                        pop: true,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(color: oc, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: McIcon(Symbols.check_rounded, size: 14, color: onColor),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Any other option as a row with a radio (`.ro7`).
class _RowOption extends StatelessWidget {
  const _RowOption({
    required this.option,
    required this.open,
    required this.selected,
    required this.mine,
    required this.onTap,
  });

  final Option option;
  final bool open;
  final bool selected;
  final bool mine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final on = selected;
    final radius = BorderRadius.circular(14);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: on,
      enabled: open,
      label: mine ? '${option.option}, ${s.vtYourVote}' : option.option,
      excludeSemantics: true,
      child: Material(
        color: on ? Color.alphaBlend(c.a.withValues(alpha: .06), c.surf) : (open ? c.surf : Colors.transparent),
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: on ? c.a : c.line2, width: 1.5),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: open ? onTap : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.surf,
                      border: Border.all(color: on ? c.a : c.line2, width: on ? 6 : 2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DrawableText(
                      text: option.option,
                      size: 13.5,
                      fontWeight: FontWeight.w600,
                      color: open || mine ? c.ink : c.muted,
                    ),
                  ),
                  if (mine) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                      decoration: BoxDecoration(color: c.aSoft, borderRadius: BorderRadius.circular(99)),
                      child: DrawableText(text: s.vtYourVote, size: 11, fontWeight: FontWeight.w800, color: c.a),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Why the member objects or abstains (500 characters at most).
class _ReasonField extends StatefulWidget {
  const _ReasonField({required this.controller});

  final TextEditingController controller;

  @override
  State<_ReasonField> createState() => _ReasonFieldState();
}

class _ReasonFieldState extends State<_ReasonField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    widget.controller.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final focused = _focus.hasFocus;
    return McRise(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DrawableText(text: s.vtReason, size: 12.5, fontWeight: FontWeight.w700, color: c.ink2),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            constraints: const BoxConstraints(minHeight: 96),
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 8),
            decoration: BoxDecoration(
              color: c.surf,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: focused ? c.pBright : c.line2, width: focused ? 1.5 : 1),
              boxShadow: focused ? [BoxShadow(color: c.pBright.withValues(alpha: .18), spreadRadius: 3)] : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: McIcon(Symbols.edit_note_rounded, size: 20, color: c.bad),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focus,
                    minLines: 3,
                    maxLines: 6,
                    maxLength: 500,
                    maxLengthEnforcement: MaxLengthEnforcement.enforced,
                    textCapitalization: TextCapitalization.sentences,
                    style: TextStyle(fontSize: 13.5, height: 1.5, color: c.ink),
                    cursorColor: c.pBright,
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: s.vtReasonHint,
                      hintStyle: TextStyle(fontSize: 13.5, color: c.faint),
                      counterText: '',
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: DrawableText(text: s.vtReasonHint, size: 11.5, color: c.muted),
              ),
              Directionality(
                textDirection: TextDirection.ltr,
                child: DrawableText(
                  text: '${widget.controller.text.characters.length} / 500',
                  size: 11.5,
                  fontWeight: FontWeight.w600,
                  color: c.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------- results --

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result, required this.poll});

  final PollResult result;

  /// The poll behind the result (for each option's kind), if still listed.
  final Poll? poll;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rows = result.voteResults;
    final total = rows.fold<int>(0, (sum, e) => sum + e.voteCount);
    int pct(int n) => total == 0 ? 0 : (n * 100 / total).round();

    final looks = [
      for (final (i, r) in rows.indexed)
        _kindLook(
          c,
          poll?.options.firstWhereOrNull((o) => o.id == r.optionId)?.kind ?? VoteOptionKind.other,
          i,
        ),
    ];

    final outcome = result.outcome?.outcome;
    final (McTone oTone, IconData oIcon, String oLabel) = switch (outcome) {
      PollOutcome.passed => (McTone.ok, Symbols.check_circle_rounded, s.vtPassed),
      PollOutcome.rejected => (McTone.bad, Symbols.cancel_rounded, s.vtRejected),
      PollOutcome.tied => (McTone.warn, Symbols.balance_rounded, s.vtTied),
      null => (McTone.muted, Symbols.donut_large_rounded, ''),
    };

    return McCard(
      roomy: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const McTile(Symbols.donut_large_rounded, tone: McTone.a, size: McTileSize.sm),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(text: s.vtPublishedKick, size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                    DrawableText(text: result.topic, size: 14.5, fontWeight: FontWeight.w700, color: c.ink),
                  ],
                ),
              ),
            ],
          ),
          if (outcome != null) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                McChip(oLabel, tone: oTone, icon: oIcon),
                if (result.outcome!.decidedByChair) McChip(s.vtByChair, tone: McTone.a, icon: Symbols.star_rounded),
              ],
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Semantics(
                label: '$total ${s.vtVoteUnit}',
                excludeSemantics: true,
                child: _Donut(
                  size: 124,
                  values: [for (final r in rows) r.voteCount.toDouble()],
                  colors: [for (final l in looks) l.$2],
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DrawableText(text: '$total', size: 26, fontWeight: FontWeight.w800, color: c.ink),
                      DrawableText(text: s.vtVoteUnit, size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    for (final (i, r) in rows.indexed) ...[
                      if (i > 0) const SizedBox(height: 10),
                      _LegendRow(
                        color: looks[i].$2,
                        label: r.option,
                        value: '${r.voteCount} · ${pct(r.voteCount)}%',
                        share: total == 0 ? 0 : r.voteCount / total,
                        delay: i,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _Dashed(),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Row(
              children: [
                McIcon(Symbols.group_rounded, size: 17, color: c.muted),
                const SizedBox(width: 6),
                Expanded(
                  child: DrawableText(
                    text: s.vtVotedN(total),
                    size: 12.5,
                    fontWeight: FontWeight.w600,
                    color: c.muted,
                  ),
                ),
                if (total > 0)
                  McPillButton(
                    text: s.vtWhoVoted,
                    icon: Symbols.groups_rounded,
                    height: 44,
                    onTap: () => showWhoVoted(
                      context,
                      topic: result.topic,
                      options: [
                        for (final (i, r) in rows.indexed)
                          (
                            r.optionId,
                            r.option,
                            poll?.options.firstWhereOrNull((o) => o.id == r.optionId)?.kind ?? VoteOptionKind.other,
                            i,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.label,
    required this.value,
    required this.share,
    required this.delay,
  });

  final Color color;
  final String label;
  final String value;
  final double share;
  final int delay;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final still = MediaQuery.disableAnimationsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DrawableText(text: label, size: 12.5, fontWeight: FontWeight.w600, color: c.ink, maxLines: 2),
            ),
            const SizedBox(width: 6),
            Directionality(
              textDirection: TextDirection.ltr,
              child: DrawableText(text: value, size: 12.5, fontWeight: FontWeight.w800, color: c.ink),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: SizedBox(
            height: 5,
            child: Stack(
              children: [
                Positioned.fill(child: ColoredBox(color: c.sub)),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: still ? share : 0, end: share),
                  duration: Duration(milliseconds: still ? 0 : 900 + delay * 120),
                  curve: Curves.easeOutCubic,
                  builder: (context, v, _) => FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: v.clamp(0.0, 1.0),
                    child: Container(
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A donut that draws itself, segment after segment.
class _Donut extends StatelessWidget {
  const _Donut({required this.size, required this.values, required this.colors, required this.child});

  final double size;
  final List<double> values;
  final List<Color> colors;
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
          painter: _DonutPainter(t, values, colors, c.sub, rtl),
          child: Center(child: child),
        ),
        child: child,
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.t, this.values, this.colors, this.track, this.rtl);

  final double t;
  final List<double> values;
  final List<Color> colors;
  final Color track;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 15 / 124;
    final r = size.width * 48 / 124;
    final center = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: center, radius: r);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(center, r, base..color = track);

    final total = values.fold<double>(0, (a, b) => a + b);
    if (total <= 0) return;
    final nonZero = values.where((v) => v > 0).length;
    final gap = nonZero > 1 ? 0.012 : 0.0;
    final dir = rtl ? -1.0 : 1.0;
    var from = 0.0;
    for (var i = 0; i < values.length; i++) {
      final share = values[i] / total;
      if (share <= 0) continue;
      // Segments draw one after the other as t grows.
      final start = from;
      final end = from + share;
      from = end;
      final shown = (t - start).clamp(0.0, end - start);
      final len = math.max(0.0, shown - (shown >= share ? gap : 0));
      if (len <= 0) continue;
      canvas.drawArc(
        rect,
        -math.pi / 2 + dir * 2 * math.pi * start,
        dir * 2 * math.pi * len,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = colors[i % colors.length],
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter old) =>
      old.t != t ||
      old.track != track ||
      old.rtl != rtl ||
      !listEquals(old.values, values) ||
      !listEquals(old.colors, colors);
}

// ------------------------------------------------------------ who voted --

/// "Who voted": each option with the people who chose it and the reasons
/// given for objecting or abstaining.
Future<void> showWhoVoted(
  BuildContext context, {
  required String topic,
  required List<(String id, String label, VoteOptionKind kind, int index)> options,
}) {
  return showMcSheet<void>(
    context,
    title: S.of(context).vtWhoVoted,
    subtitle: topic,
    icon: Symbols.groups_rounded,
    tone: McTone.a,
    child: BlocProvider(
      create: (_) => sl<OptionVotersCubit>()..getData([for (final o in options) o.$1]),
      child: _WhoVoted(options: options),
    ),
  );
}

class _WhoVoted extends StatelessWidget {
  const _WhoVoted({required this.options});

  final List<(String, String, VoteOptionKind, int)> options;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final me = AppProvider.getParty.id;
    return BlocBuilder<OptionVotersCubit, OptionVotersInitial>(
      builder: (context, state) {
        if (state.statuses == CubitStatuses.loading || state.statuses == CubitStatuses.init) {
          return const Column(
            children: [
              McSkel(height: 40, radius: 12),
              SizedBox(height: 10),
              McSkel(height: 44, radius: 12),
              SizedBox(height: 10),
              McSkel(height: 44, radius: 12),
            ],
          );
        }
        if (state.statuses == CubitStatuses.error) {
          return McEmpty(
            icon: Symbols.error_rounded,
            tone: McTone.bad,
            title: s.vtVotersLoadFail,
            text: state.error,
            actionText: s.vtRetry,
            onAction: () => context.read<OptionVotersCubit>().getData([for (final o in options) o.$1]),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (gi, (id, label, kind, index)) in options.indexed)
              Builder(
                builder: (context) {
                  final people = state.result[id] ?? const [];
                  final (icon, oc, os) = _kindLook(c, kind, index);
                  return McRise(
                    step: math.min(gi + 1, 5),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(bottom: 6),
                            margin: const EdgeInsets.only(bottom: 4),
                            decoration: BoxDecoration(
                              border: Border(bottom: BorderSide(color: c.line)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(color: os, borderRadius: BorderRadius.circular(10)),
                                  alignment: Alignment.center,
                                  child: McIcon(icon, size: 17, color: oc, fill: true),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: DrawableText(text: label, size: 14, fontWeight: FontWeight.w800, color: c.ink),
                                ),
                                Container(
                                  constraints: const BoxConstraints(minWidth: 26),
                                  height: 22,
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(color: os, borderRadius: BorderRadius.circular(99)),
                                  alignment: Alignment.center,
                                  child: DrawableText(
                                    text: '${people.length}',
                                    size: 12,
                                    fontWeight: FontWeight.w800,
                                    color: oc,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (people.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4, bottom: 2),
                              child: DrawableText(text: s.vtNoVoters, size: 12.5, color: c.muted),
                            )
                          else
                            for (final v in people)
                              ConstrainedBox(
                                constraints: const BoxConstraints(minHeight: 48),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      CommitteeAvatar(
                                        name: v.name,
                                        size: 36,
                                        tone: v.partyId == me ? McTone.p : McTone.a,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            DrawableText(
                                              text: v.name,
                                              size: 13.5,
                                              fontWeight: FontWeight.w600,
                                              color: c.ink,
                                            ),
                                            if (v.reason.isNotEmpty)
                                              DrawableText(text: v.reason, size: 12, color: c.muted, maxLines: 4),
                                          ],
                                        ),
                                      ),
                                      if (v.partyId == me) McChip(s.vtYou, tone: McTone.p),
                                    ],
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------- parts --

/// A tick in a ring that draws itself (`.rec7`).
class _DrawnCheck extends StatelessWidget {
  const _DrawnCheck({required this.size, required this.color, required this.animate});

  final double size;
  final Color color;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final still = !animate || MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still ? 1 : 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
      builder: (context, t, _) => CustomPaint(size: Size.square(size), painter: _TickPainter(t, color)),
    );
  }
}

class _TickPainter extends CustomPainter {
  _TickPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 24;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2 * k
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;
    // The ring first (60%), then the tick.
    final ring = (t / .6).clamp(0.0, 1.0);
    canvas.drawArc(
      Rect.fromCircle(center: size.center(Offset.zero), radius: 10 * k),
      -math.pi / 2,
      2 * math.pi * ring,
      false,
      paint,
    );
    final tick = ((t - .6) / .4).clamp(0.0, 1.0);
    if (tick <= 0) return;
    final path = Path()
      ..moveTo(7 * k, 12.5 * k)
      ..lineTo(10.2 * k, 15.7 * k)
      ..lineTo(17 * k, 9 * k);
    final metric = path.computeMetrics().first;
    canvas.drawPath(metric.extractPath(0, metric.length * tick), paint);
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t || old.color != color;
}

class _Muted extends StatelessWidget {
  const _Muted({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        McIcon(icon, size: 16, color: c.muted),
        const SizedBox(width: 5),
        DrawableText(text: text, size: 12.5, fontWeight: FontWeight.w600, color: c.muted),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.tone, required this.text});

  final IconData icon;
  final McTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McIcon(icon, size: 18, color: strong),
          const SizedBox(width: 8),
          Expanded(
            child: DrawableText(text: text, size: 12.5, color: c.ink2),
          ),
        ],
      ),
    );
  }
}

class _Dashed extends StatelessWidget {
  const _Dashed();

  @override
  Widget build(BuildContext context) {
    final color = context.mc.line2;
    return LayoutBuilder(
      builder: (context, box) {
        final n = math.max(1, (box.maxWidth / 9).floor());
        return Row(
          children: [
            for (var i = 0; i < n; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(child: Container(height: 1, color: color)),
            ],
          ],
        );
      },
    );
  }
}

/// The filled main action of a card (Vote / Edit Vote).
class _SolidButton extends StatelessWidget {
  const _SolidButton({required this.text, required this.icon, required this.onTap, this.loading = false});

  final String text;
  final IconData icon;
  final VoidCallback? onTap;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final enabled = onTap != null;
    return Opacity(
      opacity: enabled || loading ? 1 : .5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          boxShadow: enabled
              ? [BoxShadow(color: c.btn.withValues(alpha: .28), offset: const Offset(0, 8), blurRadius: 18)]
              : null,
        ),
        child: Material(
          color: c.btn,
          borderRadius: BorderRadius.circular(99),
          child: InkWell(
            borderRadius: BorderRadius.circular(99),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 128, minHeight: 44),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (loading)
                      McLogoLoader(size: 18, color: c.onBtn)
                    else
                      McIcon(icon, size: 18, color: c.onBtn, fill: true),
                    const SizedBox(width: 6),
                    DrawableText(text: text, size: 13.5, fontWeight: FontWeight.w700, color: c.onBtn),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

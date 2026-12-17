import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/poll/bloc/option_voters_cubit/option_voters_cubit.dart';
import 'package:mms/features/poll/data/response/option_voter_response.dart';
import 'package:mms/features/poll/data/response/poll_response.dart';
import 'package:mms/generated/l10n.dart';

/// A vote of the meeting: the poll, its published result, or both.
class VoteEntry {
  const VoteEntry({this.poll, this.result}) : assert(poll != null || result != null);

  final Poll? poll;
  final PollResult? result;

  String get id => poll?.id ?? result!.id;

  String get topic => poll?.topic ?? result!.topic;

  /// A result whose poll isn't listed is over.
  PollStatus get status => poll?.status ?? PollStatus.closed;

  bool get open => status == PollStatus.open;

  bool get draft => status == PollStatus.pending;

  Option? get mine => poll?.meOptionVote;

  bool get todo => open && mine == null;

  int get votes => result != null && !open
      ? result!.voteResults.fold(0, (sum, e) => sum + e.voteCount)
      : poll?.options.fold<int>(0, (sum, e) => sum + e.voters.length) ?? 0;

  VoteOptionKind kindOf(String optionId) =>
      poll?.options.firstWhereOrNull((o) => o.id == optionId)?.kind ?? VoteOptionKind.other;

  /// The options with what each stands for (who voted is asked by option).
  List<(String id, String label, VoteOptionKind kind)> get options => poll != null
      ? [for (final o in poll!.options) (o.id, o.option, o.kind)]
      : [for (final r in result!.voteResults) (r.optionId, r.option, VoteOptionKind.other)];

  /// The meeting's votes: open first, then drafts (leads only) and closed ones.
  static List<VoteEntry> of(Meeting m) {
    final lead = m.callerMembershipType?.isLead ?? false;
    final ids = m.polls.map((e) => e.id).toSet();
    final all = [
      for (final p in m.polls)
        if (lead || p.status != PollStatus.pending)
          VoteEntry(poll: p, result: m.pollResults.firstWhereOrNull((r) => r.id == p.id)),
      for (final r in m.pollResults)
        if (!ids.contains(r.id)) VoteEntry(result: r),
    ];
    return [...all.where((e) => e.open), ...all.where((e) => e.draft), ...all.where((e) => !e.open && !e.draft)];
  }
}

/// "Passed", "Not passed", "Tied"; null for votes that aren't for or against.
(IconData, String, bool passed)? _outcome(S s, VoteEntry e) => switch (e.result?.outcome?.outcome) {
  PollOutcome.passed => (Symbols.check_circle_rounded, s.voPassed, true),
  PollOutcome.rejected => (Symbols.cancel_rounded, s.voRejected, false),
  PollOutcome.tied => (Symbols.balance_rounded, s.voTied, false),
  null => null,
};

Color _kindColor(DsColors c, VoteOptionKind kind) => switch (kind) {
  VoteOptionKind.against => c.live,
  VoteOptionKind.abstain => c.faint,
  _ => c.primary,
};

DsTone _kindTone(VoteOptionKind kind) => switch (kind) {
  VoteOptionKind.inFavor => DsTone.primary,
  VoteOptionKind.against => DsTone.warn,
  _ => DsTone.neutral,
};

/// The meeting's votes (N21, N6 on phones; TN7 on tablets): open ones first,
/// then drafts for the chair and the secretary, then closed ones with their
/// published result. A vote can be changed while it is open; objecting or
/// abstaining takes a reason.
class VotesScreen extends StatefulWidget {
  const VotesScreen({
    super.key,
    required this.meeting,
    required this.onVote,
    required this.createVoters,
    this.onRefresh,
    this.loading = false,
    this.sendingPollId,
    this.initialId,
    this.onBack,
  });

  final Meeting meeting;

  /// Sends a vote; [reason] is null unless one was given.
  final void Function(Poll poll, Option option, String? reason) onVote;

  /// Who chose each option (asked for only when it is shown).
  final OptionVotersCubit Function() createVoters;
  final Future<void> Function()? onRefresh;
  final bool loading;

  /// The poll whose vote is being sent.
  final String? sendingPollId;

  /// Opens this vote straight away (from the live screen).
  final String? initialId;

  /// Leaves the votes; pops the page by default.
  final VoidCallback? onBack;

  @override
  State<VotesScreen> createState() => _VotesScreenState();
}

class _VotesScreenState extends State<VotesScreen> {
  late String? _id = widget.initialId;

  /// Phones: "Who voted" over the result.
  bool _who = false;

  Meeting get m => widget.meeting;

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  /// Phones: who voted, the vote, the list, then out.
  void _close() {
    if (_who) {
      setState(() => _who = false);
    } else if (_id != null && _id != widget.initialId) {
      setState(() => _id = null);
    } else {
      _leave();
    }
  }

  void _pick(String id) {
    HapticFeedback.selectionClick();
    setState(() {
      _id = id;
      _who = false;
    });
  }

  /// Who voted: everyone once the result is published, leads once it closed.
  bool _canSeeVoters(VoteEntry e) =>
      !e.open && !e.draft && (e.result != null ? e.votes > 0 : (m.callerMembershipType?.isLead ?? false));

  @override
  Widget build(BuildContext context) {
    final entries = VoteEntry.of(m);
    if (DsLayout.isWide(context)) return _tablet(context, entries);

    final shown = entries.firstWhereOrNull((e) => e.id == _id);
    final inside = shown != null && (_who || _id != widget.initialId);
    return PopScope(
      canPop: !inside,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: shown == null ? _list(context, entries) : _detail(context, shown),
    );
  }

  // ----------------------------------------------------------------- list --

  bool get _firstLoad => widget.loading && m.id.isEmpty;

  Widget _refresh(Widget child) => widget.onRefresh == null
      ? child
      : RefreshIndicator(onRefresh: widget.onRefresh!, color: context.ds.primary, child: child);

  Widget _empty(BuildContext context) => DsEmptyState(
    icon: Symbols.how_to_vote_rounded,
    title: S.of(context).voEmptyT,
    message: S.of(context).voEmptyS,
    neutral: true,
  );

  Widget _list(BuildContext context, List<VoteEntry> entries) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(onBack: _leave),
      body: _refresh(
        ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + MediaQuery.paddingOf(context).bottom),
          children: [
            Semantics(
              header: true,
              child: Text(s.mgVotes, style: DsText.screenTitle.copyWith(color: c.ink)),
            ),
            if (m.title.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(m.title, style: DsText.sub.copyWith(color: c.muted)),
            ],
            const SizedBox(height: 20),
            if (_firstLoad) ...[
              const DsSkeleton(height: 136, radius: 16),
              const SizedBox(height: 20),
              const DsSkeleton(height: 200, radius: 16),
            ] else if (entries.isEmpty)
              DsCard(child: _empty(context))
            else
              for (final (i, (title, part)) in _sections(s, entries).indexed) ...[
                if (i > 0) const SizedBox(height: 20),
                DsSection(
                  title: title,
                  child: DsRowGroup(
                    children: [
                      for (final e in part)
                        DsListRow(
                          leading: _rowIcon(context, e),
                          title: e.topic,
                          subtitle: _meta(context, e),
                          trailing: _rowTag(s, e),
                          onTap: () => _pick(e.id),
                        ),
                    ],
                  ),
                ),
              ],
          ],
        ),
      ),
    );
  }

  List<(String, List<VoteEntry>)> _sections(S s, List<VoteEntry> all) => [
    (s.voOpenNow, all.where((e) => e.open).toList()),
    (s.voDrafts, all.where((e) => e.draft).toList()),
    (s.voClosed, all.where((e) => !e.open && !e.draft).toList()),
  ].where((e) => e.$2.isNotEmpty).toList();

  Widget _rowIcon(BuildContext context, VoteEntry e) {
    final c = context.ds;
    if (e.open) return DsIcon(Symbols.how_to_vote_rounded, color: c.primary);
    if (e.draft) return DsIcon(Symbols.edit_note_rounded, color: c.muted);
    return DsIcon(_outcome(S.of(context), e)?.$1 ?? Symbols.bar_chart_rounded, color: c.muted);
  }

  Widget? _rowTag(S s, VoteEntry e) {
    if (!e.open) return null;
    return e.todo ? DsTag(label: s.voVote, tone: DsTone.primary) : DsTag(label: s.voVoted);
  }

  /// "Opened at 10:20 · 5 people voted", "Passed · For 6, Against 1 · 30 Nov".
  String _meta(BuildContext context, VoteEntry e) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final date = e.poll?.date?.toLocal();
    if (e.draft) return s.vtNotYet;
    if (e.open) {
      return joinParts([if (date != null) s.vtOpenedAt(homeDate(date, 'HH:mm', 'en')), s.voVotedN(e.votes)]);
    }
    final counts = e.result?.voteResults.where((r) => r.voteCount > 0) ?? const <VoteResult>[];
    return joinParts([
      if (e.result == null) s.voNotPublished else _outcome(s, e)?.$2 ?? '',
      counts.map((r) => '\u2068${r.option}\u2069 ${r.voteCount}').join(lang == 'ar' ? '، ' : ', '),
      if (date != null) homeDate(date, 'd MMM', lang),
    ]);
  }

  // --------------------------------------------------------------- detail --

  Widget _detail(BuildContext context, VoteEntry e) {
    final c = context.ds;
    final s = S.of(context);
    if (_who) {
      return Scaffold(
        backgroundColor: c.bg,
        appBar: DsTopBar(title: s.voHead, onBack: _close),
        body: ListView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + MediaQuery.paddingOf(context).bottom),
          children: [
            Semantics(
              header: true,
              child: Text(s.voWho, style: DsText.screenTitle.copyWith(fontSize: 20, height: 1.3, color: c.ink)),
            ),
            const SizedBox(height: 4),
            Text(e.result != null ? s.voWhoAll : s.voWhoLead, style: DsText.sub.copyWith(color: c.muted)),
            const SizedBox(height: 16),
            DsCard(
              padding: EdgeInsets.zero,
              child: _WhoVoted(key: ValueKey(e.id), entry: e, create: widget.createVoters),
            ),
            const SizedBox(height: 16),
            DsButton.secondary(label: s.voBackResult, onPressed: _close),
          ],
        ),
      );
    }

    final top = DsTopBar(
      title: s.voHead,
      background: c.surface,
      leading: DsIconButton(
        icon: Symbols.close_rounded,
        tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
        onPressed: _close,
      ),
    );
    if (e.open) {
      return _Ballot(
        key: ValueKey(e.id),
        poll: e.poll!,
        sending: widget.sendingPollId == e.id,
        onVote: widget.onVote,
        builder: (context, fields, submit, recorded) => Scaffold(
          backgroundColor: c.surface,
          appBar: top,
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [_head(context, e, wide: false), const SizedBox(height: 24), fields],
          ),
          bottomNavigationBar: _bar(
            context,
            recorded ? DsButton.secondary(label: s.voDone, onPressed: _close) : submit,
          ),
        ),
      );
    }
    final who = _canSeeVoters(e);
    final back = DsButton(label: s.lxBackToMeeting, onPressed: _leave);
    return Scaffold(
      backgroundColor: c.surface,
      appBar: top,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [_head(context, e, wide: false), const SizedBox(height: 24), ..._closed(context, e)],
      ),
      bottomNavigationBar: _bar(
        context,
        !who
            ? back
            : Row(
                children: [
                  Expanded(
                    child: DsButton.secondary(label: s.voWho, onPressed: () => setState(() => _who = true)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: back),
                ],
              ),
      ),
    );
  }

  /// The phone's action bar, lifted above the keyboard (the reason field).
  Widget _bar(BuildContext context, Widget child) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: ColoredBox(
      color: context.ds.surface,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 28 + MediaQuery.paddingOf(context).bottom),
        child: child,
      ),
    ),
  );

  /// The state of a vote that is over or not open yet, its question and the
  /// user's own vote.
  Widget _head(BuildContext context, VoteEntry e, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final outcome = _outcome(s, e);
    final date = e.poll?.date?.toLocal();
    final meta = joinParts([
      if (e.open) ...[
        if (date != null) s.vtOpenedAt(homeDate(date, 'HH:mm', 'en')),
        s.voVotedN(e.votes),
      ] else ...[
        if (e.mine case final o?) s.voYouVoted(o.option),
        if (e.result?.outcome?.decidedByChair ?? false) s.vtByChair,
        if (date != null && !e.draft) homeDate(date, 'd MMM yyyy', lang),
      ],
    ]);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (e.open)
          Text(m.title, style: DsText.label.copyWith(color: c.muted))
        else if (e.draft)
          DsPill(label: s.vtDraft, icon: Symbols.edit_note_rounded, muted: true)
        else if (outcome != null)
          DsPill(label: outcome.$2, icon: outcome.$1, muted: !outcome.$3)
        else
          DsPill(
            label: e.result == null ? s.vtEnded : s.voResult,
            icon: e.result == null ? Symbols.lock_rounded : Symbols.bar_chart_rounded,
            muted: true,
          ),
        const SizedBox(height: 8),
        Semantics(
          header: true,
          child: Text(
            e.topic,
            style: (wide ? DsText.tabletTitle : DsText.screenTitle.copyWith(fontSize: 22, height: 1.3)).copyWith(
              color: c.ink,
            ),
          ),
        ),
        if (meta.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(meta, style: DsText.sub.copyWith(color: c.muted)),
        ],
      ],
    );
  }

  /// A draft's options, or a closed vote's result.
  List<Widget> _closed(BuildContext context, VoteEntry e) {
    final s = S.of(context);
    if (e.draft) {
      return [
        DsNote(icon: Symbols.visibility_off_rounded, text: s.vtDraftNote),
        const SizedBox(height: 16),
        DsRowGroup(children: [for (final o in e.poll!.options) DsListRow(small: true, title: o.option)]),
      ];
    }
    return [
      if (e.result == null)
        DsNote(icon: Symbols.hourglass_top_rounded, text: s.voNotPublishedSub)
      else
        DsCard(padding: const EdgeInsets.all(20), child: _bars(context, e)),
      const SizedBox(height: 24),
      _InfoLine(icon: Symbols.groups_rounded, text: s.voVotedN(e.votes)),
    ];
  }

  Widget _bars(BuildContext context, VoteEntry e) {
    final total = e.votes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, r) in e.result!.voteResults.indexed) ...[
          if (i > 0) const SizedBox(height: 18),
          DsResultBar(
            label: r.option,
            count: '${r.voteCount}',
            fraction: total == 0 ? 0 : r.voteCount / total,
            color: _kindColor(context.ds, e.kindOf(r.optionId)),
          ),
        ],
      ],
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(BuildContext context, List<VoteEntry> entries) {
    final c = context.ds;
    final s = S.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final selected =
        entries.firstWhereOrNull((e) => e.id == _id) ?? entries.firstWhereOrNull((e) => e.todo) ?? entries.firstOrNull;
    final sections = _sections(s, entries);
    return Scaffold(
      backgroundColor: c.bg,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 380,
            decoration: BoxDecoration(
              color: c.surface,
              border: BorderDirectional(end: BorderSide(color: c.line)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8, top + 12, 20, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DsBackButton(onPressed: _leave),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            Semantics(
                              header: true,
                              child: Text(s.mgVotes, style: DsText.tabletTitle.copyWith(color: c.ink)),
                            ),
                            if (m.title.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(m.title, style: DsText.sub.copyWith(color: c.muted)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _refresh(
                    ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                      children: [
                        if (_firstLoad) const DsSkeleton(height: 200, radius: 16),
                        for (final (i, (title, part)) in sections.indexed) ...[
                          Padding(
                            padding: EdgeInsets.fromLTRB(12, i == 0 ? 8 : 16, 12, 6),
                            child: Text(title, style: DsText.section.copyWith(color: c.muted)),
                          ),
                          for (final e in part) _item(context, e, selected: e.id == selected?.id),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _firstLoad
                ? const Padding(
                    padding: EdgeInsets.all(32),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: DsSkeleton(height: 240, radius: 16),
                    ),
                  )
                : selected == null
                ? Center(child: _empty(context))
                : _pane(context, selected),
          ),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, VoteEntry e, {required bool selected}) {
    final c = context.ds;
    final tag = e.todo ? _rowTag(S.of(context), e) : null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? c.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _pick(e.id),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _rowIcon(context, e),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.topic, style: DsText.rowTitle.copyWith(color: c.ink)),
                        const SizedBox(height: 2),
                        Text(_meta(context, e), style: DsText.rowDetail.copyWith(color: c.muted)),
                      ],
                    ),
                  ),
                  if (tag != null) ...[const SizedBox(width: 12), tag],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _pane(BuildContext context, VoteEntry e) {
    final c = context.ds;
    final s = S.of(context);
    final padding = EdgeInsets.fromLTRB(32, MediaQuery.paddingOf(context).top + 28, 32, 28);
    final head = _head(context, e, wide: true);
    if (e.open) {
      return _Ballot(
        key: ValueKey(e.id),
        poll: e.poll!,
        sending: widget.sendingPollId == e.id,
        onVote: widget.onVote,
        wide: true,
        builder: (context, fields, submit, recorded) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(padding: padding, children: [head, const SizedBox(height: 22), fields]),
            ),
            if (!recorded)
              Container(
                padding: EdgeInsets.fromLTRB(32, 14, 32, 20 + MediaQuery.paddingOf(context).bottom),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(top: BorderSide(color: c.line)),
                ),
                alignment: AlignmentDirectional.centerEnd,
                child: SizedBox(width: 240, child: submit),
              ),
          ],
        ),
      );
    }
    if (e.result == null || e.draft) {
      return ListView(
        key: ValueKey(e.id),
        padding: padding,
        children: [
          head,
          const SizedBox(height: 22),
          ..._closed(context, e),
          if (_canSeeVoters(e)) ...[const SizedBox(height: 20), _voters(context, e)],
        ],
      );
    }
    final result = DsCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DsLabel(s.voResult),
          const SizedBox(height: 18),
          _bars(context, e),
          const SizedBox(height: 18),
          _InfoLine(icon: Symbols.groups_rounded, text: s.voVotedN(e.votes)),
        ],
      ),
    );
    return ListView(
      key: ValueKey(e.id),
      padding: padding,
      children: [
        head,
        const SizedBox(height: 22),
        if (_canSeeVoters(e))
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: result),
              const SizedBox(width: 20),
              Expanded(child: _voters(context, e)),
            ],
          )
        else
          result,
      ],
    );
  }

  Widget _voters(BuildContext context, VoteEntry e) => DsCard(
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 4), child: DsLabel(S.of(context).voWho)),
        _WhoVoted(key: ValueKey(e.id), entry: e, create: widget.createVoters),
      ],
    ),
  );
}

// ---------------------------------------------------------------- ballot --

/// An open vote: the options, the reason when objecting or abstaining, and
/// the send button. The recorded vote stays chosen until another is picked.
class _Ballot extends StatefulWidget {
  const _Ballot({
    super.key,
    required this.poll,
    required this.sending,
    required this.onVote,
    required this.builder,
    this.wide = false,
  });

  final Poll poll;
  final bool sending;
  final void Function(Poll poll, Option option, String? reason) onVote;
  final bool wide;

  /// [recorded]: the vote is in and nothing else is picked.
  final Widget Function(BuildContext context, Widget fields, Widget submit, bool recorded) builder;

  @override
  State<_Ballot> createState() => _BallotState();
}

class _BallotState extends State<_Ballot> {
  /// A choice not sent yet (null: none, or the same as the recorded vote).
  String? _pick;
  final _reason = TextEditingController();

  Poll get poll => widget.poll;

  @override
  void didUpdateWidget(covariant _Ballot oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The vote went through: the pick is now the recorded vote.
    if (_pick != null && poll.meOptionVote?.id == _pick) {
      _pick = null;
      _reason.clear();
    }
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _choose(Option o) {
    HapticFeedback.selectionClick();
    setState(() => _pick = o.id == poll.meOptionVote?.id ? null : o.id);
  }

  void _send(Option picked) {
    final reason = _reason.text.trim();
    widget.onVote(poll, picked, picked.kind.asksReason && reason.isNotEmpty ? reason : null);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final mine = poll.meOptionVote;
    final picked = poll.options.firstWhereOrNull((e) => e.id == _pick);
    final selected = picked?.id ?? mine?.id;
    final recorded = mine != null && picked == null;

    final options = [
      for (final o in poll.options)
        DsOption(label: o.option, selected: o.id == selected, onTap: widget.sending ? null : () => _choose(o)),
    ];
    final fields = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (recorded) ...[
          Semantics(
            liveRegion: true,
            child: DsNote(icon: Symbols.check_circle_rounded, tone: DsTone.primary, text: s.vtRecorded),
          ),
          const SizedBox(height: 16),
        ],
        Semantics(
          label: poll.topic,
          explicitChildNodes: true,
          child: widget.wide && options.length <= 3
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, o) in options.indexed) ...[
                        if (i > 0) const SizedBox(width: 12),
                        Expanded(child: o),
                      ],
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, o) in options.indexed) ...[if (i > 0) const SizedBox(height: 10), o],
                  ],
                ),
        ),
        if (picked != null && picked.kind.asksReason) ...[
          const SizedBox(height: 20),
          DsTextArea(label: s.vtReason, hint: s.vtReasonHint, controller: _reason, maxLength: 500),
        ],
        const SizedBox(height: 24),
        _InfoLine(icon: Symbols.visibility_rounded, text: s.voVisible),
        if (recorded) ...[
          const SizedBox(height: 10),
          _InfoLine(icon: Symbols.edit_rounded, text: s.vtEditHint),
        ],
      ],
    );
    final submit = DsButton(
      label: mine == null ? s.voSubmit : s.voChange,
      loading: widget.sending,
      onPressed: picked == null || widget.sending ? null : () => _send(picked),
    );
    return DefaultTextStyle.merge(
      style: TextStyle(color: c.ink),
      child: widget.builder(context, fields, submit, recorded),
    );
  }
}

/// A muted line with a small icon (`.info`).
class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DsIcon.small(icon, color: c.muted),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: DsText.sub.copyWith(color: c.muted)),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------- who voted --

/// Everyone who voted with what they chose, and the reason if they gave one.
class _WhoVoted extends StatelessWidget {
  const _WhoVoted({super.key, required this.entry, required this.create});

  final VoteEntry entry;
  final OptionVotersCubit Function() create;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final options = entry.options;
    final ids = [for (final o in options) o.$1];
    return BlocProvider(
      create: (_) => create()..getData(ids),
      child: BlocBuilder<OptionVotersCubit, OptionVotersInitial>(
        builder: (context, state) {
          if (state.statuses == CubitStatuses.error) {
            return DsEmptyState(
              icon: Symbols.error_rounded,
              title: s.vtVotersLoadFail,
              message: state.error,
              neutral: true,
              action: DsButton.secondary(
                label: s.vtRetry,
                small: true,
                expand: false,
                onPressed: () => context.read<OptionVotersCubit>().getData(ids),
              ),
            );
          }
          if (state.statuses != CubitStatuses.done) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  DsSkeleton(height: 40, radius: 12),
                  SizedBox(height: 10),
                  DsSkeleton(height: 40, radius: 12),
                  SizedBox(height: 10),
                  DsSkeleton(height: 40, radius: 12),
                ],
              ),
            );
          }
          final rows = [
            for (final o in options)
              for (final v in state.result[o.$1] ?? const <OptionVoter>[]) _row(context, v, o.$2, o.$3),
          ];
          if (rows.isEmpty) {
            return DsEmptyState(icon: Symbols.groups_rounded, title: s.voWhoNone, neutral: true);
          }
          return Column(
            children: [
              for (final (i, r) in rows.indexed) ...[
                if (i > 0) Divider(height: 1, thickness: 1, color: context.ds.line),
                r,
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _row(BuildContext context, OptionVoter v, String option, VoteOptionKind kind) {
    final c = context.ds;
    final me = v.partyId.isNotEmpty && v.partyId == AppProvider.getParty.id;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          DsAvatar(name: v.name, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  me ? S.of(context).voNameYou(v.name) : v.name,
                  style: DsText.rowTitle.copyWith(color: c.ink, fontWeight: FontWeight.w500),
                ),
                if (v.reason.isNotEmpty) Text(v.reason, style: DsText.rowDetail.copyWith(color: c.muted)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 140),
            child: DsTag(label: option, tone: _kindTone(kind)),
          ),
        ],
      ),
    );
  }
}

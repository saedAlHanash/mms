import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/circulation/bloc/circulation_cubit/circulation_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/generated/l10n.dart';

/// Past its deadline (the server's flag, or the clock).
bool circulationPassed(Circulation item) => item.deadlinePassed || (item.deadline?.isBefore(DateTime.now()) ?? false);

/// How a decision that is no longer open ended; null while it is open.
(IconData icon, String label, bool passed)? circulationEnd(S s, Circulation item) => switch (item.status) {
  CirculationStatus.open => null,
  CirculationStatus.draft => (Symbols.edit_note_rounded, item.status.label, false),
  CirculationStatus.withdrawn => (Symbols.undo_rounded, item.status.label, false),
  CirculationStatus.closed => switch (item.outcome) {
    CirculationOutcome.approved => (Symbols.check_circle_rounded, s.voPassed, true),
    CirculationOutcome.rejected => (Symbols.cancel_rounded, s.voRejected, false),
    null => (Symbols.lock_rounded, item.status.label, false),
  },
};

Color _choiceColor(DsColors c, CirculationChoice choice) => switch (choice) {
  CirculationChoice.approve => c.primary,
  CirculationChoice.reject => c.live,
  CirculationChoice.abstain => c.faint,
};

DsTone _choiceTone(CirculationChoice? choice) => switch (choice) {
  CirculationChoice.approve => DsTone.primary,
  CirculationChoice.reject => DsTone.warn,
  _ => DsTone.neutral,
};

/// One decision by circulation (N10, and the detail pane of TN9): its text and
/// file, when it closes, my vote, then the result and who voted.
class CirculationView extends StatefulWidget {
  const CirculationView({
    super.key,
    required this.state,
    required this.onVote,
    required this.onOpenFile,
    required this.onRefresh,
    this.committeeName = '',
    this.pane = false,
    this.onBack,
    this.onHome,
    this.onAll,
  });

  final CirculationInitial state;

  /// Answers true once the vote is saved.
  final Future<bool> Function(CirculationChoice choice, String reason) onVote;
  final VoidCallback onOpenFile;
  final Future<void> Function() onRefresh;
  final String committeeName;

  /// Beside the list on tablets: no top bar of its own.
  final bool pane;
  final VoidCallback? onBack;
  final VoidCallback? onHome;

  /// To the committee's decisions, from one that is over.
  final VoidCallback? onAll;

  @override
  State<CirculationView> createState() => _CirculationViewState();
}

class _CirculationViewState extends State<CirculationView> {
  CirculationChoice? _pick;
  final _reason = TextEditingController();

  /// Changing a vote that was already sent.
  bool _editing = false;

  /// Phones: the vote just went through.
  bool _saved = false;
  Timer? _clock;

  Circulation get item => widget.state.result;

  bool get _open => item.status == CirculationStatus.open;

  bool get _canVote => _open && item.canVote && !circulationPassed(item);

  bool get _voting => _canVote && (item.myChoice == null || _editing);

  bool get _sending => widget.state.voting != null;

  bool get _changed => _pick != null && (_pick != item.myChoice || _reason.text.trim() != item.myReason.trim());

  @override
  void initState() {
    super.initState();
    _reason.addListener(_rebuild);
    // Keeps the time left right, and closes the form when it runs out.
    _clock = Timer.periodic(const Duration(seconds: 30), (_) => _rebuild());
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    _clock?.cancel();
    _reason.dispose();
    super.dispose();
  }

  void _edit() => setState(() {
    _editing = true;
    _saved = false;
    _pick = item.myChoice;
    _reason.text = item.myReason;
  });

  void _cancelEdit() => setState(() => _editing = false);

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  Future<void> _submit() async {
    final choice = _pick;
    if (choice == null || _sending) return;
    FocusScope.of(context).unfocus();
    if (!await widget.onVote(choice, _reason.text.trim()) || !mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _editing = false;
      _saved = true;
    });
  }

  // --------------------------------------------------------------- layout --

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    if (widget.pane) return _content(context, wide: true);

    final wide = DsLayout.isWide(context);
    return PopScope(
      canPop: !_editing,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _cancelEdit();
      },
      child: Scaffold(
        backgroundColor: wide ? c.bg : c.surface,
        appBar: DsTopBar(
          title: S.of(context).circulation,
          background: wide ? c.bg : c.surface,
          onBack: _editing ? _cancelEdit : _leave,
        ),
        body: _saved && !wide && item.myChoice != null ? _done(context) : _content(context, wide: wide),
      ),
    );
  }

  /// "Your vote was saved" on phones; tablets stay on the decision.
  Widget _done(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    const DsSuccessRing(),
                    const SizedBox(height: 16),
                    Text(
                      s.cnSaved,
                      textAlign: TextAlign.center,
                      style: DsText.screenTitle.copyWith(fontSize: 22, color: c.ink),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      s.cnYouVoted(item.myChoice!.label),
                      textAlign: TextAlign.center,
                      style: DsText.body.copyWith(color: c.muted),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.paddingOf(context).bottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.onHome != null) DsButton(label: s.cnHome, onPressed: widget.onHome),
              const SizedBox(height: 4),
              DsButton(label: s.cnChange, kind: DsButtonKind.plain, onPressed: _canVote ? _edit : null),
            ],
          ),
        ),
      ],
    );
  }

  Widget _content(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    final top = widget.pane ? MediaQuery.paddingOf(context).top : 0.0;
    final padding = wide ? EdgeInsets.fromLTRB(32, top + 28, 32, 28) : const EdgeInsets.fromLTRB(20, 12, 20, 20);

    if (item.isEmpty) {
      if (widget.state.statuses == CubitStatuses.error) {
        return Center(
          child: DsEmptyState(
            icon: Symbols.cloud_off_rounded,
            title: s.circulationNotFound,
            message: s.crNfS,
            neutral: true,
            action: DsButton.secondary(
              label: s.retry,
              icon: Symbols.refresh_rounded,
              small: true,
              expand: false,
              onPressed: () => widget.onRefresh(),
            ),
          ),
        );
      }
      return ListView(
        padding: padding,
        children: const [
          DsSkeleton(height: 120, radius: 16),
          SizedBox(height: 20),
          DsSkeleton(height: 64, radius: 16),
          SizedBox(height: 20),
          DsSkeleton(height: 200, radius: 16),
        ],
      );
    }

    final bar = _bar(context, wide: wide);
    final parts = wide ? _wideParts(context) : _phoneParts(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: widget.onRefresh,
            color: context.ds.primary,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: bar == null ? padding + EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom) : padding,
              children: [
                for (final (i, part) in parts.indexed) ...[if (i > 0) SizedBox(height: wide ? 22 : 20), part],
              ],
            ),
          ),
        ),
        ?bar,
      ],
    );
  }

  Widget? _bar(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    final Widget button;
    if (_voting) {
      button = DsButton(
        label: item.myChoice == null ? s.voSubmit : s.voChange,
        loading: _sending,
        onPressed: _changed && !_sending ? _submit : null,
      );
    } else if (_canVote) {
      button = DsButton.secondary(label: s.cnChange, onPressed: _edit);
    } else if (!_open && widget.onAll != null) {
      button = DsButton.secondary(label: s.cnAll, onPressed: widget.onAll);
    } else {
      return null;
    }
    if (!wide) return DsBottomBar(child: button);
    return DsBottomBar(
      padding: EdgeInsets.fromLTRB(32, 14, 32, 20 + MediaQuery.paddingOf(context).bottom),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (_editing) ...[
            SizedBox(
              width: 140,
              child: DsButton.secondary(label: s.rdCancel, onPressed: _cancelEdit),
            ),
            const SizedBox(width: 12),
          ],
          SizedBox(width: 240, child: button),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- parts --

  List<Widget> _phoneParts(BuildContext context) {
    final s = S.of(context);
    final closed = item.status == CirculationStatus.closed;
    final lines = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_when(context) case final text when text.isNotEmpty) ...[
          DsInfoLine.small(icon: Symbols.timer_rounded, text: text),
          const SizedBox(height: 6),
        ],
        DsInfoLine.small(icon: Symbols.how_to_vote_rounded, text: _turnout(s)),
      ],
    );
    final closedAt = _closedText(context);
    return [
      _head(context, wide: false, pill: true),
      if (item.hasAttachment) _file(context, wide: false),
      if (!_canVote) ?_note(context),
      if (_canVote && !_voting) _myVoteNote(context),
      if (_open) lines,
      if (_voting) ..._form(context, wide: false),
      if (closed) ...[
        DsCard(padding: const EdgeInsets.all(20), child: _bars(context)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DsInfoLine.small(
              icon: Symbols.event_available_rounded,
              text: joinParts([closedAt, _turnout(s)]),
            ),
            ..._resultLines(context),
          ],
        ),
      ],
      ?_voters(context),
    ];
  }

  List<Widget> _wideParts(BuildContext context) {
    final closed = item.status == CirculationStatus.closed;
    Widget narrow(Widget child) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 620), child: child),
    );
    final end = circulationEnd(S.of(context), item);
    final voters = _voters(context);
    final note = _canVote ? null : _note(context);
    return [
      _head(context, wide: true, pill: !closed),
      if (item.status != CirculationStatus.draft || item.hasAttachment)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: item.hasAttachment ? _file(context, wide: true) : _turnoutCard(context)),
              const SizedBox(width: 12),
              Expanded(
                child: item.hasAttachment && item.status != CirculationStatus.draft
                    ? _turnoutCard(context)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      if (note != null) narrow(note),
      if (_canVote && !_voting) narrow(_myVoteNote(context)),
      if (_voting) ..._form(context, wide: true),
      if (closed)
        narrow(
          DsCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: DsPill(label: end!.$2, icon: end.$1, muted: !end.$3),
                ),
                const SizedBox(height: 16),
                _bars(context),
                const SizedBox(height: 8),
                ..._resultLines(context),
              ],
            ),
          ),
        ),
      if (voters != null) narrow(voters),
    ];
  }

  Widget _head(BuildContext context, {required bool wide, required bool pill}) {
    final c = context.ds;
    final end = pill ? circulationEnd(S.of(context), item) : null;
    final label = joinParts([widget.committeeName, if (item.numberLabel.isNotEmpty) '#${item.numberLabel}']);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (end != null) ...[
          DsPill(label: end.$2, icon: end.$1, muted: !end.$3),
          const SizedBox(height: 8),
        ],
        if (label.isNotEmpty) ...[DsLabel(label), const SizedBox(height: 8)],
        Semantics(
          header: true,
          child: Text(
            item.title,
            style: (wide ? DsText.tabletTitle : DsText.screenTitle.copyWith(fontSize: 21, height: 1.3)).copyWith(
              color: c.ink,
            ),
          ),
        ),
        if (item.statement.isNotEmpty) ...[
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: wide ? 620 : double.infinity),
            child: Text(
              item.statement,
              style: DsText.body.copyWith(
                color: c.ink2,
                fontSize: wide ? 16 : null,
                height: wide ? 1.55 : null,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _file(BuildContext context, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final name = item.mediaName;
    final ext = name.contains('.') ? name.split('.').last.toUpperCase() : '';
    return DsCard(
      child: DsListRow(
        small: true,
        icon: Symbols.description_rounded,
        title: name.isEmpty ? s.attachment : name,
        subtitle: ext.isNotEmpty && ext.length <= 4 ? ext : s.crOpenFile,
        trailing: widget.state.openingFile
            ? SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2, color: c.primary))
            : DsIcon(wide ? Symbols.download_rounded : Symbols.chevron_right_rounded, color: c.faint),
        onTap: widget.state.openingFile ? null : widget.onOpenFile,
      ),
    );
  }

  Widget _turnoutCard(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final when = _open ? _when(context, short: true) : _closedText(context, short: true);
    return DsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            children: [
              Text(
                _turnout(s),
                style: DsText.sub.copyWith(color: c.ink, fontWeight: FontWeight.w700),
              ),
              if (when.isNotEmpty) Text(when, style: DsText.sub.copyWith(color: c.muted)),
            ],
          ),
          const SizedBox(height: 8),
          DsProgressTrack(value: item.voters <= 0 ? 0 : (item.voters - item.pending) / item.voters),
        ],
      ),
    );
  }

  /// Why there is nothing to vote on; null when the result says it all.
  Widget? _note(BuildContext context) {
    final s = S.of(context);
    return switch (item.status) {
      CirculationStatus.open when circulationPassed(item) => DsNote(
        icon: Symbols.timer_off_rounded,
        text: s.circulationVotingClosed,
      ),
      CirculationStatus.open when item.myChoice != null => DsNote(
        icon: Symbols.check_circle_rounded,
        tone: DsTone.primary,
        text: s.voYouVoted(item.myChoice!.label),
      ),
      CirculationStatus.open => DsNote(icon: Symbols.visibility_rounded, text: s.cnNoVoter),
      CirculationStatus.draft => DsNote(icon: Symbols.hourglass_top_rounded, text: s.cnDraft),
      CirculationStatus.withdrawn => DsNote(icon: Symbols.undo_rounded, text: s.cnWithdrawn),
      CirculationStatus.closed => null,
    };
  }

  Widget _myVoteNote(BuildContext context) => Semantics(
    liveRegion: true,
    child: DsNote(
      icon: Symbols.check_circle_rounded,
      tone: DsTone.primary,
      text: S.of(context).cnYouVoted(item.myChoice!.label),
    ),
  );

  List<Widget> _form(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    final options = [
      for (final choice in CirculationChoice.values)
        DsOption(
          label: choice.label,
          selected: _pick == choice,
          onTap: _sending
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  setState(() => _pick = choice);
                },
        ),
    ];
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DsLabel(s.yourVote),
          const SizedBox(height: 10),
          if (wide)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, o) in options.indexed) ...[if (i > 0) const SizedBox(width: 12), Expanded(child: o)],
                ],
              ),
            )
          else
            for (final (i, o) in options.indexed) ...[if (i > 0) const SizedBox(height: 10), o],
        ],
      ),
      if (wide || _pick != null)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: DsTextArea(
              label: s.cnComment,
              hint: s.circulationReasonHint,
              controller: _reason,
              minLines: 2,
              maxLength: 500,
            ),
          ),
        ),
    ];
  }

  Widget _bars(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (i, (choice, n)) in [
        (CirculationChoice.approve, item.approved),
        (CirculationChoice.reject, item.rejected),
        (CirculationChoice.abstain, item.abstained),
      ].indexed) ...[
        if (i > 0) const SizedBox(height: 18),
        DsResultBar(
          label: choice.label,
          count: '$n',
          fraction: item.voters <= 0 ? 0 : n / item.voters,
          color: _choiceColor(context.ds, choice),
        ),
      ],
    ],
  );

  /// My vote, the weight when votes don't count the same, and the rule.
  List<Widget> _resultLines(BuildContext context) {
    final s = S.of(context);
    final weight = item.totalWeight <= 0 ? 0.0 : item.approveWeight / item.totalWeight;
    final heads = item.voters <= 0 ? 0.0 : item.approved / item.voters;
    return [
      for (final (icon, text) in [
        if (item.myChoice case final mine?) (Symbols.person_rounded, s.voYouVoted(mine.label)),
        if (item.totalWeight > 0 && (weight - heads).abs() > .005)
          (Symbols.balance_rounded, s.cnWeight('${(weight * 100).round()}%')),
        (Symbols.info_rounded, s.approvalNeedsHalf),
      ]) ...[const SizedBox(height: 6), DsInfoLine.small(icon: icon, text: text)],
    ];
  }

  /// Each vote with its comment, then who hasn't voted.
  Widget? _voters(BuildContext context) {
    if (item.votes.isEmpty && item.pendingVoters.isEmpty) return null;
    final s = S.of(context);
    return DsSection(
      title: s.voWho,
      child: DsRowGroup(
        children: [
          for (final v in item.votes)
            _voter(
              context,
              v.partyId,
              v.name,
              v.reason,
              v.choice == null ? null : DsTag(label: v.choice!.label, tone: _choiceTone(v.choice)),
            ),
          for (final v in item.pendingVoters) _voter(context, v.partyId, v.name, '', DsTag(label: s.notVotedYet)),
        ],
      ),
    );
  }

  Widget _voter(BuildContext context, String id, String name, String reason, Widget? tag) {
    final c = context.ds;
    final me = id.isNotEmpty && id == AppProvider.getParty.id;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          DsAvatar(name: name, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  me ? S.of(context).voNameYou(name) : name,
                  style: DsText.rowTitle.copyWith(color: c.ink, fontWeight: FontWeight.w500),
                ),
                if (reason.isNotEmpty) Text(reason, style: DsText.rowDetail.copyWith(color: c.muted)),
              ],
            ),
          ),
          if (tag != null) ...[const SizedBox(width: 12), tag],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- texts --

  String _turnout(S s) => s.votesCount(item.voters - item.pending, item.voters);

  String _date(BuildContext context, DateTime at) {
    final lang = Localizations.localeOf(context).languageCode;
    return S.of(context).cnDateTime(homeDate(at, 'EEE d MMM', lang), homeDate(at, 'HH:mm', 'en'));
  }

  /// "Closes Wed 2 Dec, 15:00 · 18h 20m left"; [short]: "Closes in 18h 20m".
  String _when(BuildContext context, {bool short = false}) {
    final s = S.of(context);
    final at = item.deadline;
    if (at == null) return circulationPassed(item) ? s.deadlinePassed : s.noDeadline;
    if (circulationPassed(item)) return short ? s.deadlinePassed : s.cnPassedOn(_date(context, at));
    final d = at.difference(DateTime.now());
    final left = d.inDays > 0
        ? s.cnDH(d.inDays, d.inHours % 24)
        : d.inHours > 0
        ? s.cnHM(d.inHours, d.inMinutes % 60)
        : s.cnM(math.max(1, d.inMinutes));
    return short ? s.cnClosesIn(left) : joinParts([s.cnCloses(_date(context, at)), s.cnLeft(left)]);
  }

  String _closedText(BuildContext context, {bool short = false}) {
    final at = item.closedAt;
    if (at == null || item.status != CirculationStatus.closed) return '';
    final lang = Localizations.localeOf(context).languageCode;
    return S.of(context).cnClosed(short ? homeDate(at, 'd MMM', lang) : _date(context, at));
  }
}

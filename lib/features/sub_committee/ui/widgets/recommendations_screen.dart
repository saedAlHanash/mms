import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/sub_committee/bloc/recommendations_cubit/recommendations_cubit.dart';
import 'package:mms/features/sub_committee/data/response/sub_committee_response.dart';
import 'package:mms/generated/l10n.dart';

/// What the recommendations screen can do; each answers true once it is saved.
class RecommendationsActions {
  const RecommendationsActions({
    required this.onRaise,
    required this.onRespond,
    required this.onWithdraw,
    required this.onOpenCommittee,
  });

  final Future<bool> Function(String title, String body) onRaise;
  final Future<bool> Function(Recommendation item, {required bool accept, required String note}) onRespond;
  final Future<bool> Function(Recommendation item) onWithdraw;
  final ValueChanged<String> onOpenCommittee;
}

enum _Tab { received, raised }

DsTag _stateTag(S s, Recommendation r) => switch (r.state) {
  RecommendationState.pending => DsTag(label: s.rrWaiting, tone: DsTone.warn),
  RecommendationState.approved => DsTag(label: s.rrAccepted, tone: DsTone.primary),
  RecommendationState.rejected => DsTag(label: s.rrDeclined),
  RecommendationState.withdrawn => DsTag(label: s.rdWithdrawnRec),
};

/// A committee's recommendations (N23, N24): those received from its
/// sub-committees, which the leads answer, and those raised to the parent
/// committee. Tablets show the list beside the opened one.
class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({
    super.key,
    required this.state,
    required this.isLead,
    required this.actions,
    this.onRefresh,
    this.onBack,
  });

  final RecommendationsInitial state;

  /// Raises, answers and withdraws.
  final bool isLead;
  final RecommendationsActions actions;
  final Future<void> Function()? onRefresh;

  /// Leaves the page; pops it by default.
  final VoidCallback? onBack;

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  /// The tab the user picked (null: the one with something in it).
  _Tab? _picked;

  /// The opened recommendation.
  String? _id;

  /// The "raise" form is open.
  bool _raising = false;

  RecommendationsInitial get _state => widget.state;

  CommitteeTree get _tree => _state.tree;

  bool get _blank => _state.result.isEmpty && _tree.committeeId.isEmpty;

  bool get _loading => _blank && (_state.loading || _state.statuses == CubitStatuses.init);

  bool get _failed => _blank && _state.statuses == CubitStatuses.error;

  bool get _canRaise => widget.isLead && _tree.hasParent;

  _Tab get _tab => _picked ?? (_state.received.isEmpty && _state.sent.isNotEmpty ? _Tab.raised : _Tab.received);

  List<Recommendation> get _items => _tab == _Tab.received ? _state.received : _state.sent;

  bool _isReceived(Recommendation r) => r.committeeId != _state.committeeId;

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  void _open(Recommendation r) {
    HapticFeedback.selectionClick();
    setState(() {
      _id = r.id;
      _raising = false;
    });
  }

  void _close() => setState(() {
    _id = null;
    _raising = false;
  });

  // -------------------------------------------------------------- actions --

  Future<void> _raise(String title, String body) async {
    final done = S.of(context).rdRaisedDone;
    if (!await widget.actions.onRaise(title, body) || !mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _raising = false;
      _id = null;
      _picked = _Tab.raised;
    });
    DsToast.show(context, done);
  }

  Future<void> _respond(Recommendation r, bool accept, String note) async {
    final done = S.of(context).rdAnswerSent;
    if (!await widget.actions.onRespond(r, accept: accept, note: note) || !mounted) return;
    HapticFeedback.mediumImpact();
    DsToast.show(context, done);
  }

  Future<void> _withdraw(Recommendation r) async {
    final s = S.of(context);
    final yes = await showDsSheet<bool>(
      context: context,
      title: s.rdWithdrawRecQ,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(r.title, style: DsText.body.copyWith(color: sheet.ds.ink2)),
          const SizedBox(height: 4),
          Text(s.rdWithdrawRecS, style: DsText.sub.copyWith(color: sheet.ds.muted)),
          const SizedBox(height: 24),
          DsButton.danger(label: s.rrWithdraw, onPressed: () => Navigator.pop(sheet, true)),
          const SizedBox(height: 10),
          DsButton.secondary(label: s.rdCancel, onPressed: () => Navigator.pop(sheet, false)),
        ],
      ),
    );
    if (yes != true || !await widget.actions.onWithdraw(r) || !mounted) return;
    DsToast.show(context, s.rdRecWithdrawn);
  }

  // --------------------------------------------------------------- layout --

  Widget _refresh(Widget child) => widget.onRefresh == null
      ? child
      : RefreshIndicator(onRefresh: widget.onRefresh!, color: context.ds.primary, child: child);

  @override
  Widget build(BuildContext context) {
    final wide = DsLayout.isWide(context);
    final opened = _state.result.firstWhereOrNull((e) => e.id == _id);
    final inside = _raising || opened != null;
    return PopScope(
      canPop: wide ? !_raising : !inside,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: wide
          ? _tablet(context, opened)
          : inside
          ? _phoneInside(context, opened)
          : _phoneList(context),
    );
  }

  Widget _phoneList(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(onBack: _leave),
      body: _refresh(
        ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + (_canRaise ? 0 : MediaQuery.paddingOf(context).bottom)),
          children: [
            Semantics(
              header: true,
              child: Text(s.rdRecs, style: DsText.screenTitle.copyWith(color: c.ink)),
            ),
            if (_tree.name.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(_tree.name, style: DsText.sub.copyWith(color: c.muted)),
            ],
            const SizedBox(height: 20),
            _segments(context),
            const SizedBox(height: 20),
            if (_loading)
              const DsSkeleton(height: 260, radius: 16)
            else if (_items.isEmpty)
              DsCard(child: _empty(context))
            else
              DsRowGroup(
                children: [
                  for (final r in _items)
                    InkWell(
                      onTap: () => _open(r),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: _row(context, r, chevron: true),
                      ),
                    ),
                ],
              ),
            ..._related(context, gap: 20),
          ],
        ),
      ),
      bottomNavigationBar: _canRaise ? DsBottomBar(child: _raiseButton(context)) : null,
    );
  }

  /// The opened recommendation or the form, on the surface with a close button.
  Widget _phoneInside(BuildContext context, Recommendation? opened) {
    final c = context.ds;
    final s = S.of(context);
    final answering = opened != null && _answerable(opened);
    return Scaffold(
      backgroundColor: c.surface,
      appBar: DsTopBar(
        title: opened == null || _raising ? s.rrRaise : (answering ? s.rrAnswerHead : s.rrOne),
        background: c.surface,
        leading: DsIconButton(
          icon: Symbols.close_rounded,
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: _close,
        ),
      ),
      body: _inside(context, opened, wide: false),
    );
  }

  Widget _tablet(BuildContext context, Recommendation? opened) {
    final c = context.ds;
    final s = S.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final shown = _items.contains(opened) ? opened : _items.firstOrNull;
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
                              child: Text(s.rdRecs, style: DsText.tabletTitle.copyWith(color: c.ink)),
                            ),
                            if (_tree.name.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(_tree.name, style: DsText.sub.copyWith(color: c.muted)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 12), child: _segments(context)),
                Expanded(
                  child: _refresh(
                    ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                      children: [
                        if (_loading) const DsSkeleton(height: 200, radius: 16),
                        for (final r in _items) _item(context, r, selected: !_raising && r.id == shown?.id),
                        ..._related(context, gap: 16),
                      ],
                    ),
                  ),
                ),
                if (_canRaise)
                  Padding(padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottom), child: _raiseButton(context)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: top),
              child: _raising || shown != null
                  ? _inside(context, shown, wide: true)
                  : _loading
                  ? const Padding(
                      padding: EdgeInsets.all(32),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: DsSkeleton(height: 240, radius: 16),
                      ),
                    )
                  : Center(child: _empty(context)),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------------- list --

  Widget _segments(BuildContext context) {
    final s = S.of(context);
    String label(String name, int n) => n == 0 ? name : '$name · $n';
    return DsSegmented<_Tab>(
      segments: [
        (_Tab.received, label(s.rrReceived, _state.received.length)),
        (_Tab.raised, label(s.rrRaised, _state.sent.length)),
      ],
      value: _tab,
      onChanged: (t) => setState(() {
        _picked = t;
        _id = null;
        _raising = false;
      }),
    );
  }

  Widget _raiseButton(BuildContext context) => DsButton(
    label: S.of(context).rrRaise,
    icon: Symbols.add_rounded,
    onPressed: _raising ? null : () => setState(() => _raising = true),
  );

  Widget _empty(BuildContext context) {
    final s = S.of(context);
    if (_failed) {
      return DsEmptyState(
        icon: Symbols.error_rounded,
        title: s.rrLoadFail,
        message: _state.error,
        neutral: true,
        action: widget.onRefresh == null
            ? null
            : DsButton.secondary(label: s.vtRetry, small: true, expand: false, onPressed: () => widget.onRefresh!()),
      );
    }
    return DsEmptyState(
      icon: Symbols.lightbulb_rounded,
      title: s.rrEmptyT,
      message: s.rrEmptyS,
      neutral: true,
    );
  }

  /// "From the Board · 2 Dec".
  String _meta(BuildContext context, Recommendation r, {String pattern = 'd MMM'}) {
    final s = S.of(context);
    final at = r.raisedAt;
    return joinParts([
      _isReceived(r) ? s.rdFromName(r.committeeName) : s.rdToName(r.parentCommitteeName),
      if (at != null) homeDate(at, pattern, Localizations.localeOf(context).languageCode),
    ]);
  }

  Widget _row(BuildContext context, Recommendation r, {bool chevron = false}) {
    final c = context.ds;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: DsIcon(Symbols.lightbulb_rounded, color: c.muted),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.title, style: DsText.rowTitle.copyWith(color: c.ink)),
              const SizedBox(height: 4),
              Text(_meta(context, r), style: DsText.rowDetail.copyWith(color: c.muted)),
              const SizedBox(height: 4),
              _stateTag(S.of(context), r),
            ],
          ),
        ),
        if (chevron) ...[
          const SizedBox(width: 14),
          DsIcon(Symbols.chevron_right_rounded, color: c.faint),
        ],
      ],
    );
  }

  Widget _item(BuildContext context, Recommendation r, {required bool selected}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? context.ds.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _open(r),
            child: Padding(padding: const EdgeInsets.all(12), child: _row(context, r)),
          ),
        ),
      ),
    );
  }

  /// The parent committee and the sub-committees, each opening its page.
  List<Widget> _related(BuildContext context, {required double gap}) {
    final s = S.of(context);
    final parent = _tree.parent;
    final nodes = [
      if (parent != null) (parent, Symbols.account_balance_rounded, s.rdParentL),
      for (final child in _tree.children) (child, Symbols.groups_rounded, s.rrSub),
    ];
    if (nodes.isEmpty) return const [];
    return [
      SizedBox(height: gap),
      DsSection(
        title: s.rrRelated,
        gap: 10,
        child: DsRowGroup(
          children: [
            for (final (node, icon, role) in nodes)
              DsListRow(
                small: true,
                icon: icon,
                title: node.name,
                subtitle: role,
                onTap: () => widget.actions.onOpenCommittee(node.id),
              ),
          ],
        ),
      ),
    ];
  }

  // --------------------------------------------------------------- inside --

  bool _answerable(Recommendation r) => widget.isLead && r.isPending && _isReceived(r);

  Widget _inside(BuildContext context, Recommendation? r, {required bool wide}) {
    if (_raising || r == null) {
      return _RaiseForm(
        parent: _tree.parent?.name ?? '',
        sending: _state.sending,
        wide: wide,
        onSend: _raise,
        onClose: wide ? _close : null,
      );
    }
    final busy = _state.busyId == r.id;
    final head = _head(context, r, wide: wide);
    if (_answerable(r)) {
      return _AnswerForm(
        key: ValueKey(r.id),
        to: r.committeeName,
        head: head,
        sending: busy,
        wide: wide,
        onSend: (accept, note) => _respond(r, accept, note),
      );
    }
    final s = S.of(context);
    final mine = widget.isLead && r.isPending && !_isReceived(r);
    return _Pane(
      wide: wide,
      bar: mine
          ? DsButton.secondary(
              label: s.rrWithdraw,
              icon: Symbols.undo_rounded,
              loading: busy,
              onPressed: busy ? null : () => _withdraw(r),
            )
          : null,
      children: [
        head,
        if (_answer(context, r) case final w?) ...[const SizedBox(height: 20), w],
      ],
    );
  }

  Widget _head(BuildContext context, Recommendation r, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsLabel(_meta(context, r, pattern: 'd MMM y')),
        const SizedBox(height: 6),
        Semantics(
          header: true,
          child: Text(
            r.title,
            style: (wide ? DsText.tabletTitle : DsText.screenTitle.copyWith(fontSize: 21, height: 1.3)).copyWith(
              color: c.ink,
            ),
          ),
        ),
        if (r.raisedByName.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(s.rdRaisedBy(r.raisedByName), style: DsText.rowDetail.copyWith(color: c.muted)),
        ],
        if (r.body.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(r.body, style: DsText.body.copyWith(height: 1.55, color: c.ink2)),
        ],
      ],
    );
  }

  /// The answer with its note, or that one is still awaited.
  Widget? _answer(BuildContext context, Recommendation r) {
    final c = context.ds;
    final s = S.of(context);
    if (r.isPending) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: _isReceived(r)
            ? _stateTag(s, r)
            : DsInfoLine.small(icon: Symbols.hourglass_top_rounded, text: s.rdWaitParent),
      );
    }
    final lang = Localizations.localeOf(context).languageCode;
    final by = joinParts([
      if (r.respondedByName.isNotEmpty) s.rdAnsweredBy(r.respondedByName),
      if (r.respondedAt case final at?) homeDate(at, 'd MMM y', lang),
    ]);
    return DsCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: DsLabel(s.rrAnswer)),
              const SizedBox(width: 8),
              _stateTag(s, r),
            ],
          ),
          if (r.responseNote.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(r.responseNote, style: DsText.body.copyWith(color: c.ink)),
          ],
          if (by.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(by, style: DsText.rowDetail.copyWith(color: c.muted)),
          ],
        ],
      ),
    );
  }
}

/// A scrolling body with its button under it: full width on phones, at the
/// end of a line-topped bar on tablets.
class _Pane extends StatelessWidget {
  const _Pane({required this.children, required this.bar, required this.wide});

  final List<Widget> children;
  final Widget? bar;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: wide ? const EdgeInsets.fromLTRB(32, 28, 32, 28) : const EdgeInsets.fromLTRB(20, 12, 20, 20),
            children: [
              if (wide)
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
                  ),
                )
              else
                ...children,
            ],
          ),
        ),
        if (bar != null)
          wide
              ? Container(
                  padding: EdgeInsets.fromLTRB(32, 14, 32, 20 + bottom),
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border(top: BorderSide(color: c.line)),
                  ),
                  alignment: AlignmentDirectional.centerEnd,
                  child: SizedBox(width: 280, child: bar),
                )
              : Padding(padding: EdgeInsets.fromLTRB(20, 12, 20, 28 + bottom), child: bar),
      ],
    );
  }
}

/// The committee's answer: accept or decline, with an optional note.
class _AnswerForm extends StatefulWidget {
  const _AnswerForm({
    super.key,
    required this.to,
    required this.head,
    required this.sending,
    required this.wide,
    required this.onSend,
  });

  final String to;
  final Widget head;
  final bool sending;
  final bool wide;
  final void Function(bool accept, String note) onSend;

  @override
  State<_AnswerForm> createState() => _AnswerFormState();
}

class _AnswerFormState extends State<_AnswerForm> {
  bool? _accept;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _send() {
    FocusScope.of(context).unfocus();
    widget.onSend(_accept!, _note.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    Widget option(bool value, String label) => DsOption(
      label: label,
      selected: _accept == value,
      onTap: widget.sending
          ? null
          : () {
              HapticFeedback.selectionClick();
              setState(() => _accept = value);
            },
    );
    return _Pane(
      wide: widget.wide,
      bar: DsButton(
        label: s.rrSendAnswer,
        loading: widget.sending,
        onPressed: _accept == null || widget.sending ? null : _send,
      ),
      children: [
        widget.head,
        const SizedBox(height: 20),
        DsLabel(s.rrAnswer),
        const SizedBox(height: 8),
        option(true, s.rrAccept),
        const SizedBox(height: 10),
        option(false, s.rrDecline),
        const SizedBox(height: 20),
        DsTextArea(label: s.rrNote(widget.to), hint: s.rrNoteHint, controller: _note, maxLength: 1000),
      ],
    );
  }
}

/// A new recommendation: its title (required) and text, sent to the parent.
class _RaiseForm extends StatefulWidget {
  const _RaiseForm({
    required this.parent,
    required this.sending,
    required this.wide,
    required this.onSend,
    this.onClose,
  });

  final String parent;
  final bool sending;
  final bool wide;
  final void Function(String title, String body) onSend;

  /// Tablets: closes the form (phones have the top bar).
  final VoidCallback? onClose;

  @override
  State<_RaiseForm> createState() => _RaiseFormState();
}

class _RaiseFormState extends State<_RaiseForm> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  void _send() {
    FocusScope.of(context).unfocus();
    widget.onSend(_title.text.trim(), _body.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return _Pane(
      wide: widget.wide,
      bar: DsButton(
        label: s.rrSend,
        loading: widget.sending,
        onPressed: _title.text.trim().isEmpty || widget.sending ? null : _send,
      ),
      children: [
        if (widget.onClose != null) ...[
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(s.rrRaise, style: DsText.tabletTitle.copyWith(color: context.ds.ink)),
                ),
              ),
              DsIconButton(
                icon: Symbols.close_rounded,
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: widget.onClose,
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
        DsTextField(
          label: s.rdTitleL,
          controller: _title,
          textInputAction: TextInputAction.next,
          inputFormatters: [LengthLimitingTextInputFormatter(300)],
          onChanged: (_) => setState(() {}),
        ),
        if (widget.parent.isNotEmpty) ...[
          const SizedBox(height: 20),
          DsSelectBox(label: s.rrTo, value: widget.parent, icon: Symbols.account_balance_rounded),
        ],
        const SizedBox(height: 20),
        DsTextArea(label: s.rrText, controller: _body, minLines: 5, maxLines: 12, maxLength: 4000),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/data/response/minute_approval_response.dart';
import 'package:mms/generated/l10n.dart';

/// What the records screen can do; each answers true once it is saved.
class RecordsActions {
  const RecordsActions({
    required this.onApprove,
    required this.onReject,
    required this.onReserve,
    required this.onWithdraw,
    required this.onOpenFile,
  });

  final Future<bool> Function() onApprove;
  final Future<bool> Function(String reason) onReject;
  final Future<bool> Function(Decision decision, String reason) onReserve;
  final Future<bool> Function(Decision decision) onWithdraw;
  final ValueChanged<String> onOpenFile;
}

enum _Tab { minutes, decisions }

/// The meeting's minutes and decisions (N9 on phones, TN8 on tablets): the
/// file, how many approved and by when, the user's answer, and everyone's for
/// the chair and the secretary; then the decisions with their reservations.
class RecordsScreen extends StatefulWidget {
  const RecordsScreen({
    super.key,
    required this.meeting,
    required this.minutes,
    required this.actions,
    required this.onBack,
    this.onRefresh,
    this.busyDecisionId = '',
  });

  final Meeting meeting;
  final MinutesInitial minutes;
  final RecordsActions actions;
  final VoidCallback onBack;
  final Future<void> Function()? onRefresh;

  /// The decision being reserved on or withdrawn from, or ''.
  final String busyDecisionId;

  static bool hasMinutes(Meeting m) => m.minutes.effectiveId.isNotEmpty;

  static bool showsFor(Meeting m) => hasMinutes(m) || m.decisions.isNotEmpty;

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  late _Tab _tab = RecordsScreen.hasMinutes(m) || m.decisions.isEmpty ? _Tab.minutes : _Tab.decisions;

  /// "Change my answer" was tapped: Approve and Reject are back.
  bool _changing = false;

  Meeting get m => widget.meeting;

  MinutesInitial get _state => widget.minutes;

  MinuteApprovalPath? get _path => _state.result;

  bool? get _mine => _state.myAnswer?.isApproved;

  bool get _isFinal => m.minutes.isPublished || (_path?.isFinal ?? false);

  bool get _isLead => m.callerMembershipType?.isLead ?? false;

  String get _file => m.minutes.media?.savedPath ?? '';

  /// The secretary doesn't answer.
  bool get _canAnswer => (_path?.open ?? false) && !_isFinal && m.callerMembershipType != MembershipType.secretary;

  /// With "the chair approves last", the chair waits for everyone else
  /// (rejecting is always allowed).
  bool get _chairWaits =>
      _canAnswer &&
      (m.callerMembershipType?.isChair ?? false) &&
      (_path?.chairApprovesLast ?? false) &&
      !(_path?.chairsTurn ?? false);

  /// Unpublished decisions are for the chair and the secretary.
  List<Decision> get _decisions => [
    for (final d in m.decisions)
      if (_isLead || d.isPublished) d,
  ];

  // -------------------------------------------------------------- actions --

  Future<void> _approve() async {
    final done = S.of(context).rdMinApproved;
    if (!await widget.actions.onApprove() || !mounted) return;
    HapticFeedback.mediumImpact();
    setState(() => _changing = false);
    DsToast.show(context, done);
  }

  Future<void> _reject() async {
    final s = S.of(context);
    final reason = await showDsSheet<String>(
      context: context,
      title: s.rcRejectT,
      builder: (_) => _ReasonForm(
        text: s.rcRejectS,
        label: s.rcRejectL,
        hint: s.rcRejectH,
        go: s.rcRejectGo,
        danger: true,
      ),
    );
    if (reason == null || !await widget.actions.onReject(reason) || !mounted) return;
    setState(() => _changing = false);
    DsToast.show(context, s.rdMinRejected);
  }

  Future<void> _reserve(Decision d) async {
    final s = S.of(context);
    final reason = await showDsSheet<String>(
      context: context,
      title: s.rcReserve,
      builder: (_) => _ReasonForm(
        quote: d.statement,
        text: s.rdLeadsSee,
        label: s.rdReserveWhy,
        hint: s.rcReserveH,
        go: s.rcReserveGo,
      ),
    );
    if (reason == null || !await widget.actions.onReserve(d, reason) || !mounted) return;
    HapticFeedback.mediumImpact();
    DsToast.show(context, s.rdReserved);
  }

  Future<void> _withdraw(Decision d) async {
    final s = S.of(context);
    final yes = await showDsSheet<bool>(
      context: context,
      title: s.rdWithdrawQ,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(d.statement, style: DsText.body.copyWith(color: sheet.ds.ink2)),
          const SizedBox(height: 24),
          DsButton.danger(label: s.rcWithdraw, onPressed: () => Navigator.pop(sheet, true)),
          const SizedBox(height: 10),
          DsButton.secondary(label: s.rdCancel, onPressed: () => Navigator.pop(sheet, false)),
        ],
      ),
    );
    if (yes != true || !await widget.actions.onWithdraw(d) || !mounted) return;
    DsToast.show(context, s.rdWithdrawn);
  }

  // --------------------------------------------------------------- layout --

  @override
  Widget build(BuildContext context) => DsLayout.isWide(context) ? _tablet(context) : _phone(context);

  Widget _refresh(Widget child) => widget.onRefresh == null
      ? child
      : RefreshIndicator(onRefresh: widget.onRefresh!, color: context.ds.primary, child: child);

  Widget _phone(BuildContext context) {
    final bar = _tab == _Tab.minutes ? _bar(context) : null;
    return Scaffold(
      backgroundColor: context.ds.bg,
      appBar: DsTopBar(onBack: widget.onBack),
      body: _refresh(
        ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + (bar == null ? MediaQuery.paddingOf(context).bottom : 0)),
          children: [
            _head(context, wide: false),
            const SizedBox(height: 20),
            _segments(context),
            const SizedBox(height: 20),
            if (_tab == _Tab.decisions)
              _decisionList(context)
            else ...[
              _minutesCard(context, progress: true),
              if (_isLead && _state.approvals.isNotEmpty) ...[
                const SizedBox(height: 20),
                DsSection(
                  title: S.of(context).rdAnswers,
                  gap: 10,
                  child: DsRowGroup(children: [for (final a in _state.approvals) _answerRow(context, a)]),
                ),
              ],
            ],
          ],
        ),
      ),
      bottomNavigationBar: bar == null ? null : DsBottomBar(child: bar),
    );
  }

  Widget _tablet(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final aside = _aside(context);
    return Scaffold(
      backgroundColor: context.ds.bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12, top + 16, 28, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DsBackButton(onPressed: widget.onBack),
                const SizedBox(width: 4),
                Expanded(
                  child: Padding(padding: const EdgeInsets.only(top: 5), child: _head(context, wide: true)),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _refresh(
                    ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(28, 20, 28, 24),
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 360),
                            child: _segments(context),
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (_tab == _Tab.decisions) _decisionList(context) else _minutesCard(context, progress: false),
                      ],
                    ),
                  ),
                ),
                if (aside != null) SizedBox(width: 304, child: aside),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _head(BuildContext context, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final date = m.fromDate?.toLocal();
    final sub = joinParts([
      m.committeeName,
      if (date != null) s.rcHeld(homeDate(date, 'd MMM y', Localizations.localeOf(context).languageCode)),
    ]);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            m.title,
            style: (wide ? DsText.tabletTitle : DsText.screenTitle.copyWith(fontSize: 22)).copyWith(color: c.ink),
          ),
        ),
        if (sub.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(sub, style: DsText.sub.copyWith(color: c.muted)),
        ],
      ],
    );
  }

  Widget _segments(BuildContext context) {
    final s = S.of(context);
    final n = _decisions.length;
    return DsSegmented<_Tab>(
      segments: [(_Tab.minutes, s.rdMinutes), (_Tab.decisions, n == 0 ? s.rcDecisions : '${s.rcDecisions} · $n')],
      value: _tab,
      onChanged: (t) => setState(() => _tab = t),
    );
  }

  // -------------------------------------------------------------- minutes --

  /// The file, then the progress (phones) and the user's own answer.
  Widget _minutesCard(BuildContext context, {required bool progress}) {
    final c = context.ds;
    final s = S.of(context);
    if (!RecordsScreen.hasMinutes(m)) {
      return DsCard(
        child: DsEmptyState(
          icon: Symbols.description_rounded,
          title: s.rcNoMinutes,
          message: s.rcNoMinutesSub,
          neutral: true,
        ),
      );
    }
    final ext = _file.split('?').first.split('.').last.toUpperCase();
    final type = ext.isNotEmpty && ext.length <= 4 ? ext : 'PDF';
    final below = <Widget>[
      if (progress) ...[
        if (_path == null && _state.statuses == CubitStatuses.loading)
          const DsSkeleton(height: 40, radius: 12)
        else if (_path != null)
          _progress(context),
      ],
      ..._notes(context),
    ];
    return DsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: _file.isEmpty ? null : () => widget.actions.onOpenFile(_file),
            borderRadius: BorderRadius.circular(DsRadius.card),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsIcon(Symbols.description_rounded, color: c.muted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.minutes.name.isNotEmpty ? m.minutes.name : s.rdMinutes,
                          style: DsText.rowTitle.copyWith(fontSize: 16, color: c.ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _file.isEmpty ? s.rcNoFile : s.rcTapToRead(type),
                          style: DsText.rowDetail.copyWith(color: c.muted),
                        ),
                      ],
                    ),
                  ),
                  if (_file.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    DsIcon(Symbols.chevron_right_rounded, color: c.faint),
                  ],
                ],
              ),
            ),
          ),
          if (below.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Divider(height: 1, thickness: 1, color: c.line),
                  for (final w in below) ...[const SizedBox(height: 16), w],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _progress(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final p = _path!;
    final when = _deadline(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 12,
          children: [
            Text(
              s.rcApprovedOf(p.approved, p.approvers),
              style: DsText.section.copyWith(color: c.ink),
            ),
            if (when.isNotEmpty) Text(when, style: DsText.sub.copyWith(color: c.muted)),
          ],
        ),
        const SizedBox(height: 8),
        ExcludeSemantics(child: DsProgressTrack(value: p.approvers == 0 ? 0 : p.approved / p.approvers)),
        if (_split(context) case final t when t.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(t, style: DsText.rowDetail.copyWith(color: c.muted)),
        ],
      ],
    );
  }

  /// "Answer by 3 Dec" while answers are taken.
  String _deadline(BuildContext context) {
    final at = _path?.approvalDeadline;
    if (at == null || !(_path?.open ?? false) || _isFinal) return '';
    return S.of(context).rdAnswerBy(homeDate(at, 'd MMM, HH:mm', Localizations.localeOf(context).languageCode));
  }

  /// "1 rejected · 2 pending".
  String _split(BuildContext context) {
    final s = S.of(context);
    final p = _path!;
    return joinParts([
      if (p.rejected > 0) s.rdRejectedN(p.rejected),
      if (p.pending > 0 && !_isFinal) s.rdPendingN(p.pending),
    ]);
  }

  /// The user's answer, the confirmation and what holds the approval.
  List<Widget> _notes(BuildContext context) {
    final s = S.of(context);
    Widget start(Widget w) => Align(alignment: AlignmentDirectional.centerStart, child: w);
    if (_isFinal) return [start(DsPill(label: s.rcConfirmed, icon: Symbols.verified_rounded))];
    if (_path == null) {
      return [
        if (_state.statuses == CubitStatuses.error) ...[
          DsNote(icon: Symbols.error_rounded, text: s.rcLoadFail),
          if (widget.onRefresh != null)
            start(
              DsButton.secondary(label: s.vtRetry, small: true, expand: false, onPressed: () => widget.onRefresh!()),
            ),
        ],
      ];
    }
    final reason = _state.myAnswer?.reason ?? '';
    return [
      if (_mine == true) start(DsPill(label: s.rcYouApproved, icon: Symbols.check_rounded)),
      if (_mine == false) ...[
        start(DsPill(label: s.rcYouRejected, icon: Symbols.close_rounded, muted: true)),
        if (reason.isNotEmpty) Text(reason, style: DsText.sub.copyWith(color: context.ds.ink2)),
      ],
      if (_path!.closed)
        DsNote(icon: Symbols.event_busy_rounded, text: s.rdClosed)
      else if (_chairWaits)
        DsNote(icon: Symbols.hourglass_top_rounded, text: s.rdChairWaits)
      else if (_path!.chairApprovesLast && !(m.callerMembershipType?.isChair ?? false))
        DsInfoLine.small(icon: Symbols.star_rounded, text: s.rdChairLast),
    ];
  }

  /// Approve and Reject, "Change my answer", or the confirmed file.
  Widget? _bar(BuildContext context, {bool column = false}) {
    final s = S.of(context);
    if (_isFinal) {
      if (_file.isEmpty) return null;
      return DsButton.secondary(
        label: s.mgDownloadMinutes,
        icon: Symbols.download_rounded,
        onPressed: () => widget.actions.onOpenFile(_file),
      );
    }
    if (!_canAnswer) return null;
    if (_mine != null && !_changing) {
      return DsButton.secondary(label: s.rcChange, onPressed: () => setState(() => _changing = true));
    }
    final sending = _state.sending;
    final approve = DsButton(
      label: s.rcApprove,
      icon: Symbols.check_rounded,
      loading: sending,
      onPressed: sending || _chairWaits || _mine == true ? null : _approve,
    );
    final onReject = sending || _mine == false ? null : _reject;
    if (column) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          approve,
          const SizedBox(height: 8),
          DsButton.plain(label: s.rdReject, onPressed: onReject),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: DsButton.secondary(label: s.rdReject, onPressed: onReject),
        ),
        const SizedBox(width: 10),
        Expanded(child: approve),
      ],
    );
  }

  Widget _answerRow(BuildContext context, MinuteApproval a) {
    final s = S.of(context);
    return DsListRow(
      small: true,
      leading: DsAvatar(name: a.name, size: 36),
      title: a.name,
      subtitle: a.reason,
      trailing: switch (a.isApproved) {
        true => DsTag(label: s.rcTagApproved, tone: DsTone.primary),
        false => DsTag(label: s.rcTagRejected, tone: DsTone.warn),
        null => DsTag(label: s.rcTagWaiting),
      },
    );
  }

  /// Tablets: the approvals, everyone's answers and the user's buttons.
  Widget? _aside(BuildContext context) {
    if (!RecordsScreen.hasMinutes(m)) return null;
    final c = context.ds;
    final s = S.of(context);
    final p = _path;
    final bar = _bar(context, column: true);
    final when = p == null ? '' : _deadline(context);
    final split = p == null ? '' : _split(context);
    final loading = p == null && _state.statuses == CubitStatuses.loading;
    if (p == null && bar == null && !loading) return null;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0, 20, 24, 20 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                if (loading) const DsSkeleton(height: 120, radius: 16),
                if (p != null)
                  DsCard(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DsLabel(s.rcApprovals),
                        const SizedBox(height: 10),
                        Text(
                          s.rcOfN(p.approved, p.approvers),
                          style: DsText.screenTitle.copyWith(fontSize: 22, color: c.ink),
                        ),
                        const SizedBox(height: 10),
                        ExcludeSemantics(
                          child: DsProgressTrack(value: p.approvers == 0 ? 0 : p.approved / p.approvers),
                        ),
                        for (final t in [split, when])
                          if (t.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(t, style: DsText.rowDetail.copyWith(color: c.muted)),
                          ],
                      ],
                    ),
                  ),
                if (_isLead && _state.approvals.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  DsRowGroup(children: [for (final a in _state.approvals) _asideAnswer(context, a)]),
                ],
              ],
            ),
          ),
          if (bar != null) ...[const SizedBox(height: 16), bar],
        ],
      ),
    );
  }

  Widget _asideAnswer(BuildContext context, MinuteApproval a) {
    final c = context.ds;
    final s = S.of(context);
    final (IconData icon, Color color, String label) = switch (a.isApproved) {
      true => (Symbols.check_circle_rounded, c.primary, s.rcTagApproved),
      false => (Symbols.error_rounded, c.live, s.rcTagRejected),
      null => (Symbols.schedule_rounded, c.faint, s.rcTagWaiting),
    };
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            DsAvatar(name: a.name, size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.name,
                    style: DsText.rowDetail.copyWith(fontWeight: FontWeight.w500, color: c.ink),
                  ),
                  if (a.reason.isNotEmpty) Text(a.reason, style: DsText.small.copyWith(color: c.muted)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            DsIcon.small(icon, color: color, semanticLabel: label),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------ decisions --

  Widget _decisionList(BuildContext context) {
    final s = S.of(context);
    final list = _decisions;
    if (list.isEmpty) {
      return DsCard(
        child: DsEmptyState(
          icon: Symbols.gavel_rounded,
          title: s.rdNoDecisions,
          message: s.rdNoDecisionsSub,
          neutral: true,
        ),
      );
    }
    return DsRowGroup(children: [for (final d in list) _decision(context, d)]);
  }

  Widget _decision(BuildContext context, Decision d) {
    final c = context.ds;
    final s = S.of(context);
    final at = m.agendaItems.indexWhere((e) => e.id == d.agendaItemId);
    final label = joinParts([
      if (d.agendaItemId.isNotEmpty && at >= 0) s.mgItemN('${at + 1}'),
      if (d.numberLabel.isNotEmpty) '#${d.numberLabel}',
    ]);
    final mine = _isLead ? null : d.myReservation;
    final canReserve =
        !_isLead && d.isPublished && m.status != MeetingStatus.archived && m.status != MeetingStatus.canceled;
    final busy = widget.busyDecisionId == d.id;
    final free = widget.busyDecisionId.isEmpty;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty || !d.isPublished || d.reservations.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (label.isNotEmpty) DsLabel(label),
                if (!d.isPublished) DsTag(label: s.rdUnpublished),
                if (d.reservations.isNotEmpty) DsTag(label: s.rcResN(d.reservations.length)),
              ],
            ),
            const SizedBox(height: 6),
          ],
          Text(d.statement, style: DsText.body.copyWith(color: c.ink)),
          if (mine != null) ...[
            const SizedBox(height: 10),
            DsNote(
              icon: Symbols.feedback_rounded,
              text: mine.reason.isEmpty ? s.rdYourRes : '${s.rdYourRes}: ${mine.reason}',
            ),
          ],
          if (_isLead)
            for (final r in d.reservations) ...[
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsAvatar(name: r.name, size: 30),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.name,
                          style: DsText.rowDetail.copyWith(fontWeight: FontWeight.w500, color: c.ink),
                        ),
                        if (r.reason.isNotEmpty) Text(r.reason, style: DsText.rowDetail.copyWith(color: c.muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          if (canReserve)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: DsLink(
                    label: mine == null ? s.rcReserve : s.rcWithdraw,
                    onTap: !free ? null : () => mine == null ? _reserve(d) : _withdraw(d),
                  ),
                ),
                if (busy) ...[
                  const SizedBox(width: 10),
                  SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: c.primary),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

/// A sheet's required reason (rejecting the minutes, reserving on a
/// decision). Pops the text.
class _ReasonForm extends StatefulWidget {
  const _ReasonForm({
    required this.text,
    required this.label,
    required this.hint,
    required this.go,
    this.quote = '',
    this.danger = false,
  });

  final String quote;
  final String text;
  final String label;
  final String hint;
  final String go;
  final bool danger;

  @override
  State<_ReasonForm> createState() => _ReasonFormState();
}

class _ReasonFormState extends State<_ReasonForm> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final text = _reason.text.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.quote.isNotEmpty) ...[
          Text(widget.quote, style: DsText.body.copyWith(color: c.ink2)),
          const SizedBox(height: 8),
        ],
        Text(widget.text, style: DsText.sub.copyWith(color: c.muted)),
        const SizedBox(height: 16),
        DsTextArea(
          label: widget.label,
          hint: widget.hint,
          controller: _reason,
          maxLength: 500,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        DsButton(
          label: widget.go,
          kind: widget.danger ? DsButtonKind.danger : DsButtonKind.primary,
          onPressed: text.isEmpty ? null : () => Navigator.pop(context, text),
        ),
      ],
    );
  }
}

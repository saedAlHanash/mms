import 'package:flutter/material.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/agendas/data/response/agendas_response.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_detail.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_view.dart';
import 'package:mms/generated/l10n.dart';

/// The parts of a meeting that open in place of its sections: an agenda
/// item, the lead's tools, agenda proposals, the discussions and the quorum.
enum MeetingPartKind { item, tools, requests, discussions, quorum }

class MeetingPart {
  const MeetingPart(this.kind, {this.agenda, this.number = ''});

  final MeetingPartKind kind;
  final Agenda? agenda;
  final String number;
}

enum _Tab { agenda, people, files }

/// What the meeting screen can do; the page wires each to the app.
class MeetingActions {
  const MeetingActions({
    this.onCheckIn,
    this.onJoin,
    this.onShowQr,
    this.onVotes,
    this.onAbsence,
    this.onOpenFile,
    this.onDownloadMinutes,
    this.onLeave,
  });

  final VoidCallback? onCheckIn;

  /// Null while the online call can't be joined (before the meeting starts).
  final VoidCallback? onJoin;
  final VoidCallback? onShowQr;
  final VoidCallback? onVotes;

  /// Sends an apology with its reason; true once it is sent.
  final Future<bool> Function(String reason)? onAbsence;
  final ValueChanged<String>? onOpenFile;
  final VoidCallback? onDownloadMinutes;

  /// Back from the meeting: true when it was handled (the call went to PiP).
  final Future<bool> Function()? onLeave;
}

/// The meeting (N4 on phones, TN5 on tablets): the state pill, title,
/// committee, when, where and how; then Agenda, People and Files, the rows
/// for the rest (votes, minutes, tools…) and the role's two actions.
class MeetingScreen extends StatefulWidget {
  const MeetingScreen({
    super.key,
    required this.meeting,
    required this.actions,
    required this.partBuilder,
    this.committee,
    this.now,
    this.quorumMet,
    this.loading = false,
    this.onRefresh,
    this.live,
    this.dock,
    this.leaveBlocked = false,
    this.requestsCount = 0,
    this.toolsBadge = 0,
    this.showTools = false,
    this.showQuorum = false,
    this.showRequests = false,
    this.recordsBuilder,
    this.checkedInAt,
    this.canCheckIn = false,
    this.canJoin = false,
    this.canShowQr = false,
    this.canAbsence = false,
  });

  final Meeting meeting;
  final MeetingActions actions;

  /// Builds an opened part.
  final Widget Function(BuildContext context, MeetingPart part) partBuilder;

  /// The meeting's committee (gives everyone's role).
  final Committee? committee;
  final DateTime? now;

  /// After the meeting: whether the quorum was met (null when unknown).
  final bool? quorumMet;
  final bool loading;
  final Future<void> Function()? onRefresh;

  /// While the meeting runs: the live view under the details, and the call dock.
  final Widget? live;
  final Widget? dock;

  /// Back must ask [MeetingActions.onLeave] first (a call can go to PiP).
  final bool leaveBlocked;

  final int requestsCount;
  final int toolsBadge;
  final bool showTools;
  final bool showQuorum;
  final bool showRequests;

  /// The minutes and decisions, a screen of its own over the meeting (null
  /// when there are none yet); [onBack] returns to the meeting.
  final Widget Function(BuildContext context, VoidCallback onBack)? recordsBuilder;
  final DateTime? checkedInAt;
  final bool canCheckIn;
  final bool canJoin;
  final bool canShowQr;
  final bool canAbsence;

  @override
  State<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends State<MeetingScreen> {
  _Tab _tab = _Tab.agenda;
  MeetingPart? _part;

  /// The minutes and decisions are open.
  bool _records = false;

  Meeting get m => widget.meeting;

  DateTime get _now => widget.now ?? DateTime.now();

  void _open(MeetingPart part) => setState(() => _part = part);

  void _close() => setState(() => _part = null);

  void _openRecords() => setState(() => _records = true);

  void _closeRecords() => setState(() => _records = false);

  Future<void> _back() async {
    if (_records) return _closeRecords();
    if (_part != null) return _close();
    if (await widget.actions.onLeave?.call() ?? false) return;
    if (mounted) Navigator.of(context).pop();
  }

  String _partTitle(BuildContext context, MeetingPart part) {
    final s = S.of(context);
    return switch (part.kind) {
      MeetingPartKind.item => s.mgItemN(part.number),
      MeetingPartKind.tools => s.mgTools,
      MeetingPartKind.requests => s.mgRequests,
      MeetingPartKind.discussions => s.mgDiscussions,
      MeetingPartKind.quorum => s.mgQuorum,
    };
  }

  @override
  Widget build(BuildContext context) {
    final wide = DsLayout.isWide(context);
    final records = _records ? widget.recordsBuilder : null;
    return PopScope(
      canPop: records == null && _part == null && !widget.leaveBlocked,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: records != null
          ? records(context, _closeRecords)
          : Scaffold(
              backgroundColor: context.ds.bg,
              appBar: wide ? null : _phoneTop(context),
              body: wide ? _tablet(context) : _phone(context),
              bottomNavigationBar: wide || _part != null ? null : _bar(context, wide: false),
            ),
    );
  }

  // ---------------------------------------------------------------- phone --

  PreferredSizeWidget _phoneTop(BuildContext context) {
    final s = S.of(context);
    if (_part != null) return DsTopBar(title: _partTitle(context, _part!), onBack: _close);
    final acts = _moreActions(context);
    return DsTopBar(
      onBack: _back,
      actions: [
        if (acts.isNotEmpty) DsIconButton(icon: Symbols.more_vert_rounded, tooltip: s.mgMore, onPressed: _openMore),
      ],
    );
  }

  Widget _phone(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    if (_part != null) {
      return ListView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottom),
        children: [widget.partBuilder(context, _part!)],
      );
    }
    final list = ListView(
      padding: EdgeInsets.fromLTRB(20, 4, 20, widget.dock != null ? 120 : 20),
      children: [
        _head(context, wide: false),
        if (widget.live != null) ...[const SizedBox(height: 20), widget.live!],
        const SizedBox(height: 20),
        _segments(context),
        const SizedBox(height: 20),
        _tabBody(context, wide: false),
        ..._moreRows(context, gap: 20),
      ],
    );
    return Stack(
      children: [
        Positioned.fill(
          child: widget.onRefresh == null
              ? list
              : RefreshIndicator(onRefresh: widget.onRefresh!, color: context.ds.primary, child: list),
        ),
        if (widget.dock != null) Align(alignment: Alignment.bottomCenter, child: widget.dock),
      ],
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final acts = _moreActions(context);
    final bar = _bar(context, wide: true);
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 400,
              decoration: BoxDecoration(
                color: c.surface,
                border: BorderDirectional(end: BorderSide(color: c.line)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(12, top + 12, 12, 0),
                    child: Row(
                      children: [
                        DsBackButton(onPressed: _back),
                        const Spacer(),
                        if (acts.isNotEmpty)
                          DsIconButton(icon: Symbols.more_vert_rounded, tooltip: s.mgMore, onPressed: _openMore),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                      children: [
                        _head(context, wide: true),
                        ..._moreRows(context, gap: 20),
                      ],
                    ),
                  ),
                  if (bar != null) Padding(padding: const EdgeInsets.fromLTRB(24, 0, 24, 20), child: bar),
                ],
              ),
            ),
            Expanded(child: _part != null ? _tabletPart(context) : _tabletSections(context)),
          ],
        ),
        if (widget.dock != null) PositionedDirectional(start: 400, end: 0, bottom: 0, child: widget.dock!),
      ],
    );
  }

  Widget _tabletSections(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final list = ListView(
      padding: EdgeInsets.fromLTRB(32, top + 28, 32, widget.dock != null ? 140 : 28),
      children: [
        if (widget.live != null) ...[widget.live!, const SizedBox(height: 22)],
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: _segments(context)),
        ),
        const SizedBox(height: 22),
        _tabBody(context, wide: true),
      ],
    );
    return widget.onRefresh == null
        ? list
        : RefreshIndicator(onRefresh: widget.onRefresh!, color: context.ds.primary, child: list);
  }

  Widget _tabletPart(BuildContext context) {
    final c = context.ds;
    final top = MediaQuery.paddingOf(context).top;
    return ListView(
      padding: EdgeInsets.fromLTRB(32, top + 16, 32, 28),
      children: [
        Row(
          children: [
            DsIconButton(
              icon: Symbols.close_rounded,
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: _close,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(_partTitle(context, _part!), style: DsText.cardTitle.copyWith(color: c.ink)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        widget.partBuilder(context, _part!),
      ],
    );
  }

  // ----------------------------------------------------------------- head --

  Widget _head(BuildContext context, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final pill = meetingPill(context, m, _now);
    final when = meetingWhen(m, lang);
    final place = meetingPlace(m);
    final done = meetingIsDone(m);
    final String mode;
    final IconData modeIcon;
    if (done && m.attendeesList.isNotEmpty) {
      final (came, all) = meetingAttendance(m);
      mode = [
        s.mgAttendedOf(came, all),
        if (widget.quorumMet != null) widget.quorumMet! ? s.mgQuorumMet : s.mgQuorumNotMet,
      ].join(' · ');
      modeIcon = Symbols.groups_rounded;
    } else {
      mode = meetingModeLabel(context, m.mode);
      modeIcon = meetingModeIcon(m.mode);
    }
    final absence = widget.canAbsence ? meetingMyAbsence(m) : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: DsPill(label: pill.label, icon: pill.icon, live: pill.live, muted: pill.muted),
        ),
        const SizedBox(height: 10),
        Semantics(
          header: true,
          child: Text(m.title, style: (wide ? DsText.tabletTitle : DsText.screenTitle).copyWith(color: c.ink)),
        ),
        if (m.committeeName.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(m.committeeName, style: DsText.body.copyWith(color: c.muted)),
        ],
        const SizedBox(height: 20),
        if (when.isNotEmpty) DsInfoLine(icon: Symbols.event_rounded, text: when),
        if (place.isNotEmpty) ...[
          SizedBox(height: wide ? 10 : 8),
          DsInfoLine(icon: Symbols.location_on_rounded, text: place),
        ],
        if (mode.isNotEmpty) ...[SizedBox(height: wide ? 10 : 8), DsInfoLine(icon: modeIcon, text: mode)],
        if (absence != null) ...[
          const SizedBox(height: 16),
          DsNote(
            icon: Symbols.event_busy_rounded,
            tone: absence == AbsenceStatus.rejected ? DsTone.warn : DsTone.primary,
            text: s.mgAbsState(absence.label),
          ),
        ],
      ],
    );
  }

  // ------------------------------------------------------------- sections --

  int get _peopleCount => m.attendeesList.length + m.guestsList.length + m.guestSuggestions.length;

  Widget _segments(BuildContext context) {
    final s = S.of(context);
    final wide = DsLayout.isWide(context);
    return Semantics(
      label: s.mgSections,
      container: true,
      child: DsSegmented<_Tab>(
        segments: [
          (_Tab.agenda, wide ? s.mgAgendaFullN(m.agendaItems.length) : s.mgAgendaN(m.agendaItems.length)),
          (_Tab.people, s.mgPeopleN(_peopleCount)),
          (_Tab.files, s.mgFilesN(m.documents.length)),
        ],
        value: _tab,
        onChanged: (t) => setState(() => _tab = t),
      ),
    );
  }

  Widget _tabBody(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    switch (_tab) {
      case _Tab.agenda:
        if (m.agendaItems.isEmpty) {
          return DsCard(
            child: DsEmptyState(icon: Symbols.list_alt_rounded, title: s.mgNoAgenda, message: s.mgNoAgendaSub),
          );
        }
        return DsRowGroup(
          children: [
            for (final (i, a) in m.agendaItems.indexed)
              _AgendaRow(
                agenda: a,
                number: '${i + 1}',
                wide: wide,
                done: _itemDone(a),
                onTap: () => _open(MeetingPart(MeetingPartKind.item, agenda: a, number: '${i + 1}')),
              ),
          ],
        );
      case _Tab.people:
        final people = meetingPeople(context, m, widget.committee);
        if (people.isEmpty)
          return DsCard(
            child: DsEmptyState(icon: Symbols.groups_rounded, title: s.mgNoPeople),
          );
        if (wide) {
          return _Grid(children: [for (final p in people) _PersonCard(person: p)]);
        }
        return DsRowGroup(children: [for (final p in people) _PersonRow(person: p)]);
      case _Tab.files:
        final docs = m.documents;
        final talks = m.discussions;
        if (docs.isEmpty && talks.isEmpty) {
          return DsCard(
            child: DsEmptyState(icon: Symbols.folder_open_rounded, title: s.mgNoFiles, message: s.mgNoFilesSub),
          );
        }
        final discussions = talks.isEmpty
            ? null
            : CommitteeRow(
                icon: Symbols.forum_rounded,
                label: s.mgDiscussions,
                value: '${talks.length}',
                onTap: () => _open(const MeetingPart(MeetingPartKind.discussions)),
              );
        if (wide) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (docs.isNotEmpty)
                _Grid(
                  children: [
                    for (final d in docs) _FileCard(document: d, onOpen: _openFile(d)),
                  ],
                ),
              if (discussions != null) ...[
                if (docs.isNotEmpty) const SizedBox(height: 16),
                DsRowGroup(children: [discussions]),
              ],
            ],
          );
        }
        return DsRowGroup(
          children: [
            for (final d in docs) _FileRow(document: d, onOpen: _openFile(d)),
            ?discussions,
          ],
        );
    }
  }

  VoidCallback? _openFile(Document d) {
    final path = d.media?.savedPath ?? '';
    if (!d.isPublished || path.isEmpty || widget.actions.onOpenFile == null) return null;
    return () => widget.actions.onOpenFile!(path);
  }

  bool _itemDone(Agenda a) {
    if (meetingIsDone(m)) return true;
    if (m.status != MeetingStatus.running) return false;
    final to = a.toDate?.toLocal();
    return to != null && to.isBefore(_now);
  }

  // ------------------------------------------------------------ more rows --

  List<Widget> _moreRows(BuildContext context, {required double gap}) {
    final s = S.of(context);
    final polls = meetingPolls(m);
    final waiting = polls.where((p) => p.status == PollStatus.open && p.meOptionVote == null).length;
    final rows = <Widget>[
      if (polls.isNotEmpty && widget.actions.onVotes != null)
        CommitteeRow(
          icon: Symbols.how_to_vote_rounded,
          label: s.mgVotes,
          value: '${polls.length}',
          badge: waiting,
          onTap: widget.actions.onVotes!,
        ),
      if (widget.recordsBuilder != null && !meetingIsDone(m))
        CommitteeRow(
          icon: Symbols.gavel_rounded,
          label: s.mgRecords,
          onTap: _openRecords,
        ),
      if (widget.showRequests)
        CommitteeRow(
          icon: Symbols.playlist_add_rounded,
          label: s.mgRequests,
          value: widget.requestsCount > 0 ? '${widget.requestsCount}' : null,
          onTap: () => _open(const MeetingPart(MeetingPartKind.requests)),
        ),
      if (widget.showQuorum)
        CommitteeRow(
          icon: Symbols.how_to_reg_rounded,
          label: s.mgQuorum,
          onTap: () => _open(const MeetingPart(MeetingPartKind.quorum)),
        ),
      if (widget.showTools)
        CommitteeRow(
          icon: Symbols.tune_rounded,
          label: s.mgTools,
          badge: widget.toolsBadge,
          onTap: () => _open(const MeetingPart(MeetingPartKind.tools)),
        ),
    ];
    if (rows.isEmpty) return const [];
    return [SizedBox(height: gap), DsRowGroup(children: rows)];
  }

  // ------------------------------------------------------------------ bar --

  /// The role's actions: before the meeting the check in and the call (or
  /// the hall QR for the secretary), after it the minutes and decisions.
  Widget? _bar(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    if (widget.dock != null) return null;
    final Widget? body;
    if (meetingIsDone(m)) {
      body = widget.recordsBuilder != null
          ? DsButton(
              label: s.mgRecords,
              icon: Symbols.gavel_rounded,
              onPressed: _openRecords,
            )
          : null;
    } else if (m.status == MeetingStatus.canceled || m.status == MeetingStatus.postponed) {
      body = null;
    } else {
      final lead = m.callerMembershipType?.isLead ?? false;
      final checkIn = !widget.canCheckIn
          ? null
          : widget.checkedInAt != null
          ? DsButton.secondary(
              key: const ValueKey('checkedIn'),
              label: s.mgCheckedInAt(homeDate(widget.checkedInAt!.toLocal(), 'HH:mm', 'en')),
              icon: Symbols.check_circle_rounded,
              onPressed: null,
            )
          : DsButton(
              key: const ValueKey('checkIn'),
              label: s.mgCheckIn,
              icon: Symbols.qr_code_scanner_rounded,
              onPressed: widget.actions.onCheckIn,
            );
      final join = !widget.canJoin
          ? null
          : DsButton.secondary(
              key: const ValueKey('join'),
              label: lead ? s.mgJoinHost : s.mgJoin,
              icon: Symbols.videocam_rounded,
              onPressed: widget.actions.onJoin,
            );
      final qr = !widget.canShowQr
          ? null
          : DsButton.secondary(
              key: const ValueKey('qr'),
              label: s.mgShowQr,
              icon: Symbols.qr_code_2_rounded,
              onPressed: widget.actions.onShowQr,
            );
      // Most important first; the second one sits at the start on phones.
      final order = [if (qr != null) qr, ?checkIn, ?join].take(2).toList();
      if (order.isEmpty) {
        body = null;
      } else if (order.length == 1) {
        body = order.first;
      } else if (wide) {
        body = Column(mainAxisSize: MainAxisSize.min, children: [order[0], const SizedBox(height: 10), order[1]]);
      } else {
        body = Row(
          children: [
            Expanded(child: order[1]),
            const SizedBox(width: 10),
            Expanded(child: order[0]),
          ],
        );
      }
    }
    if (body == null) return null;
    return wide ? body : DsBottomBar(child: body);
  }

  // ----------------------------------------------------------------- more --

  List<(IconData, String, VoidCallback)> _moreActions(BuildContext context) {
    final s = S.of(context);
    return [
      if (widget.canAbsence && meetingMyAbsence(m) == null && widget.actions.onAbsence != null)
        (Symbols.event_busy_rounded, s.mgCantAttend, _askAbsence),
      if (widget.actions.onDownloadMinutes != null)
        (Symbols.download_rounded, s.mgDownloadMinutes, widget.actions.onDownloadMinutes!),
    ];
  }

  Future<void> _openMore() async {
    final s = S.of(context);
    final acts = _moreActions(context);
    final picked = await showDsSheet<VoidCallback>(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DsRowGroup(
            children: [
              for (final (icon, label, go) in acts)
                DsListRow(
                  small: true,
                  icon: icon,
                  title: label,
                  chevron: false,
                  onTap: () => Navigator.pop(context, go),
                ),
            ],
          ),
          const SizedBox(height: 16),
          DsButton.secondary(label: s.mgCancel, onPressed: () => Navigator.pop(context)),
        ],
      ),
    );
    picked?.call();
  }

  Future<void> _askAbsence() async {
    final chair = widget.committee?.members.where((e) => e.membershipType.isChair).firstOrNull;
    final reason = await showDsSheet<String>(
      context: context,
      builder: (context) => _AbsenceSheet(chair: chair?.party.name ?? ''),
    );
    if (reason == null || reason.trim().isEmpty) return;
    await widget.actions.onAbsence?.call(reason.trim());
  }
}

// ------------------------------------------------------------------ rows --

/// An agenda item: its number, title and (on tablets) the time and length;
/// a check once it is done.
class _AgendaRow extends StatelessWidget {
  const _AgendaRow({
    required this.agenda,
    required this.number,
    required this.wide,
    required this.done,
    required this.onTap,
  });

  final Agenda agenda;
  final String number;
  final bool wide;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final from = agenda.fromDate?.toLocal();
    final to = agenda.toDate?.toLocal();
    final mins = from != null && to != null && to.isAfter(from) ? to.difference(from).inMinutes : 0;
    final meta = [
      if (from != null && to != null) '\u2066${homeDate(from, 'HH:mm', 'en')} – ${homeDate(to, 'HH:mm', 'en')}\u2069',
      if (agenda.childrenItems.isNotEmpty) s.mgSubItemsN(agenda.childrenItems.length),
      if (agenda.comments.isNotEmpty) s.mgCommentsN(agenda.comments.length),
    ].join(' · ');
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: wide ? 64 : 52),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: wide ? 14 : 12),
          child: Row(
            crossAxisAlignment: wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              DsNumberCircle(number),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agenda.title,
                      style: (wide ? DsText.rowTitle : DsText.body.copyWith(fontWeight: FontWeight.w500)).copyWith(
                        color: c.ink,
                        height: 1.35,
                      ),
                    ),
                    if (wide && meta.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(meta, style: DsText.rowDetail.copyWith(color: c.muted)),
                    ],
                  ],
                ),
              ),
              if (wide && mins > 0) ...[
                const SizedBox(width: 14),
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 48),
                  child: Text(
                    s.mgMin(mins),
                    textAlign: TextAlign.end,
                    style: DsText.rowDetail.copyWith(color: c.muted, fontFeatures: DsText.tabular),
                  ),
                ),
              ],
              if (done) ...[
                const SizedBox(width: 14),
                DsIcon.small(Symbols.check_circle_rounded, color: c.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.person});

  final MeetingPerson person;

  @override
  Widget build(BuildContext context) {
    final role = meetingPersonRole(context, person);
    return DsListRow(
      small: true,
      icon: person.icon,
      title: person.name,
      subtitle: [role, person.status].where((e) => e.isNotEmpty).join(' · '),
    );
  }
}

/// A person on tablets (`.card.row.sm`): initials, name, role and a status tag.
class _PersonCard extends StatelessWidget {
  const _PersonCard({required this.person});

  final MeetingPerson person;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final role = meetingPersonRole(context, person);
    return DsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          DsAvatar(name: person.name),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(person.name, style: DsText.rowTitle.copyWith(color: c.ink)),
                if (role.isNotEmpty) Text(role, style: DsText.rowDetail.copyWith(color: c.muted)),
              ],
            ),
          ),
          if (person.status.isNotEmpty) ...[
            const SizedBox(width: 8),
            DsTag(label: person.status, tone: person.statusTone),
          ],
        ],
      ),
    );
  }
}

String _fileMeta(BuildContext context, Document d) {
  final s = S.of(context);
  final lang = Localizations.localeOf(context).languageCode;
  final date = d.documentDate?.toLocal();
  return [
    meetingFileType(d),
    if (!d.isPublished) s.mgNotPublished else if (date != null) homeDate(date, 'd MMM y', lang),
  ].where((e) => e.isNotEmpty).join(' · ');
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.document, required this.onOpen});

  final Document document;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final meta = _fileMeta(context, document);
    return DsListRow(
      small: true,
      icon: Symbols.description_rounded,
      title: meetingFileName(document),
      subtitle: meta.isEmpty ? null : meta,
      chevron: false,
      onTap: onOpen,
    );
  }
}

class _FileCard extends StatelessWidget {
  const _FileCard({required this.document, required this.onOpen});

  final Document document;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final meta = _fileMeta(context, document);
    return DsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: onOpen,
      child: Row(
        children: [
          DsIcon(Symbols.description_rounded, color: c.muted),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meetingFileName(document), style: DsText.rowTitle.copyWith(color: c.ink)),
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(meta, style: DsText.rowDetail.copyWith(color: c.muted)),
                ],
              ],
            ),
          ),
          if (onOpen != null) ...[const SizedBox(width: 14), DsIcon(Symbols.download_rounded, color: c.faint)],
        ],
      ),
    );
  }
}

/// Two equal columns with a 12 gap (`.grid2`).
class _Grid extends StatelessWidget {
  const _Grid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: children[i]),
                const SizedBox(width: 12),
                Expanded(child: i + 1 < children.length ? children[i + 1] : const SizedBox.shrink()),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------- absence --

/// "Can't attend?": the reason goes to the chair. Pops the reason.
class _AbsenceSheet extends StatefulWidget {
  const _AbsenceSheet({required this.chair});

  final String chair;

  @override
  State<_AbsenceSheet> createState() => _AbsenceSheetState();
}

class _AbsenceSheetState extends State<_AbsenceSheet> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(s.mgAbsTitle, style: DsText.cardTitle.copyWith(color: c.ink)),
        ),
        const SizedBox(height: 4),
        Text(
          widget.chair.isEmpty ? s.mgAbsSubNoName : s.mgAbsSub(widget.chair),
          style: DsText.sub.copyWith(color: c.muted),
        ),
        const SizedBox(height: 16),
        DsTextArea(
          label: s.mgReason,
          hint: s.mgReasonHint,
          controller: _reason,
          maxLength: 500,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        DsButton(
          label: s.mgSendAbs,
          onPressed: _reason.text.trim().isEmpty ? null : () => Navigator.pop(context, _reason.text),
        ),
      ],
    );
  }
}

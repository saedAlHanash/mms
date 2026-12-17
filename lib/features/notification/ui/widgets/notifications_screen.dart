import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/features/notification/data/response/notification_response.dart';
import 'package:mms/features/notification/ui/widgets/notification_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/services/firebase_service.dart';

/// The meeting or committee a notification is about, when it's loaded.
class NotificationSubject {
  const NotificationSubject({required this.icon, required this.title, this.detail = ''});

  final IconData icon;
  final String title;
  final String detail;
}

/// The notifications (N12): a card per day, a dot on the unseen ones. Tablets
/// (TN11) show the list beside the picked one.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onMarkAll,
    required this.onOpen,
    this.subjectOf,
    this.onBack,
    this.now,
  });

  final NotificationsInitial state;
  final Future<void> Function() onRefresh;
  final VoidCallback onMarkAll;

  /// Opens a [notificationTarget].
  final ValueChanged<String> onOpen;
  final NotificationSubject? Function(String target)? subjectOf;

  /// Leaves the page; pops it by default.
  final VoidCallback? onBack;
  final DateTime? now;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  /// Tablets: the notification the user picked.
  String? _id;

  /// Tablets: the kind shown; null shows all.
  NotificationKind? _kind;

  /// The kinds with a chip of their own.
  static const _chips = [NotificationKind.vote, NotificationKind.minutes, NotificationKind.task];

  DateTime get _now => widget.now ?? DateTime.now();

  String get _lang => Localizations.localeOf(context).languageCode;

  /// Newest first.
  List<NotificationModel> get _items =>
      [...widget.state.result]..sort((a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));

  bool get _failed => widget.state.result.isEmpty && widget.state.statuses == CubitStatuses.error;

  bool get _loading =>
      widget.state.result.isEmpty && (widget.state.loading || widget.state.statuses == CubitStatuses.init);

  bool _unread(NotificationModel e) => !widget.state.readIds.contains(e.id);

  NotificationKind _kindOf(NotificationModel e) => notificationKind(notificationData(e.data));

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  void _markAll() {
    HapticFeedback.selectionClick();
    widget.onMarkAll();
  }

  @override
  Widget build(BuildContext context) => DsLayout.isWide(context) ? _tablet(context) : _phone(context);

  // --------------------------------------------------------------- pieces --

  /// Days between [date] and today; null without a date.
  int? _daysAgo(DateTime? date) {
    if (date == null) return null;
    final d = date.toLocal();
    return DateTime.utc(_now.year, _now.month, _now.day).difference(DateTime.utc(d.year, d.month, d.day)).inDays;
  }

  /// "Today", "Yesterday", "Mon 14 Dec", "14 Dec 2025".
  String _dayName(DateTime? date) {
    final s = S.of(context);
    if (date == null) return s.nfOlder;
    return switch (_daysAgo(date)) {
      0 => s.today,
      1 => s.yesterday,
      _ => homeDate(date.toLocal(), date.toLocal().year == _now.year ? 'EEE d MMM' : 'd MMM yyyy', _lang),
    };
  }

  String _time(DateTime date) => homeDate(date.toLocal(), 'HH:mm', 'en');

  /// The time, or the day for older ones on the ungrouped tablet list.
  Widget _when(NotificationModel e, {bool day = false}) {
    final c = context.ds;
    final date = e.date;
    final old = day && _daysAgo(date) != 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (date != null)
          Text(
            old ? homeDate(date.toLocal(), 'd MMM', _lang) : _time(date),
            textDirection: old ? null : TextDirection.ltr,
            style: DsText.small.copyWith(
              color: c.muted,
              fontWeight: FontWeight.w400,
              fontFeatures: DsText.tabular,
            ),
          ),
        if (_unread(e))
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Semantics(
              label: S.of(context).nfUnread,
              child: Container(
                key: ValueKey('unread-${e.id}'),
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
              ),
            ),
          ),
      ],
    );
  }

  Widget _empty(BuildContext context) {
    final s = S.of(context);
    if (_failed) {
      return DsEmptyState(
        icon: Symbols.cloud_off_rounded,
        title: s.nfErrT,
        message: s.crNfS,
        neutral: true,
        action: DsButton.secondary(
          label: s.retry,
          icon: Symbols.refresh_rounded,
          small: true,
          expand: false,
          onPressed: () => widget.onRefresh(),
        ),
      );
    }
    return DsEmptyState(
      icon: Symbols.notifications_rounded,
      title: s.nfEmptyT,
      message: s.nfEmptyS,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
    );
  }

  Widget _skeleton(BuildContext context, {bool card = true}) {
    const widths = [(.70, .90), (.55, .80), (.65, .70), (.50, .85), (.60, .75)];
    final rows = [
      for (final (a, b) in widths)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: card ? 16 : 12, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DsSkeleton(width: 24, height: 24, radius: 6),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FractionallySizedBox(widthFactor: a, child: const DsSkeleton()),
                    const SizedBox(height: 8),
                    FractionallySizedBox(widthFactor: b, child: const DsSkeleton(height: 12)),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              const DsSkeleton(width: 32, height: 12),
            ],
          ),
        ),
    ];
    return Semantics(
      liveRegion: true,
      label: S.of(context).nfLoading,
      child: card
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DsSkeleton(width: 64),
                const SizedBox(height: 10),
                DsRowGroup(children: rows),
              ],
            )
          : Column(children: rows),
    );
  }

  // ---------------------------------------------------------------- phone --

  Widget _phone(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final items = _items;
    final days = <(String, List<NotificationModel>)>[];
    for (final e in items) {
      final day = _dayName(e.date);
      if (days.isEmpty || days.last.$1 != day) days.add((day, []));
      days.last.$2.add(e);
    }
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(
        onBack: _leave,
        actions: [
          if (items.any(_unread))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DsLink(label: s.nfMarkAll, onTap: _markAll),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: widget.onRefresh,
        color: c.primary,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + MediaQuery.paddingOf(context).bottom),
          children: [
            Semantics(
              header: true,
              child: Text(s.nfTitle, style: DsText.screenTitle.copyWith(color: c.ink)),
            ),
            const SizedBox(height: 20),
            if (_loading)
              _skeleton(context)
            else if (items.isEmpty)
              DsCard(child: _empty(context))
            else
              for (final (i, (day, list)) in days.indexed) ...[
                if (i > 0) const SizedBox(height: 20),
                DsSection(
                  title: day,
                  child: DsRowGroup(children: [for (final e in list) _row(e)]),
                ),
              ],
          ],
        ),
      ),
    );
  }

  Widget _row(NotificationModel e) {
    final target = notificationTarget(e);
    return DsListRow(
      icon: _kindOf(e).icon,
      title: e.title,
      subtitle: e.body,
      crossAxisAlignment: CrossAxisAlignment.start,
      trailing: _when(e),
      onTap: target.isEmpty ? null : () => widget.onOpen(target),
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final all = _items;
    final kinds = {for (final e in all) _chips.contains(_kindOf(e)) ? _kindOf(e) : null};
    // Chips only for what is there, and only when they would split the list.
    final chips = kinds.length < 2 ? const <NotificationKind>[] : _chips.where(kinds.contains).toList();
    final kind = chips.contains(_kind) ? _kind : null;
    final items = kind == null ? all : all.where((e) => _kindOf(e) == kind).toList();
    final shown = items.firstWhereOrNull((e) => e.id == _id) ?? items.firstOrNull;

    return Scaffold(
      backgroundColor: c.bg,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 420,
            decoration: BoxDecoration(
              color: c.surface,
              border: BorderDirectional(end: BorderSide(color: c.line)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8, MediaQuery.paddingOf(context).top + 16, 20, 12),
                  child: Row(
                    children: [
                      DsBackButton(onPressed: _leave),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(s.nfTitle, style: DsText.tabletTitle.copyWith(color: c.ink)),
                        ),
                      ),
                      if (all.any(_unread)) ...[
                        const SizedBox(width: 8),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 170),
                          child: DsLink(label: s.nfMarkAll, onTap: _markAll),
                        ),
                      ],
                    ],
                  ),
                ),
                if (chips.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final k in [null, ...chips])
                          DsChip(
                            label: switch (k) {
                              NotificationKind.vote => s.nfVotes,
                              NotificationKind.minutes => s.nfMinutes,
                              NotificationKind.task => s.nfTasks,
                              _ => s.nfAll,
                            },
                            selected: k == kind,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _kind = k;
                                _id = null;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: widget.onRefresh,
                    color: c.primary,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                      children: [
                        if (_loading) _skeleton(context, card: false),
                        for (final e in items) _item(e, selected: e.id == shown?.id),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: shown != null
                ? KeyedSubtree(key: ValueKey(shown.id), child: _detail(shown))
                : _loading
                ? const Padding(
                    padding: EdgeInsets.all(32),
                    child: Align(alignment: Alignment.topCenter, child: DsSkeleton(height: 200, radius: 16)),
                  )
                : Center(child: _empty(context)),
          ),
        ],
      ),
    );
  }

  Widget _item(NotificationModel e, {required bool selected}) {
    final c = context.ds;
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
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _id = e.id);
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsIcon(_kindOf(e).icon, color: c.muted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.title, style: DsText.rowTitle.copyWith(color: c.ink)),
                        if (e.body.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            e.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: DsText.rowDetail.copyWith(color: c.muted),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _when(e, day: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _detail(NotificationModel e) {
    final c = context.ds;
    final s = S.of(context);
    final target = notificationTarget(e);
    final subject = target.isEmpty ? null : widget.subjectOf?.call(target);
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            32,
            28 + MediaQuery.paddingOf(context).top,
            32,
            28 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: DsIcon(_kindOf(e).icon, size: 32, color: c.primary),
            ),
            const SizedBox(height: 22),
            if (e.date case final date?) ...[
              Text(
                joinParts([_dayName(date), _time(date)]),
                style: DsText.label.copyWith(color: c.muted),
              ),
              const SizedBox(height: 6),
            ],
            Semantics(
              header: true,
              child: Text(e.title, style: DsText.tabletTitle.copyWith(color: c.ink)),
            ),
            if (e.body.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(e.body, style: DsText.body.copyWith(fontSize: 16, height: 1.55, color: c.ink2)),
            ],
            if (subject != null) ...[
              const SizedBox(height: 22),
              DsCard(
                child: DsListRow(icon: subject.icon, title: subject.title, subtitle: subject.detail),
              ),
            ],
            if (target.isNotEmpty) ...[
              const SizedBox(height: 22),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 220),
                  child: DsButton(
                    label: _openLabel(s, target),
                    expand: false,
                    onPressed: () => widget.onOpen(target),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _openLabel(S s, String target) {
    if (target.startsWith(circulationTargetPrefix)) return s.nfOpenDecision;
    if (target.startsWith(committeeTargetPrefix)) return s.nfOpenCommittee;
    if (target.startsWith(recommendationTargetPrefix)) return s.nfOpenRecs;
    // A reminder's id may be a committee or a circulation.
    if (target.startsWith(itemTargetPrefix)) return s.nfOpen;
    return s.nfOpenMeeting;
  }
}

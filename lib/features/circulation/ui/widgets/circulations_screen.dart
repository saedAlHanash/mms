import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_view.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/generated/l10n.dart';

/// A committee's decisions by circulation (N25): open ones, then those that
/// are over. Tablets (TN9) show the list beside the picked one.
class CirculationsScreen extends StatefulWidget {
  const CirculationsScreen({
    super.key,
    required this.state,
    required this.onOpen,
    required this.paneBuilder,
    required this.onRefresh,
    required this.onLoadMore,
    this.committeeName = '',
    this.onBack,
  });

  final CirculationsInitial state;

  /// Phones: opens a decision on its own page.
  final ValueChanged<Circulation> onOpen;

  /// Tablets: the picked decision beside the list.
  final Widget Function(BuildContext context, Circulation item) paneBuilder;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final String committeeName;

  /// Leaves the page; pops it by default.
  final VoidCallback? onBack;

  @override
  State<CirculationsScreen> createState() => _CirculationsScreenState();
}

class _CirculationsScreenState extends State<CirculationsScreen> {
  /// Tablets: the decision the user picked.
  String? _id;

  List<Circulation> get _items => widget.state.result;

  bool get _failed => _items.isEmpty && widget.state.statuses == CubitStatuses.error;

  bool get _loading => _items.isEmpty && (widget.state.loading || widget.state.statuses == CubitStatuses.init);

  void _leave() => widget.onBack != null ? widget.onBack!() : Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) => DsLayout.isWide(context) ? _tablet(context) : _phone(context);

  /// The scrolling list: pulls to refresh and loads the next page near its end.
  Widget _scroll(EdgeInsets padding, List<Widget> children) => RefreshIndicator(
    onRefresh: widget.onRefresh,
    color: context.ds.primary,
    child: NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 300) widget.onLoadMore();
        return false;
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: padding,
        children: [
          ...children,
          if (widget.state.hasMore && _items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(strokeWidth: 2, color: context.ds.primary),
                ),
              ),
            ),
        ],
      ),
    ),
  );

  Widget _empty(BuildContext context) {
    final s = S.of(context);
    if (_failed) {
      return DsEmptyState(
        icon: Symbols.cloud_off_rounded,
        title: s.cnErrT,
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
      icon: Symbols.forward_to_inbox_rounded,
      title: s.noCirculations,
      message: s.cnEmptyS,
      neutral: true,
    );
  }

  // ---------------------------------------------------------------- phone --

  Widget _phone(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final open = _items.where((e) => e.status == CirculationStatus.open).toList();
    final drafts = _items.where((e) => e.status == CirculationStatus.draft).toList();
    final past = _items
        .where((e) => e.status == CirculationStatus.closed || e.status == CirculationStatus.withdrawn)
        .toList();
    // Open ones come first, so the count is known once anything else is loaded.
    final counted = !widget.state.hasMore || open.length < _items.length;

    final sections = [
      if (open.isNotEmpty)
        DsSection(
          title: counted ? '${s.cnOpen} · ${open.length}' : s.cnOpen,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, e) in open.indexed) ...[
                if (i > 0) const SizedBox(height: 10),
                DsCard(
                  padding: const EdgeInsets.all(16),
                  onTap: () => widget.onOpen(e),
                  child: _row(context, e, chevron: true),
                ),
              ],
            ],
          ),
        ),
      for (final (title, part) in [(s.voDrafts, drafts), (s.voClosed, past)])
        if (part.isNotEmpty)
          DsSection(
            title: title,
            child: DsRowGroup(
              children: [
                for (final e in part)
                  DsListRow(
                    leading: _icon(context, e),
                    title: e.title,
                    subtitle: _meta(context, e),
                    onTap: () => widget.onOpen(e),
                  ),
              ],
            ),
          ),
    ];

    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(onBack: _leave),
      body: _scroll(EdgeInsets.fromLTRB(20, 4, 20, 24 + MediaQuery.paddingOf(context).bottom), [
        Semantics(
          header: true,
          child: Text(s.circulations, style: DsText.screenTitle.copyWith(color: c.ink)),
        ),
        const SizedBox(height: 2),
        Text(joinParts([widget.committeeName, s.cnOutside]), style: DsText.sub.copyWith(color: c.muted)),
        const SizedBox(height: 20),
        if (_loading) ...const [
          DsSkeleton(height: 120, radius: 16),
          SizedBox(height: 20),
          DsSkeleton(height: 200, radius: 16),
        ] else if (_items.isEmpty)
          DsCard(child: _empty(context))
        else
          for (final (i, section) in sections.indexed) ...[if (i > 0) const SizedBox(height: 20), section],
      ]),
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final shown =
        _items.firstWhereOrNull((e) => e.id == _id) ??
        _items.firstWhereOrNull((e) => e.awaitsMyVote) ??
        _items.firstOrNull;
    return Scaffold(
      backgroundColor: c.bg,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: DsLayout.listPaneWidth,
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
                              child: Text(s.circulations, style: DsText.tabletTitle.copyWith(color: c.ink)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.committeeName.isEmpty ? s.cnOutside : widget.committeeName,
                              style: DsText.sub.copyWith(color: c.muted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _scroll(const EdgeInsets.fromLTRB(12, 0, 12, 16), [
                    if (_loading) const DsSkeleton(height: 200, radius: 16),
                    for (final e in _items) _item(context, e, selected: e.id == shown?.id),
                  ]),
                ),
              ],
            ),
          ),
          Expanded(
            child: shown != null
                ? KeyedSubtree(key: ValueKey(shown.id), child: widget.paneBuilder(context, shown))
                : _loading
                ? const Padding(
                    padding: EdgeInsets.all(32),
                    child: Align(alignment: Alignment.topCenter, child: DsSkeleton(height: 240, radius: 16)),
                  )
                : Center(child: _empty(context)),
          ),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, Circulation e, {required bool selected}) => Padding(
    padding: const EdgeInsets.only(bottom: 2),
    child: Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? context.ds.primarySoft : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _id = e.id);
          },
          child: Padding(padding: const EdgeInsets.all(12), child: _row(context, e)),
        ),
      ),
    ),
  );

  // ----------------------------------------------------------------- rows --

  Widget _icon(BuildContext context, Circulation e) {
    final c = context.ds;
    final end = circulationEnd(S.of(context), e);
    return DsIcon(end?.$1 ?? Symbols.forward_to_inbox_rounded, color: end == null ? c.primary : c.muted);
  }

  Widget _row(BuildContext context, Circulation e, {bool chevron = false}) {
    final c = context.ds;
    final s = S.of(context);
    final tag = e.awaitsMyVote && !circulationPassed(e)
        ? DsTag(label: s.cnNeeds, tone: DsTone.warn)
        : e.status == CirculationStatus.open && e.myChoice != null
        ? DsTag(label: s.yourVoteIs(e.myChoice!.label))
        : null;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.only(top: 2), child: _icon(context, e)),
        SizedBox(width: chevron ? 14 : 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.title, style: DsText.rowTitle.copyWith(color: c.ink)),
              const SizedBox(height: 4),
              Text(_meta(context, e), style: DsText.rowDetail.copyWith(color: c.muted)),
              if (tag != null) ...[const SizedBox(height: 4), tag],
            ],
          ),
        ),
        if (chevron) ...[const SizedBox(width: 14), DsIcon(Symbols.chevron_right_rounded, color: c.faint)],
      ],
    );
  }

  /// "Closes Wed 2 Dec · 5 of 8 voted", "Passed · 7 of 8 approved · 14 Nov".
  String _meta(BuildContext context, Circulation e) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final at = e.deadline;
    final closedAt = e.closedAt;
    return joinParts(switch (e.status) {
      CirculationStatus.open => [
        if (circulationPassed(e))
          s.deadlinePassed
        else
          at == null ? s.noDeadline : s.cnCloses(homeDate(at, 'EEE d MMM', lang)),
        s.votesCount(e.voters - e.pending, e.voters),
      ],
      CirculationStatus.closed => [
        circulationEnd(s, e)!.$2,
        s.rcApprovedOf(e.approved, e.voters),
        if (closedAt != null) homeDate(closedAt, 'd MMM', lang),
      ],
      CirculationStatus.draft => [s.vtNotYet],
      CirculationStatus.withdrawn => [
        e.status.label,
        if (closedAt != null) homeDate(closedAt, 'd MMM', lang),
      ],
    });
  }
}

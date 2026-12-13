import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_detail.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The Committees tab. Phones (N3) list the committees, each with the
/// user's role, its size and the next meeting; tap one to open it. Tablets
/// (TN3) keep the list on the start side and the chosen committee beside it.
class MyCommitteesPage extends StatefulWidget {
  const MyCommitteesPage({super.key});

  @override
  State<MyCommitteesPage> createState() => _MyCommitteesPageState();
}

class _MyCommitteesPageState extends State<MyCommitteesPage> {
  /// The committee open in the tablet detail pane.
  String? _selected;

  void _refresh() {
    context.read<MyCommitteesCubit>().getData(newData: true);
    context.read<MeetingsCubit>().getData(newData: true);
  }

  void _open(Committee item) {
    AppProvider.setCommittee = item;
    context.pushNamed(RouteName.committeePage, queryParameters: {RouteParam.id: item.id});
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
      builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
        builder: (context, meetingsState) {
          final views = [for (final c in committeesState.result) CommitteeView(c, meetingsState.result)];
          final firstLoad = committeesState.loading && views.isEmpty;
          final wide = DsLayout.isWide(context);
          return ColoredBox(
            color: wide ? context.ds.surface : context.ds.bg,
            child: wide
                ? _tablet(views, firstLoad, committeesState.loading || meetingsState.loading)
                : RefreshWidget(
                    onRefresh: _refresh,
                    isLoading: committeesState.loading || meetingsState.loading,
                    child: _phone(views, firstLoad),
                  ),
          );
        },
      ),
    );
  }

  Widget _header(int count, {required bool wide}) {
    final c = context.ds;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(s.cmTitle, style: (wide ? DsText.tabletTitle : DsText.screenTitle).copyWith(color: c.ink)),
        ),
        if (count > 0) ...[
          SizedBox(height: wide ? 12 : 4),
          Text(s.cmOnN(count), style: DsText.sub.copyWith(color: c.muted)),
        ],
      ],
    );
  }

  Widget _empty() {
    final s = S.of(context);
    return DsEmptyState(
      icon: Symbols.groups_rounded,
      title: s.homeEmptyTitle,
      message: s.noCommitteesDescription,
      action: DsButton.secondary(label: s.homeRefresh, small: true, expand: false, onPressed: _refresh),
    );
  }

  // ---------------------------------------------------------------- phone --

  Widget _phone(List<CommitteeView> views, bool firstLoad) {
    final top = MediaQuery.paddingOf(context).top;
    return ListView(
      padding: EdgeInsets.fromLTRB(20, top + 20, 20, 24),
      children: [
        _header(views.length, wide: false),
        const SizedBox(height: 24),
        if (firstLoad)
          const DsSkeleton(height: 280, radius: 16)
        else if (views.isEmpty)
          _empty()
        else
          DsRowGroup(
            children: [
              for (final v in views)
                _CommitteeItem(key: ValueKey(v.committee.id), view: v, onTap: () => _open(v.committee)),
            ],
          ),
      ],
    );
  }

  // --------------------------------------------------------------- tablet --

  Widget _tablet(List<CommitteeView> views, bool firstLoad, bool loading) {
    final c = context.ds;
    final top = MediaQuery.paddingOf(context).top;
    final selected = views.where((v) => v.committee.id == _selected).firstOrNull ?? views.firstOrNull;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: 380,
          decoration: BoxDecoration(
            color: c.surface,
            border: BorderDirectional(end: BorderSide(color: c.line)),
          ),
          child: RefreshWidget(
            onRefresh: _refresh,
            isLoading: loading,
            child: ListView(
              padding: EdgeInsets.fromLTRB(12, top + 24, 12, 16),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
                  child: _header(views.length, wide: true),
                ),
                if (firstLoad)
                  for (var i = 0; i < 4; i++)
                    const Padding(padding: EdgeInsets.all(8), child: DsSkeleton(height: 64, radius: 14))
                else if (views.isEmpty)
                  _empty()
                else
                  for (final v in views)
                    _CommitteeItem(
                      key: ValueKey(v.committee.id),
                      view: v,
                      wide: true,
                      selected: v == selected,
                      onTap: () => setState(() => _selected = v.committee.id),
                    ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ColoredBox(
            color: c.bg,
            child: selected == null
                ? const SizedBox.shrink()
                : _TabletDetail(key: ValueKey(selected.committee.id), view: selected),
          ),
        ),
      ],
    );
  }
}

/// A committee in the list: name, "Member · 9 members" and the next meeting
/// in the accent colour. On tablets it is the `.li` row, tinted when chosen.
class _CommitteeItem extends StatelessWidget {
  const _CommitteeItem({super.key, required this.view, required this.onTap, this.wide = false, this.selected = false});

  final CommitteeView view;
  final VoidCallback onTap;
  final bool wide;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final when = view.nextWhen(s, lang);
    final next = when == null ? s.cmNoNext : (wide ? when : s.cmNext(when));
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(view.committee.name, style: DsText.rowTitle.copyWith(color: c.ink)),
        const SizedBox(height: 3),
        Text(view.meta(s), style: DsText.rowDetail.copyWith(color: c.muted)),
        const SizedBox(height: 3),
        Row(
          children: [
            DsIcon(Symbols.event_rounded, size: 18, color: when == null ? c.muted : c.primary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                next,
                style: DsText.rowDetail.copyWith(
                  color: when == null ? c.muted : c.primary,
                  fontWeight: when == null ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
    if (wide) {
      return Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? c.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: const EdgeInsets.all(12), child: text),
          ),
        ),
      );
    }
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: text),
            const SizedBox(width: 8),
            DsIcon(Symbols.chevron_right_rounded, color: c.faint),
          ],
        ),
      ),
    );
  }
}

/// The chosen committee beside the list (TN3): its name and the user's
/// role, the next meeting, the rows beside the members and this year's
/// numbers. Leads also get their tools.
class _TabletDetail extends StatelessWidget {
  const _TabletDetail({super.key, required this.view});

  final CommitteeView view;

  @override
  Widget build(BuildContext context) {
    final id = view.committee.id;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<CirculationsCubit>()..getData(committeeId: id)),
        BlocProvider(create: (_) => sl<DelegationsCubit>()..getData(committeeId: id)),
      ],
      child: Builder(builder: (context) => _content(context)),
    );
  }

  Widget _content(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final committee = view.committee;
    final chair = view.chair;
    final role = [
      view.youAre(s),
      if (chair != null && !view.lead && chair.party.name.trim().isNotEmpty) s.cmChairedBy(chair.party.name.trim()),
    ].join(' · ');
    final top = MediaQuery.paddingOf(context).top;
    return ListView(
      padding: EdgeInsets.fromLTRB(32, top + 28, 32, 28),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(committee.name, style: DsText.tabletTitle.copyWith(color: c.ink)),
                  ),
                  const SizedBox(height: 4),
                  Text(role, style: DsText.body.copyWith(color: c.muted)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            DsIconButton(
              icon: Symbols.more_vert_rounded,
              tooltip: s.cmMore,
              onPressed: () => CommitteeNav.about(context, committee),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const CommitteeActingNote(),
        const SizedBox(height: 6),
        CommitteeNextCard(view: view, wide: true),
        const SizedBox(height: 22),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: CommitteeRows(view: view, withMembers: false)),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _membersCard(context),
                  const SizedBox(height: 20),
                  _yearCard(context),
                  if (view.lead) ...[
                    const SizedBox(height: 20),
                    DsSection(
                      title: s.cmLeadTools,
                      gap: 10,
                      child: CommitteeLeadTools(view: view),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _membersCard(BuildContext context) {
    final s = S.of(context);
    final members = view.committee.members;
    return DsCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DsLabel(s.cmMembersRow),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in members.take(12))
                Tooltip(
                  message: m.party.name,
                  child: DsAvatar(name: m.party.name, photoUrl: m.party.personalPhoto),
                ),
            ],
          ),
          const SizedBox(height: 14),
          DsLink(label: s.cmAllMembers, onTap: () => CommitteeNav.members(context, view.committee)),
        ],
      ),
    );
  }

  Widget _yearCard(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final stats = [
      (view.meetingsThisYear, s.cmStatMeetings),
      (view.decisionsThisYear, s.cmStatDecisions),
      (view.openTasks, s.cmStatTasks),
    ];
    return DsCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DsLabel(s.cmThisYear),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final (value, label) in stats)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$value',
                        style: DsText.stat.copyWith(fontSize: 24, color: c.ink, fontFeatures: DsText.tabular),
                      ),
                      Text(
                        label,
                        style: DsText.small.copyWith(color: c.muted, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

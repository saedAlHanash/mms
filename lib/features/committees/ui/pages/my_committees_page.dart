import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/home/ui/widgets/home_cards.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// My Committees (S3 list): the band with the count and this month's
/// meetings, role filters with counts, then a card per committee like on
/// Home. Pull down to refresh.
class MyCommitteesPage extends StatefulWidget {
  const MyCommitteesPage({super.key});

  @override
  State<MyCommitteesPage> createState() => _MyCommitteesPageState();
}

class _MyCommitteesPageState extends State<MyCommitteesPage> {
  /// Null shows every committee.
  MembershipType? _role;

  static const _roles = [MembershipType.chair, MembershipType.secretary, MembershipType.member];

  void _refresh() {
    context.read<MyCommitteesCubit>().getData(newData: true);
    context.read<MeetingsCubit>().getData(newData: true);
  }

  /// Guests count with members.
  bool _matches(Committee item, MembershipType role) {
    final mine = item.member.membershipType;
    return role == MembershipType.member ? mine == MembershipType.member || mine == MembershipType.guest : mine == role;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
        builder: (context, committeesState) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
          builder: (context, meetingsState) {
            final all = committeesState.result;
            final data = CommitteeMeetings(meetingsState.result);
            final firstLoad = committeesState.loading && all.isEmpty;
            final shown = _role == null ? all : all.where((e) => _matches(e, _role!)).toList();
            return RefreshWidget(
              onRefresh: _refresh,
              isLoading: committeesState.loading || meetingsState.loading,
              child: ListView(
                padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 24),
                children: [
                  _band(all, data),
                  const SizedBox(height: 16),
                  if (firstLoad)
                    for (var i = 0; i < 3; i++) const _SkeletonCard()
                  else if (all.isEmpty)
                    McEmpty(
                      icon: Symbols.groups_rounded,
                      title: S.of(context).homeEmptyTitle,
                      text: S.of(context).noCommitteesDescription,
                      actionText: S.of(context).homeRefresh,
                      onAction: _refresh,
                    )
                  else if (shown.isEmpty)
                    McEmpty(icon: Symbols.filter_alt_off_rounded, title: S.of(context).cmtNoneInFilter, tone: McTone.muted)
                  else ...[
                    for (var i = 0; i < shown.length; i++)
                      Padding(
                        key: ValueKey(shown[i].id),
                        padding: EdgeInsets.fromLTRB(McLayout.gutter(context), 0, McLayout.gutter(context), 12),
                        child: McRise(step: i, child: _card(data, shown[i])),
                      ),
                    McRise(step: shown.length + 1, child: _hint()),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _band(List<Committee> all, CommitteeMeetings data) {
    final s = S.of(context);
    final month = data.thisMonth(all.map((e) => e.id).toSet());
    return McHeroBand(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 6, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(
            title: s.homeMyCommittees,
            subtitle: all.isEmpty ? null : '${s.committeesCount(all.length)} · ${s.cmtMeetingsMonth(month)}',
            actions: [
              BlocBuilder<NotificationsCubit, NotificationsInitial>(
                builder: (context, state) => McGlassButton(
                  icon: Symbols.notifications_rounded,
                  tooltip: s.notifications,
                  badge: state.unreadCount,
                  onTap: () => context.pushNamed(RouteName.notifications),
                ),
              ),
            ],
          ),
          if (all.isNotEmpty) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: [
                CommitteeGlassChip(
                  label: s.cmtAll,
                  count: all.length,
                  on: _role == null,
                  onTap: () => setState(() => _role = null),
                ),
                for (final role in _roles)
                  CommitteeGlassChip(
                    label: role.name,
                    count: all.where((e) => _matches(e, role)).length,
                    on: _role == role,
                    onTap: () => setState(() => _role = role),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _card(CommitteeMeetings data, Committee item) {
    final year = data.year(item.id);
    return HomeCommitteeCard(
      name: item.name,
      role: item.member.membershipType,
      members: item.members.length,
      tone: committeeTone(item.member.membershipType),
      held: year.$1,
      total: year.$2,
      next: data.next(item.id),
      onTap: () {
        AppProvider.setCommittee = item;
        context.pushNamed(RouteName.committeePage, queryParameters: {RouteParam.id: item.id});
      },
    );
  }

  Widget _hint() {
    final c = context.mc;
    return Padding(
      padding: EdgeInsets.fromLTRB(McLayout.gutter(context), 4, McLayout.gutter(context), 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          McIcon(Symbols.swipe_down_rounded, size: 17, color: c.faint),
          const SizedBox(width: 6),
          DrawableText(text: S.of(context).cmtPullHint, size: 12, color: c.faint),
        ],
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(McLayout.gutter(context), 0, McLayout.gutter(context), 12),
      child: McCard(
        roomy: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                McSkel(width: 46, height: 46, radius: 14),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [McSkel(width: 170, height: 14), SizedBox(height: 8), McSkel(width: 110, height: 11)],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            McSkel(height: 10, radius: 99),
            SizedBox(height: 10),
            McSkel(width: 140, height: 11),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/committees/bloc/committee_cubit/committee_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_detail.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/generated/l10n.dart';

/// The committee (N8): its name and the user's role, the next meeting, the
/// lead tools for the chair and secretary, then the committee's rows. A
/// member sees their attendance this year at the bottom. Pull down to
/// refresh.
class CommitteePage extends StatelessWidget {
  const CommitteePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<CommitteeCubit, CommitteeInitial>(
      builder: (context, state) {
        final item = state.result;
        final loading = state.loading && item.id.isEmpty;
        return Scaffold(
          backgroundColor: context.ds.bg,
          appBar: DsTopBar(
            actions: [
              if (!loading)
                DsIconButton(
                  icon: Symbols.more_vert_rounded,
                  tooltip: s.cmMore,
                  onPressed: () => CommitteeNav.about(context, item),
                ),
            ],
          ),
          body: loading
              ? const _Skeleton()
              : BlocBuilder<MeetingsCubit, MeetingsInitial>(
                  builder: (context, meetings) => RefreshWidget(
                    isLoading: state.loading,
                    onRefresh: () {
                      context.read<DelegationsCubit>().getData();
                      context.read<CirculationsCubit>().getData();
                      context.read<MeetingsCubit>().getData(newData: true);
                      context.read<CommitteeCubit>().getData(newData: true);
                    },
                    child: CommitteeBody(view: CommitteeView(item, meetings.result)),
                  ),
                ),
        );
      },
    );
  }
}

/// The phone committee screen under its top bar.
class CommitteeBody extends StatelessWidget {
  const CommitteeBody({super.key, required this.view});

  final CommitteeView view;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final committee = view.committee;
    final (came, of) = view.myAttendance;
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.paddingOf(context).bottom + 24),
      children: [
        Semantics(
          header: true,
          child: Text(committee.name, style: DsText.screenTitle.copyWith(color: c.ink)),
        ),
        const SizedBox(height: 4),
        Text(
          '${view.youAre(s)} · ${s.cmMembers(committee.members.length)}',
          style: DsText.body.copyWith(color: c.muted),
        ),
        const _ActingGap(),
        const SizedBox(height: 20),
        CommitteeNextCard(view: view),
        if (view.lead) ...[
          const SizedBox(height: 20),
          DsSection(
            title: s.cmLeadTools,
            gap: 10,
            child: CommitteeLeadTools(view: view),
          ),
          const SizedBox(height: 20),
          DsSection(
            title: s.cmCommittee,
            gap: 10,
            child: CommitteeRows(view: view),
          ),
        ] else ...[
          const SizedBox(height: 20),
          CommitteeRows(view: view),
          const SizedBox(height: 20),
          Text(
            of == 0 ? s.cmYearNone : s.cmYearAttendance('$came', of),
            textAlign: TextAlign.center,
            style: DsText.rowDetail.copyWith(color: c.muted),
          ),
        ],
      ],
    );
  }
}

/// The "acting as" note with its gap, only when there is one.
class _ActingGap extends StatelessWidget {
  const _ActingGap();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      buildWhen: (a, b) => (a.actingAs == null) != (b.actingAs == null),
      builder: (context, state) {
        if (state.actingAs == null) return const SizedBox.shrink();
        return const Padding(padding: EdgeInsets.only(top: 16), child: CommitteeActingNote());
      },
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      children: const [
        Align(alignment: AlignmentDirectional.centerStart, child: DsSkeleton(width: 220, height: 26)),
        SizedBox(height: 10),
        Align(alignment: AlignmentDirectional.centerStart, child: DsSkeleton(width: 180)),
        SizedBox(height: 24),
        DsSkeleton(height: 84, radius: 16),
        SizedBox(height: 20),
        DsSkeleton(height: 300, radius: 16),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/features/sub_committee/bloc/recommendations_cubit/recommendations_cubit.dart';
import 'package:mms/features/sub_committee/ui/widgets/recommendations_screen.dart';
import 'package:mms/router/go_router.dart';

/// A committee's recommendations. [isLead] raises, answers and withdraws.
class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key, required this.isLead});

  final bool isLead;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RecommendationsCubit>();
    return BlocBuilder<RecommendationsCubit, RecommendationsInitial>(
      builder: (context, state) => RecommendationsScreen(
        state: state,
        isLead: isLead,
        onRefresh: cubit.getData,
        actions: RecommendationsActions(
          onRaise: (title, body) => cubit.raise(title: title, body: body),
          onRespond: (item, {required accept, required note}) => cubit.respond(item.id, approve: accept, note: note),
          onWithdraw: (item) => cubit.withdraw(item.id),
          onOpenCommittee: (id) => context.pushNamed(RouteName.committeePage, queryParameters: {RouteParam.id: id}),
        ),
      ),
    );
  }
}

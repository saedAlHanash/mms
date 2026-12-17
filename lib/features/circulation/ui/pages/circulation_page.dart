import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/features/circulation/bloc/circulation_cubit/circulation_cubit.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_view.dart';
import 'package:mms/router/go_router.dart';

/// One decision by circulation on its own page, opened from the committee's
/// list ([fromList]) or a notification.
class CirculationPage extends StatelessWidget {
  const CirculationPage({super.key, this.committeeName = '', this.fromList = false});

  final String committeeName;
  final bool fromList;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CirculationCubit>();
    return BlocBuilder<CirculationCubit, CirculationInitial>(
      builder: (context, state) => CirculationView(
        state: state,
        committeeName: committeeName,
        onRefresh: cubit.getData,
        onOpenFile: cubit.openAttachment,
        onVote: (choice, reason) async => await cubit.vote(choice, reason: reason) != null,
        onHome: () => context.goNamed(RouteName.home),
        onAll: fromList
            ? () => Navigator.of(context).pop()
            : () => context.pushReplacementNamed(
                RouteName.circulations,
                queryParameters: {RouteParam.id: state.result.committeeId, RouteParam.name: committeeName},
              ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/features/circulation/bloc/circulation_cubit/circulation_cubit.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_view.dart';
import 'package:mms/features/circulation/ui/widgets/circulations_screen.dart';
import 'package:mms/router/go_router.dart';

/// A committee's decisions by circulation: phones open one on its own page,
/// tablets vote beside the list.
class CirculationsPage extends StatelessWidget {
  const CirculationsPage({super.key, this.committeeName = ''});

  final String committeeName;

  Future<void> _open(BuildContext context, Circulation item) async {
    final cubit = context.read<CirculationsCubit>();
    await context.pushNamed(
      RouteName.circulation,
      queryParameters: {RouteParam.id: item.id, RouteParam.name: committeeName, 'list': '1'},
    );
    // A vote may have changed it.
    if (!cubit.isClosed) cubit.getData();
  }

  Widget _pane(BuildContext context, Circulation item) => BlocProvider(
    create: (_) => sl<CirculationCubit>()..getData(id: item.id),
    child: BlocBuilder<CirculationCubit, CirculationInitial>(
      builder: (context, state) {
        final cubit = context.read<CirculationCubit>();
        return CirculationView(
          pane: true,
          state: state,
          committeeName: committeeName,
          onRefresh: cubit.getData,
          onOpenFile: cubit.openAttachment,
          onVote: (choice, reason) async {
            final list = context.read<CirculationsCubit>();
            final updated = await cubit.vote(choice, reason: reason);
            if (updated == null) return false;
            if (!list.isClosed) list.replace(updated);
            return true;
          },
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CirculationsCubit>();
    return BlocBuilder<CirculationsCubit, CirculationsInitial>(
      builder: (context, state) => CirculationsScreen(
        state: state,
        committeeName: committeeName,
        onRefresh: cubit.getData,
        onLoadMore: cubit.loadMore,
        onOpen: (item) => _open(context, item),
        paneBuilder: _pane,
      ),
    );
  }
}

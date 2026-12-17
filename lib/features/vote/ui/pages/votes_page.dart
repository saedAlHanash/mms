import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/poll/bloc/option_voters_cubit/option_voters_cubit.dart';
import 'package:mms/features/vote/bloc/create_vote_cubit/create_vote_cubit.dart';
import 'package:mms/features/vote/data/request/create_vote_request.dart';
import 'package:mms/features/vote/ui/widgets/votes_screen.dart';
import 'package:mms/generated/l10n.dart';

/// The meeting's votes: sends a vote (or changes it while the poll is open)
/// and reloads the meeting. [pollId] opens that vote straight away.
class VotesPage extends StatelessWidget {
  const VotesPage({super.key, this.pollId});

  final String? pollId;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateVoteCubit, CreateVoteInitial>(
      listenWhen: (p, n) => p.statuses != n.statuses && n.statuses == CubitStatuses.done,
      listener: (context, state) {
        HapticFeedback.mediumImpact();
        DsToast.show(context, S.of(context).vtRecorded);
        context.read<MeetingCubit>().getData(newData: true);
      },
      child: BlocBuilder<CreateVoteCubit, CreateVoteInitial>(
        builder: (context, vote) => BlocBuilder<MeetingCubit, MeetingInitial>(
          builder: (context, state) => VotesScreen(
            meeting: state.result,
            loading: state.loading,
            initialId: pollId,
            sendingPollId: vote.statuses == CubitStatuses.loading ? vote.mRequest.pollId : null,
            createVoters: () => sl<OptionVotersCubit>(),
            onRefresh: () => context.read<MeetingCubit>().getData(newData: true),
            onVote: (poll, option, reason) => context.read<CreateVoteCubit>().createVote(
              request: CreateVoteRequest(
                pollId: poll.id,
                pollOptionId: option.id,
                id: poll.meOptionVote?.voteId,
                reason: reason,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

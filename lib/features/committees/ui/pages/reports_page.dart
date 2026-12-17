import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/annual_report/bloc/annual_report_cubit/annual_report_cubit.dart';
import 'package:mms/features/committees/ui/widgets/reports_screen.dart';
import 'package:mms/features/compliance/bloc/compliance_cubit/compliance_cubit.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/workload/bloc/workload_cubit/workload_cubit.dart';
import 'package:mms/features/workload/data/response/workload_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// A committee's attendance, workload and (for the leads) annual report.
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key, required this.lead, required this.tab, this.committeeName = ''});

  /// Chairs the committee or is its secretary: the annual report is theirs.
  final bool lead;
  final ReportTab tab;
  final String committeeName;

  void _meeting(BuildContext context, String id) =>
      context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: id});

  void _memberTasks(BuildContext context, WorkloadRow row) {
    final cubit = context.read<WorkloadCubit>()..getTasks(row.partyId);
    final s = S.of(context);
    showDsSheet<void>(
      context: context,
      title: row.isMe ? s.myTasks : s.tasksOf(row.name),
      builder: (sheet) => BlocBuilder<WorkloadCubit, WorkloadInitial>(
        bloc: cubit,
        builder: (_, state) => ReportTasks(
          state: state,
          partyId: row.partyId,
          mine: row.isMe,
          onRetry: () => cubit.getTasks(row.partyId),
          onOpenMeeting: (id) {
            Navigator.pop(sheet);
            _meeting(context, id);
          },
        ),
      ),
    );
  }

  /// A member's own tasks are part of their report.
  void _loadMine(BuildContext context, WorkloadInitial state) {
    if (!lead && state.result.onlyMine) {
      context.read<WorkloadCubit>().getTasks(state.result.members.first.partyId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WorkloadCubit, WorkloadInitial>(
      listenWhen: (p, n) => p.statuses != n.statuses && n.statuses == CubitStatuses.done,
      listener: _loadMine,
      builder: (context, workload) => BlocBuilder<ComplianceCubit, ComplianceInitial>(
        builder: (context, compliance) => BlocBuilder<MeetingsCubit, MeetingsInitial>(
          builder: (context, meetings) {
            Widget screen(AnnualReportInitial? annual) => ReportsScreen(
              committeeName: committeeName,
              lead: lead,
              initialTab: tab,
              compliance: compliance,
              workload: workload,
              annual: annual,
              myMeetings: MyMeeting.of(
                meetings.result,
                committeeId: compliance.committeeId,
                year: compliance.year,
              ),
              actions: ReportsActions(
                onYear: (year) {
                  context.read<ComplianceCubit>().getData(year: year);
                  if (lead) context.read<AnnualReportCubit>().getData(year: year);
                },
                onRefresh: () => Future.wait([
                  context.read<ComplianceCubit>().getData(),
                  context.read<WorkloadCubit>().getData(),
                  if (lead) context.read<AnnualReportCubit>().getData(),
                ]),
                onMemberTasks: (row) => _memberTasks(context, row),
                onOpenMeeting: (id) => _meeting(context, id),
                onOpenCirculation: (id) => context.pushNamed(
                  RouteName.circulation,
                  queryParameters: {RouteParam.id: id, RouteParam.name: committeeName},
                ),
              ),
            );
            if (!lead) return screen(null);
            return BlocBuilder<AnnualReportCubit, AnnualReportInitial>(builder: (_, annual) => screen(annual));
          },
        ),
      ),
    );
  }
}

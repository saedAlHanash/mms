import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/features/notification/ui/widgets/notifications_screen.dart';
import 'package:mms/services/firebase_service.dart';
import 'package:mms/services/notification_open_service.dart';

/// The notifications. What was new keeps its dot while the page is open;
/// "Mark all as seen", or leaving the page, marks everything as seen.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late final _cubit = context.read<NotificationsCubit>();

  @override
  void initState() {
    super.initState();
    // Read now: [dispose] can't look it up.
    _cubit;
  }

  @override
  void dispose() {
    if (!_cubit.isClosed) _cubit.markAllAsRead();
    super.dispose();
  }

  /// The meeting or committee behind a notification, from what's loaded.
  NotificationSubject? _subject(BuildContext context, String target) {
    final committees = context.read<MyCommitteesCubit>().state.result;
    final id = target.startsWith(committeeTargetPrefix)
        ? target.substring(committeeTargetPrefix.length)
        : target.startsWith(itemTargetPrefix)
        ? target.substring(itemTargetPrefix.length)
        : '';
    final committee = committees.firstWhereOrNull((e) => e.id == id);
    if (committee != null) return NotificationSubject(icon: Symbols.groups_rounded, title: committee.name);

    final meeting = context.read<MeetingsCubit>().state.result.firstWhereOrNull((e) => e.id == target);
    if (meeting == null) return null;
    final name = committees.firstWhereOrNull((e) => e.id == meeting.committeeId)?.name ?? '';
    final lang = Localizations.localeOf(context).languageCode;
    final from = meeting.fromDate?.toLocal();
    return NotificationSubject(
      icon: Symbols.event_rounded,
      title: meeting.title.isEmpty ? name : meeting.title,
      detail: joinParts([
        if (meeting.title.isNotEmpty) name,
        if (from != null) homeDate(from, lang == 'ar' ? 'EEEE d MMMM' : 'EEE d MMM', lang),
        homeTimeRange(meeting),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<NotificationsCubit, NotificationsInitial>(
    builder: (context, state) => NotificationsScreen(
      state: state,
      onRefresh: () => _cubit.getData(newData: true),
      onMarkAll: _cubit.markAllAsRead,
      onOpen: NotificationOpenService.open,
      subjectOf: (target) => _subject(context, target),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/hijri.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/generated/l10n.dart';

/// Which meeting card Home shows.
enum HomeCardKind { live, today, upcoming }

/// One line of "Needs you": an open vote or an unfinished task.
class HomeTask {
  const HomeTask({required this.icon, required this.title, required this.sub, required this.meetingId});

  final IconData icon;
  final String title;
  final String sub;
  final String meetingId;
}

/// What Home shows, worked out from the meetings and committees already
/// loaded for the user.
class HomeData {
  HomeData({required this.committees, required List<Meeting> meetings, required this.myId, DateTime? now})
    : meetings = meetings.where((m) => m.status != MeetingStatus.canceled).toList(),
      now = now ?? DateTime.now();

  final List<Committee> committees;
  final List<Meeting> meetings;
  final String myId;
  final DateTime now;

  static const _open = {MeetingStatus.planned, MeetingStatus.scheduled};

  bool _sameDay(DateTime? d) => d != null && DateUtils.isSameDay(d.toLocal(), now);

  /// The meeting the card shows: the one running now, else the next one
  /// today, else the next one after today.
  (Meeting, HomeCardKind)? get nextMeeting {
    final live = meetings.where((m) => m.status == MeetingStatus.running).firstOrNull;
    if (live != null) return (live, HomeCardKind.live);
    final ahead = _ahead;
    if (ahead.isEmpty) return null;
    final first = ahead.first;
    return (first, _sameDay(first.fromDate) ? HomeCardKind.today : HomeCardKind.upcoming);
  }

  List<Meeting> get _ahead =>
      meetings
          .where((m) => _open.contains(m.status) && m.fromDate != null)
          .where((m) => (m.toDate ?? m.fromDate!).toLocal().isAfter(now))
          .toList()
        ..sort((a, b) => a.fromDate!.compareTo(b.fromDate!));

  /// Meetings from today through the next six days, running ones included.
  List<Meeting> get week {
    final start = DateUtils.dateOnly(now);
    final end = start.add(const Duration(days: 7));
    return meetings.where((m) {
      final from = m.fromDate?.toLocal();
      if (from == null || from.isBefore(start) || !from.isBefore(end)) return false;
      return m.status == MeetingStatus.running || _open.contains(m.status);
    }).toList()..sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
  }

  /// Open votes and the user's unfinished tasks.
  List<HomeTask> tasks(S s, String lang) {
    final list = <HomeTask>[];
    for (final m in meetings) {
      if (m.status == MeetingStatus.archived) continue;
      final votes = m.polls.where((p) => p.status == PollStatus.open).length;
      if (votes > 0) {
        list.add(
          HomeTask(
            icon: Symbols.how_to_vote_rounded,
            title: s.hmVotesOpen(votes),
            sub: [m.title, m.committeeName].where((e) => e.isNotEmpty).join(' · '),
            meetingId: m.id,
          ),
        );
      }
    }
    for (final m in meetings) {
      for (final t in m.tasks) {
        final status = MeetingTaskStatus.fromIndex(t.taskStatus);
        if (status != MeetingTaskStatus.onHold && status != MeetingTaskStatus.inProgress) continue;
        if (!t.memberTasks.any((e) => e.party?.id == myId)) continue;
        final due = t.dueDate?.toLocal();
        list.add(
          HomeTask(
            icon: Symbols.task_alt_rounded,
            title: t.name.isNotEmpty ? t.name : t.description,
            sub: [
              t.meetingName.isNotEmpty ? t.meetingName : m.title,
              due == null ? s.hmNoDue : s.hmTaskBy(homeDate(due, 'd MMM', lang)),
            ].where((e) => e.isNotEmpty).join(' · '),
            meetingId: m.id,
          ),
        );
      }
    }
    return list;
  }
}

/// A date in [pattern] with Latin digits, as the design shows them.
String homeDate(DateTime date, String pattern, String lang) => DsDigits.latin(DateFormat(pattern, lang).format(date));

/// "10:00 – 12:00", or just the start.
String homeTimeRange(Meeting m) {
  final from = m.fromDate?.toLocal();
  final to = m.toDate?.toLocal();
  return [if (from != null) homeDate(from, 'HH:mm', 'en'), if (to != null) homeDate(to, 'HH:mm', 'en')].join(' – ');
}

/// Today with the Hijri day: "Mon 30 Nov · 19 Jumada II 1448"; [long]
/// spells out the weekday, month and year (tablets).
String homeToday(DateTime now, String lang, {bool long = false}) {
  final h = Hijri.fromDate(now);
  final greg = homeDate(now, long ? 'EEEE d MMMM y' : 'EEE d MMM', lang);
  return '$greg · ${h.day} ${h.monthName(lang)} ${h.year}';
}

/// Where the meeting happens: the committee and the room.
String homeMeetingPlace(Meeting m) {
  final place = m.location.address.isNotEmpty ? m.location.address : m.meetingPlace;
  return [m.committeeName, place].where((e) => e.isNotEmpty).join(' · ');
}

/// Check in is for meetings in a room; online meetings are joined.
bool homeCanCheckIn(Meeting m) => m.mode != MeetingMode.online;

bool homeCanJoin(Meeting m) => m.mode == MeetingMode.online || m.mode == MeetingMode.hybrid;

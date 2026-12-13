import 'package:flutter/material.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';

/// Joins [parts] with " · ", each isolated so Arabic and Latin parts keep
/// their order in either direction.
String joinParts(Iterable<String> parts) => parts.where((e) => e.isNotEmpty).map((e) => '\u2068$e\u2069').join(' · ');

/// What the committee screens (N3, N8, TN3) show about one committee, read
/// from the committee and the meetings already loaded for Home.
class CommitteeView {
  CommitteeView(this.committee, List<Meeting> meetings, {DateTime? now})
    : now = now ?? DateTime.now(),
      meetings = meetings.where((m) => m.committeeId == committee.id && m.status != MeetingStatus.canceled).toList();

  final Committee committee;
  final List<Meeting> meetings;
  final DateTime now;

  static const _upcoming = {MeetingStatus.planned, MeetingStatus.scheduled, MeetingStatus.postponed};

  MembershipType get role => committee.member.membershipType;

  bool get lead => role.isLead;

  /// The meeting running now, or the next one still to come.
  Meeting? get next {
    final live = meetings.where((m) => m.status == MeetingStatus.running).firstOrNull;
    if (live != null) return live;
    final list =
        meetings
            .where((m) => _upcoming.contains(m.status) && (m.toDate ?? m.fromDate)?.toLocal().isAfter(now) == true)
            .toList()
          ..sort((a, b) => a.fromDate!.compareTo(b.fromDate!));
    return list.firstOrNull;
  }

  Iterable<Meeting> get thisYear => meetings.where((m) => m.fromDate?.toLocal().year == now.year);

  static bool _held(Meeting m) => m.status == MeetingStatus.completed || m.status == MeetingStatus.archived;

  int get meetingsThisYear => thisYear.length;

  int get decisionsThisYear => thisYear.fold(0, (sum, m) => sum + m.decisions.length);

  /// Tasks from this committee's meetings still on hold or in progress.
  int get openTasks => meetings.fold(0, (sum, m) {
    return sum +
        m.tasks.where((t) {
          final status = MeetingTaskStatus.fromIndex(t.taskStatus);
          return status == MeetingTaskStatus.onHold || status == MeetingTaskStatus.inProgress;
        }).length;
  });

  /// The user's attendance at this year's held meetings: (attended, invited to).
  (int, int) get myAttendance {
    final myId = AppProvider.getParty.id;
    var came = 0, of = 0;
    for (final m in thisYear.where(_held)) {
      final me = m.attendeesList.where((a) => a.partyId == myId).firstOrNull;
      if (me == null) continue;
      of++;
      if (me.hasAttended) came++;
    }
    return (came, of);
  }

  /// The chair, when it is someone else.
  Member? get chair => committee.members.where((m) => m.membershipType == MembershipType.chair).firstOrNull;

  /// "Member · 9 members".
  String meta(S s) => '${role.name} · ${s.cmMembers(committee.members.length)}';

  /// "You are a member" / "You chair this committee" …
  String youAre(S s) => switch (role) {
    MembershipType.chair => s.cmYouChair,
    MembershipType.secretary => s.cmYouSecretary,
    MembershipType.guest => s.cmYouGuest,
    MembershipType.member => s.cmYouMember,
  };

  /// When the next meeting is: "Today, 10:00" or "Tue 8 Dec, 12:00".
  String? nextWhen(S s, String lang) {
    final from = next?.fromDate?.toLocal();
    if (from == null) return null;
    final time = homeDate(from, 'HH:mm', 'en');
    if (DateUtils.isSameDay(from, now)) return s.cmToday(time);
    return s.cmDateTime(homeDate(from, lang == 'ar' ? 'EEEE d MMMM' : 'EEE d MMM', lang), time);
  }

  /// The next meeting's day and time: "Today · 10:00 – 12:00".
  String nextDetail(S s, String lang) {
    final m = next;
    final from = m?.fromDate?.toLocal();
    if (m == null || from == null) return s.cmNoneSub;
    final day = DateUtils.isSameDay(from, now)
        ? s.cmTodayWord
        : homeDate(from, lang == 'ar' ? 'EEEE d MMMM' : 'EEE d MMM', lang);
    final place = m.location.address.isNotEmpty ? m.location.address : m.meetingPlace;
    return joinParts([day, homeTimeRange(m), place]);
  }
}

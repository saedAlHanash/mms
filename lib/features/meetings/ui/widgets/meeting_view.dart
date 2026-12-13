import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/poll/data/response/poll_response.dart';
import 'package:mms/generated/l10n.dart';

/// Tone, icon and short label of a meeting's state ("Today", "Live now").
(McTone, IconData, String) meetingStatusChip(BuildContext context, Meeting m, DateTime now) {
  final s = S.of(context);
  final from = m.fromDate?.toLocal();
  return switch (m.status) {
    MeetingStatus.running => (McTone.ok, Symbols.radio_button_checked_rounded, s.mtLive),
    MeetingStatus.completed || MeetingStatus.archived => (McTone.ok, Symbols.task_alt_rounded, m.status.realName),
    MeetingStatus.canceled => (McTone.bad, Symbols.cancel_rounded, m.status.realName),
    MeetingStatus.postponed => (McTone.warn, Symbols.update_rounded, m.status.realName),
    _ when from != null && DateUtils.isSameDay(from, now) => (McTone.p, Symbols.today_rounded, s.mtToday),
    _ when from != null && DateUtils.isSameDay(from, now.add(const Duration(days: 1))) => (
      McTone.p,
      Symbols.event_upcoming_rounded,
      s.mtTomorrow,
    ),
    _ => (McTone.p, Symbols.event_rounded, m.status.realName),
  };
}

bool meetingIsDone(Meeting m) => m.status == MeetingStatus.completed || m.status == MeetingStatus.archived;

/// The pill above the title: "Starts in 25 min", "Live now", "Ended · 1 h 52 min"…
class MeetingPillData {
  const MeetingPillData(this.label, this.icon, {this.live = false, this.muted = false});

  final String label;
  final IconData icon;
  final bool live;
  final bool muted;
}

MeetingPillData meetingPill(BuildContext context, Meeting m, DateTime now) {
  final s = S.of(context);
  final from = m.fromDate?.toLocal();
  final to = m.toDate?.toLocal();
  switch (m.status) {
    case MeetingStatus.running:
      return MeetingPillData(s.mgLive, Symbols.radio_button_checked_rounded, live: true);
    case MeetingStatus.completed || MeetingStatus.archived:
      final length = from != null && to != null && to.isAfter(from) ? to.difference(from) : null;
      return MeetingPillData(
        length == null ? s.mgEnded : s.mgEndedFor(meetingDuration(context, length)),
        Symbols.check_circle_rounded,
        muted: true,
      );
    case MeetingStatus.canceled:
      return MeetingPillData(m.status.realName, Symbols.event_busy_rounded, muted: true);
    case MeetingStatus.postponed:
      return MeetingPillData(m.status.realName, Symbols.update_rounded, muted: true);
    default:
      if (from == null) return MeetingPillData(m.status.realName, Symbols.schedule_rounded);
      final left = from.difference(now);
      if (left.inMinutes < 1) return MeetingPillData(s.mgStartingNow, Symbols.schedule_rounded);
      if (left.inMinutes < 60) return MeetingPillData(s.mgStartsInMin(left.inMinutes), Symbols.schedule_rounded);
      if (left.inHours < 24) return MeetingPillData(s.mgStartsInHours(left.inHours), Symbols.schedule_rounded);
      final days = DateUtils.dateOnly(from).difference(DateUtils.dateOnly(now)).inDays;
      return MeetingPillData(s.mgStartsInDays(days), Symbols.schedule_rounded);
  }
}

/// "1 h 52 min", "45 min", "2 h".
String meetingDuration(BuildContext context, Duration d) {
  final s = S.of(context);
  final h = d.inHours;
  final m = d.inMinutes % 60;
  if (h == 0) return s.mgDurM(m);
  if (m == 0) return s.mgDurH(h);
  return s.mgDurHM(h, m);
}

/// "Mon 30 Nov · 10:00 – 12:00"; a meeting over several days names both days.
String meetingWhen(Meeting m, String lang) {
  final from = m.fromDate?.toLocal();
  final to = m.toDate?.toLocal();
  if (from == null) return '';
  final day = homeDate(from, 'EEE d MMM', lang);
  if (to != null && !DateUtils.isSameDay(from, to)) {
    final a = homeDate(from, 'HH:mm', 'en');
    final b = '${homeDate(to, 'EEE d MMM', lang)} ${homeDate(to, 'HH:mm', 'en')}';
    return '$day \u2066$a\u2069 – $b';
  }
  return '$day · \u2066${homeTimeRange(m)}\u2069';
}

/// The room, or the address.
String meetingPlace(Meeting m) => m.location.address.isNotEmpty ? m.location.address : m.meetingPlace;

/// "Hybrid · in the room and online".
String meetingModeLabel(BuildContext context, MeetingMode? mode) {
  final s = S.of(context);
  return switch (mode) {
    MeetingMode.inPerson => s.mgModeInPerson,
    MeetingMode.online => s.mgModeOnline,
    MeetingMode.hybrid => s.mgModeHybrid,
    null => '',
  };
}

IconData meetingModeIcon(MeetingMode? mode) => switch (mode) {
  MeetingMode.online => Symbols.videocam_rounded,
  MeetingMode.inPerson => Symbols.location_on_rounded,
  _ => Symbols.devices_rounded,
};

/// How many came, out of how many were invited.
(int, int) meetingAttendance(Meeting m) =>
    (m.attendeesList.where((e) => e.hasAttended || e.checkedInAt != null).length, m.attendeesList.length);

/// Votes the user can see (drafts are for the chair and the secretary).
List<Poll> meetingPolls(Meeting m) {
  final lead = m.callerMembershipType?.isLead ?? false;
  return m.polls.where((e) => lead || e.status != PollStatus.pending).toList();
}

/// The user's own apology for this meeting, if any.
AbsenceStatus? meetingMyAbsence(Meeting m) {
  final me = AppProvider.getParty.id;
  final mine = m.absenceRequests.where((e) => e.party?.id == me).lastOrNull;
  return mine?.absenceStatus ?? (m.hasRequestAbsence ? AbsenceStatus.pending : null);
}

/// A person on the meeting's list, with what the People tab says about them.
class MeetingPerson {
  const MeetingPerson({
    required this.id,
    required this.name,
    required this.role,
    required this.status,
    required this.me,
    this.statusTone = DsTone.neutral,
    this.guest = false,
    this.company = '',
  });

  final String id;
  final String name;
  final MembershipType? role;

  /// "Checked in", "Excused", "Attended online"… (empty when nothing is known).
  final String status;
  final DsTone statusTone;
  final bool me;
  final bool guest;
  final String company;

  IconData get icon => guest
      ? Symbols.person_add_rounded
      : switch (role) {
          MembershipType.chair => Symbols.star_rounded,
          MembershipType.secretary => Symbols.edit_note_rounded,
          _ => Symbols.person_rounded,
        };

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first).toUpperCase();
  }
}

/// The invited people (the chair and the secretary first), then the guests.
/// Roles come from the committee, as the meeting has none.
List<MeetingPerson> meetingPeople(BuildContext context, Meeting m, Committee? committee) {
  final s = S.of(context);
  final done = meetingIsDone(m);
  final running = m.status == MeetingStatus.running;
  final excused = {
    for (final a in m.absenceRequests)
      if (a.absenceStatus == AbsenceStatus.accepted && a.party != null) a.party!.id,
  };
  final asked = {
    for (final a in m.absenceRequests)
      if (a.absenceStatus == AbsenceStatus.pending && a.party != null) a.party!.id,
  };
  final roles = {for (final x in committee?.members ?? const []) x.partyId: x.membershipType};
  final myId = AppProvider.getParty.id;

  (String, DsTone) statusOf(String id, bool attended, DateTime? checkedInAt) {
    if (done) {
      if (checkedInAt != null) return (s.mgAttended, DsTone.primary);
      if (attended) {
        return (m.mode == MeetingMode.inPerson ? s.mgAttended : s.mgAttendedOnline, DsTone.primary);
      }
      if (excused.contains(id)) return (s.mgExcused, DsTone.warn);
      return (s.mgAbsent, DsTone.neutral);
    }
    if (checkedInAt != null) return (s.mgCheckedIn, DsTone.primary);
    if (running && attended) return (s.mgOnline, DsTone.primary);
    if (excused.contains(id)) return (s.mgExcused, DsTone.warn);
    if (asked.contains(id)) return (s.mgAskedExcuse, DsTone.neutral);
    return ('', DsTone.neutral);
  }

  final people = [
    for (final a in m.attendeesList)
      () {
        final (status, tone) = statusOf(a.partyId, a.hasAttended, a.checkedInAt);
        return MeetingPerson(
          id: a.partyId,
          name: a.fullName,
          role: roles[a.partyId],
          status: status,
          statusTone: tone,
          me: a.partyId == myId,
        );
      }(),
  ]..sort((a, b) => (a.role?.weight ?? 9).compareTo(b.role?.weight ?? 9));

  return [
    ...people,
    for (final g in m.guestsList)
      MeetingPerson(
        id: g.id,
        name: '${g.firstName} ${g.lastName}'.trim(),
        role: MembershipType.guest,
        status: s.mgGuest,
        guest: true,
        me: false,
        company: g.company,
      ),
    for (final g in m.guestSuggestions)
      MeetingPerson(
        id: g.id,
        name: '${g.firstName} ${g.lastName}'.trim(),
        role: MembershipType.guest,
        status: s.mgSuggestedGuest,
        guest: true,
        me: false,
        company: g.company,
      ),
  ];
}

/// "Member · you", "Chair", "Guest · Company".
String meetingPersonRole(BuildContext context, MeetingPerson p) {
  final s = S.of(context);
  final role = p.guest ? p.company : (p.role?.name ?? s.mgInvited);
  return [role, if (p.me) s.mgYou].where((e) => e.isNotEmpty).join(' · ');
}

/// A file's type ("PDF") from its name and mime.
String meetingFileType(Document d) {
  final media = d.media;
  final source = '${media?.mime ?? ''} ${media?.fileName ?? ''} ${d.name}'.toLowerCase();
  if (source.contains('pdf')) return 'PDF';
  if (source.contains('sheet') || source.contains('excel') || source.contains('.xls') || source.contains('.csv')) {
    return 'XLSX';
  }
  if (source.contains('presentation') || source.contains('powerpoint') || source.contains('.ppt')) return 'PPTX';
  if (source.contains('word') || source.contains('.doc')) return 'DOCX';
  if (source.contains('image') || source.contains('.png') || source.contains('.jp')) return 'IMG';
  return '';
}

String meetingFileName(Document d) => d.name.isNotEmpty ? d.name : (d.media?.originalFileName ?? '');

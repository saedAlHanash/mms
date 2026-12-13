import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/small_widgets.dart';
import 'package:mms/features/absence/ui/widgets/absence_requests_section.dart';
import 'package:mms/features/agenda_request/ui/widgets/agenda_requests_section.dart';
import 'package:mms/features/agenda_request/ui/widgets/review_requests_section.dart';
import 'package:mms/features/agendas/bloc/add_comment_cubit/add_comment_cubit.dart';
import 'package:mms/features/agendas/data/response/agendas_response.dart';
import 'package:mms/features/agendas/ui/widgets/comment_btn.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_code_entry.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/decision/ui/widgets/decisions_section.dart';
import 'package:mms/features/hall_service/ui/widgets/hall_services_section.dart';
import 'package:mms/features/interest/ui/widgets/interest_widgets.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/discussions_tree.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_pass.dart';
import 'package:mms/features/minutes/ui/widgets/minutes_section.dart';
import 'package:mms/features/poll/data/response/poll_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The meeting page's tabs (S5).
enum MeetingTab { agenda, people, files, votes, manage, decisions, minutes }

/// Before and during the meeting: agenda, people, files, votes and, for the
/// chair and the secretary, their tools. After it: decisions, minutes,
/// agenda, people (and the files when there are any).
List<MeetingTab> meetingTabsFor(Meeting m) {
  if (meetingIsDone(m)) {
    return [
      MeetingTab.decisions,
      if (MinutesSection.showsFor(m)) MeetingTab.minutes,
      MeetingTab.agenda,
      MeetingTab.people,
      if (m.documents.isNotEmpty || m.discussions.isNotEmpty) MeetingTab.files,
    ];
  }
  final manage =
      CheckInCodeEntry.showsFor(m) ||
      ReviewRequestsSection.showsFor(m) ||
      AbsenceRequestsSection.showsFor(m) ||
      HallServicesSection.showsFor(m);
  return [MeetingTab.agenda, MeetingTab.people, MeetingTab.files, MeetingTab.votes, if (manage) MeetingTab.manage];
}

McTabItem meetingTabItem(BuildContext context, Meeting m, MeetingTab tab) {
  final c = context.mc;
  final s = S.of(context);
  final done = meetingIsDone(m);
  return switch (tab) {
    MeetingTab.agenda => McTabItem(
      label: s.mtAgenda,
      icon: Symbols.view_timeline_rounded,
      color: done ? c.pIco : c.a,
      count: m.agendaItems.length,
    ),
    MeetingTab.people => McTabItem(
      label: s.mtPeople,
      icon: Symbols.groups_rounded,
      color: done ? c.s : c.pIco,
      count: m.attendeesList.length,
    ),
    MeetingTab.files => McTabItem(
      label: s.mtFiles,
      icon: Symbols.folder_copy_rounded,
      color: done ? c.a : c.s,
      count: m.documents.length,
    ),
    MeetingTab.votes => McTabItem(
      label: s.mtVotes,
      icon: Symbols.how_to_vote_rounded,
      color: c.ok,
      count: m.countPollsNotVotes,
    ),
    MeetingTab.manage => McTabItem(
      label: s.mtManageTab,
      icon: Symbols.tune_rounded,
      color: c.warn,
      count: m.absenceRequests.where((e) => e.absenceStatus == AbsenceStatus.pending).length,
    ),
    MeetingTab.decisions => McTabItem(
      label: s.mtDecisions,
      icon: Symbols.gavel_rounded,
      color: c.ok,
      count: m.decisions.length,
    ),
    MeetingTab.minutes => McTabItem(label: s.mtMinutes, icon: Symbols.contract_edit_rounded, color: c.a),
  };
}

/// The content under the tabs.
class MeetingTabPanel extends StatelessWidget {
  const MeetingTabPanel({super.key, required this.meeting, required this.tab});

  final Meeting meeting;
  final MeetingTab tab;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return switch (tab) {
      MeetingTab.agenda => _AgendaPanel(meeting: meeting),
      MeetingTab.people => _PeoplePanel(meeting: meeting),
      MeetingTab.files => _FilesPanel(meeting: meeting),
      MeetingTab.votes => _VotesPanel(meeting: meeting),
      MeetingTab.manage => _ManagePanel(meeting: meeting),
      MeetingTab.decisions =>
        DecisionsSection.showsFor(meeting)
            ? DecisionsSection(meeting: meeting)
            : McEmpty(icon: Symbols.gavel_rounded, tone: McTone.ok, title: s.mtNoDecisions),
      MeetingTab.minutes =>
        MinutesSection.showsFor(meeting)
            ? MinutesSection(meeting: meeting)
            : McEmpty(icon: Symbols.contract_edit_rounded, tone: McTone.a, title: s.mtNoMinutes),
    };
  }
}

// --------------------------------------------------------------- agenda --

enum _ItemState { plain, next, done }

class _AgendaPanel extends StatelessWidget {
  const _AgendaPanel({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final items = meeting.agendaItems;
    if (items.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          McEmpty(icon: Symbols.view_timeline_rounded, tone: McTone.a, title: s.mtNoAgenda, text: s.mtNoAgendaSub),
          AgendaRequestsSection(meeting: meeting),
        ],
      );
    }

    final colors = [c.pBright, c.a, c.pIco, c.s, c.warn, c.ok, c.faint];
    int minutesOf(Agenda a) {
      final f = a.fromDate;
      final t = a.toDate;
      if (f == null || t == null || !t.isAfter(f)) return 0;
      return t.difference(f).inMinutes;
    }

    final mins = items.map(minutesOf).toList();
    final total = mins.sum;
    final hm = DateFormat('HH:mm');
    final starts = items.map((e) => e.fromDate).nonNulls.map((e) => e.toLocal()).sorted((a, b) => a.compareTo(b));
    final ends = items.map((e) => e.toDate).nonNulls.map((e) => e.toLocal()).sorted((a, b) => a.compareTo(b));
    final span = starts.isEmpty || ends.isEmpty ? null : '${hm.format(starts.first)} – ${hm.format(ends.last)}';

    // Which item is next (before), now (running) or done (after).
    final now = DateTime.now();
    final done = meetingIsDone(meeting);
    final running = meeting.status == MeetingStatus.running;
    final upcoming = meeting.status == MeetingStatus.scheduled || meeting.status == MeetingStatus.planned;
    _ItemState stateOf(int i) {
      if (done) return _ItemState.done;
      final f = items[i].fromDate?.toLocal();
      final t = items[i].toDate?.toLocal();
      if (running) {
        if (t != null && t.isBefore(now)) return _ItemState.done;
        if (f != null && t != null && !f.isAfter(now) && t.isAfter(now)) return _ItemState.next;
        return _ItemState.plain;
      }
      return upcoming && i == 0 ? _ItemState.next : _ItemState.plain;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        McRise(
          child: McCard(
            roomy: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DrawableText(
                  text: total > 0 ? '${s.mtItems(items.length)} · ${s.mtMins(total)}' : s.mtItems(items.length),
                  size: 15,
                  fontWeight: FontWeight.w800,
                  color: c.ink,
                ),
                if (span != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: DrawableText(text: span, size: 12, fontWeight: FontWeight.w500, color: c.muted),
                    ),
                  ),
                const SizedBox(height: 12),
                ExcludeSemantics(
                  child: SizedBox(
                    height: 30,
                    child: Row(
                      children: [
                        for (var i = 0; i < items.length; i++) ...[
                          if (i > 0) const SizedBox(width: 3),
                          Expanded(
                            flex: total > 0 ? math.max(mins[i], 1) : 1,
                            child: Container(
                              decoration: BoxDecoration(
                                color: colors[i % colors.length],
                                borderRadius: BorderRadiusDirectional.horizontal(
                                  start: Radius.circular(i == 0 ? 12 : 7),
                                  end: Radius.circular(i == items.length - 1 ? 12 : 7),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: items.length > 14
                                  ? null
                                  : DrawableText(
                                      text: '${i + 1}',
                                      size: 11.5,
                                      fontWeight: FontWeight.w800,
                                      color: c.isDark ? c.bg : Colors.white,
                                      maxLines: 1,
                                    ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < items.length; i++)
          McRise(
            step: math.min(i + 1, 8),
            child: _AgendaItemTile(
              agenda: items[i],
              number: '${i + 1}',
              color: colors[i % colors.length],
              minutes: mins[i],
              state: stateOf(i),
              stateLabel: running ? s.mtNowOn : s.mtFirstUp,
              last: i == items.length - 1,
              canDeclare: meeting.status != MeetingStatus.archived && meeting.status != MeetingStatus.canceled,
            ),
          ),
        AgendaRequestsSection(meeting: meeting),
      ],
    );
  }
}

/// One item on the agenda timeline: the start time and length, a node on
/// the line and the item's card (number, title, sub-items, interest and
/// comment).
class _AgendaItemTile extends StatelessWidget {
  const _AgendaItemTile({
    required this.agenda,
    required this.number,
    required this.color,
    required this.minutes,
    required this.state,
    required this.stateLabel,
    required this.last,
    required this.canDeclare,
  });

  final Agenda agenda;
  final String number;
  final Color color;
  final int minutes;
  final _ItemState state;
  final String stateLabel;
  final bool last;
  final bool canDeclare;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final from = agenda.fromDate?.toLocal();
    final next = state == _ItemState.next;
    final done = state == _ItemState.done;
    final onColor = c.isDark ? c.bg : Colors.white;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (!last)
          PositionedDirectional(
            start: 63,
            top: 33,
            bottom: -13,
            child: Container(
              width: 2,
              decoration: BoxDecoration(color: c.line2, borderRadius: BorderRadius.circular(2)),
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 46,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: DrawableText(
                          text: from == null ? '—' : DateFormat('HH:mm').format(from),
                          size: 13,
                          fontWeight: FontWeight.w800,
                          color: c.ink,
                        ),
                      ),
                      if (minutes > 0)
                        DrawableText(
                          text: s.mtMins(minutes),
                          size: 11,
                          fontWeight: FontWeight.w600,
                          color: c.muted,
                          maxLines: 1,
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: next || done ? color : c.surf,
                    border: Border.all(color: color, width: 3),
                    boxShadow: next ? [BoxShadow(color: color.withValues(alpha: .22), spreadRadius: 4)] : null,
                  ),
                  alignment: Alignment.center,
                  child: done ? McIcon(Symbols.check_rounded, size: 11, color: onColor) : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.surf,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: next ? color.withValues(alpha: .55) : c.line),
                    boxShadow: next
                        ? [BoxShadow(color: color.withValues(alpha: .18), offset: const Offset(0, 10), blurRadius: 24)]
                        : c.shadow,
                  ),
                  child: BlocBuilder<AddCommentCubit, AddCommentInitial>(
                    buildWhen: (p, n) => n.done && n.request.agendaItemId == agenda.id,
                    builder: (context, _) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (next) ...[
                          Row(
                            children: [
                              McIcon(Symbols.play_circle_rounded, size: 16, color: color, fill: true),
                              const SizedBox(width: 4),
                              DrawableText(text: stateLabel, size: 11.5, fontWeight: FontWeight.w800, color: color),
                            ],
                          ),
                          const SizedBox(height: 6),
                        ],
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              constraints: const BoxConstraints(minWidth: 24),
                              height: 24,
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: .14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: DrawableText(text: number, size: 12, fontWeight: FontWeight.w800, color: color),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: DrawableText(
                                  text: agenda.title,
                                  size: 14,
                                  fontWeight: FontWeight.w700,
                                  color: done ? c.ink2 : c.ink,
                                  matchParent: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (agenda.description.isNotEmpty)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 32, top: 4),
                            child: DrawableText(
                              text: agenda.description,
                              size: 12.5,
                              color: c.muted,
                              matchParent: true,
                            ),
                          ),
                        if (agenda.childrenItems.isNotEmpty)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 32, top: 6),
                            child: Column(
                              children: [
                                for (var i = 0; i < agenda.childrenItems.length; i++)
                                  _SubItem(
                                    agenda: agenda.childrenItems[i],
                                    number: '$number.${i + 1}',
                                    color: color,
                                    canDeclare: canDeclare,
                                  ),
                              ],
                            ),
                          ),
                        if (agenda.myComment case final mine?)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 32, top: 8),
                            child: CommentBubble(text: mine.text),
                          ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (agenda.comments.isNotEmpty) ...[
                              const SizedBox(width: 32),
                              McChip(
                                s.mtComments(agenda.comments.length),
                                tone: McTone.muted,
                                icon: Symbols.chat_bubble_rounded,
                                line: true,
                              ),
                            ],
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.only(start: agenda.comments.isEmpty ? 32 : 6),
                                child: InterestAction(agenda: agenda, number: number, canDeclare: canDeclare),
                              ),
                            ),
                            CommentBtn(agenda: agenda, number: number),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SubItem extends StatelessWidget {
  const _SubItem({required this.agenda, required this.number, required this.color, required this.canDeclare});

  final Agenda agenda;
  final String number;
  final Color color;
  final bool canDeclare;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: DrawableText(text: number, size: 12.5, fontWeight: FontWeight.w700, color: color),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: DrawableText(text: agenda.title, size: 12.5, color: c.ink2, matchParent: true),
                ),
              ),
              CommentBtn(agenda: agenda, number: number, deep: 1),
            ],
          ),
          if (agenda.myComment case final mine?) CommentBubble(text: mine.text),
          InterestAction(agenda: agenda, number: number, canDeclare: canDeclare),
          for (var i = 0; i < agenda.childrenItems.length; i++)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 14),
              child: _SubItem(
                agenda: agenda.childrenItems[i],
                number: '$number.${i + 1}',
                color: color,
                canDeclare: canDeclare,
              ),
            ),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------- people --

class _Presence {
  const _Presence(this.color, this.icon, this.label);

  final Color color;
  final IconData icon;
  final String label;
}

class _PeoplePanel extends StatelessWidget {
  const _PeoplePanel({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final people = meeting.attendeesList;
    final guests = [...meeting.guestsList.map((g) => (g, false)), ...meeting.guestSuggestions.map((g) => (g, true))];
    if (people.isEmpty && guests.isEmpty) {
      return McEmpty(icon: Symbols.groups_rounded, tone: McTone.p, title: s.mtNoPeople);
    }

    final done = meetingIsDone(meeting);
    final excused = meeting.absenceRequests
        .where((e) => e.absenceStatus == AbsenceStatus.accepted)
        .map((e) => e.party?.id)
        .nonNulls
        .toSet();
    final hallP = _Presence(
      done ? c.ok : c.pBright,
      done ? Symbols.check_rounded : Symbols.location_on_rounded,
      done ? s.mtAttendedL : s.mtInHall,
    );
    final onlineP = _Presence(c.a, Symbols.videocam_rounded, s.mtOnline);
    final excusedP = _Presence(c.warn, Symbols.event_busy_rounded, s.mtExcused);
    final restP = done
        ? _Presence(c.bad, Symbols.close_rounded, s.mtAbsent)
        : _Presence(c.faint, Symbols.more_horiz_rounded, s.mtNotYet);

    _Presence presenceOf(String partyId, bool attended, DateTime? checkedInAt) {
      if (checkedInAt != null) return hallP;
      if (attended) return meeting.mode == MeetingMode.inPerson ? hallP : onlineP;
      if (excused.contains(partyId)) return excusedP;
      return restP;
    }

    final status = {for (final p in people) p.partyId: presenceOf(p.partyId, p.hasAttended, p.checkedInAt)};
    final counts = <_Presence, int>{};
    for (final p in status.values) {
      counts[p] = (counts[p] ?? 0) + 1;
    }
    final parts = [hallP, onlineP, excusedP, restP].where((p) => (counts[p] ?? 0) > 0).toList();
    final came = (counts[hallP] ?? 0) + (counts[onlineP] ?? 0);

    // Roles come from the committee (the meeting has none).
    final committee = context.watch<MyCommitteesCubit>().state.result.firstWhereOrNull(
      (e) => e.id == meeting.committeeId,
    );
    final roles = {for (final m in committee?.members ?? const []) m.partyId: m.membershipType};
    final leads = people.where((p) => roles[p.partyId]?.isLead ?? false).toList()
      ..sort((a, b) => roles[a.partyId]!.weight.compareTo(roles[b.partyId]!.weight));
    final rest = people.where((p) => !(roles[p.partyId]?.isLead ?? false)).toList();
    final myId = AppProvider.getParty.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (people.isNotEmpty)
          McRise(
            child: McCard(
              roomy: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: DrawableText(
                          text: '$came/${people.length}',
                          size: 24,
                          fontWeight: FontWeight.w800,
                          color: c.p,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: DrawableText(
                          text: done ? s.mtAttended : s.mtPresent,
                          size: 15,
                          fontWeight: FontWeight.w800,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                  DrawableText(
                    text: s.mtInvitedN(people.length),
                    size: 12,
                    fontWeight: FontWeight.w500,
                    color: c.muted,
                  ),
                  const SizedBox(height: 12),
                  ExcludeSemantics(
                    child: SizedBox(
                      height: 10,
                      child: Row(
                        children: [
                          for (var i = 0; i < parts.length; i++) ...[
                            if (i > 0) const SizedBox(width: 4),
                            Expanded(
                              flex: counts[parts[i]]!,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: parts[i].color,
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (var i = 0; i < parts.length; i++) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                            decoration: BoxDecoration(
                              color: parts[i].color.withValues(alpha: .11),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                DrawableText(
                                  text: '${counts[parts[i]]}',
                                  size: 18,
                                  fontWeight: FontWeight.w800,
                                  color: parts[i].color,
                                ),
                                DrawableText(
                                  text: parts[i].label,
                                  size: 11,
                                  fontWeight: FontWeight.w600,
                                  color: c.ink2,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        if (leads.isNotEmpty) ...[
          const SizedBox(height: 12),
          McRise(
            step: 1,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < leads.length && i < 2; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    Expanded(
                      child: _LeadCard(
                        name: leads[i].fullName,
                        role: roles[leads[i].partyId]!,
                        presence: status[leads[i].partyId]!,
                        me: leads[i].partyId == myId,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
        if (rest.isNotEmpty || leads.length > 2) ...[
          const SizedBox(height: 18),
          CommitteeSectionHeader(
            icon: Symbols.groups_rounded,
            title: s.mtMembers,
            count: rest.length + math.max(0, leads.length - 2),
          ),
          McRise(
            step: 2,
            child: McCard(
              padding: const EdgeInsets.fromLTRB(10, 18, 10, 14),
              child: LayoutBuilder(
                builder: (context, box) {
                  final w = (box.maxWidth - 3 * 6) / 4;
                  final list = [...leads.skip(2), ...rest];
                  return Wrap(
                    spacing: 6,
                    runSpacing: 16,
                    children: [
                      for (final p in list)
                        SizedBox(
                          width: w,
                          child: _PersonCell(name: p.fullName, presence: status[p.partyId]!, me: p.partyId == myId),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
        if (guests.isNotEmpty) ...[
          const SizedBox(height: 18),
          CommitteeSectionHeader(
            icon: Symbols.person_add_rounded,
            title: s.mtGuests,
            tone: McTone.s,
            count: guests.length,
          ),
          McRise(
            step: 3,
            child: CommitteeRowsCard(
              children: [
                for (final (g, suggested) in guests)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        CommitteeAvatar(name: '${g.firstName} ${g.lastName}', tone: McTone.muted, size: 40),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DrawableText(
                                text: '${g.firstName} ${g.lastName}'.trim(),
                                size: 14,
                                fontWeight: FontWeight.w700,
                                color: c.ink,
                              ),
                              if (g.company.isNotEmpty) DrawableText(text: g.company, size: 12, color: c.muted),
                            ],
                          ),
                        ),
                        if (suggested) McChip(s.mtSuggested, tone: McTone.warn, icon: Symbols.hourglass_top_rounded),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _LeadCard extends StatelessWidget {
  const _LeadCard({required this.name, required this.role, required this.presence, required this.me});

  final String name;
  final MembershipType role;
  final _Presence presence;
  final bool me;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final tone = committeeTone(role);
    final (_, strong) = c.tone(tone);
    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.line),
        boxShadow: c.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 3, color: strong),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 9, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommitteeAvatar(name: name, tone: tone, size: 44),
                  const SizedBox(height: 8),
                  DrawableText(
                    text: me ? '$name · ${S.of(context).mtYou}' : name,
                    size: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 6),
                  McChip(role.name, tone: tone, icon: roleIcon(role)),
                  const Spacer(),
                  const SizedBox(height: 8),
                  _PresenceDot(presence: presence),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PresenceDot extends StatelessWidget {
  const _PresenceDot({required this.presence});

  final _Presence presence;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: presence.color,
            boxShadow: [BoxShadow(color: presence.color.withValues(alpha: .22), spreadRadius: 3)],
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: DrawableText(text: presence.label, size: 12, fontWeight: FontWeight.w600, color: c.ink2),
        ),
      ],
    );
  }
}

class _PersonCell extends StatelessWidget {
  const _PersonCell({required this.name, required this.presence, required this.me});

  final String name;
  final _Presence presence;
  final bool me;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Semantics(
      label: '$name, ${presence.label}',
      excludeSemantics: true,
      child: Column(
        children: [
          SizedBox(
            width: 60,
            height: 66,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: presence.color, width: 2.5),
                  ),
                  child: CommitteeAvatar(name: name, size: 49),
                ),
                PositionedDirectional(
                  end: -4,
                  top: 42,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: presence.color,
                      border: Border.all(color: c.surf, width: 2.5),
                    ),
                    alignment: Alignment.center,
                    child: McIcon(presence.icon, size: 12, color: c.isDark ? c.bg : Colors.white, fill: true),
                  ),
                ),
                if (me)
                  Positioned(
                    top: -9,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                        decoration: BoxDecoration(
                          color: c.btn,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: c.surf, width: 2),
                        ),
                        child: DrawableText(
                          text: S.of(context).mtYou,
                          size: 9.5,
                          fontWeight: FontWeight.w800,
                          color: c.onBtn,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          DrawableText(
            text: name,
            size: 12.5,
            fontWeight: FontWeight.w700,
            color: c.ink,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          DrawableText(text: presence.label, size: 11, fontWeight: FontWeight.w600, color: c.muted, maxLines: 1),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- files --

class _FilesPanel extends StatelessWidget {
  const _FilesPanel({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final docs = meeting.documents;
    final talks = meeting.discussions;
    if (docs.isEmpty && talks.isEmpty) {
      return McEmpty(icon: Symbols.folder_copy_rounded, tone: McTone.s, title: s.mtNoFiles, text: s.mtNoFilesSub);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (docs.isNotEmpty)
          LayoutBuilder(
            builder: (context, box) {
              final w = (box.maxWidth - 10) / 2;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (var i = 0; i < docs.length; i++)
                    SizedBox(
                      width: w,
                      child: McRise(
                        step: math.min(i, 8),
                        child: _FileCard(document: docs[i]),
                      ),
                    ),
                ],
              );
            },
          ),
        if (talks.isNotEmpty) ...[
          if (docs.isNotEmpty) const SizedBox(height: 18),
          CommitteeSectionHeader(
            icon: Symbols.forum_rounded,
            title: s.mtDiscussions,
            tone: McTone.a,
            count: talks.length,
          ),
          DiscussionsTree(discussions: talks),
        ],
      ],
    );
  }
}

class _FileCard extends StatelessWidget {
  const _FileCard({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final media = document.media;
    final name = document.name.isNotEmpty ? document.name : (media?.originalFileName ?? '');
    final source = '${media?.mime ?? ''} ${media?.fileName ?? ''} $name'.toLowerCase();
    final (Color color, IconData icon, String type) = switch (source) {
      _ when source.contains('pdf') => (c.bad, Symbols.picture_as_pdf_rounded, 'PDF'),
      _
          when source.contains('sheet') ||
              source.contains('excel') ||
              source.contains('.xls') ||
              source.contains('.csv') =>
        (c.ok, Symbols.table_chart_rounded, 'XLSX'),
      _ when source.contains('presentation') || source.contains('powerpoint') || source.contains('.ppt') => (
        c.warn,
        Symbols.slideshow_rounded,
        'PPTX',
      ),
      _ when source.contains('word') || source.contains('.doc') => (c.pIco, Symbols.description_rounded, 'DOCX'),
      _ when source.contains('image') || source.contains('.png') || source.contains('.jp') => (
        c.s,
        Symbols.image_rounded,
        'IMG',
      ),
      _ => (c.muted, Symbols.draft_rounded, 'FILE'),
    };
    final path = media?.savedPath ?? '';
    final open = document.isPublished && path.isNotEmpty;
    final date = document.documentDate;
    final lang = Localizations.localeOf(context).languageCode;
    final pageBg = c.isDark ? c.sub : c.surf;
    final radius = BorderRadius.circular(20);

    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: radius,
        border: Border.all(color: c.line),
        boxShadow: c.shadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: open ? () => LauncherHelper.openPage(path) : null,
          child: ClipRRect(
            borderRadius: radius,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 88,
                  child: Stack(
                    children: [
                      Positioned.fill(child: ColoredBox(color: Color.alphaBlend(color.withValues(alpha: .10), c.surf))),
                      Center(
                        child: SizedBox(
                          width: 84,
                          height: 88,
                          child: Stack(
                            children: [
                              Positioned(
                                top: 16,
                                left: 19,
                                child: Transform.rotate(
                                  angle: -6 * math.pi / 180,
                                  child: Container(
                                    width: 46,
                                    height: 58,
                                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 9),
                                    decoration: BoxDecoration(
                                      color: pageBg,
                                      borderRadius: BorderRadius.circular(7),
                                      boxShadow: const [
                                        BoxShadow(color: Color(0x1A101828), offset: Offset(0, 6), blurRadius: 14),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        for (var i = 0; i < 4; i++) ...[
                                          if (i > 0) const SizedBox(height: 5),
                                          FractionallySizedBox(
                                            widthFactor: i == 0 ? .7 : (i == 3 ? .55 : 1),
                                            child: Container(
                                              height: 4,
                                              decoration: BoxDecoration(
                                                color: i == 0 ? color : color.withValues(alpha: .28),
                                                borderRadius: BorderRadius.circular(2),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 44,
                                left: 48,
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: color.withValues(alpha: .35),
                                        offset: const Offset(0, 6),
                                        blurRadius: 12,
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: McIcon(icon, size: 17, color: c.isDark ? c.bg : Colors.white, fill: true),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: 10,
                        bottom: 8,
                        child: DrawableText(text: type, size: 10, fontWeight: FontWeight.w800, color: color),
                      ),
                      if (open)
                        PositionedDirectional(
                          end: 8,
                          top: 8,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: pageBg,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(color: Color(0x1A101828), offset: Offset(0, 2), blurRadius: 6),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: McIcon(Symbols.download_rounded, size: 18, color: c.ink2),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DrawableText(text: name, size: 13, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                      const SizedBox(height: 2),
                      DrawableText(
                        text: !document.isPublished
                            ? s.mtNotPublished
                            : (date == null ? type : DateFormat('d MMM y', lang).format(date.toLocal())),
                        size: 11.5,
                        color: c.muted,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- votes --

class _VotesPanel extends StatelessWidget {
  const _VotesPanel({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    // Drafts are for the chair and the secretary only.
    final isLead = meeting.callerMembershipType?.isLead ?? false;
    final polls = meeting.polls.where((e) => isLead || e.status != PollStatus.pending).toList();
    if (polls.isEmpty) {
      return McEmpty(icon: Symbols.how_to_vote_rounded, tone: McTone.ok, title: s.mtNoVotes, text: s.mtNoVotesSub);
    }
    void open() => context.pushNamed(RouteName.votes, extra: context.read<MeetingCubit>());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (meeting.status != MeetingStatus.running && !meetingIsDone(meeting))
          McRise(
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: c.aSoft, borderRadius: BorderRadius.circular(16)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  McIcon(Symbols.notifications_active_rounded, size: 19, color: c.a),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DrawableText(text: s.mtVotesNote, size: 12.5, color: c.ink2),
                  ),
                ],
              ),
            ),
          ),
        for (var i = 0; i < polls.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: McRise(
              step: math.min(i + 1, 8),
              child: _PollCard(poll: polls[i], onTap: open),
            ),
          ),
      ],
    );
  }
}

class _PollCard extends StatelessWidget {
  const _PollCard({required this.poll, required this.onTap});

  final Poll poll;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final mine = poll.meOptionVote;
    final (McTone tone, IconData icon, String state) = switch (poll.status) {
      PollStatus.open => (McTone.ok, Symbols.how_to_vote_rounded, s.mtPollOpen),
      PollStatus.closed => (McTone.p, Symbols.lock_rounded, s.mtPollClosed),
      PollStatus.pending => (McTone.muted, Symbols.schedule_rounded, s.mtPollPending),
    };
    final (_, strong) = c.tone(tone);
    final date = poll.date?.toLocal();
    return McCard(
      roomy: true,
      edge: strong,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              McTile(icon, tone: tone, size: McTileSize.sm),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(
                      text: date == null
                          ? state
                          : '$state · ${DateFormat('d MMM, HH:mm', Localizations.localeOf(context).languageCode).format(date)}',
                      size: 11.5,
                      fontWeight: FontWeight.w600,
                      color: c.muted,
                    ),
                    DrawableText(
                      text: poll.topic,
                      size: 14.5,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                      matchParent: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (mine != null) McChip(s.mtYouVoted(mine.option), tone: McTone.ok, icon: Symbols.check_circle_rounded),
              if (mine == null && poll.status == PollStatus.open)
                McPillButton(text: s.mtVoteNow, icon: Symbols.how_to_vote_rounded, onTap: onTap, height: 44),
              if (poll.status == PollStatus.closed && poll.isResultPublished)
                McChip(s.mtResults, tone: McTone.p, icon: Symbols.bar_chart_rounded, line: true),
            ],
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------- manage --

class _ManagePanel extends StatelessWidget {
  const _ManagePanel({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final parts = <Widget>[
      if (CheckInCodeEntry.showsFor(meeting)) CheckInCodeEntry(meeting: meeting),
      if (ReviewRequestsSection.showsFor(meeting)) ReviewRequestsSection(meeting: meeting),
      if (AbsenceRequestsSection.showsFor(meeting)) AbsenceRequestsSection(meeting: meeting),
      if (HallServicesSection.showsFor(meeting)) HallServicesSection(meeting: meeting),
    ];
    if (parts.isEmpty) {
      return McEmpty(icon: Symbols.tune_rounded, tone: McTone.warn, title: s.mtNoRequests, text: s.mtNoRequestsSub);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (var i = 0; i < parts.length; i++) McRise(step: i, child: parts[i])],
    );
  }
}

import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/hijri.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/reason_sheet.dart';
import 'package:mms/features/absence/ui/widgets/absence_requests_section.dart';
import 'package:mms/features/agenda_request/bloc/review_agenda_requests_cubit/review_agenda_requests_cubit.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_card.dart';
import 'package:mms/features/check_in/ui/widgets/check_in_code_entry.dart';
import 'package:mms/features/meetings/bloc/add_absence_cubit/add_absence_cubit.dart';
import 'package:mms/features/meetings/bloc/meeting_cubit/meeting_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/absent_widget.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_tabs.dart';
import 'package:mms/features/minutes/ui/widgets/minutes_section.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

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

/// The meeting "pass" on the band's edge (S5): the date, the time track,
/// place and mode, then a perforation and the stub with the countdown (or
/// the attendance after the meeting), the role's two actions and a footer
/// line (ask to be excused, requests waiting for a lead, the decisions).
class MeetingPass extends StatefulWidget {
  const MeetingPass({super.key, required this.meeting, required this.onJoin, required this.onTab, required this.tabs});

  final Meeting meeting;

  /// Opens the online call panel.
  final VoidCallback onJoin;

  /// Moves the page to a tab (the footer and some actions point at one).
  final ValueChanged<MeetingTab> onTab;

  /// The tabs the page shows, so a footer never points at a missing one.
  final List<MeetingTab> tabs;

  @override
  State<MeetingPass> createState() => _MeetingPassState();
}

class _MeetingPassState extends State<MeetingPass> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // The countdown and the "running for" line move with the clock.
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Meeting get m => widget.meeting;

  String get _lang => Localizations.localeOf(context).languageCode;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: c.line),
        boxShadow: c.isDark
            ? const [BoxShadow(color: Color(0x80000000), offset: Offset(0, 22), blurRadius: 44)]
            : const [
                BoxShadow(color: Color(0x24101828), offset: Offset(0, 22), blurRadius: 44),
                BoxShadow(color: Color(0x0D101828), offset: Offset(0, 2), blurRadius: 6),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _date(now),
          const SizedBox(height: 14),
          _time(),
          const SizedBox(height: 14),
          _bento(),
          const SizedBox(height: 10),
          const _Perforation(),
          const SizedBox(height: 10),
          _countdown(now),
          ..._actions(),
          ?_footer(),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- date --

  Widget _date(DateTime now) {
    final c = context.mc;
    final from = m.fromDate?.toLocal();
    final (tone, icon, label) = meetingStatusChip(context, m, now);
    String hijri = m.hijriDate;
    if (hijri.isEmpty && from != null) {
      final h = Hijri.fromDate(from);
      hijri = '${h.day} ${h.monthName(_lang)} ${h.year}';
    }
    return Row(
      children: [
        if (from != null) ...[
          McRise(
            step: 2,
            pop: true,
            child: Container(
              width: 54,
              height: 58,
              decoration: BoxDecoration(
                color: c.isDark ? c.sub : c.surf,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.line),
                boxShadow: c.isDark
                    ? null
                    : const [BoxShadow(color: Color(0x14101828), offset: Offset(0, 6), blurRadius: 14)],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: c.btn,
                    padding: const EdgeInsets.fromLTRB(2, 3, 2, 2),
                    child: DrawableText(
                      text: DateFormat('MMM', _lang).format(from).toUpperCase(),
                      size: 10.5,
                      fontWeight: FontWeight.w800,
                      color: c.onBtn,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: DrawableText(text: '${from.day}', size: 24, fontWeight: FontWeight.w800, color: c.ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DrawableText(
                text: from == null ? m.status.realName : DateFormat.EEEE(_lang).format(from),
                size: 15.5,
                fontWeight: FontWeight.w800,
                color: c.ink,
              ),
              if (hijri.isNotEmpty) DrawableText(text: hijri, size: 12, fontWeight: FontWeight.w500, color: c.muted),
            ],
          ),
        ),
        const SizedBox(width: 8),
        McChip(label, tone: tone, icon: icon),
      ],
    );
  }

  // ---------------------------------------------------------------- time --

  Widget _time() {
    final c = context.mc;
    final s = S.of(context);
    final from = m.fromDate?.toLocal();
    final to = m.toDate?.toLocal();
    if (from == null) return const SizedBox.shrink();
    final hm = DateFormat('HH:mm');

    Widget end(String label, DateTime d, {bool start = true}) => Column(
      crossAxisAlignment: start ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        DrawableText(text: label, size: 11, fontWeight: FontWeight.w600, color: c.muted),
        const SizedBox(height: 2),
        Directionality(
          textDirection: TextDirection.ltr,
          child: DrawableText(text: hm.format(d), size: 22, fontWeight: FontWeight.w800, color: c.ink),
        ),
      ],
    );

    String? duration;
    if (to != null && to.isAfter(from)) {
      final mins = to.difference(from).inMinutes;
      final h = mins ~/ 60;
      final r = mins % 60;
      duration = h == 0 ? s.mtMins(r) : (r == 0 ? s.mtHours(h) : s.mtDurHm('$h', '$r'));
    }
    final multiDay = to != null && !DateUtils.isSameDay(from, to);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          end(s.mtStarts, from),
          const SizedBox(width: 10),
          Expanded(
            child: to == null
                ? const SizedBox.shrink()
                : Row(
                    children: [
                      _Dot(color: c.pBright),
                      const SizedBox(width: 5),
                      Expanded(child: _Dashes(color: c.pBright)),
                      if (duration != null) ...[
                        const SizedBox(width: 5),
                        Flexible(
                          flex: 3,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: c.surf,
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(color: c.line),
                            ),
                            child: DrawableText(
                              text: duration,
                              size: 11.5,
                              fontWeight: FontWeight.w700,
                              color: c.p,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                      ],
                      Expanded(child: _Dashes(color: c.pBright)),
                      const SizedBox(width: 5),
                      _Dot(color: c.pBright, filled: true),
                    ],
                  ),
          ),
          if (to != null) ...[
            const SizedBox(width: 10),
            end(multiDay ? '${s.mtEnds} · ${DateFormat('d MMM', _lang).format(to)}' : s.mtEnds, to, start: false),
          ],
        ],
      ),
    );
  }

  // --------------------------------------------------------------- bento --

  Widget _bento() {
    final s = S.of(context);
    final place = m.meetingPlace.trim().isNotEmpty
        ? m.meetingPlace.trim()
        : (m.location.address.trim().isNotEmpty ? m.location.address.trim() : null);
    final mode = m.mode;

    // Hybrid meetings: who checked in at the door and who joined online.
    final came = m.attendeesList.where((e) => e.hasAttended || e.checkedInAt != null);
    final hall = came.where((e) => e.checkedInAt != null).length;
    final online = came.length - hall;
    final split = mode == MeetingMode.hybrid && came.isNotEmpty;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _BentoTile(
              icon: Symbols.location_on_rounded,
              tone: McTone.s,
              label: s.mtPlace,
              value: place ?? (mode == MeetingMode.online ? MeetingMode.online.label : s.mtNoPlace),
              muted: place == null && mode != MeetingMode.online,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _BentoTile(
              icon: Symbols.devices_rounded,
              tone: McTone.a,
              label: s.mtMode,
              value: mode?.label ?? '—',
              split: split ? (hall, online) : null,
              sub: split
                  ? '${s.mtInHall} $hall · ${s.mtOnline} $online'
                  : (m.attendeesList.isEmpty ? null : s.mtInvitedN(m.attendeesList.length)),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------- countdown --

  Widget _countdown(DateTime now) {
    final c = context.mc;
    final s = S.of(context);
    final from = m.fromDate?.toLocal();
    final to = m.toDate?.toLocal();

    McTone tone = McTone.p;
    IconData icon = Symbols.timer_rounded;
    String label = s.mtStatus;
    String number = '';
    String unit = m.status.realName;
    int ticks = 0;
    int lit = 0;

    switch (m.status) {
      case MeetingStatus.running:
        tone = McTone.ok;
        icon = Symbols.radio_button_checked_rounded;
        label = s.mtLiveFor;
        final mins = from == null ? 0 : math.max(0, now.difference(from).inMinutes);
        if (mins < 60) {
          number = '$mins';
          unit = s.mtUnitMin(mins);
        } else {
          number = '${mins ~/ 60}';
          unit = s.mtUnitHour(mins ~/ 60);
        }
        ticks = 12;
        final total = from != null && to != null ? to.difference(from).inMinutes : 0;
        lit = total <= 0 ? 6 : (mins * 12 / total).ceil().clamp(1, 12);
      case MeetingStatus.completed || MeetingStatus.archived:
        tone = McTone.ok;
        icon = Symbols.how_to_reg_rounded;
        label = s.mtAttendance;
        final of = m.attendeesList.length;
        final came = m.attendeesList.where((e) => e.hasAttended || e.checkedInAt != null).length;
        number = '$came/$of';
        unit = s.mtAttended;
        ticks = math.min(of, 12);
        lit = of == 0 ? 0 : (came * ticks / of).round();
      case MeetingStatus.canceled:
        tone = McTone.bad;
        icon = Symbols.event_busy_rounded;
      case MeetingStatus.postponed:
        tone = McTone.warn;
        icon = Symbols.update_rounded;
      default:
        if (from != null && from.isAfter(now)) {
          label = s.mtStartsIn;
          final mins = from.difference(now).inMinutes + 1;
          if (mins < 60) {
            number = '$mins';
            unit = s.mtUnitMin(mins);
            lit = (mins / 5).ceil().clamp(1, 12);
          } else if (mins < 24 * 60) {
            final h = mins ~/ 60;
            number = '$h';
            unit = s.mtUnitHour(h);
            lit = h.clamp(1, 12);
          } else {
            final d = math.max(1, mins ~/ (24 * 60));
            number = '$d';
            unit = s.mtUnitDay(d);
            lit = d.clamp(1, 12);
          }
          ticks = 12;
        }
    }

    final (soft, strong) = c.tone(tone);
    return Semantics(
      label: '$label $number $unit',
      excludeSemantics: true,
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(15)),
            alignment: Alignment.center,
            child: McIcon(icon, size: 25, color: strong, fill: true),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: label, size: 12, fontWeight: FontWeight.w600, color: c.muted),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    if (number.isNotEmpty) ...[
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: DrawableText(text: number, size: 27, fontWeight: FontWeight.w800, color: strong),
                      ),
                      const SizedBox(width: 5),
                    ],
                    Flexible(
                      child: DrawableText(
                        text: unit,
                        size: number.isEmpty ? 16 : 14,
                        fontWeight: FontWeight.w700,
                        color: number.isEmpty ? strong : c.ink2,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (ticks > 0)
            Flexible(
              child: FittedBox(
                alignment: AlignmentDirectional.centerEnd,
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  height: 30,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < ticks; i++)
                        Padding(
                          padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 3),
                          child: _Tick(
                            on: i < lit,
                            color: strong,
                            wide: tone == McTone.ok && m.status != MeetingStatus.running,
                            index: i,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------- actions --

  List<Widget> _actions() {
    final s = S.of(context);
    final role = m.callerMembershipType;
    final lead = role?.isLead ?? false;
    final running = m.status == MeetingStatus.running;
    final me = m.attendeesList.firstWhereOrNull((e) => e.partyId == AppProvider.getParty.id);
    final acts = <_Act>[];

    if (meetingIsDone(m)) {
      if (MinutesSection.showsFor(m) && widget.tabs.contains(MeetingTab.minutes)) {
        acts.add(
          _Act(
            Symbols.draw_rounded,
            lead ? s.mtViewMinutes : s.mtSignMinutes,
            () => widget.onTab(MeetingTab.minutes),
          ),
        );
      }
      final path = m.minutes.media?.savedPath ?? '';
      if (path.isNotEmpty) acts.add(_Act(Symbols.download_rounded, s.mtDownload, () => LauncherHelper.openPage(path)));
    } else if (m.status != MeetingStatus.canceled && m.status != MeetingStatus.postponed) {
      final checkIn = CheckInCard.showsFor(m)
          ? (me?.checkedInAt != null
                ? _Act(
                    Symbols.check_circle_rounded,
                    s.mtCheckedIn(DateFormat('HH:mm').format(me!.checkedInAt!.toLocal())),
                    null,
                    done: true,
                  )
                : _Act(Symbols.qr_code_scanner_rounded, s.mtCheckIn, _checkIn))
          : null;
      final joinable = m.mode != MeetingMode.inPerson && (m.mode != null || m.onlineMeetingUrl.isNotEmpty);
      final join = joinable
          ? _Act(
              Symbols.video_camera_front_rounded,
              lead ? s.mtJoinHost : s.mtJoinOnline,
              running ? widget.onJoin : null,
            )
          : null;
      final qr = CheckInCodeEntry.showsFor(m)
          ? _Act(
              Symbols.qr_code_2_rounded,
              s.mtHallQr,
              () => context.pushNamed(RouteName.checkInCode, queryParameters: {RouteParam.id: m.id}),
            )
          : null;
      // While the meeting runs, joining comes first.
      final order = (role?.isSecretary ?? false) ? [qr, checkIn, join] : (running ? [join, checkIn] : [checkIn, join]);
      acts.addAll(order.nonNulls.take(2));
    }

    if (acts.isEmpty) return const [];
    return [
      const SizedBox(height: 12),
      Row(
        children: [
          for (var i = 0; i < acts.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(
              flex: i == 0 ? 11 : 10,
              child: McRise(
                step: 4 + i,
                child: _ActButton(act: acts[i], primary: i == 0),
              ),
            ),
          ],
        ],
      ),
    ];
  }

  Future<void> _checkIn() async {
    final cubit = context.read<MeetingCubit>();
    await context.pushNamed(RouteName.checkIn, queryParameters: {RouteParam.id: m.id});
    if (mounted) cubit.getData(newData: true);
  }

  // -------------------------------------------------------------- footer --

  Widget? _footer() {
    final s = S.of(context);
    final role = m.callerMembershipType;
    final manage = widget.tabs.contains(MeetingTab.manage);

    if (meetingIsDone(m)) {
      if (m.decisions.isEmpty || !widget.tabs.contains(MeetingTab.decisions)) return null;
      return _Footer(
        icon: Symbols.gavel_rounded,
        tone: McTone.ok,
        title: s.mtDecisionsN(m.decisions.length),
        action: s.mtView,
        onTap: () => widget.onTab(MeetingTab.decisions),
      );
    }
    if (m.status == MeetingStatus.canceled) return null;

    if (role?.isSecretary ?? false) {
      if (!manage) return null;
      return BlocBuilder<ReviewAgendaRequestsCubit, ReviewAgendaRequestsInitial>(
        builder: (context, state) {
          final n = state.pendingCount;
          return _Footer(
            icon: Symbols.notifications_active_rounded,
            tone: n > 0 ? McTone.warn : McTone.muted,
            title: s.mtRequestsN(n),
            sub: n > 0 ? s.mtNeedsYou : null,
            action: s.mtManage,
            onTap: () => widget.onTab(MeetingTab.manage),
          );
        },
      );
    }
    if (role?.isChair ?? false) {
      if (!manage || !AbsenceRequestsSection.showsFor(m)) return null;
      final n = m.absenceRequests.where((e) => e.absenceStatus == AbsenceStatus.pending).length;
      return _Footer(
        icon: Symbols.event_busy_rounded,
        tone: n > 0 ? McTone.warn : McTone.muted,
        title: s.mtRequestsN(n),
        sub: n > 0 ? s.mtNeedsYou : null,
        action: s.mtReview,
        onTap: () => widget.onTab(MeetingTab.manage),
      );
    }
    if (!AbsentWidget.showsFor(m)) return null;
    final me = AppProvider.getParty.id;
    final mine = m.absenceRequests.where((e) => e.party?.id == me).lastOrNull;
    final status = mine?.absenceStatus ?? (m.hasRequestAbsence ? AbsenceStatus.pending : null);
    if (status != null) {
      return _Footer(
        icon: Symbols.event_busy_rounded,
        tone: switch (status) {
          AbsenceStatus.accepted => McTone.ok,
          AbsenceStatus.rejected => McTone.bad,
          _ => McTone.warn,
        },
        title: s.mtExcuseState,
        sub: status.label,
      );
    }
    return BlocBuilder<AddAbsenceCubit, AddAbsenceInitial>(
      builder: (context, state) => _Footer(
        icon: Symbols.event_busy_rounded,
        tone: McTone.warn,
        title: s.mtCantAttend,
        action: s.mtAskExcused,
        busy: state.loading,
        onTap: _requestAbsence,
      ),
    );
  }

  Future<void> _requestAbsence() async {
    final s = S.of(context);
    final cubit = context.read<AddAbsenceCubit>();
    final reason = await ReasonSheet.show(
      context,
      title: s.requestAbsenceTitle,
      description: m.title,
      hint: s.requestAbsenceHint,
      confirmText: s.sendRequest,
      maxLength: 500,
    );
    if (reason == null || reason.isEmpty) return;
    if (await cubit.addAbsence(meetingId: m.id, comment: reason) && mounted) {
      NoteMessage.showSuccessSnackBar(message: s.absenceRequestSent, context: context);
    }
  }
}

// ---------------------------------------------------------------- parts --

class _Act {
  const _Act(this.icon, this.label, this.onTap, {this.done = false});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// Already done (checked in): shown as a quiet, settled state.
  final bool done;
}

class _ActButton extends StatelessWidget {
  const _ActButton({required this.act, required this.primary});

  final _Act act;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final on = act.onTap != null;
    final Color bg, fg, boxBg, boxFg;
    if (act.done) {
      (bg, fg, boxBg, boxFg) = (c.okSoft, c.ok, c.ok, c.isDark ? c.bg : Colors.white);
    } else if (primary) {
      (bg, fg, boxBg, boxFg) = (c.btn, c.onBtn, c.onBtn.withValues(alpha: .16), c.onBtn);
    } else {
      (bg, fg, boxBg, boxFg) = (c.aSoft, c.a, c.a, c.isDark ? c.bg : Colors.white);
    }
    final radius = BorderRadius.circular(17);
    return Semantics(
      button: true,
      enabled: on,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: on || act.done ? 1 : .5,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: primary && on && !act.done
                ? [
                    BoxShadow(
                      color: c.btn.withValues(alpha: c.isDark ? .3 : .24),
                      offset: const Offset(0, 10),
                      blurRadius: 22,
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: bg,
            borderRadius: radius,
            child: InkWell(
              borderRadius: radius,
              onTap: act.onTap,
              child: SizedBox(
                height: 56,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(color: boxBg, borderRadius: BorderRadius.circular(12)),
                        alignment: Alignment.center,
                        child: McIcon(act.icon, size: 23, color: boxFg, fill: true),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: DrawableText(
                          text: act.label,
                          size: 13.5,
                          fontWeight: FontWeight.w700,
                          color: fg,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.icon,
    required this.tone,
    required this.title,
    this.sub,
    this.action,
    this.onTap,
    this.busy = false,
  });

  final IconData icon;
  final McTone tone;
  final String title;
  final String? sub;
  final String? action;
  final VoidCallback? onTap;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (_, strong) = c.tone(tone);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: McRise(
        step: 6,
        child: Material(
          color: c.sub,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: busy ? null : onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    McIcon(icon, size: 19, color: strong),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Wrap(
                        spacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          DrawableText(text: title, size: 12.5, fontWeight: FontWeight.w700, color: c.ink2),
                          if (sub != null && sub!.isNotEmpty) DrawableText(text: sub!, size: 12.5, color: c.ink2),
                        ],
                      ),
                    ),
                    if (busy)
                      const SizedBox(width: 18, height: 18, child: McLogoLoader(size: 18))
                    else if (action != null) ...[
                      const SizedBox(width: 6),
                      DrawableText(text: action!, size: 12.5, fontWeight: FontWeight.w700, color: c.p),
                      McIcon(Symbols.chevron_right_rounded, size: 18, color: c.p, mirror: true),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BentoTile extends StatelessWidget {
  const _BentoTile({
    required this.icon,
    required this.tone,
    required this.label,
    required this.value,
    this.sub,
    this.split,
    this.muted = false,
  });

  final IconData icon;
  final McTone tone;
  final String label;
  final String value;
  final String? sub;
  final (int, int)? split;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McRise(
      step: 3,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                McTile(icon, tone: tone, size: McTileSize.sm),
                const SizedBox(width: 8),
                Expanded(
                  child: DrawableText(
                    text: label,
                    size: 11.5,
                    fontWeight: FontWeight.w600,
                    color: c.muted,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            DrawableText(
              text: value,
              size: 13.5,
              fontWeight: FontWeight.w700,
              color: muted ? c.muted : c.ink,
              maxLines: 2,
            ),
            if (split case (final hall, final online)) ...[
              const SizedBox(height: 5),
              SizedBox(
                height: 6,
                child: Row(
                  children: [
                    if (hall > 0)
                      Expanded(
                        flex: hall,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: c.pBright, borderRadius: BorderRadius.circular(99)),
                        ),
                      ),
                    if (hall > 0 && online > 0) const SizedBox(width: 3),
                    if (online > 0)
                      Expanded(
                        flex: online,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: c.a, borderRadius: BorderRadius.circular(99)),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
            ],
            if (sub != null)
              DrawableText(text: sub!, size: 11.5, fontWeight: FontWeight.w500, color: c.muted, maxLines: 2),
          ],
        ),
      ),
    );
  }
}

class _Tick extends StatelessWidget {
  const _Tick({required this.on, required this.color, required this.wide, required this.index});

  final bool on;
  final Color color;
  final bool wide;
  final int index;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final still = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still || !on ? 1 : 0, end: 1),
      duration: Duration(milliseconds: 350 + index * 70),
      curve: const Cubic(.2, .8, .2, 1.4),
      builder: (context, t, _) => Container(
        width: wide ? 8 : 6,
        height: on ? (30 * t).clamp(0.0, 36.0).toDouble() : 26,
        decoration: BoxDecoration(color: on ? color : c.sub, borderRadius: BorderRadius.circular(4)),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, this.filled = false});

  final Color color;
  final bool filled;

  @override
  Widget build(BuildContext context) => Container(
    width: 9,
    height: 9,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: filled ? color : null,
      border: Border.all(color: color, width: 2),
    ),
  );
}

class _Dashes extends StatelessWidget {
  const _Dashes({required this.color, this.dash = 5, this.gap = 4, this.opacity = .7});

  final Color color;
  final double dash;
  final double gap;
  final double opacity;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 2,
    child: CustomPaint(painter: _DashPainter(color.withValues(alpha: opacity), dash, gap)),
  );
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color, this.dash, this.gap);

  final Color color;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final r = Radius.circular(size.height / 2);
    for (double x = 0; x < size.width; x += dash + gap) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, 0, math.min(dash, size.width - x), size.height), r),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color || old.dash != dash || old.gap != gap;
}

/// The ticket perforation: a dashed line with a notch on each side.
class _Perforation extends StatelessWidget {
  const _Perforation();

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    Widget notch() => Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: c.bg,
        border: Border.all(color: c.line),
      ),
    );
    return ExcludeSemantics(
      child: SizedBox(
        height: 22,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Center(child: _Dashes(color: c.line2, dash: 6, gap: 5, opacity: 1)),
              ),
            ),
            Positioned(left: -28, top: 0, child: notch()),
            Positioned(right: -28, top: 0, child: notch()),
          ],
        ),
      ),
    );
  }
}

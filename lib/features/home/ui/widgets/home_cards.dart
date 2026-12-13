import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/initials_avatar.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/generated/l10n.dart';

/// A section title (`.sec-h`): a solid tile, the title, a count pill and an
/// optional pill button at the end.
class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.color,
    this.count,
    this.countTone = McTone.s,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final Color? color;
  final int? count;
  final McTone countTone;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(countTone);
    return Row(
      children: [
        McSolidTile(icon, color: color, size: McTileSize.sm),
        const SizedBox(width: 10),
        Flexible(child: DrawableText(text: title, size: 16, fontWeight: FontWeight.w800, color: c.ink, maxLines: 1)),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(99)),
            child: DrawableText(text: '$count', size: 12, fontWeight: FontWeight.w800, color: strong),
          ),
        ],
        const Spacer(),
        if (action != null)
          McPillButton(
            text: action!,
            height: 34,
            onTap: onAction,
            trailing: Padding(
              padding: const EdgeInsetsDirectional.only(start: 2),
              child: McIcon(Symbols.chevron_right_rounded, size: 17, color: c.p, mirror: true),
            ),
          ),
      ],
    );
  }
}

/// The look of [HomeActionButton] (`.abtn.pri / .vid / .ton / .sec`).
enum HomeActionKind { primary, video, tonal, secondary }

/// The big action button of the meeting card: a 56 high pill with an icon
/// box at the start.
class HomeActionButton extends StatelessWidget {
  const HomeActionButton({super.key, required this.icon, required this.label, required this.onTap, this.kind = HomeActionKind.primary});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final HomeActionKind kind;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (Color bg, Color fg, Color boxBg, Color boxFg, Border? border) = switch (kind) {
      HomeActionKind.primary => (c.btn, c.onBtn, c.onBtn.withValues(alpha: .18), c.onBtn, null),
      HomeActionKind.video => (c.aSoft, c.a, c.a, Colors.white, null),
      HomeActionKind.tonal => (c.pSoft, c.p, c.btn, c.onBtn, null),
      HomeActionKind.secondary => (c.surf, c.ink, c.sub, c.pIco, Border.all(color: c.line2)),
    };
    final radius = BorderRadius.circular(17);
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: border,
        boxShadow: kind == HomeActionKind.primary
            ? [BoxShadow(color: c.btn.withValues(alpha: .24), blurRadius: 22, offset: const Offset(0, 10))]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: boxBg, borderRadius: BorderRadius.circular(12)),
                  alignment: Alignment.center,
                  child: McIcon(icon, size: 23, color: boxFg, fill: true),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: DrawableText(text: label, size: 13.5, fontWeight: FontWeight.w700, color: fg, maxLines: 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What the next-meeting card shows.
enum HomeMeetingKind { today, live, upcoming }

/// The next meeting (`.mtc`): today with a countdown ring, live now with
/// the running minutes, or the next one with a desk-calendar date.
class HomeMeetingCard extends StatelessWidget {
  const HomeMeetingCard({
    super.key,
    required this.meeting,
    required this.kind,
    required this.onOpen,
    this.onCheckIn,
    this.onCalendar,
    this.heroTag,
  });

  final Meeting meeting;
  final HomeMeetingKind kind;
  final VoidCallback onOpen;
  final VoidCallback? onCheckIn;
  final VoidCallback? onCalendar;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final now = DateTime.now();
    final from = meeting.fromDate?.toLocal();
    final to = meeting.toDate?.toLocal();
    final time = [if (from != null) DateFormat('HH:mm').format(from), if (to != null) DateFormat('HH:mm').format(to)].join(' – ');
    final role = meeting.callerMembershipType;
    final place = meeting.location.address.isNotEmpty ? meeting.location.address : meeting.meetingPlace;

    final chips = <Widget>[];
    Widget? end;
    Widget? start;
    switch (kind) {
      case HomeMeetingKind.today:
        chips.add(McChip(s.homeToday, icon: Symbols.today_rounded));
        if (meeting.committeeName.isNotEmpty) {
          chips.add(McChip(meeting.committeeName, icon: Symbols.groups_rounded, line: true));
        }
        if (from != null) end = _Countdown(minutes: from.difference(now).inMinutes);
      case HomeMeetingKind.live:
        chips.add(McChip(s.homeLiveNow, tone: McTone.ok, dot: true));
        if (from != null) {
          chips.add(McChip(s.homeLiveFor('${math.max(0, now.difference(from).inMinutes)}'), tone: McTone.muted, icon: Symbols.timer_rounded));
        }
      case HomeMeetingKind.upcoming:
        if (from != null) {
          final days = DateUtils.dateOnly(from).difference(DateUtils.dateOnly(now)).inDays;
          chips.add(McChip(s.homeInDays(days), tone: McTone.a, icon: Symbols.event_upcoming_rounded));
          start = HomeDeskDate(date: from, color: c.a, large: true, caption: DateFormat.E(Localizations.localeOf(context).languageCode).format(from));
        }
    }

    final whoText = kind == HomeMeetingKind.live
        ? meeting.committeeName
        : (role != null ? s.homeYourRole(role.name) : meeting.committeeName);
    final fields = <(IconData, McTone, String, String, bool)>[
      if (time.isNotEmpty) (Symbols.schedule_rounded, McTone.p, s.homeTime, time, false),
      if (kind == HomeMeetingKind.upcoming && meeting.hijriDate.isNotEmpty)
        (Symbols.event_rounded, McTone.warn, s.homeHijri, meeting.hijriDate, false)
      else if (meeting.mode != null)
        (Symbols.devices_rounded, McTone.a, s.homeMode, meeting.mode!.label, false),
      if (place.isNotEmpty) (Symbols.location_on_rounded, McTone.s, s.homePlace, place, true),
    ];

    final actions = switch (kind) {
      HomeMeetingKind.today => [
          if (onCheckIn != null && meeting.mode != MeetingMode.online)
            HomeActionButton(icon: Symbols.qr_code_scanner_rounded, label: s.checkIn, onTap: onCheckIn!),
          HomeActionButton(
            icon: Symbols.co_present_rounded,
            label: s.homeOpenMeeting,
            kind: onCheckIn != null && meeting.mode != MeetingMode.online ? HomeActionKind.video : HomeActionKind.primary,
            onTap: onOpen,
          ),
        ],
      HomeMeetingKind.live => [
          HomeActionButton(icon: Symbols.co_present_rounded, label: s.homeOpenMeeting, onTap: onOpen),
          if (onCheckIn != null && meeting.mode != MeetingMode.online)
            HomeActionButton(
              icon: Symbols.qr_code_scanner_rounded,
              label: s.checkIn,
              kind: HomeActionKind.secondary,
              onTap: onCheckIn!,
            ),
        ],
      HomeMeetingKind.upcoming => [
          HomeActionButton(
            icon: Symbols.format_list_numbered_rounded,
            label: s.homeViewAgenda,
            kind: HomeActionKind.tonal,
            onTap: onOpen,
          ),
          if (onCalendar != null)
            HomeActionButton(
              icon: Symbols.calendar_month_rounded,
              label: s.homeCalendar,
              kind: HomeActionKind.secondary,
              onTap: onCalendar!,
            ),
        ],
    };

    final card = Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.line),
        boxShadow: c.shadowLg,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (start != null) ...[start, const SizedBox(width: 12)],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(spacing: 6, runSpacing: 6, children: chips),
                          const SizedBox(height: 6),
                          DrawableText(text: meeting.title, size: 17, fontWeight: FontWeight.w800, color: c.ink, maxLines: 3),
                          if (whoText.isNotEmpty) ...[
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                McIcon(
                                  kind == HomeMeetingKind.upcoming ? Symbols.star_rounded : Symbols.person_rounded,
                                  size: 16,
                                  color: kind == HomeMeetingKind.upcoming ? c.a : c.pIco,
                                  fill: true,
                                ),
                                const SizedBox(width: 5),
                                Flexible(
                                  child: DrawableText(
                                    text: whoText,
                                    size: 12.5,
                                    fontWeight: kind == HomeMeetingKind.upcoming ? FontWeight.w700 : FontWeight.w500,
                                    color: kind == HomeMeetingKind.upcoming ? c.a : c.muted,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (end != null) ...[const SizedBox(width: 12), end],
                  ],
                ),
                if (fields.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  _Fields(fields: fields),
                ],
                if (kind != HomeMeetingKind.upcoming) ...[
                  const SizedBox(height: 14),
                  _People(meeting: meeting),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 10),
                      Expanded(child: actions[i]),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (heroTag == null) return card;
    return Hero(tag: heroTag!, child: Material(type: MaterialType.transparency, child: card));
  }
}

/// The two-column field grid (`.ifg`): a soft tile, the label and value. A
/// field marked full takes the whole row.
class _Fields extends StatelessWidget {
  const _Fields({required this.fields});

  final List<(IconData, McTone, String, String, bool)> fields;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    Widget field((IconData, McTone, String, String, bool) f) => Row(
          children: [
            McTile(f.$1, tone: f.$2, size: McTileSize.sm),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrawableText(text: f.$3, size: 11.5, fontWeight: FontWeight.w500, color: c.muted),
                  DrawableText(text: f.$4, size: 13.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                ],
              ),
            ),
          ],
        );
    final half = fields.where((f) => !f.$5).toList();
    final full = fields.where((f) => f.$5).toList();
    return Column(
      children: [
        for (var i = 0; i < half.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Expanded(child: field(half[i])),
                const SizedBox(width: 12),
                Expanded(child: i + 1 < half.length ? field(half[i + 1]) : const SizedBox()),
              ],
            ),
          ),
        for (final f in full) Padding(padding: const EdgeInsets.only(bottom: 12), child: field(f)),
      ],
    );
  }
}

/// Avatars of the first invitees and "9 invited · 7 agenda items".
class _People extends StatelessWidget {
  const _People({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final people = meeting.attendeesList;
    final shown = people.take(3).toList();
    return Container(
      padding: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line2))),
      child: Row(
        children: [
          if (shown.isNotEmpty) ...[
            SizedBox(
              width: 28 + (shown.length - 1) * 20 + (people.length > 3 ? 20 : 0),
              height: 28,
              child: Stack(
                children: [
                  for (var i = 0; i < shown.length; i++)
                    PositionedDirectional(
                      start: i * 20.0,
                      child: Container(
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.surf, width: 2)),
                        child: InitialsAvatar(name: shown[i].fullName, size: 24),
                      ),
                    ),
                  if (people.length > 3)
                    PositionedDirectional(
                      start: shown.length * 20.0,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: c.sub,
                          border: Border.all(color: c.surf, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: DrawableText(text: '+${people.length - 3}', size: 10, fontWeight: FontWeight.w700, color: c.ink2),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: DrawableText(
              text: '${s.homeInvited(people.length)} · ${s.homeItems(meeting.agendaItems.length)}',
              size: 12.5,
              color: c.muted,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

/// The countdown ring (`.cdr`): minutes (or hours) to the start.
class _Countdown extends StatelessWidget {
  const _Countdown({required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final left = math.max(0, minutes);
    final (value, unit) = left == 0
        ? ('', s.homeNow)
        : left < 60
            ? ('$left', s.homeMin)
            : ('${(left / 60).round()}', s.homeHour);
    // Full when it starts; the last two hours fill the ring.
    final progress = (1 - left / 120).clamp(.04, 1.0);
    return Semantics(
      label: '${s.homeStartsIn} $value $unit',
      child: ExcludeSemantics(
        child: SizedBox(
          width: 64,
          height: 64,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 1400),
            curve: const Cubic(.2, .8, .2, 1),
            builder: (context, v, _) => CustomPaint(
              painter: _RingPainter(value: v, track: c.sub, color: c.pBright, rtl: Directionality.of(context) == TextDirection.rtl),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (value.isNotEmpty) DrawableText(text: value, size: 17, fontWeight: FontWeight.w800, color: c.ink),
                    DrawableText(text: unit, size: 10, fontWeight: FontWeight.w700, color: c.muted),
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

class _RingPainter extends CustomPainter {
  _RingPainter({required this.value, required this.track, required this.color, required this.rtl});

  final double value;
  final Color track;
  final Color color;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(4);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = track);
    final sweep = math.pi * 2 * value;
    canvas.drawArc(rect, -math.pi / 2, rtl ? -sweep : sweep, false, paint..color = color);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.value != value || old.color != color;
}

/// The desk-calendar badge (`.dcal`): two rings on top, a coloured month
/// band, the day and a caption.
class HomeDeskDate extends StatelessWidget {
  const HomeDeskDate({super.key, required this.date, required this.color, this.caption, this.large = false});

  final DateTime date;
  final Color color;
  final String? caption;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final lang = Localizations.localeOf(context).languageCode;
    final width = large ? 64.0 : 54.0;
    return SizedBox(
      width: width,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: c.surf,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: c.line),
              boxShadow: c.shadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 3),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                  ),
                  child: DrawableText(
                    text: DateFormat.MMM(lang).format(date).toUpperCase(),
                    size: 10.5,
                    fontWeight: FontWeight.w800,
                    color: c.surf,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: DrawableText(text: '${date.day}', size: large ? 26 : 22, fontWeight: FontWeight.w800, color: c.ink),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: DrawableText(
                    text: caption ?? '',
                    size: 10.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: -5,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 2; i++) ...[
                  if (i > 0) SizedBox(width: large ? 26 : 20),
                  Container(
                    width: 6,
                    height: 11,
                    decoration: BoxDecoration(
                      color: c.surf,
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(color: c.line2, width: 1.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One thing waiting for the user (an open vote, a task).
class HomeTodo {
  const HomeTodo({
    required this.icon,
    required this.tone,
    required this.type,
    required this.title,
    required this.sub,
    required this.due,
    required this.action,
    required this.onTap,
    this.urgent = false,
  });

  final IconData icon;
  final McTone tone;
  final String type;
  final String title;
  final String sub;
  final String due;
  final String action;
  final VoidCallback onTap;
  final bool urgent;
}

/// "Needs Your Attention": cards sliding sideways with page dots under them.
class HomeTodoCarousel extends StatefulWidget {
  const HomeTodoCarousel({super.key, required this.items});

  final List<HomeTodo> items;

  @override
  State<HomeTodoCarousel> createState() => _HomeTodoCarouselState();
}

class _HomeTodoCarouselState extends State<HomeTodoCarousel> {
  final _scroll = ScrollController();
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final page = (_scroll.offset / 270).round().clamp(0, widget.items.length - 1);
      if (page != _page) setState(() => _page = page);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Column(
      children: [
        SizedBox(
          height: 196,
          child: ListView.separated(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
            itemCount: widget.items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) => McRise(step: 6 + i, child: _TodoCard(item: widget.items[i])),
          ),
        ),
        if (widget.items.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.items.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: i == _page ? 22 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == _page ? c.pBright : c.line2,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ],
            ],
          ),
      ],
    );
  }
}

class _TodoCard extends StatelessWidget {
  const _TodoCard({required this.item});

  final HomeTodo item;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (_, strong) = c.tone(item.tone);
    return Container(
      width: 258,
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.line),
        boxShadow: c.shadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: item.onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    McSolidTile(item.icon, color: strong),
                    const Spacer(),
                    McChip(item.type, tone: item.tone),
                  ],
                ),
                const SizedBox(height: 10),
                DrawableText(text: item.title, size: 14.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                const SizedBox(height: 4),
                DrawableText(text: item.sub, size: 12, color: c.muted, maxLines: 2),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line2))),
                  child: Row(
                    children: [
                      McIcon(Symbols.schedule_rounded, size: 16, color: item.urgent ? c.warn : c.muted),
                      const SizedBox(width: 5),
                      Expanded(
                        child: DrawableText(text: item.due, size: 12, fontWeight: FontWeight.w600, color: c.ink2, maxLines: 1),
                      ),
                      McPillButton(
                        text: item.action,
                        height: 34,
                        onTap: item.onTap,
                        trailing: Padding(
                          padding: const EdgeInsetsDirectional.only(start: 4),
                          child: McIcon(Symbols.arrow_forward_rounded, size: 16, color: c.p, mirror: true),
                        ),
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

/// "Needs Your Attention" on a tablet (`.tdr`): one row per item, the
/// action at its end.
class HomeTodoList extends StatelessWidget {
  const HomeTodoList({super.key, required this.items});

  final List<HomeTodo> items;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, item) in items.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: McRise(
              step: 6 + i.clamp(0, 6),
              child: McCard(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
                onTap: item.onTap,
                child: Row(
                  children: [
                    McTile(item.icon, tone: item.tone),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              DrawableText(text: item.title, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                              McChip(item.type, tone: item.tone),
                            ],
                          ),
                          const SizedBox(height: 3),
                          DrawableText(text: item.sub, size: 12, color: c.muted, maxLines: 2),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              McIcon(Symbols.schedule_rounded, size: 16, color: item.urgent ? c.warn : c.muted),
                              const SizedBox(width: 5),
                              Flexible(
                                child: DrawableText(
                                  text: item.due,
                                  size: 12,
                                  fontWeight: FontWeight.w600,
                                  color: c.ink2,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    McPillButton(
                      text: item.action,
                      height: 36,
                      onTap: item.onTap,
                      trailing: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 4),
                        child: McIcon(Symbols.arrow_forward_rounded, size: 16, color: c.p, mirror: true),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// "All Caught Up": nothing is waiting.
class HomeCaughtUp extends StatelessWidget {
  const HomeCaughtUp({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return McCard(
      roomy: true,
      child: Row(
        children: [
          McSolidTile(Symbols.task_alt_rounded, color: c.ok, size: McTileSize.lg),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: s.homeCaughtTitle, size: 14.5, fontWeight: FontWeight.w700, color: c.ink),
                const SizedBox(height: 2),
                DrawableText(text: s.homeCaughtSub, size: 12, color: c.muted, maxLines: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A committee on Home (`.cmc`): tile, name, role and members, the next
/// meeting as a desk date and this year's meetings as a timeline.
class HomeCommitteeCard extends StatelessWidget {
  const HomeCommitteeCard({
    super.key,
    required this.name,
    required this.role,
    required this.members,
    required this.tone,
    required this.held,
    required this.total,
    required this.onTap,
    this.next,
  });

  final String name;
  final MembershipType role;
  final int members;
  final McTone tone;
  final int held;
  final int total;
  final DateTime? next;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final (soft, strong) = c.tone(tone);
    final roleIcon = switch (role) {
      MembershipType.chair => Symbols.star_rounded,
      MembershipType.secretary => Symbols.edit_note_rounded,
      _ => Symbols.person_rounded,
    };
    final low = total > 0 && held / total < .6 && held < total;
    final line = low ? c.warn : strong;
    final lineSoft = low ? c.warnSoft : soft;
    return McCard(
      roomy: true,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              McSolidTile(
                switch (tone) {
                  McTone.a => Symbols.insights_rounded,
                  McTone.s => Symbols.badge_rounded,
                  _ => Symbols.fact_check_rounded,
                },
                color: strong,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(text: name, size: 14.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            McIcon(roleIcon, size: 15, color: strong, fill: true),
                            const SizedBox(width: 3),
                            DrawableText(text: role.name, size: 12, fontWeight: FontWeight.w700, color: strong),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            McIcon(Symbols.group_rounded, size: 15, color: c.muted),
                            const SizedBox(width: 3),
                            DrawableText(text: s.homeMembers(members), size: 12, color: c.muted),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Semantics(
                label: next == null
                    ? '${s.homeNextMeeting}: ${s.homeNoNext}'
                    : '${s.homeNextMeeting}: ${MaterialLocalizations.of(context).formatMediumDate(next!)}',
                child: ExcludeSemantics(
                  child: next == null
                      ? const SizedBox(width: 54)
                      : HomeDeskDate(date: next!, color: strong, caption: s.homeNext),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (total > 0) ...[
            _Timeline(held: held, total: total, color: line, soft: lineSoft),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              if (low) ...[McIcon(Symbols.warning_rounded, size: 15, color: c.warn), const SizedBox(width: 4)],
              Expanded(
                child: DrawableText(
                  text: total > 0 ? s.homeHeldIn('${DateTime.now().year}') : s.homeNoMeetingsYear,
                  size: 12,
                  fontWeight: low ? FontWeight.w600 : FontWeight.w400,
                  color: low ? c.warn : c.muted,
                ),
              ),
              if (total > 0) DrawableText(text: s.homeHeldOf('$held', '$total'), size: 12, fontWeight: FontWeight.w800, color: c.ink),
            ],
          ),
        ],
      ),
    );
  }
}

/// This year's meetings (`.mtl`): a dot per meeting on a line, ticked when
/// held, ringed for the next one.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.held, required this.total, required this.color, required this.soft});

  final int held;
  final int total;
  final Color color;
  final Color soft;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    // Long years: keep the dots readable.
    final count = math.min(total, 12);
    final done = total == count ? held : (held * count / total).round();
    return SizedBox(
      height: 26,
      child: LayoutBuilder(
        builder: (context, box) {
          final ratio = count > 1 ? (math.max(done, 1) - 1) / (count - 1) : 0.0;
          return Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              PositionedDirectional(
                start: 11,
                end: 11,
                child: Container(height: 3, decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(3))),
              ),
              PositionedDirectional(
                start: 11,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: done == 0 ? 0 : ratio),
                  duration: const Duration(milliseconds: 900),
                  curve: const Cubic(.2, .8, .2, 1),
                  builder: (_, v, _) => Container(
                    width: (box.maxWidth - 22) * v,
                    height: 3,
                    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < count; i++)
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i < done ? color : c.surf,
                        border: Border.all(color: i <= done ? color : c.line2, width: 2),
                        boxShadow: i == done ? [BoxShadow(color: soft, spreadRadius: 4)] : null,
                      ),
                      alignment: Alignment.center,
                      child: i < done
                          ? const McIcon(Symbols.check_rounded, size: 14, color: Colors.white)
                          : i == done
                              ? Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle))
                              : null,
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// No committees yet: a round table whose chairs appear one by one (your
/// seat lights up), what a committee brings, Refresh, then two things to do.
class HomeEmptyCommittees extends StatelessWidget {
  const HomeEmptyCommittees({super.key, required this.onRefresh, required this.onProfile, required this.onNotifications});

  final VoidCallback onRefresh;
  final VoidCallback onProfile;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        McRise(
          step: 3,
          child: McCard(
            padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
            child: Column(
              children: [
                const _Table(),
                const SizedBox(height: 14),
                DrawableText(text: s.homeEmptyTitle, size: 19, fontWeight: FontWeight.w800, color: c.ink, textAlign: TextAlign.center),
                const SizedBox(height: 6),
                DrawableText(text: s.homeEmptySub, size: 13.5, color: c.muted, textAlign: TextAlign.center, maxLines: 3),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    McChip(s.homeEMeet, icon: Symbols.event_rounded),
                    McChip(s.homeEVote, tone: McTone.a, icon: Symbols.how_to_vote_rounded),
                    McChip(s.homeEMin, tone: McTone.s, icon: Symbols.description_rounded),
                  ],
                ),
                const SizedBox(height: 8),
                McPillButton(text: s.homeRefresh, icon: Symbols.refresh_rounded, onTap: onRefresh),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        McRise(
          step: 5,
          child: HomeSectionHeader(icon: Symbols.lightbulb_rounded, title: s.homeHelpTitle, color: c.navIcons[0]),
        ),
        const SizedBox(height: 10),
        McRise(step: 6, child: _HelpRow(icon: Symbols.badge_rounded, tone: McTone.a, title: s.homeH1, sub: s.homeH1s, onTap: onProfile)),
        const SizedBox(height: 10),
        McRise(
          step: 7,
          child: _HelpRow(icon: Symbols.notifications_rounded, tone: McTone.s, title: s.homeH2, sub: s.homeH2s, onTap: onNotifications),
        ),
      ],
    );
  }
}

class _HelpRow extends StatelessWidget {
  const _HelpRow({required this.icon, required this.tone, required this.title, required this.sub, required this.onTap});

  final IconData icon;
  final McTone tone;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (_, strong) = c.tone(tone);
    return McCard(
      roomy: true,
      onTap: onTap,
      child: Row(
        children: [
          McSolidTile(icon, color: strong),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: title, size: 14.5, fontWeight: FontWeight.w700, color: c.ink),
                const SizedBox(height: 2),
                DrawableText(text: sub, size: 12, color: c.muted, maxLines: 3),
              ],
            ),
          ),
          McIcon(Symbols.chevron_right_rounded, color: c.muted, mirror: true),
        ],
      ),
    );
  }
}

/// The round table with six chairs popping in; the one at the bottom is
/// "Your Seat" and lights up.
class _Table extends StatefulWidget {
  const _Table();

  @override
  State<_Table> createState() => _TableState();
}

class _TableState extends State<_Table> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
    return ExcludeSemantics(
      child: SizedBox(
        width: 170,
        height: 150,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value * 1.4;
            return Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                for (var i = 0; i < 6; i++)
                  Builder(
                    builder: (context) {
                      final a = (i * 60 + 90) * math.pi / 180;
                      final me = i == 0;
                      final p = Curves.easeOutBack.transform(((t - .45 - i * .07) / .45).clamp(0.0, 1.0));
                      return Transform.translate(
                        offset: Offset(math.cos(a) * 58, math.sin(a) * 50 - 8),
                        child: Transform.scale(
                          scale: p,
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: me ? c.btn : c.sub,
                              border: Border.all(color: me ? c.btn : c.line2, width: 2),
                              boxShadow: me ? [BoxShadow(color: c.pSoft, spreadRadius: 4)] : null,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                Transform.translate(
                  offset: const Offset(0, -8),
                  child: Container(
                    width: 80,
                    height: 64,
                    decoration: BoxDecoration(
                      color: c.pSoft,
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: c.pSoft2),
                    ),
                    alignment: Alignment.center,
                    child: McIcon(Symbols.diversity_3_rounded, size: 30, color: c.pIco),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  child: Opacity(
                    opacity: ((t - .8) / .3).clamp(0.0, 1.0),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 20),
                      padding: const EdgeInsetsDirectional.fromSTEB(7, 1, 10, 1),
                      decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(99)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          McIcon(Symbols.add_rounded, size: 13, color: c.onBtn),
                          const SizedBox(width: 2),
                          DrawableText(text: s.homeYourSeat, size: 11, fontWeight: FontWeight.w700, color: c.onBtn),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

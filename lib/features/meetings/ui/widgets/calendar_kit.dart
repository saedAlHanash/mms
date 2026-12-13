import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/hijri.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/generated/l10n.dart';

/// The committee colours of the meetings on a day (one dot each, three at
/// most).
typedef CalDots = List<Color> Function(DateTime day);

DateTime calDay(DateTime d) => DateTime(d.year, d.month, d.day);

bool _weekend(DateTime d) => d.weekday == DateTime.friday || d.weekday == DateTime.saturday;

/// The month bar (`.mbar`): previous, the month with its Hijri months under
/// it (tap to choose a month), next.
class CalMonthBar extends StatelessWidget {
  const CalMonthBar({super.key, required this.month, required this.onPrev, required this.onNext, this.onTitle});

  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback? onTitle;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final title = '${DateFormat.MMMM(lang).format(month)} ${month.year}';
    return Row(
      children: [
        _NavButton(icon: Symbols.chevron_left_rounded, tooltip: s.calPrevMonth, onTap: onPrev),
        Expanded(
          child: Semantics(
            button: onTitle != null,
            label: '$title, ${Hijri.monthSpan(month, lang)}',
            excludeSemantics: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onTitle,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DrawableText(text: title, size: 15.5, fontWeight: FontWeight.w800, color: c.ink),
                        if (onTitle != null) ...[
                          const SizedBox(width: 2),
                          McIcon(Symbols.expand_more_rounded, size: 20, color: c.muted),
                        ],
                      ],
                    ),
                    DrawableText(text: Hijri.monthSpan(month, lang), size: 11.5, fontWeight: FontWeight.w600, color: c.muted),
                  ],
                ),
              ),
            ),
          ),
        ),
        _NavButton(icon: Symbols.chevron_right_rounded, tooltip: s.calNextMonth, onTap: onNext),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Tooltip(
      message: tooltip,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Center(
          child: Material(
            color: c.surf,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: c.line2)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onTap,
              child: SizedBox(width: 38, height: 38, child: Center(child: McIcon(icon, size: 20, color: c.ink2, mirror: true))),
            ),
          ),
        ),
      ),
    );
  }
}

/// The seven-day grid (`.cal7`): Sunday first, Friday and Saturday in rose,
/// today ringed, the picked day solid, a dot per committee on meeting days.
/// The days wave in the first time it shows. Swipe sideways to change month.
class CalMonthGrid extends StatefulWidget {
  const CalMonthGrid({
    super.key,
    required this.month,
    required this.selected,
    required this.dots,
    required this.onPick,
    this.big = true,
    this.onSwipe,
  });

  final DateTime month;
  final DateTime selected;
  final CalDots dots;
  final ValueChanged<DateTime> onPick;
  final bool big;

  /// +1 for the next month, -1 for the previous one.
  final ValueChanged<int>? onSwipe;

  @override
  State<CalMonthGrid> createState() => _CalMonthGridState();
}

class _CalMonthGridState extends State<CalMonthGrid> with SingleTickerProviderStateMixin {
  late final _wave = AnimationController(vsync: this, duration: const Duration(milliseconds: 1250));
  int _dir = 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_wave.status == AnimationStatus.dismissed) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _wave.value = 1;
      } else {
        _wave.forward();
      }
    }
  }

  @override
  void didUpdateWidget(covariant CalMonthGrid old) {
    super.didUpdateWidget(old);
    if (old.month != widget.month) _dir = widget.month.isAfter(old.month) ? 1 : -1;
  }

  @override
  void dispose() {
    _wave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final lang = Localizations.localeOf(context).languageCode;
    // Sunday 2 Jan 2000 → narrow weekday names in this language.
    final names = [for (var i = 0; i < 7; i++) DateFormat.E(lang).format(DateTime(2000, 1, 2 + i))];
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: widget.onSwipe == null
          ? null
          : (d) {
              final v = d.primaryVelocity ?? 0;
              if (v.abs() < 200) return;
              // Swiping towards the reading direction goes forward.
              widget.onSwipe!(((v < 0) != rtl) ? 1 : -1);
            },
      child: Column(
        children: [
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: DrawableText(
                      text: names[i],
                      size: 11.5,
                      fontWeight: FontWeight.w700,
                      color: i >= 5 ? c.s : c.muted,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                  ),
                ),
            ],
          ),
          AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 260),
            transitionBuilder: (child, a) {
              final incoming = child.key == ValueKey(widget.month);
              final dx = (incoming ? .12 : -.12) * _dir * (rtl ? -1 : 1);
              return FadeTransition(
                opacity: a,
                child: SlideTransition(position: Tween(begin: Offset(dx, 0), end: Offset.zero).animate(a), child: child),
              );
            },
            layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
            child: KeyedSubtree(key: ValueKey(widget.month), child: _days(context)),
          ),
        ],
      ),
    );
  }

  Widget _days(BuildContext context) {
    final first = DateTime(widget.month.year, widget.month.month);
    final offset = first.weekday % 7;
    final count = DateUtils.getDaysInMonth(first.year, first.month);
    final rows = ((offset + count) / 7).ceil();
    final today = calDay(DateTime.now());
    final cells = [for (var i = 0; i < rows * 7; i++) DateTime(first.year, first.month, 1 - offset + i)];
    return Column(
      children: [
        for (var r = 0; r < rows; r++)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              children: [
                for (var col = 0; col < 7; col++)
                  Expanded(
                    child: _waveIn(
                      r * 7 + col,
                      _DayCell(
                        day: cells[r * 7 + col],
                        out: cells[r * 7 + col].month != first.month,
                        today: cells[r * 7 + col] == today,
                        selected: cells[r * 7 + col] == calDay(widget.selected),
                        past: cells[r * 7 + col].isBefore(today),
                        dots: widget.dots(cells[r * 7 + col]),
                        big: widget.big,
                        onTap: () => widget.onPick(cells[r * 7 + col]),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _waveIn(int k, Widget child) {
    final start = math.min(.62, k * .016 / 1.25 + .1);
    final a = CurvedAnimation(parent: _wave, curve: Interval(start, math.min(1, start + .36), curve: const Cubic(.2, .8, .2, 1)));
    return AnimatedBuilder(
      animation: a,
      builder: (_, child) => Opacity(
        opacity: a.value,
        child: Transform.translate(
          offset: Offset(0, 8 * (1 - a.value)),
          child: Transform.scale(scale: .9 + .1 * a.value, child: child),
        ),
      ),
      child: child,
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.out,
    required this.today,
    required this.selected,
    required this.past,
    required this.dots,
    required this.big,
    required this.onTap,
  });

  final DateTime day;
  final bool out;
  final bool today;
  final bool selected;
  final bool past;
  final List<Color> dots;
  final bool big;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final lang = Localizations.localeOf(context).languageCode;
    final Color fg;
    if (selected) {
      fg = c.onBtn;
    } else if (out) {
      fg = c.faint.withValues(alpha: today ? 1 : .55);
    } else if (_weekend(day)) {
      fg = c.s;
    } else if (past) {
      fg = c.muted;
    } else {
      fg = c.ink;
    }
    final shown = dots.take(3).toList();
    final label = '${DateFormat.yMMMMEEEEd(lang).format(day)}'
        '${shown.isEmpty ? '' : ', ${S.of(context).meetingsCount(dots.length)}'}';
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: big ? 48 : 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              width: big ? 42 : 40,
              height: big ? 44 : 40,
              padding: EdgeInsets.only(top: big ? 7 : 0),
              alignment: big ? Alignment.topCenter : Alignment.center,
              decoration: BoxDecoration(
                color: selected ? c.btn : Colors.transparent,
                borderRadius: BorderRadius.circular(big ? 14 : 13),
                border: today && !selected ? Border.all(color: c.pBright, width: 2) : null,
                // Same shadows either way, only their colours fade: easeOutBack overshoots past 1,
                // and fading a shadow to null at t > 1 scales its blur below 0 and asserts.
                boxShadow: [
                  if (today) BoxShadow(color: selected ? c.surf : c.surf.withValues(alpha: 0), spreadRadius: 2),
                  if (today) BoxShadow(color: selected ? c.pBright : c.pBright.withValues(alpha: 0), spreadRadius: 4),
                  BoxShadow(color: c.btn.withValues(alpha: selected ? .35 : 0), offset: const Offset(0, 8), blurRadius: 16),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  DrawableText(
                    text: '${day.day}',
                    size: 14,
                    fontWeight: selected || today ? FontWeight.w800 : (out ? FontWeight.w500 : FontWeight.w600),
                    color: fg,
                  ),
                  if (shown.isNotEmpty)
                    Positioned(
                      bottom: big ? 6 : 4,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < shown.length; i++)
                            Container(
                              width: big ? 6 : 5,
                              height: big ? 6 : 5,
                              margin: EdgeInsets.only(left: i == 0 ? 0 : 3),
                              decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? c.onBtn : shown[i]),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One filter on the band: "All" or a committee.
class CalFilter {
  const CalFilter({required this.id, required this.label, required this.icon, required this.color, required this.count});

  /// Null for "All".
  final String? id;
  final String label;
  final IconData icon;
  final Color color;
  final int count;
}

/// The committee filters (`.cfil`): a glass track of tiles; the chosen one
/// is a raised card with its committee colour. More than four scroll.
class CalFilterTrack extends StatelessWidget {
  const CalFilterTrack({
    super.key,
    required this.items,
    required this.selected,
    required this.onChanged,
    this.label,
    this.countText,
  });

  final List<CalFilter> items;
  final String? selected;
  final ValueChanged<String?> onChanged;

  /// What the track filters, for screen readers (meetings by default).
  final String? label;

  /// "3 meetings" by default.
  final String Function(int count)? countText;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label ?? S.of(context).calFilterBy,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withValues(alpha: .2)),
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final fit = items.length <= 4;
            final w = fit ? (box.maxWidth - 4 * (items.length - 1)) / items.length : (box.maxWidth - 12) / 4.4;
            final tiles = [
              for (var i = 0; i < items.length; i++)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 4),
                  child: SizedBox(width: w, child: _FilterTile(item: items[i], on: items[i].id == selected, countText: countText, onTap: () => onChanged(items[i].id))),
                ),
            ];
            return fit
                ? Row(children: tiles)
                : SingleChildScrollView(scrollDirection: Axis.horizontal, clipBehavior: Clip.none, child: Row(children: tiles));
          },
        ),
      ),
    );
  }
}

class _FilterTile extends StatelessWidget {
  const _FilterTile({required this.item, required this.on, required this.onTap, this.countText});

  final CalFilter item;
  final bool on;
  final String Function(int count)? countText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final onIcon = c.isDark ? c.bg : Colors.white;
    return Semantics(
      button: true,
      selected: on,
      label: '${item.label}, ${countText?.call(item.count) ?? S.of(context).meetingsCount(item.count)}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 320),
          curve: const Cubic(.3, 1.3, .5, 1),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
          decoration: BoxDecoration(
            color: on ? c.surf : Colors.transparent,
            borderRadius: BorderRadius.circular(17),
            // Same shadow both ways, only the colour fades: the curve overshoots past 1, and
            // fading a shadow to null at t > 1 scales its blur below 0 and asserts.
            boxShadow: [BoxShadow(color: on ? const Color(0x2E000000) : Colors.transparent, offset: const Offset(0, 10), blurRadius: 22)],
          ),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: on ? item.color : Colors.white.withValues(alpha: .16),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: on ? [BoxShadow(color: item.color.withValues(alpha: .4), offset: const Offset(0, 6), blurRadius: 14)] : null,
                    ),
                    alignment: Alignment.center,
                    child: McIcon(item.icon, size: 20, color: on ? onIcon : Colors.white, fill: on),
                  ),
                  if (item.count > 0)
                    PositionedDirectional(
                      top: -5,
                      start: 22,
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 17),
                        height: 17,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: on ? c.ink : Colors.white,
                          borderRadius: BorderRadius.circular(99),
                          boxShadow: on ? [BoxShadow(color: c.surf, spreadRadius: 2)] : null,
                        ),
                        alignment: Alignment.center,
                        child: DrawableText(
                          text: item.count > 99 ? '99+' : '${item.count}',
                          size: 10,
                          fontWeight: FontWeight.w800,
                          color: on ? c.surf : c.hero,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              DrawableText(
                text: item.label,
                size: 11.5,
                fontWeight: on ? FontWeight.w700 : FontWeight.w600,
                color: on ? c.ink : Colors.white.withValues(alpha: .86),
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A meeting on the picked day (`.agm`): start and end, a bar in the
/// committee colour, title, committee, place, its state and one more fact.
class CalAgendaCard extends StatelessWidget {
  const CalAgendaCard({super.key, required this.meeting, required this.color, required this.onTap, this.showCommittee = true});

  final Meeting meeting;
  final Color color;
  final ValueChanged<Rect?> onTap;
  final bool showCommittee;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final m = meeting;
    final hm = DateFormat('HH:mm');
    final from = m.fromDate?.toLocal();
    final to = m.toDate?.toLocal();
    final now = DateTime.now();

    final (McTone tone, IconData sIcon, String state) = switch (m.status) {
      MeetingStatus.running => (McTone.ok, Symbols.radio_button_checked_rounded, s.calLiveNow),
      MeetingStatus.completed || MeetingStatus.archived => (McTone.ok, Symbols.check_circle_rounded, m.status.realName),
      MeetingStatus.canceled => (McTone.bad, Symbols.cancel_rounded, m.status.realName),
      MeetingStatus.postponed => (McTone.warn, Symbols.update_rounded, m.status.realName),
      _ when from != null && from.isAfter(now) && from.difference(now).inMinutes < 120 =>
        (McTone.warn, Symbols.schedule_rounded, s.calInMinutes(math.max(1, from.difference(now).inMinutes))),
      _ => (McTone.p, Symbols.schedule_rounded, m.status.realName),
    };

    final (IconData, String)? extra = (m.status == MeetingStatus.completed || m.status == MeetingStatus.archived) &&
            m.minutes.isPublished
        ? (Symbols.description_rounded, s.calMinutesPublished)
        : m.mode == null
            ? null
            : (
                switch (m.mode!) {
                  MeetingMode.inPerson => Symbols.groups_rounded,
                  MeetingMode.online => Symbols.videocam_rounded,
                  MeetingMode.hybrid => Symbols.devices_rounded,
                },
                m.mode!.label,
              );

    final online = m.mode == MeetingMode.online;
    final place = m.meetingPlace.trim().isNotEmpty ? m.meetingPlace : (online ? m.mode!.label : '');

    return Builder(
      builder: (context) => McCard(
        roomy: true,
        onTap: () {
          final box = context.findRenderObject() as RenderBox?;
          onTap(box != null && box.hasSize ? box.localToGlobal(Offset.zero) & box.size : null);
        },
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 46,
                child: Column(
                  children: [
                    const SizedBox(height: 2),
                    DrawableText(text: from == null ? '--:--' : hm.format(from), size: 15, fontWeight: FontWeight.w800, color: c.ink),
                    if (to != null) DrawableText(text: hm.format(to), size: 12, fontWeight: FontWeight.w600, color: c.muted),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(width: 4, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawableText(text: m.title, size: 14.5, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                    if (showCommittee && m.committeeName.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          Flexible(child: DrawableText(text: m.committeeName, size: 12.5, color: c.muted, maxLines: 1)),
                        ],
                      ),
                    ],
                    if (place.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          McIcon(online ? Symbols.videocam_rounded : Symbols.location_on_rounded, size: 16, color: c.pIco),
                          const SizedBox(width: 6),
                          Flexible(child: DrawableText(text: place, size: 12.5, color: c.muted, maxLines: 1)),
                        ],
                      ),
                    ],
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        McChip(state, tone: tone, icon: sIcon),
                        if (extra != null) McChip(extra.$2, icon: extra.$1, line: true),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Center(child: McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The picked day has no meeting (`.emp4`): an empty calendar page for that
/// day drops in with a badge that pops once, a hint, and the next meeting.
class CalEmptyDay extends StatefulWidget {
  const CalEmptyDay({super.key, required this.day, this.next, this.onNext});

  final DateTime day;
  final Meeting? next;
  final VoidCallback? onNext;

  @override
  State<CalEmptyDay> createState() => _CalEmptyDayState();
}

class _CalEmptyDayState extends State<CalEmptyDay> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.status == AnimationStatus.dismissed) {
      MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final next = widget.next;
    final nextDate = next?.fromDate?.toLocal();
    return McCard(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      child: Column(
        children: [
          ExcludeSemantics(child: _CalArt(day: widget.day, anim: _c)),
          const SizedBox(height: 4),
          DrawableText(
            text: s.calEmptyDay(DateFormat('EEE d MMM', lang).format(widget.day)),
            size: 16,
            fontWeight: FontWeight.w800,
            color: c.ink,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          DrawableText(text: s.calEmptyHint, size: 13, color: c.muted, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Material(
            color: c.sub,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: widget.onNext,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const McTile(Symbols.event_upcoming_rounded, size: McTileSize.sm),
                    const SizedBox(width: 12),
                    Expanded(
                      child: next == null || nextDate == null
                          ? DrawableText(text: s.calNoUpcoming, size: 13.5, fontWeight: FontWeight.w600, color: c.muted)
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DrawableText(
                                  text: s.calNextOn(DateFormat('EEE d MMM', lang).format(nextDate)),
                                  size: 12,
                                  fontWeight: FontWeight.w600,
                                  color: c.muted,
                                ),
                                const SizedBox(height: 2),
                                DrawableText(text: next.title, size: 14, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1),
                              ],
                            ),
                    ),
                    if (next != null) McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalArt extends StatelessWidget {
  const _CalArt({required this.day, required this.anim});

  final DateTime day;
  final Animation<double> anim;

  Animation<double> _part(double a, double b, [Curve curve = const Cubic(.2, .8, .2, 1.2)]) =>
      CurvedAnimation(parent: anim, curve: Interval(a, b, curve: curve));

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final lang = Localizations.localeOf(context).languageCode;
    final p2 = _part(.0, .47);
    final p1 = _part(.1, .57);
    final badge = _part(.45, .85, const Cubic(.2, .8, .2, 1.5));
    final sparks = [_part(.6, .9), _part(.66, .96), _part(.72, 1)];
    final band = c.isDark ? c.pSoft : c.p;
    final bandInk = c.isDark ? c.pIco : Colors.white;

    Widget drop(Animation<double> a, double angle, Widget child) => AnimatedBuilder(
          animation: a,
          builder: (_, child) => Opacity(
            opacity: a.value.clamp(0, 1),
            child: Transform.translate(
              offset: Offset(0, -24 * (1 - a.value)),
              child: Transform.rotate(angle: angle * a.value, child: child),
            ),
          ),
          child: child,
        );

    Widget pop(Animation<double> a, Widget child) => AnimatedBuilder(
          animation: a,
          builder: (_, child) => Transform.scale(scale: a.value.clamp(0, 1.2), child: child),
          child: child,
        );

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final art = SizedBox(
      width: 170,
      height: 132,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 40,
            top: 16,
            child: drop(
              p2,
              -9 * math.pi / 180,
              Container(
                width: 86,
                height: 100,
                decoration: BoxDecoration(
                  color: c.sub,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.line2),
                ),
              ),
            ),
          ),
          Positioned(
            left: 46,
            top: 10,
            child: drop(
              p1,
              5 * math.pi / 180,
              Container(
                width: 88,
                height: 104,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: c.surf,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.line2),
                  boxShadow: [
                    BoxShadow(color: c.isDark ? const Color(0x73000000) : const Color(0x24101828), offset: const Offset(0, 12), blurRadius: 26),
                  ],
                ),
                child: Transform.flip(
                  flipX: rtl,
                  child: Column(
                    children: [
                      Container(
                        height: 26,
                        width: double.infinity,
                        color: band,
                        alignment: Alignment.center,
                        child: DrawableText(
                          text: DateFormat(lang == 'ar' ? 'MMMM' : 'MMM', lang).format(day).toUpperCase(),
                          size: 11,
                          fontWeight: FontWeight.w800,
                          color: bandInk,
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      DrawableText(text: '${day.day}', size: 34, fontWeight: FontWeight.w800, color: c.ink),
                      const SizedBox(height: 4),
                      _dash(c.line2, 56),
                      const SizedBox(height: 6),
                      _dash(c.line2, 38),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 22,
            bottom: 6,
            child: pop(
              badge,
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: c.s,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: c.surf, spreadRadius: 4),
                    BoxShadow(color: c.s.withValues(alpha: .35), offset: const Offset(0, 8), blurRadius: 18),
                  ],
                ),
                alignment: Alignment.center,
                child: Transform.flip(flipX: rtl, child: McIcon(Symbols.event_busy_rounded, size: 22, color: c.onS, fill: true)),
              ),
            ),
          ),
          Positioned(left: 18, top: 34, child: pop(sparks[0], _spark(c.a, 8))),
          Positioned(left: 150, top: 22, child: pop(sparks[1], _spark(c.warn, 6))),
          Positioned(left: 28, top: 96, child: pop(sparks[2], _spark(c.pBright, 6))),
        ],
      ),
    );
    // The page leans the other way in right-to-left, as in the design.
    return rtl ? Transform.flip(flipX: true, child: art) : art;
  }

  Widget _dash(Color color, double width) => SizedBox(
        width: width,
        height: 2,
        child: LayoutBuilder(
          builder: (_, box) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [for (var i = 0; i < (box.maxWidth / 6).floor(); i++) Container(width: 3, height: 2, color: color)],
          ),
        ),
      );

  Widget _spark(Color color, double size) =>
      Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

// ---------------------------------------------------------------- sheets --

class _SheetButtons extends StatelessWidget {
  const _SheetButtons({required this.primary, required this.icon, required this.onPrimary});

  final String primary;
  final IconData icon;
  final VoidCallback onPrimary;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 46,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: c.line2, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                foregroundColor: c.ink,
              ),
              child: DrawableText(text: S.of(context).cancel, size: 13.5, fontWeight: FontWeight.w700, color: c.ink),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 46,
            child: FilledButton(
              onPressed: onPrimary,
              style: FilledButton.styleFrom(
                backgroundColor: c.btn,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  McIcon(icon, size: 21, color: c.onBtn, fill: true),
                  const SizedBox(width: 8),
                  Flexible(child: DrawableText(text: primary, size: 13.5, fontWeight: FontWeight.w700, color: c.onBtn, maxLines: 1)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Go to Date": the month with its Hijri months, quick choices (today,
/// tomorrow, the next meeting) and a legend. Returns the picked day.
Future<DateTime?> showCalGoToSheet(
  BuildContext context, {
  required DateTime initial,
  required CalDots dots,
  DateTime? nextMeeting,
}) {
  final lang = Localizations.localeOf(context).languageCode;
  final picked = ValueNotifier(calDay(initial));
  return showMcSheet<DateTime>(
    context,
    title: S.of(context).calGoTo,
    icon: Symbols.event_rounded,
    child: ValueListenableBuilder(
      valueListenable: picked,
      builder: (context, day, _) => _GoToBody(
        day: day,
        dots: dots,
        nextMeeting: nextMeeting,
        lang: lang,
        onPick: (d) => picked.value = d,
      ),
    ),
    footer: Builder(
      builder: (context) => _SheetButtons(
        primary: S.of(context).calShowDay,
        icon: Symbols.check_rounded,
        onPrimary: () => Navigator.of(context).pop(picked.value),
      ),
    ),
  ).whenComplete(picked.dispose);
}

class _GoToBody extends StatefulWidget {
  const _GoToBody({required this.day, required this.dots, required this.onPick, required this.lang, this.nextMeeting});

  final DateTime day;
  final CalDots dots;
  final ValueChanged<DateTime> onPick;
  final String lang;
  final DateTime? nextMeeting;

  @override
  State<_GoToBody> createState() => _GoToBodyState();
}

class _GoToBodyState extends State<_GoToBody> {
  late DateTime _month = DateTime(widget.day.year, widget.day.month);

  void _pick(DateTime d) {
    setState(() => _month = DateTime(d.year, d.month));
    widget.onPick(calDay(d));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final today = calDay(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: DrawableText(
            text: DateFormat.yMMMMEEEEd(widget.lang).format(widget.day),
            size: 12.5,
            fontWeight: FontWeight.w600,
            color: c.muted,
          ),
        ),
        const SizedBox(height: 8),
        CalMonthBar(
          month: _month,
          onPrev: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
          onNext: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
        ),
        const SizedBox(height: 6),
        CalMonthGrid(
          month: _month,
          selected: widget.day,
          dots: widget.dots,
          big: false,
          onPick: _pick,
          onSwipe: (d) => setState(() => _month = DateTime(_month.year, _month.month + d)),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            _QuickChip(icon: Symbols.today_rounded, label: s.today, onTap: () => _pick(today)),
            _QuickChip(icon: Symbols.event_rounded, label: s.calTomorrow, onTap: () => _pick(today.add(const Duration(days: 1)))),
            if (widget.nextMeeting != null)
              _QuickChip(icon: Symbols.event_upcoming_rounded, label: s.calNextMeeting, onTap: () => _pick(widget.nextMeeting!)),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            _Legend(
              mark: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: c.pBright, width: 2)),
              ),
              text: s.today,
            ),
            _Legend(
              mark: Container(width: 7, height: 7, decoration: BoxDecoration(color: c.pBright, shape: BoxShape.circle)),
              text: s.calLegendMeeting,
            ),
            _Legend(
              mark: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: c.sSoft,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: c.s),
                ),
              ),
              text: s.calLegendWeekend,
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Material(
      color: c.sub,
      shape: StadiumBorder(side: BorderSide(color: c.line)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                McIcon(icon, size: 16, color: c.pIco),
                const SizedBox(width: 5),
                DrawableText(text: label, size: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.mark, required this.text});

  final Widget mark;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 6),
        DrawableText(text: text, size: 12, fontWeight: FontWeight.w600, color: context.mc.muted),
      ],
    );
  }
}

/// A committee in the month sheet's legend.
typedef CalLegendItem = ({String name, Color color});

/// "Choose a Month": years in a row, then twelve months, each with a dot per
/// committee that met in it; this month is ringed. Returns the month.
Future<DateTime?> showCalMonthSheet(
  BuildContext context, {
  required DateTime initial,
  required List<Color> Function(int year, int month) dots,
  List<CalLegendItem> legend = const [],
}) {
  final picked = ValueNotifier(DateTime(initial.year, initial.month));
  final lang = Localizations.localeOf(context).languageCode;
  return showMcSheet<DateTime>(
    context,
    title: S.of(context).calChooseMonth,
    subtitle: S.of(context).calChooseMonthSub,
    icon: Symbols.calendar_view_month_rounded,
    tone: McTone.a,
    child: ValueListenableBuilder(
      valueListenable: picked,
      builder: (context, month, _) => _MonthBody(month: month, dots: dots, legend: legend, onPick: (m) => picked.value = m),
    ),
    footer: ValueListenableBuilder(
      valueListenable: picked,
      builder: (context, month, _) => _SheetButtons(
        primary: S.of(context).calOpenMonth(DateFormat.MMMM(lang).format(month)),
        icon: Symbols.check_rounded,
        onPrimary: () => Navigator.of(context).pop(month),
      ),
    ),
  ).whenComplete(picked.dispose);
}

class _MonthBody extends StatelessWidget {
  const _MonthBody({required this.month, required this.dots, required this.legend, required this.onPick});

  final DateTime month;
  final List<Color> Function(int year, int month) dots;
  final List<CalLegendItem> legend;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final now = DateTime.now();
    final years = [for (var y = now.year - 2; y <= now.year + 2; y++) y];
    if (!years.contains(month.year)) {
      years
        ..add(month.year)
        ..sort();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < years.length; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: _Pick(
                  on: years[i] == month.year,
                  height: 44,
                  radius: 12,
                  onTap: () => onPick(DateTime(years[i], month.month)),
                  child: (fg) => DrawableText(text: '${years[i]}', size: 13.5, fontWeight: FontWeight.w700, color: fg),
                  ink: true,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.9,
          children: [
            for (var m = 1; m <= 12; m++)
              _Pick(
                on: m == month.month,
                current: month.year == now.year && m == now.month,
                height: 54,
                radius: 16,
                onTap: () => onPick(DateTime(month.year, m)),
                child: (fg) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DrawableText(
                      text: DateFormat(lang == 'ar' ? 'MMMM' : 'MMM', lang).format(DateTime(2000, m)),
                      size: 14,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 6,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final d in dots(month.year, m).take(4))
                            Container(
                              width: 6,
                              height: 6,
                              margin: const EdgeInsets.symmetric(horizontal: 1.5),
                              decoration: BoxDecoration(shape: BoxShape.circle, color: m == month.month ? fg : d),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (legend.isNotEmpty) ...[
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              for (final l in legend)
                _Legend(
                  mark: Container(width: 7, height: 7, decoration: BoxDecoration(color: l.color, shape: BoxShape.circle)),
                  text: l.name,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Pick extends StatelessWidget {
  const _Pick({
    required this.on,
    required this.height,
    required this.radius,
    required this.onTap,
    required this.child,
    this.current = false,
    this.ink = false,
  });

  final bool on;
  final bool current;
  final double height;
  final double radius;
  final VoidCallback onTap;
  final Widget Function(Color fg) child;

  /// Chosen colour is the ink (years) instead of the button colour.
  final bool ink;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final bg = on ? (ink ? c.ink : c.btn) : (ink ? c.sub : c.surf);
    final fg = on ? (ink ? c.surf : c.onBtn) : (ink ? c.ink2 : c.ink);
    return Semantics(
      button: true,
      selected: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          constraints: BoxConstraints(minHeight: height),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: on ? bg : (current ? c.pBright : (ink ? c.line : c.line2)),
              width: current && !on ? 2 : (ink ? 1 : 1.5),
            ),
            boxShadow: on && !ink ? [BoxShadow(color: c.btn.withValues(alpha: .32), offset: const Offset(0, 8), blurRadius: 18)] : null,
          ),
          child: child(fg),
        ),
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/features/notification/data/response/notification_response.dart';
import 'package:mms/features/notification/ui/widgets/notification_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/services/notification_open_service.dart';

/// Notifications (S11): a card per day (today, yesterday, then the date)
/// with its count; each notification has an icon in its kind's colour, and
/// the ones that were new when the page opened get a teal edge and a dot.
/// Opening the page marks everything as seen.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  /// Unseen when the page opened (or when they arrived while it's open).
  final _fresh = <String>{};

  void _takeFresh(NotificationsInitial state) {
    _fresh.addAll(state.result.where((e) => !state.readIds.contains(e.id)).map((e) => e.id));
  }

  @override
  void initState() {
    super.initState();
    final cubit = context.read<NotificationsCubit>();
    _takeFresh(cubit.state);
    // Opening the page means the user has seen the current notifications.
    cubit.markAllAsRead();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<NotificationsCubit>();

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocConsumer<NotificationsCubit, NotificationsInitial>(
        // New notifications loaded while this page is open are seen too.
        listenWhen: (p, n) => n.done && n.result != p.result,
        listener: (context, state) {
          setState(() => _takeFresh(state));
          cubit.markAllAsRead();
        },
        builder: (context, state) {
          final list = [...state.result]..sort((a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));
          final loading = state.loading && list.isEmpty;
          final fresh = list.where((e) => _fresh.contains(e.id)).length;
          final weekAgo = DateTime.now().subtract(const Duration(days: 7));
          final week = list.where((e) => e.date?.toLocal().isAfter(weekAgo) ?? false).length;

          final (String h1, List<(IconData?, String)> facts) = loading
              ? (s.notifications, [(Symbols.sync_rounded, s.ntUpdating)])
              : list.isEmpty
              ? (s.ntCaughtUp, [(Symbols.notifications_off_rounded, s.ntNothingNew)])
              : (
                  fresh > 0 ? s.ntNewN(fresh) : s.ntCaughtUp,
                  [(Symbols.done_all_rounded, s.ntAllSeen), (Symbols.notifications_rounded, s.ntWeekN(week))],
                );

          final Widget content;
          if (loading) {
            content = const _Loading();
          } else if (list.isEmpty) {
            content = Column(
              children: [
                McEmpty(
                  icon: Symbols.notifications_rounded,
                  tone: McTone.p,
                  title: s.noNotifications,
                  text: s.ntEmptyS,
                ),
                _PullHint(text: s.ntPull),
              ],
            );
          } else {
            final groups = _group(list);
            var k = 0;
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McCardGrid(
                  children: [
                  for (final (gi, (day, items)) in groups.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: McRise(
                      step: math.min(gi + 1, 6),
                      child: _DayCard(
                        day: day,
                        children: [
                          for (final item in items)
                            _Row(item: item, fresh: _fresh.contains(item.id), step: math.min(++k, 8)),
                        ],
                      ),
                    ),
                  ),
                  ],
                ),
              ],
            );
          }

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: () async => cubit.getData(newData: true),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: _band(context, h1, facts)),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(McLayout.gutter(context, max: 1040), 16, McLayout.gutter(context, max: 1040), MediaQuery.paddingOf(context).bottom + 28),
                  sliver: SliverToBoxAdapter(child: content),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Newest day first, keeping each day's order.
  List<(DateTime?, List<NotificationModel>)> _group(List<NotificationModel> list) {
    final out = <(DateTime?, List<NotificationModel>)>[];
    for (final item in list) {
      final d = item.date?.toLocal();
      final day = d == null ? null : DateTime(d.year, d.month, d.day);
      if (out.isNotEmpty && out.last.$1 == day) {
        out.last.$2.add(item);
      } else {
        out.add((day, [item]));
      }
    }
    return out;
  }

  Widget _band(BuildContext context, String h1, List<(IconData?, String)> facts) {
    final c = context.mc;
    final s = S.of(context);
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(title: s.notifications),
          const SizedBox(height: 12),
          Row(
            children: [
              McRise(
                step: 1,
                pop: true,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: c.surf,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .18),
                        offset: const Offset(0, 10),
                        blurRadius: 22,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.notifications_active_rounded, size: 30, color: c.pIco, fill: true),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: McRise(
                  step: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: DrawableText(text: h1, size: 20, fontWeight: FontWeight.w700, color: c.heroInk),
                      ),
                      const SizedBox(height: 8),
                      McGlassPill(items: facts),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A day's notifications (`.gc11`): "Today", "Yesterday" or the date, the
/// weekday, and how many.
class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.children});

  final DateTime? day;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final diff = day == null ? -1 : today.difference(day!).inDays;
    final (icon, label, sub, isToday) = switch (diff) {
      0 => (Symbols.today_rounded, s.today, DateFormat.MMMMEEEEd(locale).format(day!), true),
      1 => (Symbols.history_rounded, s.yesterday, DateFormat.MMMMEEEEd(locale).format(day!), false),
      -1 => (Symbols.calendar_month_rounded, '—', '', false),
      _ => (
        Symbols.calendar_month_rounded,
        DateFormat.yMMMd(locale).format(day!),
        DateFormat.EEEE(locale).format(day!),
        false,
      ),
    };

    return McCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 5, 11, 5),
                decoration: BoxDecoration(
                  color: isToday ? c.pSoft : c.sub,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: DrawableText(
                  text: label,
                  size: 12.5,
                  fontWeight: FontWeight.w800,
                  color: isToday ? c.p : c.ink2,
                  drawablePadding: 5,
                  drawableStart: McIcon(icon, size: 16, color: isToday ? c.pIco : c.muted, fill: isToday),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DrawableText(text: sub, size: 12, color: c.muted, maxLines: 1),
              ),
              McCount(children.length, tone: isToday ? McTone.p : McTone.muted),
            ],
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }
}

/// A notification (`.nr11`): kind icon, title, time and body; new ones get
/// a teal edge and a dot. Tapping opens what it's about.
class _Row extends StatelessWidget {
  const _Row({required this.item, required this.fresh, required this.step});

  final NotificationModel item;
  final bool fresh;
  final int step;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toString();
    final (icon, tone) = notificationKind(notificationData(item.data));
    final (soft, strong) = c.tone(tone);
    final target = notificationTarget(item);
    final date = item.date?.toLocal();
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return McRise(
      step: step,
      child: Semantics(
        label: fresh ? s.ntNew : null,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 3),
          decoration: BoxDecoration(
            color: fresh ? c.pSoft.withValues(alpha: .45) : null,
            borderRadius: BorderRadius.circular(14),
            border: fresh
                ? Border(
                    left: rtl ? BorderSide.none : BorderSide(color: c.pBright, width: 3),
                    right: rtl ? BorderSide(color: c.pBright, width: 3) : BorderSide.none,
                  )
                : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: target.isEmpty ? null : () => NotificationOpenService.open(target),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(13)),
                      alignment: Alignment.center,
                      child: McIcon(icon, size: 21, color: strong, fill: true),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: DrawableText(
                                  text: item.title,
                                  size: 13.5,
                                  fontWeight: fresh ? FontWeight.w800 : FontWeight.w700,
                                  color: c.ink,
                                  maxLines: 2,
                                ),
                              ),
                              if (date != null) ...[
                                const SizedBox(width: 8),
                                if (fresh) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Container(
                                      width: 7,
                                      height: 7,
                                      decoration: BoxDecoration(color: c.pBright, shape: BoxShape.circle),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                ],
                                DrawableText(
                                  text: DateFormat.jm(locale).format(date),
                                  size: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: fresh ? c.p : c.faint,
                                ),
                              ],
                            ],
                          ),
                          if (item.body.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            DrawableText(text: item.body, size: 12.5, color: c.ink2, matchParent: true, maxLines: 4),
                          ],
                        ],
                      ),
                    ),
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

/// The logo wave and skeleton rows (`.ld11`).
class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    const widths = [(.58, .88), (.44, .76), (.62, .92), (.50, .70), (.40, .84), (.56, .66)];
    return McCard(
      padding: const EdgeInsets.all(16),
      child: Semantics(
        liveRegion: true,
        label: s.ntLoadT,
        child: Column(
          children: [
            const McLogoLoader(size: 56),
            const SizedBox(height: 10),
            DrawableText(text: s.ntLoadT, size: 13.5, fontWeight: FontWeight.w700, color: c.ink2),
            const SizedBox(height: 16),
            for (final (a, b) in widths)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    const McSkel(width: 40, height: 40, radius: 13),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FractionallySizedBox(widthFactor: a, child: const McSkel(height: 12, radius: 6)),
                          const SizedBox(height: 8),
                          FractionallySizedBox(widthFactor: b, child: const McSkel(height: 10, radius: 6)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// "Pull down to refresh" under the empty state (`.pl11`).
class _PullHint extends StatelessWidget {
  const _PullHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(99)),
        child: DrawableText(
          text: text,
          size: 12,
          fontWeight: FontWeight.w700,
          color: c.muted,
          drawablePadding: 5,
          drawableStart: McIcon(Symbols.arrow_downward_rounded, size: 15, color: c.pIco),
        ),
      ),
    );
  }
}

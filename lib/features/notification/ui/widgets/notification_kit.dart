import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/notification/data/response/notification_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/services/firebase_service.dart';
import 'package:mms/services/notification_open_service.dart';

/// A notification's `data` as a map, whether it came as a map or a JSON string.
Map<String, dynamic> notificationData(Object? data) {
  try {
    final decoded = data is String && data.trim().isNotEmpty ? jsonDecode(data) : data;
    if (decoded is Map) return decoded.map((k, v) => MapEntry(k.toString(), v));
  } catch (_) {}
  return {};
}

/// Lower-cased keys of [data] and of its nested `data`.
Set<String> _keys(Map<String, dynamic> data) {
  final inner = data.entries.where((e) => e.key.toLowerCase() == 'data').map((e) => notificationData(e.value));
  return {
    for (final e in data.entries)
      if (e.value != null && '${e.value}'.isNotEmpty) e.key.toLowerCase(),
    for (final m in inner)
      for (final e in m.entries)
        if (e.value != null && '${e.value}'.isNotEmpty) e.key.toLowerCase(),
  };
}

/// What a notification is about, with its icon.
enum NotificationKind {
  vote(Symbols.how_to_vote_rounded),
  recommendation(Symbols.tips_and_updates_rounded),
  mention(Symbols.alternate_email_rounded),
  minutes(Symbols.description_rounded),
  task(Symbols.task_alt_rounded),
  decision(Symbols.gavel_rounded),
  delegation(Symbols.supervisor_account_rounded),
  reminder(Symbols.alarm_rounded),
  meeting(Symbols.event_rounded),
  other(Symbols.notifications_rounded);

  const NotificationKind(this.icon);

  final IconData icon;
}

/// The kind of a notification, from the ids it carries (the push has no kind
/// of its own).
NotificationKind notificationKind(Map<String, dynamic> data) {
  final k = _keys(data);
  bool has(String key) => k.contains(key.toLowerCase());
  if (has('circulationId') || has('pollId')) return NotificationKind.vote;
  if (has('recommendationId')) return NotificationKind.recommendation;
  if (has('mentionId') || has('commentId')) return NotificationKind.mention;
  if (has('minuteId') || has('minutesId')) return NotificationKind.minutes;
  if (has('meetingTaskId') || has('taskId')) return NotificationKind.task;
  if (has('decisionId')) return NotificationKind.decision;
  if (has('delegationId')) return NotificationKind.delegation;
  if (has('itemId')) return NotificationKind.reminder;
  if (has('meetingId')) return NotificationKind.meeting;
  return NotificationKind.other;
}

/// What tapping a listed notification opens ('' when nothing).
String notificationTarget(NotificationModel item) => pushTarget(notificationData(item.data));

/// The banner that drops in when a push arrives while the app is open
/// (`.pb11`): the app, "now", the title and body; tapping opens what it's
/// about, swiping up dismisses it.
class NotificationBanner {
  NotificationBanner._();

  static OverlayEntry? _entry;
  static Timer? _timer;

  /// False when there's no overlay to show it on.
  static bool show(
    OverlayState? overlay, {
    required String title,
    required String body,
    required String target,
    Map<String, dynamic> data = const {},
  }) {
    if (overlay == null || !overlay.mounted) return false;
    hide();
    final key = GlobalKey<_BannerState>();
    _entry = OverlayEntry(
      builder: (_) => _Banner(
        key: key,
        title: title,
        body: body,
        icon: notificationKind(data).icon,
        onTap: target.isEmpty
            ? null
            : () {
                hide();
                NotificationOpenService.open(target);
              },
        onClose: hide,
      ),
    );
    overlay.insert(_entry!);
    HapticFeedback.lightImpact();
    _timer = Timer(const Duration(seconds: 6), () async {
      await key.currentState?.leave();
      hide();
    });
    return true;
  }

  static void hide() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

class _Banner extends StatefulWidget {
  const _Banner({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
    required this.onTap,
    required this.onClose,
  });

  final String title;
  final IconData icon;
  final String body;
  final VoidCallback? onTap;
  final VoidCallback onClose;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 460))..forward();

  Future<void> leave() => _controller.reverse();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final curve = CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1.1));

    return Positioned(
      top: MediaQuery.paddingOf(context).top + 10,
      left: 10,
      right: 10,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, -1.4), end: Offset.zero).animate(curve),
        child: FadeTransition(
          opacity: _controller,
          child: GestureDetector(
            onVerticalDragEnd: (d) async {
              if ((d.primaryVelocity ?? 0) < -100) {
                await leave();
                widget.onClose();
              }
            },
            child: DsPushBanner(
              appName: 'MeetCore',
              time: s.ntNow,
              title: widget.title,
              body: widget.body,
              icon: widget.icon,
              onTap: widget.onTap,
            ),
          ),
        ),
      ),
    );
  }
}

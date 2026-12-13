import 'dart:async';
import 'dart:convert';

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/widgets/mc/mc.dart';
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

/// The icon and colour of a notification, from the ids it carries (the
/// push has no kind of its own).
(IconData, McTone) notificationKind(Map<String, dynamic> data) {
  final k = _keys(data);
  bool has(String key) => k.contains(key.toLowerCase());
  if (has('circulationId') || has('pollId')) return (Symbols.how_to_vote_rounded, McTone.a);
  if (has('recommendationId')) return (Symbols.tips_and_updates_rounded, McTone.a);
  if (has('mentionId') || has('commentId')) return (Symbols.alternate_email_rounded, McTone.a);
  if (has('minuteId') || has('minutesId')) return (Symbols.contract_rounded, McTone.s);
  if (has('meetingTaskId') || has('taskId')) return (Symbols.assignment_rounded, McTone.warn);
  if (has('decisionId')) return (Symbols.approval_rounded, McTone.ok);
  if (has('delegationId')) return (Symbols.swap_horiz_rounded, McTone.s);
  if (has('itemId')) return (Symbols.alarm_rounded, McTone.warn);
  if (has('meetingId')) return (Symbols.event_rounded, McTone.p);
  return (Symbols.notifications_rounded, McTone.p);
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
  static bool show(OverlayState? overlay, {required String title, required String body, required String target}) {
    if (overlay == null || !overlay.mounted) return false;
    hide();
    final key = GlobalKey<_BannerState>();
    _entry = OverlayEntry(
      builder: (_) => _Banner(
        key: key,
        title: title,
        body: body,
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
  const _Banner({super.key, required this.title, required this.body, required this.onTap, required this.onClose});

  final String title;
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
    final c = context.mc;
    final s = S.of(context);
    final curve = CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1.1));

    return Positioned(
      top: MediaQuery.paddingOf(context).top + 8,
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
            child: Semantics(
              liveRegion: true,
              button: widget.onTap != null,
              child: Material(
                color: c.surf,
                borderRadius: BorderRadius.circular(22),
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: widget.onTap,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: c.line),
                      boxShadow: c.shadowLg,
                    ),
                    padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 6, 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: c.hero, borderRadius: BorderRadius.circular(12)),
                          alignment: Alignment.center,
                          child: const McLogoMark(size: 28, on: McLogoOn.hero),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: DrawableText(
                                      text: 'MeetCore',
                                      size: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: c.muted,
                                    ),
                                  ),
                                  DrawableText(text: s.ntNow, size: 11, color: c.faint),
                                ],
                              ),
                              const SizedBox(height: 2),
                              DrawableText(
                                text: widget.title,
                                size: 13.5,
                                fontWeight: FontWeight.w700,
                                color: c.ink,
                                maxLines: 2,
                              ),
                              if (widget.body.isNotEmpty)
                                DrawableText(text: widget.body, size: 12.5, color: c.ink2, maxLines: 3),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: widget.onClose,
                          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                          icon: McIcon(Symbols.close_rounded, size: 18, color: c.muted),
                        ),
                      ],
                    ),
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

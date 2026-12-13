import 'dart:async';

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';

/// Opens the design's sheet (`mcSheetUp`): a handle, a header with a tile,
/// the content scrolling under it and [footer] frozen at the bottom above
/// the keyboard.
Future<T?> showMcSheet<T>(
  BuildContext context, {
  required String title,
  required Widget child,
  IconData? icon,
  McTone tone = McTone.p,
  String? subtitle,
  Widget? footer,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: .45),
    builder: (context) {
      final c = context.mc;
      final bottom = MediaQuery.viewInsetsOf(context).bottom;
      return Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: Container(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .9),
          decoration: BoxDecoration(
            color: c.surf,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: c.shadowLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 10, bottom: 4),
                decoration: BoxDecoration(color: c.line2, borderRadius: BorderRadius.circular(4)),
              ),
              McCardHeader(title: title, subtitle: subtitle, icon: icon, tone: tone, divider: true),
              Flexible(
                child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child),
              ),
              if (footer != null)
                Container(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + MediaQuery.paddingOf(context).bottom),
                  decoration: BoxDecoration(
                    color: c.surf,
                    border: Border(top: BorderSide(color: c.line)),
                  ),
                  child: footer,
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// The slim toast that drops in at the top (`.toast`), replacing the big
/// error boxes: a tile in the tone, a bold line and an optional second one.
class McToast {
  McToast._();

  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context, {
    required String title,
    String? message,
    McTone tone = McTone.ok,
    IconData? icon,
    Duration duration = const Duration(seconds: 3),
  }) {
    hide();
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final key = GlobalKey<_ToastState>();
    _entry = OverlayEntry(
      builder: (_) => _Toast(
        key: key,
        title: title,
        message: message,
        tone: tone,
        icon: icon ??
            switch (tone) {
              McTone.ok => Symbols.check_circle_rounded,
              McTone.bad => Symbols.error_rounded,
              McTone.warn => Symbols.warning_rounded,
              _ => Symbols.info_rounded,
            },
        onClose: hide,
      ),
    );
    overlay.insert(_entry!);
    _timer = Timer(duration, () async {
      await key.currentState?.leave();
      hide();
    });
  }

  static void hide() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

class _Toast extends StatefulWidget {
  const _Toast({
    super.key,
    required this.title,
    required this.message,
    required this.tone,
    required this.icon,
    required this.onClose,
  });

  final String title;
  final String? message;
  final McTone tone;
  final IconData icon;
  final VoidCallback onClose;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 420))..forward();

  Future<void> leave() => _controller.reverse();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(widget.tone);
    final curve = CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1.1));
    return Positioned(
      top: MediaQuery.paddingOf(context).top + 12,
      left: 12,
      right: 12,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, -1.4), end: Offset.zero).animate(curve),
        child: FadeTransition(
          opacity: _controller,
          child: Semantics(
            liveRegion: true,
            child: Material(
              color: c.surf,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: c.line)),
              shadowColor: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: c.shadowLg),
                padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 6, 10),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(12)),
                      alignment: Alignment.center,
                      child: McIcon(widget.icon, size: 20, color: strong, fill: true),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DrawableText(text: widget.title, size: 13.5, fontWeight: FontWeight.w700, color: c.ink),
                          if (widget.message != null && widget.message!.isNotEmpty)
                            DrawableText(text: widget.message!, size: 12.5, color: c.muted, maxLines: 3),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: widget.onClose,
                      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                      icon: McIcon(Symbols.close_rounded, size: 20, color: c.muted),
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

/// An empty or error state: a picture in a soft circle, a title, a line of
/// text and an optional action.
class McEmpty extends StatelessWidget {
  const McEmpty({
    super.key,
    required this.title,
    this.text,
    this.icon = Symbols.inbox_rounded,
    this.tone = McTone.p,
    this.art,
    this.actionText,
    this.onAction,
  });

  final String title;
  final String? text;
  final IconData icon;
  final McTone tone;

  /// A custom picture instead of the icon.
  final Widget? art;
  final String? actionText;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          art ??
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: McIcon(icon, size: 44, color: strong),
              ),
          const SizedBox(height: 16),
          DrawableText(text: title, size: 15, fontWeight: FontWeight.w700, color: c.ink, textAlign: TextAlign.center),
          if (text != null) ...[
            const SizedBox(height: 6),
            DrawableText(text: text!, size: 13, color: c.muted, textAlign: TextAlign.center, maxLines: 4),
          ],
          if (actionText != null && onAction != null) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 44,
              child: FilledButton.tonalIcon(
                onPressed: onAction,
                style: FilledButton.styleFrom(
                  backgroundColor: c.pSoft,
                  foregroundColor: c.p,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: McIcon(Symbols.refresh_rounded, size: 18, color: c.p),
                label: DrawableText(text: actionText!, size: 13.5, fontWeight: FontWeight.w600, color: c.p),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A check that draws itself inside a ring, once (`okDraw`).
class McCheckDraw extends StatelessWidget {
  const McCheckDraw({super.key, this.size = 72, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final strong = color ?? c.ok;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduce ? 1 : 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: const Cubic(.65, 0, .35, 1),
      builder: (_, t, _) => CustomPaint(
        size: Size.square(size),
        painter: _CheckPainter(t, strong, c.okSoft),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  _CheckPainter(this.t, this.color, this.soft);

  final double t;
  final Color color, soft;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final center = Offset(s / 2, s / 2);
    canvas.drawCircle(center, s / 2 * Curves.easeOut.transform((t * 1.6).clamp(0, 1)), Paint()..color = soft);
    final ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * .05
      ..strokeCap = StrokeCap.round;
    final ringT = (t * 1.6).clamp(0.0, 1.0);
    canvas.drawArc(Rect.fromCircle(center: center, radius: s / 2 - s * .03), -1.5708, 6.2832 * ringT, false, ring);
    final checkT = ((t - .45) / .55).clamp(0.0, 1.0);
    if (checkT <= 0) return;
    final path = Path()
      ..moveTo(s * .3, s * .52)
      ..lineTo(s * .44, s * .66)
      ..lineTo(s * .71, s * .38);
    final metric = path.computeMetrics().first;
    canvas.drawPath(metric.extractPath(0, metric.length * checkT), ring..strokeWidth = s * .07);
  }

  @override
  bool shouldRepaint(covariant _CheckPainter old) => old.t != t || old.color != color;
}

/// The date block on meeting cards: weekday, day number, month, and the
/// Hijri date under it when known.
class McDateBlock extends StatelessWidget {
  const McDateBlock({super.key, required this.date, this.hijri, this.color, this.width = 54});

  final DateTime date;
  final String? hijri;

  /// The weekday colour (the committee or role colour).
  final Color? color;
  final double width;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final loc = MaterialLocalizations.of(context);
    final weekday = loc.narrowWeekdays[date.weekday % 7];
    final month = loc.formatMonthYear(date).split(' ').first;
    return Container(
      width: width,
      padding: const EdgeInsets.fromLTRB(0, 5, 0, 6),
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.line),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DrawableText(text: weekday, size: 10.5, fontWeight: FontWeight.w700, color: color ?? c.p),
          DrawableText(text: '${date.day}', size: 18, fontWeight: FontWeight.w800, color: c.ink),
          DrawableText(text: month, size: 11, fontWeight: FontWeight.w600, color: c.muted, maxLines: 1),
          if (hijri != null && hijri!.isNotEmpty)
            DrawableText(text: hijri!, size: 9.5, color: c.faint, maxLines: 1, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

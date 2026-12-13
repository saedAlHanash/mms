import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';

/// Opens a bottom sheet: radius 24 on top, grab handle, 10/20/32 padding,
/// 16 gap between its parts. The sheet lifts above the keyboard.
Future<T?> showDsSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  bool isDismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    builder: (context) => DsSheet(title: title, child: builder(context)),
  );
}

/// The body of a bottom sheet (use [showDsSheet]).
class DsSheet extends StatelessWidget {
  const DsSheet({super.key, required this.child, this.title});

  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final insets = MediaQuery.viewInsetsOf(context).bottom;
    final safe = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: insets),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20, 10, 20, 32 + safe),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(color: c.line2, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              if (title != null) ...[
                Semantics(
                  header: true,
                  child: Text(title!, style: DsText.cardTitle.copyWith(color: c.ink)),
                ),
                const SizedBox(height: 16),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// The empty state: 64 ring with an icon, title, text, optional action.
class DsEmptyState extends StatelessWidget {
  const DsEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
    this.neutral = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
  });

  final IconData icon;
  final String title;
  final String? message;

  /// Usually a small secondary [DsButton].
  final Widget? action;

  /// Grey ring instead of the accent one (errors, "nothing found").
  final bool neutral;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: neutral ? c.seg : c.primarySoft, shape: BoxShape.circle),
            child: DsIcon(icon, size: 30, color: neutral ? c.muted : c.primary),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: DsText.emptyTitle.copyWith(color: c.ink),
          ),
          if (message != null) ...[
            const SizedBox(height: 10),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Text(
                message!,
                textAlign: TextAlign.center,
                style: DsText.sub.copyWith(color: c.muted),
              ),
            ),
          ],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

/// The success ring: 72, a filled check on the soft accent.
class DsSuccessRing extends StatelessWidget {
  const DsSuccessRing({super.key, this.icon = Symbols.check_rounded});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Container(
      width: 72,
      height: 72,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.primarySoft, shape: BoxShape.circle),
      child: DsIcon(icon, size: 40, filled: true, color: c.primary),
    );
  }
}

/// A skeleton block for loading states. It breathes unless motion is reduced.
class DsSkeleton extends StatefulWidget {
  const DsSkeleton({super.key, this.width, this.height = 14, this.radius = 8});

  final double? width;
  final double height;
  final double radius;

  @override
  State<DsSkeleton> createState() => _DsSkeletonState();
}

class _DsSkeletonState extends State<DsSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
      _c.value = 1;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: .55, end: 1.0).animate(_c),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(color: context.ds.seg, borderRadius: BorderRadius.circular(widget.radius)),
      ),
    );
  }
}

/// The toast: an inverted bar above the bottom nav, gone after a few seconds.
abstract final class DsToast {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context,
    String message, {
    IconData icon = Symbols.check_circle_rounded,
    Duration duration = const Duration(seconds: 3),
    double bottom = 112,
  }) {
    hide();
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final theme = Theme.of(context);
    final direction = Directionality.of(context);
    _entry = OverlayEntry(
      builder: (_) => Theme(
        data: theme,
        child: Directionality(
          textDirection: direction,
          child: PositionedDirectional(
            start: 20,
            end: 20,
            bottom: bottom + MediaQuery.paddingOf(context).bottom,
            child: DsToastBar(message: message, icon: icon),
          ),
        ),
      ),
    );
    overlay.insert(_entry!);
    _timer = Timer(duration, hide);
  }

  static void hide() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

/// The toast's bar (also used on its own in the gallery).
class DsToastBar extends StatelessWidget {
  const DsToastBar({super.key, required this.message, this.icon = Symbols.check_circle_rounded});

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Semantics(
      liveRegion: true,
      child: Material(
        color: c.toast,
        elevation: 0,
        borderRadius: BorderRadius.circular(DsRadius.button),
        shadowColor: Colors.black,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              DsIcon(icon, filled: true, color: c.onToast),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: DsText.sub.copyWith(color: c.onToast, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The in-app push banner: app tile, app name and time, title, body.
class DsPushBanner extends StatelessWidget {
  const DsPushBanner({
    super.key,
    required this.appName,
    required this.time,
    required this.title,
    required this.body,
    this.icon = Symbols.notifications_rounded,
    this.onTap,
  });

  final String appName;
  final String time;
  final String title;
  final String body;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Semantics(
      liveRegion: true,
      button: onTap != null,
      child: Container(
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.line),
          boxShadow: const [BoxShadow(color: Color(0x380A0E14), blurRadius: 32, offset: Offset(0, 12))],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(10)),
                    child: DsIcon.small(icon, color: c.onPrimary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(
                                  appName,
                                  textDirection: TextDirection.ltr,
                                  style: DsText.small.copyWith(color: c.muted, fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              time,
                              style: DsText.small.copyWith(color: c.muted, fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(title, style: DsText.rowTitle.copyWith(color: c.ink)),
                        const SizedBox(height: 2),
                        Text(body, style: DsText.rowDetail.copyWith(color: c.muted)),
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

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/theme/mc_colors.dart';

/// Opening a meeting from its card (S2 Motion): the card grows from where it
/// sits until it fills the screen while the page behind dims, then the page
/// content fades in. Pass the card's global rectangle as the route `extra`;
/// without one the page rises in from slightly below.
CustomTransitionPage<void> mcGrowPage({required LocalKey key, required Widget child, Object? from}) {
  final rect = from is Rect ? from : null;
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 520),
    reverseTransitionDuration: const Duration(milliseconds: 380),
    transitionsBuilder: (context, animation, secondary, child) {
      if (MediaQuery.disableAnimationsOf(context)) {
        return FadeTransition(opacity: animation, child: child);
      }
      if (rect == null) {
        final curve = CurvedAnimation(parent: animation, curve: const Cubic(.2, .8, .2, 1));
        return FadeTransition(
          opacity: curve,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, .04), end: Offset.zero).animate(curve),
            child: child,
          ),
        );
      }
      return _Grow(animation: animation, from: rect, child: child);
    },
  );
}

class _Grow extends StatelessWidget {
  const _Grow({required this.animation, required this.from, required this.child});

  final Animation<double> animation;
  final Rect from;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final size = MediaQuery.sizeOf(context);
    final full = Offset.zero & size;
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = const Cubic(.3, 0, .2, 1).transform(animation.value);
        final r = Rect.lerp(from, full, t)!;
        final radius = 24 * (1 - t);
        final content = const Interval(.45, 1, curve: Curves.easeOut).transform(animation.value);
        return Stack(
          children: [
            // Home sinks back under a dim.
            Positioned.fill(
              child: IgnorePointer(child: ColoredBox(color: Colors.black.withValues(alpha: .28 * t))),
            ),
            Positioned.fromRect(
              rect: r,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: ColoredBox(
                  color: c.surf,
                  child: OverflowBox(
                    alignment: Alignment.topLeft,
                    minWidth: size.width,
                    maxWidth: size.width,
                    minHeight: size.height,
                    maxHeight: size.height,
                    child: Transform.translate(
                      // Keep the page where it ends up; the clip reveals it.
                      offset: Offset(-r.left, -r.top + 18 * (1 - content)),
                      child: Opacity(opacity: content, child: child),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

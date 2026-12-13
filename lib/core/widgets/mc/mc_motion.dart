import 'package:flutter/material.dart';

/// Entrance motion of the design (`.rise` and `.pop`). Plays once when the
/// widget first builds and is skipped when the system asks for less motion.
class McRise extends StatefulWidget {
  const McRise({super.key, required this.child, this.step = 0, this.pop = false});

  final Widget child;

  /// The design's `d1`…`d7` classes: each step waits 70 ms more.
  final int step;

  /// Scale up with a small overshoot instead of sliding up.
  final bool pop;

  @override
  State<McRise> createState() => _McRiseState();
}

class _McRiseState extends State<McRise> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.pop ? 700 : 600),
  );

  @override
  void initState() {
    super.initState();
    final delay = Duration(milliseconds: (widget.pop ? 150 : 0) + widget.step * 70);
    Future.delayed(delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    if (widget.pop) {
      final scale = TweenSequence([
        TweenSequenceItem(tween: Tween(begin: .6, end: 1.06), weight: 70),
        TweenSequenceItem(tween: Tween(begin: 1.06, end: 1.0), weight: 30),
      ]).animate(CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1)));
      return FadeTransition(
        opacity: CurvedAnimation(parent: _controller, curve: const Interval(0, .7)),
        child: ScaleTransition(scale: scale, child: widget.child),
      );
    }
    final curve = CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1));
    return FadeTransition(
      opacity: curve,
      child: AnimatedBuilder(
        animation: curve,
        builder: (_, child) => Transform.translate(offset: Offset(0, 12 * (1 - curve.value)), child: child),
        child: widget.child,
      ),
    );
  }
}

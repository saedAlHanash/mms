import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';

/// One item of [McBottomBar].
class McNavItem {
  const McNavItem({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;

  /// The colour of its icon tile when it is not open.
  final Color color;
}

/// The curved bottom bar (`.bnav5`): a floating bar with a round notch cut
/// in its top edge under the open item, whose icon sits raised in a solid
/// teal circle with its name below; the others are coloured icon tiles.
/// Switching dips the circle into the bar while the notch slides across,
/// then it rises under the new item with a small bounce and a ring.
class McBottomBar extends StatefulWidget {
  const McBottomBar({super.key, required this.items, required this.index, required this.onChanged});

  final List<McNavItem> items;
  final int index;
  final ValueChanged<int> onChanged;

  /// Room a page keeps free at its bottom so the bar does not cover it.
  static const double space = 66 + 16 + 30;

  @override
  State<McBottomBar> createState() => _McBottomBarState();
}

class _McBottomBarState extends State<McBottomBar> with TickerProviderStateMixin {
  static const _barHeight = 66.0;
  static const _rise = 27.0;
  static const _circle = 54.0;

  late final _switch = AnimationController(vsync: this, duration: const Duration(milliseconds: 800), value: 1);

  /// The bar rising in and the circle landing the first time.
  late final _enter = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
  late int _from = widget.index;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _enter.forward();
    });
  }

  @override
  void didUpdateWidget(covariant McBottomBar old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) {
      _from = old.index;
      _switch.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _switch.dispose();
    _enter.dispose();
    super.dispose();
  }

  /// The centre of item [i] across a bar [width] wide.
  double _x(int i, double width, bool rtl) {
    final step = (width - 16) / widget.items.length;
    final x = 8 + step * (i + .5);
    return rtl ? width - x : x;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final still = MediaQuery.disableAnimationsOf(context);
    if (still) {
      _switch.value = 1;
      _enter.value = 1;
    }
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: SizedBox(
          height: _barHeight + _rise + 3,
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth;
              return AnimatedBuilder(
                animation: Listenable.merge([_switch, _enter]),
                builder: (context, _) {
                  final t = _switch.value;
                  final enter = _enter.value;

                  // The bar rises in.
                  final barIn = Curves.easeOutCubic.transform((enter / .5).clamp(0.0, 1.0));

                  // The notch slides between the old and the new item.
                  final slide = Curves.easeInOutCubic.transform(((t - .15) / .5).clamp(0.0, 1.0));
                  final notchX = _x(_from, w, rtl) + (_x(widget.index, w, rtl) - _x(_from, w, rtl)) * slide;

                  // The circle dips (first 40%), then rises with a bounce.
                  double dip;
                  double scale;
                  if (t < .4) {
                    final a = Curves.easeIn.transform(t / .4);
                    dip = 34 * a;
                    scale = 1 - .28 * a;
                  } else {
                    final b = const Cubic(.3, 1.5, .5, 1).transform((t - .4) / .6);
                    dip = 34 * (1 - b);
                    scale = .72 + .28 * b;
                  }
                  // First landing: the circle rises out of the bar.
                  final land = const Cubic(.3, 1.5, .5, 1).transform(((enter - .35) / .45).clamp(0.0, 1.0));
                  dip += 34 * (1 - land);
                  scale *= .72 + .28 * land;
                  final shown = t < .4 ? _from : widget.index;
                  var ring = 1.0;
                  if (t >= .7 && t < 1) {
                    ring = (t - .7) / .3;
                  } else if (enter >= .8 && enter < 1) {
                    ring = (enter - .8) / .2;
                  }

                  return Opacity(
                    opacity: barIn,
                    child: Transform.translate(
                      offset: Offset(0, 40 * (1 - barIn)),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            height: _barHeight,
                            child: CustomPaint(painter: _BarPainter(notchX: notchX, c: c)),
                          ),
                          Positioned(
                            left: 8,
                            right: 8,
                            bottom: 0,
                            height: _barHeight,
                            child: Row(
                              children: [
                                for (var i = 0; i < widget.items.length; i++)
                                  Expanded(
                                    child: _Item(
                                      item: widget.items[i],
                                      open: i == widget.index,
                                      // The tile of the open item hides while the circle stands for it.
                                      tile: _tileOpacity(i, t),
                                      label: i == widget.index ? Curves.easeOut.transform(((t - .55) / .45).clamp(0.0, 1.0)) : 1,
                                      onTap: () {
                                        if (i != widget.index) widget.onChanged(i);
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // The raised circle.
                          Positioned(
                            left: notchX - _circle / 2,
                            top: 0,
                            width: _circle,
                            height: _circle,
                            child: IgnorePointer(
                              child: Transform.translate(
                                offset: Offset(0, dip),
                                child: Transform.scale(
                                  scale: scale,
                                  child: _Circle(icon: widget.items[shown].icon, ring: ring),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  double _tileOpacity(int i, double t) {
    if (i == widget.index) return t < .4 ? 1 - (t / .4) : 0;
    if (i == _from && t < 1) return ((t - .4) / .3).clamp(0.0, 1.0);
    return 1;
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.item, required this.open, required this.tile, required this.label, required this.onTap});

  final McNavItem item;
  final bool open;
  final double tile;
  final double label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Semantics(
      button: true,
      selected: open,
      label: item.label,
      child: ExcludeSemantics(
        child: InkResponse(
          onTap: onTap,
          radius: 40,
          highlightShape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Opacity(
                opacity: tile,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: c.isDark ? .14 : .12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: McIcon(item.icon, size: 21, color: item.color),
                ),
              ),
              const SizedBox(height: 4),
              Opacity(
                opacity: label,
                child: Transform.translate(
                  offset: Offset(0, 6 * (1 - label)),
                  child: DrawableText(
                    text: item.label,
                    size: 11.5,
                    fontWeight: FontWeight.w700,
                    color: open ? c.p : c.muted,
                    maxLines: 1,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.icon, required this.ring});

  final IconData icon;

  /// 0..1 progress of the ring that spreads after landing.
  final double ring;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        if (ring < 1)
          Transform.scale(
            scale: 1 + .3 * ring,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: c.btn.withValues(alpha: .45 * (1 - ring)), width: 2),
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: c.btn,
            boxShadow: [
              BoxShadow(color: c.btn.withValues(alpha: .42), blurRadius: 22, offset: const Offset(0, 12)),
              BoxShadow(color: c.btn.withValues(alpha: .3), blurRadius: 6, offset: const Offset(0, 3)),
            ],
          ),
          alignment: Alignment.center,
          child: McIcon(icon, size: 26, color: c.onBtn, fill: true),
        ),
      ],
    );
  }
}

/// The bar: a 24-radius rounded box with the notch cut at [notchX] and the
/// design's three drop shadows.
class _BarPainter extends CustomPainter {
  _BarPainter({required this.notchX, required this.c});

  final double notchX;
  final McColors c;

  static const _nw = 116.0;
  static const _nd = 36.0;

  Path _shape(Size size) {
    final bar = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(24)));
    final x0 = notchX - _nw / 2;
    // M0 0 C22 0 27 36 58 36 S94 0 116 0 Z (the design's mask), lifted 1 px.
    final notch = Path()
      ..moveTo(x0, -1)
      ..cubicTo(x0 + 22, -1, x0 + 27, _nd, x0 + 58, _nd)
      ..cubicTo(x0 + 89, _nd, x0 + 94, -1, x0 + _nw, -1)
      ..close();
    return Path.combine(PathOperation.difference, bar, notch);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _shape(size);
    for (final s in c.navShadow) {
      canvas.drawPath(
        path.shift(s.offset),
        Paint()
          ..color = s.color
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, _sigma(s.blurRadius)),
      );
    }
    canvas.drawPath(path, Paint()..color = c.navBar);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = .6
        ..color = c.navEdge,
    );
  }

  /// CSS blur radius to a Gaussian sigma.
  double _sigma(double r) => r * .5 * math.sqrt1_2 * 1.2;

  @override
  bool shouldRepaint(covariant _BarPainter old) => old.notchX != notchX || old.c != c;
}

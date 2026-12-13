import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';

/// The band in the logo colours (`.pg3` / `.hh3`): the gradient, the glow,
/// the outline triangles and rounded bottom corners. Status bar icons turn
/// light over it.
class McHeroBand extends StatelessWidget {
  const McHeroBand({super.key, required this.child, this.padding, this.radius = 30});

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(radius)),
          gradient: LinearGradient(
            begin: const Alignment(-.5, -1),
            end: const Alignment(.5, 1),
            colors: c.heroGrad,
            stops: const [0, .55, 1],
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const AlignmentDirectional(.7, -1).resolve(Directionality.of(context)),
                    radius: 1.1,
                    colors: [c.heroGlow, c.heroGlow.withValues(alpha: 0)],
                    stops: const [0, .6],
                  ),
                ),
              ),
            ),
            Positioned.fill(child: CustomPaint(painter: _PatternPainter(Directionality.of(context)))),
            Padding(
              padding: padding ?? EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 6, 16, 58),
              child: DefaultTextStyle.merge(style: TextStyle(color: c.heroInk), child: child),
            ),
          ],
        ),
      ),
    );
  }
}

/// The outline triangles from the logo, faint, in the band's corners.
class _PatternPainter extends CustomPainter {
  _PatternPainter(this.direction);

  final TextDirection direction;

  static const _shapes = [
    [292.0, -18.0, 352.0, 17.0, 292.0, 52.0],
    [356.0, 24.0, 416.0, 59.0, 356.0, 94.0],
    [292.0, 60.0, 352.0, 95.0, 292.0, 130.0],
    [-24.0, 200.0, 36.0, 235.0, -24.0, 270.0],
    [40.0, 242.0, 100.0, 277.0, 40.0, 312.0],
    [330.0, 250.0, 390.0, 285.0, 330.0, 320.0],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: .13);
    final sx = size.width / 390;
    for (final s in _shapes) {
      double x(double v) => direction == TextDirection.rtl ? size.width - v * sx : v * sx;
      final path = Path()
        ..moveTo(x(s[0]), s[1])
        ..lineTo(x(s[2]), s[3])
        ..lineTo(x(s[4]), s[5])
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PatternPainter old) => old.direction != direction;
}

/// A glass button on the band (`.gbtn`): 42–44 px, white icon.
class McGlassButton extends StatelessWidget {
  const McGlassButton({super.key, required this.icon, this.onTap, this.tooltip, this.badge, this.mirror = false});

  final IconData icon;
  final VoidCallback? onTap;
  final String? tooltip;

  /// A rose count in the corner (unread notifications).
  final int? badge;
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    Widget button = Material(
      color: Colors.white.withValues(alpha: .14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.white.withValues(alpha: .24)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(child: McIcon(icon, color: c.heroInk, mirror: mirror)),
        ),
      ),
    );
    if (badge != null && badge! > 0) {
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          PositionedDirectional(
            top: -4,
            end: -4,
            child: Container(
              constraints: const BoxConstraints(minWidth: 18),
              height: 18,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: c.s,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: c.hero, width: 2),
              ),
              alignment: Alignment.center,
              child: DrawableText(text: badge! > 99 ? '99+' : '$badge', size: 10, fontWeight: FontWeight.w800, color: c.onS),
            ),
          ),
        ],
      );
    }
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}

/// One glass pill on the band (`.gmeta`) holding short facts split by thin
/// lines, e.g. the role and the formation date.
class McGlassPill extends StatelessWidget {
  const McGlassPill({super.key, required this.items});

  /// Icon (optional) and text of each fact.
  final List<(IconData?, String)> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 30),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: .22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: 14,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                color: Colors.white.withValues(alpha: .35),
              ),
            if (items[i].$1 != null) ...[
              McIcon(items[i].$1!, size: 15, color: Colors.white.withValues(alpha: .9), fill: true),
              const SizedBox(width: 5),
            ],
            Flexible(
              child: DrawableText(
                text: items[i].$2,
                size: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                maxLines: 1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The page band's top row (`.pg-bar`): back, title with an optional line
/// under it, and actions.
class McHeroBar extends StatelessWidget {
  const McHeroBar({super.key, this.title, this.subtitle, this.actions = const [], this.showBack = true, this.onBack});

  final String? title;
  final String? subtitle;
  final List<Widget> actions;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Row(
        children: [
          if (showBack) ...[
            McGlassButton(
              icon: Symbols.arrow_back_rounded,
              mirror: true,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  DrawableText(text: title!, size: 17, fontWeight: FontWeight.w700, color: c.heroInk, maxLines: 1),
                if (subtitle != null)
                  DrawableText(text: subtitle!, size: 12, fontWeight: FontWeight.w500, color: c.heroMuted, maxLines: 1),
              ],
            ),
          ),
          for (final a in actions) ...[const SizedBox(width: 8), a],
        ],
      ),
    );
  }
}

/// Lays [top] (usually a [McHeroBand]) and then [bottom] so that [bottom]
/// rides up over the band's lower edge by [overlap] (the counter cards on
/// the band's edge). Its height is the band plus what sticks out below.
class McOverlap extends MultiChildRenderObjectWidget {
  McOverlap({super.key, required Widget top, required Widget bottom, this.overlap = 42})
      : super(children: [top, bottom]);

  final double overlap;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderMcOverlap(overlap);

  @override
  void updateRenderObject(BuildContext context, RenderMcOverlap renderObject) => renderObject.overlap = overlap;
}

class _OverlapParentData extends ContainerBoxParentData<RenderBox> {}

class RenderMcOverlap extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _OverlapParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _OverlapParentData> {
  RenderMcOverlap(this._overlap);

  double _overlap;

  set overlap(double v) {
    if (v == _overlap) return;
    _overlap = v;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _OverlapParentData) child.parentData = _OverlapParentData();
  }

  @override
  void performLayout() {
    final top = firstChild!;
    final bottom = childAfter(top)!;
    final inner = BoxConstraints(maxWidth: constraints.maxWidth, minWidth: constraints.maxWidth);
    top.layout(inner, parentUsesSize: true);
    bottom.layout(inner, parentUsesSize: true);
    final y = (top.size.height - _overlap).clamp(0.0, double.infinity);
    (top.parentData! as _OverlapParentData).offset = Offset.zero;
    (bottom.parentData! as _OverlapParentData).offset = Offset(0, y);
    final height = top.size.height > y + bottom.size.height ? top.size.height : y + bottom.size.height;
    size = constraints.constrain(Size(constraints.maxWidth, height));
  }

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}

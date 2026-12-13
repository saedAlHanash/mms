import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/theme/mc_colors.dart';

/// A sliver that keeps [child] (usually `McTabs`) on top while the page
/// scrolls. Away from the top the tabs sit in the page flow; once they reach
/// it they slide below the status bar on the page colour. The header
/// measures its child, so any tab height works.
class McStickyTabs extends StatefulWidget {
  const McStickyTabs({super.key, required this.child, this.label});

  final Widget child;

  /// Read by screen readers for the tab group ("Meeting sections").
  final String? label;

  @override
  State<McStickyTabs> createState() => _McStickyTabsState();
}

class _McStickyTabsState extends State<McStickyTabs> {
  double _height = 100;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return SliverPersistentHeader(
      pinned: true,
      delegate: _Header(
        tabsHeight: _height,
        topInset: MediaQuery.paddingOf(context).top,
        dark: c.isDark,
        bg: c.bg,
        line: c.line,
        child: _SizeReporter(
          onHeight: (h) {
            if (mounted && (h - _height).abs() > .5) setState(() => _height = h);
          },
          child: Semantics(label: widget.label, container: true, child: widget.child),
        ),
      ),
    );
  }
}

class _Header extends SliverPersistentHeaderDelegate {
  _Header({
    required this.child,
    required this.tabsHeight,
    required this.topInset,
    required this.dark,
    required this.bg,
    required this.line,
  });

  final Widget child;
  final double tabsHeight;
  final double topInset;
  final bool dark;
  final Color bg;
  final Color line;

  static const _gap = 14.0;

  double get _extent => tabsHeight + topInset + _gap * 2;

  @override
  double get minExtent => _extent;

  @override
  double get maxExtent => _extent;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final pinned = shrinkOffset > 0;
    final fast = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: AnimatedContainer(
        duration: fast,
        decoration: BoxDecoration(
          color: pinned ? bg : bg.withValues(alpha: 0),
          border: Border(bottom: BorderSide(color: pinned ? line : line.withValues(alpha: 0))),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: fast,
              curve: Curves.easeOutCubic,
              left: 16,
              right: 16,
              top: pinned ? topInset + 6 : _gap,
              child: child,
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _Header old) =>
      old.child != child ||
      old.tabsHeight != tabsHeight ||
      old.topInset != topInset ||
      old.dark != dark ||
      old.bg != bg;
}

/// Tells its parent how tall its child is.
class _SizeReporter extends SingleChildRenderObjectWidget {
  const _SizeReporter({required this.onHeight, required super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderSizeReporter(onHeight);

  @override
  void updateRenderObject(BuildContext context, _RenderSizeReporter renderObject) => renderObject.onHeight = onHeight;
}

class _RenderSizeReporter extends RenderProxyBox {
  _RenderSizeReporter(this.onHeight);

  ValueChanged<double> onHeight;
  double? _last;

  @override
  void performLayout() {
    super.performLayout();
    final h = size.height;
    if (h != _last) {
      _last = h;
      WidgetsBinding.instance.addPostFrameCallback((_) => onHeight(h));
    }
  }
}

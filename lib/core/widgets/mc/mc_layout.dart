import 'dart:ui';

import 'package:flutter/widgets.dart';

/// Phone or tablet (design plan D13). A tablet is a screen whose short side
/// is at least [breakpoint]; there the app sits beside a side menu and
/// pages that have room lay out in two columns.
abstract final class McLayout {
  static const double breakpoint = 600;

  /// A page this wide or wider gets its two-column layout.
  static const double wideFrom = 720;

  /// Widest a single column of cards grows.
  static const double readable = 760;

  /// True on a tablet, read from the screen itself (for code with no context).
  static bool get tablet {
    final view = PlatformDispatcher.instance.views.firstOrNull;
    if (view == null) return false;
    return (view.physicalSize / view.devicePixelRatio).shortestSide >= breakpoint;
  }

  /// Side padding that keeps content at most [max] wide and centred.
  static double gutter(BuildContext context, {double max = readable, double min = 16}) {
    final width = MediaQuery.sizeOf(context).width;
    return width > max + min * 2 ? (width - max) / 2 : min;
  }
}

extension McLayoutContext on BuildContext {
  /// The page has room for two columns (its own width, beside the side menu).
  bool get wide => MediaQuery.sizeOf(this).width >= McLayout.wideFrom;
}

/// Two columns when the page is [McLayout.wideFrom] wide, else one under
/// the other.
class McTwoColumns extends StatelessWidget {
  const McTwoColumns({
    super.key,
    required this.start,
    required this.end,
    this.gap = 20,
    this.startFlex = 108,
    this.endFlex = 100,
  });

  final Widget start;
  final Widget end;
  final double gap;
  final int startFlex;
  final int endFlex;

  @override
  Widget build(BuildContext context) {
    if (!context.wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [start, SizedBox(height: gap), end],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: startFlex, child: start),
        SizedBox(width: gap),
        Expanded(flex: endFlex, child: end),
      ],
    );
  }
}

/// Cards in two columns on a wide page (first left, second right, and so
/// on), one under the other otherwise. Each card brings its own bottom gap.
class McCardGrid extends StatelessWidget {
  const McCardGrid({super.key, required this.children, this.gap = 14});

  final List<Widget> children;

  /// Between the two columns.
  final double gap;

  @override
  Widget build(BuildContext context) {
    if (!context.wide || children.length < 2) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (var i = 0; i < children.length; i += 2) children[i]],
          ),
        ),
        SizedBox(width: gap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (var i = 1; i < children.length; i += 2) children[i]],
          ),
        ),
      ],
    );
  }
}

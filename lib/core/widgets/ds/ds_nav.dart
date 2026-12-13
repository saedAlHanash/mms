import 'package:flutter/material.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';

/// Phone or tablet layout. A window at least [railFrom] wide gets the side
/// rail and side-by-side list and detail; a narrower one gets the bottom nav.
abstract final class DsLayout {
  static const double railFrom = 840;

  /// The list pane beside a detail pane on a tablet.
  static const double listPaneWidth = 380;

  /// The rail is showing beside the page (set by the app shell).
  static bool hasRail(BuildContext context) => DsShellScope.maybeOf(context)?.hasRail ?? false;

  /// The page itself is wide enough for list and detail side by side.
  static bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= railFrom - 92;
}

/// Tells the pages under the app shell whether the side rail is showing.
class DsShellScope extends InheritedWidget {
  const DsShellScope({super.key, required this.hasRail, required super.child});

  final bool hasRail;

  static DsShellScope? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<DsShellScope>();

  @override
  bool updateShouldNotify(DsShellScope oldWidget) => oldWidget.hasRail != hasRail;
}

/// One destination of the bottom nav or the rail.
class DsNavItem {
  const DsNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// The phone bottom nav: four equal items, the active one filled on a soft pill.
class DsBottomNav extends StatelessWidget {
  const DsBottomNav({super.key, required this.items, required this.index, required this.onTap, this.label});

  final List<DsNavItem> items;
  final int index;
  final ValueChanged<int> onTap;

  /// The screen-reader name of the nav ("Main").
  final String? label;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surface,
          border: Border(top: BorderSide(color: c.line)),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(8, 8, 8, bottom > 0 ? bottom : 22),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _BottomItem(item: items[i], on: i == index, onTap: () => onTap(i)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({required this.item, required this.on, required this.onTap});

  final DsNavItem item;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final color = on ? c.primary : c.muted;
    return Semantics(
      button: true,
      selected: on,
      label: item.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        highlightShape: BoxShape.rectangle,
        containedInkWell: true,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                decoration: BoxDecoration(
                  color: on ? c.primarySoft : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: DsIcon(item.icon, color: color, filled: on),
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DsText.small.copyWith(color: color, fontWeight: on ? FontWeight.w600 : FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The tablet side rail (92 wide): the logo mark, the four destinations,
/// then [footer] (notifications and the profile avatar) at the bottom.
class DsRail extends StatelessWidget {
  const DsRail({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
    this.mark,
    this.footer = const [],
    this.label,
  });

  final List<DsNavItem> items;

  /// The active destination, or null when the page on top is none of them.
  final int? index;
  final ValueChanged<int> onTap;
  final Widget? mark;
  final List<Widget> footer;
  final String? label;

  static const double width = 92;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final padding = MediaQuery.paddingOf(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: label,
      child: Container(
        width: width,
        padding: EdgeInsets.only(top: 20 + padding.top, bottom: 20 + padding.bottom),
        decoration: BoxDecoration(
          color: c.surface,
          border: BorderDirectional(end: BorderSide(color: c.line)),
        ),
        child: Column(
          children: [
            if (mark != null) ...[mark!, const SizedBox(height: 18)],
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: 6),
              _RailItem(item: items[i], on: i == index, onTap: () => onTap(i)),
            ],
            const Spacer(),
            ...footer,
          ],
        ),
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({required this.item, required this.on, required this.onTap});

  final DsNavItem item;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final color = on ? c.primary : c.muted;
    return Semantics(
      button: true,
      selected: on,
      label: item.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 76,
          child: Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 6),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 180),
                  width: 56,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: on ? c.primarySoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DsIcon(item.icon, color: color, filled: on),
                ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: DsText.small.copyWith(color: color, fontWeight: on ? FontWeight.w600 : FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

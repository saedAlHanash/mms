import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';

/// One tab of [McTabs].
class McTabItem {
  const McTabItem({required this.label, required this.icon, this.color, this.count});

  final String label;
  final IconData icon;

  /// The tab's own colour (its tile); teal when null.
  final Color? color;

  /// A small count on the tile's corner.
  final int? count;
}

/// The design's tab bar (`.ctabs`): a soft track, the open tab a raised card
/// that slides to it, each tab a tinted tile that turns solid when open, with
/// a short bar under its name. [compact] lays the tile beside the name.
class McTabs extends StatelessWidget {
  const McTabs({super.key, required this.items, required this.index, required this.onChanged, this.compact = false});

  final List<McTabItem> items;
  final int index;
  final ValueChanged<int> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final pad = compact ? 5.0 : 6.0;
    final radius = compact ? 14.0 : 19.0;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: c.track,
        borderRadius: BorderRadius.circular(radius + pad),
        border: Border.all(color: c.trackLine),
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth / items.length;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 450),
                curve: const Cubic(.3, 1.3, .5, 1),
                top: 0,
                bottom: 0,
                left: rtl ? null : w * index,
                right: rtl ? w * index : null,
                width: w,
                child: Container(
                  decoration: BoxDecoration(
                    color: c.trackInd,
                    borderRadius: BorderRadius.circular(radius),
                    boxShadow: c.isDark
                        ? const [BoxShadow(color: Color(0x6B000000), offset: Offset(0, 10), blurRadius: 20)]
                        : const [
                            BoxShadow(color: Color(0x1A101828), offset: Offset(0, 10), blurRadius: 20),
                            BoxShadow(color: Color(0x14101828), offset: Offset(0, 1), blurRadius: 3),
                          ],
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < items.length; i++)
                    Expanded(child: _Tab(item: items[i], on: i == index, compact: compact, onTap: () => onChanged(i))),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.item, required this.on, required this.compact, required this.onTap});

  final McTabItem item;
  final bool on;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final tc = item.color ?? c.p;
    final tileSize = compact ? 30.0 : 40.0;
    final tile = AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: tileSize,
      height: tileSize,
      decoration: BoxDecoration(
        color: on ? tc : tc.withValues(alpha: c.isDark ? .16 : .13),
        borderRadius: BorderRadius.circular(compact ? 10 : 14),
        boxShadow: on ? [BoxShadow(color: tc.withValues(alpha: .38), offset: const Offset(0, 8), blurRadius: 16)] : null,
      ),
      alignment: Alignment.center,
      child: McIcon(item.icon, size: compact ? 18 : 22, color: on ? (c.isDark ? c.bg : Colors.white) : tc, fill: on),
    );
    final withCount = item.count == null || item.count == 0
        ? tile
        : Stack(
            clipBehavior: Clip.none,
            children: [
              tile,
              PositionedDirectional(
                top: compact ? -7 : -6,
                start: tileSize - (compact ? 9 : 11),
                child: Container(
                  constraints: BoxConstraints(minWidth: compact ? 16 : 18),
                  height: compact ? 16 : 18,
                  padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 5),
                  decoration: BoxDecoration(
                    color: on ? (c.isDark ? c.bg : Colors.white) : tc,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: on ? c.surf : c.sub, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: DrawableText(
                    text: '${item.count}',
                    size: compact ? 9.5 : 10.5,
                    fontWeight: FontWeight.w800,
                    color: on ? tc : (c.isDark ? c.bg : Colors.white),
                  ),
                ),
              ),
            ],
          );
    final label = DrawableText(
      text: item.label,
      size: compact ? 13 : 12.5,
      fontWeight: on ? FontWeight.w700 : FontWeight.w600,
      color: on ? c.ink : c.muted,
      textAlign: compact ? TextAlign.start : TextAlign.center,
      maxLines: 2,
    );
    return Semantics(
      selected: on,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(compact ? 14 : 19),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: compact ? 46 : 84),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: compact ? const EdgeInsets.symmetric(horizontal: 8, vertical: 6) : const EdgeInsets.fromLTRB(2, 9, 2, 12),
                child: compact
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [withCount, const SizedBox(width: 9), Flexible(child: label)],
                      )
                    : Column(mainAxisSize: MainAxisSize.min, children: [withCount, const SizedBox(height: 7), label]),
              ),
              Positioned(
                bottom: compact ? 3 : 5,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: on ? (compact ? 14 : 18) : 0,
                  height: compact ? 2.5 : 3,
                  decoration: BoxDecoration(color: tc, borderRadius: BorderRadius.circular(3)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

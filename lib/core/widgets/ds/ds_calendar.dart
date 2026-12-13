import 'package:flutter/material.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';

/// The weekday header of the month grid (12 / 600, muted, 28 high).
class DsWeekdayRow extends StatelessWidget {
  const DsWeekdayRow({super.key, required this.labels});

  /// Seven short names, in display order.
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Row(
      children: [
        for (final l in labels)
          Expanded(
            child: SizedBox(
              height: 28,
              child: Center(
                child: Text(
                  l,
                  style: DsText.small.copyWith(color: c.muted, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A phone calendar day: 44 high, a 32 circle, and a dot when there is a meeting.
class DsDayCell extends StatelessWidget {
  const DsDayCell({
    super.key,
    required this.label,
    this.hasEvent = false,
    this.today = false,
    this.selected = false,
    this.outside = false,
    this.onTap,
    this.semanticLabel,
    this.subLabel,
  });

  /// The day number as shown (Gregorian or Hijri).
  final String label;

  /// A second, smaller line under the number (the other calendar's day).
  final String? subLabel;
  final bool hasEvent;
  final bool today;
  final bool selected;

  /// A day of the next or previous month.
  final bool outside;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final color = selected ? c.onPrimary : (today ? c.primary : (outside ? c.faint : c.ink));
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: subLabel == null ? 44 : 52,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? c.primary : null,
                  border: today && !selected ? Border.all(color: c.primary, width: 1.5) : null,
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1,
                    color: color,
                    fontWeight: selected || today ? FontWeight.w700 : FontWeight.w500,
                    fontFeatures: DsText.tabular,
                  ),
                ),
              ),
              if (subLabel != null)
                Text(
                  subLabel!,
                  style: TextStyle(fontSize: 10, height: 1.2, color: c.faint, fontFeatures: DsText.tabular),
                ),
              const SizedBox(height: 2),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(shape: BoxShape.circle, color: hasEvent ? c.primary : Colors.transparent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A tablet calendar day: 108 high, top line, the meetings listed inside.
class DsDayCellLarge extends StatelessWidget {
  const DsDayCellLarge({
    super.key,
    required this.label,
    this.events = const [],
    this.today = false,
    this.selected = false,
    this.outside = false,
    this.onTap,
    this.semanticLabel,
    this.height = 108,
  });

  final String label;
  final List<String> events;

  /// 108 in the design; shorter when six weeks must fit.
  final double height;
  final bool today;
  final bool selected;
  final bool outside;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final color = selected ? c.onPrimary : (today ? c.primary : (outside ? c.faint : c.ink));
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: semanticLabel,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: height,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: c.line)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? c.primary : null,
                    border: today && !selected ? Border.all(color: c.primary, width: 1.5) : null,
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1,
                      color: color,
                      fontWeight: selected || today ? FontWeight.w700 : FontWeight.w500,
                      fontFeatures: DsText.tabular,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 3),
              for (final e in events.take(height < 100 ? 1 : 2))
                Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Container(
                    padding: const EdgeInsetsDirectional.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: c.primarySoft, borderRadius: BorderRadius.circular(6)),
                    child: Text(
                      e,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, height: 1.3, fontWeight: FontWeight.w600, color: c.primary),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The month picker grid: three columns of 48-high buttons.
class DsMonthGrid extends StatelessWidget {
  const DsMonthGrid({super.key, required this.labels, required this.selected, required this.onSelect});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2.4,
      children: [
        for (var i = 0; i < labels.length; i++)
          Semantics(
            selected: i == selected,
            button: true,
            child: Material(
              color: i == selected ? c.primary : c.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: i == selected ? c.primary : c.line2),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onSelect(i),
                child: Center(
                  child: Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: i == selected ? FontWeight.w700 : FontWeight.w500,
                      color: i == selected ? c.onPrimary : c.ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';
import 'package:mms/core/widgets/ds/ds_surfaces.dart';

/// The 28-high pill: soft accent, [live] (with the pulsing dot) or [muted]
/// (grey, for something that is over).
class DsPill extends StatelessWidget {
  const DsPill({super.key, required this.label, this.icon, this.live = false, this.muted = false});

  final String label;
  final IconData? icon;
  final bool live;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final fg = live ? c.live : (muted ? c.muted : c.primary);
    final bg = live ? c.liveSoft : (muted ? c.seg : c.primarySoft);
    return Container(
      height: 28,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (live) ...[
            const DsPulseDot(),
            const SizedBox(width: 6),
          ] else if (icon != null) ...[
            DsIcon.small(icon!, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DsText.label.copyWith(color: fg, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

/// The live dot. It pulses unless the user asked for less motion.
class DsPulseDot extends StatefulWidget {
  const DsPulseDot({super.key, this.size = 8});

  final double size;

  @override
  State<DsPulseDot> createState() => _DsPulseDotState();
}

class _DsPulseDotState extends State<DsPulseDot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));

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
      opacity: Tween(begin: .35, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(color: context.ds.live, shape: BoxShape.circle),
      ),
    );
  }
}

/// A small tag (24 high, radius 8): neutral, accent or warning.
class DsTag extends StatelessWidget {
  const DsTag({super.key, required this.label, this.tone = DsTone.neutral});

  final String label;
  final DsTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final (bg, fg) = switch (tone) {
      DsTone.neutral => (c.seg, c.muted),
      DsTone.primary => (c.primarySoft, c.primary),
      DsTone.warn => (c.liveSoft, c.live),
    };
    return Container(
      height: 24,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(DsRadius.tag)),
      child: Center(
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: DsText.small.copyWith(color: fg, fontWeight: FontWeight.w600, height: 1.2),
        ),
      ),
    );
  }
}

/// The count badge (min 24, accent).
class DsCountBadge extends StatelessWidget {
  const DsCountBadge(this.count, {super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Container(
      constraints: const BoxConstraints(minWidth: 24),
      height: 24,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 7),
      decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(999)),
      child: Center(
        widthFactor: 1,
        child: Text(
          '$count',
          style: TextStyle(
            fontSize: 12,
            height: 1,
            fontWeight: FontWeight.w700,
            color: c.onPrimary,
            fontFeatures: DsText.tabular,
          ),
        ),
      ),
    );
  }
}

/// The 6-high progress track. [value] runs from 0 to 1.
class DsProgressTrack extends StatelessWidget {
  const DsProgressTrack({super.key, required this.value, this.color, this.height = 6});

  final double value;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Semantics(
      value: '${(value.clamp(0, 1) * 100).round()}%',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned.fill(child: ColoredBox(color: c.line)),
              FractionallySizedBox(
                widthFactor: value.clamp(0, 1).toDouble(),
                alignment: AlignmentDirectional.centerStart,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: color ?? c.primary, borderRadius: BorderRadius.circular(999)),
                  child: const SizedBox.expand(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A result line: label and count over a track (vote results).
class DsResultBar extends StatelessWidget {
  const DsResultBar({super.key, required this.label, required this.count, required this.fraction, this.color});

  final String label;
  final String count;
  final double fraction;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(label, style: DsText.sub.copyWith(color: c.ink)),
            ),
            Text(
              count,
              style: DsText.sub.copyWith(color: c.ink, fontWeight: FontWeight.w600, fontFeatures: DsText.tabular),
            ),
          ],
        ),
        const SizedBox(height: 6),
        DsProgressTrack(value: fraction, color: color),
      ],
    );
  }
}

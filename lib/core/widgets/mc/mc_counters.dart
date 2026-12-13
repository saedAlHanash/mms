import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';

/// A number that counts up from 0 once when it first shows (`.cnt`).
class McCountUp extends StatelessWidget {
  const McCountUp(this.value, {super.key, this.size = 21, this.color, this.suffix = '', this.delay = Duration.zero});

  final int value;
  final double size;
  final Color? color;
  final String suffix;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final text = DrawableText(
      text: '$value$suffix',
      size: size,
      fontWeight: FontWeight.w800,
      color: color ?? context.mc.ink,
    );
    if (reduce || value == 0) return text;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 1400) + delay,
      curve: Interval(delay.inMilliseconds / (1400 + delay.inMilliseconds), 1, curve: const Cubic(.2, .8, .2, 1)),
      builder: (_, v, _) => DrawableText(
        text: '${v.round()}$suffix',
        size: size,
        fontWeight: FontWeight.w800,
        color: color ?? context.mc.ink,
      ),
    );
  }
}

/// One counter card (`.kc.kc3`): a tinted icon, the number, its label, an
/// optional line under it and a short bar in the tone at the bottom.
class McCounterCard extends StatelessWidget {
  const McCounterCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.sub,
    this.tone = McTone.p,
    this.suffix = '',
    this.onTap,
    this.delay = Duration.zero,
  });

  final IconData icon;
  final int value;
  final String label;
  final String? sub;
  final McTone tone;
  final String suffix;
  final VoidCallback? onTap;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    final radius = BorderRadius.circular(16);
    return Semantics(
      button: onTap != null,
      label: '$label $value$suffix',
      excludeSemantics: true,
      child: Container(
        decoration: BoxDecoration(
          color: c.surf,
          borderRadius: radius,
          border: Border.all(color: c.line),
          boxShadow: c.isDark
              ? c.shadow
              : const [
                  BoxShadow(color: Color(0x1A101828), offset: Offset(0, 10), blurRadius: 24),
                  BoxShadow(color: Color(0x0F101828), offset: Offset(0, 1), blurRadius: 3),
                ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 10, 6, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        margin: const EdgeInsets.only(bottom: 3),
                        decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(10)),
                        alignment: Alignment.center,
                        child: McIcon(icon, size: 17, color: strong, fill: true),
                      ),
                      McCountUp(value, suffix: suffix, delay: delay),
                      DrawableText(
                        text: label,
                        size: 11.5,
                        fontWeight: FontWeight.w600,
                        color: c.muted,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                      if (sub != null)
                        DrawableText(text: sub!, size: 11, color: c.faint, textAlign: TextAlign.center, maxLines: 1),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 24,
                      height: 3,
                      decoration: BoxDecoration(
                        color: strong,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A row of counter cards of equal width, as they sit on the band's edge.
class McCounterRow extends StatelessWidget {
  const McCounterRow({super.key, required this.children, this.gap = 8});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) SizedBox(width: gap),
            Expanded(child: children[i]),
          ],
        ],
      ),
    );
  }
}

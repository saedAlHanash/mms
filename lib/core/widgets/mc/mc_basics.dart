import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:mms/core/theme/mc_colors.dart';

/// A Material Symbols icon. [fill] switches to the filled glyph (the design
/// fills icons on solid tiles and on the active tab).
class McIcon extends StatelessWidget {
  const McIcon(this.icon, {super.key, this.size = 22, this.color, this.fill = false, this.mirror = false});

  final IconData icon;
  final double size;
  final Color? color;
  final bool fill;

  /// Flip in right-to-left (arrows, chevrons).
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    Widget child = IconTheme.merge(
      data: IconThemeData(fill: fill ? 1 : 0, weight: fill ? 500 : 400, opticalSize: 24),
      child: ImageMultiType(url: icon, width: size, height: size, color: color ?? context.mc.ink),
    );
    if (mirror && Directionality.of(context) == TextDirection.rtl) {
      child = Transform.flip(flipX: true, child: child);
    }
    return child;
  }
}

/// Tile sizes: small 30, medium 36, large 44 (soft tiles) and the solid
/// tile sizes 32 / 40 / 46.
enum McTileSize { sm, md, lg }

/// The soft icon tile (`.tile`): a tinted square with the icon in the tone.
class McTile extends StatelessWidget {
  const McTile(this.icon, {super.key, this.tone = McTone.p, this.size = McTileSize.md});

  final IconData icon;
  final McTone tone;
  final McTileSize size;

  @override
  Widget build(BuildContext context) {
    final (soft, strong) = context.mc.tone(tone);
    final (box, radius, glyph) = switch (size) {
      McTileSize.sm => (30.0, 9.0, 18.0),
      McTileSize.md => (36.0, 10.0, 20.0),
      McTileSize.lg => (44.0, 12.0, 24.0),
    };
    return Container(
      width: box,
      height: box,
      decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(radius)),
      alignment: Alignment.center,
      child: McIcon(icon, size: glyph, color: strong),
    );
  }
}

/// The solid icon tile (`.gt`): a strong colour, a white filled icon and a
/// soft coloured shadow.
class McSolidTile extends StatelessWidget {
  const McSolidTile(this.icon, {super.key, this.color, this.size = McTileSize.md});

  final IconData icon;
  final Color? color;
  final McTileSize size;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final bg = color ?? c.p;
    final (box, radius, glyph) = switch (size) {
      McTileSize.sm => (32.0, 10.0, 18.0),
      McTileSize.md => (40.0, 12.0, 21.0),
      McTileSize.lg => (46.0, 14.0, 24.0),
    };
    return Container(
      width: box,
      height: box,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [BoxShadow(color: bg.withValues(alpha: .24), offset: const Offset(0, 6), blurRadius: 14)],
      ),
      alignment: Alignment.center,
      child: McIcon(icon, size: glyph, color: c.isDark ? c.bg : Colors.white, fill: true),
    );
  }
}

/// A pill chip (`.chip`) in a tone, or outlined with [line].
class McChip extends StatelessWidget {
  const McChip(this.text, {super.key, this.tone = McTone.p, this.icon, this.line = false, this.dot = false});

  final String text;
  final McTone tone;
  final IconData? icon;
  final bool line;

  /// A small dot before the text (live, running).
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    final fg = line ? c.ink2 : strong;
    return Container(
      constraints: const BoxConstraints(minHeight: 24),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
      decoration: BoxDecoration(
        color: line ? Colors.transparent : soft,
        borderRadius: BorderRadius.circular(999),
        border: line ? Border.all(color: c.line2) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(width: 7, height: 7, decoration: BoxDecoration(color: fg, shape: BoxShape.circle)),
            const SizedBox(width: 5),
          ] else if (icon != null) ...[
            McIcon(icon!, size: 15, color: fg),
            const SizedBox(width: 4),
          ],
          DrawableText(text: text, size: 12, fontWeight: FontWeight.w700, color: fg, maxLines: 1),
        ],
      ),
    );
  }
}

/// A count bubble (`.cnt`): rose for new things, teal or neutral otherwise.
class McCount extends StatelessWidget {
  const McCount(this.count, {super.key, this.tone = McTone.s});

  final int count;
  final McTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (bg, fg) = switch (tone) {
      McTone.s => (c.s, c.onS),
      McTone.p => (c.btn, c.onBtn),
      _ => (c.sub, c.muted),
    };
    return Container(
      constraints: const BoxConstraints(minWidth: 22),
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      alignment: Alignment.center,
      child: DrawableText(text: '$count', size: 12, fontWeight: FontWeight.w700, color: fg),
    );
  }
}

/// The surface card (`.card` 16 radius, or `.cmc` 20 radius with [roomy]).
class McCard extends StatelessWidget {
  const McCard({super.key, required this.child, this.padding, this.roomy = false, this.onTap, this.edge});

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool roomy;
  final VoidCallback? onTap;

  /// A coloured start edge (overdue, new).
  final Color? edge;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final radius = BorderRadius.circular(roomy ? 20 : 16);
    Widget body = Padding(padding: padding ?? EdgeInsets.all(roomy ? 14 : 0), child: child);
    if (edge != null) {
      body = Container(
        decoration: BoxDecoration(border: BorderDirectional(start: BorderSide(color: edge!, width: 3))),
        child: body,
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: radius,
        border: Border.all(color: c.line),
        boxShadow: c.shadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: ClipRRect(borderRadius: radius, child: body),
        ),
      ),
    );
  }
}

/// A card's section header (`.sh`): tile, title with an optional line under
/// it, an optional pill and an optional action at the end.
class McCardHeader extends StatelessWidget {
  const McCardHeader({
    super.key,
    required this.title,
    this.icon,
    this.tone = McTone.p,
    this.subtitle,
    this.pill,
    this.action,
    this.divider = true,
  });

  final String title;
  final IconData? icon;
  final McTone tone;
  final String? subtitle;
  final String? pill;
  final Widget? action;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8),
      decoration: BoxDecoration(border: divider ? Border(bottom: BorderSide(color: c.line)) : null),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(9)),
              alignment: Alignment.center,
              child: McIcon(icon!, size: 20, color: strong),
            ),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                DrawableText(text: title, size: 15, fontWeight: FontWeight.w700, color: c.ink, maxLines: 2),
                if (subtitle != null)
                  DrawableText(text: subtitle!, size: 12, fontWeight: FontWeight.w500, color: c.muted, maxLines: 2),
              ],
            ),
          ),
          if (pill != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
              decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(99)),
              child: DrawableText(text: pill!, size: 12, fontWeight: FontWeight.w700, color: strong),
            ),
          ],
          const Spacer(),
          ?action,
        ],
      ),
    );
  }
}

/// A grey placeholder bar or block while content loads (`.skel`).
class McSkel extends StatelessWidget {
  const McSkel({super.key, this.width, this.height = 12, this.radius = 8});

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: context.mc.sub, borderRadius: BorderRadius.circular(radius)),
    );
  }
}

/// A small upper-case section label (`.lbx`); plain in Arabic.
class McLabel extends StatelessWidget {
  const McLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final arabic = Directionality.of(context) == TextDirection.rtl;
    return DrawableText(
      text: arabic ? text : text.toUpperCase(),
      size: arabic ? 12.5 : 12,
      fontWeight: FontWeight.w700,
      color: context.mc.muted,
      style: arabic ? null : TextStyle(letterSpacing: .7, fontSize: 12, fontWeight: FontWeight.w700, color: context.mc.muted),
    );
  }
}

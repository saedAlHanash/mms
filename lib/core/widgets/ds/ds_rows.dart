import 'package:flutter/material.dart';
import 'package:image_multi_type/circle_image_widget.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';
import 'package:mms/generated/assets.dart';

/// A list row: min 64 high (52 when [small]), 14×16 padding, 14 gap.
/// Put rows in a [DsRowGroup] to get the 1px dividers between them.
class DsListRow extends StatelessWidget {
  const DsListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.leading,
    this.trailing,
    this.onTap,
    this.chevron,
    this.small = false,
    this.titleColor,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  final String title;
  final String? subtitle;

  /// A muted outline icon at the start (or give [leading]).
  final IconData? icon;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Shows the faint chevron; defaults to true when the row is tappable and has no trailing.
  final bool? chevron;
  final bool small;
  final Color? titleColor;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final showChevron = chevron ?? (onTap != null && trailing == null);
    final row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: small ? 52 : 64),
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: small ? 12 : 14),
        child: Row(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 14),
            ] else if (icon != null) ...[
              DsIcon(icon!, color: c.muted),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: DsText.rowTitle.copyWith(color: titleColor ?? c.ink)),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: DsText.rowDetail.copyWith(color: c.muted)),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 14), trailing!],
            if (showChevron) ...[const SizedBox(width: 8), DsIcon(Symbols.chevron_right_rounded, color: c.faint)],
          ],
        ),
      ),
    );
    if (onTap == null) return row;
    return InkWell(onTap: onTap, child: row);
  }
}

/// A card of rows with 1px dividers between them.
class DsRowGroup extends StatelessWidget {
  const DsRowGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DsRadius.card),
        side: BorderSide(color: c.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, thickness: 1, color: c.line),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// The 40 avatar: initials on the soft accent (or a photo).
class DsAvatar extends StatelessWidget {
  const DsAvatar({
    super.key,
    required this.name,
    this.size = 40,
    this.image,
    this.photoUrl,
    this.background,
    this.foreground,
  });

  final String name;
  final double size;
  final ImageProvider? image;

  /// A photo from the server; initials show while there is none.
  final String? photoUrl;
  final Color? background;
  final Color? foreground;

  /// Up to two initials, from the first and last words.
  static String initials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '';
    final first = words.first.characters.first;
    if (words.length == 1) return first.toUpperCase();
    return (first + words.last.characters.first).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final url = photoUrl?.trim() ?? '';
    if (url.isNotEmpty && url != Assets.imagesAvatar) {
      return Semantics(
        label: name,
        excludeSemantics: true,
        child: ClipOval(
          child: CircleImageWidget(url: url, size: size),
        ),
      );
    }
    return Semantics(
      label: name,
      excludeSemantics: true,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: background ?? c.primarySoft,
          shape: BoxShape.circle,
          image: image == null ? null : DecorationImage(image: image!, fit: BoxFit.cover),
        ),
        child: image != null
            ? null
            : Text(
                initials(name),
                style: TextStyle(
                  fontSize: size * .35,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: foreground ?? c.primary,
                ),
              ),
      ),
    );
  }
}

/// The small numbered circle (agenda item numbers).
class DsNumberCircle extends StatelessWidget {
  const DsNumberCircle(this.number, {super.key});

  final String number;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.bg, shape: BoxShape.circle),
      child: Text(
        number,
        style: DsText.label.copyWith(color: c.muted, fontFeatures: DsText.tabular, height: 1),
      ),
    );
  }
}

/// An icon-and-text line (meeting time, place…).
class DsInfoLine extends StatelessWidget {
  const DsInfoLine({super.key, required this.icon, required this.text, this.textDirection}) : small = false;

  /// The muted one (`.info`), for a hint under a form or a result.
  const DsInfoLine.small({super.key, required this.icon, required this.text}) : small = true, textDirection = null;

  final IconData icon;
  final String text;

  /// Force LTR for times and numbers if needed.
  final TextDirection? textDirection;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    if (small) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DsIcon.small(icon, color: c.muted),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: DsText.sub.copyWith(color: c.muted)),
          ),
        ],
      );
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 28),
      child: Row(
        children: [
          DsIcon(icon, color: c.muted),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              textDirection: textDirection,
              style: DsText.body.copyWith(color: c.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// The 8px unread dot of a notification.
class DsUnreadDot extends StatelessWidget {
  const DsUnreadDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      margin: const EdgeInsetsDirectional.only(top: 8),
      decoration: BoxDecoration(color: context.ds.primary, shape: BoxShape.circle),
    );
  }
}

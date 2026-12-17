import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';

/// A Material Symbols Rounded icon: outline by default, [filled] for the
/// active nav item and status marks. Arrows and chevrons mirror in RTL by
/// themselves (their IconData matches the text direction).
class DsIcon extends StatelessWidget {
  const DsIcon(this.icon, {super.key, this.size = 22, this.color, this.filled = false, this.semanticLabel});

  /// 18, the `.ms.sm` size.
  const DsIcon.small(this.icon, {super.key, this.color, this.filled = false, this.semanticLabel}) : size = 18;

  final IconData icon;
  final double size;
  final Color? color;
  final bool filled;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color: color,
      fill: filled ? 1 : 0,
      weight: 400,
      grade: 0,
      opticalSize: 24,
      semanticLabel: semanticLabel,
    );
  }
}

enum DsButtonKind { primary, secondary, danger, plain }

/// The 52-high button: primary, secondary (surface with a line2 edge),
/// danger or plain. [small] is the 40-high one.
class DsButton extends StatelessWidget {
  const DsButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.kind = DsButtonKind.primary,
    this.small = false,
    this.loading = false,
    this.expand = true,
  });

  const DsButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.small = false,
    this.loading = false,
    this.expand = true,
  }) : kind = DsButtonKind.secondary;

  const DsButton.danger({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.small = false,
    this.loading = false,
    this.expand = true,
  }) : kind = DsButtonKind.danger;

  const DsButton.plain({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.small = false,
    this.loading = false,
    this.expand = true,
  }) : kind = DsButtonKind.plain;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final DsButtonKind kind;
  final bool small;

  /// Shows a spinner and ignores taps.
  final bool loading;

  /// Fills the width it is given (the design's buttons are block-level).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final (bg, fg) = switch (kind) {
      DsButtonKind.primary => (c.primary, c.onPrimary),
      DsButtonKind.secondary => (c.surface, c.ink),
      DsButtonKind.danger => (c.live, c.onPrimary),
      DsButtonKind.plain => (Colors.transparent, c.primary),
    };
    final radius = BorderRadius.circular(small ? 12 : DsRadius.button);
    final enabled = onPressed != null && !loading;
    final text = DsText.button.copyWith(fontSize: small ? 14 : 15, color: fg);

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          SizedBox.square(
            dimension: small ? 16 : 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          )
        else if (icon != null)
          DsIcon(icon!, size: small ? 18 : 22, color: fg),
        if (loading || icon != null) const SizedBox(width: 8),
        // Shrinks a little rather than cut the label in a narrow button.
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label, style: text, maxLines: 1),
          ),
        ),
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled,
      child: Opacity(
        opacity: onPressed == null ? .45 : 1,
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: kind == DsButtonKind.secondary ? BorderSide(color: c.line2) : BorderSide.none,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: small ? 40 : 52, minWidth: expand ? double.infinity : 0),
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: small ? 14 : 18),
                child: Center(widthFactor: 1, heightFactor: 1, child: content),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The 44×44 icon button (radius 12). [dot] adds the live-coloured badge.
class DsIconButton extends StatelessWidget {
  const DsIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.dot = false,
    this.filled = false,
    this.color,
    this.background,
    this.showTooltip = true,
  });

  final IconData icon;

  /// Off where there is no Overlay above (the side rail sits outside the Navigator).
  final bool showTooltip;

  /// Also the screen-reader label.
  final String tooltip;
  final VoidCallback? onPressed;
  final bool dot;
  final bool filled;
  final Color? color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final button = Semantics(
      button: true,
      label: tooltip,
      excludeSemantics: true,
      child: Material(
        color: background ?? Colors.transparent,
        borderRadius: BorderRadius.circular(DsRadius.iconButton),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                DsIcon(icon, color: color ?? c.ink, filled: filled),
                if (dot)
                  PositionedDirectional(
                    top: 10,
                    end: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: c.live,
                        shape: BoxShape.circle,
                        border: Border.all(color: c.bg, width: 2, strokeAlign: BorderSide.strokeAlignOutside),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    return showTooltip ? Tooltip(message: tooltip, child: button) : button;
  }
}

/// The back button of a top bar (arrow mirrors in RTL).
class DsBackButton extends StatelessWidget {
  const DsBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DsIconButton(
      icon: Symbols.arrow_back_rounded,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
    );
  }
}

/// A text link: 14 / 600 in the accent, at least 44 high for touch.
class DsLink extends StatelessWidget {
  const DsLink({super.key, required this.label, required this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Semantics(
      link: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[DsIcon.small(icon!, color: c.primary), const SizedBox(width: 6)],
              Flexible(
                child: Text(label, style: DsText.link.copyWith(color: c.primary)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

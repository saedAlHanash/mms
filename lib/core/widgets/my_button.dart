import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';

/// Visual variants of [MyButton].
enum MyButtonVariant { primary, tonal, outline, text, danger, dangerSoft }

/// Heights of [MyButton]: large 52 · dialog 48 · medium 44 · small 40.
enum MyButtonSize {
  large(52),
  dialog(48),
  medium(44),
  small(40);

  const MyButtonSize(this.height);

  final double height;
}

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    this.child,
    this.onTap,
    this.text = '',
    this.color,
    this.elevation,
    this.textColor,
    this.width,
    this.enable = true,
    this.loading = false,
    this.padding,
    this.startIcon,
    this.endIcon,
    this.variant = .primary,
    this.size = .large,
  });

  final Widget? child;
  final String text;
  final Color? textColor;

  /// Overrides the background color of the [variant].
  final Color? color;
  final double? elevation;
  final double? width;
  final bool enable;
  final EdgeInsets? padding;
  final Function()? onTap;
  final bool loading;
  final Widget? startIcon;
  final Widget? endIcon;
  final MyButtonVariant variant;
  final MyButtonSize size;

  (Color bg, Color pressed, Color fg) _colors(McColors c) => switch (variant) {
        .primary => (c.btn, Color.alphaBlend(c.ink.withValues(alpha: .12), c.btn), c.onBtn),
        .tonal => (c.pSoft, c.pSoft2, c.p),
        .outline => (c.surf, c.sub, c.ink),
        .text => (Colors.transparent, c.pSoft, c.p),
        .danger => (c.bad, Color.alphaBlend(c.ink.withValues(alpha: .12), c.bad), c.isDark ? c.bg : Colors.white),
        .dangerSoft => (c.badSoft, c.badSoft, c.bad),
      };

  @override
  Widget build(BuildContext context) {
    final isDisabled = !enable;
    final c = context.mc;
    final (bg, pressed, fg) = _colors(c);

    final background = isDisabled ? c.sub : (color ?? bg);
    final foreground = isDisabled ? c.faint : (textColor ?? fg);

    final BorderSide border;
    if (isDisabled) {
      border = BorderSide(color: c.line);
    } else if (variant == .outline && color == null) {
      border = BorderSide(color: c.line2);
    } else {
      border = BorderSide.none;
    }

    final fontSize = size == .small ? 14.0 : 16.0;

    final content = loading
        ? McLogoLoader(size: 24.0.r, color: foreground)
        : child ??
            DrawableText(
              text: text,
              color: foreground,
              fontWeight: .w700,
              size: fontSize.sp,
              textAlign: .center,
              maxLines: 1,
              drawablePadding: 8.0.w,
              drawableStart: startIcon,
              drawableEnd: endIcon,
            );

    return SizedBox(
      width: width ?? .9.sw,
      height: size.height.h,
      child: ElevatedButton(
        style: ButtonStyle(
          elevation: WidgetStatePropertyAll(elevation ?? 0),
          shadowColor: const WidgetStatePropertyAll(Colors.transparent),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          minimumSize: WidgetStatePropertyAll(Size(0, size.height.h)),
          padding: WidgetStatePropertyAll(padding ?? EdgeInsets.symmetric(horizontal: 16.0.w)),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (states) {
              if (!isDisabled && !loading && color == null && states.contains(WidgetState.pressed)) {
                return pressed;
              }
              return background;
            },
          ),
          foregroundColor: WidgetStatePropertyAll(foreground),
          overlayColor: WidgetStatePropertyAll(foreground.withValues(alpha: 0.08)),
          side: WidgetStatePropertyAll(border),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(size == .small ? 10.0.r : size == .large ? 14.0.r : 12.0.r)),
          ),
          alignment: .center,
        ),
        onPressed: (loading || isDisabled) ? null : onTap,
        child: content,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';

/// A round 44 tap target with an icon (and a tooltip for its meaning).
class LiveIconButton extends StatelessWidget {
  const LiveIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.filled = false,
    this.danger = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool filled;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final (bg, fg, border) = filled
        ? (context.mc.p, context.mc.surf, context.mc.p)
        : danger
        ? (context.mc.badSoft, context.mc.bad, context.mc.badSoft)
        : (context.mc.surf, context.mc.ink2, context.mc.sub);

    return Tooltip(
      message: tooltip,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: Material(
          color: bg,
          shape: CircleBorder(side: BorderSide(color: border)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 44.0.r,
              height: 44.0.r,
              child: Center(
                child: ImageMultiType(url: icon, width: 20.0.r, height: 20.0.r, color: fg),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

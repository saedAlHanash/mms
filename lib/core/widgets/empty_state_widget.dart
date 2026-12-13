import 'package:drawable_text/drawable_text.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:mms/core/widgets/dashed_border.dart';

/// Empty state.
/// - [EmptyStateWidget.large]: centered circle + title + description (+ action).
/// - [EmptyStateWidget.inline]: dashed row inside a section.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget.large({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.action,
  })  : _inline = false,
        _card = false;

  const EmptyStateWidget.inline({
    super.key,
    required this.icon,
    required this.title,
    this.description,
  })  : action = null,
        _inline = true,
        _card = false;

  /// Dashed card with a centered 56 circle, title and description.
  const EmptyStateWidget.card({
    super.key,
    required this.icon,
    required this.title,
    this.description,
  })  : action = null,
        _inline = false,
        _card = true;

  /// Anything [ImageMultiType] accepts (IconData, asset path…).
  final dynamic icon;
  final String title;
  final String? description;
  final Widget? action;
  final bool _inline;
  final bool _card;

  @override
  Widget build(BuildContext context) {
    if (_card) return _buildCard(context);
    return _inline ? _buildInline(context) : _buildLarge(context);
  }

  Widget _buildCard(BuildContext context) {
    return DashedBorder(
      color: context.mc.line,
      radius: 12.0.r,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 24.0.h),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            Center(child: _circle(context, 56, 26)),
            10.0.verticalSpace,
            DrawableText(
              text: title,
              size: 16.0.sp,
              fontWeight: .w700,
              color: context.mc.ink,
              textAlign: .center,
            ),
            if ((description ?? '').isNotEmpty) ...[
              4.0.verticalSpace,
              DrawableText(
                text: description!,
                size: 13.0.sp,
                color: context.mc.muted,
                textAlign: .center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _circle(BuildContext context, double size, double iconSize) => Container(
        width: size.r,
        height: size.r,
        alignment: .center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: context.mc.pSoft),
        child: ImageMultiType(
          url: icon,
          width: iconSize.r,
          height: iconSize.r,
          color: context.mc.p,
        ),
      );

  Widget _buildLarge(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.0.w, vertical: 24.0.h),
        child: Column(
          mainAxisSize: .min,
          children: [
            _circle(context, 88, 36),
            16.0.verticalSpace,
            DrawableText(
              text: title,
              size: 18.0.sp,
              fontWeight: .w700,
              color: context.mc.ink,
              textAlign: .center,
            ),
            if ((description ?? '').isNotEmpty) ...[
              6.0.verticalSpace,
              DrawableText(
                text: description!,
                size: 14.0.sp,
                color: context.mc.muted,
                textAlign: .center,
              ),
            ],
            if (action != null) ...[16.0.verticalSpace, action!],
          ],
        ),
      ),
    );
  }

  Widget _buildInline(BuildContext context) {
    return DashedBorder(
      color: context.mc.line,
      radius: 12.0.r,
      child: Padding(
        padding: EdgeInsets.all(14.0.r),
        child: Row(
          children: [
            _circle(context, 44, 22),
            12.0.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  DrawableText(
                    text: title,
                    size: 15.0.sp,
                    fontWeight: .w700,
                    color: context.mc.ink,
                  ),
                  if ((description ?? '').isNotEmpty)
                    DrawableText(
                      text: description!,
                      size: 13.0.sp,
                      color: context.mc.muted,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

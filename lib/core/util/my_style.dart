import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';

import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/app_color_manager.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';

class MyStyle {
//region margin/padding
  static final cardPadding = EdgeInsets.symmetric(horizontal: 18.w, vertical: 15.h);

  static final pagePadding = EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h);

//endregion

  //region redesign tokens

  //region spacing
  static final double space4 = 4.0.r;
  static final double space8 = 8.0.r;
  static final double space12 = 12.0.r;
  static final double space16 = 16.0.r;
  static final double space20 = 20.0.r;
  static final double space24 = 24.0.r;
  static final double space32 = 32.0.r;
  static final double space40 = 40.0.r;
  //endregion

  //region radius
  static final double radiusSm = 8.0.r;
  static final double radiusMd = 12.0.r;
  static final double radiusLg = 16.0.r;
  static final double radiusXl = 24.0.r;
  static const double radiusPill = 999.0;
  //endregion

  //region shadows
  static const elevation1 = [
    BoxShadow(color: Color(0x0D101828), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0A101828), blurRadius: 8, offset: Offset(0, 2)),
  ];

  static const elevation2 = [
    BoxShadow(color: Color(0x1F101828), blurRadius: 40, offset: Offset(0, 16)),
  ];

  /// Upward shadow for bottom-anchored panels.
  static const elevationTop = [
    BoxShadow(color: Color(0x1F101828), blurRadius: 24, offset: Offset(0, -8)),
  ];
  //endregion

  //region text styles (font size / line height / weight)
  static TextStyle _text(double size, double lineHeight, FontWeight weight) => TextStyle(
        fontSize: size.sp,
        height: lineHeight / size,
        fontWeight: weight,
      );

  static final headlineLg = _text(24, 36, FontWeight.w700);
  static final headlineMd = _text(20, 32, FontWeight.w700);
  static final appBarTitle = _text(18, 26, FontWeight.w700);
  static final title = _text(17, 28, FontWeight.w600);
  static final bodyLg = _text(16, 26, FontWeight.w400);
  static final bodyMd = _text(14, 22, FontWeight.w400);
  static final label = _text(14, 20, FontWeight.w600);
  static final caption = _text(12, 18, FontWeight.w500);
  static final button = _text(16, 24, FontWeight.w700);
  //endregion

  //endregion

  static var roundBox = BoxDecoration(
    color: AppColorManager.cardColor,
    borderRadius: BorderRadius.circular(8.0.r),
  );

  static BoxDecoration get directionalDecoration => BoxDecoration(
        borderRadius: BorderRadius.horizontal(
          left: AppProvider.arabic ? Radius.zero : Radius.circular(10.0.r),
          right: !AppProvider.arabic ? Radius.zero : Radius.circular(10.0.r),
        ),
        color: AppColorManager.mainColor,
      );

  /// The app's loader (the logo wave). [color] is the background it sits on:
  /// on a dark one the mark turns white.
  static Widget loadingWidget({Color? color, double? size}) {
    final p = Padding(
      padding: const EdgeInsets.all(8.0).r,
      child: Center(
        child: McLogoLoader(
          size: size == null ? 40.0.r : size * .7,
          color: isColorDark(color) ? Colors.white : null,
        ),
      ),
    );
    return size == null ? p : SizedBox(width: size, height: size, child: p);
  }

  static final authPagesPadding = EdgeInsets.only(left: 24.w, right: 24.w, bottom: 32.h);
}

class BackBtnWidget extends StatelessWidget {
  const BackBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // 44×44 touch area; the chevron mirrors automatically in RTL.
    return Center(
      child: SizedBox(
        width: 44.0.r,
        height: 44.0.r,
        child: IconButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.maybePop(context),
          icon: ImageMultiType(
            url: Icons.arrow_back_ios_new,
            width: 22.0.r,
            height: 22.0.r,
            color: AppColorManager.neutral900,
          ),
        ),
      ),
    );
  }
}

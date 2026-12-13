import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/util/my_style.dart';

/// Inter for Latin, IBM Plex Sans Arabic for Arabic (the design's pair).
const appFontFamily = 'Inter';
const appFontFallback = ['IBMPlexSansArabic'];

OutlineInputBorder _inputBorder(Color color, double width) => OutlineInputBorder(
      borderSide: BorderSide(color: color, width: width),
      borderRadius: BorderRadius.circular(12),
    );

ThemeData _buildTheme(McColors c) {
  final brightness = c.isDark ? Brightness.dark : Brightness.light;
  return ThemeData(
    fontFamily: appFontFamily,
    fontFamilyFallback: appFontFallback,
    brightness: brightness,
    primaryColor: c.p,
    scaffoldBackgroundColor: c.bg,
    canvasColor: c.surf,
    cardColor: c.surf,
    extensions: [c],
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: c.btn,
      onPrimary: c.onBtn,
      secondary: c.a,
      onSecondary: c.isDark ? c.bg : Colors.white,
      tertiary: c.s,
      surface: c.surf,
      onSurface: c.ink,
      surfaceContainerHighest: c.sub,
      outline: c.line2,
      outlineVariant: c.line,
      error: c.bad,
      onError: c.isDark ? c.bg : Colors.white,
    ),
    textTheme: (c.isDark ? Typography.material2021().white : Typography.material2021().black)
        .apply(bodyColor: c.ink, displayColor: c.ink),
    appBarTheme: AppBarTheme(
      backgroundColor: c.bg,
      surfaceTintColor: c.bg,
      foregroundColor: c.ink,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: MyStyle.appBarTitle.copyWith(color: c.ink, fontFamily: appFontFamily),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarIconBrightness: c.isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: brightness,
        statusBarColor: Colors.transparent,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: c.p),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: c.btn,
      foregroundColor: c.onBtn,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surf,
      floatingLabelStyle: TextStyle(color: c.p),
      iconColor: c.pIco,
      hintStyle: MyStyle.bodyLg.copyWith(color: c.faint),
      labelStyle: MyStyle.bodyLg.copyWith(color: c.muted),
      border: _inputBorder(c.line2, 1),
      enabledBorder: _inputBorder(c.line2, 1),
      focusedBorder: _inputBorder(c.p, 2),
      errorBorder: _inputBorder(c.bad, 1),
      focusedErrorBorder: _inputBorder(c.bad, 2),
      disabledBorder: _inputBorder(c.line, 1),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: c.p,
      selectionHandleColor: c.p,
      selectionColor: c.pSoft2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        alignment: Alignment.center,
        minimumSize: WidgetStatePropertyAll(Size(0, 52.h)),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16.w)),
        textStyle: WidgetStatePropertyAll(MyStyle.button),
        foregroundColor: WidgetStatePropertyAll(c.onBtn),
        backgroundColor: WidgetStateProperty.resolveWith<Color?>(
          (states) => states.contains(WidgetState.disabled) ? c.line2 : c.btn,
        ),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        overlayColor: WidgetStatePropertyAll(c.onBtn.withValues(alpha: 0.12)),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: c.line,
      thickness: 1.0,
      space: 1.0,
      indent: 0,
      endIndent: 0,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surf,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: c.surf,
    ),
    dialogTheme: DialogThemeData(backgroundColor: c.surf, surfaceTintColor: Colors.transparent),
    iconButtonTheme: IconButtonThemeData(style: ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.all(2.0.r)))),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>(
        (states) => states.contains(WidgetState.selected) ? c.btn : null,
      ),
      checkColor: WidgetStatePropertyAll(c.onBtn),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>(
        (states) => states.contains(WidgetState.selected) ? c.btn : c.muted,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color?>(
        (states) => states.contains(WidgetState.selected) ? c.onBtn : null,
      ),
      trackColor: WidgetStateProperty.resolveWith<Color?>(
        (states) => states.contains(WidgetState.selected) ? c.btn : null,
      ),
    ),
  );
}

final appTheme = _buildTheme(McColors.light);
final appDarkTheme = _buildTheme(McColors.dark);

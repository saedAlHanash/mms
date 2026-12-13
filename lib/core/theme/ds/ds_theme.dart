import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/theme/ds/ds_colors.dart';
import 'package:mms/core/theme/ds/ds_text.dart';
import 'package:mms/core/theme/mc_colors.dart';

export 'package:mms/core/theme/ds/ds_colors.dart';
export 'package:mms/core/theme/ds/ds_digits.dart';
export 'package:mms/core/theme/ds/ds_text.dart';

/// Radii of `simple.css`.
abstract final class DsRadius {
  static const card = 16.0;
  static const button = 14.0;
  static const input = 14.0;
  static const iconButton = 12.0;
  static const sheet = 24.0;
  static const tag = 8.0;
  static const note = 12.0;
}

/// Builds the light or dark Simple theme. [arabic] picks the font family.
///
/// The old MeetCore tokens ([McColors]) stay in the theme so screens not yet
/// moved to the new design keep working.
ThemeData buildDsTheme(Brightness brightness, {required bool arabic}) {
  final dark = brightness == Brightness.dark;
  final c = dark ? DsColors.dark : DsColors.light;
  final family = DsFonts.family(arabic: arabic);
  final fallback = DsFonts.fallback(arabic: arabic);

  final scheme = ColorScheme(
    brightness: brightness,
    primary: c.primary,
    onPrimary: c.onPrimary,
    primaryContainer: c.primarySoft,
    onPrimaryContainer: c.primary,
    secondary: c.primary,
    onSecondary: c.onPrimary,
    secondaryContainer: c.primarySoft,
    onSecondaryContainer: c.primary,
    tertiary: c.ink2,
    onTertiary: c.surface,
    error: c.live,
    onError: c.onPrimary,
    errorContainer: c.liveSoft,
    onErrorContainer: c.live,
    surface: c.surface,
    onSurface: c.ink,
    onSurfaceVariant: c.muted,
    surfaceDim: c.bg,
    surfaceBright: c.surface,
    surfaceContainerLowest: c.surface,
    surfaceContainerLow: c.surface,
    surfaceContainer: c.bg,
    surfaceContainerHigh: c.seg,
    surfaceContainerHighest: c.seg,
    outline: c.line2,
    outlineVariant: c.line,
    shadow: Colors.black,
    scrim: DsColors.scrim,
    inverseSurface: c.toast,
    onInverseSurface: c.onToast,
    inversePrimary: c.primarySoft,
    surfaceTint: Colors.transparent,
  );

  final base = (dark ? Typography.material2021().white : Typography.material2021().black).apply(
    fontFamily: family,
    fontFamilyFallback: fallback,
    bodyColor: c.ink,
    displayColor: c.ink,
  );
  final textTheme = base.copyWith(
    bodyLarge: base.bodyLarge?.merge(DsText.body),
    bodyMedium: base.bodyMedium?.merge(DsText.body),
    bodySmall: base.bodySmall?.merge(DsText.rowDetail).copyWith(color: c.muted),
    labelLarge: base.labelLarge?.merge(DsText.button),
    labelMedium: base.labelMedium?.merge(DsText.label),
    labelSmall: base.labelSmall?.merge(DsText.small),
    titleLarge: base.titleLarge?.merge(DsText.cardTitle),
    titleMedium: base.titleMedium?.merge(DsText.topTitle),
    titleSmall: base.titleSmall?.merge(DsText.rowTitle),
    headlineSmall: base.headlineSmall?.merge(DsText.screenTitle),
    headlineMedium: base.headlineMedium?.merge(DsText.tabletTitle),
  );

  RoundedRectangleBorder rounded(double r, [BorderSide side = BorderSide.none]) =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(r), side: side);
  OutlineInputBorder inputBorder(Color color, double width) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: width),
    borderRadius: BorderRadius.circular(DsRadius.input),
  );

  final buttonText = WidgetStatePropertyAll(DsText.button.copyWith(fontFamily: family, fontFamilyFallback: fallback));
  const buttonSize = WidgetStatePropertyAll(Size(64, 52));
  const buttonPadding = WidgetStatePropertyAll(EdgeInsetsDirectional.symmetric(horizontal: 18));

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    fontFamily: family,
    fontFamilyFallback: fallback,
    textTheme: textTheme,
    primaryColor: c.primary,
    scaffoldBackgroundColor: c.bg,
    canvasColor: c.surface,
    cardColor: c.surface,
    dividerColor: c.line,
    disabledColor: c.faint,
    hintColor: c.faint,
    splashFactory: InkRipple.splashFactory,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
    extensions: [c, dark ? McColors.dark : McColors.light],
    iconTheme: IconThemeData(color: c.ink, size: 22, fill: 0, weight: 400, grade: 0, opticalSize: 24),
    appBarTheme: AppBarTheme(
      backgroundColor: c.bg,
      surfaceTintColor: Colors.transparent,
      foregroundColor: c.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: DsText.topTitle.copyWith(color: c.ink, fontFamily: family, fontFamilyFallback: fallback),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        statusBarBrightness: brightness,
      ),
    ),
    cardTheme: CardThemeData(
      color: c.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: rounded(DsRadius.card, BorderSide(color: c.line)),
      clipBehavior: Clip.antiAlias,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        minimumSize: buttonSize,
        padding: buttonPadding,
        textStyle: buttonText,
        elevation: const WidgetStatePropertyAll(0),
        shape: WidgetStatePropertyAll(rounded(DsRadius.button)),
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled) ? c.primary.withValues(alpha: .45) : c.primary,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled) ? c.onPrimary.withValues(alpha: .8) : c.onPrimary,
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        minimumSize: buttonSize,
        padding: buttonPadding,
        textStyle: buttonText,
        elevation: const WidgetStatePropertyAll(0),
        shadowColor: const WidgetStatePropertyAll(Colors.transparent),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(rounded(DsRadius.button)),
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled) ? c.primary.withValues(alpha: .45) : c.primary,
        ),
        foregroundColor: WidgetStatePropertyAll(c.onPrimary),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: buttonSize,
        padding: buttonPadding,
        textStyle: buttonText,
        shape: WidgetStatePropertyAll(rounded(DsRadius.button)),
        side: WidgetStatePropertyAll(BorderSide(color: c.line2)),
        backgroundColor: WidgetStatePropertyAll(c.surface),
        foregroundColor: WidgetStatePropertyAll(c.ink),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(44, 44)),
        textStyle: WidgetStatePropertyAll(DsText.link.copyWith(fontFamily: family, fontFamilyFallback: fallback)),
        shape: WidgetStatePropertyAll(rounded(DsRadius.iconButton)),
        foregroundColor: WidgetStatePropertyAll(c.primary),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(44, 44)),
        fixedSize: const WidgetStatePropertyAll(Size(44, 44)),
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        shape: WidgetStatePropertyAll(rounded(DsRadius.iconButton)),
        foregroundColor: WidgetStatePropertyAll(c.ink),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      isDense: true,
      contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 15),
      hintStyle: DsText.body.copyWith(color: c.faint),
      labelStyle: DsText.label.copyWith(color: c.muted),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      prefixIconColor: c.muted,
      suffixIconColor: c.muted,
      errorStyle: DsText.rowDetail.copyWith(color: c.live),
      errorMaxLines: 3,
      border: inputBorder(c.line2, 1),
      enabledBorder: inputBorder(c.line2, 1),
      focusedBorder: inputBorder(c.primary, 1.5),
      errorBorder: inputBorder(c.live, 1),
      focusedErrorBorder: inputBorder(c.live, 1.5),
      disabledBorder: inputBorder(c.line, 1),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: c.primary,
      selectionHandleColor: c.primary,
      selectionColor: c.primary.withValues(alpha: .25),
    ),
    dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
    listTileTheme: ListTileThemeData(
      iconColor: c.muted,
      textColor: c.ink,
      minTileHeight: 64,
      contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
      horizontalTitleGap: 14,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surface,
      modalBackgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      modalElevation: 0,
      modalBarrierColor: DsColors.scrim,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(DsRadius.sheet)),
      ),
      clipBehavior: Clip.antiAlias,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: rounded(20),
      barrierColor: DsColors.scrim,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: c.toast,
      contentTextStyle: DsText.sub.copyWith(color: c.onToast, fontWeight: FontWeight.w500, fontFamily: family),
      actionTextColor: c.primary,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      shape: rounded(DsRadius.button),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(c.switchKnob),
      trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.primary : c.line2),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      thumbIcon: const WidgetStatePropertyAll(null),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.primary : c.line2),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.primary : null),
      checkColor: WidgetStatePropertyAll(c.onPrimary),
      side: BorderSide(color: c.line2, width: 2),
      shape: rounded(6),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: c.primary,
      linearTrackColor: c.line,
      circularTrackColor: c.line,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: c.ink,
      unselectedLabelColor: c.muted,
      indicatorColor: c.primary,
      dividerColor: c.line,
      labelStyle: DsText.section.copyWith(fontFamily: family),
      unselectedLabelStyle: DsText.section.copyWith(fontFamily: family),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: c.surface,
      selectedColor: c.primary,
      side: BorderSide(color: c.line2),
      labelStyle: DsText.label.copyWith(color: c.ink2, fontFamily: family),
      shape: const StadiumBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 64,
      indicatorColor: c.primarySoft,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => DsText.small.copyWith(
          fontFamily: family,
          color: s.contains(WidgetState.selected) ? c.primary : c.muted,
          fontWeight: s.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (s) => IconThemeData(
          color: s.contains(WidgetState.selected) ? c.primary : c.muted,
          size: 22,
          fill: s.contains(WidgetState.selected) ? 1 : 0,
        ),
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: c.surface,
      elevation: 0,
      minWidth: 92,
      indicatorColor: c.primarySoft,
      selectedIconTheme: IconThemeData(color: c.primary, size: 22, fill: 1),
      unselectedIconTheme: IconThemeData(color: c.muted, size: 22, fill: 0),
      selectedLabelTextStyle: DsText.small.copyWith(color: c.primary, fontWeight: FontWeight.w600, fontFamily: family),
      unselectedLabelTextStyle: DsText.small.copyWith(color: c.muted, fontFamily: family),
      labelType: NavigationRailLabelType.all,
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: c.toast, borderRadius: BorderRadius.circular(8)),
      textStyle: DsText.small.copyWith(color: c.onToast, fontFamily: family),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: c.primary,
      foregroundColor: c.onPrimary,
      elevation: 0,
      shape: rounded(DsRadius.button),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      headerBackgroundColor: c.surface,
      headerForegroundColor: c.ink,
    ),
    timePickerTheme: TimePickerThemeData(backgroundColor: c.surface),
    popupMenuTheme: PopupMenuThemeData(
      color: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: rounded(14, BorderSide(color: c.line)),
      textStyle: DsText.body.copyWith(color: c.ink, fontFamily: family),
    ),
  );
}

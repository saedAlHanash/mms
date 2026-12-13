import 'package:flutter/material.dart';

class AppColorManager {
  //region design tokens — MeetCore teal (light theme)
  // These stay static so existing screens keep compiling; they match
  // `McColors.light`. Redesigned screens read `context.mc` instead, which also
  // follows dark mode.
  static const primary50 = Color(0xFFE4F4F2); // p-soft
  static const primary100 = Color(0xFFC9EDE9); // p-soft2
  static const primary200 = Color(0xFF9EDDD6);
  static const primary300 = Color(0xFF5EC7BD);
  static const primary400 = Color(0xFF18A79C); // p-bright
  static const primary500 = Color(0xFF116D64); // p, btn
  static const primary600 = Color(0xFF0E564F); // hero
  static const primary700 = Color(0xFF0B4540);
  static const primary800 = Color(0xFF083631);
  static const primary900 = Color(0xFF052421);

  static const neutral0 = Color(0xFFFFFFFF); // surf
  static const neutral25 = Color(0xFFF8F9FA);
  static const neutral50 = Color(0xFFF4F6F7); // bg
  static const neutral100 = Color(0xFFEEF1F3); // sub
  static const neutral200 = Color(0xFFE3E6E9); // line
  static const neutral300 = Color(0xFFD3D7DC); // line2
  static const neutral500 = Color(0xFF5F6368); // muted
  static const neutral700 = Color(0xFF3A3E44); // ink2
  static const neutral900 = Color(0xFF1C1F23); // ink

  static const success = Color(0xFF15803D);
  static const successSoft = Color(0xFFE4F4E9);
  static const successText = Color(0xFF166534);
  static const warning = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFCF0E1);
  static const warningText = Color(0xFF92400E);
  static const danger = Color(0xFFB91C1C);
  static const dangerSoft = Color(0xFFFBE7E7);
  static const dangerText = Color(0xFFB91C1C);
  static const info = Color(0xFF4F46E5); // indigo partner
  static const infoSoft = Color(0xFFECEBFD);
  static const rose = Color(0xFFBE185D); // rose partner
  static const roseSoft = Color(0xFFFBE8F0);
  //endregion

  //region legacy names (aliases to the new tokens)
  static const mainColor = primary500;
  static const mainColorDark = primary600;
  static const mainColorLight = primary700;
  static const textColor = neutral700;
  static const black = neutral900;
  static const ampere = Color(0xFFFFC107);
  static const grey = neutral500;
  static const lightGray = neutral25;
  static const offWhit = neutral200;
  static const whit = Color(0xFFFFFFFF);
  static const red = danger;
  static const cardColor = neutral100;

  static const f9 = neutral50;
  static const f8f9 = neutral25;
  //endregion

  static Color getColor(int i) {
    switch (i) {
      case 0:
      case 1:
        return Colors.grey.withValues(alpha: 0.1);
      case 2:
        return Colors.grey.withValues(alpha: 0.2);
      case 3:
        return Colors.grey.withValues(alpha: 0.3);
      case 4:
        return Colors.grey.withValues(alpha: 0.4);
      case 5:
        return Colors.grey.withValues(alpha: 0.5);
    }
    return f8f9;
  }

  static Color getPollColor(int i) {
    const palette = [
      Color(0xFF0B4540),
      Color(0xFF116D64),
      Color(0xFF12897F),
      Color(0xFF18A79C),
      Color(0xFF5EC7BD),
      Color(0xFF9EDDD6),
    ];
    if (i < 0 || i >= palette.length) return f8f9;
    return palette[i];
  }

  /// Same palette as [getPollColor], but picks well-separated shades
  /// according to how many options exist (2 → 0,4 · 3 → 0,3,5 · 4 → 0,2,3,5).
  static Color getPollColorSpread(int i, int count) {
    const spreads = <int, List<int>>{
      2: [0, 4],
      3: [0, 3, 5],
      4: [0, 2, 3, 5],
    };
    final indexes = spreads[count];
    if (indexes == null || i < 0 || i >= indexes.length) return getPollColor(i);
    return getPollColor(indexes[i]);
  }
}

Color getColorFromHex(String hexColor) {
  String formattedHexColor = hexColor.replaceAll("#", ""); // Remove the '#' character if present
  if (formattedHexColor.length == 6) {
    formattedHexColor = "FF$formattedHexColor"; // Add the alpha value if it's missing
  }
  int colorValue = int.parse(formattedHexColor, radix: 16); // Parse the hex color string
  return Color(colorValue);
}

bool isColorDark(Color? color) {
  if (color == null) return false;
  final luminance = (0.2126 * color.red + 0.7152 * color.green + 0.0722 * color.blue) / 255;
  return luminance < 0.5;
}

Color getCheckColor(Color color) {
  if (isColorDark(color)) {
    return Colors.white;
  } else {
    return AppColorManager.grey;
  }
}

/*
    <color name="purple_200">#8BB93E</color>
    <color name="purple_500">#4CA243</color>
    <color name="purple_700">#008543</color>
    <color name="teal_200">#FFC107</color>
    <color name="teal_700">#A17A05</color>
    <color name="black">#000000</color>
    <color name="white">#FFFFFFFF</color>
    <color name="TRANSPARENT">#00000000</color>
    <color name="back_fill_F6">#F6F6F6</color>
    <color name="back_fill_F1">#F1F1F1</color>
    <color name="back_fill_F5">#F5F5F5</color>
    <color name="ampere">#FFC107</color>
    <color name="dark_ampere">#A17A05</color>
    <color name="light_ampere">#45FFD24C</color>
    <color name="ampere_bg">#EDB100</color>
    <color name="red">#F10303</color>
    <color name="light_gray">#F5F5F5</color>
    <color name="light_gray_alpha">#CCF1F1F1</color>
    <color name="light_bg">#E8E3E3</color>
    <color name="transparency_gray">#CCF1F1F1</color>
    <color name="orange">#EDB100</color>
    <color name="blur">#F1F1F1</color>
    <color name="gray">#FF8F8F8F</color>
    <color name="off_white">#F1F1F1</color>
    <color name="dark_green">#008543</color>
    <color name="green">#4CA243</color>
    <color name="light_green">#8BB93E</color>
    <color name="light_green_2">#D9FF9A</color>

 */

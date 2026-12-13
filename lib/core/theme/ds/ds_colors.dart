import 'package:flutter/material.dart';

/// MeetCore · Simple design tokens, light and dark, the same names and values
/// as the design's `simple.css`. Read them with `context.ds`.
///
/// The ColorScheme carries the main ones; this extension carries all of them
/// (so a widget never has to guess which ColorScheme slot holds "faint").
@immutable
class DsColors extends ThemeExtension<DsColors> {
  const DsColors({
    required this.bg,
    required this.surface,
    required this.line,
    required this.line2,
    required this.ink,
    required this.ink2,
    required this.muted,
    required this.faint,
    required this.seg,
    required this.segOn,
    required this.primary,
    required this.primarySoft,
    required this.onPrimary,
    required this.live,
    required this.liveSoft,
    required this.toast,
    required this.onToast,
    required this.switchKnob,
    required this.logoTeal,
    required this.logoDeep,
    required this.logoSilver,
    required this.isDark,
  });

  /// Page background and card surface.
  final Color bg, surface;

  /// Card and divider line, and the stronger line around inputs.
  final Color line, line2;

  /// Text: main, secondary, muted (labels), faint (hints and chevrons).
  final Color ink, ink2, muted, faint;

  /// Segmented-control track and its selected segment.
  final Color seg, segOn;

  /// The one accent (brand teal), its soft fill and the text on it.
  final Color primary, primarySoft, onPrimary;

  /// Live and danger, and its soft fill.
  final Color live, liveSoft;

  /// The toast is inverted (dark on light, light on dark).
  final Color toast, onToast;

  /// The knob of a switch.
  final Color switchKnob;

  /// The three logo colours.
  final Color logoTeal, logoDeep, logoSilver;

  final bool isDark;

  static const light = DsColors(
    bg: Color(0xFFF6F7F7),
    surface: Color(0xFFFFFFFF),
    line: Color(0xFFE6E8EA),
    line2: Color(0xFFD5D9DD),
    ink: Color(0xFF16191D),
    ink2: Color(0xFF3A3E44),
    muted: Color(0xFF5F6670),
    faint: Color(0xFF8A9099),
    seg: Color(0xFFECEEEF),
    segOn: Color(0xFFFFFFFF),
    primary: Color(0xFF116D64),
    primarySoft: Color(0xFFE8F4F2),
    onPrimary: Color(0xFFFFFFFF),
    live: Color(0xFFB93C0B),
    liveSoft: Color(0xFFFDEEE6),
    toast: Color(0xFF16191D),
    onToast: Color(0xFFFFFFFF),
    switchKnob: Color(0xFFFFFFFF),
    logoTeal: Color(0xFF18A79C),
    logoDeep: Color(0xFF116D64),
    logoSilver: Color(0xFFBBBDBF),
    isDark: false,
  );

  static const dark = DsColors(
    bg: Color(0xFF14181E),
    surface: Color(0xFF1C222A),
    line: Color(0xFF2C343E),
    line2: Color(0xFF3A4452),
    ink: Color(0xFFE6EBF1),
    ink2: Color(0xFFC5CDD7),
    muted: Color(0xFF9AA5B3),
    faint: Color(0xFF7A8594),
    seg: Color(0xFF232A34),
    segOn: Color(0xFF2C343E),
    primary: Color(0xFF5ED6CB),
    primarySoft: Color(0xFF1F3A3A),
    onPrimary: Color(0xFF06141B),
    live: Color(0xFFF59E6B),
    liveSoft: Color(0xFF3A2A22),
    toast: Color(0xFFE6EBF1),
    onToast: Color(0xFF14181E),
    switchKnob: Color(0xFFE6EBF1),
    logoTeal: Color(0xFF2FB4A8),
    logoDeep: Color(0xFF5EC7BD),
    logoSilver: Color(0xFF7C848E),
    isDark: true,
  );

  /// The dark scrim behind sheets (both themes).
  static const scrim = Color(0x730A0E14);

  /// Call screen colours: the video stage is dark in both themes.
  static const callStage = Color(0xFF0E1116);
  static const callTile = Color(0xFF1F262F);
  static const callTileAvatar = Color(0xFF2C4A4B);
  static const callAccent = Color(0xFF5ED6CB);
  static const callButton = Color(0xFF2C343E);
  static const callInk = Color(0xFFE6EBF1);
  static const callEnd = Color(0xFFE5484D);

  @override
  DsColors copyWith() => this;

  @override
  DsColors lerp(covariant DsColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return DsColors(
      bg: c(bg, other.bg),
      surface: c(surface, other.surface),
      line: c(line, other.line),
      line2: c(line2, other.line2),
      ink: c(ink, other.ink),
      ink2: c(ink2, other.ink2),
      muted: c(muted, other.muted),
      faint: c(faint, other.faint),
      seg: c(seg, other.seg),
      segOn: c(segOn, other.segOn),
      primary: c(primary, other.primary),
      primarySoft: c(primarySoft, other.primarySoft),
      onPrimary: c(onPrimary, other.onPrimary),
      live: c(live, other.live),
      liveSoft: c(liveSoft, other.liveSoft),
      toast: c(toast, other.toast),
      onToast: c(onToast, other.onToast),
      switchKnob: c(switchKnob, other.switchKnob),
      logoTeal: c(logoTeal, other.logoTeal),
      logoDeep: c(logoDeep, other.logoDeep),
      logoSilver: c(logoSilver, other.logoSilver),
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

extension DsColorsContext on BuildContext {
  /// The Simple tokens of the current theme.
  DsColors get ds => Theme.of(this).extension<DsColors>() ?? DsColors.light;
}

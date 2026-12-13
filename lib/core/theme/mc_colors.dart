import 'package:flutter/material.dart';

/// MeetCore design tokens (light and dark), the same names as the design's
/// `meetcore.css`. Read them with `context.mc`.
///
/// New and redesigned screens use these instead of the static
/// `AppColorManager` values, so they follow the light/dark theme.
@immutable
class McColors extends ThemeExtension<McColors> {
  const McColors({
    required this.bg,
    required this.surf,
    required this.sub,
    required this.line,
    required this.line2,
    required this.ink,
    required this.ink2,
    required this.muted,
    required this.faint,
    required this.silver,
    required this.p,
    required this.pIco,
    required this.pBright,
    required this.pSoft,
    required this.pSoft2,
    required this.btn,
    required this.onBtn,
    required this.a,
    required this.aSoft,
    required this.s,
    required this.sSoft,
    required this.onS,
    required this.ok,
    required this.okSoft,
    required this.warn,
    required this.warnSoft,
    required this.bad,
    required this.badSoft,
    required this.hero,
    required this.heroInk,
    required this.heroMuted,
    required this.heroChip,
    required this.heroLine,
    required this.heroBtn,
    required this.heroBtnInk,
    required this.heroGrad,
    required this.heroGlow,
    required this.logoT,
    required this.logoD,
    required this.logoS,
    required this.shadow,
    required this.shadowLg,
    required this.track,
    required this.trackLine,
    required this.trackInd,
    required this.cta,
    required this.ctaShadow,
    required this.ctaGo,
    required this.navBar,
    required this.navIcons,
    required this.navShadow,
    required this.navEdge,
    required this.isDark,
  });

  /// Page background, cards, sunken areas and the two line weights.
  final Color bg, surf, sub, line, line2;

  /// Text: main, secondary, muted, faint, and the silver from the wordmark.
  final Color ink, ink2, muted, faint, silver;

  /// Brand teal: main, icons, bright, soft fills, the button and its text.
  final Color p, pIco, pBright, pSoft, pSoft2, btn, onBtn;

  /// Partner colours: indigo (a) and rose (s).
  final Color a, aSoft, s, sSoft, onS;

  /// Status only: done/live, warning, overdue/rejected.
  final Color ok, okSoft, warn, warnSoft, bad, badSoft;

  /// The header band in the logo colours and what sits on it.
  final Color hero, heroInk, heroMuted, heroChip, heroLine, heroBtn, heroBtnInk;

  /// The band's linear gradient (top-left → bottom-right) and its glow.
  final List<Color> heroGrad;
  final Color heroGlow;

  /// Logo triangles: teal, deep teal and silver, for this background.
  final Color logoT, logoD, logoS;

  final List<BoxShadow> shadow, shadowLg;

  /// The tab track, its border and the raised card of the open tab.
  final Color track, trackLine, trackInd;

  /// The main call to action: its gradient, shadow and the arrow box.
  final List<Color> cta;
  final Color ctaShadow, ctaGo;

  /// The bottom bar surface and the colours of its icon tiles (home,
  /// calendar, settings).
  final Color navBar, navEdge;
  final List<Color> navIcons;
  final List<BoxShadow> navShadow;
  final bool isDark;

  static const light = McColors(
    bg: Color(0xFFF4F6F7),
    surf: Color(0xFFFFFFFF),
    sub: Color(0xFFEEF1F3),
    line: Color(0xFFE3E6E9),
    line2: Color(0xFFD3D7DC),
    ink: Color(0xFF1C1F23),
    ink2: Color(0xFF3A3E44),
    muted: Color(0xFF5F6368),
    faint: Color(0xFF8A8D91),
    silver: Color(0xFFBBBDBF),
    p: Color(0xFF116D64),
    pIco: Color(0xFF12897F),
    pBright: Color(0xFF18A79C),
    pSoft: Color(0xFFE4F4F2),
    pSoft2: Color(0xFFC9EDE9),
    btn: Color(0xFF116D64),
    onBtn: Color(0xFFFFFFFF),
    a: Color(0xFF4F46E5),
    aSoft: Color(0xFFECEBFD),
    s: Color(0xFFBE185D),
    sSoft: Color(0xFFFBE8F0),
    onS: Color(0xFFFFFFFF),
    ok: Color(0xFF15803D),
    okSoft: Color(0xFFE4F4E9),
    warn: Color(0xFFB45309),
    warnSoft: Color(0xFFFCF0E1),
    bad: Color(0xFFB91C1C),
    badSoft: Color(0xFFFBE7E7),
    hero: Color(0xFF0E564F),
    heroInk: Color(0xFFFFFFFF),
    heroMuted: Color(0xCCFFFFFF),
    heroChip: Color(0x24FFFFFF),
    heroLine: Color(0x42FFFFFF),
    heroBtn: Color(0xFFFFFFFF),
    heroBtnInk: Color(0xFF0E564F),
    heroGrad: [Color(0xFF0B403B), Color(0xFF116D64), Color(0xFF18A79C)],
    heroGlow: Color(0x595EE0D3),
    logoT: Color(0xFF18A79C),
    logoD: Color(0xFF116D64),
    logoS: Color(0xFFBBBDBF),
    shadow: [
      BoxShadow(color: Color(0x0D101828), offset: Offset(0, 1), blurRadius: 2),
      BoxShadow(color: Color(0x0A101828), offset: Offset(0, 2), blurRadius: 8),
    ],
    shadowLg: [BoxShadow(color: Color(0x1F101828), offset: Offset(0, 16), blurRadius: 40)],
    track: Color(0xFFEEF1F3),
    trackLine: Color(0xFFE3E6E9),
    trackInd: Color(0xFFFFFFFF),
    cta: [Color(0xFF0E564F), Color(0xFF116D64), Color(0xFF18A79C)],
    ctaShadow: Color(0x4D116D64),
    ctaGo: Color(0x2EFFFFFF),
    navBar: Color(0xFFFFFFFF),
    navIcons: [Color(0xFF0891B2), Color(0xFFD97706), Color(0xFF64748B)],
    navShadow: [
      BoxShadow(color: Color(0x21101828), offset: Offset(0, 14), blurRadius: 20),
      BoxShadow(color: Color(0x0F101828), offset: Offset(0, 2), blurRadius: 3),
    ],
    navEdge: Color(0x26101828),
    isDark: false,
  );

  static const dark = McColors(
    bg: Color(0xFF14181E),
    surf: Color(0xFF1C222A),
    sub: Color(0xFF232A34),
    line: Color(0xFF303944),
    line2: Color(0xFF3A4452),
    ink: Color(0xFFE6EBF1),
    ink2: Color(0xFFC5CDD7),
    muted: Color(0xFF9AA5B3),
    faint: Color(0xFF7A8594),
    silver: Color(0xFF586372),
    p: Color(0xFF5ED6CB),
    pIco: Color(0xFF5ED6CB),
    pBright: Color(0xFF3FC6B9),
    pSoft: Color(0xFF243C3E),
    pSoft2: Color(0xFF2C4A4B),
    btn: Color(0xFF5ED6CB),
    onBtn: Color(0xFF06141B),
    a: Color(0xFF9F94EE),
    aSoft: Color(0xFF313449),
    s: Color(0xFFE27FA7),
    sSoft: Color(0xFF3C313E),
    onS: Color(0xFF1B0A12),
    ok: Color(0xFF5DD3A1),
    okSoft: Color(0xFF273D3B),
    warn: Color(0xFFF0B455),
    warnSoft: Color(0xFF3D3830),
    bad: Color(0xFFF7858F),
    badSoft: Color(0xFF3E3138),
    hero: Color(0xFF202731),
    heroInk: Color(0xFFE6EBF1),
    heroMuted: Color(0xBFE6EBF1),
    heroChip: Color(0x245ED6CB),
    heroLine: Color(0x4D5ED6CB),
    heroBtn: Color(0xFF5ED6CB),
    heroBtnInk: Color(0xFF06141B),
    heroGrad: [Color(0xFF12161B), Color(0xFF18292D), Color(0xFF1D3B3C)],
    heroGlow: Color(0x385ED6CB),
    logoT: Color(0xFF2FB4A8),
    logoD: Color(0xFF5EC7BD),
    logoS: Color(0xFF7C848E),
    shadow: [BoxShadow(color: Color(0x80000000), offset: Offset(0, 1), blurRadius: 2)],
    shadowLg: [BoxShadow(color: Color(0x80000000), offset: Offset(0, 10), blurRadius: 28)],
    track: Color(0xFF181D24),
    trackLine: Color(0xFF2A323D),
    trackInd: Color(0xFF2A323D),
    cta: [Color(0xFF3FC6B9), Color(0xFF4ECEC2), Color(0xFF5ED6CB)],
    ctaShadow: Color(0x73000000),
    ctaGo: Color(0x24052522),
    navBar: Color(0xFF202731),
    navIcons: [Color(0xFF67E8F9), Color(0xFFFBBF24), Color(0xFFCBD5E1)],
    navShadow: [BoxShadow(color: Color(0x80000000), offset: Offset(0, 14), blurRadius: 22)],
    navEdge: Color(0x29FFFFFF),
    isDark: true,
  );

  /// Logo colours on the header band (both themes).
  static const heroLogoT = Color(0xFF5EE0D3);
  static const heroLogoD = Color(0xFFA6F0E8);
  static const heroLogoS = Color(0xFFFFFFFF);

  /// The two extra colours of the celebration burst.
  static const burstGold = Color(0xFFFBBF24);
  static const burstLilac = Color(0xFFC4B5FD);

  /// The soft fill and the strong colour of a tile tone.
  (Color soft, Color strong) tone(McTone t) => switch (t) {
        McTone.p => (pSoft, pIco),
        McTone.a => (aSoft, a),
        McTone.s => (sSoft, s),
        McTone.ok => (okSoft, ok),
        McTone.warn => (warnSoft, warn),
        McTone.bad => (badSoft, bad),
        McTone.muted => (sub, muted),
      };

  @override
  McColors copyWith() => this;

  @override
  McColors lerp(covariant McColors? other, double t) => t < 0.5 || other == null ? this : other;
}

/// Colour tones used by tiles, chips and pills.
enum McTone { p, a, s, ok, warn, bad, muted }

extension McColorsContext on BuildContext {
  /// The MeetCore tokens of the current theme.
  McColors get mc => Theme.of(this).extension<McColors>() ?? McColors.light;
}

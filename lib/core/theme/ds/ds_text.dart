import 'package:flutter/material.dart';

/// Inter for English, IBM Plex Sans Arabic for Arabic; each falls back to the other.
abstract final class DsFonts {
  static const inter = 'Inter';
  static const plexArabic = 'IBMPlexSansArabic';

  static String family({required bool arabic}) => arabic ? plexArabic : inter;

  static List<String> fallback({required bool arabic}) => [arabic ? inter : plexArabic];
}

/// The type scale of `simple.css`. Styles carry size, weight and line height
/// only: the family comes from the theme and the colour from the widget.
abstract final class DsText {
  /// Body copy: 15 / 1.45.
  static const body = TextStyle(fontSize: 15, height: 1.45, fontWeight: FontWeight.w400);

  /// Field labels and small captions: 13 / 600.
  static const label = TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w600);

  /// Section headers above cards: 14 / 600 (muted).
  static const section = TextStyle(fontSize: 14, height: 1.4, fontWeight: FontWeight.w600);

  /// List row title: 15 / 600 / 1.35.
  static const rowTitle = TextStyle(fontSize: 15, height: 1.35, fontWeight: FontWeight.w600);

  /// List row detail line: 13 / 1.4.
  static const rowDetail = TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w400);

  /// Small print: 12.
  static const small = TextStyle(fontSize: 12, height: 1.4, fontWeight: FontWeight.w500);

  /// Secondary copy: 14.
  static const sub = TextStyle(fontSize: 14, height: 1.45, fontWeight: FontWeight.w400);

  /// Buttons: 15 / 600.
  static const button = TextStyle(fontSize: 15, height: 1.2, fontWeight: FontWeight.w600);

  /// Links: 14 / 600.
  static const link = TextStyle(fontSize: 14, height: 1.3, fontWeight: FontWeight.w600);

  /// Top bar title: 16 / 600.
  static const topTitle = TextStyle(fontSize: 16, height: 1.3, fontWeight: FontWeight.w600);

  /// Card titles: 19 / 700 / 1.3 (also sheet titles).
  static const cardTitle = TextStyle(fontSize: 19, height: 1.3, fontWeight: FontWeight.w700);

  /// Empty-state title: 18 / 700.
  static const emptyTitle = TextStyle(fontSize: 18, height: 1.3, fontWeight: FontWeight.w700);

  /// Screen title: 24 / 700 / 1.25.
  static const screenTitle = TextStyle(fontSize: 24, height: 1.25, fontWeight: FontWeight.w700);

  /// Tablet detail title: 26 / 700 / 1.25.
  static const tabletTitle = TextStyle(fontSize: 26, height: 1.25, fontWeight: FontWeight.w700);

  /// Stat number: 26 / 700.
  static const stat = TextStyle(fontSize: 26, height: 1.15, fontWeight: FontWeight.w700);

  /// Big number: 40 / 700.
  static const big = TextStyle(fontSize: 40, height: 1.1, fontWeight: FontWeight.w700);

  /// Tabular digits for times, counts and dates.
  static const tabular = [FontFeature.tabularFigures()];
}

/// Hijri dates by the arithmetic (tabular) Islamic calendar. It can differ
/// from the official Umm al-Qura calendar by a day, so it is only used for
/// labels such as the Hijri months under a calendar month, never for an
/// exact meeting date (meetings carry their own `hijriDate`).
class Hijri {
  const Hijri(this.year, this.month, this.day);

  final int year;
  final int month;
  final int day;

  static const _epoch = 1948439.5;

  static double _toJd(int y, int m, int d) =>
      d + (29.5 * (m - 1)).ceil() + (y - 1) * 354 + ((3 + 11 * y) / 30).floor() + _epoch - 1;

  factory Hijri.fromDate(DateTime date) {
    final days = DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
    final jd = days + 2440587.5;
    final year = ((30 * (jd - _epoch) + 10646) / 10631).floor();
    final month = (((jd - (29 + _toJd(year, 1, 1))) / 29.5).ceil() + 1).clamp(1, 12);
    final day = (jd - _toJd(year, month, 1) + 1).round();
    return Hijri(year, month, day);
  }

  static const _en = [
    'Muharram', 'Safar', 'Rabi I', 'Rabi II', 'Jumada I', 'Jumada II',
    'Rajab', 'Shaban', 'Ramadan', 'Shawwal', 'Dhu al-Qadah', 'Dhu al-Hijjah',
  ];

  static const _ar = [
    'محرم', 'صفر', 'ربيع الأول', 'ربيع الآخر', 'جمادى الأولى', 'جمادى الآخرة',
    'رجب', 'شعبان', 'رمضان', 'شوال', 'ذو القعدة', 'ذو الحجة',
  ];

  String monthName(String lang) => (lang == 'ar' ? _ar : _en)[month - 1];

  /// The Hijri months a Gregorian month spans, e.g. "Jumada I – Jumada II
  /// 1448", with both years when it crosses into a new Hijri year.
  static String monthSpan(DateTime month, String lang) {
    final a = Hijri.fromDate(DateTime(month.year, month.month));
    final b = Hijri.fromDate(DateTime(month.year, month.month + 1, 0));
    if (a.month == b.month && a.year == b.year) return '${a.monthName(lang)} ${a.year}';
    if (a.year == b.year) return '${a.monthName(lang)} – ${b.monthName(lang)} ${b.year}';
    return '${a.monthName(lang)} ${a.year} – ${b.monthName(lang)} ${b.year}';
  }
}

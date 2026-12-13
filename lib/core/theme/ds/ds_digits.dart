/// The design writes numbers with Latin digits in both languages
/// ("19 جمادى الآخرة 1448"), but `intl` formats Arabic dates with
/// Arabic-Indic ones. Run formatted text through [latin] before showing it.
abstract final class DsDigits {
  static const _arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  static const _persian = '۰۱۲۳۴۵۶۷۸۹';

  static String latin(String text) {
    final out = StringBuffer();
    for (final rune in text.runes) {
      final ch = String.fromCharCode(rune);
      var i = _arabicIndic.indexOf(ch);
      if (i < 0) i = _persian.indexOf(ch);
      out.write(i < 0 ? ch : '$i');
    }
    return out.toString();
  }
}

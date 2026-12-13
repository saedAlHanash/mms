import 'package:flutter/material.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/generated/l10n.dart';

/// The name of a theme mode, as Settings shows it.
String themeModeLabel(S s, ThemeMode mode) => switch (mode) {
  ThemeMode.light => s.themeLight,
  ThemeMode.dark => s.themeDark,
  ThemeMode.system => s.themeSystem,
};

/// The name of the app language, in that language.
String languageLabel(String code) => code == 'ar' ? 'العربية' : 'English';

/// Settings › Appearance: light, dark or follow the device.
Future<void> showAppearanceSheet(BuildContext context) async {
  final s = S.of(context);
  final mode = await showDsSheet<ThemeMode>(
    context: context,
    title: s.appearance,
    builder: (context) {
      final current = AppSharedPreference.getThemeMode;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final m in const [ThemeMode.system, ThemeMode.light, ThemeMode.dark]) ...[
            DsOption(
              label: themeModeLabel(s, m),
              selected: m == current,
              onTap: () => Navigator.pop(context, m),
            ),
            const SizedBox(height: 10),
          ],
          DsNote(text: s.themeSystemNote),
        ],
      );
    },
  );
  if (mode != null && context.mounted) await MyApp.setThemeMode(context, mode);
}

/// Settings › Language: English or Arabic, applied with Done.
Future<void> showLanguageSheet(BuildContext context) async {
  final s = S.of(context);
  final current = AppSharedPreference.getLocal == 'ar' ? 'ar' : 'en';
  final code = await showDsSheet<String>(
    context: context,
    title: s.language,
    builder: (_) => _LanguagePicker(current: current),
  );
  if (code != null && code != current && context.mounted) await MyApp.setLocale(context, code);
}

class _LanguagePicker extends StatefulWidget {
  const _LanguagePicker({required this.current});

  final String current;

  @override
  State<_LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends State<_LanguagePicker> {
  late String _code = widget.current;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final code in const ['en', 'ar']) ...[
          DsOption(label: languageLabel(code), selected: _code == code, onTap: () => setState(() => _code = code)),
          const SizedBox(height: 10),
        ],
        DsNote(text: s.langDatesNote, icon: Symbols.calendar_month_rounded),
        const SizedBox(height: 16),
        DsButton(label: s.done, onPressed: () => Navigator.pop(context, _code)),
      ],
    );
  }
}

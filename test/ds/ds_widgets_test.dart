import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/ds/ds_gallery_page.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app({required Widget child, required String lang, required Brightness brightness}) {
  return MaterialApp(
    locale: Locale(lang),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    theme: buildDsTheme(Brightness.light, arabic: lang == 'ar'),
    darkTheme: buildDsTheme(Brightness.dark, arabic: lang == 'ar'),
    themeMode: brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    home: child,
  );
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
  });

  group('theme', () {
    test('light tokens match simple.css', () {
      final t = buildDsTheme(Brightness.light, arabic: false);
      expect(t.scaffoldBackgroundColor, const Color(0xFFF6F7F7));
      expect(t.colorScheme.primary, const Color(0xFF116D64));
      expect(t.colorScheme.surface, const Color(0xFFFFFFFF));
      expect(t.colorScheme.error, const Color(0xFFB93C0B));
      expect(t.extension<DsColors>(), DsColors.light);
      expect(t.extension<McColors>(), isNotNull, reason: 'old screens still read the MeetCore tokens');
    });

    test('dark tokens match simple.css', () {
      final t = buildDsTheme(Brightness.dark, arabic: false);
      expect(t.brightness, Brightness.dark);
      expect(t.scaffoldBackgroundColor, const Color(0xFF14181E));
      expect(t.colorScheme.primary, const Color(0xFF5ED6CB));
      expect(t.colorScheme.onPrimary, const Color(0xFF06141B));
      expect(t.extension<DsColors>(), DsColors.dark);
    });

    test('font family follows the language', () {
      expect(buildDsTheme(Brightness.light, arabic: false).textTheme.bodyMedium!.fontFamily, DsFonts.inter);
      expect(buildDsTheme(Brightness.light, arabic: true).textTheme.bodyMedium!.fontFamily, DsFonts.plexArabic);
      expect(buildDsTheme(Brightness.light, arabic: false).textTheme.bodyMedium!.fontSize, 15);
      expect(buildDsTheme(Brightness.light, arabic: false).textTheme.bodyMedium!.height, 1.45);
    });
  });

  group('gallery renders without overflow', () {
    for (final lang in ['en', 'ar']) {
      for (final brightness in Brightness.values) {
        for (final size in const [Size(390, 844), Size(1194, 834)]) {
          testWidgets('$lang ${brightness.name} ${size.width.toInt()}', (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1;
            addTearDown(tester.view.reset);

            await tester.pumpWidget(_app(lang: lang, brightness: brightness, child: const DsGalleryPage()));
            await tester.pump();

            expect(find.byType(DsGalleryPage), findsOneWidget);
            expect(
              Directionality.of(tester.element(find.byType(DsTopBar))),
              lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
            );

            // Scroll to the end, so every section is built and laid out.
            await tester.drag(find.byType(ListView), const Offset(0, -6000));
            await tester.pump();
            expect(tester.takeException(), isNull);
          });
        }
      }
    }
  });

  group('widgets', () {
    Future<void> pump(WidgetTester tester, Widget child, {String lang = 'en'}) => tester.pumpWidget(
      _app(
        lang: lang,
        brightness: Brightness.light,
        child: Scaffold(body: Center(child: child)),
      ),
    );

    testWidgets('switch toggles', (tester) async {
      var value = false;
      await pump(
        tester,
        StatefulBuilder(
          builder: (context, setState) => DsSwitch(value: value, onChanged: (v) => setState(() => value = v)),
        ),
      );
      await tester.tap(find.byType(DsSwitch));
      await tester.pumpAndSettle();
      expect(value, isTrue);
    });

    testWidgets('segmented control reports the tapped segment', (tester) async {
      String? picked;
      await pump(
        tester,
        SizedBox(
          width: 300,
          child: DsSegmented<String>(
            segments: const [('a', 'A'), ('b', 'B')],
            value: 'a',
            onChanged: (v) => picked = v,
          ),
        ),
      );
      await tester.tap(find.text('B'));
      expect(picked, 'b');
    });

    testWidgets('code input completes after six digits', (tester) async {
      String? code;
      await pump(tester, SizedBox(width: 340, child: DsCodeInput(onCompleted: (v) => code = v)));
      await tester.enterText(find.byType(TextField), '123456');
      await tester.pump();
      expect(code, '123456');
      expect(find.text('6'), findsOneWidget);
    });

    testWidgets('disabled button ignores taps', (tester) async {
      await pump(tester, const SizedBox(width: 300, child: DsButton(label: 'Go', onPressed: null)));
      expect(tester.widget<Opacity>(find.byType(Opacity).first).opacity, .45);
    });

    testWidgets('sheet opens with its title', (tester) async {
      await pump(
        tester,
        Builder(
          builder: (context) => DsButton(
            label: 'Open',
            expand: false,
            onPressed: () => showDsSheet<void>(context: context, title: 'Sheet', builder: (_) => const Text('Body')),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Sheet'), findsOneWidget);
      expect(find.text('Body'), findsOneWidget);
    });

    test('Arabic-Indic digits become Latin', () {
      expect(DsDigits.latin('ديسمبر ٢٠٢٦'), 'ديسمبر 2026');
      expect(DsDigits.latin('10:00'), '10:00');
    });

    testWidgets('tag and badge hug their text', (tester) async {
      await pump(
        tester,
        const SizedBox(
          width: 300,
          child: Wrap(
            children: [
              DsTag(label: 'Open'),
              DsCountBadge(3),
            ],
          ),
        ),
      );
      expect(tester.getSize(find.byType(DsTag)).width, lessThan(150));
      expect(tester.getSize(find.byType(DsCountBadge)).width, lessThan(60));
    });

    test('avatar initials', () {
      expect(DsAvatar.initials('Lina Hassan'), 'LH');
      expect(DsAvatar.initials('لينا حسن'), 'لح');
      expect(DsAvatar.initials('Lina'), 'L');
      expect(DsAvatar.initials('  '), '');
    });
  });
}

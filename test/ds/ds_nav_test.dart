import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/home/ui/widgets/preference_sheets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _items = [
  DsNavItem(icon: Symbols.home_rounded, label: 'Home'),
  DsNavItem(icon: Symbols.groups_rounded, label: 'Committees'),
  DsNavItem(icon: Symbols.calendar_month_rounded, label: 'Calendar'),
  DsNavItem(icon: Symbols.settings_rounded, label: 'Settings'),
];

Widget _app(Widget child, {String lang = 'en'}) => MaterialApp(
  locale: Locale(lang),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  theme: buildDsTheme(Brightness.light, arabic: lang == 'ar'),
  home: child,
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
  });

  test('theme follows the system by default', () {
    expect(AppSharedPreference.getThemeMode, ThemeMode.system);
  });

  testWidgets('bottom nav: four items, the active one filled, taps report the index', (tester) async {
    int? tapped;
    await tester.pumpWidget(
      _app(
        Scaffold(
          bottomNavigationBar: DsBottomNav(items: _items, index: 1, onTap: (i) => tapped = i),
        ),
      ),
    );

    for (final item in _items) {
      expect(find.text(item.label), findsOneWidget);
    }
    final filled = tester.widgetList<Icon>(find.byType(Icon)).where((i) => i.fill == 1).toList();
    expect(filled, hasLength(1));
    expect(filled.single.icon, Symbols.groups_rounded);

    await tester.tap(find.text('Calendar'));
    expect(tapped, 2);
  });

  testWidgets('rail: lays out at tablet height in both directions', (tester) async {
    tester.view.physicalSize = const Size(1194, 834);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final lang in ['en', 'ar']) {
      int? tapped;
      await tester.pumpWidget(
        _app(
          lang: lang,
          Scaffold(
            body: Row(
              children: [
                DsRail(
                  items: _items,
                  index: 0,
                  onTap: (i) => tapped = i,
                  footer: [
                    DsIconButton(icon: Symbols.notifications_rounded, tooltip: 'n', dot: true, onPressed: () {}),
                  ],
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(DsRail)).width, DsRail.width);
      final railLeft = tester.getTopLeft(find.byType(DsRail)).dx;
      expect(railLeft, lang == 'ar' ? 1194 - DsRail.width : 0, reason: 'the rail sits at the start side');

      await tester.tap(find.text('Settings'));
      expect(tapped, 3);
    }
  });

  testWidgets('DsLayout.hasRail reads the shell scope', (tester) async {
    late bool inside;
    late bool outside;
    await tester.pumpWidget(
      _app(
        Column(
          children: [
            Builder(builder: (context) => Text('${outside = DsLayout.hasRail(context)}')),
            DsShellScope(
              hasRail: true,
              child: Builder(builder: (context) => Text('${inside = DsLayout.hasRail(context)}')),
            ),
          ],
        ),
      ),
    );
    expect(outside, isFalse);
    expect(inside, isTrue);
  });

  testWidgets('appearance sheet saves the picked mode', (tester) async {
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: Builder(
            builder: (context) => DsButton(label: 'Open', expand: false, onPressed: () => showAppearanceSheet(context)),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Automatic'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(AppSharedPreference.getThemeMode, ThemeMode.dark);
  });

  testWidgets('language sheet applies the language with Done', (tester) async {
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: Builder(
            builder: (context) => DsButton(label: 'Open', expand: false, onPressed: () => showLanguageSheet(context)),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pump();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(AppSharedPreference.getLocal, 'ar');
  });
}

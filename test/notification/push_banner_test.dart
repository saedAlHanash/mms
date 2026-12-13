import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/notification/ui/widgets/notification_kit.dart';
import 'package:mms/generated/l10n.dart';

void main() {
  testWidgets('a push while the app is open drops the Simple banner with the kind icon', (tester) async {
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: key,
        locale: const Locale('ar'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: buildDsTheme(Brightness.light, arabic: true),
        home: const Scaffold(),
      ),
    );
    final shown = NotificationBanner.show(
      key.currentState!.overlay,
      title: 'مطلوب صوتك',
      body: 'اعتماد مصفوفة الصلاحيات المحدّثة.',
      target: '',
      data: const {'pollId': 'p1'},
    );
    expect(shown, isTrue);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(DsPushBanner), findsOneWidget);
    expect(find.text('MeetCore'), findsOneWidget);
    expect(find.text(S.current.ntNow), findsOneWidget);
    expect(tester.widget<DsPushBanner>(find.byType(DsPushBanner)).icon, Symbols.how_to_vote_rounded);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 7));
    await tester.pump();
    expect(find.byType(DsPushBanner), findsNothing, reason: 'it leaves on its own');
  });
}

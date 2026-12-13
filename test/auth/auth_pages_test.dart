import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/confirm_code_cubit/confirm_code_cubit.dart';
import 'package:mms/features/auth/bloc/forget_password_cubit/forget_password_cubit.dart';
import 'package:mms/features/auth/bloc/login_cubit/login_cubit.dart';
import 'package:mms/features/auth/bloc/login_social_cubit/login_social_cubit.dart';
import 'package:mms/features/auth/bloc/otp_password_cubit/otp_password_cubit.dart';
import 'package:mms/features/auth/bloc/resend_code_cubit/resend_code_cubit.dart';
import 'package:mms/features/auth/bloc/reset_password_cubit/reset_password_cubit.dart';
import 'package:mms/features/auth/ui/pages/confirm_code_page.dart';
import 'package:mms/features/auth/ui/pages/done_page.dart';
import 'package:mms/features/auth/ui/pages/forget_passowrd_page.dart';
import 'package:mms/features/auth/ui/pages/login_page.dart';
import 'package:mms/features/auth/ui/pages/otp_password_page.dart';
import 'package:mms/features/auth/ui/pages/reset_password_page.dart';
import 'package:mms/features/auth/ui/pages/splash_screen_page.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _delegates = <LocalizationsDelegate<dynamic>>[
  S.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

Widget _app(Widget child, {String lang = 'en', Brightness brightness = Brightness.light}) => MaterialApp(
  locale: Locale(lang),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: _delegates,
  theme: buildDsTheme(brightness, arabic: lang == 'ar'),
  home: child,
);

/// Every sign-in page with the cubits the router gives it.
final _pages = <String, Widget Function()>{
  'login': () => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => LoginCubit()),
      BlocProvider(create: (_) => LoginSocialCubit()),
    ],
    child: const LoginPage(),
  ),
  'forgot': () => BlocProvider(create: (_) => ForgetPasswordCubit(), child: const ForgetPasswordPage()),
  'otp': () => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => OtpPasswordCubit()),
      BlocProvider(create: (_) => ResendCodeCubit()),
    ],
    child: const OtpPasswordPage(),
  ),
  'confirm': () => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => ConfirmCodeCubit()),
      BlocProvider(create: (_) => ResendCodeCubit()),
    ],
    child: const ConfirmCodePage(),
  ),
  'reset': () => BlocProvider(create: (_) => ResetPasswordCubit(), child: const ResetPasswordPage()),
  'done': () => const DonePage(),
  'confirmed': () => const DonePage(kind: DoneKind.accountConfirmed),
};

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashPhone('+963933123467');
  });

  for (final size in const [Size(390, 844), Size(1194, 834)]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('sign-in pages lay out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          for (final page in _pages.entries) {
            await tester.pumpWidget(_app(page.value(), lang: lang, brightness: b));
            await tester.pump();
            expect(tester.takeException(), isNull, reason: page.key);
            await tester.pumpWidget(const SizedBox());
          }
        });
      }
    }
  }

  testWidgets('sign in: help on phones, the brand panel on tablets', (tester) async {
    _size(tester, const Size(390, 844));
    await tester.pumpWidget(_app(_pages['login']!()));
    final s = S.current;
    expect(find.text(s.siHelp), findsOneWidget);
    expect(find.byType(AuthBrandPanel), findsNothing);
    expect(find.text('العربية'), findsOneWidget, reason: 'the language switch names the other language');

    _size(tester, const Size(1194, 834));
    await tester.pumpWidget(_app(_pages['login']!()));
    expect(find.byType(AuthBrandPanel), findsOneWidget);
    expect(find.text(s.siHero), findsOneWidget);
    expect(find.text(s.siPointVote), findsOneWidget);
  });

  testWidgets('sign in: the eye shows and hides the password', (tester) async {
    _size(tester, const Size(390, 844));
    await tester.pumpWidget(_app(_pages['login']!()));
    bool obscured() => tester.widget<EditableText>(find.byType(EditableText).last).obscureText;
    expect(obscured(), isTrue);
    await tester.tap(find.byTooltip(S.current.siShowPassword));
    await tester.pump();
    expect(obscured(), isFalse);
    expect(find.byTooltip(S.current.siHidePassword), findsOneWidget);
  });

  testWidgets('forgot: Send code waits for a phone number', (tester) async {
    _size(tester, const Size(390, 844));
    await tester.pumpWidget(_app(_pages['forgot']!()));
    DsButton send() => tester.widget<DsButton>(find.widgetWithText(DsButton, S.current.siSendCode));
    expect(send().onPressed, isNull);
    await tester.enterText(find.byType(TextFormField), '0933123467');
    await tester.pump();
    expect(send().onPressed, isNotNull);
  });

  testWidgets('code: masked number, Verify after six digits, resend after the countdown', (tester) async {
    _size(tester, const Size(390, 844));
    await tester.pumpWidget(_app(_pages['otp']!()));
    final s = S.current;
    expect(find.textContaining(maskPhone('+963933123467'), findRichText: true), findsOneWidget);
    DsButton verify() => tester.widget<DsButton>(find.widgetWithText(DsButton, s.siVerify));
    expect(verify().onPressed, isNull);

    await tester.enterText(find.byType(TextField), '482915');
    await tester.pump();
    expect(verify().onPressed, isNotNull);

    expect(find.textContaining(s.siResendIn, findRichText: true), findsOneWidget);
    expect(find.text(s.siResend), findsNothing);
    await tester.pump(const Duration(seconds: 61));
    expect(find.text(s.siResend), findsOneWidget);
  });

  testWidgets('new password: rules tick as they are met, Save waits for all and a match', (tester) async {
    _size(tester, const Size(390, 844));
    await tester.pumpWidget(_app(_pages['reset']!()));
    final s = S.current;
    DsButton save() => tester.widget<DsButton>(find.widgetWithText(DsButton, s.siSave));
    int ticks() =>
        tester.widgetList<Icon>(find.byType(Icon)).where((i) => i.icon == Symbols.check_circle_rounded).length;

    expect(ticks(), 0);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'abcdefgh');
    await tester.pump();
    expect(ticks(), 2, reason: 'length and small letter');

    await tester.enterText(fields.first, 'Abcdef1!');
    await tester.pump();
    expect(ticks(), 5);
    expect(save().onPressed, isNull);

    await tester.enterText(fields.last, 'Abx');
    await tester.pump();
    expect(find.text(s.passwordNotMatch), findsOneWidget);

    await tester.enterText(fields.last, 'Abcdef1!');
    await tester.pump();
    expect(find.text(s.passwordNotMatch), findsNothing);
    expect(save().onPressed, isNotNull);
  });

  testWidgets('done: says what happened', (tester) async {
    await tester.pumpWidget(_app(_pages['done']!()));
    expect(find.text(S.current.siDoneTitle), findsOneWidget);
    expect(find.text(S.current.siToSignIn), findsOneWidget);
    await tester.pumpWidget(_app(_pages['confirmed']!()));
    expect(find.text(S.current.authVerifiedTitle), findsOneWidget);
  });

  testWidgets('splash: shows the product, then opens sign in', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SplashScreenPage()),
        GoRoute(name: RouteName.login, path: '/login', builder: (_, _) => const Text('login page')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale('ar'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: _delegates,
        theme: buildDsTheme(Brightness.light, arabic: true),
      ),
    );
    await tester.pump();
    expect(find.text('MeetCore'), findsOneWidget);
    expect(find.text(S.current.siProduct), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.text('login page'), findsOneWidget);
  });

  test('maskPhone keeps the start and the last two digits', () {
    expect(maskPhone('+963933123467'), '+96393•••••67');
    expect(maskPhone('12345'), '12345');
  });
}

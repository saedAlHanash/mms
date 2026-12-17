import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/files/bloc/upload_file_cubit/upload_file_cubit.dart';
import 'package:mms/features/home/ui/widgets/settings_screen.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/profile/bloc/update_profile_cubit/update_profile_cubit.dart';
import 'package:mms/features/profile/ui/pages/profile_page.dart';
import 'package:mms/features/profile/ui/widgets/profile_view.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

Party _party({bool ar = false, bool blank = false, int gender = 1}) => Party.fromJson({
  'id': 'me',
  'firstName': ar ? 'لينا' : 'Lina',
  'lastName': ar ? 'حسن' : 'Hassan',
  'gender': gender,
  if (!blank) ...{
    'middleName': ar ? 'أحمد' : 'Ahmad',
    'mobile': '+971 50 123 4567',
    'email': 'lina.hassan@company.com',
    'dob': '1988-05-14T00:00:00',
    'address': ar ? 'أبوظبي، الإمارات' : 'Abu Dhabi, UAE',
  },
});

Widget _wrap(Widget home, {String lang = 'en', Brightness brightness = Brightness.light}) => MaterialApp(
  key: UniqueKey(),
  locale: Locale(lang),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  theme: buildDsTheme(brightness, arabic: lang == 'ar'),
  home: home,
);

Widget _profile({
  bool ar = false,
  bool pane = false,
  bool blank = false,
  bool edited = false,
  bool saving = false,
  double? progress,
  List<String>? log,
}) => ProfileView(
  party: _party(ar: ar, blank: blank),
  photo: null,
  photoProgress: progress,
  gender: GenderEnum.female,
  edited: edited,
  saving: saving,
  pane: pane,
  onPhoto: () => log?.add('photo'),
  onGender: (g) => log?.add('gender:${g.index}'),
  onSave: () => log?.add('save'),
  onCancel: () => log?.add('cancel'),
  onBack: () => log?.add('back'),
);

/// Keeps the tablet's picked part like the tab does.
class _Settings extends StatefulWidget {
  const _Settings({
    required this.ar,
    required this.section,
    required this.mode,
    required this.push,
    required this.pushFailed,
    this.log,
  });

  final bool ar;
  final SettingsSection section;
  final ThemeMode mode;
  final bool push;
  final bool pushFailed;
  final List<String>? log;

  @override
  State<_Settings> createState() => _SettingsState();
}

class _SettingsState extends State<_Settings> {
  late SettingsSection _section = widget.section;

  void _log(String e) => widget.log?.add(e);

  @override
  Widget build(BuildContext context) => SettingsScreen(
    name: widget.ar ? 'لينا حسن' : 'Lina Hassan',
    email: 'lina.hassan@company.com',
    photo: '',
    language: widget.ar ? 'ar' : 'en',
    themeMode: widget.mode,
    push: widget.push,
    pushFailed: widget.pushFailed,
    version: '3.0',
    section: _section,
    onSection: (e) => setState(() => _section = e),
    profileBuilder: (_) => _profile(ar: widget.ar, pane: true, edited: true, log: widget.log),
    actions: SettingsActions(
      onProfile: () => _log('profile'),
      onLanguage: () => _log('language'),
      onAppearance: () => _log('appearance'),
      onPickLanguage: (code) => _log('language:$code'),
      onPickTheme: (mode) => _log('theme:${mode.name}'),
      onPush: (on) => _log('push:$on'),
      onCallSupport: () => _log('call'),
      onTerms: () => _log('terms'),
      onLogout: () => _log('logout'),
    ),
  );
}

Widget _settings({
  String lang = 'en',
  Brightness brightness = Brightness.light,
  SettingsSection section = SettingsSection.profile,
  ThemeMode mode = ThemeMode.light,
  bool push = true,
  bool pushFailed = false,
  List<String>? log,
}) => _wrap(
  _Settings(ar: lang == 'ar', section: section, mode: mode, push: push, pushFailed: pushFailed, log: log),
  lang: lang,
  brightness: brightness,
);

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

const _phone = Size(390, 844);
const _tablet = Size(1110, 834);

/// The real cubits, without the server.
class _Update extends UpdateProfileCubit {
  final saved = <GenderEnum?>[];

  @override
  Future<void> updateProfile() async {
    emit(state.copyWith(statuses: CubitStatuses.loading));
    saved.add(state.request.gender);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    emit(state.copyWith(statuses: CubitStatuses.done, result: true));
  }
}

class _Me extends LoggedPartyCubit {
  int loads = 0;

  @override
  Future<void> getData({bool? newData}) async => loads++;

  void arrive(Party party) => emit(state.copyWith(statuses: CubitStatuses.done, result: party));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(_party());
  });

  group('every state fits', () {
    for (final lang in ['en', 'ar']) {
      for (final brightness in Brightness.values) {
        for (final size in [const Size(320, 640), _phone, const Size(750, 1194), _tablet]) {
          testWidgets('$lang ${brightness.name} ${size.width.toInt()}', (tester) async {
            // Tall, so that every row is laid out.
            _size(tester, Size(size.width, 1600));
            final ar = lang == 'ar';
            Future<void> check(Widget app) async {
              await tester.pumpWidget(app);
              await tester.pump(const Duration(milliseconds: 400));
              expect(tester.takeException(), isNull);
            }

            for (final section in SettingsSection.values) {
              for (final failed in [false, true]) {
                await check(_settings(lang: lang, brightness: brightness, section: section, pushFailed: failed));
              }
            }
            for (final view in [
              _profile(ar: ar),
              _profile(ar: ar, blank: true),
              _profile(ar: ar, edited: true),
              _profile(ar: ar, edited: true, saving: true),
              _profile(ar: ar, progress: .4),
            ]) {
              await check(_wrap(view, lang: lang, brightness: brightness));
            }
          });
        }
      }
    }
  });

  testWidgets('phone: every row does its thing', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_settings(log: log));
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    for (final row in ['Lina Hassan', 'Language', 'Appearance', 'Call support', 'Terms of use and privacy']) {
      await tester.tap(find.text(row));
    }
    await tester.tap(find.byType(DsSwitch));
    expect(log, ['profile', 'language', 'appearance', 'call', 'terms', 'push:false']);
    expect(find.textContaining('MeetCore · Version 3.0'), findsOneWidget);
  });

  testWidgets('logging out asks first', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_settings(log: log));
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Log out of MeetCore?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(log, isEmpty);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(DsButton, 'Log out'));
    await tester.pumpAndSettle();
    expect(log, ['logout']);
  });

  testWidgets('a push change that failed says so', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_settings(pushFailed: true));
    expect(find.text('Could not save the change. Try again.'), findsOneWidget);
  });

  testWidgets('tablet: the menu picks what the pane shows', (tester) async {
    _size(tester, _tablet);
    final log = <String>[];
    await tester.pumpWidget(_settings(log: log));
    expect(find.text('Full name'), findsOneWidget);

    await tester.tap(find.text('Language'));
    await tester.pump();
    expect(find.text('Full name'), findsNothing);
    await tester.tap(find.widgetWithText(DsOption, 'English'));
    expect(log, isEmpty, reason: 'already in English');
    await tester.tap(find.text('العربية'));

    await tester.tap(find.text('Notifications'));
    await tester.pump();
    await tester.tap(find.byType(DsSwitch));

    await tester.tap(find.text('Appearance'));
    await tester.pump();
    await tester.tap(find.text('Dark'));
    await tester.tap(find.text('Automatic'));

    await tester.tap(find.text('Help'));
    await tester.pump();
    await tester.tap(find.text('Call support'));
    expect(log, ['language:ar', 'push:false', 'theme:dark', 'theme:system', 'call']);
  });

  testWidgets('profile: the details are locked, the bar comes with a change', (tester) async {
    _size(tester, const Size(390, 1200));
    final log = <String>[];
    await tester.pumpWidget(_wrap(_profile(log: log)));
    expect(find.text('Lina Ahmad Hassan'), findsOneWidget);
    expect(find.text('+971 50 123 4567'), findsOneWidget);
    expect(find.text('14 May 1988'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Save changes'), findsNothing);
    await tester.tap(find.text('Female'));
    expect(log, isEmpty, reason: 'already picked');
    await tester.tap(find.text('Male'));
    await tester.tap(find.byIcon(Symbols.photo_camera_rounded));
    expect(log, ['gender:0', 'photo']);

    await tester.pumpWidget(_wrap(_profile(log: log, edited: true, progress: .4)));
    expect(find.text('40%'), findsOneWidget);
    log.clear();
    await tester.tap(find.text('Save changes'));
    await tester.tap(find.text('Male'), warnIfMissed: false);
    await tester.tap(find.byIcon(Symbols.photo_camera_rounded));
    expect(log, isEmpty, reason: 'a photo is being saved');
  });

  group('profile page', () {
    Future<(_Update, _Me)> open(WidgetTester tester) async {
      _size(tester, const Size(390, 1200));
      final update = _Update();
      final me = _Me();
      addTearDown(update.close);
      addTearDown(me.close);
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<UpdateProfileCubit>.value(value: update),
            BlocProvider<LoggedPartyCubit>.value(value: me),
            BlocProvider(create: (_) => FileCubit()),
          ],
          child: _wrap(const ProfilePage()),
        ),
      );
      return (update, me);
    }

    testWidgets('changes, cancels, then saves the gender', (tester) async {
      final (update, me) = await open(tester);
      await tester.tap(find.text('Male'));
      await tester.pump();
      await tester.tap(find.text('Cancel'));
      await tester.pump();
      expect(find.text('Save changes'), findsNothing);
      expect(update.state.request.gender, GenderEnum.female);

      await tester.tap(find.text('Male'));
      await tester.pump();
      await tester.tap(find.text('Save changes'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump();
      expect(update.saved, [GenderEnum.male]);
      expect(find.text('Profile saved'), findsOneWidget);
      expect(find.text('Save changes'), findsNothing);
      expect(me.loads, 1);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('fresh details keep an unsaved change', (tester) async {
      final (update, me) = await open(tester);
      await tester.tap(find.text('Male'));
      await tester.pump();
      me.arrive(_party(blank: true));
      await tester.pump();
      await tester.pump();
      expect(find.text('Lina Hassan'), findsOneWidget);
      expect(update.state.request.gender, GenderEnum.male);
      expect(find.text('Save changes'), findsOneWidget);
    });

    testWidgets('fresh details replace a saved gender', (tester) async {
      final (update, me) = await open(tester);
      me.arrive(_party(gender: 0));
      await tester.pump();
      await tester.pump();
      expect(update.state.request.gender, GenderEnum.male);
      expect(find.text('Save changes'), findsNothing);
    });
  });
}

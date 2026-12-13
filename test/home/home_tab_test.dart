import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/home/ui/pages/home_tab.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Committees extends MyCommitteesCubit {
  _Committees(List<Committee> result, {bool loading = false}) {
    emit(state.copyWith(result: result, statuses: loading ? CubitStatuses.loading : CubitStatuses.done));
  }
}

class _Meetings extends MeetingsCubit {
  _Meetings(List<Meeting> result) {
    emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }
}

// Meeting statuses, modes and roles by their index in the API.
const _scheduled = 1, _running = 4;
const _inPerson = 0, _online = 1, _hybrid = 2;
const _chair = 1;

Meeting _meeting(
  String id,
  DateTime from, {
  int status = _scheduled,
  int mode = _hybrid,
  int openVotes = 0,
  int? role,
}) => Meeting.fromJson({
  'id': id,
  'title': 'Meeting $id',
  'committeeName': 'Audit Committee',
  'meetingPlace': 'Board Room',
  'fromDate': from.toUtc().toIso8601String(),
  'toDate': from.add(const Duration(hours: 2)).toUtc().toIso8601String(),
  'status': status,
  'mode': mode,
  'callerMembershipType': ?role,
  'polls': [
    for (var i = 0; i < openVotes; i++) {'id': 'p$i', 'status': 1},
  ],
  'attendeesList': [
    for (final n in ['Nour Jaber', 'Hadi Tamer', 'Omar Saleh']) {'id': n, 'fullName': n},
  ],
});

final _committee = Committee.fromJson({'id': 'c1', 'name': 'Audit Committee'});

/// The Home states of the design.
Map<String, (List<Committee>, List<Meeting>, bool)> _states() {
  final now = DateTime.now();
  return {
    'today': ([_committee], [_meeting('a', now.add(const Duration(minutes: 25)), openVotes: 2)], false),
    'live': (
      [_committee],
      [_meeting('b', now.subtract(const Duration(minutes: 38)), status: _running, openVotes: 1)],
      false,
    ),
    'quiet': ([_committee], [_meeting('c', now.add(const Duration(days: 3)), role: _chair)], false),
    'empty': (const [], const [], false),
    'nothing': ([_committee], const [], false),
    'loading': (const [], const [], true),
  };
}

Widget _app(String state, {String lang = 'en', Brightness brightness = Brightness.light}) {
  final (committees, meetings, loading) = _states()[state]!;
  return MaterialApp(
    locale: Locale(lang),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    theme: buildDsTheme(brightness, arabic: lang == 'ar'),
    home: MultiBlocProvider(
      providers: [
        BlocProvider<MyCommitteesCubit>(create: (_) => _Committees(committees, loading: loading)),
        BlocProvider<MeetingsCubit>(create: (_) => _Meetings(meetings)),
        BlocProvider(create: (_) => NotificationsCubit()),
        BlocProvider(create: (_) => LoggedPartyCubit()),
      ],
      child: Scaffold(
        body: HomeTab(onCalendar: () {}, onSettings: () {}),
      ),
    ),
  );
}

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

const _phone = Size(390, 844);
const _tablet = Size(1102, 834); // 1194 less the rail

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'name': 'Lina Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('home states lay out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          for (final state in _states().keys) {
            await tester.pumpWidget(_app(state, lang: lang, brightness: b));
            await tester.pump();
            expect(tester.takeException(), isNull, reason: state);
          }
        });
      }
    }
  }

  testWidgets('today: starts-in pill, check in and join for a hybrid meeting, open votes', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app('today'));
    await tester.pump();
    final s = S.current;
    expect(find.text(s.hmNextH), findsOneWidget);
    expect(find.textContaining(RegExp(r'Starts in 2[45] min')), findsOneWidget);
    expect(find.widgetWithText(DsButton, s.hmCheckIn), findsOneWidget);
    expect(find.widgetWithText(DsButton, s.hmJoin), findsOneWidget);
    expect(find.text(s.hmNeedsCount(1)), findsOneWidget);
    expect(find.text(s.hmVotesOpen(2)), findsOneWidget);
    expect(find.text(s.hmSeeAll), findsOneWidget);
    expect(find.textContaining('Good'), findsOneWidget);
  });

  testWidgets('live: happening now with the live pill and Open meeting', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app('live'));
    await tester.pump();
    final s = S.current;
    expect(find.text(s.hmNowH), findsOneWidget);
    expect(find.text(s.hmLiveFor(38)), findsOneWidget);
    expect(find.widgetWithText(DsButton, s.hmOpenMeeting), findsOneWidget);
    expect(find.widgetWithText(DsButton, s.hmCheckIn), findsNothing);
  });

  testWidgets('quiet: the next meeting as a row, you chair it, all caught up', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app('quiet'));
    await tester.pump();
    final s = S.current;
    expect(find.textContaining(s.hmYouChair), findsOneWidget);
    expect(find.text(s.hmCaughtT), findsOneWidget);
    expect(find.byType(DsButton), findsNothing);
  });

  testWidgets('new member: welcome, no committees yet and what to do meanwhile', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app('empty'));
    await tester.pump();
    final s = S.current;
    expect(find.text(s.hmWelcome('Lina')), findsOneWidget);
    expect(find.text(s.hmEmptyT), findsOneWidget);
    expect(find.text(s.hmRefresh), findsOneWidget);
    expect(find.text(s.hmProfileT), findsOneWidget);
    expect(find.text(s.hmNotifT), findsOneWidget);
  });

  testWidgets('tablet: the week beside, no bell (it is on the rail)', (tester) async {
    _size(tester, _tablet);
    await tester.pumpWidget(_app('today'));
    await tester.pump();
    final s = S.current;
    expect(find.text(s.hmWeekH), findsOneWidget);
    expect(find.text(s.hmOpenCal), findsOneWidget);
    expect(find.text(s.hmInvited(3)), findsOneWidget);
    expect(find.byTooltip(s.hmNotifNew(0)), findsNothing);
  });

  test('which buttons a meeting gets', () {
    final now = DateTime.now();
    expect(homeCanCheckIn(_meeting('x', now, mode: _online)), isFalse);
    expect(homeCanJoin(_meeting('x', now, mode: _online)), isTrue);
    expect(homeCanJoin(_meeting('x', now, mode: _inPerson)), isFalse);
    expect(homeCanCheckIn(_meeting('x', now, mode: _inPerson)), isTrue);
  });

  test('the date line has Latin digits and the Hijri day', () async {
    await S.load(const Locale('ar'));
    final line = homeToday(DateTime(2026, 11, 30), 'ar');
    expect(line, contains('30'));
    expect(line, contains('1448'));
    expect(line, isNot(contains('٣')));
  });
}

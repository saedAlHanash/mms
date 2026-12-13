import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/pages/calender_screen.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Committees extends MyCommitteesCubit {
  _Committees(List<Committee> result) {
    emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }
}

class _Meetings extends MeetingsCubit {
  _Meetings(List<Meeting> result, {bool loading = false}) {
    emit(state.copyWith(result: result, statuses: loading ? CubitStatuses.loading : CubitStatuses.done));
  }
}

/// Monday 30 November 2026, as in the design.
final _today = DateTime(2026, 11, 30);

Meeting _meeting(String id, String title, String committeeId, String committee, DateTime from, {int status = 1}) =>
    Meeting.fromJson({
      'id': id,
      'title': title,
      'committeeId': committeeId,
      'committeeName': committee,
      'meetingPlace': 'Board Room',
      'fromDate': from.toUtc().toIso8601String(),
      'toDate': from.add(const Duration(hours: 2)).toUtc().toIso8601String(),
      'status': status,
      'mode': 0,
    });

final _committees = [
  Committee.fromJson({'id': 'c1', 'name': 'Audit Committee'}),
  Committee.fromJson({'id': 'c2', 'name': 'Strategic Planning Committee'}),
];

final _meetings = [
  _meeting('a', 'Fourth Quarterly Meeting', 'c1', 'Audit Committee', DateTime(2026, 11, 30, 10)),
  _meeting('b', 'Budget follow-up', 'c2', 'Strategic Planning Committee', DateTime(2026, 11, 30, 14)),
  _meeting('c', 'Strategy workshop', 'c2', 'Strategic Planning Committee', DateTime(2026, 11, 4, 11)),
  _meeting('d', 'Special meeting', 'c1', 'Audit Committee', DateTime(2026, 11, 19, 10), status: 3),
];

Widget _app({
  String lang = 'en',
  Brightness brightness = Brightness.light,
  List<Meeting>? meetings,
  bool loading = false,
  String? committeeId,
}) {
  return MaterialApp(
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
    home: MultiBlocProvider(
      providers: [
        BlocProvider<MyCommitteesCubit>(create: (_) => _Committees(_committees)),
        BlocProvider<MeetingsCubit>(create: (_) => _Meetings(meetings ?? _meetings, loading: loading)),
      ],
      child: Scaffold(
        body: CalendarView(today: _today, committeeId: committeeId),
      ),
    ),
  );
}

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Clears the tree and lets the refresh indicator's timer run out.
Future<void> _done(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 2));
}

const _phone = Size(390, 844);
const _tablet = Size(1102, 834); // 1194 less the rail

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('calendar lays out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final states = <String, Widget>{
            'day': _app(lang: lang, brightness: b),
            'free': _app(lang: lang, brightness: b, meetings: const []),
            'loading': _app(lang: lang, brightness: b, meetings: const [], loading: true),
            'committee': _app(lang: lang, brightness: b, committeeId: 'c1'),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump(const Duration(milliseconds: 100));
            expect(tester.takeException(), isNull, reason: key);
          }
          await _done(tester);
        });
      }
    }
  }

  testWidgets('phone: the month with its Hijri months and today\'s meetings', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.pump();
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('Jumada I – Jumada II 1448'), findsOneWidget);
    expect(find.text('Mon 30 Nov'), findsOneWidget);
    expect(find.text('Fourth Quarterly Meeting'), findsOneWidget);
    expect(find.text('Budget follow-up'), findsOneWidget);
    expect(find.text('10:00'), findsOneWidget);
    expect(find.text('12:00'), findsOneWidget);
    await _done(tester);
  });

  testWidgets('phone: days with meetings have a dot; a free day says so', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.pump();
    final dots = tester.widgetList<DsDayCell>(find.byType(DsDayCell)).where((d) => d.hasEvent).map((d) => d.label);
    expect(dots.toSet(), {'4', '19', '30'});

    await tester.tap(find.bySemanticsLabel('4 November, has meetings'));
    await tester.pump();
    expect(find.text('Strategy workshop'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('19 November, has meetings'));
    await tester.pump();
    expect(find.textContaining('Canceled'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('5 November'));
    await tester.pump();
    expect(find.text('A free day'), findsOneWidget);

    await tester.tap(find.text('Today'));
    await tester.pump();
    expect(find.text('Fourth Quarterly Meeting'), findsOneWidget);
    await _done(tester);
  });

  testWidgets('phone: the arrows and the month picker move the month', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.pump();
    await tester.tap(find.byTooltip('Next month'));
    await tester.pump();
    expect(find.text('December 2026'), findsOneWidget);

    await tester.tap(find.text('December 2026'));
    await tester.pumpAndSettle();
    expect(find.text('2026'), findsOneWidget);
    await tester.tap(find.byTooltip('Next year'));
    await tester.pump();
    await tester.tap(find.text('Mar'));
    await tester.pumpAndSettle();
    expect(find.text('March 2027'), findsOneWidget);
    await _done(tester);
  });

  testWidgets('phone: the filter hides a committee\'s meetings', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.pump();
    await tester.tap(find.byTooltip('Filter committees'));
    await tester.pumpAndSettle();
    expect(find.text('Show meetings from'), findsOneWidget);
    expect(find.text('Show 2 committees'), findsOneWidget);
    await tester.tap(find.text('Audit Committee'));
    await tester.pump();
    await tester.tap(find.text('Show 1 committee'));
    await tester.pumpAndSettle();
    expect(find.text('Fourth Quarterly Meeting'), findsNothing);
    expect(find.text('Budget follow-up'), findsOneWidget);
    await _done(tester);
  });

  testWidgets('tablet: titles in the days, the day beside, chips filter', (tester) async {
    _size(tester, _tablet);
    await tester.pumpWidget(_app());
    await tester.pump();
    expect(find.byType(DsDayCellLarge), findsNWidgets(35));
    expect(find.text('Monday 30 November'), findsOneWidget);
    expect(find.text('2 meetings'), findsOneWidget);
    // In the day cell and in the card beside the month.
    expect(find.text('Fourth Quarterly Meeting'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(DsChip, 'Audit Committee'));
    await tester.pump();
    expect(find.text('Fourth Quarterly Meeting'), findsNothing);
    expect(find.text('1 meeting'), findsOneWidget);
    await _done(tester);
  });

  testWidgets('a committee\'s meetings: its name, no filter', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(committeeId: 'c1'));
    await tester.pump();
    expect(find.text('Meetings'), findsOneWidget);
    expect(find.text('Audit Committee'), findsOneWidget);
    expect(find.byTooltip('Filter committees'), findsNothing);
    await _done(tester);
  });

  testWidgets('arabic: weekday names and the Hijri months', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(lang: 'ar'));
    await tester.pump();
    expect(find.text('التقويم'), findsOneWidget);
    expect(find.text('أحد'), findsOneWidget);
    expect(find.text('الاثنين 30 نوفمبر'), findsOneWidget);
    await _done(tester);
  });
}

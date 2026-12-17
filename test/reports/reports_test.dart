import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/annual_report/bloc/annual_report_cubit/annual_report_cubit.dart';
import 'package:mms/features/annual_report/data/response/annual_report_response.dart';
import 'package:mms/features/committees/ui/widgets/reports_screen.dart';
import 'package:mms/features/compliance/bloc/compliance_cubit/compliance_cubit.dart';
import 'package:mms/features/compliance/data/response/compliance_response.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/workload/bloc/workload_cubit/workload_cubit.dart';
import 'package:mms/features/workload/data/response/workload_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

final int _year = DateTime.now().year;

/// id, English and Arabic name, attended of 4, level (0 ok, 1 near, 2 over),
/// open, overdue and done tasks.
const _people = [
  ('p1', 'Nadia Jaber', 'نادية جابر', 4, 0, 2, 0, 6),
  ('p2', 'Hani Tamimi', 'هاني التميمي', 4, 0, 6, 2, 9),
  ('me', 'Lina Hassan', 'لينا حسن', 4, 0, 4, 1, 5),
  ('p3', 'Maya Azar', 'مايا عازار', 3, 0, 3, 0, 4),
  ('p4', 'Ziad Mansour', 'زياد منصور', 2, 2, 0, 0, 0),
];

Map<String, dynamic> _member((String, String, String, int, int, int, int, int) p, {required bool ar}) => {
  'partyId': p.$1,
  'name': ar ? p.$3 : p.$2,
  'membershipType': 0,
  'invited': 4,
  'attended': p.$4,
  'absences': 4 - p.$4,
  'absencesInRow': 4 - p.$4,
  'attendanceRate': p.$4 * 25,
  'level': p.$5,
};

ComplianceInitial _attendance({
  bool mine = false,
  bool ar = false,
  bool rule = true,
  bool empty = false,
  int myLevel = 0,
  int? shownYear,
  CubitStatuses statuses = CubitStatuses.done,
}) => ComplianceInitial.initial().copyWith(
  statuses: statuses,
  committeeId: 'c1',
  year: shownYear ?? _year,
  result: ComplianceStatus.fromJson({
    'committeeId': 'c1',
    'year': _year,
    'rule': {
      'hasRule': rule,
      if (rule) ...{'minMeetingsPerYear': 6, 'maxAbsencesInRow': 2, 'maxAbsencesPerYear': 3},
    },
    'meetingsHeld': empty ? 0 : 4,
    'meetingsScheduled': 1,
    'meetingsMissing': rule ? 1 : 0,
    'meetingsLevel': rule ? 1 : 0,
    'members': [
      if (mine)
        {
          ..._member(_people[2], ar: ar),
          if (empty) ...{'invited': 0, 'attended': 0, 'absences': 0, 'attendanceRate': null},
          if (myLevel > 0) ...{'attended': 2, 'absences': 2, 'absencesInRow': 2, 'level': myLevel},
        }
      else
        for (final p in _people) _member(p, ar: ar),
    ],
  }),
);

List<WorkloadTask> _tasks({bool ar = false}) => [
  WorkloadTask.fromJson({
    'id': 't1',
    'name': ar ? 'تجهيز مراجعة سجل المخاطر' : 'Prepare the risk register review',
    'taskStatus': 1,
    'dueDate': '$_year-11-20',
    'overdue': true,
    'meetingId': 'm1',
  }),
  WorkloadTask.fromJson({
    'id': 't2',
    'name': ar ? 'إرسال خطة التدقيق إلى الأعضاء' : 'Send the audit plan to the members',
    'taskStatus': 1,
    'dueDate': '$_year-12-03',
    'meetingId': 'm1',
  }),
];

WorkloadInitial _work({
  bool mine = false,
  bool ar = false,
  bool empty = false,
  bool tasksLoading = false,
  String tasksError = '',
  CubitStatuses statuses = CubitStatuses.done,
}) => WorkloadInitial.initial().copyWith(
  statuses: statuses,
  committeeId: 'c1',
  tasksPartyId: mine ? 'me' : '',
  tasks: mine && !empty && !tasksLoading && tasksError.isEmpty ? _tasks(ar: ar) : const [],
  tasksLoading: tasksLoading,
  tasksError: tasksError,
  result: Workload.fromJson({
    'committeeId': 'c1',
    'openTasks': empty ? 0 : 15,
    'overdueTasks': empty ? 0 : 3,
    'unassigned': empty ? 0 : 2,
    'members': [
      if (!(empty && !mine))
        for (final p in _people)
          if (!mine || p.$1 == 'me')
            {
              'partyId': p.$1,
              'name': ar ? p.$3 : p.$2,
              'membershipType': 0,
              'open': empty ? 0 : p.$6,
              'overdue': empty ? 0 : p.$7,
              'dueSoon': empty || p.$6 < 4 ? 0 : 1,
              'completedThisYear': empty ? 0 : p.$8,
            },
    ],
  }),
);

AnnualReportInitial _annual({bool ar = false, bool empty = false, CubitStatuses statuses = CubitStatuses.done}) =>
    AnnualReportInitial.initial().copyWith(
      statuses: statuses,
      committeeId: 'c1',
      result: AnnualReport.fromJson({
        'committeeId': 'c1',
        'name': ar ? 'لجنة التدقيق' : 'Audit Committee',
        'year': _year,
        'generatedAt': '$_year-12-01T09:30:00',
        'summary': empty
            ? <String, dynamic>{}
            : {
                'minMeetings': 6,
                'meetingsHeld': 4,
                'meetingsScheduled': 1,
                'meetingsLevel': 1,
                'attendanceRate': 85,
                'decisions': 23,
                'decisionsDone': 17,
                'decisionsOverdue': 2,
                'executionRate': 74,
                'openTasks': 15,
                'overdueTasks': 3,
                'circulationsApproved': 5,
              },
        if (!empty) ...{
          'meetings': [
            for (final (i, (en, arabic)) in const [
              ('Q1 review', 'مراجعة الربع الأول'),
              ('Q2 review', 'مراجعة الربع الثاني'),
            ].indexed)
              {
                'id': 'm${i + 1}',
                'title': ar ? arabic : en,
                'fromDate': '$_year-0${2 + i * 3}-18T10:00:00',
                'status': 5,
                'invited': 5,
                'attended': 5 - i,
              },
            {
              'id': 'm3',
              'title': ar ? 'مراجعة الربع الرابع' : 'Q4 review',
              'fromDate': '$_year-12-20T10:00:00',
              'status': 1,
              'invited': 5,
            },
          ],
          'decisions': [
            {
              'id': 'd1',
              'number': 12,
              'year': _year,
              'statement': ar ? 'اعتماد خطة التدقيق الداخلي.' : 'Approve the internal audit plan.',
              'meetingId': 'm1',
              'meetingTitle': ar ? 'مراجعة الربع الأول' : 'Q1 review',
              'progress': {'tasks': 4, 'completed': 2, 'overdue': 1, 'progress': 50},
            },
            {
              'id': 'd2',
              'number': 13,
              'year': _year,
              'statement': ar ? 'تعيين مدقق خارجي.' : 'Appoint an external auditor.',
              'meetingId': 'm2',
              'meetingTitle': ar ? 'مراجعة الربع الثاني' : 'Q2 review',
            },
          ],
          'circulations': [
            {
              'id': 'x1',
              'number': 3,
              'year': _year,
              'title': ar ? 'اعتماد أتعاب التدقيق' : 'Approve the audit fees',
              'outcome': 0,
            },
          ],
        },
      }),
    );

List<MyMeeting> _mine({bool ar = false}) => [
  for (final (i, (en, arabic)) in const [
    ('Q1 review', 'مراجعة الربع الأول'),
    ('Q2 review', 'مراجعة الربع الثاني'),
    ('Q3 review', 'مراجعة الربع الثالث'),
  ].indexed)
    MyMeeting(id: 'm${i + 1}', title: ar ? arabic : en, date: DateTime(_year, 2 + i * 3, 18), attended: i != 1),
];

Widget _screen({
  bool lead = true,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  ReportTab tab = ReportTab.attendance,
  ComplianceInitial? compliance,
  WorkloadInitial? workload,
  AnnualReportInitial? annual,
  List<MyMeeting>? meetings,
  List<String>? log,
}) {
  final ar = lang == 'ar';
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
    theme: buildDsTheme(brightness, arabic: ar),
    home: ReportsScreen(
      committeeName: ar ? 'لجنة التدقيق' : 'Audit Committee',
      lead: lead,
      initialTab: tab,
      compliance: compliance ?? _attendance(mine: !lead, ar: ar),
      workload: workload ?? _work(mine: !lead, ar: ar),
      annual: lead ? annual ?? _annual(ar: ar) : null,
      myMeetings: meetings ?? (lead ? const [] : _mine(ar: ar)),
      onBack: () => log?.add('back'),
      actions: ReportsActions(
        onYear: (year) => log?.add('year:$year'),
        onRefresh: () async => log?.add('refresh'),
        onMemberTasks: (row) => log?.add('tasks:${row.partyId}'),
        onOpenMeeting: (id) => log?.add('meeting:$id'),
        onOpenCirculation: (id) => log?.add('circulation:$id'),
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
const _tablet = Size(1194, 834);

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
  });

  group('every state fits', () {
    for (final lang in ['en', 'ar']) {
      for (final brightness in Brightness.values) {
        for (final size in [const Size(320, 640), _phone, const Size(834, 1194), _tablet]) {
          testWidgets('$lang ${brightness.name} ${size.width.toInt()}', (tester) async {
            // Tall, so that every row is laid out.
            _size(tester, Size(size.width, 2600));
            final ar = lang == 'ar';
            Future<void> check(Widget screen) async {
              await tester.pumpWidget(screen);
              await tester.pump(const Duration(milliseconds: 400));
              expect(tester.takeException(), isNull);
            }

            for (final tab in ReportTab.values) {
              await check(_screen(lang: lang, brightness: brightness, tab: tab));
              for (final statuses in [CubitStatuses.loading, CubitStatuses.error]) {
                await check(
                  _screen(
                    lang: lang,
                    brightness: brightness,
                    tab: tab,
                    compliance: ComplianceInitial.initial().copyWith(statuses: statuses),
                    workload: WorkloadInitial.initial().copyWith(statuses: statuses),
                    annual: AnnualReportInitial.initial().copyWith(statuses: statuses),
                  ),
                );
              }
              await check(
                _screen(
                  lang: lang,
                  brightness: brightness,
                  tab: tab,
                  compliance: _attendance(ar: ar, rule: false),
                  workload: _work(empty: true),
                  annual: _annual(ar: ar, empty: true),
                ),
              );
            }
            for (final tab in [ReportTab.attendance, ReportTab.workload]) {
              await check(_screen(lead: false, lang: lang, brightness: brightness, tab: tab));
              await check(
                _screen(
                  lead: false,
                  lang: lang,
                  brightness: brightness,
                  tab: tab,
                  compliance: _attendance(mine: true, ar: ar, empty: true),
                  workload: _work(mine: true, empty: true),
                  meetings: const [],
                ),
              );
              await check(
                _screen(
                  lead: false,
                  lang: lang,
                  brightness: brightness,
                  tab: tab,
                  compliance: _attendance(mine: true, ar: ar, myLevel: 2),
                  workload: _work(mine: true, ar: ar, tasksError: 'x'),
                ),
              );
            }
          });
        }
      }
    }
  });

  group('member', () {
    testWidgets('sees their own attendance and the meetings behind it', (tester) async {
      _size(tester, _phone);
      final log = <String>[];
      await tester.pumpWidget(_screen(lead: false, log: log));
      expect(find.text('My reports'), findsOneWidget);
      expect(find.textContaining('4 of 4'), findsOneWidget);
      expect(find.textContaining('within the absence limit'), findsOneWidget);
      expect(find.text('Annual'), findsNothing);
      await _tap(tester, find.text('Q2 review'));
      expect(log, ['meeting:m2']);
    });

    testWidgets('is told when over the limit', (tester) async {
      _size(tester, _phone);
      await tester.pumpWidget(_screen(lead: false, compliance: _attendance(mine: true, myLevel: 2)));
      expect(find.textContaining('over the absence limit'), findsOneWidget);
      expect(find.textContaining('2 in a row'), findsWidgets);
    });

    testWidgets('sees their tasks, overdue ones tagged, and opens the meeting', (tester) async {
      _size(tester, _phone);
      final log = <String>[];
      await tester.pumpWidget(_screen(lead: false, log: log));
      await _tap(tester, find.text('My tasks · 2'));
      expect(find.text('Overdue'), findsOneWidget);
      expect(find.textContaining('Was due'), findsOneWidget);
      await _tap(tester, find.text('Prepare the risk register review'));
      expect(log, ['meeting:m1']);
    });

    testWidgets('no tasks', (tester) async {
      _size(tester, _phone);
      await tester.pumpWidget(
        _screen(lead: false, tab: ReportTab.workload, workload: _work(mine: true, empty: true)),
      );
      expect(find.text('No tasks for you'), findsOneWidget);
    });

    testWidgets('failed tasks can be asked for again', (tester) async {
      _size(tester, _phone);
      final log = <String>[];
      await tester.pumpWidget(
        _screen(
          lead: false,
          tab: ReportTab.workload,
          workload: _work(mine: true, tasksError: 'x'),
          log: log,
        ),
      );
      await _tap(tester, find.text('Try again'));
      expect(log, ['refresh']);
    });

    testWidgets('tablets show both side by side', (tester) async {
      _size(tester, _tablet);
      await tester.pumpWidget(_screen(lead: false));
      expect(find.byType(DsSegmented<ReportTab>), findsNothing);
      expect(find.textContaining('4 of 4'), findsOneWidget);
      expect(find.text('Prepare the risk register review'), findsOneWidget);
    });
  });

  group('lead', () {
    testWidgets('attendance: the average, the one at risk first, and why', (tester) async {
      _size(tester, _phone);
      await tester.pumpWidget(_screen());
      expect(find.text('Committee reports'), findsOneWidget);
      expect(find.text('85%'), findsOneWidget);
      expect(find.textContaining('Ziad Mansour missed 2 of 4 meetings.'), findsOneWidget);
      expect(tester.getTopLeft(find.text('Ziad Mansour')).dy, lessThan(tester.getTopLeft(find.text('Nadia Jaber')).dy));
    });

    testWidgets('no rule: nobody is at risk', (tester) async {
      _size(tester, _phone);
      await tester.pumpWidget(_screen(compliance: _attendance(rule: false)));
      expect(find.textContaining('missed 2 of 4'), findsNothing);
      await tester.scrollUntilVisible(find.text('This committee has no attendance rule.'), 120);
    });

    testWidgets("workload: figures, and a member's tasks", (tester) async {
      _size(tester, _phone);
      final log = <String>[];
      await tester.pumpWidget(_screen(log: log));
      await _tap(tester, find.text('Workload'));
      expect(find.text('15'), findsOneWidget);
      expect(find.text('24'), findsOneWidget);
      expect(find.text('2 overdue'), findsOneWidget);
      await _tap(tester, find.text('Hani Tamimi'));
      expect(log, ['tasks:p2']);
    });

    testWidgets('annual: opens a list, and back returns to the figures', (tester) async {
      _size(tester, _phone);
      final log = <String>[];
      await tester.pumpWidget(_screen(tab: ReportTab.annual, log: log));
      expect(find.text('23'), findsOneWidget);
      expect(find.text('74%'), findsOneWidget);
      await _tap(tester, find.text('Decisions · 2'));
      await _tap(tester, find.text('Approve the internal audit plan.'));
      expect(log, ['meeting:m1']);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text('23'), findsOneWidget);
      await _tap(tester, find.text('Circulations · 1'));
      await _tap(tester, find.text('Approve the audit fees'));
      expect(log.last, 'circulation:x1');
    });

    testWidgets('tablet: attendance by meeting, held ones only', (tester) async {
      _size(tester, _tablet);
      final log = <String>[];
      await tester.pumpWidget(_screen(log: log));
      expect(find.text('Attendance by meeting'), findsOneWidget);
      expect(find.text('Q4 review'), findsNothing);
      await _tap(tester, find.text('Q2 review'));
      expect(log, ['meeting:m2']);
    });

    testWidgets('tablet: the annual cards switch the list below', (tester) async {
      _size(tester, _tablet);
      await tester.pumpWidget(_screen(tab: ReportTab.annual));
      expect(find.text('Approve the internal audit plan.'), findsOneWidget);
      await _tap(tester, find.text('Meetings · 3'));
      expect(find.text('Approve the internal audit plan.'), findsNothing);
      expect(find.text('Q4 review'), findsOneWidget);
    });
  });

  testWidgets('another year is asked for, never a coming one', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_screen(log: log));
    await tester.tap(find.byTooltip('Choose the year'));
    await tester.pumpAndSettle();
    expect(find.text('${_year + 1}'), findsNothing);
    await tester.tap(find.text('${_year - 1}'));
    await tester.pumpAndSettle();
    expect(log, ['year:${_year - 1}']);
  });

  testWidgets("last year's figures never show under another year", (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(
      _screen(
        compliance: _attendance(statuses: CubitStatuses.loading, shownYear: _year - 1),
      ),
    );
    expect(find.byType(DsSkeleton), findsWidgets);
    expect(find.text('85%'), findsNothing);
  });

  testWidgets('a failed report offers a retry', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(
      _screen(
        compliance: ComplianceInitial.initial().copyWith(statuses: CubitStatuses.error),
        log: log,
      ),
    );
    expect(find.text("Attendance isn't available"), findsOneWidget);
    await _tap(tester, find.text('Try again'));
    expect(log, ['refresh']);
  });

  test('my meetings: this committee, held this year, invited to', () {
    Meeting meeting(String id, {String committee = 'c1', int status = 5, int? year, String party = 'me'}) =>
        Meeting.fromJson({
          'id': id,
          'committeeId': committee,
          'title': id,
          'status': status,
          'fromDate': '${year ?? _year}-03-0${id.length}T10:00:00',
          'attendeesList': [
            {'partyId': party, 'hasAttended': true},
          ],
        });
    final list = MyMeeting.of(
      [
        meeting('bb'),
        meeting('a'),
        meeting('x', committee: 'c2'),
        meeting('y', status: 1),
        meeting('z', year: _year - 1),
        meeting('w', party: 'p1'),
      ],
      committeeId: 'c1',
      year: _year,
    );
    expect(list.map((e) => e.id), ['a', 'bb']);
  });
}

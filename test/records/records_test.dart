import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/minutes/bloc/minutes_cubit/minutes_cubit.dart';
import 'package:mms/features/minutes/data/response/minute_approval_response.dart';
import 'package:mms/features/minutes/ui/widgets/records_screen.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Role: 0 member, 1 chair, 2 secretary.
Meeting _meeting({int role = 0, bool published = false, bool minutes = true, bool decisions = true, bool ar = false}) =>
    Meeting.fromJson({
      'id': 'm1',
      'title': ar ? 'الاجتماع الربعي الرابع' : 'Fourth Quarterly Meeting',
      'committeeName': ar ? 'لجنة التدقيق' : 'Audit Committee',
      'status': 5,
      'fromDate': DateTime(2026, 11, 30, 10).toUtc().toIso8601String(),
      'callerMembershipType': role,
      'agendaItems': [
        {'id': 'a1', 'title': 'Last minutes'},
        {'id': 'a2', 'title': 'Financial statements'},
        {'id': 'a3', 'title': 'External auditor'},
      ],
      if (minutes)
        'minutes': {
          'id': 'min1',
          'name': ar ? 'محضر الاجتماع الربعي الرابع' : 'Minutes of the Fourth Quarterly Meeting',
          'status': published ? 1 : 0,
          'media': {'savedPath': 'https://files.test/minutes.pdf'},
        },
      if (decisions)
        'decisions': [
          {
            'id': 'd1',
            'agendaItemId': 'a2',
            'number': 41,
            'year': 2026,
            'statement': ar
                ? 'اعتماد القوائم المالية للربع الثالث 2026 كما قدّمتها الإدارة المالية.'
                : 'Approve the Q3 2026 financial statements as presented by the finance department.',
            'decisionReservations': [
              {
                'id': 'r1',
                'partyId': 'p2',
                'party': {'firstName': 'Omar', 'lastName': 'Saleh'},
                'reason': 'Travel costs need a review',
              },
              {
                'id': 'r2',
                'partyId': 'me',
                'party': {'firstName': 'Lina', 'lastName': 'Hassan'},
                'reason': 'Received too late',
              },
            ],
          },
          {
            'id': 'd2',
            'agendaItemId': 'a3',
            'number': 42,
            'year': 2026,
            'statement': ar ? 'تعيين KPMG مدققاً خارجياً لعام 2027.' : 'Appoint KPMG as the external auditor for 2027.',
          },
          {'id': 'd3', 'isPublished': false, 'statement': ar ? 'قرار غير منشور.' : 'An unpublished decision.'},
        ],
    });

MinutesInitial _state({
  int approved = 5,
  int rejected = 1,
  int pending = 2,
  bool? mine,
  String reason = '',
  bool lead = false,
  bool isFinal = false,
  bool closed = false,
  bool chairLast = false,
  bool chairsTurn = false,
  bool sending = false,
}) => MinutesInitial.initial().copyWith(
  statuses: CubitStatuses.done,
  minuteId: 'min1',
  isLead: lead,
  sending: sending,
  result: MinuteApprovalPath.fromJson({
    'minuteId': 'min1',
    'approvalDeadline': DateTime(2026, 12, 3, 17).toIso8601String(),
    'approvers': 8,
    'approved': approved,
    'rejected': rejected,
    'pending': pending,
    'final': isFinal,
    'closed': closed,
    'chairApprovesLast': chairLast,
    'chairsTurn': chairsTurn,
  }),
  myAnswer: mine == null ? null : MinuteApproval(partyId: 'me', name: '', isApproved: mine, reason: reason),
  approvals: !lead
      ? const []
      : const [
          MinuteApproval(partyId: 'p3', name: 'Ziad Mansour', isApproved: null, reason: ''),
          MinuteApproval(partyId: 'p2', name: 'Omar Saleh', isApproved: false, reason: 'Item 3: add the fee amount'),
          MinuteApproval(partyId: 'p1', name: 'Hani Tamimi', isApproved: true, reason: ''),
        ],
);

Widget _app({
  Meeting? meeting,
  MinutesInitial? minutes,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  String busy = '',
  List<String>? log,
  bool ok = true,
  VoidCallback? onBack,
  Key? key,
}) {
  Future<bool> call(String what) async {
    log?.add(what);
    return ok;
  }

  return MaterialApp(
    key: key ?? UniqueKey(),
    locale: Locale(lang),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    theme: buildDsTheme(brightness, arabic: lang == 'ar'),
    home: RecordsScreen(
      meeting: meeting ?? _meeting(ar: lang == 'ar'),
      minutes: minutes ?? _state(),
      busyDecisionId: busy,
      onBack: onBack ?? () {},
      onRefresh: () async => log?.add('refresh'),
      actions: RecordsActions(
        onApprove: () => call('approve'),
        onReject: (reason) => call('reject:$reason'),
        onReserve: (d, reason) => call('reserve:${d.id}:$reason'),
        onWithdraw: (d) => call('withdraw:${d.id}'),
        onOpenFile: (path) => log?.add('open:$path'),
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

DsButton _button(WidgetTester tester, String label) => tester.widget<DsButton>(find.widgetWithText(DsButton, label));

/// The toast shows [text]; then its timer runs out.
Future<void> _toast(WidgetTester tester, String text) async {
  await tester.pumpAndSettle();
  expect(find.widgetWithText(DsToastBar, text), findsOneWidget);
  await tester.pump(const Duration(seconds: 4));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('records lay out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final ar = lang == 'ar';
          final chair = _meeting(role: 1, ar: ar);
          Widget app({Meeting? meeting, MinutesInitial? minutes, String busy = ''}) =>
              _app(lang: lang, brightness: b, meeting: meeting, minutes: minutes, busy: busy);
          final states = <String, Widget>{
            'review': app(),
            'approved': app(minutes: _state(mine: true)),
            'rejected': app(minutes: _state(mine: false, reason: 'Add the fee')),
            'sending': app(minutes: _state(sending: true)),
            'chair': app(meeting: chair, minutes: _state(lead: true)),
            'chair waits': app(meeting: chair, minutes: _state(lead: true, chairLast: true)),
            'closed': app(minutes: _state(closed: true)),
            'confirmed': app(
              meeting: _meeting(published: true, ar: ar),
              minutes: _state(isFinal: true, approved: 8, rejected: 0, pending: 0),
            ),
            'loading': app(minutes: MinutesInitial.initial().copyWith(statuses: CubitStatuses.loading)),
            'error': app(minutes: MinutesInitial.initial().copyWith(statuses: CubitStatuses.error)),
            'no minutes': app(meeting: _meeting(minutes: false, ar: ar)),
            'no decisions': app(meeting: _meeting(decisions: false, ar: ar)),
            'busy decision': app(busy: 'd1'),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: key);
            for (final tab in ar ? ['القرارات', 'المحضر'] : ['Decisions', 'Minutes']) {
              await tester.tap(find.textContaining(RegExp('^$tab( · [0-9]+)?\$')).first);
              await tester.pump();
              expect(tester.takeException(), isNull, reason: '$key $tab');
            }
          }
        });
      }
    }
  }

  testWidgets('phone: a member approves', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    expect(find.text('5 of 8 approved'), findsOneWidget);
    expect(find.textContaining('Answer by 3 Dec'), findsOneWidget);
    expect(find.textContaining('1 rejected'), findsOneWidget);
    // Members don't see who answered; nothing shows without an API for it.
    expect(find.text("Members' answers"), findsNothing);
    expect(find.text('Approve with a reservation'), findsNothing);

    await tester.tap(find.text('Minutes of the Fourth Quarterly Meeting'));
    expect(log, ['open:https://files.test/minutes.pdf']);
    await tester.tap(find.text('Approve'));
    expect(log.last, 'approve');
    await _toast(tester, 'You approved the minutes');
  });

  testWidgets('phone: a member rejects with a reason', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    expect(_button(tester, 'Send rejection').onPressed, isNull);
    await tester.enterText(find.byType(TextFormField), '  Item 3 misses the fee ');
    await tester.pump();
    await tester.tap(find.text('Send rejection'));
    await _toast(tester, 'Your rejection was sent');
    expect(log, ['reject:Item 3 misses the fee']);
  });

  testWidgets('phone: a refused answer shows no confirmation', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(ok: false));
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    expect(find.byType(DsToastBar), findsNothing);
  });

  testWidgets('phone: changing the answer', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(minutes: _state(mine: true)));
    expect(find.widgetWithText(DsPill, 'You approved the minutes'), findsOneWidget);
    expect(find.text('Approve'), findsNothing);
    await tester.tap(find.text('Change my answer'));
    await tester.pump();
    // Only the other answer can be picked.
    expect(_button(tester, 'Approve').onPressed, isNull);
    expect(_button(tester, 'Reject').onPressed, isNotNull);
  });

  testWidgets('phone: the chair sees the answers and waits for the others', (tester) async {
    _size(tester, _phone);
    final chair = _meeting(role: 1);
    await tester.pumpWidget(_app(meeting: chair, minutes: _state(lead: true, chairLast: true)));
    expect(find.text('Omar Saleh'), findsOneWidget);
    expect(find.text('Item 3: add the fee amount'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Waiting'), findsOneWidget);
    expect(_button(tester, 'Approve').onPressed, isNull);
    expect(_button(tester, 'Reject').onPressed, isNotNull);
    expect(find.text('Confirm minutes'), findsNothing);

    await tester.pumpWidget(
      _app(
        meeting: chair,
        minutes: _state(lead: true, chairLast: true, chairsTurn: true),
      ),
    );
    expect(_button(tester, 'Approve').onPressed, isNotNull);
  });

  testWidgets('phone: the secretary and late members have no answer bar', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(role: 2), minutes: _state(lead: true)));
    expect(find.byType(DsBottomBar), findsNothing);
    await tester.pumpWidget(_app(minutes: _state(closed: true)));
    expect(find.byType(DsBottomBar), findsNothing);
    expect(find.text('The deadline for answering has passed.'), findsOneWidget);
  });

  testWidgets('phone: confirmed minutes can be downloaded', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(
      _app(
        log: log,
        meeting: _meeting(published: true),
        minutes: _state(isFinal: true, approved: 8),
      ),
    );
    expect(find.widgetWithText(DsPill, 'Minutes confirmed'), findsOneWidget);
    await tester.tap(find.text('Download the minutes'));
    expect(log, ['open:https://files.test/minutes.pdf']);
  });

  testWidgets('phone: the approvals fail to load', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(
      _app(
        log: log,
        minutes: MinutesInitial.initial().copyWith(statuses: CubitStatuses.error),
      ),
    );
    await tester.tap(find.text('Retry'));
    expect(log, ['refresh']);
  });

  testWidgets('phone: a member reserves on a decision and withdraws', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    await tester.tap(find.text('Decisions · 2'));
    await tester.pump();
    expect(find.text('An unpublished decision.'), findsNothing);
    expect(find.widgetWithText(DsTag, '2 reservations'), findsOneWidget);
    expect(find.text('Your reservation: Received too late'), findsOneWidget);
    // Others' reservations are for the chair and the secretary.
    expect(find.text('Omar Saleh'), findsNothing);

    await tester.tap(find.text('Reserve on this decision'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'One offer only');
    await tester.pump();
    await tester.tap(find.text('Send reservation'));
    await _toast(tester, 'Your reservation was recorded');

    await tester.tap(find.text('Withdraw reservation'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(DsButton, 'Withdraw reservation'));
    await _toast(tester, 'Your reservation was withdrawn');
    expect(log, ['reserve:d2:One offer only', 'withdraw:d1']);
  });

  testWidgets('phone: the chair sees who reserved and unpublished decisions', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(role: 1), minutes: _state(lead: true)));
    await tester.tap(find.text('Decisions · 3'));
    await tester.pump();
    expect(find.text('Omar Saleh'), findsOneWidget);
    expect(find.text('Travel costs need a review'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Unpublished'), findsOneWidget);
    expect(find.text('Reserve on this decision'), findsNothing);
  });

  testWidgets('tablet: the approvals sit beside the minutes', (tester) async {
    _size(tester, _tablet);
    final log = <String>[];
    var back = 0;
    await tester.pumpWidget(
      _app(
        log: log,
        meeting: _meeting(role: 1),
        minutes: _state(lead: true),
        onBack: () => back++,
      ),
    );
    expect(find.text('5 of 8'), findsOneWidget);
    expect(find.text('Hani Tamimi'), findsOneWidget);
    await tester.tap(find.text('Approve'));
    expect(log, ['approve']);
    await _toast(tester, 'You approved the minutes');
    // The answers stay while the decisions show.
    await tester.tap(find.text('Decisions · 3'));
    await tester.pump();
    expect(find.text('5 of 8'), findsOneWidget);
    await tester.tap(find.byType(DsBackButton));
    expect(back, 1);
  });

  testWidgets('arabic: plurals of reservations', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(lang: 'ar'));
    expect(find.text('وافق 5 من 8'), findsOneWidget);
    await tester.tap(find.text('القرارات · 2'));
    await tester.pump();
    expect(find.text('تحفّظان'), findsOneWidget);
  });
}

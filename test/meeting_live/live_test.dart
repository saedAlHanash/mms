import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/meeting_live/bloc/meeting_live_cubit/meeting_live_cubit.dart';
import 'package:mms/features/meeting_live/data/response/meeting_live_response.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_screen.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _agenda = [
  'Approve last meeting’s minutes',
  'Q3 financial statements review',
  'External auditor appointment',
  'Internal audit plan 2027',
  'Risk register update',
  'Compliance report',
  'Any other business',
];

/// The running meeting, started 38 minutes ago. Role: 0 member, 1 chair, 2 secretary.
Meeting _meeting({int role = 0, bool openVote = false}) => Meeting.fromJson({
  'id': 'm1',
  'title': 'Fourth Quarterly Meeting',
  'committeeId': 'c1',
  'committeeName': 'Audit Committee',
  'fromDate': DateTime.now().subtract(const Duration(minutes: 38)).toUtc().toIso8601String(),
  'toDate': DateTime.now().add(const Duration(minutes: 82)).toUtc().toIso8601String(),
  'status': 4,
  'mode': 2,
  'callerMembershipType': role,
  'polls': [
    if (openVote) {'id': 'v1', 'meetingId': 'm1', 'topic': 'Approve the Q3 financial statements', 'status': 1},
  ],
});

Map<String, dynamic> _item(int i, {bool running = true}) => {
  'id': 'g$i',
  'title': _agenda[i],
  'timer': {'allottedSeconds': 900, 'elapsedSeconds': 522, 'running': running, 'remainingSeconds': 378},
};

Map<String, dynamic> _speaker(String id, String party, String name, {int state = 0, int kind = 0}) => {
  'id': id,
  'partyId': party,
  'name': name,
  'kind': kind,
  'state': state,
  'limitSeconds': 900,
  'remainingSeconds': 378,
};

/// The live state: [me] is 'waiting' (2nd in line), 'speaking' or null.
MeetingLiveState _live({bool lead = false, String? me, bool speaker = true, bool queue = true, bool running = true}) {
  final waiting = [
    if (queue) _speaker('r1', 'p5', 'Maya Azar', kind: 1),
    if (me == 'waiting') _speaker('r9', 'me', 'Lina Hassan'),
    if (queue) _speaker('r2', 'p2', 'Hani Tamimi'),
  ];
  return MeetingLiveState.fromJson({
    'meetingId': 'm1',
    'title': 'Fourth Quarterly Meeting',
    'status': 4,
    'canControl': lead,
    'currentItem': _item(1, running: running),
    'nextItem': _item(2),
    'items': [for (var i = 0; i < _agenda.length; i++) _item(i)],
    'quorum': {'base': 9, 'present': 7, 'required': 5, 'met': true, 'hasRule': true, 'chairPresent': true},
    'speakerLimitSeconds': 900,
    'speaking': me == 'speaking'
        ? _speaker('r9', 'me', 'Lina Hassan', state: 1)
        : speaker
        ? _speaker('r0', 'p3', 'Omar Saleh', state: 1)
        : null,
    'waiting': waiting,
    'myRequest': me == 'waiting'
        ? _speaker('r9', 'me', 'Lina Hassan')
        : me == 'speaking'
        ? _speaker('r9', 'me', 'Lina Hassan', state: 1)
        : null,
  });
}

/// Records what the screen asked for instead of calling the API.
class _Live extends MeetingLiveCubit {
  _Live(MeetingLiveState? live, {bool error = false}) {
    if (live != null) emit(state.copyWith(result: live, statuses: CubitStatuses.done, fetchedAt: DateTime.now()));
    if (error) emit(state.copyWith(statuses: CubitStatuses.error));
  }

  final calls = <String>[];

  @override
  Future<void> requestFloor({required bool pointOfOrder}) async => calls.add('floor:$pointOfOrder');

  @override
  Future<void> withdrawFloor() async => calls.add('withdraw');

  @override
  Future<void> setTimer(LiveTimerAction action, {int seconds = 0}) async => calls.add('timer:${action.name}:$seconds');

  @override
  Future<void> setCurrentItem(String? agendaItemId) async => calls.add('item:$agendaItemId');

  @override
  Future<void> giveFloor(String requestId) async => calls.add('give:$requestId');

  @override
  Future<void> skipSpeaker(String requestId) async => calls.add('skip:$requestId');

  @override
  Future<void> setSpeakerLimit(int seconds) async => calls.add('limit:$seconds');
}

Widget _app(
  _Live cubit, {
  Meeting? meeting,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  LiveActions? actions,
  bool offline = false,
  bool checkIn = false,
  String? voteTopic,
  Widget? callPane,
}) => MaterialApp(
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
  home: BlocProvider<MeetingLiveCubit>.value(
    value: cubit,
    child: LiveScreen(
      meeting: meeting ?? _meeting(),
      actions: actions ?? LiveActions(onBack: () {}, onVotes: () {}, onOpenCall: () {}),
      offline: offline,
      checkIn: checkIn,
      voteTopic: voteTopic,
      callPane: callPane,
    ),
  ),
);

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// The clocks tick forever, so sheets are given time instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

const _phone = Size(390, 844);
const _tablet = Size(1194, 834);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('live lays out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final states = <String, Widget>{
            'member': _app(_Live(_live()), lang: lang, brightness: b, meeting: _meeting(openVote: true)),
            'queued': _app(
              _Live(_live(me: 'waiting')),
              lang: lang,
              brightness: b,
            ),
            'speaking': _app(
              _Live(_live(me: 'speaking')),
              lang: lang,
              brightness: b,
            ),
            'chair': _app(_Live(_live(lead: true)), lang: lang, brightness: b, meeting: _meeting(role: 1)),
            'nobody': _app(_Live(_live(speaker: false, queue: false)), lang: lang, brightness: b),
            'notes': _app(_Live(_live()), lang: lang, brightness: b, offline: true, checkIn: true, voteTopic: 'X'),
            'loading': _app(_Live(null), lang: lang, brightness: b),
            'error': _app(_Live(null, error: true), lang: lang, brightness: b),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: key);
          }
        });
      }
    }
  }

  testWidgets('phone: a member asks to speak or raises a point of order', (tester) async {
    _size(tester, _phone);
    final cubit = _Live(_live());
    await tester.pumpWidget(_app(cubit));
    expect(find.text('Fourth Quarterly Meeting'), findsOneWidget);
    expect(find.text('7 of 9 present · quorum met'), findsOneWidget);
    expect(find.text('Live · 38 min'), findsOneWidget);
    expect(find.text('Item 2 of 7'), findsOneWidget);
    expect(find.text('Q3 financial statements review'), findsOneWidget);
    expect(find.text('Omar Saleh'), findsOneWidget);
    expect(find.text('Speaking now'), findsOneWidget);
    expect(find.text('3 · External auditor appointment'), findsOneWidget);
    // Leads only.
    expect(find.text('Give floor'), findsNothing);
    expect(find.text('Next item'), findsNothing);
    expect(find.text('Open a vote'), findsNothing);

    await tester.tap(find.text('Ask to speak'));
    await tester.tap(find.text('Point of order'));
    expect(cubit.calls, ['floor:false', 'floor:true']);
  });

  testWidgets('phone: in line, then with the floor (no "Done speaking")', (tester) async {
    _size(tester, _phone);
    final cubit = _Live(_live(me: 'waiting'));
    await tester.pumpWidget(_app(cubit));
    expect(find.text('You’re 2nd in line'), findsOneWidget);
    expect(find.text('We’ll let you know when it’s your turn'), findsOneWidget);
    expect(find.text('Ask to speak'), findsNothing);
    await tester.tap(find.text('Cancel'));
    expect(cubit.calls, ['withdraw']);

    await tester.pumpWidget(_app(_Live(_live(me: 'speaking'))));
    expect(find.text('You'), findsOneWidget);
    expect(find.text('You have the floor'), findsNWidgets(2));
    expect(find.text('Time left for you'), findsOneWidget);
    expect(find.text('Done speaking'), findsNothing);
    expect(find.text('Ask to speak'), findsNothing);
  });

  testWidgets('phone: the open vote and the notes', (tester) async {
    _size(tester, _phone);
    var votes = 0;
    var retry = 0;
    var checkIn = 0;
    await tester.pumpWidget(
      _app(
        _Live(_live()),
        meeting: _meeting(openVote: true),
        offline: true,
        checkIn: true,
        actions: LiveActions(
          onBack: () {},
          onVotes: () => votes++,
          onRetry: () => retry++,
          onCheckIn: () => checkIn++,
        ),
      ),
    );
    expect(find.text('Live updates stopped'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retry, 1);
    expect(find.text('You haven’t checked in to the hall'), findsOneWidget);
    await tester.tap(find.text('Check in'));
    expect(checkIn, 1);
    expect(find.text('Vote open'), findsOneWidget);
    expect(find.text('Approve the Q3 financial statements'), findsOneWidget);
    await tester.ensureVisible(find.text('Vote now'));
    await tester.pump();
    await tester.tap(find.text('Vote now'));
    expect(votes, 1);
  });

  testWidgets('phone: the chair gives the floor, pauses and moves on', (tester) async {
    _size(tester, _phone);
    final cubit = _Live(_live(lead: true));
    await tester.pumpWidget(_app(cubit, meeting: _meeting(role: 1)));
    expect(find.text('Waiting to speak · 2'), findsOneWidget);
    expect(find.text('Maya Azar'), findsOneWidget);
    expect(find.text('Ask to speak'), findsNothing);
    expect(find.text('Open a vote'), findsNothing);

    await tester.tap(find.text('Give floor').first);
    await tester.tap(find.text('Pause'));
    await tester.tap(find.text('Next item'));
    expect(cubit.calls, ['give:r1', 'timer:pause:0', 'item:g2']);

    // A paused item resumes.
    await tester.pumpWidget(_app(_Live(_live(lead: true, running: false)), meeting: _meeting(role: 1)));
    expect(find.text('Resume'), findsOneWidget);
  });

  testWidgets('phone: the chair\'s other controls and a row\'s actions', (tester) async {
    _size(tester, _phone);
    final cubit = _Live(_live(lead: true));
    await tester.pumpWidget(_app(cubit, meeting: _meeting(role: 1)));
    await tester.tap(find.byTooltip('Chair controls'));
    await _settle(tester);
    expect(find.text('Choose the item on screen'), findsOneWidget);
    expect(find.text('End this speaker\'s turn'), findsOneWidget);
    await tester.tap(find.text('Add 1 minute'));
    await _settle(tester);
    expect(cubit.calls, ['timer:addTime:60']);

    await tester.tap(find.byTooltip('Chair controls'));
    await _settle(tester);
    await tester.tap(find.text('Time for each speaker'));
    await _settle(tester);
    await tester.tap(find.text('5 min'));
    await _settle(tester);
    expect(cubit.calls.last, 'limit:300');

    await tester.tap(find.text('Hani Tamimi'));
    await _settle(tester);
    await tester.tap(find.text('Skip for now'));
    await _settle(tester);
    expect(cubit.calls.last, 'skip:r2');
  });

  testWidgets('phone: back and the video call', (tester) async {
    _size(tester, _phone);
    var back = 0;
    var call = 0;
    await tester.pumpWidget(
      _app(
        _Live(_live()),
        actions: LiveActions(onBack: () => back++, onOpenCall: () => call++),
      ),
    );
    await tester.tap(find.byTooltip('Video call'));
    expect(call, 1);
    await tester.tap(find.byType(DsBackButton));
    expect(back, 1);
  });

  testWidgets('tablet: the agenda, the actions and the call pane', (tester) async {
    _size(tester, _tablet);
    final cubit = _Live(_live());
    await tester.pumpWidget(_app(cubit, meeting: _meeting(openVote: true), callPane: const Text('call pane')));
    expect(find.text('Agenda'), findsOneWidget);
    expect(find.text('1 · Approve last meeting’s minutes'), findsOneWidget);
    expect(find.text('call pane'), findsOneWidget);
    expect(find.text('Vote now'), findsOneWidget);
    await tester.tap(find.text('Ask to speak'));
    expect(cubit.calls, ['floor:false']);
    // In the room only: no call.
    await tester.pumpWidget(_app(_Live(_live())));
    expect(find.text('This meeting is in the room only'), findsOneWidget);
  });

  testWidgets('arabic: the live screen', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(_Live(_live(me: 'waiting')), lang: 'ar'));
    expect(find.text('البند 2 من 7'), findsOneWidget);
    expect(find.text('يتحدث الآن'), findsOneWidget);
    expect(find.text('دورك الثاني'), findsOneWidget);
    expect(find.text('مباشر · 38 د'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

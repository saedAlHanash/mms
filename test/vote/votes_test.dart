import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/poll/bloc/option_voters_cubit/option_voters_cubit.dart';
import 'package:mms/features/poll/data/response/option_voter_response.dart';
import 'package:mms/features/vote/ui/widgets/votes_screen.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _at(int day, int h, [int m = 0]) => DateTime(2026, 11, day, h, m).toUtc().toIso8601String();

/// For / against / abstain; [voters] are the party ids behind each.
List<Map<String, dynamic>> _options(String id, {List<List<String>> voters = const [[], [], []], bool ar = false}) => [
  for (final (i, name) in (ar ? ['موافق', 'غير موافق', 'ممتنع'] : ['For', 'Against', 'Abstain']).indexed)
    {
      'id': '$id-$i',
      'option': name,
      'kind': i + 1,
      'voters': [
        for (final p in voters[i]) {'id': 'vote-$p', 'partyId': p, 'name': p},
      ],
    },
];

Map<String, dynamic> _result(String id, String topic, List<int> counts, int? outcome, {bool ar = false}) => {
  'id': id,
  'topic': topic,
  'isResultPublished': true,
  'totalVotes': counts.fold(0, (a, b) => a + b),
  'voteResults': [
    for (final (i, n) in counts.indexed)
      {
        'optionId': '$id-$i',
        'option': (ar ? ['موافق', 'غير موافق', 'ممتنع'] : ['For', 'Against', 'Abstain'])[i],
        'voteCount': n,
      },
  ],
  if (outcome != null) 'outcome': {'outcome': outcome, 'decidedByChair': false},
};

/// Role: 0 member, 1 chair, 2 secretary. [myVote] is the option the user chose in v1.
Meeting _meeting({int role = 0, int? myVote, bool empty = false, bool ar = false}) => Meeting.fromJson({
  'id': 'm1',
  'title': ar ? 'الاجتماع الربعي الرابع' : 'Fourth Quarterly Meeting',
  'committeeName': 'Audit Committee',
  'status': 4,
  'callerMembershipType': role,
  if (!empty)
    'polls': [
      {
        'id': 'v3',
        'meetingId': 'm1',
        'topic': ar ? 'تعيين KPMG مدققاً خارجياً' : 'Appoint KPMG as external auditor',
        'status': 2,
        'date': _at(30, 9),
        'isResultPublished': true,
        'options': _options(
          'v3',
          voters: [
            ['me', 'p1'],
            ['p2'],
            [],
          ],
          ar: ar,
        ),
      },
      {
        'id': 'v1',
        'meetingId': 'm1',
        'topic': ar ? 'اعتماد القوائم المالية للربع الثالث؟' : 'Approve the Q3 financial statements?',
        'status': 1,
        'date': _at(30, 10, 20),
        'options': _options(
          'v1',
          voters: [
            ['p1', 'p2', if (myVote == 0) 'me'],
            ['p3', if (myVote == 1) 'me'],
            [],
          ],
          ar: ar,
        ),
      },
      {
        'id': 'v2',
        'meetingId': 'm1',
        'topic': ar ? 'اعتماد خطة التوظيف 2027؟' : 'Approve the 2027 hiring plan?',
        'status': 0,
        'options': _options('v2', ar: ar),
      },
      {
        'id': 'v4',
        'meetingId': 'm1',
        'topic': ar ? 'نقل الاجتماع القادم عن بعد' : 'Move the next meeting online',
        'status': 2,
        'date': _at(12, 9),
        'options': _options(
          'v4',
          voters: [
            ['p1'],
            ['p2'],
            [],
          ],
          ar: ar,
        ),
      },
    ],
  if (!empty)
    'pollResults': [
      _result('v3', ar ? 'تعيين KPMG مدققاً خارجياً' : 'Appoint KPMG as external auditor', [5, 1, 1], 0, ar: ar),
      _result('v9', ar ? 'تأجيل خطة المخاطر' : 'Postpone the risk plan', [2, 5, 0], 1, ar: ar),
    ],
});

class _Voters extends OptionVotersCubit {
  _Voters(this.data, {this.fail = false});

  final Map<String, List<OptionVoter>> data;
  final bool fail;

  @override
  Future<void> getData(List<String> optionIds) async => emit(
    fail
        ? state.copyWith(statuses: CubitStatuses.error, error: 'No connection')
        : state.copyWith(statuses: CubitStatuses.done, result: data),
  );
}

const _voters = {
  'v3-0': [
    OptionVoter(partyId: 'p1', name: 'Nadia Jaber', reason: ''),
    OptionVoter(partyId: 'me', name: 'Lina Hassan', reason: ''),
  ],
  'v3-1': [OptionVoter(partyId: 'p2', name: 'Omar Saleh', reason: 'The fees are too high')],
  'v3-2': [OptionVoter(partyId: 'p3', name: 'Fadi Karam', reason: '')],
};

Widget _app({
  Meeting? meeting,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  String? initialId,
  String? sending,
  bool loading = false,
  bool votersFail = false,
  void Function(String poll, String option, String? reason)? onVote,
  VoidCallback? onBack,
  Key? key,
}) => MaterialApp(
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
  home: VotesScreen(
    meeting: meeting ?? _meeting(ar: lang == 'ar'),
    loading: loading,
    initialId: initialId,
    sendingPollId: sending,
    createVoters: () => _Voters(_voters, fail: votersFail),
    onVote: (p, o, r) => onVote?.call(p.id, o.id, r),
    onBack: onBack ?? () {},
  ),
);

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

const _phone = Size(390, 844);
const _tablet = Size(1194, 834);

bool _enabled(WidgetTester tester, String label) =>
    tester.widget<DsButton>(find.widgetWithText(DsButton, label)).onPressed != null;

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('votes lay out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final ar = lang == 'ar';
          final lead = _meeting(role: 1, ar: ar);
          final states = <String, Widget>{
            'list': _app(lang: lang, brightness: b),
            'lead': _app(lang: lang, brightness: b, meeting: lead),
            'empty': _app(lang: lang, brightness: b, meeting: _meeting(empty: true)),
            'loading': _app(lang: lang, brightness: b, meeting: Meeting.fromJson({}), loading: true),
            'vote': _app(lang: lang, brightness: b, initialId: 'v1'),
            'voted': _app(
              lang: lang,
              brightness: b,
              initialId: 'v1',
              meeting: _meeting(myVote: 1, ar: ar),
            ),
            'sending': _app(lang: lang, brightness: b, initialId: 'v1', sending: 'v1'),
            'draft': _app(lang: lang, brightness: b, initialId: 'v2', meeting: lead),
            'result': _app(lang: lang, brightness: b, initialId: 'v3'),
            'unpublished': _app(lang: lang, brightness: b, initialId: 'v4', meeting: lead),
            'result only': _app(lang: lang, brightness: b, initialId: 'v9'),
            'voters fail': _app(lang: lang, brightness: b, initialId: 'v3', votersFail: true),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: key);
            final who = find.widgetWithText(DsButton, ar ? 'من صوّت' : 'Who voted');
            if (who.evaluate().isEmpty) continue;
            await tester.tap(who);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: '$key who');
          }
        });
      }
    }
  }

  testWidgets('phone: the list for a member', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    expect(find.text('Open now'), findsOneWidget);
    expect(find.text('Closed'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Vote'), findsOneWidget);
    expect(find.textContaining('3 people voted'), findsOneWidget);
    expect(find.textContaining('Not passed'), findsOneWidget);
    expect(find.textContaining('Result not published yet'), findsOneWidget);
    // Drafts are for the chair and the secretary; nothing opens a vote.
    expect(find.text('Drafts'), findsNothing);
    expect(find.text('New vote'), findsNothing);

    await tester.pumpWidget(_app(meeting: _meeting(role: 1)));
    expect(find.text('Drafts'), findsOneWidget);
    expect(find.text('Approve the 2027 hiring plan?'), findsOneWidget);
    expect(find.text('New vote'), findsNothing);

    await tester.pumpWidget(_app(meeting: _meeting(myVote: 0)));
    expect(find.widgetWithText(DsTag, 'Voted'), findsOneWidget);
  });

  testWidgets('phone: voting for, then against with a reason', (tester) async {
    _size(tester, _phone);
    final sent = <(String, String, String?)>[];
    await tester.pumpWidget(_app(onVote: (p, o, r) => sent.add((p, o, r))));
    await tester.tap(find.text('Approve the Q3 financial statements?'));
    await tester.pump();
    expect(_enabled(tester, 'Submit vote'), isFalse);

    await tester.tap(find.text('For'));
    await tester.pump();
    expect(find.byType(DsTextArea), findsNothing);
    await tester.tap(find.text('Submit vote'));
    expect(sent.last, ('v1', 'v1-0', null));

    await tester.tap(find.text('Against'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), '  Numbers are missing ');
    await tester.tap(find.text('Submit vote'));
    expect(sent.last, ('v1', 'v1-1', 'Numbers are missing'));

    // A reason typed for Against isn't sent with For.
    await tester.tap(find.text('For'));
    await tester.pump();
    await tester.tap(find.text('Submit vote'));
    expect(sent.last, ('v1', 'v1-0', null));
  });

  testWidgets('phone: the vote is recorded and can be changed', (tester) async {
    _size(tester, _phone);
    const key = ValueKey('same');
    final sent = <String>[];
    await tester.pumpWidget(_app(key: key, initialId: 'v1'));
    await tester.tap(find.text('For'));
    await tester.pump();
    expect(_enabled(tester, 'Submit vote'), isTrue);

    // The meeting comes back with the vote in it.
    await tester.pumpWidget(
      _app(key: key, initialId: 'v1', meeting: _meeting(myVote: 0), onVote: (p, o, r) => sent.add(o)),
    );
    await tester.pump();
    expect(find.text('Your vote is recorded'), findsOneWidget);
    expect(find.text('Submit vote'), findsNothing);
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text('Abstain'));
    await tester.pump();
    await tester.tap(find.text('Change vote'));
    expect(sent, ['v1-2']);
  });

  testWidgets('phone: while the vote is sent nothing can be tapped', (tester) async {
    _size(tester, _phone);
    const key = ValueKey('same');
    final sent = <String>[];
    void vote(String p, String o, String? r) => sent.add(o);
    await tester.pumpWidget(_app(key: key, initialId: 'v1', onVote: vote));
    await tester.tap(find.text('For'));
    await tester.pump();
    await tester.pumpWidget(_app(key: key, initialId: 'v1', sending: 'v1', onVote: vote));
    await tester.pump();
    expect(tester.widget<DsButton>(find.byType(DsButton)).onPressed, isNull);
    expect(tester.widgetList<DsOption>(find.byType(DsOption)).every((o) => o.onTap == null), isTrue);
    expect(sent, isEmpty);
  });

  testWidgets('phone: the result, who voted and back', (tester) async {
    _size(tester, _phone);
    var left = 0;
    await tester.pumpWidget(_app(onBack: () => left++));
    await tester.tap(find.text('Appoint KPMG as external auditor'));
    await tester.pump();
    expect(find.widgetWithText(DsPill, 'Passed'), findsOneWidget);
    expect(find.textContaining('You voted For'), findsOneWidget);
    expect(tester.widgetList<DsResultBar>(find.byType(DsResultBar)).map((e) => e.count), ['5', '1', '1']);
    expect(find.text('7 people voted'), findsOneWidget);

    await tester.tap(find.text('Who voted'));
    await tester.pump();
    expect(find.text('Lina Hassan (you)'), findsOneWidget);
    expect(find.text('The fees are too high'), findsOneWidget);
    await tester.tap(find.text('Back to result'));
    await tester.pump();
    expect(find.byType(DsResultBar), findsNWidgets(3));

    // The system back goes to the list, "Back to meeting" leaves.
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text('Open now'), findsOneWidget);
    expect(left, 0);
    await tester.tap(find.text('Appoint KPMG as external auditor'));
    await tester.pump();
    await tester.tap(find.text('Back to meeting'));
    expect(left, 1);
  });

  testWidgets('phone: "Back to meeting" pops the page from inside a vote', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: buildDsTheme(Brightness.light, arabic: false),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    VotesScreen(meeting: _meeting(), onVote: (_, _, _) {}, createVoters: () => _Voters(_voters)),
              ),
            ),
            child: const Text('meeting'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('meeting'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Appoint KPMG as external auditor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to meeting'));
    await tester.pumpAndSettle();
    expect(find.text('meeting'), findsOneWidget);
    expect(find.byType(VotesScreen), findsNothing);
  });

  testWidgets('who voted before the result is published: leads only', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(initialId: 'v4'));
    expect(find.text('Voting ended'), findsOneWidget);
    expect(find.byType(DsResultBar), findsNothing);
    expect(find.text('Who voted'), findsNothing);

    await tester.pumpWidget(_app(initialId: 'v4', meeting: _meeting(role: 2)));
    expect(find.byType(DsResultBar), findsNothing);
    await tester.tap(find.text('Who voted'));
    await tester.pump();
    expect(find.text('Only the chair and the secretary can see this for now'), findsOneWidget);
  });

  testWidgets('tablet: the vote waiting for me is open beside the list', (tester) async {
    _size(tester, _tablet);
    final sent = <String>[];
    await tester.pumpWidget(_app(onVote: (p, o, r) => sent.add(o)));
    expect(find.text('Approve the Q3 financial statements?'), findsNWidgets(2));
    await tester.tap(find.text('For'));
    await tester.pump();
    await tester.tap(find.text('Submit vote'));
    expect(sent, ['v1-0']);

    await tester.tap(find.text('Appoint KPMG as external auditor'));
    await tester.pump();
    await tester.pump();
    expect(find.byType(DsResultBar), findsNWidgets(3));
    expect(find.text('Omar Saleh'), findsOneWidget);
    expect(find.text('Submit vote'), findsNothing);
  });

  testWidgets('arabic: a vote', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(lang: 'ar'));
    expect(find.text('مفتوحة الآن'), findsOneWidget);
    expect(find.textContaining('صوّت 3 أشخاص'), findsOneWidget);
    await tester.tap(find.text('اعتماد القوائم المالية للربع الثالث؟'));
    await tester.pump();
    expect(find.text('إرسال الصوت'), findsOneWidget);
  });
}

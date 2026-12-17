import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/sub_committee/bloc/recommendations_cubit/recommendations_cubit.dart';
import 'package:mms/features/sub_committee/data/response/sub_committee_response.dart';
import 'package:mms/features/sub_committee/ui/widgets/recommendations_screen.dart';
import 'package:mms/generated/l10n.dart';

/// State: 0 pending, 1 approved, 2 rejected, 3 withdrawn.
Recommendation _rec(String id, {required bool received, int state = 0, String note = '', bool ar = false}) =>
    Recommendation.fromJson({
      'id': id,
      'committeeId': received ? 'sub' : 'c1',
      'committeeName': received ? (ar ? 'لجنة المخاطر' : 'Risk Committee') : (ar ? 'لجنة التدقيق' : 'Audit Committee'),
      'parentCommitteeId': received ? 'c1' : 'board',
      'parentCommitteeName': received ? 'Audit Committee' : (ar ? 'مجلس الإدارة' : 'Board of Directors'),
      'title': ar ? 'توصية $id' : 'Title $id',
      'body': ar
          ? 'ارتفعت مصاريف السفر 38% هذا العام. نوصي بمراجعة السياسة.'
          : 'Travel costs rose 38% this year. We recommend a review of the policy.',
      'state': state,
      'raisedByName': 'Omar Saleh',
      'raisedAt': DateTime(2026, 12, 2).toIso8601String(),
      if (state == 1 || state == 2) ...{
        'respondedByName': 'Nadia Jaber',
        'respondedAt': DateTime(2026, 12, 5).toIso8601String(),
        'responseNote': note,
      },
    });

CommitteeTree _tree({bool parent = true, bool ar = false}) => CommitteeTree.fromJson({
  'committeeId': 'c1',
  'name': ar ? 'لجنة التدقيق' : 'Audit Committee',
  if (parent) 'parentId': 'board',
  'ancestors': [
    if (parent) {'id': 'board', 'name': ar ? 'مجلس الإدارة' : 'Board of Directors'},
  ],
  'children': [
    {'id': 'sub', 'name': ar ? 'لجنة المخاطر' : 'Risk Committee'},
  ],
});

RecommendationsInitial _state({
  List<Recommendation>? items,
  bool parent = true,
  bool sending = false,
  String busy = '',
  bool ar = false,
}) => RecommendationsInitial.initial().copyWith(
  statuses: CubitStatuses.done,
  committeeId: 'c1',
  tree: _tree(parent: parent, ar: ar),
  sending: sending,
  busyId: busy,
  result:
      items ??
      [
        _rec('r1', received: true, ar: ar),
        _rec('r2', received: true, state: 1, note: 'Agreed from January', ar: ar),
        _rec('s1', received: false, ar: ar),
        _rec('s2', received: false, state: 2, note: 'Not this year', ar: ar),
        _rec('s3', received: false, state: 3, ar: ar),
      ],
);

RecommendationsInitial _blank(CubitStatuses statuses, [String error = '']) =>
    RecommendationsInitial.initial().copyWith(statuses: statuses, error: error);

Widget _app({
  RecommendationsInitial? state,
  bool isLead = true,
  String lang = 'en',
  Brightness brightness = Brightness.light,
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
    home: RecommendationsScreen(
      state: state ?? _state(ar: lang == 'ar'),
      isLead: isLead,
      onRefresh: () async => log?.add('refresh'),
      onBack: onBack ?? () {},
      actions: RecommendationsActions(
        onRaise: (title, body) => call('raise:$title:$body'),
        onRespond: (r, {required accept, required note}) => call('answer:${r.id}:$accept:$note'),
        onWithdraw: (r) => call('withdraw:${r.id}'),
        onOpenCommittee: (id) => log?.add('committee:$id'),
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
  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('recommendations lay out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final ar = lang == 'ar';
          final tabs = ar ? ['المرفوعة', 'الواردة'] : ['Raised', 'Received'];
          Finder tab(String name) => find.textContaining(RegExp('^$name( · [0-9]+)?\$')).first;
          Widget app({RecommendationsInitial? state, bool isLead = true}) =>
              _app(lang: lang, brightness: b, state: state, isLead: isLead);
          final states = <String, Widget>{
            'lead': app(),
            'member': app(isLead: false),
            'empty': app(
              state: _state(items: const [], ar: ar),
            ),
            'no parent': app(
              state: _state(parent: false, ar: ar),
            ),
            'loading': app(state: _blank(CubitStatuses.loading)),
            'error': app(state: _blank(CubitStatuses.error, 'No connection')),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: key);
            for (final name in tabs) {
              await tester.tap(tab(name));
              await tester.pump();
              expect(tester.takeException(), isNull, reason: '$key $name');
            }
          }
          // Each recommendation, opened.
          for (final id in ['r1', 'r2', 's1', 's2', 's3']) {
            await tester.pumpWidget(app());
            await tester.tap(tab(tabs[id.startsWith('s') ? 0 : 1]));
            await tester.pump();
            await tester.tap(find.text(ar ? 'توصية $id' : 'Title $id').first);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: 'open $id');
          }
          // The form.
          await tester.pumpWidget(app());
          await tester.tap(find.text(ar ? 'رفع توصية' : 'Raise a recommendation'));
          await tester.pump();
          expect(tester.takeException(), isNull, reason: 'form');
        });
      }
    }
  }

  testWidgets('phone: received and raised lists', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    expect(find.text('Received · 2'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Waiting for answer'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Accepted'), findsOneWidget);
    await tester.tap(find.text('Raised · 3'));
    await tester.pump();
    expect(find.widgetWithText(DsTag, 'Declined'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Withdrawn'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Risk Committee'), 200, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Risk Committee'));
    expect(log, ['committee:sub']);
  });

  testWidgets('phone: raising needs a title and a parent committee', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(isLead: false));
    expect(find.text('Raise a recommendation'), findsNothing);
    await tester.pumpWidget(_app(state: _state(parent: false)));
    expect(find.text('Raise a recommendation'), findsNothing);

    await tester.pumpWidget(_app(log: log));
    await tester.tap(find.text('Raise a recommendation'));
    await tester.pump();
    expect(find.text('Board of Directors'), findsOneWidget);
    expect(find.textContaining('Linked meeting'), findsNothing);
    expect(_button(tester, 'Send recommendation').onPressed, isNull);
    await tester.enterText(find.byType(TextFormField).first, ' Hire a second auditor ');
    await tester.enterText(find.byType(TextFormField).last, 'By March');
    await tester.pump();
    await tester.tap(find.text('Send recommendation'));
    await _toast(tester, 'The recommendation was raised');
    expect(log, ['raise:Hire a second auditor:By March']);
    // Back on the list, on what was raised.
    expect(find.text('Title s1'), findsOneWidget);
  });

  testWidgets('phone: a refused raise keeps what was typed', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(ok: false));
    await tester.tap(find.text('Raise a recommendation'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).first, 'Hire a second auditor');
    await tester.pump();
    await tester.tap(find.text('Send recommendation'));
    await tester.pumpAndSettle();
    expect(find.text('Hire a second auditor'), findsOneWidget);
    expect(find.byType(DsToastBar), findsNothing);
  });

  testWidgets('phone: a lead answers with a note', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    await tester.tap(find.text('Title r1'));
    await tester.pump();
    expect(find.text('Answer recommendation'), findsOneWidget);
    expect(find.byType(DsOption), findsNWidgets(2));
    expect(_button(tester, 'Send answer').onPressed, isNull);
    await tester.tap(find.text('Decline'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), 'After the audit');
    await tester.tap(find.text('Send answer'));
    await _toast(tester, 'Your answer was sent');
    expect(log, ['answer:r1:false:After the audit']);

    // Back closes the recommendation first.
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text('Received · 2'), findsOneWidget);
  });

  testWidgets('phone: a member only reads', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(isLead: false));
    await tester.tap(find.text('Title r1'));
    await tester.pump();
    expect(find.text('Recommendation'), findsOneWidget);
    expect(find.byType(DsOption), findsNothing);
    expect(find.byType(DsButton), findsNothing);
  });

  testWidgets('phone: the answer shows with its note', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.tap(find.text('Title r2'));
    await tester.pump();
    expect(find.text('Agreed from January'), findsOneWidget);
    expect(find.textContaining('Answered by Nadia Jaber'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Accepted'), findsOneWidget);
  });

  testWidgets('phone: withdrawing asks first', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    await tester.tap(find.text('Raised · 3'));
    await tester.pump();
    await tester.tap(find.text('Title s1'));
    await tester.pump();
    await tester.tap(find.text('Withdraw recommendation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(log, isEmpty);
    await tester.tap(find.text('Withdraw recommendation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Withdraw recommendation').last);
    await _toast(tester, 'The recommendation was withdrawn');
    expect(log, ['withdraw:s1']);
  });

  testWidgets('the list fails to load', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log, state: _blank(CubitStatuses.error, 'No connection')));
    expect(find.text('No connection'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(log, ['refresh']);
  });

  testWidgets('tablet: the first one is open beside the list', (tester) async {
    _size(tester, _tablet);
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    expect(find.text('Title r1'), findsNWidgets(2));
    await tester.tap(find.text('Accept'));
    await tester.pump();
    await tester.tap(find.text('Send answer'));
    await _toast(tester, 'Your answer was sent');
    expect(log, ['answer:r1:true:']);

    await tester.tap(find.text('Raise a recommendation'));
    await tester.pump();
    expect(find.text('Send recommendation'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pump();
    expect(find.text('Send recommendation'), findsNothing);
  });
}

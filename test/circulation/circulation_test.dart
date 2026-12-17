import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/circulation/bloc/circulation_cubit/circulation_cubit.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/features/circulation/ui/widgets/circulation_view.dart';
import 'package:mms/features/circulation/ui/widgets/circulations_screen.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Status: 0 draft, 1 open, 2 closed, 3 withdrawn. Choice: 0 approve, 1 reject,
/// 2 abstain. Open ones close in 18h 20m unless [passed].
Circulation _circ(
  String id, {
  int status = 1,
  int? outcome,
  int? mine,
  String reason = '',
  bool canVote = true,
  bool passed = false,
  bool file = true,
  bool votes = true,
  double? approveWeight,
  bool ar = false,
  String? title,
}) {
  final closed = status == 2;
  final deadline = passed
      ? DateTime(2026, 11, 2, 15)
      : DateTime.now().add(const Duration(hours: 18, minutes: 20, seconds: 30));
  return Circulation.fromJson({
    'id': id,
    'committeeId': 'c1',
    'title': title ?? (ar ? 'اعتماد مصفوفة الصلاحيات المحدّثة' : 'Approve the updated delegation of authority matrix'),
    'statement': ar
        ? 'رفع حد صلاحية المدير المالي للمصروفات التشغيلية من 500,000 إلى 750,000 درهم، اعتباراً من 1 يناير 2027.'
        : 'Raise the CFO’s approval limit for operating spend from AED 500,000 to AED 750,000, from 1 January 2027.',
    if (file) ...{'mediaId': 'f1', 'mediaName': 'Delegation of Authority Matrix 2027.pdf'},
    'status': status,
    'deadline': deadline.toUtc().toIso8601String(),
    'deadlinePassed': passed || closed,
    if (closed) ...{
      'closedAt': DateTime(2026, 11, 14, 15).toUtc().toIso8601String(),
      'outcome': ?outcome,
      'number': 3,
      'year': 2026,
    },
    'voters': 8,
    'approved': closed ? 6 : 4,
    'rejected': 1,
    'abstained': closed ? 1 : 0,
    'pending': closed ? 0 : 3,
    'approveWeight': approveWeight ?? (closed ? 6 : 4),
    'totalWeight': 8,
    'myChoice': ?mine,
    'myReason': reason,
    'canVote': canVote,
    if (votes) ...{
      'votes': [
        {'partyId': 'p1', 'name': 'Omar Saleh', 'choice': 1, 'reason': 'The limit is too high', 'weight': 1},
        {'partyId': 'me', 'name': 'Lina Hassan', 'choice': mine ?? 0, 'weight': 1},
      ],
      'pendingVoters': [
        if (!closed) {'partyId': 'p2', 'name': 'Ziad Mansour', 'weight': 1},
      ],
    },
  });
}

CirculationInitial _state(Circulation item, {bool opening = false, CirculationChoice? voting}) =>
    CirculationInitial.initial().copyWith(
      statuses: CubitStatuses.done,
      result: item,
      openingFile: opening,
      voting: () => voting,
    );

List<Circulation> _items({bool ar = false}) => [
  _circ('a', ar: ar),
  _circ('b', status: 2, outcome: 0, ar: ar, title: ar ? 'اعتماد أتعاب التدقيق 2027' : 'Approve the 2027 audit fees'),
  _circ(
    'c',
    status: 2,
    outcome: 1,
    ar: ar,
    title: ar ? 'دمج اجتماعات المخاطر والتدقيق' : 'Merge the risk and audit meetings',
  ),
  _circ('d', status: 3, ar: ar, title: ar ? 'تمديد عقد التدقيق الداخلي' : 'Extend the internal audit contract'),
];

CirculationsInitial _list(List<Circulation> items, {CubitStatuses statuses = CubitStatuses.done, int? total}) =>
    CirculationsInitial.initial().copyWith(
      statuses: statuses,
      committeeId: 'c1',
      result: items,
      totalCount: total ?? items.length,
      error: '',
    );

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

/// Holds the decision like the cubit does: a saved vote comes back in it.
class _Host extends StatefulWidget {
  const _Host({required this.state, required this.pane, required this.lang, this.log, this.ok = true});

  final CirculationInitial state;
  final bool pane;
  final String lang;
  final List<String>? log;
  final bool ok;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  late CirculationInitial _now = widget.state;

  @override
  Widget build(BuildContext context) => CirculationView(
    state: _now,
    pane: widget.pane,
    committeeName: widget.lang == 'ar' ? 'لجنة التدقيق' : 'Audit Committee',
    onRefresh: () async => widget.log?.add('refresh'),
    onOpenFile: () => widget.log?.add('file'),
    onBack: () => widget.log?.add('back'),
    onHome: () => widget.log?.add('home'),
    onAll: widget.pane ? null : () => widget.log?.add('all'),
    onVote: (choice, reason) async {
      widget.log?.add('vote:${choice.name}:$reason');
      if (!widget.ok) return false;
      final json = _now.result.toJson();
      setState(
        () => _now = _now.copyWith(
          result: Circulation.fromJson({...json, 'myChoice': choice.index, 'myReason': reason}),
        ),
      );
      return true;
    },
  );
}

Widget _one(
  CirculationInitial state, {
  String lang = 'en',
  Brightness brightness = Brightness.light,
  List<String>? log,
  bool ok = true,
}) => _wrap(
  _Host(state: state, pane: false, lang: lang, log: log, ok: ok),
  lang: lang,
  brightness: brightness,
);

Widget _all(
  CirculationsInitial state, {
  String lang = 'en',
  Brightness brightness = Brightness.light,
  List<String>? log,
}) => _wrap(
  CirculationsScreen(
    state: state,
    committeeName: lang == 'ar' ? 'لجنة التدقيق' : 'Audit Committee',
    onOpen: (e) => log?.add('open:${e.id}'),
    onRefresh: () async => log?.add('refresh'),
    onLoadMore: () => log?.add('more'),
    onBack: () => log?.add('back'),
    paneBuilder: (context, item) => _Host(state: _state(item), pane: true, lang: lang, log: log),
  ),
  lang: lang,
  brightness: brightness,
);

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

const _phone = Size(390, 844);
const _tablet = Size(1194, 834);

DsButton _button(WidgetTester tester, String label) => tester.widget<DsButton>(find.widgetWithText(DsButton, label));

Future<void> _show(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 120, scrollable: find.byType(Scrollable).last);
  await tester.pumpAndSettle();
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
            _size(tester, size);
            final ar = lang == 'ar';
            final lists = [
              _list(_items(ar: ar)),
              _list(_items(ar: ar), total: 40),
              _list(const []),
              _list(const [], statuses: CubitStatuses.error),
              _list(const [], statuses: CubitStatuses.loading),
            ];
            for (final state in lists) {
              await tester.pumpWidget(_all(state, lang: lang, brightness: brightness));
              await tester.pump(const Duration(milliseconds: 400));
              expect(tester.takeException(), isNull);
            }
            final ones = [
              _state(_circ('a', ar: ar)),
              _state(_circ('a', ar: ar, mine: 1, file: false)),
              _state(_circ('a', ar: ar, canVote: false)),
              _state(_circ('a', ar: ar, passed: true)),
              _state(_circ('a', ar: ar, status: 2, outcome: 0, mine: 0, approveWeight: 7)),
              _state(_circ('a', ar: ar, status: 2, outcome: 1)),
              _state(_circ('a', ar: ar, status: 3)),
              _state(_circ('a', ar: ar, status: 0, file: false)),
              CirculationInitial.initial(),
              CirculationInitial.initial().copyWith(statuses: CubitStatuses.error),
            ];
            for (final state in ones) {
              await tester.pumpWidget(_one(state, lang: lang, brightness: brightness));
              await tester.pump(const Duration(milliseconds: 400));
              expect(tester.takeException(), isNull);
            }
          });
        }
      }
    }
  });

  testWidgets('the list: open first with the vote needed, then how the others ended', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_all(_list(_items()), log: log));
    await tester.pumpAndSettle();

    expect(find.text('Open · 1'), findsOneWidget);
    expect(find.text('Your vote is needed'), findsOneWidget);
    expect(find.textContaining('5 of 8 voted'), findsOneWidget);
    expect(find.textContaining('Not passed'), findsOneWidget);
    expect(find.textContaining('6 of 8 approved'), findsNWidgets(2));
    expect(find.textContaining('Withdrawn'), findsOneWidget);

    await tester.tap(find.text('Approve the 2027 audit fees'));
    expect(log, ['open:b']);
  });

  testWidgets('the list: an open one I voted on shows my vote', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_all(_list([_circ('a', mine: 2)])));
    await tester.pumpAndSettle();
    expect(find.text('Your vote: Abstain'), findsOneWidget);
    expect(find.text('Your vote is needed'), findsNothing);
  });

  testWidgets('the list: the open count waits until all open ones are loaded', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_all(_list([_circ('a'), _circ('b')], total: 30)));
    await tester.pump();
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('Open · 2'), findsNothing);
  });

  testWidgets('the list: empty, and an error that can be retried', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_all(_list(const [])));
    await tester.pumpAndSettle();
    expect(find.text('No decisions by circulation'), findsOneWidget);

    await tester.pumpWidget(_all(_list(const [], statuses: CubitStatuses.error), log: log));
    await tester.pumpAndSettle();
    expect(find.text('Couldn’t load decisions'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(log, ['refresh']);
  });

  testWidgets('the list: asks for more near its end', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(
      _all(_list([for (var i = 0; i < 20; i++) _circ('$i', status: 2, outcome: 0)], total: 40), log: log),
    );
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, -3000));
    await tester.pump(const Duration(seconds: 1));
    expect(log, contains('more'));
  });

  testWidgets('phone: vote with a comment, then change it', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_one(_state(_circ('a')), log: log));
    await tester.pumpAndSettle();

    expect(find.textContaining('18h 20m left'), findsOneWidget);
    expect(_button(tester, 'Submit vote').onPressed, isNull);
    expect(find.byType(DsTextArea), findsNothing);

    await tester.tap(find.widgetWithText(DsOption, 'Reject'));
    await tester.pumpAndSettle();
    await _show(tester, find.byType(DsTextArea));
    await tester.enterText(find.byType(EditableText), 'Too high');
    await tester.pump();
    await tester.tap(find.text('Submit vote'));
    await tester.pumpAndSettle();

    expect(log, ['vote:reject:Too high']);
    expect(find.text('Your vote was saved'), findsOneWidget);
    expect(find.text('You voted Reject. You can change it until it closes.'), findsOneWidget);

    await tester.tap(find.text('Change my vote'));
    await tester.pumpAndSettle();
    // Nothing new to send yet.
    expect(_button(tester, 'Change vote').onPressed, isNull);
    await tester.tap(find.widgetWithText(DsOption, 'Approve'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Change vote'));
    await tester.pumpAndSettle();
    expect(log.last, 'vote:approve:Too high');

    await tester.tap(find.text('Back to home'));
    expect(log.last, 'home');
  });

  testWidgets('phone: a vote that fails keeps the choice', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_one(_state(_circ('a')), ok: false));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(DsOption, 'Abstain'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(DsOption, 'Abstain'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Submit vote'));
    await tester.pumpAndSettle();
    expect(find.text('Your vote was saved'), findsNothing);
    expect(tester.widget<DsOption>(find.widgetWithText(DsOption, 'Abstain')).selected, isTrue);
  });

  testWidgets('phone: back leaves the edit first, then the page', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_one(_state(_circ('a', mine: 0)), log: log));
    await tester.pumpAndSettle();
    expect(find.byType(DsOption), findsNothing);
    await tester.tap(find.text('Change my vote'));
    await tester.pumpAndSettle();
    expect(find.byType(DsOption), findsNWidgets(3));

    await tester.tap(find.byType(DsBackButton));
    await tester.pumpAndSettle();
    expect(find.byType(DsOption), findsNothing);
    expect(log, isEmpty);
    await tester.tap(find.byType(DsBackButton));
    expect(log, ['back']);
  });

  testWidgets('phone: who cannot vote, and after the deadline', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_one(_state(_circ('a', canVote: false))));
    await tester.pumpAndSettle();
    expect(find.text('You can follow this decision, but only voting members can vote on it.'), findsOneWidget);
    expect(find.byType(DsOption), findsNothing);
    expect(find.byType(DsButton), findsNothing);

    await tester.pumpWidget(_one(_state(_circ('a', passed: true))));
    await tester.pumpAndSettle();
    expect(find.text('The deadline has passed; voting is closed.'), findsOneWidget);
    expect(find.byType(DsOption), findsNothing);
  });

  testWidgets('phone: the result, its number, and back to all decisions', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_one(_state(_circ('a', status: 2, outcome: 0, mine: 0, approveWeight: 7)), log: log));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(DsPill, 'Passed'), findsOneWidget);
    expect(find.textContaining('#3/2026'), findsOneWidget);
    expect(tester.widget<DsResultBar>(find.byType(DsResultBar).first).count, '6');

    await tester.tap(find.text('All decisions'));
    expect(log, ['all']);

    await _show(tester, find.text('Omar Saleh'));
    expect(find.text('Approvals hold 88% of the voting weight'), findsOneWidget);
    expect(find.text('The limit is too high'), findsOneWidget);
  });

  testWidgets('phone: the weight stays out when every vote counts the same', (tester) async {
    _size(tester, const Size(390, 1600));
    await tester.pumpWidget(_one(_state(_circ('a', status: 2, outcome: 1))));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(DsPill, 'Not passed'), findsOneWidget);
    expect(find.textContaining('voting weight'), findsNothing);
  });

  testWidgets('the file opens once at a time', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_one(_state(_circ('a')), log: log));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delegation of Authority Matrix 2027.pdf'));
    expect(log, ['file']);

    await tester.pumpWidget(_one(_state(_circ('a'), opening: true), log: log));
    await tester.pump();
    await tester.tap(find.text('Delegation of Authority Matrix 2027.pdf'));
    expect(log, ['file']);
  });

  testWidgets('tablet: the one to vote on is open; voting stays beside the list', (tester) async {
    _size(tester, _tablet);
    final log = <String>[];
    await tester.pumpWidget(_all(_list(_items()), log: log));
    await tester.pumpAndSettle();
    expect(find.text('Closes in 18h 20m'), findsOneWidget);
    expect(find.byType(DsTextArea), findsOneWidget);

    await tester.tap(find.widgetWithText(DsOption, 'Approve'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Submit vote'));
    await tester.pumpAndSettle();
    expect(log, ['vote:approve:']);
    expect(find.text('You voted Approve. You can change it until it closes.'), findsOneWidget);

    await tester.tap(find.text('Change my vote'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(DsOption), findsNothing);

    await tester.tap(find.text('Merge the risk and audit meetings'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(DsPill, 'Not passed'), findsOneWidget);
    expect(log, hasLength(1));
  });
}

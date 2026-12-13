import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/circulation/bloc/circulations_cubit/circulations_cubit.dart';
import 'package:mms/features/committees/bloc/committee_cubit/committee_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/pages/committee_info_page.dart';
import 'package:mms/features/committees/ui/pages/committee_members_page.dart';
import 'package:mms/features/committees/ui/pages/committee_page.dart';
import 'package:mms/features/committees/ui/pages/my_committees_page.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/delegation/data/request/delegation_requests.dart';
import 'package:mms/features/delegation/data/response/delegation_response.dart';
import 'package:mms/features/delegation/ui/pages/delegation_pages.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Committees extends MyCommitteesCubit {
  _Committees(List<Committee> result, {bool loading = false}) {
    emit(state.copyWith(result: result, statuses: loading ? CubitStatuses.loading : CubitStatuses.done));
  }
}

class _Committee extends CommitteeCubit {
  _Committee(Committee result) {
    emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }

  @override
  Future<void> getData({String? uuid, bool? newData}) async {}
}

class _Meetings extends MeetingsCubit {
  _Meetings(List<Meeting> result) {
    emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }
}

class _Circulations extends CirculationsCubit {
  @override
  Future<void> getData({String? committeeId}) async {}
}

class _Delegations extends DelegationsCubit {
  _Delegations([List<Delegation> result = const []]) {
    emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }

  AddDelegationRequest? added;

  @override
  Future<void> getData({String? committeeId}) async {}

  @override
  Future<bool> add(AddDelegationRequest request) async {
    added = request;
    return true;
  }
}

// Roles by their index in the API.
const _member = 0, _chair = 1, _secretary = 2, _guest = 3;

Map<String, dynamic> _person(String id, String name, int role, {String mobile = ''}) => {
  'id': 'm$id',
  'partyId': id,
  'membershipType': role,
  'party': {'id': id, 'firstName': name.split(' ').first, 'lastName': name.split(' ').last, 'mobile': mobile},
};

Committee _committee(String id, String name, int myRole) => Committee.fromJson({
  'id': id,
  'name': name,
  'description': 'Reviews the accounts.',
  'member': _person('me', 'Lina Hassan', myRole),
  'members': [
    _person('p1', 'Nadia Jaber', myRole == _chair ? _member : _chair, mobile: '+963933000111'),
    _person('p2', 'Hani Tamimi', _secretary),
    _person('me', 'Lina Hassan', myRole),
    _person('p3', 'Omar Saleh', _member),
    _person('p4', 'Rami Khoury', _guest),
  ],
  'goals': [
    {
      'id': 'g1',
      'name': 'Close the 2026 audit',
      'goalDate': DateTime(DateTime.now().year, 12, 31).toIso8601String(),
      'tasks': [
        {'id': 't1', 'name': 'Collect statements', 'startDate': DateTime(DateTime.now().year).toIso8601String()},
      ],
    },
  ],
  'documents': [
    {
      'id': 'd1',
      'name': 'Audit charter',
      'isPublished': true,
      'documentDate': '2024-03-12T00:00:00Z',
      'media': {'originalFileName': 'charter.pdf', 'savedPath': 'https://example.test/charter.pdf'},
    },
  ],
});

Meeting _meeting(String id, String committeeId, DateTime from) => Meeting.fromJson({
  'id': id,
  'title': 'Meeting $id',
  'committeeId': committeeId,
  'committeeName': 'Audit Committee',
  'meetingPlace': 'Board Room',
  'fromDate': from.toUtc().toIso8601String(),
  'toDate': from.add(const Duration(hours: 2)).toUtc().toIso8601String(),
  'status': 1,
  'mode': 0,
});

final _audit = _committee('c1', 'Audit Committee', _member);
final _plan = _committee('c2', 'Strategic Planning Committee', _chair);

List<Meeting> _meetings() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day, 23);
  return [
    _meeting('a', 'c1', today.isAfter(now) ? today : now.add(const Duration(minutes: 30))),
    _meeting('b', 'c2', now.add(const Duration(days: 3))),
  ];
}

Widget _wrap(Widget child, {String lang = 'en', Brightness brightness = Brightness.light, List<Meeting>? meetings}) {
  return MaterialApp(
    // A fresh tree each pump, so each state gets its own cubits.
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
    home: BlocProvider<MeetingsCubit>(create: (_) => _Meetings(meetings ?? _meetings()), child: child),
  );
}

Widget _tab(String state, {String lang = 'en', Brightness brightness = Brightness.light}) {
  final (list, loading) = switch (state) {
    'empty' => (const <Committee>[], false),
    'loading' => (const <Committee>[], true),
    _ => ([_audit, _plan], false),
  };
  return _wrap(
    BlocProvider<MyCommitteesCubit>(
      create: (_) => _Committees(list, loading: loading),
      child: const Scaffold(body: MyCommitteesPage()),
    ),
    lang: lang,
    brightness: brightness,
  );
}

Widget _committeePage(Committee item, {String lang = 'en', Brightness brightness = Brightness.light, _Delegations? d}) {
  return _wrap(
    MultiBlocProvider(
      providers: [
        BlocProvider<CommitteeCubit>(create: (_) => _Committee(item)),
        BlocProvider<CirculationsCubit>(create: (_) => _Circulations()),
        BlocProvider<DelegationsCubit>(create: (_) => d ?? _Delegations()),
      ],
      child: const CommitteePage(),
    ),
    lang: lang,
    brightness: brightness,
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
  setUpAll(() {
    if (!sl.isRegistered<CirculationsCubit>()) sl.registerFactory<CirculationsCubit>(_Circulations.new);
    if (!sl.isRegistered<DelegationsCubit>()) sl.registerFactory<DelegationsCubit>(_Delegations.new);
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'name': 'Lina Hassan'}));
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('committees tab lays out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          for (final state in ['list', 'empty', 'loading']) {
            await tester.pumpWidget(_tab(state, lang: lang, brightness: b));
            await tester.pump(const Duration(milliseconds: 100));
            expect(tester.takeException(), isNull, reason: state);
          }
          await _done(tester);
        });
      }
    }
  }

  for (final lang in ['en', 'ar']) {
    for (final b in Brightness.values) {
      testWidgets('committee screens lay out: $lang ${b.name}', (tester) async {
        _size(tester, _phone);
        for (final item in [_audit, _plan]) {
          await tester.pumpWidget(_committeePage(item, lang: lang, brightness: b));
          await tester.pump();
          expect(tester.takeException(), isNull, reason: item.name);
        }
        await tester.pumpWidget(
          _wrap(
            CommitteeInfoPage(committee: _audit),
            lang: lang,
            brightness: b,
          ),
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(
          _wrap(
            CommitteeMembersPage(committee: _audit),
            lang: lang,
            brightness: b,
          ),
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(
          _wrap(
            BlocProvider<DelegationsCubit>(
              create: (_) => _Delegations(),
              child: AddDelegationPage(committee: _plan),
            ),
            lang: lang,
            brightness: b,
          ),
        );
        expect(tester.takeException(), isNull);
        await _done(tester);
      });
    }
  }

  testWidgets('phone list: role, size and the next meeting of each committee', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_tab('list'));
    await tester.pump();
    expect(find.text('Committees'), findsOneWidget);
    expect(find.text('You are on 2 committees'), findsOneWidget);
    expect(find.text('Audit Committee'), findsOneWidget);
    expect(find.text('Member · 5 members'), findsOneWidget);
    expect(find.text('Chair · 5 members'), findsOneWidget);
    expect(find.textContaining('Next: Today, '), findsOneWidget);
  });

  testWidgets('empty tab shows the empty state', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_tab('empty'));
    await tester.pump();
    expect(find.byType(DsEmptyState), findsOneWidget);
  });

  testWidgets('tablet: the first committee is open; picking another switches the detail', (tester) async {
    _size(tester, _tablet);
    await tester.pumpWidget(_tab('list'));
    await tester.pump();
    expect(find.text('You are a member · chaired by Nadia Jaber'), findsOneWidget);
    expect(find.text('See all members'), findsOneWidget);
    expect(find.text('This year'), findsOneWidget);
    expect(find.text('Lead tools'), findsNothing);

    await tester.tap(find.text('Strategic Planning Committee'));
    await tester.pump();
    expect(find.text('You chair this committee'), findsOneWidget);
    expect(find.text('Lead tools'), findsOneWidget);
  });

  testWidgets('member view: committee rows and their attendance, no lead tools', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_committeePage(_audit));
    await tester.pump();
    expect(find.text('You are a member · 5 members'), findsOneWidget);
    expect(find.text('Next meeting'), findsOneWidget);
    expect(find.text('Meeting a'), findsOneWidget);
    for (final row in ['Meetings', 'Decisions and minutes', 'Decisions by circulation', 'Recommendations', 'Members']) {
      expect(find.text(row), findsOneWidget, reason: row);
    }
    await tester.scrollUntilVisible(find.text('My reports'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('Goals and documents'), findsOneWidget);
    expect(find.text('No meetings held this year yet'), findsOneWidget);
    expect(find.text('Lead tools'), findsNothing);
  });

  testWidgets('chair view: lead tools, then the committee rows', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_committeePage(_plan));
    await tester.pump();
    expect(find.text('You chair this committee · 5 members'), findsOneWidget);
    expect(find.text('Lead tools'), findsOneWidget);
    expect(find.text('Attendance and compliance'), findsOneWidget);
    expect(find.text('Workload'), findsOneWidget);
    expect(find.text('Annual report'), findsOneWidget);
    expect(find.text('Let someone act for you'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Goals and documents'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('My reports'), findsNothing);
  });

  testWidgets('more opens the committee description', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_committeePage(_audit));
    await tester.pump();
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    expect(find.text('About the committee'), findsOneWidget);
    expect(find.text('Reviews the accounts.'), findsOneWidget);
  });

  testWidgets('goals and documents: the segments switch the list', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_wrap(CommitteeInfoPage(committee: _audit)));
    expect(find.text('Goals · 1'), findsOneWidget);
    expect(find.text('Close the 2026 audit'), findsOneWidget);
    expect(find.byType(DsProgressTrack), findsOneWidget);

    await tester.tap(find.text('Documents · 1'));
    await tester.pump();
    expect(find.text('Audit charter'), findsOneWidget);
    expect(find.text(joinParts(['PDF', '12 Mar 2024'])), findsOneWidget);
    expect(find.byTooltip('Download'), findsOneWidget);
  });

  testWidgets('members: leads first with their tag, me marked, search filters', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_wrap(CommitteeMembersPage(committee: _audit)));
    expect(find.text(joinParts(['Audit Committee', '5 members'])), findsOneWidget);
    expect(find.text(joinParts(['Member', 'you'])), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Chair'), findsOneWidget);
    expect(find.widgetWithText(DsTag, 'Secretary'), findsOneWidget);
    final chair = tester.getTopLeft(find.text('Nadia Jaber')).dy;
    expect(chair, lessThan(tester.getTopLeft(find.text('Omar Saleh')).dy));

    await tester.tap(find.byTooltip('Search members'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'omar');
    await tester.pump();
    expect(find.text('Omar Saleh'), findsOneWidget);
    expect(find.text('Nadia Jaber'), findsNothing);

    await tester.tap(find.text('Omar Saleh'));
    await tester.pumpAndSettle();
    expect(find.text('No phone number or email is recorded for this member.'), findsOneWidget);
  });

  testWidgets('add a delegation: pick who, then the done state', (tester) async {
    _size(tester, _phone);
    final cubit = _Delegations();
    await tester.pumpWidget(
      _wrap(
        BlocProvider<DelegationsCubit>.value(
          value: cubit,
          child: AddDelegationPage(committee: _plan),
        ),
      ),
    );
    expect(find.text('Add a delegation'), findsOneWidget);
    expect(find.text('Someone acts for you as Chair while you are away.'), findsOneWidget);
    DsButton add() => tester.widget<DsButton>(find.widgetWithText(DsButton, 'Add delegation'));
    expect(add().onPressed, isNull);

    await tester.tap(find.text('Choose a member'));
    await tester.pumpAndSettle();
    // Guests can't be delegates.
    expect(find.textContaining('Rami Khoury'), findsNothing);
    await tester.tap(find.text('Hani Tamimi · Secretary'));
    await tester.pumpAndSettle();
    expect(find.text('Hani can act for you in these areas between these dates.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Travelling');
    await tester.tap(find.widgetWithText(DsButton, 'Add delegation'));
    await tester.pumpAndSettle();
    expect(cubit.added?.toPartyId, 'p2');
    expect(find.text('Hani Tamimi will act as Chair'), findsOneWidget);
    expect(find.textContaining('Travelling'), findsOneWidget);
    expect(find.text('Back to committee'), findsOneWidget);
  });

  testWidgets('delegations list: the active one with revoke', (tester) async {
    _size(tester, _phone);
    final now = DateTime.now();
    final cubit = _Delegations([
      Delegation.fromJson({
        'id': 'x',
        'fromPartyId': 'me',
        'fromName': 'Lina Hassan',
        'toPartyId': 'p2',
        'toName': 'Hani Tamimi',
        'role': _chair,
        'scopes': 127,
        'state': 'active',
        'startsAt': now.subtract(const Duration(days: 1)).toIso8601String(),
        'endsAt': now.add(const Duration(days: 6)).toIso8601String(),
      }),
    ]);
    await tester.pumpWidget(
      _wrap(
        BlocProvider<DelegationsCubit>.value(
          value: cubit,
          child: DelegationsPage(committee: _plan),
        ),
      ),
    );
    expect(find.text('Delegations'), findsOneWidget);
    expect(find.textContaining('Hani Tamimi'), findsOneWidget);
    expect(find.text('Add a delegation'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/check_in/bloc/check_in_cubit/check_in_cubit.dart';
import 'package:mms/features/check_in/data/response/check_in_response.dart';
import 'package:mms/features/check_in/ui/pages/check_in_page.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/features/meetings/ui/widgets/meeting_screen.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 09:35 on Monday 30 November 2026: the meeting starts in 25 minutes.
final _now = DateTime(2026, 11, 30, 9, 35);

String _at(int h, [int m = 0]) => DateTime(2026, 11, 30, h, m).toUtc().toIso8601String();

const _agenda = [
  'Approve last meeting’s minutes',
  'Q3 financial statements review',
  'External auditor appointment',
  'Internal audit plan 2027',
  'Risk register update',
  'Compliance report',
  'Any other business',
];

/// Status: 1 scheduled, 3 canceled, 4 running, 5 completed. Role: 0 member, 1 chair, 2 secretary.
Meeting _meeting({int status = 1, int role = 0, bool checkedIn = false, bool attended = false}) => Meeting.fromJson({
  'id': 'm1',
  'title': 'Fourth Quarterly Meeting',
  'committeeId': 'c1',
  'committeeName': 'Audit Committee',
  'meetingPlace': 'Board Room, 3rd Floor',
  'fromDate': _at(10),
  'toDate': _at(12),
  'status': status,
  'mode': 2,
  'callerMembershipType': role,
  'attendeesList': [
    {'id': 'a1', 'partyId': 'p1', 'fullName': 'Nadia Jaber', 'hasAttended': attended},
    {'id': 'a2', 'partyId': 'p2', 'fullName': 'Hani Tamimi', 'hasAttended': attended},
    {'id': 'a3', 'partyId': 'p3', 'fullName': 'Omar Saleh', 'hasAttended': attended},
    {'id': 'a4', 'partyId': 'me', 'fullName': 'Lina Hassan', if (checkedIn) 'checkedInAt': _at(9, 40)},
    {'id': 'a5', 'partyId': 'p5', 'fullName': 'Maya Azar', 'hasAttended': attended},
  ],
  'agendaItems': [
    for (final (i, t) in _agenda.indexed)
      {'id': 'g$i', 'title': t, 'fromDate': _at(10, i * 10), 'toDate': _at(10, i * 10 + 10)},
  ],
  'documents': [
    {
      'id': 'd1',
      'name': 'Q3 financial statements',
      'isPublished': true,
      'documentDate': _at(9),
      'media': {'id': 'x1', 'fileName': 'q3.pdf', 'savedPath': 'https://x/q3.pdf', 'mime': 'application/pdf'},
    },
    {'id': 'd2', 'name': 'External auditor proposals', 'isPublished': false},
  ],
  'polls': [
    {'id': 'v1', 'meetingId': 'm1', 'topic': 'Appoint the auditor', 'status': 1},
  ],
});

Map<String, dynamic> _member(String id, String first, String last, int type) => {
  'id': 'x$id',
  'partyId': id,
  'membershipType': type,
  'party': {'id': id, 'firstName': first, 'lastName': last},
};

final _committee = Committee.fromJson({
  'id': 'c1',
  'name': 'Audit Committee',
  'members': [
    _member('p1', 'Nadia', 'Jaber', 1),
    _member('p2', 'Hani', 'Tamimi', 2),
    _member('p3', 'Omar', 'Saleh', 0),
    _member('me', 'Lina', 'Hassan', 0),
    _member('p5', 'Maya', 'Azar', 0),
  ],
});

Widget _wrap(Widget child, {String lang = 'en', Brightness brightness = Brightness.light}) => MaterialApp(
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
  home: child,
);

Widget _app({
  Meeting? meeting,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  bool? quorumMet,
  MeetingActions? actions,
  bool member = true,
}) {
  final m = meeting ?? _meeting();
  final lead = m.callerMembershipType == MembershipType.secretary || m.callerMembershipType == MembershipType.chair;
  return _wrap(
    MeetingScreen(
      meeting: m,
      committee: _committee,
      now: _now,
      quorumMet: quorumMet,
      recordsBuilder: m.status == MeetingStatus.completed
          ? (_, onBack) => TextButton(onPressed: onBack, child: const Text('records'))
          : null,
      showTools: lead,
      toolsBadge: lead ? 2 : 0,
      checkedInAt: m.attendeesList.where((e) => e.partyId == 'me').firstOrNull?.checkedInAt,
      canCheckIn: m.status == MeetingStatus.scheduled,
      canJoin: true,
      canShowQr: m.callerMembershipType == MembershipType.secretary,
      canAbsence: member && m.status == MeetingStatus.scheduled && !lead,
      actions: actions ?? MeetingActions(onVotes: () {}, onCheckIn: () {}, onAbsence: (_) async => true),
      partBuilder: (context, part) => Text('part:${part.kind.name}'),
    ),
    lang: lang,
    brightness: brightness,
  );
}

class _CheckIn extends CheckInCubit {
  _CheckIn([CheckInResult? result]) {
    if (result != null) emit(state.copyWith(result: result, statuses: CubitStatuses.done));
  }
}

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

const _phone = Size(390, 844);
const _tablet = Size(1194, 834);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
    await AppSharedPreference.cashParty(Party.fromJson({'id': 'me', 'firstName': 'Lina', 'lastName': 'Hassan'}));
    CheckInPage.useCamera = false;
  });

  for (final size in [_phone, _tablet]) {
    for (final lang in ['en', 'ar']) {
      for (final b in Brightness.values) {
        testWidgets('meeting lays out: $lang ${b.name} ${size.width.toInt()}', (tester) async {
          _size(tester, size);
          final states = <String, Widget>{
            'member': _app(lang: lang, brightness: b),
            'chair': _app(lang: lang, brightness: b, meeting: _meeting(role: 1)),
            'secretary': _app(lang: lang, brightness: b, meeting: _meeting(role: 2)),
            'checked in': _app(lang: lang, brightness: b, meeting: _meeting(checkedIn: true)),
            'ended': _app(lang: lang, brightness: b, meeting: _meeting(status: 5, attended: true), quorumMet: true),
            'canceled': _app(lang: lang, brightness: b, meeting: _meeting(status: 3)),
            'empty': _app(
              lang: lang,
              brightness: b,
              meeting: Meeting.fromJson({'id': 'e', 'title': 'Empty', 'status': 1}),
            ),
          };
          for (final MapEntry(:key, :value) in states.entries) {
            await tester.pumpWidget(value);
            await tester.pump();
            expect(tester.takeException(), isNull, reason: key);
            // Each section.
            for (final tab in ['People · ', 'Files · ', 'الأعضاء · ', 'الملفات · ']) {
              final f = find.textContaining(tab);
              if (f.evaluate().isEmpty) continue;
              await tester.tap(f.first);
              await tester.pump();
              expect(tester.takeException(), isNull, reason: '$key $tab');
            }
          }
        });
      }
    }
  }

  testWidgets('phone: the meeting before it starts (member)', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    expect(find.text('Starts in 25 min'), findsOneWidget);
    expect(find.text('Fourth Quarterly Meeting'), findsOneWidget);
    expect(find.text('Audit Committee'), findsOneWidget);
    expect(find.text('Mon 30 Nov · \u206610:00 – 12:00\u2069'), findsOneWidget);
    expect(find.text('Board Room, 3rd Floor'), findsOneWidget);
    expect(find.text('Hybrid · in the room and online'), findsOneWidget);
    expect(find.text('Agenda · 7'), findsOneWidget);
    expect(find.text('People · 5'), findsOneWidget);
    expect(find.text('Files · 2'), findsOneWidget);
    expect(find.text('Approve last meeting’s minutes'), findsOneWidget);
    expect(find.text('Join online'), findsOneWidget);
    expect(find.text('Check in'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Votes'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('Votes'), findsOneWidget);
    // An open vote the user hasn't voted in.
    expect(find.byType(DsCountBadge), findsOneWidget);
  });

  testWidgets('phone: people and files', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.tap(find.text('People · 5'));
    await tester.pump();
    expect(find.text('Nadia Jaber'), findsOneWidget);
    expect(find.text('Chair'), findsOneWidget);
    expect(find.text('Secretary'), findsOneWidget);
    expect(find.text('Member · you'), findsOneWidget);
    // The chair and the secretary come first.
    expect(tester.getTopLeft(find.text('Nadia Jaber')).dy, lessThan(tester.getTopLeft(find.text('Omar Saleh')).dy));

    await tester.tap(find.text('Files · 2'));
    await tester.pump();
    expect(find.text('Q3 financial statements'), findsOneWidget);
    expect(find.text('PDF · 30 Nov 2026'), findsOneWidget);
    expect(find.text('Not published yet'), findsOneWidget);
  });

  testWidgets('phone: an agenda item opens in place and back closes it', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app());
    await tester.tap(find.text('Q3 financial statements review'));
    await tester.pump();
    expect(find.text('Item 2'), findsOneWidget);
    expect(find.text('part:item'), findsOneWidget);
    await tester.tap(find.byType(DsBackButton));
    await tester.pump();
    expect(find.text('part:item'), findsNothing);
    expect(find.text('Agenda · 7'), findsOneWidget);
  });

  testWidgets('phone: more options and the apology', (tester) async {
    _size(tester, _phone);
    String? sent;
    await tester.pumpWidget(
      _app(
        actions: MeetingActions(
          onAbsence: (reason) async {
            sent = reason;
            return true;
          },
        ),
      ),
    );
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    expect(find.text('I can’t attend'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    await tester.tap(find.text('I can’t attend'));
    await tester.pumpAndSettle();
    expect(find.text('Can’t attend?'), findsOneWidget);
    expect(find.text('Nadia Jaber, the chair, will get your apology.'), findsOneWidget);
    final send = find.widgetWithText(DsButton, 'Send apology');
    expect(tester.widget<DsButton>(send).onPressed, isNull);
    await tester.enterText(find.byType(TextFormField), 'Travelling for work');
    await tester.pump();
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(sent, 'Travelling for work');
  });

  testWidgets('phone: a lead sees no apology, the secretary shows the QR', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(role: 2)));
    expect(find.byTooltip('More options'), findsNothing);
    expect(find.text('Show QR'), findsOneWidget);
    expect(find.text('Check in'), findsOneWidget);
    expect(find.text('Host online'), findsNothing);
    await tester.scrollUntilVisible(find.text('Meeting tools'), 200, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await tester.pump();
    await tester.tap(find.text('Meeting tools'));
    await tester.pump();
    expect(find.text('part:tools'), findsOneWidget);
  });

  testWidgets('phone: checked in', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(checkedIn: true)));
    final local = DateTime.parse(_at(9, 40)).toLocal();
    final time = '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
    expect(find.text('Checked in · $time'), findsOneWidget);
    expect(find.text('Check in'), findsNothing);
  });

  testWidgets('phone: after the meeting', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(status: 5, attended: true), quorumMet: true));
    expect(find.text('Ended · 2 h'), findsOneWidget);
    expect(find.text('4 of 5 attended · quorum met'), findsOneWidget);
    // Every item is done (and the pill's own check).
    expect(find.byIcon(Symbols.check_circle_rounded), findsNWidgets(8));
    expect(find.text('Join online'), findsNothing);
    await tester.tap(find.text('Minutes and decisions'));
    await tester.pump();
    expect(find.text('records'), findsOneWidget);
    await tester.tap(find.text('records'));
    await tester.pump();
    expect(find.text('records'), findsNothing);
  });

  testWidgets('phone: a canceled meeting has no actions', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(meeting: _meeting(status: 3)));
    expect(find.text('Canceled'), findsOneWidget);
    expect(find.byType(DsBottomBar), findsNothing);
  });

  testWidgets('phone: Arabic', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_app(lang: 'ar'));
    expect(find.text('يبدأ بعد 25 دقيقة'), findsOneWidget);
    expect(find.text('الأعمال · 7'), findsOneWidget);
    expect(find.text('الأعضاء · 5'), findsOneWidget);
    expect(find.text('مختلط · في القاعة وعن بعد'), findsOneWidget);
    expect(find.text('انضمام عن بعد'), findsOneWidget);
    expect(find.text('تسجيل الحضور'), findsOneWidget);
  });

  testWidgets('tablet: details on the start, sections on the end', (tester) async {
    _size(tester, _tablet);
    await tester.pumpWidget(_app());
    expect(find.text('Agenda · 7'), findsOneWidget);
    expect(find.text('10 min'), findsNWidgets(7));
    // Details pane on the left, sections on the right.
    expect(tester.getTopLeft(find.text('Fourth Quarterly Meeting')).dx, lessThan(400));
    expect(tester.getTopLeft(find.text('Agenda · 7')).dx, greaterThan(400));
    // Actions stack: check in first.
    expect(
      tester.getTopLeft(find.text('Check in')).dy,
      lessThan(tester.getTopLeft(find.text('Join online')).dy),
    );
    await tester.tap(find.text('People · 5'));
    await tester.pump();
    expect(find.text('Member · you'), findsOneWidget);
    expect(find.byType(DsAvatar), findsNWidgets(5));

    await tester.pumpWidget(_app(lang: 'ar'));
    expect(find.text('جدول الأعمال · 7'), findsOneWidget);
  });

  testWidgets('check in: scan, type the code, done', (tester) async {
    _size(tester, _phone);
    AppProvider.setMeeting = _meeting();
    await tester.pumpWidget(
      _wrap(
        BlocProvider<CheckInCubit>(
          create: (_) => _CheckIn(),
          child: const CheckInPage(meetingId: 'm1'),
        ),
      ),
    );
    expect(find.text('Scan the room code'), findsOneWidget);
    expect(find.text('Board Room, 3rd Floor'), findsOneWidget);
    await tester.tap(find.text('Enter the code instead'));
    await tester.pump();
    expect(find.text('Enter the room code'), findsOneWidget);
    expect(find.text('The secretary shows a 6-digit code on the screen.'), findsOneWidget);
    expect(tester.widget<DsButton>(find.widgetWithText(DsButton, 'Check in')).onPressed, isNull);
    await tester.tap(find.text('Scan the QR code instead'));
    await tester.pump();
    expect(find.text('Scan the room code'), findsOneWidget);

    await tester.pumpWidget(
      _wrap(
        BlocProvider<CheckInCubit>(
          create: (_) =>
              _CheckIn(CheckInResult.fromJson({'meetingId': 'm1', 'attendedAt': _at(9, 41), 'locationType': 0})),
          child: const CheckInPage(meetingId: 'm1'),
        ),
        lang: 'ar',
      ),
    );
    expect(find.text('تم تسجيل حضورك'), findsOneWidget);
    expect(find.textContaining('Fourth Quarterly Meeting'), findsOneWidget);
    expect(find.text('فتح الاجتماع'), findsOneWidget);
  });
}

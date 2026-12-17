import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/features/notification/data/response/notification_response.dart';
import 'package:mms/features/notification/ui/pages/notifications_page.dart';
import 'package:mms/features/notification/ui/widgets/notification_kit.dart';
import 'package:mms/features/notification/ui/widgets/notifications_screen.dart';
import 'package:mms/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _now = DateTime(2026, 11, 30, 10);

NotificationModel _note(
  String id,
  String en,
  String ar,
  String enBody,
  String arBody,
  DateTime? date,
  Object? data, {
  required bool arabic,
}) => NotificationModel.fromJson({
  'id': id,
  'title': arabic ? ar : en,
  'body': arabic ? arBody : enBody,
  'data': data,
  'date': date?.toIso8601String(),
});

/// Out of order, as the server may send them.
List<NotificationModel> _notes({bool ar = false}) => [
  _note(
    'vote',
    'Your vote is needed',
    'مطلوب صوتك',
    'Approve the updated delegation of authority matrix. Closes Wed 2 Dec, 3:00 PM.',
    'اعتماد مصفوفة الصلاحيات المحدّثة. يغلق الأربعاء 2 ديسمبر، 3:00 م.',
    DateTime(2026, 11, 30, 9, 15),
    {'CirculationId': 'x1'},
    arabic: ar,
  ),
  _note(
    'mention',
    'Hani Tamimi mentioned you',
    'هاني التميمي ذكرك',
    '“Lina, the minutes need your note on item 3.”',
    '«لينا، المحضر يحتاج ملاحظتك على البند 3.»',
    DateTime(2026, 11, 30, 9, 40),
    '{"MentionId":"c9","MeetingId":"m1"}',
    arabic: ar,
  ),
  _note(
    'minutes',
    'Minutes ready for your review',
    'المحضر جاهز لمراجعتك',
    'Fourth Quarterly Meeting · add your notes before 3 Dec.',
    'الاجتماع الربعي الرابع · أضف ملاحظاتك قبل 3 ديسمبر.',
    DateTime(2026, 11, 30, 8, 30),
    {'minuteId': 'n1', 'MeetingId': 'm1'},
    arabic: ar,
  ),
  _note(
    'task',
    'New task assigned to you',
    'مهمة جديدة لك',
    'Update the fraud risk register with the Q4 findings. Due 3 Dec.',
    'تحديث سجل مخاطر الاحتيال بنتائج الربع الرابع. تستحق في 3 ديسمبر.',
    DateTime(2026, 11, 29, 16, 20),
    {'MeetingTaskId': 't1', 'MeetingId': 'm1'},
    arabic: ar,
  ),
  _note(
    'agenda',
    'Agenda published',
    'تم نشر جدول الأعمال',
    'Fourth Quarterly Meeting · 7 items.',
    'الاجتماع الربعي الرابع · 7 بنود.',
    DateTime(2026, 11, 29, 11, 5),
    {'MeetingId': 'm1'},
    arabic: ar,
  ),
  _note(
    'plain',
    'Welcome to MeetCore',
    'أهلاً بك في MeetCore',
    '',
    '',
    DateTime(2026, 11, 20, 12),
    null,
    arabic: ar,
  ),
];

NotificationsInitial _state(
  List<NotificationModel> items, {
  CubitStatuses statuses = CubitStatuses.done,
  Set<String> read = const {'task', 'agenda', 'plain'},
}) => NotificationsInitial.initial().copyWith(statuses: statuses, result: items, readIds: read);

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

Widget _screen({
  NotificationsInitial? state,
  String lang = 'en',
  Brightness brightness = Brightness.light,
  List<String>? log,
}) => _wrap(
  NotificationsScreen(
    state: state ?? _state(_notes(ar: lang == 'ar')),
    now: _now,
    onRefresh: () async => log?.add('refresh'),
    onMarkAll: () => log?.add('all'),
    onOpen: (target) => log?.add('open:$target'),
    onBack: () => log?.add('back'),
    subjectOf: (target) => target != 'm1'
        ? null
        : NotificationSubject(
            icon: Symbols.event_rounded,
            title: lang == 'ar' ? 'الاجتماع الربعي الرابع' : 'Fourth Quarterly Meeting',
            detail: lang == 'ar' ? 'لجنة التدقيق · الاثنين 30 نوفمبر' : 'Audit Committee · Mon 30 Nov',
          ),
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

/// The real cubit with its list already loaded.
class _Loaded extends NotificationsCubit {
  _Loaded(NotificationsInitial state) {
    emit(state);
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSharedPreference.init(await SharedPreferences.getInstance());
  });

  group('every state fits', () {
    for (final lang in ['en', 'ar']) {
      for (final brightness in Brightness.values) {
        for (final size in [const Size(320, 640), _phone, const Size(834, 1194), _tablet]) {
          testWidgets('$lang ${brightness.name} ${size.width.toInt()}', (tester) async {
            _size(tester, size);
            for (final state in [
              _state(_notes(ar: lang == 'ar')),
              _state(const []),
              _state(const [], statuses: CubitStatuses.error),
              _state(const [], statuses: CubitStatuses.loading),
            ]) {
              await tester.pumpWidget(_screen(state: state, lang: lang, brightness: brightness));
              await tester.pump(const Duration(milliseconds: 400));
              expect(tester.takeException(), isNull);
            }
          });
        }
      }
    }
  });

  testWidgets('phone: newest first by day, a dot on the unseen ones', (tester) async {
    _size(tester, const Size(390, 1400));
    final log = <String>[];
    await tester.pumpWidget(_screen(log: log));
    double y(String text) => tester.getTopLeft(find.text(text)).dy;
    final order = [
      'Today',
      'Hani Tamimi mentioned you',
      'Your vote is needed',
      'Minutes ready for your review',
      'Yesterday',
      'New task assigned to you',
      'Agenda published',
      'Fri 20 Nov',
      'Welcome to MeetCore',
    ].map(y).toList();
    expect(order, [...order]..sort());
    expect(find.byKey(const ValueKey('unread-vote')), findsOneWidget);
    expect(find.byKey(const ValueKey('unread-task')), findsNothing);
    expect(find.text('09:40'), findsOneWidget);

    await tester.tap(find.text('Your vote is needed'));
    await tester.tap(find.text('New task assigned to you'));
    // About nothing that opens.
    await tester.tap(find.text('Welcome to MeetCore'));
    await tester.tap(find.text('Mark all as seen'));
    expect(log, ['open:circulation:x1', 'open:m1', 'all']);
  });

  testWidgets('nothing to mark once all is seen', (tester) async {
    _size(tester, _phone);
    await tester.pumpWidget(_screen(state: _state(_notes(), read: _notes().map((e) => e.id).toSet())));
    expect(find.text('Mark all as seen'), findsNothing);
  });

  testWidgets('empty, and a failed load with a retry', (tester) async {
    _size(tester, _phone);
    final log = <String>[];
    await tester.pumpWidget(_screen(state: _state(const [])));
    expect(find.text('You’re all caught up'), findsOneWidget);
    await tester.pumpWidget(
      _screen(
        state: _state(const [], statuses: CubitStatuses.error),
        log: log,
      ),
    );
    await tester.tap(find.text('Try again'));
    expect(log, ['refresh']);
  });

  testWidgets('tablet: the picked one beside the list, with what it is about', (tester) async {
    _size(tester, _tablet);
    final log = <String>[];
    await tester.pumpWidget(_screen(log: log));
    expect(find.textContaining(RegExp('Today.*09:40')), findsOneWidget);
    expect(find.text('Fourth Quarterly Meeting'), findsOneWidget);
    expect(tester.getTopRight(find.byType(DsLink)).dx, 399, reason: 'at the end of the header, before the 1px edge');
    await tester.tap(find.text('Open the meeting'));
    await tester.tap(find.text('Your vote is needed'));
    await tester.pump();
    expect(find.text('Fourth Quarterly Meeting'), findsNothing);
    await tester.tap(find.text('Open the decision'));
    expect(log, ['open:m1', 'open:circulation:x1']);

    await tester.tap(find.text('Welcome to MeetCore'));
    await tester.pump();
    expect(find.byType(DsButton), findsNothing);
  });

  testWidgets('tablet: chips split the list by kind, only for kinds that came', (tester) async {
    _size(tester, _tablet);
    await tester.pumpWidget(_screen());
    await tester.tap(find.text('Tasks'));
    await tester.pump();
    expect(find.text('New task assigned to you'), findsNWidgets(2));
    expect(find.text('Agenda published'), findsNothing);
    await tester.tap(find.text('All'));
    await tester.pump();
    expect(find.text('Agenda published'), findsOneWidget);

    await tester.pumpWidget(_screen(state: _state([_notes()[4], _notes()[5]])));
    expect(find.byType(DsChip), findsNothing);
  });

  group('page', () {
    Future<_Loaded> open(WidgetTester tester) async {
      _size(tester, _phone);
      final cubit = _Loaded(_state(_notes(), read: const {}));
      addTearDown(cubit.close);
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<NotificationsCubit>.value(value: cubit),
            BlocProvider(create: (_) => MeetingsCubit()),
            BlocProvider(create: (_) => MyCommitteesCubit()),
          ],
          child: _wrap(
            Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () =>
                      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NotificationsPage())),
                  child: const Text('go'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      return cubit;
    }

    testWidgets('opening keeps the dots; leaving marks everything as seen', (tester) async {
      final cubit = await open(tester);
      expect(cubit.state.unreadCount, 6);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(cubit.state.unreadCount, 0);
      expect(AppSharedPreference.getReadNotifications, hasLength(6));
      expect(tester.takeException(), isNull);
    });

    testWidgets('the button marks them at once', (tester) async {
      final cubit = await open(tester);
      await tester.tap(find.text('Mark all as seen'));
      await tester.pumpAndSettle();
      expect(cubit.state.unreadCount, 0);
      expect(find.byKey(const ValueKey('unread-vote')), findsNothing);
      expect(find.text('Mark all as seen'), findsNothing);
    });
  });

  test('the kind comes from the ids, whatever their case or nesting', () {
    expect(notificationKind({'PollId': 'p'}), NotificationKind.vote);
    expect(notificationKind({'data': '{"MinuteId":"1","MeetingId":"2"}'}), NotificationKind.minutes);
    expect(notificationKind({'MeetingTaskId': '1', 'MeetingId': '2'}), NotificationKind.task);
    expect(notificationKind({'MeetingId': '2'}), NotificationKind.meeting);
    expect(notificationKind({'PollId': '', 'MeetingId': '2'}), NotificationKind.meeting);
    expect(notificationKind({}), NotificationKind.other);
  });
}

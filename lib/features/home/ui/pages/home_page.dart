import 'package:flutter/material.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/ui/pages/my_committees_page.dart';
import 'package:mms/features/home/ui/pages/home_tab.dart';
import 'package:mms/features/home/ui/widgets/app_shell.dart';
import 'package:mms/features/home/ui/widgets/menu_screen.dart';
import 'package:mms/features/home/ui/widgets/settings_screen.dart';
import 'package:mms/features/meetings/ui/pages/calender_screen.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/services/notification_open_service.dart';

/// The main tab on show. The bottom nav and the tablet rail both set it.
abstract final class HomeTabs {
  static const home = 0;
  static const committees = 1;
  static const calendar = 2;
  static const settings = 3;
  static const count = 4;

  static final index = ValueNotifier<int>(home);

  /// The part of the settings a tablet shows.
  static final settingsSection = ValueNotifier(SettingsSection.profile);
}

/// The four main tabs: Home, Committees, Calendar and Settings. On a phone it
/// carries the bottom nav; on a tablet the app shell's rail replaces it.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    HomeTabs.index.addListener(_onTab);
    // A notification tapped before the app was open waits for the home page.
    WidgetsBinding.instance.addPostFrameCallback((_) => NotificationOpenService.openPending());
  }

  @override
  void dispose() {
    HomeTabs.index.removeListener(_onTab);
    super.dispose();
  }

  void _go(int index) => HomeTabs.index.value = index;

  void _onTab() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final index = HomeTabs.index.value.clamp(0, HomeTabs.count - 1);
    final rail = DsLayout.hasRail(context);
    return PopScope(
      canPop: index == HomeTabs.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _go(HomeTabs.home);
      },
      child: Scaffold(
        backgroundColor: context.ds.bg,
        bottomNavigationBar: rail
            ? null
            : DsBottomNav(
                label: S.of(context).navMain,
                items: AppShell.items(S.of(context)),
                index: index,
                onTap: _go,
              ),
        body: IndexedStack(
          index: index,
          sizing: StackFit.expand,
          children: [
            HomeTab(
              onCalendar: () => _go(HomeTabs.calendar),
              // Home sends a new member here to turn the notifications on.
              onSettings: () {
                HomeTabs.settingsSection.value = SettingsSection.notifications;
                _go(HomeTabs.settings);
              },
            ),
            const MyCommitteesPage(),
            const CalenderScreen(),
            const MenuScreen(),
          ],
        ),
      ),
    );
  }
}

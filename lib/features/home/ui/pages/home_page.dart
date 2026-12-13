import 'package:flutter/material.dart';
import 'package:mms/services/notification_open_service.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/home/ui/pages/home_tab.dart';
import 'package:mms/features/home/ui/widgets/bottom_nav_widget.dart';
import 'package:mms/features/home/ui/widgets/menu_screen.dart';
import 'package:mms/features/meetings/ui/pages/calender_screen.dart';

/// The Home tab on show (0 Home, 1 Calendar, 2 Settings). The tablet side
/// menu sets it too.
abstract final class HomeTabs {
  static final index = ValueNotifier<int>(0);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: HomeTabs.index.value);
    pageIndex = HomeTabs.index.value;
    HomeTabs.index.addListener(_onTab);
    // A notification tapped before the app was open waits for the home page.
    WidgetsBinding.instance.addPostFrameCallback((_) => NotificationOpenService.openPending());
  }

  @override
  void dispose() {
    HomeTabs.index.removeListener(_onTab);
    _pageController.dispose();
    super.dispose();
  }

  var pageIndex = 0;

  void _go(int index) => HomeTabs.index.value = index;

  void _onTab() {
    final index = HomeTabs.index.value;
    if (index == pageIndex) return;
    pageIndex = index;
    if (_pageController.hasClients) setState(() => _pageController.jumpToPage(index));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: pageIndex == 0,
      onPopInvoked: (didPop) {
        if (pageIndex != 0) _go(0);
      },
      child: Scaffold(
        backgroundColor: context.mc.bg,
        // The floating nav bar sits over the tabs; each tab adds bottom padding.
        extendBody: true,
        // Tablets have the side menu instead.
        bottomNavigationBar: McLayout.tablet ? null : NewNav(onChange: _go, controller: _pageController),
        body: SizedBox.expand(
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              HomeTab(onCalendar: () => _go(1), onSettings: () => _go(2)),
              // Home and Calendar run their bands under the status bar; Settings keeps clear of it.
              const CalenderScreen(),
              const SafeArea(bottom: false, child: MenuScreen()),
            ],
          ),
        ),
      ),
    );
  }
}

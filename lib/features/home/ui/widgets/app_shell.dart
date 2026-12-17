import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/home/ui/pages/home_page.dart';
import 'package:mms/features/home/ui/widgets/settings_screen.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The one adaptive shell around every page once the user is signed in.
///
/// On a window at least [DsLayout.railFrom] wide it puts the side rail
/// (Home, Committees, Calendar, Settings, then notifications and the profile
/// avatar) beside the page. Narrower windows show the page as it is; the Home
/// page carries the bottom nav itself. Pages read [DsLayout.hasRail].
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  /// The four main destinations, in nav order (see [HomeTabs]).
  static List<DsNavItem> items(S s) => [
    DsNavItem(icon: Symbols.home_rounded, label: s.navHome),
    DsNavItem(icon: Symbols.groups_rounded, label: s.tbCommittees),
    DsNavItem(icon: Symbols.calendar_month_rounded, label: s.navCalendar),
    DsNavItem(icon: Symbols.settings_rounded, label: s.navSettings),
  ];

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  /// Pages shown without the rail: before signing in, and full-screen video.
  static const _bare = {
    RouteName.splash,
    RouteName.welcomeScreen,
    RouteName.login,
    RouteName.signup,
    RouteName.forgetPassword,
    RouteName.resetPasswordPage,
    RouteName.confirmCode,
    RouteName.otpPassword,
    RouteName.donePage,
    RouteName.fullScreen,
  };

  /// Pages that belong to a committee: the rail keeps "Committees" lit.
  static const _committeePages = {
    RouteName.committeePage,
    RouteName.myCommittees,
    RouteName.committeeMembers,
    RouteName.calenderMeetings,
    RouteName.circulations,
    RouteName.circulation,
    RouteName.workload,
    RouteName.compliance,
    RouteName.annualReport,
    RouteName.recommendations,
  };

  final _bodyKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    goRouter.routerDelegate.addListener(_changed);
    HomeTabs.index.addListener(_changed);
  }

  @override
  void dispose() {
    goRouter.routerDelegate.removeListener(_changed);
    HomeTabs.index.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// The page on top: pushed pages carry their own address.
  Uri get _top {
    final config = goRouter.routerDelegate.currentConfiguration;
    if (config.isEmpty) return Uri();
    final last = config.last;
    return last is ImperativeRouteMatch ? last.matches.uri : config.uri;
  }

  void _goTab(int tab) {
    HomeTabs.index.value = tab;
    if (_top.path != RouteName.home) goRouter.goNamed(RouteName.home);
  }

  void _push(String name) {
    if (_top.path == name) return;
    goRouter.pushNamed(name);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final top = _top;
    final rail = media.size.width >= DsLayout.railFrom && AppProvider.isLogin && !_bare.contains(top.path);

    final body = KeyedSubtree(key: _bodyKey, child: widget.child);
    if (!rail) return DsShellScope(hasRail: false, child: body);

    return DsShellScope(
      hasRail: true,
      child: Row(
        children: [
          _rail(top),
          Expanded(
            child: LayoutBuilder(
              // The page sees its own width and no start padding.
              builder: (context, box) => MediaQuery(
                data: media.copyWith(
                  size: Size(box.maxWidth, media.size.height),
                  padding: media.padding.copyWith(left: 0, right: 0),
                  viewPadding: media.viewPadding.copyWith(left: 0, right: 0),
                ),
                child: body,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rail(Uri top) {
    final s = S.of(context);
    final path = top.path;
    final int? active = switch (path) {
      RouteName.home => HomeTabs.index.value.clamp(0, HomeTabs.count - 1),
      _ when _committeePages.contains(path) => HomeTabs.committees,
      _ => null,
    };

    // The rail sits outside the router's Navigator, so it gets its own Material.
    return Material(
      type: MaterialType.transparency,
      child: DsRail(
        label: s.navMain,
        items: AppShell.items(s),
        index: active,
        onTap: _goTab,
        mark: const McLogoMark(size: 40),
        footer: [
          BlocBuilder<NotificationsCubit, NotificationsInitial>(
            builder: (context, state) {
              final unread = state.result.any((e) => !state.readIds.contains(e.id));
              return DsIconButton(
                icon: Symbols.notifications_rounded,
                tooltip: s.notifications,
                dot: unread,
                filled: path == RouteName.notifications,
                color: path == RouteName.notifications ? context.ds.primary : null,
                showTooltip: false,
                onPressed: () => _push(RouteName.notifications),
              );
            },
          ),
          const SizedBox(height: 8),
          BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
            builder: (context, _) {
              final party = AppProvider.getParty;
              return Semantics(
                button: true,
                label: s.navMyProfile,
                excludeSemantics: true,
                child: InkResponse(
                  // The rail's tablet shows the profile beside the settings.
                  onTap: () {
                    HomeTabs.settingsSection.value = SettingsSection.profile;
                    _goTab(HomeTabs.settings);
                  },
                  radius: 26,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: DsAvatar(name: party.name, photoUrl: party.personalPhoto),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

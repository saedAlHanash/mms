import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/home/ui/pages/home_page.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// On a tablet, puts the side menu beside every page once the user is signed
/// in (design plan D13). On a phone, or before signing in, the page is shown
/// as it is.
class TabletShell extends StatefulWidget {
  const TabletShell({super.key, required this.child});

  final Widget child;

  @override
  State<TabletShell> createState() => _TabletShellState();
}

class _TabletShellState extends State<TabletShell> {
  /// Pages shown without the menu: before signing in, and full-screen video.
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

  /// Pages that belong to a committee: the menu keeps "Committees" lit.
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

  /// Set when the user folds or unfolds the menu; until then it follows the width.
  bool? _collapsed;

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

  void _home(int tab) {
    HomeTabs.index.value = tab;
    if (_top.path != RouteName.home) goRouter.goNamed(RouteName.home);
  }

  void _push(String name, {Map<String, String> query = const {}}) {
    final top = _top;
    if (top.path == name && top.queryParameters[RouteParam.id] == query[RouteParam.id]) return;
    goRouter.pushNamed(name, queryParameters: query);
  }

  void _onItem(String id) {
    switch (id) {
      case 'home':
        _home(0);
      case 'calendar':
        _home(1);
      case 'settings':
        _home(2);
      case 'notifications':
        _push(RouteName.notifications);
      case 'committees':
        _push(RouteName.myCommittees);
      case 'profile':
        _push(RouteName.profile);
    }
  }

  void _onSub(String item, String sub) {
    final committee = context.read<MyCommitteesCubit>().state.result.where((e) => e.id == sub).firstOrNull;
    if (committee == null) return;
    AppProvider.setCommittee = committee;
    _push(RouteName.committeePage, query: {RouteParam.id: committee.id});
  }

  Future<void> _logout() async {
    final navigator = goRouter.routerDelegate.navigatorKey.currentContext;
    if (navigator == null) return;
    final s = S.of(navigator);
    final ok = await showMcConfirmSheet(
      navigator,
      title: s.logoutQuestion,
      text: s.logoutDescription,
      go: s.logout,
      icon: Symbols.logout_rounded,
    );
    if (ok) AppProvider.logout();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final top = _top;
    final show = media.size.shortestSide >= McLayout.breakpoint && AppProvider.isLogin && !_bare.contains(top.path);
    final collapsed = _collapsed ?? media.size.width < 1000;

    return Row(
      children: [
        if (show) _menu(top, collapsed) else const SizedBox.shrink(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) => MediaQuery(
              data: media.copyWith(size: Size(box.maxWidth, media.size.height)),
              child: KeyedSubtree(key: _bodyKey, child: widget.child),
            ),
          ),
        ),
      ],
    );
  }

  Widget _menu(Uri top, bool collapsed) {
    final s = S.of(context);
    final path = top.path;
    final String? active = switch (path) {
      RouteName.home => const ['home', 'calendar', 'settings'][HomeTabs.index.value.clamp(0, 2)],
      RouteName.notifications => 'notifications',
      RouteName.profile => 'profile',
      _ when _committeePages.contains(path) => 'committees',
      _ => null,
    };
    final activeSub = path == RouteName.committeePage ? top.queryParameters[RouteParam.id] : null;

    return BlocBuilder<NotificationsCubit, NotificationsInitial>(
      builder: (context, notifications) => BlocBuilder<MyCommitteesCubit, MyCommitteesInitial>(
        builder: (context, committees) {
          final unread = notifications.result.where((e) => !notifications.readIds.contains(e.id)).length;
          return McSideNav(
            product: s.tbProduct,
            collapsed: collapsed,
            collapseLabel: collapsed ? s.tbExpand : s.tbCollapse,
            onCollapse: () => setState(() => _collapsed = !collapsed),
            active: active,
            activeSub: activeSub,
            onItem: _onItem,
            onSub: _onSub,
            groups: [
              McSideGroup(
                label: s.tbMain,
                items: [
                  McSideItem(id: 'home', icon: Symbols.home_rounded, color: McSideNav.cyan, label: s.navHome),
                  McSideItem(
                    id: 'calendar',
                    icon: Symbols.calendar_month_rounded,
                    color: McSideNav.amber,
                    label: s.navCalendar,
                  ),
                  McSideItem(
                    id: 'notifications',
                    icon: Symbols.notifications_rounded,
                    color: McSideNav.pink,
                    label: s.notifications,
                    badge: unread,
                  ),
                ],
              ),
              McSideGroup(
                label: s.tbMyWork,
                items: [
                  McSideItem(
                    id: 'committees',
                    icon: Symbols.groups_rounded,
                    color: McSideNav.teal,
                    label: s.tbCommittees,
                    subs: [for (final item in committees.result) McSideSub(id: item.id, label: item.name)],
                  ),
                ],
              ),
              McSideGroup(
                label: s.tbAccount,
                items: [
                  McSideItem(id: 'profile', icon: Symbols.person_rounded, color: McSideNav.violet, label: s.profile),
                  McSideItem(id: 'settings', icon: Symbols.settings_rounded, color: McSideNav.slate, label: s.navSettings),
                ],
              ),
            ],
            user: (collapsed) => BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
              builder: (context, _) => _UserCard(
                collapsed: collapsed,
                onOpen: () => _push(RouteName.profile),
                onLogout: _logout,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// The user at the foot of the menu, with sign out.
class _UserCard extends StatelessWidget {
  const _UserCard({required this.collapsed, required this.onOpen, required this.onLogout});

  final bool collapsed;
  final VoidCallback onOpen;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final party = AppProvider.getParty;
    final avatar = CommitteeAvatar(name: party.name, photo: party.personalPhoto, tone: McTone.s, size: 38);
    final radius = BorderRadius.circular(16);

    if (collapsed) {
      return Semantics(
        button: true,
        label: s.profile,
        child: InkWell(customBorder: const CircleBorder(), onTap: onOpen, child: Center(child: avatar)),
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .07),
        borderRadius: radius,
        border: Border.all(color: Colors.white.withValues(alpha: .09)),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              borderRadius: radius,
              onTap: onOpen,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(9, 9, 4, 9),
                child: Row(
                  children: [
                    avatar,
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DrawableText(
                            text: party.name,
                            size: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            maxLines: 1,
                          ),
                          DrawableText(
                            text: s.viewProfile,
                            size: 11.5,
                            color: McSideNav.ink.withValues(alpha: .66),
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Semantics(
            button: true,
            label: s.logout,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onLogout,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: McIcon(
                    Symbols.logout_rounded,
                    size: 20,
                    color: McSideNav.ink.withValues(alpha: .82),
                    mirror: true,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Glass pill for the tablet's top bar (`.tb2-grp`): language, theme and the
/// notifications bell with the unread count.
class TabletQuickPill extends StatelessWidget {
  const TabletQuickPill({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    Widget button({required IconData icon, required String label, required VoidCallback onTap, int badge = 0}) {
      return Semantics(
        button: true,
        label: label,
        child: InkResponse(
          onTap: onTap,
          radius: 24,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                McIcon(icon, size: 21, color: c.heroInk),
                if (badge > 0)
                  PositionedDirectional(
                    top: 4,
                    end: 2,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 18),
                      height: 18,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: c.bad,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: c.hero, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: DrawableText(
                        text: badge > 99 ? '99+' : '$badge',
                        size: 10,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return BlocBuilder<NotificationsCubit, NotificationsInitial>(
      builder: (context, state) {
        final unread = state.result.where((e) => !state.readIds.contains(e.id)).length;
        return Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: Colors.white.withValues(alpha: .24)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                button: true,
                label: s.authChangeLanguage,
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(99),
                    onTap: () => MyApp.setLocale(context, ar ? 'en' : 'ar'),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 44),
                      padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 14, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          McIcon(Symbols.translate_rounded, size: 19, color: c.heroBtnInk),
                          const SizedBox(width: 6),
                          DrawableText(
                            text: s.authOtherLanguage,
                            size: 12.5,
                            fontWeight: FontWeight.w700,
                            color: c.heroBtnInk,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              button(
                icon: c.isDark ? Symbols.light_mode_rounded : Symbols.dark_mode_rounded,
                label: c.isDark ? s.stLightMode : s.stDarkMode,
                onTap: () => MyApp.setThemeMode(context, c.isDark ? ThemeMode.light : ThemeMode.dark),
              ),
              button(
                icon: Symbols.notifications_rounded,
                label: s.notifications,
                badge: unread,
                onTap: () => context.pushNamed(RouteName.notifications),
              ),
            ],
          ),
        );
      },
    );
  }
}

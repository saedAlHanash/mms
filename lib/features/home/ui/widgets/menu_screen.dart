import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/home/ui/widgets/bottom_nav_widget.dart';
import 'package:mms/features/notice_preferences/bloc/notice_preferences_cubit/notice_preferences_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/services/app_info_service.dart';

/// Home "Settings" tab (S12): your card on the band opens the profile; then
/// preferences (push, dark mode, language), help, logout and the footer.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  /// The switch's value while a push change is being saved.
  bool? _push;

  /// The last push change could not be saved.
  bool _pushFailed = false;

  Future<void> _setPush(bool value) async {
    if (_push != null) return;
    setState(() {
      _push = value;
      _pushFailed = false;
    });
    final ok = await context.read<NoticePreferencesCubit>().setPush(value);
    if (!mounted) return;
    // A failed save slides the switch back to the saved value.
    setState(() {
      _push = null;
      _pushFailed = !ok;
    });
    if (!ok) {
      McToast.show(
        context,
        title: S.of(context).stSaveFail,
        tone: McTone.bad,
        icon: Symbols.error_rounded,
      );
    }
  }

  Future<void> _openLanguage() async {
    final current = AppSharedPreference.getLocal == 'ar' ? 'ar' : 'en';
    final code = await showMcSheet<String>(
      context,
      title: S.of(context).language,
      subtitle: S.of(context).stLangSub,
      icon: Symbols.translate_rounded,
      tone: McTone.a,
      child: _LanguageSheet(current: current),
    );
    if (code == null || code == current || !mounted) return;
    MyApp.setLocale(context, code);
  }

  Future<void> _logout() async {
    final s = S.of(context);
    final ok = await showMcConfirmSheet(
      context,
      title: s.logoutQuestion,
      text: s.logoutDescription,
      go: s.logout,
      icon: Symbols.logout_rounded,
    );
    if (ok) AppProvider.logout();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final party = AppProvider.getParty;
    final arabic = AppSharedPreference.getLocal == 'ar';

    return BlocListener<LoggedPartyCubit, LoggedPartyInitial>(
      listenWhen: (p, n) => n.done,
      listener: (context, state) => setState(() {}),
      child: Scaffold(
        backgroundColor: c.bg,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: McHeroBand(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    McHeroBar(title: s.navSettings, showBack: false),
                    const SizedBox(height: 12),
                    McRise(
                      step: 1,
                      child: _MeCard(
                        name: party.name,
                        photo: party.personalPhoto,
                        onTap: () => context.pushNamed(RouteName.profile),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(context.wide ? 24 : 16, 16, context.wide ? 24 : 16, homeNavBarSpace),
              // Tablet: preferences beside help, logout and the footer.
              sliver: SliverToBoxAdapter(
                child: McTwoColumns(
                  gap: 14,
                  start: McRise(
                    step: 2,
                    child: _Group(
                      icon: Symbols.tune_rounded,
                      title: s.preferences,
                      rows: [
                        BlocBuilder<NoticePreferencesCubit, NoticePreferencesInitial>(
                          builder: (context, state) {
                            final saved = state.result.groups.isEmpty
                                ? AppSharedPreference.getNotificationState
                                : state.result.allPush;
                            final on = _push ?? saved;
                            return _Row(
                              icon: Symbols.notifications_rounded,
                              tone: McTone.warn,
                              title: s.notification,
                              sub: _pushFailed ? s.stSaveFail : (on ? s.stPushOn : s.stPushOff),
                              subBad: _pushFailed,
                              onTap: () => _setPush(!on),
                              trailing: _Switch(value: on, label: s.notification, onChanged: _setPush),
                            );
                          },
                        ),
                        _Row(
                          icon: c.isDark ? Symbols.dark_mode_rounded : Symbols.light_mode_rounded,
                          tone: McTone.s,
                          title: s.stDarkMode,
                          sub: c.isDark ? s.stDarkOn : s.stDarkOff,
                          onTap: () => MyApp.setThemeMode(context, c.isDark ? ThemeMode.light : ThemeMode.dark),
                          trailing: _Switch(
                            value: c.isDark,
                            label: s.stDarkMode,
                            onChanged: (v) => MyApp.setThemeMode(context, v ? ThemeMode.dark : ThemeMode.light),
                          ),
                        ),
                        _Row(
                          icon: Symbols.translate_rounded,
                          tone: McTone.a,
                          title: s.language,
                          onTap: _openLanguage,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              DrawableText(
                                text: arabic ? 'العربية' : 'English',
                                size: 13.5,
                                fontWeight: FontWeight.w600,
                                color: c.muted,
                              ),
                              const SizedBox(width: 2),
                              McIcon(Symbols.chevron_right_rounded, size: 22, color: c.faint, mirror: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  end: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      McRise(
                        step: 3,
                        child: _Group(
                          icon: Symbols.help_rounded,
                          tone: McTone.a,
                          title: s.help,
                          rows: [
                            _Row(
                              icon: Symbols.support_agent_rounded,
                              tone: McTone.p,
                              title: s.support,
                              sub: s.phoneCall,
                              onTap: () => LauncherHelper.callPhone(phone: '+966500641544'),
                              trailing: _CallButton(
                                label: s.stCallSupport,
                                onTap: () => LauncherHelper.callPhone(phone: '+966500641544'),
                              ),
                            ),
                            _Row(
                              icon: Symbols.policy_rounded,
                              tone: McTone.s,
                              title: s.policy,
                              onTap: () => LauncherHelper.openPage('https://dart-quicktype.netlify.app/'),
                              trailing: McIcon(Symbols.open_in_new_rounded, size: 20, color: c.faint, mirror: true),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      McRise(
                        step: 4,
                        child: McCard(
                          padding: EdgeInsets.zero,
                          onTap: _logout,
                          child: Container(
                            constraints: const BoxConstraints(minHeight: 60),
                            padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 10, 10),
                            child: Row(
                              children: [
                                const McTile(Symbols.logout_rounded, tone: McTone.bad, size: McTileSize.sm),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: DrawableText(
                                    text: s.logout,
                                    size: 15,
                                    fontWeight: FontWeight.w700,
                                    color: c.bad,
                                  ),
                                ),
                                McIcon(Symbols.chevron_right_rounded, size: 22, color: c.faint, mirror: true),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      McRise(step: 5, child: _Footer(version: AppInfoService.appInfo.version)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The glass card on the band: avatar, name and "View profile ›".
class _MeCard extends StatelessWidget {
  const _MeCard({required this.name, required this.photo, required this.onTap});

  final String name;
  final String photo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final radius = BorderRadius.circular(22);
    return Semantics(
      button: true,
      label: S.of(context).viewProfile,
      child: Material(
        color: Colors.white.withValues(alpha: .14),
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: Colors.white.withValues(alpha: .24)),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 10, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: .9),
                  ),
                  child: CommitteeAvatar(name: name, photo: photo, size: 58),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        header: true,
                        child: DrawableText(
                          text: name,
                          size: 19,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      DrawableText(
                        text: S.of(context).viewProfile,
                        size: 13,
                        fontWeight: FontWeight.w600,
                        color: c.heroInk.withValues(alpha: .84),
                      ),
                    ],
                  ),
                ),
                McIcon(Symbols.chevron_right_rounded, size: 24, color: c.heroInk, mirror: true),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A card with a header and its rows split by hairlines.
class _Group extends StatelessWidget {
  const _Group({required this.icon, required this.title, required this.rows, this.tone = McTone.p});

  final IconData icon;
  final String title;
  final McTone tone;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          McCardHeader(title: title, icon: icon, tone: tone),
          for (final (i, row) in rows.indexed) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 62),
                child: Divider(height: 1, color: c.line),
              ),
            row,
          ],
        ],
      ),
    );
  }
}

/// Tile, title (and a line under it), then what sits at the end.
class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.tone,
    required this.title,
    this.sub,
    this.subBad = false,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final McTone tone;
  final String title;
  final String? sub;
  final bool subBad;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 62),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 9, 10, 9),
        child: Row(
          children: [
            McTile(icon, tone: tone, size: McTileSize.sm),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DrawableText(text: title, size: 15, fontWeight: FontWeight.w600, color: c.ink, maxLines: 2),
                  if (sub != null)
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: DrawableText(
                        key: ValueKey(sub),
                        text: sub!,
                        size: 12,
                        fontWeight: FontWeight.w500,
                        color: subBad ? c.bad : c.muted,
                        maxLines: 2,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          ],
        ),
      ),
    );
  }
}

/// The on/off switch (`.sw12`): 48×28 track, the knob slides to the end.
class _Switch extends StatelessWidget {
  const _Switch({required this.value, required this.label, required this.onChanged});

  final bool value;
  final String label;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    const curve = Cubic(.3, 1.3, .5, 1);
    return Semantics(
      toggled: value,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: SizedBox(
          width: 52,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 48,
              height: 28,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: value ? c.btn : c.line2,
                borderRadius: BorderRadius.circular(99),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 320),
                curve: curve,
                alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: value && c.isDark ? c.onBtn : Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: .28), offset: const Offset(0, 1), blurRadius: 3),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Round call button at the end of the support row.
class _CallButton extends StatelessWidget {
  const _CallButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: c.okSoft,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(child: McIcon(Symbols.call_rounded, size: 21, color: c.ok, fill: true)),
          ),
        ),
      ),
    );
  }
}

/// "Powered by CORETECH" and the version; a long press on the version opens
/// the MeetCore widget preview in debug builds.
class _Footer extends StatelessWidget {
  const _Footer({required this.version});

  final String version;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DrawableText(text: s.stPoweredBy, size: 12, fontWeight: FontWeight.w500, color: c.muted),
            const SizedBox(width: 5),
            Directionality(
              textDirection: TextDirection.ltr,
              child: DrawableText(
                text: 'CORETECH',
                size: 12.5,
                fontWeight: FontWeight.w800,
                color: c.ink2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onLongPress: kDebugMode ? () => context.pushNamed(RouteName.mcPreview) : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(99)),
            child: DrawableText(
              text: s.stVersion(version),
              size: 11.5,
              fontWeight: FontWeight.w600,
              color: c.muted,
            ),
          ),
        ),
      ],
    );
  }
}

/// The language picker: Arabic and English with a badge, a line about the
/// writing direction, and a check on the current one. Pops the code.
class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet({required this.current});

  final String current;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _LanguageOption(
          code: 'ar',
          badge: 'ع',
          name: 'العربية',
          sub: s.stLangArSub,
          tone: McTone.a,
          on: current == 'ar',
        ),
        const SizedBox(height: 10),
        _LanguageOption(
          code: 'en',
          badge: 'EN',
          name: 'English',
          sub: s.stLangEnSub,
          tone: McTone.p,
          on: current == 'en',
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.code,
    required this.badge,
    required this.name,
    required this.sub,
    required this.tone,
    required this.on,
  });

  final String code;
  final String badge;
  final String name;
  final String sub;
  final McTone tone;
  final bool on;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = c.tone(tone);
    final radius = BorderRadius.circular(16);
    return Semantics(
      button: true,
      selected: on,
      child: Material(
        color: on ? c.pSoft : c.surf,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: on ? c.p : c.line, width: on ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => Navigator.pop(context, code),
          child: Container(
            constraints: const BoxConstraints(minHeight: 68),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: soft),
                  child: DrawableText(text: badge, size: 15, fontWeight: FontWeight.w800, color: strong),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DrawableText(text: name, size: 15.5, fontWeight: FontWeight.w700, color: c.ink),
                      DrawableText(text: sub, size: 12, fontWeight: FontWeight.w500, color: c.muted),
                    ],
                  ),
                ),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: on ? 1 : 0,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: c.btn),
                    alignment: Alignment.center,
                    child: McIcon(Symbols.check_rounded, size: 17, color: c.onBtn),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

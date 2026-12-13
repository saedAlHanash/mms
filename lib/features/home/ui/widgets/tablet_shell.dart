import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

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

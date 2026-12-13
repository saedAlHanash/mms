import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/widgets/initials_avatar.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/home/ui/widgets/tablet_shell.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The Home band (`.hh3`): the brand, the bell and the profile, today's
/// date and the greeting, whose words slide in one by one.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, this.empty = false});

  /// No committees yet: "Welcome" and "Your account is ready."
  final bool empty;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    return McHeroBand(
      padding: EdgeInsets.fromLTRB(
        context.wide ? 24 : 16,
        MediaQuery.paddingOf(context).top + 8,
        context.wide ? 24 : 16,
        64,
      ),
      child: BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
        builder: (context, _) {
          final party = AppProvider.getParty;
          final first = party.firstName.trim().isNotEmpty ? party.firstName.trim() : party.name.trim();
          final hour = DateTime.now().hour;
          final greet = empty
              ? s.homeWelcome(first)
              : hour < 12
                  ? s.homeGoodMorning(first)
                  : hour < 17
                      ? s.homeGoodAfternoon(first)
                      : s.homeGoodEvening(first);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: Row(
                  children: [
                    const McLogoMark(size: 36, on: McLogoOn.hero),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Directionality(
                            textDirection: TextDirection.ltr,
                            child: DrawableText(text: 'MeetCore', size: 18, fontWeight: FontWeight.w800, color: Colors.white),
                          ),
                          DrawableText(
                            text: s.homeProduct,
                            size: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: .8),
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                    // Tablets gather language, theme and the bell in one pill.
                    if (McLayout.tablet)
                      const TabletQuickPill()
                    else
                      BlocBuilder<NotificationsCubit, NotificationsInitial>(
                        builder: (context, state) => McGlassButton(
                          icon: Symbols.notifications_rounded,
                          tooltip: s.notifications,
                          badge: state.unreadCount,
                          onTap: () => context.pushNamed(RouteName.notifications),
                        ),
                      ),
                    const SizedBox(width: 10),
                    _Avatar(name: party.name, photo: party.personalPhoto, tooltip: s.profile),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: McRise(
                  step: 1,
                  child: McGlassPill(items: [(Symbols.calendar_today_rounded, DateFormat('EEE d MMM y', lang).format(DateTime.now()))]),
                ),
              ),
              const SizedBox(height: 8),
              _Greeting(text: greet),
              if (empty) ...[
                const SizedBox(height: 4),
                DrawableText(text: s.homeEmptyHero, size: 13, color: Colors.white.withValues(alpha: .86)),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, required this.photo, required this.tooltip});

  final String name;
  final String photo;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => context.pushNamed(RouteName.profile),
          child: SizedBox(
            width: 46,
            height: 46,
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: c.pBright),
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.heroBtnInk, width: 2)),
                    child: ClipOval(child: AppAvatar(url: photo, name: name, size: 38)),
                  ),
                ),
                PositionedDirectional(
                  bottom: 1,
                  end: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.ok,
                      border: Border.all(color: c.heroBtnInk, width: 2),
                    ),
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

/// The greeting: each word rises in 90 ms after the one before.
class _Greeting extends StatelessWidget {
  const _Greeting({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final words = text.split(' ');
    return Semantics(
      header: true,
      label: text,
      child: ExcludeSemantics(
        child: Wrap(
          spacing: 6,
          children: [
            for (var i = 0; i < words.length; i++)
              _Word(text: words[i], delay: Duration(milliseconds: 250 + i * 90)),
          ],
        ),
      ),
    );
  }
}

class _Word extends StatefulWidget {
  const _Word({required this.text, required this.delay});

  final String text;
  final Duration delay;

  @override
  State<_Word> createState() => _WordState();
}

class _WordState extends State<_Word> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
    final curve = CurvedAnimation(parent: _controller, curve: const Cubic(.2, .8, .2, 1));
    return AnimatedBuilder(
      animation: curve,
      builder: (_, child) => Opacity(
        opacity: curve.value,
        child: Transform.translate(offset: Offset(0, 14 * (1 - curve.value)), child: child),
      ),
      child: DrawableText(text: widget.text, size: 26, fontWeight: FontWeight.w800, color: Colors.white),
    );
  }
}

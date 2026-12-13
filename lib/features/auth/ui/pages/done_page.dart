import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/ui/widgets/auth_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The finish of password recovery (or account confirmation): halo rings
/// and a burst of triangles around the shield, then a sheet with what
/// changed, a five second bar and "Sign In Now".
class DonePage extends StatefulWidget {
  const DonePage({super.key, this.kind = DoneKind.passwordChanged});

  final DoneKind kind;

  @override
  State<DonePage> createState() => _DonePageState();
}

class _DonePageState extends State<DonePage> with TickerProviderStateMixin {
  /// The scene: halos, burst and the shield (plays once).
  late final _scene = AnimationController(vsync: this, duration: const Duration(milliseconds: 2100));

  /// "Taking you to Sign In": waits 1.6 s, then fills in 5 s.
  late final _auto = AnimationController(vsync: this, duration: const Duration(seconds: 5));
  final _time = DateTime.now();
  final String _phone = AppSharedPreference.getPhone;

  @override
  void initState() {
    super.initState();
    _scene.forward();
    _auto.addStatusListener((s) {
      if (s == AnimationStatus.completed) _signIn();
    });
    Future.delayed(const Duration(milliseconds: 1600), () {
      if (mounted) _auto.forward();
    });
  }

  @override
  void dispose() {
    _scene.dispose();
    _auto.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!mounted) return;
    _auto.stop();
    AppSharedPreference.removePhone();
    context.goNamed(RouteName.login);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final changed = widget.kind == DoneKind.passwordChanged;
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce) _scene.value = 1;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const Alignment(-.5, -1),
              end: const Alignment(.5, 1),
              colors: c.heroGrad,
              stops: const [0, .55, 1],
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(28, 24, 28, 40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(child: FittedBox(child: _Scene(animation: _scene, heroInk: c.heroBtnInk))),
                        const SizedBox(height: 22),
                        McRise(
                          step: 5,
                          child: Column(
                            children: [
                              DrawableText(
                                text: changed ? s.authDoneTitle : s.authVerifiedTitle,
                                size: 26,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 300),
                                child: DrawableText(
                                  text: changed ? s.authDoneBody : s.authVerifiedBody,
                                  size: 14,
                                  color: Colors.white.withValues(alpha: .86),
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              McRise(step: 4, child: _sheet(c, s, changed)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheet(McColors c, S s, bool changed) {
    final when = s.authTodayAt(DateFormat('HH:mm').format(_time));
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: c.shadowLg,
      ),
      padding: EdgeInsets.fromLTRB(20, 10, 20, 20 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: c.line2, borderRadius: BorderRadius.circular(99)),
            ),
          ),
          const SizedBox(height: 6),
          McRise(
            step: 5,
            child: _row(
              c,
              changed ? Symbols.key_rounded : Symbols.verified_user_rounded,
              McTone.ok,
              changed ? s.authDoneSaved : s.authDoneConfirmed,
              when,
            ),
          ),
          if (_phone.isNotEmpty)
            McRise(step: 6, child: _row(c, Symbols.person_rounded, McTone.p, s.authYourAccount, _phone, ltr: true)),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: _auto,
            builder: (context, _) {
              final left = (5 - 5 * _auto.value).ceil();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: DrawableText(text: s.authTakingYou, size: 12, color: c.muted)),
                      DrawableText(text: s.authSecondsShort('$left'), size: 12, color: c.muted),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: _auto.value,
                      minHeight: 4,
                      backgroundColor: c.sub,
                      color: c.pBright,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          McCtaButton(text: s.authSignInNow, icon: Symbols.login_rounded, onTap: _signIn),
          if (changed) ...[
            const SizedBox(height: 10),
            DrawableText(text: s.authNotYou, size: 12, color: c.muted, textAlign: TextAlign.center, maxLines: 2),
          ],
        ],
      ),
    );
  }

  Widget _row(McColors c, IconData icon, McTone tone, String title, String sub, {bool ltr = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          McTile(icon, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawableText(text: title, size: 14, fontWeight: FontWeight.w700, color: c.ink),
                Directionality(
                  textDirection: ltr ? TextDirection.ltr : Directionality.of(context),
                  child: DrawableText(text: sub, size: 12, color: c.muted),
                ),
              ],
            ),
          ),
          McIcon(Symbols.check_circle_rounded, color: c.ok, fill: true),
        ],
      ),
    );
  }
}

/// One triangle of the burst: where it lands, its turn, size, colour,
/// final opacity and delay (the design's `--tx --ty --r --s --c --o --dl`).
typedef _Bit = (double tx, double ty, double r, double size, Color color, double o, double delay);

const _teal = McColors.heroLogoT;
const _mint = McColors.heroLogoD;
const _gold = McColors.burstGold;
const _lilac = McColors.burstLilac;
const _white = McColors.heroLogoS;

const List<_Bit> _burst = [
  (114, -5, -78, 17, _teal, .35, .44),
  (125, 32, -82, 15, _white, .8, .37),
  (99, 72, -117, 9, _mint, .8, .36),
  (60, 108, -134, 15, _gold, .5, .49),
  (-3, 121, -86, 12, _lilac, .65, .37),
  (-58, 109, -187, 17, _teal, .8, .54),
  (-103, 96, 136, 12, _white, .5, .52),
  (-118, 54, 147, 16, _teal, .65, .5),
  (-129, 14, -253, 14, _white, .5, .58),
  (-138, -49, -255, 17, _mint, .65, .44),
  (-95, -80, 77, 10, _gold, .65, .47),
  (-38, -96, 225, 16, _lilac, .65, .53),
  (13, -112, 150, 11, _teal, .35, .47),
  (37, -105, -161, 15, _white, .8, .37),
  (91, -86, -170, 17, _teal, .65, .53),
  (132, -32, 119, 11, _white, .35, .39),
];

class _Scene extends StatelessWidget {
  const _Scene({required this.animation, required this.heroInk});

  final Animation<double> animation;
  final Color heroInk;

  /// A 0..1 progress for a part that starts at [delay] s and lasts [length] s.
  double _part(double delay, double length) {
    const total = 2.1;
    return ((animation.value * total - delay) / length).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        Widget halo(double delay, double inset, BoxDecoration deco) {
          final t = Curves.easeOutCubic.transform(_part(delay, 1.1));
          return Positioned.fill(
            left: inset,
            top: inset,
            right: inset,
            bottom: inset,
            child: Opacity(
              opacity: (t / .6).clamp(0.0, 1.0),
              child: Transform.scale(scale: .4 + .6 * t, child: DecoratedBox(decoration: deco)),
            ),
          );
        }

        final pop = _part(.15, .7);
        final popScale = pop < .7 ? .6 + (1.06 - .6) * (pop / .7) : 1.06 - .06 * ((pop - .7) / .3);
        return SizedBox(
          width: 232,
          height: 232,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              halo(
                0,
                0,
                BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [_teal.withValues(alpha: .16), _white.withValues(alpha: .04)],
                    stops: const [0, .7],
                  ),
                ),
              ),
              halo(.12, 26, BoxDecoration(shape: BoxShape.circle, border: Border.all(color: _white.withValues(alpha: .18)))),
              halo(.24, 52, BoxDecoration(shape: BoxShape.circle, color: _white.withValues(alpha: .08))),
              for (final b in _burst) _bit(b),
              Opacity(
                opacity: (pop / .7).clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: popScale,
                  child: Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(
                      color: _white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: heroInk.withValues(alpha: .35), blurRadius: 30, offset: const Offset(0, 12))],
                    ),
                    alignment: Alignment.center,
                    child: McIcon(Symbols.verified_user_rounded, size: 56, color: heroInk, fill: true),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bit(_Bit b) {
    final (tx, ty, r, size, color, o, delay) = b;
    final raw = _part(delay, 1.5);
    final t = const Cubic(.16, .84, .24, 1).transform(raw);
    final opacity = raw < .25 ? raw / .25 : 1 + (o - 1) * ((raw - .25) / .75);
    return Transform.translate(
      offset: Offset(tx * t, ty * t),
      child: Transform.rotate(
        angle: r * t * math.pi / 180,
        child: Transform.scale(
          scale: .2 + .8 * t,
          child: Opacity(
            opacity: raw == 0 ? 0 : opacity.clamp(0.0, 1.0),
            child: ClipPath(
              clipper: _TriangleClipper(),
              child: Container(width: size, height: size, color: color),
            ),
          ),
        ),
      ),
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, size.height / 2)
    ..lineTo(0, size.height)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

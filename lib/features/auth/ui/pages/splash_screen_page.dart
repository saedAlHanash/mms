import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/services/app_info_service.dart';

/// The band gradient with the logo, the tagline and the version.
class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      switch (getStartPage) {
        case StartPage.login:
          context.goNamed(RouteName.login);
        case StartPage.home:
          context.goNamed(RouteName.home);
        case StartPage.signupOtp:
        case StartPage.passwordOtp:
          context.goNamed(RouteName.confirmCode);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    String version = '';
    try {
      version = AppInfoService.appInfo.version;
    } catch (_) {}
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const Alignment(-.5, -1),
              end: const Alignment(.5, 1),
              colors: c.heroGrad,
              stops: const [0, .55, 1],
            ),
          ),
          padding: EdgeInsets.fromLTRB(32, 0, 32, 40 + MediaQuery.paddingOf(context).bottom),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const McRise(pop: true, child: McLogo(width: 168, on: McLogoOn.hero)),
                    const SizedBox(height: 22),
                    McRise(
                      step: 3,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 260),
                        child: DrawableText(
                          text: s.authTagline,
                          size: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: .86),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const McLogoLoader(size: 28, on: McLogoOn.hero),
                  ],
                ),
              ),
              McRise(
                step: 4,
                child: DrawableText(
                  text: [if (version.isNotEmpty) s.authVersion(version), 'CoreTech-MENA'].join(' · '),
                  size: 12,
                  color: Colors.white.withValues(alpha: .72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

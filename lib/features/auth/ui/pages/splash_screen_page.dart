import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Splash (N28): the mark, MeetCore, what it is and a loading bar.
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
    final c = context.ds;
    final s = S.of(context);
    final still = MediaQuery.disableAnimationsOf(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (c.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: c.surface,
        body: Stack(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const McLogoMark(size: 96),
                    const SizedBox(height: 16),
                    const AuthWordmark(size: 28),
                    const SizedBox(height: 4),
                    Text(
                      s.siProduct,
                      textAlign: TextAlign.center,
                      style: DsText.body.copyWith(color: c.muted),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 72 + MediaQuery.paddingOf(context).bottom,
              child: Center(
                child: SizedBox(
                  width: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: still ? .45 : null,
                      minHeight: 6,
                      color: c.primary,
                      backgroundColor: c.line,
                      semanticsLabel: s.loading,
                    ),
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

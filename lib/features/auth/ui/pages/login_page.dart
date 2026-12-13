import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/login_cubit/login_cubit.dart';
import 'package:mms/features/auth/bloc/login_social_cubit/login_social_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/services/app_info_service.dart';

/// Sign in: the band with the welcome, the form card riding over its edge
/// and the secure line at the bottom. A failed sign-in shows a toast and
/// paints both fields red until the user edits them.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginCubit get loginCubit => context.read<LoginCubit>();

  final _formKey = GlobalKey<FormState>();
  final _passwordFocus = FocusNode();
  bool _failed = false;

  @override
  void dispose() {
    _passwordFocus.dispose();
    McToast.hide();
    super.dispose();
  }

  void _onLogin() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    TextInput.finishAutofillContext();
    loginCubit.login();
  }

  void _clearError() {
    if (_failed) setState(() => _failed = false);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    String version = '';
    try {
      version = AppInfoService.appInfo.version;
    } catch (_) {}

    return MultiBlocListener(
      listeners: [
        BlocListener<LoginCubit, LoginInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) {
            McToast.hide();
            context.goNamed(RouteName.home);
          },
        ),
        BlocListener<LoginCubit, LoginInitial>(
          listenWhen: (p, c) => p.statuses != c.statuses && c.statuses == CubitStatuses.error,
          listener: (context, state) {
            // Account not verified yet: continue with the confirmation code.
            if (state.error.contains('not verified')) {
              context.goNamed(RouteName.confirmCode);
              return;
            }
            setState(() => _failed = true);
            McToast.show(
              context,
              title: s.authErrTitle,
              message: state.error.isEmpty ? s.authErrBody : state.error,
              tone: McTone.bad,
              duration: const Duration(seconds: 5),
            );
          },
        ),
        BlocListener<LoginSocialCubit, LoginSocialInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) => context.goNamed(RouteName.home),
        ),
      ],
      child: Scaffold(
        backgroundColor: c.bg,
        body: MediaQuery.sizeOf(context).width >= 900 ? _wide(c, s, version) : CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  McOverlap(
                    overlap: 38,
                    top: McHeroBand(
                      padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 12, 16, 58),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [AuthThemeButton(), SizedBox(width: 8), AuthLanguagePill()],
                          ),
                          const SizedBox(height: 2),
                          const McRise(pop: true, child: McLogoMark(size: 72, on: McLogoOn.hero)),
                          const SizedBox(height: 8),
                          McRise(
                            step: 1,
                            child: DrawableText(
                              text: s.authWelcome,
                              size: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          McRise(
                            step: 2,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 290),
                              child: DrawableText(
                                text: s.authWelcomeSub,
                                size: 13.5,
                                color: Colors.white.withValues(alpha: .84),
                                textAlign: TextAlign.center,
                                maxLines: 3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    bottom: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: McRise(step: 3, child: _form(c, s)),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 14, 16, 20 + MediaQuery.paddingOf(context).bottom),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        McIcon(Symbols.lock_rounded, size: 15, color: c.pIco),
                        const SizedBox(width: 6),
                        Flexible(
                          child: DrawableText(
                            text: [s.authSecureLine, if (version.isNotEmpty) s.authVersion(version)].join(' · '),
                            size: 12,
                            color: c.muted,
                            maxLines: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Tablet: the showcase beside the form, centred on the page.
  Widget _wide(McColors c, S s, String version) {
    return Row(
      children: [
        Expanded(
          flex: 108,
          child: AuthShowcase(
            version: version,
            actions: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [AuthThemeButton(), SizedBox(width: 8), AuthLanguagePill()],
            ),
          ),
        ),
        Expanded(
          flex: 100,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    McRise(
                      step: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DrawableText(text: s.authWelcome, size: 26, fontWeight: FontWeight.w800, color: c.ink),
                          const SizedBox(height: 4),
                          DrawableText(text: s.authWelcomeSub, size: 14, color: c.muted, maxLines: 3),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    McRise(step: 2, child: _form(c, s)),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        McIcon(Symbols.lock_rounded, size: 15, color: c.pIco),
                        const SizedBox(width: 6),
                        Flexible(
                          child: DrawableText(text: s.authSecureLine, size: 12, color: c.muted, maxLines: 2),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _form(McColors c, S s) {
    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.line),
        boxShadow: c.shadowLg,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            top: 0,
            start: 0,
            end: 0,
            height: 3,
            child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: [c.pBright, c.a]))),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
            child: Form(
              key: _formKey,
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DrawableText(text: s.authSignIn, size: 19, fontWeight: FontWeight.w800, color: c.ink),
                              const SizedBox(height: 2),
                              DrawableText(text: s.authSignInSub, size: 13, color: c.muted, maxLines: 2),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: McChip(s.authSecure, icon: Symbols.verified_user_rounded, line: true),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    McInput(
                      label: s.userName,
                      icon: Symbols.person_rounded,
                      ltr: true,
                      initialValue: loginCubit.state.request.userName,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.username, AutofillHints.email],
                      hasError: _failed,
                      validator: (_) => loginCubit.validateUserName,
                      onChanged: (v) {
                        loginCubit.setUserName = v;
                        _clearError();
                      },
                      onSubmitted: (_) => _passwordFocus.requestFocus(),
                    ),
                    const SizedBox(height: 15),
                    McInput(
                      label: s.password,
                      icon: Symbols.lock_rounded,
                      obscure: true,
                      ltr: true,
                      focusNode: _passwordFocus,
                      initialValue: loginCubit.state.request.password,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      hasError: _failed,
                      hint: _failed ? s.authPassHint : null,
                      hintTone: McHintTone.bad,
                      validator: (_) => loginCubit.validatePassword,
                      onChanged: (v) {
                        loginCubit.setPassword = v;
                        _clearError();
                      },
                      onSubmitted: (_) => _onLogin(),
                    ),
                    const SizedBox(height: 9),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: McPillButton(
                        text: s.forgetPassword,
                        icon: Symbols.lock_reset_rounded,
                        onTap: () => context.pushNamed(RouteName.forgetPassword),
                      ),
                    ),
                    const SizedBox(height: 9),
                    BlocBuilder<LoginCubit, LoginInitial>(
                      builder: (_, state) => McCtaButton(
                        text: s.authSignIn,
                        icon: Symbols.login_rounded,
                        loading: state.statuses.loading,
                        onTap: _onLogin,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/login_cubit/login_cubit.dart';
import 'package:mms/features/auth/bloc/login_social_cubit/login_social_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Sign in (N1, TN1): work email, password, the error note when the server
/// refuses, the forgot link and Sign in.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginCubit get loginCubit => context.read<LoginCubit>();

  final _formKey = GlobalKey<FormState>();
  final _passwordFocus = FocusNode();

  /// The server's answer to the last failed try, shown under the fields.
  String? _error;

  @override
  void dispose() {
    _passwordFocus.dispose();
    super.dispose();
  }

  void _onLogin() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    TextInput.finishAutofillContext();
    loginCubit.login();
  }

  void _clearError() {
    if (_error != null) setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final wide = authWide(context);
    return MultiBlocListener(
      listeners: [
        BlocListener<LoginCubit, LoginInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) => context.goNamed(RouteName.home),
        ),
        BlocListener<LoginCubit, LoginInitial>(
          listenWhen: (p, c) => p.statuses != c.statuses && c.statuses == CubitStatuses.error,
          listener: (context, state) {
            // Account not verified yet: continue with the confirmation code.
            if (state.error.contains('not verified')) {
              context.goNamed(RouteName.confirmCode);
              return;
            }
            setState(() => _error = state.error.isEmpty ? s.siFailed : state.error);
          },
        ),
        BlocListener<LoginSocialCubit, LoginSocialInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) => context.goNamed(RouteName.home),
        ),
      ],
      child: AuthLayout(
        language: true,
        help: true,
        center: true,
        child: Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeading(title: s.siTitle, sub: s.siSub),
                SizedBox(height: wide ? 28 : 32),
                DsTextField(
                  label: s.siEmail,
                  hint: s.siEmailHint,
                  initialValue: loginCubit.state.request.userName,
                  textDirection: TextDirection.ltr,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.username, AutofillHints.email],
                  validator: (_) => loginCubit.validateUserName,
                  onChanged: (v) {
                    loginCubit.setUserName = v;
                    _clearError();
                  },
                  onSubmitted: (_) => _passwordFocus.requestFocus(),
                ),
                const SizedBox(height: 16),
                AuthPasswordField(
                  label: s.siPassword,
                  hint: s.siPasswordHint,
                  focusNode: _passwordFocus,
                  initialValue: loginCubit.state.request.password,
                  textInputAction: TextInputAction.done,
                  hasError: _error != null,
                  validator: (_) => loginCubit.validatePassword,
                  onChanged: (v) {
                    loginCubit.setPassword = v;
                    _clearError();
                  },
                  onSubmitted: (_) => _onLogin(),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Semantics(
                    liveRegion: true,
                    child: DsNote(text: _error!, icon: Symbols.error_rounded, tone: DsTone.warn),
                  ),
                ],
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: DsLink(label: s.siForgot, onTap: () => context.pushNamed(RouteName.forgetPassword)),
                ),
                SizedBox(height: wide ? 28 : 32),
                BlocBuilder<LoginCubit, LoginInitial>(
                  builder: (_, state) =>
                      DsButton(label: s.siTitle, loading: state.statuses.loading, onPressed: _onLogin),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

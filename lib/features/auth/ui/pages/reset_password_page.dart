import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/reset_password_cubit/reset_password_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Password recovery, step 3 (N29): the new password twice and the rules.
/// Save wakes up once every rule is met and both fields match.
class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  late final ResetPasswordCubit resetPassCubit = context.read<ResetPasswordCubit>();
  final _formKey = GlobalKey<FormState>();
  final _confirmFocus = FocusNode();
  String _password = '';
  String _confirm = '';

  @override
  void initState() {
    super.initState();
    _password = resetPassCubit.state.request.password ?? '';
    _confirm = resetPassCubit.state.request.passwordConfirmation ?? '';
  }

  @override
  void dispose() {
    _confirmFocus.dispose();
    super.dispose();
  }

  bool get _matches => _confirm.isNotEmpty && _confirm == _password;

  bool get _ready => AuthPasswordRules(_password).ok && _matches;

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_ready || !_formKey.currentState!.validate()) return;
    resetPassCubit.resetPassword();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final mismatch = _confirm.isNotEmpty && !_password.startsWith(_confirm);
    return BlocListener<ResetPasswordCubit, ResetPasswordInitial>(
      listenWhen: (p, c) => c.done,
      listener: (context, state) => context.goNamed(RouteName.donePage, extra: DoneKind.passwordChanged),
      child: AuthLayout(
        onBack: () {
          AppSharedPreference.removePhone();
          context.goNamed(RouteName.login);
        },
        child: Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeading(title: s.siNewTitle, sub: s.siNewSub),
                const SizedBox(height: 28),
                AuthPasswordField(
                  label: s.siNewLabel,
                  hint: s.siNewLabel,
                  newPassword: true,
                  initialValue: _password,
                  textInputAction: TextInputAction.next,
                  validator: (_) => resetPassCubit.validatePassword,
                  onChanged: (v) {
                    resetPassCubit.setPassword = v;
                    setState(() => _password = v);
                  },
                  onSubmitted: (_) => _confirmFocus.requestFocus(),
                ),
                const SizedBox(height: 16),
                AuthPasswordField(
                  label: s.siNewAgain,
                  hint: s.siNewAgain,
                  toggle: false,
                  newPassword: true,
                  focusNode: _confirmFocus,
                  initialValue: _confirm,
                  textInputAction: TextInputAction.done,
                  errorText: mismatch ? s.passwordNotMatch : null,
                  validator: (_) => resetPassCubit.validateConfirmPassword,
                  onChanged: (v) {
                    resetPassCubit.setConfirmPassword = v;
                    setState(() => _confirm = v);
                  },
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 28),
                AuthRuleList(password: _password),
                const SizedBox(height: 28),
                BlocBuilder<ResetPasswordCubit, ResetPasswordInitial>(
                  builder: (_, state) =>
                      DsButton(label: s.siSave, loading: state.loading, onPressed: _ready ? _submit : null),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

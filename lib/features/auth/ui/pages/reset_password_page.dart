import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/reset_password_cubit/reset_password_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Recovery step 3: the new password, its strength and the confirmation.
/// The button wakes up once every rule is met and both fields match.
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
    final c = context.mc;
    final s = S.of(context);
    final mismatch = _confirm.isNotEmpty && _password.startsWith(_confirm) == false;
    return BlocListener<ResetPasswordCubit, ResetPasswordInitial>(
      listenWhen: (p, c) => c.done,
      listener: (context, state) => context.goNamed(RouteName.donePage, extra: DoneKind.passwordChanged),
      child: AuthStepScaffold(
        title: s.authResetBar,
        step: 2,
        onBackToSignIn: () {
          AppSharedPreference.removePhone();
          context.goNamed(RouteName.login);
        },
        cta: BlocBuilder<ResetPasswordCubit, ResetPasswordInitial>(
          builder: (_, state) => McCtaButton(
            text: s.authChangePassword,
            icon: Symbols.key_rounded,
            loading: state.loading,
            enabled: _ready,
            onTap: _submit,
          ),
        ),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              McRise(
                pop: true,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(color: c.pSoft, borderRadius: BorderRadius.circular(16)),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.password_rounded, size: 28, color: c.pIco),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: McRise(step: 1, child: AuthStepTitle(title: s.authNewPassTitle, body: s.authNewPassBody)),
              ),
            ],
          ),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McRise(
                  step: 2,
                  child: McInput(
                    label: s.authNewPass,
                    icon: Symbols.lock_rounded,
                    obscure: true,
                    ltr: true,
                    initialValue: _password,
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.next,
                    validator: (_) => resetPassCubit.validatePassword,
                    onChanged: (v) {
                      resetPassCubit.setPassword = v;
                      setState(() => _password = v);
                    },
                    onSubmitted: (_) => _confirmFocus.requestFocus(),
                  ),
                ),
                const SizedBox(height: 12),
                McRise(step: 3, child: AuthStrengthCard(password: _password)),
                const SizedBox(height: 12),
                McRise(
                  step: 4,
                  child: McInput(
                    label: s.authConfirmPass,
                    icon: Symbols.lock_reset_rounded,
                    obscure: true,
                    ltr: true,
                    focusNode: _confirmFocus,
                    initialValue: _confirm,
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.done,
                    hasError: mismatch,
                    hint: _matches ? s.authMatch : (mismatch ? s.passwordNotMatch : null),
                    hintTone: _matches ? McHintTone.ok : McHintTone.bad,
                    trailing: _matches ? McIcon(Symbols.check_circle_rounded, color: c.ok, fill: true) : null,
                    validator: (_) => resetPassCubit.validateConfirmPassword,
                    onChanged: (v) {
                      resetPassCubit.setConfirmPassword = v;
                      setState(() => _confirm = v);
                    },
                    onSubmitted: (_) => _submit(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

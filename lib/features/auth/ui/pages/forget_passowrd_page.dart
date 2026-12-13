import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/forget_password_cubit/forget_password_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Recovery step 1: the phone number, then a code by SMS.
class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key, this.phone});

  final String? phone;

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  late final ForgetPasswordCubit forgetPasswordCubit = context.read<ForgetPasswordCubit>();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.phone != null) forgetPasswordCubit.state.phoneC.text = widget.phone!;
  }

  void _send() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    forgetPasswordCubit.forgetPassword();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final phoneC = forgetPasswordCubit.state.phoneC;
    return BlocListener<ForgetPasswordCubit, ForgetPasswordInitial>(
      listenWhen: (p, c) => c.done,
      listener: (context, state) => context.goNamed(RouteName.otpPassword),
      child: AuthStepScaffold(
        title: s.authForgotBar,
        step: 0,
        onBackToSignIn: () => context.goNamed(RouteName.login),
        cta: ListenableBuilder(
          listenable: phoneC,
          builder: (context, _) => BlocBuilder<ForgetPasswordCubit, ForgetPasswordInitial>(
            builder: (_, state) => McCtaButton(
              text: s.authSendCode,
              icon: Symbols.sms_rounded,
              loading: state.loading,
              enabled: phoneC.text.trim().isNotEmpty,
              onTap: _send,
            ),
          ),
        ),
        children: [
          const McRise(pop: true, child: AuthIllustration(icon: Symbols.lock_reset_rounded)),
          McRise(step: 1, child: AuthStepTitle(title: s.authRecoverTitle, body: s.authRecoverBody)),
          McRise(
            step: 2,
            child: Form(
              key: _formKey,
              child: McInput(
                label: s.phoneNumber,
                icon: Symbols.call_rounded,
                controller: phoneC,
                ltr: true,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.send,
                autofillHints: const [AutofillHints.telephoneNumber],
                hint: s.authPhoneHint,
                validator: (v) => (v ?? '').trim().isEmpty ? '${s.phoneNumber} ${s.is_required}' : null,
                onSubmitted: (_) => _send(),
              ),
            ),
          ),
          const McRise(step: 3, child: AuthHowCard()),
        ],
      ),
    );
  }
}

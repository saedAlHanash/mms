import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/forget_password_cubit/forget_password_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Password recovery, step 1 (N14): the phone number, then a code by SMS.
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
      child: AuthLayout(
        onBack: () => context.goNamed(RouteName.login),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthHeading(title: s.siResetTitle, sub: s.siResetSub),
              const SizedBox(height: 32),
              DsTextField(
                label: s.siPhone,
                controller: phoneC,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.send,
                autofillHints: const [AutofillHints.telephoneNumber],
                validator: (v) => (v ?? '').trim().isEmpty ? '${s.phoneNumber} ${s.is_required}' : null,
                onSubmitted: (_) => _send(),
              ),
              const SizedBox(height: 32),
              ListenableBuilder(
                listenable: phoneC,
                builder: (context, _) => BlocBuilder<ForgetPasswordCubit, ForgetPasswordInitial>(
                  builder: (_, state) => DsButton(
                    label: s.siSendCode,
                    loading: state.loading,
                    onPressed: phoneC.text.trim().isEmpty ? null : _send,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

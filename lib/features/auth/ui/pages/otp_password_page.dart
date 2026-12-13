import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/otp_password_cubit/otp_password_cubit.dart';
import 'package:mms/features/auth/bloc/resend_code_cubit/resend_code_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Password recovery, step 2 (N15): the six-digit code sent by SMS. Back
/// returns to the phone number.
class OtpPasswordPage extends StatefulWidget {
  const OtpPasswordPage({super.key});

  @override
  State<OtpPasswordPage> createState() => _OtpPasswordPageState();
}

class _OtpPasswordPageState extends State<OtpPasswordPage> {
  late final OtpPasswordCubit otpCubit = context.read<OtpPasswordCubit>();
  late final ResendCodeCubit resendCodeCubit = context.read<ResendCodeCubit>();
  final _form = GlobalKey<AuthCodeFormState>();

  @override
  void initState() {
    super.initState();
    otpCubit.setPhone = AppProvider.getPhoneCached;
  }

  void _backToSignIn() {
    AppSharedPreference.removePhone();
    context.goNamed(RouteName.login);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final phone = AppProvider.getPhoneCached;
    return MultiBlocListener(
      listeners: [
        BlocListener<OtpPasswordCubit, OtpPasswordInitial>(
          listenWhen: (p, c) => c.statuses == CubitStatuses.done,
          listener: (context, state) => context.goNamed(RouteName.resetPasswordPage),
        ),
        BlocListener<ResendCodeCubit, ResendCodeInitial>(
          listenWhen: (p, c) => c.statuses == CubitStatuses.done,
          listener: (context, state) {
            _form.currentState?.restart();
            DsToast.show(context, s.authCodeResent, icon: Symbols.check_circle_rounded);
          },
        ),
      ],
      child: BlocBuilder<ResendCodeCubit, ResendCodeInitial>(
        builder: (context, resend) => BlocBuilder<OtpPasswordCubit, OtpPasswordInitial>(
          builder: (context, state) => AuthCodeForm(
            key: _form,
            phone: phone,
            verifying: state.statuses.loading,
            resending: resend.statuses.loading,
            onCodeChanged: (v) => otpCubit.setCode = v,
            onBack: () => context.goNamed(RouteName.forgetPassword, queryParameters: {RouteParam.phone: phone}),
            onResend: () {
              if (phone.isEmpty) return _backToSignIn();
              resendCodeCubit.resendCode();
            },
            onVerify: () {
              if (phone.isEmpty) return _backToSignIn();
              otpCubit.confirmCode();
            },
          ),
        ),
      ),
    );
  }
}

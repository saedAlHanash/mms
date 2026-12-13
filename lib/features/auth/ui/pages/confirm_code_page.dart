import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/confirm_code_cubit/confirm_code_cubit.dart';
import 'package:mms/features/auth/bloc/resend_code_cubit/resend_code_cubit.dart';
import 'package:mms/features/auth/ui/widgets/auth_kit.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Confirms a new account with the code sent by SMS (no stepper: it is not
/// part of password recovery).
class ConfirmCodePage extends StatefulWidget {
  const ConfirmCodePage({super.key});

  @override
  State<ConfirmCodePage> createState() => _ConfirmCodePageState();
}

class _ConfirmCodePageState extends State<ConfirmCodePage> {
  late final ConfirmCodeCubit confirmCodeCubit = context.read<ConfirmCodeCubit>();
  late final ResendCodeCubit resendCodeCubit = context.read<ResendCodeCubit>();
  final _view = GlobalKey<AuthCodeViewState>();

  @override
  void initState() {
    super.initState();
    confirmCodeCubit.setPhone = AppSharedPreference.getPhone;
  }

  void _backToSignIn() {
    AppSharedPreference.removePhone().then((_) {
      if (mounted) context.goNamed(RouteName.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final phone = AppSharedPreference.getPhone;
    return MultiBlocListener(
      listeners: [
        BlocListener<ConfirmCodeCubit, ConfirmCodeInitial>(
          listenWhen: (p, c) => c.statuses == CubitStatuses.done,
          listener: (context, state) => context.goNamed(RouteName.donePage, extra: DoneKind.accountConfirmed),
        ),
        BlocListener<ResendCodeCubit, ResendCodeInitial>(
          listenWhen: (p, c) => c.done,
          listener: (context, state) {
            _view.currentState?.resent();
            McToast.show(context, title: s.authCodeResent);
          },
        ),
      ],
      child: BlocBuilder<ResendCodeCubit, ResendCodeInitial>(
        builder: (context, resend) => BlocBuilder<ConfirmCodeCubit, ConfirmCodeInitial>(
          builder: (context, state) => AuthCodeView(
            key: _view,
            title: s.authConfirmBar,
            phone: phone,
            verifying: state.statuses.loading,
            resending: resend.statuses.loading,
            onCodeChanged: (v) => confirmCodeCubit.setCode = v,
            onResend: () {
              if (phone.isEmpty) return _backToSignIn();
              resendCodeCubit.resendCode();
            },
            onVerify: () {
              if (phone.isEmpty) return _backToSignIn();
              confirmCodeCubit.confirmCode();
            },
            onBackToSignIn: _backToSignIn,
          ),
        ),
      ),
    );
  }
}

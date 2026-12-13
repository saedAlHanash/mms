import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/ui/widgets/auth_widgets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// The end of password recovery or account confirmation (N29 done): the
/// tick, what happened and "Go to sign in".
class DonePage extends StatelessWidget {
  const DonePage({super.key, this.kind = DoneKind.passwordChanged});

  final DoneKind kind;

  void _signIn(BuildContext context) {
    AppSharedPreference.removePhone();
    context.goNamed(RouteName.login);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final changed = kind == DoneKind.passwordChanged;
    return AuthLayout(
      center: true,
      bottom: DsButton(label: s.siToSignIn, onPressed: () => _signIn(context)),
      child: Semantics(
        liveRegion: true,
        child: Column(
          children: [
            const DsSuccessRing(),
            const SizedBox(height: 16),
            Text(
              changed ? s.siDoneTitle : s.authVerifiedTitle,
              textAlign: TextAlign.center,
              style: DsText.screenTitle.copyWith(color: c.ink),
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Text(
                changed ? s.siDoneSub : s.authVerifiedBody,
                textAlign: TextAlign.center,
                style: DsText.body.copyWith(color: c.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

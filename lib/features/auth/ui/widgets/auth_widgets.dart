import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:mms/features/home/ui/widgets/preference_sheets.dart';
import 'package:mms/generated/l10n.dart';

/// What the done page tells the user.
enum DoneKind { passwordChanged, accountConfirmed }

/// Sign-in pages switch to the tablet layout (TN1) from this width.
bool authWide(BuildContext context) => MediaQuery.sizeOf(context).width >= DsLayout.railFrom;

/// The frame of every sign-in page.
///
/// Phone (N1, N14, N15, N29): the surface, a back button or the brand row on
/// top, the [child] and an optional [bottom] (a button pinned to the end, or
/// the help line with [help]). Tablet (TN1): the brand panel at the start
/// and the [child] in a 400 wide column on the other side.
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.child,
    this.onBack,
    this.language = false,
    this.help = false,
    this.center = false,
    this.bottom,
  });

  final Widget child;

  /// Shows the back button on top.
  final VoidCallback? onBack;

  /// Shows the brand and the language switch on top (sign in).
  final bool language;

  /// Shows the help line at the bottom on phones (on tablets it is always
  /// in the brand panel).
  final bool help;

  /// Centres [child] in the free height.
  final bool center;

  /// Pinned under [child] on phones, right under it on tablets.
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final wide = authWide(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (c.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(backgroundColor: c.surface, body: wide ? _tablet(context) : _phone(context)),
    );
  }

  Widget _phone(BuildContext context) {
    final s = S.of(context);
    final c = context.ds;
    final foot =
        bottom ??
        (help
            ? Text(
                s.siHelp,
                textAlign: TextAlign.center,
                style: DsText.rowDetail.copyWith(color: c.muted),
              )
            : null);
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (onBack != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: DsBackButton(onPressed: onBack),
                        ),
                      ),
                    if (language)
                      const Padding(
                        padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [AuthBrand(), AuthLanguageLink()],
                        ),
                      ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(24, language ? 0 : 24, 24, foot == null ? 36 : 24),
                        child: Column(
                          mainAxisAlignment: center ? MainAxisAlignment.center : MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [child],
                        ),
                      ),
                    ),
                    if (foot != null) Padding(padding: const EdgeInsets.fromLTRB(24, 0, 24, 36), child: foot),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(width: (width * .44).clamp(340, 520), child: const AuthBrandPanel()),
        Expanded(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 44,
                    child: Row(
                      children: [
                        if (onBack != null) DsBackButton(onPressed: onBack),
                        const Spacer(),
                        if (language) const AuthLanguageLink(),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: SizedBox(
                          width: 400,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              child,
                              if (bottom != null) ...[const SizedBox(height: 32), bottom!],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The logo mark and the MeetCore word (always in Inter, left to right).
class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key, this.large = false});

  /// 40 mark and 20 word in the tablet panel; 30 and 17 on phones.
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'MeetCore',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          McLogoMark(size: large ? 40 : 30),
          SizedBox(width: large ? 12 : 10),
          AuthWordmark(size: large ? 20 : 17),
        ],
      ),
    );
  }
}

/// "MeetCore" in Inter bold, left to right in both languages.
class AuthWordmark extends StatelessWidget {
  const AuthWordmark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Text(
      'MeetCore',
      textDirection: TextDirection.ltr,
      style: TextStyle(
        fontFamily: DsFonts.inter,
        fontSize: size,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: context.ds.ink,
      ),
    );
  }
}

/// Switches straight to the other language, named in that language.
class AuthLanguageLink extends StatelessWidget {
  const AuthLanguageLink({super.key});

  @override
  Widget build(BuildContext context) {
    final other = Localizations.localeOf(context).languageCode == 'ar' ? 'en' : 'ar';
    return DsLink(
      label: languageLabel(other),
      icon: Symbols.language_rounded,
      onTap: () => MyApp.setLocale(context, other),
    );
  }
}

/// The tablet brand panel (TN1): brand, the promise, three points and help.
class AuthBrandPanel extends StatelessWidget {
  const AuthBrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final points = [
      (Symbols.event_available_rounded, s.siPointMeeting),
      (Symbols.how_to_vote_rounded, s.siPointVote),
      (Symbols.description_rounded, s.siPointMinutes),
    ];
    return ColoredBox(
      color: c.primarySoft,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AuthBrand(large: true),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.siHero,
                    style: DsText.screenTitle.copyWith(fontSize: 30, height: 1.25, color: c.ink),
                  ),
                  const SizedBox(height: 24),
                  for (final (i, p) in points.indexed) ...[
                    if (i > 0) const SizedBox(height: 14),
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 28),
                      child: Row(
                        children: [
                          DsIcon(p.$1, color: c.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(p.$2, style: DsText.body.copyWith(fontSize: 16, color: c.ink2)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              Text(s.siHelp, style: DsText.rowDetail.copyWith(color: c.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The page title (28, or 30 on tablets) and the line under it.
class AuthHeading extends StatelessWidget {
  const AuthHeading({super.key, required this.title, this.sub, this.subSpan});

  final String title;
  final String? sub;

  /// Instead of [sub], when part of the line is emphasised.
  final InlineSpan? subSpan;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final subStyle = DsText.body.copyWith(color: c.muted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: DsText.screenTitle.copyWith(fontSize: authWide(context) ? 30 : 28, height: 1.2, color: c.ink),
          ),
        ),
        if (sub != null || subSpan != null) ...[
          const SizedBox(height: 8),
          if (subSpan != null) Text.rich(subSpan!, style: subStyle) else Text(sub!, style: subStyle),
        ],
      ],
    );
  }
}

/// A password field with the show / hide button.
class AuthPasswordField extends StatefulWidget {
  const AuthPasswordField({
    super.key,
    required this.label,
    this.hint,
    this.initialValue,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.errorText,
    this.hasError = false,
    this.toggle = true,
    this.newPassword = false,
    this.textInputAction,
  });

  final String label;
  final String? hint;
  final String? initialValue;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final bool hasError;

  /// Shows the eye button.
  final bool toggle;

  /// Autofill as a new password rather than the current one.
  final bool newPassword;
  final TextInputAction? textInputAction;

  @override
  State<AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _shown = false;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return DsTextField(
      label: widget.label,
      hint: widget.hint,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      obscureText: !_shown,
      textDirection: TextDirection.ltr,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      autofillHints: [widget.newPassword ? AutofillHints.newPassword : AutofillHints.password],
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      validator: widget.validator,
      errorText: widget.errorText,
      hasError: widget.hasError,
      suffix: widget.toggle
          ? DsIconButton(
              icon: _shown ? Symbols.visibility_off_rounded : Symbols.visibility_rounded,
              tooltip: _shown ? s.siHidePassword : s.siShowPassword,
              color: context.ds.muted,
              onPressed: () => setState(() => _shown = !_shown),
            )
          : null,
    );
  }
}

/// The password rules the app checks before it sends a new password.
class AuthPasswordRules {
  const AuthPasswordRules(this.value);

  final String value;

  bool get length => value.length >= 8;
  bool get upper => value.contains(RegExp('[A-Z]'));
  bool get lower => value.contains(RegExp('[a-z]'));
  bool get digit => value.contains(RegExp(r'\d'));
  bool get symbol => value.contains(RegExp(r'[^A-Za-z0-9\s]'));

  List<bool> get all => [length, upper, lower, digit, symbol];
  bool get ok => all.every((e) => e);
}

/// One line per rule: a filled tick in the accent when met, an empty circle
/// in muted when not (N29).
class AuthRuleList extends StatelessWidget {
  const AuthRuleList({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final r = AuthPasswordRules(password);
    final rules = [
      (r.length, s.siRuleLength),
      (r.upper, s.siRuleUpper),
      (r.lower, s.siRuleLower),
      (r.digit, s.siRuleNumber),
      (r.symbol, s.siRuleSymbol),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, (ok, text)) in rules.indexed) ...[
          if (i > 0) const SizedBox(height: 8),
          MergeSemantics(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 28),
              child: Row(
                children: [
                  DsIcon.small(
                    ok ? Symbols.check_circle_rounded : Symbols.radio_button_unchecked_rounded,
                    filled: ok,
                    color: ok ? c.primary : c.muted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Semantics(
                      checked: ok,
                      child: Text(text, style: DsText.sub.copyWith(color: ok ? c.primary : c.muted)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Hides the middle of a phone number: +96393•••••67.
String maskPhone(String phone) {
  final p = phone.trim();
  if (p.length <= 6) return p;
  return '${p.substring(0, p.length - 7)}•••••${p.substring(p.length - 2)}';
}

/// The code screen (N15) for password recovery and account confirmation:
/// six boxes, the resend countdown and Verify.
class AuthCodeForm extends StatefulWidget {
  const AuthCodeForm({
    super.key,
    required this.phone,
    required this.onVerify,
    required this.onResend,
    required this.onCodeChanged,
    required this.onBack,
    this.verifying = false,
    this.resending = false,
  });

  final String phone;
  final VoidCallback onVerify;
  final VoidCallback onResend;
  final ValueChanged<String> onCodeChanged;
  final VoidCallback onBack;
  final bool verifying;
  final bool resending;

  @override
  State<AuthCodeForm> createState() => AuthCodeFormState();
}

class AuthCodeFormState extends State<AuthCodeForm> {
  static const _wait = 60;

  Timer? _timer;
  int _left = _wait;
  String _code = '';

  @override
  void initState() {
    super.initState();
    restart();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Call when a new code was sent: restarts the countdown.
  void restart() {
    _timer?.cancel();
    setState(() => _left = _wait);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) t.cancel();
      if (mounted) setState(() => _left--);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final time = '${_left ~/ 60}:${(_left % 60).toString().padLeft(2, '0')}';
    return AuthLayout(
      onBack: widget.onBack,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthHeading(
            title: s.siCodeTitle,
            subSpan: TextSpan(
              text: s.siCodeSub,
              children: [
                if (widget.phone.isNotEmpty)
                  TextSpan(
                    // Isolated so the number keeps its order in Arabic.
                    text: ' \u2066${maskPhone(widget.phone)}\u2069',
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w600),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          DsCodeInput(
            onChanged: (v) {
              setState(() => _code = v);
              widget.onCodeChanged(v);
            },
          ),
          const SizedBox(height: 14),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: _left > 0
                ? ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 28),
                    child: Text.rich(
                      TextSpan(
                        text: '${s.siResendIn} ',
                        children: [
                          TextSpan(
                            text: '\u2066$time\u2069',
                            style: const TextStyle(fontFeatures: DsText.tabular),
                          ),
                        ],
                      ),
                      style: DsText.sub.copyWith(color: c.muted),
                    ),
                  )
                : DsLink(label: s.siResend, onTap: widget.resending ? null : widget.onResend),
          ),
          const SizedBox(height: 32),
          DsButton(
            label: s.siVerify,
            loading: widget.verifying,
            onPressed: _code.length == 6
                ? () {
                    FocusScope.of(context).unfocus();
                    widget.onVerify();
                  }
                : null,
          ),
        ],
      ),
    );
  }
}

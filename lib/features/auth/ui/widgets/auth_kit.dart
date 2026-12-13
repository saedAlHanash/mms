import 'dart:async';

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/generated/l10n.dart';

/// The language pill (`.lsw`): the translate icon in a white circle, "Change
/// Language" and the other language. White glass on the band.
class AuthLanguagePill extends StatelessWidget {
  const AuthLanguagePill({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final other = Localizations.localeOf(context).languageCode == 'ar' ? 'en' : 'ar';
    final radius = BorderRadius.circular(999);
    return Material(
      color: Colors.white.withValues(alpha: .14),
      shape: RoundedRectangleBorder(borderRadius: radius, side: BorderSide(color: Colors.white.withValues(alpha: .24))),
      child: InkWell(
        borderRadius: radius,
        onTap: () => MyApp.setLocale(context, other),
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 14, 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: McIcon(Symbols.translate_rounded, size: 19, color: c.heroBtnInk),
              ),
              const SizedBox(width: 9),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DrawableText(
                    text: S.of(context).authChangeLanguage,
                    size: 10.5,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: .82),
                  ),
                  DrawableText(
                    text: S.of(context).authOtherLanguage,
                    size: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The tablet sign-in showcase (S1 tablet): a tilted wall of what the app
/// does fading into the band, the headline, three feature chips and the
/// secure line. [actions] sit at its top end (theme and language).
class AuthShowcase extends StatelessWidget {
  const AuthShowcase({super.key, required this.version, required this.actions});

  final String version;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final palette = [c.pBright, c.a, c.warn, c.bad, c.s, c.ok];
    final tiles = <(IconData, String)>[
      (Symbols.groups_rounded, s.tbCommittees),
      (Symbols.event_rounded, s.meetings),
      (Symbols.calendar_month_rounded, s.navCalendar),
      (Symbols.podcasts_rounded, s.auLive),
      (Symbols.how_to_vote_rounded, s.votes),
      (Symbols.gavel_rounded, s.decisions),
      (Symbols.description_rounded, s.minutes),
      (Symbols.forward_to_inbox_rounded, s.circulations),
      (Symbols.bar_chart_rounded, s.auReports),
      (Symbols.notifications_rounded, s.notifications),
      (Symbols.qr_code_scanner_rounded, s.checkIn),
      (Symbols.folder_open_rounded, s.documents),
      (Symbols.forum_rounded, s.discussions),
      (Symbols.swap_horiz_rounded, s.delegations),
      (Symbols.group_rounded, s.members),
      (Symbols.badge_rounded, s.guests),
    ];
    final ink = Colors.white;

    Widget chip(Widget lead, String text) => Container(
      padding: const EdgeInsetsDirectional.fromSTEB(5, 5, 12, 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: .2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          lead,
          const SizedBox(width: 7),
          DrawableText(text: text, size: 12.5, fontWeight: FontWeight.w600, color: ink),
        ],
      ),
    );

    return Container(
      margin: const EdgeInsetsDirectional.fromSTEB(16, 16, 0, 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(begin: AlignmentDirectional.topStart, end: AlignmentDirectional.bottomEnd, colors: c.heroGrad),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            top: -70,
            end: -70,
            width: 380,
            child: Transform.rotate(
              angle: (rtl ? 14 : -14) * 3.14159 / 180,
              child: Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  for (final (i, (icon, label)) in tiles.indexed)
                    McRise(
                      step: (i ~/ 2).clamp(0, 7),
                      child: Container(
                        width: 183,
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .08),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.white.withValues(alpha: .16)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: palette[i % palette.length],
                                borderRadius: BorderRadius.circular(11),
                              ),
                              alignment: Alignment.center,
                              child: McIcon(icon, size: 20, color: Colors.white, fill: true),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: DrawableText(
                                text: label,
                                size: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: .92),
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Fade the wall into the band so the text reads.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [c.hero.withValues(alpha: .96), c.hero.withValues(alpha: .86), c.hero.withValues(alpha: .1)],
                  stops: const [0, .42, .78],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [c.hero.withValues(alpha: .9), c.hero.withValues(alpha: 0)],
                  stops: const [0, .55],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(36, MediaQuery.paddingOf(context).top + 26, 36, 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const McLogoMark(size: 40, on: McLogoOn.hero),
                    Container(
                      width: 1,
                      height: 30,
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      color: Colors.white.withValues(alpha: .3),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Directionality(
                            textDirection: TextDirection.ltr,
                            child: DrawableText(text: 'MeetCore', size: 17, fontWeight: FontWeight.w800, color: Colors.white),
                          ),
                          DrawableText(text: s.tbProduct, size: 12, color: Colors.white.withValues(alpha: .78)),
                        ],
                      ),
                    ),
                    actions,
                  ],
                ),
                const Spacer(),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      McRise(
                        step: 2,
                        child: chip(
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: c.pBright,
                              boxShadow: [BoxShadow(color: c.pBright.withValues(alpha: .25), spreadRadius: 3)],
                            ),
                          ),
                          s.auKicker,
                        ),
                      ),
                      const SizedBox(height: 16),
                      McRise(
                        step: 3,
                        child: DrawableText(
                          text: s.auHeadline,
                          size: 34,
                          fontWeight: FontWeight.w800,
                          color: ink,
                          maxLines: 4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      McRise(
                        step: 4,
                        child: DrawableText(
                          text: s.auHeadSub,
                          size: 14,
                          color: Colors.white.withValues(alpha: .84),
                          maxLines: 4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                McRise(
                  step: 5,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (i, (icon, text)) in [
                        (Symbols.lock_rounded, s.auFeatSecure),
                        (Symbols.podcasts_rounded, s.auFeatLive),
                        (Symbols.translate_rounded, s.auFeatLang),
                      ].indexed)
                        chip(
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: [c.pBright, c.bad, c.a][i]),
                            alignment: Alignment.center,
                            child: McIcon(icon, size: 15, color: Colors.white, fill: true),
                          ),
                          text,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                Container(
                  padding: const EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.white.withValues(alpha: .18)))),
                  child: Row(
                    children: [
                      Expanded(
                        child: DrawableText(
                          text: [
                            '© ${DateTime.now().year} CoreTech-MENA',
                            if (version.isNotEmpty) s.authVersion(version),
                          ].join(' · '),
                          size: 12,
                          color: Colors.white.withValues(alpha: .78),
                        ),
                      ),
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: c.pBright),
                      ),
                      const SizedBox(width: 6),
                      DrawableText(text: s.auSecureSignIn, size: 12, color: Colors.white.withValues(alpha: .78)),
                    ],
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

/// Glass round button on the band that switches light and dark.
class AuthThemeButton extends StatelessWidget {
  const AuthThemeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = context.mc.isDark;
    return McGlassButton(
      icon: dark ? Symbols.light_mode_rounded : Symbols.dark_mode_rounded,
      tooltip: dark ? S.of(context).stLightMode : S.of(context).stDarkMode,
      onTap: () => MyApp.setThemeMode(context, dark ? ThemeMode.light : ThemeMode.dark),
    );
  }
}

/// The three steps of password recovery (`.stepper`): phone, code and
/// password, with a gradient line between finished steps.
class AuthStepper extends StatelessWidget {
  const AuthStepper({super.key, required this.index});

  /// 0 phone, 1 code, 2 password.
  final int index;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final items = [
      (s.authStepPhone, Symbols.call_rounded),
      (s.authStepCode, Symbols.sms_rounded),
      (s.authStepPassword, Symbols.key_rounded),
    ];
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Semantics(
      label: s.authStepOf('${index + 1}'),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: LayoutBuilder(
            builder: (context, box) {
              final col = box.maxWidth / 3;
              return Stack(
                children: [
                  for (var i = 1; i < 3; i++)
                    PositionedDirectional(
                      top: 16.5,
                      start: col * (i - .5) + 24,
                      width: col - 48,
                      height: 3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: i <= index ? null : c.line2,
                          gradient: i <= index
                              ? LinearGradient(
                                  colors: rtl ? [c.p, c.pBright] : [c.pBright, c.p],
                                )
                              : null,
                        ),
                      ),
                    ),
                  Row(
                    children: [
                      for (var i = 0; i < 3; i++)
                        Expanded(child: _StepDot(label: items[i].$1, icon: items[i].$2, step: i, index: index)),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.label, required this.icon, required this.step, required this.index});

  final String label;
  final IconData icon;
  final int step;
  final int index;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final done = step < index;
    final on = step == index;
    final BoxDecoration deco;
    final Color fg;
    if (on) {
      deco = BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: c.isDark ? c.btn : null,
        gradient: c.isDark ? null : LinearGradient(colors: [c.cta.first, c.cta.last]),
        boxShadow: [
          BoxShadow(color: c.pSoft, spreadRadius: 4),
          if (!c.isDark) BoxShadow(color: c.ctaShadow, blurRadius: 16, offset: const Offset(0, 6)),
        ],
      );
      fg = c.isDark ? c.onBtn : Colors.white;
    } else if (done) {
      deco = BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: c.surf,
        border: Border.all(color: c.pBright, width: 1.5),
      );
      fg = c.pBright;
    } else {
      deco = BoxDecoration(borderRadius: BorderRadius.circular(12), color: c.sub, border: Border.all(color: c.line));
      fg = c.muted;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 36,
          height: 36,
          decoration: deco,
          alignment: Alignment.center,
          child: McIcon(done ? Symbols.check_rounded : icon, size: 19, color: fg),
        ),
        const SizedBox(height: 6),
        DrawableText(
          text: label,
          size: 11.5,
          fontWeight: on ? FontWeight.w700 : FontWeight.w600,
          color: on ? c.p : (done ? c.ink2 : c.muted),
          maxLines: 1,
        ),
      ],
    );
  }
}

/// A recovery step page: the top bar, the stepper, the scrolling body and
/// the raised footer with the call to action and "Back to Sign In".
class AuthStepScaffold extends StatelessWidget {
  const AuthStepScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.cta,
    this.step,
    this.onBackToSignIn,
  });

  final String title;

  /// The stepper position, or null to hide it (account confirmation).
  final int? step;
  final List<Widget> children;
  final Widget cta;
  final VoidCallback? onBackToSignIn;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: McAppBar(title: title),
      body: Column(
        children: [
          if (step != null) McRise(child: AuthStepper(index: step!)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: 12),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: c.surf,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: c.isDark
                  ? [BoxShadow(color: c.line, offset: const Offset(0, -1))]
                  : [for (final b in c.shadowLg) BoxShadow(color: b.color, blurRadius: 30, offset: const Offset(0, -10))],
            ),
            padding: EdgeInsets.fromLTRB(20, 14, 20, 12 + MediaQuery.paddingOf(context).bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                cta,
                if (onBackToSignIn != null) ...[
                  const SizedBox(height: 6),
                  Center(
                    child: McPillButton(
                      text: S.of(context).authBackToSignIn,
                      icon: Symbols.arrow_back_rounded,
                      mirrorIcon: true,
                      ghost: true,
                      onTap: onBackToSignIn,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The title and the line under it on a step page.
class AuthStepTitle extends StatelessWidget {
  const AuthStepTitle({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DrawableText(text: title, size: 19, fontWeight: FontWeight.w800, color: c.ink),
        const SizedBox(height: 4),
        DrawableText(text: body, size: 13.5, color: c.muted, maxLines: 4),
      ],
    );
  }
}

/// The picture card on the phone and code steps (`.illus`): the band
/// gradient, soft rings and a glass badge with the step icon.
class AuthIllustration extends StatelessWidget {
  const AuthIllustration({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      height: 116,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: const Alignment(-.5, -1),
          end: const Alignment(.5, 1),
          colors: c.heroGrad,
          stops: const [0, .55, 1],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (final (size, alpha) in const [(220.0, .06), (160.0, .08), (104.0, .12)])
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: alpha),
              ),
            ),
          PositionedDirectional(
            top: 14,
            start: 18,
            child: McLogoMark(size: 34, on: McLogoOn.hero),
          ),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: c.shadowLg,
            ),
            alignment: Alignment.center,
            child: McIcon(icon, size: 32, color: c.heroBtnInk, fill: true),
          ),
        ],
      ),
    );
  }
}

/// "How It Works" on the phone step: three numbered steps joined by a line.
class AuthHowCard extends StatelessWidget {
  const AuthHowCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final steps = [(s.authHow1, s.authHow1Sub), (s.authHow2, s.authHow2Sub), (s.authHow3, s.authHow3Sub)];
    return McCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const McTile(Symbols.route_rounded, tone: McTone.a, size: McTileSize.sm),
              const SizedBox(width: 8),
              DrawableText(text: s.authHowTitle, size: 14, fontWeight: FontWeight.w700, color: c.ink),
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < steps.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: c.surf,
                          shape: BoxShape.circle,
                          border: Border.all(color: i == 0 ? c.pBright : c.line2, width: 1.5),
                          boxShadow: i == 0 ? [BoxShadow(color: c.pSoft, spreadRadius: 4)] : null,
                        ),
                        alignment: Alignment.center,
                        child: DrawableText(
                          text: '${i + 1}',
                          size: 12.5,
                          fontWeight: FontWeight.w700,
                          color: i == 0 ? c.p : c.muted,
                        ),
                      ),
                      if (i < steps.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            color: c.line,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: 3, bottom: i < steps.length - 1 ? 14 : 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DrawableText(
                            text: steps[i].$1,
                            size: 13.5,
                            fontWeight: FontWeight.w600,
                            color: i == 0 ? c.ink : c.ink2,
                          ),
                          DrawableText(text: steps[i].$2, size: 12, color: c.muted),
                        ],
                      ),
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

/// The number the code went to, with a "Change" pill.
class AuthPhoneRow extends StatelessWidget {
  const AuthPhoneRow({super.key, required this.phone, this.onChange});

  final String phone;
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 6, 4),
      decoration: BoxDecoration(border: Border.all(color: c.line2), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const McTile(Symbols.smartphone_rounded, size: McTileSize.sm),
          const SizedBox(width: 10),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: DrawableText(text: authMaskPhone(phone), size: 14, fontWeight: FontWeight.w700, color: c.ink),
              ),
            ),
          ),
          if (onChange != null)
            McPillButton(text: S.of(context).authChange, icon: Symbols.edit_rounded, height: 32, onTap: onChange),
        ],
      ),
    );
  }
}

/// Keeps the first 4 and last 3 characters and masks the digits between.
String authMaskPhone(String phone) {
  if (phone.length <= 7) return phone;
  final hidden = phone.substring(4, phone.length - 3).replaceAll(RegExp(r'\d'), '•');
  return '${phone.substring(0, 4)}$hidden${phone.substring(phone.length - 3)}';
}

/// The six code boxes (`.otp`): filled boxes turn teal, the next one gets
/// the focus ring. One hidden field takes the typing, SMS autofill and
/// pasting; it fills from the right in Arabic.
class AuthOtpField extends StatefulWidget {
  const AuthOtpField({super.key, required this.onChanged, this.length = 6, this.hasError = false});

  final ValueChanged<String> onChanged;
  final int length;
  final bool hasError;

  @override
  State<AuthOtpField> createState() => AuthOtpFieldState();
}

class AuthOtpFieldState extends State<AuthOtpField> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Puts the digits from the clipboard in the boxes. False when it holds
  /// no digits.
  Future<bool> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final digits = (data?.text ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return false;
    final code = digits.substring(0, digits.length.clamp(0, widget.length));
    _controller.value = TextEditingValue(text: code, selection: TextSelection.collapsed(offset: code.length));
    widget.onChanged(code);
    setState(() {});
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final code = _controller.text;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _focus.requestFocus(),
      child: Stack(
        children: [
          // The real field: invisible, under the boxes, takes the input.
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                autofocus: true,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                onChanged: (v) {
                  widget.onChanged(v);
                  setState(() {});
                },
              ),
            ),
          ),
          Row(
            children: [
              for (var i = 0; i < widget.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _box(c, i < code.length ? code[i] : null, _isActive(i, code))),
              ],
            ],
          ),
        ],
      ),
    );
  }

  bool _isActive(int i, String code) =>
      _focus.hasFocus && (i == code.length || (i == widget.length - 1 && code.length == widget.length));

  Widget _box(McColors c, String? digit, bool active) {
    final bad = widget.hasError;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      height: 56,
      decoration: BoxDecoration(
        color: digit != null ? (bad ? c.badSoft : c.pSoft) : c.surf,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: bad ? c.bad : (active ? c.pBright : (digit != null ? c.pSoft2 : c.line2))),
        boxShadow: active ? [BoxShadow(color: bad ? c.badSoft : c.pSoft, spreadRadius: 3)] : null,
      ),
      alignment: Alignment.center,
      child: digit != null
          ? DrawableText(text: digit, size: 22, fontWeight: FontWeight.w700, color: bad ? c.bad : c.p)
          : (active ? Container(width: 2, height: 24, color: c.pBright) : null),
    );
  }
}

/// "No Code Yet?": a resend pill that counts down a minute, then the tips.
class AuthNoCodeCard extends StatefulWidget {
  const AuthNoCodeCard({super.key, required this.onResend, this.loading = false});

  final VoidCallback onResend;
  final bool loading;

  @override
  State<AuthNoCodeCard> createState() => AuthNoCodeCardState();
}

class AuthNoCodeCardState extends State<AuthNoCodeCard> {
  static const _wait = 60;
  Timer? _timer;
  int _left = _wait;

  @override
  void initState() {
    super.initState();
    restart();
  }

  /// Starts the minute again (after a code was sent).
  void restart() {
    _timer?.cancel();
    setState(() => _left = _wait);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) t.cancel();
      setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final waiting = _left > 0;
    final time = '${_left ~/ 60}:${(_left % 60).toString().padLeft(2, '0')}';
    final tips = [
      (Symbols.smartphone_rounded, s.authTip1),
      (Symbols.schedule_rounded, s.authTip2),
      (Symbols.support_agent_rounded, s.authTip3),
    ];
    return McCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 4, 6, 4),
            child: Row(
              children: [
                const McTile(Symbols.help_rounded, tone: McTone.warn),
                const SizedBox(width: 10),
                Expanded(child: DrawableText(text: s.authNoCode, size: 14, fontWeight: FontWeight.w700, color: c.ink)),
                if (widget.loading)
                  const Padding(padding: EdgeInsets.all(10), child: McLogoLoader(size: 24))
                else
                  McPillButton(
                    text: waiting ? '${s.authResendIn} ' : s.resendCode,
                    icon: Symbols.refresh_rounded,
                    height: 32,
                    off: waiting,
                    onTap: widget.onResend,
                    trailing: waiting
                        ? Directionality(
                            textDirection: TextDirection.ltr,
                            child: DrawableText(text: time, size: 12.5, fontWeight: FontWeight.w700, color: c.muted),
                          )
                        : null,
                  ),
              ],
            ),
          ),
          Divider(height: 1, color: c.line),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: Column(
              children: [
                for (final (icon, text) in tips)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        McIcon(icon, size: 18, color: c.pIco),
                        const SizedBox(width: 8),
                        Expanded(child: DrawableText(text: text, size: 12.5, color: c.ink2, maxLines: 3)),
                      ],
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

/// The rules a new password has to meet.
class AuthPasswordRules {
  const AuthPasswordRules(this.value);

  final String value;

  bool get length => value.length >= 8;
  bool get upper => value.contains(RegExp('[A-Z]'));
  bool get lower => value.contains(RegExp('[a-z]'));
  bool get digit => value.contains(RegExp(r'\d'));
  bool get symbol => value.contains(RegExp(r'[^A-Za-z0-9\s]'));

  List<bool> get all => [length, upper, lower, digit, symbol];
  int get met => all.where((e) => e).length;
  bool get ok => met == all.length;
}

/// The strength card (`.pw`): six-step bar, the level and a tile per rule
/// with a ticked circle or a dashed outline.
class AuthStrengthCard extends StatelessWidget {
  const AuthStrengthCard({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final rules = AuthPasswordRules(password);
    final met = rules.met;
    final level = switch (met) {
      <= 1 => s.authWeak,
      <= 3 => s.authFair,
      4 => s.authAlmost,
      _ => s.authStrong,
    };
    final labels = [s.authRule8, s.authRuleUpper, s.authRuleLower, s.authRuleDigit, s.authRuleSymbol];
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.line),
        boxShadow: c.shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    McIcon(Symbols.shield_lock_rounded, size: 18, color: c.pIco),
                    const SizedBox(width: 6),
                    Expanded(
                      child: DrawableText(text: s.authStrength, size: 12.5, fontWeight: FontWeight.w700, color: c.ink2),
                    ),
                    DrawableText(
                      text: '$level · $met/${rules.all.length}',
                      size: 12.5,
                      fontWeight: FontWeight.w800,
                      color: password.isEmpty ? c.muted : c.p,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    for (var i = 0; i < rules.all.length; i++) ...[
                      if (i > 0) const SizedBox(width: 4),
                      Expanded(
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300 + i * 60),
                          curve: const Cubic(.2, .8, .2, 1),
                          height: 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            color: i < met ? null : c.sub,
                            gradient: i < met
                                ? LinearGradient(colors: rtl ? [c.p, c.pBright] : [c.pBright, c.p])
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: LayoutBuilder(
              builder: (context, box) {
                final w = (box.maxWidth - 8) / 2;
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < labels.length; i++)
                      SizedBox(width: w, child: _Rule(label: labels[i], ok: rules.all[i])),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.label, required this.ok});

  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      constraints: const BoxConstraints(minHeight: 38),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: ok ? c.sub : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: ok ? null : Border.all(color: c.line2, width: 1.5),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ok && c.isDark ? c.btn : null,
              gradient: ok && !c.isDark ? LinearGradient(colors: [c.cta[1], c.cta[2]]) : null,
              border: ok ? null : Border.all(color: c.line2, width: 1.5),
            ),
            alignment: Alignment.center,
            child: ok ? McIcon(Symbols.check_rounded, size: 14, color: c.isDark ? c.onBtn : Colors.white) : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DrawableText(
              text: label,
              size: 12.5,
              fontWeight: FontWeight.w600,
              color: ok ? c.ink : c.muted,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

/// The code step shared by password recovery and account confirmation:
/// the number with "Change", the six boxes with "Paste", and "No Code Yet?"
/// with the resend countdown.
class AuthCodeView extends StatefulWidget {
  const AuthCodeView({
    super.key,
    required this.title,
    required this.phone,
    required this.onVerify,
    required this.onResend,
    required this.onCodeChanged,
    required this.onBackToSignIn,
    this.step,
    this.onChangePhone,
    this.verifying = false,
    this.resending = false,
  });

  final String title;
  final int? step;
  final String phone;
  final VoidCallback onVerify;
  final VoidCallback onResend;
  final ValueChanged<String> onCodeChanged;
  final VoidCallback onBackToSignIn;
  final VoidCallback? onChangePhone;
  final bool verifying;
  final bool resending;

  @override
  State<AuthCodeView> createState() => AuthCodeViewState();
}

class AuthCodeViewState extends State<AuthCodeView> {
  final _otp = GlobalKey<AuthOtpFieldState>();
  final _noCode = GlobalKey<AuthNoCodeCardState>();
  String _code = '';

  /// Call when a new code was sent: restarts the countdown.
  void resent() => _noCode.currentState?.restart();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = context.mc;
    return AuthStepScaffold(
      title: widget.title,
      step: widget.step,
      onBackToSignIn: widget.onBackToSignIn,
      cta: McCtaButton(
        text: s.authVerify,
        icon: Symbols.verified_user_rounded,
        loading: widget.verifying,
        enabled: _code.length == 6,
        onTap: () {
          FocusScope.of(context).unfocus();
          widget.onVerify();
        },
      ),
      children: [
        const McRise(pop: true, child: AuthIllustration(icon: Symbols.sms_rounded)),
        McRise(step: 1, child: AuthStepTitle(title: s.authEnterCode, body: s.authEnterCodeBody)),
        if (widget.phone.isNotEmpty)
          McRise(step: 2, child: AuthPhoneRow(phone: widget.phone, onChange: widget.onChangePhone)),
        McRise(
          step: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DrawableText(text: s.authCodeLabel, size: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
              const SizedBox(height: 6),
              AuthOtpField(
                key: _otp,
                onChanged: (v) {
                  setState(() => _code = v);
                  widget.onCodeChanged(v);
                },
              ),
              const SizedBox(height: 4),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: McPillButton(
                  text: s.authPaste,
                  icon: Symbols.content_paste_rounded,
                  onTap: () async {
                    final ok = await _otp.currentState?.paste() ?? false;
                    if (!ok && context.mounted) {
                      McToast.show(context, title: s.authNothingToPaste, tone: McTone.warn);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        McRise(
          step: 4,
          child: AuthNoCodeCard(key: _noCode, loading: widget.resending, onResend: widget.onResend),
        ),
      ],
    );
  }
}

/// What the done page celebrates.
enum DoneKind { passwordChanged, accountConfirmed }

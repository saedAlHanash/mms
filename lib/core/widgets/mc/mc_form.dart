import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:mms/generated/l10n.dart';

/// The tone of the line under a field (`.ht`, `.ht.ok`, `.ht.bad`).
enum McHintTone { muted, ok, bad }

/// A form field (`.fm` + `.inp`): the label above, a box with an icon tile,
/// a teal ring while focused and a red ring with the message under it when
/// the value is wrong.
class McInput extends StatefulWidget {
  const McInput({
    super.key,
    required this.label,
    required this.icon,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.ltr = false,
    this.hint,
    this.hintTone = McHintTone.muted,
    this.hasError = false,
    this.trailing,
    this.prefix,
    this.inputFormatters,
    this.focusNode,
  });

  final String label;
  final IconData icon;
  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;

  /// A password: hides the text and shows the eye button.
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  /// Usernames, phone numbers and passwords stay left to right.
  final bool ltr;

  /// The line under the field when there is no validation message.
  final String? hint;
  final McHintTone hintTone;

  /// Paints the field red without a message of its own (a failed sign-in).
  final bool hasError;

  /// A widget at the end of the box (a match tick).
  final Widget? trailing;

  /// A widget before the text, inside the box (a country code).
  final Widget? prefix;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;

  @override
  State<McInput> createState() => _McInputState();
}

class _McInputState extends State<McInput> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController(text: widget.initialValue);
  bool _hidden = true;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  void _onFocus() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    if (widget.focusNode == null) _focus.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return FormField<String>(
      initialValue: _controller.text,
      validator: widget.validator == null ? null : (_) => widget.validator!(_controller.text),
      builder: (field) {
        final bad = field.hasError || widget.hasError;
        final on = _focus.hasFocus && !bad;
        final message = field.errorText;
        final (hint, hintTone) = message != null && message.isNotEmpty
            ? (message, McHintTone.bad)
            : (widget.hint, widget.hintTone);
        final hintColor = switch (hintTone) {
          McHintTone.ok => c.ok,
          McHintTone.bad => c.bad,
          McHintTone.muted => c.muted,
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            DrawableText(
              text: widget.label,
              size: 12.5,
              fontWeight: FontWeight.w600,
              color: c.ink2,
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              constraints: const BoxConstraints(minHeight: 50),
              padding: const EdgeInsetsDirectional.only(start: 9, end: 4),
              decoration: BoxDecoration(
                color: c.isDark ? c.bg : c.surf,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: bad ? c.bad : (on ? c.pBright : c.line2)),
                boxShadow: [
                  if (bad || on) BoxShadow(color: bad ? c.badSoft : c.pSoft, spreadRadius: 3),
                ],
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: bad ? c.badSoft : c.pSoft,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    alignment: Alignment.center,
                    child: McIcon(widget.icon, size: 19, color: bad ? c.bad : c.pIco),
                  ),
                  const SizedBox(width: 10),
                  if (widget.prefix != null) ...[widget.prefix!, const SizedBox(width: 10)],
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      obscureText: widget.obscure && _hidden,
                      obscuringCharacter: '•',
                      keyboardType: widget.keyboardType,
                      textInputAction: widget.textInputAction,
                      autofillHints: widget.autofillHints,
                      inputFormatters: widget.inputFormatters,
                      textDirection: widget.ltr ? TextDirection.ltr : null,
                      textAlign: widget.ltr && Directionality.of(context) == TextDirection.rtl
                          ? TextAlign.right
                          : TextAlign.start,
                      style: TextStyle(
                        fontSize: widget.obscure && _hidden ? 15 : 14,
                        letterSpacing: widget.obscure && _hidden ? 3 : null,
                        fontWeight: FontWeight.w500,
                        color: c.ink,
                      ),
                      cursorColor: c.pBright,
                      decoration: const InputDecoration(
                        isCollapsed: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      onChanged: (v) {
                        field.didChange(v);
                        widget.onChanged?.call(v);
                      },
                      onSubmitted: widget.onSubmitted,
                    ),
                  ),
                  if (widget.trailing != null)
                    Padding(padding: const EdgeInsetsDirectional.only(end: 6), child: widget.trailing!),
                  if (widget.obscure)
                    IconButton(
                      onPressed: () => setState(() => _hidden = !_hidden),
                      tooltip: _hidden ? S.of(context).authShowPassword : S.of(context).authHidePassword,
                      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                      icon: McIcon(
                        _hidden ? Symbols.visibility_rounded : Symbols.visibility_off_rounded,
                        size: 21,
                        color: c.muted,
                      ),
                    ),
                ],
              ),
            ),
            if (hint != null && hint.isNotEmpty) ...[
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hintTone != McHintTone.muted) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: McIcon(
                        hintTone == McHintTone.ok ? Symbols.done_rounded : Symbols.info_rounded,
                        size: 15,
                        color: hintColor,
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                  Expanded(child: DrawableText(text: hint, size: 12, color: hintColor, maxLines: 3)),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// The main call to action (`.btn.cta`): 54 high, the teal gradient, the
/// label with its icon at the start and an arrow box at the end. Grey and
/// inert while [enabled] is false; the logo loader replaces the arrow while
/// [loading].
class McCtaButton extends StatelessWidget {
  const McCtaButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.loading = false,
    this.enabled = true,
  });

  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool loading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final off = !enabled || onTap == null;
    final fg = off ? c.muted : (c.isDark ? c.onBtn : Colors.white);
    final gradient = LinearGradient(
      begin: const Alignment(-1, -1),
      end: const Alignment(1, 1),
      colors: c.cta,
      stops: const [0, .45, 1],
    );
    final radius = BorderRadius.circular(16);
    return Semantics(
      button: true,
      enabled: !off,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        height: 54,
        decoration: BoxDecoration(
          borderRadius: radius,
          color: off ? c.sub : null,
          gradient: off ? null : gradient,
          boxShadow: off
              ? null
              : [
                  BoxShadow(
                    color: c.ctaShadow,
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: off || loading ? null : onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 20, end: 7),
              child: Row(
                children: [
                  if (icon != null) ...[McIcon(icon!, size: 22, color: fg, mirror: true), const SizedBox(width: 10)],
                  Expanded(
                    child: DrawableText(text: text, size: 15, fontWeight: FontWeight.w700, color: fg, maxLines: 1),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: off
                          ? c.line
                          : c.ctaGo,
                    ),
                    alignment: Alignment.center,
                    child: loading
                        ? McLogoLoader(size: 24, color: fg)
                        : McIcon(Symbols.arrow_forward_rounded, size: 22, color: fg, mirror: true),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The small pill button (`.pbtn`): a line, the icon and teal text. [ghost]
/// drops the line, [off] greys it out.
class McPillButton extends StatelessWidget {
  const McPillButton({
    super.key,
    required this.text,
    this.icon,
    this.onTap,
    this.ghost = false,
    this.off = false,
    this.height = 36,
    this.mirrorIcon = false,
    this.trailing,
  });

  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool ghost;
  final bool off;
  final double height;
  final bool mirrorIcon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final fg = off ? c.muted : c.p;
    final radius = BorderRadius.circular(999);
    // The visible pill can be small; the tap area stays 44 high.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Center(
        widthFactor: 1,
        child: Material(
          color: ghost ? Colors.transparent : (off ? c.sub : c.surf),
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: ghost || off ? BorderSide.none : BorderSide(color: c.line2),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: off ? null : onTap,
            child: Container(
              constraints: BoxConstraints(minHeight: height),
              padding: EdgeInsets.symmetric(horizontal: ghost ? 8 : 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[McIcon(icon!, size: 17, color: fg, mirror: mirrorIcon), const SizedBox(width: 6)],
                  DrawableText(text: text, size: 12.5, fontWeight: FontWeight.w700, color: fg, maxLines: 1),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The plain top bar (`.appbar`): a back button and a title.
class McAppBar extends StatelessWidget implements PreferredSizeWidget {
  const McAppBar({super.key, required this.title, this.onBack, this.actions = const []});

  final String title;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (c.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 12, 4),
          child: Row(
            children: [
              IconButton(
                onPressed: onBack ?? () => Navigator.maybePop(context),
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: McIcon(Symbols.arrow_back_rounded, color: c.ink, mirror: true),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: DrawableText(text: title, size: 17, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1),
              ),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }
}

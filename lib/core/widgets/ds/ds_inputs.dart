import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';
import 'package:mms/core/widgets/ds/ds_surfaces.dart';

/// A labelled 52-high input (radius 14, 1px line2 edge).
class DsTextField extends StatelessWidget {
  const DsTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.icon,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.errorText,
    this.enabled = true,
    this.textDirection,
    this.focusNode,
    this.initialValue,
    this.inputFormatters,
    this.hasError = false,
  });

  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final IconData? icon;

  /// Paints the error border without a message under the field (the message
  /// sits elsewhere, like the note under the sign-in form).
  final bool hasError;

  /// Usually a [DsIconButton] (show password, clear…).
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final bool enabled;
  final TextDirection? textDirection;
  final FocusNode? focusNode;
  final String? initialValue;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final field = TextFormField(
      controller: controller,
      initialValue: initialValue,
      focusNode: focusNode,
      enabled: enabled,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      textDirection: textDirection,
      inputFormatters: inputFormatters,
      style: DsText.body.copyWith(color: c.ink),
      decoration: InputDecoration(
        hintText: hint,
        errorText: errorText,
        prefixIcon: icon == null ? null : DsIcon(icon!, color: c.muted),
        prefixIconConstraints: const BoxConstraints(minWidth: 48, minHeight: 50),
        suffixIcon: suffix == null ? null : Padding(padding: const EdgeInsetsDirectional.only(end: 4), child: suffix),
        suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 50),
        contentPadding: EdgeInsetsDirectional.only(start: icon == null ? 16 : 0, end: 12, top: 15, bottom: 15),
        enabledBorder: hasError ? Theme.of(context).inputDecorationTheme.errorBorder : null,
        focusedBorder: hasError ? Theme.of(context).inputDecorationTheme.focusedErrorBorder : null,
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [DsLabel(label!), const SizedBox(height: 8), field],
    );
  }
}

/// The multi-line text area (min 104 high).
class DsTextArea extends StatelessWidget {
  const DsTextArea({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.onChanged,
    this.validator,
    this.minLines = 4,
    this.maxLines = 8,
    this.maxLength,
  });

  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final int minLines;
  final int maxLines;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final field = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 104),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        validator: validator,
        minLines: minLines,
        maxLines: maxLines,
        maxLength: maxLength,
        keyboardType: TextInputType.multiline,
        style: DsText.body.copyWith(color: c.ink),
        decoration: InputDecoration(
          hintText: hint,
          contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [DsLabel(label!), const SizedBox(height: 8), field],
    );
  }
}

/// A 52-high select box: icon, value, chevron. Opens a picker on tap; without
/// [onTap] it only shows the value.
class DsSelectBox extends StatelessWidget {
  const DsSelectBox({super.key, required this.value, this.label, this.icon, this.onTap, this.placeholder = false});

  final String value;
  final String? label;
  final IconData? icon;
  final VoidCallback? onTap;

  /// Shows [value] in the faint colour, as a hint.
  final bool placeholder;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final box = Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DsRadius.input),
        side: BorderSide(color: c.line2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 52,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
            child: Row(
              children: [
                if (icon != null) ...[DsIcon(icon!, color: c.muted), const SizedBox(width: 10)],
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DsText.body.copyWith(color: placeholder ? c.faint : c.ink),
                  ),
                ),
                if (onTap != null) DsIcon(Symbols.expand_more_rounded, color: c.muted),
              ],
            ),
          ),
        ),
      ),
    );
    if (label == null) return Semantics(button: onTap != null, child: box);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        DsLabel(label!),
        const SizedBox(height: 8),
        Semantics(button: onTap != null, label: label, child: box),
      ],
    );
  }
}

/// The 6-box verification code. Digits always read left to right.
class DsCodeInput extends StatefulWidget {
  const DsCodeInput({
    super.key,
    this.length = 6,
    this.controller,
    this.onChanged,
    this.onCompleted,
    this.autofocus = true,
  });

  final int length;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool autofocus;

  @override
  State<DsCodeInput> createState() => _DsCodeInputState();
}

class _DsCodeInputState extends State<DsCodeInput> {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onText);
    _focus.addListener(() => setState(() {}));
  }

  void _onText() {
    setState(() {});
    final text = _controller.text;
    widget.onChanged?.call(text);
    if (text.length == widget.length) widget.onCompleted?.call(text);
  }

  @override
  void dispose() {
    _controller.removeListener(_onText);
    if (widget.controller == null) _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final text = _controller.text;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          // The real field sits under the boxes and takes the keyboard input.
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                autofocus: widget.autofocus,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                maxLength: widget.length,
                showCursor: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(counterText: '', border: InputBorder.none),
              ),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _focus.requestFocus(),
            child: Row(
              children: [
                for (var i = 0; i < widget.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: _focus.hasFocus && i == text.length.clamp(0, widget.length - 1)
                            ? Border.all(color: c.primary, width: 2)
                            : Border.all(color: c.line2),
                      ),
                      child: Text(
                        i < text.length ? text[i] : '',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: c.ink),
                      ),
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

/// The 48×28 switch.
class DsSwitch extends StatelessWidget {
  const DsSwitch({super.key, required this.value, required this.onChanged, this.semanticLabel});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final reduce = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      toggled: value,
      label: semanticLabel,
      enabled: onChanged != null,
      child: GestureDetector(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : const Duration(milliseconds: 160),
          width: 48,
          height: 28,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: value ? c.primary : c.line2,
            borderRadius: BorderRadius.circular(999),
          ),
          child: AnimatedAlign(
            duration: reduce ? Duration.zero : const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: c.switchKnob,
                shape: BoxShape.circle,
                boxShadow: c.isDark
                    ? null
                    : const [BoxShadow(color: Color(0x33101828), blurRadius: 2, offset: Offset(0, 1))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The radio circle (22, accent dot when selected).
class DsRadio extends StatelessWidget {
  const DsRadio({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: selected ? c.primary : c.line2, width: 2),
      ),
      child: selected
          ? Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
            )
          : null,
    );
  }
}

/// A 60-high option with a radio (vote choices, language…).
class DsOption extends StatelessWidget {
  const DsOption({super.key, required this.label, required this.selected, required this.onTap, this.leading});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      button: true,
      child: Material(
        color: selected ? c.primarySoft : c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DsRadius.button),
          side: BorderSide(color: selected ? c.primary : c.line2, width: selected ? 2 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 60),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: selected ? 17 : 18, vertical: 8),
              child: Row(
                children: [
                  DsRadio(selected: selected),
                  const SizedBox(width: 14),
                  if (leading != null) ...[leading!, const SizedBox(width: 14)],
                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600).copyWith(color: c.ink),
                    ),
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

/// The segmented control: equal segments on the grey track.
class DsSegmented<T> extends StatelessWidget {
  const DsSegmented({super.key, required this.segments, required this.value, required this.onChanged});

  /// Value and label of each segment.
  final List<(T, String)> segments;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: c.seg, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          for (var i = 0; i < segments.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(child: _segment(context, c, segments[i])),
          ],
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, DsColors c, (T, String) s) {
    final on = s.$1 == value;
    return Semantics(
      selected: on,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(s.$1),
        child: AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 150),
          height: 40,
          alignment: Alignment.center,
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: on ? c.segOn : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: on && !c.isDark
                ? const [BoxShadow(color: Color(0x14101828), blurRadius: 2, offset: Offset(0, 1))]
                : null,
          ),
          child: Text(
            s.$2,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DsText.section.copyWith(color: on ? c.ink : c.muted, height: 1.2),
          ),
        ),
      ),
    );
  }
}

/// A filter chip (34 high, fully rounded).
class DsChip extends StatelessWidget {
  const DsChip({super.key, required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final fg = selected ? c.onPrimary : c.ink2;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? c.primary : c.surface,
        shape: StadiumBorder(side: BorderSide(color: selected ? c.primary : c.line2)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: 34,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[DsIcon.small(icon!, color: fg), const SizedBox(width: 6)],
                Text(label, style: DsText.label.copyWith(color: fg, height: 1.2)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

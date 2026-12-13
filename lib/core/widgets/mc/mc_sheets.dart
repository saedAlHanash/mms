import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/generated/l10n.dart';

/// Asks for a text (a reason, a note) in a sheet: an optional quote of what
/// it is about, the field with a counter, then Cancel and [go]. Returns the
/// trimmed text, or null when cancelled.
Future<String?> showMcTextSheet(
  BuildContext context, {
  required String title,
  required String label,
  required String go,
  required IconData goIcon,
  String? subtitle,
  IconData? icon,
  McTone tone = McTone.p,
  McTone? goTone,
  String? quote,
  String? hint,
  bool required = true,
  int maxLength = 500,
}) {
  return showMcSheet<String>(
    context,
    title: title,
    subtitle: subtitle,
    icon: icon,
    tone: tone,
    child: _TextSheet(
      label: label,
      go: go,
      goIcon: goIcon,
      goTone: goTone,
      quote: quote,
      hint: hint,
      required: required,
      maxLength: maxLength,
    ),
  );
}

/// A yes/no sheet for something that can't be undone quietly (withdraw,
/// reset). Returns true when confirmed.
Future<bool> showMcConfirmSheet(
  BuildContext context, {
  required String title,
  required String go,
  required IconData icon,
  String? text,
  McTone tone = McTone.bad,
}) async {
  final ok = await showMcSheet<bool>(
    context,
    title: title,
    icon: icon,
    tone: tone,
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (text != null && text.isNotEmpty) ...[
            McQuote(text: text),
            const SizedBox(height: 16),
          ],
          McSheetButtons(go: go, goIcon: icon, tone: tone, onGo: () => Navigator.pop(context, true)),
        ],
      ),
    ),
  );
  return ok == true;
}

/// What a sheet is about, quoted (`.qt8`).
class McQuote extends StatelessWidget {
  const McQuote({super.key, required this.text, this.tone = McTone.warn});

  final String text;
  final McTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (_, strong) = c.tone(tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McIcon(Symbols.format_quote_rounded, size: 22, color: strong),
          const SizedBox(width: 10),
          Expanded(child: DrawableText(text: text, size: 13, color: c.ink2, maxLines: 8)),
        ],
      ),
    );
  }
}

/// Cancel and the sheet's main action, side by side.
class McSheetButtons extends StatelessWidget {
  const McSheetButtons({
    super.key,
    required this.go,
    required this.goIcon,
    required this.onGo,
    this.tone,
    this.loading = false,
  });

  final String go;
  final IconData goIcon;
  final VoidCallback? onGo;

  /// The action's colour; the main button colour when null.
  final McTone? tone;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final Color bg;
    final Color fg;
    if (tone == null || tone == McTone.p) {
      bg = c.btn;
      fg = c.onBtn;
    } else {
      bg = c.tone(tone!).$2;
      fg = c.isDark ? c.bg : Colors.white;
    }
    final enabled = onGo != null && !loading;
    return Row(
      children: [
        Expanded(
          child: McPillButton(
            text: S.of(context).rdCancel,
            height: 48,
            onTap: loading ? null : () => Navigator.pop(context),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: Opacity(
            opacity: enabled || loading ? 1 : .5,
            child: Material(
              color: bg,
              borderRadius: BorderRadius.circular(99),
              child: InkWell(
                borderRadius: BorderRadius.circular(99),
                onTap: enabled ? onGo : null,
                child: SizedBox(
                  height: 48,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (loading)
                        McLogoLoader(size: 18, color: fg)
                      else
                        McIcon(goIcon, size: 19, color: fg),
                      const SizedBox(width: 6),
                      Flexible(
                        child: DrawableText(text: go, size: 14, fontWeight: FontWeight.w700, color: fg, maxLines: 1),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A labelled multi-line field with a character counter (`.fm.rs7`).
class McTextArea extends StatefulWidget {
  const McTextArea({
    super.key,
    required this.controller,
    required this.label,
    this.icon = Symbols.edit_note_rounded,
    this.iconColor,
    this.hint,
    this.helper,
    this.required = false,
    this.maxLength = 500,
    this.minLines = 3,
    this.maxLines = 6,
    this.autofocus = false,
    this.showCount = true,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color? iconColor;
  final String? hint;
  final String? helper;
  final bool required;
  final int maxLength;
  final int minLines;
  final int maxLines;
  final bool autofocus;
  final bool showCount;

  @override
  State<McTextArea> createState() => _McTextAreaState();
}

class _McTextAreaState extends State<McTextArea> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
    widget.controller.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final focused = _focus.hasFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            DrawableText(text: widget.label, size: 12.5, fontWeight: FontWeight.w700, color: c.ink2),
            if (widget.required) DrawableText(text: ' *', size: 12.5, fontWeight: FontWeight.w700, color: c.bad),
          ],
        ),
        const SizedBox(height: 6),
        AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 10),
          decoration: BoxDecoration(
            color: c.surf,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: focused ? c.pBright : c.line2, width: focused ? 1.5 : 1),
            boxShadow: focused ? [BoxShadow(color: c.pBright.withValues(alpha: .18), spreadRadius: 3)] : null,
          ),
          child: Row(
            crossAxisAlignment: widget.maxLines == 1 ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: widget.maxLines == 1 ? 0 : 2),
                child: McIcon(widget.icon, size: 20, color: widget.iconColor ?? c.pIco),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focus,
                  autofocus: widget.autofocus,
                  minLines: widget.maxLines == 1 ? 1 : widget.minLines,
                  maxLines: widget.maxLines,
                  maxLength: widget.maxLength,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(fontSize: 13.5, height: 1.5, color: c.ink),
                  cursorColor: c.pBright,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: widget.hint,
                    hintStyle: TextStyle(fontSize: 13.5, color: c.faint),
                    counterText: '',
                  ),
                ),
              ),
            ],
          ),
        ),
        if (widget.helper != null || widget.showCount) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(child: DrawableText(text: widget.helper ?? '', size: 11.5, color: c.muted)),
              if (widget.showCount)
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: DrawableText(
                    text: '${widget.controller.text.characters.length} / ${widget.maxLength}',
                    size: 11.5,
                    fontWeight: FontWeight.w600,
                    color: c.muted,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _TextSheet extends StatefulWidget {
  const _TextSheet({
    required this.label,
    required this.go,
    required this.goIcon,
    required this.goTone,
    required this.quote,
    required this.hint,
    required this.required,
    required this.maxLength,
  });

  final String label;
  final String go;
  final IconData goIcon;
  final McTone? goTone;
  final String? quote;
  final String? hint;
  final bool required;
  final int maxLength;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
    _text.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final value = _text.text.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.quote != null && widget.quote!.isNotEmpty) ...[
          McQuote(text: widget.quote!),
          const SizedBox(height: 14),
        ],
        McTextArea(
          controller: _text,
          label: widget.label,
          required: widget.required,
          helper: widget.hint,
          iconColor: widget.goTone == null ? c.pIco : c.tone(widget.goTone!).$2,
          maxLength: widget.maxLength,
          autofocus: true,
        ),
        const SizedBox(height: 16),
        McSheetButtons(
          go: widget.go,
          goIcon: widget.goIcon,
          tone: widget.goTone,
          onGo: widget.required && value.isEmpty ? null : () => Navigator.pop(context, value),
        ),
      ],
    );
  }
}

/// A dashed hair line (card footers, `.ft7` / `.ft8`).
class McDashed extends StatelessWidget {
  const McDashed({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final line = color ?? context.mc.line2;
    return LayoutBuilder(
      builder: (context, box) {
        final n = (box.maxWidth / 9).floor().clamp(1, 400);
        return Row(
          children: [
            for (var i = 0; i < n; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(child: Container(height: 1, color: line)),
            ],
          ],
        );
      },
    );
  }
}

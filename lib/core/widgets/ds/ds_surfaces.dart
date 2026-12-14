import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:mms/core/widgets/ds/ds_buttons.dart';

/// The flat card: surface, 1px line, radius 16, no shadow.
class DsCard extends StatelessWidget {
  const DsCard({super.key, required this.child, this.padding = EdgeInsets.zero, this.onTap, this.borderColor});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// The live card uses the live colour as its edge.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DsRadius.card),
        side: BorderSide(color: borderColor ?? c.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? Padding(padding: padding, child: child)
          : InkWell(
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
    );
  }
}

/// The section header above a card (14 / 600, muted), with an optional action.
class DsSectionHeader extends StatelessWidget {
  const DsSectionHeader(this.text, {super.key, this.action});

  final String text;

  /// Usually a [DsLink] ("See all").
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final title = Semantics(
      header: true,
      child: Text(text, style: DsText.section.copyWith(color: context.ds.muted)),
    );
    if (action == null) return title;
    return Row(
      children: [
        Expanded(child: title),
        action!,
      ],
    );
  }
}

/// A section: header, then its content 12 below.
class DsSection extends StatelessWidget {
  const DsSection({super.key, required this.title, required this.child, this.action, this.gap = 12});

  final String title;
  final Widget child;
  final Widget? action;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsSectionHeader(title, action: action),
        SizedBox(height: action == null ? gap : 4),
        child,
      ],
    );
  }
}

/// A field label (13 / 600, muted).
class DsLabel extends StatelessWidget {
  const DsLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: DsText.label.copyWith(color: context.ds.muted));
}

enum DsTone { neutral, primary, warn }

/// A note: icon and text on a soft fill.
class DsNote extends StatelessWidget {
  const DsNote({super.key, required this.text, this.icon = Symbols.info_rounded, this.tone = DsTone.neutral});

  final String text;
  final IconData icon;
  final DsTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final (bg, fg, ic) = switch (tone) {
      DsTone.neutral => (c.seg, c.ink2, c.muted),
      DsTone.primary => (c.primarySoft, c.primary, c.primary),
      DsTone.warn => (c.liveSoft, c.live, c.live),
    };
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(DsRadius.note)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DsIcon(icon, size: 20, color: ic),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: DsText.sub.copyWith(color: fg)),
          ),
        ],
      ),
    );
  }
}

/// A stat: big number over a muted caption.
class DsStat extends StatelessWidget {
  const DsStat({super.key, required this.value, required this.label, this.valueColor});

  final String value;
  final String label;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: DsText.stat.copyWith(color: valueColor ?? c.ink, fontFeatures: DsText.tabular),
          ),
          const SizedBox(height: 2),
          Text(label, style: DsText.rowDetail.copyWith(color: c.muted)),
        ],
      ),
    );
  }
}

/// The top bar of a pushed screen: back, centred title, actions (min 52 high).
class DsTopBar extends StatelessWidget implements PreferredSizeWidget {
  const DsTopBar({
    super.key,
    this.title,
    this.leading,
    this.actions = const [],
    this.showBack = true,
    this.onBack,
    this.background,
    this.middle,
  });

  final String? title;

  /// In place of [title] (the live pill).
  final Widget? middle;

  /// The page colour by default; screens on the surface pass it here.
  final Color? background;

  /// Replaces the back button.
  final Widget? leading;
  final List<Widget> actions;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final start = leading ?? (showBack ? DsBackButton(onPressed: onBack) : const SizedBox(width: 44));
    return Material(
      color: background ?? c.bg,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
          child: SizedBox(
            height: 52,
            child: NavigationToolbar(
              leading: start,
              middle: title == null
                  ? middle
                  : Semantics(
                      header: true,
                      child: Text(
                        title!,
                        style: DsText.topTitle.copyWith(color: c.ink),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: actions),
              centerMiddle: true,
              middleSpacing: 8,
            ),
          ),
        ),
      ),
    );
  }
}

/// The bottom action bar: surface, top line, 12/20/28 padding (safe area aware).
class DsBottomBar extends StatelessWidget {
  const DsBottomBar({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: Padding(
        padding: padding ?? EdgeInsetsDirectional.fromSTEB(20, 12, 20, bottomInset > 0 ? bottomInset + 8 : 28),
        child: child,
      ),
    );
  }
}

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:material_symbols_icons/symbols.dart';

/// One entry of [McSideNav]; [subs] open under it.
class McSideItem {
  const McSideItem({
    required this.id,
    required this.icon,
    required this.color,
    required this.label,
    this.badge = 0,
    this.subs = const [],
  });

  final String id;
  final IconData icon;

  /// The icon colour: one of the [McSideNav] palette colours.
  final Color color;
  final String label;
  final int badge;
  final List<McSideSub> subs;
}

class McSideSub {
  const McSideSub({required this.id, required this.label});

  final String id;
  final String label;
}

class McSideGroup {
  const McSideGroup({required this.label, required this.items});

  final String label;
  final List<McSideItem> items;
}

/// The tablet side menu (`.sb2`): a floating dark-teal panel with the brand,
/// groups of entries with coloured icons (the current one lit, with a glowing
/// bar at its edge), entries that open into sub-entries, and the user card.
/// Collapsed it is a rail of icons.
class McSideNav extends StatefulWidget {
  const McSideNav({
    super.key,
    required this.groups,
    required this.product,
    required this.user,
    required this.onItem,
    required this.onSub,
    required this.collapsed,
    required this.onCollapse,
    required this.collapseLabel,
    this.active,
    this.activeSub,
  });

  final List<McSideGroup> groups;
  final String product;
  final Widget Function(bool collapsed) user;
  final ValueChanged<String> onItem;
  final void Function(String item, String sub) onSub;
  final bool collapsed;
  final VoidCallback onCollapse;
  final String collapseLabel;
  final String? active;
  final String? activeSub;

  static const double width = 272;
  static const double railWidth = 84;

  /// Icon colours of the entries (made to sit on the dark panel).
  static const cyan = Color(0xFF67E8F9);
  static const amber = Color(0xFFFBBF24);
  static const pink = Color(0xFFF472B6);
  static const teal = Color(0xFF5EE0D3);
  static const indigo = Color(0xFFA5B4FC);
  static const green = Color(0xFF86EFAC);
  static const orange = Color(0xFFFDBA74);
  static const blue = Color(0xFF93C5FD);
  static const violet = Color(0xFFC4B5FD);
  static const slate = Color(0xFFCBD5E1);

  /// Text on the panel.
  static const ink = Color(0xFFE6F4F2);

  @override
  State<McSideNav> createState() => _McSideNavState();
}

class _McSideNavState extends State<McSideNav> {
  static const _bgLight = Color(0xFF0C3330);
  static const _bgDark = Color(0xFF202731);
  static const _glow = Color(0xFF5EE0D3);
  static const _badge = Color(0xFFF43F5E);

  /// Entries the user opened or closed by hand.
  final _open = <String, bool>{};

  bool _isOpen(McSideItem item) => item.subs.isNotEmpty && (_open[item.id] ?? item.id == widget.active);

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final collapsed = widget.collapsed;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      width: collapsed ? McSideNav.railWidth : McSideNav.width,
      margin: EdgeInsetsDirectional.fromSTEB(12, MediaQuery.paddingOf(context).top + 12, 0, 12),
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.isDark ? _bgDark : _bgLight,
        borderRadius: BorderRadius.circular(24),
        border: c.isDark ? Border.all(color: c.line) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: c.isDark ? .5 : .26),
            offset: const Offset(0, 18),
            blurRadius: 40,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _brand(collapsed),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final group in widget.groups) ...[
                    if (collapsed)
                      const SizedBox(height: 10)
                    else
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 6),
                        child: DrawableText(
                          text: group.label,
                          size: 12,
                          fontWeight: FontWeight.w700,
                          color: McSideNav.ink.withValues(alpha: .5),
                        ),
                      ),
                    for (final item in group.items) ...[
                      _Entry(
                        item: item,
                        on: item.id == widget.active,
                        open: _isOpen(item),
                        collapsed: collapsed,
                        glow: _glow,
                        badgeColor: _badge,
                        onTap: () {
                          if (item.subs.isNotEmpty && !collapsed) {
                            setState(() => _open[item.id] = !_isOpen(item));
                          }
                          widget.onItem(item.id);
                        },
                      ),
                      if (!collapsed)
                        AnimatedSize(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          alignment: AlignmentDirectional.topStart,
                          child: _isOpen(item)
                              ? _Subs(
                                  item: item,
                                  active: item.id == widget.active ? widget.activeSub : null,
                                  glow: _glow,
                                  onTap: (sub) => widget.onSub(item.id, sub),
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                    ],
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            widget.user(collapsed),
          ],
        ),
      ),
    );
  }

  Widget _brand(bool collapsed) {
    final box = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .22), offset: const Offset(0, 6), blurRadius: 14)],
      ),
      alignment: Alignment.center,
      child: const McLogoMark(size: 28),
    );
    final toggle = Semantics(
      button: true,
      label: widget.collapseLabel,
      child: Material(
        color: Colors.white.withValues(alpha: .09),
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: widget.onCollapse,
          child: SizedBox(
            width: 32,
            height: 32,
            child: Center(
              child: McIcon(
                collapsed ? Symbols.chevron_right_rounded : Symbols.chevron_left_rounded,
                size: 20,
                color: McSideNav.ink,
                mirror: true,
              ),
            ),
          ),
        ),
      ),
    );
    if (collapsed) {
      return Column(children: [box, const SizedBox(height: 10), toggle, const SizedBox(height: 4)]);
    }
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 2, 8),
      child: Row(
        children: [
          box,
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Directionality(
                  textDirection: TextDirection.ltr,
                  child: DrawableText(text: 'MeetCore', size: 16, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                DrawableText(
                  text: widget.product,
                  size: 11,
                  color: McSideNav.ink.withValues(alpha: .68),
                  maxLines: 1,
                ),
              ],
            ),
          ),
          toggle,
        ],
      ),
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({
    required this.item,
    required this.on,
    required this.open,
    required this.collapsed,
    required this.glow,
    required this.badgeColor,
    required this.onTap,
  });

  final McSideItem item;
  final bool on;
  final bool open;
  final bool collapsed;
  final Color glow;
  final Color badgeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(13);
    final icon = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: on ? item.color : item.color.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: item.color.withValues(alpha: on ? 0 : .22)),
        boxShadow: on
            ? [BoxShadow(color: item.color.withValues(alpha: .35), offset: const Offset(0, 4), blurRadius: 12)]
            : null,
      ),
      alignment: Alignment.center,
      child: McIcon(item.icon, size: 19, color: on ? const Color(0xFF08211F) : item.color, fill: on),
    );
    final badge = item.badge > 0
        ? Container(
            constraints: const BoxConstraints(minWidth: 22),
            height: 22,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(color: badgeColor, borderRadius: BorderRadius.circular(99)),
            alignment: Alignment.center,
            child: DrawableText(
              text: item.badge > 99 ? '99+' : '${item.badge}',
              size: 11.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          )
        : null;

    return Semantics(
      button: true,
      selected: on,
      label: collapsed ? item.label : null,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: on
                  ? Colors.white.withValues(alpha: .11)
                  : open
                  ? Colors.white.withValues(alpha: .05)
                  : Colors.transparent,
              borderRadius: radius,
              child: InkWell(
                borderRadius: radius,
                onTap: onTap,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: EdgeInsetsDirectional.fromSTEB(collapsed ? 0 : 10, 6, collapsed ? 0 : 7, 6),
                  child: collapsed
                      ? Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              icon,
                              if (badge != null)
                                PositionedDirectional(
                                  top: -6,
                                  end: -10,
                                  child: Transform.scale(scale: .85, child: badge),
                                ),
                            ],
                          ),
                        )
                      : Row(
                          children: [
                            icon,
                            const SizedBox(width: 11),
                            Expanded(
                              child: DrawableText(
                                text: item.label,
                                size: 13.5,
                                fontWeight: on ? FontWeight.w700 : FontWeight.w600,
                                color: on ? Colors.white : McSideNav.ink.withValues(alpha: .88),
                                maxLines: 2,
                              ),
                            ),
                            ?badge,
                            if (item.subs.isNotEmpty)
                              McIcon(
                                open ? Symbols.expand_less_rounded : Symbols.expand_more_rounded,
                                size: 20,
                                color: McSideNav.ink.withValues(alpha: .55),
                              ),
                          ],
                        ),
                ),
              ),
            ),
            if (on)
              PositionedDirectional(
                start: -10,
                top: 9,
                bottom: 9,
                child: Container(
                  width: 4,
                  decoration: BoxDecoration(
                    color: glow,
                    borderRadius: const BorderRadiusDirectional.horizontal(end: Radius.circular(4)),
                    boxShadow: [BoxShadow(color: glow.withValues(alpha: .6), blurRadius: 12)],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Subs extends StatelessWidget {
  const _Subs({required this.item, required this.active, required this.glow, required this.onTap});

  final McSideItem item;
  final String? active;
  final Color glow;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 30, bottom: 6),
      child: Stack(
        children: [
          PositionedDirectional(
            start: -8,
            top: 4,
            bottom: 4,
            child: Container(width: 1, color: Colors.white.withValues(alpha: .16)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final sub in item.subs)
                Builder(
                  builder: (context) {
                    final on = sub.id == active;
                    final radius = BorderRadius.circular(10);
                    return Semantics(
                      button: true,
                      selected: on,
                      child: Material(
                        color: on ? Colors.white.withValues(alpha: .07) : Colors.transparent,
                        borderRadius: radius,
                        child: InkWell(
                          borderRadius: radius,
                          onTap: () => onTap(sub.id),
                          child: Container(
                            constraints: const BoxConstraints(minHeight: 40),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            child: Row(
                              children: [
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: on ? glow : McSideNav.ink.withValues(alpha: .42),
                                    boxShadow: on
                                        ? [BoxShadow(color: glow.withValues(alpha: .22), spreadRadius: 3)]
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: DrawableText(
                                    text: sub.label,
                                    size: 12.5,
                                    fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                                    color: on ? Colors.white : McSideNav.ink.withValues(alpha: .74),
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

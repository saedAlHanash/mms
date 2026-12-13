import 'package:flutter/material.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/generated/l10n.dart';

/// Bottom space each Home tab keeps free so the floating bar does not cover
/// its last item. Tablets have the side menu instead of the bar.
double get homeNavBarSpace => McLayout.tablet ? 28 : McBottomBar.space;

/// The Home bottom bar (3 tabs): the curved bar with the raised circle.
class NewNav extends StatefulWidget {
  const NewNav({super.key, required this.controller, required this.onChange});

  final PageController controller;
  final ValueChanged<int> onChange;

  @override
  State<NewNav> createState() => _NewNavState();
}

class _NewNavState extends State<NewNav> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onPage);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onPage);
    super.dispose();
  }

  void _onPage() {
    final page = widget.controller.page?.round() ?? 0;
    if (page != _index) setState(() => _index = page);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return McBottomBar(
      index: _index,
      items: [
        McNavItem(icon: Symbols.home_rounded, label: s.navHome, color: c.navIcons[0]),
        McNavItem(icon: Symbols.calendar_month_rounded, label: s.navCalendar, color: c.navIcons[1]),
        McNavItem(icon: Symbols.settings_rounded, label: s.navSettings, color: c.navIcons[2]),
      ],
      onChanged: (i) {
        setState(() => _index = i);
        widget.onChange(i);
      },
    );
  }
}

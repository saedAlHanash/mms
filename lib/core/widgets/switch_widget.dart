import 'package:flutter/material.dart';
import 'package:mms/core/theme/mc_colors.dart';

class SwitchWidget extends StatefulWidget {
  const SwitchWidget({
    super.key,
    required this.initialVal,
    required this.onChange,
  });

  final bool initialVal;
  final Function(bool) onChange;

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  bool val = false;

  @override
  void initState() {
    val = widget.initialVal;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: val,
      inactiveThumbColor: context.mc.surf,
      inactiveTrackColor: context.mc.line,
      trackOutlineColor: WidgetStatePropertyAll(val ? context.mc.p : context.mc.line),
      activeThumbColor: context.mc.surf,
      activeTrackColor: context.mc.p,
      onChanged: (value) {
        val = value;
        setState(() => widget.onChange.call(value));
      },
    );
  }
}

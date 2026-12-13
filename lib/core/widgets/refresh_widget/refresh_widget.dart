import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:mms/core/widgets/mc/mc_basics.dart';
import 'package:mms/core/widgets/mc/mc_logo.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// Pull to refresh for every list page, with the MeetCore header: the logo
/// turns with the finger inside a glass circle whose ring fills, runs the
/// logo wave while it updates and turns into a green check when done.
class RefreshWidget extends StatefulWidget {
  const RefreshWidget({
    super.key,
    required this.child,
    this.onRefresh,
    required this.isLoading,
    this.padding,
  });

  final Widget child;
  final Function()? onRefresh;
  final bool isLoading;
  final EdgeInsets? padding;

  @override
  State<RefreshWidget> createState() => _RefreshWidgetState();
}

class _RefreshWidgetState extends State<RefreshWidget> {
  final _refreshController = RefreshController(initialRefresh: false);
  final _header = mcRefreshHeader();

  void _onRefresh() async {
    widget.onRefresh?.call();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      if (_refreshController.isRefresh) _refreshController.refreshCompleted();
    } else {
      Future(() => _refreshController.requestRefresh(needCallback: false));
    }
    return Padding(
      padding: widget.padding ?? EdgeInsets.zero,
      child: SmartRefresher(
        enablePullDown: true,
        header: _header,
        controller: _refreshController,
        onRefresh: _onRefresh,
        child: widget.child,
      ),
    );
  }
}

/// The MeetCore refresh header for any [SmartRefresher].
CustomHeader mcRefreshHeader() {
  final offset = ValueNotifier<double>(0);
  return CustomHeader(
    height: _McRefreshBubble.height,
    completeDuration: const Duration(milliseconds: 700),
    onOffsetChange: (v) => offset.value = v,
    builder: (context, mode) => ValueListenableBuilder<double>(
      valueListenable: offset,
      builder: (context, v, _) => _McRefreshBubble(mode: mode, offset: v),
    ),
  );
}

class _McRefreshBubble extends StatelessWidget {
  const _McRefreshBubble({required this.mode, required this.offset});

  static const double height = 76;

  final RefreshStatus? mode;
  final double offset;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final progress = (offset / height).clamp(0.0, 1.0);
    final refreshing = mode == RefreshStatus.refreshing;
    final done = mode == RefreshStatus.completed;
    final Widget inner;
    if (done) {
      inner = McIcon(Symbols.check_rounded, size: 24, color: c.ok);
    } else if (refreshing) {
      inner = const McLogoLoader(size: 28);
    } else {
      inner = Transform.rotate(angle: progress * math.pi * 1.5, child: const McLogoMark(size: 28));
    }
    return SizedBox(
      height: height,
      child: Center(
        child: SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: done ? c.okSoft : c.surf,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.line),
                  boxShadow: c.shadowLg,
                ),
              ),
              if (!done)
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: refreshing ? null : progress,
                    strokeWidth: 2.5,
                    color: c.pBright,
                    backgroundColor: Colors.transparent,
                    strokeCap: StrokeCap.round,
                  ),
                ),
              inner,
            ],
          ),
        ),
      ),
    );
  }
}

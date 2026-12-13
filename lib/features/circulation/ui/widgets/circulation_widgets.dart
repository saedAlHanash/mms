import 'dart:async';
import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/circulation/data/response/circulation_response.dart';
import 'package:mms/generated/l10n.dart';

/// MeetCore colours and icons of a vote choice.
extension CrChoiceStyle on CirculationChoice {
  IconData get sym => switch (this) {
        CirculationChoice.approve => Symbols.thumb_up_rounded,
        CirculationChoice.reject => Symbols.thumb_down_rounded,
        CirculationChoice.abstain => Symbols.do_not_disturb_on_rounded,
      };

  McTone get tone => switch (this) {
        CirculationChoice.approve => McTone.ok,
        CirculationChoice.reject => McTone.bad,
        CirculationChoice.abstain => McTone.muted,
      };

  Color color(McColors c) => switch (this) {
        CirculationChoice.approve => c.ok,
        CirculationChoice.reject => c.bad,
        CirculationChoice.abstain => c.muted,
      };

  Color soft(McColors c) => switch (this) {
        CirculationChoice.approve => c.okSoft,
        CirculationChoice.reject => c.badSoft,
        CirculationChoice.abstain => c.sub,
      };
}

/// Less than a day left.
bool crUrgent(Circulation item) {
  final left = item.deadline?.difference(DateTime.now());
  return left != null && !left.isNegative && left.inHours < 24;
}

/// Past its deadline (the server's flag, or the clock).
bool crPassed(Circulation item) =>
    item.deadlinePassed || (item.deadline?.isBefore(DateTime.now()) ?? false);

/// The card's state: tone and icon.
(McTone, IconData) crState(Circulation item) => switch (item.status) {
      CirculationStatus.open when crPassed(item) => (McTone.bad, Symbols.timer_off_rounded),
      CirculationStatus.open => (crUrgent(item) ? McTone.warn : McTone.p, Symbols.timer_rounded),
      CirculationStatus.closed => switch (item.outcome) {
          CirculationOutcome.approved => (McTone.ok, Symbols.verified_rounded),
          CirculationOutcome.rejected => (McTone.bad, Symbols.block_rounded),
          null => (McTone.muted, Symbols.lock_rounded),
        },
      CirculationStatus.withdrawn => (McTone.muted, Symbols.undo_rounded),
      CirculationStatus.draft => (McTone.muted, Symbols.draft_rounded),
    };

McTone crStatusTone(CirculationStatus status) => switch (status) {
      CirculationStatus.open => McTone.ok,
      CirculationStatus.closed => McTone.a,
      _ => McTone.muted,
    };

/// "2d 5h", "5h 20m" or "20m".
String crLeft(BuildContext context, Duration d) {
  final s = S.of(context);
  if (d.inDays > 0) return s.crLeftDH(d.inDays, d.inHours % 24);
  if (d.inHours > 0) return s.crLeftHM(d.inHours, d.inMinutes % 60);
  return s.crLeftM(math.max(1, d.inMinutes));
}

/// Rebuilds every 30 seconds, for countdowns.
class CrTicker extends StatefulWidget {
  const CrTicker({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  State<CrTicker> createState() => _CrTickerState();
}

class _CrTickerState extends State<CrTicker> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

/// The thin vote-distribution bar (`.sb9`): approve, reject, abstain, not voted.
class CrSegBar extends StatelessWidget {
  const CrSegBar({
    super.key,
    required this.approved,
    required this.rejected,
    required this.abstained,
    required this.pending,
    this.height = 8,
  });

  CrSegBar.of(Circulation item, {Key? key, double height = 8})
      : this(
          key: key,
          approved: item.approved,
          rejected: item.rejected,
          abstained: item.abstained,
          pending: item.pending,
          height: height,
        );

  final int approved, rejected, abstained, pending;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final parts = [
      (approved, c.ok),
      (rejected, c.bad),
      (abstained, c.faint),
      (pending, c.line2),
    ].where((e) => e.$1 > 0).toList();
    if (parts.isEmpty) parts.add((1, c.line2));
    final still = MediaQuery.disableAnimationsOf(context);

    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          builder: (context, t, _) => Row(
            children: [
              for (final (i, (n, color)) in parts.indexed) ...[
                if (i > 0) const SizedBox(width: 3),
                Expanded(
                  flex: n,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FractionallySizedBox(
                      widthFactor: t,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
                        child: SizedBox(height: height),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The "#3/2026" badge (`.nb9`).
class CrNumber extends StatelessWidget {
  const CrNumber(this.label, {super.key, this.large = false});

  final String label;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 10 : 8, vertical: large ? 5 : 3),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          McIcon(Symbols.tag_rounded, size: large ? 16 : 14, color: c.muted),
          const SizedBox(width: 2),
          Directionality(
            textDirection: TextDirection.ltr,
            child: DrawableText(text: label, size: large ? 13.5 : 12, fontWeight: FontWeight.w800, color: c.ink2),
          ),
        ],
      ),
    );
  }
}

/// A soft icon tile for card headings (`.ic9`) with the title.
class CrCardTitle extends StatelessWidget {
  const CrCardTitle({super.key, required this.icon, required this.title, this.tone = McTone.p});

  final IconData icon;
  final String title;
  final McTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      children: [
        McTile(icon, tone: tone, size: McTileSize.sm),
        const SizedBox(width: 10),
        Expanded(
          child: Semantics(
            header: true,
            child: DrawableText(text: title, size: 15, fontWeight: FontWeight.w700, color: c.ink),
          ),
        ),
      ],
    );
  }
}

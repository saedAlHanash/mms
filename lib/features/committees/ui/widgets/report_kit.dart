import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart' show McRing;
import 'package:mms/generated/l10n.dart';

/// The band of the committee reports (S10): the report's name in the bar
/// (with the year switch when [year] is given), its icon, the committee's
/// name and a glass pill of facts.
class ReportBand extends StatelessWidget {
  const ReportBand({
    super.key,
    required this.title,
    required this.icon,
    required this.name,
    required this.facts,
    this.year,
    this.onYear,
  });

  final String title;
  final IconData icon;
  final String name;
  final List<(IconData?, String)> facts;
  final int? year;
  final ValueChanged<int>? onYear;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(
            title: title,
            actions: [if (year != null && onYear != null) _YearSwitch(year: year!, onChange: onYear!)],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              McRise(
                step: 1,
                pop: true,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: c.surf,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: .18), offset: const Offset(0, 10), blurRadius: 22),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: McIcon(icon, size: 30, color: c.pIco, fill: true),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: McRise(
                  step: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: DrawableText(
                          text: name.isNotEmpty ? name : title,
                          size: 20,
                          fontWeight: FontWeight.w700,
                          color: c.heroInk,
                          maxLines: 3,
                        ),
                      ),
                      if (facts.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        McGlassPill(items: facts),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ‹ 2026 › on the band (`.yr10`); never past the current year.
class _YearSwitch extends StatelessWidget {
  const _YearSwitch({required this.year, required this.onChange});

  final int year;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final last = year >= DateTime.now().year;

    Widget arrow(IconData icon, String tip, VoidCallback? onTap) => Tooltip(
          message: tip,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: SizedBox(
              width: 36,
              height: 44,
              child: Center(
                child: McIcon(icon, size: 22, color: c.heroInk.withValues(alpha: onTap == null ? .35 : 1), mirror: true),
              ),
            ),
          ),
        );

    return Semantics(
      label: s.rpYear,
      container: true,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: .24)),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              arrow(Symbols.chevron_left_rounded, s.rpPrevYear, () => onChange(year - 1)),
              Directionality(
                textDirection: TextDirection.ltr,
                child: DrawableText(text: '$year', size: 15, fontWeight: FontWeight.w800, color: c.heroInk),
              ),
              arrow(Symbols.chevron_right_rounded, s.rpNextYear, last ? null : () => onChange(year + 1)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The member's role as a chip; [all] shows "Member" too.
class RoleChip extends StatelessWidget {
  const RoleChip(this.type, {super.key, this.all = true});

  final MembershipType type;
  final bool all;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final role = type == MembershipType.guest ? MembershipType.member : type;
    if (!all && role == MembershipType.member) return const SizedBox.shrink();
    final label = switch (role) {
      MembershipType.chair => s.chair,
      MembershipType.secretary => s.secretary,
      _ => s.member,
    };
    return McChip(
      label,
      tone: role == MembershipType.member ? McTone.muted : committeeTone(role),
      icon: roleIcon(role),
    );
  }
}

/// A percentage ring with its value in the middle (`.rg10`).
class ReportRing extends StatelessWidget {
  const ReportRing({super.key, required this.value, required this.text, required this.color, this.size = 52});

  /// 0..1.
  final double value;
  final String text;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McRing(
      size: size,
      stroke: 6,
      value: value,
      color: color,
      track: c.sub,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DrawableText(
          text: text,
          size: size >= 70 ? 15 : 12,
          fontWeight: FontWeight.w800,
          color: c.ink,
        ),
      ),
    );
  }
}

/// A big number with its label, the number coloured by [color] or faint
/// when zero (`.wf10 > span`).
class ReportFigure extends StatelessWidget {
  const ReportFigure({super.key, required this.value, required this.label, required this.color});

  final int value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Column(
      children: [
        DrawableText(
          text: '$value',
          size: 18,
          fontWeight: FontWeight.w800,
          color: value == 0 ? c.faint : color,
        ),
        DrawableText(
          text: label,
          size: 10.5,
          fontWeight: FontWeight.w600,
          color: c.muted,
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
      ],
    );
  }
}

/// Skeleton for the report bodies.
class ReportSkeleton extends StatelessWidget {
  const ReportSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        McSkel(height: 120, radius: 22),
        SizedBox(height: 14),
        McSkel(height: 130, radius: 20),
        SizedBox(height: 12),
        McSkel(height: 130, radius: 20),
        SizedBox(height: 12),
        McSkel(height: 130, radius: 20),
      ],
    );
  }
}

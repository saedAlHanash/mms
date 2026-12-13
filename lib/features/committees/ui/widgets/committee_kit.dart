import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:image_multi_type/circle_image_widget.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/generated/assets.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';

/// The colour of a committee follows the user's role in it: chair amber,
/// secretary rose, member teal (as on Home and in the design).
McTone committeeTone(MembershipType role) => switch (role) {
      MembershipType.chair => McTone.a,
      MembershipType.secretary => McTone.s,
      _ => McTone.p,
    };

/// The committee's own icon, by the same rule.
IconData committeeIcon(MembershipType role) => switch (role) {
      MembershipType.chair => Symbols.insights_rounded,
      MembershipType.secretary => Symbols.badge_rounded,
      _ => Symbols.fact_check_rounded,
    };

IconData roleIcon(MembershipType role) => switch (role) {
      MembershipType.chair => Symbols.star_rounded,
      MembershipType.secretary => Symbols.edit_note_rounded,
      _ => Symbols.person_rounded,
    };

/// What the committee screens work out from the meetings already loaded
/// for the user (cancelled ones left out).
class CommitteeMeetings {
  CommitteeMeetings(List<Meeting> meetings)
      : meetings = meetings.where((m) => m.status != MeetingStatus.canceled).toList();

  final List<Meeting> meetings;
  final DateTime now = DateTime.now();

  static const _open = {MeetingStatus.planned, MeetingStatus.scheduled};

  static bool isHeld(Meeting m) => m.status == MeetingStatus.completed || m.status == MeetingStatus.archived;

  Iterable<Meeting> thisYear(String committeeId) =>
      meetings.where((m) => m.committeeId == committeeId && m.fromDate?.toLocal().year == now.year);

  /// This year's meetings of a committee: (held, all).
  (int, int) year(String committeeId) {
    final list = thisYear(committeeId);
    return (list.where(isHeld).length, list.length);
  }

  /// The next planned meeting of a committee.
  DateTime? next(String committeeId) {
    final dates = meetings
        .where((m) => m.committeeId == committeeId && _open.contains(m.status))
        .map((m) => m.fromDate?.toLocal())
        .whereType<DateTime>()
        .where((d) => d.isAfter(now))
        .toList()
      ..sort();
    return dates.firstOrNull;
  }

  /// Meetings of the given committees this calendar month.
  int thisMonth(Set<String> committeeIds) => meetings.where((m) {
        final d = m.fromDate?.toLocal();
        return committeeIds.contains(m.committeeId) && d != null && d.year == now.year && d.month == now.month;
      }).length;

  /// Attendance at this year's held meetings: the user's own
  /// (attended, held), or for [everyone] the share of all invitees who came
  /// (attended, invited).
  (int, int) attendance(String committeeId, {required String myId, bool everyone = false}) {
    final held = thisYear(committeeId).where(isHeld);
    if (everyone) {
      var came = 0, invited = 0;
      for (final m in held) {
        invited += m.attendeesList.length;
        came += m.attendeesList.where((a) => a.hasAttended).length;
      }
      return (came, invited);
    }
    var came = 0, counted = 0;
    for (final m in held) {
      final me = m.attendeesList.where((a) => a.partyId == myId).firstOrNull;
      if (me == null) continue;
      counted++;
      if (me.hasAttended) came++;
    }
    return (came, counted);
  }
}

/// A filter chip on the band (`.gchip.lg`): glass, white when chosen, with
/// its count.
class CommitteeGlassChip extends StatelessWidget {
  const CommitteeGlassChip({super.key, required this.label, required this.count, required this.on, required this.onTap});

  final String label;
  final int count;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final fg = on ? c.hero : Colors.white;
    return Semantics(
      selected: on,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          // 44 tap height around a 34 chip.
          constraints: const BoxConstraints(minHeight: 44),
          child: Center(
            widthFactor: 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 13),
              decoration: BoxDecoration(
                color: on ? Colors.white : Colors.white.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: on ? Colors.white : Colors.white.withValues(alpha: .22)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DrawableText(text: label, size: 12.5, fontWeight: on ? FontWeight.w700 : FontWeight.w600, color: fg),
                  const SizedBox(width: 5),
                  DrawableText(text: '$count', size: 12.5, fontWeight: FontWeight.w800, color: fg.withValues(alpha: .75)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A round tinted icon button (`.rb`): call, email, download.
class CommitteeRoundButton extends StatelessWidget {
  const CommitteeRoundButton({super.key, required this.icon, required this.tooltip, this.onTap, this.tone});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  /// Null for the neutral button.
  final McTone? tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (soft, strong) = tone == null ? (c.sub, c.ink2) : c.tone(tone!);
    final off = onTap == null;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: off ? c.sub : soft,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          borderRadius: BorderRadius.circular(13),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(child: McIcon(icon, size: 20, color: off ? c.faint : strong)),
          ),
        ),
      ),
    );
  }
}

/// A section title (`.sec-h`): tinted tile, title and a count pill.
class CommitteeSectionHeader extends StatelessWidget {
  const CommitteeSectionHeader({super.key, required this.icon, required this.title, this.tone = McTone.p, this.count, this.action});

  final IconData icon;
  final String title;
  final McTone tone;
  final int? count;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Row(
      children: [
        McTile(icon, tone: tone, size: McTileSize.sm),
        const SizedBox(width: 10),
        Flexible(child: DrawableText(text: title, size: 16, fontWeight: FontWeight.w700, color: c.ink, maxLines: 1)),
        if (count != null) ...[const SizedBox(width: 8), McCount(count!, tone: tone)],
        const Spacer(),
        ?action,
      ],
    );
  }
}

/// A card that holds rows split by thin lines (`.cmc.flat .rows`).
class CommitteeRowsCard extends StatelessWidget {
  const CommitteeRowsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return McCard(
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, thickness: 1, indent: 14, endIndent: 14, color: c.line),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// A person's round avatar (`.av`): their photo, or two initials on a tint.
class CommitteeAvatar extends StatelessWidget {
  const CommitteeAvatar({super.key, required this.name, this.photo = '', this.tone = McTone.p, this.size = 44});

  final String name;
  final String photo;
  final McTone tone;
  final double size;

  static String initials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (words.isEmpty) return '';
    final first = words.first.characters.first;
    if (words.length == 1) return first.toUpperCase();
    final rtl = RegExp(r'[؀-ۿ]').hasMatch(name);
    return '$first${rtl ? ' ' : ''}${words.last.characters.first}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    if (photo.trim().isNotEmpty && photo != Assets.imagesAvatar) {
      return SizedBox(width: size, height: size, child: CircleImageWidget(url: photo, size: size));
    }
    final (soft, strong) = c.tone(tone);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: soft),
      child: DrawableText(text: initials(name), size: size * .32, fontWeight: FontWeight.w700, color: strong, maxLines: 1),
    );
  }
}

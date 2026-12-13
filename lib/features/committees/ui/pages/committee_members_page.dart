import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';

/// A committee's members (S3 members): the band with the count, a search
/// box on its edge, the chair and secretary as cards, then everyone else.
/// Call and email open the phone's own apps.
class CommitteeMembersPage extends StatefulWidget {
  const CommitteeMembersPage({super.key, required this.committee});

  /// Null when the page is opened without its committee.
  final Committee? committee;

  @override
  State<CommitteeMembersPage> createState() => _CommitteeMembersPageState();
}

class _CommitteeMembersPageState extends State<CommitteeMembersPage> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  static String jobOf(Member m) =>
      [m.isRoleName, m.party.workUnit, m.party.company].firstWhere((e) => e.trim().isNotEmpty, orElse: () => '');

  static bool isMine(Member m) => m.isMe || (m.partyId.isNotEmpty && m.partyId == AppProvider.getParty.id);

  bool _matches(Member m, String q) {
    if (q.isEmpty) return true;
    final hay = '${m.party.name} ${m.party.middleName} ${jobOf(m)}'.toLowerCase();
    return hay.contains(q.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final committee = widget.committee;
    final all = [...?committee?.members]..sort((a, b) => a.membershipType.weight.compareTo(b.membershipType.weight));
    final q = _search.text.trim();
    final leads = all.where((m) => m.membershipType.isLead && _matches(m, q)).toList();
    final others = all.where((m) => !m.membershipType.isLead && _matches(m, q)).toList()
      ..sort((a, b) => (isMine(b) ? 1 : 0) - (isMine(a) ? 1 : 0));

    return Scaffold(
      backgroundColor: c.bg,
      body: ListView(
        padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 24),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          McOverlap(
            overlap: 26,
            top: McHeroBand(
              padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 6, 16, 46),
              child: McHeroBar(
                title: s.members,
                subtitle: committee?.name,
                actions: [_countPill(all.length)],
              ),
            ),
            bottom: Padding(
              padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
              child: McRise(step: 1, child: _searchBox()),
            ),
          ),
          const SizedBox(height: 18),
          if (leads.isEmpty && others.isEmpty)
            McEmpty(
              icon: all.isEmpty ? Symbols.group_off_rounded : Symbols.person_search_rounded,
              title: all.isEmpty ? s.cmtNoMembers : s.cmtNoMatch(q),
              tone: McTone.muted,
            ),
          if (leads.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
              child: McRise(
                step: 2,
                child: CommitteeSectionHeader(
                  icon: Symbols.workspace_premium_rounded,
                  title: s.cmtLeadership,
                  tone: McTone.a,
                  count: leads.length,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
              child: McRise(
                step: 3,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final w = (box.maxWidth - 10) / 2;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [for (final m in leads) SizedBox(width: w, child: _LeadCard(member: m))],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          if (others.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
              child: McRise(
                step: 4,
                child: CommitteeSectionHeader(
                  icon: Symbols.group_rounded,
                  title: s.members,
                  count: others.length,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: McLayout.gutter(context)),
              child: McRise(
                step: 5,
                child: CommitteeRowsCard(
                  children: [for (var i = 0; i < others.length; i++) _MemberRow(member: others[i], index: i)],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _countPill(int n) {
    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: .22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const McIcon(Symbols.group_rounded, size: 16, color: Colors.white),
          const SizedBox(width: 5),
          DrawableText(text: '$n', size: 12.5, fontWeight: FontWeight.w800, color: Colors.white),
        ],
      ),
    );
  }

  Widget _searchBox() {
    final c = context.mc;
    final s = S.of(context);
    return Container(
      height: 52,
      padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.line),
        boxShadow: c.isDark
            ? const [
                BoxShadow(color: Color(0x80000000), offset: Offset(0, 1), blurRadius: 2),
                BoxShadow(color: Color(0x61000000), offset: Offset(0, 12), blurRadius: 26),
              ]
            : const [BoxShadow(color: Color(0x1A101828), offset: Offset(0, 12), blurRadius: 26)],
      ),
      child: Row(
        children: [
          McIcon(Symbols.search_rounded, color: c.pIco),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              style: TextStyle(fontSize: 14, color: c.ink),
              cursorColor: c.p,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: s.cmtSearchMembers,
                hintStyle: TextStyle(fontSize: 13.5, color: c.faint),
              ),
            ),
          ),
          if (_search.text.isNotEmpty)
            IconButton(
              tooltip: s.cmtClearSearch,
              onPressed: () => setState(_search.clear),
              icon: McIcon(Symbols.close_rounded, size: 20, color: c.muted),
            ),
        ],
      ),
    );
  }
}

/// Call / email buttons; each hides when the member has no number or email.
List<Widget> _contact(BuildContext context, Member m) {
  final s = S.of(context);
  final phone = [m.party.mobile, m.party.phone, m.party.workPhone].firstWhere((e) => e.trim().isNotEmpty, orElse: () => '');
  final email = m.party.email.trim();
  return [
    if (phone.isNotEmpty)
      CommitteeRoundButton(
        icon: Symbols.call_rounded,
        tooltip: s.cmtCall,
        tone: McTone.p,
        onTap: () => LauncherHelper.callPhone(phone: phone),
      ),
    if (phone.isNotEmpty && email.isNotEmpty) const SizedBox(width: 8),
    if (email.isNotEmpty)
      CommitteeRoundButton(
        icon: Symbols.mail_rounded,
        tooltip: s.cmtMail,
        tone: McTone.a,
        onTap: () => LauncherHelper.openPage('mailto:$email'),
      ),
  ];
}

/// The chair or secretary (`.pc`): avatar ringed in the role colour, name,
/// role chip, job and contact buttons.
class _LeadCard extends StatelessWidget {
  const _LeadCard({required this.member});

  final Member member;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final role = member.membershipType;
    final tone = committeeTone(role);
    final (_, strong) = c.tone(tone);
    final job = _CommitteeMembersPageState.jobOf(member);
    final mine = _CommitteeMembersPageState.isMine(member);
    final contact = mine ? const <Widget>[] : _contact(context, member);
    return McCard(
      padding: const EdgeInsets.fromLTRB(10, 16, 10, 14),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: strong, width: 2)),
            child: Container(
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(shape: BoxShape.circle, color: c.surf),
              child: CommitteeAvatar(name: member.party.name, photo: member.party.personalPhoto, tone: tone, size: 56),
            ),
          ),
          const SizedBox(height: 8),
          DrawableText(
            text: member.party.name,
            size: 14,
            fontWeight: FontWeight.w700,
            color: c.ink,
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          McChip(mine ? '${role.name} · ${S.of(context).you}' : role.name, tone: tone, icon: roleIcon(role)),
          if (job.isNotEmpty) ...[
            const SizedBox(height: 4),
            DrawableText(text: job, size: 11.5, color: c.muted, maxLines: 1, textAlign: TextAlign.center),
          ],
          if (contact.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(mainAxisSize: MainAxisSize.min, children: contact),
          ],
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member, required this.index});

  final Member member;
  final int index;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final mine = _CommitteeMembersPageState.isMine(member);
    final job = _CommitteeMembersPageState.jobOf(member);
    final guest = member.membershipType == MembershipType.guest;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 68),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            CommitteeAvatar(
              name: member.party.name,
              photo: member.party.personalPhoto,
              tone: const [McTone.p, McTone.a, McTone.s, McTone.muted][index % 4],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: DrawableText(
                          text: member.party.name,
                          size: 14,
                          fontWeight: FontWeight.w700,
                          color: c.ink,
                          maxLines: 1,
                        ),
                      ),
                      if (mine) ...[const SizedBox(width: 6), McChip(S.of(context).you)],
                      if (guest) ...[const SizedBox(width: 6), McChip(member.membershipType.name, tone: McTone.muted)],
                    ],
                  ),
                  if (job.isNotEmpty) DrawableText(text: job, size: 12, color: c.muted, maxLines: 1),
                ],
              ),
            ),
            if (!mine) ..._contact(context, member),
          ],
        ),
      ),
    );
  }
}

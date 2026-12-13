import 'package:flutter/material.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';

/// A committee's members (N17): the chair and secretary first, each with
/// their role tag, then everyone else. Search filters by name or job. Tap a
/// member to call or email them.
class CommitteeMembersPage extends StatefulWidget {
  const CommitteeMembersPage({super.key, required this.committee});

  /// Null when the page is opened without its committee.
  final Committee? committee;

  @override
  State<CommitteeMembersPage> createState() => _CommitteeMembersPageState();
}

class _CommitteeMembersPageState extends State<CommitteeMembersPage> {
  final _search = TextEditingController();
  bool _searching = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  static String jobOf(Member m) =>
      [m.isRoleName, m.party.workUnit, m.party.company].firstWhere((e) => e.trim().isNotEmpty, orElse: () => '');

  static bool isMine(Member m) => m.partyId.isNotEmpty && m.partyId == AppProvider.getParty.id;

  bool _matches(Member m, String q) {
    if (q.isEmpty) return true;
    return '${m.party.name} ${m.party.middleName} ${jobOf(m)}'.toLowerCase().contains(q.toLowerCase());
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) _search.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final committee = widget.committee;
    final all = [...?committee?.members]
      ..sort((a, b) {
        final byRole = a.membershipType.weight.compareTo(b.membershipType.weight);
        if (byRole != 0) return byRole;
        return (isMine(b) ? 1 : 0) - (isMine(a) ? 1 : 0);
      });
    final q = _search.text.trim();
    final shown = all.where((m) => _matches(m, q)).toList();
    final sub = joinParts([?committee?.name, s.cmMembers(all.length)]);

    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(
        actions: [
          DsIconButton(
            icon: _searching ? Symbols.close_rounded : Symbols.search_rounded,
            tooltip: _searching ? s.cmtClearSearch : s.cmSearchMembers,
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.paddingOf(context).bottom + 24),
        children: [
          Semantics(
            header: true,
            child: Text(s.members, style: DsText.screenTitle.copyWith(color: c.ink)),
          ),
          const SizedBox(height: 4),
          Text(sub, style: DsText.body.copyWith(color: c.muted)),
          if (_searching) ...[
            const SizedBox(height: 16),
            DsTextField(
              controller: _search,
              hint: s.cmSearchHint,
              icon: Symbols.search_rounded,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
            ),
          ],
          const SizedBox(height: 20),
          if (shown.isEmpty)
            DsEmptyState(
              neutral: true,
              icon: all.isEmpty ? Symbols.group_off_rounded : Symbols.person_search_rounded,
              title: all.isEmpty ? s.cmtNoMembers : s.cmtNoMatch(q),
            )
          else
            DsRowGroup(children: [for (final m in shown) _MemberRow(member: m)]),
        ],
      ),
    );
  }
}

/// A member: avatar, name, "Member · you" or their job, and a tag for the
/// chair and the secretary.
class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member});

  final Member member;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final role = member.membershipType;
    final mine = _CommitteeMembersPageState.isMine(member);
    final job = _CommitteeMembersPageState.jobOf(member);
    final detail = joinParts([role.name, if (mine) s.cmYou else if (job.isNotEmpty) job]);
    return DsListRow(
      small: true,
      leading: DsAvatar(name: member.party.name, photoUrl: member.party.personalPhoto),
      title: member.party.name,
      subtitle: detail,
      trailing: role.isLead ? DsTag(label: role.name, tone: DsTone.primary) : null,
      chevron: false,
      onTap: mine ? null : () => _contact(context, member),
    );
  }

  /// Call or email, whichever the member has.
  static void _contact(BuildContext context, Member m) {
    final s = S.of(context);
    final phone = [m.party.mobile, m.party.phone, m.party.workPhone].firstWhere(
      (e) => e.trim().isNotEmpty,
      orElse: () => '',
    );
    final email = m.party.email.trim();
    showDsSheet<void>(
      context: context,
      title: m.party.name,
      builder: (sheet) {
        if (phone.isEmpty && email.isEmpty) {
          return Text(s.cmNoContact, style: DsText.body.copyWith(color: sheet.ds.muted));
        }
        return DsRowGroup(
          children: [
            if (phone.isNotEmpty)
              DsListRow(
                icon: Symbols.call_rounded,
                title: s.cmtCall,
                subtitle: '\u2066$phone\u2069',
                onTap: () {
                  Navigator.pop(sheet);
                  LauncherHelper.callPhone(phone: phone);
                },
              ),
            if (email.isNotEmpty)
              DsListRow(
                icon: Symbols.mail_rounded,
                title: s.cmtMail,
                subtitle: email,
                onTap: () {
                  Navigator.pop(sheet);
                  LauncherHelper.openPage('mailto:$email');
                },
              ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/committees/ui/widgets/committee_view.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/delegation/data/request/delegation_requests.dart';
import 'package:mms/features/delegation/data/response/delegation_response.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';

/// The name the delegation screens are pushed with, so "Back to committee"
/// can close them all.
const delegationRoute = 'delegation';

String _day(BuildContext context, DateTime d) =>
    homeDate(d.toLocal(), 'd MMM y', Localizations.localeOf(context).languageCode);

/// The committee's delegations: who acts for whom, when and in which areas.
/// The chair and secretary add new ones; a delegation can be revoked.
class DelegationsPage extends StatelessWidget {
  const DelegationsPage({super.key, required this.committee});

  final Committee committee;

  bool get _canDelegate => committee.member.membershipType.isLead;

  void _add(BuildContext context) {
    final cubit = context.read<DelegationsCubit>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: delegationRoute),
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: AddDelegationPage(committee: committee),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      appBar: const DsTopBar(),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<DelegationsCubit, DelegationsInitial>(
              builder: (context, state) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  Semantics(
                    header: true,
                    child: Text(s.cmDelegations, style: DsText.screenTitle.copyWith(color: c.ink)),
                  ),
                  const SizedBox(height: 4),
                  Text(committee.name, style: DsText.body.copyWith(color: c.muted)),
                  const SizedBox(height: 20),
                  if (state.result.isEmpty)
                    state.loading
                        ? const DsSkeleton(height: 120, radius: 16)
                        : DsEmptyState(
                            icon: Symbols.supervisor_account_rounded,
                            title: s.cmDlgNone,
                            message: s.cmDlgNoneSub,
                          )
                  else
                    for (final item in state.result) ...[
                      _DelegationCard(item: item, revoking: state.revokingId == item.id),
                      const SizedBox(height: 12),
                    ],
                ],
              ),
            ),
          ),
          if (_canDelegate)
            DsBottomBar(
              child: DsButton(label: s.cmDlgHead, icon: Symbols.add_rounded, onPressed: () => _add(context)),
            ),
        ],
      ),
    );
  }
}

/// A delegation: its state, who to whom, the dates, the areas and the
/// reason; revoke when allowed.
class _DelegationCard extends StatelessWidget {
  const _DelegationCard({required this.item, required this.revoking});

  final Delegation item;
  final bool revoking;

  Future<void> _revoke(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<DelegationsCubit>();
    final yes = await showDsSheet<bool>(
      context: context,
      title: s.revokeDelegationTitle,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            item.isToMe ? s.revokeDelegationToMe : s.revokeDelegationFromMe(item.toName),
            style: DsText.body.copyWith(color: sheet.ds.ink2),
          ),
          const SizedBox(height: 24),
          DsButton(label: s.cmDlgRevoke, kind: DsButtonKind.danger, onPressed: () => Navigator.pop(sheet, true)),
          const SizedBox(height: 10),
          DsButton.secondary(label: s.cancel, onPressed: () => Navigator.pop(sheet, false)),
        ],
      ),
    );
    if (yes != true) return;
    final ok = await cubit.revoke(item.id);
    if (ok && context.mounted) NoteMessage.showSuccessSnackBar(message: s.delegationRevoked, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final faded = item.state == DelegationState.ended || item.state == DelegationState.revoked;
    final dates = [
      if (item.startsAt != null) _day(context, item.startsAt!),
      if (item.endsAt != null) _day(context, item.endsAt!),
    ].join(' – ');
    final areas = item.coversAll ? s.delegationAllScopes : item.scopeList.map((e) => e.label).join('، ');
    return DsCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DsTag(
                label: item.state.label,
                tone: item.state == DelegationState.active ? DsTone.primary : DsTone.neutral,
              ),
              const Spacer(),
              Text(item.role.name, style: DsText.label.copyWith(color: c.muted)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            s.delegationFromTo(item.isFromMe ? s.you : item.fromName, item.isToMe ? s.you : item.toName),
            style: DsText.rowTitle.copyWith(color: faded ? c.muted : c.ink),
          ),
          if (dates.isNotEmpty) ...[
            const SizedBox(height: 6),
            DsInfoLine(icon: Symbols.event_rounded, text: dates),
          ],
          if (areas.isNotEmpty) ...[
            const SizedBox(height: 4),
            DsInfoLine(icon: Symbols.checklist_rounded, text: areas),
          ],
          if (item.reason.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(item.reason, style: DsText.sub.copyWith(color: c.muted)),
          ],
          if (item.canRevoke) ...[
            const SizedBox(height: 14),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: DsButton(
                label: s.cmDlgRevoke,
                kind: DsButtonKind.danger,
                small: true,
                expand: false,
                loading: revoking,
                onPressed: () => _revoke(context),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Add a delegation (N18): who acts for the user, from and to, the areas
/// and why. Ends on the done state (W3f).
class AddDelegationPage extends StatefulWidget {
  const AddDelegationPage({super.key, required this.committee});

  final Committee committee;

  @override
  State<AddDelegationPage> createState() => _AddDelegationPageState();
}

class _AddDelegationPageState extends State<AddDelegationPage> {
  static const _maxDays = 366;

  final _reason = TextEditingController();
  Member? _to;
  final Set<DelegationScope> _scopes = {...DelegationScope.values};
  late DateTime _start;
  late DateTime _end;
  bool _done = false;

  MembershipType get _role => widget.committee.member.membershipType;

  /// Current members other than the user (guests can't be delegates).
  List<Member> get _candidates {
    final myId = AppProvider.getParty.id;
    return widget.committee.members
        .where((e) => e.partyId != myId && e.membershipType != MembershipType.guest)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _start = today;
    _end = today.add(const Duration(days: 7));
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  bool get _valid => _to != null && _scopes.isNotEmpty && !_end.isBefore(_start);

  Future<void> _pickDate({required bool start}) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final first = start ? today : _start;
    final last = (start ? today : _start).add(const Duration(days: _maxDays - 1));
    final initial = start ? _start : _end;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(first) ? first : (initial.isAfter(last) ? last : initial),
      firstDate: first,
      lastDate: last,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (start) {
        _start = picked;
        // Keep the end after the start and within the limit.
        if (_end.isBefore(_start)) _end = _start;
        final maxEnd = _start.add(const Duration(days: _maxDays - 1));
        if (_end.isAfter(maxEnd)) _end = maxEnd;
      } else {
        _end = picked;
      }
    });
  }

  void _pickMember() {
    final s = S.of(context);
    final candidates = _candidates;
    showDsSheet<void>(
      context: context,
      title: s.cmDlgWho,
      builder: (sheet) {
        if (candidates.isEmpty) {
          return Text(s.noDelegationCandidates, style: DsText.body.copyWith(color: sheet.ds.muted));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final m in candidates)
              DsOption(
                label: '${m.party.name} · ${m.membershipType.name}',
                leading: DsAvatar(name: m.party.name, photoUrl: m.party.personalPhoto, size: 32),
                selected: m.partyId == _to?.partyId,
                onTap: () {
                  setState(() => _to = m);
                  Navigator.pop(sheet);
                },
              ),
          ],
        );
      },
    );
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final cubit = context.read<DelegationsCubit>();
    final now = DateTime.now();
    // Today starts now; a later day starts at its midnight. Ends at the end of the last day.
    final startsAt = DateUtils.isSameDay(_start, now) ? now : _start;
    final endsAt = DateTime(_end.year, _end.month, _end.day, 23, 59);

    final ok = await cubit.add(
      AddDelegationRequest(
        committeeId: widget.committee.id,
        toPartyId: _to!.partyId,
        role: _role,
        scopes: _scopes.toList(),
        startsAt: startsAt,
        endsAt: endsAt,
        reason: _reason.text,
      ),
    );
    if (!mounted) return;
    if (ok) {
      setState(() => _done = true);
    } else if (cubit.state.error.isNotEmpty) {
      NoteMessage.showErrorSnackBar(message: cubit.state.error, context: context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(
        title: _done ? null : s.cmDlgHead,
        leading: DsIconButton(
          icon: Symbols.close_rounded,
          tooltip: s.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: _done ? _doneView() : _form(),
    );
  }

  Widget _form() {
    final c = context.ds;
    final s = S.of(context);
    final to = _to;
    final firstName = to == null ? '' : to.party.name.trim().split(RegExp(r'\s+')).first;
    return Column(
      children: [
        Expanded(
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            children: [
              Text(s.cmDlgSub(_role.name), style: DsText.body.copyWith(color: c.muted)),
              const SizedBox(height: 20),
              DsLabel(s.cmDlgWho),
              const SizedBox(height: 8),
              _WhoBox(member: to, onTap: _pickMember),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _DateBox(
                      label: s.cmDlgFrom,
                      value: _day(context, _start),
                      onTap: () => _pickDate(start: true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DateBox(label: s.cmDlgTo, value: _day(context, _end), onTap: () => _pickDate(start: false)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              DsLabel(s.cmDlgAreas),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final scope in DelegationScope.values)
                    DsChip(
                      label: scope.label,
                      selected: _scopes.contains(scope),
                      onTap: () => setState(() => _scopes.contains(scope) ? _scopes.remove(scope) : _scopes.add(scope)),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              DsTextField(label: s.cmDlgWhy, hint: s.cmDlgWhyHint, controller: _reason),
              const SizedBox(height: 20),
              DsNote(tone: DsTone.primary, text: to == null ? s.cmDlgInfoNone : s.cmDlgInfo(firstName)),
            ],
          ),
        ),
        BlocBuilder<DelegationsCubit, DelegationsInitial>(
          buildWhen: (a, b) => a.sending != b.sending,
          builder: (context, state) => DsBottomBar(
            child: DsButton(label: s.cmDlgAdd, loading: state.sending, onPressed: _valid ? _submit : null),
          ),
        ),
      ],
    );
  }

  Widget _doneView() {
    final c = context.ds;
    final s = S.of(context);
    final dates = '${_day(context, _start)} – ${_day(context, _end)}';
    final sub = joinParts([dates, _reason.text.trim()]);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 24, 20, MediaQuery.paddingOf(context).bottom + 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const DsSuccessRing(),
                  const SizedBox(height: 14),
                  Semantics(
                    header: true,
                    child: Text(
                      s.cmDlgDone(_to?.party.name ?? '', _role.name),
                      textAlign: TextAlign.center,
                      style: DsText.emptyTitle.copyWith(fontSize: 22, color: c.ink),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    sub,
                    textAlign: TextAlign.center,
                    style: DsText.body.copyWith(color: c.muted),
                  ),
                ],
              ),
            ),
          ),
          DsButton(
            label: s.cmDlgBack,
            onPressed: () => Navigator.of(context).popUntil((r) => r.settings.name != delegationRoute),
          ),
        ],
      ),
    );
  }
}

/// A date box (`.selbox`): the event icon and the day, under its label.
class _DateBox extends StatelessWidget {
  const _DateBox({required this.label, required this.value, required this.onTap});

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsLabel(label),
        const SizedBox(height: 8),
        Semantics(
          button: true,
          label: label,
          child: _Box(
            onTap: onTap,
            children: [
              DsIcon(Symbols.event_rounded, size: 20, color: c.muted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DsText.body.copyWith(color: c.ink),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The outlined 52-high box the pickers share.
class _Box extends StatelessWidget {
  const _Box({required this.onTap, required this.children});

  final VoidCallback onTap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DsRadius.input),
        side: BorderSide(color: c.line2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 52,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
            child: Row(children: children),
          ),
        ),
      ),
    );
  }
}

/// The member picker box (`.selbox`): their initials and name, or the hint.
class _WhoBox extends StatelessWidget {
  const _WhoBox({required this.member, required this.onTap});

  final Member? member;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final m = member;
    return Semantics(
      button: true,
      label: s.cmDlgWho,
      child: _Box(
        onTap: onTap,
        children: [
          if (m != null) ...[
            DsAvatar(name: m.party.name, photoUrl: m.party.personalPhoto, size: 32),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              m == null ? s.cmDlgWhoHint : '${m.party.name} · ${m.membershipType.name}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DsText.body.copyWith(color: m == null ? c.faint : c.ink),
            ),
          ),
          DsIcon(Symbols.expand_more_rounded, color: c.muted),
        ],
      ),
    );
  }
}

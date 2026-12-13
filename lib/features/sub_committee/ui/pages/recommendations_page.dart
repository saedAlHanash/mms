import 'dart:math' as math;

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/widgets/refresh_widget/refresh_widget.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/sub_committee/bloc/recommendations_cubit/recommendations_cubit.dart';
import 'package:mms/features/sub_committee/data/response/sub_committee_response.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';

/// Recommendations (S8): where the committee sits (its parent, itself and
/// its sub-committees), then the recommendations received from the
/// sub-committees and those raised to the parent. [isLead] raises, answers
/// and withdraws.
class RecommendationsPage extends StatefulWidget {
  const RecommendationsPage({super.key, required this.isLead});

  final bool isLead;

  @override
  State<RecommendationsPage> createState() => _RecommendationsPageState();
}

class _RecommendationsPageState extends State<RecommendationsPage> {
  /// The tab the user picked (null: the one with something in it).
  int? _tab;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final cubit = context.read<RecommendationsCubit>();
    final isLead = widget.isLead;

    return Scaffold(
      backgroundColor: c.bg,
      body: BlocBuilder<RecommendationsCubit, RecommendationsInitial>(
        builder: (context, state) {
          final tree = state.tree;
          final received = state.received;
          final sent = state.sent;
          final toAnswer = received.where((e) => e.isPending).length;
          final loading = state.loading && state.result.isEmpty && tree.committeeId.isEmpty;
          final tab = _tab ?? (received.isEmpty && sent.isNotEmpty ? 1 : 0);
          final list = tab == 0 ? received : sent;

          final Widget content;
          if (loading) {
            content = const Column(
              children: [
                McSkel(height: 56, radius: 18),
                SizedBox(height: 12),
                McSkel(height: 180, radius: 20),
                SizedBox(height: 12),
                McSkel(height: 180, radius: 20),
              ],
            );
          } else if (received.isEmpty && sent.isEmpty) {
            content = McEmpty(
              icon: Symbols.recommend_rounded,
              tone: McTone.s,
              title: s.rdEmptyT,
              text: s.rdEmptyS,
            );
          } else {
            content = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                McTabs(
                  index: tab,
                  onChanged: (i) {
                    HapticFeedback.selectionClick();
                    setState(() => _tab = i);
                  },
                  items: [
                    McTabItem(label: s.rdReceived, icon: Symbols.call_received_rounded, color: c.s, count: received.length),
                    McTabItem(label: s.rdRaisedTab, icon: Symbols.north_rounded, color: c.a, count: sent.length),
                  ],
                ),
                const SizedBox(height: 14),
                if (list.isEmpty)
                  McEmpty(
                    icon: tab == 0 ? Symbols.call_received_rounded : Symbols.north_rounded,
                    tone: tab == 0 ? McTone.s : McTone.a,
                    title: tab == 0 ? s.rdNoReceived : s.rdNoRaised,
                  )
                else
                  for (final (i, item) in list.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: McRise(
                        key: ValueKey('${tab}_${item.id}'),
                        step: math.min(i + 1, 6),
                        child: _RecCard(
                          item: item,
                          received: tab == 0,
                          isLead: isLead,
                          busy: state.busyId == item.id,
                        ),
                      ),
                    ),
              ],
            );
          }

          return RefreshWidget(
            isLoading: state.loading,
            onRefresh: cubit.getData,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: McOverlap(
                    overlap: 40,
                    top: _band(tree, state.result.length, isLead ? toAnswer : 0),
                    bottom: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: loading
                          ? const McSkel(height: 150, radius: 20)
                          : McRise(step: 2, child: _TreeCard(tree: tree)),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(McLayout.gutter(context), 14, McLayout.gutter(context), MediaQuery.paddingOf(context).bottom + 28),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (isLead && tree.hasParent && !loading) ...[
                          McRise(
                            step: 3,
                            child: _RaiseButton(
                              parent: tree.parent?.name ?? '',
                              onTap: () => _raise(context, cubit, tree.parent?.name ?? ''),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        content,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _band(CommitteeTree tree, int total, int toAnswer) {
    final c = context.mc;
    final s = S.of(context);
    return McHeroBand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          McHeroBar(title: s.rdRecs),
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
                    boxShadow: const [BoxShadow(color: Color(0x2E000000), offset: Offset(0, 10), blurRadius: 22)],
                  ),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.account_tree_rounded, size: 30, color: c.s, fill: true),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: McRise(
                  step: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (tree.name.isNotEmpty)
                        Semantics(
                          header: true,
                          child: DrawableText(
                            text: tree.name,
                            size: 20,
                            fontWeight: FontWeight.w700,
                            color: c.heroInk,
                            maxLines: 3,
                          ),
                        ),
                      const SizedBox(height: 8),
                      McGlassPill(
                        items: [
                          (Symbols.forum_rounded, total == 0 ? s.rdNoneYet : s.rdTotalN(total)),
                          if (toAnswer > 0) (Symbols.pending_actions_rounded, s.rdToAnswerN(toAnswer)),
                        ],
                      ),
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

  Future<void> _raise(BuildContext context, RecommendationsCubit cubit, String parent) async {
    final s = S.of(context);
    final ok = await showMcSheet<bool>(
      context,
      title: s.rdRaise,
      subtitle: parent.isEmpty ? null : s.rdToName(parent),
      icon: Symbols.north_rounded,
      tone: McTone.a,
      child: BlocProvider.value(value: cubit, child: const _RaiseForm()),
    );
    if (ok == true && context.mounted) {
      HapticFeedback.mediumImpact();
      McToast.show(context, title: s.rdRaisedDone, icon: Symbols.north_rounded);
      setState(() => _tab = 1);
    }
  }
}

// ----------------------------------------------------------------- tree --

/// Parent committee, this committee and its sub-committees (`.tr8`).
class _TreeCard extends StatelessWidget {
  const _TreeCard({required this.tree});

  final CommitteeTree tree;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final parent = tree.parent;
    return McCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (parent != null) ...[
            _TreeLabel(s.rdParentL),
            _NodeRow(node: parent, icon: Symbols.account_tree_rounded, tone: McTone.a),
            _Connector(color: c.line2),
          ],
          Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: c.pSoft.withValues(alpha: .6),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: c.pBright.withValues(alpha: .5)),
            ),
            child: Row(
              children: [
                const McTile(Symbols.groups_rounded, tone: McTone.p, size: McTileSize.sm),
                const SizedBox(width: 10),
                Expanded(
                  child: DrawableText(
                    text: tree.name,
                    size: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                    maxLines: 2,
                  ),
                ),
                const SizedBox(width: 6),
                McChip(s.rdThisOne, tone: McTone.p),
              ],
            ),
          ),
          if (tree.children.isNotEmpty) ...[
            _Connector(color: c.line2),
            _TreeLabel(s.rdSubsL(tree.children.length)),
            for (final child in tree.children)
              _NodeRow(node: child, icon: Symbols.subdirectory_arrow_right_rounded, tone: McTone.s),
          ],
          if (parent == null && tree.children.isEmpty) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                McIcon(Symbols.info_rounded, size: 16, color: c.muted),
                const SizedBox(width: 6),
                Expanded(child: DrawableText(text: s.rdNoTree, size: 12, color: c.muted)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TreeLabel extends StatelessWidget {
  const _TreeLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 2, bottom: 2),
    child: DrawableText(text: text, size: 11.5, fontWeight: FontWeight.w700, color: context.mc.muted),
  );
}

class _Connector extends StatelessWidget {
  const _Connector({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 24),
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(width: 2, height: 12, color: color),
    ),
  );
}

class _NodeRow extends StatelessWidget {
  const _NodeRow({required this.node, required this.icon, required this.tone});

  final CommitteeNode node;
  final IconData icon;
  final McTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => context.pushNamed(RouteName.committeePage, queryParameters: {RouteParam.id: node.id}),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                McTile(icon, tone: node.isActive ? tone : McTone.muted, size: McTileSize.sm),
                const SizedBox(width: 10),
                Expanded(
                  child: DrawableText(
                    text: node.name,
                    size: 13.5,
                    fontWeight: FontWeight.w700,
                    color: node.isActive ? c.ink : c.muted,
                    maxLines: 2,
                  ),
                ),
                McIcon(Symbols.chevron_right_rounded, size: 20, color: c.faint, mirror: true),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Raise a Recommendation · To <parent>" (`.rz8`).
class _RaiseButton extends StatelessWidget {
  const _RaiseButton({required this.parent, required this.onTap});

  final String parent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: c.btn.withValues(alpha: .26), offset: const Offset(0, 10), blurRadius: 22)],
      ),
      child: Material(
        color: c.btn,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: c.onBtn.withValues(alpha: .16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: McIcon(Symbols.north_rounded, size: 21, color: c.onBtn),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DrawableText(text: s.rdRaise, size: 14.5, fontWeight: FontWeight.w800, color: c.onBtn),
                      if (parent.isNotEmpty)
                        DrawableText(
                          text: s.rdToName(parent),
                          size: 12,
                          color: c.onBtn.withValues(alpha: .8),
                          maxLines: 1,
                        ),
                    ],
                  ),
                ),
                McIcon(Symbols.add_rounded, size: 22, color: c.onBtn),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------- card --

class _RecCard extends StatelessWidget {
  const _RecCard({required this.item, required this.received, required this.isLead, required this.busy});

  final Recommendation item;

  /// From a sub-committee (answerable here), or raised by this committee.
  final bool received;
  final bool isLead;
  final bool busy;

  Future<void> _respond(BuildContext context, {required bool approve}) async {
    final s = S.of(context);
    final cubit = context.read<RecommendationsCubit>();
    final note = await showMcTextSheet(
      context,
      title: approve ? s.rdApproveRecQ : s.rdRejectRecQ,
      subtitle: s.rdFromName(item.committeeName),
      icon: approve ? Symbols.check_rounded : Symbols.close_rounded,
      tone: approve ? McTone.ok : McTone.bad,
      quote: item.title,
      label: s.rdNoteL,
      hint: s.rdNoteHint,
      required: false,
      maxLength: 1000,
      go: approve ? s.rdApprove : s.rdReject,
      goIcon: approve ? Symbols.check_rounded : Symbols.close_rounded,
      goTone: approve ? null : McTone.bad,
    );
    if (note == null) return;
    final ok = await cubit.respond(item.id, approve: approve, note: note);
    if (ok && context.mounted) McToast.show(context, title: s.rdAnswerSent);
  }

  Future<void> _withdraw(BuildContext context) async {
    final s = S.of(context);
    final cubit = context.read<RecommendationsCubit>();
    final ok = await showMcConfirmSheet(
      context,
      title: s.rdWithdrawRecQ,
      text: item.title,
      go: s.rdWithdraw,
      icon: Symbols.undo_rounded,
    );
    if (!ok) return;
    if (await cubit.withdraw(item.id) && context.mounted) McToast.show(context, title: s.rdRecWithdrawn);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final (McTone tone, String label, Color accent) = switch (item.state) {
      RecommendationState.pending => (McTone.warn, s.rdPending, c.warn),
      RecommendationState.approved => (McTone.ok, s.rdApprovedRec, c.ok),
      RecommendationState.rejected => (McTone.bad, s.rdRejectedRec, c.bad),
      RecommendationState.withdrawn => (McTone.muted, s.rdWithdrawnRec, c.line2),
    };
    final highlight = received && item.isPending && isLead;
    final answered = !item.isPending && (item.responseNote.isNotEmpty || item.respondedByName.isNotEmpty);
    final by = [
      s.rdRaisedBy(item.raisedByName),
      if (item.raisedAt case final d?) DateFormat('d MMM y', lang).format(d),
    ].join(' · ');

    return Container(
      decoration: BoxDecoration(
        color: item.state == RecommendationState.withdrawn ? Color.lerp(c.surf, c.sub, .45) : c.surf,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: highlight ? c.pBright : c.line, width: highlight ? 1.5 : 1),
        boxShadow: highlight
            ? [BoxShadow(color: c.pBright.withValues(alpha: .16), spreadRadius: 3), ...c.shadow]
            : c.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(top: 0, bottom: 0, start: 0, width: 4, child: ColoredBox(color: accent)),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    McChip(label, tone: tone, dot: true),
                    const SizedBox(width: 10),
                    McIcon(
                      received ? Symbols.call_received_rounded : Symbols.north_rounded,
                      size: 16,
                      color: received ? c.s : c.a,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: DrawableText(
                        text: received ? s.rdFromName(item.committeeName) : s.rdToName(item.parentCommitteeName),
                        size: 12,
                        fontWeight: FontWeight.w600,
                        color: c.muted,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                DrawableText(text: item.title, size: 15, fontWeight: FontWeight.w700, color: c.ink, maxLines: 4),
                if (item.body.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  DrawableText(text: item.body, size: 13, color: c.ink2, maxLines: 10),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    CommitteeAvatar(name: item.raisedByName, size: 24, tone: received ? McTone.s : McTone.a),
                    const SizedBox(width: 8),
                    Expanded(child: DrawableText(text: by, size: 12, color: c.muted, maxLines: 2)),
                  ],
                ),
                if (answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        McIcon(
                          switch (item.state) {
                            RecommendationState.approved => Symbols.check_circle_rounded,
                            RecommendationState.rejected => Symbols.cancel_rounded,
                            _ => Symbols.reply_rounded,
                          },
                          size: 20,
                          color: accent == c.line2 ? c.muted : accent,
                          fill: true,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (item.respondedByName.isNotEmpty)
                                DrawableText(
                                  text: s.rdAnsweredBy(item.respondedByName),
                                  size: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: c.ink,
                                ),
                              if (item.responseNote.isNotEmpty)
                                DrawableText(text: item.responseNote, size: 12.5, color: c.ink2, maxLines: 8),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (isLead && item.isPending && received) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Btn(
                          text: s.rdReject,
                          icon: Symbols.close_rounded,
                          danger: true,
                          onTap: busy ? null : () => _respond(context, approve: false),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Btn(
                          text: s.rdApprove,
                          icon: Symbols.check_rounded,
                          loading: busy,
                          onTap: busy ? null : () => _respond(context, approve: true),
                        ),
                      ),
                    ],
                  ),
                ],
                if (isLead && item.isPending && !received) ...[
                  const SizedBox(height: 12),
                  const McDashed(),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      McIcon(Symbols.hourglass_top_rounded, size: 15, color: c.muted),
                      const SizedBox(width: 5),
                      Expanded(
                        child: DrawableText(
                          text: s.rdWaitParent,
                          size: 12,
                          fontWeight: FontWeight.w600,
                          color: c.muted,
                        ),
                      ),
                      Material(
                        color: c.surf,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(99),
                          side: BorderSide(color: c.line2),
                        ),
                        child: InkWell(
                          customBorder: const StadiumBorder(),
                          onTap: busy ? null : () => _withdraw(context),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 44),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (busy)
                                    McLogoLoader(size: 16, color: c.bad)
                                  else
                                    McIcon(Symbols.undo_rounded, size: 17, color: c.bad),
                                  const SizedBox(width: 6),
                                  DrawableText(
                                    text: s.rdWithdraw,
                                    size: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: c.bad,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Btn extends StatelessWidget {
  const _Btn({required this.text, required this.icon, required this.onTap, this.danger = false, this.loading = false});

  final String text;
  final IconData icon;
  final VoidCallback? onTap;
  final bool danger;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final (bg, fg) = danger ? (c.badSoft, c.bad) : (c.btn, c.onBtn);
    return Opacity(
      opacity: onTap == null && !loading ? .5 : 1,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: SizedBox(
            height: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (loading) McLogoLoader(size: 18, color: fg) else McIcon(icon, size: 19, color: fg),
                const SizedBox(width: 7),
                DrawableText(text: text, size: 13.5, fontWeight: FontWeight.w700, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- raise --

/// Title (required) and details, sent to the parent committee.
class _RaiseForm extends StatefulWidget {
  const _RaiseForm();

  @override
  State<_RaiseForm> createState() => _RaiseFormState();
}

class _RaiseFormState extends State<_RaiseForm> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final ok = await context.read<RecommendationsCubit>().raise(title: _title.text, body: _body.text);
    if (ok && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<RecommendationsCubit, RecommendationsInitial>(
      buildWhen: (p, n) => p.sending != n.sending,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            McTextArea(
              controller: _title,
              label: s.rdTitleL,
              icon: Symbols.title_rounded,
              required: true,
              maxLength: 300,
              maxLines: 1,
              autofocus: true,
              showCount: false,
            ),
            const SizedBox(height: 14),
            McTextArea(
              controller: _body,
              label: s.rdDetailsL,
              icon: Symbols.notes_rounded,
              helper: s.rdDetailsHint,
              maxLength: 4000,
              minLines: 4,
              maxLines: 8,
            ),
            const SizedBox(height: 16),
            McSheetButtons(
              go: s.rdRaiseGo,
              goIcon: Symbols.north_rounded,
              loading: state.sending,
              onGo: _title.text.trim().isEmpty ? null : _submit,
            ),
          ],
        );
      },
    );
  }
}

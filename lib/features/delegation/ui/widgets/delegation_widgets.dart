import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/snack_bar_message.dart';
import 'package:mms/core/widgets/membership_badge.dart';
import 'package:mms/core/widgets/my_button.dart';
import 'package:mms/core/widgets/status_chip.dart';
import 'package:mms/features/committees/data/response/committees_response.dart';
import 'package:mms/features/delegation/bloc/delegations_cubit/delegations_cubit.dart';
import 'package:mms/features/delegation/data/response/delegation_response.dart';
import 'package:mms/features/delegation/ui/widgets/add_delegation_sheet.dart';
import 'package:mms/generated/l10n.dart';

/// "You are acting as secretary until …" when someone delegated their role
/// to me (`.cmc.act3`): an amber tile, the role and end, who delegated and
/// the areas.
class ActingAsBanner extends StatelessWidget {
  const ActingAsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      builder: (context, state) {
        final acting = state.actingAs;
        if (acting == null) return const SizedBox.shrink();
        final c = context.mc;
        final until = acting.endsAt;
        final scopes = DelegationScope.fromMask(acting.scopes);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: McCard(
            roomy: true,
            edge: c.a,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const McTile(Symbols.badge_rounded, tone: McTone.a, size: McTileSize.sm),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DrawableText(
                        text: until == null
                            ? S.of(context).actingAs(acting.role.name)
                            : S.of(context).actingAsUntil(acting.role.name, until.formatDate),
                        size: 14,
                        fontWeight: FontWeight.w700,
                        color: c.ink,
                      ),
                      const SizedBox(height: 2),
                      DrawableText(text: S.of(context).delegatedBy(acting.fromName), size: 12, color: c.muted),
                      if (scopes.isNotEmpty && scopes.length < DelegationScope.values.length) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final e in scopes) McChip(e.label, tone: McTone.a, icon: Symbols.check_rounded),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Committee page section: the delegations, and "Add" for the chair /
/// secretary.
class DelegationsSection extends StatelessWidget {
  const DelegationsSection({super.key, required this.committee});

  final Committee committee;

  bool get _canDelegate => committee.member.membershipType.isLead;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DelegationsCubit, DelegationsInitial>(
      builder: (context, state) {
        final list = state.result;
        if (list.isEmpty && !_canDelegate) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const McTile(Symbols.swap_horiz_rounded, tone: McTone.s, size: McTileSize.sm),
                  const SizedBox(width: 10),
                  Flexible(
                    child: DrawableText(
                      text: S.of(context).delegations,
                      size: 16,
                      fontWeight: FontWeight.w700,
                      color: context.mc.ink,
                      maxLines: 1,
                    ),
                  ),
                  if (list.isNotEmpty) ...[const SizedBox(width: 8), McCount(list.length)],
                  const Spacer(),
                  if (_canDelegate)
                    McPillButton(
                      text: S.of(context).addDelegation,
                      icon: Symbols.add_rounded,
                      onTap: () => AddDelegationSheet.show(
                        context,
                        cubit: context.read<DelegationsCubit>(),
                        committee: committee,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              if (list.isEmpty)
                state.loading
                    ? const McSkel(height: 96, radius: 16)
                    : McCard(
                        child: McEmpty(
                          icon: Symbols.swap_horiz_rounded,
                          tone: McTone.s,
                          title: S.of(context).noDelegations,
                          text: S.of(context).noDelegationsDescription,
                        ),
                      )
              else
                for (final item in list) ...[
                  DelegationCard(item: item, revoking: state.revokingId == item.id),
                  const SizedBox(height: 10),
                ],
            ],
          ),
        );
      },
    );
  }
}

class DelegationCard extends StatelessWidget {
  const DelegationCard({super.key, required this.item, required this.revoking});

  final Delegation item;
  final bool revoking;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final faded = item.state == DelegationState.ended || item.state == DelegationState.revoked;

    return Container(
      padding: EdgeInsets.all(14.0.r),
      decoration: BoxDecoration(
        color: faded ? context.mc.bg : context.mc.surf,
        borderRadius: BorderRadius.circular(12.0.r),
        border: Border.all(
          color: item.state == DelegationState.active ? context.mc.pBright : context.mc.sub,
        ),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              StatusChip(colors: item.state.colors, label: item.state.label, glow: item.state == DelegationState.active),
              const Spacer(),
              MembershipBadge(type: item.role),
            ],
          ),
          10.0.verticalSpace,
          DrawableText(
            text: s.delegationFromTo(
              item.isFromMe ? s.you : item.fromName,
              item.isToMe ? s.you : item.toName,
            ),
            size: 15.0.sp,
            fontWeight: .w700,
            color: context.mc.ink,
            maxLines: 2,
          ),
          6.0.verticalSpace,
          Row(
            children: [
              ImageMultiType(
                url: Icons.calendar_today_outlined,
                width: 14.0.r,
                height: 14.0.r,
                color: context.mc.muted,
              ),
              6.0.horizontalSpace,
              Directionality(
                textDirection: .ltr,
                child: DrawableText(
                  text: '${item.startsAt?.formatDate ?? ''} – ${item.endsAt?.formatDate ?? ''}',
                  size: 13.0.sp,
                  color: context.mc.ink2,
                ),
              ),
            ],
          ),
          10.0.verticalSpace,
          Wrap(
            spacing: 6.0.w,
            runSpacing: 6.0.h,
            children: [
              if (item.coversAll)
                _ScopeChip(label: s.delegationAllScopes)
              else
                for (final scope in item.scopeList) _ScopeChip(label: scope.label),
            ],
          ),
          if (item.reason.isNotEmpty) ...[
            10.0.verticalSpace,
            DrawableText(text: item.reason, size: 13.0.sp, color: context.mc.muted, maxLines: 3),
          ],
          if (item.canRevoke) ...[
            12.0.verticalSpace,
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: MyButton(
                variant: .dangerSoft,
                size: .small,
                loading: revoking,
                text: s.revokeDelegation,
                onTap: () => NoteMessage.showCheckDialog(
                  context,
                  text: s.revokeDelegationTitle,
                  description: item.isToMe ? s.revokeDelegationToMe : s.revokeDelegationFromMe(item.toName),
                  textButton: s.revokeDelegation,
                  image: Icons.swap_horiz_rounded,
                  destructive: true,
                  onConfirm: () async {
                    final ok = await context.read<DelegationsCubit>().revoke(item.id);
                    if (ok && context.mounted) {
                      NoteMessage.showSuccessSnackBar(message: s.delegationRevoked, context: context);
                    }
                  },
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScopeChip extends StatelessWidget {
  const _ScopeChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 4.0.h),
      decoration: BoxDecoration(
        color: context.mc.bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: DrawableText(text: label, size: 12.0.sp, fontWeight: .w600, color: context.mc.ink2),
    );
  }
}

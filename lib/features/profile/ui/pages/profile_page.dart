import 'dart:typed_data';

import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_multi_type/circle_image_widget.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/pick_image_helper.dart';
import 'package:mms/core/widgets/mc/mc.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/ui/widgets/committee_kit.dart';
import 'package:mms/features/files/bloc/upload_file_cubit/upload_file_cubit.dart';
import 'package:mms/features/meeting_live/ui/widgets/live_view.dart' show McRing;
import 'package:mms/features/profile/bloc/update_profile_cubit/update_profile_cubit.dart';
import 'package:mms/generated/l10n.dart';

/// Profile (S12): the photo on the band (a ring fills while a new one
/// uploads), gender as a choice of two with "Save Changes" once it changes,
/// and the basic information, read only.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UpdateProfileCubit get _cubit => context.read<UpdateProfileCubit>();

  /// Gender as last saved; anything else is an unsaved change.
  GenderEnum? _saved;

  /// Share of the new photo sent (0..1) while it is being saved, else null.
  double? _photo;

  @override
  void initState() {
    super.initState();
    _saved = _cubit.state.request.gender;
  }

  bool get _edited => _cubit.state.request.gender != _saved;

  Future<void> _pickPhoto() async {
    if (_photo != null) return;
    final bytes = await PickImageHelper().pickImageBytes();
    if (bytes == null || !mounted) return;
    final file = _cubit.state.request.profileImageUrl..fileBytes = bytes;
    setState(() => _photo = 0);
    context.read<FileCubit>().uploadFile(
      request: file,
      onProgress: (sent) {
        if (mounted && _photo != null) setState(() => _photo = sent);
      },
    );
  }

  void _photoFailed() {
    setState(() {
      _photo = null;
      _cubit.state.request.profileImageUrl.fileBytes = null;
    });
  }

  void _cancel() => setState(() => _cubit.setGender = _saved);

  void _pickGender(GenderEnum g) => setState(() => _cubit.setGender = g);

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);

    return MultiBlocListener(
      listeners: [
        BlocListener<FileCubit, FileInitial>(
          listenWhen: (p, n) => p.statuses != n.statuses && (n.done || n.statuses == CubitStatuses.error),
          listener: (context, state) {
            if (state.statuses == CubitStatuses.error) return _photoFailed();
            // The file is on the server; now point the profile at it.
            setState(() => _photo = 1);
            _cubit.state.request.personalPhoto = state.result.fileName;
            _cubit.updateProfile();
          },
        ),
        BlocListener<UpdateProfileCubit, UpdateProfileInitial>(
          listenWhen: (p, n) => p.statuses != n.statuses && (n.done || n.statuses == CubitStatuses.error),
          listener: (context, state) {
            final photo = _photo != null;
            if (state.statuses == CubitStatuses.error) {
              if (photo) _photoFailed();
              return;
            }
            setState(() {
              _photo = null;
              _saved = state.request.gender;
            });
            McToast.show(
              context,
              title: photo ? s.stPhotoSaved : s.stSaved,
              tone: McTone.ok,
              icon: Symbols.check_circle_rounded,
            );
            context.read<LoggedPartyCubit>().getData(newData: true);
          },
        ),
        BlocListener<LoggedPartyCubit, LoggedPartyInitial>(
          listenWhen: (p, n) => n.done,
          listener: (context, state) {
            // Fresh details from the server; an unsaved gender stays picked.
            final gender = _cubit.state.request.gender;
            final edited = _edited;
            _cubit.setParty();
            setState(() {
              _saved = _cubit.state.request.gender;
              if (edited) _cubit.setGender = gender;
            });
          },
        ),
      ],
      child: BlocBuilder<UpdateProfileCubit, UpdateProfileInitial>(
        builder: (context, state) {
          final request = state.request;
          final name = [request.firstName, request.lastName].where((e) => (e ?? '').trim().isNotEmpty).join(' ').trim();
          final saving = state.loading && _photo == null;

          return Scaffold(
            backgroundColor: c.bg,
            bottomNavigationBar: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: _edited
                  ? _SaveBar(
                      onCancel: saving ? null : _cancel,
                      onSave: _photo != null ? null : _cubit.updateProfile,
                      saving: saving,
                    )
                  : const SizedBox(width: double.infinity),
            ),
            body: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: McHeroBand(
                    child: Column(
                      children: [
                        McHeroBar(title: s.profile),
                        const SizedBox(height: 10),
                        McRise(
                          step: 1,
                          pop: true,
                          child: _Photo(
                            image: request.profileImageUrl.getImage,
                            name: name,
                            progress: _photo,
                            onChange: _pickPhoto,
                          ),
                        ),
                        const SizedBox(height: 10),
                        McRise(
                          step: 2,
                          child: Semantics(
                            header: true,
                            child: DrawableText(
                              text: name,
                              size: 20,
                              fontWeight: FontWeight.w700,
                              color: c.heroInk,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                          ),
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          child: _photo != null || _edited
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: McGlassPill(
                                    items: [
                                      _photo != null
                                          ? (Symbols.cloud_upload_rounded, s.stSavingPhoto)
                                          : (Symbols.edit_rounded, s.stOneChange),
                                    ],
                                  ),
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    context.wide ? 24 : 16,
                    16,
                    context.wide ? 24 : 16,
                    MediaQuery.paddingOf(context).bottom + 28,
                  ),
                  // Tablet: gender beside the basic information.
                  sliver: SliverToBoxAdapter(
                    child: McTwoColumns(
                      gap: 14,
                      start: McRise(
                        step: 3,
                        child: McCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              McCardHeader(
                                title: s.gender,
                                icon: Symbols.wc_rounded,
                                divider: false,
                                action: _edited
                                    ? Padding(
                                        padding: const EdgeInsetsDirectional.only(end: 6),
                                        child: McChip(s.stNotSaved, tone: McTone.warn, icon: Symbols.edit_rounded),
                                      )
                                    : null,
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                                child: _GenderPicker(
                                  value: request.gender,
                                  onChanged: saving || _photo != null ? null : _pickGender,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      end: McRise(
                        step: 4,
                        child: McCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              McCardHeader(
                                title: s.basicInfo,
                                icon: Symbols.badge_rounded,
                                tone: McTone.a,
                                action: Padding(
                                  padding: const EdgeInsetsDirectional.only(end: 6),
                                  child: McChip(s.readOnly, tone: McTone.muted, icon: Symbols.lock_rounded),
                                ),
                              ),
                              for (final (i, (icon, label, value, ltr)) in [
                                (Symbols.person_rounded, s.firstName, request.firstName, false),
                                (Symbols.person_rounded, s.middleName, request.middleName, false),
                                (Symbols.person_rounded, s.lastName, request.lastName, false),
                                (Symbols.mail_rounded, s.email, request.email, true),
                                (Symbols.cake_rounded, s.birthday, request.dob?.formatDate, false),
                                (Symbols.location_on_rounded, s.location, request.address, false),
                              ].indexed) ...[
                                if (i > 0)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 14),
                                    child: Divider(height: 1, color: c.line),
                                  ),
                                _InfoRow(icon: icon, label: label, value: value, ltr: ltr),
                              ],
                            ],
                          ),
                        ),
                      ),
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
}

/// 96 circle with a white ring and the camera button; while a new photo is
/// saved, a ring around it fills with the share sent and shows the percent.
class _Photo extends StatelessWidget {
  const _Photo({required this.image, required this.name, required this.progress, required this.onChange});

  final dynamic image;
  final String name;
  final double? progress;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final busy = progress != null;
    final Widget photo = image is Uint8List
        ? CircleImageWidget(url: image, size: 96)
        : CommitteeAvatar(name: name, photo: image is String ? image as String : '', size: 96);

    return SizedBox(
      width: 116,
      height: 116,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          if (busy)
            TweenAnimationBuilder<double>(
              tween: Tween(end: progress),
              duration: const Duration(milliseconds: 250),
              builder: (context, v, _) => McRing(
                size: 116,
                stroke: 4,
                value: v,
                color: Colors.white,
                track: Colors.white.withValues(alpha: .22),
              ),
            ),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: busy ? .5 : .92),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: .18), offset: const Offset(0, 10), blurRadius: 22),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                photo,
                if (busy)
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withValues(alpha: .42)),
                    alignment: Alignment.center,
                    child: DrawableText(
                      text: '${((progress ?? 0) * 100).round()}%',
                      size: 17,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),
          ),
          PositionedDirectional(
            bottom: 0,
            end: 0,
            child: Semantics(
              button: true,
              label: S.of(context).changePhoto,
              child: Material(
                color: c.heroBtn,
                shape: CircleBorder(side: BorderSide(color: c.hero, width: 3)),
                elevation: 0,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: busy ? null : onChange,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: busy
                          ? McLogoLoader(size: 22, color: c.heroBtnInk)
                          : McIcon(Symbols.photo_camera_rounded, size: 21, color: c.heroBtnInk, fill: true),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Male or female, side by side (`.sg12`).
class _GenderPicker extends StatelessWidget {
  const _GenderPicker({required this.value, required this.onChanged});

  final GenderEnum? value;
  final ValueChanged<GenderEnum>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: c.sub, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final g in GenderEnum.values) ...[
            if (g.index > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                button: true,
                selected: value == g,
                inMutuallyExclusiveGroup: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onChanged == null ? null : () => onChanged!(g),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    height: 48,
                    decoration: BoxDecoration(
                      color: value == g ? c.surf : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: value == g ? c.line : Colors.transparent),
                      boxShadow: value == g ? c.shadow : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        McIcon(
                          g == GenderEnum.male ? Symbols.man_rounded : Symbols.woman_rounded,
                          size: 20,
                          color: value == g ? c.pIco : c.muted,
                          fill: value == g,
                        ),
                        const SizedBox(width: 6),
                        DrawableText(
                          text: g.name,
                          size: 14.5,
                          fontWeight: value == g ? FontWeight.w700 : FontWeight.w600,
                          color: value == g ? c.ink : c.muted,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Icon, label and the value at the end; an empty value shows "—".
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value, required this.ltr});

  final IconData icon;
  final String label;
  final String? value;
  final bool ltr;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final text = (value ?? '').trim().isEmpty ? '—' : value!.trim();
    final shown = DrawableText(
      text: text,
      size: 14.5,
      fontWeight: FontWeight.w600,
      color: c.ink,
      maxLines: 2,
      textAlign: TextAlign.end,
    );
    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          McIcon(icon, size: 19, color: c.faint),
          const SizedBox(width: 10),
          DrawableText(text: label, size: 13, fontWeight: FontWeight.w500, color: c.muted),
          const SizedBox(width: 12),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ltr ? Directionality(textDirection: TextDirection.ltr, child: shown) : shown,
            ),
          ),
        ],
      ),
    );
  }
}

/// Cancel / Save Changes, pinned at the bottom while the gender is changed.
class _SaveBar extends StatelessWidget {
  const _SaveBar({required this.onCancel, required this.onSave, required this.saving});

  final VoidCallback? onCancel;
  final VoidCallback? onSave;
  final bool saving;

  @override
  Widget build(BuildContext context) {
    final c = context.mc;
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.paddingOf(context).bottom + 12),
      decoration: BoxDecoration(
        color: c.surf,
        border: Border(top: BorderSide(color: c.line)),
        boxShadow: c.shadow,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: McPillButton(text: s.cancel, ghost: true, height: 52, onTap: onCancel, off: onCancel == null),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: McCtaButton(text: s.stSave, icon: Symbols.check_rounded, loading: saving, onTap: onSave),
          ),
        ],
      ),
    );
  }
}

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/home/ui/widgets/home_data.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/generated/l10n.dart';

/// The profile (N27): the photo, the details the organisation manages (read
/// only) and the gender, which the user can change. [pane] is the tablet's
/// settings pane (TN12): no top bar, details in two columns.
class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.party,
    required this.photo,
    required this.gender,
    required this.edited,
    required this.saving,
    required this.onPhoto,
    required this.onGender,
    required this.onSave,
    required this.onCancel,
    this.photoProgress,
    this.pane = false,
    this.onBack,
  });

  final Party party;

  /// The picked photo's bytes, or the saved one's address.
  final Object? photo;

  /// Share of the new photo sent (0..1) while it's being saved, else null.
  final double? photoProgress;
  final GenderEnum? gender;

  /// The gender isn't saved yet.
  final bool edited;
  final bool saving;
  final VoidCallback onPhoto;
  final ValueChanged<GenderEnum> onGender;
  final VoidCallback onSave;
  final VoidCallback onCancel;
  final bool pane;

  /// Leaves the page; pops it by default.
  final VoidCallback? onBack;

  bool get _busy => saving || photoProgress != null;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    final wide = pane || DsLayout.isWide(context);
    final media = MediaQuery.paddingOf(context);
    final body = Align(
      alignment: pane ? AlignmentDirectional.topStart : Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: wide ? 640 : double.infinity),
        child: ListView(
          padding: pane ? EdgeInsets.fromLTRB(32, 28 + media.top, 32, 28) : const EdgeInsets.fromLTRB(20, 12, 20, 20),
          children: [
            wide ? _photoRow(context) : Center(child: _photo(context)),
            SizedBox(height: wide ? 22 : 20),
            ..._fields(context, wide: wide),
          ],
        ),
      ),
    );
    final bar = edited ? _saveBar(context, wide: wide) : null;
    if (pane) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: body),
          ?bar,
        ],
      );
    }
    return Scaffold(
      backgroundColor: c.bg,
      appBar: DsTopBar(title: S.of(context).profile, onBack: onBack ?? () => Navigator.of(context).pop()),
      bottomNavigationBar: bar,
      body: body,
    );
  }

  // ---------------------------------------------------------------- photo --

  Widget _avatar(BuildContext context, double size) {
    final c = context.ds;
    final image = photo;
    final progress = photoProgress;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DsAvatar(
            name: party.name,
            size: size,
            image: image is Uint8List ? MemoryImage(image) : null,
            photoUrl: image is String ? image : null,
          ),
          if (progress != null) ...[
            DecoratedBox(
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withValues(alpha: .45)),
            ),
            Center(
              child: Text(
                '${(progress * 100).round()}%',
                style: DsText.rowTitle.copyWith(color: Colors.white, fontFeatures: DsText.tabular),
              ),
            ),
            CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              color: c.primary,
              backgroundColor: c.line2,
              semanticsLabel: S.of(context).stSavingPhoto,
            ),
          ],
        ],
      ),
    );
  }

  /// Phones: the photo with the camera button on its corner.
  Widget _photo(BuildContext context) {
    final c = context.ds;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _avatar(context, 96),
        PositionedDirectional(
          bottom: -2,
          end: -6,
          child: Semantics(
            button: true,
            label: S.of(context).pfPhoto,
            child: Material(
              color: c.surface,
              shape: CircleBorder(side: BorderSide(color: c.line2)),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: _busy ? null : onPhoto,
                child: SizedBox.square(
                  dimension: 40,
                  child: Center(
                    child: DsIcon.small(Symbols.photo_camera_rounded, color: _busy ? c.faint : c.ink),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Tablets: the photo, the name and the button beside it.
  Widget _photoRow(BuildContext context) {
    final c = context.ds;
    return Row(
      children: [
        _avatar(context, 88),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(party.name.trim(), style: DsText.cardTitle.copyWith(color: c.ink)),
              ),
              const SizedBox(height: 8),
              DsButton.secondary(
                label: S.of(context).pfPhoto,
                icon: Symbols.photo_camera_rounded,
                small: true,
                expand: false,
                onPressed: _busy ? null : onPhoto,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------- details --

  List<Widget> _fields(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final name = [
      party.firstName,
      party.middleName,
      party.lastName,
    ].map((e) => e.trim()).where((e) => e.isNotEmpty).join(' ');
    final mobile = [party.mobile, party.phone].map((e) => e.trim()).where((e) => e.isNotEmpty).firstOrNull ?? '';
    final dob = party.dob;
    final fields = [
      _Locked(label: s.pfName, value: name),
      _Locked(label: s.pfMobile, value: mobile, ltr: true),
      _Locked(label: s.pfEmail, value: party.email.trim(), ltr: true),
      _Locked(label: s.pfBirthday, value: dob == null ? '' : homeDate(dob, 'd MMMM yyyy', lang)),
      _Locked(label: s.pfAddress, value: party.address.trim()),
    ];
    final pick = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsLabel(s.gender),
        const SizedBox(height: 8),
        IgnorePointer(
          ignoring: _busy,
          child: DsSegmented<GenderEnum?>(
            segments: [(GenderEnum.male, s.pfMale), (GenderEnum.female, s.female)],
            value: gender,
            onChanged: (g) {
              if (g == null || g == gender) return;
              HapticFeedback.selectionClick();
              onGender(g);
            },
          ),
        ),
      ],
    );
    final note = DsInfoLine.small(icon: Symbols.lock_rounded, text: s.pfLocked);
    if (!wide) {
      return [
        pick,
        for (final f in fields) ...[const SizedBox(height: 20), f],
        const SizedBox(height: 16),
        note,
      ];
    }
    return [
      LayoutBuilder(
        builder: (context, box) {
          final two = box.maxWidth >= 440;
          final width = two ? (box.maxWidth - 16) / 2 : box.maxWidth;
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final f in [...fields.take(3), pick, ...fields.skip(3)]) SizedBox(width: width, child: f),
            ],
          );
        },
      ),
      const SizedBox(height: 22),
      note,
    ];
  }

  Widget _saveBar(BuildContext context, {required bool wide}) {
    final s = S.of(context);
    return DsBottomBar(
      padding: wide ? EdgeInsets.fromLTRB(32, 14, 32, 20 + MediaQuery.paddingOf(context).bottom) : null,
      child: LayoutBuilder(
        builder: (context, box) {
          final fill = !wide || box.maxWidth < 440;
          final cancel = DsButton.secondary(label: s.cancel, expand: fill, onPressed: saving ? null : onCancel);
          final save = DsButton(
            label: s.pfSave,
            expand: fill,
            loading: saving,
            onPressed: photoProgress != null ? null : onSave,
          );
          return Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              fill ? Expanded(flex: 2, child: cancel) : cancel,
              const SizedBox(width: 10),
              fill
                  ? Expanded(flex: 3, child: save)
                  : ConstrainedBox(constraints: const BoxConstraints(minWidth: 220), child: save),
            ],
          );
        },
      ),
    );
  }
}

/// A detail the user can't change: grey box with a lock.
class _Locked extends StatelessWidget {
  const _Locked({required this.label, required this.value, this.ltr = false});

  final String label;
  final String value;
  final bool ltr;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DsLabel(label),
          const SizedBox(height: 8),
          Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: c.seg,
              borderRadius: BorderRadius.circular(DsRadius.input),
              border: Border.all(color: c.line2),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      value.isEmpty ? '—' : value,
                      textDirection: ltr ? TextDirection.ltr : null,
                      style: DsText.body.copyWith(color: c.muted),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DsIcon.small(Symbols.lock_rounded, color: c.faint),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

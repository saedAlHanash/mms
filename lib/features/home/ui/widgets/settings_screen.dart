import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/home/ui/widgets/preference_sheets.dart';
import 'package:mms/generated/l10n.dart';

/// The parts of the settings, as the tablet's menu lists them.
enum SettingsSection { profile, language, notifications, appearance, help }

/// What the settings can do.
class SettingsActions {
  const SettingsActions({
    required this.onProfile,
    required this.onLanguage,
    required this.onAppearance,
    required this.onPickLanguage,
    required this.onPickTheme,
    required this.onPush,
    required this.onCallSupport,
    required this.onTerms,
    required this.onLogout,
    this.onVersionHold,
  });

  /// Phones: opens the profile page, and the language and appearance sheets.
  final VoidCallback onProfile;
  final VoidCallback onLanguage;
  final VoidCallback onAppearance;

  /// Tablets: picked in the pane, applied at once.
  final ValueChanged<String> onPickLanguage;
  final ValueChanged<ThemeMode> onPickTheme;

  final ValueChanged<bool> onPush;
  final VoidCallback onCallSupport;
  final VoidCallback onTerms;

  /// Logs out; the screen has asked first.
  final VoidCallback onLogout;

  /// A long press on the version (debug builds).
  final VoidCallback? onVersionHold;
}

/// The settings: one list on phones (N13), a menu beside the picked part on
/// tablets (TN12).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.name,
    required this.email,
    required this.photo,
    required this.language,
    required this.themeMode,
    required this.push,
    required this.version,
    required this.actions,
    required this.section,
    required this.onSection,
    required this.profileBuilder,
    this.pushFailed = false,
  });

  final String name;
  final String email;
  final String photo;

  /// "ar" or "en".
  final String language;
  final ThemeMode themeMode;
  final bool push;

  /// The last push change could not be saved.
  final bool pushFailed;
  final String version;
  final SettingsActions actions;

  /// Tablets: the part on show.
  final SettingsSection section;
  final ValueChanged<SettingsSection> onSection;

  /// Tablets: the profile in the pane.
  final WidgetBuilder profileBuilder;

  @override
  Widget build(BuildContext context) => DsLayout.isWide(context) ? _tablet(context) : _phone(context);

  Future<void> _askLogout(BuildContext context) async {
    final s = S.of(context);
    final ok = await showDsSheet<bool>(
      context: context,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(s.pfOutT, style: DsText.cardTitle.copyWith(color: sheet.ds.ink)),
          ),
          const SizedBox(height: 4),
          Text(s.logoutDescription, style: DsText.sub.copyWith(color: sheet.ds.muted)),
          const SizedBox(height: 16),
          DsButton.danger(label: s.pfLogout, onPressed: () => Navigator.pop(sheet, true)),
          const SizedBox(height: 10),
          DsButton.secondary(label: s.cancel, onPressed: () => Navigator.pop(sheet)),
        ],
      ),
    );
    if (ok ?? false) actions.onLogout();
  }

  Widget _version(BuildContext context, {TextAlign align = TextAlign.center}) => GestureDetector(
    onLongPress: kDebugMode ? actions.onVersionHold : null,
    child: Text(
      S.of(context).pfVersion(version),
      textDirection: TextDirection.ltr,
      textAlign: align,
      style: DsText.rowDetail.copyWith(color: context.ds.muted),
    ),
  );

  // ---------------------------------------------------------------- phone --

  Widget _phone(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return Scaffold(
      backgroundColor: c.bg,
      body: ListView(
        padding: EdgeInsets.fromLTRB(20, 24 + MediaQuery.paddingOf(context).top, 20, 24),
        children: [
          Semantics(
            header: true,
            child: Text(s.navSettings, style: DsText.screenTitle.copyWith(color: c.ink)),
          ),
          const SizedBox(height: 20),
          DsCard(
            onTap: actions.onProfile,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  DsAvatar(name: name, photoUrl: photo, size: 48),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: DsText.rowTitle.copyWith(fontSize: 16, color: c.ink)),
                        if (email.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            email,
                            textDirection: TextDirection.ltr,
                            style: DsText.rowDetail.copyWith(color: c.muted),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  DsIcon(Symbols.chevron_right_rounded, color: c.faint),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          DsSection(
            title: s.preferences,
            child: DsRowGroup(
              children: [
                _Row(
                  icon: Symbols.language_rounded,
                  label: s.language,
                  value: languageLabel(language),
                  onTap: actions.onLanguage,
                ),
                _Row(
                  icon: Symbols.notifications_rounded,
                  label: s.pfPush,
                  error: pushFailed ? s.stSaveFail : null,
                  trailing: DsSwitch(value: push, semanticLabel: s.pfPush, onChanged: actions.onPush),
                ),
                _Row(
                  icon: Symbols.contrast_rounded,
                  label: s.appearance,
                  value: themeModeLabel(s, themeMode),
                  onTap: actions.onAppearance,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          DsSection(
            title: s.help,
            child: DsRowGroup(
              children: [
                _Row(icon: Symbols.call_rounded, label: s.stCallSupport, onTap: actions.onCallSupport),
                _Row(icon: Symbols.policy_rounded, label: s.pfTerms, onTap: actions.onTerms),
              ],
            ),
          ),
          const SizedBox(height: 20),
          DsCard(
            child: _Row(
              icon: Symbols.logout_rounded,
              label: s.pfLogout,
              color: c.live,
              chevron: false,
              onTap: () => _askLogout(context),
            ),
          ),
          const SizedBox(height: 20),
          _version(context),
        ],
      ),
    );
  }

  // --------------------------------------------------------------- tablet --

  String _sectionName(S s, SettingsSection e) => switch (e) {
    SettingsSection.profile => s.profile,
    SettingsSection.language => s.language,
    SettingsSection.notifications => s.pfNotif,
    SettingsSection.appearance => s.appearance,
    SettingsSection.help => s.help,
  };

  Widget _tablet(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: c.bg,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 340,
            decoration: BoxDecoration(
              color: c.surface,
              border: BorderDirectional(end: BorderSide(color: c.line)),
            ),
            child: ListView(
              padding: EdgeInsets.fromLTRB(12, 24 + top, 12, 16),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Semantics(
                    header: true,
                    child: Text(s.navSettings, style: DsText.tabletTitle.copyWith(color: c.ink)),
                  ),
                ),
                const SizedBox(height: 12),
                for (final (e, icon, value) in [
                  (SettingsSection.profile, Symbols.person_rounded, null),
                  (SettingsSection.language, Symbols.language_rounded, languageLabel(language)),
                  (SettingsSection.notifications, Symbols.notifications_rounded, null),
                  (SettingsSection.appearance, Symbols.contrast_rounded, themeModeLabel(s, themeMode)),
                  (SettingsSection.help, Symbols.help_rounded, null),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: _menuItem(
                      context,
                      selected: e == section,
                      child: _Row(
                        icon: icon,
                        label: _sectionName(s, e),
                        value: value,
                        chevron: false,
                        compact: true,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onSection(e);
                        },
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Divider(height: 1, thickness: 1, color: c.line),
                ),
                _menuItem(
                  context,
                  child: _Row(
                    icon: Symbols.logout_rounded,
                    label: s.pfLogout,
                    color: c.live,
                    chevron: false,
                    compact: true,
                    onTap: () => _askLogout(context),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
                  child: Align(alignment: AlignmentDirectional.centerStart, child: _version(context)),
                ),
              ],
            ),
          ),
          Expanded(
            child: section == SettingsSection.profile
                ? profileBuilder(context)
                : Align(
                    alignment: AlignmentDirectional.topStart,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: section == SettingsSection.language ? 560 : 640),
                      child: ListView(
                        key: ValueKey(section),
                        padding: EdgeInsets.fromLTRB(32, 28 + top, 32, 28),
                        children: [
                          Semantics(
                            header: true,
                            child: Text(_sectionName(s, section), style: DsText.tabletTitle.copyWith(color: c.ink)),
                          ),
                          const SizedBox(height: 22),
                          ..._pane(context),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, {required Widget child, bool selected = false}) => Semantics(
    selected: selected,
    child: Material(
      color: selected ? context.ds.primarySoft : Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );

  List<Widget> _pane(BuildContext context) {
    final c = context.ds;
    final s = S.of(context);
    return switch (section) {
      SettingsSection.profile => const [],
      SettingsSection.language => [
        for (final code in const ['en', 'ar']) ...[
          DsOption(
            label: languageLabel(code),
            selected: code == language,
            onTap: () {
              if (code != language) actions.onPickLanguage(code);
            },
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 12),
        Text(s.langDatesNote, style: DsText.sub.copyWith(color: c.muted)),
      ],
      SettingsSection.notifications => [
        DsRowGroup(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.pfPush,
                          style: DsText.rowTitle.copyWith(fontWeight: FontWeight.w500, color: c.ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          pushFailed ? s.stSaveFail : s.pfPushS,
                          style: DsText.rowDetail.copyWith(color: pushFailed ? c.live : c.muted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  DsSwitch(value: push, semanticLabel: s.pfPush, onChanged: actions.onPush),
                ],
              ),
            ),
          ],
        ),
      ],
      SettingsSection.appearance => [
        LayoutBuilder(
          builder: (context, box) {
            const modes = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];
            // Too narrow for three swatches with their names.
            if (box.maxWidth < 440) {
              return Column(
                children: [
                  for (final m in modes) ...[
                    DsOption(
                      label: themeModeLabel(s, m),
                      selected: m == themeMode,
                      onTap: () {
                        if (m != themeMode) actions.onPickTheme(m);
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, m) in modes.indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(child: _look(context, m)),
                ],
              ],
            );
          },
        ),
      ],
      SettingsSection.help => [
        DsRowGroup(
          children: [
            DsListRow(icon: Symbols.call_rounded, title: s.stCallSupport, onTap: actions.onCallSupport),
            DsListRow(icon: Symbols.policy_rounded, title: s.pfTerms, onTap: actions.onTerms),
          ],
        ),
      ],
    };
  }

  /// A theme with a swatch of its background.
  Widget _look(BuildContext context, ThemeMode mode) {
    final c = context.ds;
    final s = S.of(context);
    final on = mode == themeMode;
    const light = Color(0xFFF6F7F7);
    const dark = Color(0xFF14181E);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: on,
      button: true,
      child: Material(
        color: on ? c.primarySoft : c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DsRadius.button),
          side: BorderSide(color: on ? c.primary : c.line2, width: on ? 2 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: on ? null : () => actions.onPickTheme(mode),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 84,
                  decoration: BoxDecoration(
                    color: mode == ThemeMode.dark ? dark : light,
                    gradient: mode == ThemeMode.system
                        ? const LinearGradient(colors: [light, light, dark, dark], stops: [0, .5, .5, 1])
                        : null,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: c.line2),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    DsRadio(selected: on),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        themeModeLabel(s, mode),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DsText.rowTitle.copyWith(color: c.ink),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A settings row (`.row.sm`): icon, 15/500 label, the current value.
class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    this.value,
    this.error,
    this.trailing,
    this.onTap,
    this.color,
    this.chevron = true,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final String? value;

  /// A line under the label, when the last change wasn't saved.
  final String? error;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Paints the icon and the label (log out).
  final Color? color;
  final bool chevron;

  /// The tablet menu's 12 padding.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.ds;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: compact ? 48 : 52),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16, vertical: 12),
          child: Row(
            children: [
              DsIcon(icon, color: color ?? c.muted),
              SizedBox(width: compact ? 12 : 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: DsText.body.copyWith(
                        height: 1.35,
                        fontWeight: color == null ? FontWeight.w500 : FontWeight.w600,
                        color: color ?? c.ink,
                      ),
                    ),
                    if (error != null) ...[
                      const SizedBox(height: 2),
                      Text(error!, style: DsText.rowDetail.copyWith(color: c.live)),
                    ],
                  ],
                ),
              ),
              if (value != null) ...[
                const SizedBox(width: 8),
                Text(value!, style: DsText.sub.copyWith(color: c.muted)),
              ],
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
              if (trailing == null && chevron) ...[
                const SizedBox(width: 8),
                DsIcon(Symbols.chevron_right_rounded, color: c.faint),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

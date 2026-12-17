import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/app/app_widget.dart';
import 'package:mms/core/helper/launcher_helper.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/util/shared_preferences.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/files/bloc/upload_file_cubit/upload_file_cubit.dart';
import 'package:mms/features/home/ui/pages/home_page.dart';
import 'package:mms/features/home/ui/widgets/preference_sheets.dart';
import 'package:mms/features/home/ui/widgets/settings_screen.dart';
import 'package:mms/features/notice_preferences/bloc/notice_preferences_cubit/notice_preferences_cubit.dart';
import 'package:mms/features/profile/bloc/update_profile_cubit/update_profile_cubit.dart';
import 'package:mms/features/profile/ui/pages/profile_page.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/services/app_info_service.dart';

/// Home "Settings" tab: the user's card, preferences, help and logging out.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  /// The switch's value while a push change is being saved.
  bool? _push;

  /// The last push change could not be saved.
  bool _pushFailed = false;

  Future<void> _setPush(bool value) async {
    if (_push != null) return;
    setState(() {
      _push = value;
      _pushFailed = false;
    });
    final ok = await context.read<NoticePreferencesCubit>().setPush(value);
    if (!mounted) return;
    // A failed save slides the switch back to the saved value.
    setState(() {
      _push = null;
      _pushFailed = !ok;
    });
    if (!ok) DsToast.show(context, S.of(context).stSaveFail, icon: Symbols.error_rounded);
  }

  /// Shows the preference that [change] saved.
  Future<void> _then(Future<void> change) async {
    await change;
    if (mounted) setState(() {});
  }

  /// The profile beside the menu, with its own cubits. Built only while the
  /// tab is on show, so it always starts from the saved details.
  Widget _profile(String partyId) => MultiBlocProvider(
    key: ValueKey(partyId),
    providers: [
      BlocProvider(create: (_) => sl<UpdateProfileCubit>()),
      BlocProvider(create: (_) => sl<FileCubit>()),
    ],
    child: const ProfilePage(pane: true),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
      builder: (context, me) => BlocBuilder<NoticePreferencesCubit, NoticePreferencesInitial>(
        builder: (context, notices) => ListenableBuilder(
          listenable: Listenable.merge([HomeTabs.index, HomeTabs.settingsSection]),
          builder: (context, _) {
            final party = loggedPartyOf(me);
            final saved = notices.result.groups.isEmpty
                ? AppSharedPreference.getNotificationState
                : notices.result.allPush;
            return SettingsScreen(
              name: party.name.trim(),
              email: party.email.trim(),
              photo: party.personalPhoto,
              language: AppSharedPreference.getLocal == 'ar' ? 'ar' : 'en',
              themeMode: AppSharedPreference.getThemeMode,
              push: _push ?? saved,
              pushFailed: _pushFailed,
              version: AppInfoService.appInfo.version,
              section: HomeTabs.settingsSection.value,
              onSection: (e) => HomeTabs.settingsSection.value = e,
              profileBuilder: (_) =>
                  HomeTabs.index.value == HomeTabs.settings ? _profile(party.id) : const SizedBox.shrink(),
              actions: SettingsActions(
                onProfile: () => context.pushNamed(RouteName.profile),
                onLanguage: () => _then(showLanguageSheet(context)),
                onAppearance: () => _then(showAppearanceSheet(context)),
                onPickLanguage: (code) => _then(MyApp.setLocale(context, code)),
                onPickTheme: (mode) => _then(MyApp.setThemeMode(context, mode)),
                onPush: _setPush,
                onCallSupport: () => LauncherHelper.callPhone(phone: '+966500641544'),
                onTerms: () => LauncherHelper.openPage('https://dart-quicktype.netlify.app/'),
                onLogout: AppProvider.logout,
                onVersionHold: () => context.pushNamed(RouteName.dsGallery),
              ),
            );
          },
        ),
      ),
    );
  }
}

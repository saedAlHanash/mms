import 'package:mms/features/room/ui/widgets/pip_view.dart';
import 'package:mms/features/home/ui/widgets/app_shell.dart';
import 'package:mms/core/theme/ds/ds_theme.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';

import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/committees/bloc/my_committees_cubit/my_committees_cubit.dart';
import 'package:mms/features/meetings/bloc/meetings_cubit/meetings_cubit.dart';
import 'package:mms/features/notification/bloc/notifications_cubit/notifications_cubit.dart';
import 'package:mms/features/room/bloc/my_status_cubit/my_status_cubit.dart';
import 'package:mms/features/room/bloc/room_cubit/room_cubit.dart';
import 'package:mms/features/room/bloc/user_control_cubit/user_control_cubit.dart';
import 'package:mms/generated/assets.dart';
import 'package:mms/generated/l10n.dart';
import 'package:mms/router/go_router.dart';
import 'package:mms/core/injection/injection_container.dart';
import 'package:mms/core/util/shared_preferences.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  /// Switches light/dark and remembers it (settings and the sign-in band).
  static Future<void> setThemeMode(BuildContext context, ThemeMode mode) async {
    await AppSharedPreference.cashThemeMode(mode);
    if (context.mounted) {
      context.findAncestorStateOfType<_MyAppState>()?.refresh();
    }
  }

  static Future<void> setLocale(BuildContext context, String langCode) async {
    await AppSharedPreference.cashLocal(langCode);
    if (context.mounted) {
      final state = context.findAncestorStateOfType<_MyAppState>();
      await state?.setLocale(Locale.fromSubtags(languageCode: AppSharedPreference.getLocal));
    }
  }
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    S.load(Locale(AppSharedPreference.getLocal));
    // Pushes while the app is open are handled in FirebaseService.setListener.
    setImageMultiTypeErrorImage(
      const Opacity(
        opacity: 0.3,
        child: ImageMultiType(
          url: Assets.iconsLogo,
          height: 30.0,
          width: 30.0,
        ),
      ),
    );
    super.initState();
  }

  void refresh() => setState(() {});

  Future<void> setLocale(Locale locale) async {
    AppSharedPreference.cashLocal(locale.languageCode);
    await S.load(locale);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // designSize: const Size(375, 812*3),
      // Scale factor 1: the redesign values are real px measured on a 390-wide screen.
      designSize: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
      // designSize: const Size(14440, 972),
      minTextAdapt: true,
      // splitScreenMode: true,
      builder: (context, child) {
        DrawableText.initial(selectable: false);

        return MaterialApp.router(
          routerConfig: goRouter,
          locale: Locale.fromSubtags(languageCode: AppSharedPreference.getLocal),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          builder: (_, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => sl<NotificationsCubit>()..getData()),
                BlocProvider(create: (_) => sl<MyCommitteesCubit>()..getData()),
                BlocProvider(create: (_) => sl<RoomCubit>()),
                BlocProvider(create: (_) => sl<MyStatusCubit>()),
                BlocProvider(create: (_) => sl<UserControlCubit>()),
                BlocProvider(
                  create: (_) {
                    return sl<MeetingsCubit>()
                      ..setFilterRequest(
                        FilterRequest(
                          filters: {
                            "partyId": Filter(name: 'partyId', val: AppProvider.getParty.id),
                            // "status": Filter(
                            //   name: 'status',
                            //   val: MeetingStatus.planned.index.toString(),
                            // ),
                          },
                        ),
                      )
                      ..getData();
                  },
                ),
                BlocProvider(
                  create: (_) => sl<LoggedPartyCubit>()
                    ..getData(
                      newData: true,
                    ),
                ),
              ],
              child: GestureDetector(
                onTap: () {
                  final currentFocus = FocusScope.of(context);

                  if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }
                },
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
                  // In PiP only the call video is shown; the app stays mounted underneath.
                  child: PipHost(child: AppShell(child: child!)),
                ),
              ),
            );
          },
          scrollBehavior: MyCustomScrollBehavior(),
          debugShowCheckedModeBanner: false,
          theme: buildDsTheme(Brightness.light, arabic: AppSharedPreference.getLocal == 'ar'),
          darkTheme: buildDsTheme(Brightness.dark, arabic: AppSharedPreference.getLocal == 'ar'),
          themeMode: AppSharedPreference.getThemeMode,
        );
      },
    );
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

BuildContext? get ctx => sl<GlobalKey<NavigatorState>>().currentContext;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:students_grades_platform/core/config/router/router.dart';
import 'package:students_grades_platform/core/enum/app_theme_mode.dart';
import 'package:students_grades_platform/core/providers/locale_controller.dart';
import 'package:students_grades_platform/core/providers/theme_mode_controller.dart';
import 'package:students_grades_platform/core/theme/theme.dart';
import 'package:students_grades_platform/l10n/generated/app_localizations.dart';


class UODCOM22App extends ConsumerStatefulWidget{
  const UODCOM22App({super.key});

  @override
  ConsumerState<UODCOM22App> createState() =>
      _UODCOM22AppState();
}

class _UODCOM22AppState
    extends ConsumerState<UODCOM22App> {
  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final appThemeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);
    final themeMode = switch (appThemeMode){
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.system => ThemeMode.system
    };
    final resolvedLocale = locale;
    return MaterialApp.router(
      title: 'uodcom22',
      locale: resolvedLocale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
    );
  }
}
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/enum/app_theme_mode.dart';
import 'package:students_grades_platform/core/services/shared_preferences_service.dart';

part 'theme_mode_controller.g.dart';

@riverpod
AppThemeMode initialThemeMode(Ref ref) {
  return AppThemeMode.system;
}
@riverpod
class ThemeModeController extends _$ThemeModeController {
  @override
  AppThemeMode build() {
    return ref.read(initialThemeModeProvider);
  }

  void isDarkMode (bool isDarkMode) {
    state = isDarkMode ? AppThemeMode.dark : AppThemeMode.light;
    ref.read(sharedPreferencesServiceProvider).setDarkMode(isDarkMode);
  }
}
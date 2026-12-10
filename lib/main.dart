import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:students_grades_platform/core/enum/app_theme_mode.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/providers/locale_controller.dart';
import 'package:students_grades_platform/core/providers/records_box_provider.dart';
import 'package:students_grades_platform/core/providers/selected_term_controller.dart';
import 'package:students_grades_platform/core/providers/theme_mode_controller.dart';
import 'package:students_grades_platform/core/services/shared_preferences_service.dart';
import 'package:students_grades_platform/uodcom22_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Set with `--dart-define=APP_ENV=dev` or `--dart-define=APP_ENV=production`.
const String appEnv = String.fromEnvironment(
  'APP_ENV',
  defaultValue: kReleaseMode ? 'production' : 'dev',
);

void main() async {
  await SentryFlutter.init(
    (options) {
      options.dsn =
          'https://1429ec27023a6ac52af3afc71874a92a@o4511704937463808.ingest.de.sentry.io/4511704947884112';
      options.environment = appEnv;
      final sampleRate = appEnv == 'production' ? 1.0 : 0.0;
      options.tracesSampleRate = sampleRate;
      options.profilesSampleRate = sampleRate;
    },
    appRunner: () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Hive.initFlutter();
      final Box recordsBox = await Hive.openBox('records');
      final pref = SharedPreferencesService();
      final savedLocale = await pref.getLocale();
      final initialLocale = savedLocale != null ? Locale(savedLocale) : const Locale('en');
      final isDarkMode = await pref.isDarkMode();
      late AppThemeMode savedTheme;
      if (isDarkMode == null) {
        savedTheme = AppThemeMode.system;
      } else {
        savedTheme = isDarkMode ? AppThemeMode.dark : AppThemeMode.light;
      }
      late Term term;
      final savedTerm = await pref.getTerm();
      if (savedTerm == null) {
        term = Term.first;
      } else {
        term = Term.values.firstWhere((t) => t.name == savedTerm);
      }

      await dotenv.load(fileName: 'env');
      await Supabase.initialize(
        url: dotenv.get('SUPABASE_URL'),
        publishableKey: dotenv.get('SUPABASE_PUBLISHABLE_KEY'),
        httpClient: SentryHttpClient(),
      );
      runApp(
        SentryWidget(
          child: ProviderScope(
            overrides: [
              initialThemeModeProvider.overrideWithValue(savedTheme),
              initialTermProvider.overrideWithValue(term),
              initialLocaleProvider.overrideWithValue(initialLocale),
              recordsBoxProvider.overrideWithValue(recordsBox)
            ],
            child: const UODCOM22App(),
          ),
        ),
      );
    },
  );
}

import 'dart:async';
import 'dart:ui';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:students_grades_platform/l10n/generated/app_localizations.dart';

class AuthErrorMapper {
  AuthErrorMapper._();
  static String mapErrorToMessage(Object error, Locale? locale) {
    final l10n = lookupAppLocalizations(locale ?? const Locale('ar'));
    if (error is TimeoutException) {
      return l10n.connectionTimedOut;
    } else if (error is AuthException) {
      return switch (error.code) {
        'invalid_credentials' => l10n.invalidLoginCredentials,
        _ => l10n.unexpectedError,
      };
    } else {
      return l10n.unexpectedError;
    }
  }
}

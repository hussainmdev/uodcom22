import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/services/shared_preferences_service.dart';

part 'locale_controller.g.dart';

@riverpod
Locale initialLocale(Ref ref) {
  throw UnimplementedError();
}

@riverpod
class LocaleController extends _$LocaleController {
  @override
  Locale build() => ref.read(initialLocaleProvider);

  void updateLocale(Locale locale) {
    state = locale;
    ref.read(sharedPreferencesServiceProvider).setLocale(locale.languageCode);
  }
}

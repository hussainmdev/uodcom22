import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/enum/language.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/providers/locale_controller.dart';
import 'package:students_grades_platform/core/services/shared_preferences_service.dart';
import 'package:students_grades_platform/features/settings/widgets/selection_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSelectionSheet extends ConsumerWidget {
  const LanguageSelectionSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = Language.values
        .map((language) => language == Language.ar ? context.l10n.arabic : context.l10n.english)
        .toList();
    final selectedLocale = ref.watch(localeControllerProvider);
    return SelectionBottomSheet(
      title: context.l10n.changeLanguage,
      options: options,
      selectedIndex: selectedLocale == const Locale('ar') ? 0 : 1,
      onOptionSelected: (int index) {
        final locale = index == 0 ? const Locale('ar') : const Locale('en');
        ref.read(localeControllerProvider.notifier).updateLocale(locale);
        ref.read(sharedPreferencesServiceProvider).setLocale(locale.languageCode);
      },
    );
  }
}

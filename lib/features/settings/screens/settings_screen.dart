import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:students_grades_platform/core/enum/app_route.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/providers/grades_visibility_provider.dart';
import 'package:students_grades_platform/core/providers/locale_controller.dart';
import 'package:students_grades_platform/core/providers/selected_term_controller.dart';
import 'package:students_grades_platform/core/providers/theme_mode_controller.dart';
import 'package:students_grades_platform/core/auth/providers/auth_controller.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';
import 'package:students_grades_platform/features/settings/widgets/language_selection_sheet.dart';
import 'package:students_grades_platform/features/settings/widgets/settings_container.dart';
import 'package:students_grades_platform/features/settings/widgets/settings_tile.dart';
import 'package:students_grades_platform/features/settings/widgets/term_selection_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final dividerColor = colors.outlineVariant;
    final locale = ref.watch(localeControllerProvider);
    final gradesVisibility = ref.watch(gradesVisibilityProvider);
    void changeThemeMode(bool isDarkMode) {
      ref.read(themeModeControllerProvider.notifier).isDarkMode(isDarkMode);
    }

    void navigateToChangePassword() {
      context.push(AppRoute.changePassword.path);
    }

    void toggleGradesVisibility(bool value) {
      ref.read(gradesVisibilityProvider.notifier).setVisibility(value);
    }

    final brightness = Theme.of(context).brightness;
    final term = ref.watch(selectedTermControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.settingsTitle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.small,
          horizontal: AppSpacing.large,
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _buildSectionTitle(context.l10n.generalSection),
            SettingsContainer(
              children: [
                SettingsTile(
                  icon: Icons.language,
                  title: context.l10n.languageLabel,
                  trailingText: locale.languageCode == 'en'
                      ? context.l10n.english
                      : context.l10n.arabic,
                  onTap: () => _showLanguageSelectionSheet(context, ref),
                ),
                _buildDivider(dividerColor),
                SettingsTile(
                  icon: Icons.dark_mode,
                  title: context.l10n.darkModeLabel,
                  trailing: Switch(
                    value: brightness == Brightness.dark,
                    onChanged: (bool value) {
                      changeThemeMode(value);
                    },
                  ),
                  onTap: () {
                    changeThemeMode(brightness != Brightness.dark);
                  },
                ),
                _buildDivider(dividerColor),
                SettingsTile(
                  icon: Icons.shield,
                  title: context.l10n.joinPrivateTitle,
                  onTap: () {
                    toggleGradesVisibility(!(gradesVisibility.value ?? false));
                  },
                  trailing: Switch(value: gradesVisibility.value ?? false, onChanged: gradesVisibility.value == null ? null : (value){
                    toggleGradesVisibility(value);
                  }),
                ),
                _buildDivider(dividerColor),
                SettingsTile(
                  icon: Icons.school_outlined,
                  title: context.l10n.changeCourse,
                  trailingText: term == Term.first ? context.l10n.firstOrdinal : context.l10n.secondOrdinal,
                  onTap: () => _showTermSelectionSheet(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xlarge),
            _buildSectionTitle(context.l10n.accountSection),
            SettingsContainer(
              children: [
                SettingsTile(
                  icon: Icons.lock_outline,
                  title: context.l10n.changePassword,
                  onTap: navigateToChangePassword,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xlarge),
            _buildSectionTitle(context.l10n.otherSection),
            SettingsContainer(
              children: [
                SettingsTile(icon: Icons.info_outline, title: context.l10n.aboutPlatform),
                _buildDivider(dividerColor),
                SettingsTile(
                  icon: Icons.logout,
                  title: context.l10n.logout,
                  isDestructive: true,
                  onTap: () {
                    ref.read(authControllerProvider.notifier).signOut();
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xlarge),
          ],
        ),
      ),
    );
  }

  void _showLanguageSelectionSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return LanguageSelectionSheet();
      },
    );
  }

  void _showTermSelectionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return TermSelectionSheet();
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.small,
        right: AppSpacing.small,
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildDivider(Color color) {
    return Divider(height: 1, thickness: 0.5, color: color);
  }
}

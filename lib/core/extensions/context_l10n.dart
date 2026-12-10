import 'package:flutter/widgets.dart';
import 'package:students_grades_platform/l10n/generated/app_localizations.dart';

extension ContextL10n on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}


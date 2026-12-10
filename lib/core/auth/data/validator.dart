import 'package:students_grades_platform/l10n/generated/app_localizations.dart';

class Validator {
  const Validator({required this._l10n});
  final AppLocalizations  _l10n;

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return _l10n.emailRequired;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return _l10n.passwordRequired;
    }
    if (value.length < 8) {
      return _l10n.passwordMinLength;
    }
    return null;
  }
}
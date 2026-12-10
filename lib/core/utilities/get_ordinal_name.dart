import 'package:students_grades_platform/l10n/generated/app_localizations.dart';

abstract class GetOrdinalName {
  static String getOrdinalName(int number, AppLocalizations l10n) {
    switch (number) {
      case 1:
        return l10n.firstOrdinal;
      case 2:
        return l10n.secondOrdinal;
      case 3:
        return l10n.thirdOrdinal;
      case 4:
        return l10n.fourthOrdinal;
      case 5:
        return l10n.fifthOrdinal;
      case 6:
        return l10n.sixthOrdinal;
      case 7:
        return l10n.seventhOrdinal;
      case 8:
        return l10n.eighthOrdinal;
      case 9:
        return l10n.ninthOrdinal;
      case 10:
        return l10n.tenthOrdinal;
      default:
        return number.toString();
    }
  }
}
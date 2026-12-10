// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Batch 22, College of Medicine, University of Diyala';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'Enter email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter password';

  @override
  String get loginButton => 'Log in';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get emailInvalid => 'Please enter a valid email';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Password must be at least 8 characters';

  @override
  String get connectionTimedOut => 'Connection timed out. Please try again.';

  @override
  String get invalidLoginCredentials =>
      'Invalid login credentials. Please check your email and password.';

  @override
  String get unexpectedError =>
      'An unexpected error occurred. Please try again.';

  @override
  String get chooseSubject => 'Choose subject';

  @override
  String get mustChooseSubject => 'You must choose a subject';

  @override
  String get uploadGrades => 'Upload grades';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get generalSection => 'General';

  @override
  String get languageLabel => 'Language';

  @override
  String get arabicLanguage => 'Arabic';

  @override
  String get darkModeLabel => 'Dark mode';

  @override
  String get changeCourse => 'Change course';

  @override
  String get accountSection => 'Account';

  @override
  String get changePassword => 'Change password';

  @override
  String get otherSection => 'Other';

  @override
  String get aboutPlatform => 'About the platform';

  @override
  String get logout => 'Log out';

  @override
  String get chooseCourse => 'Choose course';

  @override
  String get passwordChangedSuccess => 'Password changed successfully';

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get enterNewPasswordDescription =>
      'Enter the new password for your account.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmNewPasswordLabel => 'Confirm new password';

  @override
  String get confirmPasswordRequired => 'Please confirm the password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get subjectsTitle => 'Subjects';

  @override
  String get continuousAssessmentMissing =>
      'Continuous assessment has not been added for this subject.';

  @override
  String get subjectDataLoadError =>
      'An error occurred while loading the subject data.';

  @override
  String get noMidterms => 'No midterms.';

  @override
  String get theoryLabel => 'Theory';

  @override
  String get practicalLabel => 'Practical';

  @override
  String midtermOrdinal(String ordinal) {
    return '$ordinal midterm';
  }

  @override
  String midtermsAvg(String avg) {
    return 'Midterms average: $avg%';
  }

  @override
  String get greeting => 'Hello, ';

  @override
  String get theoryScoreLabel => 'Theory score';

  @override
  String get practicalScoreLabel => 'Practical score';

  @override
  String get finalAssessment => 'Final assessment';

  @override
  String courseLabel(String termName) {
    return '$termName course';
  }

  @override
  String get adminTitle => 'admin';

  @override
  String get others => 'Others';

  @override
  String get noItemsAvailable => 'No items available.';

  @override
  String get hello => 'Hello';

  @override
  String get subjectDetailsTabMidterms => 'Midterms';

  @override
  String get subjectDetailsTabAssessment => 'Assessment';

  @override
  String get loadingSubjectData => 'Loading subject data...';

  @override
  String get loginSuccess => 'Logged in successfully';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get joinPrivateTitle => 'Make your grades private';

  @override
  String get firstOrdinal => 'First';

  @override
  String get secondOrdinal => 'Second';

  @override
  String get thirdOrdinal => 'Third';

  @override
  String get fourthOrdinal => 'Fourth';

  @override
  String get fifthOrdinal => 'Fifth';

  @override
  String get sixthOrdinal => 'Sixth';

  @override
  String get seventhOrdinal => 'Seventh';

  @override
  String get eighthOrdinal => 'Eighth';

  @override
  String get ninthOrdinal => 'Ninth';

  @override
  String get tenthOrdinal => 'Tenth';
}

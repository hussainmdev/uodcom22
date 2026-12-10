import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Batch 22, College of Medicine, University of Diyala'**
  String get appTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMinLength;

  /// No description provided for @connectionTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Please try again.'**
  String get connectionTimedOut;

  /// No description provided for @invalidLoginCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid login credentials. Please check your email and password.'**
  String get invalidLoginCredentials;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get unexpectedError;

  /// No description provided for @chooseSubject.
  ///
  /// In en, this message translates to:
  /// **'Choose subject'**
  String get chooseSubject;

  /// No description provided for @mustChooseSubject.
  ///
  /// In en, this message translates to:
  /// **'You must choose a subject'**
  String get mustChooseSubject;

  /// No description provided for @uploadGrades.
  ///
  /// In en, this message translates to:
  /// **'Upload grades'**
  String get uploadGrades;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @generalSection.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSection;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @arabicLanguage.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabicLanguage;

  /// No description provided for @darkModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkModeLabel;

  /// No description provided for @changeCourse.
  ///
  /// In en, this message translates to:
  /// **'Change course'**
  String get changeCourse;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSection;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @otherSection.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherSection;

  /// No description provided for @aboutPlatform.
  ///
  /// In en, this message translates to:
  /// **'About the platform'**
  String get aboutPlatform;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @chooseCourse.
  ///
  /// In en, this message translates to:
  /// **'Choose course'**
  String get chooseCourse;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccess;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordTitle;

  /// No description provided for @enterNewPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the new password for your account.'**
  String get enterNewPasswordDescription;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPasswordLabel;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm the password'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @subjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subjects'**
  String get subjectsTitle;

  /// No description provided for @continuousAssessmentMissing.
  ///
  /// In en, this message translates to:
  /// **'Continuous assessment has not been added for this subject.'**
  String get continuousAssessmentMissing;

  /// No description provided for @subjectDataLoadError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading the subject data.'**
  String get subjectDataLoadError;

  /// No description provided for @noMidterms.
  ///
  /// In en, this message translates to:
  /// **'No midterms.'**
  String get noMidterms;

  /// No description provided for @theoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Theory'**
  String get theoryLabel;

  /// No description provided for @practicalLabel.
  ///
  /// In en, this message translates to:
  /// **'Practical'**
  String get practicalLabel;

  /// No description provided for @midtermOrdinal.
  ///
  /// In en, this message translates to:
  /// **'{ordinal} midterm'**
  String midtermOrdinal(String ordinal);

  /// No description provided for @midtermsAvg.
  ///
  /// In en, this message translates to:
  /// **'Midterms average: {avg}%'**
  String midtermsAvg(String avg);

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, '**
  String get greeting;

  /// No description provided for @theoryScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Theory score'**
  String get theoryScoreLabel;

  /// No description provided for @practicalScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Practical score'**
  String get practicalScoreLabel;

  /// No description provided for @finalAssessment.
  ///
  /// In en, this message translates to:
  /// **'Final assessment'**
  String get finalAssessment;

  /// No description provided for @courseLabel.
  ///
  /// In en, this message translates to:
  /// **'{termName} course'**
  String courseLabel(String termName);

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'admin'**
  String get adminTitle;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @noItemsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No items available.'**
  String get noItemsAvailable;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @subjectDetailsTabMidterms.
  ///
  /// In en, this message translates to:
  /// **'Midterms'**
  String get subjectDetailsTabMidterms;

  /// No description provided for @subjectDetailsTabAssessment.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get subjectDetailsTabAssessment;

  /// No description provided for @loadingSubjectData.
  ///
  /// In en, this message translates to:
  /// **'Loading subject data...'**
  String get loadingSubjectData;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully'**
  String get loginSuccess;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @joinPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Make your grades private'**
  String get joinPrivateTitle;

  /// No description provided for @firstOrdinal.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get firstOrdinal;

  /// No description provided for @secondOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get secondOrdinal;

  /// No description provided for @thirdOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Third'**
  String get thirdOrdinal;

  /// No description provided for @fourthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Fourth'**
  String get fourthOrdinal;

  /// No description provided for @fifthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Fifth'**
  String get fifthOrdinal;

  /// No description provided for @sixthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Sixth'**
  String get sixthOrdinal;

  /// No description provided for @seventhOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Seventh'**
  String get seventhOrdinal;

  /// No description provided for @eighthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Eighth'**
  String get eighthOrdinal;

  /// No description provided for @ninthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Ninth'**
  String get ninthOrdinal;

  /// No description provided for @tenthOrdinal.
  ///
  /// In en, this message translates to:
  /// **'Tenth'**
  String get tenthOrdinal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

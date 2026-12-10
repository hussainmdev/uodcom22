// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'دفعة 22 كلية الطب جامعة ديالى';

  @override
  String get emailLabel => 'البريد الالكتروني';

  @override
  String get emailHint => 'ادخل البريد الالكتروني';

  @override
  String get passwordLabel => 'الرقم السري';

  @override
  String get passwordHint => 'ادخل الرقم السري';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get emailRequired => 'الرجاء إدخال الايميل';

  @override
  String get emailInvalid => 'الرجاء إدخال ايميل صحيح';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordMinLength => 'كلمة المرور يجب أن تكون على الأقل 8 أحرف';

  @override
  String get connectionTimedOut =>
      'انتهت مهلة الاتصال بالخادم. يرجى المحاولة مرة أخرى.';

  @override
  String get invalidLoginCredentials =>
      'بيانات تسجيل الدخول غير صحيحة. يرجى التحقق من البريد الإلكتروني وكلمة المرور.';

  @override
  String get unexpectedError => 'حدث خطأ غير متوقع. يرجى المحاولة مرة أخرى.';

  @override
  String get chooseSubject => 'اختر المادة';

  @override
  String get mustChooseSubject => 'يجب اختيار مادة';

  @override
  String get uploadGrades => 'ارفع الدرجات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get generalSection => 'عام';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get arabicLanguage => 'العربية';

  @override
  String get darkModeLabel => 'الوضع الليلي';

  @override
  String get changeCourse => 'تغيير الكورس';

  @override
  String get accountSection => 'الحساب';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get otherSection => 'أخرى';

  @override
  String get aboutPlatform => 'حول المنصة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get chooseCourse => 'اختر الكورس';

  @override
  String get passwordChangedSuccess => 'تم تغيير كلمة المرور بنجاح';

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get enterNewPasswordDescription => 'أدخل كلمة المرور الجديدة لحسابك.';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get confirmNewPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get confirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get subjectsTitle => 'المواد';

  @override
  String get continuousAssessmentMissing => 'لم يتم اضافة السعي لهذه المادة.';

  @override
  String get subjectDataLoadError => 'حدث خطأ أثناء تحميل بيانات المادة.';

  @override
  String get noMidterms => 'لا توجد مدات.';

  @override
  String get theoryLabel => 'النظري';

  @override
  String get practicalLabel => 'العملي';

  @override
  String midtermOrdinal(String ordinal) {
    return 'المد $ordinal';
  }

  @override
  String midtermsAvg(String avg) {
    return 'متوسط المدات :  %$avg';
  }

  @override
  String get greeting => 'مرحباً، ';

  @override
  String get theoryScoreLabel => 'درجة النظري';

  @override
  String get practicalScoreLabel => 'درجة العملي';

  @override
  String get finalAssessment => 'السعي النهائي';

  @override
  String courseLabel(String termName) {
    return 'الكورس $termName';
  }

  @override
  String get adminTitle => 'مركز التحكم';

  @override
  String get others => 'أخرى';

  @override
  String get noItemsAvailable => 'لا توجد درجات متاحة.';

  @override
  String get hello => 'مرحباً';

  @override
  String get subjectDetailsTabMidterms => 'المدات';

  @override
  String get subjectDetailsTabAssessment => 'السعي';

  @override
  String get loadingSubjectData => 'جارٍ تحميل بيانات المادة...';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get joinPrivateTitle => 'اجعل درجاتك خاصة';

  @override
  String get firstOrdinal => 'الأول';

  @override
  String get secondOrdinal => 'الثاني';

  @override
  String get thirdOrdinal => 'الثالث';

  @override
  String get fourthOrdinal => 'الرابع';

  @override
  String get fifthOrdinal => 'الخامس';

  @override
  String get sixthOrdinal => 'السادس';

  @override
  String get seventhOrdinal => 'السابع';

  @override
  String get eighthOrdinal => 'الثامن';

  @override
  String get ninthOrdinal => 'التاسع';

  @override
  String get tenthOrdinal => 'العاشر';
}

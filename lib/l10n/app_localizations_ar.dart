import 'app_localizations.dart';

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تجربة الترجمة';

  @override
  String get hello => 'اهلا';

  @override
  String greetUser(String username) {
    return 'أهلاً بك، $username!';
  }

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get paddingCardTitle => 'اختبار المسافة';

  @override
  String get paddingCardBody => 'يجب أن تحتوي هذه البطاقة على مسافة إضافية في بداية السطر، أيًا كان ذلك الجانب.';

  @override
  String get openDetails => 'افتح شاشة التفاصيل';

  @override
  String get detailsTitle => 'التفاصيل';

  @override
  String get detailsBody => 'انظر إلى سهم الرجوع في الشريط العلوي. ينقلب تلقائيًا في العربية.';
}

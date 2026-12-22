// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Localization Demo';

  @override
  String get hello => 'Hello';

  @override
  String greetUser(String username) {
    return 'Welcome, $username!';
  }

  @override
  String get language => 'Language';

  @override
  String get arabic => 'Arabic';

  @override
  String get paddingCardTitle => 'Padding test';

  @override
  String get paddingCardBody =>
      'This card should have extra space at the start of the line, whichever side that is.';

  @override
  String get openDetails => 'Open details screen';

  @override
  String get detailsTitle => 'Details';

  @override
  String get detailsBody =>
      'Look at the back arrow in the top bar. It flips automatically in Arabic.';
}

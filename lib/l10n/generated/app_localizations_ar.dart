// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Deutsch Master';

  @override
  String get languageTitle => 'لغة الشرح';

  @override
  String get languageQuestion => 'بأيّ لغة تريد الشرح؟';

  @override
  String get languageNote =>
      'الألمانية هي اللغة التي تتعلّمها دائماً. يمكنك تغيير لغة الشرح لاحقاً من «حسابي».';

  @override
  String get languageChange => 'تغيير';

  @override
  String get languageInTranslation => 'قيد الترجمة (وضع المطوّر)';
}

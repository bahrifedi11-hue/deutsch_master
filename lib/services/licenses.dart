import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// السطر اللي يتعرض في «حول التطبيق» لصور المفردات.
const fluentEmojiCredit =
    'صور المفردات: Fluent Emoji © Microsoft Corporation، بترخيص MIT.';

/// اسم الترخيص في صفحة التراخيص.
const fluentEmojiPackage = 'Fluent Emoji (Microsoft)';

/// يزيد تراخيص المحتوى (موش الـ packages، هاذوما يتزادو وحدهم) لصفحة
/// التراخيص ([showLicensePage]).
void registerLicenses() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString('assets/licenses/fluent_emoji.txt');
    yield LicenseEntryWithLineBreaks(const [fluentEmojiPackage], text);
  });
}

// يكتب صفحة الخصوصية (HTML) ونسخة Google Sites من privacy_policy.md، لكل
// مجلّد في `privacyFolders`:
//
//   flutter test tool/privacy_page_test.dart
import 'dart:io';

import 'package:deutsch_master/contact.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/privacy_page.dart';

void main() => test('privacy pages', () {
  for (final folder in privacyFolders) {
    final source = File(privacySource(folder)).readAsStringSync();
    final text = File(privacyText(folder));
    final contact = text.existsSync()
        ? privacyContact(text.readAsStringSync())
        : contactEmail;
    File(privacyHtml(folder)).writeAsStringSync(buildPrivacyHtml(source));
    text.writeAsStringSync(buildPrivacyText(source, contact: contact));
  }
});

// يكتب صفحة الخصوصية (HTML) ونسخة Google Sites من privacy_policy.md:
//
//   flutter test tool/privacy_page_test.dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../test/support/privacy_page.dart';

void main() => test('privacy pages', () {
  final source = File(privacySource).readAsStringSync();
  final text = File(privacyText);
  final contact = privacyContact(text.readAsStringSync());
  File(privacyHtml).writeAsStringSync(buildPrivacyHtml(source));
  text.writeAsStringSync(buildPrivacyText(source, contact: contact));
});

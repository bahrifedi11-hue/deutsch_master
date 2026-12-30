// سياسة الخصوصية: نفس الأقسام في الثلاث لغات، والصفحات المولّدة موش قديمة.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/privacy_page.dart';

String _read(String path) =>
    File(path).readAsStringSync().replaceAll('\r\n', '\n');

void main() {
  final source = _read(privacySource);

  test('the three languages have the same sections and points', () {
    final shape = privacyShape(source);
    expect(shape, hasLength(3));
    expect(shape.toSet(), hasLength(1), reason: '$shape');
  });

  test('the web page and the text version are up to date', () {
    const run = 'flutter test tool/privacy_page_test.dart';
    expect(_read(privacyHtml) == buildPrivacyHtml(source), isTrue, reason: run);
    final text = _read(privacyText);
    expect(
      text == buildPrivacyText(source, contact: privacyContact(text)),
      isTrue,
      reason: run,
    );
  });
}

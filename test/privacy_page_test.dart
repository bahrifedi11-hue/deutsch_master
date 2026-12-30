// سياسة الخصوصية: نفس الأقسام في الثلاث لغات، والصفحات المولّدة موش قديمة.
import 'dart:io';

import 'package:deutsch_master/contact.dart';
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

  test('the contact address is the same everywhere', () {
    final email = RegExp(r'[\w.+-]+@[\w-]+\.\w+');
    // مرّة في كل لغة، وبطاقة المتجر فيها خانة وحدة.
    for (final (path, count) in [
      (privacySource, 3),
      (privacyHtml, 3),
      (privacyText, 3),
      ('docs/play_store/delete_account.html', 3),
      ('docs/play_store/listing.md', 1),
    ]) {
      final found = [for (final m in email.allMatches(_read(path))) m[0]];
      expect(found, List.filled(count, contactEmail), reason: path);
    }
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

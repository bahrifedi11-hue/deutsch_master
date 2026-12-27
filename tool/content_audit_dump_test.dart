// يكتب نصوص B1 وB2 وC1 (الألماني، والمصدر العربي مع الترجمتين) في
// build/audit/ باش تتفحص بالإملاء (hunspell) ولا تتقرا.
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/content_audit.dart';

void main() => test('dump', () {
  final fr = readTranslations(AppLanguage.french);
  final en = readTranslations(AppLanguage.english);
  Directory('build/audit').createSync(recursive: true);
  for (final level in Course.levels) {
    if (!{'B1', 'B2', 'C1'}.contains(level.code)) continue;
    File('build/audit/${level.code}_de.json').writeAsStringSync(
      jsonEncode([
        for (final l in germanLines(level))
          {'p': l.place, 'k': l.key, 't': l.text, 'w': l.isWrong},
      ]),
    );
    final strings = courseStrings([level]);
    File('build/audit/${level.code}_tr.json').writeAsStringSync(
      jsonEncode([
        for (final MapEntry(:key, :value) in strings.entries)
          {
            'k': key,
            'ar': value,
            'fr': fr.lookup(key, value),
            'en': en.lookup(key, value),
          },
      ]),
    );
  }
});

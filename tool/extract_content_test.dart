// يطلّع نصوص المحتوى (العربية، لغة المصدر) بمفاتيحها الثابتة، مرجع
// للمترجم: ملف لكل درس (نصوصو وكلماتو)، ولكل امتحان، والنصوص والمستويات.
//
//   flutter test tool/extract_content_test.dart
//
// الملفات في build/content/ar/ (ما تدخلش لـ git: تتولّد من الكود). كان
// فمّا ترجمة في assets/content/<lang>/ (نفس الأسماء)، يكتب في
// build/content/<lang>_report.txt المفاتيح الناقصة والزايدة.
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

const _encoder = JsonEncoder.withIndent('  ');

void main() {
  test('extract content strings', () {
    final all = courseStrings(Course.levels, practiceExams: ExamCatalog.all);
    final files = <String, Map<String, String>>{};
    final placed = <String>{};

    void put(String file, String key) {
      (files[file] ??= {})[key] = all[key]!;
      placed.add(key);
    }

    for (final level in Course.levels) {
      for (final lesson in level.lessons) {
        for (final key in all.keys) {
          if (key.startsWith('${lesson.id}/')) put(lesson.id, key);
        }
        for (final w in lesson.words) {
          for (final field in ['meaning', 'exampleTranslation']) {
            final key = 'word/${w.key}/$field';
            if (all.containsKey(key)) put(lesson.id, key);
          }
        }
      }
      for (final r in level.readings) {
        put('${level.code.toLowerCase()}_readings', '${r.id}/titleTranslation');
      }
    }
    for (final key in all.keys.where((k) => !placed.contains(k))) {
      final group = key.startsWith('level/') ? 'levels' : key.split('/').first;
      put(group, key);
    }
    expect(placed, all.keys.toSet(), reason: 'كل مفتاح في ملف');

    final out = Directory('build/content/ar')..createSync(recursive: true);
    for (final f in out.listSync().whereType<File>()) {
      f.deleteSync();
    }
    for (final MapEntry(:key, :value) in files.entries) {
      File('${out.path}/$key.json').writeAsStringSync(_encoder.convert(value));
    }

    final translations = Directory('assets/content');
    if (translations.existsSync()) {
      for (final lang in translations.listSync().whereType<Directory>()) {
        final have = <String>{};
        for (final f in lang.listSync().whereType<File>()) {
          final map = jsonDecode(f.readAsStringSync()) as Map<String, Object?>;
          have.addAll(map.keys);
        }
        final code = lang.uri.pathSegments.where((s) => s.isNotEmpty).last;
        final missing = all.keys.where((k) => !have.contains(k)).toList();
        final extra = have.where((k) => !all.containsKey(k)).toList();
        File('build/content/${code}_report.txt').writeAsStringSync(
          'missing ${missing.length}, extra ${extra.length}\n\n'
          '# missing\n${missing.join('\n')}\n\n# extra\n${extra.join('\n')}\n',
        );
      }
    }
    // ignore: avoid_print
    print('${all.length} strings in ${files.length} files → ${out.path}');
  });
}

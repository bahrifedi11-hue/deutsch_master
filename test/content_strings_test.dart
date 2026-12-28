import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

/// ملفات المحتوى اللي نصوصها العربية لازم تتجمع الكل.
const _contentDirs = [
  'lib/data/lessons',
  'lib/data/words',
  'lib/data/readings',
  'lib/data/exams',
  'lib/data/conversations',
  'lib/data/writing',
  'lib/data/listening',
];

/// النصوص العربية المكتوبة في الكود (السلاسل، من غير التعليقات)، كل قطعة
/// وحدها (السلاسل الملصوقة «'…' '…'» تتقسم).
Iterable<String> arabicLiterals(String source) sync* {
  final literal = RegExp(r"'((?:[^'\\\n]|\\.)*)'");
  for (final line in source.split('\n')) {
    if (line.trimLeft().startsWith('//')) continue;
    for (final m in literal.allMatches(line)) {
      final raw = m.group(1)!;
      if (!isSourceText(raw)) continue;
      yield raw
          .replaceAll(r'\n', '\n')
          .replaceAll(r"\'", "'")
          .replaceAll(r'\"', '"')
          .replaceAll(r'\$', r'$');
    }
  }
}

void main() {
  final strings = courseStrings(
    Course.levels,
    practiceExams: ExamCatalog.all,
    conversations: ConversationCatalog.all,
    writing: WritingCatalog.all,
    listening: ListeningCatalog.all,
  );

  test('المفاتيح ثابتة الشكل، والنصوص بلغة المصدر', () {
    expect(strings.length, greaterThan(9000));
    final shape = RegExp(r'^[^/\s][^\n]*/[A-Za-z]+(/\d+)?$');
    for (final MapEntry(:key, :value) in strings.entries) {
      expect(key, matches(shape), reason: key);
      expect(isSourceText(value), isTrue, reason: key);
    }
  });

  test('كل نص عربي في ملفات المحتوى عندو مفتاح', () {
    // المطابقة الكاملة أوّلاً (سريعة)، والبحث في النص الكل للباقي برك.
    final whole = strings.values.toSet();
    final collected = strings.values.join('\u0000');
    final missing = <String>[];
    for (final dir in _contentDirs) {
      for (final file in Directory(dir).listSync().whereType<File>()) {
        for (final text in arabicLiterals(file.readAsStringSync())) {
          if (whole.contains(text)) continue;
          if (!collected.contains(text)) missing.add('${file.path}: $text');
        }
      }
    }
    expect(missing, isEmpty);
  });

  test('علامات [[ ]] متوازنة في كل نص', () {
    for (final MapEntry(:key, :value) in strings.entries) {
      expect(
        '[['.allMatches(value).length,
        ']]'.allMatches(value).length,
        reason: key,
      );
    }
  });

  test('نصوص الدرس مفاتيحها تبدا بمعرّف الدرس', () {
    final lesson = Course.levels.first.lessons.first;
    final own = lessonStrings(lesson);
    expect(own, isNotEmpty);
    for (final MapEntry(:key, :value) in own.entries) {
      expect(key, startsWith('${lesson.id}/'));
      expect(strings[key], value);
    }
    expect(own['${lesson.id}/title'], lesson.title);
    final word = lesson.words.first;
    expect(strings['word/${word.key}/meaning'], word.meaning);
  });
}

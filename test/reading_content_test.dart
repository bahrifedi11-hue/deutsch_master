import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/exam_words.dart';

/// عدد نصوص القراءة في كل مستوى. من 21 لفوق (من 11 في A0): نصوص قصار متاع كل نهار
/// (`docs/daily_content_plan.md`).
const readingsPerLevel = {
  'A0': 21,
  'A1': 56,
  'A2': 70,
  'B1': 84,
  'B2': 98,
  'C1': 112,
};

String _normalize(String s) =>
    ' ${s.toLowerCase().replaceAll(RegExp(r"[^a-zäöüß0-9']+"), ' ').trim()} ';

/// نص قصير متاع كل نهار: موش داخل في ترتيب الطول.
bool _isShort(ReadingPassage r) =>
    int.parse(r.id.split('-').last) > (r.levelCode == 'A0' ? 10 : 20);

/// كيف [_normalize]، أما الحروف الكبيرة تقعد: الاسم بالألماني ديما بحرف كبير.
String _cased(String s) =>
    ' ${s.replaceAll(RegExp(r"[^a-zA-ZäöüÄÖÜß0-9']+"), ' ').trim()} ';

String _bare(String s) =>
    _normalize(s).trim().replaceFirst(RegExp('^(der|die|das) '), '');

String _casedBare(String s) =>
    _cased(s).trim().replaceFirst(RegExp('^(der|die|das) '), '');

/// أسماء الدروس اللي ما تتفتحش قبل [passage] (بقية المستوى والمستويات اللي
/// بعدو) والموجودة في النص. العبارات المسموحة (`Guten Tag!`) تتنحّى قبل،
/// والاسم اللي يتكتب كيف كلمة مسموحة (`Bitte` / `bitte`) ما يتحسبش.
/// وكذلك الفعل ولا الصفة بحرف صغير (`ruf mich an` موش `der Ruf`).
List<String> laterNounsIn(ReadingPassage passage) {
  final levels = Course.levels;
  final li = levels.indexWhere((l) => l.code == passage.levelCode);
  final lessons = levels[li].lessons;
  final last = lessons.indexWhere((l) => l.id == passage.afterLessonId);
  final allowed = <Word>[
    for (var i = 0; i < li; i++) ...levels[i].words,
    for (var i = 0; i <= last; i++) ...lessons[i].words,
  ];
  final later = <Word>[
    for (var i = last + 1; i < lessons.length; i++) ...lessons[i].words,
    for (var i = li + 1; i < levels.length; i++) ...levels[i].words,
  ];
  final allowedForms = {
    // ماضي sein، موش `die Waren`.
    'waren',
    for (final w in allowed) _bare(w.german),
    for (final w in allowed)
      if (w.plural != null) _bare(w.plural!),
    // تصريف الأفعال المسموحة (`ich reise` موش `die Reise`).
    for (final w in allowed)
      if (!w.isNoun && _bare(w.german).endsWith('en'))
        for (final end in const ['e', 'st', 't', 'et'])
          '${_bare(w.german).substring(0, _bare(w.german).length - 2)}$end',
  };
  var text = _cased('${passage.title}\n${passage.text}');
  for (final form in allowedForms.where((f) => f.contains(' '))) {
    text = text.replaceAll(RegExp(' $form ', caseSensitive: false), ' ');
  }
  return [
    for (final w in later)
      if (w.isNoun &&
          [w.german, ?w.plural]
              .where((f) => !allowedForms.contains(_bare(f)))
              .any((f) => text.contains(' ${_casedBare(f)} ')))
        w.display,
  ];
}

void main() {
  for (final level in Course.levels) {
    final expected = readingsPerLevel[level.code] ?? 0;
    group('القراءة ${level.code}', () {
      final readings = level.readings;
      final lessonIds = [for (final l in level.lessons) l.id];

      test('عدد النصوص', () {
        expect(readings, hasLength(expected));
      });

      if (expected == 0) return;

      test('المعرّفات والمستوى', () {
        final ids = {for (final r in readings) r.id};
        expect(ids, hasLength(readings.length));
        for (final r in readings) {
          expect(r.levelCode, level.code, reason: r.id);
          expect(r.id, startsWith('${level.code.toLowerCase()}-reading-'));
          expect(lessonIds, contains(r.afterLessonId), reason: r.id);
          expect(r.title.trim(), isNotEmpty);
          expect(r.titleTranslation.trim(), isNotEmpty);
        }
      });

      test('من الأسهل للأصعب: الدروس ثم الطول', () {
        for (var i = 1; i < readings.length; i++) {
          final a = readings[i - 1];
          final b = readings[i];
          expect(
            lessonIds.indexOf(b.afterLessonId),
            greaterThanOrEqualTo(lessonIds.indexOf(a.afterLessonId)),
            reason: b.id,
          );
        }
        final long = readings.where((r) => !_isShort(r)).toList();
        for (var i = 1; i < long.length; i++) {
          expect(
            long[i].wordCount,
            greaterThanOrEqualTo(long[i - 1].wordCount),
            reason:
                '${long[i].id} أقصر من ${long[i - 1].id}: '
                '${[for (final r in long) r.wordCount]}',
          );
        }
        for (final r in readings.where(_isShort)) {
          expect(r.wordCount, inInclusiveRange(50, 130), reason: r.id);
        }
        // آخر نص يجي بعد آخر درس: الكلمات الكل تتغطّى.
        expect(readings.last.afterLessonId, lessonIds.last);
      });

      test('النصوص مع بعضهم يغطّيو كلمات المستوى الكل', () {
        final missing = <String>[];
        for (var li = 0; li < level.lessons.length; li++) {
          for (final word in level.lessons[li].words) {
            final found = readings.any(
              (r) =>
                  lessonIds.indexOf(r.afterLessonId) >= li &&
                  containsWord('${r.title}\n${r.text}', word),
            );
            if (!found) missing.add('${lessonIds[li]}: ${word.german}');
          }
        }
        expect(missing, isEmpty, reason: missing.join('\n'));
      });

      test('النص ما يستعملش أسماء من دروس ما تفتحتش', () {
        final problems = [
          for (final r in readings)
            for (final n in laterNounsIn(r)) '${r.id}: $n',
        ];
        expect(problems, isEmpty, reason: problems.join('\n'));
      });

      test('أسئلة الفهم', () {
        final positions = <int>{};
        final truths = <bool>{};
        for (final r in readings) {
          expect(r.questions.length, inInclusiveRange(3, 6), reason: r.id);
          for (final q in r.questions) {
            switch (q) {
              case ReadingChoice(
                :final question,
                :final options,
                :final answer,
              ):
                expect(question.trim(), isNotEmpty);
                expect(
                  options.length,
                  inInclusiveRange(3, 4),
                  reason: question,
                );
                expect(
                  options.toSet(),
                  hasLength(options.length),
                  reason: question,
                );
                expect(answer, inInclusiveRange(0, options.length - 1));
                positions.add(answer);
              case ReadingTrueFalse(:final statement, :final answer):
                expect(statement.trim(), isNotEmpty);
                truths.add(answer);
            }
          }
        }
        expect(positions.length, greaterThan(1));
        expect(truths, {true, false});
      });
    });
  }

  test('ما فماش نص يتعاود', () {
    final texts = <String>{};
    for (final level in Course.levels) {
      for (final r in level.readings) {
        expect(texts.add(r.text), isTrue, reason: r.id);
      }
    }
  });
}

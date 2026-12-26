// يكتب عيّنة أسئلة التحدّي للمراجعة، من تمارين الدروس الموجودة:
//
//   flutter test tool/battle_sample_test.dart
//        → docs/battle_questions_sample.md
//
// الأسئلة مختارة بمفاتيحها الثابتة (`exerciseKey`)، فالنصوص والترجمات
// والتفسير يجيو من الدرس نفسو. شوف docs/conversation_section_plan.md.
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exercise_keys.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/l10n/generated/app_localizations.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/exercise_key.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

const _sample = {
  'A1': [
    'a1-03-present-irregular/exercises/0',
    'a1-05-questions/exercises/0',
    'a1-14-separable-verbs/word/aufhören/meaning',
    'a1-09-accusative/exercises/2',
    'a1-13-time/exercises/2',
    'a1-23-imperative/word/die Polizei/article',
    'a1-16-modal-verbs-1/support/12',
    'a1-32-perfect-regular/support/11',
    'a1-07-plural/word/der Anzug/translate',
    'a1-34-perfect-sein/exercises/2',
  ],
  'A2': [
    'a2-01-dative-articles/exercises/2',
    'a2-03-dative-verbs/exercises/0',
    'a2-24-health/word/der Schlaf/meaning',
    'a2-07-two-way-direction/support/7',
    'a2-13-comparative/exercises/1',
    'a2-13-comparative/word/die Landschaft/article',
    'a2-19-dass/support/6',
    'a2-22-reflexive-verbs/support/9',
    'a2-28-travel-planning/word/die Ferienwohnung/translate',
    'a2-29-travel-problems/support/5',
  ],
  'B1': [
    'b1-05-time-clauses/support/7',
    'b1-07-genitive-prepositions/support/4',
    'b1-07-genitive-prepositions/word/die Verzögerung/translate',
    'b1-16-obwohl/support/8',
    'b1-20-two-part-connectors/exercises/1',
    'b1-13-passive-modal/word/die Erlaubnis/plural',
    'b1-25-adjectives-prep/support/14',
    'b1-28-relative-prepositions/exercises/1',
    'b1-32-wishes/word/das Paradies/article',
    'b1-34-past-subjunctive/exercises/0',
  ],
  'B2': [
    'b2-01-temporal-clauses/exercises/2',
    'b2-08-lassen-sich/exercises/2',
    'b2-25-noun-verb-two/word/unter Druck stehen/translate',
    'b2-12-konjunktiv-one-past/exercises/2',
    'b2-21-nominal-causal/support/4',
    'b2-07-sein-zu/word/der Feuerlöscher/plural',
    'b2-28-generalizing-relative/exercises/2',
    'b2-43-comparisons/support/4',
    'b2-11-konjunktiv-one-present/word/der Redakteur/meaning',
    'b2-51-describing-graphs/exercises/0',
  ],
};

/// الألماني بين `[[ ]]` بالخط العريض.
String _md(String text) => text
    .replaceAllMapped(RegExp(r'\[\[(.+?)\]\]'), (m) => '**${m[1]}**')
    .replaceAll('___', r'\_\_\_')
    .replaceAll('\n', ' ');

void main() {
  test('battle questions sample', () {
    ExerciseKeys.register(Course.levels);
    final l10n = lookupAppLocalizations(const Locale('ar'));
    final byKey = <String, (String, Exercise)>{
      for (final level in Course.levels)
        for (final lesson in level.lessons)
          for (final e in [
            ...lesson.exercises,
            ...lesson.support,
            ...VocabularyExercises.practice(lesson, l10n),
          ])
            exerciseKey(e): (lesson.title, e),
    };
    final out = StringBuffer('''
# عيّنة أسئلة التحدّي للمراجعة

40 سؤالاً: 10 لكل مستوى من A1 إلى B2، كما يظهر تحدٍّ واحد. كلّها مأخوذة من تمارين الدروس الموجودة بلا تغيير. الطالب يرى السؤال والخيارات فقط، وعنده 15 ثانية؛ العلامة ✓ والتفسير يظهران بعد نهاية التحدّي.

## المطلوب من المراجع

1. هل الجواب المعلَّم ✓ هو **الوحيد** الصحيح؟
2. هل 15 ثانية كافية لقراءة السؤال والجواب؟
3. هل السؤال مناسب للمستوى، ومفهوم بلا العودة إلى الدرس؟
4. هل ثلاثة خيارات كافية، أم نضيف خياراً رابعاً؟

اكتب رقم السؤال والملاحظة، مثلاً: «A2-4: خياران صحيحان».

> هذا الملفّ يكتبه `tool/battle_sample_test.dart`. التصحيح يكون في الدرس نفسه (المصدر تحت كل سؤال)، ثم يُعاد توليد الملفّ.
''');
    for (final MapEntry(key: level, value: keys) in _sample.entries) {
      out.writeln('\n## $level');
      final random = Random(level.codeUnits.reduce((a, b) => a * 31 + b));
      final positions = [for (var i = 0; i < keys.length; i++) i % 3]
        ..shuffle(random);
      expect(keys.toSet(), hasLength(10));
      for (final (i, key) in keys.indexed) {
        expect(byKey, contains(key));
        final (title, e) = byKey[key]!;
        final (question, german, answer, wrong) = switch (e) {
          MultipleChoiceExercise() => (
            e.prompt,
            e.german,
            e.answer,
            e.distractors,
          ),
          FillBlankExercise() => (
            e.translation,
            e.sentence,
            e.answer,
            e.distractors,
          ),
          _ => throw StateError('$key: لا يُصحَّح بالاختيار'),
        };
        expect(wrong, hasLength(2), reason: key);
        expect(e.explanation, isNotNull, reason: key);
        final options = [...wrong]..insert(positions[i], answer);
        out.writeln('\n### $level-${i + 1}\n\n${_md(question)}\n');
        if (german != null) out.writeln('> ${_md(german)}\n');
        for (final (n, o) in options.indexed) {
          out.writeln('${n + 1}. ${_md(o)}${o == answer ? ' ✓' : ''}');
        }
        out.writeln('\nالتفسير: ${_md(e.explanation!)}\n');
        out.writeln('المصدر: ${_md(title)} · `$key`');
      }
    }
    File('docs/battle_questions_sample.md').writeAsStringSync('$out');
  });
}

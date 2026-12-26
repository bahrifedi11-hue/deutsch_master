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

/// مفتاح السؤال ← الخيار الرابع الغالط (التمارين فيها 3 برك)، من نفس نوع
/// الخيارات الأخرى.
const _sample = {
  'A1': {
    'a1-03-present-irregular/exercises/0': 'nehme',
    'a1-05-questions/exercises/0': 'Hast du Wörterbuch ein?',
    'a1-14-separable-verbs/word/aufhören/meaning': 'يستيقظ',
    'a1-09-accusative/exercises/2': 'Ich suche das Briefkasten.',
    'a1-13-time/exercises/2': 'in',
    'a1-20-restaurant/word/die Gabel/translate': 'die Suppe',
    'a1-16-modal-verbs-1/support/12': 'هل شربت شيئاً؟',
    'a1-32-perfect-regular/support/11': 'bezahle',
    'a1-07-plural/word/der Anzug/translate': 'der Mantel',
    'a1-34-perfect-sein/exercises/2': 'habe',
  },
  'A2': {
    'a2-01-dative-articles/exercises/2': 'Kindes',
    'a2-03-dative-verbs/exercises/0': 'das',
    'a2-24-health/word/der Schlaf/meaning': 'الألم',
    'a2-07-two-way-direction/support/7': 'sitzt',
    'a2-13-comparative/exercises/1': 'am besten',
    'a2-13-comparative/word/die Umgebung/translate': 'der Nachteil',
    'a2-19-dass/support/6': 'Es ist gut, dass recyceln du.',
    'a2-22-reflexive-verbs/support/9': 'meine',
    'a2-28-travel-planning/word/die Ferienwohnung/translate': 'das Gepäck',
    'a2-29-travel-problems/support/5': 'denn',
  },
  'B1': {
    'b1-05-time-clauses/support/7': 'während',
    'b1-07-genitive-prepositions/support/4': 'eine',
    'b1-07-genitive-prepositions/word/die Verzögerung/translate':
        'der Anschluss',
    'b1-16-obwohl/support/8': 'deshalb',
    'b1-20-two-part-connectors/exercises/1': 'zwar',
    'b1-13-passive-modal/word/die Erlaubnis/plural': 'die Erlaubnissen',
    'b1-25-adjectives-prep/support/14': 'darauf',
    'b1-28-relative-prepositions/exercises/1': 'über',
    'b1-22-verbs-prep-acc/word/die Eifersucht/translate': 'die Hochzeit',
    'b1-34-past-subjunctive/exercises/0': 'habe',
  },
  'B2': {
    'b2-01-temporal-clauses/exercises/2': 'Sooft sehe ich ihn, lacht er.',
    'b2-08-lassen-sich/exercises/2': 'essend',
    'b2-25-noun-verb-two/word/unter Druck stehen/translate': 'zur Folge haben',
    'b2-12-konjunktiv-one-past/exercises/2': 'Er sagt, er habe schlafen.',
    'b2-21-nominal-causal/support/4': 'von',
    'b2-07-sein-zu/word/der Feuerlöscher/plural': 'die Feuerlöschern',
    'b2-28-generalizing-relative/exercises/2': 'dessen',
    'b2-43-comparisons/support/4': 'deutliche',
    'b2-11-konjunktiv-one-present/word/der Redakteur/meaning': 'مترجم',
    'b2-51-describing-graphs/exercises/0': 'bis',
  },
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

40 سؤالاً: 10 لكل مستوى من A1 إلى B2، كما يظهر تحدٍّ واحد. كلّها مأخوذة من تمارين الدروس الموجودة. الخيار المعلَّم (جديد) كُتب للتحدّي، لأنّ تمارين الدروس فيها ثلاثة خيارات فقط. الطالب يرى السؤال والخيارات فقط، وعنده 15 ثانية؛ العلامة ✓ والتفسير يظهران بعد نهاية التحدّي.

## المطلوب من المراجع

1. هل الجواب المعلَّم ✓ هو **الوحيد** الصحيح؟
2. هل 15 ثانية كافية لقراءة السؤال والجواب؟
3. هل السؤال مناسب للمستوى، ومفهوم بلا العودة إلى الدرس؟
4. هل الخيار الجديد خاطئ بلا شكّ، ومن نوع الخيارات الأخرى؟

اكتب رقم السؤال والملاحظة، مثلاً: «A2-4: خياران صحيحان».

> هذا الملفّ يكتبه `tool/battle_sample_test.dart`. التصحيح يكون في الدرس نفسه (المصدر تحت كل سؤال)، ثم يُعاد توليد الملفّ.
''');
    for (final MapEntry(key: level, value: questions) in _sample.entries) {
      out.writeln('\n## $level');
      final random = Random(level.codeUnits.reduce((a, b) => a * 31 + b));
      final positions = [for (var i = 0; i < questions.length; i++) i % 4]
        ..shuffle(random);
      expect(questions, hasLength(10));
      for (final (i, key) in questions.keys.indexed) {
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
        final options = [...wrong, questions[key]!]
          ..insert(positions[i], answer);
        expect(options.toSet(), hasLength(4), reason: key);
        out.writeln('\n### $level-${i + 1}\n\n${_md(question)}\n');
        if (german != null) out.writeln('> ${_md(german)}\n');
        for (final (n, o) in options.indexed) {
          out.writeln(
            '${n + 1}. ${_md(o)}${o == answer
                ? ' ✓'
                : o == questions[key]
                ? ' (جديد)'
                : ''}',
          );
        }
        out.writeln('\nالتفسير: ${_md(e.explanation!)}\n');
        out.writeln('المصدر: ${_md(title)} · `$key`');
      }
    }
    File('docs/battle_questions_sample.md').writeAsStringSync('$out');
  });
}

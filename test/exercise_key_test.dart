import 'dart:convert';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exercise_keys.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/data/lessons/a1_hobbies.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/exercise_key.dart';
import 'package:deutsch_master/models/motivation.dart' hide exerciseKey;
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void nextDay() => testNow = testNow.add(const Duration(days: 1));

final _arabic = RegExp(r'[؀-ۿ]');
final _vocabKey = RegExp(
  r'^[a-z0-9-]+/word/.+/(meaning|article|typing|translate|plural|listening)$',
);

(LevelExam, QuestionPart, ExamQuestion) _firstExamQuestion() {
  final exam = Course.levels.first.levelExams.first;
  final part = exam.sections.whereType<GrammarSection>().first.parts.first;
  return (exam, part, part.questions.first);
}

void main() {
  setUpAll(() => ExerciseKeys.register(Course.levels));

  group('المفاتيح الثابتة', () {
    test('كل تمرين في الدروس عندو مفتاح بلاصتو، بلا نص عربي', () {
      final byKey = <String, Exercise>{};
      for (final level in Course.levels) {
        for (final lesson in level.lessons) {
          for (final e in [
            ...lesson.exercises,
            ...lesson.quiz,
            ...lesson.support,
          ]) {
            final key = exerciseKey(e);
            expect(isLegacyExerciseKey(key), isFalse, reason: key);
            expect(key, isNot(contains(_arabic)));
            expect(key, matches(RegExp(r'/(exercises|quiz|support)/\d+$')));
            // مفتاحين لتمرينين مختلفين: لا (نفس التمرين const في بلاصتين
            // ياخو نفس المفتاح).
            final other = byKey.putIfAbsent(key, () => e);
            expect(identical(other, e), isTrue, reason: key);
          }
        }
      }
    });

    test('مفتاح تمرين الدرس من البلاصة', () {
      expect(
        exerciseKey(a0Alphabet.exercises.first),
        '${a0Alphabet.id}/exercises/0',
      );
      expect(exerciseKey(a1Hobbies.quiz[2]), '${a1Hobbies.id}/quiz/2');
      expect(exerciseKey(a1Hobbies.support[4]), '${a1Hobbies.id}/support/4');
    });

    test('تمارين المفردات: المفتاح من الكلمة والنوع، نفسو في كل محاولة', () {
      for (final lesson in [a0Greetings, a1Hobbies]) {
        final legacyByKey = <String, String>{};
        for (final list in [
          VocabularyExercises.practice(lesson, arL10n),
          VocabularyExercises.quiz(lesson, 0, arL10n),
          VocabularyExercises.quiz(lesson, 1, arL10n),
          VocabularyExercises.quiz(lesson, 2, arL10n),
          VocabularyExercises.support(lesson, [lesson.words.first.key], arL10n),
        ]) {
          for (final e in list) {
            final key = exerciseKey(e);
            expect(key, matches(_vocabKey));
            expect(key, startsWith('${lesson.id}/word/${e.topic}/'));
            expect(key, isNot(contains(_arabic)));
            // نفس المفتاح = نفس التمرين (المحتوى نفسو).
            expect(
              legacyByKey.putIfAbsent(key, () => legacyExerciseKey(e)),
              legacyExerciseKey(e),
              reason: key,
            );
          }
        }
      }
    });

    test('أسئلة القواعد في الامتحانات: <examId>/<questionId>', () {
      final (exam, part, q) = _firstExamQuestion();
      expect(
        exerciseKey(ExerciseKeys.examExercise(exam, part, q)),
        '${exam.id}/${q.id}',
      );
    });

    test('تمرين موش من الكورس ياخو مفتاح من المحتوى', () {
      const e = TypingExercise(prompt: 'اكتب', answer: 'Haus');
      expect(exerciseKey(e), legacyExerciseKey(e));
    });

    test('خريطة التحويل تغطّي الدروس والمفردات والامتحانات', () {
      final map = ExerciseKeys.legacyMap(Course.levels);
      expect(map.values.where(isLegacyExerciseKey), isEmpty);
      expect(
        map[legacyExerciseKey(a0Alphabet.exercises.first)],
        '${a0Alphabet.id}/exercises/0',
      );
      final vocab = VocabularyExercises.quiz(a0Greetings, 1, arL10n).first;
      expect(map[legacyExerciseKey(vocab)], exerciseKey(vocab));
      final (exam, part, q) = _firstExamQuestion();
      final examExercise = ExerciseKeys.examExercise(exam, part, q);
      expect(map[legacyExerciseKey(examExercise)], '${exam.id}/${q.id}');
    });
  });

  group('تحويل البيانات القديمة', () {
    final grammarExercise = a1Hobbies.quiz[2];
    final vocabExercise = VocabularyExercises.quiz(
      a0Greetings,
      0,
      arL10n,
    ).first;
    final (exam, part, q) = _firstExamQuestion();
    final examExercise = ExerciseKeys.examExercise(exam, part, q);
    const unknown = MultipleChoiceExercise(
      prompt: 'سؤال تنحّى من الدرس',
      answer: 'ja',
      distractors: ['nein'],
    );
    final xpExercise = a0Alphabet.exercises.first;

    Mistake legacy(
      Exercise e,
      String lessonId, {
      bool grammar = true,
      List<String> correctDays = const [],
    }) => Mistake(
      key: legacyExerciseKey(e),
      lessonId: lessonId,
      grammar: grammar,
      exercise: e,
      addedOn: Day.parse('2026-11-20'),
      correctDays: correctDays,
    );

    Map<String, Object> saved() {
      final mistakes = [
        legacy(grammarExercise, a1Hobbies.id, correctDays: ['2026-12-02']),
        legacy(vocabExercise, a0Greetings.id, grammar: false),
        legacy(examExercise, q.lessonId!),
        legacy(unknown, a0Alphabet.id),
      ];
      return {
        'mistakes': jsonEncode({for (final m in mistakes) m.key: m.toJson()}),
        'motivation': jsonEncode(
          Motivation(
            xpKeys: {
              'ex:${legacyExerciseKey(xpExercise)}',
              'lesson:${a0Alphabet.id}',
            },
          ).toJson(),
        ),
      };
    }

    test('الأخطاء القديمة تاخو المفاتيح الجديدة بلا ما تضيع', () async {
      final c = await makeController(saved());
      final byKey = {for (final m in c.mistakes) m.key: m};
      expect(byKey.keys.toSet(), {
        '${a1Hobbies.id}/quiz/2',
        exerciseKey(vocabExercise),
        '${exam.id}/${q.id}',
        '$unmatchedLegacyKeyPrefix${legacyExerciseKey(unknown)}',
      });

      final grammarMistake = byKey['${a1Hobbies.id}/quiz/2']!;
      expect(grammarMistake.lessonId, a1Hobbies.id);
      expect(grammarMistake.grammar, isTrue);
      expect(grammarMistake.correctDays, ['2026-12-02']);
      expect(grammarMistake.addedOn, Day.parse('2026-11-20'));
      expect(
        legacyExerciseKey(grammarMistake.exercise),
        legacyExerciseKey(grammarExercise),
      );
      expect(byKey[exerciseKey(vocabExercise)]!.grammar, isFalse);

      // تتحفظ: التشغيل الجاي يلقى المفاتيح الجديدة.
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.mistakes.map((m) => m.key).toSet(), byKey.keys.toSet());
    });

    test('XP التمارين القديمة ما يتعطاش مرّة أخرى', () async {
      final c = await makeController(saved());
      await c.recordAnswer(
        a0Alphabet,
        LessonPart.grammar,
        xpExercise,
        correct: true,
      );
      expect(c.xpToday, 0);
    });

    test('الغلطة المحوّلة هي نفسها في الدرس وفي الدفتر', () async {
      final c = await makeController(saved());
      // نفس التمرين في الدرس: ما يزيدش غلطة جديدة، يرجّع العدّ.
      await c.recordAnswer(
        a1Hobbies,
        LessonPart.grammar,
        grammarExercise,
        correct: false,
      );
      expect(c.mistakes, hasLength(4));
      final key = '${a1Hobbies.id}/quiz/2';
      expect(c.mistakes.firstWhere((m) => m.key == key).correctDays, isEmpty);

      // من الدفتر: صحيح في يومين يخرّجها.
      Mistake mistake() => c.mistakes.firstWhere((m) => m.key == key);
      await c.recordMistakePractice(mistake(), correct: true);
      nextDay();
      await c.recordMistakePractice(mistake(), correct: true);
      expect(c.mistakes.map((m) => m.key), isNot(contains(key)));

      // الغلطة اللي ما لقيناش تمرينها تتمارس كيف العادة.
      final old = c.mistakes.firstWhere(
        (m) => m.key.startsWith(unmatchedLegacyKeyPrefix),
      );
      await c.recordMistakePractice(old, correct: false);
      expect(c.mistakes, hasLength(3));
    });
  });
}

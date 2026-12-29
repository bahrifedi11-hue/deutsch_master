import 'package:flutter/widgets.dart' show Locale;

import '../l10n/generated/app_localizations.dart';
import '../models/exam.dart';
import '../models/exercise.dart';
import '../models/exercise_key.dart';
import 'course.dart';
import 'vocabulary_exercises.dart';

/// المفاتيح الثابتة لتمارين الكورس (شوف `exercise_key.dart`)، وتحويل
/// المفاتيح القديمة المحفوظة.
abstract final class ExerciseKeys {
  /// المفاتيح القديمة تبنات من النص العربي (لغة المصدر).
  static final _sourceL10n = lookupAppLocalizations(const Locale('ar'));

  /// يسجّل مفاتيح تمارين الدروس الكل. تمارين المفردات تاخو مفاتيحها كي
  /// تتولّد، وأسئلة الامتحانات في [examExercise].
  static void register(List<LevelDefinition> levels) {
    for (final level in levels) {
      level.lessons.forEach(registerLessonExerciseKeys);
    }
  }

  /// سؤال قواعد من امتحان شامل، كتمرين اختيار (للدفتر)، بمفتاح
  /// `<examId>/<questionId>`.
  static Exercise examExercise(Exam exam, QuestionPart part, ExamQuestion q) {
    final exercise = switch (q) {
      ChoiceQuestion(:final question, :final options, :final answer) =>
        MultipleChoiceExercise(
          prompt: part.instruction,
          german: question,
          answer: options[answer],
          distractors: [
            for (var i = 0; i < options.length; i++)
              if (i != answer) options[i],
          ],
          optionsAreGerman: true,
        ),
      TrueFalseQuestion(:final statement, :final answer) =>
        MultipleChoiceExercise(
          prompt: part.instruction,
          german: statement,
          answer: answer ? 'richtig' : 'falsch',
          distractors: [answer ? 'falsch' : 'richtig'],
          optionsAreGerman: true,
        ),
      // في الامتحانات التدريبية برك.
      LetterQuestion() || TextQuestion() => throw ArgumentError(q.id),
    };
    assignExerciseKey(exercise, '${exam.id}/${q.id}');
    return exercise;
  }

  /// المفتاح القديم (من المحتوى) ← المفتاح الثابت، لكل تمرين في [levels]:
  /// تمارين الدروس، تمارين المفردات بكل أنواعها، وأسئلة القواعد في
  /// الامتحانات الشاملة. كي يتشابه تمرينين في المحتوى، الأول يربح.
  static Map<String, String> legacyMap(List<LevelDefinition> levels) {
    register(levels);
    final map = <String, String>{};
    void add(Exercise e) =>
        map.putIfAbsent(legacyExerciseKey(e), () => exerciseKey(e));
    for (final level in levels) {
      for (final lesson in level.lessons) {
        [
          ...lesson.exercises,
          ...lesson.quiz,
          ...lesson.support,
          ...VocabularyExercises.allVariants(lesson, _sourceL10n),
        ].forEach(add);
      }
      for (final exam in level.levelExams) {
        for (final section in exam.sections.whereType<GrammarSection>()) {
          for (final part in section.parts) {
            for (final q in part.questions) {
              add(examExercise(exam, part, q));
            }
          }
        }
      }
    }
    return map;
  }
}

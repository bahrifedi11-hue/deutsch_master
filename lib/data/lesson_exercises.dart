import '../models/exercise.dart';
import '../models/lesson.dart';
import '../models/quiz_track.dart';
import 'vocabulary_exercises.dart';

/// التمارين والاختبارات متاع جزء من درس (القواعد ولا المفردات).
abstract final class LessonExercises {
  /// أكثر عدد تمارين دعم في القواعد بين محاولتين.
  static const maxGrammarSupport = 8;

  /// تمارين التعلّم، بالتفسير.
  static List<Exercise> practice(Lesson lesson, LessonPart part) =>
      switch (part) {
        LessonPart.grammar => lesson.exercises,
        LessonPart.vocabulary => VocabularyExercises.practice(lesson),
      };

  /// أسئلة الاختبار في المحاولة رقم [attempt] (من 0).
  static List<Exercise> quiz(Lesson lesson, LessonPart part, int attempt) =>
      switch (part) {
        LessonPart.grammar => lesson.quiz,
        LessonPart.vocabulary => VocabularyExercises.quiz(lesson, attempt),
      };

  /// تمارين الدعم على النقاط [topics] اللي غلط فيها الطالب (في المفردات:
  /// الكلمات). كان قلال، تتكمّل بتمارين أخرى من الدرس.
  static List<Exercise> support(
    Lesson lesson,
    LessonPart part,
    List<String> topics,
  ) {
    if (part == LessonPart.vocabulary) {
      return VocabularyExercises.support(lesson, topics);
    }
    final result = [
      for (final e in lesson.support)
        if (topics.contains(e.topic)) e,
    ].take(maxGrammarSupport).toList();
    for (final e in lesson.support) {
      if (result.length >= VocabularyExercises.minSupport) break;
      if (!result.contains(e)) result.add(e);
    }
    return result;
  }
}

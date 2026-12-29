import 'dart:math';

import '../l10n/generated/app_localizations.dart';
import '../models/comeback.dart';
import '../models/exercise.dart';
import '../models/lesson.dart';
import '../models/quiz_track.dart';
import 'lesson_exercises.dart';

/// أسئلة امتحان الرجوع: من آخر 6 دروس في [lessons] (المكتملين، بترتيب
/// الكورس)، بالتداول بين الدروس وبين القواعد والمفردات.
List<ComebackQuestion> comebackQuestions(
  List<Lesson> lessons,
  AppLocalizations l10n,
  Random random,
) {
  const maxLessons = comebackQuestionCount ~/ 2;
  final recent = lessons.length > maxLessons
      ? lessons.sublist(lessons.length - maxLessons)
      : lessons;
  // كل درس: سؤال قواعد، سؤال مفردات، قواعد…
  final queues = [
    for (final lesson in recent)
      _alternate(lesson, [
        for (final part in LessonPart.values)
          [...LessonExercises.quiz(lesson, part, random.nextInt(1000), l10n)]
            ..shuffle(random),
      ]),
  ];
  final picked = <ComebackQuestion>[];
  for (var i = 0; picked.length < comebackQuestionCount; i++) {
    final round = [
      for (final q in queues)
        if (i < q.length) q[i],
    ];
    if (round.isEmpty) break;
    picked.addAll(round.take(comebackQuestionCount - picked.length));
  }
  return picked..shuffle(random);
}

List<ComebackQuestion> _alternate(Lesson lesson, List<List<Exercise>> parts) =>
    [
      for (var i = 0; i < parts.fold(0, (m, p) => max(m, p.length)); i++)
        for (final (p, list) in parts.indexed)
          if (i < list.length)
            ComebackQuestion(lesson, LessonPart.values[p], list[i]),
    ];

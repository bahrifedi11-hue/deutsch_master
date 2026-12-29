import 'dart:math';

import '../l10n/generated/app_localizations.dart';
import '../models/challenge.dart';
import '../models/exercise.dart';
import '../models/lesson.dart';
import 'challenges/a1_challenges.dart';
import 'challenges/a2_challenges.dart';
import 'challenges/b1_challenges.dart';
import 'challenges/b2_challenges.dart';
import 'challenges/c1_challenges.dart';
import 'course.dart';
import 'vocabulary_exercises.dart';

/// مجموعات أسئلة التحدّي: 20 لكل مستوى من A1 لـC1، 5 لكل ربع، و7 قواعد و3
/// كلمات في كل وحدة.
///
/// الأسئلة من تمارين الشرح والدعم وتمارين الكلمات برك، ما فيهاش أسئلة
/// اختبارات الدروس ولا الامتحانات الشاملة. النص والترجمة والتفسير يجيو من
/// الدرس، والملفات في `challenges/` فيها المفاتيح والخيارات المزيودة.
abstract final class ChallengeCatalog {
  static final List<ChallengeSet> all = [
    ..._sets('A1', a1Challenges),
    ..._sets('A2', a2Challenges),
    ..._sets('B1', b1Challenges),
    ..._sets('B2', b2Challenges),
    ..._sets('C1', c1Challenges),
  ];

  static List<ChallengeSet> forLevel(String levelCode) => [
    for (final s in all)
      if (s.levelCode == levelCode) s,
  ];

  static Iterable<ChallengeSet> _sets(
    String level,
    List<Map<String, List<String>>> items,
  ) => [
    for (final (i, set) in items.indexed)
      ChallengeSet(
        id: '${level.toLowerCase()}-battle-${'${i + 1}'.padLeft(2, '0')}',
        levelCode: level,
        quarter: i ~/ challengeSetsPerQuarter + 1,
        items: set,
      ),
  ];

  /// أسئلة [set] من [levels] (المحتوى بلغة الشرح)، والقوالب من [l10n].
  static List<ChallengeQuestion> questions(
    ChallengeSet set,
    List<LevelDefinition> levels,
    AppLocalizations l10n,
  ) {
    final lessons = {
      for (final level in levels)
        if (level.code == set.levelCode)
          for (final lesson in level.lessons) lesson.id: lesson,
    };
    return [
      for (final MapEntry(:key, value: added) in set.items.entries)
        _question(key, added, lessons, l10n),
    ];
  }

  static ChallengeQuestion _question(
    String key,
    List<String> added,
    Map<String, Lesson> lessons,
    AppLocalizations l10n,
  ) {
    final parts = key.split('/');
    final lesson = lessons[parts.first]!;
    final exercise = switch (parts[1]) {
      'exercises' => _withOption(lesson.exercises[int.parse(parts[2])], added),
      'support' => _withOption(lesson.support[int.parse(parts[2])], added),
      'word' => VocabularyExercises.challenge(
        lesson,
        wordKey: parts[2],
        kind: parts[3],
        wrong: added,
        l10n: l10n,
      ),
      _ => throw ArgumentError.value(key, 'key'),
    };
    final (answer, wrong) = _choices(exercise);
    final at = _stableHash(key) % (wrong.length + 1);
    return ChallengeQuestion(
      key: key,
      exercise: exercise,
      // الخيارات الغالطة مخلّطة زادة: الجديد ما يجيش ديما الأخير.
      options: [...wrong]
        ..shuffle(Random(_stableHash(key)))
        ..insert(at, answer),
      answerIndex: at,
    );
  }

  static (String, List<String>) _choices(Exercise e) => switch (e) {
    MultipleChoiceExercise(:final answer, :final distractors) ||
    FillBlankExercise(
      :final answer,
      :final distractors,
    ) => (answer, distractors),
    _ => throw ArgumentError('سؤال التحدّي اختيار أو فراغ فقط'),
  };

  /// نفس التمرين، مع الخيارات المزيودة [added]: خيار رابع واحد. ولا ثلاثة
  /// يعوّضو خيارات الدرس الغالطة: الترجمة ما تظهرش وقت اللعب، وبلاها خيار
  /// الدرس ينجم يولّي صحيح هو زادة (sollte / soll).
  static List<String> _wrong(List<String> lesson, List<String> added) =>
      added.length == challengeOptionCount - 1 ? added : [...lesson, ...added];

  static Exercise _withOption(Exercise e, List<String> added) => switch (e) {
    MultipleChoiceExercise() => MultipleChoiceExercise(
      prompt: e.prompt,
      german: e.german,
      answer: e.answer,
      distractors: _wrong(e.distractors, added),
      optionsAreGerman: e.optionsAreGerman,
      explanation: e.explanation,
      topic: e.topic,
    ),
    FillBlankExercise() => FillBlankExercise(
      sentence: e.sentence,
      translation: e.translation,
      answer: e.answer,
      distractors: _wrong(e.distractors, added),
      explanation: e.explanation,
      topic: e.topic,
    ),
    _ => throw ArgumentError('سؤال التحدّي اختيار أو فراغ فقط'),
  };

  /// ثابت بين الأجهزة (String.hashCode موش مضمون).
  static int _stableHash(String text) =>
      text.codeUnits.fold(17, (h, c) => (h * 31 + c) & 0x7fffffff) >> 3;
}

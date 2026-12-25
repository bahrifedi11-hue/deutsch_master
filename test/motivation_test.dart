import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const grammar = LessonPart.grammar;
const vocabulary = LessonPart.vocabulary;

Future<void> completeLesson(ProgressController c, Lesson lesson) async {
  await c.recordStudy(lesson, grammar);
  await c.recordQuizAttempt(
    lesson,
    grammar,
    QuizResult(correct: 5, total: 5, passPercent: grammar.passPercent),
  );
  await c.recordStudy(lesson, vocabulary);
  await c.recordQuizAttempt(
    lesson,
    vocabulary,
    QuizResult(correct: 10, total: 10, passPercent: vocabulary.passPercent),
  );
}

void nextDay() => testNow = testNow.add(const Duration(days: 1));

const plan = StudyPlan(
  goal: StudyGoal.learning,
  dailyMinutes: 20,
  days: {1, 2, 3, 4, 5}, // الاثنين حتى الجمعة
  hour: 18,
  minute: 0,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Motivation', () {
    final day = Day(2026, 12, 3);

    test('XP مرّة وحدة لكل عنصر، و300 في النهار على الأكثر', () {
      final m = Motivation();
      expect(m.award('lesson:a', Xp.lesson, day), 20);
      expect(m.award('lesson:a', Xp.lesson, day), 0);
      for (var i = 0; i < 3; i++) {
        m.award('exam:$i', Xp.levelExam, day);
      }
      expect(m.xpOn(day), Xp.dailyCap);
      // العنصر اللي ما خذاش حتى نقطة ينجم ياخذ غدوة.
      expect(m.award('exam:3', Xp.levelExam, day), 0);
      expect(m.award('exam:3', Xp.levelExam, day.addDays(1)), 100);
      expect(m.totalXp, 400);

      final back = Motivation.fromJson(m.toJson());
      expect(back.totalXp, 400);
      expect(back.award('lesson:a', 20, day.addDays(2)), 0);
    });

    test('السلسلة: الأيام المتتالية، واليوم ما يقطعهاش قبل ما يفوت', () {
      final m = Motivation();
      expect(m.streak(day), 0);
      for (var i = 3; i >= 1; i--) {
        m.markActive(day.addDays(-i));
      }
      expect(m.streak(day), 3, reason: 'اليوم مازال ما تعلّمش');
      m.markActive(day);
      expect(m.streak(day), 4);
      expect(m.streak(day.addDays(2)), 0, reason: 'فات نهار بلا نشاط');
    });

    test('الأسبوع يبدا الاثنين', () {
      expect(weekStart(Day(2026, 12, 7)), Day(2026, 12, 7)); // اثنين
      expect(weekStart(Day(2026, 12, 6)), Day(2026, 11, 30)); // أحد
      expect(weekStart(Day(2027, 1, 1)), Day(2026, 12, 28)); // عام جديد
    });

    test('التمارين تتحفظ وتتقرا بأنواعها', () {
      const exercises = <Exercise>[
        MultipleChoiceExercise(
          prompt: 'p',
          german: 'g',
          answer: 'a',
          distractors: ['b'],
          optionsAreGerman: true,
          explanation: 'e',
          topic: 't',
        ),
        FillBlankExercise(
          sentence: 'Ich ___ Anna.',
          translation: 'أنا آنا.',
          answer: 'bin',
          distractors: ['bist'],
        ),
        WordOrderExercise(sentence: 'Ich bin Anna.', translation: 'x'),
        TypingExercise(prompt: 'اكتب', answer: 'Haus'),
        ListeningExercise(audio: 'Hallo', answer: 'Hallo', distractors: ['Ja']),
      ];
      for (final e in exercises) {
        final back = exerciseFromJson(exerciseToJson(e));
        expect(back.runtimeType, e.runtimeType);
        expect(exerciseKey(back), exerciseKey(e));
        expect(back.explanation, e.explanation);
        expect(back.topic, e.topic);
      }
    });
  });

  group('ProgressController', () {
    final exercise = a0Alphabet.exercises.first;

    test('XP: تمرين 5 مرّة وحدة، اختبار 30، درس 20', () async {
      final c = await makeController();
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      expect(c.xpToday, Xp.exercise);
      // سؤال اختبار صحيح ما يعطيش XP وحدو.
      await c.recordAnswer(
        a0Alphabet,
        grammar,
        a0Alphabet.quiz.first,
        correct: true,
        practice: false,
      );
      expect(c.xpToday, 5);
      await completeLesson(c, a0Alphabet);
      expect(c.xpToday, 5 + 2 * Xp.quiz + Xp.lesson);
      // نفس الدرس من جديد ما يعطي شي.
      await completeLesson(c, a0Alphabet);
      expect(c.xpToday, 85);
      expect(c.totalXp, 85);
    });

    test('المراجعة 15 مرّة في النهار، والنص الناجح 40', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      final base = c.xpToday;
      final words = a0Alphabet.words;
      await c.recordWordReview(words[0], remembered: true);
      await c.recordWordReview(words[1], remembered: false);
      expect(c.xpToday, base + Xp.review);

      final passage = Course.levels.first.readings.first;
      await c.recordReading(
        passage,
        const ReadingResult(quizPercent: 50, readAloudSkipped: true),
      );
      expect(c.xpToday, base + Xp.review);
      await c.recordReading(
        passage,
        const ReadingResult(quizPercent: 100, readAloudPercent: 95),
      );
      expect(c.xpToday, base + Xp.review + Xp.reading);
      expect(c.achievedOn(c.achievements[5]), isNotNull); // أول نص
    });

    test('السلسلة: النشاط الحقيقي برك', () async {
      final c = await makeController();
      expect(c.streak, 0);
      expect(c.activeToday, isFalse);
      await c.recordStudy(a0Alphabet, grammar);
      expect(c.streak, 1);
      nextDay();
      expect(c.streak, 1);
      expect(c.activeToday, isFalse);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      expect(c.streak, 2);
      nextDay();
      nextDay();
      expect(c.streak, 0);
    });

    test('الشارات: أول درس وسلسلة 7 أيام', () async {
      final c = await makeController();
      Achievement badge(String id) =>
          c.achievements.firstWhere((b) => b.id == id);
      expect(c.earnedBadgeCount, 0);
      await completeLesson(c, a0Alphabet);
      expect(c.achievedOn(badge('first-lesson')), Day.of(testNow));
      for (var i = 0; i < 6; i++) {
        nextDay();
        await c.recordStudy(a0Greetings, grammar);
      }
      expect(c.streak, 7);
      expect(c.achievedOn(badge('streak-7')), isNotNull);
      expect(c.achievedOn(badge('streak-30')), isNull);
      expect(c.achievements.map((b) => b.id), contains('level-A0'));

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.earnedBadgeCount, c.earnedBadgeCount);
    });

    test('دفتر الأخطاء: يخرج بعد صحيح في يومين مختلفين', () async {
      final c = await makeController();
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      expect(c.mistakes, hasLength(1));
      final mistake = c.mistakes.single;
      expect(mistake.lessonId, a0Alphabet.id);
      expect(c.mistakeLesson(mistake), a0Alphabet);

      await c.recordMistakePractice(mistake, correct: true);
      await c.recordMistakePractice(c.mistakes.single, correct: true);
      expect(c.mistakes, hasLength(1), reason: 'نفس النهار');
      nextDay();
      // الغلطة ترجّع العدّ.
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      expect(c.mistakes.single.correctDays, hasLength(1));
      nextDay();
      await c.recordMistakePractice(c.mistakes.single, correct: true);
      expect(c.mistakes, isEmpty);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.mistakes, isEmpty);
    });

    test('تقرير الأسبوع: الدروس، الكلمات، XP، أضعف مهارة', () async {
      final c = await makeController(); // الخميس 3/12
      await completeLesson(c, a0Alphabet);
      for (var i = 0; i < 6; i++) {
        await c.recordAnswer(
          a0Alphabet,
          vocabulary,
          MultipleChoiceExercise(
            prompt: 'سؤال $i',
            answer: 'a',
            distractors: const ['b'],
          ),
          correct: i == 0,
        );
      }
      for (var i = 0; i < 5; i++) {
        await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      }
      // الدرس يتحسب في نهارو، والتقرير من الاثنين لليوم.
      final r = c.weeklyReport;
      expect(r.from, Day(2026, 11, 30));
      expect(r.to, Day(2026, 12, 3));
      expect(r.lessons, 1);
      expect(r.words, a0Alphabet.words.length);
      expect(r.xp, c.totalXp);
      expect(r.activeDays, 1);
      expect(r.weakestSkill, Skill.vocabulary);

      testNow = DateTime(2026, 12, 6, 23); // الأحد: نفس الأسبوع
      expect(c.weeklyReport.lessons, 1);
      testNow = DateTime(2026, 12, 7, 1); // الاثنين: من الصفر
      expect(c.weeklyReport.isEmpty, isTrue);
      expect(c.weeklyReport.from, Day(2026, 12, 7));
    });

    test('التذكيرات تتعاود جدولتها مع الخطة والنشاط', () async {
      final c = await makeController(); // الخميس 3/12، 12:00
      final scheduler = NoReminders();
      c.reminders = scheduler;
      await c.saveStudyPlan(plan);
      final today = scheduler.last.where(
        (r) => Day.of(r.at) == Day.of(testNow),
      );
      expect(today, hasLength(2));
      expect(today.first.body, contains(a0Alphabet.title));

      await c.recordStudy(a0Alphabet, grammar);
      await Future<void>.delayed(Duration.zero);
      expect(
        scheduler.last.where((r) => Day.of(r.at) == Day.of(testNow)),
        isEmpty,
      );
    });
  });

  group('planReminders', () {
    // الخميس 3/12 الساعة 12.
    final now = DateTime(2026, 12, 3, 12);

    List<PlannedReminder> plan0({
      bool activeToday = false,
      int streak = 0,
      DateTime? at,
    }) => planReminders(
      l10n: arL10n,
      plan: plan,
      now: at ?? now,
      activeToday: activeToday,
      streak: streak,
      waitingToday: 'ينتظرك درس «اليوم».',
      waitingLater: 'ينتظرك درس «غداً».',
    );

    test('في وقت الدراسة وبعد ساعتين، أيام الدراسة برك', () {
      final r = plan0();
      expect(r[0].at, DateTime(2026, 12, 3, 18));
      expect(r[1].at, DateTime(2026, 12, 3, 20));
      expect(r[0].body, 'ينتظرك درس «اليوم».');
      expect(r[2].body, 'ينتظرك درس «غداً».');
      // السبت والأحد بلا تذكيرات.
      expect(r.where((x) => x.at.weekday >= 6), isEmpty);
      // الخميس، الجمعة، والاثنين حتى الأربعاء: يومين × 5.
      expect(r, hasLength(10));
    });

    test('النشاط اليوم يلغي تذكيرات اليوم، والوقت اللي فات ما يتجدولش', () {
      expect(plan0(activeToday: true).where((x) => x.at.day == 3), isEmpty);
      final evening = plan0(at: DateTime(2026, 12, 3, 19));
      expect(evening.first.at, DateTime(2026, 12, 3, 20));
    });

    test('السلسلة: تذكير ثالث، 3 في النهار على الأكثر', () {
      final r = plan0(streak: 5);
      final today = r.where((x) => x.at.day == 3).toList();
      expect(today, hasLength(3));
      expect(today.last.at, DateTime(2026, 12, 3, 21));
      expect(today.last.body, contains('5'));

      final tomorrow = plan0(
        activeToday: true,
        streak: 5,
      ).where((x) => x.at.day == 4).toList();
      expect(tomorrow, hasLength(3));
      expect(tomorrow.last.title, 'سلسلتك في خطر');

      final counts = <int, int>{};
      for (final x in r) {
        counts[x.at.day] = (counts[x.at.day] ?? 0) + 1;
      }
      expect(counts.values.every((n) => n <= 3), isTrue);
      final ids = r.map((x) => x.id).toSet();
      expect(ids, hasLength(r.length));
    });
  });

  group('الواجهة', () {
    testWidgets('الرئيسية: السلسلة وXP', (tester) async {
      final c = await pumpApp(tester);
      expect(find.byKey(const ValueKey('home-streak')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-xp')), findsOneWidget);
      await c.recordAnswer(
        a0Alphabet,
        grammar,
        a0Alphabet.exercises.first,
        correct: true,
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('home-xp')),
          matching: find.text('5'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('«حسابي»: التقرير والشارات ودفتر الأخطاء', (tester) async {
      final c = await pumpApp(tester);
      final exercise = a0Alphabet.exercises.firstWhere(
        (e) => e is MultipleChoiceExercise,
      );
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('weekly-report')), findsOneWidget);
      expect(find.byKey(const ValueKey('badges')), findsOneWidget);

      await scrollTo(tester, find.byKey(const ValueKey('mistakes-tile')));
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-tile')));
      expect(
        find.byKey(ValueKey('mistakes-lesson-${a0Alphabet.id}')),
        findsOneWidget,
      );
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-practice')));
      await answerCurrent(tester, correctly: true);
      expect(find.byKey(const ValueKey('mistakes-summary')), findsOneWidget);
      expect(c.mistakes.single.correctDays, hasLength(1));
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-done')));
      expect(find.byKey(const ValueKey('mistakes-practice')), findsOneWidget);
    });
  });
}

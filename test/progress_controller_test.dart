import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_colors.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/data/lessons/a0_introductions.dart';
import 'package:deutsch_master/data/lessons/a0_numbers.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/level.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

const grammar = LessonPart.grammar;
const vocabulary = LessonPart.vocabulary;

QuizResult grammarResult(int correct) =>
    QuizResult(correct: correct, total: 5, passPercent: grammar.passPercent);

QuizResult vocabResult(int correct) => QuizResult(
  correct: correct,
  total: 10,
  passPercent: vocabulary.passPercent,
);

/// يكمّل الدرس بالقواعد الجديدة: شرح، اختبار قواعد، كلمات، اختبار مفردات.
Future<void> completeLesson(ProgressController c, Lesson lesson) async {
  await c.recordStudy(lesson, grammar);
  await c.recordQuizAttempt(lesson, grammar, grammarResult(5));
  await c.recordStudy(lesson, vocabulary);
  await c.recordQuizAttempt(lesson, vocabulary, vocabResult(10));
}

/// «الدروس 35/35 · الامتحانات 3/10» كيف خريطة المستويات.
String counts(Level l) => arL10n.levelCounts(
  l.completedLessons,
  l.totalLessons,
  l.passedExams,
  l.totalExams,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('فتح الدروس', () {
    test('طالب جديد: الدرس الأول مفتوح والبقية مقفولين', () async {
      final c = await makeController();
      expect(c.statusOf(a0Alphabet), LessonStatus.unlocked);
      expect(c.statusOf(a0Greetings), LessonStatus.locked);
      expect(c.statusOf(a0Introductions), LessonStatus.locked);
      expect(c.nextLesson!.lesson.id, a0Alphabet.id);
      expect(c.levels.first.progress, 0);
      expect(c.levels.first.isUnlocked, isTrue);
      expect(c.levels[1].isUnlocked, isFalse);
    });

    test('اختبار القواعد يتفتح بعد الشرح والتمارين برك', () async {
      final c = await makeController();
      expect(c.track(a0Alphabet, grammar).canTakeQuiz, isFalse);
      await c.recordStudy(a0Alphabet, grammar);
      expect(c.track(a0Alphabet, grammar).canTakeQuiz, isTrue);
      expect(c.track(a0Alphabet, grammar).attemptsLeft, 3);
    });

    test('النجاح في القواعد برك ما يكمّلش الدرس', () async {
      final c = await makeController();
      await c.recordStudy(a0Alphabet, grammar);
      await c.recordQuizAttempt(a0Alphabet, grammar, grammarResult(4));
      expect(c.track(a0Alphabet, grammar).passed, isTrue);
      expect(c.isCompleted(a0Alphabet), isFalse);
      expect(c.statusOf(a0Greetings), LessonStatus.locked);
    });

    test(
      'القواعد ≥80% والمفردات ≥70% يكمّلو الدرس ويفتحو اللي بعدو، ويتحفظ',
      () async {
        final c = await makeController();
        await c.recordStudy(a0Alphabet, grammar);
        await c.recordQuizAttempt(a0Alphabet, grammar, grammarResult(4));
        await c.recordStudy(a0Alphabet, vocabulary);
        await c.recordQuizAttempt(a0Alphabet, vocabulary, vocabResult(7));

        expect(c.isCompleted(a0Alphabet), isTrue);
        expect(c.statusOf(a0Greetings), LessonStatus.unlocked);
        expect(c.bestScore(a0Alphabet), 80);
        expect(c.levels.first.progressPercent, 10);

        // تحميل جديد من نفس التخزين (كأن التطبيق تسكّر وتحل).
        final reloaded = await ProgressController.load(clock: testClock);
        expect(reloaded.statusOf(a0Alphabet), LessonStatus.completed);
        expect(reloaded.statusOf(a0Greetings), LessonStatus.unlocked);
        expect(reloaded.track(a0Alphabet, vocabulary).bestPercent, 70);
      },
    );

    test('أقل من 80% في القواعد ولا أقل من 70% في المفردات = رسوب', () {
      expect(grammarResult(4).passed, isTrue);
      expect(grammarResult(3).passed, isFalse);
      expect(vocabResult(7).passed, isTrue);
      expect(vocabResult(6).passed, isFalse);
    });

    test('الدروس اللي كملت قبل القاعدة الجديدة تقعد مكتملة', () async {
      final c = await makeController({
        'progress.completed_lessons': [a0Alphabet.id, a0Greetings.id],
        'progress.best_score.${a0Alphabet.id}': 100,
      });
      expect(c.statusOf(a0Alphabet), LessonStatus.completed);
      expect(c.statusOf(a0Greetings), LessonStatus.completed);
      expect(c.statusOf(a0Introductions), LessonStatus.unlocked);
      expect(c.track(a0Alphabet, grammar).passed, isTrue);
      expect(c.track(a0Alphabet, vocabulary).passed, isTrue);
      expect(c.bestScore(a0Alphabet), 100);
    });

    test('دروس A0 الكل = 100%، لكن A1 يستنّى الامتحانات الشاملة', () async {
      final c = await makeController({
        'progress.completed_lessons': [
          for (final l in Course.levels.first.lessons) l.id,
        ],
      });
      expect(c.levels.first.progressPercent, 100);
      expect(c.levels[1].isUnlocked, isFalse);
      expect(c.nextLesson, isNull);
      // الخريطة تورّي الدروس والامتحانات، موش 100% برك.
      expect(c.levels.first.awaitingExams, isTrue);
      expect(counts(c.levels.first), 'الدروس 10/10 · الامتحانات 0/10');
      expect(c.levels[1].awaitingExams, isFalse);
    });
  });

  group('وضع المطوّر يفتح المستويات', () {
    test('يفتح A1 وما بعدو، وكي يتطفى ترجع القواعد العادية', () async {
      final c = await makeController();
      final a1First = Course.levels[1].lessons.first;
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.statusOf(a1First), LessonStatus.locked);

      c.developerMode = true;
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.isLevelUnlocked('C1'), isTrue);
      expect(c.levels.every((l) => l.isUnlocked), isTrue);
      expect(c.statusOf(a1First), LessonStatus.unlocked);
      expect(c.levelWeek(Course.levels[1]), 1);
      // التقدّم في A1 يتحفظ كيف العادة.
      await completeLesson(c, a1First);
      expect(c.isCompleted(a1First), isTrue);

      c.developerMode = false;
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.levels[1].isUnlocked, isFalse);
      expect(c.statusOf(Course.levels[1].lessons[1]), LessonStatus.locked);
      expect(c.levelWeek(Course.levels[1]), isNull);
    });

    test('الفتح ما يتحفظش', () async {
      final c = await makeController();
      c.developerMode = true;
      await completeLesson(c, Course.levels[1].lessons.first);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.developerMode, isFalse);
      expect(reloaded.isLevelUnlocked('A1'), isFalse);
      expect(reloaded.isExamLevelUnlocked('A1'), isFalse);
      // A1 ما بداش رسمياً: ما عندوش أول يوم محفوظ.
      reloaded.developerMode = true;
      testNow = testNow.add(const Duration(days: 8));
      expect(reloaded.levelWeek(Course.levels[1]), 1);
      // والدرس اللي كمّلو يقعد مكتمل، والمستوى المقفول يورّي العدد.
      reloaded.developerMode = false;
      expect(reloaded.isCompleted(Course.levels[1].lessons.first), isTrue);
      expect(
        counts(reloaded.levels[1]),
        'الدروس 1/${Course.levels[1].lessons.length} · الامتحانات 0/10',
      );
    });
  });

  group('3 محاولات', () {
    test('رسوب: تنقص محاولة ولازم تمارين الدعم على النقاط الغالطة', () async {
      final c = await makeController();
      await c.recordStudy(a0Alphabet, grammar);
      await c.recordQuizAttempt(
        a0Alphabet,
        grammar,
        grammarResult(2),
        wrongTopics: ['vowel-pairs'],
      );
      var t = c.track(a0Alphabet, grammar);
      expect(t.attemptsLeft, 2);
      expect(t.supportPending, isTrue);
      expect(t.weakTopics, ['vowel-pairs']);
      expect(t.canTakeQuiz, isFalse);

      await c.recordSupport(a0Alphabet, grammar);
      t = c.track(a0Alphabet, grammar);
      expect(t.supportPending, isFalse);
      expect(t.canTakeQuiz, isTrue);
      expect(t.attemptsLeft, 2);
    });

    test('3 رسوبات: يعاود الشرح والتمارين، ومن بعد 3 محاولات جداد', () async {
      final c = await makeController();
      await c.recordStudy(a0Alphabet, grammar);
      for (var i = 0; i < 3; i++) {
        await c.recordQuizAttempt(a0Alphabet, grammar, grammarResult(1));
        if (i < 2) await c.recordSupport(a0Alphabet, grammar);
      }
      var t = c.track(a0Alphabet, grammar);
      expect(t.mustRestudy, isTrue);
      expect(t.attemptsLeft, 0);
      expect(t.canTakeQuiz, isFalse);
      expect(t.supportPending, isFalse);

      await c.recordStudy(a0Alphabet, grammar);
      t = c.track(a0Alphabet, grammar);
      expect(t.mustRestudy, isFalse);
      expect(t.attemptsLeft, 3);
      expect(t.canTakeQuiz, isTrue);
    });

    test(
      '3 رسوبات في المفردات: يعاود الكلمات برك، والقواعد تقعد ناجحة',
      () async {
        final c = await makeController();
        await c.recordStudy(a0Alphabet, grammar);
        await c.recordQuizAttempt(a0Alphabet, grammar, grammarResult(5));
        await c.recordStudy(a0Alphabet, vocabulary);
        for (var i = 0; i < 3; i++) {
          await c.recordQuizAttempt(
            a0Alphabet,
            vocabulary,
            vocabResult(3),
            wrongTopics: [a0Alphabet.words.first.key],
          );
          if (i < 2) await c.recordSupport(a0Alphabet, vocabulary);
        }
        expect(c.track(a0Alphabet, vocabulary).mustRestudy, isTrue);
        expect(c.track(a0Alphabet, grammar).passed, isTrue);
        expect(c.track(a0Alphabet, grammar).studied, isTrue);

        await c.recordStudy(a0Alphabet, vocabulary);
        expect(c.track(a0Alphabet, vocabulary).attemptsLeft, 3);
      },
    );

    test('المحاولات تتحفظ', () async {
      final c = await makeController();
      await c.recordStudy(a0Alphabet, grammar);
      await c.recordQuizAttempt(
        a0Alphabet,
        grammar,
        grammarResult(1),
        wrongTopics: ['consonants'],
      );
      final reloaded = await ProgressController.load(clock: testClock);
      final t = reloaded.track(a0Alphabet, grammar);
      expect(t.attemptsLeft, 2);
      expect(t.supportPending, isTrue);
      expect(t.weakTopics, ['consonants']);
    });

    test('نتيجة أضعف بعد النجاح ما تمسحش النجاح ولا أحسن نتيجة', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      await c.recordQuizAttempt(a0Alphabet, grammar, grammarResult(1));
      expect(c.isCompleted(a0Alphabet), isTrue);
      expect(c.track(a0Alphabet, grammar).passed, isTrue);
      expect(c.bestScore(a0Alphabet), 100);
    });
  });

  group('الحدّ اليومي', () {
    test('درسين جداد في النهار، والثالث يتفتح غدوة', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      await completeLesson(c, a0Greetings);
      expect(c.lessonsCompletedToday, 2);
      expect(c.dailyLimitReached, isTrue);
      expect(c.statusOf(a0Introductions), LessonStatus.tomorrow);
      expect(c.nextLesson!.lesson.id, a0Introductions.id);
      expect(c.nextLesson!.availableToday, isFalse);

      testNow = testNow.add(const Duration(days: 1));
      expect(c.lessonsCompletedToday, 0);
      expect(c.statusOf(a0Introductions), LessonStatus.unlocked);
      expect(c.nextLesson!.availableToday, isTrue);
    });

    test('الحدّ يتحسب بعد إعادة التشغيل', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      await completeLesson(c, a0Greetings);
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.statusOf(a0Introductions), LessonStatus.tomorrow);
    });

    test('يفتح الامتحانات الشاملة قبل ما تكمل الدروس', () async {
      final c = await makeController();
      final a0 = Course.levels[0];
      final a1 = Course.levels[1];
      expect(c.isLevelExamUnlocked(a0), isFalse);
      expect(c.canTakeLevelExam(a1.levelExams.first), isFalse);

      c.developerMode = true;
      expect(c.isLevelExamUnlocked(a0), isTrue);
      expect(c.isLevelExamUnlocked(a1), isTrue);
      expect(c.canTakeLevelExam(a1.levelExams.first), isTrue);
      // الرئيسية ما تقترحش امتحان دروسو ما كملتش.
      expect(c.pendingLevelExam, isNull);

      c.developerMode = false;
      expect(c.isLevelExamUnlocked(a0), isFalse);
    });

    test('وضع المطوّر يفوّت الحدّ', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      await completeLesson(c, a0Greetings);
      c.developerMode = true;
      expect(c.statusOf(a0Introductions), LessonStatus.unlocked);
      await completeLesson(c, a0Introductions);
      await completeLesson(c, a0Numbers);
      expect(c.statusOf(a0Colors), LessonStatus.unlocked);
      c.developerMode = false;
      expect(c.statusOf(a0Colors), LessonStatus.tomorrow);
    });

    test('الدروس القديمة (من غير تاريخ) ما تتحسبش في الحدّ', () async {
      final c = await makeController({
        'progress.completed_lessons': [a0Alphabet.id, a0Greetings.id],
      });
      expect(c.lessonsCompletedToday, 0);
      expect(c.statusOf(a0Introductions), LessonStatus.unlocked);
    });
  });

  group('هدف المدة', () {
    test('الأسبوع يتحسب من أول يوم في المستوى', () async {
      final c = await makeController();
      final a0 = Course.levels.first;
      expect(a0.targetWeeks, 3);
      expect(c.levelWeek(a0), 1);

      testNow = testNow.add(const Duration(days: 7));
      expect(c.levelWeek(a0), 2);
      testNow = testNow.add(const Duration(days: 13));
      expect(c.levelWeek(a0), 3);

      // A1 مقفل: ما عندوش أسبوع.
      expect(c.levelWeek(Course.levels[1]), isNull);
    });

    test('أول يوم يتحفظ', () async {
      await makeController();
      testNow = testNow.add(const Duration(days: 8));
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.levelWeek(Course.levels.first), 2);
    });
  });

  test('كل درس فيه 5 أسئلة اختبار', () {
    for (final lesson in Course.levels.first.lessons) {
      expect(lesson.quiz, hasLength(5), reason: lesson.id);
    }
  });
}

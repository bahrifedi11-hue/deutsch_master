import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> openFirstLesson(WidgetTester tester) async {
  await tester.tap(find.text('تعلّم'));
  await tester.pumpAndSettle();
  final lesson = find.byKey(ValueKey('lesson-${a0Alphabet.id}'));
  await scrollTo(tester, lesson);
  await tapVisible(tester, lesson);
}

void main() {
  testWidgets('تبويب «تعلّم» يعرض الدروس وهدف المدة', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('تعلّم'));
    await tester.pumpAndSettle();

    final week = find.byKey(const ValueKey('level-week-A0'));
    await scrollTo(tester, week);
    expect(tester.widget<Text>(week).data, 'الأسبوع 1 من 3');
    // الدروس تحت لافتة المرحلة.
    await scrollTo(tester, find.text('متاح'));
    expect(find.text('متاح'), findsOneWidget);
    expect(find.text('مقفل · أكمل الدرس السابق'), findsWidgets);
  });

  testWidgets('بعد كل جواب في التمارين يظهر التفسير', (tester) async {
    await pumpApp(tester);
    await openFirstLesson(tester);
    await tapStage(tester, 'stage-grammar-study');
    while (find.byType(ExerciseView).evaluate().isEmpty) {
      await tapVisible(
        tester,
        [
          'التالي',
          'ابدأ التمارين',
        ].map(find.text).firstWhere((f) => f.evaluate().isNotEmpty),
      );
    }

    // جواب صحيح: «لماذا؟» مع التفسير.
    final first = currentExercise(tester);
    await answerCurrent(tester, correctly: true, proceed: false);
    expect(find.byKey(const ValueKey('exercise-explanation')), findsOneWidget);
    expect(find.text('لماذا؟'), findsOneWidget);
    expect(first.explanation, isNotNull);
    await tapVisible(tester, find.text('متابعة'));

    // جواب غالط: الجواب الصحيح والقاعدة.
    await answerCurrent(tester, correctly: false, proceed: false);
    expect(find.byKey(const ValueKey('exercise-explanation')), findsOneWidget);
    expect(find.text('القاعدة'), findsOneWidget);
  });

  testWidgets('الاختبار بلا تفسير، والدرس يكمل بالقواعد والمفردات', (
    tester,
  ) async {
    final progress = await pumpApp(tester);
    await openFirstLesson(tester);

    // الاختبار مقفل قبل الشرح.
    expect(progress.track(a0Alphabet, LessonPart.grammar).canTakeQuiz, isFalse);

    await tapStage(tester, 'stage-grammar-study');
    await runStudy(tester);
    await tapStage(tester, 'stage-grammar-quiz');
    await tapVisible(tester, find.text('ابدأ الاختبار'));
    await answerCurrent(tester, correctly: true, proceed: false);
    // في الاختبار: ما فماش تفسير.
    expect(find.byKey(const ValueKey('exercise-explanation')), findsNothing);
    await tapVisible(tester, find.text('متابعة'));
    while (find.byType(ExerciseView).evaluate().isNotEmpty) {
      await answerCurrent(tester, correctly: true);
    }
    expect(find.text('100%'), findsOneWidget);
    expect(progress.isCompleted(a0Alphabet), isFalse);
    await tapVisible(tester, find.text('رجوع إلى الدرس'));

    await tapStage(tester, 'stage-vocabulary-study');
    await runStudy(tester);
    await tapStage(tester, 'stage-vocabulary-quiz');
    await runQuiz(tester, correct: 99);
    expect(find.text('أحسنت! اكتمل الدرس.'), findsOneWidget);
    expect(progress.statusOf(a0Alphabet), LessonStatus.completed);
    expect(progress.statusOf(a0Greetings), LessonStatus.unlocked);

    await tapVisible(tester, find.text('الدرس التالي'));
    expect(find.text(a0Greetings.title), findsWidgets);
  });

  testWidgets('رسوب ← تمارين الدعم ← محاولة ثانية', (tester) async {
    final progress = await pumpApp(tester);
    await openFirstLesson(tester);
    await tapStage(tester, 'stage-grammar-study');
    await runStudy(tester);
    await tapStage(tester, 'stage-grammar-quiz');
    expect(find.byKey(const ValueKey('quiz-attempts-left')), findsOneWidget);
    await runQuiz(tester, correct: 3);

    expect(find.text('60%'), findsOneWidget);
    final track = progress.track(a0Alphabet, LessonPart.grammar);
    expect(track.attemptsLeft, 2);
    expect(track.supportPending, isTrue);
    expect(track.weakTopics, isNotEmpty);

    // تمارين الدعم على النقاط الغالطة، مع التفسير.
    await tapVisible(tester, find.text('تمارين الدعم'));
    await runStudy(tester);
    expect(
      progress.track(a0Alphabet, LessonPart.grammar).supportPending,
      isFalse,
    );

    await tapStage(tester, 'stage-grammar-quiz');
    await runQuiz(tester, correct: 5);
    expect(progress.track(a0Alphabet, LessonPart.grammar).passed, isTrue);
  });

  testWidgets('3 رسوبات ← «أعد الدرس» ← 3 محاولات جداد', (tester) async {
    final progress = await pumpApp(tester);
    await openFirstLesson(tester);
    await tapStage(tester, 'stage-grammar-study');
    await runStudy(tester);
    for (var i = 0; i < 3; i++) {
      await tapStage(tester, 'stage-grammar-quiz');
      await runQuiz(tester, correct: 0);
      if (i < 2) {
        await tapVisible(tester, find.text('تمارين الدعم'));
        await runStudy(tester);
      }
    }
    expect(find.text('أعد الدرس'), findsOneWidget);
    expect(progress.track(a0Alphabet, LessonPart.grammar).mustRestudy, isTrue);

    await tapVisible(tester, find.text('أعد الدرس'));
    await runStudy(tester);
    final t = progress.track(a0Alphabet, LessonPart.grammar);
    expect(t.attemptsLeft, 3);
    expect(t.canTakeQuiz, isTrue);
  });

  testWidgets('المفردات: بطاقة المستوى وعدد الكلمات المحفوظة', (tester) async {
    await pumpApp(tester, {
      'progress.completed_lessons': [a0Alphabet.id],
    });
    await tester.tap(find.text('تعلّم'));
    await tester.pumpAndSettle();
    final tile = find.byKey(const ValueKey('vocab-A0'));
    await scrollTo(tester, tile);
    await tapVisible(tester, tile);
    expect(find.byKey(const ValueKey('vocab-mastered')), findsOneWidget);

    await tapVisible(tester, find.byKey(const ValueKey('start-review')));
    expect(find.byKey(const ValueKey('review-word')), findsOneWidget);
    await tapVisible(tester, find.text('اقلب البطاقة'));
    expect(find.byKey(const ValueKey('review-meaning')), findsOneWidget);
    await tapVisible(tester, find.byKey(const ValueKey('review-remembered')));
    expect(find.text('بطاقة 2 من 20'), findsOneWidget);
  });

  test('كل تمارين التعلّم والدعم فيها تفسير', () {
    for (final lesson in [a0Alphabet, a0Greetings]) {
      for (final Exercise e in [...lesson.exercises, ...lesson.support]) {
        expect(e.explanation, isNotNull, reason: lesson.id);
      }
    }
  });
}

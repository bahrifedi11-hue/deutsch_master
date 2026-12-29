// الرئيسية الجديدة: التحيّة، هدف اليوم من الإكمال الحقيقي، مفردات اليوم،
// والتمارين المقترحة.
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/models/daily_goal.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/vocabulary/review_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String key) => find.byKey(ValueKey(key));

Map<DailyGoalItem, bool> _goal(ProgressController c) => {
  for (final (item, done) in c.dailyGoal.items) item: done,
};

Future<void> _completeLesson(ProgressController c, Lesson lesson) async {
  for (final part in LessonPart.values) {
    await c.recordStudy(lesson, part);
    await c.recordQuizAttempt(
      lesson,
      part,
      QuizResult(correct: 10, total: 10, passPercent: part.passPercent),
    );
  }
}

void main() {
  test('هدف اليوم: من الإكمال الحقيقي، ويتعاود من غدوة', () async {
    final c = await makeController();
    // طالب جديد: ما عندو لا بطاقات ولا نص مفتوح.
    expect(_goal(c), {DailyGoalItem.lesson: false});
    expect(c.nextReview, isNull);

    await _completeLesson(c, a0Alphabet);
    expect(_goal(c), {
      DailyGoalItem.lesson: true,
      DailyGoalItem.review: false,
      DailyGoalItem.task: false,
    });
    expect(c.dailyGoal.isComplete, isFalse);

    await c.recordWordReview(c.nextReview!.words.first, remembered: true);
    expect(_goal(c)[DailyGoalItem.review], isTrue);

    testNow = testNow.add(const Duration(days: 1));
    expect(c.dailyGoal.doneCount, 0);
  });

  test('هدف اليوم: تمرين مهارة يكمّلو', () async {
    final c = await makeController({'placement.level': 'A1'});
    expect(_goal(c)[DailyGoalItem.task], isFalse);
    await c.completeListening(c.dailyListening('A1').today.first);
    expect(_goal(c)[DailyGoalItem.task], isTrue);
  });

  testWidgets('التحيّة بالاسم وبلاه، والمستوى، وصورة الحساب تحلّ «حسابي»', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    String greeting() => tester.widget<Text>(_key('home-greeting')).data!;
    expect(greeting(), arL10n.homeGreeting);
    await c.setStudentName('Lina');
    await tester.pumpAndSettle();
    expect(greeting(), contains('Lina'));
    expect(tester.widget<Text>(_key('home-level')).data, c.currentLevel.title);
    await tester.tap(_key('home-avatar'));
    await tester.pumpAndSettle();
    expect(tester.widget<AppNavBar>(find.byType(AppNavBar)).selectedIndex, 4);
    expect(_key('name-tile'), findsOneWidget);
  });

  testWidgets('طالب جديد: بلا كلمات ولا تمارين وهمية', (tester) async {
    await pumpApp(tester);
    await scrollTo(tester, _key('home-vocabulary'));
    expect(find.text(arL10n.homeVocabularyEmpty), findsOneWidget);
    expect(_key('home-review'), findsNothing);
    expect(_key('home-recommended'), findsNothing);
  });

  testWidgets('مفردات اليوم تحلّ المراجعة', (tester) async {
    final c = await pumpApp(tester);
    await _completeLesson(c, a0Alphabet);
    await tester.pumpAndSettle();
    final word = c.nextReview!.words.first;
    await scrollTo(tester, _key('home-review'));
    expect(find.text(word.display), findsOneWidget);
    await tapVisible(tester, _key('home-review'));
    expect(find.byType(ReviewScreen), findsOneWidget);
  });

  testWidgets('التمارين المقترحة: مهامّ اليوم، وتتنحّى كي تكمل', (
    tester,
  ) async {
    final c = await pumpApp(tester, {'placement.level': 'A1'});
    await scrollTo(tester, _key('recommended-listening'));
    await tapVisible(tester, _key('recommended-listening'));
    expect(find.byType(ListeningListScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(ListeningListScreen))).pop();
    await tester.pumpAndSettle();
    for (final unit in c.dailyListening('A1').today) {
      await c.completeListening(unit);
    }
    await tester.pumpAndSettle();
    expect(_key('recommended-listening'), findsNothing);
  });
}

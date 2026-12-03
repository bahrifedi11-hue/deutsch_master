import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  testWidgets('تبويب «تعلّم» يورّي دروس A0 وحالاتهم', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('تعلّم'));
    await tester.pumpAndSettle();

    expect(find.text('متاح'), findsOneWidget);
    expect(find.text('مقفل · أكمل الدرس السابق'), findsNWidgets(2));
  });

  testWidgets('النجاح بـ 4/5 يكمّل الدرس ويفتح اللي بعدو', (tester) async {
    final progress = await pumpApp(tester);
    await tester.tap(find.text('تعلّم'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(ValueKey('lesson-${a0Alphabet.id}')));

    await completeLesson(tester, a0Alphabet, quizCorrect: 4);

    expect(find.text('80%'), findsOneWidget);
    expect(find.text('أحسنت! اكتمل الدرس.'), findsOneWidget);
    expect(progress.statusOf(a0Alphabet), LessonStatus.completed);
    expect(progress.statusOf(a0Greetings), LessonStatus.unlocked);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('progress.completed_lessons'), [a0Alphabet.id]);

    // «الدرس اللي بعدو» يحلّ درس التحية.
    await tapVisible(tester, find.text('الدرس التالي'));
    expect(find.text(a0Greetings.sections.first.title), findsOneWidget);
  });

  testWidgets('أقل من 80% يعاود الاختبار', (tester) async {
    final progress = await pumpApp(tester);
    await tapVisible(tester, find.text('تابع'));

    await completeLesson(tester, a0Alphabet, quizCorrect: 3);

    expect(find.text('60%'), findsOneWidget);
    expect(progress.statusOf(a0Alphabet), LessonStatus.unlocked);
    expect(progress.statusOf(a0Greetings), LessonStatus.locked);

    await tapVisible(tester, find.text('أعد الاختبار'));
    await tapVisible(tester, find.text('ابدأ الاختبار'));
    for (final q in a0Alphabet.quiz) {
      await answer(tester, q, correctly: true);
    }
    expect(find.text('100%'), findsOneWidget);
    expect(progress.statusOf(a0Alphabet), LessonStatus.completed);
  });
}

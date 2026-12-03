import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProgressController> makeController([
  Map<String, Object> saved = const {},
]) async {
  SharedPreferences.setMockInitialValues(saved);
  return ProgressController.load();
}

/// يشغّل التطبيق على شاشة بحجم هاتف.
Future<ProgressController> pumpApp(
  WidgetTester tester, [
  Map<String, Object> saved = const {},
]) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final controller = await makeController(saved);
  await tester.pumpWidget(DeutschMasterApp(progress: controller));
  await tester.pumpAndSettle();
  return controller;
}

/// يسكرول في قائمة التبويب (للفوق ولا للتحت) حتى يتبنى [finder].
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  final list = find.byType(Scrollable).first;
  for (final delta in [300.0, -300.0]) {
    if (finder.evaluate().isNotEmpty) break;
    try {
      await tester.scrollUntilVisible(
        finder,
        delta,
        scrollable: list,
        maxScrolls: 30,
      );
    } on StateError {
      // ما لقاهش في الاتجاه هذا؛ نجرّبو الآخر.
    }
  }
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> answer(
  WidgetTester tester,
  Exercise exercise, {
  required bool correctly,
}) async {
  switch (exercise) {
    case MultipleChoiceExercise(:final answer, :final distractors):
    case FillBlankExercise(:final answer, :final distractors):
      final choice = correctly ? answer : distractors.first;
      await tapVisible(tester, find.byKey(ValueKey('option:$choice')));
    case WordOrderExercise(:final words):
      final order = List.generate(words.length, (i) => i);
      for (final i in correctly ? order : order.reversed) {
        await tapVisible(tester, find.byKey(ValueKey('bank-$i')));
      }
  }
  await tapVisible(tester, find.text('تحقّق'));
  await tapVisible(tester, find.text('متابعة'));
}

/// يمشي في الدرس كامل من شاشة الدرس، ويجاوب صحيح على [quizCorrect] سؤال.
Future<void> completeLesson(
  WidgetTester tester,
  Lesson lesson, {
  required int quizCorrect,
}) async {
  for (var i = 0; i < lesson.sections.length; i++) {
    await tapVisible(tester, find.text('التالي'));
  }
  await tapVisible(tester, find.text('ابدأ التمارين'));
  for (final e in lesson.exercises) {
    await answer(tester, e, correctly: true);
  }
  await tapVisible(tester, find.text('ابدأ الاختبار'));
  for (var i = 0; i < lesson.quiz.length; i++) {
    await answer(tester, lesson.quiz[i], correctly: i < quizCorrect);
  }
}

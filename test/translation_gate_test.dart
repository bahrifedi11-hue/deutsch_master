// الدرس والامتحان اللي ما تترجمش للغة الشرح ما يتعرضوش بنص لغة: يتقفلو
// «قيد الترجمة»، وفتحهم يورّي تنبيه. (الفرنسية: الدرس الأوّل برك مترجم.)
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final fr = lookupAppLocalizations(const Locale('fr'));
final a0 = Course.levels.first;
final alphabet = a0.lessons[0];
final greetings = a0.lessons[1];

Future<void> completeLesson(ProgressController c, Lesson lesson) async {
  for (final part in LessonPart.values) {
    final total = part == LessonPart.grammar ? 5 : 10;
    await c.recordStudy(lesson, part);
    await c.recordQuizAttempt(
      lesson,
      part,
      QuizResult(correct: total, total: total, passPercent: part.passPercent),
    );
  }
}

Future<void> toFrench(WidgetTester tester, ProgressController c) async {
  c.developerMode = true;
  await tester.runAsync(() => c.setLanguage(AppLanguage.french));
  await tester.pumpAndSettle();
  expect(c.language, AppLanguage.french);
}

void main() {
  setUp(useAlphabetOnlyFrench);

  testWidgets('في «تعلّم»: الدرس المترجم يتفتح، والناقص «قيد الترجمة»', (
    tester,
  ) async {
    final progress = await pumpApp(tester);
    await toFrench(tester, progress);
    await tester.tap(find.text(fr.navLearn).last);
    await tester.pumpAndSettle();

    final greetingsTile = find.byKey(ValueKey('lesson-${greetings.id}'));
    await scrollTo(tester, greetingsTile);
    expect(
      find.descendant(of: greetingsTile, matching: find.text(fr.inTranslation)),
      findsOneWidget,
    );
    await tapVisible(tester, greetingsTile);
    await tester.pumpAndSettle();
    expect(find.byType(LessonScreen), findsNothing);
    expect(find.text(fr.contentNotTranslated), findsOneWidget);
    ScaffoldMessenger.of(tester.element(find.byType(Scaffold).first))
        .removeCurrentSnackBar();
    await tester.pumpAndSettle();

    final alphabetTile = find.byKey(ValueKey('lesson-${alphabet.id}'));
    await tester.ensureVisible(alphabetTile);
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: alphabetTile,
        matching: find.textContaining('L’alphabet et la prononciation'),
      ),
      findsOneWidget,
    );
    await tester.tap(alphabetTile);
    await tester.pumpAndSettle();
    expect(find.byType(LessonScreen), findsOneWidget);
    expect(find.textContaining('L’alphabet'), findsWidgets);
    progress.developerMode = false;
  });

  testWidgets('الامتحان اللي ما تترجمش ما يتفتحش', (tester) async {
    final progress = await pumpApp(tester);
    await toFrench(tester, progress);
    final context = tester.element(find.byType(Scaffold).first);
    ExamScreen.open(context, a0.levelExams.first);
    await tester.pumpAndSettle();
    expect(find.byType(ExamScreen), findsNothing);
    expect(find.text(fr.contentNotTranslated), findsOneWidget);
    progress.developerMode = false;
  });

  test('المراجعة بالبطاقات: كلمات درس ما تترجمش ما تدخلش', () async {
    final c = await makeController();
    await completeLesson(c, greetings);
    final greetingKeys = {for (final w in greetings.words) w.key};
    expect(c.dueWords(c.levelDefinitions.first), isNotEmpty);

    c.developerMode = true;
    await c.setLanguage(AppLanguage.french);
    expect(c.dueWords(c.levelDefinitions.first), isEmpty);
    // الكلمات المتعلّمة (العدد والشارات) ما تتنقصش.
    expect({
      for (final w in c.learnedWords(c.levelDefinitions.first)) w.key,
    }, greetingKeys);

    await c.setLanguage(AppLanguage.arabic);
    expect(c.dueWords(c.levelDefinitions.first), isNotEmpty);
    c.developerMode = false;
  });

  test('المراجعة بالبطاقات: كلمات الدرس المترجم بمعانيها الفرنسية', () async {
    final c = await makeController();
    await completeLesson(c, alphabet);
    c.developerMode = true;
    await c.setLanguage(AppLanguage.french);
    final due = c.dueWords(c.levelDefinitions.first);
    expect(due, isNotEmpty);
    final water = due.firstWhere((w) => w.key == 'das Wasser');
    expect(water.meaning, 'l’eau');
    c.developerMode = false;
  });
}

// عيّنة دروس من كل مستوى، بالثلاث لغات، على شاشة صغيرة (320×640) وبخط
// مكبّر: حتى نص ما يتقصّ، حتى overflow، وما فماش عربي في الترجمة. من كل
// مستوى الدرس اللي عنوانو أطول والدرس اللي نصوصو أطول (أصعب حالة).
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/lesson/quiz_screen.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/step_layout.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final _arabic = RegExp(r'[\u0600-\u06FF]');

/// النص المقصوص: بـ«…»، بعدد السطور، ولا كلمة أعرض من بلاصتها.
Iterable<String> _cut(WidgetTester tester) => tester
    .renderObjectList<RenderParagraph>(find.byType(RichText))
    .where((p) => p.hasSize)
    .where((p) => p.didExceedMaxLines || p.textSize.width > p.size.width + 0.5)
    .map((p) => p.text.toPlainText());

int _length(Lesson l) =>
    lessonStrings(l).values.fold(0, (sum, s) => sum + s.length);

T _longest<T>(Iterable<T> items, int Function(T) size) =>
    items.reduce((a, b) => size(b) > size(a) ? b : a);

/// يجاوب بلا ما يستعمل نصوص الأزرار (اللغة تتبدّل).
Future<void> _answer(WidgetTester tester, {required bool correctly}) async {
  switch (currentExercise(tester)) {
    case MultipleChoiceExercise(:final answer, :final distractors):
    case FillBlankExercise(:final answer, :final distractors):
    case ListeningExercise(:final answer, :final distractors):
      final choice = correctly
          ? answer
          : _longest(distractors, (d) => d.length);
      await tapVisible(tester, find.byKey(ValueKey('option:$choice')));
    case WordOrderExercise(:final words):
      final order = List.generate(words.length, (i) => i);
      for (final i in correctly ? order : order.reversed) {
        await tapVisible(tester, find.byKey(ValueKey('bank-$i')));
      }
    case TypingExercise(:final answer):
      await tester.enterText(
        find.byKey(const ValueKey('typing-field')),
        correctly ? answer : 'xxx',
      );
      await tester.pumpAndSettle();
  }
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });
  setUp(() => QuizScreen.createRandom = () => Random(1));
  tearDown(() => QuizScreen.createRandom = Random.new);

  for (final code in ['A0', 'A1', 'A2', 'B1', 'B2', 'C1']) {
    for (final language in AppLanguage.values) {
      testWidgets('$code ${language.name}', (tester) async {
        final c = await pumpApp(tester);
        tester.view.physicalSize = const Size(320 * 3, 640 * 3);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        addTearDown(() => c.developerMode = false);
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        final level = c.levelDefinitions.firstWhere((l) => l.code == code);

        void check(String where) {
          expect(tester.takeException(), isNull, reason: where);
          expect(_cut(tester), isEmpty, reason: where);
          if (language == AppLanguage.arabic) return;
          final texts = tester
              .renderObjectList<RenderParagraph>(find.byType(RichText))
              .map((p) => p.text.toPlainText());
          expect(texts.where(_arabic.hasMatch), isEmpty, reason: where);
        }

        Future<void> press() => tapVisible(tester, find.byType(StepButton));

        var answered = 0;
        Future<void> walk(String where) async {
          var step = 0;
          while (find.byType(StepButton).evaluate().isNotEmpty) {
            final at = '$where ${step++}';
            check(at);
            if (find.byType(ExerciseView).evaluate().isEmpty) {
              await press();
              continue;
            }
            await _answer(tester, correctly: step.isEven);
            answered++;
            check('$at answered');
            await press();
            check('$at feedback');
            await press();
            // النتيجة.
            if (find
                .byKey(const ValueKey('quiz-percent'))
                .evaluate()
                .isNotEmpty) {
              check('$where result');
              return;
            }
          }
        }

        final context = tester.element(find.byType(AppNavBar));
        final navigator = Navigator.of(context);
        Future<void> close() async {
          navigator.popUntil((r) => r.isFirst);
          await tester.pumpAndSettle();
        }

        final byTitle = _longest(level.lessons, (l) => l.title.length);
        final byText = _longest(level.lessons, _length);
        for (final lesson in {byTitle, byText}) {
          LessonScreen.open(context, lesson).ignore();
          await tester.pumpAndSettle();
          check('${lesson.id} hub');
          await tester.drag(find.byType(ListView).last, const Offset(0, -600));
          await tester.pumpAndSettle();
          check('${lesson.id} hub end');
          await close();

          StudyScreen.openStudy(context, lesson, LessonPart.grammar).ignore();
          await tester.pumpAndSettle();
          await walk('${lesson.id} grammar');
          await close();

          QuizScreen.open(context, lesson, LessonPart.grammar).ignore();
          await tester.pumpAndSettle();
          await walk('${lesson.id} quiz');
          await close();
        }
        StudyScreen.openStudy(context, byText, LessonPart.vocabulary).ignore();
        await tester.pumpAndSettle();
        await walk('${byText.id} vocabulary');
        await close();
        // الساعات والتنبيهات اللي قعدو.
        await tester.pump(const Duration(seconds: 5));
        // 5 تمارين و5 أسئلة على الأقل لكل درس: المشية وصلت للآخر.
        expect(answered, greaterThanOrEqualTo(20));
      });
    }
  }
}

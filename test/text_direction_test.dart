import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/goethe_a1_01.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/quiz_track.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/motivation/mistakes_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final _arabic = RegExp('[\u0621-\u064A]');
final _number = RegExp(r'\d+');

/// بلاصة كل رقم في السطر (من اليسار)، بالترتيب المرئي الحقيقي متاع bidi.
List<double> numberPositions(String text, TextDirection direction) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: const TextStyle(fontSize: 10)),
    textDirection: direction,
  )..layout();
  final positions = [
    for (final m in _number.allMatches(text))
      painter
          .getBoxesForSelection(
            TextSelection(baseOffset: m.start, extentOffset: m.end),
          )
          .first
          .left,
  ];
  painter.dispose();
  return positions;
}

/// أغلاط الاتجاه في النصوص العربية اللي على الشاشة توّا.
Set<String> directionProblems(WidgetTester tester) => {
  for (final paragraph in tester.allRenderObjects.whereType<RenderParagraph>())
    if (_arabic.hasMatch(paragraph.text.toPlainText()) &&
        paragraph.textDirection != TextDirection.rtl)
      paragraph.text.toPlainText(),
};

/// يسكرول الشاشة من الفوق للتحت، ويجمع أغلاط الاتجاه.
Future<Set<String>> scanScreen(WidgetTester tester) async {
  final problems = directionProblems(tester);
  final lists = find.byType(Scrollable).hitTestable();
  if (lists.evaluate().isEmpty) return problems;
  for (var i = 0; i < 8; i++) {
    await tester.drag(lists.first, const Offset(0, -500), warnIfMissed: false);
    await tester.pumpAndSettle();
    problems.addAll(directionProblems(tester));
  }
  return problems;
}

void main() {
  test('الترتيب المرئي: المشكل يتشاف في LTR وما فماش في RTL', () {
    final ltr = numberPositions('1 من 7', TextDirection.ltr);
    final rtl = numberPositions('1 من 7', TextDirection.rtl);
    // LTR: الرقمين وراء بعضهم في اليسار («1 7 من»).
    expect((ltr[1] - ltr[0]).abs(), lessThanOrEqualTo(20));
    // RTL: الأوّل في اليمين، و«من» بيناتهم.
    expect(rtl[0] - rtl[1], greaterThan(20));
  });

  test('كل نصوص ARB: الأرقام بالترتيب الصحيح في السطر العربي', () {
    final arb = jsonDecode(
      File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
    ) as Map<String, Object?>;
    final problems = <String>[];
    var checked = 0;
    for (final MapEntry(:key, :value) in arb.entries) {
      if (key.startsWith('@') || value is! String) continue;
      if (value.contains(', plural,')) continue;
      var n = 10;
      final text = value.replaceAllMapped(RegExp(r'\{\w+\}'), (_) => '${++n}');
      for (final line in text.split('\n')) {
        final numbers = _number.allMatches(line).toList();
        if (numbers.length < 2) continue;
        checked++;
        final at = numberPositions(line, TextDirection.rtl);
        for (var i = 0; i + 1 < numbers.length; i++) {
          final between = line.substring(numbers[i].end, numbers[i + 1].start);
          // «35/35» يتقرا من اليسار؛ والبقية («X من Y») من اليمين.
          final leftToRight = RegExp(r'^\s*/\s*$').hasMatch(between);
          if ((at[i] < at[i + 1]) != leftToRight) problems.add('$key: $line');
        }
      }
    }
    expect(checked, greaterThan(30));
    expect(problems, isEmpty);
  });

  testWidgets('تقرير الأسبوع: «1 من 7» من اليمين', (tester) async {
    final c = await pumpApp(tester);
    await c.recordAnswer(
      a0Alphabet,
      LessonPart.grammar,
      a0Alphabet.exercises.firstWhere((e) => e is MultipleChoiceExercise),
      correct: true,
    );
    // الجمعة: التقرير على الأسبوع هذا.
    testNow = testNow.add(const Duration(days: 1));
    expect(c.weeklyReport.activeDays, 1);
    await tester.tap(find.text(arL10n.navProfile));
    await tester.pumpAndSettle();
    final value = find.text(arL10n.weeklyActiveDaysValue(1, 7));
    await scrollTo(tester, value);
    final paragraph = tester.renderObject<RenderParagraph>(
      find.descendant(of: value, matching: find.byType(RichText)),
    );
    double left(int offset) => paragraph
        .getBoxesForSelection(
          TextSelection(baseOffset: offset, extentOffset: offset + 1),
        )
        .first
        .left;
    final text = paragraph.text.toPlainText();
    expect(left(text.indexOf('1')), greaterThan(left(text.indexOf('م'))));
    expect(left(text.indexOf('م')), greaterThan(left(text.indexOf('7'))));
  });

  testWidgets('ما فماش نص عربي مجبور LTR في الشاشات', (tester) async {
    ExamScreen.createSpeaker = FakeSpeaker.new;
    addTearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);
    final c = await pumpApp(tester);
    await c.recordAnswer(
      a0Alphabet,
      LessonPart.grammar,
      a0Alphabet.exercises.firstWhere((e) => e is MultipleChoiceExercise),
      correct: false,
    );
    testNow = testNow.add(const Duration(days: 1));
    c.developerMode = true;
    await tester.pumpAndSettle();

    final problems = <String, Set<String>>{};
    for (final tab in [
      arL10n.navHome,
      arL10n.navLearn,
      arL10n.navExams,
      arL10n.navProfile,
    ]) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      problems[tab] = await scanScreen(tester);
    }

    final context = tester.element(find.byType(Scaffold).first);
    final a0 = Course.levels.first;
    for (final (name, open) in <(String, void Function())>[
      ('lesson', () => LessonScreen.open(context, a0Alphabet)),
      ('vocabulary', () => VocabularyScreen.open(context, a0)),
      ('readings', () => ReadingListScreen.open(context, a0)),
      ('mistakes', () => MistakesScreen.open(context)),
      ('placement', () => PlacementScreen.open(context)),
      ('levelExam', () => ExamScreen.open(context, a0.levelExams.first)),
      ('practiceExam', () => ExamScreen.open(context, goetheA1Exam01)),
    ]) {
      open();
      await tester.pumpAndSettle();
      problems[name] = await scanScreen(tester);
      Navigator.of(context).pop();
      await tester.pumpAndSettle();
    }
    expect({
      for (final e in problems.entries)
        if (e.value.isNotEmpty) e.key: e.value,
    }, isEmpty);
  });
}

import 'dart:math';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/placement_bank.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:deutsch_master/models/placement.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

PlacementSession newSession([int seed = 1]) => PlacementSession(
  levelCodes: [for (final l in placementLevels()) l.code],
  bank: placementBank(arL10n),
  random: Random(seed),
);

PlacementResult resultFor(String level) => PlacementResult(
  levelCode: level,
  percent: 60,
  skillPercents: const {PlacementSkill.grammatik: 60},
  takenOn: Day.of(testNow),
);

void main() {
  group('بنك الأسئلة', () {
    final bank = placementBank(arL10n);

    test('أسئلة في كل مستوى وكل مهارة، من محتوى المستويات', () {
      final codes = [for (final l in placementLevels()) l.code];
      expect(codes, ['A0', 'A1', 'A2', 'B1', 'B2', 'C1']);
      for (final code in codes) {
        for (final skill in PlacementSkill.values) {
          final n = bank
              .where((i) => i.levelCode == code && i.skill == skill)
              .length;
          expect(n, greaterThanOrEqualTo(10), reason: '$code ${skill.name}');
        }
      }
    });

    test('كل سؤال في Grammatik & Wortschatz عندو المهارة متاع جزئو', () {
      final byId = {for (final i in bank) i.id: i};
      for (final level in placementLevels()) {
        for (final exam in level.levelExams) {
          for (final section in exam.sections.whereType<GrammarSection>()) {
            for (final part in section.parts) {
              final isGrammar = part.title.contains('Grammatik');
              final isWords = part.title.contains('Wortschatz');
              expect(
                isGrammar != isWords,
                isTrue,
                reason: '${exam.id}: «${part.title}»',
              );
              final skill = isWords
                  ? PlacementSkill.wortschatz
                  : PlacementSkill.grammatik;
              for (final q in part.questions) {
                expect(
                  byId['${exam.id}.${q.id}']!.skill,
                  skill,
                  reason: '${exam.id}.${q.id}',
                );
              }
            }
          }
        }
      }
      // الأمثلة اللي كانت مكتوب عليها «القواعد».
      for (final prompt in [
        'Mein Kopf tut weh. Ich habe …',
        'Orangen haben viel ___ C.',
      ]) {
        final item = bank.singleWhere((i) => i.prompt == prompt);
        expect(item.skill, PlacementSkill.wortschatz, reason: prompt);
      }
      expect(grammarPartSkill('Teil 1 · Grammatik'), PlacementSkill.grammatik);
      expect(
        grammarPartSkill('Teil 2 · Wortschatz'),
        PlacementSkill.wortschatz,
      );
    });

    test('المعرّفات فريدة والأجوبة صحيحة', () {
      expect(bank.map((i) => i.id).toSet().length, bank.length);
      for (final item in bank) {
        expect(item.options.length, greaterThanOrEqualTo(2), reason: item.id);
        expect(item.answer, inInclusiveRange(0, item.options.length - 1));
        expect(
          item.options.toSet().length,
          item.options.length,
          reason: item.id,
        );
        if (item.skill == PlacementSkill.hoeren) {
          expect(item.listening, isNotEmpty);
        }
        if (item.skill == PlacementSkill.lesen) expect(item.text, isNotNull);
      }
    });
  });

  group('الجلسة', () {
    test('تبدا من A1، 40 سؤال بلا تكرار، والمهارات تتداول', () {
      final s = newSession();
      expect(s.current!.levelCode, 'A1');
      final ids = <String>{};
      while (!s.isFinished) {
        ids.add(s.current!.id);
        s.answer(s.current!.answer);
      }
      expect(s.answered, placementQuestionCount);
      expect(ids.length, placementQuestionCount);
      for (final skill in PlacementSkill.values) {
        expect(
          s.answers.where((a) => a.item.skill == skill).length,
          placementQuestionCount ~/ 4,
        );
      }
    });

    test('الصحيح يطلّع والغالط يهبّط', () {
      final s = newSession();
      s.answer(s.current!.answer);
      expect(s.current!.levelCode, 'A2');
      s.answer((s.current!.answer + 1) % s.current!.options.length);
      expect(s.current!.levelCode, 'A1');
      s.answer((s.current!.answer + 1) % s.current!.options.length);
      expect(s.current!.levelCode, 'A0');
    });

    test('الكل صحيح = C1، الكل غالط = A0', () {
      final good = newSession(2);
      while (!good.isFinished) {
        good.answer(good.current!.answer);
      }
      final r = good.result(Day.of(testNow));
      expect(r.levelCode, 'C1');
      expect(r.percent, 100);

      final bad = newSession(3);
      while (!bad.isFinished) {
        bad.answer((bad.current!.answer + 1) % bad.current!.options.length);
      }
      expect(bad.result(Day.of(testNow)).levelCode, 'A0');
      expect(bad.result(Day.of(testNow)).percent, 0);
    });

    test('أتقن A0 وما أتقنش A1 = يبدا من A1', () {
      final bank = placementBank(arL10n);
      PlacementAnswer a(String level, bool correct) {
        final item = bank.firstWhere((i) => i.levelCode == level);
        return PlacementAnswer(
          item,
          correct ? item.answer : (item.answer + 1) % item.options.length,
        );
      }

      final answers = [
        for (var i = 0; i < 4; i++) a('A0', true),
        for (var i = 0; i < 4; i++) a('A1', i == 0),
      ];
      final r = placementResult(['A0', 'A1', 'A2'], answers, Day.of(testNow));
      expect(r.levelCode, 'A1');
      expect(r.percent, 62);
    });

    test('جملة النتيجة: A0 ما فيهاش مستويات قبلو للمراجعة', () {
      final codes = [for (final l in Course.levels) l.code];
      final a0 = placementResultNote(arL10n, 'A0', codes);
      expect(a0, contains('A0'));
      expect(a0, isNot(contains('للمراجعة')));
      expect(a0, isNot(contains('قبله')));
      for (final code in ['A1', 'A2', 'B1', 'B2', 'C1']) {
        final note = placementResultNote(arL10n, code, codes);
        expect(note, contains(code));
        expect(note, contains('المستويات التي قبله مفتوحة للمراجعة'));
      }
    });

    test('النتيجة تتحفظ وتتقرا', () {
      final r = resultFor('A1');
      final back = PlacementResult.fromJson(r.toJson());
      expect(back.levelCode, 'A1');
      expect(back.percent, 60);
      expect(back.skillPercents, {PlacementSkill.grammatik: 60});
      expect(back.takenOn, r.takenOn);
    });
  });

  group('ProgressController', () {
    test('يبدا من المستوى المقترح، واللي قبلو مفتوح للمراجعة', () async {
      final progress = await makeController();
      expect(progress.isLevelUnlocked('A1'), isFalse);
      await progress.recordPlacement(resultFor('A2'));

      for (final code in ['A0', 'A1', 'A2']) {
        expect(progress.isLevelUnlocked(code), isTrue, reason: code);
      }
      expect(progress.isLevelUnlocked('B1'), isFalse);
      expect(progress.currentLevel.code, 'A2');
      expect(progress.nextLesson!.lesson.id, Course.levels[2].lessons.first.id);

      // دروس A0 وA1 مفتوحة الكل من غير ترتيب، وما تتحسبش مكتملة.
      final a1 = Course.levels[1].lessons;
      expect(progress.statusOf(a1.last), LessonStatus.unlocked);
      expect(progress.isCompleted(a1.first), isFalse);
      // دروس A2 بالترتيب.
      expect(
        progress.statusOf(Course.levels[2].lessons[1]),
        LessonStatus.locked,
      );
      expect(progress.levelWeek(Course.levels[2]), 1);
      expect(progress.levelWeek(Course.levels[0]), 1);
    });

    test('مرّة كل 30 يوم، والنتيجة الأضعف ما تقفلش', () async {
      final progress = await makeController();
      expect(progress.canTakePlacement, isTrue);
      await progress.recordPlacement(resultFor('A2'));
      expect(progress.canTakePlacement, isFalse);
      expect(progress.nextPlacementDay, Day.of(testNow).addDays(30));

      testNow = testNow.add(const Duration(days: 30));
      expect(progress.canTakePlacement, isTrue);
      await progress.recordPlacement(resultFor('A0'));
      expect(progress.placementResult!.levelCode, 'A0');
      expect(progress.placementLevel, 'A2');
      expect(progress.isLevelUnlocked('A2'), isTrue);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.placementLevel, 'A2');
      expect(reloaded.placementResult!.levelCode, 'A0');
    });

    test('التخطّي: يبدا من A0', () async {
      final progress = await makeController(undecidedPlacement);
      expect(progress.placementDecided, isFalse);
      await progress.skipPlacement();
      expect(progress.placementDecided, isTrue);
      expect(progress.currentLevel.code, 'A0');
    });
  });

  group('الواجهة', () {
    setUp(() {
      PlacementScreen.createRandom = () => Random(5);
      ExamScreen.createSpeaker = FakeSpeaker.new;
    });
    tearDown(() {
      PlacementScreen.createRandom = Random.new;
      ExamScreen.createSpeaker = TtsSpeaker.new;
    });

    testWidgets('العرض في الرئيسية ← 40 سؤال ← «مستواك …»', (tester) async {
      final progress = await pumpApp(tester, undecidedPlacement);
      expect(find.byKey(const ValueKey('placement-offer')), findsOneWidget);
      await tapVisible(
        tester,
        find.byKey(const ValueKey('placement-offer-start')),
      );
      await tapVisible(tester, find.byKey(const ValueKey('placement-start')));

      for (var i = 0; i < placementQuestionCount; i++) {
        await tapVisible(tester, find.byKey(const ValueKey('placement-o0')));
        await tapVisible(tester, find.byKey(const ValueKey('placement-next')));
      }
      expect(find.byKey(const ValueKey('placement-level')), findsOneWidget);
      final result = progress.placementResult!;
      expect(find.textContaining(result.levelCode), findsWidgets);
      await scrollTo(tester, find.byKey(const ValueKey('placement-note')));
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('placement-note'))).data,
        placementResultNote(arL10n, result.levelCode, [
          for (final l in Course.levels) l.code,
        ]),
      );
      await tapVisible(tester, find.byKey(const ValueKey('placement-done')));
      expect(find.byKey(const ValueKey('placement-offer')), findsNothing);
    });

    testWidgets('التخطّي من الرئيسية', (tester) async {
      final progress = await pumpApp(tester, undecidedPlacement);
      await tapVisible(
        tester,
        find.byKey(const ValueKey('placement-offer-skip')),
      );
      expect(progress.placementSkipped, isTrue);
      expect(find.byKey(const ValueKey('placement-offer')), findsNothing);
    });

    testWidgets('في «حسابي»: آخر نتيجة وموعد الإعادة', (tester) async {
      final progress = await pumpApp(tester);
      await progress.recordPlacement(resultFor('A1'));
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('placement-next-day')));
      expect(find.byKey(const ValueKey('placement-tile')), findsOneWidget);
      expect(find.byKey(const ValueKey('placement-next-day')), findsOneWidget);
    });
  });
}

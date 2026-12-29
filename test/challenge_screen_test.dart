// «التحدّي ضدّ الوقت»: النقاط، الأرباع المفتوحة، XP في حدّ 30، الحفظ على
// الهاتف، والشاشات. الشكل بالثلاث لغات في `challenge_layout_test.dart`.
import 'dart:math';

import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/progress_store.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/services/screen_guard.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';
import 'support/challenge_play.dart';

List<String> _a1(int count) => [
  for (final l in Course.levels[1].lessons.take(count)) l.id,
];

/// طالب بدا من A1 وكمّل أوّل [lessons] دروس.
Map<String, Object> _saved(int lessons) => {
  'placement.level': 'A1',
  'progress.completed_lessons': _a1(lessons),
};

void main() {
  setUp(() => ChallengeScreen.createRandom = () => Random(1));
  tearDown(() => ChallengeScreen.createRandom = Random.new);

  test('النقاط: 10 لكل صحيح، والسرعة من 6 أجوبة صحيحة برك', () {
    int points(int correct, int seconds) => challengePoints(
      correct: correct,
      elapsed: Duration(seconds: seconds),
    );
    expect(points(10, 60), challengeMaxPoints);
    expect(points(10, 61), 110);
    expect(points(10, 100), 110);
    expect(points(10, 101), 100);
    expect(points(6, 20), 80);
    // ضغط عشوائي سريع.
    expect(points(5, 10), 50);
    expect(points(0, 0), 0);
    expect(challengeXp(6), 10);
    expect(challengeXp(3), 5);
    expect(challengeXp(2), 0);
  });

  test('المجموعات تتفتح ربع بربع', () async {
    final none = await makeController(_saved(8));
    expect(none.openChallengeSets('A1'), isEmpty);
    final first = await makeController(_saved(9));
    expect(first.openChallengeSets('A1').map((s) => s.quarter).toSet(), {1});
    expect(first.openChallengeSets('A1'), hasLength(5));
    expect(first.openChallengeSets('A2'), isEmpty);
    // مستوى قبل المستوى اللي بدا منو: الكل.
    final placed = await makeController({'placement.level': 'A2'});
    expect(placed.openChallengeSets('A1'), hasLength(20));
    expect(placed.openChallengeSets('A2'), isEmpty);
  });

  test('يلعب المجموعات الجديدة قبل ما يعاود، وما يعاودش الأخيرة', () async {
    final c = await makeController(_saved(9));
    final random = Random(3);
    final seen = <String>{};
    for (var i = 0; i < 5; i++) {
      final set = c.nextChallengeSet('A1', random)!;
      expect(seen.add(set.id), isTrue);
      await c.recordChallenge(
        set,
        correct: 1,
        elapsed: const Duration(seconds: 90),
      );
    }
    var last = seen.last;
    for (var i = 0; i < 20; i++) {
      final set = c.nextChallengeSet('A1', random)!;
      expect(set.id, isNot(last));
      last = set.id;
      await c.recordChallenge(set, correct: 1, elapsed: Duration.zero);
    }
  });

  test(
    'XP: 30 في النهار على الأكثر، داخل حدّ 300، ونهار جديد من جديد',
    () async {
      final c = await makeController(_saved(9));
      final sets = c.openChallengeSets('A1');
      Future<void> play(int i, int correct) => c.recordChallenge(
        sets[i],
        correct: correct,
        elapsed: const Duration(seconds: 80),
      );
      await play(0, 9);
      expect(c.challengeXpToday, 10);
      await play(1, 4);
      expect(c.challengeXpToday, 15);
      await play(2, 1);
      expect(c.challengeXpToday, 15);
      await play(3, 10);
      await play(4, 10);
      expect(c.challengeXpToday, 30);
      await play(0, 10);
      expect(c.challengeXpToday, 30);
      expect(c.xpToday, 30);
      expect(c.activeToday, isTrue);
      testNow = testNow.add(const Duration(days: 1));
      expect(c.challengeXpToday, 0);
      await play(0, 10);
      expect(c.challengeXpToday, 10);
      expect(c.totalXp, 40);
    },
  );

  test('أحسن نتيجة تقعد على الهاتف، وما تدخلش في المزامنة', () async {
    final c = await makeController(_saved(9));
    final set = c.openChallengeSets('A1').first;
    await c.recordChallenge(
      set,
      correct: 8,
      elapsed: const Duration(seconds: 70),
    );
    await c.recordChallenge(
      set,
      correct: 3,
      elapsed: const Duration(seconds: 70),
    );
    expect(c.bestChallenge('A1')!.points, 90);
    expect(c.bestChallenge('A2'), isNull);
    final store = await ProgressStore.open();
    expect(store.loadChallengeResults()[set.id]!.points, 90);
    expect(store.exportPart(SyncPart.core).toString(), isNot(contains('ms:')));
    final again = await ProgressController.load(clock: testClock);
    expect(again.bestChallenge('A1')!.points, 90);
  });

  test('الدمج: نفس التحدّي في الزوز يتحسب مرّة وحدة', () {
    Json core(int xp, List<String> keys) => {
      'motivation': {
        'keys': keys,
        'xp': {'2026-12-03': xp},
      },
    };
    const key = 'challenge:2026-12-03:1:10';
    final merged = mergeProgress(
      SyncPart.core,
      base: null,
      local: core(10, [key]),
      remote: core(10, [key]),
    );
    expect((merged['motivation']! as Map)['xp'], {'2026-12-03': 10});
  });

  testWidgets('«تعلّم»: مقفول قبل الربع الأوّل، ومفتوح من بعدو', (
    tester,
  ) async {
    await pumpApp(tester, _saved(8));
    await tester.tap(find.text(arL10n.navLearn));
    await tester.pumpAndSettle();
    final tile = byKey('challenge-A1');
    await tester.scrollUntilVisible(
      tile,
      200,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    expect(
      find.text(arL10n.challengeLocked(arL10n.countLessonsOblique(9))),
      findsOneWidget,
    );
    await tapVisible(tester, tile);
    expect(find.byType(ChallengeScreen), findsNothing);
  });

  testWidgets('تحدّي كامل: 8 صحاح، غلطة، ووقت وفى', (tester) async {
    final c = await pumpApp(tester, _saved(9));
    await openChallenge(tester);
    expect(ScreenGuard.isActive, isTrue);
    expect(byKey('challenge-best'), findsNothing);
    await startChallenge(tester);
    expect(find.text('1 / 10'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('10'), findsOneWidget);

    final wrongKey = currentChallengeKey(tester);
    await answerChallenge(tester, c, correctly: false);
    expect(find.text('2 / 10'), findsOneWidget);
    final missedKey = currentChallengeKey(tester);
    await tester.pump(const Duration(milliseconds: 15100));
    await tester.pump();
    expect(find.text('3 / 10'), findsOneWidget);
    for (var i = 0; i < 8; i++) {
      await answerChallenge(tester, c, correctly: true);
    }
    await tester.pumpAndSettle();

    // 7 + 15 + 8 × 2 = 38 ثانية: 80 + 20.
    expect(find.text('100 / 120'), findsOneWidget);
    expect(byKey('challenge-new-best'), findsOneWidget);
    expect(byKey('challenge-xp'), findsOneWidget);
    expect(find.text(arL10n.challengeCorrect(8, 10)), findsOneWidget);
    expect(c.challengeXpToday, 10);
    expect(c.bestChallenge('A1')!.points, 100);
    final list = find.byType(Scrollable).hitTestable().last;
    for (final key in [wrongKey, missedKey]) {
      await tester.scrollUntilVisible(
        byKey('wrong-$key'),
        200,
        scrollable: list,
      );
    }
    expect(find.text(arL10n.challengeNoAnswer), findsOneWidget);

    // «العب مرّة أخرى»: أسئلة أخرى من الأوّل.
    await startChallenge(tester, 'challenge-again');
    expect(find.text('1 / 10'), findsOneWidget);
    expect(currentChallengeKey(tester), isNot(wrongKey));
  });

  for (final lang in AppLanguage.values) {
    testWidgets('${lang.code}: الترجمة مخبّية وقت اللعب، وتظهر مع الأغلاط', (
      tester,
    ) async {
      useOpenLanguages(AppLanguage.values.toSet());
      final c = await pumpApp(tester, _saved(9));
      await tester.runAsync(() => c.setLanguage(lang));
      expect(c.language, lang);
      await tester.pumpAndSettle();
      await openChallenge(tester);
      await startChallenge(tester);
      final l10n = lookupAppLocalizations(lang.locale);
      final translations = <String, String>{};
      for (var i = 0; i < 10; i++) {
        final key = currentChallengeKey(tester);
        final exercise = [
          for (final s in c.openChallengeSets('A1'))
            ...ChallengeCatalog.questions(s, c.levelDefinitions, l10n),
        ].firstWhere((q) => q.key == key).exercise;
        if (exercise is FillBlankExercise) {
          translations[key] = exercise.translation;
          expect(
            find.textContaining(exercise.translation, findRichText: true),
            findsNothing,
            reason: key,
          );
        }
        await answerChallenge(tester, c, correctly: false);
      }
      expect(translations, isNotEmpty);
      await tester.pumpAndSettle();
      final list = find.byType(Scrollable).hitTestable().last;
      for (final MapEntry(:key, :value) in translations.entries) {
        await tester.scrollUntilVisible(
          find.descendant(
            of: byKey('wrong-$key'),
            matching: find.textContaining(value, findRichText: true),
          ),
          200,
          scrollable: list,
        );
      }
    });
  }

  testWidgets('كل الأجوبة بالوقت الواقف: 0 نقطة وبلا XP', (tester) async {
    final c = await pumpApp(tester, _saved(9));
    await openChallenge(tester);
    await startChallenge(tester);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 15100));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('0 / 120'), findsOneWidget);
    expect(byKey('challenge-new-best'), findsNothing);
    expect(byKey('challenge-xp'), findsNothing);
    expect(c.xpToday, 0);
  });

  testWidgets('الحركة مطفيّة في الهاتف: السؤال يقعد 15 ثانية', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpApp(tester, _saved(9));
    await openChallenge(tester);
    await startChallenge(tester);
    await tester.pump(const Duration(seconds: 14));
    expect(find.text('1 / 10'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.text('2 / 10'), findsOneWidget);
  });

  testWidgets('الخروج وسط التحدّي يسأل، وما يحسب شي', (tester) async {
    final c = await pumpApp(tester, _saved(9));
    await openChallenge(tester);
    await startChallenge(tester);
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(arL10n.challengeExitQuestion), findsOneWidget);
    await tester.tap(find.text(arL10n.exit));
    await tester.pumpAndSettle();
    expect(find.byType(ChallengeScreen), findsNothing);
    expect(ScreenGuard.isActive, isFalse);
    expect(c.bestChallenge('A1'), isNull);
    expect(c.xpToday, 0);
  });

  testWidgets('وصل لـ30 XP: يقولها، ويلعب بلا XP', (tester) async {
    final c = await pumpApp(tester, _saved(9));
    for (final set in c.openChallengeSets('A1').take(3)) {
      await c.recordChallenge(
        set,
        correct: 10,
        elapsed: const Duration(seconds: 50),
      );
    }
    await openChallenge(tester);
    expect(byKey('challenge-best'), findsOneWidget);
    await startChallenge(tester);
    for (var i = 0; i < 10; i++) {
      await answerChallenge(tester, c, correctly: true);
    }
    await tester.pumpAndSettle();
    expect(byKey('challenge-capped'), findsOneWidget);
    expect(byKey('challenge-xp'), findsNothing);
    expect(find.text(arL10n.challengeAllCorrect), findsOneWidget);
    expect(c.challengeXpToday, Xp.challengeDailyCap);
  });
}

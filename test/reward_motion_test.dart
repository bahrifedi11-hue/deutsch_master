// حركات المكافآت: XP، السلسلة، الهدف، الصعود في الترتيب. قصار، تحترم
// «إزالة الحركات»، تستنّى حتى يرجع الطالب للشاشة، والأصوات مطفية من الأصل.
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_card.dart';
import 'package:deutsch_master/widgets/confetti.dart';
import 'package:deutsch_master/widgets/reward_motion.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String key) => find.byKey(ValueKey(key));

final _lesson = Course.levels.first.lessons.first;

Future<void> _answer(ProgressController c, int i) => c.recordAnswer(
  _lesson,
  LessonPart.grammar,
  _lesson.exercises[i],
  correct: true,
);

/// الأصوات اللي طلبها التطبيق.
List<String> _sounds(WidgetTester tester) {
  final played = <String>[];
  const channel = MethodChannel('deutsch_master/sfx');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    played.add('${call.arguments}');
    return null;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return played;
}

/// قدّاش تقعد الحركة قبل ما الشاشة تهدا.
Future<Duration> _settleTime(WidgetTester tester) async {
  var time = Duration.zero;
  const step = Duration(milliseconds: 50);
  while (tester.binding.hasScheduledFrame) {
    await tester.pump(step);
    time += step;
    expect(time, lessThan(const Duration(seconds: 3)));
  }
  return time;
}

void main() {
  test('كل حركة أقلّ من 1.5 ثانية', () {
    const limit = Duration(milliseconds: 1500);
    expect(rewardMotion, lessThan(limit));
    expect(Confetti.duration, lessThan(limit));
  });

  testWidgets('XP: «+5» تطير، العدّاد يكبر، وتوفى بسرعة', (tester) async {
    final played = _sounds(tester);
    final c = await pumpApp(tester);
    expect(_key('xp-fly'), findsNothing, reason: 'فتح التطبيق بلا حركة');
    await _answer(c, 0);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(_key('xp-fly'), findsOneWidget);
    expect(find.text('+5 XP'), findsOneWidget);
    expect(
      await _settleTime(tester),
      lessThan(const Duration(milliseconds: 1500)),
    );
    expect(_key('xp-fly'), findsNothing);
    expect(
      find.descendant(of: _key('home-xp'), matching: find.text('5')),
      findsOneWidget,
    );
    expect(played, isEmpty, reason: 'الأصوات مطفية من الأصل');
  });

  testWidgets('XP في شاشة أخرى: الحركة تستنّى الرجوع', (tester) async {
    final c = await pumpApp(tester);
    await tester.tap(find.text(arL10n.navExams));
    await tester.pumpAndSettle();
    await _answer(c, 0);
    await tester.pumpAndSettle();
    await tester.tap(find.text(arL10n.navHome));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(_key('xp-fly'), findsOneWidget);
    await tester.pumpAndSettle();

    // نفس الشي كي شاشة كاملة فوق الرئيسية.
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pumpAndSettle();
    await _answer(c, 1);
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(_key('xp-fly'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: _key('home-xp'), matching: find.text('10')),
      findsOneWidget,
    );
  });

  testWidgets('«إزالة الحركات»: القيمة الجديدة في الحين', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await pumpApp(tester);
    await _answer(c, 0);
    await tester.pump();
    expect(_key('xp-fly'), findsNothing);
    expect(
      find.descendant(of: _key('home-xp'), matching: find.text('5')),
      findsOneWidget,
    );
  });

  testWidgets('السلسلة: اللهب يكبر كي تزيد، ويرجع لحجمو', (tester) async {
    final c = await pumpApp(tester);
    double scale() => tester
        .widget<Transform>(
          find
              .descendant(
                of: find.byType(StreakFlame),
                matching: find.byType(Transform),
              )
              .first,
        )
        .transform
        .getMaxScaleOnAxis();
    expect(scale(), 1);
    await _answer(c, 0);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scale(), greaterThan(1.2));
    await tester.pumpAndSettle();
    expect(scale(), closeTo(1, .001));
  });

  testWidgets('هدف اليوم: الحلقة تتعمّر بالشوية', (tester) async {
    Widget ring(double value) => MaterialApp(home: Center(child: _Ring(value)));
    double shown() => tester
        .widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator),
        )
        .value!;
    await tester.pumpWidget(ring(0));
    await tester.pumpWidget(ring(1));
    await tester.pump(const Duration(milliseconds: 200));
    expect(shown(), inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(shown(), 1);
  });

  testWidgets('الترتيب: الصعود بسهم ورسالة، مرّة وحدة', (tester) async {
    final played = _sounds(tester);
    final server = FakeLeaderboard()
      ..add('u1', 100)
      ..add('u2', 7)
      ..add('u3', 6);
    final c = await pumpApp(
      tester,
      const {'settings.sounds': true},
      true,
      FakeAuth(
        user: const AuthUser(
          uid: 'lina',
          email: 'lina@example.com',
          emailVerified: true,
        ),
      ),
      FakeBackend(),
      server,
    );
    Future<void> open() async {
      await scrollTo(tester, _key('leaderboard-tile'));
      await tapVisible(tester, _key('leaderboard-tile'));
    }

    await _answer(c, 0);
    await open();
    expect(tester.widget<Text>(_key('leaderboard-rank')).data, '4');
    expect(_key('leaderboard-climb'), findsNothing, reason: 'أوّل زيارة');

    await _answer(c, 1);
    testNow = testNow.add(const Duration(minutes: 1));
    played.clear();
    await tapVisible(tester, _key('leaderboard-refresh'));
    expect(tester.widget<Text>(_key('leaderboard-rank')).data, '2');
    expect(find.text(arL10n.leaderboardClimbed(2)), findsOneWidget);
    expect(played, contains('reward'));
    // السطور في بلايصها: لينا بين u1 وu2.
    final y = [
      for (final uid in ['u1', 'lina', 'u2', 'u3'])
        tester.getTopLeft(_key('leaderboard-$uid')).dy,
    ];
    expect(y, [...y]..sort());

    Navigator.of(tester.element(_key('leaderboard-climb'))).pop();
    await tester.pumpAndSettle();
    await open();
    expect(_key('leaderboard-climb'), findsNothing);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('«حسابي»: الأصوات مطفية، وتتشعل بمفتاح', (tester) async {
    final played = _sounds(tester);
    final c = await pumpApp(tester);
    expect(c.soundsEnabled, isFalse);
    await tester.tap(find.text(arL10n.navProfile));
    await tester.pumpAndSettle();
    await scrollTo(tester, _key('sound-switch'));
    await tapVisible(tester, _key('sound-switch'));
    expect(c.soundsEnabled, isTrue);
    expect(played, ['reward']);
    await tapVisible(tester, _key('sound-switch'));
    expect(c.soundsEnabled, isFalse);
    expect(played, hasLength(1));
  });

  testWidgets('«حسابي»: الحركات تتطفى في التطبيق الكل', (tester) async {
    final c = await pumpApp(tester);
    bool still() => MediaQuery.disableAnimationsOf(
      tester.element(find.byType(Scaffold).last),
    );
    expect(c.motionEnabled, isTrue);
    expect(still(), isFalse);
    await tester.tap(find.text(arL10n.navProfile));
    await tester.pumpAndSettle();
    await scrollTo(tester, _key('motion-switch'));
    await tapVisible(tester, _key('motion-switch'));
    expect(c.motionEnabled, isFalse);
    expect(still(), isTrue);
    // المفتاح قعد في بلاصتو: الصفحة ما رجعتش لفوق.
    await tapVisible(tester, _key('motion-switch'));
    expect(still(), isFalse);
  });

  test('النصوص بالثلاث لغات', () {
    final all = [
      for (final language in AppLanguage.values)
        lookupAppLocalizations(language.locale),
    ];
    for (final read in <String Function(AppLocalizations)>[
      (l) => l.soundTitle,
      (l) => l.motionSubtitle,
      (l) => l.settingsTitle,
      (l) => l.soundSubtitle,
      (l) => l.leaderboardClimbed(3),
      (l) => l.battleLostCheer,
      (l) => l.battleWon,
    ]) {
      expect(all.map(read).toSet(), hasLength(AppLanguage.values.length));
    }
  });
}

class _Ring extends StatelessWidget {
  const _Ring(this.value);

  final double value;

  @override
  Widget build(BuildContext context) =>
      ProgressRing(value: value, child: const SizedBox());
}

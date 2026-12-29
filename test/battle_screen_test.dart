// شاشات المعارك: «تعلّم»، الدخول، الرمز، اللعب، الخروج، الشبكة، والشكل
// بالثلاث لغات على الشاشات الصغار.
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/battle.dart';
import 'package:deutsch_master/models/leaderboard.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/screens/battle/battle_screen.dart';
import 'package:deutsch_master/screens/battle/battles_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/battle_backend.dart';
import 'package:deutsch_master/services/screen_guard.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/battle_controller.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/confetti.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';
import 'support/challenge_play.dart';

const _lina = AuthUser(
  uid: 'lina',
  email: 'lina@example.com',
  emailVerified: true,
);

Map<String, Object> _saved([int lessons = 9]) => {
  'placement.level': 'A1',
  'progress.completed_lessons': [
    for (final l in Course.levels[1].lessons.take(lessons)) l.id,
  ],
};

Future<ProgressController> _app(
  WidgetTester tester,
  FakeBattles server, {
  AuthUser? user = _lina,
  Map<String, Object>? saved,
}) => pumpApp(
  tester,
  saved ?? _saved(),
  true,
  FakeAuth(user: user),
  FakeBackend(),
  null,
  server,
);

/// `pumpAndSettle` يستنّى الدوران: هنا الخادم في الذاكرة ويجاوب في الحين.
Future<void> _open(WidgetTester tester, {String level = 'A1'}) async {
  BattlesScreen.open(tester.element(find.byType(AppNavBar)), level).ignore();
  await tester.pumpAndSettle();
}

Future<void> _start(WidgetTester tester) async {
  await tester.tap(byKey('battle-start'));
  for (var i = 0; i < 4; i++) {
    await tester.pump();
  }
}

Future<void> _playAll(
  WidgetTester tester,
  ProgressController c, {
  required int correct,
}) async {
  for (var i = 0; i < 10; i++) {
    await answerChallenge(tester, c, correctly: i < correct);
  }
  await tester.pumpAndSettle();
}

/// معركة عشوائية متاع [host]، لعبها وتستنّى خصم.
Battle _waiting(String host, int correct, {String id = 'WAIT2345'}) => Battle(
  id: id,
  levelCode: 'A1',
  quarter: 1,
  setId: 'a1-battle-02',
  order: const [4, 1, 7, 0, 9, 2, 8, 3, 6, 5],
  open: true,
  host: host,
  createdAt: DateTime(2026, 12, 3, 11),
  hostStartedAt: DateTime(2026, 12, 3, 11),
  hostScore: BattleScore.of(
    correct: correct,
    elapsed: const Duration(seconds: 70),
  ),
);

final _arabic = RegExp(r'[\u0600-\u06FF]');

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });
  setUp(() {
    var seed = 0;
    BattleController.createRandom = () => Random(seed++);
  });
  tearDown(() => BattleController.createRandom = Random.secure);

  testWidgets('«تعلّم»: حذا التحدّي، وتتفتح كي يكمّل الربع', (tester) async {
    Future<void> learn() async {
      await tester.tap(find.text(arL10n.navLearn));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        byKey('challenge-A1'),
        200,
        scrollable: find.byType(Scrollable).hitTestable().first,
      );
      await tester.pumpAndSettle();
    }

    // بلا حسابات في النسخة: ما تظهرش.
    await pumpApp(tester, _saved());
    await learn();
    expect(byKey('battles-A1'), findsNothing);
    await tester.pumpWidget(const SizedBox());

    await _app(tester, FakeBattles(), saved: _saved(8));
    await learn();
    await tapVisible(tester, byKey('battles-A1'));
    expect(find.byType(BattlesScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());

    await _app(tester, FakeBattles(), user: null);
    await learn();
    expect(find.text(arL10n.battleSignIn), findsOneWidget);
    await tapVisible(tester, byKey('battles-A1'));
    expect(find.byType(BattlesScreen), findsOneWidget);
  });

  testWidgets('بلا حساب: زرّ الدخول برك، ومن بعد ينجم يلعب', (tester) async {
    final server = FakeBattles();
    await _app(tester, server, user: null);
    await _open(tester);
    expect(find.text(arL10n.battleSignIn), findsOneWidget);
    expect(byKey('battle-random'), findsNothing);
    expect(server.loads, 0);
    await tapVisible(tester, byKey('battles-account'));
    expect(find.byType(AccountScreen), findsOneWidget);
    await tapVisible(tester, byKey('account-google'));
    Navigator.of(tester.element(find.byType(AccountScreen))).pop();
    await tester.pumpAndSettle();
    expect(byKey('battle-random'), findsOneWidget);
    expect(byKey('battles-empty', skip: false), findsOneWidget);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('بريد موش مؤكَّد: يقولها', (tester) async {
    await _app(
      tester,
      FakeBattles(),
      user: const AuthUser(uid: 'lina', email: 'lina@example.com'),
    );
    await _open(tester);
    expect(find.text(arL10n.battleVerify), findsOneWidget);
    expect(byKey('battle-random'), findsNothing);
  });

  testWidgets('خسارة: رسالة لطيفة، بلا كأس ولا قصاصات', (tester) async {
    final server = FakeBattles();
    final lost = _waiting('omar', 9);
    server.battles['WAIT2345'] = Battle(
      id: lost.id,
      levelCode: lost.levelCode,
      quarter: lost.quarter,
      setId: lost.setId,
      order: lost.order,
      open: true,
      host: lost.host,
      guest: 'lina',
      createdAt: lost.createdAt,
      hostStartedAt: lost.hostStartedAt,
      hostScore: lost.hostScore,
      guestStartedAt: lost.hostStartedAt,
      guestScore: BattleScore.of(
        correct: 3,
        elapsed: const Duration(seconds: 90),
      ),
    );
    await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-WAIT2345'));
    expect(find.text(arL10n.battleLost), findsOneWidget);
    expect(find.text(arL10n.battleLostCheer), findsOneWidget);
    expect(byKey('battle-cup'), findsNothing);
    expect(find.byType(Confetti), findsNothing);
  });

  testWidgets('عشوائية كاملة: نفس الترتيب، نتيجة الخصم بعد اللعب برك، وXP', (
    tester,
  ) async {
    final server = FakeBattles();
    server.battles['WAIT2345'] = _waiting('omar', 5);
    final c = await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-random'));
    final omar = arL10n.leaderboardStudent(studentNumber('omar'));
    expect(find.text(arL10n.battleVs(omar)), findsOneWidget);
    expect(find.textContaining('50'), findsNothing);
    expect(ScreenGuard.isActive, isFalse);
    await _start(tester);
    expect(find.text('1 / 10'), findsOneWidget);
    expect(ScreenGuard.isActive, isTrue);
    final set = c
        .openChallengeSets('A1')
        .firstWhere((s) => s.id == 'a1-battle-02');
    final keys = set.items.keys.toList();
    for (final i in _waiting('omar', 5).order) {
      expect(currentChallengeKey(tester), keys[i]);
      await answerChallenge(tester, c, correctly: i != 0);
    }
    await tester.pumpAndSettle();
    expect(find.text(arL10n.battleWon), findsOneWidget);
    expect(byKey('battle-cup'), findsOneWidget);
    expect(find.byType(Confetti), findsOneWidget);
    final battle = server.battles['WAIT2345']!;
    expect(battle.guestScore!.correct, 9);
    expect(server.answers['WAIT2345/lina'], hasLength(10));
    expect(
      find.descendant(
        of: byKey('battle-theirs-omar'),
        matching: find.text('50'),
      ),
      findsOneWidget,
    );
    // 5 للعب و5 للربح.
    expect(c.challengeXpToday, 10);
    expect(byKey('battle-xp'), findsOneWidget);
    await tester.scrollUntilVisible(
      byKey('wrong-${keys[0]}'),
      200,
      scrollable: find.byType(Scrollable).hitTestable().last,
    );
    expect(find.textContaining('@'), findsNothing, reason: 'البريد');
    // القائمة فيها النتيجة، وما تتلعبش مرّة أخرى.
    Navigator.of(tester.element(find.byType(BattleScreen))).pop();
    await tester.pumpAndSettle();
    expect(ScreenGuard.isActive, isFalse);
    await tapVisible(tester, byKey('battle-WAIT2345', skip: false));
    expect(byKey('battle-start'), findsNothing);
    expect(byKey('battle-result'), findsOneWidget);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('ضدّ نتيجة مسجّلة: يقولها', (tester) async {
    final server = FakeBattles();
    server.battles['WAIT2345'] = _waiting('omar', 10).copyWith(guest: 'sami');
    final c = await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-random'));
    expect(byKey('battle-recorded'), findsOneWidget);
    await _start(tester);
    await _playAll(tester, c, correct: 4);
    expect(find.text(arL10n.battleLost), findsOneWidget);
    expect(find.text(arL10n.battleRecorded), findsOneWidget);
    expect(c.challengeXpToday, 5);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('صاحبو: الرمز، النسخ، واللعب قبل ما يدخل', (tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add('${(call.arguments as Map)['text']}');
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final server = FakeBattles();
    final c = await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-friend'));
    final id = server.battles.keys.single;
    expect(
      tester.widget<Text>(byKey('battle-code-text')).data,
      '${id.substring(0, 4)} ${id.substring(4)}',
    );
    await tapVisible(tester, byKey('battle-copy'));
    expect(findBattleCode(copied.single), id);
    expect(find.text(arL10n.battleCopied), findsOneWidget);
    // «إرسال» بلا كود أصلي (iOS): ينسخ.
    const share = MethodChannel('deutsch_master/share');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      share,
      (_) async => throw MissingPluginException(),
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        share,
        null,
      ),
    );
    await tapVisible(tester, byKey('battle-share'));
    expect(copied, hasLength(2));
    await _start(tester);
    await _playAll(tester, c, correct: 7);
    expect(find.text(arL10n.battleWaitingOpponent), findsOneWidget);
    expect(byKey('battle-code-card', skip: false), findsOneWidget);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('الدخول بالرمز: الغلطة تتقال، والصحيح يفتح المعركة', (
    tester,
  ) async {
    final server = FakeBattles();
    server.battles['FRND2345'] = Battle(
      id: 'FRND2345',
      levelCode: 'A1',
      quarter: 1,
      setId: 'a1-battle-01',
      order: const [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
      open: false,
      host: 'omar',
      createdAt: DateTime(2026, 12, 3, 11),
    );
    await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-code'));
    Future<void> join(String text) async {
      await tester.enterText(byKey('battle-code-field'), text);
      await tester.tap(byKey('battle-code-join'));
      await tester.pumpAndSettle();
    }

    await join('XXXX2345');
    expect(find.text(arL10n.battleNotFound), findsOneWidget);
    await join(arL10n.battleInvite('FRND2345'));
    expect(find.byType(BattleScreen), findsOneWidget);
    expect(byKey('battle-start'), findsOneWidget);
    expect(server.battles['FRND2345']!.guest, 'lina');
  });

  testWidgets('الخروج وسط المعركة: الأجوبة تتبعث والباقي غالط', (tester) async {
    final server = FakeBattles();
    server.battles['WAIT2345'] = _waiting('omar', 9);
    final c = await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-random'));
    await _start(tester);
    await answerChallenge(tester, c, correctly: true);
    await answerChallenge(tester, c, correctly: true);
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(arL10n.battleExitQuestion), findsOneWidget);
    await tester.tap(find.text(arL10n.exit));
    await tester.pumpAndSettle();
    expect(find.text(arL10n.battleLost), findsOneWidget);
    final answers = server.answers['WAIT2345/lina']!;
    expect(answers.where((a) => a == battleNoAnswer), hasLength(8));
    expect(server.battles['WAIT2345']!.guestScore!.correct, 2);
    expect(c.challengeXpToday, 0);
    await tester.pump(const Duration(minutes: 6));
  });

  testWidgets('بلا شبكة: البداية والنتيجة يتعاودو', (tester) async {
    final server = FakeBattles();
    server.battles['WAIT2345'] = _waiting('omar', 5);
    final c = await _app(tester, server);
    await _open(tester);
    await tapVisible(tester, byKey('battle-random'));
    server.failWith = SyncProblem.offline;
    await tester.tap(byKey('battle-start'));
    await tester.pumpAndSettle();
    expect(find.text(arL10n.battleOffline), findsOneWidget);
    server.failWith = null;
    await _start(tester);
    server.failWith = SyncProblem.offline;
    await _playAll(tester, c, correct: 10);
    expect(find.text(arL10n.battleSendFailed), findsOneWidget);
    // ما يخرجش بلا ما يعرف.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(arL10n.battleUnsentMessage), findsOneWidget);
    await tester.tap(find.text(arL10n.cancel));
    await tester.pumpAndSettle();
    server.failWith = null;
    await tester.tap(byKey('battle-send-again'));
    await tester.pumpAndSettle();
    expect(find.text(arL10n.battleWon), findsOneWidget);
    await tester.pump(const Duration(minutes: 6));
  });

  for (final language in AppLanguage.values) {
    for (final (width, scale) in [(320.0, 1.0), (360.0, 1.3)]) {
      testWidgets('${language.name}: عرض $width، خط ×$scale', (tester) async {
        final server = FakeBattles();
        final c = await _app(tester, server, saved: {'placement.level': 'B2'});
        tester.view.physicalSize = Size(width * 3, 2100);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        addTearDown(() => c.developerMode = false);
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(language.locale);
        expect(findBattleCode(l10n.battleInvite('ABCD2345')), 'ABCD2345');

        void check(String where) {
          expect(tester.takeException(), isNull, reason: where);
          final texts = tester.renderObjectList<RenderParagraph>(
            find.byType(RichText),
          );
          expect(
            texts
                .where((p) => p.hasSize && p.didExceedMaxLines)
                .map((p) => p.text.toPlainText()),
            isEmpty,
            reason: where,
          );
          if (language == AppLanguage.arabic) return;
          expect(
            texts.map((p) => p.text.toPlainText()).where(_arabic.hasMatch),
            isEmpty,
            reason: where,
          );
        }

        Future<void> scan(String where) async {
          final list = find.byType(Scrollable).hitTestable().last;
          for (var i = 0; i < 8; i++) {
            check('$where $i');
            await tester.drag(list, const Offset(0, -350));
            await tester.pump();
          }
          await tester.pumpAndSettle();
        }

        // كل حالة في القائمة.
        final done = _waiting('lina', 7, id: 'DONE2345');
        server.battles.addAll({
          for (final b in [
            done,
            _waiting('lina', 9, id: 'DRAW2345').copyWith(
              guest: 'omar',
              guestScore: done.hostScore,
              ghost: BattleGhost(
                battleId: 'X',
                uid: deletedStudent,
                score: done.hostScore!,
              ),
            ),
            _waiting('omar', 9, id: 'TURN2345').copyWith(guest: 'lina'),
          ])
            b.id: b,
        });
        await _open(tester);
        await scan('list');
        for (final id in ['DONE2345', 'DRAW2345', 'TURN2345']) {
          BattleScreen.open(
            tester.element(find.byType(BattlesScreen)),
            id,
          ).ignore();
          await tester.pumpAndSettle();
          await scan(id);
          Navigator.of(tester.element(find.byType(BattleScreen))).pop();
          await tester.pumpAndSettle();
        }
        final screen = tester.element(find.byType(BattlesScreen));
        final battles = AccountScope.maybeOf(screen)!.battles!;
        final mine = await tester.runAsync(
          () => battles.challengeFriend('A1', 1),
        );
        if (!screen.mounted) return;
        BattleScreen.open(screen, mine!.id).ignore();
        await tester.pumpAndSettle();
        check('code');
        await _start(tester);
        for (var i = 0; i < 10; i++) {
          check('question $i');
          await answerChallenge(tester, c, correctly: i.isEven);
        }
        await tester.pumpAndSettle();
        await scan('result');
        await tester.pump(const Duration(minutes: 6));
      });
    }
  }
}

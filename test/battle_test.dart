// المعارك بين الطلبة: الرمز، النتيجة، المعركة العشوائية، الوقت، XP، وحذف
// الحساب. الشاشات في `battle_screen_test.dart`، وقواعد الخادم في
// `test_rules/battles.test.js`.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/battle.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/battle_backend.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/battle_controller.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// طالب كمّل الربع الأوّل من A1 (9 دروس).
final _saved = <String, Object>{
  'placement.level': 'A1',
  'progress.completed_lessons': [
    for (final l in Course.levels[1].lessons.take(9)) l.id,
  ],
};

class _Phone {
  _Phone(this.progress, this.auth, this.account);

  final ProgressController progress;
  final FakeAuth auth;
  final AccountController account;

  BattleController get battles => account.battles!;

  /// يلعب المعركة كاملة في [seconds] ثانية.
  Future<Battle> play(Battle b, int correct, {int seconds = 50}) async {
    expect(await battles.start(b.id), isTrue);
    testNow = testNow.add(Duration(seconds: seconds));
    return battles.finish(
      b.id,
      List.filled(10, 0),
      correct: correct,
      answering: Duration(seconds: seconds),
    );
  }
}

Future<_Phone> _phone(
  FakeBattles server,
  String uid, {
  bool verified = true,
  Map<String, Object>? saved,
}) async {
  // makeController يرجّع الساعة: نخلّيوها كيف ما هي.
  final before = testNow;
  final progress = await makeController(saved ?? _saved);
  testNow = before;
  final auth = FakeAuth(
    user: AuthUser(
      uid: uid,
      email: '$uid@example.com',
      emailVerified: verified,
    ),
  );
  final account = AccountController(
    auth,
    progress: progress,
    backend: FakeBackend(),
    battles: server,
  );
  addTearDown(account.dispose);
  await account.sync!.sync();
  await pumpEventQueue();
  return _Phone(progress, auth, account);
}

final _start = DateTime(2026, 12, 3, 12);

Battle _battle({
  String id = 'ABCD2345',
  String host = 'lina',
  String guest = '',
  bool open = true,
  String set = 'a1-battle-01',
  DateTime? createdAt,
  DateTime? hostStartedAt,
  BattleScore? hostScore,
  BattleScore? guestScore,
  BattleGhost? ghost,
}) => Battle(
  id: id,
  levelCode: 'A1',
  quarter: 1,
  setId: set,
  order: const [9, 8, 7, 6, 5, 4, 3, 2, 1, 0],
  open: open,
  host: host,
  guest: guest,
  createdAt: createdAt ?? _start,
  hostStartedAt: hostStartedAt,
  hostScore: hostScore,
  guestScore: guestScore,
  ghost: ghost,
);

BattleScore _score(int correct, [int seconds = 50]) => BattleScore.of(
  correct: correct,
  elapsed: Duration(seconds: seconds),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    testNow = _start;
    var seed = 0;
    BattleController.createRandom = () => Random(seed++);
  });
  tearDown(() => BattleController.createRandom = Random.secure);

  group('الحسابات', () {
    test('الرمز: 8 حروف بلا لبس، ويتلقى في الرسالة', () {
      final random = Random(1);
      for (var i = 0; i < 50; i++) {
        final code = newBattleCode(random);
        // نفس الشكل في firestore.rules.
        expect(code, matches(r'^[A-HJ-NP-Z2-9]{8}$'));
        expect(findBattleCode(code), code);
        expect(findBattleCode(' ${code.toLowerCase()} '), code);
        expect(
          findBattleCode('${code.substring(0, 4)} ${code.substring(4)}'),
          code,
        );
        expect(findBattleCode('تحدَّني في Deutsch Master: $code!'), code);
      }
      for (final bad in [
        '',
        'ABCD',
        'ABCD1234',
        'ABCDEFGHJ',
        'Deutsch Master',
      ]) {
        expect(findBattleCode(bad), isNull, reason: bad);
      }
    });

    test('أكثر نقاط يربح، التساوي تعادل، واللي ما لعبش يخسر', () {
      final b = _battle(
        guest: 'omar',
        hostScore: _score(8),
        guestScore: _score(7),
      );
      BattleOutcome of(Battle b, String uid, [DateTime? now]) => b.outcome(
        uid,
        b.opponentsOf(uid, now ?? _start).first,
        now ?? _start,
      );
      expect(of(b, 'lina'), BattleOutcome.won);
      expect(of(b, 'omar'), BattleOutcome.lost);
      expect(
        of(b.copyWith(guestScore: _score(8, 55)), 'omar'),
        BattleOutcome.draw,
        reason: 'النقاط برك، موش الثواني',
      );
      // مازال ما لعبش، ومن بعد فاتت 7 أيام. حتى بـ0 نقطة ربح.
      final alone = _battle(guest: 'omar', hostScore: _score(0));
      expect(of(alone, 'lina'), BattleOutcome.waiting);
      expect(of(alone, 'omar'), BattleOutcome.waiting);
      final late = _start.add(battleLifetime);
      expect(of(alone, 'lina', late), BattleOutcome.won);
      expect(of(alone, 'omar', late), BattleOutcome.lost);
      expect(alone.turnOf('omar', late), BattleTurn.missed);
      // بدا وما كمّلش في 3 دقايق.
      final left = _battle(guest: 'omar', hostStartedAt: _start);
      expect(left.turnOf('lina', _start), BattleTurn.running);
      expect(
        left.turnOf('lina', _start.add(battleTimeLimit)),
        BattleTurn.forfeited,
      );
    });

    test('النتيجة المسجّلة خصم، وطالب يدخل من بعد خصم ثاني', () {
      final b = _battle(
        hostScore: _score(8),
        ghost: BattleGhost(battleId: 'X', uid: 'sami', score: _score(5)),
      );
      expect(b.opponentsOf('lina', _start).single.recorded, isTrue);
      expect(b.wonBy('lina', _start), isTrue);
      final joined = b.copyWith(guest: 'omar');
      expect(joined.opponentsOf('lina', _start).map((o) => o.uid), [
        'omar',
        'sami',
      ]);
      // الخصم ما يشوفش النتيجة المسجّلة.
      expect(joined.opponentsOf('omar', _start).single.uid, 'lina');
    });

    test('الوقت: السكتات الصغيرة ما تتحسبش، والتوقّف يتحسب', () {
      const s = Duration(seconds: 1);
      expect(battleElapsed(s * 50, s * 54), s * 50);
      expect(battleElapsed(s * 50, s * 120), s * 114);
    });
  });

  group('معركة عشوائية', () {
    ({Battle? join, BattleGhost? ghost, Battle? source}) pick(
      List<Battle> pool, {
      Set<String> played = const {},
      DateTime? now,
    }) => pickRandomBattle(
      pool,
      uid: 'omar',
      now: now ?? _start,
      playedSets: played,
      openSets: {'a1-battle-01', 'a1-battle-02'},
      random: Random(1),
    );

    test('طالب يستنّى قبل النتيجة المسجّلة، والأقدم الأوّل', () {
      final done = _battle(
        id: 'DDDD2345',
        guest: 'sami',
        hostScore: _score(5),
        guestScore: _score(6),
      );
      final early = _battle(
        id: 'EEEE2345',
        hostScore: _score(5),
        createdAt: _start.subtract(const Duration(days: 2)),
      );
      final later = _battle(id: 'LLLL2345', hostScore: _score(5));
      expect(pick([done, later, early]).join, early);
      final recorded = pick([done]);
      expect(recorded.join, isNull);
      expect(recorded.source, done);
      expect(['lina', 'sami'], contains(recorded.ghost!.uid));
      // مجموعة ما لعبهاش أحسن.
      final other = _battle(
        id: 'OOOO2345',
        set: 'a1-battle-02',
        hostScore: _score(5),
      );
      expect(pick([early, other], played: {'a1-battle-01'}).join, other);
      expect(pick([early], played: {'a1-battle-01'}).join, early);
    });

    test('ما ياخذش معركتو، ولا مجموعة مقفولة، ولا وحدة بلا نتيجة', () {
      for (final b in [
        _battle(host: 'omar', hostScore: _score(5)),
        _battle(set: 'a1-battle-06', hostScore: _score(5)),
        _battle(open: false, hostScore: _score(5)),
        _battle(host: deletedStudent, hostScore: _score(5)),
        _battle(),
      ]) {
        final p = pick([b]);
        expect((p.join, p.ghost), (null, null));
      }
      // معركة فاتت 7 أيام: نتيجة مسجّلة برك.
      final p = pick([
        _battle(hostScore: _score(5)),
      ], now: _start.add(battleLifetime));
      expect(p.join, isNull);
      expect(p.ghost!.uid, 'lina');
    });

    test(
      'الأوّل يستنّى، الثاني يدخل ضدّو، والثالث يلعب ضدّ نتيجة مسجّلة',
      () async {
        final server = FakeBattles();
        final lina = await _phone(server, 'lina');
        final first = await lina.battles.findRandom('A1', 1);
        expect(first.open, isTrue);
        expect(first.ghost, isNull);
        // ما لعبهاش: نفسها ترجع، بلا معركة جديدة.
        expect((await lina.battles.findRandom('A1', 1)).id, first.id);
        await lina.play(first, 8);

        final omar = await _phone(server, 'omar');
        final second = await omar.battles.findRandom('A1', 1);
        expect(second.id, first.id);
        expect(second.setId, first.setId);
        expect(second.order, first.order);
        await omar.play(second, 9);

        final sami = await _phone(server, 'sami');
        final third = await sami.battles.findRandom('A1', 1);
        expect(third.id, isNot(first.id));
        expect(third.ghost!.battleId, first.id);
        expect(third.setId, first.setId);
        expect(third.order, first.order);
        final end = await sami.play(third, 10);
        expect(end.wonBy('sami', testNow), isTrue);
        // بلاصة سامي مفتوحة: الرابع يلعب ضدّو هو.
        final mona = await _phone(server, 'mona');
        expect((await mona.battles.findRandom('A1', 1)).id, third.id);
      },
    );

    test('طالب آخر سبقو للبلاصة: يلقى حاجة أخرى', () async {
      final server = _TakenBattles();
      final first = _battle(host: 'mona', hostScore: _score(5));
      server.battles[first.id] = first;
      final lina = await _phone(server, 'lina');
      final b = await lina.battles.findRandom('A1', 1);
      expect(b.id, isNot(first.id));
      expect(b.host, 'lina');
    });
  });

  test('صاحبو بالرمز: نفس الأسئلة، والربح يزيد XP كي الخصم يلعب', () async {
    final server = FakeBattles();
    final lina = await _phone(server, 'lina');
    final b = await lina.battles.challengeFriend('A1', 1);
    expect(b.open, isFalse);
    expect([...b.order]..sort(), [for (var i = 0; i < 10; i++) i]);
    final omar = await _phone(server, 'omar');
    final joined = await omar.battles.joinByCode('الرمز: ${b.id}');
    expect(joined.problem, isNull);
    expect(joined.battle!.guest, 'omar');

    await lina.play(b, 9);
    expect(lina.progress.challengeXpToday, 5);
    expect(server.battles[b.id]!.hostScore!.points, 110);
    await omar.play(joined.battle!, 6);
    expect(omar.progress.challengeXpToday, 5);
    await lina.battles.refresh(force: true);
    await pumpEventQueue();
    expect(lina.progress.challengeXpToday, 10);
    await lina.battles.refresh(force: true);
    await pumpEventQueue();
    expect(lina.progress.challengeXpToday, 10, reason: 'مرّة وحدة');
    await omar.battles.refresh(force: true);
    expect(omar.progress.challengeXpToday, 5);
  });

  test('الدخول بالرمز: كل حالة ما تنجمش', () async {
    final server = FakeBattles();
    server.battles.addAll({
      for (final b in [
        _battle(id: 'FFFF2345', guest: 'sami'),
        _battle(id: 'PPPP2345', createdAt: _start.subtract(battleLifetime)),
        _battle(id: 'QQQQ2345', set: 'a1-battle-06'),
      ])
        b.id: b,
    });
    final omar = await _phone(server, 'omar');
    for (final (code, problem) in [
      ('hello', BattleJoinProblem.notFound),
      ('NNNN2345', BattleJoinProblem.notFound),
      ('FFFF2345', BattleJoinProblem.full),
      ('PPPP2345', BattleJoinProblem.expired),
      ('QQQQ2345', BattleJoinProblem.locked),
    ]) {
      expect((await omar.battles.joinByCode(code)).problem, problem);
    }
    expect(server.battles.values.where((b) => b.includes('omar')), isEmpty);
    // الرمز متاعو هو: معركتو ترجع.
    final mine = await omar.battles.challengeFriend('A1', 1);
    expect((await omar.battles.joinByCode(mine.id)).battle!.id, mine.id);
  });

  group('ضدّ الغش', () {
    test('البداية والنتيجة مرّة وحدة، حتى من هاتف آخر', () async {
      final server = FakeBattles();
      final lina = await _phone(server, 'lina');
      final b = await lina.battles.challengeFriend('A1', 1);
      expect(await lina.battles.start(b.id), isTrue);
      testNow = testNow.add(const Duration(seconds: 20));
      final other = await _phone(server, 'lina');
      expect(await other.battles.start(b.id), isFalse);
      await lina.battles.finish(
        b.id,
        List.filled(10, 1),
        correct: 4,
        answering: const Duration(seconds: 20),
      );
      expect(await lina.battles.start(b.id), isFalse);
      final again = await lina.battles.finish(
        b.id,
        List.filled(10, 2),
        correct: 10,
        answering: const Duration(seconds: 20),
      );
      expect(again.hostScore!.correct, 4);
      expect(server.answers['${b.id}/lina'], List.filled(10, 1));
    });

    test('التطبيق في الخلفية: الوقت يتحسب؛ وبعد 3 دقايق خسر', () async {
      final server = FakeBattles();
      final lina = await _phone(server, 'lina');
      Future<Battle> play(int wall) async {
        final b = await lina.battles.challengeFriend('A1', 1);
        await lina.battles.start(b.id);
        testNow = testNow.add(Duration(seconds: wall));
        return lina.battles.finish(
          b.id,
          List.filled(10, 0),
          correct: 10,
          answering: const Duration(seconds: 40),
        );
      }

      expect((await play(44)).hostScore!.points, challengeMaxPoints);
      expect((await play(90)).hostScore!.points, 110);
      final late = await play(200);
      expect(late.hostScore, isNull);
      expect(late.turnOf('lina', testNow), BattleTurn.forfeited);
    });

    test(
      'بلا شبكة: البداية اللي ما جاش جوابها تتعاود، والنتيجة كذلك',
      () async {
        final server = FakeBattles();
        final lina = await _phone(server, 'lina');
        final b = await lina.battles.challengeFriend('A1', 1);
        server.loseReply = true;
        await expectLater(
          lina.battles.start(b.id),
          throwsA(isA<SyncFailure>()),
        );
        testNow = testNow.add(const Duration(seconds: 30));
        expect(await lina.battles.start(b.id), isTrue);
        testNow = testNow.add(const Duration(seconds: 50));
        Future<Battle> send() => lina.battles.finish(
          b.id,
          List.filled(10, 0),
          correct: 10,
          answering: const Duration(seconds: 50),
        );
        server.loseReply = true;
        await expectLater(send(), throwsA(isA<SyncFailure>()));
        // 80 ثانية من البداية المسجّلة: +10 برك.
        expect((await send()).hostScore!.points, 110);
        expect(lina.progress.challengeXpToday, 5);
      },
    );

    test('محاولة ما وصلتش أصلاً: الوقت من المحاولة الناجحة', () async {
      final server = FakeBattles();
      final lina = await _phone(server, 'lina');
      final b = await lina.battles.challengeFriend('A1', 1);
      server.failWith = SyncProblem.offline;
      await expectLater(lina.battles.start(b.id), throwsA(isA<SyncFailure>()));
      server.failWith = null;
      testNow = testNow.add(const Duration(minutes: 10));
      final end = await lina.play(b, 10);
      expect(end.hostScore!.points, challengeMaxPoints);
    });
  });

  test('XP: في حدّ 30 مع التحدّي وحدو، والربح موش نشاط', () async {
    final c = await makeController(_saved);
    await c.claimBattleWin('AAAA2345', correct: 8);
    expect(c.xpToday, 5);
    expect(c.activeToday, isFalse);
    for (var i = 0; i < 4; i++) {
      await c.recordBattle('BBB${i}2345', correct: 8);
    }
    expect(c.challengeXpToday, 25);
    await c.recordBattle('CCCC2345', correct: 2);
    expect(c.challengeXpToday, 25, reason: 'أقلّ من 3 صحاح');
    await c.recordChallenge(
      c.openChallengeSets('A1').first,
      correct: 10,
      elapsed: const Duration(seconds: 50),
    );
    expect(c.challengeXpToday, 30);
    await c.recordBattle('DDDD2345', correct: 9);
    await c.claimBattleWin('DDDD2345', correct: 9);
    expect(c.xpToday, 30);
    expect(c.activeToday, isTrue);
    // نهار آخر: معركة قديمة ما تعطيش مرّتين.
    testNow = testNow.add(const Duration(days: 1));
    await c.claimBattleWin('AAAA2345', correct: 8);
    expect(c.xpToday, 0);
  });

  test('بريد موش مؤكَّد: ما يقرا ما يكتب', () async {
    final server = FakeBattles();
    final p = await _phone(server, 'lina', verified: false);
    await p.battles.refresh();
    expect(server.loads, 0);
    await expectLater(
      p.battles.challengeFriend('A1', 1),
      throwsA(isA<SyncFailure>()),
    );
    expect(server.battles, isEmpty);
  });

  test('القراءات: دقيقتين في الذاكرة؛ والمعارك القديمة تتحذف', () async {
    final server = FakeBattles();
    server.battles['OLDD2345'] = _battle(
      id: 'OLDD2345',
      createdAt: _start.subtract(const Duration(days: 31)),
    );
    final p = await _phone(server, 'lina');
    await p.battles.refresh();
    await p.battles.refresh();
    await pumpEventQueue();
    expect(server.loads, 1);
    expect(server.battles, isEmpty);
    testNow = testNow.add(BattleController.cacheFor);
    server.failWith = SyncProblem.offline;
    await p.battles.refresh();
    expect(p.battles.problem, SyncProblem.offline);
    expect(p.battles.battles, isNotNull);
  });

  test('حذف الحساب ينحّيه من المعارك؛ كان فشل، الحساب يقعد', () async {
    final server = FakeBattles();
    final lina = await _phone(server, 'lina');
    lina.auth.passwords['lina@example.com'] = 'secret-1';
    final b = await lina.battles.challengeFriend('A1', 1);
    await lina.play(b, 8);
    server.failWith = SyncProblem.offline;
    await expectLater(
      lina.account.deleteAccount(password: 'secret-1'),
      throwsA(isA<AuthFailure>()),
    );
    expect(lina.account.user, isNotNull);
    server.failWith = null;
    await lina.account.deleteAccount(password: 'secret-1');
    await pumpEventQueue();
    expect(lina.account.user, isNull);
    expect(server.battles[b.id]!.host, deletedStudent);
    expect(server.battles[b.id]!.hostScore, isNotNull);
  });

  test('قواعد المعارك مازالت ما تنشرتش: حذف الحساب يخدم', () async {
    final server = FakeBattles()..failWith = SyncProblem.denied;
    final lina = await _phone(server, 'lina');
    lina.auth.passwords['lina@example.com'] = 'secret-1';
    await lina.account.deleteAccount(password: 'secret-1');
    await pumpEventQueue();
    expect(lina.account.user, isNull);
  });

  test('الـ indexes: كل قائمة مرتّبة بالتاريخ عندها index', () {
    // المحاكي ما يتثبّتش منهم، والخادم الحقيقي يرفض بلاهم.
    final json = jsonDecode(
      File('firestore.indexes.json').readAsStringSync(),
    ) as Map<String, Object?>;
    final fields = [
      for (final index in json['indexes']! as List)
        [
          for (final f in (index as Map)['fields'] as List)
            '${(f as Map)['fieldPath']} ${f['order']}',
        ].join(', '),
    ];
    expect(fields, [
      'host ASCENDING, createdAt DESCENDING',
      'guest ASCENDING, createdAt DESCENDING',
      'open ASCENDING, level ASCENDING, quarter ASCENDING, '
          'createdAt DESCENDING',
    ]);
  });
}

/// البلاصة تتعبّى بين القراءة والدخول.
class _TakenBattles extends FakeBattles {
  @override
  Future<Battle?> join(String id, String uid) async => null;
}

// الترتيب الأسبوعي: الأسبوع، الاسم المستعار، شكون يظهر، والشاشة. الحدود في
// الخادم (300 XP في النهار، خانتو برك) في test_rules/rules.test.js.
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/leaderboard.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/leaderboard_backend.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/leaderboard_controller.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const _lina = AuthUser(
  uid: 'lina',
  email: 'lina@example.com',
  emailVerified: true,
);
const _unverified = AuthUser(uid: 'lina', email: 'lina@example.com');
final _lesson = Course.levels.first.lessons.first;

/// الأسبوع متاع testNow (الخميس 3/12/2026).
const _week = '2026-11-30';

Finder _key(String key) => find.byKey(ValueKey(key));

Future<void> _answer(ProgressController c, int i) => c.recordAnswer(
  _lesson,
  LessonPart.grammar,
  _lesson.exercises[i],
  correct: true,
);

class _Phone {
  _Phone(this.progress, this.auth, this.account);

  final ProgressController progress;
  final FakeAuth auth;
  final AccountController account;

  LeaderboardController get board => account.leaderboard!;

  Future<void> sync() async {
    await account.sync!.sync();
    await pumpEventQueue();
  }
}

Future<_Phone> _phone(
  FakeLeaderboard server, {
  AuthUser? user = _lina,
  FakeBackend? backend,
  Map<String, Object> saved = const {},
}) async {
  final progress = await makeController(saved);
  final auth = FakeAuth(user: user);
  final account = AccountController(
    auth,
    progress: progress,
    backend: backend ?? FakeBackend(),
    leaderboard: server,
  );
  addTearDown(account.dispose);
  final phone = _Phone(progress, auth, account);
  await phone.sync();
  return phone;
}

Future<void> _open(WidgetTester tester) async {
  await scrollTo(tester, _key('leaderboard-tile'));
  await tapVisible(tester, _key('leaderboard-tile'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// الأسماء مسكّرة في التطبيق؛ التستات متاع الاسم المستعار تفتحها.
  void openNicknames() {
    LeaderboardController.nicknames = true;
    addTearDown(() => LeaderboardController.nicknames = false);
  }

  group('الحسابات', () {
    test('الأسبوع من الاثنين، والأيام الجاية ما تتحسبش', () {
      expect(leaderboardWeek(Day(2026, 12, 6)), _week); // أحد
      expect(leaderboardWeek(Day(2026, 12, 7)), '2026-12-07'); // اثنين
      final xp = {
        Day(2026, 11, 29): 50, // الأسبوع اللي قبل
        Day(2026, 11, 30): 10,
        Day(2026, 12, 3): 999, // فوق الحدّ
        Day(2026, 12, 4): 40, // غدوة: ساعة الهاتف كانت غالطة
      };
      expect(leaderboardDays(Day(2026, 12, 3), (d) => xp[d] ?? 0), [
        10,
        0,
        0,
        300,
        0,
        0,
        0,
      ]);
    });

    test('«طالب 4821»: 4 أرقام، ونفسو ديما', () {
      // قيمة ثابتة: كان الحساب يتبدّل، أسماء الطلبة الكل تتبدّل.
      expect(studentNumber('lina'), 4640);
      for (var i = 0; i < 500; i++) {
        expect(studentNumber('user-$i'), inInclusiveRange(1000, 9999));
      }
    });

    test('الاسم المستعار: نفس شكل القواعد', () {
      for (final ok in [
        '',
        'لينا',
        'سَلمى 22',
        'Zoé-Müller_1',
        'a' * 20,
        'Lina Sch',
      ]) {
        expect(nicknameProblem(ok), isNull, reason: ok);
      }
      const bad = {
        'ab': NicknameProblem.length,
        'lina@example.com': NicknameProblem.characters,
        'example.com': NicknameProblem.characters,
        '<b>x</b>': NicknameProblem.characters,
        'li\nna': NicknameProblem.characters,
        'Admin': NicknameProblem.forbidden,
        'Deutsch Master': NicknameProblem.forbidden,
        'S-h-i-t 1': NicknameProblem.forbidden,
      };
      bad.forEach((name, problem) {
        expect(nicknameProblem(name), problem, reason: name);
      });
      expect(nicknameProblem('a' * 21), NicknameProblem.length);
      expect(cleanNickname('  لينا   7 '), 'لينا 7');
    });

    test('نفس الـ XP = نفس البلاصة', () {
      LeaderboardEntry e(String uid, int xp) =>
          LeaderboardEntry(uid: uid, name: '', xp: xp);
      final board = Leaderboard(
        top: [e('a', 9), e('b', 7), e('c', 7), e('d', 1)],
      );
      expect(board.top.map(board.rankOf), [1, 2, 2, 4]);
    });
  });

  group('شكون يتكتب', () {
    test('بعد المزامنة، بلا بريد، وما يتعاودش بلا تبديل', () async {
      final server = FakeLeaderboard();
      final p = await _phone(server);
      expect(server.publishes, 0, reason: 'بلا XP');
      await _answer(p.progress, 0);
      await p.sync();
      final (name, days) = server.weeks[_week]!['lina']!;
      expect(name, isEmpty);
      expect(days, [0, 0, 0, 5, 0, 0, 0]);
      await p.sync();
      expect(server.publishes, 1);
      await _answer(p.progress, 1);
      await p.sync();
      expect(server.weeks[_week]!['lina']!.$2[3], 10);
    });

    test('بلا حساب ولا بريد مؤكَّد: ما يتكتب شي؛ التأكيد يدخّلو', () async {
      final server = FakeLeaderboard();
      final guest = await _phone(server, user: null);
      await _answer(guest.progress, 0);
      await guest.sync();
      expect(server.publishes, 0);

      final p = await _phone(server, user: _unverified);
      await _answer(p.progress, 0);
      await p.sync();
      expect(server.publishes, 0);
      p.auth.verifiedOnServer = true;
      await p.account.reload();
      await pumpEventQueue();
      expect(server.weeks[_week], contains('lina'));
    });

    test('تقدّم متاع حساب آخر على الهاتف: ما يتكتبش باسمو', () async {
      final server = FakeLeaderboard();
      final p = await _phone(server, saved: {'sync.owner': 'omar'});
      await _answer(p.progress, 0);
      await p.sync();
      expect(server.publishes, 0);
      await p.account.sync!.addPhoneProgress();
      await pumpEventQueue();
      expect(server.weeks[_week], contains('lina'));
    });

    test('أسبوع جديد: من الصفر، وخانة وحدة لكل طالب', () async {
      final server = FakeLeaderboard();
      final p = await _phone(server);
      await _answer(p.progress, 0);
      await p.sync();
      testNow = DateTime(2026, 12, 7, 9);
      await p.sync();
      await p.board.refresh();
      expect(p.board.weekXp, 0);
      expect(p.board.board!.top, isEmpty);
      await _answer(p.progress, 1);
      await p.sync();
      expect(server.weeks[_week], isEmpty);
      expect(server.weeks['2026-12-07']!['lina']!.$2, [5, 0, 0, 0, 0, 0, 0]);
    });

    test('الاسم والإخفاء: يتحفظو في الحساب ويتبعوه لهاتف آخر', () async {
      openNicknames();
      final server = FakeLeaderboard();
      final backend = FakeBackend();
      final p = await _phone(server, backend: backend);
      await _answer(p.progress, 0);
      await p.sync();
      await p.board.refresh();
      expect(
        await p.board.saveProfile(
          p.board.profile!.copyWith(nickname: 'Lina_7'),
        ),
        isTrue,
      );
      expect(p.board.board!.me!.name, 'Lina_7');

      final other = await _phone(server, backend: backend);
      await other.board.refresh();
      expect(other.board.profile!.nickname, 'Lina_7');
      await other.board.saveProfile(
        other.board.profile!.copyWith(hidden: true),
      );
      expect(server.weeks[_week], isEmpty);
      expect(other.board.board!.me, isNull);
      await _answer(other.progress, 1);
      await other.sync();
      expect(server.weeks[_week], isEmpty, reason: 'مخفي');
      await other.board.saveProfile(
        other.board.profile!.copyWith(hidden: false),
      );
      expect(server.weeks[_week]!['lina']!.$1, 'Lina_7');
    });

    test('حذف الحساب ينحّيه؛ كان فشل، الحساب يقعد', () async {
      final server = FakeLeaderboard();
      final backend = FakeBackend();
      final p = await _phone(server, backend: backend);
      p.auth.passwords['lina@example.com'] = 'secret-1';
      await _answer(p.progress, 0);
      await p.sync();
      server.failWith = SyncProblem.offline;
      await expectLater(
        p.account.deleteAccount(password: 'secret-1'),
        throwsA(isA<AuthFailure>()),
      );
      expect(p.account.user, isNotNull);
      expect(backend.docs, isNotEmpty);
      server.failWith = null;
      await p.account.deleteAccount(password: 'secret-1');
      await pumpEventQueue();
      expect(p.account.user, isNull);
      expect(server.weeks[_week], isEmpty);
      expect(server.profiles, isEmpty);
      expect(backend.docs, isEmpty);
      expect(p.progress.totalXp, 5, reason: 'التقدّم يقعد على الهاتف');
    });

    test('الخروج: الخانة تقعد، وما يتكتب شي من بعد', () async {
      final server = FakeLeaderboard();
      final p = await _phone(server);
      await _answer(p.progress, 0);
      await p.account.signOut();
      await pumpEventQueue();
      final before = server.publishes;
      await _answer(p.progress, 1);
      await p.sync();
      expect(server.publishes, before);
      expect(p.board.profile, isNull);
    });
  });

  test('القراءات: 10 دقايق في الذاكرة، والخطأ ما يمسحش الترتيب', () async {
    final server = FakeLeaderboard();
    final p = await _phone(server, user: null);
    server.add('u1', 10);
    await p.board.refresh();
    await p.board.refresh();
    await p.board.refresh(force: true);
    expect(server.loads, 1, reason: 'حتى «حدّث» يستنّى 30 ثانية');
    testNow = testNow.add(LeaderboardController.minReload);
    await p.board.refresh();
    expect(server.loads, 1);
    await p.board.refresh(force: true);
    expect(server.loads, 2);
    testNow = testNow.add(LeaderboardController.cacheFor);
    server.failWith = SyncProblem.offline;
    await p.board.refresh();
    expect(p.board.loadProblem, SyncProblem.offline);
    expect(p.board.board!.top.single.uid, 'u1');
  });

  test('طالب فاتو: يبان بعد المزامنة، وما يتعاودش بعد الزيارة', () async {
    final server = FakeLeaderboard()
      ..add('top', 100)
      ..add('low', 1);
    final p = await _phone(server);
    await _answer(p.progress, 0);
    await p.sync();
    expect(server.peeks, 0, reason: 'ما زارش الترتيب: ما نقراو شي');
    await p.board.refresh(force: true);
    expect(p.board.board!.me!.xp, 5);
    expect(p.board.overtakenBy, isNull, reason: 'أوّل زيارة');

    server.add('low', 50);
    testNow = testNow.add(LeaderboardController.overtakenEvery);
    await p.sync();
    expect(server.peeks, 1);
    expect(p.board.overtakenBy?.uid, 'low');
    // مرّة أخرى في الحين: بلا قراءة.
    await p.sync();
    expect(server.peeks, 1);

    // الزيارة تورّيها، والزيارة اللي بعدها لا.
    testNow = testNow.add(LeaderboardController.cacheFor);
    await p.board.refresh();
    expect(p.board.overtakenBy?.uid, 'low');
    testNow = testNow.add(LeaderboardController.cacheFor);
    await p.board.refresh();
    expect(p.board.overtakenBy, isNull);

    // طالب جديد فات الكل، وأسبوع جديد من الصفر.
    server.add('new', 200);
    testNow = testNow.add(LeaderboardController.cacheFor);
    await p.board.refresh();
    expect(p.board.overtakenBy?.uid, 'new');
    testNow = testNow.add(const Duration(days: 7));
    await p.sync();
    await p.board.refresh();
    expect(p.board.overtakenBy, isNull);
  });

  group('الشاشة', () {
    testWidgets('«طالب فاتك، ارجع!» في الرئيسية وفي الترتيب', (tester) async {
      final server = FakeLeaderboard()
        ..add('top', 100)
        ..add('low', 1);
      final c = await pumpApp(
        tester,
        const {},
        true,
        FakeAuth(user: _lina),
        FakeBackend(),
        server,
      );
      await _answer(c, 0);
      await tester.pump(const Duration(seconds: 40));
      await tester.pumpAndSettle();
      await _open(tester);
      expect(_key('leaderboard-overtaken'), findsNothing);
      server.add('low', 50);
      testNow = testNow.add(LeaderboardController.cacheFor);
      await tapVisible(tester, _key('leaderboard-refresh'));
      final text = arL10n.leaderboardOvertaken('طالب ${studentNumber('low')}');
      expect(_key('leaderboard-overtaken'), findsOneWidget);
      expect(find.text(text), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text(text), findsOneWidget);
    });

    testWidgets('بلا Firebase ولا ترتيب: ما يظهرش', (tester) async {
      await pumpApp(tester);
      expect(_key('leaderboard-tile'), findsNothing);
      await pumpApp(tester, const {}, true, FakeAuth(), FakeBackend());
      expect(_key('leaderboard-tile'), findsNothing);
    });

    testWidgets('بلا حساب: يشوف الترتيب، والزرّ يفتح الدخول، ومن بعد يظهر', (
      tester,
    ) async {
      final server = FakeLeaderboard();
      final auth = FakeAuth();
      final c = await pumpApp(
        tester,
        const {},
        true,
        auth,
        FakeBackend(),
        server,
      );
      server
        ..add('u1', 100)
        ..add('u2', 4);
      await _answer(c, 0);
      expect(server.loads, 0, reason: 'الرئيسية ما تقراش من الخادم');
      await _open(tester);
      expect(find.text('طالب ${studentNumber('u1')}'), findsOneWidget);
      expect(find.text('طالب ${studentNumber('u2')}'), findsOneWidget);
      expect(find.text(arL10n.leaderboardJoin), findsOneWidget);
      expect(_key('leaderboard-settings'), findsNothing);

      await tapVisible(tester, _key('leaderboard-join'));
      expect(find.byType(AccountScreen), findsOneWidget);
      await tapVisible(tester, _key('account-google'));
      Navigator.of(tester.element(find.byType(AccountScreen))).pop();
      await tester.pumpAndSettle();
      expect(_key('leaderboard-guest'), findsNothing);
      expect(tester.widget<Text>(_key('leaderboard-rank')).data, '2');
      expect(
        find.descendant(
          of: _key('leaderboard-g'),
          matching: find.text(arL10n.leaderboardYou),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('@'), findsNothing, reason: 'البريد');
    });

    testWidgets('البريد موش مؤكَّد: يقول علاش', (tester) async {
      await pumpApp(
        tester,
        const {},
        true,
        FakeAuth(user: _unverified),
        FakeBackend(),
        FakeLeaderboard(),
      );
      await _open(tester);
      expect(_key('leaderboard-verify'), findsOneWidget);
      expect(_key('leaderboard-empty'), findsOneWidget);
    });

    testWidgets('الأسماء مسكّرة: «طالب» ورقم للكل، والإخفاء يخدم', (
      tester,
    ) async {
      expect(LeaderboardController.nicknames, isFalse);
      final server = FakeLeaderboard()..add('u1', 100, name: 'سلمى');
      final c = await pumpApp(
        tester,
        const {},
        true,
        FakeAuth(user: _lina),
        FakeBackend(),
        server,
      );
      await _answer(c, 0);
      await _open(tester);
      expect(find.text('سلمى'), findsNothing);
      expect(find.text('طالب ${studentNumber('u1')}'), findsOneWidget);
      expect(
        tester.widget<Text>(_key('leaderboard-my-name')).data,
        'طالب ${studentNumber('lina')}',
      );
      expect(find.text(arL10n.leaderboardMyName), findsOneWidget);
      expect(_key('leaderboard-edit-name'), findsNothing);
      await tapVisible(tester, _key('leaderboard-show-me'));
      expect(find.text(arL10n.leaderboardHiddenNote), findsOneWidget);
      expect(server.profiles['lina']!.nickname, isEmpty);
      await tester.pump(const Duration(minutes: 6));
    });

    testWidgets('تغيير الاسم والإخفاء، والأخطاء', (tester) async {
      openNicknames();
      final server = FakeLeaderboard();
      final c = await pumpApp(
        tester,
        const {},
        true,
        FakeAuth(user: _lina),
        FakeBackend(),
        server,
      );
      await _open(tester);
      expect(find.text(arL10n.leaderboardNoXp), findsOneWidget);
      await _answer(c, 0);
      testNow = testNow.add(const Duration(minutes: 1));
      await tapVisible(tester, _key('leaderboard-refresh'));
      expect(tester.widget<Text>(_key('leaderboard-rank')).data, '1');

      await tapVisible(tester, _key('leaderboard-edit-name'));
      Future<void> save(String name) async {
        await tester.enterText(_key('nickname-field'), name);
        await tapVisible(tester, _key('nickname-save'));
      }

      await save('lina@example.com');
      expect(find.text(arL10n.nicknameCharacters), findsOneWidget);
      await save('ab');
      expect(find.text(arL10n.nicknameLength), findsOneWidget);
      await save('admin');
      expect(find.text(arL10n.nicknameForbidden), findsOneWidget);
      server.failWith = SyncProblem.offline;
      await save('Lina_7');
      expect(find.text(arL10n.leaderboardSaveFailed), findsOneWidget);
      server.failWith = null;
      await save('Lina_7');
      expect(_key('nickname-field'), findsNothing);
      expect(
        find.descendant(
          of: _key('leaderboard-lina'),
          matching: find.text('Lina_7'),
        ),
        findsOneWidget,
      );

      await tapVisible(tester, _key('leaderboard-show-me'));
      expect(find.text(arL10n.leaderboardHiddenNote), findsOneWidget);
      expect(_key('leaderboard-lina'), findsNothing);
      await tester.pump(const Duration(minutes: 6));
    });

    testWidgets('بلا إنترنت: رسالة، و«أعد المحاولة»', (tester) async {
      final server = FakeLeaderboard()..failWith = SyncProblem.offline;
      await pumpApp(tester, const {}, true, FakeAuth(), FakeBackend(), server);
      server.add('u1', 3);
      await _open(tester);
      expect(find.text(arL10n.leaderboardOffline), findsOneWidget);
      server.failWith = null;
      await tapVisible(tester, _key('leaderboard-retry'));
      expect(_key('leaderboard-error'), findsNothing);
      expect(_key('leaderboard-u1'), findsOneWidget);
    });

    testWidgets('طلبة قلال: «ادعُ صديقاً» تحت القائمة، ومن 5 تتنحّى', (
      tester,
    ) async {
      final server = FakeLeaderboard()..add('u1', 100);
      await pumpApp(tester, const {}, true, FakeAuth(), FakeBackend(), server);
      await _open(tester);
      expect(find.text(arL10n.leaderboardInvite), findsOneWidget);
      expect(
        tester.getTopLeft(_key('leaderboard-invite')).dy,
        greaterThan(tester.getBottomLeft(_key('leaderboard-u1')).dy),
      );
      for (var i = 2; i < leaderboardFewStudents; i++) {
        server.add('u$i', 100 - i);
      }
      testNow = testNow.add(const Duration(minutes: 1));
      await tapVisible(tester, _key('leaderboard-refresh'));
      expect(_key('leaderboard-u4'), findsOneWidget);
      expect(_key('leaderboard-invite'), findsOneWidget);
      server.add('u9', 1);
      testNow = testNow.add(const Duration(minutes: 1));
      await tapVisible(tester, _key('leaderboard-refresh'));
      expect(_key('leaderboard-u9'), findsOneWidget);
      expect(_key('leaderboard-invite'), findsNothing);
    });

    testWidgets('خارج الـ50: القائمة 50، وبلاصتو تبان', (tester) async {
      final server = FakeLeaderboard();
      final c = await pumpApp(
        tester,
        const {},
        true,
        FakeAuth(user: _lina),
        FakeBackend(),
        server,
      );
      for (var i = 0; i < 60; i++) {
        server.add('u$i', 100 + i);
      }
      await _answer(c, 0);
      await _open(tester);
      expect(tester.widget<Text>(_key('leaderboard-rank')).data, '61');
      expect(_key('leaderboard-lina'), findsNothing);
      expect(_key('leaderboard-u59'), findsOneWidget);
      await tester.pump(const Duration(minutes: 6));
    });

    for (final language in AppLanguage.values) {
      testWidgets('${language.code}: بلا قصّ على شاشة صغيرة', (tester) async {
        openNicknames();
        await tester.runAsync(() async {
          final loader = FontLoader('Tajawal');
          for (final f in Directory(
            'assets/fonts',
          ).listSync().whereType<File>()) {
            if (!f.path.endsWith('.ttf')) continue;
            loader.addFont(
              Future.value(ByteData.sublistView(f.readAsBytesSync())),
            );
          }
          await loader.load();
        });
        final server = FakeLeaderboard();
        final c = await pumpApp(
          tester,
          const {},
          true,
          FakeAuth(user: _lina),
          FakeBackend(),
          server,
        );
        server
          ..add('u1', 2100, name: 'W' * 20)
          ..add('u2', 1500, name: 'سلمى التونسية')
          ..add('u3', 900);
        await _answer(c, 0);
        tester.view.physicalSize = const Size(320 * 3, 6000);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        await _open(tester);
        final l10n = lookupAppLocalizations(language.locale);
        expect(find.text(l10n.leaderboardTitle), findsOneWidget);
        expect(_key('leaderboard-lina'), findsOneWidget);
        final paragraphs = tester.renderObjectList<RenderParagraph>(
          find.byType(RichText),
        );
        expect(
          paragraphs
              .where((p) => p.hasSize && p.didExceedMaxLines)
              .map((p) => p.text.toPlainText()),
          isEmpty,
        );
        if (language != AppLanguage.arabic) {
          // الأسماء اللي اختاروها الطلبة تقعد كيف ما هي؛ الباقي مترجم.
          final arabic = RegExp(r'[\u0600-\u06FF]');
          expect(
            paragraphs
                .map((p) => p.text.toPlainText())
                .where((t) => arabic.hasMatch(t)),
            ['سلمى التونسية'],
          );
        }
        await tapVisible(tester, _key('leaderboard-edit-name'));
        expect(tester.takeException(), isNull);
        await tester.pump(const Duration(minutes: 6));
        c.developerMode = false;
      });
    }
  });
}

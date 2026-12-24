// مزامنة التقدّم مع الحساب: هاتفين وخادم وهمي. الهاتف ديما يخدم وحدو،
// وحتى تقدّم ما يضيع ولا يتخلط مع حساب آخر.
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/firestore_backend.dart';
import 'package:deutsch_master/services/progress_backend.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/state/sync_controller.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const _lina = AuthUser(uid: 'lina', email: 'lina@example.com');
const _omar = AuthUser(uid: 'omar', email: 'omar@example.com');
final _lessons = Course.levels.first.lessons;

Finder _key(String key) => find.byKey(ValueKey(key));

/// هاتف: تقدّم وحساب ومزامنة.
class _Phone {
  _Phone(this.progress, this.auth, this.account);

  final ProgressController progress;
  final FakeAuth auth;
  final AccountController account;

  SyncController get sync => account.sync!;

  /// كمّل [lesson] (الاختبارين).
  Future<void> pass(int lesson) async {
    for (final part in LessonPart.values) {
      await progress.recordStudy(_lessons[lesson], part);
      await progress.recordQuizAttempt(
        _lessons[lesson],
        part,
        const QuizResult(correct: 10, total: 10),
      );
    }
  }

  List<int> get done => [
    for (var i = 0; i < _lessons.length; i++)
      if (progress.isCompleted(_lessons[i])) i,
  ];

  Future<void> answer(int i, {required bool correct}) => progress.recordAnswer(
    _lessons.first,
    LessonPart.grammar,
    _lessons.first.exercises[i],
    correct: correct,
  );
}

Future<_Phone> _phone(
  FakeBackend server, {
  AuthUser? user = _lina,
  Map<String, Object> saved = const {},
}) async {
  final progress = await makeController(saved);
  final auth = FakeAuth(user: user);
  final account = AccountController(auth, progress: progress, backend: server);
  addTearDown(account.dispose);
  await account.sync!.sync();
  return _Phone(progress, auth, account);
}

Map<String, Object?> _data(FakeBackend server, String uid, SyncPart part) =>
    (jsonDecode(server.docs[(uid, part)]!.data) as Map).cast();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('هاتف جديد: التقدّم الكل يرجع من الحساب', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    await a.pass(0);
    await a.answer(1, correct: false);
    await a.progress.recordWordReview(
      _lessons.first.words.first,
      remembered: true,
    );
    await a.progress.saveWriting('goethe-a1-01', 't1', 'Liebe Anna');
    await a.sync.sync(pull: false);
    expect(a.sync.status, SyncStatus.synced);

    final b = await _phone(server);
    expect(b.done, [0]);
    expect(b.progress.totalXp, a.progress.totalXp);
    expect(b.progress.streak, 1);
    expect(b.progress.earnedBadgeCount, a.progress.earnedBadgeCount);
    expect(b.progress.mistakes.single.key, a.progress.mistakes.single.key);
    expect(b.progress.wordReview(_lessons.first.words.first)!.box, 1);
    expect(b.progress.savedWriting('goethe-a1-01', 't1'), 'Liebe Anna');
    expect(b.progress.lessonsCompletedToday, 1);
  });

  test('هاتفين بلا شبكة: كل واحد يكمّل درس، والزوز يتلقاو', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    final b = await _phone(server);
    server.failWith = SyncProblem.offline;
    await a.pass(0);
    await b.pass(1);
    await a.sync.sync();
    expect(a.sync.status, SyncStatus.waiting);
    expect(a.done, [0]);

    server.failWith = null;
    await a.sync.sync();
    await b.sync.sync();
    await a.sync.sync();
    expect(a.done, [0, 1]);
    expect(b.done, [0, 1]);
    expect(a.progress.totalXp, b.progress.totalXp);
    // درسين × (اختبارين + الدرس).
    expect(a.progress.totalXp, 2 * (30 + 30 + 20));
  });

  test('ما تبدّل شي: بلا قراءة وبلا كتابة', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    await a.pass(0);
    await a.sync.sync();
    final (reads, writes) = (server.reads, server.writes);
    await a.sync.sync(pull: false);
    expect((server.reads, server.writes), (reads, writes));
    await a.sync.sync();
    expect(server.writes, writes);
    // جزء واحد تبدّل: وثيقة وحدة.
    await a.progress.saveWriting('e', 't', 'Hallo');
    await a.sync.sync(pull: false);
    expect(server.writes, writes + 1);
  });

  test('سؤال خرج من دفتر الأخطاء ما يرجعش من الهاتف الآخر', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    await a.answer(0, correct: false);
    await a.sync.sync();
    final b = await _phone(server);
    expect(b.progress.mistakes, hasLength(1));
    await a.answer(0, correct: true);
    testNow = testNow.add(const Duration(days: 1));
    await a.answer(0, correct: true);
    expect(a.progress.mistakes, isEmpty);
    await a.sync.sync();
    await b.sync.sync();
    expect(b.progress.mistakes, isEmpty);
    await a.sync.sync();
    expect(a.progress.mistakes, isEmpty);
  });

  test('جواب في وسط الرفع ما يضيعش، ويترفع من بعد', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    final b = await _phone(server);
    await b.pass(0);
    await b.sync.sync();
    server.beforeReply = () => a.pass(1);
    await a.sync.sync();
    expect(a.done, [0, 1]);
    await a.sync.sync(pull: false);
    expect(_data(server, 'lina', SyncPart.core)['completed'], [
      _lessons[0].id,
      _lessons[1].id,
    ]);
  });

  test('الخروج يرفع آخر تغيير، والتقدّم يقعد على الهاتف', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    await a.pass(0);
    await a.account.signOut();
    await pumpEventQueue();
    expect(a.sync.status, SyncStatus.off);
    expect(a.done, [0]);
    expect(_data(server, 'lina', SyncPart.core)['completed'], [_lessons[0].id]);
    // بلا حساب: ما يترفع شي.
    final writes = server.writes;
    await a.pass(1);
    await a.sync.sync();
    expect(server.writes, writes);
  });

  test('الحذف: التقدّم يتنحّى من الخادم ويقعد على الهاتف', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    a.auth.passwords[_lina.email] = 'geheim123';
    await a.pass(0);
    await a.sync.sync();
    // بلا شبكة: الحساب والبيانات يقعدو.
    server.failWith = SyncProblem.offline;
    await expectLater(
      a.account.deleteAccount(password: 'geheim123'),
      throwsA(
        isA<AuthFailure>().having((e) => e.problem, '', AuthProblem.network),
      ),
    );
    expect(a.auth.currentUser, isNotNull);
    expect(server.docs, isNotEmpty);

    server.failWith = null;
    await a.account.deleteAccount(password: 'geheim123');
    await pumpEventQueue();
    expect(server.docs, isEmpty);
    expect(a.auth.currentUser, isNull);
    expect(a.done, [0]);
    expect(a.progress.store.syncOwner, isNull);
  });

  test('الحساب تحذف من هاتف آخر: بياناتو ما ترجعش للخادم', () async {
    final server = FakeBackend();
    final a = await _phone(server);
    await a.pass(0);
    await a.sync.sync();
    server.docs.clear();
    a.auth.failWith = AuthProblem.wrongCredentials;
    await a.sync.sync();
    expect(server.docs, isEmpty);
    expect(a.done, [0]);
    // الحساب مازال موجود: يترفع من جديد.
    await a.sync.sync();
    expect(a.sync.status, SyncStatus.synced);
    expect(server.docs, isNotEmpty);
  });

  group('حساب آخر على نفس الهاتف', () {
    Future<(FakeBackend, _Phone)> shared() async {
      final server = FakeBackend();
      final omar = await _phone(server, user: _omar);
      await omar.pass(2);
      await omar.sync.sync();
      final phone = await _phone(server);
      await phone.pass(0);
      await phone.account.signOut();
      phone.auth.passwords[_omar.email] = 'x';
      phone.auth.nextUser = _omar;
      await phone.account.signIn(_omar.email, 'x');
      await pumpEventQueue();
      await phone.sync.sync();
      return (server, phone);
    }

    test('ما يتخلط شي قبل ما الطالب يختار', () async {
      final (server, phone) = await shared();
      expect(phone.sync.status, SyncStatus.otherAccount);
      expect(phone.done, [0]);
      expect(_data(server, 'omar', SyncPart.core)['completed'], [
        _lessons[2].id,
      ]);
    });

    test('إضافة تقدّم الهاتف', () async {
      final (server, phone) = await shared();
      await phone.sync.addPhoneProgress();
      expect(phone.sync.status, SyncStatus.synced);
      expect(phone.done, [0, 2]);
      expect(_data(server, 'lina', SyncPart.core)['completed'], [
        _lessons[0].id,
      ]);
    });

    test('استعمال تقدّم الحساب: بلا شبكة ما يتمسح شي', () async {
      final (server, phone) = await shared();
      server.failWith = SyncProblem.offline;
      expect(await phone.sync.useAccountProgress(), isFalse);
      expect(phone.done, [0]);
      expect(phone.sync.status, SyncStatus.otherAccount);
      server.failWith = null;
      expect(await phone.sync.useAccountProgress(), isTrue);
      expect(phone.done, [2]);
      expect(phone.progress.totalXp, 80);
      expect(phone.progress.studyPlan, isNotNull);
      expect(phone.sync.status, SyncStatus.synced);
    });
  });

  test('نسخة أحدث ولا بيانات مكسورة في الخادم: ما نكتبوش فوقهم', () async {
    for (final (part, status) in [
      (
        const RemotePart(schema: progressSchema + 1, data: '{}'),
        SyncStatus.updateNeeded,
      ),
      (const RemotePart(schema: 1, data: 'xx'), SyncStatus.failed),
    ]) {
      final server = FakeBackend();
      server.docs[('lina', SyncPart.core)] = part;
      final a = await _phone(server);
      await a.pass(0);
      await a.sync.sync();
      expect(a.sync.status, status);
      expect(server.docs[('lina', SyncPart.core)], same(part));
      expect(a.done, [0]);
    }
  });

  test('التصدير والاستيراد: نفس البيانات بالضبط', () async {
    final a = await _phone(FakeBackend(), user: null);
    await a.pass(0);
    await a.answer(0, correct: false);
    await a.progress.skipPlacement();
    final parts = {
      for (final p in SyncPart.values) p: a.progress.store.exportPart(p),
    };
    final b = await _phone(
      FakeBackend(),
      user: null,
      saved: {
        'progress.completed_lessons': [_lessons[5].id],
        'exams.writing.e.t': 'alt',
        'progress.best_score.${_lessons[5].id}': 90,
      },
    );
    for (final e in parts.entries) {
      await b.progress.store.importPart(e.key, e.value);
      expect(
        sameJson(b.progress.store.exportPart(e.key), e.value),
        isTrue,
        reason: e.key.name,
      );
    }
  });

  test('أخطاء Firestore', () {
    expect(syncProblemOf('unavailable'), SyncProblem.offline);
    expect(syncProblemOf('permission-denied'), SyncProblem.denied);
    expect(syncProblemOf('internal'), SyncProblem.unknown);
  });

  testWidgets('الرفع وحدو: 30 ثانية بعد آخر تغيير، وكي يمشي للخلفية', (
    tester,
  ) async {
    final server = FakeBackend();
    final progress = await makeController();
    final account = AccountController(
      FakeAuth(user: _lina),
      progress: progress,
      backend: server,
    );
    await tester.pump();
    await tester.pump();
    expect(account.sync!.status, SyncStatus.synced);
    final writes = server.writes;
    await progress.saveWriting('e', 't', 'H');
    await tester.pump(const Duration(seconds: 20));
    await progress.saveWriting('e', 't', 'Ha');
    await tester.pump(const Duration(seconds: 20));
    expect(server.writes, writes);
    await tester.pump(const Duration(seconds: 10));
    await tester.pump();
    expect(server.writes, writes + 1);

    await progress.saveWriting('e', 't', 'Hallo');
    for (final s in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await tester.pump();
    await tester.pump();
    expect(_data(server, 'lina', SyncPart.writing), {'e.t': 'Hallo'});
    for (final s in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }

    // بلا شبكة: يعاود وحدو.
    server.failWith = SyncProblem.offline;
    await progress.saveWriting('e', 't', 'Hallo!');
    await tester.pump(const Duration(seconds: 31));
    await tester.pump();
    expect(account.sync!.status, SyncStatus.waiting);
    server.failWith = null;
    await tester.pump(const Duration(minutes: 1));
    await tester.pump();
    expect(account.sync!.status, SyncStatus.synced);
    expect(_data(server, 'lina', SyncPart.writing), {'e.t': 'Hallo!'});
    account.dispose();
  });

  testWidgets('الرئيسية: اقتراح الحساب بعد أوّل درس، و«لاحقاً» تنحّيه', (
    tester,
  ) async {
    final server = FakeBackend();
    await pumpApp(tester, const {}, true, FakeAuth(), server);
    expect(_key('account-offer'), findsNothing);
    final saved = {
      'progress.completed_lessons': [_lessons.first.id],
    };
    // بلا Firebase: ما يظهرش.
    await pumpApp(tester, saved);
    expect(_key('account-offer'), findsNothing);
    final c = await pumpApp(tester, saved, true, FakeAuth(), server);
    await scrollTo(tester, _key('account-offer'));
    await tapVisible(tester, _key('account-offer-open'));
    expect(find.byType(AccountScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(AccountScreen))).pop();
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('account-offer-later'));
    expect(_key('account-offer'), findsNothing);
    expect(c.store.loadAccountOfferDismissed(), isTrue);
  });

  testWidgets('شاشة الحساب: الحالة، والاختيار كي الهاتف متاع حساب آخر', (
    tester,
  ) async {
    final server = FakeBackend();
    final c = await pumpApp(
      tester,
      {
        'progress.completed_lessons': [_lessons.first.id],
        'sync.owner': 'omar',
      },
      true,
      FakeAuth(user: _lina),
      server,
    );
    AccountScreen.open(tester.element(find.byType(Scaffold).first)).ignore();
    await tester.pumpAndSettle();
    expect(find.text(arL10n.syncOther), findsOneWidget);
    // الإلغاء ما يمسح شي.
    await tapVisible(tester, _key('sync-replace'));
    await tapVisible(tester, find.text(arL10n.cancel));
    expect(c.isCompleted(_lessons.first), isTrue);
    server.failWith = SyncProblem.offline;
    await tapVisible(tester, _key('sync-replace'));
    await tapVisible(tester, _key('sync-replace-confirm'));
    expect(_key('sync-replace-failed'), findsOneWidget);
    expect(c.isCompleted(_lessons.first), isTrue);
    server.failWith = null;
    await tapVisible(tester, _key('sync-add'));
    expect(find.text(arL10n.syncSaved), findsOneWidget);
    expect(c.isCompleted(_lessons.first), isTrue);
    await tapVisible(tester, _key('sync-now'));
    expect(find.text(arL10n.syncSaved), findsOneWidget);
    await tester.pump(SyncController.debounce);
    await tester.pumpAndSettle();
  });

  for (final language in AppLanguage.values) {
    testWidgets('${language.code}: بطاقات المزامنة بلا قصّ', (tester) async {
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
      final c = await pumpApp(
        tester,
        const {'sync.owner': 'omar'},
        true,
        FakeAuth(user: _lina),
        FakeBackend(),
      );
      tester.view.physicalSize = const Size(320 * 3, 2400);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      c.developerMode = true;
      await tester.runAsync(() => c.setLanguage(language));
      await tester.pumpAndSettle();
      AccountScreen.open(tester.element(find.byType(Scaffold).first)).ignore();
      await tester.pumpAndSettle();
      await tapVisible(tester, _key('sync-replace'));
      for (final p in tester.renderObjectList<RenderParagraph>(
        find.byType(RichText),
      )) {
        if (!p.hasSize) continue;
        expect(p.didExceedMaxLines, isFalse, reason: p.text.toPlainText());
      }
      expect(tester.takeException(), isNull);
    });
  }
}

// الاشتراك بمتجر مزيّف: مطفي = كل شي مجاني وما يظهر شي؛ والشاشة بالثلاث
// لغات على شاشة صغيرة.
import 'dart:async';
import 'dart:io';

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/screens/ai/ai_correction_screen.dart';
import 'package:deutsch_master/screens/battle/battles_screen.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/subscription/paywall_screen.dart';
import 'package:deutsch_master/screens/vocabulary/review_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/subscription_service.dart';
import 'package:deutsch_master/state/subscription_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ai_test.dart' show FakeAi;
import 'helpers.dart';

const _month = PlanOffer(
  id: 'm',
  period: PlanPeriod.monthly,
  price: '12,99 €',
  priceMicros: 12990000,
);
const _year = PlanOffer(
  id: 'y',
  period: PlanPeriod.yearly,
  price: '79,99 €',
  priceMicros: 79990000,
);

class FakeStore implements SubscriptionService {
  final _changes = StreamController<bool>.broadcast();
  List<PlanOffer> available = const [_month, _year];
  PurchaseOutcome outcome = PurchaseOutcome.done;
  bool owned = false;
  bool broken = false;
  final bought = <String>[];

  void push(bool active) => _changes.add(active);

  @override
  Stream<bool> get changes => _changes.stream;
  @override
  Future<bool> isActive() async => owned;
  @override
  Future<List<PlanOffer>> offers() async =>
      broken ? throw Exception('store') : available;
  @override
  Future<PurchaseOutcome> buy(PlanOffer offer) async {
    if (broken) throw Exception('store');
    bought.add(offer.id);
    return outcome;
  }

  @override
  Future<bool> restore() async => owned;
}

final _arabic = RegExp(r'[\u0600-\u06FF]');
Finder _key(String k) => find.byKey(ValueKey(k));

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  test('المفتاح مطفي في النسخة اللي تتنشر', () {
    expect(AppFeatures.subscription, isFalse);
  });

  test('التوفير السنوي', () {
    expect(yearlySaving(const [_month, _year]), 48);
    // تونس: 39 و239 د.ت.
    expect(
      yearlySaving(const [
        PlanOffer(
          id: 'm',
          period: PlanPeriod.monthly,
          price: '',
          priceMicros: 39000000,
        ),
        PlanOffer(
          id: 'y',
          period: PlanPeriod.yearly,
          price: '',
          priceMicros: 239000000,
        ),
      ]),
      48,
    );
    expect(yearlySaving(const [_month]), isNull);
    expect(
      yearlySaving(const [
        _month,
        PlanOffer(
          id: 'y',
          period: PlanPeriod.yearly,
          price: '',
          priceMicros: 12990000 * 12,
        ),
      ]),
      isNull,
    );
  });

  test('الحالة: الشراء، الانتهاء، والأعطال', () async {
    final store = FakeStore();
    final c = SubscriptionController(store);
    addTearDown(c.dispose);
    await pumpEventQueue();
    expect(c.active, isFalse);
    // ضغطتين مع بعضهم: شراء واحد.
    final first = c.buy(_year);
    expect(await c.buy(_year), PurchaseOutcome.failed);
    expect(await first, PurchaseOutcome.done);
    expect(store.bought, ['y']);
    expect((c.active, c.busy), (true, false));
    store.push(false);
    await pumpEventQueue();
    expect(c.active, isFalse);
    for (final o in [
      PurchaseOutcome.cancelled,
      PurchaseOutcome.pending,
      PurchaseOutcome.failed,
    ]) {
      store.outcome = o;
      expect(await c.buy(_month), o);
      expect(c.active, isFalse);
    }
    store.broken = true;
    expect(await c.buy(_month), PurchaseOutcome.failed);
    await c.loadOffers();
    expect(c.offers, isEmpty);
    expect(c.busy, isFalse);
  });

  testWidgets('مطفي: كل شي مجاني، وما يظهر شي', (tester) async {
    await pumpApp(tester);
    final context = tester.element(find.byType(AppNavBar));
    expect(SubscriptionScope.maybeOf(context), isNull);
    expect(SubscriptionScope.hasPlus(context), isTrue);
    for (final level in Course.levels) {
      expect(SubscriptionScope.isLevelOpen(context, level.code), isTrue);
    }
    await tester.tap(find.byIcon(Icons.person_outline).last);
    await tester.pumpAndSettle();
    await scrollTo(tester, find.byKey(const ValueKey('about-tile')));
    expect(_key('subscription-tile'), findsNothing);
  });

  for (final language in AppLanguage.values) {
    testWidgets('${language.name}: الشاشة، 320 وخط ×1.3', (tester) async {
      final store = FakeStore();
      final progress = await pumpApp(
        tester,
        const {},
        true,
        null,
        null,
        null,
        null,
        null,
        store,
      );
      tester.view.physicalSize = const Size(320 * 3, 640 * 3);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      progress.developerMode = true;
      addTearDown(() => progress.developerMode = false);
      await tester.runAsync(() => progress.setLanguage(language));
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(language.locale);

      void check(String where) {
        expect(tester.takeException(), isNull, reason: where);
        final paragraphs = tester
            .renderObjectList<RenderParagraph>(find.byType(RichText))
            .where((p) => p.hasSize)
            .toList();
        expect(paragraphs.where((p) => p.didExceedMaxLines), isEmpty);
        if (language == AppLanguage.arabic) return;
        expect(
          paragraphs.map((p) => p.text.toPlainText()).where(_arabic.hasMatch),
          isEmpty,
          reason: where,
        );
      }

      await tester.tap(find.byIcon(Icons.person_outline).last);
      await tester.pumpAndSettle();
      await scrollTo(tester, _key('subscription-tile'));
      check('tile');
      await tapVisible(tester, _key('subscription-tile'));
      check('top');
      expect(find.text(l10n.plusBenefitLessons), findsOneWidget);
      // بلا ذكاء اصطناعي: ما نبيعوهش.
      expect(find.text(l10n.plusBenefitCorrection), findsNothing);

      final list = find.descendant(
        of: find.byType(PaywallScreen),
        matching: find.byType(Scrollable),
      );
      Future<void> to(String key) async {
        await tester.scrollUntilVisible(_key(key), 120, scrollable: list.first);
        await tester.pumpAndSettle();
        check(key);
      }

      await to('plus-yearly');
      expect(find.text(l10n.plusSaving(48)), findsOneWidget);
      // السعر والتجديد مكتوبين للخطة المختارة، قبل الشراء.
      await to('plus-terms');
      expect(find.text(l10n.plusTermsYearly('79,99 €')), findsOneWidget);
      await to('plus-free');
      await tapVisible(tester, _key('plus-restore'));
      check('nothing to restore');
      expect(find.text(l10n.plusNothingToRestore), findsOneWidget);
      await tapVisible(tester, _key('plus-monthly'));
      await tapVisible(tester, _key('plus-buy'));
      expect(store.bought, ['m']);
      await tester.drag(list.first, const Offset(0, 2000));
      await tester.pumpAndSettle();
      check('active');
      expect(find.text(l10n.plusActiveManage), findsOneWidget);
      expect(_key('plus-buy'), findsNothing);
    });
  }

  testWidgets('بلا اشتراك: A0 برك مفتوح، والباقي يحلّ شاشة الاشتراك', (
    tester,
  ) async {
    final store = FakeStore();
    final progress = await pumpApp(
      tester,
      {'placement.level': 'A1'},
      true,
      null,
      null,
      null,
      null,
      null,
      store,
    );
    // بطاقة المتابعة تقولها قبل الضغط.
    await tapVisible(tester, find.text(arL10n.plusSee));
    expect(find.byType(PaywallScreen), findsOneWidget);
    expect(find.byType(LessonScreen), findsNothing);

    final context = tester.element(find.byType(AppNavBar, skipOffstage: false));
    final nav = Navigator.of(context);
    Future<void> back() async {
      nav.popUntil((r) => r.isFirst);
      await tester.pumpAndSettle();
    }

    LevelDefinition level(String code) =>
        progress.levelDefinitions.firstWhere((l) => l.code == code);
    await back();
    final opens = <String, void Function(String code)>{
      'lesson': (c) => LessonScreen.open(context, level(c).lessons.first),
      'exam': (c) => ExamScreen.open(context, level(c).levelExams.first),
      'words': (c) => VocabularyScreen.open(context, level(c)),
      'review': (c) => ReviewScreen.open(context, level(c)),
      'readings': (c) => ReadingListScreen.open(context, level(c)),
      'conversation': (c) => ConversationListScreen.open(context, c),
      'challenge': (c) => ChallengeScreen.open(context, c),
      'battles': (c) => BattlesScreen.open(context, c),
    };
    for (final MapEntry(key: name, value: open) in opens.entries) {
      for (final code in ['A1', 'C1']) {
        open(code);
        await tester.pumpAndSettle();
        expect(
          find.byType(PaywallScreen),
          findsOneWidget,
          reason: '$name $code',
        );
        await back();
      }
    }
    ExamScreen.open(context, ExamCatalog.all.first).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(PaywallScreen), findsOneWidget);
    await back();
    for (final name in ['lesson', 'exam', 'words', 'review', 'readings']) {
      opens[name]!('A0');
      await tester.pumpAndSettle();
      expect(find.byType(PaywallScreen), findsNothing, reason: name);
      expect(nav.canPop(), isTrue, reason: name);
      await back();
    }

    await tester.tap(find.byIcon(Icons.menu_book_outlined).last);
    await tester.pumpAndSettle();
    expect(_key('plus-needed-A0'), findsNothing);
    final list = find.byType(Scrollable).hitTestable().first;
    await tester.scrollUntilVisible(
      _key('plus-needed-A1'),
      300,
      scrollable: list,
    );
    // الاشتراك يفتح في الحين، والانتهاء يسكّر.
    store.push(true);
    await tester.pumpAndSettle();
    expect(_key('plus-needed-A1'), findsNothing);
    LessonScreen.open(context, level('A1').lessons.first).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(LessonScreen), findsOneWidget);
    await back();
    store.push(false);
    await tester.pumpAndSettle();
    expect(_key('plus-needed-A1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('الذكاء الاصطناعي بالاشتراك، والشاشة تذكر التصحيح برك', (
    tester,
  ) async {
    final store = FakeStore();
    await pumpApp(
      tester,
      const {},
      true,
      FakeAuth(
        user: const AuthUser(uid: 'u', email: 'a@b.de', emailVerified: true),
      ),
      null,
      null,
      null,
      FakeAi(),
      store,
    );
    final context = tester.element(find.byType(AppNavBar));
    AiCorrectionScreen.open(context).ignore();
    await tester.pumpAndSettle();
    expect(_key('ai-consent-sentence'), findsNothing);
    await tapVisible(tester, find.text(arL10n.plusSee));
    expect(find.text(arL10n.plusBenefitCorrection), findsOneWidget);
    expect(find.text(arL10n.plusBenefitPartner), findsNothing);
    expect(find.text(arL10n.plusBenefitPronunciation), findsNothing);
    await tapVisible(tester, _key('plus-buy'));
    Navigator.of(tester.element(find.byType(PaywallScreen))).pop();
    await tester.pumpAndSettle();
    expect(_key('ai-consent-sentence'), findsOneWidget);
  });

  testWidgets('المتجر ما يجاوبش: تنبيه وعاود', (tester) async {
    final store = FakeStore()..broken = true;
    await pumpApp(tester, const {}, true, null, null, null, null, null, store);
    PaywallScreen.open(tester.element(find.byType(AppNavBar))).ignore();
    await tester.pumpAndSettle();
    expect(_key('plus-no-store'), findsOneWidget);
    expect(_key('plus-buy'), findsNothing);
    store.broken = false;
    await tapVisible(tester, find.text(arL10n.tryAgain));
    expect(_key('plus-buy'), findsOneWidget);
  });
}

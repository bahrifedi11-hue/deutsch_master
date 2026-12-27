// الاشتراك بمتجر مزيّف: مطفي = كل شي مجاني وما يظهر شي؛ والشاشة بالثلاث
// لغات على شاشة صغيرة.
import 'dart:async';
import 'dart:io';

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/screens/subscription/paywall_screen.dart';
import 'package:deutsch_master/services/subscription_service.dart';
import 'package:deutsch_master/state/subscription_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const _month = PlanOffer(
  id: 'm',
  period: PlanPeriod.monthly,
  price: '6,99 €',
  priceMicros: 6990000,
);
const _year = PlanOffer(
  id: 'y',
  period: PlanPeriod.yearly,
  price: '39,99 €',
  priceMicros: 39990000,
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
    expect(yearlySaving(const [_month, _year]), 52);
    expect(yearlySaving(const [_month]), isNull);
    expect(
      yearlySaving(const [
        _month,
        PlanOffer(
          id: 'y',
          period: PlanPeriod.yearly,
          price: '',
          priceMicros: 6990000 * 12,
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
      expect(find.text(l10n.plusSaving(52)), findsOneWidget);
      // السعر والتجديد مكتوبين للخطة المختارة، قبل الشراء.
      await to('plus-terms');
      expect(find.text(l10n.plusTermsYearly('39,99 €')), findsOneWidget);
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

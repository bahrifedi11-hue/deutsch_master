// الكتابة: من «تعلّم» لآخر المهمّة، والعدّاد والوقت والمسودّة، والاستمارة،
// وكل شاشة بلا فيض ولا نص مقصوص بالثلاث لغات وعلى الشاشات الصغيرة.
import 'dart:io';

import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/writing.dart';
import 'package:deutsch_master/screens/writing/writing_editor.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String k) => find.byKey(ValueKey(k));

WritingPart _part(String id) =>
    WritingCatalog.all.firstWhere((p) => p.id == id);

String _words(int n) => List.filled(n, 'Wort').join(' ');

extension on WidgetTester {
  AppLocalizations get l10n =>
      element(find.byType(AppNavBar, skipOffstage: false)).l10n;
}

final _arabic = RegExp(r'[\u0600-\u06FF]');

void _check(WidgetTester tester, AppLanguage language, String where) {
  expect(tester.takeException(), isNull, reason: where);
  final paragraphs = tester
      .renderObjectList<RenderParagraph>(find.byType(RichText))
      .where((p) => p.hasSize);
  expect(
    paragraphs
        .where((p) => p.didExceedMaxLines)
        .map((p) => p.text.toPlainText()),
    isEmpty,
    reason: where,
  );
  if (language == AppLanguage.arabic) return;
  expect(
    paragraphs.map((p) => p.text.toPlainText()).where(_arabic.hasMatch),
    isEmpty,
    reason: where,
  );
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  setUp(
    () =>
        WritingTimer.clock = () =>
            TestWidgetsFlutterBinding.instance.clock.now(),
  );
  tearDown(() => WritingTimer.clock = DateTime.now);

  Future<ProgressController> open(
    WidgetTester tester,
    String partId, {
    int unit = 0,
    Map<String, Object> saved = const {},
  }) async {
    final progress = await pumpApp(tester, saved);
    final part = progress
        .writingParts(_part(partId).levelCode)
        .firstWhere((p) => p.id == partId);
    WritingScreen.open(
      tester.element(find.byType(AppNavBar)),
      part,
      part.units[unit],
    ).ignore();
    await tester.pumpAndSettle();
    return progress;
  }

  /// يحلّ التمارين الموجّهة صحيح الكل.
  Future<void> exercises(WidgetTester tester, WritingUnit unit) async {
    for (final c in unit.choices) {
      await tapVisible(tester, _key('option:${c.answer}'));
      await tester.tap(find.text(tester.l10n.check));
      await tester.pumpAndSettle();
      await tester.tap(find.text(tester.l10n.proceed));
      await tester.pumpAndSettle();
    }
    for (final (i, g) in unit.gaps.indexed) {
      await tapVisible(tester, _key('gap-$i:${g.answer}'));
    }
    if (unit.gaps.isNotEmpty) {
      await tester.tap(find.text(tester.l10n.check));
      await tester.pumpAndSettle();
      await tester.tap(find.text(tester.l10n.proceed));
      await tester.pumpAndSettle();
    }
    for (var i = 0; i < unit.model.length; i++) {
      await tapVisible(tester, _key('order-$i'));
    }
    if (unit.model.isNotEmpty) {
      await tester.tap(find.text(tester.l10n.check));
      await tester.pumpAndSettle();
      expect(find.text(tester.l10n.writingOrderRight), findsOneWidget);
      await tester.tap(find.text(tester.l10n.proceed));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('من «تعلّم» لآخر المهمّة: الخطوات، الـXP، والمهمّة الجاية', (
    tester,
  ) async {
    final progress = await pumpApp(tester, {'placement.level': 'A2'});
    await tester.tap(find.byIcon(Icons.menu_book_outlined).last);
    await tester.pumpAndSettle();
    final card = _key('writing-A2');
    await tester.scrollUntilVisible(
      card,
      200,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tapVisible(tester, card);
    expect(find.byType(WritingListScreen), findsOneWidget);

    final unit = _part('schreiben-a2-1').units.first;
    await tapVisible(tester, _key('writing-${unit.id}'));
    expect(find.text(unit.situation.translation), findsNothing);
    await tapVisible(tester, _key('writing-translation'));
    expect(find.text(tester.l10n.writingStepTask), findsNothing);
    await tester.tap(find.text(tester.l10n.writingToPhrases));
    await tester.pumpAndSettle();
    await tester.tap(find.text(tester.l10n.writingToExercises));
    await tester.pumpAndSettle();
    await exercises(tester, unit);
    expect(_key('writing-model'), findsOneWidget);
    await tester.tap(find.text(tester.l10n.writingToWrite));
    await tester.pumpAndSettle();

    // 9 كلمات < نصف 20: ما ينجمش يكمّل.
    final before = progress.xpToday;
    FilledButton finish() => tester.widget<FilledButton>(
      find.descendant(
        of: _key('writing-finish'),
        matching: find.byType(FilledButton),
      ),
    );
    await tester.ensureVisible(_key('writing-text'));
    await tester.enterText(_key('writing-text'), _words(9));
    await tester.pump();
    expect(find.text('9 / 20–30'), findsOneWidget);
    expect(finish().onPressed, isNull);
    await tester.enterText(_key('writing-text'), _words(10));
    await tester.pump();
    expect(finish().onPressed, isNotNull);
    await tester.tap(_key('writing-finish'));
    await tester.pumpAndSettle();
    expect(_key('writing-finished'), findsOneWidget);
    expect(progress.isWritingDone(unit), isTrue);
    expect(progress.xpToday - before, Xp.writing);
    expect(progress.writingDraft(unit), _words(10));
    expect(find.text(_words(10)), findsOneWidget);

    // مرّة أخرى: بلا XP.
    await tapVisible(tester, _key('writing-back-to-text'));
    await tester.tap(_key('writing-finish'));
    await tester.pumpAndSettle();
    expect(_key('writing-xp'), findsNothing);
    expect(progress.xpToday - before, Xp.writing);

    await tapVisible(tester, _key('writing-next-task'));
    expect(
      tester.widget<WritingScreen>(find.byType(WritingScreen)).unitId,
      'schreiben-a2-1-02',
    );
    Navigator.of(tester.element(find.byType(WritingScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(WritingListScreen), findsOneWidget);
    expect(progress.writingDone('A2'), 1);
  });

  testWidgets('الوقت: يبدا بزرّ، يقعد يمشي بين الخطوات، وما يسكّرش الخانة', (
    tester,
  ) async {
    await open(tester, 'schreiben-b1-3');
    await tester.tap(_key('writing-step-write'));
    await tester.pumpAndSettle();
    expect(_key('writing-timer'), findsNothing);
    await tapVisible(tester, _key('writing-timer-start'));
    expect(tester.widget<Text>(_key('writing-timer')).data, startsWith('1'));
    await tester.tap(_key('writing-step-phrases'));
    await tester.pump(const Duration(minutes: 5));
    await tester.pumpAndSettle();
    await tester.tap(_key('writing-step-write'));
    await tester.pumpAndSettle();
    final left = tester.widget<Text>(_key('writing-timer')).data!;
    expect(int.parse(left.split(':').first), inInclusiveRange(8, 10));
    await tester.pump(const Duration(minutes: 11));
    await tester.pumpAndSettle();
    expect(_key('writing-timer-over'), findsOneWidget);
    await tester.ensureVisible(_key('writing-text'));
    await tester.enterText(_key('writing-text'), _words(20));
    await tester.pump();
    await tester.tap(_key('writing-finish'));
    await tester.pumpAndSettle();
    expect(_key('writing-finished'), findsOneWidget);
  });

  testWidgets('المسودّة تقعد كي يخرج في الحين', (tester) async {
    final progress = await open(tester, 'schreiben-c1-2');
    await tester.tap(_key('writing-step-write'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(_key('writing-text'));
    await tester.enterText(_key('writing-text'), 'Sehr geehrte Frau Brehm,');
    Navigator.of(tester.element(find.byType(WritingScreen))).pop();
    await tester.pumpAndSettle();
    final unit = _part('schreiben-c1-2').units.first;
    expect(progress.writingDraft(unit), 'Sehr geehrte Frau Brehm,');
    expect(progress.isWritingDone(unit), isFalse);
  });

  testWidgets('ترتيب غالط: ✗ والترتيب الصحيح والقاعدة', (tester) async {
    final part = _part('schreiben-a1-2');
    final unit = part.units.first;
    await open(tester, part.id);
    await tester.tap(_key('writing-step-exercises'));
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('option:${unit.choices.single.answer}'));
    await tester.tap(find.text(tester.l10n.check));
    await tester.pumpAndSettle();
    await tester.tap(find.text(tester.l10n.proceed));
    await tester.pumpAndSettle();
    for (final (i, g) in unit.gaps.indexed) {
      await tapVisible(tester, _key('gap-$i:${g.distractors.first}'));
    }
    await tester.tap(find.text(tester.l10n.check));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.cancel), findsNWidgets(3));
    await tester.tap(find.text(tester.l10n.proceed));
    await tester.pumpAndSettle();
    for (var i = unit.model.length - 1; i >= 0; i--) {
      await tapVisible(tester, _key('order-$i'));
    }
    await tester.tap(find.text(tester.l10n.check));
    await tester.pumpAndSettle();
    expect(find.text(tester.l10n.writingOrderWrong), findsOneWidget);
    expect(find.text(part.orderRule!), findsOneWidget);
  });

  testWidgets('استمارة A1: غلطة تتفسّر، وتكمل كي تصحّ الكل', (tester) async {
    final progress = await open(tester, 'schreiben-a1-1');
    final unit = _part('schreiben-a1-1').units.first;
    expect(_key('writing-step-model'), findsNothing);
    await tester.tap(_key('writing-step-write'));
    await tester.pumpAndSettle();
    final open_ = [
      for (final (i, f) in unit.fields.indexed)
        if (!f.isGiven) i,
    ];
    for (final i in open_) {
      await tester.ensureVisible(_key('writing-field-$i'));
      await tester.enterText(
        _key('writing-field-$i'),
        i == open_.first ? 'Quatsch' : unit.fields[i].answers.last,
      );
    }
    await tester.pump();
    await tester.tap(_key('writing-form-check'));
    await tester.pumpAndSettle();
    expect(find.text(tester.l10n.writingFormResult(4, 5)), findsOneWidget);
    expect(find.byIcon(Icons.cancel), findsNWidgets(2));
    await tester.tap(_key('writing-form-check'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(_key('writing-field-${open_.first}'));
    await tester.enterText(
      _key('writing-field-${open_.first}'),
      unit.fields[open_.first].answers.first,
    );
    await tester.pump();
    await tester.tap(_key('writing-form-check'));
    await tester.pumpAndSettle();
    expect(progress.isWritingDone(unit), isFalse);
    await tester.tap(_key('writing-form-check'));
    await tester.pumpAndSettle();
    expect(progress.isWritingDone(unit), isTrue);
    expect(_key('writing-finished'), findsOneWidget);
  });

  for (final language in AppLanguage.values) {
    for (final (width, scale) in [(320.0, 1.3), (412.0, 1.0)]) {
      testWidgets('كل الخطوات: ${language.code}، $width × $scale', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 740);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final progress = await pumpApp(tester);
        progress.developerMode = true;
        addTearDown(() => progress.developerMode = false);
        await tester.runAsync(() => progress.setLanguage(language));
        await tester.pumpAndSettle();
        expect(progress.language, language);
        final home = tester.element(find.byType(AppNavBar));
        for (final code in writingLevels) {
          WritingListScreen.open(home, code).ignore();
          await tester.pumpAndSettle();
          _check(tester, language, '$code: القائمة');
          Navigator.of(home).pop();
          await tester.pumpAndSettle();
          for (final part in progress.writingParts(code)) {
            final unit = part.units.first;
            WritingScreen.open(home, part, unit).ignore();
            await tester.pumpAndSettle();
            await tapVisible(tester, _key('writing-translation'));
            _check(tester, language, '${unit.id}: المطلوب');
            await tester.tap(_key('writing-step-phrases'));
            await tester.pumpAndSettle();
            _check(tester, language, '${unit.id}: الجمل');
            await tester.tap(_key('writing-step-exercises'));
            await tester.pumpAndSettle();
            await exercises(tester, unit);
            _check(tester, language, '${unit.id}: بعد التمارين');
            await tester.tap(_key('writing-step-write'));
            await tester.pumpAndSettle();
            _check(tester, language, '${unit.id}: الكتابة');
            if (part.kind != WritingKind.form) {
              await tapVisible(tester, _key('writing-timer-start'));
              await tester.ensureVisible(_key('writing-text'));
              await tester.enterText(_key('writing-text'), unit.modelText);
              await tester.pump();
              _check(tester, language, '${unit.id}: النص');
              await tester.tap(_key('writing-finish'));
              await tester.pumpAndSettle();
              expect(_key('writing-finished'), findsOneWidget);
              _check(tester, language, '${unit.id}: النهاية');
            }
            Navigator.of(home).pop();
            await tester.pumpAndSettle();
          }
        }
      });
    }
  }
}

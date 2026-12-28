// شاشات الاستماع: القائمة، التسجيل، التصحيح، النص، والحفظ؛ بالثلاث لغات
// وعلى شاشة صغيرة.
import 'dart:io';

import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/listening.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/listening/listening_screen.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/german_text.dart';
import 'package:deutsch_master/widgets/step_layout.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final _units = [
  for (final u in ListeningCatalog.all)
    if (u.levelCode == 'A1') u,
];

/// محادثة بثلاث أسئلة، مرّتين.
final _unit = _units.first;

Finder _key(String key) => find.byKey(ValueKey(key));

BuildContext _home(WidgetTester tester) =>
    tester.element(find.byType(AppNavBar, skipOffstage: false));

bool _enabled(WidgetTester tester, String key) =>
    tester.widget<StepButton>(_key(key)).onPressed != null;

Future<void> _listen(WidgetTester tester) => tapVisible(
  tester,
  find.descendant(
    of: _key('listening-play'),
    matching: find.byType(FilledButton),
  ),
);

Future<void> _answer(
  WidgetTester tester,
  ListeningUnit unit, {
  required bool right,
}) async {
  for (final (i, q) in unit.questions.indexed) {
    final option = right ? q.answer : (q.answer + 1) % q.options.length;
    await tapVisible(tester, _key('listening-q$i-o$option'));
  }
}

void main() {
  testWidgets('القائمة: مهمّة اليوم، القادمة مقفولة، ومن بعد غداً', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    ListeningListScreen.open(_home(tester), 'A1').ignore();
    await tester.pumpAndSettle();
    expect(_key('daily-today'), findsOneWidget);
    expect(find.text('المتبقّي: ${_units.length}'), findsOneWidget);
    await tapVisible(tester, _key('listening-${_units[1].id}'));
    expect(find.byType(ListeningScreen), findsNothing);

    await c.completeListening(_unit);
    await tester.pumpAndSettle();
    expect(_key('daily-tomorrow'), findsOneWidget);
    // العدّاد في البطاقة الفوقانية: نطلعو ليها.
    await tester.drag(find.byType(Scrollable).last, const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(find.text('المتبقّي: ${_units.length - 1}'), findsOneWidget);
  });

  testWidgets('السماع مرّتين، التصحيح بالتفسير، النص، والنهاية', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    final speaker = useFakeSpeakButtons();
    ListeningScreen.open(_home(tester), _unit).ignore();
    await tester.pumpAndSettle();

    // النص الألماني ما يظهرش قبل الأجوبة.
    for (final l in _unit.lines) {
      expect(find.text(l.german), findsNothing);
    }
    await _answer(tester, _unit, right: true);
    expect(_enabled(tester, 'listening-check'), isFalse, reason: 'ما سمعش');
    await _listen(tester);
    expect(speaker.spoken.single, [for (final l in _unit.lines) l.german]);
    expect(_enabled(tester, 'listening-check'), isTrue);
    await _listen(tester);
    final heard = speaker.spoken.length;
    await _listen(tester);
    expect(speaker.spoken, hasLength(heard), reason: 'مرّتين برك');

    await tapVisible(tester, _key('listening-check'));
    expect(_key('listening-result'), findsOneWidget);
    await tester.scrollUntilVisible(
      _key('listening-q2-explanation'),
      200,
      scrollable: find.byType(Scrollable).hitTestable().last,
    );
    expect(c.isListeningDone(_unit), isFalse);

    await tapVisible(tester, _key('listening-to-transcript'));
    expect(find.text(_unit.lines.first.german), findsOneWidget);
    final before = c.xpToday;
    await tapVisible(tester, _key('listening-finish'));
    expect(_key('listening-finished'), findsOneWidget);
    expect(find.text('+${Xp.listening} XP'), findsOneWidget);
    expect(c.xpToday, before + Xp.listening);
    expect(c.isListeningDone(_unit), isTrue);

    // المعاودة ما تزيدش XP.
    await c.completeListening(_unit);
    expect(c.xpToday, before + Xp.listening);
  });

  testWidgets('راسب: يشوف النص ويعاود من الأوّل', (tester) async {
    final c = await pumpApp(tester);
    ListeningScreen.open(_home(tester), _unit).ignore();
    await tester.pumpAndSettle();
    await _listen(tester);
    await _answer(tester, _unit, right: false);
    await tapVisible(tester, _key('listening-check'));
    await tapVisible(tester, _key('listening-to-transcript'));
    expect(_key('listening-finish'), findsNothing);
    await tapVisible(tester, _key('listening-retry'));
    expect(_enabled(tester, 'listening-check'), isFalse);
    expect(find.text(arL10n.playsLeft(2)), findsOneWidget);
    expect(c.isListeningDone(_unit), isFalse);
    expect(c.dailyListening('A1').today, [_unit]);
  });

  test('الإكمال يتحفظ ويتدمج: أقدم يوم', () async {
    final c = await makeController();
    await c.completeListening(_unit);
    final core = c.store.exportPart(SyncPart.core);
    expect(core['listeningDone'], {_unit.id: '${c.today}'});
    final merged = mergeProgress(
      SyncPart.core,
      base: null,
      local: core,
      remote: {
        'listeningDone': {_unit.id: '2020-01-01', _units[1].id: '2020-01-02'},
      },
    );
    expect(merged['listeningDone'], {
      _unit.id: '2020-01-01',
      _units[1].id: '2020-01-02',
    });
    final other = await makeController();
    await other.applySynced(SyncPart.core, merged);
    expect(other.listeningDone('A1'), 2);
  });

  for (final lang in AppLanguage.values) {
    testWidgets('${lang.code}: كل الخطوات على 320 بخط ×1.3', (tester) async {
      for (final weight in ['Regular', 'Medium', 'Bold']) {
        final loader = FontLoader('Tajawal')
          ..addFont(
            Future.value(
              ByteData.sublistView(
                File('assets/fonts/Tajawal-$weight.ttf').readAsBytesSync(),
              ),
            ),
          );
        await loader.load();
      }
      final c = await pumpApp(tester);
      c.developerMode = true;
      await tester.runAsync(() => c.setLanguage(lang));
      await tester.pumpAndSettle();
      tester.view
        ..physicalSize = const Size(320, 640)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpAndSettle();
      expect(c.isTranslated(_units[1].id), isTrue);

      ListeningListScreen.open(_home(tester), 'A1').ignore();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // إعلان: مرّة وحدة، صحيح ولا خطأ.
      ListeningScreen.open(_home(tester), _units[1]).ignore();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await _listen(tester);
      await _answer(tester, _units[1], right: true);
      await tapVisible(tester, _key('listening-check'));
      expect(tester.takeException(), isNull);
      await tapVisible(tester, _key('listening-to-transcript'));
      expect(tester.takeException(), isNull);
      expect(find.byType(GermanText), findsWidgets);
      await tapVisible(tester, _key('listening-finish'));
      expect(tester.takeException(), isNull);
      expect(_key('listening-finished'), findsOneWidget);
    });
  }
}

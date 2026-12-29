// الامتحانات التدريبية على شاشة صغيرة (320، خط ×1.3)، بالخط الحقيقي: كل
// أنواع الأسئلة (حروف، خانات، مين قال هذا)، الاستمارة، المحادثة، والنتيجة.
import 'dart:io';

import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  setUpAll(() async {
    final font = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (f.path.endsWith('.ttf')) {
        font.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
      }
    }
    await font.load();
  });
  setUp(() => ExamScreen.createSpeaker = FakeSpeaker.new);
  tearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);

  const cases = {
    'osd-a1-01': AppLanguage.arabic,
    'telc-b1-01': AppLanguage.french,
    'osd-b2-01': AppLanguage.english,
    'goethe-c1-01': AppLanguage.arabic,
    'telc-c1-01': AppLanguage.french,
  };
  for (final MapEntry(key: id, value: language) in cases.entries) {
    testWidgets('$id (${language.code}): كل الأقسام، بلا نص مقصوص', (
      tester,
    ) async {
      final exam = ExamCatalog.all.firstWhere((e) => e.id == id);
      final l10n = lookupAppLocalizations(language.locale);
      final c = await pumpApp(tester);
      tester.view.physicalSize = const Size(320 * 3, 2400);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      c.developerMode = true;
      addTearDown(() => c.developerMode = false);
      await tester.runAsync(() => c.setLanguage(language));
      await tester.pumpAndSettle();
      ExamScreen.open(tester.element(find.byType(Scaffold).first), exam);
      await tester.pumpAndSettle();

      void check(String where) {
        final cut = tester
            .renderObjectList<RenderParagraph>(find.byType(RichText))
            .where((p) => p.hasSize && p.didExceedMaxLines)
            .map((p) => p.text.toPlainText());
        expect(cut, isEmpty, reason: where);
        expect(tester.takeException(), isNull, reason: where);
      }

      Future<void> scrollThrough(String where) async {
        final list = find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axis == Axis.vertical,
            )
            .hitTestable()
            .first;
        final position = tester.state<ScrollableState>(list).position;
        check(where);
        while (position.pixels < position.maxScrollExtent) {
          position.jumpTo(
            (position.pixels + 600).clamp(0, position.maxScrollExtent),
          );
          await tester.pump();
          check(where);
        }
      }

      await scrollThrough('المقدّمة');
      await tapVisible(tester, find.text(l10n.practiceStart));
      for (final s in exam.sections) {
        await scrollThrough('مقدّمة ${s.kind.name}');
        await tapVisible(tester, find.text(l10n.startSection));
        if (s case SpeakingSection(:final tasks)) {
          for (final t in tasks) {
            await tapVisible(tester, find.byKey(ValueKey('model-${t.id}')));
          }
        }
        await scrollThrough(s.kind.name);
        await tapVisible(tester, find.text(l10n.examFinishSection));
        final confirm = find.text(l10n.examFinishSection);
        if (confirm.evaluate().isNotEmpty) {
          await tapVisible(tester, confirm.last);
        }
      }
      await scrollThrough('النتيجة');
      expect(find.text(l10n.backToExams), findsOneWidget);
    });
  }
}

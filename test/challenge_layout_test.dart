// «التحدّي ضدّ الوقت» بالثلاث لغات وعلى الشاشات الصغار بالخط الحقيقي: حتى
// نص ما يتقصّ، وما فماش عربي في الفرنسية والإنجليزية.
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';
import 'support/challenge_play.dart';

final _arabic = RegExp(r'[\u0600-\u06FF]');

Iterable<String> _truncated(WidgetTester tester) => tester
    .renderObjectList<RenderParagraph>(find.byType(RichText))
    .where((p) => p.hasSize && p.didExceedMaxLines)
    .map((p) => p.text.toPlainText());

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });
  setUp(() => ChallengeScreen.createRandom = () => Random(1));
  tearDown(() => ChallengeScreen.createRandom = Random.new);

  for (final language in AppLanguage.values) {
    for (final (width, scale) in [(320.0, 1.0), (360.0, 1.3)]) {
      testWidgets('${language.name}: عرض $width، خط ×$scale', (tester) async {
        final c = await pumpApp(tester, {'placement.level': 'B2'});
        tester.view.physicalSize = Size(width * 3, 2100);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        addTearDown(() => c.developerMode = false);
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(language.locale);
        void check(String where) {
          expect(tester.takeException(), isNull, reason: where);
          expect(_truncated(tester), isEmpty, reason: where);
          if (language == AppLanguage.arabic) return;
          final texts = tester
              .renderObjectList<RenderParagraph>(find.byType(RichText))
              .map((p) => p.text.toPlainText());
          expect(texts.where(_arabic.hasMatch), isEmpty, reason: where);
        }

        for (final level in challengeLevels) {
          await openChallenge(tester, level: level);
          check('$level intro');
          await startChallenge(tester);
          for (var i = 0; i < 10; i++) {
            check('$level ${currentChallengeKey(tester)}');
            await answerChallenge(tester, c, correctly: i.isEven);
          }
          await tester.pumpAndSettle();
          expect(find.text(l10n.challengeAgain), findsOneWidget);
          final list = find.byType(Scrollable).hitTestable().last;
          for (var i = 0; i < 12; i++) {
            check('$level result');
            await tester.drag(list, const Offset(0, -400));
            await tester.pump();
          }
          Navigator.of(tester.element(find.byType(ChallengeScreen))).pop();
          await tester.pumpAndSettle();
        }
      });
    }
  }
}

// لعب «التحدّي ضدّ الوقت» في التستات.
import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Finder byKey(String key, {bool skip = true}) =>
    find.byKey(ValueKey(key), skipOffstage: skip);

Future<void> openChallenge(WidgetTester tester, {String level = 'A1'}) async {
  ChallengeScreen.open(tester.element(find.byType(AppNavBar)), level).ignore();
  await tester.pumpAndSettle();
}

/// `pumpAndSettle` يجري الساعة كامل: في التحدّي نستعملو pump برك.
Future<void> startChallenge(
  WidgetTester tester, [
  String key = 'challenge-start',
]) async {
  await tester.tap(byKey(key));
  await tester.pump();
  await tester.pump();
}

/// السؤال الظاهر، من مفتاح القائمة.
String currentChallengeKey(WidgetTester tester) {
  final list = tester.widget(
    find.byWidgetPredicate(
      (w) => switch (w.key) {
        ValueKey<String>(:final value) => value.startsWith(
          'challenge-question-',
        ),
        _ => false,
      },
    ),
  );
  return (list.key! as ValueKey<String>).value.substring(
    'challenge-question-'.length,
  );
}

/// الجواب الصحيح لسؤال ظاهر، بلغة الشرح.
String challengeAnswer(ProgressController c, String key) {
  final set = ChallengeCatalog.all.firstWhere((s) => s.items.containsKey(key));
  final l10n = lookupAppLocalizations(c.language.locale);
  return ChallengeCatalog.questions(
    set,
    c.levelDefinitions,
    l10n,
  ).firstWhere((q) => q.key == key).answer;
}

Future<void> answerChallenge(
  WidgetTester tester,
  ProgressController c, {
  required bool correctly,
  Duration after = const Duration(seconds: 2),
}) async {
  final answer = challengeAnswer(c, currentChallengeKey(tester));
  await tester.pump(after);
  final option = correctly
      ? byKey('option:$answer', skip: false)
      : find
            .byWidgetPredicate(
              (w) => switch (w.key) {
                ValueKey<String>(:final value) =>
                  value.startsWith('option:') && value != 'option:$answer',
                _ => false,
              },
              // شاشة قصيرة: الخيار مبني تحت، وما يبانش بعد.
              skipOffstage: false,
            )
            .first;
  await tester.ensureVisible(option);
  await tester.pump();
  await tester.tap(option);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump();
}

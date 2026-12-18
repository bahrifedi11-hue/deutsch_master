import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  group('البنية (gen-l10n)', () {
    testWidgets('التطبيق فيه نصوص الواجهة وترجمة material_ui بالعربي', (
      tester,
    ) async {
      await pumpApp(tester);
      final context = tester.element(find.byType(Scaffold).first);
      expect(AppLocalizations.of(context).localeName, 'ar');
      expect(context.l10n.appTitle, 'Deutsch Master');
      // MaterialLocalizations متاع material_ui (موش متاع الـSDK).
      expect(MaterialLocalizations.of(context).okButtonLabel, 'حسنًا');
      expect(Directionality.of(context), TextDirection.rtl);
    });

    test('ما فماش flutter_localizations ولا delegates المولّدة في lib/', () {
      final offenders = <String>[];
      for (final f in Directory('lib').listSync(recursive: true)) {
        final path = f.path.replaceAll(r'\', '/');
        if (f is! File ||
            !path.endsWith('.dart') ||
            path.startsWith('lib/l10n/generated/')) {
          continue;
        }
        final code = f
            .readAsLinesSync()
            .where((l) => !l.trimLeft().startsWith('//'))
            .join('\n');
        if (code.contains('package:flutter_localizations/') ||
            code.contains('AppLocalizations.localizationsDelegates')) {
          offenders.add(path);
        }
      }
      expect(offenders, isEmpty);
    });

    test('الكود المولّد متّفق مع ملفات ARB', () {
      // كي يتبدّل ARB لازم `flutter gen-l10n` (ولا flutter pub get).
      final arb = jsonDecode(
        File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
      ) as Map<String, Object?>;
      final generated = File('lib/l10n/generated/app_localizations.dart')
          .readAsStringSync();
      final missing = [
        for (final key in arb.keys)
          if (!key.startsWith('@') &&
              !RegExp('(get|String) $key\\b').hasMatch(generated))
            key,
      ];
      expect(missing, isEmpty);
    });

    test('كل لغة شرح عندها ملف ARB، والمتاحة مترجمة كاملة', () {
      Set<String> keys(String code) {
        final file = File('lib/l10n/arb/app_$code.arb');
        expect(file.existsSync(), isTrue, reason: file.path);
        final arb = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
        return {
          for (final k in arb.keys)
            if (!k.startsWith('@')) k,
        };
      }

      final template = keys('ar');
      for (final language in AppLanguage.values) {
        final translated = keys(language.code);
        expect(
          AppLocalizations.supportedLocales,
          contains(language.locale),
          reason: language.code,
        );
        // نص زايد ما عندوش أصل في العربي: غلطة في الاسم.
        expect(translated.difference(template), isEmpty, reason: language.code);
        // اللغة ما تتفتحش للطلبة قبل ما تكمل ترجمتها (الناقص يرجع للعربي).
        if (language.available) {
          expect(
            template.difference(translated),
            isEmpty,
            reason: '${language.code} متاحة وترجمتها ناقصة',
          );
        }
      }
    });
  });

  test('الفرنسية: نصوص الواجهة كاملة والجمع بقواعد الفرنسي', () {
    final fr = lookupAppLocalizations(const Locale('fr'));
    expect(fr.navProfile, 'Mon compte');
    // في الفرنسي 0 و1 مفرد، والباقي جمع.
    expect(fr.countQuestions(0), '0 question');
    expect(fr.countQuestions(1), '1 question');
    expect(fr.countQuestions(2), '2 questions');
    expect(fr.countWords(805), '805 mots');
    expect(
      fr.examUnanswered(1),
      startsWith('Tu n’as pas répondu à 1 question.'),
    );
    expect(
      fr.examUnanswered(3),
      startsWith('Tu n’as pas répondu à 3 questions.'),
    );
    // الفرنسية مازالت مقفولة للطلبة («Bientôt disponible»).
    expect(AppLanguage.french.available, isFalse);
    expect(fr.comingSoon, 'Bientôt disponible');
  });
}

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

  test('الإنجليزية: نصوص الواجهة كاملة والجمع بقواعد الإنجليزي', () {
    final en = lookupAppLocalizations(const Locale('en'));
    expect(en.navProfile, 'Profile');
    // في الإنجليزي 1 برك مفرد (0 جمع، موش كيف الفرنسي).
    expect(en.countQuestions(0), '0 questions');
    expect(en.countQuestions(1), '1 question');
    expect(en.countWords(805), '805 words');
    expect(
      en.examUnanswered(1),
      startsWith('You haven’t answered 1 question.'),
    );
    expect(AppLanguage.english.available, isFalse);
    expect(en.comingSoon, AppLanguage.english.comingSoon);
  });

  test('تقرير الأسبوع: العنوان والأسماء، ويوم الجمعة اسم يوم برك', () {
    const expected = {
      'ar': [
        'تقرير الأسبوع',
        'من 19/12 إلى 25/12',
        'الدروس المكتملة هذا الأسبوع',
        'الكلمات الجديدة هذا الأسبوع',
        'نقاط XP هذا الأسبوع',
      ],
      'fr': [
        'Bilan de la semaine',
        'Du 19/12 au 25/12',
        'Leçons terminées cette semaine',
        'Nouveaux mots cette semaine',
        'Points XP cette semaine',
      ],
      'en': [
        'Weekly report',
        '19/12 to 25/12',
        'Lessons completed this week',
        'New words this week',
        'XP points this week',
      ],
    };
    final friday = RegExp('جمعة|vendredi|friday', caseSensitive: false);
    expected.forEach((code, texts) {
      final l10n = lookupAppLocalizations(Locale(code));
      expect([
        l10n.weeklyTitle,
        l10n.weeklyRange('19/12', '25/12'),
        l10n.weeklyLessons,
        l10n.weeklyWords,
        l10n.weeklyXp,
      ], texts);
      final arb = jsonDecode(
        File('lib/l10n/arb/app_$code.arb').readAsStringSync(),
      ) as Map<String, Object?>;
      expect(
        [
          for (final MapEntry(:key, :value) in arb.entries)
            if (friday.hasMatch('$value')) key,
        ],
        ['weekdayFriday'],
        reason: code,
      );
    });
  });

  test('الفرنسية والإنجليزية: حتى نص ناقص، ونفس القيم بين الأقواس', () {
    Map<String, String> texts(String code) {
      final arb = jsonDecode(
        File('lib/l10n/arb/app_$code.arb').readAsStringSync(),
      ) as Map<String, Object?>;
      return {
        for (final MapEntry(:key, :value) in arb.entries)
          if (!key.startsWith('@')) key: value! as String,
      };
    }

    Set<String> placeholders(String text) => {
      for (final m in RegExp(r'\{(\w+)[},]').allMatches(text)) m[1]!,
    };

    final ar = texts('ar');
    for (final code in ['fr', 'en']) {
      final translated = texts(code);
      expect(ar.keys.toSet().difference(translated.keys.toSet()), isEmpty);
      translated.forEach((key, text) {
        expect(text, isNot(matches(RegExp(r'[\u0600-\u06FF]'))), reason: key);
        expect(
          placeholders(text),
          placeholders(ar[key]!),
          reason: '$code: $key',
        );
      });
    }
  });
}

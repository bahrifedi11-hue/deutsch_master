// «الرحلة إلى ألمانيا»: المشاهد، الخلفيات، وأسماء المراحل.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/journey.dart';
import 'package:deutsch_master/screens/journey/journey_arrival_screen.dart';
import 'package:deutsch_master/theme/app_colors.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';
import 'support/arabic_review.dart';

double _contrast(Color a, Color b) {
  final x = a.computeLuminance() + 0.05, y = b.computeLuminance() + 0.05;
  return x > y ? x / y : y / x;
}

void main() {
  test('مرحلة لكل مستوى، بنفس الترتيب', () {
    expect(
      [for (final s in JourneyStage.values) s.levelCode],
      [for (final l in Course.levels) l.code],
    );
  });

  test('المشاهد: ألوان العلامة برك، بلا صور مضمّنة ولا روابط', () {
    final colors = {
      for (final c in AppJourneyColors.faded.keys)
        '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}'
            .toUpperCase(),
    };
    for (final path in [
      for (final s in JourneyStage.values) s.asset,
      'assets/journey/student.svg',
    ]) {
      final svg = File(path).readAsStringSync();
      final used = {
        for (final m in RegExp('#[0-9A-Fa-f]{6}').allMatches(svg))
          m[0]!.toUpperCase(),
      };
      expect(used.difference(colors), isEmpty, reason: path);
      expect(svg, isNot(contains('<image')), reason: path);
      expect(svg, isNot(contains('href')), reason: path);
    }
  });

  test('الكتيبة تتقرا فوق كل لون في الخلفية', () {
    for (final background in AppJourneyColors.faded.values) {
      for (final text in [
        AppColors.textPrimary,
        AppColors.textSecondary,
        AppColors.primary,
        AppColors.reward,
      ]) {
        expect(_contrast(text, background), greaterThanOrEqualTo(4.5));
      }
    }
  });

  test('أسماء المراحل بالثلاث لغات', () {
    final seen = <String>{};
    for (final language in AppLanguage.values) {
      final l10n = lookupAppLocalizations(language.locale);
      for (final stage in JourneyStage.values) {
        for (final text in [
          l10n.journeyStage(stage),
          l10n.journeyStageBody(stage),
        ]) {
          expect(text.trim(), isNotEmpty);
          expect(seen.add(text), isTrue, reason: text);
        }
      }
    }
  });

  group('الخريطة', () {
    Finder key(String k) => find.byKey(ValueKey(k));
    List<String> done(int level, [int? count]) => [
      for (final l in Course.levels[level].lessons.take(count ?? 99)) l.id,
    ];

    testWidgets('المرحلة الحالية وامتحاناتها والجاية، والزرّ يحلّ الكل', (
      tester,
    ) async {
      await pumpApp(tester, {'progress.completed_lessons': done(0, 4)});
      await scrollTo(tester, key('journey-toggle'));
      expect(key('journey-level-A0'), findsOneWidget);
      expect(key('journey-level-A2'), findsNothing);
      await tapVisible(tester, key('journey-toggle'));
      await scrollTo(tester, key('journey-destination-C1'));
      expect(key('journey-destination-C1'), findsOneWidget);
    });

    testWidgets('الطالب يتقدّم مع الدروس، ومن بعد في الامتحانات', (
      tester,
    ) async {
      Future<double> at(Map<String, Object> saved, String row) async {
        await pumpApp(tester, saved);
        await scrollTo(tester, key('journey-toggle'));
        final student = find.descendant(
          of: key(row),
          matching: key('journey-student'),
        );
        expect(student, findsOneWidget);
        return tester.getCenter(student).dy - tester.getTopLeft(key(row)).dy;
      }

      final start = await at({}, 'journey-level-A0');
      await tester.pumpWidget(const SizedBox());
      final half = await at({
        'progress.completed_lessons': done(0, 5),
      }, 'journey-level-A0');
      expect(half, greaterThan(start + 20));
      await tester.pumpWidget(const SizedBox());
      await at({'progress.completed_lessons': done(0)}, 'journey-exams-A0');
    });
  });

  test('التشجيع: 20 جملة على الأقل لكل مرحلة، مختلفة، بالثلاث لغات', () {
    for (final language in AppLanguage.values) {
      final l10n = lookupAppLocalizations(language.locale);
      final all = <String>{};
      for (final stage in JourneyStage.values) {
        final texts = {
          for (final kind in CheerKind.values)
            for (var i = 0; i < kind.count; i++) l10n.cheer(stage, kind, i),
        };
        expect(texts.length, greaterThanOrEqualTo(20), reason: '$stage');
        for (final text in texts) {
          expect(all.add(text), isTrue, reason: 'يتعاود: $text');
          expect(text.length, inInclusiveRange(10, 75), reason: text);
          expect(
            RegExp('[\u0600-\u06FF]').hasMatch(text),
            language == AppLanguage.arabic,
            reason: text,
          );
          if (language == AppLanguage.arabic) {
            expect(dialectIn(text), isEmpty, reason: text);
          }
          if (language == AppLanguage.french) {
            expect(
              RegExp(
                r'\b(vous|votre|vos)\b',
                caseSensitive: false,
              ).hasMatch(text),
              isFalse,
              reason: text,
            );
          }
        }
      }
    }
  });

  testWidgets('السلسلة: لافتة صغيرة في الرئيسية كي يتعلّم اليوم', (
    tester,
  ) async {
    final cheer = find.byKey(const ValueKey('cheer-streak'));
    await pumpApp(tester);
    expect(cheer, findsNothing);
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, {
      'motivation': jsonEncode({
        'active': ['2026-12-01', '2026-12-02', '2026-12-03'],
      }),
    });
    expect(cheer, findsOneWidget);
  });

  testWidgets('آخر الرحلة: بعد C1 برلين', (tester) async {
    await pumpApp(tester);
    unawaited(
      JourneyArrivalScreen.open(tester.element(find.byType(AppNavBar)), 'C1'),
    );
    await tester.pumpAndSettle();
    expect(find.text('وصلت إلى برلين!'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('arrival-continue')));
    await tester.pumpAndSettle();
    expect(find.byType(AppNavBar), findsOneWidget);
  });
}

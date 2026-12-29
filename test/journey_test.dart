// «الرحلة إلى ألمانيا»: المشاهد، الخلفيات، وأسماء المراحل.
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/journey.dart';
import 'package:deutsch_master/theme/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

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
}

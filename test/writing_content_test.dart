// محتوى الكتابة: الشكل الرسمي متاع كل جزء، كل مهمّة كاملة، النص النموذجي
// بعدد الكلمات المطلوب، والترجمة بالفرنسية والإنجليزية.
import 'dart:io';

import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/content/content_walker.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/writing.dart';
import 'package:flutter_test/flutter_test.dart';

/// `docs/schreiben_plan.md`: الكلمات، الدقائق، وعدد النقاط.
const _official = {
  'schreiben-a1-1': (0, 0, 5, 0),
  'schreiben-a1-2': (30, 30, 15, 3),
  'schreiben-a2-1': (20, 30, 12, 3),
  'schreiben-a2-2': (30, 40, 18, 3),
  'schreiben-b1-1': (80, 80, 20, 3),
  'schreiben-b1-2': (80, 80, 25, 2),
  'schreiben-b1-3': (40, 40, 15, 3),
  'schreiben-b2-1': (150, 150, 50, 4),
  'schreiben-b2-2': (100, 100, 25, 4),
  'schreiben-c1-1': (230, 230, 50, 4),
  'schreiben-c1-2': (120, 120, 25, 4),
};

/// مهمّة لكل نهار في المستوى (`docs/daily_content_plan.md`)؛ الباقي 3.
/// في A2 الأجزاء تتداول: 35 + 35 = 70 نهار.
const _unitCount = {
  'schreiben-a1-1': 56,
  'schreiben-a1-2': 56,
  'schreiben-a2-1': 35,
  'schreiben-a2-2': 35,
  'schreiben-b1-1': 28,
  'schreiben-b1-2': 28,
  'schreiben-b1-3': 28,
  'schreiben-b2-1': 49,
  'schreiben-b2-2': 49,
  'schreiben-c1-1': 56,
  'schreiben-c1-2': 56,
};

void main() {
  const parts = WritingCatalog.all;

  test('الأجزاء الـ11 بالشكل الرسمي، وعدد المهام، بمعرّف ثابت', () {
    expect([for (final p in parts) p.id], _official.keys);
    for (final p in parts) {
      final (min, max, minutes, points) = _official[p.id]!;
      expect((p.minWords, p.maxWords, p.minutes), (min, max, minutes));
      expect(p.id, 'schreiben-${p.levelCode.toLowerCase()}-${p.number}');
      expect(
        [for (final u in p.units) u.id],
        [
          for (var i = 1; i <= (_unitCount[p.id] ?? 3); i++)
            '${p.id}-${'$i'.padLeft(2, '0')}',
        ],
      );
      for (final u in p.units) {
        expect(u.points, hasLength(points), reason: u.id);
      }
    }
    expect({for (final p in parts) p.levelCode}, writingLevels.toSet());
  });

  for (final p in parts) {
    test('${p.id}: الجمل، قائمة التثبّت، والمهام كاملة', () {
      final phrases = [...p.opening, ...p.body, ...p.closing];
      expect(phrases, hasLength(10));
      expect(p.checklist.length, inInclusiveRange(4, 5));
      for (final phrase in phrases) {
        expect(isSourceText(phrase.german), isFalse);
        expect(isSourceText(phrase.translation), isTrue);
      }
      for (final u in p.units) {
        expect(u.choices, isNotEmpty);
        for (final c in u.choices) {
          expect(c.options.toSet(), hasLength(4), reason: u.id);
          expect(c.explanation, isNotNull);
        }
        if (p.kind == WritingKind.form) {
          final open = u.fields.where((f) => !f.isGiven);
          expect(open, hasLength(5), reason: '${u.id}: 5 خانات كيف الامتحان');
          for (final f in open) {
            expect(f.explanation, isNotNull);
            expect(f.accepts(f.answers.first), isTrue);
            expect(f.accepts('Quatsch'), isFalse);
          }
          continue;
        }
        expect(p.orderRule, isNotNull);
        expect(u.model.length, inInclusiveRange(5, 7), reason: u.id);
        expect(u.model.toSet(), hasLength(u.model.length));
        // الرسالة فيها تحية في الأوّل والاسم في الآخر.
        if (p.kind == WritingKind.message) {
          expect(u.model.first, endsWith(','), reason: u.id);
          expect(u.model.last, contains('\n'), reason: u.id);
        }
        expect(
          FillBlankExercise.blank.allMatches(u.message!),
          hasLength(u.gaps.length),
          reason: u.id,
        );
        expect(u.gaps, hasLength(3));
        for (final g in u.gaps) {
          expect(g.options.toSet(), hasLength(3), reason: u.id);
        }
        // الترجمة في A1–B1 برك.
        expect(
          u.modelTranslation != null,
          p.levelCode.compareTo('B2') < 0,
          reason: u.id,
        );
      }
    });

    if (p.kind == WritingKind.form) continue;
    test('${p.id}: النص النموذجي قريب من عدد الكلمات الرسمي', () {
      for (final u in p.units) {
        final words = countWords(u.modelText);
        // «حوالي»: من 95% لـ125%؛ في A2 المجال مكتوب بالضبط.
        final (low, high) = p.minWords == p.maxWords
            ? ((p.minWords * 0.95).floor(), (p.maxWords * 1.25).ceil())
            : (p.minWords, p.maxWords);
        expect(words, inInclusiveRange(low, high), reason: u.id);
      }
    });
  }

  test('حتى نص ولا موقف ما يتعاود', () {
    final seen = <String>{};
    for (final u in parts.expand((p) => p.units)) {
      for (final text in [
        u.situation.german,
        ?u.message,
        if (u.model.isNotEmpty) u.modelText,
        for (final c in u.choices) c.answer,
      ]) {
        expect(seen.add(text), isTrue, reason: '${u.id}: $text');
      }
    }
  });

  for (final lang in AppLanguage.values) {
    if (lang == AppLanguage.arabic) continue;
    test('مترجم كامل: ${lang.code}', () {
      final translations = ContentTranslations.parse([
        for (final f in Directory(
          ContentTranslations.folder(lang.code),
        ).listSync().whereType<File>())
          if (f.uri.pathSegments.last.startsWith('schreiben-'))
            f.readAsStringSync(),
      ]);
      final walker = ContentWalker((key, text) {
        final t = translations.lookup(key, text);
        expect(t, isNotNull, reason: key);
        expect(isSourceText(t!), isFalse, reason: key);
        return t;
      });
      for (final p in parts) {
        final units = [for (final u in p.units) walker.writingUnit(u)];
        walker.writingPart(p, units: units);
        for (final (i, u) in units.indexed) {
          expect(u.modelText, p.units[i].modelText);
          expect(u.message, p.units[i].message);
        }
      }
    });
  }

  test('عدّ الكلمات والاستمارة', () {
    expect(countWords(''), 0);
    expect(countWords('  Hallo ,  Tom – 14.5. \n ok!'), 4);
    const f = WritingField('Datum', 'التاريخ', answers: ['14.5.1998']);
    expect(f.accepts(' 14. 5. 1998 '), isTrue);
    expect(f.accepts('15.4.1998'), isFalse);
    expect(f.accepts(''), isFalse);
  });
}

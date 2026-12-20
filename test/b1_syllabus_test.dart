// برنامج B1 (docs/b1_syllabus.md) مسوّدة يراجعها الشريك: التست يتثبّت اللي
// القوائم تقعد صالحة بعد كل تبديل (45 درس، 18 كلمة، ما فماش كلمة متعاودة
// ولا كلمة من A0–A2).
import 'dart:io';
import 'dart:ui';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/l10n/generated/app_localizations.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:flutter_test/flutter_test.dart';

/// الكلمة بلا أداة ولا جمع ولا `sich`، بحروف صغيرة.
String _base(String entry) => entry
    .split(' / ')
    .first
    .replaceAll(' (Pl.)', '')
    .trim()
    .replaceFirst(RegExp(r'^(der|die|das|sich) '), '')
    .toLowerCase();

void main() {
  final lines = File('docs/b1_syllabus.md').readAsLinesSync();
  final lessons = <int, List<String>>{};
  final ids = <String>[];
  var lesson = 0;
  for (final line in lines) {
    final heading = RegExp(r'^### (\d+)\.').firstMatch(line);
    if (heading != null) lesson = int.parse(heading.group(1)!);
    final id = RegExp(r'^`(b1-\d\d-[a-z-]+)`$').firstMatch(line.trim());
    if (id != null) ids.add(id.group(1)!);
    if (line.startsWith('**الكلمات')) {
      lessons[lesson] = [
        for (final m in RegExp(r'`([^`]+)`').allMatches(line)) m.group(1)!,
      ];
    }
  }

  test('45 درساً بمعرّفات مرتّبة و18 كلمة في كل درس', () {
    expect(lessons.keys, List.generate(45, (i) => i + 1));
    expect(ids, hasLength(45));
    for (var i = 0; i < ids.length; i++) {
      expect(ids[i], startsWith('b1-${'${i + 1}'.padLeft(2, '0')}-'));
    }
    for (final MapEntry(:key, :value) in lessons.entries) {
      expect(value, hasLength(18), reason: 'الدرس $key');
    }
  });

  test('لا كلمة تتكرّر، ولا كلمة من A0–A2', () {
    final known = {
      for (final level in Course.levels.take(3)) // A0–A2
        for (final l in level.lessons)
          for (final w in l.words) _base(w.german),
    };
    expect(known.length, greaterThan(1800));
    final seen = <String, int>{};
    for (final MapEntry(key: n, value: words) in lessons.entries) {
      for (final w in words) {
        final base = _base(w);
        expect(known, isNot(contains(base)), reason: 'الدرس $n: $w');
        expect(
          seen[base],
          isNull,
          reason: 'الدرس $n: $w (الدرس ${seen[base]})',
        );
        seen[base] = n;
      }
    }
    expect(seen.length, greaterThanOrEqualTo(800));
  });

  test('الدروس المكتوبة فيها كلمات البرنامج بالأداة والجمع وبالترتيب', () {
    final written = Course.levels[3].lessons;
    for (var i = 0; i < written.length; i++) {
      expect(written[i].id, ids[i]);
      expect(
        [
          for (final w in written[i].words)
            if (w.hasPlural)
              '${w.display} / ${w.pluralDisplay}'
            else if (w.pluralOnly)
              '${w.display} (Pl.)'
            else
              w.display,
        ],
        lessons[i + 1],
        reason: ids[i],
      );
    }
  });

  test('الصفة المستعملة اسم (der/die Fremde) ما يتسألش على أداتها', () {
    final l10n = lookupAppLocalizations(const Locale('ar'));
    final lesson = Course.levels[3].lessons.firstWhere(
      (l) => l.id == 'b1-41-adjectival-nouns',
    );
    final both = {
      for (final w in lesson.words)
        if (w.feminineToo) w.key,
    };
    expect(both, contains('der Fremde'));
    expect(both, isNot(contains('der Beamte')));
    final asked = {
      for (final e in VocabularyExercises.allVariants(lesson, l10n))
        if (e is MultipleChoiceExercise && e.answer == 'der') e.topic,
    };
    expect(asked, contains('der Beamte'));
    expect(asked.intersection(both), isEmpty);

    // `der/die Bekannte` في A1 كيف كيف.
    final a1 = Course.levels[1].lessons.firstWhere(
      (l) => l.words.any((w) => w.key == 'der Bekannte'),
    );
    final a1Asked = {
      for (final e in VocabularyExercises.allVariants(a1, l10n))
        if (e is MultipleChoiceExercise && e.answer == 'der') e.topic,
    };
    expect(a1Asked, isNotEmpty);
    expect(a1Asked, isNot(contains('der Bekannte')));
  });
}

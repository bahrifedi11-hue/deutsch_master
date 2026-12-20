// برنامج B2 (docs/b2_syllabus.md) مسوّدة يراجعها الشريك: التست يتثبّت اللي
// القوائم تقعد صالحة بعد كل تبديل (55 درس، 15 كلمة، ما فماش كلمة متعاودة
// ولا كلمة من A0–B1).
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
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
  final lines = File('docs/b2_syllabus.md').readAsLinesSync();
  final lessons = <int, List<String>>{};
  final ids = <String>[];
  var lesson = 0;
  for (final line in lines) {
    final heading = RegExp(r'^### (\d+)\.').firstMatch(line);
    if (heading != null) lesson = int.parse(heading.group(1)!);
    final id = RegExp(r'^`(b2-\d\d-[a-z-]+)`$').firstMatch(line.trim());
    if (id != null) ids.add(id.group(1)!);
    if (line.startsWith('**الكلمات')) {
      lessons[lesson] = [
        for (final m in RegExp(r'`([^`]+)`').allMatches(line)) m.group(1)!,
      ];
    }
  }

  test('55 درساً بمعرّفات مرتّبة و15 كلمة في كل درس', () {
    expect(lessons.keys, List.generate(55, (i) => i + 1));
    expect(ids, hasLength(55));
    for (var i = 0; i < ids.length; i++) {
      expect(ids[i], startsWith('b2-${'${i + 1}'.padLeft(2, '0')}-'));
    }
    for (final MapEntry(:key, :value) in lessons.entries) {
      expect(value, hasLength(15), reason: 'الدرس $key');
    }
  });

  test('لا كلمة تتكرّر، ولا كلمة من A0–B1', () {
    final known = {
      for (final level in Course.levels.take(4)) // A0–B1
        for (final l in level.lessons)
          for (final w in l.words) _base(w.german),
    };
    expect(known.length, greaterThan(2600));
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
    final written = Course.levels[4].lessons;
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
}

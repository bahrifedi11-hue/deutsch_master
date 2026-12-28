// محتوى قسم الاستماع: العدد، الطول، التكرار، والأسئلة.
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/listening.dart';
import 'package:flutter_test/flutter_test.dart';

/// تمرين لكل نهار في هدف المستوى.
const _count = {'A1': 56, 'A2': 70, 'B1': 84, 'B2': 98, 'C1': 112};

/// المدّة التقريبية بالثواني، قريبة من الصيغة الرسمية.
const _seconds = {
  'A1': (20, 45),
  'A2': (30, 90),
  'B1': (40, 150),
  'B2': (60, 150),
  'C1': (75, 210),
};

String _norm(String s) => s.toLowerCase().replaceAll(RegExp('[^a-zäöüß ]'), '');

void main() {
  Iterable<ListeningUnit> of(String level) =>
      ListeningCatalog.all.where((u) => u.levelCode == level);

  test('تمرين لكل نهار، والمعرّفات بالترتيب', () {
    expect(_count.keys, listeningLevels);
    for (final MapEntry(key: level, value: count) in _count.entries) {
      final target = Course.levels.firstWhere((l) => l.code == level);
      expect(count, target.targetWeeks * 7, reason: level);
      expect(
        [for (final u in of(level)) u.id],
        [
          for (var i = 1; i <= count; i++)
            'hoeren-${level.toLowerCase()}-${'$i'.padLeft(2, '0')}',
        ],
      );
    }
  });

  test('الطول مناسب للمستوى، وكل نوع موجود', () {
    for (final u in ListeningCatalog.all) {
      final (min, max) = _seconds[u.levelCode]!;
      expect(
        u.estimatedDuration.inSeconds,
        inInclusiveRange(min, max),
        reason: u.id,
      );
      // المتكلّمين زوز على الأكثر: صوت الهاتف ما يفرّقش أكثر.
      expect(
        {for (final l in u.lines) l.speaker}.length,
        lessThanOrEqualTo(2),
        reason: u.id,
      );
    }
    expect(
      {for (final u in of('A1')) u.kind},
      {
        ListeningKind.dialogue,
        ListeningKind.announcement,
        ListeningKind.message,
      },
    );
    expect(
      {for (final u in of('A2')) u.kind},
      {
        ListeningKind.radio,
        ListeningKind.message,
        ListeningKind.week,
        ListeningKind.dialogue,
        ListeningKind.interview,
      },
    );
    expect(
      {for (final u in of('B1')) u.kind},
      {
        ListeningKind.message,
        ListeningKind.announcement,
        ListeningKind.radio,
        ListeningKind.lecture,
        ListeningKind.dialogue,
        ListeningKind.discussion,
      },
    );
    expect(
      {for (final u in of('B2')) u.kind},
      {
        ListeningKind.dialogue,
        ListeningKind.message,
        ListeningKind.announcement,
        ListeningKind.radio,
        ListeningKind.interview,
        ListeningKind.discussion,
        ListeningKind.lecture,
      },
    );
    // البودكاست (Teil 1) نوعو radio.
    expect(
      {for (final u in of('C1')) u.kind},
      {
        ListeningKind.radio,
        ListeningKind.interview,
        ListeningKind.discussion,
        ListeningKind.lecture,
      },
    );
  });

  test('السماع كيف الصيغة الرسمية، والنقاش بين زوز معروفين', () {
    for (final u in [...of('B1'), ...of('B2'), ...of('C1')]) {
      // B1: Teil 2 و3 مرّة. B2 وC1: Teil 2 (مقابلة) و4 (محاضرة) مرّتين.
      final once = u.levelCode == 'B1'
          ? u.kind == ListeningKind.lecture || u.kind == ListeningKind.dialogue
          : u.kind != ListeningKind.lecture &&
                u.kind != ListeningKind.interview;
      expect(u.plays, once ? 1 : 2, reason: u.id);
      if (u.kind != ListeningKind.discussion) continue;
      final speakers = {for (final l in u.lines) l.speaker};
      expect(speakers, hasLength(2), reason: u.id);
      // في C1 (Teil 3) الأسئلة a/b/c على المضمون، موش «شكون قال هذا؟».
      for (final q in u.levelCode == 'C1' ? const [] : u.questions) {
        expect(q.options, [...speakers, 'Beide'], reason: u.id);
      }
      // الصوتين ينجمو يتشابهو: كل ضيف يقول اسمو في أوّل جملة ليه.
      for (final s in speakers) {
        final first = u.lines.firstWhere((l) => l.speaker == s).german;
        expect(first, contains(s.split(' ').last), reason: '${u.id}: $s');
      }
    }
  });

  test('الأسئلة: العدد، الخيارات مختلفة، والتفسير بالعربية', () {
    final arabic = RegExp('[\u0600-\u06FF]');
    for (final u in ListeningCatalog.all) {
      expect(
        u.questions.length,
        u.levelCode == 'A1' ? 3 : inInclusiveRange(4, 5),
        reason: u.id,
      );
      for (final q in u.questions) {
        expect(q.options.toSet(), hasLength(q.isTrueFalse ? 2 : 3));
        expect(q.answer, inInclusiveRange(0, q.options.length - 1));
        expect(q.explanation, matches(arabic), reason: u.id);
      }
    }
  });

  test('الجواب الصحيح موش ديما في نفس البلاصة', () {
    for (final level in listeningLevels) {
      final questions = [for (final u in of(level)) ...u.questions];
      for (final trueFalse in [true, false]) {
        final group = questions
            .where((q) => q.isTrueFalse == trueFalse)
            .toList();
        // C1 بلا richtig/falsch: المقابلة بثلاثة خيارات.
        if (trueFalse && level == 'C1') {
          expect(group, isEmpty);
          continue;
        }
        for (var o = 0; o < (trueFalse ? 2 : 3); o++) {
          final share = group.where((q) => q.answer == o).length / group.length;
          expect(
            share,
            inInclusiveRange(trueFalse ? .4 : .25, trueFalse ? .6 : .42),
            reason: '$level، الخيار $o',
          );
        }
      }
    }
  });

  test('ما فماش جملة ولا عنوان يتعاود، ولا جملة من الامتحانات', () {
    final seen = <String, String>{};
    final titles = <String>{};
    final exams = {
      for (final level in Course.levels)
        for (final e in level.levelExams)
          for (final s in e.sections)
            if (s is ListeningSection)
              for (final p in s.parts)
                for (final i in p.items)
                  for (final l in i.lines) _norm(l.text),
    };
    for (final u in ListeningCatalog.all) {
      expect(titles.add(u.titleGerman), isTrue, reason: u.titleGerman);
      for (final l in u.lines) {
        final text = _norm(l.german);
        if (text.split(' ').length < 6) continue;
        expect(seen[text], isNull, reason: '${u.id}: ${l.german}');
        seen[text] = u.id;
        expect(exams, isNot(contains(text)), reason: '${u.id}: ${l.german}');
      }
    }
  });

  test('كل تمرين مترجم للفرنسية والإنجليزية', () {
    for (final lang in ['fr', 'en']) {
      for (final level in listeningLevels) {
        final file = File(
          'assets/content/$lang/listening_${level.toLowerCase()}.json',
        ).readAsStringSync();
        for (final u in of(level)) {
          expect(file, contains('"${u.id}/title"'), reason: lang);
          expect(
            file,
            contains('"${u.id}/lines/${u.lines.length - 1}/translation"'),
            reason: lang,
          );
        }
      }
    }
  });
}

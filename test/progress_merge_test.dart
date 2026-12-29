// دمج تقدّم الهاتف والحساب (lib/models/progress_merge.dart): ما يخسر شي،
// وما يضاعف شي، وما يرجّع شي تنحّى.
import 'dart:convert';
import 'dart:math';

import 'package:deutsch_master/models/progress_merge.dart';
import 'package:flutter_test/flutter_test.dart';

Json core(Json local, Json remote, [Json? base]) =>
    mergeProgress(SyncPart.core, base: base, local: local, remote: remote);

Json track({
  bool passed = false,
  int attempts = 0,
  int? best,
  bool studied = true,
  int failures = 0,
}) => {
  'studied': studied,
  'passed': passed,
  'failures': failures,
  'supportPending': false,
  'weakTopics': <Object?>[],
  'attempts': attempts,
  'bestPercent': best,
};

Json exam(int score, String at, {int max = 100}) => {
  'scores': [
    {'kind': 'grammar', 'score': score, 'max': max},
  ],
  'finishedAt': at,
  'minTotalPercent': 70,
  'minSectionPercent': 60,
};

Json motivation({
  List<String> keys = const [],
  Json xp = const {},
  Json tallies = const {},
  Json badges = const {},
  List<String> active = const [],
}) => {
  'motivation': {
    'keys': keys,
    'xp': xp,
    'active': active,
    'badges': badges,
    'tallies': tallies,
  },
};

Json xpOf(Json merged) =>
    ((merged['motivation'] as Map?)?['xp'] as Map? ?? {}).cast();

void main() {
  group('الدروس والامتحانات', () {
    test('المكتمل اتحاد، والتواريخ الأقدم', () {
      final m = core(
        {
          'completed': ['a', 'b'],
          'completedOn': {'a': '2026-12-03', 'b': '2026-12-05'},
          'passedLevels': ['A0'],
          'levelStarts': {'A0': '2026-12-24'},
        },
        {
          'completed': ['b', 'c'],
          'completedOn': {'b': '2026-12-01', 'c': '2026-12-02'},
          'levelStarts': {'A0': '2026-11-01', 'A1': '2026-12-20'},
        },
      );
      expect(m['completed'], ['a', 'b', 'c']);
      expect(m['completedOn'], {
        'a': '2026-12-03',
        'b': '2026-12-01',
        'c': '2026-12-02',
      });
      expect(m['passedLevels'], ['A0']);
      expect(m['levelStarts'], {'A0': '2026-11-01', 'A1': '2026-12-20'});
    });

    test('الاختبار: الناجح يربح، وأحسن نسبة ما تهبطش', () {
      final m = core(
        {
          'tracks': {'x': track(attempts: 5, best: 95)},
        },
        {
          'tracks': {'x': track(passed: true, attempts: 1, best: 80)},
        },
      );
      final t = (m['tracks']! as Map)['x'] as Map;
      expect(t['passed'], isTrue);
      expect(t['bestPercent'], 95);
    });

    test('الاختبار: اللي تبدّل برك يربح، حتى كي رجع من الأول', () {
      final old = {
        'tracks': {'x': track(passed: true, attempts: 2, best: 90)},
      };
      // 3 رسوبات في الامتحان الشامل: الدرس يتعاود من الأول.
      final reset = {
        'tracks': {'x': track(studied: false, best: 90)},
      };
      expect(core(reset, old, old), reset);
      expect(core(old, reset, old), reset);
    });

    test('أحسن نتيجة وآخر نتيجة في الامتحان', () {
      final good = exam(90, '2026-12-01T10:00:00.000');
      final bad = exam(40, '2026-12-09T10:00:00.000');
      final m = core(
        {
          'examLast': {'e': bad},
          'examBest': {'e': bad},
        },
        // نسخة قديمة: آخر نتيجة برك.
        {
          'examLast': {'e': good},
        },
      );
      expect((m['examLast']! as Map)['e'], bad);
      expect((m['examBest']! as Map)['e'], good);
    });

    test('المحاولات: الأكثر رسوباً في التعارض، والتجديد يتعدّى', () {
      Json a(int f) => {
        'attempts': {
          'e': {'failures': f, 'failedScores': {}, 'reviewLessonIds': []},
        },
      };
      expect(core(a(1), a(2)), a(2));
      expect(core(a(0), a(3), a(3)), a(0));
    });

    test('القراءة وتحديد المستوى', () {
      final m = core(
        {
          'readings': {
            'r': {'quiz': 90, 'readAloud': 95},
          },
          'placement': {'level': 'A1', 'on': '2026-12-20'},
          'placementLevel': 'A1',
          'placementSkipped': true,
        },
        {
          'readings': {
            'r': {'quiz': 100},
          },
          'placement': {'level': 'B1', 'on': '2026-11-01'},
          'placementLevel': 'B1',
        },
      );
      expect((m['readings']! as Map)['r'], {'quiz': 90, 'readAloud': 95});
      expect((m['placement']! as Map)['level'], 'A1');
      expect(m['placementLevel'], 'B1');
      expect(m['placementSkipped'], isTrue);
    });

    test('الرجوع مستوى لتحت: المزامنة ما ترجّعوش لفوق', () {
      final base = {'placementLevel': 'B1'};
      final lowered = {
        'placementLevel': 'A2',
        'comeback': {
          'on': '2026-12-20',
          'review': ['a2-01'],
          'cap': 'A2',
        },
      };
      expect(core(lowered, base, base), lowered);
      expect(core(base, lowered, base), lowered);

      // كمّل المراجعة على هاتف: تتنحّى من الزوز.
      final done = {
        'comeback': {'on': '2026-12-20', 'review': <String>[]},
      };
      final open = {'comeback': lowered['comeback']};
      expect(core(open, done, open), done);
      expect(core(done, open), done);
    });

    test('الخطة واللغة: اللي تبدّل من آخر مزامنة', () {
      expect(core({'language': 'fr'}, {'language': 'ar'}, {'language': 'ar'}), {
        'language': 'fr',
      });
      expect(core({'language': 'ar'}, {'language': 'fr'}, {'language': 'ar'}), {
        'language': 'fr',
      });
      // هاتف جديد: اختار توّا في البداية.
      expect(core({'language': 'ar'}, {'language': 'fr'}), {'language': 'ar'});
      expect(core({}, {'language': 'fr'}), {'language': 'fr'});
    });
  });

  group('XP', () {
    test('عناصر مختلفة في نفس اليوم تتجمع، بالحدّ اليومي', () {
      final m = core(
        motivation(keys: ['quiz:a'], xp: {'2026-12-03': 30}),
        motivation(keys: ['lesson:b'], xp: {'2026-12-03': 20}),
      );
      expect(xpOf(m), {'2026-12-03': 50});
      final full = core(
        motivation(keys: ['exam:a'], xp: {'2026-12-03': 250}),
        motivation(keys: ['exam:b'], xp: {'2026-12-03': 250}),
      );
      expect(xpOf(full), {'2026-12-03': 300});
    });

    test('نفس الدرس على هاتفين في يومين: مرّة وحدة', () {
      final m = core(
        motivation(keys: ['lesson:a'], xp: {'2026-12-04': 20}),
        motivation(keys: ['lesson:a'], xp: {'2026-12-03': 20}),
      );
      expect(xpOf(m), {'2026-12-03': 20});
    });

    test('مزامنة تعاودت (الجواب ما وصلش): ما تضاعفش', () {
      final base = motivation(keys: ['quiz:a'], xp: {'2026-12-03': 30});
      final local = motivation(
        keys: ['lesson:b', 'quiz:a'],
        xp: {'2026-12-03': 50},
        tallies: {
          '2026-12-03': {
            'grammar': [3, 5],
          },
        },
      );
      final sent = core(local, base, base);
      expect(xpOf(sent), {'2026-12-03': 50});
      expect(core(local, sent, base), sent);
      expect(core(local, sent), sent);
    });

    test('الشارات بأقدم يوم، والأيام اتحاد، والإجابات الأكثر', () {
      final m =
          core(
                motivation(
                  badges: {'first-lesson': '2026-12-05'},
                  active: ['2026-12-05'],
                  tallies: {
                    '2026-12-05': {
                      'grammar': [3, 5],
                    },
                  },
                ),
                motivation(
                  badges: {
                    'first-lesson': '2026-12-01',
                    'streak-7': '2026-12-02',
                  },
                  active: ['2026-12-01'],
                  tallies: {
                    '2026-12-05': {
                      'grammar': [4, 9],
                      'reading': [1, 1],
                    },
                  },
                ),
              )['motivation']!
              as Map;
      expect(m['badges'], {
        'first-lesson': '2026-12-01',
        'streak-7': '2026-12-02',
      });
      expect(m['active'], ['2026-12-01', '2026-12-05']);
      expect(m['tallies'], {
        '2026-12-05': {
          'grammar': [4, 9],
          'reading': [1, 1],
        },
      });
    });
  });

  group('المفردات والكتابة', () {
    Json w(int box, String due) => {
      'das Haus': {'box': box, 'due': due},
    };

    test('آخر مراجعة تربح، حتى كي نسى الكلمة', () {
      // الصندوق 3 (4 أيام) تراجع نهار 1؛ والنسيان نهار 4.
      final strong = w(3, '2026-12-05');
      final forgot = w(0, '2026-12-05');
      for (final (l, r) in [(strong, forgot), (forgot, strong)]) {
        expect(
          mergeProgress(SyncPart.vocab, base: null, local: l, remote: r),
          forgot,
        );
      }
    });

    test('نصّين مختلفين: الأطول، إلا كي واحد برك تبدّل', () {
      Json m(String l, String r, [String? b]) => mergeProgress(
        SyncPart.writing,
        base: b == null ? null : {'e.t': b},
        local: {'e.t': l},
        remote: {'e.t': r},
      );
      expect(m('Hallo', 'Hallo Anna'), {'e.t': 'Hallo Anna'});
      expect(m('Kurz', 'Hallo Anna', 'Hallo Anna'), {'e.t': 'Kurz'});
    });
  });

  group('دفتر الأخطاء', () {
    Json m(String added, [List<String> correct = const []]) => {
      'key': 'k',
      'exercise': {'type': 'type'},
      'added': added,
      'correct': correct,
    };
    Json merge(Json l, Json r, [Json? full]) => mergeProgress(
      SyncPart.mistakes,
      base: full == null ? null : compactBase(SyncPart.mistakes, full),
      local: l,
      remote: r,
    );

    test('أوّل مرّة: اتحاد', () {
      final (a, b) = (m('2026-12-01'), m('2026-12-02'));
      expect(merge({'a': a}, {'b': b}), {'a': a, 'b': b});
    });

    test('اللي خرج من الدفتر ما يرجعش، من الجهتين', () {
      final a = m('2026-12-01', ['2026-12-02']);
      expect(merge({}, {'a': a}, {'a': a}), isEmpty);
      expect(merge({'a': a}, {}, {'a': a}), isEmpty);
    });

    test('خرج في جهة وغلط فيه من جديد في الأخرى: يقعد', () {
      final old = m('2026-12-01', ['2026-12-02']);
      final again = m('2026-12-01');
      expect(merge({}, {'a': again}, {'a': old}), {'a': again});
      expect(merge({'a': again}, {}, {'a': old}), {'a': again});
    });

    test('الـ base بلا نص التمرين', () {
      expect(compactBase(SyncPart.mistakes, {'a': m('2026-12-01')}), {
        'a': {'added': '2026-12-01', 'correct': <Object?>[]},
      });
    });
  });

  test('عشوائي: الدمج ثابت، متّفق في الهاتفين، وما يخسر شي', () {
    final random = Random(7);
    Json some() {
      final ids = [
        for (var i = 0; i < 6; i++)
          if (random.nextBool()) 'l$i',
      ];
      final day = '2026-12-0${1 + random.nextInt(5)}';
      return jsonDecode(
        jsonEncode(
          withoutEmpty({
            'completed': ids,
            'completedOn': {for (final i in ids) i: day},
            'tracks': {
              for (final i in ids)
                i: track(
                  passed: random.nextBool(),
                  attempts: random.nextInt(4),
                  best: random.nextInt(101),
                ),
            },
            ...motivation(
              keys: [for (final i in ids) 'lesson:$i'],
              xp: {if (ids.isNotEmpty) day: ids.length * 20},
            ),
          }),
        ),
      ) as Json;
    }

    for (var n = 0; n < 300; n++) {
      final (a, b) = (some(), some());
      // الهاتف A يرفع، ومن بعد B يدمج ويرفع، ومن بعد A يقرا.
      final first = core(a, {});
      final server = core(b, first);
      final back = core(first, server, first);
      expect(sameJson(back, server), isTrue, reason: '$n');
      expect(sameJson(core(server, server, server), server), isTrue);
      for (final side in [a, b]) {
        expect(
          server['completed'] ?? const <Object?>[],
          containsAll(side['completed'] as List? ?? const []),
        );
        int xp(Json j) =>
            xpOf(j).values.fold(0, (s, v) => s + (v! as num).toInt());
        expect(xp(server), greaterThanOrEqualTo(xp(side)));
      }
      final all = {
        ...?(a['completed'] as List?),
        ...?(b['completed'] as List?),
      };
      expect(
        xpOf(server).values.fold<num>(0, (s, v) => s + (v! as num)),
        all.length * 20,
      );
    }
  });
}

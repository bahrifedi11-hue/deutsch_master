import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:flutter_test/flutter_test.dart';

/// عدد الأسئلة في كل جزء، والأقسام بترتيبها (`docs/exam_formats.md`).
/// H/L/G: الأسئلة، W/S: عدد المهامّ (الاستمارة وحدة منهم).
const _shape = {
  'goethe-A1': 'H 6 4 5 | L 5 5 5 | W 2 | S 3',
  'telc-A1': 'H 6 4 5 | L 5 5 5 | W 2 | S 3',
  'osd-A1': 'L 5 6 5 | H 5 5 5 | W 2 | S 3',
  'goethe-A2': 'L 5 5 5 5 | H 5 5 5 5 | W 2 | S 3',
  'telc-A2': 'H 5 5 5 | L 5 5 5 | W 2 | S 3',
  'osd-A2': 'L 5 5 | H 6 5 5 | W 1 | S 2',
  'goethe-B1': 'L 6 6 7 7 4 | H 10 5 7 8 | W 3 | S 3',
  'osd-B1': 'L 6 6 7 7 4 | H 10 5 7 8 | W 3 | S 3',
  'telc-B1': 'L 5 5 10 | G 10 10 | H 5 10 5 | W 1 | S 3',
  'goethe-B2': 'L 9 6 6 6 3 | H 10 6 6 8 | W 2 | S 2',
  'telc-B2': 'L 5 5 10 | G 10 10 | H 5 10 5 | W 1 | S 3',
  'osd-B2': 'L 5 5 20 10 | H 10 10 | W 2 | S 3',
  'goethe-C1': 'L 8 7 8 7 | H 6 9 8 7 | W 2 | S 2',
  'telc-C1': 'L 6 6 12 | G 22 | H 8 10 10 | W 1 | S 3',
  'osd-C1': 'L 5 5 5 15 | H 10 10 | W 2 | S 3',
};

String _shapeOf(PracticeExam exam) => [
  for (final s in exam.sections)
    switch (s) {
      ListeningSection(:final parts) =>
        'H ${[for (final p in parts) p.items.expand((i) => i.questions).length].join(' ')}',
      ReadingSection(:final parts) =>
        'L ${[for (final p in parts) p.questions.length].join(' ')}',
      GrammarSection(:final parts) =>
        'G ${[for (final p in parts) p.questions.length].join(' ')}',
      WritingSection(:final tasks) => 'W ${tasks.length}',
      SpeakingSection(:final tasks) => 'S ${tasks.length}',
    },
].join(' | ');

int _words(String text) => RegExp(r'[\wÄÖÜäöüß]+').allMatches(text).length;

void main() {
  test('معرّفات فريدة، وترقيم متتابع في كل صيغة ومستوى', () {
    expect({
      for (final e in ExamCatalog.all) e.id,
    }, hasLength(ExamCatalog.all.length));
    for (final f in ExamFormat.values) {
      for (final level in examLevelCodes) {
        final exams = ExamCatalog.of(f, level);
        expect(
          [for (final e in exams) e.number],
          [for (var i = 1; i <= exams.length; i++) i],
        );
        for (final e in exams) {
          expect(
            e.id,
            '${f.name}-${level.toLowerCase()}-${'${e.number}'.padLeft(2, '0')}',
          );
        }
      }
    }
  });

  test('ما فماش نص ولا تسجيل يتعاود بين الامتحانات', () {
    final seen = <String, String>{};
    for (final e in ExamCatalog.all) {
      final texts = <String>[
        for (final s in e.sections)
          ...switch (s) {
            ListeningSection(:final parts) => [
              for (final p in parts)
                for (final i in p.items) i.lines.map((l) => l.text).join(' '),
            ],
            ReadingSection(:final parts) => [
              for (final p in parts)
                for (final t in p.texts)
                  if (_words(t.body) > 6) t.body,
            ],
            GrammarSection(:final parts) => [
              for (final p in parts)
                for (final t in p.texts)
                  if (_words(t.body) > 6) t.body,
            ],
            WritingSection(:final tasks) => [
              for (final t in tasks) t.prompt,
              for (final t in tasks) ?t.model,
            ],
            SpeakingSection(:final tasks) => [
              for (final t in tasks) t.model.map((l) => l.text).join(' '),
            ],
          },
      ];
      for (final t in texts) {
        expect(seen[t], isNull, reason: '«$t» في ${seen[t]} و${e.id}');
        seen[t] = e.id;
      }
    }
  });

  for (final exam in ExamCatalog.all) {
    group(exam.id, () {
      final questions = [for (final s in exam.sections) ...s.questions];

      test('الأقسام وعدد الأسئلة كيف الصيغة', () {
        expect(_shapeOf(exam), _shape['${exam.format.name}-${exam.levelCode}']);
        final forms = [
          for (final s in exam.sections.whereType<WritingSection>())
            for (final t in s.tasks) ...t.fields,
        ];
        final ids = [...questions, ...forms].map((q) => q.id).toList();
        expect(ids.toSet(), hasLength(ids.length));
      });

      test('كل سؤال عندو جواب، والصحيح موش ديما في نفس البلاصة', () {
        final spread = <int, Map<int, int>>{};
        for (final q in questions) {
          switch (q) {
            case ChoiceQuestion(:final options, :final answer):
              expect(options.toSet(), hasLength(options.length), reason: q.id);
              expect(answer, inInclusiveRange(0, options.length - 1));
              if (!q.fixedOrder) {
                final counts = spread[options.length] ??= {};
                counts[answer] = (counts[answer] ?? 0) + 1;
              }
            case LetterQuestion(:final letters, :final answer):
              expect(letters, contains(answer), reason: q.id);
            case TextQuestion(:final accepted):
              expect(accepted, isNotEmpty, reason: q.id);
              expect(q.isCorrect(accepted.first), isTrue, reason: q.id);
              expect(q.isCorrect('falsch?'), isFalse, reason: q.id);
            case TrueFalseQuestion():
          }
        }
        for (final MapEntry(key: n, value: counts) in spread.entries) {
          final total = counts.values.fold(0, (a, b) => a + b);
          if (total < 2 * n) continue;
          expect(counts, hasLength(n), reason: '$n خيارات: $counts');
          for (final c in counts.values) {
            expect(c, lessThanOrEqualTo(total * 0.6), reason: '$counts');
          }
        }
      });

      test('صحيح/غالط: الزوز موجودين في كل قسم', () {
        for (final s in exam.sections) {
          final answers = [
            for (final q in s.questions)
              if (q is TrueFalseQuestion) q.answer,
          ];
          if (answers.length > 3) expect(answers.toSet(), hasLength(2));
        }
      });

      test('الحروف: مشروحة في الجزء، والفراغات المرقّمة عندها أسئلتها', () {
        void check(
          String title,
          List<ReadingText> texts,
          List<ExamQuestion> qs,
        ) {
          final body = texts
              .map((t) => '${t.heading ?? ''}\n${t.body}')
              .join('\n');
          for (final q in qs.whereType<LetterQuestion>()) {
            for (final l in q.letters.split('')) {
              if (l == 'x' || l == '0') continue;
              expect(
                RegExp('(^|\\s)$l(\\s|\$|\\))', multiLine: true).hasMatch(body),
                isTrue,
                reason: '$title: الحرف $l',
              );
            }
          }
          final gaps = [
            for (final m in RegExp(r'\[(\d+)\]').allMatches(body))
              int.parse(m[1]!),
          ];
          if (gaps.isEmpty) return;
          expect(gaps, [for (var i = 1; i <= qs.length; i++) i], reason: title);
        }

        for (final s in exam.sections) {
          switch (s) {
            case ListeningSection(:final parts):
              for (final p in parts) {
                check(p.title, p.texts, [
                  for (final i in p.items) ...i.questions,
                ]);
              }
            case ReadingSection(:final parts):
              for (final p in parts) {
                check(p.title, p.texts, p.questions);
                if (p.texts.any((t) => t.body.contains('[1]'))) {
                  expect(p.keepOrder, isTrue, reason: p.title);
                }
              }
            case GrammarSection(:final parts):
              for (final p in parts) {
                check(p.title, p.texts, p.questions);
                expect(p.keepOrder, isTrue, reason: p.title);
              }
            case WritingSection() || SpeakingSection():
          }
        }
      });

      test('وقت الاستماع يكفي التسجيلات بعدد مرّاتها', () {
        for (final s in exam.sections.whereType<ListeningSection>()) {
          var ms = 0;
          for (final p in s.parts) {
            for (final i in p.items) {
              final once = [for (final l in i.lines) _words(l.text) * 430 + 500]
                  .fold(0, (a, b) => a + b);
              ms += once * (p.maxPlays ?? s.maxPlays);
            }
          }
          expect(ms / 60000, lessThan(s.timeLimit.inMinutes));
        }
      });

      test('الكتابة والمحادثة: نموذج كامل، وقائمة تثبّت', () {
        for (final s in exam.sections.whereType<WritingSection>()) {
          for (final t in s.tasks) {
            if (t.fields.isNotEmpty) {
              expect(t.fields, hasLength(5));
              for (final f in t.fields) {
                expect(f.question, isNotEmpty);
              }
              continue;
            }
            expect(t.points, isNotEmpty);
            final words = _words(t.model ?? '');
            expect(
              words,
              inInclusiveRange(t.targetWords * 0.85, t.targetWords * 1.75),
              reason: '${t.id}: $words / ${t.targetWords}',
            );
          }
        }
        for (final s in exam.sections.whereType<SpeakingSection>()) {
          for (final t in s.tasks) {
            expect(t.points, isNotEmpty, reason: t.id);
            expect(t.phrases, isNotEmpty, reason: t.id);
            expect(t.checklist.length, greaterThanOrEqualTo(3), reason: t.id);
            final words = _words(t.model.map((l) => l.text).join(' '));
            expect(words, greaterThan(30), reason: t.id);
            // النموذج يتقال في الوقت المسموح (150 كلمة في الدقيقة).
            expect(words / 150 * 60, lessThan(t.answerTime.inSeconds));
          }
        }
      });

      test('ما فماش اسم امتحان رسمي في النص', () {
        final all = [
          for (final s in exam.sections)
            ...switch (s) {
              ReadingSection(:final parts) => [
                for (final p in parts)
                  for (final t in p.texts) '${t.heading} ${t.body}',
              ],
              WritingSection(:final tasks) => [for (final t in tasks) t.prompt],
              _ => const <String>[],
            },
        ].join(' ');
        expect(all, isNot(matches(RegExp('Goethe-|telc|ÖSD|offiziell'))));
      });
    });
  }
}

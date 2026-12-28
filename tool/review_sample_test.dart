// عيّنة من مواضيع A1 الجديدة لمراجعة الشريك: docs/review_sample_a1.md.
//
//   flutter test tool/review_sample_test.dart
//
// التصحيح في `lib/data/` و`assets/content/`، ومن بعد يتعاود توليد الملف.
import 'dart:io';

import 'package:deutsch_master/content/content_localizer.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:flutter_test/flutter_test.dart';

const _conversations = ['conv-a1-bakery', 'conv-a1-late'];
const _readings = ['a1-reading-22', 'a1-reading-53'];
const _forms = ['schreiben-a1-1-04', 'schreiben-a1-1-31'];
const _messages = ['schreiben-a1-2-13', 'schreiben-a1-2-40'];
const _listening = ['hoeren-a1-02', 'hoeren-a1-34'];

LocalizedContent _load(String? lang) {
  final levels = [
    for (final l in Course.levels)
      if (l.code == 'A1') l,
  ];
  if (lang == null) {
    return LocalizedContent.source(
      levels,
      const {},
      ConversationCatalog.all,
      WritingCatalog.all,
      ListeningCatalog.all,
    );
  }
  final files = Directory(ContentTranslations.folder(lang))
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'));
  return ContentLocalizer(
    ContentTranslations.parse([for (final f in files) f.readAsStringSync()]),
  ).localize(
    levels,
    conversations: ConversationCatalog.all,
    writing: WritingCatalog.all,
    listening: ListeningCatalog.all,
  );
}

/// خليّة جدول: بلا أسطر، والعلامات اللي تكسّر الجدول محميّة.
String _cell(String text) => text
    .replaceAll('[[', '')
    .replaceAll(']]', '')
    .replaceAll('|', r'\|')
    .replaceAll('___', r'\_\_\_')
    .replaceAll('\n', '<br>');

void main() {
  test('يكتب docs/review_sample_a1.md', () {
    final contents = [_load(null), _load('fr'), _load('en')];
    final out = StringBuffer();
    var number = 0;

    void topic(String id, String german, List<String> titles) {
      number++;
      out
        ..writeln('## $number. $german')
        ..writeln()
        ..writeln('`$id` · ${titles.map(_cell).join(' · ')}')
        ..writeln();
    }

    void verdict() => out
      ..writeln('- [ ] صحيح كما هو')
      ..writeln('- [ ] يحتاج تصحيحاً: ')
      ..writeln();

    void header(String first) => out
      ..writeln('| | $first | العربية | الفرنسية | الإنجليزية |')
      ..writeln('| --- | --- | --- | --- | --- |');

    void row(String label, String german, List<String?> translations) =>
        out.writeln(
          '| $label | ${_cell(german)} | '
          '${translations.map((t) => _cell(t ?? '—')).join(' | ')} |',
        );

    out
      ..writeln('# عيّنة للمراجعة: مواضيع A1 الجديدة')
      ..writeln()
      ..writeln(
        'عشرة مواضيع من المحتوى اليومي الجديد في A1، من كل مهارة. هي عيّنة: '
        'ملاحظاتك عليها تُطبَّق على بقية المواضيع أيضاً.',
      )
      ..writeln()
      ..writeln('**المطلوب في كل موضوع:**')
      ..writeln()
      ..writeln('1. هل الألمانية صحيحة وطبيعية؟ هل يتكلّم الناس هكذا؟')
      ..writeln('2. هل المستوى A1 مناسب، أم أصعب أو أسهل من اللازم؟')
      ..writeln('3. هل الترجمات الثلاث صحيحة وواضحة؟')
      ..writeln('4. هل الجواب ✓ هو الوحيد الصحيح، والتفسير صحيح؟')
      ..writeln()
      ..writeln(
        'ضع علامة في آخر كل موضوع، واكتب رقم الموضوع ورقم الجملة، مثلاً: '
        '«الموضوع 2، الجملة 5: …».',
      )
      ..writeln()
      ..writeln(
        '> هذا الملفّ يكتبه `tool/review_sample_test.dart` من المحتوى نفسه.',
      )
      ..writeln()
      ..writeln('# المحادثة')
      ..writeln();

    for (final id in _conversations) {
      final all = [
        for (final c in contents) c.conversations.firstWhere((t) => t.id == id),
      ];
      topic(id, all.first.titleGerman, [for (final t in all) t.title]);
      final units = [for (final t in all) t.unit('A1')];
      header('الألمانية');
      final first = units.first;
      for (final (i, line) in first.dialogue.indexed) {
        row('حوار ${i + 1}', '**${line.speaker}:** ${line.german}', [
          for (final u in units) u.dialogue[i].translation,
        ]);
      }
      for (final (i, p) in first.phrases.indexed) {
        row('جملة ${i + 1}', p.german, [
          for (final u in units) u.phrases[i].translation,
        ]);
      }
      for (final (i, p) in first.questions.indexed) {
        row('سؤال ${i + 1}', p.german, [
          for (final u in units) u.questions[i].translation,
        ]);
      }
      out.writeln();
      verdict();
    }

    out
      ..writeln('# القراءة')
      ..writeln();
    for (final id in _readings) {
      final all = [
        for (final c in contents)
          c.levels.single.readings.firstWhere((r) => r.id == id),
      ];
      final r = all.first;
      topic(id, r.title, [for (final t in all) t.titleTranslation]);
      out
        ..writeln('> ${r.text.replaceAll('\n', '\n> ')}')
        ..writeln();
      for (final (i, q) in r.questions.indexed) {
        out.writeln(switch (q) {
          ReadingChoice(:final question, :final options, :final answer) =>
            '${i + 1}. $question<br>'
                '${[for (final (k, o) in options.indexed) k == answer ? '$o ✓' : o].join(' · ')}',
          ReadingTrueFalse(:final statement, :final answer) =>
            '${i + 1}. $statement — ${answer ? 'Richtig ✓' : 'Falsch ✓'}',
        });
      }
      out.writeln();
      verdict();
    }

    out
      ..writeln('# الاستماع')
      ..writeln();
    for (final id in _listening) {
      final all = [
        for (final c in contents) c.listening.firstWhere((u) => u.id == id),
      ];
      final u = all.first;
      topic(id, u.titleGerman, [for (final t in all) t.title]);
      header('الألمانية');
      for (final (i, line) in u.lines.indexed) {
        row('جملة ${i + 1}', '**${line.speaker}:** ${line.german}', [
          for (final t in all) t.lines[i].translation,
        ]);
      }
      for (final (i, q) in u.questions.indexed) {
        final options = [
          for (final (k, o) in q.options.indexed) k == q.answer ? '$o ✓' : o,
        ].join(' · ');
        row('سؤال ${i + 1}', '${q.text}\n$options', [
          for (final t in all) t.questions[i].explanation,
        ]);
      }
      out.writeln();
      verdict();
    }

    out
      ..writeln('# الكتابة')
      ..writeln();
    for (final id in [..._forms, ..._messages]) {
      final all = [
        for (final c in contents)
          c.writing.expand((p) => p.units).firstWhere((u) => u.id == id),
      ];
      final u = all.first;
      topic(id, u.titleGerman, [for (final t in all) t.title]);
      header('الألمانية');
      row('الموقف', u.situation.german, [
        for (final t in all) t.situation.translation,
      ]);
      for (final (i, p) in u.points.indexed) {
        row('نقطة ${i + 1}', p.german, [
          for (final t in all) t.points[i].translation,
        ]);
      }
      if (u.model.isNotEmpty) {
        row('النموذج', u.modelText, [for (final t in all) t.modelTranslation]);
      }
      for (final (i, f) in u.fields.indexed) {
        row(
          'خانة ${i + 1}',
          '${f.label}: **${f.given ?? f.answers.join(' / ')}**'
              '${f.isGiven ? '' : ' ✓'}',
          [for (final t in all) t.fields[i].translation],
        );
        if (f.explanation != null) {
          row('تفسير ${i + 1}', '', [
            for (final t in all) t.fields[i].explanation,
          ]);
        }
      }
      for (final (i, c) in u.choices.indexed) {
        row('اختيار', '${c.answer} ✓<br>${c.distractors.join('<br>')}', [
          for (final t in all)
            '${t.choices[i].prompt}<br>${t.choices[i].explanation}',
        ]);
      }
      if (u.message case final message?) {
        row('رسالة ناقصة', message, ['', '', '']);
        for (final (i, g) in u.gaps.indexed) {
          row('فراغ ${i + 1}', '${g.answer} ✓ · ${g.distractors.join(' · ')}', [
            for (final t in all) t.gaps[i].explanation,
          ]);
        }
      }
      out.writeln();
      verdict();
    }

    expect(number, 10);
    File('docs/review_sample_a1.md').writeAsStringSync('$out');
  });
}

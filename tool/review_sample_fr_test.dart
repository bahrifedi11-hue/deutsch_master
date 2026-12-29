// عيّنة من الترجمة الفرنسية للمراجعة: docs/review_sample_fr.md (30 نص، 5 من
// كل مستوى).
//
//   flutter test tool/review_sample_fr_test.dart
//
// النصوص مختارة بالصدفة (بذرة ثابتة [_seed])، موش منقّية: باش العيّنة تقول
// الحقيقة على الباقي. التصحيح في `assets/content/fr/`، ومن بعد يتعاود
// توليد الملف (نفس النصوص تقعد).
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:flutter_test/flutter_test.dart';

const _seed = 2026;

/// نص للمراجعة: [german] الألماني اللي يفهّم السياق (كان فما).
typedef _Item = ({
  String kind,
  String place,
  String key,
  String arabic,
  String? german,
});

String _plain(String text) =>
    text.replaceAll('[[', '**').replaceAll(']]', '**').replaceAll('___', '…');

String _quote(String text) =>
    _plain(text).split('\n').map((l) => '> $l').join('\n');

/// السؤال والجواب بالألماني، باش التفسير يتفهم.
String _question(Exercise e) => switch (e) {
  MultipleChoiceExercise() =>
    '${e.german ?? ''}${e.optionsAreGerman ? ' ✓ ${e.answer}' : ''}'.trim(),
  FillBlankExercise() => '${e.sentence} ✓ ${e.answer}',
  WordOrderExercise() => e.sentence,
  TypingExercise() => e.answer,
  ListeningExercise() => e.audio,
};

void main() {
  test('يكتب docs/review_sample_fr.md', () {
    final random = Random(_seed);
    T pick<T>(Iterable<T> from) {
      final list = from.toList();
      return list[random.nextInt(list.length)];
    }

    final french = ContentTranslations.parse([
      for (final f in Directory(
        ContentTranslations.folder('fr'),
      ).listSync().whereType<File>())
        if (f.path.endsWith('.json')) f.readAsStringSync(),
    ]);
    final items = <String, List<_Item>>{};
    for (final (n, level) in Course.levels.indexed) {
      final code = level.code;
      final list = items[code] = <_Item>[];

      // شرح قاعدة (موش جملة قصيرة).
      final (lesson, i, section) = pick([
        for (final l in level.lessons)
          for (final (i, s) in l.sections.indexed)
            if (isSourceText(s.body) && s.body.length > 80) (l, i, s),
      ]);
      list.add((
        kind: 'شرح قاعدة',
        place: lesson.titleGerman,
        key: '${lesson.id}/sections/$i/body',
        arabic: section.body,
        german: section.phrases.isEmpty ? null : section.phrases.first.german,
      ));

      // تفسير جواب.
      final (exLesson, j, exercise) = pick([
        for (final l in level.lessons)
          for (final (j, e) in l.exercises.indexed)
            if (isSourceText(e.explanation ?? '')) (l, j, e),
      ]);
      list.add((
        kind: 'تفسير جواب في تمرين',
        place: exLesson.titleGerman,
        key: '${exLesson.id}/exercises/$j/explanation',
        arabic: exercise.explanation!,
        german: _question(exercise),
      ));

      // مثال كلمة.
      final word = pick(level.words);
      list.add((
        kind: 'جملة مثال لكلمة «${word.display}»',
        place: 'المفردات',
        key: 'word/${word.key}/exampleTranslation',
        arabic: word.exampleTranslation,
        german: word.example,
      ));

      if (code == 'A0') {
        // ما فماش محادثة ولا كتابة ولا استماع في A0.
        for (var k = 0; k < 2; k++) {
          final (l, m, e) = pick([
            for (final l in level.lessons)
              for (final (m, e) in l.support.indexed)
                if (isSourceText(e.explanation ?? '')) (l, m, e),
          ]);
          list.add((
            kind: 'تفسير جواب في تمرين دعم',
            place: l.titleGerman,
            key: '${l.id}/support/$m/explanation',
            arabic: e.explanation!,
            german: _question(e),
          ));
        }
        continue;
      }

      // جملة من حوار.
      final (topic, unit) = pick([
        for (final t in ConversationCatalog.all)
          for (final u in t.units)
            if (u.levelCode == code) (t, u),
      ]);
      final line = random.nextInt(unit.dialogue.length);
      list.add((
        kind: 'جملة من حوار',
        place: topic.titleGerman,
        key: '${topic.id}/${code.toLowerCase()}/dialogue/$line/translation',
        arabic: unit.dialogue[line].translation,
        german: unit.dialogue[line].german,
      ));

      // الكتابة والاستماع بالتداول.
      if (n.isOdd) {
        final task = pick([
          for (final p in WritingCatalog.all)
            if (p.levelCode == code) ...p.units,
        ]);
        list.add((
          kind: 'المطلوب في مهمّة كتابة',
          place: task.titleGerman,
          key: '${task.id}/situation',
          arabic: task.situation.translation,
          german: task.situation.german,
        ));
      } else {
        final task = pick(
          ListeningCatalog.all.where((u) => u.levelCode == code),
        );
        final q = random.nextInt(task.questions.length);
        final question = task.questions[q];
        list.add((
          kind: 'تفسير جواب في الاستماع',
          place: task.titleGerman,
          key: '${task.id}/questions/$q/explanation',
          arabic: question.explanation,
          german: '${question.text} ✓ ${question.options[question.answer]}',
        ));
      }
    }

    final out = StringBuffer('''
# عيّنة للمراجعة: الترجمة الفرنسية

30 نصّاً، 5 من كل مستوى من A0 إلى C1: شرح القواعد، وتفسير الأجوبة، وأمثلة الكلمات، والحوارات، ومهامّ الكتابة، والاستماع. **اختارها البرنامج بالصدفة** ولم ينتقها أحد، فمستواها يعطي فكرة عن بقية الترجمة.

**المطلوب في كل نصّ:**

1. هل المعنى نفسه في العربية والألمانية؟
2. هل الفرنسية صحيحة وطبيعية، أم تبدو مترجمة؟
3. هل يفهم الطالب القاعدة من الفرنسية وحدها؟

الكلمات بالخطّ العريض ألمانية في التطبيق وتبقى كما هي. التطبيق يخاطب الطالب بـ «tu» في كل مكان. «vous» تبقى فقط للجمع، ولترجمة «Sie» في الحوارات والرسائل الرسمية.

اكتب الملاحظة تحت النصّ، أو أرسل رقمه فقط، مثلاً: «12: …». إذا تكرّر النوع نفسه من الخطأ، نبحث عنه في كل الترجمة لا في العيّنة فقط.

> هذا الملفّ يكتبه `tool/review_sample_fr_test.dart` من المحتوى نفسه. **إعادة توليده تمسح الملاحظات المكتوبة فيه.**
''');
    var number = 0;
    for (final MapEntry(key: code, value: list) in items.entries) {
      out.write('\n# $code\n');
      for (final item in list) {
        number++;
        final text = french.lookup(item.key, item.arabic);
        expect(text, isNotNull, reason: item.key);
        out.write('''

## $number. ${item.kind}

`${item.key}` · ${item.place}

${item.german == null || item.german!.isEmpty ? '' : '**الألمانية:** ${_plain(item.german!)}\n\n'}**العربية:**

${_quote(item.arabic)}

**الفرنسية:**

${_quote(text!)}

- [ ] صحيح — ملاحظة:
''');
      }
    }
    expect(number, 30);
    File('docs/review_sample_fr.md').writeAsStringSync('$out');
  });
}

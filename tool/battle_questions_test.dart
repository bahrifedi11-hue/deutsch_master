// يكتب أسئلة التحدّي الكل للمراجعة:
//
//   flutter test tool/battle_questions_test.dart  → docs/battle_questions.md
import 'dart:io';

import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/generated/app_localizations.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

String _md(String text) => text
    .replaceAllMapped(RegExp(r'\[\[(.+?)\]\]'), (m) => '**${m[1]}**')
    .replaceAll('___', r'\_\_\_')
    .replaceAll('\n', ' ');

void main() {
  test('battle questions', () {
    final l10n = lookupAppLocalizations(const Locale('ar'));
    final out = StringBuffer('''
# أسئلة التحدّي للمراجعة

1000 سؤال: 20 مجموعة لكل مستوى من A1 إلى C1، و5 مجموعات لكل ربع من دروس المستوى. الجواب الصحيح ✓، والخيار الذي كُتب للتحدّي (جديد): هو وحده لم يُراجَع من قبل. في أسئلة الكلمات اختيرت الخيارات الثلاثة الخاطئة من الدرس نفسه ومن النوع نفسه.

ترجمة جملة الفراغ لا تظهر للطالب وقت اللعب، بل في النتيجة مع كل سؤال خاطئ. لذلك يجب أن يكون الجواب ✓ وحده صحيحاً **من غير الترجمة** أيضاً. في 25 سؤالاً تغيّرت الخيارات الثلاثة كلّها لهذا السبب (كلّها «جديد»).

**المطلوب:** هل الجواب ✓ هو الوحيد الصحيح؟ وهل الخيار (جديد) خاطئ بلا شكّ؟ اكتب رقم المجموعة والسؤال، مثلاً: «a2-battle-04، السؤال 3: خياران صحيحان».

> هذا الملفّ يكتبه `tool/battle_questions_test.dart`. التصحيح في `lib/data/challenges/`، ثم يُعاد توليد الملفّ.
''');
    for (final code in challengeLevels) {
      out.writeln('\n## $code');
      for (final set in ChallengeCatalog.forLevel(code)) {
        out.writeln('\n### ${set.id} · الربع ${set.quarter}\n');
        final questions = ChallengeCatalog.questions(set, Course.levels, l10n);
        for (final (i, q) in questions.indexed) {
          final added = q.key.contains('/word/')
              ? const <String>[]
              : set.items[q.key]!;
          final (prompt, german) = switch (q.exercise) {
            MultipleChoiceExercise(:final prompt, :final german) => (
              prompt,
              german,
            ),
            FillBlankExercise(:final sentence, :final translation) => (
              translation,
              sentence,
            ),
            _ => throw StateError(q.key),
          };
          final options = [
            for (final o in q.options)
              '${_md(o)}${o == q.answer
                  ? ' ✓'
                  : added.contains(o)
                  ? ' (جديد)'
                  : ''}',
          ];
          out.writeln(
            '${i + 1}. ${_md(prompt)}${german == null ? '' : ' — **${_md(german)}**'}'
            '<br>${options.join(' · ')}<br>`${q.key}`',
          );
        }
      }
    }
    File('docs/battle_questions.md').writeAsStringSync('$out');
  });
}

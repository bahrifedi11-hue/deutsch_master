// يكتب تقرير مراجعة محتوى B1 وB2 وC1:
//
//   flutter test tool/content_audit_test.dart
//     → docs/content_audit.md (للشريك) وbuild/audit/raw.txt (كل النتائج)
import 'dart:io';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/content_audit.dart';

/// أسئلة يلزم إنسان يقرّر فيها (لقاهم الفحص ولا القراءة بالعين).
const _open = <String, List<String>>{
  'b2-53-formal-complaint-two': [
    'الدعم 13: `Können ___ mir das Geld zurückzahlen?` الجواب `Sie`، والخيار `sie` (هم) يعطي أيضاً جملة صحيحة نحوياً؛ الترجمة وحدها تستبعده. السؤال مقصود (الحرف الكبير)، فهل يبقى؟',
    'الدعم 14: `Ich möchte mit ___ Chef sprechen, Herr Kunz.` الجواب `Ihrem`، والخيار `ihrem` (مديرها) ممكن نظرياً.',
  ],
  'c1-26-word-order-emphasis': [
    'الاختبار 3: «لمن أعطى الكتاب؟» الجواب `Er hat das Buch der Lehrerin gegeben.` (الجديد في الآخر)، لكنّ `Er hat der Lehrerin das Buch gegeben.` جواب مقبول أيضاً في الكلام. اقتراح: «أيّ جملة تضع التركيز على الشخص؟»',
  ],
  'c1-27-ellipsis': [
    'الاختبار 2: `Die Brücke ist eingestürzt.` جملة كاملة وليست عنوان جريدة، لكنّ بعض الجرائد تكتب هكذا. هل يبقى خياراً خاطئاً؟',
  ],
};

void main() {
  test('content audit', () {
    final french = readTranslations(AppLanguage.french);
    final english = readTranslations(AppLanguage.english);
    final levels = [
      for (final l in Course.levels)
        if ({'B1', 'B2', 'C1'}.contains(l.code)) l,
    ];
    final nouns = NounTable(Course.levels);
    final known = knownSentences(Course.levels);
    final findings = {
      for (final l in levels)
        l.code: auditLevel(
          l,
          french: french,
          english: english,
          nouns: nouns,
          known: known,
        ),
    };
    final all = [
      for (final f in findings.values) ...f,
      ...auditDuplicates(levels),
    ];
    File('build/audit/raw.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(
        all
            .map(
              (f) =>
                  '${f.severity.name}\t${f.kind}\t${f.place}\t'
                  '${f.message.replaceAll('\n', ' ')}',
            )
            .join('\n'),
      );
    int count(bool Function(Finding f) test) => all.where(test).length;
    final errors = count((f) => f.severity == Severity.error);
    final ids = {
      for (final l in levels)
        for (final x in l.lessons) x.id,
    };
    for (final id in _open.keys) {
      expect(ids, contains(id), reason: 'درس ما عادش موجود في _open');
    }

    final out = StringBuffer('''
# مراجعة محتوى B1 وB2 وC1

> هذا الملفّ يكتبه `tool/content_audit_test.dart` (`flutter test tool/content_audit_test.dart`). لا تكتب فيه باليد: التصحيح في `lib/data/`، ثم يُعاد توليد الملفّ.

## ما فُحص

| المستوى | الدروس | الكلمات | الامتحانات الشاملة | النصوص | أخطاء مؤكّدة |
|---|---|---|---|---|---|
''');
    for (final l in levels) {
      final bad = findings[l.code]!
          .where((f) => f.severity == Severity.error)
          .length;
      out.writeln(
        '| ${l.code} | ${l.lessons.length} | ${l.words.length} | '
        '${l.levelExams.length} | ${l.readings.length} | $bad |',
      );
    }
    out.write('''

بالعربية والفرنسية والإنجليزية، في كل درس:

- **الهيكل**: الشرح، 3 أمثلة على الأقل، 5 تمارين و5 أسئلة اختبار و15 تمرين دعم، وتفسير لكل تمرين.
- **الترجمة**: لا نصّ ناقص ولا فارغ ولا «Traduction en cours»، ولا عربية باقية، والألمانية بين `[[ ]]` كما في الأصل.
- **الجواب**: موجود، ولا يتكرّر بين الخيارات، ولا يعطي خيار خاطئ جملة معروفة صحيحة (مع تمارين المفردات المولّدة وأسئلة الامتحانات الشاملة والنصوص).
- **التكرار**: لا تمرين ولا مثال يتكرّر.
- **الألمانية**: الحرف الكبير في الأسماء والجمع، والأداة حسب نهاية الاسم (`-ung`، `-heit`، `-chen`…)، والأداة أمام كل اسم معروف داخل الجمل.
- **الإملاء**: مرّ النصّ كلّه مرّة واحدة على قاموس Hunspell (ألماني وفرنسي وإنجليزي) في 27 ديسمبر 2026؛ الكلمات التي لا يعرفها القاموس راجعتُها واحدة واحدة، ولم يظهر خطأ إملائي حقيقي. هذه الخطوة ليست في الاختبارات.

## ما لا يضمنه الفحص الآلي

- لا يستطيع البرنامج أن يثبت أنّ الجواب **وحده** صحيح: يكشف المشبوه فقط. قُرئت بالعين أسئلة الاختيار والفراغ في اختبارات القواعد وجمل الترتيب الطويلة في الدروس الـ155. أمّا التمارين وتمارين الدعم وأسئلة الامتحانات الشاملة فمرّت على الفحص الآلي فقط.
- جودة الترجمة وطبيعيّة الجملة الألمانية تحتاج إلى قارئ.
- ${count((f) => f.severity == Severity.review)} ملاحظة آلية أخرى رُوجعت، وأغلبها مقصود (سؤال عن الحرف الكبير أو الفاصلة، `nous nous`…). القائمة الكاملة في `build/audit/raw.txt` بعد تشغيل الأداة.

## ما صُحّح في هذه المراجعة

- `c1-24-collocations`، الاختبار 0: الخيار الخاطئ `starkem Fieber` كان مقبولاً أيضاً في الكلام؛ صار `tiefem`.
- `c1-24-collocations`، الاختبار 2: الخيار الخاطئ `schwerer Raucher` مستعمل أيضاً؛ صار `tiefer Raucher`.
- جمل ترتيب تقبل أكثر من ترتيب صحيح: التطبيق كان يقبل ترتيباً واحداً، وصار يقبل ما في الجدول أدناه (**للمراجعة**: هل كلّها طبيعية؟ وهل ينقص ترتيب؟).
- عناوين الدروس الطويلة كانت تُقصّ في أعلى الشاشة الصغيرة؛ صار الأعلى «الدرس 12» والعنوان الكامل تحته.

## للمراجعة، حسب المستوى والدرس
''');
    if (errors > 0) {
      out.writeln('\n### أخطاء مؤكّدة\n');
      for (final f in all.where((f) => f.severity == Severity.error)) {
        out.writeln('- `${f.place}`: ${f.kind}، ${f.message}');
      }
    }
    for (final level in levels) {
      out.writeln('\n### ${level.code}');
      for (final lesson in level.lessons) {
        final notes = [
          ...?_open[lesson.id],
          for (final e in [
            ...lesson.exercises,
            ...lesson.quiz,
            ...lesson.support,
          ])
            if (e is WordOrderExercise && e.alsoCorrect.isNotEmpty)
              'ترتيب: `${e.sentence}` · يُقبل أيضاً: '
                  '${e.alsoCorrect.map((s) => '`$s`').join('، ')}',
          for (final f in findings[level.code]!)
            if (f.kind == 'close-meaning' && f.place == lesson.id)
              'معنيان متقاربان (قد يختلطان في سؤال «ما معنى…؟»)، ${f.message}',
        ];
        if (notes.isEmpty) continue;
        out.writeln('\n**`${lesson.id}`** ${lesson.title}\n');
        for (final n in notes) {
          out.writeln('- [ ] $n');
        }
      }
    }
    out.writeln('\nالدروس التي لم تُذكر: لم يجد الفحص فيها ما يحتاج إلى قرار.');
    File('docs/content_audit.md').writeAsStringSync('$out');
    expect(errors, 0);
  });
}

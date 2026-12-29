// يكتب تقرير تغطية الترجمة من الملفات الحقيقية:
//
//   flutter test tool/translation_coverage_test.dart
//     → docs/translation_coverage.md
//
// الحساب في test/support/translation_coverage.dart. باش تكمّل الناقص:
// tool/extract_content_test.dart ثم tool/import_content_test.dart.
import 'dart:io';

import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/translation_coverage.dart';

/// اللي لقيناه وصلّحناه في أوّل حساب (29 ديسمبر 2026).
const _fixed = '''
| الناقص | أين | الإصلاح |
|---|---|---|
| 6 نصوص فيها السهم العربي «←» بلا كلمات عربية، مثل `[[Wo?]] ← Dativ`. كانت تُعتبر نصّاً ألمانياً فلا تصل إلى الترجمة، ومعناها في الفرنسية والإنجليزية معكوس | A2: `a2-06` (تفسيران)، `a2-19` (شرح وتفسير)، `a2-21` (تفسيران) | السهم «←» صار من نصّ المصدر (`isSourceText`)، والنصوص الستّة مترجمة بـ «→» في اللغتين |
| 8 ترجمات في كل لغة بقي فيها السهم العربي «←» | C1: `c1-35`، `c1-44`، `c1-48` (3)، `c1-51`، `schreiben-c1-1-06`، `schreiben-c1-1-13` | «→» في اللغتين |
| 5 عناوين وتفسيران كان سهمها معكوساً **في العربية أيضاً**، لأنّ النصّ اللاتيني يُعرض من اليسار إلى اليمين («e ← i») | A1: `a1-03` (3 عناوين)، `a1-19`؛ A2: `a2-07`؛ C1: `schreiben-c1-1-06` و`-13` | «→» في المصدر |
| إذن الميكروفون وإذن التعرّف على الكلام في iOS، بالعربية فقط | `ios/Runner/Info.plist` | `InfoPlist.strings` بالعربية والفرنسية والإنجليزية (بلغة الهاتف). **لم يُجرَّب: iOS لم يُبنَ بعد** |
| رسالة «تسجيل الشاشة غير مسموح» في iOS، بالعربية فقط | `ios/Runner/AppDelegate.swift` | بلغة الشرح التي اختارها الطالب. **لم يُجرَّب** |
''';

String _percent(Coverage c, AppLanguage l) {
  if (c.total == 0) return '—';
  // التقريب للأسفل: نص واحد ناقص ما يولّيش 100%.
  final tenths = c.done(l) * 1000 ~/ c.total;
  return tenths % 10 == 0 ? '${tenths ~/ 10}%' : '${tenths / 10}%';
}

String _row(String name, Coverage? c, {String empty = 'لا محتوى'}) {
  if (c == null || c.total == 0) return '| $name | $empty | — | — | — |';
  return '| $name | ${c.total} | '
      '${AppLanguage.values.map((l) => _percent(c, l)).join(' | ')} |';
}

void main() {
  test('translation coverage report', () {
    final coverage = TranslationCoverage.compute();
    final out = StringBuffer('''
# تغطية الترجمة: العربية والفرنسية والإنجليزية

> هذا الملفّ يكتبه `tool/translation_coverage_test.dart` (`flutter test tool/translation_coverage_test.dart`). لا تكتب فيه باليد. الأرقام محسوبة من المحتوى والملفات نفسها، و`test/translation_coverage_test.dart` يفشل إذا نقصت ترجمة.

**كيف نحسب.** العربية هي لغة المصدر. النصّ مترجم إذا كان موجوداً في ملفّ اللغة، ومبنياً على آخر نصّ عربي (البصمة)، وبلا حروف عربية ولا السهم «←». النسبة تُقرَّب إلى الأسفل، فنصّ واحد ناقص لا يظهر 100%.

**ما لا تقوله النسبة:** أنّ الترجمة صحيحة أو طبيعية. الجودة تحتاج مراجعة إنسان (انظر آخر الملفّ).

## الملخّص: النسبة لكل مستوى وقسم (عربي / فرنسي / إنجليزي)

| القسم | ${coverage.byLevel.keys.join(' | ')} |
|---|${'---|' * coverage.byLevel.length}
''');
    for (final part in LevelPart.values) {
      final cells = coverage.byLevel.values.map((parts) {
        final c = parts[part];
        if (c == null) return '—';
        return AppLanguage.values
            .map((l) => _percent(c, l).replaceAll('%', ''))
            .join(' / ');
      });
      out.writeln('| ${part.label} | ${cells.join(' | ')} |');
    }
    out.write('''

«—» = لا محتوى في هذا المستوى بعد، وليس ترجمة ناقصة:

- **امتحانات Goethe:** الجاهز ${coverage.goetheReady.entries.where((e) => e.key != 'A0').map((e) => '${e.key}: ${e.value} من 10').join('، ')}. الباقي يظهر «قريباً» بكل اللغات، وقسم التحدّث «قريباً» أيضاً.
- **المحادثة والكتابة والاستماع** تبدأ من A1، و**التحدّي والمعارك** من A1 إلى B2.

## التفصيل لكل مستوى

«النصوص» = عدد النصوص التي يراها الطالب بلغة الشرح.
''');
    for (final MapEntry(key: level, value: parts) in coverage.byLevel.entries) {
      out.write('''

### $level

| القسم | النصوص | العربية | الفرنسية | الإنجليزية |
|---|---|---|---|---|
''');
      for (final part in LevelPart.values) {
        out.writeln(_row(part.label, parts[part]));
      }
    }
    out.write('''

ملاحظات على الأقسام:

- **تحديد المستوى والتحدّي والمعارك** لا ترجمة خاصّة بها: أسئلتها تأتي من الدروس والكلمات والامتحانات الشاملة. الحساب هنا على الأسئلة النهائية بعد الترجمة، فنصوصها محسوبة مرّتين (هنا وفي قسمها الأصلي). المعارك تستعمل مجموعات التحدّي نفسها.
- **القراءة:** النصّ والأسئلة بالألمانية عن قصد؛ المترجم هو العنوان.
- **المحادثة:** عناوين المواضيع الـ12 المشتركة بين A1 وB2 محسوبة في A1.
- ${coverage.neutral} حقلاً لا تدخل في الحساب لأنّها ألمانية أو معادلة (`für + Akkusativ`)، وهي نفسها في كل لغة.

## التطبيق كلّه (غير مربوط بمستوى)

| القسم | النصوص | العربية | الفرنسية | الإنجليزية |
|---|---|---|---|---|
''');
    final ui = Coverage();
    for (final MapEntry(key: part, value: c) in coverage.app.entries) {
      out.writeln(_row(part.label, c));
      ui.total += c.total;
      for (final l in AppLanguage.values) {
        ui.missing[l]!.addAll(c.missing[l]!);
      }
    }
    out
      ..writeln(_row('**واجهة التطبيق كاملة**', ui))
      ..write('\n## الناقص الآن\n\n');
    var gaps = 0;
    for (final (name, c) in coverage.all) {
      for (final l in AppLanguage.values) {
        for (final key in c.missing[l]!) {
          gaps++;
          out.writeln('- **${l.nativeName}** · $name: `$key`');
        }
      }
    }
    if (gaps == 0) out.writeln('لا شيء.');
    final closed = [
      for (final l in AppLanguage.values)
        if (!l.available) l.nativeName,
    ];
    out.write('''

شاشة البداية صورة واحدة فيها «من A0 إلى C1»، تظهر قبل أن يعرف التطبيق لغة الطالب. الاقتراح: «A0 – C1» بلا كلمات. لم نغيّرها لأنّها جزء من الهوية المتّفق عليها: **القرار لصاحب المشروع**.

## ما وجدناه ناقصاً وأصلحناه (29 ديسمبر 2026)

$_fixed
## هل الفرنسية والإنجليزية مفتوحتان للطلبة؟

${closed.isEmpty ? '**نعم**، كل اللغات مفتوحة.' : '**لا. مقفولتان الآن: ${closed.join('، ')}** (`available: false` في `lib/models/app_language.dart`). يراهما الطالب «قريباً» ولا يستطيع اختيارهما؛ وضع المطوّر (debug فقط) يفتحهما للتجربة.'}

### ما يلزم لفتحهما

1. **مراجعة إنسان للترجمة.** لا توجد في `docs/` أيّ مراجعة مسجّلة للفرنسية أو الإنجليزية. الأهمّ: الشرح والتفسيرات، وأسئلة تحديد المستوى.
2. **تجربة على هاتف حقيقي** بكل لغة: البداية، درس كامل، اختبار، امتحان شامل، مهمّة من كل مهارة، تذكير، وتبديل اللغة من «حسابي».
3. **قرار صاحب المشروع**، ثم `available: true` لكل لغة. يمكن فتح لغة قبل الأخرى. **الأثر:** الطالب الجديد الذي هاتفه بالفرنسية أو الإنجليزية يجد لغته مختارة مسبقاً في البداية بدل العربية (`AppLanguage.fromDevice`)، ويستطيع تغييرها. الطالب القديم لا يتغيّر عنده شيء.
4. **تعديل التستات.** جرّبنا الفتح مؤقّتاً على 7 ملفات تستات: فشل 7 تستات في 4 ملفات (`l10n_test` 2، `language_test` 2، `onboarding_test` 2، `content_localizer_test` 1). منها ما يتأكّد أنّ اللغتين مقفولتان، ومنها ما يفترض أنّ الطالب الجديد يبدأ بالعربية. باقي الملفات لم تُجرَّب مع الفتح، فتُشغَّل كلها حينها.
5. **شاشة البداية:** القرار أعلاه.
6. **المتجر:** `listing_fr.md` و`listing_en.md` جاهزان لكن يحتاجان مراجعة ونشراً مع فتح اللغة؛ لقطات الشاشة موجودة بالعربية فقط؛ سياسة الخصوصية بالعربية فقط، وصفحة حذف الحساب بالعربية والإنجليزية فقط.
7. **نسخة جديدة** برقم أكبر، ثم النشر.
''');
    File('docs/translation_coverage.md').writeAsStringSync('$out');
    // ignore: avoid_print
    print('$gaps gaps → docs/translation_coverage.md');
  });
}

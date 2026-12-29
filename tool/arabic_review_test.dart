// يراجع كل نص عربي في التطبيق ويكتب docs/arabic_review.md:
//
//   flutter test tool/arabic_review_test.dart
//
// القائمة والقراءة في test/support/arabic_review.dart، و
// test/arabic_review_test.dart يرسب كان رجعت الدارجة.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../test/support/arabic_review.dart';

/// اللي تصلّح في مراجعة 29 ديسمبر 2026: (المكان، قبل، بعد).
const _fixed = [
  (
    'lib/data/challenge_catalog.dart (رسالة داخلية)',
    'اختيار ولا فراغ برك',
    'اختيار أو فراغ فقط',
  ),
  (
    'lib/state/progress_controller.dart (رسالة داخلية)',
    'ما تحمّلتش',
    'لم تُحمَّل',
  ),
  ('lib/state/sync_controller.dart (رسالة داخلية)', 'كبير برشا', 'كبير جداً'),
  ('المفردات: sauer (المعنى والمثال)', 'زعلان، زعلانة', 'منزعج، منزعجة'),
  ('الاستماع: hoeren-a1-51 (العنوان والحوار)', 'كنبة', 'أريكة'),
  ('الاستماع: hoeren-b2-01', 'إيه يا كريم، …', 'حسناً يا كريم، …'),
  ('الواجهة: leaderboardInvite', 'المنافسة أحلى', 'المنافسة أجمل'),
  ('الواجهة: writingChecklist', 'قائمة التثبّت', 'قائمة المراجعة'),
  (
    'الواجهة: plusBenefit… (3 نصوص)',
    'يحتاج حساباً مجانياً',
    'يحتاج إلى حساب مجاني',
  ),
];

void main() => test('arabic review', () {
  final texts = arabicTexts();
  final found = findDialect(texts);
  final all = texts.values.expand((m) => m.values);
  final words = {for (final t in all) ...arabicWords(t)};
  final remaining = found.values.fold(0, (n, m) => n + m.length);
  final out = StringBuffer('''
# مراجعة النصوص العربية

ملف مولَّد: `flutter test tool/arabic_review_test.dart`. لا تعدّله باليد.

**النتيجة:** رُوجع ${all.length} نصّاً، فيها ${words.length} كلمة مختلفة. الباقي من الدارجة: **$remaining**.

## ما رُوجع

| المصدر | النصوص | فيها دارجة الآن |
|---|---|---|
''');
  for (final MapEntry(key: source, value: m) in texts.entries) {
    out.writeln('| $source | ${m.length} | ${found[source]!.length} |');
  }
  out.write('''

## كيف

1. **سكريبت** يقرأ كل نصّ عربي من الملفات الحقيقية، ويبحث عن ${dialectWords.length} كلمة دارجة (تونس، الجزائر، المغرب، مصر، الشام، الخليج) و${dialectPatterns.length} تراكيب مثل «ما …ش»، مع الواو والفاء و«ال» في أول الكلمة، ومن غير التشكيل.
2. **قراءة بالعين** لكل نصوص الواجهة والرسائل والإشعارات وشاشات المطوّر، ولكل كلمة في المحتوى لها شكل قريب من الدارجة (تنتهي بـ«و» أو «ش»، أو كلمات مثل «بس» و«كمان» و«زي») في جملتها.
3. **لم تُقرأ** جمل الدروس والمحادثة والاستماع كلها جملةً جملةً بالعين: السكريبت راجعها كلها، لكن مراجعة الأسلوب تبقى لإنسان.

## ما وُجد وأُصلح

كلمات تونسية في نصّ يراه الطالب: **لا شيء**. وُجدت في ثلاث رسائل داخلية (في أربعة مواضع) لا تظهر على الشاشة، وأُصلحت مع عبارات عامّية أو ضعيفة أخرى. ترجمتا الفرنسية والإنجليزية لم تتغيّرا، لأن المعنى نفسه.

| المكان | قبل | بعد |
|---|---|---|
''');
  for (final (place, before, after) in _fixed) {
    out.writeln('| $place | $before | $after |');
  }
  out.write('''

## كلمات تُشبه الدارجة وهي فصيحة

بقيت كما هي: «منذ ذلك الحين»، «برك الماء»، «كثيراً ما نتناقش»، «النجم»، «خاطر بماله»، «عازف كمان»، «شغل»، والأسماء (ياسر، فين، مين). وفي درس الحروف والنطق، «إيش» و«إيه» كتابة لأصوات ألمانية (ich، E) وليست كلاماً عربياً.

التعليقات داخل الكود وملفات `docs/` للمطوّرين مكتوبة بالتونسية ولا يراها الطالب، فلم تدخل في المراجعة (ما عدا بطاقة المتجر وسياسة الخصوصية).
''');
  if (remaining > 0) {
    out.writeln('\n## الباقي\n');
    found.forEach(
      (_, m) => m.forEach((k, w) => out.writeln('- `$k`: ${w.join('، ')}')),
    );
  }
  File('docs/arabic_review.md').writeAsStringSync(out.toString());
  // ignore: avoid_print
  print('${all.length} texts, $remaining left');
});

// كل نص يشوفو الطالب موجود بالثلاث لغات: المحتوى لكل مستوى وقسم، الواجهة،
// ونصوص النظام. نفس الحساب متاع docs/translation_coverage.md.
import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/translation_coverage.dart';

void main() {
  test('حتى نص ناقص في حتى لغة', () {
    final coverage = TranslationCoverage.compute();
    final missing = [
      for (final (name, c) in coverage.all)
        for (final l in AppLanguage.values)
          for (final key in c.missing[l]!) '${l.code} · $name: $key',
    ];
    // صورة شاشة البداية تستنّى قرار صاحب المشروع (docs/translation_coverage.md).
    expect(missing.where((m) => !m.contains('شاشة البداية: ')), isEmpty);
  });

  test('كل نص في المحتوى محسوب في قسم', () {
    final coverage = TranslationCoverage.compute();
    // التحدّي والمعارك وتحديد المستوى نصوصهم محسوبة في أقسامها الأصلية.
    const generated = {
      LevelPart.placement,
      LevelPart.challenge,
      LevelPart.battles,
    };
    var counted = 0;
    for (final parts in coverage.byLevel.values) {
      for (final MapEntry(key: part, value: c) in parts.entries) {
        if (!generated.contains(part)) counted += c.total;
      }
    }
    expect(
      counted,
      courseStrings(
        Course.levels,
        practiceExams: ExamCatalog.all,
        conversations: ConversationCatalog.all,
        writing: WritingCatalog.all,
        listening: ListeningCatalog.all,
      ).length,
    );
  });

  test('السهم «←» في العربي برك، وموش بين كلمتين لاتينيتين', () {
    // نص لاتيني يتعرض من اليسار: «e ← i» معناها بالمقلوب، يلزمها «→».
    final wrong = <String>[];
    courseStrings(
      Course.levels,
      practiceExams: ExamCatalog.all,
      conversations: ConversationCatalog.all,
      writing: WritingCatalog.all,
      listening: ListeningCatalog.all,
    ).forEach((key, text) {
      final inGerman = RegExp(r'\[\[[^\]]*←').hasMatch(text);
      final bare = RegExp(
        r'[A-Za-zÄÖÜäöüß][^\u0600-\u06FF\[\]()]*←[^\u0600-\u06FF\[\]()]*[A-Za-zÄÖÜäöüß]',
      ).hasMatch(text);
      if (inGerman || bare) wrong.add('$key: $text');
    });
    expect(wrong, isEmpty);
  });
}

// قدّاش من محتوى في كل مستوى، وشنوّة ناقص. يعدّ من المحتوى الحقيقي
// (Course والقوائم) ويكتب docs/content_coverage.md:
//
//   flutter test tool/content_coverage_test.dart
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/lesson_exercises.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/quiz_track.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Locale;

/// أقسام امتحان Goethe بترتيبها في الطلب.
const _sections = [
  ExamSectionKind.reading,
  ExamSectionKind.listening,
  ExamSectionKind.writing,
  ExamSectionKind.speaking,
];

int _sum(Iterable<int> values) => values.fold(0, (a, b) => a + b);

class _Level {
  _Level(this.level) {
    final code = level.code;
    final ar = lookupAppLocalizations(const Locale('ar'));
    lessons = level.lessons.length;
    grammar = _sum(level.lessons.map((l) => l.exercises.length));
    support = _sum(level.lessons.map((l) => l.support.length));
    vocabulary = _sum(
      level.lessons.map(
        (l) => LessonExercises.practice(l, LessonPart.vocabulary, ar).length,
      ),
    );
    quizzes = lessons * LessonPart.values.length;
    quizQuestions = _sum([
      for (final l in level.lessons)
        for (final p in LessonPart.values)
          LessonExercises.quiz(l, p, 0, ar).length,
    ]);
    levelExams = level.levelExams.length;
    examQuestions = _sum([
      for (final e in level.levelExams)
        for (final s in e.sections) s.questions.length,
    ]);
    words = level.words.length;
    readings = level.readings.length;
    conversations = [
      for (final t in ConversationCatalog.all)
        for (final u in t.units)
          if (u.levelCode == code) u,
    ].length;
    writing = {
      for (final p in WritingCatalog.all)
        if (p.levelCode == code) p.id: p.units.length,
    };
    listening = ListeningCatalog.all.where((u) => u.levelCode == code).length;
    challengeSets = ChallengeCatalog.forLevel(code).length;
    challengeQuestions = _sum([
      for (final s in ChallengeCatalog.forLevel(code))
        ChallengeCatalog.questions(s, Course.levels, ar).length,
    ]);
  }

  final LevelDefinition level;
  late final int lessons, grammar, support, vocabulary, quizzes, quizQuestions;
  late final int levelExams, examQuestions, words, readings, conversations;
  late final int listening, challengeSets, challengeQuestions;
  late final Map<String, int> writing;

  String get code => level.code;
  bool get hasExams => examLevelCodes.contains(code);

  /// أيام المستوى: مهمّة جديدة كل يوم لكل مهارة.
  int get days => level.targetWeeks * 7;

  int get writingTotal => _sum(writing.values);

  /// في A1 مهمّة اليوم = استمارة ورسالة.
  int get writingDays =>
      code == 'A1' ? writing.values.reduce(min) : writingTotal;

  Iterable<PracticeExam> exams(ExamFormat format) =>
      ExamCatalog.all.where((e) => e.format == format && e.levelCode == code);

  /// امتحانات [format] اللي فيها القسم [kind].
  int withSection(ExamFormat format, ExamSectionKind kind) =>
      exams(format).where((e) => e.sections.any((s) => s.kind == kind)).length;

  List<String> get missing {
    String daily(String name, int have) =>
        '**$name:** $have من $days يوماً (ينقص ${days - have}).';
    return [
      if (words < level.wordTarget)
        '**المفردات:** $words من ${level.wordTarget}.',
      if (levelExams < levelExamsPerLevel)
        '**الامتحانات الشاملة:** $levelExams من $levelExamsPerLevel.',
      if (readings < days) daily('القراءة', readings),
      if (listening == 0)
        '**الاستماع:** لا توجد تمارين مستقلّة.'
      else if (listening < days)
        daily('الاستماع', listening),
      if (conversations == 0)
        '**المحادثة:** لا توجد مواضيع.'
      else if (conversations < days)
        daily('المحادثة', conversations),
      if (writing.isEmpty)
        '**الكتابة:** لا توجد مهام.'
      else if (writingDays < days)
        daily('الكتابة', writingDays),
      if (challengeSets == 0) '**التحدّي والمعارك:** لا توجد أسئلة.',
      if (hasExams) ...[
        for (final f in ExamFormat.values)
          if (exams(f).length < _examTarget(f))
            '**${f.label}:** ${exams(f).length} من ${_examTarget(f)} امتحانات.',
        for (final f in ExamFormat.values)
          for (final k in _sections)
            if (withSection(f, k) < exams(f).length)
              '**${f.label}:** ${k.germanName} ناقص في ${exams(f).length - withSection(f, k)}.',
      ],
    ];
  }
}

/// قرار صاحب المشروع: امتحانين Goethe وواحد لكل صيغة أخرى في كل مستوى.
int _examTarget(ExamFormat f) => f == ExamFormat.goethe ? 2 : 1;

void main() => test('content coverage', () {
  final levels = [for (final l in Course.levels) _Level(l)];
  final out = StringBuffer();
  void row(String name, Object Function(_Level l) value, {bool total = true}) {
    final values = [for (final l in levels) value(l)];
    final sum = total && values.every((v) => v is int)
        ? '${_sum(values.cast<int>())}'
        : '';
    out.writeln('| $name | ${values.join(' | ')} | $sum |');
  }

  final a0 = levels.first;
  final examTarget =
      examLevelCodes.length *
      _sum([for (final f in ExamFormat.values) _examTarget(f)]);

  out.write('''
# تغطية المحتوى

ملف مولَّد: `flutter test tool/content_coverage_test.dart`. الأعداد محسوبة من ملفات التطبيق نفسها. لا تعدّله باليد.

**الخلاصة:** الدروس والمفردات والامتحانات الشاملة كاملة في المستويات الستّة. الامتحانات التدريبية (Goethe وtelc وÖSD): جاهز منها ${ExamCatalog.all.length} من $examTarget. التطبيق لا يعرض خانات فارغة.

## الجدول

| المحتوى | ${levels.map((l) => l.code).join(' | ')} | المجموع |
|---|${'---|' * (levels.length + 1)}
''');
  row('الدروس', (l) => l.lessons);
  row('تمارين القواعد', (l) => l.grammar);
  row('تمارين الدعم', (l) => l.support);
  row('تمارين المفردات (تتولّد من الكلمات)', (l) => l.vocabulary);
  row('اختبارات الدروس (قواعد + مفردات)', (l) => l.quizzes);
  row('أسئلة اختبارات الدروس', (l) => l.quizQuestions);
  row('الامتحانات الشاملة', (l) => l.levelExams);
  row('أسئلة الامتحانات الشاملة', (l) => l.examQuestions);
  for (final f in ExamFormat.values) {
    row(
      'امتحانات تدريبية على شكل ${f.label}',
      (l) => l.hasExams ? '${l.exams(f).length}/${_examTarget(f)}' : '—',
    );
  }
  row('المفردات', (l) => l.words);
  row('مواضيع المحادثة', (l) => l.conversations);
  row('نصوص القراءة', (l) => l.readings);
  row('مهام الكتابة', (l) => l.writingTotal);
  row('تمارين الاستماع', (l) => l.listening);
  row('أسئلة التحدّي (والمعارك)', (l) => l.challengeQuestions);
  row('مدّة المستوى بالأيام (للمقارنة)', (l) => l.days);
  out.write('''

- «—»: لا توجد امتحانات تدريبية لـA0.
- في A1، مهمّة الكتابة اليومية استمارة ورسالة معاً: ${levels[1].writing.values.join(' + ')}.
- مواضيع المحادثة: كل موضوع يُحسب مرّة في كل مستوى يظهر فيه.
- تمارين المفردات: العدد في الجولة الأولى من كل درس.

## ما ينقص في كل مستوى

الهدف: مهمّة جديدة كل يوم لكل مهارة طوال مدّة المستوى، و$levelExamsPerLevel امتحانات شاملة، وفي كل مستوى من A1 إلى C1 امتحانان تدريبيان على شكل Goethe وواحد على شكل telc وواحد على شكل ÖSD.
''');
  for (final l in levels) {
    out.writeln('\n### ${l.code}\n');
    for (final m in l.missing) {
      out.writeln('- $m');
    }
  }
  out.write('''

## قبل النشر

- **مراجعة إنسان** للمحتوى المكتوب من B1 إلى C1 وللامتحانات التدريبية: ما زالت تنتظر مراجعة الشريك، وهذا أهمّ للنشر من زيادة محتوى جديد.

## ما يمكن أن ينتظر بعد النشر

- **القراءة في A0** (${a0.readings} نصوص لـ${a0.days} يوماً): النصوص مرتبطة بالدروس العشرة، والطالب ينهيها في أسبوعين تقريباً.
- **الاستماع والمحادثة في A0**: تمارين قصيرة جداً (تحية، أرقام). الدروس فيها تمارين سماع، فالنقص لا يوقف أحداً.
- **تسجيلات حقيقية** بدل صوت الهاتف في الاستماع (قرار سابق: بعد النشر).
''');
  File('docs/content_coverage.md').writeAsStringSync(out.toString());
});

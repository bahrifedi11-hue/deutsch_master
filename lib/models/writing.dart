import 'dart:math';

import 'exercise.dart';
import 'lesson.dart';

/// المستويات اللي فيهم الكتابة.
const writingLevels = ['A1', 'A2', 'B1', 'B2', 'C1'];

/// أطول نص (نفسو `maxWriting` في `functions/src/validate.ts`): ضعف C1 تقريباً.
const writingMaxText = 4000;

/// نوع المطلوب: استمارة (A1، الجزء 1)، رسالة، ولا رأي في منتدى.
enum WritingKind { form, message, post }

/// جزء من امتحان الكتابة بصيغة Goethe (`docs/schreiben_plan.md`): المطلوب
/// الرسمي، الجمل الجاهزة، قائمة التثبّت، والمهام.
///
/// [id] ثابت (`schreiben-b1-2`)، ومعرّف كل مهمّة `schreiben-b1-2-03`.
class WritingPart {
  const WritingPart({
    required this.id,
    required this.levelCode,
    required this.number,
    required this.kind,
    required this.minWords,
    required this.maxWords,
    required this.minutes,
    required this.opening,
    required this.body,
    required this.closing,
    required this.checklist,
    this.orderRule,
    required this.units,
  });

  final String id;
  final String levelCode;

  /// رقم الجزء (Teil).
  final int number;
  final WritingKind kind;

  /// الكلمات المطلوبة: 20–30، ولا نفس الرقم كي يكون «حوالي 80». 0 = استمارة.
  final int minWords;
  final int maxWords;
  final int minutes;

  /// الجمل الجاهزة: البداية، المضمون والرأي، والنهاية.
  final List<Phrase> opening;
  final List<Phrase> body;
  final List<Phrase> closing;

  final List<String> checklist;

  /// تفسير تمرين ترتيب أجزاء النص.
  final String? orderRule;

  final List<WritingUnit> units;

  /// أقل من هذا (50%) المهمّة تاخو 0 في الامتحان الرسمي.
  int get requiredWords => (minWords / 2).ceil();
}

/// مهمّة كتابة وحدة.
class WritingUnit {
  const WritingUnit({
    required this.id,
    required this.titleGerman,
    required this.title,
    required this.situation,
    this.quote,
    this.points = const [],
    this.model = const [],
    this.modelTranslation,
    this.fields = const [],
    required this.choices,
    this.message,
    this.gaps = const [],
  });

  final String id;
  final String titleGerman;
  final String title;

  /// الموقف كيف يتكتب في الامتحان (بالألماني)، وترجمتو.
  final Phrase situation;

  /// التعليق اللي يجاوب عليه الطالب (B1، الجزء 2).
  final String? quote;
  final List<Phrase> points;

  /// النص النموذجي مقسوم على أجزاء بالترتيب (تمرين الترتيب يخلّطهم).
  final List<String> model;

  /// في A1–B1 برك.
  final String? modelTranslation;

  /// خانات الاستمارة (A1، الجزء 1).
  final List<WritingField> fields;

  /// اختيار التحية ولا الجملة الأنسب.
  final List<MultipleChoiceExercise> choices;

  /// رسالة ناقصة: كل [FillBlankExercise.blank] فراغ من [gaps] بالترتيب.
  final String? message;
  final List<WritingGap> gaps;

  String get modelText => model.join('\n');
}

/// فراغ في رسالة، بخياراتو والتفسير.
class WritingGap {
  const WritingGap({
    required this.answer,
    required this.distractors,
    required this.explanation,
  });

  final String answer;
  final List<String> distractors;
  final String explanation;

  List<String> get options => [answer, ...distractors];
}

/// خانة في استمارة: معمّرة ([given])، ولا يعمّرها الطالب ([answers]).
class WritingField {
  const WritingField(
    this.label,
    this.translation, {
    this.given,
    this.answers = const [],
    this.explanation,
  });

  final String label;
  final String translation;
  final String? given;

  /// الأجوبة المقبولة؛ الأوّل هو اللي يتعرض.
  final List<String> answers;
  final String? explanation;

  bool get isGiven => given != null;

  bool accepts(String input) {
    String clean(String s) =>
        TypingExercise.normalize(s).replaceAll(RegExp(r'\s+'), '');
    return answers.any((a) => clean(a) == clean(input));
  }
}

/// مهام نهار واحد، كل وحدة بالجزء متاعها.
typedef WritingSet = List<(WritingPart, WritingUnit)>;

/// أجزاء مستوى [parts] مقسومة على الأيام. A1: الاستمارة والرسالة مع بعضهم
/// (قصار، والامتحان فيه الزوز). من A2: مهمّة وحدة، والأجزاء تتداول.
List<WritingSet> dailyWritingSets(List<WritingPart> parts) {
  final rounds = parts.fold(0, (n, p) => max(n, p.units.length));
  return [
    for (var i = 0; i < rounds; i++)
      ...switch ([
        for (final p in parts)
          if (i < p.units.length) (p, p.units[i]),
      ]) {
        final round when parts.any((p) => p.kind == WritingKind.form) => [
          round,
        ],
        final round => [
          for (final task in round) [task],
        ],
      },
  ];
}

/// الكلمات كيف يعدّوها في الامتحان: كل مجموعة حروف فيها حرف ولا رقم.
int countWords(String text) => text
    .split(RegExp(r'\s+'))
    .where((w) => RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(w))
    .length;

/// الصيغ اللي نتدرّبو عليها. الأسماء تُستعمل لوصف الصيغة فقط: المحتوى أصلي
/// وما فيه حتى نص ولا شعار من الامتحانات الرسمية.
enum ExamFormat {
  osd('ÖSD'),
  goethe('Goethe'),
  telc('telc');

  const ExamFormat(this.label);

  final String label;
}

/// مستويات الامتحانات التدريبية (ما فماش A0).
const examLevelCodes = ['A1', 'A2', 'B1', 'B2', 'C1'];

/// عدد الامتحانات التدريبية في كل مستوى ولكل صيغة.
const examsPerLevel = 10;

/// النسبة الدنيا للنجاح في كل قسم.
const examPassPercent = 60;

// ── الأسئلة ─────────────────────────────────────────────────────────────

/// سؤال في امتحان. كل سؤال بنقطة.
sealed class ExamQuestion {
  const ExamQuestion({required this.id, this.lessonId});

  /// فريد داخل الامتحان.
  final String id;

  /// الدرس اللي يقيس السؤال (في امتحان المستوى)، باش نقترحو مراجعتو كي
  /// يغلط فيه الطالب.
  final String? lessonId;

  bool isCorrect(Object? answer);
}

/// جملة ألمانية والطالب يختار Richtig ولا Falsch.
class TrueFalseQuestion extends ExamQuestion {
  const TrueFalseQuestion({
    required super.id,
    super.lessonId,
    required this.statement,
    required this.answer,
  });

  final String statement;
  final bool answer;

  @override
  bool isCorrect(Object? answer) => answer == this.answer;
}

/// سؤال ألماني بخيارات a / b / c (بترتيب ثابت كيف الامتحان).
class ChoiceQuestion extends ExamQuestion {
  const ChoiceQuestion({
    required super.id,
    super.lessonId,
    required this.question,
    required this.options,
    required this.answer,
  });

  final String question;
  final List<String> options;

  /// رقم الخيار الصحيح في [options].
  final int answer;

  @override
  bool isCorrect(Object? answer) => answer == this.answer;
}

// ── الأقسام ─────────────────────────────────────────────────────────────

enum ExamSectionKind {
  // مسافات غير قابلة للكسر: الاسم ما يتقسمش على زوز أسطر (حتى وسط قائمة
  // أقسام)، و«&» ما تقعدش وحدها في آخر السطر. يتعرض بـ`OneLineGermanText`.
  grammar('Grammatik & Wortschatz', 'القواعد والمفردات'),
  listening('Hören', 'الاستماع'),
  reading('Lesen', 'القراءة'),
  writing('Schreiben', 'الكتابة'),
  speaking('Sprechen', 'المحادثة');

  const ExamSectionKind(this.germanName, this.arabicName);

  final String germanName;
  final String arabicName;
}

sealed class ExamSection {
  const ExamSection({required this.timeLimit});

  final Duration timeLimit;

  ExamSectionKind get kind;

  /// أسئلة القسم اللي تتصحّح آلياً (فارغة للكتابة والمحادثة).
  List<ExamQuestion> get questions => const [];

  bool get isScored => questions.isNotEmpty;
}

/// جملة في تسجيل استماع. [voice] يبدّل طبقة الصوت باش نفرّقو بين المتكلّمين.
class ListeningLine {
  const ListeningLine(this.text, {this.voice = 0});

  final String text;
  final int voice;
}

/// تسجيل واحد (يتقرا بـ TTS) والسؤال متاعو.
class ListeningItem {
  const ListeningItem({required this.lines, required this.question});

  final List<ListeningLine> lines;
  final ExamQuestion question;

  String get id => question.id;
}

class ListeningPart {
  const ListeningPart({
    required this.title,
    required this.instruction,
    required this.items,
  });

  /// مثلاً «Teil 1».
  final String title;

  /// التعليمات بالعربية.
  final String instruction;
  final List<ListeningItem> items;
}

class ListeningSection extends ExamSection {
  const ListeningSection({
    required super.timeLimit,
    required this.parts,
    this.maxPlays = 2,
  });

  final List<ListeningPart> parts;

  /// كم مرة ينجم الطالب يسمع كل تسجيل.
  final int maxPlays;

  @override
  ExamSectionKind get kind => ExamSectionKind.listening;

  @override
  List<ExamQuestion> get questions => [
    for (final p in parts)
      for (final i in p.items) i.question,
  ];
}

/// نص قراءة ألماني، بعنوان اختياري (مثلاً «Anzeige»).
class ReadingText {
  const ReadingText({this.heading, required this.body});

  final String? heading;
  final String body;
}

class ReadingPart {
  const ReadingPart({
    required this.title,
    required this.instruction,
    required this.texts,
    required this.questions,
  });

  final String title;
  final String instruction;
  final List<ReadingText> texts;
  final List<ExamQuestion> questions;
}

class ReadingSection extends ExamSection {
  const ReadingSection({required super.timeLimit, required this.parts});

  final List<ReadingPart> parts;

  @override
  ExamSectionKind get kind => ExamSectionKind.reading;

  @override
  List<ExamQuestion> get questions => [for (final p in parts) ...p.questions];
}

/// مجموعة أسئلة بلا نص (مثلاً في القواعد والمفردات).
class QuestionPart {
  const QuestionPart({
    required this.title,
    required this.instruction,
    required this.questions,
  });

  final String title;
  final String instruction;
  final List<ExamQuestion> questions;
}

/// القواعد والمفردات: أسئلة قصيرة مباشرة.
class GrammarSection extends ExamSection {
  const GrammarSection({required super.timeLimit, required this.parts});

  final List<QuestionPart> parts;

  @override
  ExamSectionKind get kind => ExamSectionKind.grammar;

  @override
  List<ExamQuestion> get questions => [for (final p in parts) ...p.questions];
}

class WritingTask {
  const WritingTask({
    required this.id,
    required this.title,
    required this.instruction,
    required this.prompt,
    required this.points,
    required this.targetWords,
  });

  final String id;
  final String title;

  /// شرح المطلوب بالعربية.
  final String instruction;

  /// نص المهمة بالألماني.
  final String prompt;

  /// النقاط اللي لازم يكتب عليها (بالألماني).
  final List<String> points;

  /// عدد الكلمات التقريبي المطلوب.
  final int targetWords;
}

/// الكتابة: تتحفظ وما تتصحّحش توّا.
class WritingSection extends ExamSection {
  const WritingSection({required super.timeLimit, required this.tasks});

  final List<WritingTask> tasks;

  @override
  ExamSectionKind get kind => ExamSectionKind.writing;
}

/// المحادثة: قريباً.
class SpeakingSection extends ExamSection {
  const SpeakingSection() : super(timeLimit: Duration.zero);

  @override
  ExamSectionKind get kind => ExamSectionKind.speaking;
}

// ── الامتحان ────────────────────────────────────────────────────────────

/// امتحان: تدريبي ([PracticeExam]) ولا شامل لمستوى ([LevelExam]).
sealed class Exam {
  const Exam({required this.id, required this.sections});

  /// مفتاح ثابت في الحفظ؛ ما يتبدّلش بعد النشر.
  final String id;
  final List<ExamSection> sections;

  /// العنوان بعلامات [[ ]] للمقاطع اللاتينية (يتعرض بـ MixedText).
  String get title;

  /// النسبة الدنيا في المجموع (0 = ما فماش شرط على المجموع).
  int get minTotalPercent => 0;
}

/// امتحان تدريبي على شكل امتحان معروف (ÖSD، Goethe، telc).
class PracticeExam extends Exam {
  const PracticeExam({
    required super.id,
    required this.format,
    required this.levelCode,
    required this.number,
    required super.sections,
  });

  final ExamFormat format;
  final String levelCode;
  final int number;

  @override
  String get title => examTitle(format, levelCode, number);
}

/// الامتحان الشامل لمستوى: يتفتح بعد دروس المستوى، والنجاح فيه يفتح المستوى
/// اللي بعدو.
class LevelExam extends Exam {
  const LevelExam({
    required super.id,
    required this.levelCode,
    required super.sections,
  });

  final String levelCode;

  /// النجاح: [levelExamTotalPercent]% في المجموع و[examPassPercent]% في كل
  /// قسم.
  @override
  int get minTotalPercent => levelExamTotalPercent;

  @override
  String get title => 'الامتحان الشامل لمستوى [[$levelCode]]';
}

/// النسبة الدنيا في مجموع الامتحان الشامل.
const levelExamTotalPercent = 70;

String examTitle(ExamFormat format, String levelCode, int number) =>
    'تدريب بصيغة [[${format.label} $levelCode]] – امتحان $number';

// ── النتيجة ─────────────────────────────────────────────────────────────

class SectionScore {
  const SectionScore({
    required this.kind,
    required this.score,
    required this.max,
  });

  final ExamSectionKind kind;
  final int score;
  final int max;

  /// بالتقريب للأسفل، باش النسبة المعروضة ما تفوتش النتيجة الحقيقية.
  int get percent => max == 0 ? 0 : score * 100 ~/ max;

  bool get passed => score * 100 >= examPassPercent * max;

  Map<String, Object> toJson() => {
    'kind': kind.name,
    'score': score,
    'max': max,
  };

  static SectionScore fromJson(Map<String, Object?> json) => SectionScore(
    kind: ExamSectionKind.values.byName(json['kind']! as String),
    score: json['score']! as int,
    max: json['max']! as int,
  );
}

/// نتيجة محاولة: نقاط الأقسام اللي تتصحّح.
class ExamResult {
  const ExamResult({
    required this.scores,
    required this.finishedAt,
    this.minTotalPercent = 0,
    this.weakLessonIds = const [],
  });

  final List<SectionScore> scores;
  final DateTime finishedAt;

  /// شرط المجموع وقت المحاولة (من [Exam.minTotalPercent]).
  final int minTotalPercent;

  /// الدروس اللي غلط الطالب في أسئلتها (بلا تكرار).
  final List<String> weakLessonIds;

  int get total => scores.fold(0, (sum, s) => sum + s.score);
  int get max => scores.fold(0, (sum, s) => sum + s.max);

  /// بالتقريب للأسفل: 69.9% تتعرض 69% وما تنجحش.
  int get percent => max == 0 ? 0 : total * 100 ~/ max;

  /// النجاح: [examPassPercent]% على الأقل في كل قسم، و[minTotalPercent]% في
  /// المجموع.
  bool get passed =>
      scores.isNotEmpty &&
      scores.every((s) => s.passed) &&
      total * 100 >= minTotalPercent * max;

  /// أحسن من [other]: النجاح يغلب الرسوب، ومن بعد النسبة الأعلى.
  bool isBetterThan(ExamResult other) =>
      passed != other.passed ? passed : percent > other.percent;

  Map<String, Object> toJson() => {
    'scores': [for (final s in scores) s.toJson()],
    'finishedAt': finishedAt.toIso8601String(),
    'minTotalPercent': minTotalPercent,
    'weakLessonIds': weakLessonIds,
  };

  static ExamResult fromJson(Map<String, Object?> json) => ExamResult(
    scores: [
      for (final s in json['scores']! as List)
        SectionScore.fromJson((s as Map).cast<String, Object?>()),
    ],
    finishedAt: DateTime.parse(json['finishedAt']! as String),
    minTotalPercent: (json['minTotalPercent'] as int?) ?? 0,
    weakLessonIds: [
      for (final id in (json['weakLessonIds'] as List?) ?? const []) '$id',
    ],
  );
}

/// التوجيه بعد الامتحان الشامل، حسب نسبة المجموع.
enum LevelExamGuidance {
  /// 90% وأكثر (مع النجاح).
  excellent('متفوّق'),

  /// من 70 إلى 89% (مع النجاح).
  passed('ناجح'),

  /// من 50 إلى 69%، ولا مجموع عالي مع قسم تحت [examPassPercent]%.
  needsReview('يحتاج مراجعة'),

  /// تحت 50%.
  repeatLevel('يعيد المستوى');

  const LevelExamGuidance(this.label);

  final String label;

  static LevelExamGuidance of(ExamResult result) {
    if (result.percent < 50) return repeatLevel;
    // مجموع عالي ما يكفيش كان قسم واحد تحت الحدّ: يراجع قبل ما يتعدّى.
    if (!result.passed) return needsReview;
    if (result.percent >= 90) return excellent;
    return passed;
  }
}

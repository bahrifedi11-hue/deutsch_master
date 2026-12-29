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

/// النسبة الدنيا للنجاح في كل قسم.
const examPassPercent = 60;

/// وقت القواعد والمفردات والقراءة في الامتحانات الشاملة للمستويات.
const levelExamSectionTime = Duration(minutes: 8);

/// الوقت الزايد لكل سؤال في الاستماع (فوق مدّة التسجيلات).
const listeningTimePerQuestion = Duration(seconds: 20);

/// المدّة التقريبية لكلمة في القارئ الصوتي (سرعة 0.42 في [TtsSpeaker]).
const listeningTimePerWord = Duration(milliseconds: 500);

/// السكتة بين جملتين في التسجيل (كيف [TtsSpeaker.speakLines]).
const listeningLinePause = Duration(milliseconds: 500);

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
    this.fixedOrder = false,
  });

  final String question;
  final List<String> options;

  /// الخيارات ما تتخلّطش (Ja / Nein، أسماء المتكلّمين).
  final bool fixedOrder;

  /// رقم الخيار الصحيح في [options].
  final int answer;

  @override
  bool isCorrect(Object? answer) => answer == this.answer;
}

/// مطابقة: الطالب يختار حرف الإعلان ولا العنوان ولا الجملة اللي معروضين
/// فوق. الحروف بترتيب ثابت، و«x» ولا «0» = ما فماش حلّ.
class LetterQuestion extends ExamQuestion {
  const LetterQuestion({
    required super.id,
    required this.question,
    required this.letters,
    required this.answer,
  });

  final String question;

  /// الحروف المتاحة: `abcdefx`.
  final String letters;
  final String answer;

  @override
  bool isCorrect(Object? answer) => answer == this.answer;
}

/// جواب قصير يكتبو الطالب (رقم، اسم، كلمة ناقصة).
class TextQuestion extends ExamQuestion {
  const TextQuestion({
    required super.id,
    required this.question,
    required this.accepted,
  });

  final String question;

  /// الأجوبة المقبولة؛ الأوّل هو اللي يتعرض.
  final List<String> accepted;

  @override
  bool isCorrect(Object? answer) =>
      answer is String && accepted.any((a) => _plain(a) == _plain(answer));

  /// بلا ترقيم ولا فرق في الحروف الكبيرة ولا بين ß وss.
  static String _plain(String s) => s
      .toLowerCase()
      .replaceAll('ß', 'ss')
      .replaceAll(RegExp(r'[^a-z0-9äöü]+'), ' ')
      .trim();
}

// ── الأقسام ─────────────────────────────────────────────────────────────

enum ExamSectionKind {
  // مسافات غير قابلة للكسر: الاسم ما يتقسمش على زوز أسطر (حتى وسط قائمة
  // أقسام)، و«&» ما تقعدش وحدها في آخر السطر. يتعرض بـ`OneLineGermanText`.
  grammar('Grammatik & Wortschatz'),
  listening('Hören'),
  reading('Lesen'),
  writing('Schreiben'),
  speaking('Sprechen');

  const ExamSectionKind(this.germanName);

  final String germanName;
}

sealed class ExamSection {
  const ExamSection({required this._timeLimit});

  final Duration? _timeLimit;

  /// الوقت المحدّد للقسم.
  Duration get timeLimit => _timeLimit ?? Duration.zero;

  /// الوقت كيف تكتب في المحتوى (null = يتحسب، شوف [ListeningSection]).
  Duration? get fixedTimeLimit => _timeLimit;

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

/// تسجيل واحد (يتقرا بـ TTS) والسؤال متاعو، ولا أكثر من سؤال ([more]).
class ListeningItem {
  const ListeningItem({
    required this.lines,
    required this.question,
    this.more = const [],
  });

  final List<ListeningLine> lines;
  final ExamQuestion question;

  /// بقيّة الأسئلة على نفس التسجيل.
  final List<ExamQuestion> more;

  List<ExamQuestion> get questions => [question, ...more];

  String get id => question.id;

  /// مدّة التسجيل التقريبية: الكلمات بسرعة القارئ، والسكتات بين الجمل.
  Duration get estimatedDuration {
    var words = 0;
    for (final l in lines) {
      words += l.text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
    }
    return listeningTimePerWord * words +
        listeningLinePause * (lines.length - 1);
  }
}

class ListeningPart {
  const ListeningPart({
    required this.title,
    required this.instruction,
    required this.items,
    this.texts = const [],
    this.maxPlays,
  });

  /// مثلاً «Teil 1».
  final String title;

  /// التعليمات بالعربية.
  final String instruction;
  final List<ListeningItem> items;

  /// قائمة الأجوبة كي الجزء مطابقة.
  final List<ReadingText> texts;

  /// مرّات السماع في هذا الجزء (null = متاع القسم).
  final int? maxPlays;
}

class ListeningSection extends ExamSection {
  /// بلا [timeLimit] (في الامتحانات الشاملة)، الوقت يتحسب من التسجيلات:
  /// كل تسجيل [maxPlays] مرات، زايد [listeningTimePerQuestion] لكل سؤال.
  const ListeningSection({
    super.timeLimit,
    required this.parts,
    this.maxPlays = 2,
  });

  @override
  Duration get timeLimit => _timeLimit ?? recordingsTimeLimit;

  /// الوقت المحسوب على طول التسجيلات (بالثواني الكاملة، للأعلى).
  Duration get recordingsTimeLimit {
    var total = Duration.zero;
    for (final p in parts) {
      for (final i in p.items) {
        total +=
            i.estimatedDuration * (p.maxPlays ?? maxPlays) +
            listeningTimePerQuestion * i.questions.length;
      }
    }
    final seconds = (total.inMilliseconds / 1000).ceil();
    return Duration(seconds: seconds);
  }

  final List<ListeningPart> parts;

  /// كم مرة ينجم الطالب يسمع كل تسجيل.
  final int maxPlays;

  @override
  ExamSectionKind get kind => ExamSectionKind.listening;

  @override
  List<ExamQuestion> get questions => [
    for (final p in parts)
      for (final i in p.items) ...i.questions,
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
    this.keepOrder = false,
  });

  final String title;
  final String instruction;
  final List<ReadingText> texts;
  final List<ExamQuestion> questions;

  /// الفراغات مرقّمة في النص: الأسئلة ما تتخلّطش.
  final bool keepOrder;
}

class ReadingSection extends ExamSection {
  const ReadingSection({required super.timeLimit, required this.parts});

  final List<ReadingPart> parts;

  @override
  ExamSectionKind get kind => ExamSectionKind.reading;

  @override
  List<ExamQuestion> get questions => [for (final p in parts) ...p.questions];
}

/// مجموعة أسئلة في القواعد والمفردات، بلا نص ولا بنص فيه فراغات
/// (Sprachbausteine).
class QuestionPart {
  const QuestionPart({
    required this.title,
    required this.instruction,
    required this.questions,
    this.texts = const [],
    this.keepOrder = false,
  });

  final String title;
  final String instruction;
  final List<ExamQuestion> questions;
  final List<ReadingText> texts;
  final bool keepOrder;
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
    this.fields = const [],
    this.model,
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

  /// استمارة: خانات يتثبّت منها التطبيق (بلا نص حرّ).
  final List<TextQuestion> fields;

  /// نص نموذجي، يتعرض مع النتيجة.
  final String? model;
}

/// الكتابة: تتحفظ وما تتصحّحش؛ النموذج يظهر مع النتيجة.
class WritingSection extends ExamSection {
  const WritingSection({required super.timeLimit, required this.tasks});

  final List<WritingTask> tasks;

  @override
  ExamSectionKind get kind => ExamSectionKind.writing;
}

/// مهمّة محادثة: الطالب يسجّل جوابو، ومن بعد يشوف النموذج وقائمة التثبّت.
class SpeakingTask {
  const SpeakingTask({
    required this.id,
    required this.title,
    required this.instruction,
    required this.prompt,
    this.points = const [],
    this.phrases = const [],
    required this.model,
    required this.checklist,
    required this.answerTime,
  });

  final String id;
  final String title;

  /// شرح المطلوب بلغة الشرح.
  final String instruction;

  /// المهمّة بالألماني، ونقاطها (ولا البطاقات).
  final String prompt;
  final List<String> points;

  /// جمل تعاون.
  final List<String> phrases;

  /// الجواب النموذجي: متكلّم واحد ولا زوز.
  final List<ListeningLine> model;

  /// أسئلة يتثبّت بيها الطالب من جوابو.
  final List<String> checklist;

  /// أطول تسجيل.
  final Duration answerTime;
}

/// المحادثة: تسجيل على الهاتف برك، بلا تصحيح آلي.
class SpeakingSection extends ExamSection {
  const SpeakingSection({required super.timeLimit, required this.tasks});

  final List<SpeakingTask> tasks;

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

  /// العنوان بلغة الشرح في `ModelLabels.examTitle` (بعلامات [[ ]]
  /// للمقاطع اللاتينية، يتعرض بـ MixedText).

  /// النسبة الدنيا في المجموع (0 = ما فماش شرط على المجموع).
  int get minTotalPercent => 0;

  /// النسبة الدنيا في كل قسم يتصحّح (0 = ما فماش شرط على الأقسام).
  int get minSectionPercent => examPassPercent;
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
}

/// عدد الامتحانات الشاملة في آخر كل مستوى.
const levelExamsPerLevel = 10;

/// النسبة الدنيا في مجموع كل امتحان شامل (زيادة على [examPassPercent]% في
/// كل قسم): تحتها المحاولة راسبة.
const levelExamPassPercent = 70;

/// المعدّل الأدنى في الامتحانات الشاملة باش المستوى ينجح.
const levelAveragePercent = 80;

/// امتحان شامل لمستوى (رقم [number] من [levelExamsPerLevel]): يتفتح بعد
/// دروس المستوى. الامتحان ينجح بـ [levelExamPassPercent]% في المجموع و
/// [examPassPercent]% في كل قسم. المستوى ينجح بمعدّل [levelAveragePercent]%
/// وما فماش امتحان راسب.
class LevelExam extends Exam {
  const LevelExam({
    required super.id,
    required this.levelCode,
    required this.number,
    required super.sections,
  });

  final String levelCode;
  final int number;

  @override
  int get minTotalPercent => levelExamPassPercent;
}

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

  bool get passed => reaches(examPassPercent);

  bool reaches(int minPercent) => score * 100 >= minPercent * max;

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

/// نقاط درس واحد في امتحان شامل.
class LessonScore {
  const LessonScore(this.correct, this.total);

  final int correct;
  final int total;

  LessonScore operator +(LessonScore other) =>
      LessonScore(correct + other.correct, total + other.total);
}

/// نتيجة محاولة: نقاط الأقسام اللي تتصحّح.
class ExamResult {
  const ExamResult({
    required this.scores,
    required this.finishedAt,
    this.minTotalPercent = 0,
    this.minSectionPercent = examPassPercent,
    this.weakLessonIds = const [],
    this.lessonScores = const {},
  });

  final List<SectionScore> scores;
  final DateTime finishedAt;

  /// شروط النجاح وقت المحاولة (من [Exam]).
  final int minTotalPercent;
  final int minSectionPercent;

  /// الدروس اللي غلط الطالب في أسئلتها (بلا تكرار).
  final List<String> weakLessonIds;

  /// النقاط حسب الدرس (في الامتحان الشامل).
  final Map<String, LessonScore> lessonScores;

  int get total => scores.fold(0, (sum, s) => sum + s.score);
  int get max => scores.fold(0, (sum, s) => sum + s.max);

  /// بالتقريب للأسفل: 69.9% تتعرض 69% وما تنجحش.
  int get percent => max == 0 ? 0 : total * 100 ~/ max;

  /// النجاح: [minSectionPercent]% على الأقل في كل قسم، و[minTotalPercent]%
  /// في المجموع.
  bool get passed =>
      scores.isNotEmpty &&
      scores.every((s) => s.reaches(minSectionPercent)) &&
      total * 100 >= minTotalPercent * max;

  /// أحسن من [other]: النجاح يغلب الرسوب، ومن بعد النسبة الأعلى.
  bool isBetterThan(ExamResult other) =>
      passed != other.passed ? passed : percent > other.percent;

  Map<String, Object> toJson() => {
    'scores': [for (final s in scores) s.toJson()],
    'finishedAt': finishedAt.toIso8601String(),
    'minTotalPercent': minTotalPercent,
    'minSectionPercent': minSectionPercent,
    'weakLessonIds': weakLessonIds,
    'lessonScores': {
      for (final e in lessonScores.entries)
        e.key: [e.value.correct, e.value.total],
    },
  };

  static ExamResult fromJson(Map<String, Object?> json) => ExamResult(
    scores: [
      for (final s in json['scores']! as List)
        SectionScore.fromJson((s as Map).cast<String, Object?>()),
    ],
    finishedAt: DateTime.parse(json['finishedAt']! as String),
    minTotalPercent: (json['minTotalPercent'] as int?) ?? 0,
    // النتائج القديمة كانت ديما بشرط 60% في كل قسم.
    minSectionPercent: (json['minSectionPercent'] as int?) ?? examPassPercent,
    weakLessonIds: [
      for (final id in (json['weakLessonIds'] as List?) ?? const []) '$id',
    ],
    lessonScores: {
      for (final e in ((json['lessonScores'] as Map?) ?? const {}).entries)
        '${e.key}': LessonScore(
          (e.value as List)[0] as int,
          (e.value as List)[1] as int,
        ),
    },
  );
}

/// تقييم محاولة في امتحان شامل.
enum LevelExamGuidance {
  /// 90% وأكثر.
  excellent,

  /// من 80 إلى 89%.
  passed,

  /// من 70 إلى 79%: تتحسب، لكنها تحت المعدّل المطلوب.
  acceptable,

  /// تحت 70%: محاولة راسبة.
  failed;

  static LevelExamGuidance of(ExamResult result) {
    if (!result.passed) return failed;
    if (result.percent >= 90) return excellent;
    if (result.percent >= levelAveragePercent) return passed;
    return acceptable;
  }
}

/// المحاولات في امتحان شامل، بقاعدة الـ 3 محاولات: كي يطيح 3 مرات، يرجع
/// للدروس الضعيفة ([reviewLessonIds]) برك، وكي يكمّلهم ترجعلو 3 محاولات.
class LevelExamAttempts {
  const LevelExamAttempts({
    this.failures = 0,
    this.failedScores = const {},
    this.reviewLessonIds = const [],
  });

  /// المحاولات الراسبة في الدورة الحالية.
  final int failures;

  /// نقاط الدروس في المحاولات الراسبة متاع الدورة، مجموعين.
  final Map<String, LessonScore> failedScores;

  /// الدروس اللي لازم يعاودهم قبل ما ترجعلو المحاولات.
  final List<String> reviewLessonIds;

  /// الدرس «ضعيف» كان نسبتو في المحاولات الراسبة تحت هذا.
  static const weakLessonPercent = 70;

  int get attemptsLeft =>
      failures >= maxExamAttempts ? 0 : maxExamAttempts - failures;

  LevelExamAttempts afterFailure(ExamResult result) {
    final scores = {...failedScores};
    result.lessonScores.forEach((id, s) {
      scores[id] = (scores[id] ?? const LessonScore(0, 0)) + s;
    });
    final f = failures + 1;
    if (f < maxExamAttempts) {
      return LevelExamAttempts(failures: f, failedScores: scores);
    }
    var weak = [
      for (final e in scores.entries)
        if (e.value.correct * 100 < weakLessonPercent * e.value.total) e.key,
    ];
    if (weak.isEmpty) weak = result.weakLessonIds;
    return LevelExamAttempts(
      failures: f,
      failedScores: scores,
      reviewLessonIds: weak,
    );
  }

  Map<String, Object> toJson() => {
    'failures': failures,
    'failedScores': {
      for (final e in failedScores.entries)
        e.key: [e.value.correct, e.value.total],
    },
    'reviewLessonIds': reviewLessonIds,
  };

  static LevelExamAttempts fromJson(Map<String, Object?> json) =>
      LevelExamAttempts(
        failures: (json['failures'] as int?) ?? 0,
        failedScores: {
          for (final e in ((json['failedScores'] as Map?) ?? const {}).entries)
            '${e.key}': LessonScore(
              (e.value as List)[0] as int,
              (e.value as List)[1] as int,
            ),
        },
        reviewLessonIds: [
          for (final id in (json['reviewLessonIds'] as List?) ?? const [])
            '$id',
        ],
      );
}

/// عدد المحاولات في كل امتحان شامل.
const maxExamAttempts = 3;

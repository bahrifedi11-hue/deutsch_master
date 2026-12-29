import '../data/course.dart';
import '../models/conversation.dart';
import '../models/exam.dart';
import '../models/exercise.dart';
import '../models/lesson.dart';
import '../models/listening.dart';
import '../models/reading.dart';
import '../models/word.dart';
import '../models/writing.dart';

/// تحويل نص من المحتوى: [key] مفتاحو الثابت و[text] النص بلغة المصدر.
typedef ContentText = String Function(String key, String text);

final _arabic = RegExp('[\u0600-\u06FF←]');

/// النص [text] بلغة المصدر (فيه حرف عربي): الألماني ما يتترجمش. السهم «←»
/// كذلك من المصدر: يمشي مع اتجاه العربية، وفي الفرنسية والإنجليزية يلزمو «→».
bool isSourceText(String text) => _arabic.hasMatch(text);

/// يمرّ على المحتوى ويبني نسخة منو، كل نص بلغة المصدر يتعدّى على [text]
/// بمفتاحو. نفس المرور يجمع النصوص للمترجم (`courseStrings`) ويعوّضها
/// بالترجمة (`ContentLocalizer`)، فالمفاتيح ديما نفسها:
///
/// - `<lessonId>/title`، `<lessonId>/sections/<i>/title|body`،
///   `<lessonId>/sections/<i>/phrases/<j>/translation|hint`،
///   `<lessonId>/examples/<j>/translation|hint`
/// - `<lessonId>/exercises|quiz|support/<i>/<field>` (نفس مفاتيح الدفتر،
///   `exercise_key.dart`)؛ الخيارات `answer` و`distractors/<j>`
/// - `word/<Word.key>/meaning|exampleTranslation`
/// - `<readingId>/titleTranslation`
/// - `<examId>/<section>/<part>/title|instruction`،
///   `<examId>/<section>/<part>/<questionId>/question|options/<j>|statement`،
///   `<examId>/writing/<taskId>/title|instruction|prompt|points/<j>`،
///   `<examId>/speaking/<taskId>/title|instruction|checklist/<j>`
/// - `level/<code>/title|description`
/// - `<topicId>/title`،
///   `<topicId>/<level>/dialogue|phrases|questions/<i>/translation` (المحادثة)
/// - `<unitId>/title|lines/<i>/translation|questions/<i>/explanation` (الاستماع)
/// - `<partId>/opening|body|closing/<i>/translation`، `<partId>/checklist/<i>`،
///   و`<taskId>/title|situation|points/<i>/…` (الكتابة، [writingUnit])
///
/// المسار بالرقم: تمرين جديد يتزاد في آخر القائمة، كيف مفاتيح الدفتر.
class ContentWalker {
  const ContentWalker(this.text, {this.onSkipped});

  final ContentText text;

  /// حقل ما فيهش نص بلغة المصدر (ألماني ولا رقم)، فما يتترجمش. للفحص برك
  /// (تقرير تغطية الترجمة).
  final void Function(String key, String text)? onSkipped;

  String _s(String key, String value) {
    if (isSourceText(value)) return text(key, value);
    onSkipped?.call(key, value);
    return value;
  }

  String? _o(String key, String? value) =>
      value == null ? null : _s(key, value);

  List<String> _l(String prefix, List<String> values) => [
    for (var i = 0; i < values.length; i++) _s('$prefix/$i', values[i]),
  ];

  // ── المستويات والدروس ────────────────────────────────────────────────

  LevelDefinition level(LevelDefinition l) => LevelDefinition(
    code: l.code,
    title: _s('level/${l.code}/title', l.title),
    description: _s('level/${l.code}/description', l.description),
    targetWeeks: l.targetWeeks,
    wordTarget: l.wordTarget,
    lessons: [for (final x in l.lessons) lesson(x)],
    levelExams: [for (final e in l.levelExams) levelExam(e)],
    readings: [for (final r in l.readings) reading(r)],
  );

  Lesson lesson(Lesson l) {
    final id = l.id;
    List<Exercise> group(String name, List<Exercise> items) => [
      for (final (i, e) in items.indexed) exercise('$id/$name/$i', e),
    ];
    return Lesson(
      id: id,
      levelCode: l.levelCode,
      title: _s('$id/title', l.title),
      titleGerman: l.titleGerman,
      sections: [
        for (final (i, s) in l.sections.indexed)
          ExplanationSection(
            title: _s('$id/sections/$i/title', s.title),
            body: _s('$id/sections/$i/body', s.body),
            phrases: _phrases('$id/sections/$i/phrases', s.phrases),
          ),
      ],
      examples: _phrases('$id/examples', l.examples),
      exercises: group('exercises', l.exercises),
      quiz: group('quiz', l.quiz),
      support: group('support', l.support),
      words: [for (final w in l.words) word(w)],
    );
  }

  List<Phrase> _phrases(String prefix, List<Phrase> phrases) => [
    for (final (i, p) in phrases.indexed)
      Phrase(
        p.german,
        _s('$prefix/$i/translation', p.translation),
        hint: _o('$prefix/$i/hint', p.hint),
      ),
  ];

  Exercise exercise(String key, Exercise e) {
    final explanation = _o('$key/explanation', e.explanation);
    return switch (e) {
      MultipleChoiceExercise() => MultipleChoiceExercise(
        prompt: _s('$key/prompt', e.prompt),
        german: e.german,
        answer: _s('$key/answer', e.answer),
        distractors: _l('$key/distractors', e.distractors),
        optionsAreGerman: e.optionsAreGerman,
        explanation: explanation,
        topic: e.topic,
      ),
      FillBlankExercise() => FillBlankExercise(
        sentence: e.sentence,
        translation: _s('$key/translation', e.translation),
        answer: _s('$key/answer', e.answer),
        distractors: _l('$key/distractors', e.distractors),
        explanation: explanation,
        topic: e.topic,
      ),
      WordOrderExercise() => WordOrderExercise(
        sentence: e.sentence,
        alsoCorrect: e.alsoCorrect,
        translation: _s('$key/translation', e.translation),
        explanation: explanation,
        topic: e.topic,
      ),
      TypingExercise() => TypingExercise(
        prompt: _s('$key/prompt', e.prompt),
        answer: e.answer,
        explanation: explanation,
        topic: e.topic,
      ),
      ListeningExercise() => ListeningExercise(
        audio: e.audio,
        prompt: _s('$key/prompt', e.prompt),
        answer: _s('$key/answer', e.answer),
        distractors: _l('$key/distractors', e.distractors),
        explanation: explanation,
        topic: e.topic,
      ),
    };
  }

  Word word(Word w) => w.withTranslation(
    meaning: _s('word/${w.key}/meaning', w.meaning),
    exampleTranslation: _s(
      'word/${w.key}/exampleTranslation',
      w.exampleTranslation,
    ),
  );

  ReadingPassage reading(ReadingPassage r) => ReadingPassage(
    id: r.id,
    levelCode: r.levelCode,
    afterLessonId: r.afterLessonId,
    title: r.title,
    titleTranslation: _s('${r.id}/titleTranslation', r.titleTranslation),
    text: r.text,
    questions: r.questions,
  );

  // ── المحادثة ─────────────────────────────────────────────────────────

  ConversationTopic conversation(ConversationTopic t) => ConversationTopic(
    id: t.id,
    titleGerman: t.titleGerman,
    title: _s('${t.id}/title', t.title),
    units: [
      for (final u in t.units)
        _conversationUnit('${t.id}/${u.levelCode.toLowerCase()}', u),
    ],
  );

  ConversationUnit _conversationUnit(String key, ConversationUnit u) =>
      ConversationUnit(
        levelCode: u.levelCode,
        dialogue: [
          for (final (i, d) in u.dialogue.indexed)
            DialogueLine(
              d.speaker,
              d.german,
              _s('$key/dialogue/$i/translation', d.translation),
            ),
        ],
        phrases: _phrases('$key/phrases', u.phrases),
        questions: _phrases('$key/questions', u.questions),
      );

  // ── الاستماع ─────────────────────────────────────────────────────────

  ListeningUnit listeningUnit(ListeningUnit u) => ListeningUnit(
    id: u.id,
    levelCode: u.levelCode,
    kind: u.kind,
    plays: u.plays,
    titleGerman: u.titleGerman,
    title: _s('${u.id}/title', u.title),
    lines: [
      for (final (i, l) in u.lines.indexed)
        DialogueLine(
          l.speaker,
          l.german,
          _s('${u.id}/lines/$i/translation', l.translation),
        ),
    ],
    questions: [
      for (final (i, q) in u.questions.indexed)
        q.withExplanation(
          _s('${u.id}/questions/$i/explanation', q.explanation),
        ),
    ],
  );

  // ── الكتابة ──────────────────────────────────────────────────────────

  /// الجزء بلا مهامو: كل مهمّة وحدها بـ[writingUnit].
  WritingPart writingPart(WritingPart p, {required List<WritingUnit> units}) =>
      WritingPart(
        id: p.id,
        levelCode: p.levelCode,
        number: p.number,
        kind: p.kind,
        minWords: p.minWords,
        maxWords: p.maxWords,
        minutes: p.minutes,
        opening: _phrases('${p.id}/opening', p.opening),
        body: _phrases('${p.id}/body', p.body),
        closing: _phrases('${p.id}/closing', p.closing),
        checklist: _l('${p.id}/checklist', p.checklist),
        orderRule: _o('${p.id}/orderRule', p.orderRule),
        units: units,
      );

  WritingUnit writingUnit(WritingUnit u) {
    final id = u.id;
    return WritingUnit(
      id: id,
      titleGerman: u.titleGerman,
      title: _s('$id/title', u.title),
      situation: Phrase(
        u.situation.german,
        _s('$id/situation', u.situation.translation),
      ),
      quote: u.quote,
      points: _phrases('$id/points', u.points),
      model: u.model,
      modelTranslation: _o('$id/modelTranslation', u.modelTranslation),
      fields: [
        for (final (i, f) in u.fields.indexed)
          WritingField(
            f.label,
            _s('$id/fields/$i/label', f.translation),
            given: f.given,
            answers: f.answers,
            explanation: _o('$id/fields/$i/explanation', f.explanation),
          ),
      ],
      choices: [
        for (final (i, c) in u.choices.indexed)
          exercise('$id/choices/$i', c) as MultipleChoiceExercise,
      ],
      message: u.message,
      gaps: [
        for (final (i, g) in u.gaps.indexed)
          WritingGap(
            answer: g.answer,
            distractors: g.distractors,
            explanation: _s('$id/gaps/$i/explanation', g.explanation),
          ),
      ],
    );
  }

  // ── الامتحانات ───────────────────────────────────────────────────────

  LevelExam levelExam(LevelExam e) => LevelExam(
    id: e.id,
    levelCode: e.levelCode,
    number: e.number,
    sections: _sections(e),
  );

  PracticeExam practiceExam(PracticeExam e) => PracticeExam(
    id: e.id,
    format: e.format,
    levelCode: e.levelCode,
    number: e.number,
    sections: _sections(e),
  );

  Exam exam(Exam e) => switch (e) {
    LevelExam() => levelExam(e),
    PracticeExam() => practiceExam(e),
  };

  List<ExamSection> _sections(Exam exam) => [
    for (final s in exam.sections) _section('${exam.id}/${s.kind.name}', s),
  ];

  ExamQuestion _question(String key, ExamQuestion q) => switch (q) {
    ChoiceQuestion() => ChoiceQuestion(
      id: q.id,
      lessonId: q.lessonId,
      question: _s('$key/${q.id}/question', q.question),
      options: _l('$key/${q.id}/options', q.options),
      answer: q.answer,
      fixedOrder: q.fixedOrder,
    ),
    LetterQuestion() => LetterQuestion(
      id: q.id,
      question: _s('$key/${q.id}/question', q.question),
      letters: q.letters,
      answer: q.answer,
    ),
    TextQuestion() => TextQuestion(
      id: q.id,
      question: _s('$key/${q.id}/question', q.question),
      accepted: q.accepted,
    ),
    TrueFalseQuestion() => TrueFalseQuestion(
      id: q.id,
      lessonId: q.lessonId,
      statement: _s('$key/${q.id}/statement', q.statement),
      answer: q.answer,
    ),
  };

  ExamSection _section(String key, ExamSection s) => switch (s) {
    GrammarSection(:final parts) => GrammarSection(
      timeLimit: s.fixedTimeLimit,
      parts: [
        for (final (i, p) in parts.indexed)
          QuestionPart(
            title: _s('$key/$i/title', p.title),
            instruction: _s('$key/$i/instruction', p.instruction),
            texts: p.texts,
            keepOrder: p.keepOrder,
            questions: [for (final q in p.questions) _question('$key/$i', q)],
          ),
      ],
    ),
    ReadingSection(:final parts) => ReadingSection(
      timeLimit: s.fixedTimeLimit,
      parts: [
        for (final (i, p) in parts.indexed)
          ReadingPart(
            title: _s('$key/$i/title', p.title),
            instruction: _s('$key/$i/instruction', p.instruction),
            texts: p.texts,
            keepOrder: p.keepOrder,
            questions: [for (final q in p.questions) _question('$key/$i', q)],
          ),
      ],
    ),
    ListeningSection(:final parts) => ListeningSection(
      timeLimit: s.fixedTimeLimit,
      maxPlays: s.maxPlays,
      parts: [
        for (final (i, p) in parts.indexed)
          ListeningPart(
            title: _s('$key/$i/title', p.title),
            instruction: _s('$key/$i/instruction', p.instruction),
            texts: p.texts,
            maxPlays: p.maxPlays,
            items: [
              for (final item in p.items)
                ListeningItem(
                  lines: item.lines,
                  question: _question('$key/$i', item.question),
                  more: [for (final q in item.more) _question('$key/$i', q)],
                ),
            ],
          ),
      ],
    ),
    WritingSection(:final tasks) => WritingSection(
      timeLimit: s.fixedTimeLimit,
      tasks: [
        for (final t in tasks)
          WritingTask(
            id: t.id,
            title: _s('$key/${t.id}/title', t.title),
            instruction: _s('$key/${t.id}/instruction', t.instruction),
            prompt: _s('$key/${t.id}/prompt', t.prompt),
            points: _l('$key/${t.id}/points', t.points),
            targetWords: t.targetWords,
            fields: [
              for (final f in t.fields)
                _question('$key/${t.id}', f) as TextQuestion,
            ],
            model: t.model,
          ),
      ],
    ),
    SpeakingSection(:final tasks) => SpeakingSection(
      timeLimit: s.fixedTimeLimit,
      tasks: [
        for (final t in tasks)
          SpeakingTask(
            id: t.id,
            title: _s('$key/${t.id}/title', t.title),
            instruction: _s('$key/${t.id}/instruction', t.instruction),
            prompt: t.prompt,
            points: t.points,
            phrases: t.phrases,
            model: t.model,
            checklist: _l('$key/${t.id}/checklist', t.checklist),
            answerTime: t.answerTime,
          ),
      ],
    ),
  };
}

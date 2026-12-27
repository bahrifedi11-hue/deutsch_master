import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_indirect_questions.dart';

const a2IndirectQuestions = Lesson(
  id: 'a2-21-indirect-questions',
  levelCode: 'A2',
  title: 'الأسئلة غير المباشرة',
  titleGerman: 'Indirekte Fragen',
  sections: [
    ExplanationSection(
      title: 'سؤال بأداة استفهام',
      body:
          'نبدأ بعبارة مثل [[Können Sie mir sagen, …]] أو '
          '[[Wissen Sie, …]]، ثمّ أداة الاستفهام، والفعل في الآخر:\n'
          '[[Wann beginnt der Kurs?]] ← '
          '[[Können Sie mir sagen, wann der Kurs beginnt?]]',
    ),
    ExplanationSection(
      title: 'سؤال نعم/لا: ob',
      body: 'إذا لم تكن في السؤال أداة استفهام نستعمل [[ob]] (هل):',
      phrases: [
        Phrase('Ist das Büro heute geöffnet?', 'هل المكتب مفتوح اليوم؟'),
        Phrase(
          'Ich weiß nicht, ob das Büro heute geöffnet ist.',
          'لا أعرف هل المكتب مفتوح اليوم.',
        ),
        Phrase(
          'Wissen Sie, ob der Zug pünktlich ist?',
          'هل تعرف إن كان القطار في موعده؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'طريقة مهذّبة',
      body:
          'السؤال غير المباشر أكثر تهذيباً، ويُستعمل كثيراً في الهاتف '
          'والمكاتب:\n'
          '[[Wo ist die Toilette?]] ← '
          '[[Entschuldigung, wissen Sie, wo die Toilette ist?]]',
    ),
  ],
  examples: [
    Phrase(
      'Können Sie mir sagen, wie viel das Ticket kostet?',
      'هل يمكنك أن تقول لي كم ثمن التذكرة؟',
    ),
    Phrase(
      'Ich möchte wissen, wer für meinen Vertrag zuständig ist.',
      'أريد أن أعرف من المسؤول عن عقدي.',
    ),
    Phrase(
      'Wissen Sie, ob die Hotline am Sonntag erreichbar ist?',
      'هل تعرف إن كان خطّ الخدمة متاحاً يوم الأحد؟',
    ),
    Phrase(
      'Mir ist unklar, warum die Rechnung so hoch ist.',
      'ليس واضحاً لي لماذا الفاتورة مرتفعة هكذا.',
    ),
    Phrase('Ich frage nach, wann mein Paket ankommt.', 'أستفسر متى يصل طردي.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Können Sie mir sagen, wann der Laden ___?',
      translation: 'هل يمكنك أن تقول لي متى يفتح المتجر؟',
      answer: 'öffnet',
      distractors: ['öffnen', 'geöffnet'],
      explanation: 'في السؤال غير المباشر الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich weiß nicht, ___ er heute kommt.]]',
      answer: 'ob',
      distractors: ['dass', 'wenn'],
      optionsAreGerman: true,
      explanation: 'سؤال نعم/لا ([[Kommt er heute?]]) يصير بـ[[ob]].',
    ),
    FillBlankExercise(
      sentence: 'Wissen Sie, wo die Haltestelle ___?',
      translation: 'هل تعرف أين المحطّة؟',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      explanation: '[[wo die Haltestelle ist]]: الفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Können Sie mir sagen, wie spät es ist?',
      translation: 'هل يمكنك أن تقول لي كم الساعة؟',
      explanation:
          'في السؤال غير المباشر يذهب الفعل المصرَّف إلى الآخر: [[wie spät es '
          'ist]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich möchte wissen, ___ das Formular kostenlos ist.]]',
      answer: 'ob',
      explanation: 'لا أداة استفهام، إذن [[ob]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wissen Sie, wann der Bus kommt?',
      distractors: [
        'Wissen Sie, wann kommt der Bus?',
        'Wissen Sie, ob wann der Bus kommt?',
      ],
      optionsAreGerman: true,
      topic: 'w-question',
    ),
    FillBlankExercise(
      sentence: 'Können Sie mir sagen, wer hier zuständig ___?',
      translation: 'هل يمكنك أن تقول لي من المسؤول هنا؟',
      answer: 'ist',
      distractors: ['sind', 'bin'],
      topic: 'w-question',
    ),
    FillBlankExercise(
      sentence: 'Ich weiß nicht, ___ die Bank heute offen ist.',
      translation: 'لا أعرف هل البنك مفتوح اليوم.',
      answer: 'ob',
      distractors: ['wann', 'dass'],
      topic: 'ob',
    ),
    WordOrderExercise(
      sentence: 'Wissen Sie, ob der Zug Verspätung hat?',
      translation: 'هل تعرف إن كان القطار متأخّراً؟',
      topic: 'ob',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte wissen, wie viel der Kurs ___.',
      translation: 'أريد أن أعرف كم تكلفة الدورة.',
      answer: 'kostet',
      distractors: ['kosten', 'gekostet'],
      topic: 'w-question',
    ),
  ],
  support: [
    // ── أداة الاستفهام ──
    FillBlankExercise(
      sentence: 'Können Sie mir sagen, wo ich das Formular ___?',
      translation: 'هل يمكنك أن تقول لي أين أجد الاستمارة؟',
      answer: 'finde',
      distractors: ['finden', 'findet'],
      topic: 'w-question',
      explanation: '[[wo ich … finde]]: الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يحدث للفعل في السؤال غير المباشر؟',
      answer: 'يذهب إلى آخر الجملة',
      distractors: ['يبقى بعد أداة الاستفهام', 'يأتي في البداية'],
      topic: 'w-question',
      explanation: '[[Wann kommt er?]] ← [[…, wann er kommt.]]',
    ),
    FillBlankExercise(
      sentence: 'Wissen Sie, warum die Hotline besetzt ___?',
      translation: 'هل تعرف لماذا خطّ الخدمة مشغول؟',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'w-question',
      explanation:
          'في السؤال غير المباشر يذهب الفعل المصرَّف إلى الآخر: [[warum die '
          'Hotline besetzt ist]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل: [[Ich frage, wann der Techniker ___.]] (kommen)',
      answer: 'kommt',
      topic: 'w-question',
      explanation:
          'في السؤال غير المباشر يذهب الفعل المصرَّف إلى الآخر: [[wann der '
          'Techniker kommt]].',
    ),
    WordOrderExercise(
      sentence: 'Ich weiß nicht, wo mein Schlüssel ist.',
      translation: 'لا أعرف أين مفتاحي.',
      topic: 'w-question',
      explanation:
          'في السؤال غير المباشر يذهب الفعل المصرَّف إلى الآخر: [[wo mein '
          'Schlüssel ist]].',
    ),
    FillBlankExercise(
      sentence: 'Sagen Sie mir bitte, wie ich zum Bahnhof ___.',
      translation: 'قل لي من فضلك كيف أصل إلى المحطّة.',
      answer: 'komme',
      distractors: ['kommen', 'kommt'],
      topic: 'w-question',
      explanation:
          'في السؤال غير المباشر يذهب الفعل المصرَّف إلى الآخر: [[wie ich … '
          'komme]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Können Sie mir sagen, was das kostet?',
      distractors: [
        'Können Sie mir sagen, was kostet das?',
        'Können Sie mir sagen, ob was das kostet?',
      ],
      optionsAreGerman: true,
      topic: 'w-question',
      explanation: '[[was das kostet]]: الفعل في الآخر.',
    ),
    // ── ob ──
    FillBlankExercise(
      sentence: 'Wissen Sie, ___ hier ein Geldautomat ist?',
      translation: 'هل تعرف إن كان هنا صرّاف آلي؟',
      answer: 'ob',
      distractors: ['wo', 'dass'],
      topic: 'ob',
      explanation: 'سؤال نعم/لا: [[ob]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[ob]]؟',
      answer: 'في سؤال جوابه نعم أو لا',
      distractors: ['مع أداة الاستفهام', 'للسبب'],
      topic: 'ob',
      explanation: '[[Ist er da?]] ← [[…, ob er da ist.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich frage nach, ob mein Paket schon da ___.',
      translation: 'أستفسر هل وصل طردي.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'ob',
      explanation:
          'سؤال بلا أداة استفهام (نعم أو لا) يصير بـ[[ob]]، والفعل في الآخر: '
          '[[ob mein Paket schon da ist]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Können Sie mir sagen, ___ ich hier parken darf?]]',
      answer: 'ob',
      topic: 'ob',
      explanation: '[[Darf ich hier parken?]] سؤال نعم/لا: [[ob]].',
    ),
    WordOrderExercise(
      sentence: 'Ich weiß nicht, ob ich morgen Zeit habe.',
      translation: 'لا أعرف هل عندي وقت غداً.',
      topic: 'ob',
      explanation:
          'سؤال بلا أداة استفهام (نعم أو لا) يصير بـ[[ob]]، والفعل في الآخر: '
          '[[ob ich … habe]].',
    ),
    FillBlankExercise(
      sentence: 'Wissen Sie, ob der Kurs heute ___?',
      translation: 'هل تعرف إن كانت الدورة ستنعقد اليوم؟',
      answer: 'stattfindet',
      distractors: ['findet statt', 'stattfinden'],
      topic: 'ob',
      explanation: 'الفعل المنفصل يتّصل في الآخر: [[stattfindet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich bin nicht sicher, ___]]',
      answer: 'ob das stimmt.',
      distractors: ['ob stimmt das.', 'stimmt das.'],
      optionsAreGerman: true,
      topic: 'ob',
      explanation:
          'سؤال بلا أداة استفهام (نعم أو لا) يصير بـ[[ob]]، والفعل في الآخر: '
          '[[ob das stimmt]].',
    ),
    FillBlankExercise(
      sentence: 'Er möchte wissen, ___ du mitkommst.',
      translation: 'يريد أن يعرف هل تأتي معنا.',
      answer: 'ob',
      distractors: ['dass', 'wenn'],
      topic: 'ob',
      explanation:
          'سؤال بلا أداة استفهام (نعم أو لا) يصير بـ[[ob]]، والفعل في الآخر: '
          '[[ob du mitkommst]].',
    ),
  ],
  words: a2IndirectQuestionsWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_doctor.dart';

const a1Doctor = Lesson(
  id: 'a1-27-doctor',
  levelCode: 'A1',
  title: 'عند الطبيب',
  titleGerman: 'Beim Arzt',
  sections: [
    ExplanationSection(
      title: 'ما الذي يؤلمك؟',
      body:
          'نقول الألم بطريقتين:\n'
          '1. [[Ich habe …]]: [[Ich habe Kopfschmerzen.]] · [[Ich habe Fieber.]] · '
          '[[Ich habe eine Erkältung.]]\n'
          '2. [[wehtun]] (فعل منفصل): [[Mein Bauch tut weh.]]\n'
          'مع الجمع: [[Meine Füße tun weh.]]',
      phrases: [
        Phrase('Mein Hals tut weh.', 'حلقي يؤلمني.'),
        Phrase('Meine Augen tun weh.', 'عيناي تؤلمانني.'),
        Phrase('Ich habe Husten und Schnupfen.', 'عندي سعال ورشح.'),
      ],
    ),
    ExplanationSection(
      title: 'أسئلة الطبيب',
      body: 'هذا ما يقوله الطبيب عادةً:',
      phrases: [
        Phrase('Was fehlt Ihnen?', 'ممّ تشكو؟'),
        Phrase('Wo tut es weh?', 'أين يؤلمك؟'),
        Phrase('Seit wann haben Sie Fieber?', 'منذ متى عندك حمّى؟'),
        Phrase('Seit drei Tagen.', 'منذ ثلاثة أيام.'),
      ],
    ),
    ExplanationSection(
      title: 'النصيحة: sollen والأمر',
      body:
          'الطبيب ينصح بالأمر: [[Nehmen Sie die Tabletten dreimal täglich.]]\n'
          'وتنقل كلامه بـ[[sollen]]: [[Ich soll im Bett bleiben.]] '
          '[[Sie sollen viel trinken.]]',
    ),
    ExplanationSection(
      title: 'الإبلاغ عن المرض',
      body:
          'تتّصل بالعمل: [[Ich bin krank. Ich kann heute nicht arbeiten.]] '
          'وتحضر [[die Krankmeldung]].\n'
          'ونقول للمريض: [[Gute Besserung!]]',
    ),
  ],
  examples: [
    Phrase(
      'Was fehlt Ihnen? – Ich habe Bauchschmerzen.',
      'ممّ تشكو؟ – عندي ألم في البطن.',
    ),
    Phrase('Seit wann tut der Rücken weh?', 'منذ متى يؤلمك ظهرك؟'),
    Phrase('Die Ärztin untersucht mich.', 'الطبيبة تفحصني.'),
    Phrase('Sie verschreibt mir ein Medikament.', 'تصف لي دواءً.'),
    Phrase(
      'Ich soll zwei Tage zu Hause bleiben.',
      'يجب أن أبقى يومين في البيت (قال الطبيب).',
    ),
    Phrase('Ihre Versicherungskarte, bitte.', 'بطاقة تأمينك من فضلك.'),
  ],
  exercises: [
    TypingExercise(
      prompt: 'أكمل: [[Mein Kopf tut ___.]] (رأسي يؤلمني)',
      answer: 'weh',
      explanation: '[[wehtun]] فعل منفصل: [[tut … weh]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Beine ___ weh.',
      translation: 'ساقاي تؤلمانني.',
      answer: 'tun',
      distractors: ['tut', 'tue'],
      explanation: '[[Beine]] جمع، فنقول [[tun]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Was fehlt Ihnen?]]',
      answer: 'ممّ تشكو؟',
      distractors: ['ماذا تريد أن تشتري؟', 'ماذا ينقص في البيت؟'],
      explanation:
          '[[fehlen]] تعني «ينقص»، و[[Ihnen]] تعني «لحضرتك». حرفياً: ماذا '
          'ينقصك؟ أي: ممّ تشكو؟',
    ),
    FillBlankExercise(
      sentence: 'Der Arzt sagt, ich ___ viel Wasser trinken.',
      translation: 'الطبيب يقول إنه يجب أن أشرب ماءً كثيراً.',
      answer: 'soll',
      distractors: ['sollst', 'sollen'],
      explanation: 'ننقل نصيحة الطبيب بـ[[sollen]]: [[ich soll]].',
    ),
    MultipleChoiceExercise(
      prompt: 'صديقك مريض. ماذا تقول له؟',
      answer: 'Gute Besserung!',
      distractors: ['Guten Appetit!', 'Alles klar!'],
      optionsAreGerman: true,
      explanation: '[[Gute Besserung!]] = شفاك الله.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich ___ Kopfschmerzen.',
      translation: 'عندي صداع.',
      answer: 'habe',
      distractors: ['bin', 'tue'],
      topic: 'pain',
    ),
    FillBlankExercise(
      sentence: 'Meine Ohren ___ weh.',
      translation: 'أذناي تؤلمانني.',
      answer: 'tun',
      distractors: ['tut', 'haben'],
      topic: 'pain',
    ),
    MultipleChoiceExercise(
      prompt: 'الطبيب يريد أن يعرف منذ متى أنت مريض. ماذا يسأل؟',
      answer: 'Seit wann sind Sie krank?',
      distractors: ['Wie lange ist die Praxis offen?', 'Wann haben Sie Zeit?'],
      optionsAreGerman: true,
      topic: 'doctor-questions',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ im Bett bleiben.',
      translation: 'يجب أن نبقى في الفراش (قال الطبيب).',
      answer: 'sollen',
      distractors: ['soll', 'sollt'],
      topic: 'advice',
    ),
    WordOrderExercise(
      sentence: 'Nehmen Sie die Tabletten dreimal täglich.',
      translation: 'خذ الأقراص ثلاث مرّات يومياً.',
      topic: 'advice',
    ),
  ],
  support: [
    // ── الألم ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe Fieber.',
      distractors: ['Ich bin Fieber.', 'Mein Fieber tut weh.'],
      optionsAreGerman: true,
      topic: 'pain',
      explanation: '[[Fieber]] مع [[haben]]: [[Ich habe Fieber.]]',
    ),
    FillBlankExercise(
      sentence: 'Mein Bauch ___ weh.',
      translation: 'بطني يؤلمني.',
      answer: 'tut',
      distractors: ['tun', 'tust'],
      topic: 'pain',
      explanation: '[[der Bauch]] مفرد: [[tut … weh]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Füße tun weh.',
      translation: 'قدماي تؤلمانني.',
      topic: 'pain',
      explanation: 'الجمع: [[tun … weh]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Mein Hals tut ___.]]',
      answer: 'weh',
      topic: 'pain',
      explanation:
          '[[wehtun]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر الجملة: '
          '[[tut … weh]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe eine ___. Ich habe Husten und Schnupfen.',
      translation: 'عندي زكام. عندي سعال ورشح.',
      answer: 'Erkältung',
      distractors: ['Praxis', 'Tablette'],
      topic: 'pain',
      explanation: '[[die Erkältung]] = زكام.',
    ),
    // ── أسئلة الطبيب ──
    FillBlankExercise(
      sentence: '___ wann haben Sie Husten?',
      translation: 'منذ متى عندك سعال؟',
      answer: 'Seit',
      distractors: ['Wann', 'Bis'],
      topic: 'doctor-questions',
      explanation: '[[Seit wann …?]] = منذ متى؟',
    ),
    MultipleChoiceExercise(
      prompt: 'الطبيب يسأل: [[Wo tut es weh?]] ماذا تجيب؟',
      answer: 'Hier, am Knie.',
      distractors: ['Seit Montag.', 'Dreimal täglich.'],
      optionsAreGerman: true,
      topic: 'doctor-questions',
      explanation: '[[Wo?]] = أين، فالجواب مكان.',
    ),
    FillBlankExercise(
      sentence: 'Was ___ Ihnen?',
      translation: 'ممّ تشكو؟',
      answer: 'fehlt',
      distractors: ['tut', 'hat'],
      topic: 'doctor-questions',
      explanation:
          'الفاعل هو [[Was]]، ومعه ينتهي الفعل بـ[[-t]]: [[fehlt]]. والشخص '
          'بعد [[fehlen]] في Dativ: [[Ihnen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'الطبيب يسأل: [[Seit wann haben Sie Fieber?]] ماذا تجيب؟',
      answer: 'Seit gestern.',
      distractors: ['Im Bauch.', 'Eine Tablette.'],
      optionsAreGerman: true,
      topic: 'doctor-questions',
      explanation: '[[seit]] + زمن: [[Seit gestern.]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ tut es weh?]] (أين)',
      answer: 'Wo',
      topic: 'doctor-questions',
      explanation: '[[Wo tut es weh?]] = أين يؤلمك؟',
    ),
    // ── النصيحة ──
    FillBlankExercise(
      sentence: 'Du ___ nicht rauchen.',
      translation: 'يجب ألّا تدخّن (قال الطبيب).',
      answer: 'sollst',
      distractors: ['soll', 'sollen'],
      topic: 'advice',
      explanation: '[[sollen]] مع [[du]]: [[sollst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ نصيحة صحيحة من الطبيب؟',
      answer: 'Bleiben Sie zwei Tage im Bett.',
      distractors: [
        'Sie bleiben zwei Tage im Bett?',
        'Bleibst Sie zwei Tage im Bett.',
      ],
      optionsAreGerman: true,
      topic: 'advice',
      explanation: 'الأمر مع [[Sie]]: الفعل أولاً.',
    ),
    FillBlankExercise(
      sentence: 'Er ___ die Tabletten nach dem Essen nehmen.',
      translation: 'يجب أن يأخذ الأقراص بعد الأكل.',
      answer: 'soll',
      distractors: ['sollt', 'sollen'],
      topic: 'advice',
      explanation: '[[er soll]] بلا نهاية.',
    ),
    WordOrderExercise(
      sentence: 'Ich soll viel Tee trinken.',
      translation: 'يجب أن أشرب كثيراً من الشاي.',
      topic: 'advice',
      explanation: '[[soll]] ثانياً، والمصدر [[trinken]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ihr ___ zu Hause bleiben.]] (sollen)',
      answer: 'sollt',
      topic: 'advice',
      explanation: 'مع [[ihr]] ينتهي الفعل بـ[[-t]]: [[ihr sollt]].',
    ),
  ],
  words: a1DoctorWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_perfect_sein.dart';

const a1PerfectSein = Lesson(
  id: 'a1-34-perfect-sein',
  levelCode: 'A1',
  title: 'الماضي التام (3): مع sein',
  titleGerman: 'Perfekt mit sein',
  sections: [
    ExplanationSection(
      title: 'متى sein بدل haben؟',
      body:
          'نستعمل [[sein]] مع:\n'
          '1. أفعال الحركة من مكان إلى مكان: [[Ich bin nach Hause gegangen.]]\n'
          '2. أفعال تغيّر الحال: [[Das Kind ist gewachsen.]]\n'
          '3. وأيضاً: [[bleiben]] و[[passieren]] و[[werden]].\n'
          'كلّ الأفعال الأخرى مع [[haben]].',
      phrases: [
        Phrase('ich bin … gegangen', 'ذهبتُ'),
        Phrase('du bist … gefahren', 'سافرتَ'),
        Phrase('er ist … gekommen', 'جاء'),
        Phrase('wir sind … geflogen', 'سافرنا بالطائرة'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال مهمّة',
      body: 'احفظ اسم المفعول مع [[ist]]:',
      phrases: [
        Phrase('gehen → ist gegangen', 'ذهب'),
        Phrase('fahren → ist gefahren', 'سافر / ذهب بوسيلة'),
        Phrase('kommen → ist gekommen', 'جاء'),
        Phrase('fliegen → ist geflogen', 'طار / سافر بالطائرة'),
        Phrase('aufstehen → ist aufgestanden', 'نهض'),
        Phrase('umziehen → ist umgezogen', 'انتقل'),
        Phrase('bleiben → ist geblieben', 'بقي'),
        Phrase('passieren → ist passiert', 'حدث'),
        Phrase('werden → ist geworden', 'أصبح'),
      ],
    ),
    ExplanationSection(
      title: 'geboren',
      body:
          'الولادة مع [[sein]]: [[Ich bin 2001 in Sfax geboren.]] '
          '[[Wann bist du geboren?]]',
    ),
  ],
  examples: [
    Phrase(
      'Was ist passiert? – Ein Mann ist vom Fahrrad gestürzt.',
      'ماذا حدث؟ – سقط رجل من الدرّاجة.',
    ),
    Phrase(
      'Der Krankenwagen ist sofort gekommen.',
      'جاءت سيارة الإسعاف فوراً.',
    ),
    Phrase(
      'Ich bin heute um sechs Uhr aufgestanden.',
      'نهضت اليوم في السادسة.',
    ),
    Phrase(
      'Wir sind letztes Jahr nach Berlin umgezogen.',
      'انتقلنا إلى برلين السنة الماضية.',
    ),
    Phrase(
      'Sie ist krank geworden und zu Hause geblieben.',
      'مرضت وبقيت في البيت.',
    ),
    Phrase('Wo bist du geboren?', 'أين وُلدت؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ nach Hause gegangen.',
      translation: 'ذهبت إلى البيت.',
      answer: 'bin',
      distractors: ['habe', 'ist'],
      explanation: '[[gehen]] حركة من مكان إلى مكان: [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir sind nach Rom geflogen.',
      distractors: [
        'Wir haben nach Rom geflogen.',
        'Wir sind nach Rom gefliegt.',
      ],
      optionsAreGerman: true,
      explanation: '[[fliegen]] حركة: [[sind … geflogen]].',
    ),
    FillBlankExercise(
      sentence: 'Was ___ passiert?',
      translation: 'ماذا حدث؟',
      answer: 'ist',
      distractors: ['hat', 'sind'],
      explanation: '[[passieren]] مع [[sein]]: [[ist passiert]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ist um sieben Uhr ___.]] (نهض، aufstehen)',
      answer: 'aufgestanden',
      explanation:
          '[[aufstehen]] تغيّر من وضع إلى وضع، فيأخذ [[sein]]. وهو منفصل، '
          'فتأتي [[ge]] في الوسط: [[ist auf-ge-standen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich bin in Tunis geboren.',
      translation: 'وُلدت في تونس.',
      explanation: 'الولادة: [[bin … geboren]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Dieb ___ schnell weggerannt.',
      translation: 'هرب اللصّ بسرعة.',
      answer: 'ist',
      distractors: ['hat', 'war'],
      topic: 'sein-haben',
    ),
    FillBlankExercise(
      sentence: 'Die Feuerwehr ___ die Familie gerettet.',
      translation: 'رجال الإطفاء أنقذوا العائلة.',
      answer: 'hat',
      distractors: ['ist', 'sind'],
      topic: 'sein-haben',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[bleiben]]؟',
      answer: 'geblieben',
      distractors: ['gebleibt', 'gebleiben'],
      optionsAreGerman: true,
      topic: 'participles',
    ),
    FillBlankExercise(
      sentence: 'Das Flugzeug ist um 14 Uhr ___.',
      translation: 'هبطت الطائرة في الثانية بعد الظهر.',
      answer: 'gelandet',
      distractors: ['gelanden', 'landet'],
      topic: 'participles',
    ),
    FillBlankExercise(
      sentence: 'Wann ___ du geboren?',
      translation: 'متى وُلدت؟',
      answer: 'bist',
      distractors: ['hast', 'warst geboren'],
      topic: 'geboren',
    ),
  ],
  support: [
    // ── sein أو haben ──
    FillBlankExercise(
      sentence: 'Wir ___ mit dem Zug gefahren.',
      translation: 'سافرنا بالقطار.',
      answer: 'sind',
      distractors: ['haben', 'seid'],
      topic: 'sein-haben',
      explanation: '[[fahren]] حركة: [[wir sind]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ einen Unfall gesehen.',
      translation: 'رأيت حادثاً.',
      answer: 'habe',
      distractors: ['bin', 'hat'],
      topic: 'sein-haben',
      explanation: '[[sehen]] ليس حركة: [[haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأخذ [[sein]] في الماضي التام؟',
      answer: 'kommen',
      distractors: ['essen', 'kaufen'],
      optionsAreGerman: true,
      topic: 'sein-haben',
      explanation: '[[kommen]] حركة: [[ist gekommen]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ krank geworden.',
      translation: 'مرضت (أصبحت مريضة).',
      answer: 'ist',
      distractors: ['hat', 'sind'],
      topic: 'sein-haben',
      explanation: '[[werden]] تغيّر حال: [[ist geworden]].',
    ),
    WordOrderExercise(
      sentence: 'Der Krankenwagen ist schnell gekommen.',
      translation: 'جاءت سيارة الإسعاف بسرعة.',
      topic: 'sein-haben',
      explanation: '[[ist]] ثانياً، و[[gekommen]] في الآخر.',
    ),
    // ── أسماء المفعول ──
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[gehen]]؟',
      answer: 'gegangen',
      distractors: ['gegeht', 'gegehen'],
      optionsAreGerman: true,
      topic: 'participles',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، ويتغيّر حرف العلّة ([[eh → '
          'ang]]): [[gehen → gegangen]].',
    ),
    FillBlankExercise(
      sentence: 'Er ist vom Fahrrad ___.',
      translation: 'سقط من الدرّاجة.',
      answer: 'gestürzt',
      distractors: ['gestürzen', 'stürzt'],
      topic: 'participles',
      explanation: '[[stürzen]] منتظم: [[gestürzt]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[kommen]]',
      answer: 'gekommen',
      topic: 'participles',
      explanation:
          'فعل شاذّ: اسم المفعول بـ[[ge-…-en]]، لا بـ[[-t]]. هنا لا يتغيّر '
          'حرف العلّة: [[kommen → gekommen]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sind letztes Jahr ___.',
      translation: 'انتقلنا السنة الماضية.',
      answer: 'umgezogen',
      distractors: ['geumzogen', 'umgezieht'],
      topic: 'participles',
      explanation: 'منفصل: [[um-ge-zogen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[passieren]]؟',
      answer: 'passiert',
      distractors: ['gepassiert', 'passieren'],
      optionsAreGerman: true,
      topic: 'participles',
      explanation: '[[-ieren]] بلا [[ge-]]: [[passiert]].',
    ),
    // ── geboren ──
    FillBlankExercise(
      sentence: 'Meine Schwester ___ 2010 geboren.',
      translation: 'وُلدت أختي سنة 2010.',
      answer: 'ist',
      distractors: ['hat', 'sind'],
      topic: 'geboren',
      explanation: 'الولادة مع [[sein]]: [[ist geboren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تسأل صديقك عن مكان ولادته؟',
      answer: 'Wo bist du geboren?',
      distractors: ['Wo hast du geboren?', 'Wo bist du gebort?'],
      optionsAreGerman: true,
      topic: 'geboren',
      explanation:
          '«وُلد» في الماضي بـ[[sein]] + [[geboren]]: [[Wo bist du geboren?]]',
    ),
    WordOrderExercise(
      sentence: 'Wir sind in Algerien geboren.',
      translation: 'وُلدنا في الجزائر.',
      topic: 'geboren',
      explanation:
          '«وُلد» في الماضي بـ[[sein]] + [[geboren]]: [[sind … geboren]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ 1999 geboren.]]',
      answer: 'bin',
      topic: 'geboren',
      explanation:
          '«وُلد» في الماضي بـ[[sein]] + [[geboren]]: [[ich bin … geboren]]',
    ),
    FillBlankExercise(
      sentence: 'Wann ___ Ihre Kinder geboren?',
      translation: 'متى وُلد أطفالك؟',
      answer: 'sind',
      distractors: ['ist', 'haben'],
      topic: 'geboren',
      explanation: 'الجمع: [[sind … geboren]].',
    ),
  ],
  words: a1PerfectSeinWords,
);

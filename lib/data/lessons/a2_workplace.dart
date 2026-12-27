import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_workplace.dart';

const a2Workplace = Lesson(
  id: 'a2-27-workplace',
  levelCode: 'A2',
  title: 'في مكان العمل: zu + المصدر',
  titleGerman: 'Am Arbeitsplatz: Infinitiv mit zu',
  sections: [
    ExplanationSection(
      title: 'zu + المصدر في الآخر',
      body:
          'بعد بعض الأفعال والعبارات تأتي فاصلة، ثمّ [[zu]] + المصدر في آخر '
          'الجملة:\n'
          '[[Ich versuche, pünktlich zu sein.]] (أحاول أن أكون في الموعد)',
      phrases: [
        Phrase('versuchen, … zu', 'يحاول أن'),
        Phrase('vergessen, … zu', 'ينسى أن'),
        Phrase('anfangen / aufhören, … zu', 'يبدأ / يتوقّف عن'),
        Phrase('vorhaben, … zu', 'ينوي أن'),
        Phrase('Lust / Zeit haben, … zu', 'لديه رغبة / وقت لـ'),
        Phrase('Es ist wichtig / schwer, … zu', 'من المهمّ / الصعب أن'),
      ],
    ),
    ExplanationSection(
      title: 'مع الفعل المنفصل',
      body:
          '[[zu]] تدخل بين البادئة والفعل، وتُكتب كلمة واحدة:\n'
          '[[anrufen → anzurufen]]: [[Vergiss nicht, die Kollegen anzurufen.]]\n'
          '[[vorbereiten → vorzubereiten]].',
    ),
    ExplanationSection(
      title: 'بلا zu بعد الأفعال المساعدة',
      body:
          'بعد [[können، müssen، wollen، dürfen، sollen، möchten]] لا نستعمل '
          '[[zu]]:\n'
          '[[Ich muss arbeiten.]] لكن [[Ich habe keine Lust zu arbeiten.]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich habe vergessen, die E-Mail abzuschicken.',
      'نسيت أن أرسل الرسالة الإلكترونية.',
    ),
    Phrase(
      'Es ist wichtig, die Frist einzuhalten.',
      'من المهمّ احترام المهلة.',
    ),
    Phrase(
      'Wir haben vor, das Projekt im Mai zu beenden.',
      'ننوي إنهاء المشروع في مايو.',
    ),
    Phrase('Hast du Zeit, mir kurz zu helfen?', 'هل لديك وقت لتساعدني قليلاً؟'),
    Phrase('Er hat angefangen, Englisch zu lernen.', 'بدأ يتعلّم الإنجليزية.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich versuche, heute früher ___ gehen.',
      translation: 'أحاول أن أغادر اليوم أبكر.',
      answer: 'zu',
      distractors: ['um', 'für'],
      explanation: 'بعد [[versuchen]]: [[zu]] + المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Vergiss nicht, den Chef anzurufen.',
      distractors: [
        'Vergiss nicht, den Chef zu anrufen.',
        'Vergiss nicht, den Chef anrufen zu.',
      ],
      optionsAreGerman: true,
      explanation: 'مع الفعل المنفصل: [[anzurufen]] كلمة واحدة.',
    ),
    FillBlankExercise(
      sentence: 'Ich muss heute lange ___.',
      translation: 'يجب أن أعمل اليوم طويلاً.',
      answer: 'arbeiten',
      distractors: ['zu arbeiten', 'arbeite'],
      explanation: 'بعد [[müssen]] بلا [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Es ist wichtig, pünktlich zu sein.',
      translation: 'من المهمّ أن تكون في الموعد.',
      explanation:
          'بعد [[Es ist wichtig]] يأتي الفعل الثاني بـ[[zu]] + المصدر في آخر '
          'الجملة: [[…, … zu sein]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich habe vor, das Meeting ___.]] (vorbereiten)',
      answer: 'vorzubereiten',
      explanation:
          'مع الفعل المنفصل [[vorbereiten]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[vor-zu-bereiten]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hast du Lust, mit uns ins Kino ___ gehen?',
      translation: 'هل لديك رغبة في الذهاب معنا إلى السينما؟',
      answer: 'zu',
      distractors: ['um', 'für'],
      topic: 'zu-infinitive',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe keine Zeit, die Präsentation zu machen.',
      distractors: [
        'Ich habe keine Zeit, zu machen die Präsentation.',
        'Ich habe keine Zeit, die Präsentation machen.',
      ],
      optionsAreGerman: true,
      topic: 'zu-infinitive',
    ),
    FillBlankExercise(
      sentence: 'Er hat vergessen, die Tür ___.',
      translation: 'نسي أن يغلق الباب.',
      answer: 'abzuschließen',
      distractors: ['zu abschließen', 'abschließen zu'],
      topic: 'separable-modal',
    ),
    FillBlankExercise(
      sentence: 'Wir können morgen ___.',
      translation: 'نستطيع أن نتعاون غداً.',
      answer: 'zusammenarbeiten',
      distractors: ['zusammenzuarbeiten', 'zu zusammenarbeiten'],
      topic: 'separable-modal',
    ),
    WordOrderExercise(
      sentence: 'Ich versuche, mehr Sport zu machen.',
      translation: 'أحاول أن أمارس الرياضة أكثر.',
      topic: 'zu-infinitive',
    ),
  ],
  support: [
    // ── zu + المصدر ──
    FillBlankExercise(
      sentence: 'Es ist schwer, eine Wohnung ___ finden.',
      translation: 'من الصعب أن تجد شقّة.',
      answer: 'zu',
      distractors: ['um', 'für'],
      topic: 'zu-infinitive',
      explanation:
          'بعد [[Es ist schwer]] يأتي الفعل الثاني بـ[[zu]] + المصدر في آخر '
          'الجملة: [[…, … zu finden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي [[zu]] + المصدر؟',
      answer: 'في آخر الجملة، بعد الفاصلة',
      distractors: ['بعد الفعل الأوّل مباشرة', 'في أوّل الجملة'],
      topic: 'zu-infinitive',
      explanation: '[[Ich versuche, morgen früher zu kommen.]]',
    ),
    FillBlankExercise(
      sentence: 'Sie hat aufgehört, Zigaretten zu ___.',
      translation: 'توقّفت عن تدخين السجائر.',
      answer: 'rauchen',
      distractors: ['raucht', 'geraucht'],
      topic: 'zu-infinitive',
      explanation: 'بعد [[zu]] المصدر: [[zu rauchen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich habe keine Lust, heute ___ kochen.]]',
      answer: 'zu',
      topic: 'zu-infinitive',
      explanation:
          'بعد [[Lust haben]] يأتي الفعل الثاني بـ[[zu]] + المصدر في آخر '
          'الجملة: [[…, … zu …]].',
    ),
    WordOrderExercise(
      sentence: 'Wir fangen an, das Projekt zu planen.',
      translation: 'نبدأ بالتخطيط للمشروع.',
      topic: 'zu-infinitive',
      explanation:
          'بعد [[anfangen]] يأتي الفعل الثاني بـ[[zu]] + المصدر في آخر '
          'الجملة: [[…, … zu planen]].',
    ),
    FillBlankExercise(
      sentence: 'Vergiss nicht, Brot ___ kaufen!',
      translation: 'لا تنسَ أن تشتري خبزاً!',
      answer: 'zu',
      distractors: ['um', 'für'],
      topic: 'zu-infinitive',
      explanation:
          'بعد [[vergessen]] يأتي الفعل الثاني بـ[[zu]] + المصدر في آخر '
          'الجملة: [[…, … zu kaufen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich versuche, ___]]',
      answer: 'die Frist einzuhalten.',
      distractors: ['die Frist zu einhalten.', 'die Frist einhalten.'],
      optionsAreGerman: true,
      topic: 'zu-infinitive',
      explanation:
          'مع الفعل المنفصل [[einhalten]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[ein-zu-halten]].',
    ),
    // ── المنفصل والأفعال المساعدة ──
    FillBlankExercise(
      sentence: 'Ich habe vor, morgen früh ___.',
      translation: 'أنوي أن أستيقظ غداً باكراً.',
      answer: 'aufzustehen',
      distractors: ['zu aufstehen', 'aufstehen'],
      topic: 'separable-modal',
      explanation:
          'مع الفعل المنفصل [[aufstehen]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[auf-zu-stehen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بعد أيّ فعل لا نستعمل [[zu]]؟',
      answer: 'بعد [[müssen]] و[[können]]',
      distractors: ['بعد [[versuchen]]', 'بعد [[vergessen]]'],
      topic: 'separable-modal',
      explanation: '[[Ich muss gehen.]] بلا [[zu]].',
    ),
    FillBlankExercise(
      sentence: 'Du sollst die Kollegin ___.',
      translation: 'عليك أن تتّصل بالزميلة.',
      answer: 'anrufen',
      distractors: ['anzurufen', 'zu anrufen'],
      topic: 'separable-modal',
      explanation: 'بعد [[sollen]] بلا [[zu]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es ist wichtig, früh ___.]] (anfangen)',
      answer: 'anzufangen',
      topic: 'separable-modal',
      explanation:
          'مع الفعل المنفصل [[anfangen]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[an-zu-fangen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte heute früher nach Hause gehen.',
      translation: 'أريد أن أعود إلى البيت اليوم أبكر.',
      topic: 'separable-modal',
      explanation: 'بعد [[möchte]] المصدر بلا [[zu]].',
    ),
    FillBlankExercise(
      sentence: 'Hast du Zeit, mich vom Bahnhof ___?',
      translation: 'هل لديك وقت لتأخذني من المحطّة؟',
      answer: 'abzuholen',
      distractors: ['zu abholen', 'abholen'],
      topic: 'separable-modal',
      explanation:
          'مع الفعل المنفصل [[abholen]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[ab-zu-holen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir müssen die Unterlagen abschicken.',
      distractors: [
        'Wir müssen die Unterlagen abzuschicken.',
        'Wir müssen die Unterlagen zu abschicken.',
      ],
      optionsAreGerman: true,
      topic: 'separable-modal',
      explanation: 'بعد [[müssen]] بلا [[zu]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat vergessen, den Drucker ___.',
      translation: 'نسي أن يشغّل الطابعة.',
      answer: 'einzuschalten',
      distractors: ['zu einschalten', 'einschalten'],
      topic: 'separable-modal',
      explanation:
          'مع الفعل المنفصل [[einschalten]] تأتي [[zu]] بين السابقة والجذر، '
          'والكلّ كلمة واحدة: [[ein-zu-schalten]].',
    ),
  ],
  words: a2WorkplaceWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_pronouns.dart';

const a0Pronouns = Lesson(
  id: 'a0-08-pronouns',
  levelCode: 'A0',
  titleArabic: 'الضمائر الشخصية',
  titleGerman: 'Personalpronomen',
  sections: [
    ExplanationSection(
      title: 'المفرد',
      body:
          'الضمائر تحلّ محلّ الأسماء. ولاحظ أن [[ich]] يُكتب بحرف صغير، إلا في '
          'أول الجملة.',
      phrases: [
        Phrase('ich', 'أنا', hint: 'إيش'),
        Phrase('du', 'أنتَ / أنتِ (غير رسمي)', hint: 'دو'),
        Phrase('er', 'هو', hint: 'إير'),
        Phrase('sie', 'هي', hint: 'زي'),
        Phrase('es', 'هو/هي (للمحايد)', hint: 'إس'),
      ],
    ),
    ExplanationSection(
      title: 'الجمع والضمير الرسمي',
      body:
          'في الجمع لا يوجد مثنّى في الألمانية: [[wir]] تعني «نحن» لاثنين أو '
          'أكثر.\n'
          'وانتبه: [[sie]] بحرف صغير قد تعني «هي» أو «هم»، أمّا [[Sie]] بحرف '
          'كبير فهي «حضرتك» أو «حضراتكم» للتعامل الرسمي.',
      phrases: [
        Phrase('wir', 'نحن', hint: 'ڤير'),
        Phrase('ihr', 'أنتم (غير رسمي)', hint: 'إير'),
        Phrase('sie', 'هم / هنّ', hint: 'زي'),
        Phrase('Sie', 'حضرتك / حضراتكم (رسمي)', hint: 'زي'),
      ],
    ),
    ExplanationSection(
      title: 'الضمير يغيّر نهاية الفعل',
      body:
          'كما رأيت في درس التعارف، تتغيّر نهاية الفعل مع كل ضمير. هذا '
          'الفعل [[wohnen]] (يسكن) مع كل الضمائر:',
      phrases: [
        Phrase('ich wohne · du wohnst', 'أسكن · تسكن'),
        Phrase('er/sie/es wohnt', 'يسكن / تسكن'),
        Phrase('wir wohnen · ihr wohnt', 'نسكن · تسكنون'),
        Phrase('sie/Sie wohnen', 'يسكنون / تسكن حضرتك'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich wohne in Hamburg.', 'أسكن في هامبورغ.'),
    Phrase('Du kommst aus Syrien.', 'أنت من سوريا.'),
    Phrase('Er heißt Yusuf.', 'اسمه يوسف.'),
    Phrase('Sie heißt Mona.', 'اسمها منى.'),
    Phrase('Wir lernen Deutsch.', 'نحن نتعلّم الألمانية.'),
    Phrase('Ihr wohnt in Köln.', 'أنتم تسكنون في كولونيا.'),
    Phrase('Sie kommen aus Marokko.', 'هم من المغرب.'),
    Phrase('Woher kommen Sie, Herr Weber?', 'من أين حضرتك يا سيد ڤيبر؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الضمير؟',
      german: 'wir',
      answer: 'نحن',
      distractors: ['أنتم', 'هم'],
      explanation:
          '[[wir]] = نحن. و[[ihr]] = أنتم، و[[sie]] (بحرف صغير مع فعل الجمع) '
          '= هم.',
    ),
    MultipleChoiceExercise(
      prompt: 'تتحدّث عن صديقك أحمد. أيّ ضمير تستعمل؟',
      answer: 'er',
      distractors: ['sie', 'es'],
      optionsAreGerman: true,
      explanation:
          'أحمد رجل، فنستعمل [[er]] (هو). و[[sie]] = هي، و[[es]] للأسماء '
          'المحايدة مثل [[das Kind]].',
    ),
    FillBlankExercise(
      sentence: '___ lernen Deutsch.',
      translation: 'نحن نتعلّم الألمانية.',
      answer: 'Wir',
      distractors: ['Ich', 'Du'],
      explanation:
          'الفعل [[lernen]] بنهاية [[-en]]، وهذه نهاية [[wir]]. أما [[ich]] '
          'فمعه [[lerne]]، و[[du]] معه [[lernst]].',
    ),
    WordOrderExercise(
      sentence: 'Sie heißt Mona.',
      translation: 'اسمها منى.',
      explanation:
          '[[Sie]] هنا = هي، والفعل [[heißt]] بنهاية [[-t]] يدلّ على المفرد. '
          'الترتيب: الضمير ثم الفعل ثم الاسم.',
    ),
    TypingExercise(
      prompt:
          'اكتب الضمير المناسب: [[___ kommt aus Jordanien.]] (هو من الأردن)',
      answer: 'Er',
      explanation:
          'هو = [[er]]، والفعل معه ينتهي بـ[[-t]]: [[er kommt]]. ويُكتب بحرف '
          'كبير هنا لأنه في أول الجملة.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الضمير؟',
      german: 'ihr',
      answer: 'أنتم',
      distractors: ['نحن', 'هو'],
      topic: 'plural-formal',
    ),
    MultipleChoiceExercise(
      prompt: 'تخاطب مديرك في العمل بأدب. أيّ ضمير تستعمل؟',
      answer: 'Sie',
      distractors: ['du', 'ihr'],
      optionsAreGerman: true,
      topic: 'plural-formal',
    ),
    FillBlankExercise(
      sentence: '___ wohnst in Berlin.',
      translation: 'أنت تسكن في برلين.',
      answer: 'Du',
      distractors: ['Er', 'Wir'],
      topic: 'singular',
    ),
    FillBlankExercise(
      sentence: 'Er ___ in Wien.',
      translation: 'هو يسكن في ڤيينا.',
      answer: 'wohnt',
      distractors: ['wohne', 'wohnen'],
      topic: 'verb-endings',
    ),
    WordOrderExercise(
      sentence: 'Wir kommen aus Tunesien.',
      translation: 'نحن من تونس.',
      topic: 'verb-endings',
    ),
  ],
  support: [
    // ── المفرد ──
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الضمير؟',
      german: 'ich',
      answer: 'أنا',
      distractors: ['أنت', 'هو'],
      topic: 'singular',
      explanation: '[[ich]] = أنا، ويُكتب بحرف صغير إلا في أول الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'تتحدّث عن صديقتك سلمى. أيّ ضمير تستعمل؟',
      answer: 'sie',
      distractors: ['er', 'es'],
      optionsAreGerman: true,
      topic: 'singular',
      explanation:
          'للمؤنّث المفرد نستعمل [[sie]] (هي): [[Salma ist nett. Sie wohnt '
          'in Bonn.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ضمير نستعمل بدل [[das Kind]]؟',
      answer: 'es',
      distractors: ['er', 'sie'],
      optionsAreGerman: true,
      topic: 'singular',
      explanation:
          '[[das Kind]] اسم محايد ([[das]])، والضمير المحايد هو [[es]]: '
          '[[Das Kind spielt. Es ist klein.]]',
    ),
    FillBlankExercise(
      sentence: '___ bist mein Freund.',
      translation: 'أنت صديقي.',
      answer: 'Du',
      distractors: ['Er', 'Ich'],
      topic: 'singular',
      explanation: 'الفعل [[bist]] يأتي فقط مع [[du]] (أنت).',
    ),
    FillBlankExercise(
      sentence: 'Mein Bruder ist Lehrer. ___ arbeitet in Bonn.',
      translation: 'أخي معلّم. هو يعمل في بون.',
      answer: 'Er',
      distractors: ['Sie', 'Es'],
      topic: 'singular',
      explanation: '[[mein Bruder]] مذكّر، فنعوّضه بـ[[er]] (هو).',
    ),
    // ── الجمع والرسمي ──
    MultipleChoiceExercise(
      prompt: 'تتحدّث مع صديقين معاً. أيّ ضمير تستعمل؟',
      answer: 'ihr',
      distractors: ['du', 'wir'],
      optionsAreGerman: true,
      topic: 'plural-formal',
      explanation: 'لمخاطبة أكثر من شخص بشكل غير رسمي نستعمل [[ihr]] (أنتم).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[sie]] و[[Sie]]؟',
      answer: '[[Sie]] بحرف كبير للمخاطبة الرسمية',
      distractors: ['لا فرق بينهما', '[[sie]] بحرف صغير للمخاطبة الرسمية'],
      topic: 'plural-formal',
      explanation:
          '[[Sie]] بحرف كبير = حضرتك (رسمي). و[[sie]] بحرف صغير = هي أو هم.',
    ),
    FillBlankExercise(
      sentence: 'Frau Müller, woher kommen ___?',
      translation: 'سيدة مولر، من أين حضرتك؟',
      answer: 'Sie',
      distractors: ['du', 'ihr'],
      topic: 'plural-formal',
      explanation:
          'مع [[Frau]] أو [[Herr]] نستعمل [[Sie]] الرسمية، والفعل معها '
          'بـ[[-en]]: [[kommen Sie]].',
    ),
    FillBlankExercise(
      sentence: 'Lisa und Tom? ___ wohnen in Hamburg.',
      translation: 'ليزا وتوم؟ هما يسكنان في هامبورغ.',
      answer: 'Sie',
      distractors: ['Ihr', 'Er'],
      topic: 'plural-formal',
      explanation:
          'شخصان نتحدّث عنهما = هم = [[sie]]، وفي أول الجملة يُكتب [[Sie]]. '
          'والفعل [[wohnen]] بنهاية الجمع [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Wir sind Freunde.',
      answer: 'نحن أصدقاء.',
      distractors: ['أنتم أصدقاء.', 'هم أصدقاء.'],
      topic: 'plural-formal',
      explanation: '[[wir]] = نحن، والفعل [[sind]] من [[sein]].',
    ),
    // ── نهاية الفعل حسب الضمير ──
    FillBlankExercise(
      sentence: 'Sie ___ Deutsch.',
      translation: 'هي تتعلّم الألمانية.',
      answer: 'lernt',
      distractors: ['lerne', 'lernst'],
      topic: 'verb-endings',
      explanation:
          'مع [[er]] و[[sie]] (هي) و[[es]] ينتهي الفعل بـ[[-t]]: [[sie '
          'lernt]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ in Berlin.',
      translation: 'أنتم تسكنون في برلين.',
      answer: 'wohnt',
      distractors: ['wohnen', 'wohnst'],
      topic: 'verb-endings',
      explanation:
          'مع [[ihr]] ينتهي الفعل بـ[[-t]] أيضاً: [[ihr wohnt]]، مثل [[er '
          'wohnt]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ Tee.',
      translation: 'أشرب الشاي.',
      answer: 'trinke',
      distractors: ['trinkt', 'trinken'],
      topic: 'verb-endings',
      explanation: 'مع [[ich]] ينتهي الفعل بـ[[-e]]: [[ich trinke]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Du spielst gut.',
      distractors: ['Du spielt gut.', 'Du spielen gut.'],
      optionsAreGerman: true,
      topic: 'verb-endings',
      explanation: 'مع [[du]] ينتهي الفعل بـ[[-st]]: [[du spielst]].',
    ),
    WordOrderExercise(
      sentence: 'Ihr lernt Deutsch.',
      translation: 'أنتم تتعلّمون الألمانية.',
      topic: 'verb-endings',
      explanation:
          'الضمير [[Ihr]] ثم الفعل [[lernt]] (بنهاية [[-t]]) ثم [[Deutsch]].',
    ),
  ],
  words: a0PronounsWords,
);

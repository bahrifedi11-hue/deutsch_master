import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a0_introductions.dart';

const a0Introductions = Lesson(
  id: 'a0-03-introductions',
  levelCode: 'A0',
  titleArabic: 'التعارف',
  titleGerman: 'Wie heißt du?',
  sections: [
    ExplanationSection(
      title: 'ما اسمك؟',
      body:
          'لتسأل شخصاً عن اسمه تقول [[Wie heißt du?]] (غير رسمي) أو '
          '[[Wie heißen Sie?]] (رسمي).\n'
          'ويمكنك أن تُجيب بإحدى هذه الطرق الثلاث، وكلّها صحيحة:',
      phrases: [
        Phrase('Ich heiße Amira.', 'اسمي أميرة.'),
        Phrase('Ich bin Amira.', 'أنا أميرة.'),
        Phrase('Mein Name ist Amira.', 'اسمي أميرة. (أكثر رسمية)'),
      ],
    ),
    ExplanationSection(
      title: 'من أين أنت؟',
      body:
          'تسأل [[Woher kommst du?]] (غير رسمي) أو [[Woher kommen Sie?]] '
          '(رسمي)، وتُجيب بـ[[Ich komme aus …]].\n'
          'معظم أسماء البلدان تأتي دون أداة تعريف، لكن بعضها يأتي معها، مثل '
          '[[aus dem Irak]] و[[aus dem Libanon]] و[[aus der Türkei]].',
      phrases: [
        Phrase('Ich komme aus Tunesien.', 'أنا من تونس.'),
        Phrase('Ich komme aus Marokko.', 'أنا من المغرب.'),
        Phrase('Ich komme aus Ägypten.', 'أنا من مصر.'),
        Phrase('Ich komme aus Syrien.', 'أنا من سوريا.'),
      ],
    ),
    ExplanationSection(
      title: 'أين تسكن؟ وما اللغات التي تتحدّثها؟',
      body:
          '[[Wo wohnst du?]] معناها: أين تسكن؟ وتُجيب بـ[[Ich wohne in …]]. '
          'ولتذكر اللغات التي تتحدّثها تستعمل الفعل [[sprechen]].',
      phrases: [
        Phrase('Ich wohne in Berlin.', 'أسكن في برلين.'),
        Phrase('Ich spreche Arabisch.', 'أتحدّث العربية.'),
        Phrase(
          'Ich spreche ein bisschen Deutsch.',
          'أتحدّث قليلاً من الألمانية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'تصريف الفعل',
      body:
          'تتغيّر نهاية الفعل في الألمانية حسب الضمير: مع [[ich]] ينتهي بـ'
          '[[-e]]، ومع [[du]] بـ[[-st]]، ومع [[Sie]] بـ[[-en]]. لاحظ:',
      phrases: [
        Phrase('ich komme · du kommst · Sie kommen', 'آتي / تأتي (من بلد)'),
        Phrase('ich wohne · du wohnst · Sie wohnen', 'أسكن / تسكن'),
        Phrase('ich heiße · du heißt · Sie heißen', 'اسمي / اسمك'),
      ],
    ),
    ExplanationSection(
      title: 'تشرّفنا',
      body:
          'وفي النهاية تقول [[Freut mich!]] ومعناها «تشرّفنا»، أو بعبارة ألطف '
          '[[Schön, dich kennenzulernen!]] (سعيد بالتعرّف إليك).',
    ),
  ],
  examples: [
    Phrase('Hallo! Wie heißt du?', 'مرحباً! ما اسمك؟'),
    Phrase('Ich heiße Karim. Und du?', 'اسمي كريم. وأنت؟'),
    Phrase('Ich bin Lena. Freut mich!', 'أنا لينا. تشرّفنا!'),
    Phrase('Woher kommst du?', 'من أين أنت؟'),
    Phrase('Ich komme aus Tunesien.', 'أنا من تونس.'),
    Phrase('Wo wohnst du?', 'أين تسكن؟'),
    Phrase('Ich wohne in München.', 'أسكن في ميونخ.'),
    Phrase('Guten Tag! Wie heißen Sie?', 'نهارك سعيد! ما اسم حضرتك؟'),
    Phrase('Mein Name ist Yasmin Haddad.', 'اسمي ياسمين حدّاد.'),
    Phrase(
      'Ich spreche Arabisch und Französisch.',
      'أتحدّث العربية والفرنسية.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Wie heißt du?',
      answer: 'ما اسمك؟',
      distractors: ['من أين أنت؟', 'كيف الحال؟'],
      explanation:
          '[[Wie heißt du?]] حرفياً: «كيف تُسمّى؟». الفعل [[heißen]] يعني '
          '«يُسمّى»، ونجيب: [[Ich heiße …]]',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ Amira.',
      translation: 'اسمي أميرة.',
      answer: 'heiße',
      distractors: ['heißt', 'heißen'],
      explanation:
          'مع [[ich]] ينتهي الفعل بـ[[-e]]: [[ich heiße]]. أما [[heißt]] '
          'فلـ[[du]]، و[[heißen]] لـ[[wir]] و[[Sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تسأل رجلاً مسنّاً بطريقة رسمية عن بلده. ماذا تقول؟',
      answer: 'Woher kommen Sie?',
      distractors: ['Woher kommst du?', 'Wo wohnst du?'],
      optionsAreGerman: true,
      explanation:
          'مع شخص مسنّ أو غريب نستعمل [[Sie]] الرسمية، والفعل معها ينتهي '
          'بـ[[-en]]: [[Woher kommen Sie?]] و[[Woher]] تعني «من أين».',
    ),
    WordOrderExercise(
      sentence: 'Ich komme aus Tunesien.',
      translation: 'أنا من تونس.',
      explanation:
          'الترتيب: الفاعل [[Ich]] ثم الفعل [[komme]] ثم [[aus]] (من) ثم '
          'اسم البلد.',
    ),
    TypingExercise(
      prompt: 'اكتب الفعل المناسب: [[Ich ___ in Hamburg.]] (أسكن في هامبورغ)',
      answer: 'wohne',
      explanation:
          'الفعل [[wohnen]] يعني «يسكن». مع [[ich]] نحذف [[-en]] ونضيف '
          '[[-e]]: [[ich wohne]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Woher ___ du?',
      translation: 'من أين أنت؟',
      answer: 'kommst',
      distractors: ['komme', 'kommen'],
      topic: 'endings',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich wohne in Berlin.',
      answer: 'أسكن في برلين.',
      distractors: ['أنا من برلين.', 'أعمل في برلين.'],
      topic: 'wohnen',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «تشرّفنا» بالألمانية؟',
      answer: 'Freut mich!',
      distractors: ['Tschüss!', 'Gute Nacht!'],
      optionsAreGerman: true,
      topic: 'name',
    ),
    FillBlankExercise(
      sentence: 'Mein ___ ist Karim.',
      translation: 'اسمي كريم.',
      answer: 'Name',
      distractors: ['heiße', 'bin'],
      topic: 'name',
    ),
    WordOrderExercise(
      sentence: 'Wie heißen Sie?',
      translation: 'ما اسم حضرتك؟',
      topic: 'name',
    ),
  ],
  support: [
    // ── الاسم والتعارف ──
    FillBlankExercise(
      sentence: 'Wie ___ Sie?',
      translation: 'ما اسم حضرتك؟',
      answer: 'heißen',
      distractors: ['heißt', 'heiße'],
      topic: 'name',
      explanation:
          'مع [[Sie]] الرسمية ينتهي الفعل بـ[[-en]]: [[Wie heißen Sie?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Mein Name ist Lina.',
      answer: 'اسمي لينا.',
      distractors: ['أنا من لينا.', 'أسكن مع لينا.'],
      topic: 'name',
      explanation:
          '[[Mein Name ist …]] = اسمي … ، ومعناها مثل [[Ich heiße …]].',
    ),
    MultipleChoiceExercise(
      prompt: 'شخص يقول لك: [[Ich heiße Jonas.]] ماذا تقول بعد أن تعرّف بنفسك؟',
      answer: 'Freut mich!',
      distractors: ['Gute Nacht!', 'Entschuldigung!'],
      optionsAreGerman: true,
      topic: 'name',
      explanation:
          'بعد التعارف نقول [[Freut mich!]] أي «تشرّفنا» أو «سعيد '
          'بمعرفتك».',
    ),
    WordOrderExercise(
      sentence: 'Ich heiße Omar.',
      translation: 'اسمي عمر.',
      topic: 'name',
      explanation: 'الفاعل [[Ich]] ثم الفعل [[heiße]] ثم الاسم.',
    ),
    // ── من أين؟ ──
    FillBlankExercise(
      sentence: 'Ich komme ___ Algerien.',
      translation: 'أنا من الجزائر.',
      answer: 'aus',
      distractors: ['in', 'zu'],
      topic: 'origin',
      explanation:
          'للبلد الذي جئت منه نستعمل [[aus]]: [[Ich komme aus …]]. أما '
          '[[in]] فللمكان الذي تسكن فيه.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تسأل صديقاً عن بلده؟',
      answer: 'Woher kommst du?',
      distractors: ['Wo wohnst du?', 'Wie heißt du?'],
      optionsAreGerman: true,
      topic: 'origin',
      explanation:
          '[[Woher]] = من أين، و[[Wo]] = أين (المكان الآن). لذلك نسأل عن '
          'البلد: [[Woher kommst du?]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie kommt aus Syrien.',
      answer: 'هي من سوريا.',
      distractors: ['هي تسكن في سوريا.', 'هي تسافر إلى سوريا.'],
      topic: 'origin',
      explanation:
          '[[kommen aus]] = يأتي من / أصله من. أما السكن فنعبّر عنه بـ'
          '[[wohnen in]].',
    ),
    WordOrderExercise(
      sentence: 'Woher kommen Sie?',
      translation: 'من أين حضرتك؟',
      topic: 'origin',
      explanation:
          'السؤال يبدأ بـ[[Woher]] ثم الفعل [[kommen]] ثم الفاعل [[Sie]].',
    ),
    // ── أين تسكن؟ ──
    FillBlankExercise(
      sentence: 'Ich wohne ___ München.',
      translation: 'أسكن في ميونخ.',
      answer: 'in',
      distractors: ['aus', 'an'],
      topic: 'wohnen',
      explanation:
          'مع [[wohnen]] نستعمل [[in]] قبل اسم المدينة: [[Ich wohne in '
          'München.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا السؤال؟',
      german: 'Wo wohnst du?',
      answer: 'أين تسكن؟',
      distractors: ['من أين أنت؟', 'ما اسمك؟'],
      topic: 'wohnen',
      explanation: '[[Wo]] = أين، و[[wohnst]] من الفعل [[wohnen]] (يسكن).',
    ),
    WordOrderExercise(
      sentence: 'Wir wohnen in Köln.',
      translation: 'نسكن في كولونيا.',
      topic: 'wohnen',
      explanation:
          'الفاعل [[Wir]]، ثم الفعل [[wohnen]] (مع [[wir]] يبقى بـ[[-en]])، '
          'ثم [[in Köln]].',
    ),
    // ── نهايات الفعل ──
    FillBlankExercise(
      sentence: 'Du ___ aus Marokko.',
      translation: 'أنت من المغرب.',
      answer: 'kommst',
      distractors: ['komme', 'kommen'],
      topic: 'endings',
      explanation: 'مع [[du]] ينتهي الفعل بـ[[-st]]: [[du kommst]].',
    ),
    FillBlankExercise(
      sentence: 'Wo ___ du?',
      translation: 'أين تسكن؟',
      answer: 'wohnst',
      distractors: ['wohne', 'wohnen'],
      topic: 'endings',
      explanation: 'مع [[du]]: [[wohn-]] + [[-st]] = [[wohnst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich spreche Arabisch.',
      distractors: ['Ich sprichst Arabisch.', 'Ich sprechen Arabisch.'],
      optionsAreGerman: true,
      topic: 'endings',
      explanation:
          'مع [[ich]] ينتهي الفعل بـ[[-e]]: [[ich spreche]]. و[[-st]] '
          'لـ[[du]]، و[[-en]] لـ[[wir]] و[[Sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ نهاية للفعل تأتي مع [[du]]؟',
      answer: '[[-st]]',
      distractors: ['[[-e]]', '[[-en]]'],
      topic: 'endings',
      explanation:
          'التصريف: [[ich komme]]، [[du kommst]]، [[Sie kommen]]. نهاية '
          '[[du]] هي [[-st]].',
    ),
  ],
  words: a0IntroductionsWords,
);

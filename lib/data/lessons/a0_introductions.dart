import '../../models/exercise.dart';
import '../../models/lesson.dart';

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
    ),
    FillBlankExercise(
      sentence: 'Ich ___ Amira.',
      translation: 'اسمي أميرة.',
      answer: 'heiße',
      distractors: ['heißt', 'heißen'],
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تسأل رجلاً مسنّاً بطريقة رسمية عن بلده. ماذا تقول؟',
      answer: 'Woher kommen Sie?',
      distractors: ['Woher kommst du?', 'Wo wohnst du?'],
      optionsAreGerman: true,
    ),
    WordOrderExercise(
      sentence: 'Ich komme aus Tunesien.',
      translation: 'أنا من تونس.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Woher ___ du?',
      translation: 'من أين أنت؟',
      answer: 'kommst',
      distractors: ['komme', 'kommen'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich wohne in Berlin.',
      answer: 'أسكن في برلين.',
      distractors: ['أنا من برلين.', 'أعمل في برلين.'],
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «تشرّفنا» بالألمانية؟',
      answer: 'Freut mich!',
      distractors: ['Tschüss!', 'Gute Nacht!'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'Mein ___ ist Karim.',
      translation: 'اسمي كريم.',
      answer: 'Name',
      distractors: ['heiße', 'bin'],
    ),
    WordOrderExercise(
      sentence: 'Wie heißen Sie?',
      translation: 'ما اسم حضرتك؟',
    ),
  ],
);

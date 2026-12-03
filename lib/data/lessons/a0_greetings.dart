import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0Greetings = Lesson(
  id: 'a0-02-greetings',
  levelCode: 'A0',
  titleArabic: 'التحية',
  titleGerman: 'Begrüßung',
  sections: [
    ExplanationSection(
      title: 'التحية حسب الوقت',
      body:
          'تتغيّر التحية في ألمانيا حسب وقت اليوم. وكلمة [[Guten]] معناها '
          '«طيّب/خير»:',
      phrases: [
        Phrase(
          'Guten Morgen!',
          'صباح الخير (من الصباح حتى الحادية عشرة تقريباً)',
        ),
        Phrase('Guten Tag!', 'نهارك سعيد (خلال النهار، وفيها شيء من الرسمية)'),
        Phrase('Guten Abend!', 'مساء الخير (من السادسة مساءً تقريباً)'),
        Phrase('Gute Nacht!', 'تصبح على خير (قبل النوم فقط)'),
      ],
    ),
    ExplanationSection(
      title: 'رسمية أم غير رسمية؟',
      body:
          'مع الأصدقاء والعائلة ومن هم في مثل سنّك تقول [[Hallo!]] (مرحباً). '
          'وفي الجنوب (بافاريا والنمسا) تسمع أيضاً [[Servus!]] و[[Grüß Gott!]].\n'
          'أما مع من لا تعرفهم، وفي العمل والإدارات، فاستعمل [[Guten Tag!]].\n'
          'وكذلك في الألمانية ضميران للمخاطب: [[du]] (أنت) للتعامل غير الرسمي، '
          'و[[Sie]] (حضرتك) للتعامل الرسمي، وهو يُكتب دائماً بحرف كبير.',
    ),
    ExplanationSection(
      title: 'كيف حالك؟',
      body: 'لتسأل عن الحال وتُجيب:',
      phrases: [
        Phrase('Wie geht es Ihnen?', 'كيف حالك؟ (رسمي)'),
        Phrase('Wie geht\'s?', 'كيف الحال؟ (غير رسمي)'),
        Phrase('Gut, danke!', 'بخير، شكراً!'),
        Phrase('Sehr gut!', 'بخير جداً!'),
        Phrase('Es geht.', 'لا بأس.'),
        Phrase('Nicht so gut.', 'لستُ بخير تماماً.'),
        Phrase('Und dir? / Und Ihnen?', 'وأنت؟ (غير رسمي / رسمي)'),
      ],
    ),
    ExplanationSection(
      title: 'الوداع',
      body: 'وعند الانصراف تقول:',
      phrases: [
        Phrase('Auf Wiedersehen!', 'إلى اللقاء (رسمي)'),
        Phrase('Tschüss!', 'مع السلامة (غير رسمي)'),
        Phrase('Bis später!', 'أراك لاحقاً'),
        Phrase('Bis morgen!', 'أراك غداً'),
        Phrase('Bis bald!', 'أراك قريباً'),
      ],
    ),
  ],
  examples: [
    Phrase('Guten Morgen, Frau Müller!', 'صباح الخير يا سيدة مولر!'),
    Phrase('Hallo, Sami! Wie geht\'s?', 'مرحباً يا سامي! كيف الحال؟'),
    Phrase('Gut, danke! Und dir?', 'بخير، شكراً! وأنت؟'),
    Phrase('Guten Tag! Wie geht es Ihnen?', 'نهارك سعيد! كيف حالك؟'),
    Phrase('Sehr gut, danke! Und Ihnen?', 'بخير جداً، شكراً! وحضرتك؟'),
    Phrase('Guten Abend!', 'مساء الخير!'),
    Phrase('Tschüss, bis morgen!', 'مع السلامة، أراك غداً!'),
    Phrase('Auf Wiedersehen, Herr Schmidt!', 'إلى اللقاء يا سيد شميت!'),
    Phrase('Gute Nacht!', 'تصبح على خير!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'الساعة الثامنة صباحاً ودخلت إلى مكتب. ماذا تقول؟',
      answer: 'Guten Morgen!',
      distractors: ['Gute Nacht!', 'Guten Abend!'],
      optionsAreGerman: true,
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه العبارة؟',
      german: 'Tschüss!',
      answer: 'مع السلامة (غير رسمي)',
      distractors: ['مرحباً', 'شكراً'],
    ),
    FillBlankExercise(
      sentence: 'Wie geht es ___?',
      translation: 'كيف حالك؟ (رسمي)',
      answer: 'Ihnen',
      distractors: ['dir', 'du'],
    ),
    WordOrderExercise(
      sentence: 'Gut, danke! Und dir?',
      translation: 'بخير، شكراً! وأنت؟',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'لتودّع أستاذك بطريقة رسمية تقول:',
      answer: 'Auf Wiedersehen!',
      distractors: ['Tschüss!', 'Hallo!'],
      optionsAreGerman: true,
    ),
    MultipleChoiceExercise(
      prompt: 'متى تقول [[Gute Nacht!]]؟',
      answer: 'قبل النوم',
      distractors: ['عند لقاء شخص في المساء', 'في الصباح'],
    ),
    FillBlankExercise(
      sentence: 'Guten ___!',
      translation: 'مساء الخير!',
      answer: 'Abend',
      distractors: ['Morgen', 'Nacht'],
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه العبارة؟',
      german: 'Wie geht\'s?',
      answer: 'كيف الحال؟',
      distractors: ['ما اسمك؟', 'من أين أنت؟'],
    ),
    WordOrderExercise(
      sentence: 'Wie geht es Ihnen?',
      translation: 'كيف حالك؟ (رسمي)',
    ),
  ],
);

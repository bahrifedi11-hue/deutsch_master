import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0Alphabet = Lesson(
  id: 'a0-01-alphabet',
  levelCode: 'A0',
  titleArabic: 'الحروف والنطق',
  titleGerman: 'Das Alphabet',
  sections: [
    ExplanationSection(
      title: 'حروف لاتينية… وأربعة حروف إضافية',
      body:
          'تُكتب الألمانية بالحروف اللاتينية الستة والعشرين نفسها التي تعرفها، '
          'وتُضاف إليها أربعة حروف خاصة: [[ä]] و[[ö]] و[[ü]] و[[ß]].\n'
          'والخبر الجيد أن الألمانية تُقرأ غالباً كما تُكتب، فإذا تعلّمت قواعد '
          'النطق استطعت قراءة أي كلمة حتى لو لم تعرف معناها.\n'
          'وانتبه: جميع الأسماء في الألمانية تبدأ بحرف كبير، مثل [[das Buch]] '
          '(الكتاب) و[[die Schule]] (المدرسة).',
    ),
    ExplanationSection(
      title: 'حروف تُنطق بخلاف المتوقّع',
      body:
          'تُكتب هذه الحروف كما في الإنجليزية، لكنها تُنطق بطريقة مختلفة. '
          'احفظها من البداية:',
      phrases: [
        Phrase(
          'W  →  Wasser',
          '[[W]] تُنطق ڤ (مثل [[V]] في الإنجليزية): ماء',
          hint: 'ڤاسر',
        ),
        Phrase(
          'V  →  Vater',
          '[[V]] تُنطق في أغلب الكلمات ف: أب',
          hint: 'فاتر',
        ),
        Phrase('J  →  ja', '[[J]] تُنطق ي: نعم', hint: 'يا'),
        Phrase('Z  →  Zeit', '[[Z]] تُنطق تس: وقت', hint: 'تسايت'),
        Phrase(
          'S  →  Sonne',
          '[[S]] قبل حرف العلّة تُنطق ز: شمس',
          hint: 'زونه',
        ),
        Phrase(
          'ß  →  Straße',
          '[[ß]] تُنطق سيناً قوية ([[ss]]): شارع',
          hint: 'شتراسه',
        ),
      ],
    ),
    ExplanationSection(
      title: 'حروف تجتمع في صوت واحد',
      body: 'بعض الحروف إذا اجتمعت أعطت صوتاً واحداً. وهذه أهمّها:',
      phrases: [
        Phrase('sch  →  Schule', '[[sch]] = ش: مدرسة', hint: 'شوله'),
        Phrase('ch  →  Buch', '[[ch]] بعد [[a/o/u]] = خ: كتاب', hint: 'بوخ'),
        Phrase(
          'ch  →  ich',
          '[[ch]] بعد [[e/i]] = صوت خفيف بين الشين والخاء: أنا',
          hint: 'إيش (خفيفة)',
        ),
        Phrase('ei  →  drei', '[[ei]] = آي: ثلاثة', hint: 'دراي'),
        Phrase('ie  →  vier', '[[ie]] = إي طويلة: أربعة', hint: 'فير'),
        Phrase('eu  →  neu', '[[eu]] = أوي: جديد', hint: 'نوي'),
      ],
    ),
    ExplanationSection(
      title: 'الحروف ذات النقطتين: ä ö ü',
      body:
          'النقطتان فوق الحرف (وتُسمّيان [[Umlaut]]) تغيّران صوته:\n'
          '• [[ä]] قريبة من «إي» المفتوحة، كما في [[Mädchen]] (بنت).\n'
          '• [[ö]]: انطق «إي» وأنت تدوّر شفتيك كأنك تقول «أو»، كما في '
          '[[schön]] (جميل).\n'
          '• [[ü]]: انطق «إي» مع تدوير شفتيك بقوة، كما في [[für]] (لأجل).\n'
          'إذا لم تجد النقطتين في لوحة المفاتيح، يمكنك أن تكتب [[ae]] و[[oe]] '
          'و[[ue]].',
    ),
  ],
  examples: [
    Phrase('Wasser', 'ماء', hint: 'ڤاسر'),
    Phrase('Vater', 'أب', hint: 'فاتر'),
    Phrase('ja', 'نعم', hint: 'يا'),
    Phrase('Zeit', 'وقت', hint: 'تسايت'),
    Phrase('Schule', 'مدرسة', hint: 'شوله'),
    Phrase('Buch', 'كتاب', hint: 'بوخ'),
    Phrase('ich', 'أنا', hint: 'إيش'),
    Phrase(
      'eins, zwei, drei, vier',
      'واحد، اثنان، ثلاثة، أربعة',
      hint: 'آينس، تسڤاي، دراي، فير',
    ),
    Phrase('neu', 'جديد', hint: 'نوي'),
    Phrase('schön', 'جميل', hint: 'شون (مع تدوير الشفتين)'),
    Phrase('Straße', 'شارع', hint: 'شتراسه'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'كيف يُنطق الحرف [[W]] في هذه الكلمة؟',
      german: 'Wasser',
      answer: 'ڤ (مثل [[V]] في الإنجليزية)',
      distractors: ['و (مثل [[W]] في الإنجليزية)', 'ب'],
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ مجموعة من الحروف تُنطق «ش»؟',
      answer: 'sch',
      distractors: ['sh', 'ch', 'ss'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: 'eins, zwei, drei, ___',
      translation: 'واحد، اثنان، ثلاثة، أربعة',
      answer: 'vier',
      distractors: ['fier', 'wier'],
    ),
    WordOrderExercise(
      sentence: 'Das Buch ist neu.',
      translation: 'الكتاب جديد.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'الحرف [[ß]] يُنطق مثل:',
      answer: 'سين قوية ([[ss]])',
      distractors: ['ب', 'ز'],
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ei]] في هذه الكلمة؟',
      german: 'drei',
      answer: 'آي',
      distractors: ['إي طويلة', 'أوي'],
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تُنطق [[ie]] في هذه الكلمة؟',
      german: 'vier',
      answer: 'إي طويلة',
      distractors: ['آي', 'إيه'],
    ),
    MultipleChoiceExercise(
      prompt: 'تبدأ كلمة [[Zeit]] بصوت:',
      answer: 'تس',
      distractors: ['ز', 'س'],
    ),
    FillBlankExercise(
      sentence: 'Ich gehe in die ___.',
      translation: 'أذهب إلى المدرسة.',
      answer: 'Schule',
      distractors: ['Shule', 'Szule'],
    ),
  ],
);

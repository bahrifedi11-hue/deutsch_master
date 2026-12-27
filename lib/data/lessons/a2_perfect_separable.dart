import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_perfect_separable.dart';

const a2PerfectSeparable = Lesson(
  id: 'a2-09-perfect-separable',
  levelCode: 'A2',
  title: 'الماضي التامّ: الأفعال المنفصلة وغير المنفصلة',
  titleGerman: 'Perfekt: trennbare und untrennbare Verben',
  sections: [
    ExplanationSection(
      title: 'الأفعال المنفصلة: ge في الوسط',
      body: 'في الفعل المنفصل تأتي [[ge]] بين البادئة والفعل:',
      phrases: [
        Phrase('aufräumen → aufgeräumt', 'رتّب'),
        Phrase('ausdrucken → ausgedruckt', 'طبع'),
        Phrase('abschicken → abgeschickt', 'أرسل'),
        Phrase('anrufen → angerufen', 'اتّصل'),
        Phrase('einladen → eingeladen', 'دعا'),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال غير المنفصلة: بلا ge',
      body:
          'إذا بدأ الفعل بـ[[be-, er-, ver-, ent-, emp-, ge-, zer-]] أو '
          '[[über-, unter-]] (غير المنفصلة)، فلا نزيد [[ge]]:',
      phrases: [
        Phrase('besprechen → besprochen', 'ناقش'),
        Phrase('bearbeiten → bearbeitet', 'عالج'),
        Phrase('erhalten → erhalten', 'استلم'),
        Phrase('verbessern → verbessert', 'حسّن'),
        Phrase('überprüfen → überprüft', 'تحقّق'),
        Phrase('unterbrechen → unterbrochen', 'قاطع'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich habe das Protokoll ausgedruckt und abgeschickt.',
      'طبعت المحضر وأرسلته.',
    ),
    Phrase(
      'Wir haben das Problem in der Besprechung besprochen.',
      'ناقشنا المشكلة في الاجتماع.',
    ),
    Phrase('Hast du meine E-Mail erhalten?', 'هل استلمت بريدي الإلكتروني؟'),
    Phrase('Der Chef hat mich zweimal unterbrochen.', 'الرئيس قاطعني مرّتين.'),
    Phrase(
      'Gestern habe ich drei Überstunden gemacht.',
      'أمس عملت ثلاث ساعات إضافية.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe den Brief ___.',
      translation: 'أرسلت الرسالة.',
      answer: 'abgeschickt',
      distractors: ['geabschickt', 'abschickt'],
      explanation: 'فعل منفصل: [[ab-ge-schickt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[besprechen]]؟',
      answer: 'besprochen',
      distractors: ['gebesprochen', 'besprecht'],
      optionsAreGerman: true,
      explanation: '[[be-]] غير منفصلة: بلا [[ge]]: [[besprochen]].',
    ),
    FillBlankExercise(
      sentence: 'Sie hat die Zahlen ___.',
      translation: 'تحقّقت من الأرقام.',
      answer: 'überprüft',
      distractors: ['übergeprüft', 'geüberprüft'],
      explanation: '[[überprüfen]] غير منفصل: [[überprüft]].',
    ),
    WordOrderExercise(
      sentence: 'Wir haben die Unterlagen ausgedruckt.',
      translation: 'طبعنا المستندات.',
      explanation: '[[haben]] ثانياً، و[[ausgedruckt]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[aufräumen]]',
      answer: 'aufgeräumt',
      explanation: 'منفصل: [[auf-ge-räumt]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hast du die Kollegin schon ___?',
      translation: 'هل اتّصلت بالزميلة؟',
      answer: 'angerufen',
      distractors: ['geanruft', 'anrufen'],
      topic: 'separable',
    ),
    FillBlankExercise(
      sentence: 'Der Chef hat uns zum Essen ___.',
      translation: 'الرئيس دعانا إلى الطعام.',
      answer: 'eingeladen',
      distractors: ['geeinladen', 'einladet'],
      topic: 'separable',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe den Text verbessert.',
      distractors: [
        'Ich habe den Text geverbessert.',
        'Ich habe den Text verbessern.',
      ],
      optionsAreGerman: true,
      topic: 'inseparable',
    ),
    FillBlankExercise(
      sentence: 'Wir haben Ihre Bewerbung ___.',
      translation: 'استلمنا طلب ترشّحك.',
      answer: 'erhalten',
      distractors: ['geerhalten', 'erhaltet'],
      topic: 'inseparable',
    ),
    FillBlankExercise(
      sentence: 'Wann hast du die Arbeit ___?',
      translation: 'متى أنهيت العمل؟',
      answer: 'beendet',
      distractors: ['gebeendet', 'beendt'],
      topic: 'inseparable',
    ),
  ],
  support: [
    // ── المنفصلة ──
    FillBlankExercise(
      sentence: 'Ich habe die E-Mail ___.',
      translation: 'طبعت البريد الإلكتروني.',
      answer: 'ausgedruckt',
      distractors: ['geausdruckt', 'ausdruckt'],
      topic: 'separable',
      explanation:
          'الفعل منفصل، فتأتي [[ge]] بين السابقة والجذر: [[aus-ge-druckt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[einkaufen]]؟',
      answer: 'eingekauft',
      distractors: ['geeinkauft', 'einkauft'],
      optionsAreGerman: true,
      topic: 'separable',
      explanation:
          'الفعل منفصل، فتأتي [[ge]] بين السابقة والجذر: [[ein-ge-kauft]].',
    ),
    FillBlankExercise(
      sentence: 'Der Kurs hat um neun Uhr ___.',
      translation: 'بدأت الدورة في التاسعة.',
      answer: 'angefangen',
      distractors: ['geanfangen', 'anfangt'],
      topic: 'separable',
      explanation:
          'الفعل منفصل، فتأتي [[ge]] بين السابقة والجذر: [[an-ge-fangen]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[abschicken]]',
      answer: 'abgeschickt',
      topic: 'separable',
      explanation:
          'الفعل منفصل، فتأتي [[ge]] بين السابقة والجذر: [[ab-ge-schickt]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe das Büro aufgeräumt.',
      translation: 'رتّبت المكتب.',
      topic: 'separable',
      explanation: '[[aufgeräumt]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Um sieben bin ich ___.',
      translation: 'نهضت في السابعة.',
      answer: 'aufgestanden',
      distractors: ['geaufstanden', 'aufgesteht'],
      topic: 'separable',
      explanation: '[[auf-ge-standen]] (مع [[sein]]).',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تأتي [[ge]] في الفعل المنفصل؟',
      answer: 'بين البادئة والفعل',
      distractors: ['في أوّل الكلمة', 'لا تأتي أبداً'],
      topic: 'separable',
      explanation: 'مثل [[auf-ge-räumt]].',
    ),
    // ── غير المنفصلة ──
    FillBlankExercise(
      sentence: 'Wir haben das Thema lange ___.',
      translation: 'ناقشنا الموضوع طويلاً.',
      answer: 'besprochen',
      distractors: ['gebesprochen', 'besprecht'],
      topic: 'inseparable',
      explanation: '[[be-]]: بلا [[ge]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأخذ اسم مفعول بلا [[ge]]؟',
      answer: 'bearbeiten',
      distractors: ['arbeiten', 'abholen'],
      optionsAreGerman: true,
      topic: 'inseparable',
      explanation:
          'السابقة [[be-]] لا تنفصل، فلا نضيف [[ge-]]: [[bearbeiten → '
          'bearbeitet]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kollegin hat mich ___.',
      translation: 'الزميلة قاطعتني.',
      answer: 'unterbrochen',
      distractors: ['untergebrochen', 'geunterbrochen'],
      topic: 'inseparable',
      explanation: '[[unterbrechen]] غير منفصل: [[unterbrochen]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[verbessern]]',
      answer: 'verbessert',
      topic: 'inseparable',
      explanation: '[[ver-]]: بلا [[ge]]: [[verbessert]].',
    ),
    WordOrderExercise(
      sentence: 'Hast du die Akte bearbeitet?',
      translation: 'هل عالجت الملفّ؟',
      topic: 'inseparable',
      explanation: 'سؤال: [[Hast du …]]، و[[bearbeitet]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe das Wort ___.',
      translation: 'نسيت الكلمة.',
      answer: 'vergessen',
      distractors: ['gevergessen', 'vergesst'],
      topic: 'inseparable',
      explanation: '[[ver-]]: [[vergessen]] بلا [[ge]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[erzählen]]؟',
      answer: 'erzählt',
      distractors: ['geerzählt', 'erzählen'],
      optionsAreGerman: true,
      topic: 'inseparable',
      explanation:
          'السابقة [[er-]] لا تنفصل، فلا نضيف [[ge-]]: [[erzählen → '
          'erzählt]].',
    ),
    FillBlankExercise(
      sentence: 'Die Firma hat einen neuen Drucker ___.',
      translation: 'الشركة طلبت طابعة جديدة.',
      answer: 'bestellt',
      distractors: ['gebestellt', 'bestellen'],
      topic: 'inseparable',
      explanation:
          'السابقة [[be-]] لا تنفصل، فلا نضيف [[ge-]]: [[bestellen → '
          'bestellt]].',
    ),
  ],
  words: a2PerfectSeparableWords,
);

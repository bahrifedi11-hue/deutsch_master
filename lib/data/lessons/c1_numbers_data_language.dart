import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_numbers_data_language.dart';

const c1NumbersDataLanguage = Lesson(
  id: 'c1-40-numbers-data-language',
  levelCode: 'C1',
  title: 'لغة الأرقام الدقيقة',
  titleGerman: 'Daten präzise versprachlichen',
  sections: [
    ExplanationSection(
      title: 'تقريباً',
      body:
          '[[knapp]] أقلّ بقليل · [[gut]] أكثر بقليل · [[rund]] '
          'و[[annähernd]] و[[schätzungsweise]] تقريباً:',
      phrases: [
        Phrase(
          'Knapp 100 (98) kamen, gut die Hälfte (52 %) waren Frauen.',
          'حضر نحو 100 (98)، وأكثر من نصفهم بقليل (52%) نساء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكسور والفعل',
      body: 'بعد [[ein Drittel / die Hälfte der …]] يجوز المفرد أو الجمع:',
      phrases: [
        Phrase(
          'Ein Drittel der Befragten ist (sind) zufrieden.',
          'ثلث من سُئلوا راضون.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كم مرّة؟',
      body:
          '[[dreimal so hoch wie]] · [[das Dreifache]] (ثلاثة أضعاف) · '
          '[[doppelt so viele]]:',
      phrases: [
        Phrase(
          'Die Miete ist dreimal so hoch wie 1990.',
          'الإيجار ثلاثة أضعاف ما كان عليه سنة 1990.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Prozent أم Prozentpunkte؟',
      body:
          'من 10 % إلى 15 %: ارتفاع بـ5 [[Prozentpunkte]]، أي بـ50 '
          '[[Prozent]]:',
      phrases: [
        Phrase(
          'Die Quote stieg um zwei Prozentpunkte, von 4 auf 6 Prozent.',
          'ارتفعت النسبة نقطتين مئويتين، من 4 إلى 6 بالمئة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Schätzungsweise 500 Menschen waren da.',
      'كان هناك نحو 500 شخص حسب التقدير.',
    ),
    Phrase(
      'Die Kosten sind doppelt so hoch wie geplant.',
      'التكاليف ضعف ما كان مخطّطاً.',
    ),
    Phrase(
      'Jeder Zehnte nutzt das Programm.',
      'واحد من كل عشرة يستعمل البرنامج.',
    ),
    Phrase('Die Zahl sank von 80 auf 60.', 'انخفض العدد من 80 إلى 60.'),
    Phrase(
      'Im Durchschnitt schlafen sie sieben Stunden.',
      'ينامون سبع ساعات في المتوسّط.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '49 von 100, also ___ die Hälfte',
      translation: '49 من 100، أي أقلّ من النصف بقليل',
      answer: 'knapp',
      distractors: ['gut', 'über'],
      explanation: '[[knapp]] = أقلّ بقليل.',
    ),
    FillBlankExercise(
      sentence: 'Die Quote stieg von 20 auf 25 Prozent, also um fünf ___.',
      translation: 'ارتفعت النسبة من 20 إلى 25 بالمئة، أي بخمس نقاط مئوية.',
      answer: 'Prozentpunkte',
      distractors: ['Prozent', 'Prozente mehr'],
      explanation: 'الفرق بين نسبتين: [[Prozentpunkte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب «من 10 إلى 30»؟',
      answer: 'Die Zahl hat sich verdreifacht.',
      distractors: [
        'Die Zahl hat sich verdoppelt.',
        'Die Zahl hat sich halbiert.',
      ],
      optionsAreGerman: true,
      explanation: '30 = ثلاثة أضعاف 10.',
    ),
    WordOrderExercise(
      sentence: 'Ein Viertel der Schüler lernt Spanisch.',
      translation: 'ربع التلاميذ يتعلّمون الإسبانية.',
      explanation: 'مع الكسر يجوز الفعل المفرد.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Berlin ist etwa zweimal ___ groß wie '
          'Hamburg.]]',
      answer: 'so',
      explanation: 'المقارنة: [[zweimal so groß wie]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '53 von 100, also ___ die Hälfte',
      translation: '53 من 100، أي أكثر من النصف بقليل',
      answer: 'gut',
      distractors: ['knapp', 'unter'],
      topic: 'approx',
    ),
    FillBlankExercise(
      sentence: 'Die Steuer steigt von 7 auf 9 Prozent, also um zwei ___.',
      translation: 'ترتفع الضريبة من 7 إلى 9 بالمئة، أي نقطتين مئويتين.',
      answer: 'Prozentpunkte',
      distractors: ['Prozent', 'Drittel'],
      topic: 'percent',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب «من 200 إلى 400»؟',
      answer: 'Es sind jetzt doppelt so viele.',
      distractors: [
        'Es sind jetzt halb so viele.',
        'Es sind jetzt viermal so viele.',
      ],
      optionsAreGerman: true,
      topic: 'times',
    ),
    FillBlankExercise(
      sentence: 'Zwei Drittel ___ Befragten waren zufrieden.',
      translation: 'ثلثا من سُئلوا كانوا راضين.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'fraction',
    ),
    WordOrderExercise(
      sentence: 'Die Zahl sank von neunzig auf sechzig.',
      translation: 'انخفض العدد من تسعين إلى ستّين.',
      topic: 'times',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[knapp 30]]؟',
      answer: 'نحو 28 أو 29',
      distractors: ['30 بالضبط', 'نحو 35'],
      topic: 'approx',
      explanation: '[[knapp]] = أقلّ بقليل.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[gut 30]]؟',
      answer: 'نحو 31 أو 32',
      distractors: ['30 شيئاً جيّداً', 'نحو 25'],
      topic: 'approx',
      explanation: '[[gut]] قبل العدد = أكثر بقليل.',
    ),
    FillBlankExercise(
      sentence: 'Genau weiß es niemand: ___ 2000 Vögel leben hier.',
      translation: 'لا أحد يعرف بالضبط: يعيش هنا نحو 2000 طائر حسب التقدير.',
      answer: 'Schätzungsweise',
      distractors: ['Genau', 'Exakt'],
      topic: 'approx',
      explanation: 'رقم مقدَّر: [[schätzungsweise]].',
    ),
    FillBlankExercise(
      sentence: 'Die Quote sank von 8 auf 6 Prozent, also um 25 ___.',
      translation: 'انخفضت النسبة من 8 إلى 6 بالمئة، أي بـ25 بالمئة.',
      answer: 'Prozent',
      distractors: ['Prozentpunkte', 'Drittel'],
      topic: 'percent',
      explanation: '2 من 8 = 25 [[Prozent]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من 40 % إلى 50 %: كيف نقولها؟',
      answer: 'plus zehn Prozentpunkte',
      distractors: ['plus zehn Prozent', 'plus fünfzig Prozent'],
      optionsAreGerman: true,
      topic: 'percent',
      explanation: 'الفرق بين نسبتين: [[Prozentpunkte]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Von 1 auf 4 Prozent sind drei Prozent___.]]',
      answer: 'punkte',
      topic: 'percent',
      explanation: '[[Prozentpunkte]]: كلمة مركّبة.',
    ),
    FillBlankExercise(
      sentence: 'Der neue Motor ist doppelt ___ stark wie der alte.',
      translation: 'المحرّك الجديد أقوى بمرّتين من القديم.',
      answer: 'so',
      distractors: ['als', 'zu'],
      topic: 'times',
      explanation: 'المعنى نفسه: [[doppelt so … wie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب «من 60 إلى 30»؟',
      answer: 'Die Zahl hat sich halbiert.',
      distractors: [
        'Die Zahl hat sich verdoppelt.',
        'Die Zahl ist gleich geblieben.',
      ],
      optionsAreGerman: true,
      topic: 'times',
      explanation: '30 نصف 60.',
    ),
    FillBlankExercise(
      sentence: 'Die Kosten stiegen ___ 100 auf 180 Euro.',
      translation: 'ارتفعت التكاليف من 100 إلى 180 يورو.',
      answer: 'von',
      distractors: ['um', 'bei'],
      topic: 'times',
      explanation: 'البداية [[von]] والنهاية [[auf]].',
    ),
    FillBlankExercise(
      sentence: 'Der Preis stieg ___ 20 Euro, von 80 auf 100 Euro.',
      translation: 'ارتفع السعر بمقدار 20 يورو، من 80 إلى 100 يورو.',
      answer: 'um',
      distractors: ['auf', 'von'],
      topic: 'times',
      explanation: 'الفرق: [[um]].',
    ),
    FillBlankExercise(
      sentence: 'Die ___ der Gäste kam zu spät.',
      translation: 'تأخّر نصف الضيوف.',
      answer: 'Hälfte',
      distractors: ['Halb', 'Halbe'],
      topic: 'fraction',
      explanation: 'الاسم: [[die Hälfte]] + Genitiv.',
    ),
    WordOrderExercise(
      sentence: 'Drei Viertel der Bürger sind dafür.',
      translation: 'ثلاثة أرباع المواطنين مؤيّدون.',
      topic: 'fraction',
      explanation: 'الكسر + Genitiv: [[der Bürger]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Jeder Fünfte ist krank.',
      answer: 'Zwanzig Prozent sind krank.',
      distractors: ['Fünf Prozent sind krank.', 'Fünfzig Prozent sind krank.'],
      optionsAreGerman: true,
      topic: 'fraction',
      explanation: 'واحد من خمسة = 20 %.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[25 Prozent = ein ___]]',
      answer: 'Viertel',
      topic: 'fraction',
      explanation: '25 من 100 = الربع.',
    ),
    WordOrderExercise(
      sentence: 'Rund die Hälfte der Daten ist falsch.',
      translation: 'نحو نصف البيانات خاطئ.',
      topic: 'approx',
      explanation: '[[rund]] قبل الكمّية = تقريباً.',
    ),
  ],
  words: c1NumbersDataLanguageWords,
);

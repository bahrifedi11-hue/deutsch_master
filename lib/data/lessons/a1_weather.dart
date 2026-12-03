import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_weather.dart';

const a1Weather = Lesson(
  id: 'a1-18-weather',
  levelCode: 'A1',
  titleArabic: 'الطقس والفصول',
  titleGerman: 'Das Wetter',
  sections: [
    ExplanationSection(
      title: 'الطقس مع es',
      body:
          'في الكلام عن الطقس نستعمل [[es]] فاعلاً، ولا يعود على شيء: '
          '[[Es regnet.]] (إنها تمطر)، [[Es schneit.]]، [[Es ist kalt.]]\n'
          'ومع الفعل لا ننسى [[es]] أبداً: [[Heute regnet es.]] (وليس [[Heute regnet.]])',
      phrases: [
        Phrase('Es regnet.', 'إنها تمطر.'),
        Phrase('Es schneit.', 'إنها تثلج.'),
        Phrase('Es ist windig.', 'الجوّ عاصف.'),
        Phrase('Es ist heiß.', 'الجوّ حارّ.'),
      ],
    ),
    ExplanationSection(
      title: 'كيف الطقس؟',
      body:
          'نسأل: [[Wie ist das Wetter?]] ونجيب: [[Es ist sonnig und warm.]]\n'
          'وعن الحرارة: [[Wie viel Grad sind es?]] — [[Es sind 25 Grad.]] '
          '(لاحظ [[sind]] مع الأعداد). وتحت الصفر: [[minus fünf Grad]].',
    ),
    ExplanationSection(
      title: 'صفة من اسم: -ig',
      body: 'نصنع صفات كثيرة للطقس بإضافة [[-ig]] إلى الاسم:',
      phrases: [
        Phrase('die Sonne → sonnig', 'الشمس ← مشمس'),
        Phrase('der Wind → windig', 'الريح ← عاصف'),
        Phrase('der Nebel → neblig', 'الضباب ← ضبابي'),
        Phrase('der Regen → regnerisch', 'المطر ← ممطر (استثناء)'),
      ],
    ),
    ExplanationSection(
      title: 'الفصول',
      body:
          'الفصول كلها مذكّرة، ونستعمل معها [[im]]: [[im Frühling]]، [[im Sommer]]، '
          '[[im Herbst]]، [[im Winter]].\n'
          '[[Im Herbst ist es oft windig.]]',
    ),
  ],
  examples: [
    Phrase('Heute scheint die Sonne.', 'اليوم الشمس ساطعة.'),
    Phrase('Morgen regnet es den ganzen Tag.', 'غداً ستمطر طوال اليوم.'),
    Phrase(
      'Es sind nur drei Grad. Ich friere!',
      'الحرارة ثلاث درجات فقط. أشعر بالبرد!',
    ),
    Phrase(
      'Im Sommer ist es hier heiß und trocken.',
      'في الصيف الجوّ هنا حارّ وجافّ.',
    ),
    Phrase(
      'Laut Wetterbericht gibt es ein Gewitter.',
      'حسب النشرة الجوّية ستكون عاصفة رعدية.',
    ),
    Phrase('Welche Jahreszeit magst du am liebsten?', 'أيّ فصل تحبّ أكثر؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Heute regnet ___.',
      translation: 'اليوم إنها تمطر.',
      answer: 'es',
      distractors: ['er', 'sie'],
      explanation: 'مع أفعال الطقس الفاعل دائماً [[es]]: [[Heute regnet es.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصفة من [[die Sonne]]؟',
      answer: 'sonnig',
      distractors: ['sonnlich', 'sonnen'],
      optionsAreGerman: true,
      explanation: 'نضيف [[-ig]]: [[Sonne → sonnig]].',
    ),
    FillBlankExercise(
      sentence: 'Es ___ 30 Grad.',
      translation: 'الحرارة 30 درجة.',
      answer: 'sind',
      distractors: ['ist', 'hat'],
      explanation: 'مع عدد الدرجات نقول [[Es sind … Grad]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى السؤال؟',
      german: 'Wie ist das Wetter in Hamburg?',
      answer: 'كيف الطقس في هامبورغ؟',
      distractors: ['كم الساعة في هامبورغ؟', 'أين هامبورغ؟'],
      explanation: '[[das Wetter]] = الطقس. [[Wie ist das Wetter?]]',
    ),
    WordOrderExercise(
      sentence: 'Im Winter schneit es oft.',
      translation: 'في الشتاء تثلج كثيراً.',
      explanation: '[[Im Winter]] أولاً، ثم الفعل [[schneit]]، ثم [[es]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Morgen schneit es.',
      distractors: ['Morgen schneit.', 'Morgen es schneit.'],
      optionsAreGerman: true,
      topic: 'es',
    ),
    FillBlankExercise(
      sentence: 'Heute ist es ___. Ich brauche eine Mütze.',
      translation: 'الجوّ عاصف اليوم. أحتاج طاقية.',
      answer: 'windig',
      distractors: ['windlich', 'Wind'],
      topic: 'ig',
    ),
    FillBlankExercise(
      sentence: 'Wie ___ ist es? – Es sind zehn Grad.',
      translation: 'كم درجة الحرارة؟ – عشر درجات.',
      answer: 'warm',
      distractors: ['spät', 'viel'],
      topic: 'question',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Es ist bewölkt und kühl.',
      answer: 'الجوّ غائم ومنعش.',
      distractors: ['الجوّ مشمس وحارّ.', 'إنها تمطر وتثلج.'],
      topic: 'question',
    ),
    WordOrderExercise(
      sentence: 'Es ist heute sehr heiß.',
      translation: 'الجوّ حارّ جداً اليوم.',
      topic: 'es',
    ),
  ],
  support: [
    // ── es ──
    FillBlankExercise(
      sentence: 'Im Januar schneit ___ in Berlin.',
      translation: 'في يناير تثلج في برلين.',
      answer: 'es',
      distractors: ['er', 'das'],
      topic: 'es',
      explanation: 'أفعال الطقس مع [[es]]: [[schneit es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es regnet seit zwei Tagen.',
      distractors: ['Regnet seit zwei Tagen.', 'Er regnet seit zwei Tagen.'],
      optionsAreGerman: true,
      topic: 'es',
      explanation: 'لا نحذف [[es]] أبداً مع أفعال الطقس.',
    ),
    WordOrderExercise(
      sentence: 'Hoffentlich regnet es morgen nicht.',
      translation: 'أتمنّى ألّا تمطر غداً.',
      topic: 'es',
      explanation: 'بعد [[Hoffentlich]] الفعل [[regnet]] ثم [[es]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «إنها تمطر»',
      answer: 'Es regnet',
      topic: 'es',
      explanation: '[[Es regnet.]] — الفاعل [[es]] والفعل [[regnen]].',
    ),
    FillBlankExercise(
      sentence: '___ ist kalt heute.',
      translation: 'الجوّ بارد اليوم.',
      answer: 'Es',
      distractors: ['Er', 'Sie'],
      topic: 'es',
      explanation: 'نصف الطقس بـ[[Es ist …]]',
    ),
    // ── -ig ──
    MultipleChoiceExercise(
      prompt: 'ما الصفة من [[der Nebel]]؟',
      answer: 'neblig',
      distractors: ['nebelich', 'nebeln'],
      optionsAreGerman: true,
      topic: 'ig',
      explanation: '[[Nebel]] + [[-ig]] = [[neblig]] (يسقط [[e]]).',
    ),
    FillBlankExercise(
      sentence: 'Am Strand ist es heute ___.',
      translation: 'على الشاطئ الجوّ مشمس اليوم.',
      answer: 'sonnig',
      distractors: ['Sonne', 'sonnen'],
      topic: 'ig',
      explanation: 'نحتاج صفة بعد [[ist]]: [[sonnig]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم الذي جاءت منه [[windig]]؟',
      answer: 'der Wind',
      distractors: ['das Wetter', 'der Winter'],
      optionsAreGerman: true,
      topic: 'ig',
      explanation: '[[der Wind]] + [[-ig]] = [[windig]].',
    ),
    TypingExercise(
      prompt: 'اكتب الصفة «عاصف»',
      answer: 'windig',
      topic: 'ig',
      explanation: '[[Wind]] + [[-ig]] = [[windig]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة غير مصنوعة بـ[[-ig]]؟',
      answer: 'bewölkt',
      distractors: ['sonnig', 'windig'],
      optionsAreGerman: true,
      topic: 'ig',
      explanation: '[[bewölkt]] (غائم) من [[die Wolke]]، لكن بصيغة أخرى.',
    ),
    // ── السؤال والجواب ──
    MultipleChoiceExercise(
      prompt: 'كيف تسأل عن الطقس؟',
      answer: 'Wie ist das Wetter?',
      distractors: ['Was ist das Wetter?', 'Wo ist das Wetter?'],
      optionsAreGerman: true,
      topic: 'question',
      explanation: '[[Wie ist das Wetter?]] = كيف الطقس؟',
    ),
    FillBlankExercise(
      sentence: 'Es sind minus fünf ___.',
      translation: 'الحرارة خمس درجات تحت الصفر.',
      answer: 'Grad',
      distractors: ['Grade', 'Uhr'],
      topic: 'question',
      explanation: '[[Grad]] لا تتغيّر بعد الأعداد: [[fünf Grad]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Die Sonne scheint und es ist warm.',
      answer: 'الشمس ساطعة والجوّ دافئ.',
      distractors: ['الشمس غائبة والجوّ بارد.', 'إنها تمطر والجوّ دافئ.'],
      topic: 'question',
      explanation: '[[scheinen]] = تسطع، و[[warm]] = دافئ.',
    ),
    FillBlankExercise(
      sentence: 'Wie viel ___ sind es heute?',
      translation: 'كم درجة الحرارة اليوم؟',
      answer: 'Grad',
      distractors: ['Uhr', 'Wetter'],
      topic: 'question',
      explanation: 'نسأل عن الحرارة بـ[[Wie viel Grad sind es?]]',
    ),
    WordOrderExercise(
      sentence: 'Wie ist das Wetter in Tunis?',
      translation: 'كيف الطقس في تونس؟',
      topic: 'question',
      explanation: '[[Wie]] ثم [[ist]] ثم [[das Wetter]].',
    ),
  ],
  words: a1WeatherWords,
);

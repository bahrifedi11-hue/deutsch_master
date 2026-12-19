import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_past_perfect.dart';

const b1PastPerfect = Lesson(
  id: 'b1-04-past-perfect',
  levelCode: 'B1',
  title: 'حوادث صغيرة: ما حدث قبل الماضي',
  titleGerman: 'Plusquamperfekt',
  sections: [
    ExplanationSection(
      title: 'الشكل',
      body:
          'Plusquamperfekt مثل Perfekt، لكنّ الفعل المساعد في Präteritum: '
          '[[hatte]] أو [[war]] + Partizip II في الآخر:',
      phrases: [
        Phrase('Ich habe gegessen. → Ich hatte gegessen.', 'كنت قد أكلت.'),
        Phrase(
          'Der Zug ist abgefahren. → Der Zug war abgefahren.',
          'كان القطار قد انطلق.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'hatte أم war؟',
      body:
          'القاعدة نفسها كما في Perfekt: [[war]] مع أفعال الحركة إلى مكان '
          'وتغيّر الحالة، و[[hatte]] مع بقيّة الأفعال:\n'
          '[[Sie war schon gegangen.]] · [[Er war eingeschlafen.]]\n'
          '[[Wir hatten alles vergessen.]]',
    ),
    ExplanationSection(
      title: 'حدثان في الماضي',
      body:
          'نستعمله لما حدث أوّلاً. والحدث الثاني في Präteritum (أو Perfekt في '
          'الكلام):\n'
          '[[Als ich ankam, war der Zug schon abgefahren.]]\n'
          'انطلق القطار أوّلاً، ثمّ وصلتُ أنا. وكثيراً ما نجد معه [[schon]] '
          '(من قبل) أو [[gerade]] (للتوّ).',
    ),
  ],
  examples: [
    Phrase(
      'Als ich am Bahnhof ankam, war der Zug schon abgefahren.',
      'عندما وصلت إلى المحطّة كان القطار قد انطلق.',
    ),
    Phrase(
      'Ich war müde, weil ich schlecht geschlafen hatte.',
      'كنت متعباً لأنّني كنت قد نمت نوماً سيّئاً.',
    ),
    Phrase(
      'Die Straße war nass, denn es hatte geregnet.',
      'كان الطريق مبلّلاً لأنّ المطر كان قد نزل.',
    ),
    Phrase(
      'Wir standen vor der Tür: Ich hatte den Schlüssel vergessen.',
      'وقفنا أمام الباب: كنت قد نسيت المفتاح.',
    ),
    Phrase(
      'Das Handy fiel ins Wasser. Ich hatte es gerade erst gekauft!',
      'سقط الهاتف في الماء. وكنت قد اشتريته للتوّ!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich hatte keinen Hunger, weil ich schon gegessen ___.',
      translation: 'لم أكن جائعاً لأنّني كنت قد أكلت.',
      answer: 'hatte',
      distractors: ['war', 'hatten'],
      explanation:
          '[[essen]] مع [[haben]]، وفي Plusquamperfekt: [[gegessen hatte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حدث أوّلاً؟',
      german: 'Als wir kamen, hatte Lena schon gekocht.',
      answer: 'طبخت لينا',
      distractors: ['جئنا نحن', 'حدث الاثنان معاً'],
      explanation: '[[hatte gekocht]] هو الحدث الأوّل، و[[kamen]] بعده.',
    ),
    FillBlankExercise(
      sentence: 'Der Bus ___ schon abgefahren, als ich kam.',
      translation: 'كانت الحافلة قد انطلقت عندما جئت.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      explanation: '[[abfahren]] حركة، فهو مع [[sein]]: [[war abgefahren]].',
    ),
    WordOrderExercise(
      sentence: 'Er hatte das Auto nicht gesehen.',
      translation: 'لم يكن قد رأى السيّارة.',
      explanation: '[[hatte]] في المكان الثاني، و[[gesehen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie war müde, weil sie lange gearbeitet ___.]] (haben)',
      answer: 'hatte',
      explanation: 'بعد [[weil]] يأتي الفعل المساعد في الآخر: [[hatte]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir ___ das Auto gerade gewaschen, da regnete es.',
      translation: 'كنّا قد غسلنا السيّارة للتوّ، فنزل المطر.',
      answer: 'hatten',
      distractors: ['hatte', 'hattet'],
      topic: 'plusquamperfekt-form',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder ___ schon eingeschlafen, als der Film anfing.',
      translation: 'كان الأطفال قد ناموا عندما بدأ الفيلم.',
      answer: 'waren',
      distractors: ['hatten', 'wurden'],
      topic: 'hatte-or-war',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Als ich nach Hause kam, hatte er schon gegessen.',
      distractors: [
        'Als ich nach Hause kam, war er schon gegessen.',
        'Als ich nach Hause kam, hatte er schon essen.',
      ],
      optionsAreGerman: true,
      topic: 'hatte-or-war',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حدث أوّلاً؟',
      german: 'Ich rief Paul an, aber er war schon weggegangen.',
      answer: 'خرج باول',
      distractors: ['اتّصلتُ بباول', 'حدث الاثنان معاً'],
      topic: 'order-of-events',
    ),
    WordOrderExercise(
      sentence: 'Der Zug war schon abgefahren.',
      translation: 'كان القطار قد انطلق.',
      topic: 'plusquamperfekt-form',
    ),
  ],
  support: [
    // ── الشكل ──
    MultipleChoiceExercise(
      prompt: 'ما Plusquamperfekt من [[ich habe gekauft]]؟',
      answer: 'ich hatte gekauft',
      distractors: ['ich habe gekaufte', 'ich war gekauft'],
      optionsAreGerman: true,
      topic: 'plusquamperfekt-form',
      explanation: '[[habe]] تصير [[hatte]]، وPartizip II لا يتغيّر.',
    ),
    FillBlankExercise(
      sentence: 'Du hattest den Termin schon wieder ___.',
      translation: 'كنت قد نسيت الموعد مرّة أخرى.',
      answer: 'vergessen',
      distractors: ['vergaßt', 'vergisst'],
      topic: 'plusquamperfekt-form',
      explanation: 'بعد [[hattest]] يأتي Partizip II: [[vergessen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ihr ___ schon angefangen.]] (haben، Plusquamperfekt)',
      answer: 'hattet',
      topic: 'plusquamperfekt-form',
      explanation: 'مع [[ihr]]: [[hattet]].',
    ),
    WordOrderExercise(
      sentence: 'Sie hatte ihren Pass verloren.',
      translation: 'كانت قد فقدت جواز سفرها.',
      topic: 'plusquamperfekt-form',
      explanation: '[[hatte]] ثانياً، و[[verloren]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Er war traurig, weil sein Team verloren ___.',
      translation: 'كان حزيناً لأنّ فريقه كان قد خسر.',
      answer: 'hatte',
      distractors: ['hatten', 'hattet'],
      topic: 'plusquamperfekt-form',
      explanation: 'الفاعل [[sein Team]] مفرد: [[hatte]] في آخر جملة [[weil]].',
    ),
    // ── hatte أم war ──
    FillBlankExercise(
      sentence: 'Maria ___ schon nach Hause gegangen.',
      translation: 'كانت ماريا قد ذهبت إلى البيت.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      topic: 'hatte-or-war',
      explanation: '[[gehen]] حركة إلى مكان: [[war gegangen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأخذ [[war]] في Plusquamperfekt؟',
      answer: 'ankommen',
      distractors: ['kaufen', 'schreiben'],
      optionsAreGerman: true,
      topic: 'hatte-or-war',
      explanation: '[[Sie war angekommen.]] لكن [[Sie hatte geschrieben.]]',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ die Rechnung schon bezahlt.',
      translation: 'كنّا قد دفعنا الفاتورة.',
      answer: 'hatten',
      distractors: ['waren', 'wurden'],
      topic: 'hatte-or-war',
      explanation: '[[bezahlen]] مع [[haben]]: [[hatten bezahlt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ zu spät aufgestanden.]] (hatte / war)',
      answer: 'war',
      topic: 'hatte-or-war',
      explanation: '[[aufstehen]] مع [[sein]]: [[war aufgestanden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er war mit dem Rad gefahren.',
      distractors: [
        'Er hatte mit dem Rad gefahren.',
        'Er war mit dem Rad fahren.',
      ],
      optionsAreGerman: true,
      topic: 'hatte-or-war',
      explanation: '[[fahren]] حركة: [[war gefahren]].',
    ),
    // ── أيّ حدث أوّلاً ──
    MultipleChoiceExercise(
      prompt: 'ماذا حدث أوّلاً؟',
      german: 'Sie weinte, weil sie ihren Ring verloren hatte.',
      answer: 'فقدت خاتمها',
      distractors: ['بكت', 'حدث الاثنان معاً'],
      topic: 'order-of-events',
      explanation: 'الحدث الأوّل في Plusquamperfekt: [[verloren hatte]].',
    ),
    FillBlankExercise(
      sentence: 'Als die Polizei kam, ___ der Fahrer schon weggelaufen.',
      translation: 'عندما جاءت الشرطة كان السائق قد هرب.',
      answer: 'war',
      distractors: ['ist', 'wird'],
      topic: 'order-of-events',
      explanation: 'هرب السائق قبل مجيء الشرطة: [[war weggelaufen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل Plusquamperfekt؟',
      answer: 'لما حدث قبل حدث آخر في الماضي',
      distractors: ['لكلّ ما حدث أمس', 'لما سيحدث غداً'],
      topic: 'order-of-events',
      explanation: '[[Als ich kam, hatte sie schon gegessen.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'وصلتُ بعد بداية الفيلم. أيّ جملة تقول ذلك؟',
      answer: 'Als ich kam, hatte der Film schon angefangen.',
      distractors: [
        'Ich war schon gekommen, als der Film anfing.',
        'Als der Film anfing, war ich schon da.',
      ],
      optionsAreGerman: true,
      topic: 'order-of-events',
      explanation:
          'بدأ الفيلم أوّلاً: [[hatte angefangen]]، ثمّ جئتُ: [[kam]].',
    ),
    WordOrderExercise(
      sentence: 'Als wir ankamen, hatten die Gäste schon gegessen.',
      translation: 'عندما وصلنا كان الضيوف قد أكلوا.',
      topic: 'order-of-events',
      explanation:
          'بعد جملة [[als]] يأتي الفعل [[hatten]] أوّلاً، و[[gegessen]] في '
          'الآخر.',
    ),
  ],
  words: b1PastPerfectWords,
);

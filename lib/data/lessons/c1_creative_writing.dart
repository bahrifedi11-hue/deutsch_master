import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_creative_writing.dart';

const c1CreativeWriting = Lesson(
  id: 'c1-54-creative-writing',
  levelCode: 'C1',
  title: 'الكتابة الإبداعية',
  titleGerman: 'Kreatives Schreiben',
  sections: [
    ExplanationSection(
      title: 'نُري ولا نقول',
      body: 'بدل اسم الشعور نصف ما يراه القارئ:',
      phrases: [
        Phrase(
          'Statt: Sie hatte Angst. → Ihre Hände zitterten, und sie hielt '
              'den Atem an.',
          'بدل «كانت خائفة»: ارتجفت يداها وحبست أنفاسها.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحواسّ الخمس',
      body:
          'الرؤية والسمع والشمّ واللمس والذوق. تفصيلان دقيقان أفضل من عشرة '
          'عامّة:',
      phrases: [
        Phrase(
          'Der Keller roch modrig, und irgendwo tropfte Wasser.',
          'كانت رائحة القبو عفنة، وفي مكان ما كان الماء يقطر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحوار',
      body: 'أفعال متنوّعة بعد الكلام، وأحياناً حركة بدل فعل القول:',
      phrases: [
        Phrase(
          '„Geh nicht.“ Er stellte sich vor die Tür.',
          '«لا تذهبي». ووقف أمام الباب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الإيقاع',
      body: 'ننوّع بداية الجمل وطولها. جملة قصيرة بعد طويلة تشدّ الانتباه:',
      phrases: [
        Phrase(
          'Den ganzen Abend hatte sie am Fenster gesessen und auf die '
              'Straße geschaut. Niemand kam.',
          'جلست طوال المساء عند النافذة تنظر إلى الشارع. لم يأتِ أحد.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Seine Knie wurden weich.', 'خارت ركبتاه. (خوف)'),
    Phrase(
      'Es duftete nach Zimt und frischem Brot.',
      'فاحت رائحة القرفة والخبز الطازج.',
    ),
    Phrase(
      'Die alte Treppe knarrte bei jedem Schritt.',
      'كان الدرج القديم يصرّ مع كل خطوة.',
    ),
    Phrase('Die Wolle kratzte auf der Haut.', 'كان الصوف يخدش الجلد.'),
    Phrase('Dann war es still.', 'ثم ساد الصمت.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تُري ولا تقول؟ (غضب)',
      answer: 'Er knallte die Tür zu.',
      distractors: ['Er war sehr wütend.', 'Er hatte ein böses Gefühl.'],
      optionsAreGerman: true,
      explanation: 'نرى الغضب في الحركة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حاسّة هنا؟',
      german: 'Es roch nach nassem Hund.',
      answer: 'الشمّ',
      distractors: ['السمع', 'الذوق'],
      explanation: '[[riechen nach]] = تنبعث منه رائحة.',
    ),
    FillBlankExercise(
      sentence: 'Das trockene Holz ___ im Feuer.',
      translation: 'كان الحطب اليابس يطقطق في النار.',
      answer: 'knisterte',
      distractors: ['duftete', 'murmelte'],
      explanation: 'صوت النار: [[knistern]].',
    ),
    WordOrderExercise(
      sentence: 'Sie hielt den Atem an und lauschte.',
      translation: 'حبست أنفاسها وأصغت.',
      explanation: '[[den Atem anhalten]]: [[an]] قبل [[und]].',
    ),
    TypingExercise(
      prompt: 'أكمل بـPräteritum من [[duften]]: [[Die Rosen ___ süß.]]',
      answer: 'dufteten',
      explanation: 'الجذر ينتهي بـ[[t]] فنضيف [[e]]: [[dufteten]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تُري ولا تقول؟ (تعب)',
      answer: 'Ihr fielen beim Essen die Augen zu.',
      distractors: ['Sie war furchtbar müde.', 'Sie fühlte sich nicht wach.'],
      optionsAreGerman: true,
      topic: 'show',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حاسّة هنا؟',
      german: 'Der Stoff war samtig und warm.',
      answer: 'اللمس',
      distractors: ['السمع', 'الشمّ'],
      topic: 'senses',
    ),
    FillBlankExercise(
      sentence: 'Die alte Tür ___, als er sie öffnete.',
      translation: 'صرّ الباب القديم عندما فتحه.',
      answer: 'knarrte',
      distractors: ['duftete', 'murmelte'],
      topic: 'senses',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل بعد عدّة جمل طويلة؟',
      answer: 'نكتب جملة قصيرة',
      distractors: ['نكتب جملة أطول', 'نكرّر الجملة نفسها'],
      topic: 'rhythm',
    ),
    WordOrderExercise(
      sentence: '„Komm rein“, flüsterte sie und lächelte.',
      translation: 'همست مبتسمة: «ادخل».',
      topic: 'dialogue',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا نرى هنا؟',
      german: 'Er kaute an den Nägeln und sah ständig auf die Uhr.',
      answer: 'توتّراً',
      distractors: ['فرحاً', 'نوماً'],
      topic: 'show',
      explanation: 'الحركة تكشف الشعور بلا اسمه.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تُري ولا تقول؟ (برد)',
      answer: 'Sein Atem wurde zu kleinen Wolken.',
      distractors: ['Es war sehr kalt.', 'Er fand es kalt.'],
      optionsAreGerman: true,
      topic: 'show',
      explanation: 'نرى البرد في النفَس.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نحسّن هذه الجملة؟',
      german: 'Sie war glücklich.',
      answer: 'Sie tanzte barfuß durch die Küche.',
      distractors: ['Sie war sehr, sehr glücklich.', 'Sie fühlte Glück.'],
      optionsAreGerman: true,
      topic: 'show',
      explanation: 'نُري الفرح في حركة.',
    ),
    WordOrderExercise(
      sentence: 'Seine Hände zitterten beim Schreiben.',
      translation: 'ارتجفت يداه وهو يكتب.',
      topic: 'show',
      explanation: 'تفصيل جسدي بدل اسم الشعور.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حاسّة هنا؟',
      german: 'Die Suppe war salzig und scharf.',
      answer: 'الذوق',
      distractors: ['اللمس', 'السمع'],
      topic: 'senses',
      explanation: 'المالح والحارّ: ذوق.',
    ),
    FillBlankExercise(
      sentence: 'Das Licht war so ___, dass er die Augen schloss.',
      translation: 'كان الضوء ساطعاً لدرجة أنّه أغمض عينيه.',
      answer: 'grell',
      distractors: ['schummrig', 'dunkel'],
      topic: 'senses',
      explanation: '[[grell]] = ساطع يؤذي العين.',
    ),
    FillBlankExercise(
      sentence: 'Seine Hände waren ___ wie Baumrinde.',
      translation: 'كانت يداه خشنتين كلحاء الشجر.',
      answer: 'rau',
      distractors: ['samtig', 'glatt'],
      topic: 'senses',
      explanation: '[[rau]] = خشن.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب الأوراق في الريح؟',
      answer: 'rascheln',
      distractors: ['knarren', 'brüllen'],
      optionsAreGerman: true,
      topic: 'senses',
      explanation: 'صوت الورق: [[rascheln]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نتجنّب تكرار [[sagte]]؟',
      answer: 'نستعمل حركة أو فعلاً آخر',
      distractors: ['نكتب [[sagte]] في كل سطر', 'نحذف الحوار'],
      topic: 'dialogue',
      explanation: 'مثل: [[Er hob die Schultern. „Vielleicht.“]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب صوتاً غاضباً عالياً؟',
      german: '„Raus hier!“, … er.',
      answer: 'brüllte',
      distractors: ['flüsterte', 'murmelte'],
      optionsAreGerman: true,
      topic: 'dialogue',
      explanation: '[[brüllen]] = يصرخ بأعلى صوته.',
    ),
    FillBlankExercise(
      sentence: '„Ich weiß es nicht“, ___ sie leise vor sich hin.',
      translation: 'تمتمت بصوت خافت: «لا أعرف».',
      answer: 'murmelte',
      distractors: ['brüllte', 'schrie'],
      topic: 'dialogue',
      explanation: '[[vor sich hin murmeln]] = يتمتم لنفسه.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عيب هذا المقطع؟',
      german: 'Er stand auf. Er ging raus. Er sah den Hund.',
      answer: 'كل الجمل تبدأ بـ[[Er]]',
      distractors: ['الجمل طويلة', 'الزمن خاطئ'],
      topic: 'rhythm',
      explanation: 'ننوّع بداية الجمل.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف ننوّع البداية؟',
      german: 'Er ging am Abend hinaus.',
      answer: 'Am Abend ging er hinaus.',
      distractors: ['Er ging hinaus am Abend.', 'Er ging hinaus.'],
      optionsAreGerman: true,
      topic: 'rhythm',
      explanation: 'نضع الزمن في المكان الأول.',
    ),
    WordOrderExercise(
      sentence: 'Draußen heulte der Wind um das Haus.',
      translation: 'في الخارج كانت الريح تعوي حول البيت.',
      topic: 'rhythm',
      explanation: 'نبدأ بالمكان بدل الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ نهاية تترك أثراً أقوى بعد جملة طويلة؟',
      german:
          'Stundenlang suchte sie im Wald, rief seinen Namen, fragte '
          'jeden. …',
      answer: 'Nichts.',
      distractors: [
        'Sie suchte und rief und fragte danach noch lange weiter.',
        'Der Wald war nämlich ein ziemlich großer Wald.',
      ],
      optionsAreGerman: true,
      topic: 'rhythm',
      explanation: 'كلمة واحدة بعد جملة طويلة تشدّ الانتباه.',
    ),
  ],
  words: c1CreativeWritingWords,
);

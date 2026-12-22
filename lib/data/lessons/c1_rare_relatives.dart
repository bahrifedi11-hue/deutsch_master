import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_rare_relatives.dart';

const c1RareRelatives = Lesson(
  id: 'c1-18-rare-relatives',
  levelCode: 'C1',
  title: 'derjenige و derselbe و dergleichen',
  titleGerman: 'Demonstrativa der Schriftsprache',
  sections: [
    ExplanationSection(
      title: 'derjenige, der …',
      body:
          '«ذلك الذي». الجزء الأول [[der-]] يتصرّف كأداة، و[[-jenig-]] '
          'ينتهي كصفة بعد الأداة:',
      phrases: [
        Phrase(
          'Derjenige, der zuletzt geht, macht das Licht aus.',
          'من يخرج أخيراً يطفئ النور.',
        ),
        Phrase(
          'Ich danke denjenigen, die geholfen haben.',
          'أشكر أولئك الذين ساعدوا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'derselbe أم der gleiche؟',
      body:
          '[[derselbe]]: الشيء نفسه بعينه. [[der gleiche]]: شيء آخر من '
          'النوع نفسه:',
      phrases: [
        Phrase('Wir wohnen in demselben Haus.', 'نسكن في البيت نفسه.'),
        Phrase('Sie trägt die gleiche Jacke wie ich.', 'تلبس سترة مثل سترتي.'),
      ],
    ),
    ExplanationSection(
      title: 'Genitiv: dessen و deren و derer',
      body: '[[deren]] تعود إلى ما سبق، و[[derer, die …]] تشير إلى ما يأتي:',
      phrases: [
        Phrase(
          'Er traf seine Freunde und deren Kinder.',
          'التقى بأصدقائه وأطفالهم.',
        ),
        Phrase(
          'Die Zahl derer, die auswandern, steigt.',
          'يرتفع عدد الذين يهاجرون.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'dergleichen',
      body: '«شيء من هذا القبيل»، ولا تتغيّر:',
      phrases: [
        Phrase(
          'So etwas habe ich nie gesagt, nichts dergleichen.',
          'لم أقل هذا قطّ، ولا شيئاً من هذا القبيل.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Diejenigen, die schon gegessen haben, können gehen.',
      'الذين أكلوا يمكنهم الذهاب.',
    ),
    Phrase('Es ist immer derselbe Fehler.', 'إنّه الخطأ نفسه دائماً.'),
    Phrase(
      'Sie fragte denjenigen, der neben ihr saß.',
      'سألت الشخص الجالس بجانبها.',
    ),
    Phrase(
      'Das Schicksal derer, die geblieben sind, kennt niemand.',
      'لا أحد يعرف مصير الذين بقوا.',
    ),
    Phrase(
      'Kaffee, Tee und dergleichen gibt es im ersten Stock.',
      'القهوة والشاي وما شابه في الطابق الأول.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___, der den Ring findet, bekommt 50 Euro.',
      translation: 'من يجد الخاتم يحصل على 50 يورو.',
      answer: 'Derjenige',
      distractors: ['Demjenigen', 'Denjenigen'],
      explanation: 'فاعل مفرد مذكّر: [[derjenige]].',
    ),
    FillBlankExercise(
      sentence: 'Ich helfe ___, die Hilfe brauchen.',
      translation: 'أساعد أولئك الذين يحتاجون إلى مساعدة.',
      answer: 'denjenigen',
      distractors: ['diejenigen', 'derjenige'],
      explanation: '[[helfen]] مع Dativ الجمع: [[denjenigen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[derselbe]]؟',
      answer: 'عندما نقصد الشيء بعينه',
      distractors: ['عندما نقصد شيئاً يشبهه', 'عندما نقصد شيئاً مختلفاً'],
      explanation: 'الشيء الواحد نفسه: [[derselbe]].',
    ),
    WordOrderExercise(
      sentence: 'Diejenigen, die warten, bekommen einen Kaffee.',
      translation: 'الذين ينتظرون يحصلون على قهوة.',
      explanation: 'الموصول بين فاصلتين بعد [[diejenigen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Die Meinung ___, die nicht hier sind, '
          'fehlt.]] (Genitiv الجمع)',
      answer: 'derer',
      explanation: '[[derer, die …]] تشير إلى ما يأتي بعدها.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Man sollte ___ danken, der angerufen hat.',
      translation: 'ينبغي أن نشكر الشخص الذي اتّصل.',
      answer: 'demjenigen',
      distractors: ['denjenigen', 'derjenige'],
      topic: 'jenig',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعني «البيت الواحد نفسه»؟',
      answer: 'Wir wohnen in demselben Haus.',
      distractors: [
        'Wir wohnen in ähnlichen Häusern.',
        'Wir wohnen in dem gleichen Haustyp.',
      ],
      optionsAreGerman: true,
      topic: 'same',
    ),
    FillBlankExercise(
      sentence: 'Sie besuchte ihre Tante und ___ Mann.',
      translation: 'زارت خالتها وزوجها.',
      answer: 'deren',
      distractors: ['dessen', 'derer'],
      topic: 'genitive',
    ),
    FillBlankExercise(
      sentence: 'Er hat nie gelogen oder ___ getan.',
      translation: 'لم يكذب قطّ ولم يفعل شيئاً من هذا القبيل.',
      answer: 'dergleichen',
      distractors: ['desgleichen wie', 'derjenige'],
      topic: 'such',
    ),
    WordOrderExercise(
      sentence: 'Derjenige, der das weiß, bekommt einen Preis.',
      translation: 'من يعرف هذا يحصل على جائزة.',
      topic: 'jenig',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___, die zuerst kommt, wählt den Platz.',
      translation: 'التي تأتي أولاً تختار المكان.',
      answer: 'Diejenige',
      distractors: ['Derjenige', 'Dasjenige'],
      topic: 'jenig',
      explanation: 'الموصول [[die … kommt]] مفرد مؤنّث: [[diejenige]].',
    ),
    FillBlankExercise(
      sentence: 'Ich kenne ___, der das Bild gemalt hat.',
      translation: 'أعرف الشخص الذي رسم اللوحة.',
      answer: 'denjenigen',
      distractors: ['demjenigen', 'derjenige'],
      topic: 'jenig',
      explanation: '[[kennen]] مع Akkusativ: [[denjenigen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'mit denjenigen, die bleiben',
      distractors: [
        'mit diejenigen, die bleiben',
        'mit denjenige, die bleiben',
      ],
      optionsAreGerman: true,
      topic: 'jenig',
      explanation: '[[mit]] + Dativ الجمع: [[denjenigen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___, die rauchen, müssen nach draußen '
          'gehen.]] (الذين)',
      answer: 'Diejenigen',
      topic: 'jenig',
      explanation: 'فاعل جمع: [[diejenigen]].',
    ),
    FillBlankExercise(
      sentence: 'Er sagt seit Jahren immer ___ Satz.',
      translation: 'يقول الجملة نفسها منذ سنوات.',
      answer: 'denselben',
      distractors: ['derselbe', 'demselben'],
      topic: 'same',
      explanation: 'Akkusativ مذكّر: [[den]] + [[selben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟',
      german: 'Er fährt das gleiche Auto wie ich.',
      answer: 'سيّارتان من النوع نفسه',
      distractors: ['سيّارة واحدة نتقاسمها', 'سيّارتان مختلفتان'],
      topic: 'same',
      explanation: '[[das gleiche]] = مثله، لا هو نفسه.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir sind in derselben Klasse.',
      distractors: [
        'Wir sind in dieselbe Klasse.',
        'Wir sind in die selben Klasse.',
      ],
      optionsAreGerman: true,
      topic: 'same',
      explanation: '[[in]] + Dativ مؤنّث: [[derselben]] كلمة واحدة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sie und ihr Bruder haben am ___ Tag '
          'Geburtstag.]] (نفس)',
      answer: 'selben',
      topic: 'same',
      explanation: '[[am selben Tag]]: بعد [[am]] تُكتب منفصلة.',
    ),
    FillBlankExercise(
      sentence: 'Mein Nachbar und ___ Hund gehen spazieren.',
      translation: 'جاري وكلبه يتنزّهان.',
      answer: 'dessen',
      distractors: ['deren', 'derer'],
      topic: 'genitive',
      explanation: 'يعود إلى مذكّر مفرد: [[dessen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Zahl ___, die Hilfe suchen, wächst.',
      translation: 'يزداد عدد الذين يطلبون المساعدة.',
      answer: 'derer',
      distractors: ['deren', 'dessen'],
      topic: 'genitive',
      explanation: 'قبل جملة موصولة تأتي [[derer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'على من تعود [[deren]]؟',
      german: 'Sie traf die Nachbarin und deren Tochter.',
      answer: 'على الجارة',
      distractors: ['على [[sie]]', 'على الابنة'],
      topic: 'genitive',
      explanation: '[[deren]] تعود إلى آخر اسم مؤنّث مذكور.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[dergleichen]]؟',
      german: 'Ich esse kein Fleisch, keine Wurst und nichts dergleichen.',
      answer: 'شيء من هذا القبيل',
      distractors: ['شيء أفضل', 'شيء آخر تماماً'],
      topic: 'such',
      explanation: '[[dergleichen]] = أشياء مشابهة.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Es gab Bonbons, Kekse und ___.]] (وما شابه)',
      answer: 'dergleichen',
      topic: 'such',
      explanation: 'كلمة لا تتغيّر في آخر القائمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat nichts dergleichen gesagt.',
      distractors: [
        'Er hat nichts derjenige gesagt.',
        'Er hat nichts derselbe gesagt.',
      ],
      optionsAreGerman: true,
      topic: 'such',
      explanation: 'بعد [[nichts]] تأتي [[dergleichen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe nichts dergleichen gehört.',
      translation: 'لم أسمع شيئاً من هذا القبيل.',
      topic: 'such',
      explanation: '[[nichts dergleichen]] قبل Partizip II.',
    ),
  ],
  words: c1RareRelativesWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_prefixes_ver_zer_miss.dart';

const b2PrefixesVerZerMiss = Lesson(
  id: 'b2-32-prefixes-ver-zer-miss',
  levelCode: 'B2',
  title: 'البادئات ver- و zer- و miss-',
  titleGerman: 'Untrennbare Präfixe II',
  sections: [
    ExplanationSection(
      title: 'البادئة ver-: خطأ',
      body: '[[sich]] + [[ver-]] + فعل يعني غالباً أنّنا أخطأنا في هذا الفعل:',
      phrases: [
        Phrase('Ich habe mich verfahren.', 'ضللت الطريق بالسيارة.'),
        Phrase('Du hast dich verrechnet.', 'أخطأت في الحساب.'),
      ],
    ),
    ExplanationSection(
      title: 'البادئة ver-: تغيّر',
      body: 'من الصفة (غالباً في صيغة المقارنة) نصنع فعلاً يعني «يجعله أكثر»:',
      phrases: [
        Phrase(
          'länger → verlängern: Wir verlängern den Vertrag.',
          'نمدّد العقد.',
        ),
        Phrase(
          'besser → verbessern: Sie verbessert ihr Deutsch.',
          'تحسّن لغتها الألمانية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'البادئة zer-',
      body: 'الشيء يصير قطعاً أو يتلف:',
      phrases: [
        Phrase('Er hat den Brief zerrissen.', 'مزّق الرسالة.'),
        Phrase('Das Glas ist zerbrochen.', 'انكسرت الكأس.'),
      ],
    ),
    ExplanationSection(
      title: 'البادئة miss-',
      body: 'معنى سلبي أو فاشل:',
      phrases: [
        Phrase('Der Kuchen ist mir misslungen.', 'لم تنجح معي الكعكة.'),
        Phrase('Er missachtet die Regeln.', 'يتجاهل القواعد.'),
      ],
    ),
    ExplanationSection(
      title: 'غير منفصلة',
      body: 'مثل [[be-, ent-, er-]]: لا تنفصل، وPartizip II بلا [[ge-]].',
      phrases: [
        Phrase('Der Text wurde stark vereinfacht.', 'بُسّط النص كثيراً.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Entschuldigung, ich habe mich versprochen.',
      'عذراً، أخطأت في الكلام.',
    ),
    Phrase(
      'Die neue Straße verkürzt den Weg um zehn Minuten.',
      'يقصّر الطريق الجديد المسافة عشر دقائق.',
    ),
    Phrase('Das Wetter hat sich plötzlich verschlechtert.', 'ساء الطقس فجأة.'),
    Phrase('Die alte Mauer zerfällt langsam.', 'يتهدّم السور القديم ببطء.'),
    Phrase('Er hat unser Vertrauen missbraucht.', 'أساء استغلال ثقتنا.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir sind zu spät, weil wir uns ___ haben.',
      translation: 'تأخّرنا لأنّنا ضللنا الطريق بالسيارة.',
      answer: 'verfahren',
      distractors: ['gefahren', 'zerfahren'],
      explanation: '[[sich verfahren]] = يضلّ الطريق أثناء القيادة.',
    ),
    FillBlankExercise(
      sentence: 'kürzer → Wir müssen den Text ___.',
      translation: 'علينا أن نقصّر النص.',
      answer: 'verkürzen',
      distractors: ['kürzer', 'zerkürzen'],
      explanation: 'من صيغة المقارنة [[kürzer]] مع [[ver-]]: [[verkürzen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي بادئة مناسبة؟',
      german: 'Der Hund hat das Kissen in tausend Stücke ___rissen.',
      answer: 'zer',
      distractors: ['ver', 'miss'],
      optionsAreGerman: true,
      explanation: 'صار الشيء قطعاً: [[zerrissen]].',
    ),
    WordOrderExercise(
      sentence: 'Das Experiment ist leider misslungen.',
      translation: 'فشلت التجربة للأسف.',
      explanation: '[[ist]] ثانياً، وPartizip II [[misslungen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب الفعل: [[einfacher machen = ver___]] (الكلمة كاملة)',
      answer: 'vereinfachen',
      explanation: 'من الصفة [[einfach]] مع [[ver-]]: [[vereinfachen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Rechnung stimmt nicht. Ich habe mich ___.',
      translation: 'الحساب غير صحيح. أخطأت في الحساب.',
      answer: 'verrechnet',
      distractors: ['gerechnet', 'zerrechnet'],
      topic: 'mistake',
    ),
    FillBlankExercise(
      sentence: 'Das Museum möchte die Öffnungszeiten ___.',
      translation: 'يريد المتحف تمديد أوقات العمل.',
      answer: 'verlängern',
      distractors: ['länger', 'zerlängern'],
      topic: 'change',
    ),
    FillBlankExercise(
      sentence: 'Aus Wut hat sie das Foto ___.',
      translation: 'مزّقت الصورة من الغضب.',
      answer: 'zerrissen',
      distractors: ['verreist', 'gereist'],
      topic: 'zer',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[missachten]]؟',
      german: 'Der Fahrer missachtete das rote Licht.',
      answer: 'nicht beachten',
      distractors: ['genau beachten', 'zweimal beachten'],
      optionsAreGerman: true,
      topic: 'miss',
    ),
    WordOrderExercise(
      sentence: 'Seine Noten haben sich stark verschlechtert.',
      translation: 'ساءت درجاته كثيراً.',
      topic: 'change',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Entschuldigung, das war falsch. Ich habe mich ___.',
      translation: 'عذراً، كان هذا خطأ. أخطأت في الكلام.',
      answer: 'versprochen',
      distractors: ['gesprochen', 'besprochen'],
      topic: 'mistake',
      explanation: '[[sich versprechen]] = يخطئ في الكلام.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er hat sich verlaufen.',
      answer: 'Er ist falsch gegangen.',
      distractors: ['Er ist schnell gelaufen.', 'Er ist weggelaufen.'],
      optionsAreGerman: true,
      topic: 'mistake',
      explanation: '[[sich ver-]] + فعل = أخطأ في هذا الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل يبدأ بـ[[ver-]]: [[Ich habe falsch gerechnet. = Ich '
          'habe mich ___.]]',
      answer: 'verrechnet',
      topic: 'mistake',
      explanation: '[[sich verrechnen]]، وPartizip II بلا [[ge-]].',
    ),
    WordOrderExercise(
      sentence: 'Wir haben uns im Wald verlaufen.',
      translation: 'ضللنا الطريق في الغابة.',
      topic: 'mistake',
      explanation: '[[haben uns]] ثم المكان، وPartizip II في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'größer → Wir möchten den Laden ___.',
      translation: 'نريد توسيع المحلّ.',
      answer: 'vergrößern',
      distractors: ['größer', 'zergrößern'],
      topic: 'change',
      explanation: 'من صيغة المقارنة [[größer]] مع [[ver-]].',
    ),
    TypingExercise(
      prompt: 'اكتب الفعل: [[schlechter → sich ___]]',
      answer: 'verschlechtern',
      topic: 'change',
      explanation: '[[ver-]] + صيغة المقارنة + [[-n]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie hat den Text vereinfacht.',
      distractors: [
        'Sie hat den Text vergeeinfacht.',
        'Sie hat den Text geeinfacht.',
      ],
      optionsAreGerman: true,
      topic: 'change',
      explanation: '[[ver-]] غير منفصلة، وPartizip II بلا [[ge-]].',
    ),
    FillBlankExercise(
      sentence: 'Das Papier ist nass und ___ in kleine Stücke.',
      translation: 'الورق مبلّل ويتفتّت إلى قطع صغيرة.',
      answer: 'zerfällt',
      distractors: ['verfehlt', 'missfällt'],
      topic: 'zer',
      explanation: '[[zerfallen]] = يتفتّت إلى قطع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[zer-]]؟',
      german: 'zerbrechen, zerreißen, zerfallen',
      answer: 'يصير الشيء قطعاً',
      distractors: ['يتكرّر الفعل', 'يبدأ الفعل'],
      topic: 'zer',
      explanation: 'في الأفعال الثلاثة يصير الشيء قطعاً.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل يبدأ بـ[[zer-]]: [[Die Vase ist gefallen und '
          '___brochen.]] (الكلمة كاملة)',
      answer: 'zerbrochen',
      topic: 'zer',
      explanation: 'صارت المزهرية قطعاً: [[zerbrochen]].',
    ),
    FillBlankExercise(
      sentence: 'Der Plan ist ihm leider ___.',
      translation: 'فشلت خطّته للأسف.',
      answer: 'misslungen',
      distractors: ['gelungen', 'missgelungen'],
      topic: 'miss',
      explanation: 'عكس [[gelungen]] هو [[misslungen]]، بلا [[ge-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي فعل عكس [[vertrauen]]؟',
      answer: 'misstrauen',
      distractors: ['zertrauen', 'betreuen'],
      optionsAreGerman: true,
      topic: 'miss',
      explanation: '[[miss-]] تعطي المعنى السلبي: لا يثق.',
    ),
    FillBlankExercise(
      sentence: 'Man darf seine Macht nicht ___.',
      translation: 'لا يجوز إساءة استعمال السلطة.',
      answer: 'missbrauchen',
      distractors: ['missgebrauchen', 'zerbrauchen'],
      topic: 'miss',
      explanation: 'الاستعمال السيّئ: [[missbrauchen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das Essen ist mir misslungen.',
      answer: 'Das Essen ist nicht gut geworden.',
      distractors: [
        'Das Essen hat mir gut geschmeckt.',
        'Ich habe das Essen vermisst.',
      ],
      optionsAreGerman: true,
      topic: 'miss',
      explanation: '[[misslingen]] = لا ينجح، والشخص في Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Die Pause wurde um zehn Minuten verkürzt.',
      translation: 'قُصّرت الاستراحة عشر دقائق.',
      topic: 'change',
      explanation: 'Passiv: [[wurde]] ثانياً، و[[verkürzt]] في الآخر.',
    ),
  ],
  words: b2PrefixesVerZerMissWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_negation.dart';

const b2Negation = Lesson(
  id: 'b2-39-negation',
  levelCode: 'B2',
  title: 'النفي ومكان nicht',
  titleGerman: 'Negation',
  sections: [
    ExplanationSection(
      title: 'نفي الجملة كلّها',
      body:
          '[[nicht]] قرب الآخر: بعد المفعول، وقبل الجزء الثاني من الفعل، '
          'وقبل الصفة، وقبل المكان وحرف الجر:',
      phrases: [
        Phrase('Ich kenne diesen Mann nicht.', 'لا أعرف هذا الرجل.'),
        Phrase('Ich habe das nicht gewusst.', 'لم أعرف ذلك.'),
        Phrase(
          'Das ist nicht richtig. Er wohnt nicht hier.',
          'هذا غير صحيح. هو لا يسكن هنا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نفي كلمة واحدة',
      body: '[[nicht]] قبل الكلمة مباشرة، وغالباً بعدها [[sondern]]:',
      phrases: [
        Phrase('Nicht er kommt, sondern sie.', 'لن يأتي هو، بل هي.'),
        Phrase(
          'Wir treffen uns nicht heute, sondern morgen.',
          'نلتقي غداً لا اليوم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كلمات أخرى للنفي',
      body:
          '[[niemals]] (أبداً) · [[nirgends / nirgendwo]] (في لا مكان) · '
          '[[keinesfalls]] (مهما كان، لا) · [[keineswegs]] (ليس على '
          'الإطلاق) · [[kaum]] (بالكاد):',
      phrases: [
        Phrase('Das ist keineswegs sicher.', 'هذا ليس مؤكّداً على الإطلاق.'),
        Phrase('Ich habe ihn nirgendwo gesehen.', 'لم أره في أي مكان.'),
      ],
    ),
    ExplanationSection(
      title: 'البادئات والنهايات',
      body:
          '[[un-]] · [[miss-]] · [[in-]] · [[a-]] في الأول، و[[-los]] '
          'و[[-frei]] في الآخر:',
      phrases: [
        Phrase(
          'unmöglich, intolerant, atypisch, arbeitslos, zuckerfrei',
          'مستحيل، غير متسامح، غير نمطي، عاطل عن العمل، بلا سكّر',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Er hat mir das Buch nicht zurückgegeben.', 'لم يعد إليّ الكتاب.'),
    Phrase('Nicht alle waren einverstanden.', 'لم يكن الجميع موافقين.'),
    Phrase(
      'Darüber spricht man keinesfalls beim Essen.',
      'لا يجوز الكلام عن ذلك أثناء الأكل مهما كان.',
    ),
    Phrase('Ich konnte kaum schlafen.', 'لم أكد أستطيع النوم.'),
    Phrase('Seine Frage war unangebracht.', 'كان سؤاله غير لائق.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'انفِ الجملة كلّها:',
      german: 'Ich habe den Film gesehen.',
      answer: 'Ich habe den Film nicht gesehen.',
      distractors: [
        'Ich nicht habe den Film gesehen.',
        'Ich habe den Film gesehen nicht.',
      ],
      optionsAreGerman: true,
      explanation: '[[nicht]] قبل Partizip II.',
    ),
    FillBlankExercise(
      sentence: 'Ich komme ___ am Montag, sondern am Dienstag.',
      translation: 'لن آتي يوم الاثنين، بل يوم الثلاثاء.',
      answer: 'nicht',
      distractors: ['kein', 'nichts'],
      explanation: 'ننفي [[am Montag]] فقط، و[[nicht]] قبلها مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe meine Brille ___ gefunden.',
      translation: 'لم أجد نظّارتي في أي مكان.',
      answer: 'nirgendwo',
      distractors: ['niemand', 'nichts'],
      explanation: 'نفي المكان: [[nirgendwo]].',
    ),
    WordOrderExercise(
      sentence: 'Diese Frage ist keineswegs einfach.',
      translation: 'هذا السؤال ليس سهلاً على الإطلاق.',
      explanation: '[[keineswegs]] قبل الصفة [[einfach]].',
    ),
    TypingExercise(
      prompt: 'اكتب العكس ببادئة: [[höflich → ___]]',
      answer: 'unhöflich',
      explanation: 'البادئة [[un-]] تعطي العكس.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'انفِ الجملة كلّها:',
      german: 'Er wohnt in Berlin.',
      answer: 'Er wohnt nicht in Berlin.',
      distractors: ['Er nicht wohnt in Berlin.', 'Er wohnt in Berlin kein.'],
      optionsAreGerman: true,
      topic: 'sentence',
    ),
    FillBlankExercise(
      sentence: '___ Tim hat angerufen, sondern Tom.',
      translation: 'لم يتّصل تيم، بل توم.',
      answer: 'Nicht',
      distractors: ['Kein', 'Nichts'],
      topic: 'word',
    ),
    FillBlankExercise(
      sentence: 'Das werde ich ___ vergessen!',
      translation: 'لن أنسى هذا أبداً!',
      answer: 'niemals',
      distractors: ['niemand', 'nirgendwo'],
      topic: 'words',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عكس [[tolerant]]؟',
      answer: 'intolerant',
      distractors: ['untolerant', 'atolerant'],
      optionsAreGerman: true,
      topic: 'affix',
    ),
    WordOrderExercise(
      sentence: 'Wir haben das Haus nicht gekauft.',
      translation: 'لم نشتر البيت.',
      topic: 'sentence',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Sie kann heute ___ kommen.',
      translation: 'لا تستطيع المجيء اليوم.',
      answer: 'nicht',
      distractors: ['kein', 'nichts'],
      topic: 'sentence',
      explanation: 'نفي الجملة: [[nicht]] قبل المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Kaffee ist nicht heiß.',
      distractors: ['Der Kaffee nicht ist heiß.', 'Der Kaffee ist heiß nicht.'],
      optionsAreGerman: true,
      topic: 'sentence',
      explanation: '[[nicht]] قبل الصفة.',
    ),
    WordOrderExercise(
      sentence: 'Ich verstehe diesen Text nicht.',
      translation: 'لا أفهم هذا النص.',
      topic: 'sentence',
      explanation: '[[nicht]] في آخر الجملة بعد المفعول.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Er hat ___ angerufen.]] (نفي عادي للجملة)',
      answer: 'nicht',
      topic: 'sentence',
      explanation: '[[nicht]] قبل Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي ننفيه هنا؟',
      german: 'Nicht ich habe das gesagt.',
      answer: 'ich',
      distractors: ['gesagt', 'das'],
      optionsAreGerman: true,
      topic: 'word',
      explanation: '[[nicht]] قبل [[ich]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Sie trinkt nicht Tee, ___ Kaffee.',
      translation: 'لا تشرب الشاي، بل القهوة.',
      answer: 'sondern',
      distractors: ['aber', 'oder'],
      topic: 'word',
      explanation: 'بعد نفي كلمة واحدة: [[sondern]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir fahren nicht nach Rom, sondern nach Wien.',
      distractors: [
        'Wir nicht fahren nach Rom, sondern nach Wien.',
        'Wir fahren nach nicht Rom, sondern nach Wien.',
      ],
      optionsAreGerman: true,
      topic: 'word',
      explanation: '[[nicht]] قبل [[nach Rom]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Öffnen Sie die Tür ___!',
      translation: 'لا تفتحوا الباب مهما كان!',
      answer: 'keinesfalls',
      distractors: ['niemand', 'nirgends hin'],
      topic: 'words',
      explanation: 'نفي قويّ في تحذير: [[keinesfalls]].',
    ),
    FillBlankExercise(
      sentence: 'Es war so laut, dass ich ihn ___ verstand.',
      translation: 'كانت الضوضاء شديدة فلم أكد أفهمه.',
      answer: 'kaum',
      distractors: ['nirgendwo', 'niemand'],
      topic: 'words',
      explanation: '[[kaum]] = بالكاد.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[nirgends]]؟',
      answer: 'an keinem Ort',
      distractors: ['zu keiner Zeit', 'auf keinen Fall'],
      optionsAreGerman: true,
      topic: 'words',
      explanation: '[[nirgends = nirgendwo]]: في لا مكان.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة تنفي الزمان وتبدأ بـ[[nie]] وتنتهي بـ[[-s]]: [[Ich '
          'war noch ___ in Japan.]]',
      answer: 'niemals',
      topic: 'words',
      explanation: '[[niemals]] = أبداً، أقوى من [[nie]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat keine Arbeit. Er ist ___.',
      translation: 'ليس عنده عمل. هو عاطل عن العمل.',
      answer: 'arbeitslos',
      distractors: ['unarbeit', 'arbeitsfrei'],
      topic: 'affix',
      explanation: 'النهاية [[-los]] = بلا.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة تعني «بلا كحول»؟',
      answer: 'alkoholfrei',
      distractors: ['unalkohol', 'missalkohol'],
      optionsAreGerman: true,
      topic: 'affix',
      explanation: 'النهاية [[-frei]] = خالٍ من.',
    ),
    TypingExercise(
      prompt: 'اكتب العكس ببادئة: [[möglich → ___]]',
      answer: 'unmöglich',
      topic: 'affix',
      explanation: 'مع أغلب الصفات الألمانية: [[un-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة فيها نفي؟',
      answer: 'illegal',
      distractors: ['international', 'interessant'],
      optionsAreGerman: true,
      topic: 'affix',
      explanation:
          '[[il-]] شكل من [[in-]] قبل [[l]]: [[illegal]] = غير قانوني.',
    ),
  ],
  words: b2NegationWords,
);

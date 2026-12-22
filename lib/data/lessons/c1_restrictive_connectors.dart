import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_restrictive_connectors.dart';

const c1RestrictiveConnectors = Lesson(
  id: 'c1-03-restrictive-connectors',
  levelCode: 'C1',
  title: 'تقييد الكلام: nur dass و wobei و außer',
  titleGerman: 'Einschränkende Konnektoren',
  sections: [
    ExplanationSection(
      title: 'außer wenn و außer dass',
      body:
          'استثناء من القاعدة. [[außer wenn]] = إلا إذا، و[[außer dass]] = '
          'إلا أنّ. والفعل في الآخر:',
      phrases: [
        Phrase(
          'Ich gehe jeden Tag zu Fuß, außer wenn es regnet.',
          'أذهب كل يوم مشياً، إلا إذا نزل المطر.',
        ),
        Phrase(
          'Ich weiß nichts, außer dass er in Wien lebt.',
          'لا أعرف شيئاً إلا أنّه يعيش في فيينا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'nur dass',
      body: 'كل شيء كما قلنا، إلا نقطة واحدة:',
      phrases: [
        Phrase(
          'Alles war gut, nur dass das Geld fehlte.',
          'كان كل شيء جيّداً، إلا أنّ المال كان ناقصاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'wobei',
      body:
          'تضيف ملاحظة أو تحفّظاً على ما سبق. في اللغة المكتوبة الفعل في '
          'آخر الجملة:',
      phrases: [
        Phrase(
          'Das Gesetz gilt ab Mai, wobei es Ausnahmen gibt.',
          'يسري القانون ابتداءً من مايو، مع العلم أنّ هناك استثناءات.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'allenfalls و höchstens و zumindest',
      body:
          '[[allenfalls]] و[[höchstens]] = على الأكثر، و[[zumindest]] = '
          'على الأقلّ:',
      phrases: [
        Phrase(
          'Das hilft allenfalls kurze Zeit.',
          'هذا يفيد وقتاً قصيراً على الأكثر.',
        ),
        Phrase(
          'Man sollte den Text zumindest einmal lesen.',
          'ينبغي قراءة النصّ مرّة على الأقلّ.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Entwurf ist gut, nur dass er zu lang ist.',
      'المسوّدة جيّدة، إلا أنّها أطول من اللازم.',
    ),
    Phrase(
      'Alle stimmten zu, wobei zwei Mitglieder Zweifel hatten.',
      'وافق الجميع، مع أنّ عضوين كان عندهما شكّ.',
    ),
    Phrase(
      'Das Büro ist offen, außer wenn ein Feiertag ist.',
      'المكتب مفتوح، إلا إذا كان يوم عطلة.',
    ),
    Phrase(
      'Von dem Gesetz profitieren allenfalls die Reichen.',
      'لا يستفيد من القانون إلا الأغنياء في أحسن الأحوال.',
    ),
    Phrase(
      'Er sagte nichts, außer dass er müde sei.',
      'لم يقل شيئاً إلا أنّه متعب.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Wohnung ist schön, nur ___ sie im fünften Stock liegt.',
      translation: 'الشقّة جميلة، إلا أنّها في الطابق الخامس.',
      answer: 'dass',
      distractors: ['wenn', 'ob'],
      explanation: '[[nur dass]] تُدخل نقطة واحدة سلبية.',
    ),
    FillBlankExercise(
      sentence: 'Wir essen draußen, außer ___ es kalt ist.',
      translation: 'نأكل في الخارج، إلا إذا كان الجوّ بارداً.',
      answer: 'wenn',
      distractors: ['dass', 'ob'],
      explanation: 'استثناء بشرط: [[außer wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Kurs ist voll, wobei noch jemand absagen könnte.',
      distractors: [
        'Der Kurs ist voll, wobei könnte noch jemand absagen.',
        'Der Kurs ist voll, wobei noch könnte jemand absagen.',
      ],
      optionsAreGerman: true,
      explanation: 'في اللغة المكتوبة يأتي الفعل بعد [[wobei]] في آخر الجملة.',
    ),
    WordOrderExercise(
      sentence: 'Alles stimmt, nur dass ein Datum fehlt.',
      translation: 'كل شيء صحيح، إلا أنّ تاريخاً ناقص.',
      explanation: 'بعد [[nur dass]] جملة فرعية: الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Das dauert allenfalls eine Stunde.',
      answer: 'Das dauert höchstens eine Stunde.',
      distractors: [
        'Das dauert mindestens eine Stunde.',
        'Das dauert genau eine Stunde.',
      ],
      optionsAreGerman: true,
      explanation: '[[allenfalls]] = [[höchstens]]: على الأكثر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich weiß nichts über ihn, außer ___ er Arzt ist.',
      translation: 'لا أعرف عنه شيئاً إلا أنّه طبيب.',
      answer: 'dass',
      distractors: ['wenn', 'ob'],
      topic: 'ausser',
    ),
    FillBlankExercise(
      sentence: 'Das Zimmer war gut, ___ es etwas laut war.',
      translation: 'كانت الغرفة جيّدة، إلا أنّها كانت صاخبة قليلاً.',
      answer: 'nur dass',
      distractors: ['außer wenn', 'ohne dass'],
      topic: 'nurdass',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Gesetz ist neu, wobei es kaum etwas ändert.',
      distractors: [
        'Das Gesetz ist neu, wobei ändert es kaum etwas.',
        'Das Gesetz ist neu, wobei es ändert kaum etwas.',
      ],
      optionsAreGerman: true,
      topic: 'wobei',
    ),
    FillBlankExercise(
      sentence: 'Er ist nicht reich. Er hat ___ 200 Euro auf dem Konto.',
      translation: 'ليس غنيّاً. عنده في الحساب 200 يورو على الأكثر.',
      answer: 'allenfalls',
      distractors: ['mindestens', 'wenigstens'],
      topic: 'limit',
    ),
    WordOrderExercise(
      sentence: 'Sie kommt immer, außer wenn sie arbeitet.',
      translation: 'تأتي دائماً، إلا إذا كانت تعمل.',
      topic: 'ausser',
    ),
  ],
  support: [
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Geschäft ist immer offen, außer ___ '
          'Feiertag ist.]] (إلا إذا)',
      answer: 'wenn',
      topic: 'ausser',
      explanation: 'استثناء بشرط: [[außer wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Es ist nichts passiert, außer ___ wir nass wurden.',
      translation: 'لم يحدث شيء إلا أنّنا ابتللنا.',
      answer: 'dass',
      distractors: ['wenn', 'ob'],
      topic: 'ausser',
      explanation: 'واقع حدث، لا شرط: [[außer dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er sagt nichts, außer wenn man ihn fragt.',
      distractors: [
        'Er sagt nichts, außer wenn fragt man ihn.',
        'Er sagt nichts, außer man wenn ihn fragt.',
      ],
      optionsAreGerman: true,
      topic: 'ausser',
      explanation: 'الفعل في آخر الجملة بعد [[außer wenn]].',
    ),
    FillBlankExercise(
      sentence: 'Die Schuhe passen, ___ sie teuer sind.',
      translation: 'الحذاء مناسب، إلا أنّه غالٍ.',
      answer: 'nur dass',
      distractors: ['außer wenn', 'sodass'],
      topic: 'nurdass',
      explanation: 'نقطة واحدة سلبية بعد وصف إيجابي: [[nur dass]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Es war wie früher, ___ alle älter waren.]] (إلا '
          'أنّ)',
      answer: 'nur dass',
      topic: 'nurdass',
      explanation: '[[nur dass]] تعطي الفرق الوحيد.',
    ),
    WordOrderExercise(
      sentence: 'Es war schön, nur dass du fehltest.',
      translation: 'كان الأمر جميلاً، إلا أنّك كنت غائباً.',
      topic: 'nurdass',
      explanation: 'الفعل [[fehltest]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Der Film war gut, nur dass er zu lang war.',
      answer: 'الفيلم جيّد وعيبه الوحيد طوله',
      distractors: ['الفيلم سيّئ لأنّه طويل', 'الفيلم جيّد لأنّه طويل'],
      topic: 'nurdass',
      explanation: '[[nur dass]] تُدخل العيب الوحيد.',
    ),
    FillBlankExercise(
      sentence: 'Die Regel gilt für alle, ___ Kinder weniger zahlen.',
      translation: 'تسري القاعدة على الجميع، مع العلم أنّ الأطفال يدفعون أقلّ.',
      answer: 'wobei',
      distractors: ['damit', 'ob'],
      topic: 'wobei',
      explanation: 'ملاحظة إضافية على ما سبق: [[wobei]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تفعل [[wobei]] في هذه الجملة؟',
      german: 'Der Plan ist gut, wobei ich eine Frage habe.',
      answer: 'تضيف تحفّظاً',
      distractors: ['تعطي السبب', 'تعطي الهدف'],
      topic: 'wobei',
      explanation: '[[wobei]] تخفّف من الحكم السابق.',
    ),
    WordOrderExercise(
      sentence: 'Sie stimmte zu, wobei sie etwas zögerte.',
      translation: 'وافقت، مع أنّها تردّدت قليلاً.',
      topic: 'wobei',
      explanation: 'في الكتابة الفعل بعد [[wobei]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Alle dürfen kommen, ___ man sich vorher '
          'anmelden muss.]] (مع العلم أنّ)',
      answer: 'wobei',
      topic: 'wobei',
      explanation: '[[wobei]] تضيف معلومة تقيّد الجملة الأولى.',
    ),
    FillBlankExercise(
      sentence: 'Er ist ___ 30 Jahre alt, sicher nicht älter.',
      translation: 'عمره 30 سنة على الأكثر، وبالتأكيد ليس أكبر.',
      answer: 'höchstens',
      distractors: ['mindestens', 'zumindest'],
      topic: 'limit',
      explanation: '«ليس أكبر» تعني الحدّ الأعلى: [[höchstens]].',
    ),
    FillBlankExercise(
      sentence: 'Du könntest ___ anrufen, wenn du nicht kommst!',
      translation: 'كان يمكنك أن تتّصل على الأقلّ إذا لم تأتِ!',
      answer: 'zumindest',
      distractors: ['allenfalls', 'höchstens'],
      topic: 'limit',
      explanation: 'أقلّ ما ننتظره: [[zumindest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er ist allenfalls ein mittelmäßiger Sänger.',
      answer: 'Er ist bestimmt kein großer Sänger.',
      distractors: ['Er ist ein großer Sänger.', 'Er singt nie.'],
      optionsAreGerman: true,
      topic: 'limit',
      explanation: '[[allenfalls]] تضع سقفاً: ليس أكثر من ذلك.',
    ),
    FillBlankExercise(
      sentence: 'Ohne Geld kommen wir ___ bis zur nächsten Stadt.',
      translation: 'بلا مال نصل على الأكثر إلى المدينة التالية.',
      answer: 'allenfalls',
      distractors: ['zumindest', 'mindestens'],
      topic: 'limit',
      explanation: 'الحدّ الأعلى الممكن: [[allenfalls]].',
    ),
  ],
  words: c1RestrictiveConnectorsWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_punctuation.dart';

const c1Punctuation = Lesson(
  id: 'c1-30-punctuation',
  levelCode: 'C1',
  title: 'علامات الترقيم والإملاء',
  titleGerman: 'Zeichensetzung und Rechtschreibung',
  sections: [
    ExplanationSection(
      title: 'الفاصلة مع المصدر',
      body:
          'واجبة مع [[um / ohne / statt / außer … zu]]، ومع كلمة تمهيدية '
          '([[daran, es]]) ومع اسم قبلها ([[der Plan, … zu …]]):',
      phrases: [
        Phrase(
          'Sie ging, ohne sich zu verabschieden.',
          'ذهبت من دون أن تودّع.',
        ),
        Phrase('Er denkt daran, das Haus zu verkaufen.', 'يفكّر في بيع البيت.'),
      ],
    ),
    ExplanationSection(
      title: 'das أم dass؟',
      body:
          'إذا أمكن أن نضع [[dieses]] أو [[welches]] نكتب [[das]]، وإلا '
          '[[dass]]:',
      phrases: [
        Phrase(
          'Das Buch, das (= welches) ich lese, ist gut.',
          'الكتاب الذي أقرؤه جيّد.',
        ),
        Phrase('Ich weiß, dass du recht hast.', 'أعرف أنّك على حق.'),
      ],
    ),
    ExplanationSection(
      title: 'كلمة أم كلمتان؟',
      body:
          '[[kennenlernen, sodass, zurzeit]] (حالياً) معاً · [[zu Hause, '
          'gar nicht, auf einmal]] منفصلة:',
      phrases: [Phrase('Zurzeit wohne ich zu Hause.', 'أسكن حالياً في البيت.')],
    ),
    ExplanationSection(
      title: 'علامات أخرى',
      body:
          'النقطتان قبل شرح أو كلام مباشر، والفاصلة المنقوطة بين جملتين '
          'متقاربتين، وعلامتا الاقتباس الألمانيتان: الأولى تحت والثانية '
          'فوق [[„…“]]:',
      phrases: [
        Phrase('Er rief: „Kommt alle her!“', 'صاح: «تعالوا كلّكم إلى هنا!»'),
      ],
    ),
  ],
  examples: [
    Phrase('Es ist wichtig, genau zu lesen.', 'من المهمّ أن نقرأ بدقّة.'),
    Phrase(
      'Sie las das Manuskript, um Tippfehler zu finden.',
      'قرأت المخطوط لتجد الأخطاء المطبعية.',
    ),
    Phrase(
      'Ich hoffe, dass das Paket, das du schickst, bald kommt.',
      'آمل أن يصل قريباً الطرد الذي ترسله.',
    ),
    Phrase(
      'Drei Dinge fehlen: Salz, Öl und Brot.',
      'تنقص ثلاثة أشياء: الملح والزيت والخبز.',
    ),
    Phrase('Das habe ich gar nicht gewusst.', 'لم أكن أعرف هذا أبداً.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich glaube, ___ er schläft.',
      translation: 'أعتقد أنّه نائم.',
      answer: 'dass',
      distractors: ['das', 'daß es'],
      explanation: 'لا يمكن أن نضع [[welches]]: أداة ربط [[dass]].',
    ),
    FillBlankExercise(
      sentence: 'Das Kleid, ___ sie trägt, ist neu.',
      translation: 'الفستان الذي تلبسه جديد.',
      answer: 'das',
      distractors: ['dass', 'was'],
      explanation: 'موصول ([[= welches]]): [[das]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'Er kam, um uns zu helfen.',
      distractors: ['Er kam um, uns zu helfen.', 'Er kam um uns, zu helfen.'],
      optionsAreGerman: true,
      explanation: 'الفاصلة قبل [[um … zu]].',
    ),
    WordOrderExercise(
      sentence: 'Sie ging, ohne ein Wort zu sagen.',
      translation: 'ذهبت من دون أن تقول كلمة.',
      explanation: 'الفاصلة قبل [[ohne]]، والمصدر مع [[zu]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'اكتب الكلمة الصحيحة (كلمة أو كلمتان؟): [[Ich bin heute ___.]] '
          '(في البيت)',
      answer: 'zu Hause',
      explanation: '[[zu Hause]] كلمتان، والثانية بحرف كبير.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Es ist schön, ___ du da bist.',
      translation: 'جميل أنّك هنا.',
      answer: 'dass',
      distractors: ['das', 'was'],
      topic: 'dass',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'Ich freue mich darauf, dich zu sehen.',
      distractors: [
        'Ich freue mich, darauf dich zu sehen.',
        'Ich freue mich darauf dich, zu sehen.',
      ],
      optionsAreGerman: true,
      topic: 'comma',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Das weiß ich gar nicht.',
      distractors: ['Das weiß ich garnicht.', 'Das weiß ich gar-nicht.'],
      optionsAreGerman: true,
      topic: 'word',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ علامة قبل قائمة أو شرح؟',
      answer: 'النقطتان',
      distractors: ['الفاصلة المنقوطة', 'القوس المغلق'],
      topic: 'marks',
    ),
    FillBlankExercise(
      sentence: 'Das Foto, ___ hier hängt, ist alt.',
      translation: 'الصورة المعلّقة هنا قديمة.',
      answer: 'das',
      distractors: ['dass', 'was es'],
      topic: 'dass',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er sagt, ___ Kleid sei zu teuer.',
      translation: 'يقول إنّ الفستان غالٍ جدّاً.',
      answer: 'das',
      distractors: ['dass', 'das es'],
      topic: 'dass',
      explanation: 'أداة قبل الاسم [[Kleid]]: يمكن أن نضع [[dieses]].',
    ),
    TypingExercise(
      prompt: 'اكتب [[das]] أو [[dass]]: [[Ich hoffe, ___ es klappt.]]',
      answer: 'dass',
      topic: 'dass',
      explanation: 'أداة ربط بعد [[hoffen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich weiß, dass das stimmt.',
      distractors: ['Ich weiß, das dass stimmt.', 'Ich weiß, das das stimmt.'],
      optionsAreGerman: true,
      topic: 'dass',
      explanation: 'الأولى أداة ربط، والثانية ضمير ([[dieses]]).',
    ),
    WordOrderExercise(
      sentence: 'Ich hoffe, dass das Wetter gut bleibt.',
      translation: 'آمل أن يبقى الطقس جيّداً.',
      topic: 'dass',
      explanation: '[[dass]] للربط، و[[das]] أداة [[Wetter]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'Statt zu lernen, spielt er.',
      distractors: [
        'Statt, zu lernen spielt er.',
        'Statt zu, lernen spielt er.',
      ],
      optionsAreGerman: true,
      topic: 'comma',
      explanation: 'عبارة [[statt … zu]] كاملة، ثم الفاصلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا الفاصلة هنا واجبة؟',
      german: 'Er hatte den Plan, auszuwandern.',
      answer: 'المصدر يشرح اسماً',
      distractors: ['المصدر قصير', 'الجملة منفية'],
      topic: 'comma',
      explanation: 'المصدر تابع للاسم [[Plan]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفاصلة صحيحة؟',
      answer: 'Es ist verboten, hier zu parken.',
      distractors: [
        'Es ist, verboten hier zu parken.',
        'Es ist verboten hier, zu parken.',
      ],
      optionsAreGerman: true,
      topic: 'comma',
      explanation: 'الكلمة التمهيدية [[es]] تشير إلى المصدر بعد الفاصلة.',
    ),
    WordOrderExercise(
      sentence: 'Er kam, um das Fahrrad zu reparieren.',
      translation: 'جاء ليصلح الدرّاجة.',
      topic: 'comma',
      explanation: 'الفاصلة قبل [[um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Ich möchte dich kennenlernen.',
      distractors: [
        'Ich möchte dich kennen-Lernen.',
        'Ich möchte dich Kennen lernen.',
      ],
      optionsAreGerman: true,
      topic: 'word',
      explanation: '[[kennenlernen]] كلمة واحدة بحرف صغير.',
    ),
    TypingExercise(
      prompt:
          'اكتب كلمة تعني «حالياً»: [[___ habe ich keine Zeit.]] (تبدأ بـ '
          'Zur)',
      answer: 'Zurzeit',
      topic: 'word',
      explanation: '[[zurzeit]] = الآن، كلمة واحدة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Es regnete, sodass wir nass wurden.',
      distractors: [
        'Es regnete, so das wir nass wurden.',
        'Es regnete, sodas wir nass wurden.',
      ],
      optionsAreGerman: true,
      topic: 'word',
      explanation: '[[sodass]] مع [[dass]] بحرفي s.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين علامتا الاقتباس الألمانيتان صحيحتان؟',
      answer: 'Er sagt: „Ja.“',
      distractors: ['Er sagt: “Ja.„', 'Er sagt: ”Ja.„'],
      optionsAreGerman: true,
      topic: 'marks',
      explanation: 'الأولى تحت، والثانية فوق.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ علامة تربط جملتين متقاربتين في المعنى؟',
      answer: 'الفاصلة المنقوطة',
      distractors: ['علامة التعجّب', 'القوسان'],
      topic: 'marks',
      explanation: 'أقوى من الفاصلة وأضعف من النقطة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين النقطتان صحيحتان؟',
      answer: 'Wir brauchen drei Dinge: Zeit, Geld und Ruhe.',
      distractors: [
        'Wir brauchen: drei Dinge Zeit, Geld und Ruhe.',
        'Wir: brauchen drei Dinge, Zeit, Geld und Ruhe.',
      ],
      optionsAreGerman: true,
      topic: 'marks',
      explanation: 'النقطتان بعد جملة كاملة وقبل القائمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الجملة مكتوبة بشكل صحيح؟',
      answer: '„Hilfe!“, rief er.',
      distractors: ['„Hilfe“! rief er.', '„Hilfe!, rief er.“'],
      optionsAreGerman: true,
      topic: 'marks',
      explanation: 'علامة التعجّب داخل الاقتباس، والفاصلة بعده.',
    ),
  ],
  words: c1PunctuationWords,
);

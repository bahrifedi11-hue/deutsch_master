import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_genitive_or_von.dart';

const b1GenitiveOrVon = Lesson(
  id: 'b1-10-genitive-or-von',
  levelCode: 'B1',
  title: 'معالم المدينة: Genitiv أم von؟',
  titleGerman: 'Genitiv oder von + Dativ',
  sections: [
    ExplanationSection(
      title: 'في الكتابة وفي الكلام',
      body:
          'المعنى واحد، لكنّ الأسلوب مختلف. في الكتابة Genitiv، وفي الكلام '
          'اليومي كثيراً ما نسمع [[von]] + Dativ:',
      phrases: [
        Phrase('das Zentrum der Stadt', 'وسط المدينة (في الكتابة)'),
        Phrase('das Zentrum von der Stadt', 'وسط المدينة (في الكلام)'),
        Phrase(
          'das Auto meines Bruders = das Auto von meinem Bruder',
          'سيّارة أخي',
        ),
      ],
    ),
    ExplanationSection(
      title: 'متى تكون von ضرورية؟',
      body:
          'حين لا توجد أداة ولا صفة تُظهر حالة Genitiv، نستعمل [[von]]:\n'
          'مع أسماء المدن الاثنان ممكنان: [[die Geschichte von Berlin]] أو '
          '[[die Geschichte Berlins]].',
      phrases: [
        Phrase('der Preis von zwei Karten', 'ثمن تذكرتين (بعد عدد)'),
        Phrase('der Bau von Häusern', 'بناء بيوت (جمع بلا أداة)'),
        Phrase('ein Freund von mir', 'صديق لي (مع الضمير)'),
      ],
    ),
    ExplanationSection(
      title: 'سلسلة من Genitiv',
      body:
          'يمكن أن يتتابع اسمان في Genitiv: [[der Turm der Kirche des '
          'Dorfes]] (برج كنيسة القرية). هذا أسلوب مكتوب، والأفضل أن '
          'نقصّره: [[der Turm der Dorfkirche]].',
    ),
  ],
  examples: [
    Phrase(
      'Das Rathaus steht im Zentrum der Stadt.',
      'تقع البلدية في وسط المدينة.',
    ),
    Phrase(
      'Die Geschichte von Salzburg ist sehr interessant.',
      'تاريخ سالزبورغ مثير جدّاً للاهتمام.',
    ),
    Phrase(
      'Am Ende der Straße sieht man die alte Brücke.',
      'يُرى الجسر القديم في آخر الشارع.',
    ),
    Phrase(
      'Eine Freundin von mir arbeitet im Museum.',
      'صديقة لي تعمل في المتحف.',
    ),
    Phrase(
      'Der Preis von vier Karten ist niedriger als gestern.',
      'ثمن أربع تذاكر أقلّ من أمس.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Dach ___ Kirche ist grün.',
      translation: 'سقف الكنيسة أخضر.',
      answer: 'der',
      distractors: ['des', 'von'],
      explanation:
          '[[die Kirche]] مؤنّث، وفي الكتابة نستعمل Genitiv: [[der '
          'Kirche]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das ist ein Freund von mir.',
      distractors: [
        'Das ist ein Freund meiner.',
        'Das ist ein Freund von mich.',
      ],
      optionsAreGerman: true,
      explanation: 'مع الضمير نستعمل [[von]] + Dativ: [[von mir]].',
    ),
    FillBlankExercise(
      sentence: 'Der Preis ___ drei Karten ist zu hoch.',
      translation: 'ثمن ثلاث تذاكر مرتفع جدّاً.',
      answer: 'von',
      distractors: ['des', 'dem'],
      explanation: 'بعد العدد بلا أداة نستعمل [[von]].',
    ),
    WordOrderExercise(
      sentence: 'Die Straßen der Altstadt sind sehr eng.',
      translation: 'شوارع المدينة القديمة ضيّقة جدّاً.',
      explanation: '[[der Altstadt]] في Genitiv بعد [[die Straßen]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى أسلوب الكتابة: [[das Zentrum von der Stadt → das '
          'Zentrum ___ Stadt]]',
      answer: 'der',
      explanation:
          '[[von der Stadt]] في الكلام، و[[der Stadt]] (Genitiv) في '
          'الكتابة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'In diesem Jahr plant die Stadt den Bau ___ neun Schulen.',
      translation: 'تخطّط المدينة هذه السنة لبناء تسع مدارس.',
      answer: 'von',
      distractors: ['des', 'dem'],
      topic: 'von-required',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة أنسب لمقال مكتوب؟',
      answer: 'Die Farbe des Hauses ist neu.',
      distractors: [
        'Die Farbe von dem Haus ist neu.',
        'Dem Haus seine Farbe ist neu.',
      ],
      optionsAreGerman: true,
      topic: 'style',
    ),
    FillBlankExercise(
      sentence: 'Wir treffen uns am Eingang ___ Museums.',
      translation: 'نلتقي عند مدخل المتحف.',
      answer: 'des',
      distractors: ['der', 'von'],
      topic: 'style',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Lena ist eine Kollegin ___.]]',
      answer: 'von uns',
      distractors: ['von wir', 'unser'],
      optionsAreGerman: true,
      topic: 'von-required',
    ),
    WordOrderExercise(
      sentence: 'Die Tür des Hauses meiner Eltern ist rot.',
      translation: 'باب بيت والديّ أحمر.',
      topic: 'genitive-chain',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ein Onkel ___ ihr wohnt in Linz.',
      translation: 'عمّ لها يسكن في لينتس.',
      answer: 'von',
      distractors: ['der', 'des'],
      topic: 'von-required',
      explanation: 'مع الضمير [[ihr]] نستعمل [[von]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist der Preis ___ zwei Nächten im Hotel.',
      translation: 'هذا ثمن ليلتين في الفندق.',
      answer: 'von',
      distractors: ['dem', 'des'],
      topic: 'von-required',
      explanation: 'بعد العدد بلا أداة نستعمل [[von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Verkauf von Getränken ist hier verboten.',
      distractors: [
        'Der Verkauf Getränke ist hier verboten.',
        'Der Verkauf des Getränken ist hier verboten.',
      ],
      optionsAreGerman: true,
      topic: 'von-required',
      explanation: 'جمع بلا أداة: [[von]] + Dativ: [[von Getränken]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ist das ein Bild ___ dir?]] (لك)',
      answer: 'von',
      topic: 'von-required',
      explanation: 'مع الضمير [[dir]] نستعمل [[von]].',
    ),
    WordOrderExercise(
      sentence: 'Zwei Freunde von mir wohnen in dieser Straße.',
      translation: 'صديقان لي يسكنان في هذا الشارع.',
      topic: 'von-required',
      explanation: '[[von mir]] بعد [[zwei Freunde]]، ثمّ الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نسمع [[das Auto von meinem Vater]] غالباً؟',
      answer: 'في الكلام اليومي',
      distractors: ['في الرسائل الرسمية', 'في القوانين'],
      topic: 'style',
      explanation: 'في الكتابة الرسمية نقول [[das Auto meines Vaters]].',
    ),
    FillBlankExercise(
      sentence: 'Der Name ___ Straße ist lang.',
      translation: 'اسم الشارع طويل.',
      answer: 'der',
      distractors: ['des', 'den'],
      topic: 'style',
      explanation: 'أسلوب مكتوب: [[die Straße → der Straße]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Genitiv: [[die Uhr von meinem Opa]]',
      answer: 'die Uhr meines Opas',
      distractors: ['die Uhr meinem Opa', 'die Uhr meiner Opas'],
      optionsAreGerman: true,
      topic: 'style',
      explanation: '[[mein Opa]] مذكّر: [[meines Opas]].',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى الكلام اليومي: [[das Haus der Nachbarin → das Haus ___ '
          'der Nachbarin]]',
      answer: 'von',
      topic: 'style',
      explanation: 'في الكلام: [[von]] + Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Die Geschichte ___ ist 800 Jahre alt.',
      translation: 'عمر تاريخ برلين 800 سنة.',
      answer: 'Berlins',
      distractors: ['Berlin', 'des Berlins'],
      topic: 'style',
      explanation:
          'اسم المدينة يأخذ [[-s]] بلا أداة: [[Berlins]]. ويمكن أيضاً '
          '[[von Berlin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لمن المكتب؟',
      german: 'Das ist das Büro des Chefs der Firma.',
      answer: 'لمدير الشركة',
      distractors: ['لسكرتيرة المدير', 'لصديق المدير'],
      topic: 'genitive-chain',
      explanation: '[[des Chefs]] صاحب المكتب، و[[der Firma]] تبيّن أيّ مدير.',
    ),
    FillBlankExercise(
      sentence: 'Der Garten des Hauses ___ Familie ist groß.',
      translation: 'حديقة بيت العائلة كبيرة.',
      answer: 'der',
      distractors: ['des', 'die'],
      topic: 'genitive-chain',
      explanation: '[[die Familie]] مؤنّث: [[der Familie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقصّر [[der Turm der Kirche des Dorfes]]؟',
      answer: 'der Turm der Dorfkirche',
      distractors: ['der Dorfturm des Kirche', 'die Kirche des Turms'],
      optionsAreGerman: true,
      topic: 'genitive-chain',
      explanation: 'اسم مركّب بدل اسمين: [[die Dorfkirche]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[die Tür des Zimmers ___ Tochter]] (mein)',
      answer: 'meiner',
      topic: 'genitive-chain',
      explanation: '[[die Tochter]] مؤنّث: [[meiner Tochter]].',
    ),
    WordOrderExercise(
      sentence: 'Der Name der Frau meines Chefs ist Eva.',
      translation: 'اسم زوجة مديري إيفا.',
      topic: 'genitive-chain',
      explanation: '[[der Frau]] ثمّ [[meines Chefs]]: كلّ اسم يشرح الذي قبله.',
    ),
  ],
  words: b1GenitiveOrVonWords,
);

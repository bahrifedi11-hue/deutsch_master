import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_adjective_suffixes_two.dart';

const b2AdjectiveSuffixesTwo = Lesson(
  id: 'b2-48-adjective-suffixes-two',
  levelCode: 'B2',
  title: 'صفات مركّبة: -reich و -arm و -wert',
  titleGerman: 'Adjektivbildung II',
  sections: [
    ExplanationSection(
      title: 'كثير أم قليل أم بلا؟',
      body:
          '[[-reich / -voll]]: فيه الكثير. [[-arm]]: فيه القليل. [[-frei / '
          '-los]]: بلا:',
      phrases: [
        Phrase('vitaminreich, sinnvoll', 'غنيّ بالفيتامينات، مفيد (له معنى)'),
        Phrase(
          'fettarm, alkoholfrei, humorlos',
          'قليل الدسم، خالٍ من الكحول، بلا حسّ فكاهة',
        ),
      ],
    ),
    ExplanationSection(
      title: '-frei أم -los؟',
      body:
          '[[-frei]] إيجابية غالباً: شيء لا نريده غير موجود. [[-los]] '
          'محايدة أو سلبية: شيء ناقص:',
      phrases: [
        Phrase(
          'Die Wohnung ist rauchfrei. Er ist arbeitslos.',
          'الشقّة خالية من الدخان. هو عاطل عن العمل.',
        ),
      ],
    ),
    ExplanationSection(
      title: '-wert و -mäßig و -haft',
      body:
          '[[-wert]]: يستحقّ أن. [[-mäßig]]: من حيث، أو بحسب. [[-haft]]: '
          'له صفة:',
      phrases: [
        Phrase('Der Film ist sehenswert.', 'الفيلم يستحقّ المشاهدة.'),
        Phrase('Der Text ist fehlerhaft.', 'النص فيه أخطاء.'),
        Phrase(
          'Berufsmäßig fährt er oft nach Prag.',
          'يسافر كثيراً إلى براغ بحكم عمله.',
        ),
      ],
    ),
    ExplanationSection(
      title: '-fähig و -bereit و -süchtig',
      body: 'قادر على، مستعدّ لـ، مدمن على:',
      phrases: [
        Phrase(
          'lernfähig, hilfsbereit, spielsüchtig',
          'قادر على التعلّم، مستعدّ للمساعدة، مدمن على القمار',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Das Buch ist wirklich lesenswert.', 'الكتاب يستحقّ القراءة حقّاً.'),
    Phrase(
      'Unsere Reise war sehr ereignisreich.',
      'كانت رحلتنا مليئة بالأحداث.',
    ),
    Phrase('Ich kaufe nur fettarme Milch.', 'أشتري الحليب قليل الدسم فقط.'),
    Phrase('Die Fahrt ist kostenlos.', 'الرحلة مجّانية.'),
    Phrase(
      'Mein Nachbar ist sehr hilfsbereit.',
      'جاري مستعدّ دائماً للمساعدة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Dieses Museum muss man sehen. Es ist ___.',
      translation: 'يجب أن يُزار هذا المتحف. يستحقّ المشاهدة.',
      answer: 'sehenswert',
      distractors: ['sehensarm', 'sehenslos'],
      explanation: 'يستحقّ أن يُرى: [[-wert]].',
    ),
    FillBlankExercise(
      sentence: 'In diesem Getränk ist kein Zucker. Es ist ___.',
      translation: 'لا سكّر في هذا المشروب. هو خالٍ من السكّر.',
      answer: 'zuckerfrei',
      distractors: ['zuckerreich', 'zuckerarm'],
      explanation: 'لا يوجد سكّر أبداً، وهذا إيجابي: [[-frei]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[fettarm]]؟',
      answer: 'mit wenig Fett',
      distractors: ['mit viel Fett', 'ganz ohne Fett'],
      optionsAreGerman: true,
      explanation: 'النهاية [[-arm]] = فيه القليل.',
    ),
    WordOrderExercise(
      sentence: 'Das Restaurant am Hafen ist sehr empfehlenswert.',
      translation: 'المطعم عند الميناء يستحقّ أن يُنصح به.',
      explanation: 'المبتدأ مع مكانه، ثم الفعل، والصفة في الآخر.',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة: [[Der Brief hat Fehler. Er ist fehler___.]] '
          '([[-haft]] أم [[-los]]؟ الكلمة كاملة)',
      answer: 'fehlerhaft',
      explanation: 'له هذه الصفة: [[-haft]]. أمّا [[-los]] فتعني بلا أخطاء.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Orangen haben viele Vitamine. Sie sind ___.',
      translation: 'في البرتقال فيتامينات كثيرة. هو غنيّ بها.',
      answer: 'vitaminreich',
      distractors: ['vitaminarm', 'vitaminfrei'],
      topic: 'amount',
    ),
    FillBlankExercise(
      sentence: 'Er lacht nie über Witze. Er ist ___.',
      translation: 'لا يضحك أبداً من النكت. ليس عنده حسّ الفكاهة.',
      answer: 'humorlos',
      distractors: ['humorvoll', 'humorreich'],
      topic: 'without',
    ),
    FillBlankExercise(
      sentence: 'Das Buch ist toll, also ___.',
      translation: 'الكتاب رائع، أي يستحقّ القراءة.',
      answer: 'lesenswert',
      distractors: ['leselos', 'lesesüchtig'],
      topic: 'wert',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[hilfsbereit]]؟',
      answer: 'Man hilft gern.',
      distractors: ['Man braucht Hilfe.', 'Man bekommt keine Hilfe.'],
      optionsAreGerman: true,
      topic: 'ability',
    ),
    WordOrderExercise(
      sentence: 'Der Ausflug war lang und ereignisreich.',
      translation: 'كانت الرحلة طويلة ومليئة بالأحداث.',
      topic: 'amount',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما عكس [[kalorienreich]]؟',
      answer: 'kalorienarm',
      distractors: ['kalorienvoll', 'kalorienwert'],
      optionsAreGerman: true,
      topic: 'amount',
      explanation: '[[-reich]] كثير، و[[-arm]] قليل.',
    ),
    FillBlankExercise(
      sentence: 'Diese Diskussion hilft uns. Sie ist ___.',
      translation: 'هذا النقاش يفيدنا. هو مفيد.',
      answer: 'sinnvoll',
      distractors: ['sinnlos', 'sinnarm'],
      topic: 'amount',
      explanation: 'فيه معنى وفائدة: [[-voll]].',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة: [[Das Land hat wenig Wasser. Es ist wasser___.]] '
          '(الكلمة كاملة)',
      answer: 'wasserarm',
      topic: 'amount',
      explanation: 'القليل من الشيء: [[-arm]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat keine Arbeit und ist seit Mai ___.',
      translation: 'ليس عنده عمل منذ مايو.',
      answer: 'arbeitslos',
      distractors: ['arbeitsfrei', 'arbeitsreich'],
      topic: 'without',
      explanation: 'شيء ناقص: [[-los]]. أمّا [[arbeitsfrei]] فتعني يوم عطلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة إيجابية غالباً؟',
      answer: 'fehlerfrei',
      distractors: ['hoffnungslos', 'lieblos'],
      optionsAreGerman: true,
      topic: 'without',
      explanation: '[[-frei]]: شيء لا نريده غير موجود.',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة: [[Das Bier hat keinen Alkohol. Es ist alkohol___.]] '
          '(الكلمة كاملة)',
      answer: 'alkoholfrei',
      topic: 'without',
      explanation: 'خالٍ من الكحول: [[-frei]].',
    ),
    FillBlankExercise(
      sentence: 'Die Fahrkarte kostet nichts. Sie ist ___.',
      translation: 'لا ثمن للتذكرة. هي مجّانية.',
      answer: 'kostenlos',
      distractors: ['kostenreich', 'kostenhaft'],
      topic: 'without',
      explanation: 'بلا ثمن: [[-los]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[bemerkenswert]]؟',
      answer: 'Man sollte es bemerken.',
      distractors: ['Man kann es nicht bemerken.', 'Es kostet zu viel.'],
      optionsAreGerman: true,
      topic: 'wert',
      explanation: '[[-wert]] = يستحقّ أن يُلاحَظ.',
    ),
    FillBlankExercise(
      sentence: 'Die Altstadt ist wirklich ___.',
      translation: 'المدينة القديمة تستحقّ المشاهدة حقّاً.',
      answer: 'sehenswert',
      distractors: ['sehensfrei', 'sehbereit'],
      topic: 'wert',
      explanation: 'تستحقّ أن نراها: [[-wert]].',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة: [[Man kann das Hotel empfehlen. Es ist '
          'empfehlens___.]] (الكلمة كاملة)',
      answer: 'empfehlenswert',
      topic: 'wert',
      explanation: 'يستحقّ أن يُنصح به: [[-wert]].',
    ),
    WordOrderExercise(
      sentence: 'Der alte Roman ist immer noch lesenswert.',
      alsoCorrect: ['Der alte Roman ist noch immer lesenswert.'],
      translation: 'ما زالت الرواية القديمة تستحقّ القراءة.',
      topic: 'wert',
      explanation: 'الفعل [[ist]] ثانياً، والصفة في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[arbeitsfähig]]؟',
      answer: 'Man kann arbeiten.',
      distractors: ['Man will nicht arbeiten.', 'Man hat keine Arbeit.'],
      optionsAreGerman: true,
      topic: 'ability',
      explanation: '[[-fähig]] = قادر على.',
    ),
    FillBlankExercise(
      sentence: 'Er spielt jeden Tag um Geld. Er ist ___.',
      translation: 'يقامر كل يوم. هو مدمن على القمار.',
      answer: 'spielsüchtig',
      distractors: ['spielfähig', 'spielfrei'],
      topic: 'ability',
      explanation: 'لا يستطيع التوقّف: [[-süchtig]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[gefühlsmäßig]]؟',
      german: 'Gefühlsmäßig ist das die richtige Entscheidung.',
      answer: 'nach dem Gefühl',
      distractors: ['ohne jedes Gefühl', 'gegen das Gefühl'],
      optionsAreGerman: true,
      topic: 'ability',
      explanation: '[[-mäßig]] = من حيث، أو بحسب.',
    ),
    FillBlankExercise(
      sentence: 'Meine Kollegin ist immer ___. Sie sagt nie nein.',
      translation: 'زميلتي مستعدّة دائماً للمساعدة. لا تقول لا أبداً.',
      answer: 'hilfsbereit',
      distractors: ['hilflos', 'hilfsarm'],
      topic: 'ability',
      explanation: 'مستعدّة لـ: [[-bereit]].',
    ),
  ],
  words: b2AdjectiveSuffixesTwoWords,
);

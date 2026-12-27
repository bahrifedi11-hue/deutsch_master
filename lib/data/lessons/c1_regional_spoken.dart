import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_regional_spoken.dart';

const c1RegionalSpoken = Lesson(
  id: 'c1-47-regional-spoken',
  levelCode: 'C1',
  title: 'الألمانية المحكية في المناطق',
  titleGerman: 'Regionale Umgangssprache',
  sections: [
    ExplanationSection(
      title: 'اختصارات الكلام',
      body:
          '[[haste = hast du]] · [[\'nen = einen]] · [[gibt\'s = gibt es]] '
          '· [[aufm = auf dem]]. نفهمها، ونكتبها فقط في رسائل خاصّة:',
      phrases: [
        Phrase('Haste mal \'nen Stift?', 'هل معك قلم؟'),
        Phrase('Was gibt\'s Neues?', 'ما الجديد؟'),
      ],
    ),
    ExplanationSection(
      title: 'weil في الكلام',
      body:
          'في الكلام نسمع بعد [[weil]] وقفة ثم جملة رئيسية. في الكتابة '
          'الفعل في الآخر:',
      phrases: [
        Phrase(
          'Ich geh jetzt, weil … ich hab noch viel zu tun.',
          'سأذهب الآن، لأنّ … عندي الكثير لأفعله.',
        ),
        Phrase(
          'Schriftlich: …, weil ich noch viel zu tun habe.',
          'كتابةً: الفعل في الآخر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الملكية بـDativ و tun',
      body:
          'نسمعهما كثيراً ولا نكتبهما: [[dem Peter sein Auto = Peters '
          'Auto]] · [[ich tu gerade kochen = ich koche gerade]]:',
      phrases: [
        Phrase('Wem sein Hund ist das? = Wessen Hund ist das?', 'كلب من هذا؟'),
      ],
    ),
    ExplanationSection(
      title: 'التحيات',
      body:
          '[[Moin]] في الشمال (طوال اليوم) · [[Grüß Gott / Servus]] في '
          'بافاريا والنمسا · [[Grüezi]] في سويسرا:',
      phrases: [Phrase('Moin! Na, wie geht\'s?', 'مرحباً! كيف الحال؟')],
    ),
  ],
  examples: [
    Phrase('Haste Lust auf \'n Eis?', 'هل لك رغبة في مثلّجات؟'),
    Phrase('Das Buch liegt aufm Tisch.', 'الكتاب على الطاولة.'),
    Phrase('Grüß Gott, was darf\'s sein?', 'مرحباً، ماذا تطلبون؟'),
    Phrase(
      'Wir haben einen kleinen Plausch gehalten.',
      'تبادلنا حديثاً قصيراً لطيفاً.',
    ),
    Phrase(
      'In Köln isst man Himmel un Ääd: Äpfel und Kartoffeln.',
      'في كولونيا يأكلون «السماء والأرض»: تفّاح وبطاطا.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Haste Zeit?',
      answer: 'Hast du Zeit?',
      distractors: ['Hat er Zeit?', 'Hattest du Zeit?'],
      optionsAreGerman: true,
      explanation: 'المعنى نفسه: [[haste]] = [[hast du]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'dem Peter sein Auto',
      answer: 'Peters Auto',
      distractors: ['Peter und sein Auto', 'das Auto für Peter'],
      optionsAreGerman: true,
      explanation: 'الملكية في الكتابة بـGenitiv أو [[von]].',
    ),
    FillBlankExercise(
      sentence: 'In Hamburg sagt man den ganzen Tag „___“.',
      translation: 'في هامبورغ يقولون هذه التحيّة طوال اليوم.',
      answer: 'Moin',
      distractors: ['Grüezi', 'Grüß Gott'],
      explanation: '[[Moin]] تحيّة الشمال.',
    ),
    WordOrderExercise(
      sentence: 'Er bleibt zu Hause, weil er krank ist.',
      translation: 'يبقى في البيت لأنّه مريض.',
      explanation: 'في الكتابة: الفعل في آخر جملة [[weil]].',
    ),
    TypingExercise(
      prompt: 'اكتب الشكل الكامل: [[gibt\'s = gibt ___]]',
      answer: 'es',
      explanation: 'الفاصلة العليا تعوّض [[e]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Ich hab \'nen Hund.',
      answer: 'Ich habe einen Hund.',
      distractors: ['Ich habe den Hund.', 'Ich hatte keinen Hund.'],
      optionsAreGerman: true,
      topic: 'short',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة مناسبة للكتابة؟',
      answer: 'Ich komme später, weil ich arbeiten muss.',
      distractors: [
        'Ich komme später, weil ich muss arbeiten.',
        'Ich komme später, weil muss ich arbeiten.',
      ],
      optionsAreGerman: true,
      topic: 'weil',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Sie tut gerade lesen.',
      answer: 'Sie liest gerade.',
      distractors: ['Sie hat gelesen.', 'Sie wird bald lesen.'],
      optionsAreGerman: true,
      topic: 'written',
    ),
    FillBlankExercise(
      sentence: 'In Zürich begrüßt man sich mit „___“.',
      translation: 'في زيورخ يتبادلون هذه التحيّة.',
      answer: 'Grüezi',
      distractors: ['Moin', 'Tschüss'],
      topic: 'greet',
    ),
    WordOrderExercise(
      sentence: 'Wir bleiben hier, weil das Wetter schön ist.',
      translation: 'نبقى هنا لأنّ الطقس جميل.',
      topic: 'weil',
    ),
  ],
  support: [
    TypingExercise(
      prompt: 'اكتب الشكل الكامل: [[Was gibt\'s? = Was gibt ___?]]',
      answer: 'es',
      topic: 'short',
      explanation: 'المعنى نفسه: [[\'s]] = [[es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Der Ball liegt aufm Dach.',
      answer: 'Der Ball liegt auf dem Dach.',
      distractors: [
        'Der Ball liegt auf den Dächern.',
        'Der Ball liegt am Dach.',
      ],
      optionsAreGerman: true,
      topic: 'short',
      explanation: 'المعنى نفسه: [[aufm]] = [[auf dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Kannste mir helfen?',
      answer: 'Kannst du mir helfen?',
      distractors: ['Könnte er mir helfen?', 'Kann ich dir helfen?'],
      optionsAreGerman: true,
      topic: 'short',
      explanation: 'المعنى نفسه: [[kannste]] = [[kannst du]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نسمع جملة رئيسية بعد [[weil]]؟',
      answer: 'في الكلام اليومي',
      distractors: ['في القوانين', 'في الكتب المدرسية'],
      topic: 'weil',
      explanation: 'في الكتابة الفعل في الآخر دائماً.',
    ),
    FillBlankExercise(
      sentence: 'Schriftlich: Sie lacht, weil der Witz gut ___.',
      translation: 'كتابةً: تضحك لأنّ النكتة جيّدة.',
      answer: 'ist',
      distractors: ['sein', 'sind'],
      topic: 'weil',
      explanation: 'الفعل المتصرّف في آخر الجملة.',
    ),
    WordOrderExercise(
      sentence: 'Ich rufe an, weil ich eine Frage habe.',
      translation: 'أتّصل لأنّ عندي سؤالاً.',
      topic: 'weil',
      explanation: 'الترتيب المكتوب: [[habe]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'meiner Oma ihr Garten',
      answer: 'der Garten meiner Oma',
      distractors: ['meine Oma und ihr Garten', 'der Garten für meine Oma'],
      optionsAreGerman: true,
      topic: 'written',
      explanation: 'الملكية بـGenitiv.',
    ),
    FillBlankExercise(
      sentence:
          'Statt „Wem sein Hut ist das?“ schreibt man „___ Hut ist das?“.',
      translation: 'بدل هذا السؤال المحكي نكتب السؤال بكلمة واحدة.',
      answer: 'Wessen',
      distractors: ['Wem', 'Wen'],
      topic: 'written',
      explanation: 'السؤال عن المالك: [[wessen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يمكن أن نكتب [[haste]]؟',
      answer: 'في رسالة لصديق',
      distractors: ['في طلب عمل', 'في مقال علمي'],
      topic: 'written',
      explanation: 'الاختصارات للرسائل الخاصّة.',
    ),
    WordOrderExercise(
      sentence: 'Ich koche gerade Suppe.',
      translation: 'أطبخ الآن حساء.',
      topic: 'written',
      explanation: 'نكتب الفعل مباشرة بلا [[tun]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يقولون [[Grüß Gott]]؟',
      answer: 'في بافاريا والنمسا',
      distractors: ['في هامبورغ', 'في كيل'],
      topic: 'greet',
      explanation: 'تحيّة الجنوب.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[Moin]]؟',
      answer: 'في أيّ وقت من اليوم',
      distractors: ['في الليل فقط', 'عند الوداع في المحكمة'],
      topic: 'greet',
      explanation: 'تشبه [[Morgen]] لكنّها صالحة طوال اليوم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ تحيّة تناسب مسافراً إلى سويسرا؟',
      answer: 'Grüezi',
      distractors: ['Moin', 'Tschüss'],
      optionsAreGerman: true,
      topic: 'greet',
      explanation: '[[Grüezi]] = مرحباً في سويسرا.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل المكتوب؟',
      german: 'Das is \'n Problem.',
      answer: 'Das ist ein Problem.',
      distractors: ['Das ist kein Problem.', 'Das sind Probleme.'],
      optionsAreGerman: true,
      topic: 'short',
      explanation:
          'في الكلام السريع تسقط الحروف الضعيفة في الأول أو الآخر: [[is = '
          'ist]] و[[\'n = ein]].',
    ),
    FillBlankExercise(
      sentence: 'Schriftlich: Ich bleibe, weil es mir hier ___.',
      translation: 'كتابةً: أبقى لأنّ المكان يعجبني.',
      answer: 'gefällt',
      distractors: ['gefallen', 'gefällst'],
      topic: 'weil',
      explanation: 'الفعل المتصرّف وحده في الآخر.',
    ),
  ],
  words: c1RegionalSpokenWords,
);

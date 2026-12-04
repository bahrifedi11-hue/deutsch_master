import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_dative_prepositions.dart';

const a2DativePrepositions = Lesson(
  id: 'a2-04-dative-prepositions',
  levelCode: 'A2',
  titleArabic: 'حروف الجرّ مع Dativ',
  titleGerman: 'Präpositionen mit Dativ',
  sections: [
    ExplanationSection(
      title: 'دائماً مع Dativ',
      body: 'هذه الحروف تأخذ Dativ دائماً، مهما كان الفعل:',
      phrases: [
        Phrase('aus dem Haus', 'من (الداخل)'),
        Phrase('bei dem Arzt / bei meiner Oma', 'عند'),
        Phrase('mit dem Bus / mit der Freundin', 'بـ / مع'),
        Phrase('nach dem Kurs', 'بعد'),
        Phrase('seit einem Jahr', 'منذ'),
        Phrase('von der Arbeit', 'من'),
        Phrase('zu dem Bahnhof', 'إلى'),
        Phrase('gegenüber dem Park', 'مقابل'),
        Phrase('außer mir', 'ما عدا'),
      ],
    ),
    ExplanationSection(
      title: 'الدمج',
      body: 'يندمج الحرف مع الأداة في الكلام اليومي:',
      phrases: [
        Phrase('zu dem → zum', 'zum Bahnhof'),
        Phrase('zu der → zur', 'zur Post'),
        Phrase('bei dem → beim', 'beim Arzt'),
        Phrase('von dem → vom', 'vom Markt'),
      ],
    ),
    ExplanationSection(
      title: 'zu أم nach؟',
      body:
          '[[zu]] للأشخاص والأماكن في المدينة: [[zum Arzt, zur Bank]].\n'
          '[[nach]] للمدن والبلدان بلا أداة: [[nach Berlin]]، و[[nach Hause]] '
          '(إلى البيت). أمّا [[zu Hause]] فمعناها «في البيت».',
    ),
  ],
  examples: [
    Phrase(
      'Ich fahre mit dem Fahrrad zum Einkaufszentrum.',
      'أذهب بالدرّاجة إلى المركز التجاري.',
    ),
    Phrase(
      'Seit einem Monat wohnen wir in diesem Stadtteil.',
      'منذ شهر نسكن في هذا الحيّ.',
    ),
    Phrase(
      'Nach der Arbeit gehe ich zur Reinigung.',
      'بعد العمل أذهب إلى المصبغة.',
    ),
    Phrase(
      'Die Tankstelle ist gegenüber dem Parkplatz.',
      'محطّة الوقود مقابل موقف السيّارات.',
    ),
    Phrase(
      'Kommst du vom Schwimmbad? – Nein, aus der Werkstatt.',
      'هل أنت قادم من المسبح؟ – لا، من الورشة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich fahre mit ___ Bus.',
      translation: 'أذهب بالحافلة.',
      answer: 'dem',
      distractors: ['den', 'der'],
      explanation: '[[mit]] دائماً مع Dativ: [[der Bus → dem Bus]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الدمج الصحيح لـ[[zu der Post]]؟',
      answer: 'zur Post',
      distractors: ['zum Post', 'zu Post'],
      optionsAreGerman: true,
      explanation: '[[zu der → zur]].',
    ),
    FillBlankExercise(
      sentence: 'Wir wohnen ___ zwei Jahren hier.',
      translation: 'نسكن هنا منذ سنتين.',
      answer: 'seit',
      distractors: ['vor', 'nach'],
      explanation: 'للمدّة المستمرّة حتّى الآن: [[seit]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Nach dem Kurs gehe ich nach Hause.',
      translation: 'بعد الدرس أذهب إلى البيت.',
      explanation:
          '[[nach dem Kurs]] (بعد) و[[nach Hause]] (إلى البيت)؛ والفعل ثانياً.',
    ),
    TypingExercise(
      prompt: 'أكمل بالدمج: [[Ich gehe heute ___ Arzt.]] (zu + dem)',
      answer: 'zum',
      explanation: '[[zu dem → zum]]: [[zum Arzt]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Kind spielt mit ___ Freunden auf dem Spielplatz.',
      translation: 'الطفل يلعب مع أصدقائه في ملعب الأطفال.',
      answer: 'seinen',
      distractors: ['seine', 'seiner'],
      topic: 'dative-prepositions',
    ),
    FillBlankExercise(
      sentence: 'Ich komme gerade aus ___ Werkstatt.',
      translation: 'أنا قادم للتوّ من الورشة.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'dative-prepositions',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich bin heute Abend ___ meiner Freundin.]] (عند)',
      answer: 'bei',
      distractors: ['zu', 'mit'],
      optionsAreGerman: true,
      topic: 'dative-prepositions',
    ),
    FillBlankExercise(
      sentence: 'Wie komme ich ___ Bahnhof?',
      translation: 'كيف أصل إلى المحطّة؟',
      answer: 'zum',
      distractors: ['zur', 'zu'],
      topic: 'contractions',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich fahre morgen nach Hamburg.',
      distractors: [
        'Ich fahre morgen zu Hamburg.',
        'Ich fahre morgen zum Hamburg.',
      ],
      optionsAreGerman: true,
      topic: 'contractions',
    ),
  ],
  support: [
    // ── حروف Dativ ──
    FillBlankExercise(
      sentence: 'Gegenüber ___ Kiosk ist eine Bank.',
      translation: 'مقابل الكشك يوجد بنك.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'dative-prepositions',
      explanation: '[[gegenüber]] مع Dativ، و[[der Kiosk]]: [[dem Kiosk]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأخذ Dativ دائماً؟',
      answer: 'aus',
      distractors: ['für', 'ohne'],
      optionsAreGerman: true,
      topic: 'dative-prepositions',
      explanation:
          '[[aus, bei, mit, nach, seit, von, zu]] مع Dativ. '
          'أمّا [[für]] و[[ohne]] فمع Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Wir gehen mit ___ Kindern ins Schwimmbad.',
      translation: 'نذهب مع الأطفال إلى المسبح.',
      answer: 'den',
      distractors: ['die', 'dem'],
      topic: 'dative-prepositions',
      explanation: '[[mit]] + جمع Dativ: [[den Kindern]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich bekomme eine Karte von ___ Oma.]]',
      answer: 'meiner',
      topic: 'dative-prepositions',
      explanation: '[[von]] + Dativ، و[[die Oma]] مؤنّث: [[meiner Oma]].',
    ),
    WordOrderExercise(
      sentence: 'Seit einer Woche fahre ich mit dem Rad.',
      translation: 'منذ أسبوع أذهب بالدرّاجة.',
      topic: 'dative-prepositions',
      explanation: '[[seit einer Woche]] و[[mit dem Rad]]: كلاهما Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Außer ___ Chef sind alle im Büro.',
      translation: 'الجميع في المكتب ما عدا الرئيس.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'dative-prepositions',
      explanation: '[[außer]] مع Dativ: [[dem Chef]].',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ Arbeit trinke ich einen Tee.',
      translation: 'بعد العمل أشرب شاياً.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'dative-prepositions',
      explanation: '[[nach]] (بعد) مع Dativ: [[die Arbeit → der Arbeit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er wohnt noch ___ seinen Eltern.]] (عند)',
      answer: 'bei',
      distractors: ['mit', 'von'],
      optionsAreGerman: true,
      topic: 'dative-prepositions',
      explanation: 'السكن عند شخص: [[bei]].',
    ),
    // ── الدمج و zu/nach ──
    FillBlankExercise(
      sentence: 'Ich bringe den Mantel ___ Reinigung.',
      translation: 'آخذ المعطف إلى المصبغة.',
      answer: 'zur',
      distractors: ['zum', 'zu'],
      topic: 'contractions',
      explanation: '[[die Reinigung]] مؤنّث: [[zu der → zur]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الدمج الصحيح لـ[[bei dem Arzt]]؟',
      answer: 'beim Arzt',
      distractors: ['bem Arzt', 'beider Arzt'],
      optionsAreGerman: true,
      topic: 'contractions',
      explanation: '[[bei dem → beim]].',
    ),
    FillBlankExercise(
      sentence: 'Am Abend bin ich immer zu ___.',
      translation: 'في المساء أكون دائماً في البيت.',
      answer: 'Hause',
      distractors: ['Haus', 'Häuser'],
      topic: 'contractions',
      explanation: '«في البيت»: [[zu Hause]]، و«إلى البيت»: [[nach Hause]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich komme gerade ___ Markt.]] (von + dem)',
      answer: 'vom',
      topic: 'contractions',
      explanation: '[[von dem → vom]].',
    ),
    WordOrderExercise(
      sentence: 'Wir fahren im Sommer nach Tunesien.',
      translation: 'نسافر في الصيف إلى تونس.',
      topic: 'contractions',
      explanation: 'بلد بلا أداة: [[nach Tunesien]].',
    ),
    FillBlankExercise(
      sentence: 'Gehst du heute ___ Stadion?',
      translation: 'هل تذهب اليوم إلى الملعب؟',
      answer: 'zum',
      distractors: ['zur', 'nach'],
      topic: 'contractions',
      explanation: '[[das Stadion]] محايد: [[zu dem → zum]].',
    ),
    FillBlankExercise(
      sentence: 'Nach dem Training gehe ich direkt ___ Hause.',
      translation: 'بعد التدريب أذهب مباشرة إلى البيت.',
      answer: 'nach',
      distractors: ['zu', 'zum'],
      topic: 'contractions',
      explanation: 'الذهاب إلى البيت: [[nach Hause]].',
    ),
  ],
  words: a2DativePrepositionsWords,
);

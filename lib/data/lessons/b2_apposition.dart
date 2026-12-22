import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_apposition.dart';

const b2Apposition = Lesson(
  id: 'b2-29-apposition',
  levelCode: 'B2',
  title: 'البدل: Herr Roth, der Direktor',
  titleGerman: 'Apposition',
  sections: [
    ExplanationSection(
      title: 'اسم يشرح اسماً',
      body: 'نضع بعد الاسم اسماً آخر يشرحه، بين فاصلتين:',
      phrases: [
        Phrase(
          'Herr Roth, der Direktor, begrüßt die Gäste.',
          'يرحّب السيّد روت، المدير، بالضيوف.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحالة نفسها',
      body: 'البدل يأخذ حالة الاسم الذي يشرحه:',
      phrases: [
        Phrase(
          'Ich spreche mit Frau Kern, der neuen Leiterin.',
          'أتكلّم مع السيّدة كيرن، المديرة الجديدة.',
        ),
        Phrase('Kennst du Tom, den Bruder von Lisa?', 'هل تعرف توم، أخا ليزا؟'),
        Phrase(
          'Das ist das Auto von Herrn Roth, dem Direktor.',
          'هذه سيارة السيّد روت، المدير.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'als + اسم',
      body: '«بصفته». أيضاً بالحالة نفسها، وبلا أداة غالباً:',
      phrases: [
        Phrase(
          'Ich als Arzt rate dir davon ab.',
          'أنا كطبيب أنصحك بألّا تفعل ذلك.',
        ),
        Phrase(
          'Ihm als erfahrenem Lehrer vertrauen alle.',
          'يثق به الجميع كمعلّم خبير.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التواريخ',
      body:
          'بعد [[am]] + يوم يأتي التاريخ في Dativ مع [[dem]] (ونجد أحياناً '
          '[[den]] أيضاً):',
      phrases: [
        Phrase(
          'Die Feier ist am Montag, dem 3. Mai.',
          'الحفلة يوم الاثنين 3 مايو.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Frau Adler, die Gründerin der Stiftung, wird heute 70.',
      'تبلغ السيّدة أدلر، مؤسّسة المؤسّسة الخيرية، السبعين اليوم.',
    ),
    Phrase(
      'Wir danken Herrn Lang, unserem Schirmherrn.',
      'نشكر السيّد لانغ، راعي حفلنا.',
    ),
    Phrase(
      'Das Interview mit Eva Sommer, der Preisträgerin, erscheint '
          'morgen.',
      'تصدر المقابلة مع إيفا زومر، الفائزة بالجائزة، غداً.',
    ),
    Phrase('Sie arbeitet als freie Journalistin.', 'تعمل صحفية مستقلّة.'),
    Phrase(
      'Das Treffen findet am Freitag, dem 12. Juni, statt.',
      'يُعقد اللقاء يوم الجمعة 12 يونيو.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich wohne bei meiner Tante, ___ Ärztin aus Köln.',
      translation: 'أسكن عند خالتي، وهي طبيبة من كولونيا.',
      answer: 'einer',
      distractors: ['eine', 'einen'],
      explanation: '[[bei]] مع Dativ، والبدل بالحالة نفسها: [[einer Ärztin]].',
    ),
    FillBlankExercise(
      sentence: 'Wir besuchen Herrn Kurz, ___ alten Nachbarn.',
      translation: 'نزور السيّد كورتس، جارنا القديم.',
      answer: 'unseren',
      distractors: ['unser', 'unserem'],
      explanation: '[[besuchen]] مع Akkusativ: [[unseren alten Nachbarn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Kurs beginnt am Dienstag, dem 4. März.',
      distractors: [
        'Der Kurs beginnt am Dienstag, der 4. März.',
        'Der Kurs beginnt am Dienstag, des 4. März.',
      ],
      optionsAreGerman: true,
      explanation: 'بعد [[am Dienstag]] يأتي التاريخ في Dativ: [[dem]].',
    ),
    WordOrderExercise(
      sentence: 'Frau Berg, die neue Chefin, kommt später.',
      translation: 'السيّدة بيرغ، المديرة الجديدة، ستأتي لاحقاً.',
      explanation: 'البدل بين فاصلتين بعد الاسم، ثم الفعل.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Mein Bruder arbeitet ___ Koch.]] (بصفته)',
      answer: 'als',
      explanation: 'المهنة أو الصفة: [[als]] بلا أداة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er dankt Frau Wolf, ___ Leiterin des Museums.',
      translation: 'يشكر السيّدة فولف، مديرة المتحف.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'case',
    ),
    FillBlankExercise(
      sentence: 'Das ist Herr Simon, ___ Vorstand der Firma.',
      translation: 'هذا السيّد زيمون، رئيس الشركة.',
      answer: 'der',
      distractors: ['dem', 'den'],
      topic: 'case',
    ),
    FillBlankExercise(
      sentence: 'Die Prüfung ist am Mittwoch, ___ 8. April.',
      translation: 'الامتحان يوم الأربعاء 8 أبريل.',
      answer: 'dem',
      distractors: ['der', 'das'],
      topic: 'date',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich als Lehrerin sehe das anders.',
      distractors: [
        'Ich als Lehrerin sieht das anders.',
        'Ich wie Lehrerin sehe das anders.',
      ],
      optionsAreGerman: true,
      topic: 'als',
    ),
    WordOrderExercise(
      sentence: 'Tim, mein bester Freund, wohnt in Graz.',
      translation: 'تيم، أفضل صديق لي، يسكن في غراتس.',
      topic: 'comma',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich fahre mit Jan, ___ Freund aus der Schule.',
      translation: 'أسافر مع يان، صديق من المدرسة.',
      answer: 'einem',
      distractors: ['ein', 'einen'],
      topic: 'case',
      explanation: '[[mit]] مع Dativ: [[einem Freund]].',
    ),
    FillBlankExercise(
      sentence: 'Siehst du Frau Hahn, ___ Trainerin?',
      translation: 'هل ترى السيّدة هان، المدرّبة؟',
      answer: 'die',
      distractors: ['der', 'den'],
      topic: 'case',
      explanation: '[[sehen]] مع Akkusativ، والمؤنّث: [[die]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة: [[Das ist ein Geschenk von Peter, ___ Mann meiner '
          'Schwester.]]',
      answer: 'dem',
      topic: 'case',
      explanation: '[[von]] مع Dativ: [[dem Mann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir helfen Herrn Blum, dem Nachbarn.',
      distractors: [
        'Wir helfen Herrn Blum, den Nachbarn.',
        'Wir helfen Herrn Blum, der Nachbar.',
      ],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[helfen]] مع Dativ، والبدل كذلك.',
    ),
    FillBlankExercise(
      sentence: 'Heute ist Montag, ___ 6. Juli.',
      translation: 'اليوم الاثنين 6 يوليو.',
      answer: 'der',
      distractors: ['dem', 'das'],
      topic: 'date',
      explanation: 'هنا Nominativ: [[Heute ist Montag, der 6. Juli.]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er kommt am Samstag, dem 9. Mai.',
      distractors: [
        'Er kommt am Samstag, der 9. Mai.',
        'Er kommt am Samstag, das 9. Mai.',
      ],
      optionsAreGerman: true,
      topic: 'date',
      explanation: 'بعد [[am]] التاريخ في Dativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة في Dativ: [[Das Fest ist am Sonntag, ___ 1. August.]]',
      answer: 'dem',
      topic: 'date',
      explanation: '[[am Sonntag]] في Dativ، فالتاريخ أيضاً: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Sie arbeitet ___ Ingenieurin bei einer großen Firma.',
      translation: 'تعمل مهندسة في شركة كبيرة.',
      answer: 'als',
      distractors: ['wie', 'für'],
      topic: 'als',
      explanation: 'المهنة الحقيقية مع [[als]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[als]] هنا؟',
      german: 'Als Vater mache ich mir Sorgen.',
      answer: 'weil ich Vater bin',
      distractors: [
        'wie ein Vater, aber ich bin keiner',
        'bevor ich Vater war',
      ],
      optionsAreGerman: true,
      topic: 'als',
      explanation: '[[als]] + اسم = بصفتي.',
    ),
    FillBlankExercise(
      sentence: 'Man kennt ihn als ___ Arzt.',
      translation: 'يعرفه الناس طبيباً جيّداً.',
      answer: 'guten',
      distractors: ['guter', 'gutem'],
      topic: 'als',
      explanation: '[[ihn]] في Akkusativ، فتكون الصفة [[guten]].',
    ),
    WordOrderExercise(
      sentence: 'Als Kind lebte sie in Polen.',
      translation: 'عاشت في بولندا وهي طفلة.',
      topic: 'als',
      explanation: '[[als Kind]] في المكان الأول، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفواصل الصحيحة؟',
      answer: 'Paul, der Koch, ist krank.',
      distractors: ['Paul der Koch, ist krank.', 'Paul, der Koch ist krank.'],
      optionsAreGerman: true,
      topic: 'comma',
      explanation: 'البدل بين فاصلتين، واحدة قبله وواحدة بعده.',
    ),
    WordOrderExercise(
      sentence: 'Herr Vogt, der Hausmeister, hat den Schlüssel.',
      translation: 'عند السيّد فوغت، حارس المبنى، المفتاح.',
      topic: 'comma',
      explanation: 'الاسم، ثم البدل بين فاصلتين، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'من هو الحارس؟',
      german: 'Emil, der Hausmeister, ruft Karl.',
      answer: 'Emil',
      distractors: ['Karl', 'niemand'],
      optionsAreGerman: true,
      topic: 'comma',
      explanation: 'البدل يشرح الاسم الذي قبله مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما وظيفة البدل؟',
      answer: 'يشرح الاسم الذي قبله',
      distractors: ['يحلّ محلّ الفعل', 'ينفي الجملة'],
      topic: 'comma',
      explanation: 'مثال: [[Frau Kern, die Leiterin]].',
    ),
  ],
  words: b2AppositionWords,
);

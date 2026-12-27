import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_transport.dart';

const a1Transport = Lesson(
  id: 'a1-24-transport',
  levelCode: 'A1',
  title: 'المواصلات',
  titleGerman: 'Verkehrsmittel',
  sections: [
    ExplanationSection(
      title: 'بأيّ وسيلة؟ mit',
      body:
          'نقول وسيلة النقل بـ[[mit]]، وبعدها يأتي Dativ دائماً:\n'
          '[[mit dem Bus]]، [[mit dem Zug]]، [[mit dem Taxi]]، [[mit dem Auto]] '
          '(der/das ← [[dem]])\n'
          '[[mit der U-Bahn]]، [[mit der Straßenbahn]] (die ← [[der]])\n'
          'وعلى الأقدام: [[zu Fuß]].',
      phrases: [
        Phrase('Ich fahre mit dem Bus.', 'أذهب بالحافلة.'),
        Phrase('Sie fährt mit der U-Bahn.', 'تذهب بالمترو.'),
        Phrase('Wir gehen zu Fuß.', 'نذهب مشياً.'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال السفر المنفصلة',
      body:
          '[[einsteigen]] (يركب)، [[aussteigen]] (ينزل)، [[umsteigen]] (يغيّر)، '
          '[[abfahren]] (ينطلق)، [[ankommen]] (يصل).\n'
          'السابقة في آخر الجملة: [[Der Zug fährt um 8 Uhr ab.]] '
          '[[Wo steige ich um?]]',
    ),
    ExplanationSection(
      title: 'في المحطة',
      body: 'جمل مفيدة:',
      phrases: [
        Phrase(
          'Wann fährt der nächste Zug nach Köln?',
          'متى ينطلق القطار القادم إلى كولونيا؟',
        ),
        Phrase('Von welchem Gleis?', 'من أيّ رصيف؟'),
        Phrase('Muss ich umsteigen?', 'هل يجب أن أغيّر القطار؟'),
        Phrase('Einmal nach Bonn, einfach.', 'تذكرة واحدة إلى بون، ذهاب فقط.'),
        Phrase('Zweimal hin und zurück, bitte.', 'تذكرتان ذهاب وإياب من فضلك.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich fahre jeden Tag mit der Straßenbahn.',
      'أركب الترامواي كلّ يوم.',
    ),
    Phrase('Der Zug kommt um 14:20 Uhr an.', 'القطار يصل في 14:20.'),
    Phrase('Steigen Sie am Marktplatz aus.', 'انزل عند ساحة السوق.'),
    Phrase(
      'In Frankfurt muss ich umsteigen.',
      'في فرانكفورت يجب أن أغيّر القطار.',
    ),
    Phrase('Der ICE fährt von Gleis 7 ab.', 'القطار السريع ينطلق من الرصيف 7.'),
    Phrase(
      'Schnell, sonst verpassen wir den Bus!',
      'بسرعة، وإلا ستفوتنا الحافلة!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich fahre mit ___ U-Bahn.',
      translation: 'أذهب بالمترو.',
      answer: 'der',
      distractors: ['dem', 'die'],
      explanation:
          'بعد [[mit]] يأتي Dativ دائماً، فتصير [[die]] ← [[der]]: [[mit der '
          'U-Bahn]].',
    ),
    FillBlankExercise(
      sentence: 'Der Zug fährt um zehn Uhr ___.',
      translation: 'القطار ينطلق في العاشرة.',
      answer: 'ab',
      distractors: ['an', 'um'],
      explanation: '[[abfahren]] = ينطلق، و[[ab]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد تذكرة ذهاب وإياب. ماذا تقول؟',
      answer: 'Einmal hin und zurück, bitte.',
      distractors: ['Einmal einfach, bitte.', 'Einmal umsteigen, bitte.'],
      optionsAreGerman: true,
      explanation: '[[hin und zurück]] = ذهاب وإياب، و[[einfach]] = ذهاب فقط.',
    ),
    WordOrderExercise(
      sentence: 'Wann kommt der Bus an?',
      translation: 'متى تصل الحافلة؟',
      explanation:
          '[[ankommen]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر '
          'الجملة: [[kommt … an]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول: «أذهب مشياً»؟',
      answer: 'Ich gehe zu Fuß.',
      distractors: ['Ich fahre mit dem Fuß.', 'Ich gehe mit Fuß.'],
      optionsAreGerman: true,
      explanation: '[[zu Fuß]] = مشياً على الأقدام.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir fahren mit ___ Taxi.',
      translation: 'نذهب بسيارة الأجرة.',
      answer: 'dem',
      distractors: ['der', 'den'],
      topic: 'mit',
    ),
    FillBlankExercise(
      sentence: 'In Mannheim müssen Sie ___.',
      translation: 'في مانهايم يجب أن تغيّر القطار.',
      answer: 'umsteigen',
      distractors: ['steigen um', 'umsteigt'],
      topic: 'separable',
    ),
    WordOrderExercise(
      sentence: 'Ich steige an der Haltestelle aus.',
      translation: 'أنزل عند الموقف.',
      topic: 'separable',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف من أيّ رصيف ينطلق القطار. ماذا تسأل؟',
      answer: 'Von welchem Gleis fährt der Zug?',
      distractors: ['Wann kommt der Zug an?', 'Muss ich umsteigen?'],
      optionsAreGerman: true,
      topic: 'station',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[einfach]] عند شراء تذكرة؟',
      answer: 'ذهاب فقط',
      distractors: ['ذهاب وإياب', 'بالدرجة الأولى'],
      topic: 'station',
    ),
  ],
  support: [
    // ── mit ──
    FillBlankExercise(
      sentence: 'Er kommt mit ___ Fahrrad.',
      translation: 'يأتي بالدرّاجة.',
      answer: 'dem',
      distractors: ['der', 'das'],
      topic: 'mit',
      explanation:
          'بعد [[mit]] يأتي Dativ دائماً، فتصير [[das]] ← [[dem]]: [[mit dem '
          'Fahrrad]].',
    ),
    FillBlankExercise(
      sentence: 'Sie fährt mit ___ Straßenbahn.',
      translation: 'تذهب بالترامواي.',
      answer: 'der',
      distractors: ['dem', 'die'],
      topic: 'mit',
      explanation:
          'بعد [[mit]] يأتي Dativ دائماً، فتصير [[die]] ← [[der]]: [[mit der '
          'Straßenbahn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة؟',
      answer: 'mit dem Zug',
      distractors: ['mit der Zug', 'mit den Zug'],
      optionsAreGerman: true,
      topic: 'mit',
      explanation:
          'بعد [[mit]] يأتي Dativ دائماً، فتصير [[der]] ← [[dem]]: [[mit dem '
          'Zug]].',
    ),
    WordOrderExercise(
      sentence: 'Wir fahren mit dem Schiff nach Tunis.',
      translation: 'نسافر بالسفينة إلى تونس.',
      topic: 'mit',
      explanation:
          'بعد [[mit]] يأتي Dativ دائماً، فتصير [[das]] ← [[dem]]: [[mit dem '
          'Schiff]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich gehe zu ___.]] (مشياً)',
      answer: 'Fuß',
      topic: 'mit',
      explanation: '[[zu Fuß]] = مشياً.',
    ),
    // ── الأفعال المنفصلة ──
    FillBlankExercise(
      sentence: 'Bitte ___ Sie schnell ein!',
      translation: 'اركب بسرعة من فضلك!',
      answer: 'steigen',
      distractors: ['einsteigen', 'steigt'],
      topic: 'separable',
      explanation:
          'الأمر مع [[Sie]]: الفعل أولاً ثم [[Sie]]، وسابقة [[einsteigen]] في '
          'الآخر: [[Steigen Sie … ein!]]',
    ),
    FillBlankExercise(
      sentence: 'Wann ___ das Flugzeug an?',
      translation: 'متى تصل الطائرة؟',
      answer: 'kommt',
      distractors: ['ankommt', 'kommen'],
      topic: 'separable',
      explanation:
          '[[ankommen]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر '
          'الجملة: [[kommt … an]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Bus fährt gleich ab.',
      distractors: ['Der Bus abfährt gleich.', 'Der Bus fährt ab gleich.'],
      optionsAreGerman: true,
      topic: 'separable',
      explanation: 'السابقة [[ab]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wo steige ich ___?]] (أغيّر)',
      answer: 'um',
      topic: 'separable',
      explanation:
          '[[umsteigen]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر '
          'الجملة: [[steige … um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[aussteigen]]؟',
      answer: 'ينزل',
      distractors: ['يركب', 'يصل'],
      topic: 'separable',
      explanation: '[[aussteigen]] = ينزل، و[[einsteigen]] = يركب.',
    ),
    // ── في المحطة ──
    FillBlankExercise(
      sentence: 'Wann fährt der ___ Zug nach Hamburg?',
      translation: 'متى ينطلق القطار القادم إلى هامبورغ؟',
      answer: 'nächste',
      distractors: ['letzte', 'erste'],
      topic: 'station',
      explanation: '[[der nächste Zug]] = القطار القادم.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Gleis 3]]؟',
      answer: 'الرصيف رقم 3',
      distractors: ['الساعة 3', 'التذكرة رقم 3'],
      topic: 'station',
      explanation: '[[das Gleis]] = رقم الرصيف (السكّة).',
    ),
    FillBlankExercise(
      sentence: 'Gibt es eine direkte ___?',
      translation: 'هل توجد رحلة مباشرة؟',
      answer: 'Verbindung',
      distractors: ['Ankunft', 'Fahrkarte'],
      topic: 'station',
      explanation: '[[die Verbindung]] = الرحلة بين مكانين.',
    ),
    WordOrderExercise(
      sentence: 'Muss ich in Köln umsteigen?',
      translation: 'هل يجب أن أغيّر القطار في كولونيا؟',
      topic: 'station',
      explanation: '[[Muss]] أولاً، و[[umsteigen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Zweimal hin und ___, bitte.]]',
      answer: 'zurück',
      topic: 'station',
      explanation: '[[hin und zurück]] = ذهاب وإياب.',
    ),
  ],
  words: a1TransportWords,
);

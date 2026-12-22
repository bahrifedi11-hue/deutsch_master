import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_extended_participle_two.dart';

const b2ExtendedParticipleTwo = Lesson(
  id: 'b2-27-extended-participle-two',
  levelCode: 'B2',
  title: 'الصفة الموسّعة مع Partizip II',
  titleGerman: 'Erweitertes Partizip II',
  sections: [
    ExplanationSection(
      title: 'المعنى: مبني للمجهول أو منتهٍ',
      body:
          'Partizip II قبل الاسم له غالباً معنى Passiv: الاسم لم يفعل '
          'الشيء، بل فُعل به:',
      phrases: [
        Phrase(
          'die Briefe, die von ihm geschrieben wurden',
          'الرسائل التي كتبها',
        ),
        Phrase('die von ihm geschriebenen Briefe', 'الرسائل المكتوبة بيده'),
      ],
    ),
    ExplanationSection(
      title: 'مع أفعال sein',
      body: 'مع أفعال الحركة والتغيّر المعنى: انتهى الحدث:',
      phrases: [
        Phrase(
          'der gestern angekommene Gast = der Gast, der gestern angekommen '
              'ist',
          'الضيف الذي وصل أمس',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المقارنة مع Partizip I',
      body: '[[-d]] يعني أنّ الفعل يحدث الآن، وPartizip II يعني أنّه انتهى:',
      phrases: [
        Phrase('das sinkende Schiff', 'السفينة التي تغرق الآن'),
        Phrase('das gesunkene Schiff', 'السفينة التي غرقت'),
      ],
    ),
    ExplanationSection(
      title: 'zu + Partizip I: يجب أو يمكن',
      body: 'مثل [[sein + zu]]:',
      phrases: [
        Phrase(
          'die zu lösende Aufgabe = die Aufgabe, die zu lösen ist',
          'المهمّة التي يجب حلّها',
        ),
        Phrase(
          'die leicht zu lösende Aufgabe',
          'المهمّة التي يمكن حلّها بسهولة',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Das im Jahr 1880 gemalte Bild hängt in der Galerie.',
      'اللوحة المرسومة سنة 1880 معلّقة في المعرض.',
    ),
    Phrase(
      'Die von einem jungen Bildhauer geschaffene Skulptur steht im '
          'Hof.',
      'التمثال الذي صنعه نحّات شابّ موجود في الساحة.',
    ),
    Phrase(
      'Die aus dem Museum gestohlenen Bilder sind wieder da.',
      'عادت اللوحات المسروقة من المتحف.',
    ),
    Phrase(
      'Der kürzlich verstorbene Maler war sehr bekannt.',
      'كان الرسّام الذي توفّي مؤخّراً مشهوراً جداً.',
    ),
    Phrase(
      'Die zu bezahlende Summe steht auf der Rechnung.',
      'المبلغ الواجب دفعه مكتوب على الفاتورة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'das Bild, das gestern verkauft wurde → das gestern ___ Bild',
      translation: 'اللوحة التي بيعت أمس',
      answer: 'verkaufte',
      distractors: ['verkaufende', 'verkauften'],
      explanation: 'معنى Passiv: Partizip II، والنهاية بعد [[das]]: [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'der Zug, der schon abgefahren ist → der schon ___ Zug',
      translation: 'القطار الذي غادر',
      answer: 'abgefahrene',
      distractors: ['abfahrende', 'abgefahrenen'],
      explanation: 'الحدث انتهى: Partizip II [[abgefahren]] مع [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'die von ihr gemalten Bilder',
      answer: 'die Bilder, die sie gemalt hat',
      distractors: [
        'die Bilder, die sie malen wird',
        'die Bilder, auf denen sie zu sehen ist',
      ],
      optionsAreGerman: true,
      explanation: '[[von ihr gemalt]]: هي التي رسمت.',
    ),
    WordOrderExercise(
      sentence: 'Die gestern eröffnete Ausstellung dauert bis Mai.',
      translation: 'المعرض الذي افتُتح أمس يستمرّ حتى مايو.',
      explanation: 'الأداة، ثم الصفة الموسّعة، ثم الاسم والفعل.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[die Regeln, die zu beachten sind → die zu ___ Regeln]]',
      answer: 'beachtenden',
      explanation: '[[zu]] + Partizip I [[beachtend]] مع نهاية الجمع [[-en]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'die Tür, die geschlossen wurde → die ___ Tür',
      translation: 'الباب الذي أُغلق',
      answer: 'geschlossene',
      distractors: ['schließende', 'geschlossenen'],
      topic: 'passive',
    ),
    FillBlankExercise(
      sentence: 'der Baum, der umgefallen ist → der ___ Baum',
      translation: 'الشجرة التي سقطت',
      answer: 'umgefallene',
      distractors: ['umfallende', 'umgefallenen'],
      topic: 'finished',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'das zu lesende Buch',
      answer: 'das Buch, das man lesen muss',
      distractors: [
        'das Buch, das man gelesen hat',
        'das Buch, das jemand gerade liest',
      ],
      optionsAreGerman: true,
      topic: 'zu',
    ),
    WordOrderExercise(
      sentence: 'Das von ihr geschriebene Buch ist spannend.',
      translation: 'الكتاب الذي كتبته مشوّق.',
      topic: 'passive',
    ),
    MultipleChoiceExercise(
      prompt: 'أي عبارة تعني أنّ الحدث انتهى؟',
      answer: 'der gelandete Pilot',
      distractors: ['der landende Pilot', 'der zu landende Pilot'],
      optionsAreGerman: true,
      topic: 'finished',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'die Suppe, die gekocht wurde → die ___ Suppe',
      translation: 'الحساء الذي طُبخ',
      answer: 'gekochte',
      distractors: ['kochende', 'gekochten'],
      topic: 'passive',
      explanation: 'معنى Passiv: [[gekocht]] مع النهاية [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'die von Kindern gemalten Bilder',
      distractors: [
        'die von Kindern malenden Bilder',
        'die von Kindern gemalt Bilder',
      ],
      optionsAreGerman: true,
      topic: 'passive',
      explanation: 'اللوحات رُسمت، فنستعمل Partizip II مع النهاية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II مع النهاية: [[das Auto, das repariert wurde '
          '→ das ___ Auto]]',
      answer: 'reparierte',
      topic: 'passive',
      explanation: '[[repariert]] مع [[-e]] بعد [[das]].',
    ),
    FillBlankExercise(
      sentence: 'Ich lese den gestern ___ Brief.',
      translation: 'أقرأ الرسالة التي وصلتني أمس.',
      answer: 'bekommenen',
      distractors: ['bekommene', 'bekommende'],
      topic: 'passive',
      explanation: 'بعد [[den]] تكون النهاية [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟ [[das kochende Wasser]] تعني:',
      answer: 'das Wasser, das gerade kocht',
      distractors: [
        'das Wasser, das gekocht wurde',
        'das Wasser, das man kochen muss',
      ],
      optionsAreGerman: true,
      topic: 'finished',
      explanation: 'Partizip I: الفعل يحدث الآن.',
    ),
    FillBlankExercise(
      sentence: 'Die ___ Blätter liegen auf dem Boden.',
      translation: 'الأوراق التي سقطت موجودة على الأرض.',
      answer: 'gefallenen',
      distractors: ['fallenden', 'gefallene'],
      topic: 'finished',
      explanation: 'الأوراق على الأرض، أي انتهى السقوط: Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'der gestern angereiste Gast',
      answer: 'der Gast, der gestern angereist ist',
      distractors: [
        'der Gast, der gestern anreisen wollte',
        'der Gast, der morgen anreist',
      ],
      optionsAreGerman: true,
      topic: 'finished',
      explanation: 'فعل حركة وانتهى الحدث.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II مع النهاية: [[die Blume, die verwelkt ist → '
          'die ___ Blume]]',
      answer: 'verwelkte',
      topic: 'finished',
      explanation: 'الذبول انتهى: [[verwelkt]] مع [[-e]].',
    ),
    FillBlankExercise(
      sentence:
          'die Arbeit, die noch zu erledigen ist → die noch zu ___ Arbeit',
      translation: 'العمل الذي ما زال يجب إنجازه',
      answer: 'erledigende',
      distractors: ['erledigte', 'erledigen'],
      topic: 'zu',
      explanation: '[[zu]] + Partizip I مع النهاية: [[zu erledigende]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'die zu bezahlende Rechnung',
      answer: 'die Rechnung, die man bezahlen muss',
      distractors: [
        'die Rechnung, die schon bezahlt ist',
        'die Rechnung, die niemand bezahlt hat',
      ],
      optionsAreGerman: true,
      topic: 'zu',
      explanation: '[[zu]] + Partizip I: يجب.',
    ),
    FillBlankExercise(
      sentence: 'ein leicht zu ___ Problem',
      translation: 'مشكلة يمكن حلّها بسهولة',
      answer: 'lösendes',
      distractors: ['gelöstes', 'lösende'],
      topic: 'zu',
      explanation: 'بعد [[ein]] مع اسم محايد: [[lösendes]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'die zu prüfenden Dokumente',
      distractors: ['die zu geprüften Dokumente', 'die prüfenden zu Dokumente'],
      optionsAreGerman: true,
      topic: 'zu',
      explanation: '[[zu]] ثم Partizip I مع النهاية.',
    ),
    WordOrderExercise(
      sentence: 'Der reparierte Computer funktioniert wieder gut.',
      translation: 'الحاسوب المُصلَح يعمل جيّداً من جديد.',
      topic: 'passive',
      explanation: 'الأداة، ثم Partizip II مع النهاية، ثم الاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة موصولة:',
      german: 'die in Rom gekaufte Tasche',
      answer: 'die Tasche, die in Rom gekauft wurde',
      distractors: [
        'die Tasche, die in Rom kauft',
        'die Tasche, die man in Rom kaufen muss',
      ],
      optionsAreGerman: true,
      topic: 'passive',
      explanation: 'Partizip II له معنى Passiv في الماضي.',
    ),
    WordOrderExercise(
      sentence: 'Die verlorenen Schlüssel lagen im Auto.',
      translation: 'كانت المفاتيح الضائعة في السيارة.',
      topic: 'finished',
      explanation: '[[verloren]] مع نهاية الجمع [[-en]] قبل الاسم.',
    ),
  ],
  words: b2ExtendedParticipleTwoWords,
);

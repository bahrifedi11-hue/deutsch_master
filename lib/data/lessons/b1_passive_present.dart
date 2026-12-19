import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_passive_present.dart';

const b1PassivePresent = Lesson(
  id: 'b1-11-passive-present',
  levelCode: 'B1',
  title: 'في المصنع: المبني للمجهول في المضارع',
  titleGerman: 'Passiv Präsens',
  sections: [
    ExplanationSection(
      title: 'الشكل',
      body:
          'نصرّف [[werden]] في المكان الثاني، ونضع Partizip II في آخر '
          'الجملة:\n'
          'تذكّر: [[ich werde, du wirst, er/sie/es wird, wir werden, ihr '
          'werdet, sie werden]].',
      phrases: [
        Phrase('Das Brot wird jeden Morgen gebacken.', 'يُخبز الخبز كلّ صباح.'),
        Phrase('Die Autos werden hier gebaut.', 'تُصنع السيّارات هنا.'),
      ],
    ),
    ExplanationSection(
      title: 'لماذا Passiv؟',
      body:
          'المهمّ هو الفعل نفسه، لا من قام به. نستعمله كثيراً في وصف العمل '
          'والإنتاج والقواعد.\n'
          'إذا أردنا ذكر الفاعل، نستعمل [[von]] + Dativ:',
      phrases: [
        Phrase(
          'Die Autos werden von Robotern lackiert.',
          'تُطلى السيّارات بواسطة روبوتات.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من الجملة النشطة إلى Passiv',
      body: 'مفعول Akkusativ يصير فاعلاً في Nominativ، و[[man]] تختفي:',
      phrases: [
        Phrase(
          'Man baut den Schrank in Polen.',
          'تُصنع الخزانة في بولندا. (نشطة)',
        ),
        Phrase(
          'Der Schrank wird in Polen gebaut.',
          'تُصنع الخزانة في بولندا. (Passiv)',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'In dieser Fabrik werden Fahrräder gebaut.',
      'تُصنع الدرّاجات في هذا المصنع.',
    ),
    Phrase(
      'Das Obst wird jeden Morgen frisch geliefert.',
      'تصل الفواكه طازجة كلّ صباح.',
    ),
    Phrase(
      'Die Pakete werden von einer Maschine gewogen.',
      'تُوزن الطرود بواسطة آلة.',
    ),
    Phrase('Der Käse wird aus Milch gemacht.', 'يُصنع الجبن من الحليب.'),
    Phrase('Wann wird die Straße repariert?', 'متى يُصلَح الشارع؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Kaffee ___ in kleinen Tassen serviert.',
      translation: 'تُقدَّم القهوة في فناجين صغيرة.',
      answer: 'wird',
      distractors: ['werden', 'ist'],
      explanation:
          '[[der Kaffee]] مفرد، وPassiv في المضارع مع [[werden]]: [[wird '
          'serviert]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Hier werden jeden Tag 200 Autos ___.]]',
      answer: 'gebaut',
      distractors: ['bauen', 'baut'],
      optionsAreGerman: true,
      explanation: 'في Passiv يأتي Partizip II في الآخر: [[gebaut]].',
    ),
    WordOrderExercise(
      sentence: 'Die Briefe werden von der Sekretärin geschrieben.',
      translation: 'تُكتب الرسائل من قِبل السكرتيرة.',
      explanation:
          '[[werden]] في المكان الثاني، ثمّ الفاعل مع [[von]]، ثمّ '
          '[[geschrieben]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Essen wird von ___ Vater gekocht.',
      translation: 'يُطبخ الطعام من قِبل أبي.',
      answer: 'meinem',
      distractors: ['mein', 'meinen'],
      explanation: 'بعد [[von]] تأتي حالة Dativ: [[meinem Vater]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Man öffnet die Tür. → Die Tür ___ geöffnet.]]',
      answer: 'wird',
      explanation: '[[die Tür]] صارت الفاعل، وهي مفرد: [[wird geöffnet]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Fenster ___ jede Woche geputzt.',
      translation: 'تُنظَّف النوافذ كلّ أسبوع.',
      answer: 'werden',
      distractors: ['wird', 'haben'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة في Passiv؟',
      answer: 'Der Kuchen wird gebacken.',
      distractors: ['Der Kuchen wird kalt.', 'Anna wird Bäckerin.'],
      optionsAreGerman: true,
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Passiv: [[Man repariert den Computer.]]',
      answer: 'Der Computer wird repariert.',
      distractors: [
        'Den Computer wird repariert.',
        'Der Computer wird reparieren.',
      ],
      optionsAreGerman: true,
      topic: 'active-passive',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder werden ___ ihrer Tante abgeholt.',
      translation: 'تأخذ الخالة الأطفال. (Passiv)',
      answer: 'von',
      distractors: ['aus', 'für'],
      topic: 'agent',
    ),
    WordOrderExercise(
      sentence: 'In diesem Land wird viel Tee getrunken.',
      translation: 'يُشرب الشاي كثيراً في هذا البلد.',
      topic: 'form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich ___ oft nach dem Weg gefragt.',
      translation: 'كثيراً ما أُسأل عن الطريق.',
      answer: 'werde',
      distractors: ['werden', 'bin'],
      topic: 'form',
      explanation: 'مع [[ich]]: [[werde]] + Partizip II.',
    ),
    FillBlankExercise(
      sentence: 'Das Geschäft ___ um acht Uhr geöffnet.',
      translation: 'يُفتح المحلّ في الثامنة.',
      answer: 'wird',
      distractors: ['werden', 'hat'],
      topic: 'form',
      explanation: '[[das Geschäft]] مفرد: [[wird geöffnet]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Zeitungen werden nachts ___.]] (drucken)',
      answer: 'gedruckt',
      topic: 'form',
      explanation: 'Partizip II من [[drucken]] هو [[gedruckt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Auto wird heute gewaschen.',
      distractors: [
        'Das Auto wird gewaschen heute.',
        'Das Auto heute wird gewaschen.',
      ],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[wird]] في المكان الثاني، وPartizip II في آخر الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المهمّ في جملة Passiv؟',
      answer: 'الفعل وما يحدث',
      distractors: ['اسم الفاعل', 'الزمن فقط'],
      topic: 'form',
      explanation: '[[Das Haus wird gebaut.]]: لا يهمّنا من يبنيه.',
    ),
    WordOrderExercise(
      sentence: 'Hier werden viele Sprachen gesprochen.',
      translation: 'تُتكلَّم هنا لغات كثيرة.',
      topic: 'form',
      explanation:
          '[[werden]] جمع بسبب [[viele Sprachen]]، و[[gesprochen]] في '
          'الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Kind wird ___ Arzt untersucht.',
      translation: 'يفحص الطبيب الطفل. (Passiv)',
      answer: 'vom',
      distractors: ['den', 'der'],
      topic: 'agent',
      explanation: '[[von + dem = vom]]: الفاعل في Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'من يكتب الرسالة؟',
      german: 'Der Brief wird von Frau Kern geschrieben.',
      answer: 'Frau Kern',
      distractors: ['der Brief', 'niemand'],
      optionsAreGerman: true,
      topic: 'agent',
      explanation: 'من يقوم بالفعل يأتي بعد [[von]].',
    ),
    FillBlankExercise(
      sentence: 'Die Blumen werden von ___ Nachbarin gegossen.',
      translation: 'تسقي جارتنا الأزهار. (Passiv)',
      answer: 'unserer',
      distractors: ['unsere', 'unseren'],
      topic: 'agent',
      explanation: '[[von]] + Dativ، و[[die Nachbarin]] مؤنّث: [[unserer]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Suppe wird ___ meiner Oma gekocht.]]',
      answer: 'von',
      topic: 'agent',
      explanation: 'نذكر الفاعل في Passiv مع [[von]].',
    ),
    FillBlankExercise(
      sentence: 'Man bringt den Brief. → ___ Brief wird gebracht.',
      translation: 'تُحضَر الرسالة.',
      answer: 'Der',
      distractors: ['Den', 'Dem'],
      topic: 'active-passive',
      explanation:
          'مفعول Akkusativ [[den Brief]] يصير Nominativ: [[der Brief]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة مع [[man]]: [[Der Müll wird abgeholt.]]',
      answer: 'Man holt den Müll ab.',
      distractors: ['Man holt der Müll ab.', 'Man wird den Müll ab.'],
      optionsAreGerman: true,
      topic: 'active-passive',
      explanation: 'في الجملة النشطة يعود الاسم إلى Akkusativ: [[den Müll]].',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى Passiv: [[Man verkauft die Karten. → Die Karten ___ '
          'verkauft.]]',
      answer: 'werden',
      topic: 'active-passive',
      explanation: '[[die Karten]] جمع: [[werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى Passiv: [[Die Köchin schneidet das Fleisch.]]',
      answer: 'Das Fleisch wird von der Köchin geschnitten.',
      distractors: [
        'Das Fleisch wird die Köchin geschnitten.',
        'Die Köchin wird vom Fleisch geschnitten.',
      ],
      optionsAreGerman: true,
      topic: 'active-passive',
      explanation:
          '[[das Fleisch]] يصير الفاعل، و[[die Köchin]] تأتي بعد [[von]] '
          'في Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Der Tisch wird in Italien gebaut.',
      translation: 'تُصنع الطاولة في إيطاليا.',
      topic: 'active-passive',
      explanation:
          '[[der Tisch]] في Nominativ، ثمّ [[wird]]، و[[gebaut]] في الآخر.',
    ),
  ],
  words: b1PassivePresentWords,
);

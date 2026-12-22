import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_nouns_from_adjectives.dart';

const b2NounsFromAdjectives = Lesson(
  id: 'b2-46-nouns-from-adjectives',
  levelCode: 'B2',
  title: 'أسماء بلا نهاية: der Flug و das Gute',
  titleGerman: 'Nominalisierung ohne Suffix',
  sections: [
    ExplanationSection(
      title: 'من جذر الفعل',
      body:
          'نأخذ جذر الفعل بلا نهاية. الاسم مذكّر غالباً، وكثيراً ما يتغيّر '
          'حرف العلّة:',
      phrases: [
        Phrase(
          'fliegen → der Flug · springen → der Sprung · werfen → der Wurf',
          'يطير ← الطيران · يقفز ← القفزة · يرمي ← الرمية',
        ),
        Phrase(
          'Der Flug dauert zwei Stunden.',
          'تستغرق الرحلة الجوّية ساعتين.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من الصفة مع -e',
      body:
          'الاسم مؤنّث، ويتغيّر حرف العلّة غالباً ([[a → ä, o → ö, u → '
          'ü]]):',
      phrases: [
        Phrase(
          'groß → die Größe · hoch → die Höhe · tief → die Tiefe',
          'كبير ← الحجم · عالٍ ← الارتفاع · عميق ← العمق',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Ge-…-e: تكرار مزعج',
      body: 'الاسم محايد، وفيه شعور سلبي:',
      phrases: [
        Phrase(
          'reden → das Gerede · schreien → das Geschrei',
          'يتكلّم ← الثرثرة · يصرخ ← الصراخ',
        ),
        Phrase('Dieses Gerede nervt mich.', 'هذه الثرثرة تزعجني.'),
      ],
    ),
    ExplanationSection(
      title: 'das + صفة: معنى عامّ',
      body:
          'الصفة تصير اسماً محايداً بحرف كبير، ونهايتها نهاية صفة. بعد '
          '[[etwas, nichts, viel]] تكون النهاية [[-es]]:',
      phrases: [
        Phrase('Das Wichtigste ist die Gesundheit.', 'الأهمّ هو الصحّة.'),
        Phrase(
          'Ich wünsche dir alles Gute und viel Schönes.',
          'أتمنّى لك كل خير وأشياء جميلة كثيرة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Der Sprung ins Wasser war mutig.', 'كانت القفزة إلى الماء شجاعة.'),
    Phrase('Der See hat eine Tiefe von 80 Metern.', 'عمق البحيرة 80 متراً.'),
    Phrase('Hör nicht auf das Gerede der Leute!', 'لا تصغِ إلى ثرثرة الناس!'),
    Phrase(
      'Das Schöne an der Reise war die Ruhe.',
      'الجميل في الرحلة كان الهدوء.',
    ),
    Phrase('Gibt es etwas Neues?', 'هل من جديد؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'springen → ___ Sprung war fast sieben Meter weit.',
      translation: 'كان طول القفزة سبعة أمتار تقريباً.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      explanation: 'الأسماء من جذر الفعل مذكّرة غالباً: [[der Sprung]].',
    ),
    FillBlankExercise(
      sentence: 'Die ___ des Turms beträgt 120 Meter. (hoch)',
      translation: 'ارتفاع البرج 120 متراً.',
      answer: 'Höhe',
      distractors: ['Hoche', 'Höhung'],
      explanation: 'من [[hoch]] مع [[-e]]: [[die Höhe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة فيها شعور سلبي وتكرار؟',
      answer: 'das Gerede',
      distractors: ['die Rede', 'der Redner'],
      optionsAreGerman: true,
      explanation: 'الصيغة [[Ge-…-e]] تعني غالباً تكراراً مزعجاً.',
    ),
    WordOrderExercise(
      sentence: 'Das Wesentliche steht auf der ersten Seite.',
      translation: 'الأمر الأساسي مكتوب في الصفحة الأولى.',
      explanation: '[[das Wesentliche]] اسم من صفة، ثم الفعل مباشرة.',
    ),
    TypingExercise(
      prompt: 'اكتب الاسم بلا أداة: [[werfen → der ___]]',
      answer: 'Wurf',
      explanation: 'يتغيّر حرف العلّة: [[werfen → der Wurf]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'fliegen → ___ Flug nach Rom ist verspätet.',
      translation: 'الرحلة إلى روما متأخّرة.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      topic: 'verb',
    ),
    FillBlankExercise(
      sentence: 'Welche ___ hat der Tisch? – 90 Zentimeter. (breit)',
      translation: 'ما عرض الطاولة؟ – 90 سنتيمتراً.',
      answer: 'Breite',
      distractors: ['Breitheit', 'Breitung'],
      topic: 'adjective',
    ),
    FillBlankExercise(
      sentence: 'Ich habe nichts ___ gehört.',
      translation: 'لم أسمع شيئاً جديداً.',
      answer: 'Neues',
      distractors: ['Neue', 'neu'],
      topic: 'neuter',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[das Geschrei]]؟',
      answer: 'langes, lautes Schreien',
      distractors: ['ein kurzer Brief', 'ein stiller Ort'],
      optionsAreGerman: true,
      topic: 'ge',
    ),
    WordOrderExercise(
      sentence: 'Das Beste kommt immer am Schluss.',
      translation: 'الأفضل يأتي دائماً في الآخر.',
      topic: 'neuter',
    ),
  ],
  support: [
    TypingExercise(
      prompt: 'اكتب الاسم بلا أداة: [[greifen → der ___]]',
      answer: 'Griff',
      topic: 'verb',
      explanation: 'يتغيّر حرف العلّة: [[greifen → der Griff]].',
    ),
    FillBlankExercise(
      sentence: '___ Schwung des Tennisspielers war perfekt.',
      translation: 'كانت حركة لاعب التنس مثالية.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      topic: 'verb',
      explanation: 'من [[schwingen]]: اسم مذكّر بلا نهاية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم من [[beginnen]]؟',
      answer: 'der Beginn',
      distractors: ['die Beginne', 'das Beginnung'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: 'جذر الفعل بلا نهاية، وهو مذكّر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفعل من [[der Gang]]؟',
      answer: 'gehen',
      distractors: ['geben', 'fangen'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: '[[gehen → der Gang]]: يتغيّر الجذر.',
    ),
    FillBlankExercise(
      sentence: 'Die ___ des Sees kennt niemand genau. (tief)',
      translation: 'لا أحد يعرف عمق البحيرة بدقّة.',
      answer: 'Tiefe',
      distractors: ['Tiefheit', 'Tief'],
      topic: 'adjective',
      explanation: 'من [[tief]] مع [[-e]]: [[die Tiefe]].',
    ),
    TypingExercise(
      prompt: 'اكتب الاسم بلا أداة: [[lang → die ___]]',
      answer: 'Länge',
      topic: 'adjective',
      explanation: 'مع [[-e]] يتغيّر [[a]] إلى [[ä]]: [[die Länge]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة الأسماء مثل [[Größe, Höhe, Breite]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'adjective',
      explanation: 'الأسماء من الصفة مع [[-e]] مؤنّثة.',
    ),
    WordOrderExercise(
      sentence: 'Die Breite der Straße reicht nicht aus.',
      translation: 'عرض الشارع لا يكفي.',
      topic: 'adjective',
      explanation: 'الاسم مع Genitiv، ثم الفعل، و[[aus]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er hat etwas ___ gesagt.',
      translation: 'قال شيئاً مهمّاً.',
      answer: 'Wichtiges',
      distractors: ['Wichtige', 'wichtig'],
      topic: 'neuter',
      explanation: 'بعد [[etwas]]: صفة بحرف كبير مع [[-es]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالاسم من [[gut]]: [[Ich wünsche dir alles ___!]]',
      answer: 'Gute',
      topic: 'neuter',
      explanation: 'بعد [[alles]] تكون النهاية [[-e]]: [[alles Gute]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Schlimmste ist vorbei.',
      distractors: [
        'Der Schlimmste ist vorbei die Sache.',
        'Das schlimm ist vorbei.',
      ],
      optionsAreGerman: true,
      topic: 'neuter',
      explanation: 'الأمر الأسوأ: [[das Schlimmste]] محايد وبحرف كبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة تعبّر عن تكرار مزعج؟',
      answer: 'das Gelaufe',
      distractors: ['der Lauf', 'der Läufer'],
      optionsAreGerman: true,
      topic: 'ge',
      explanation: 'الصيغة [[Ge-…-e]]: ركض متكرّر مزعج.',
    ),
    FillBlankExercise(
      sentence: 'Hör auf mit ___ Gerede!',
      translation: 'كفى هذه الثرثرة!',
      answer: 'dem',
      distractors: ['der', 'den'],
      topic: 'ge',
      explanation:
          'الأسماء بـ[[Ge-…-e]] محايدة، وبعد [[mit]] يأتي Dativ: [[dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Geschrei]] و[[Gerede]]؟',
      answer: 'das',
      distractors: ['der', 'die'],
      optionsAreGerman: true,
      topic: 'ge',
      explanation: 'الأسماء بـ[[Ge-]] لتكرار الفعل محايدة.',
    ),
    WordOrderExercise(
      sentence: 'Der Wurf ging leider daneben.',
      translation: 'لم تصب الرمية الهدف للأسف.',
      topic: 'verb',
      explanation: '[[der Wurf]] من [[werfen]]، ثم الفعل [[ging]].',
    ),
  ],
  words: b2NounsFromAdjectivesWords,
);

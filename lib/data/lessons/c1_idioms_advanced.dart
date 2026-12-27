import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_idioms_advanced.dart';

const c1IdiomsAdvanced = Lesson(
  id: 'c1-25-idioms-advanced',
  levelCode: 'C1',
  title: 'أمثال وتعابير متقدّمة',
  titleGerman: 'Redewendungen II',
  sections: [
    ExplanationSection(
      title: 'صور من البحر والمسرح والحرف',
      body: 'المعنى ليس مجموع الكلمات. نسأل: من أين جاءت الصورة؟',
      phrases: [
        Phrase(
          'Der neue Chef konnte das Ruder herumreißen.',
          'استطاع الرئيس الجديد أن يغيّر الاتّجاه وينقذ الوضع.',
        ),
        Phrase(
          'Bei der Reform sind die Armen auf der Strecke geblieben.',
          'في الإصلاح ضاع الفقراء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفعل يتصرّف والباقي ثابت',
      body: 'نغيّر الزمن والشخص، ولا نغيّر الأسماء والأدوات:',
      phrases: [
        Phrase(
          'Du hast den Nagel auf den Kopf getroffen!',
          'أصبت كبد الحقيقة!',
        ),
        Phrase('Sie goss noch Öl ins Feuer.', 'زادت الطين بلّة.'),
      ],
    ),
    ExplanationSection(
      title: 'الأسلوب',
      body:
          'أكثرها للكلام والصحافة. في رسالة رسمية نستعمل المعنى المباشر. '
          'تعبير واحد في الفقرة يكفي:',
      phrases: [
        Phrase(
          'Er schenkte ihr reinen Wein ein. = Er sagte ihr die Wahrheit.',
          'قال لها الحقيقة كاملة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا نترجم حرفياً',
      body: 'التعبير العربي قد يستعمل صورة أخرى تماماً:',
      phrases: [
        Phrase('Er hat ein Brett vor dem Kopf.', 'لا يفهم أبسط الأمور.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Nach drei Niederlagen warf der Trainer das Handtuch.',
      'بعد ثلاث هزائم استسلم المدرّب.',
    ),
    Phrase('Sie hielt die Rede aus dem Stegreif.', 'ألقت الكلمة ارتجالاً.'),
    Phrase('Lass bitte die Kirche im Dorf!', 'لا تبالغ من فضلك!'),
    Phrase(
      'Das Spiel stand bis zuletzt auf Messers Schneide.',
      'بقيت نتيجة المباراة معلّقة حتى النهاية.',
    ),
    Phrase('In dieser Gruppe gibt sie den Ton an.', 'هي من يقود هذه المجموعة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er sagte genau das Richtige. Er traf den ___ auf den Kopf.',
      translation: 'قال الكلام الصحيح تماماً. أصاب كبد الحقيقة.',
      answer: 'Nagel',
      distractors: ['Hammer', 'Stein'],
      explanation: '[[den Nagel auf den Kopf treffen]] = يصيب تماماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Er wirft das Handtuch.',
      answer: 'يستسلم',
      distractors: ['يستحمّ', 'يغضب'],
      explanation: 'صورة من الملاكمة: رمي المنشفة يعني الاستسلام.',
    ),
    FillBlankExercise(
      sentence: 'Sie sprach ohne Vorbereitung, aus dem ___.',
      translation: 'تكلّمت بلا تحضير، ارتجالاً.',
      answer: 'Stegreif',
      distractors: ['Reifen', 'Stehplatz'],
      explanation: '[[aus dem Stegreif]] = ارتجالاً.',
    ),
    WordOrderExercise(
      sentence: 'Wir müssen in den sauren Apfel beißen.',
      translation: 'علينا أن نقبل بالأمر المزعج.',
      explanation:
          'مع [[müssen]] يذهب المصدر [[beißen]] إلى الآخر. و[[in]] للاتّجاه + '
          'Akkusativ: [[in den sauren Apfel]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Bitte spiel mit offenen ___!]] (كن صريحاً)',
      answer: 'Karten',
      explanation: 'صورة من لعب الورق: [[mit offenen Karten spielen]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Er liest zwischen den Zeilen.',
      answer: 'يفهم المعنى الخفي',
      distractors: ['يقرأ ببطء', 'يكتب نصّاً قصيراً'],
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Hör auf, du gießt nur Öl ins ___!',
      translation: 'كفّ، أنت تزيد الطين بلّة!',
      answer: 'Feuer',
      distractors: ['Wasser', 'Meer'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب رسالة رسمية بدل [[reinen Wein einschenken]]؟',
      answer: 'Wir möchten Sie offen informieren.',
      distractors: ['Wir geben den Ton an.', 'Wir beißen in den sauren Apfel.'],
      optionsAreGerman: true,
      topic: 'style',
    ),
    FillBlankExercise(
      sentence: 'Er übertreibt. Er soll die ___ im Dorf lassen.',
      translation: 'إنّه يبالغ. عليه ألّا يبالغ.',
      answer: 'Kirche',
      distractors: ['Schule', 'Kuh'],
      topic: 'form',
    ),
    WordOrderExercise(
      sentence: 'Der Trainer konnte das Ruder noch herumreißen.',
      translation: 'استطاع المدرّب أن ينقذ الوضع في آخر لحظة.',
      topic: 'form',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Bei dem Streit blieb die Wahrheit auf der Strecke.',
      answer: 'ضاعت الحقيقة',
      distractors: ['انتصرت الحقيقة', 'ظهرت الحقيقة على الطريق'],
      topic: 'meaning',
      explanation: '[[auf der Strecke bleiben]] = يضيع في الطريق، لا ينجح.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Heute habe ich ein Brett vor dem Kopf.',
      answer: 'لا أفهم شيئاً اليوم',
      distractors: ['أصبت برأسي', 'عندي فكرة رائعة'],
      topic: 'meaning',
      explanation: 'صورة لمن لا يرى ما هو واضح.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Ihre Stimme war das Zünglein an der Waage.',
      answer: 'صوتها حسم القرار',
      distractors: ['صوتها كان ضعيفاً', 'صوتها كان جميلاً'],
      topic: 'meaning',
      explanation: '[[das Zünglein an der Waage]] = العنصر الصغير الذي يحسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ تعبير يعني «يقول الحقيقة كاملة»؟',
      answer: 'jemandem reinen Wein einschenken',
      distractors: ['Öl ins Feuer gießen', 'das Handtuch werfen'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'النبيذ الصافي صورة للحقيقة الصافية.',
    ),
    FillBlankExercise(
      sentence: 'Das Ergebnis stand auf ___ Schneide.',
      translation: 'كانت النتيجة معلّقة.',
      answer: 'Messers',
      distractors: ['Schwertes', 'Nadels'],
      topic: 'form',
      explanation:
          'حدّ السكّين رفيع، فالأمر قد يميل إلى أيّ جهة: [[auf Messers '
          'Schneide stehen]]. و[[Messers]] Genitiv قبل الاسم.',
    ),
    FillBlankExercise(
      sentence: 'Du musst wohl in den ___ Apfel beißen.',
      translation: 'عليك على الأغلب أن تقبل بالأمر المزعج.',
      answer: 'sauren',
      distractors: ['süßen', 'roten'],
      topic: 'form',
      explanation: 'التفّاحة الحامضة صورة للأمر المزعج.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[In der Firma ___ er den Ton an.]] (هو من يقود)',
      answer: 'gibt',
      topic: 'form',
      explanation: '[[den Ton angeben]] = يقود ويحدّد.',
    ),
    WordOrderExercise(
      sentence: 'Sie schenkte ihm endlich reinen Wein ein.',
      translation: 'قالت له الحقيقة أخيراً.',
      topic: 'form',
      explanation: '[[einschenken]] منفصل: [[ein]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Mit offenen Karten ___ ist besser als lügen.',
      translation: 'الصراحة أفضل من الكذب.',
      answer: 'spielen',
      distractors: ['legen', 'werfen'],
      topic: 'form',
      explanation:
          'من يلعب بأوراق مكشوفة لا يخفي شيئاً، والفعل مع الأوراق هو '
          '[[spielen]]: [[mit offenen Karten spielen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تناسب التعابير المجازية أقلّ؟',
      answer: 'في عقد إيجار',
      distractors: ['في عمود ساخر', 'في حديث مع زملاء'],
      topic: 'style',
      explanation: 'العقد يحتاج إلى كلام مباشر لا لبس فيه.',
    ),
    MultipleChoiceExercise(
      prompt: 'كم تعبيراً مجازياً يكفي في فقرة؟',
      answer: 'واحد',
      distractors: ['خمسة على الأقلّ', 'واحد في كل كلمة'],
      topic: 'style',
      explanation: 'الإكثار منها يُتعب القارئ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها بأسلوب محايد؟',
      german: 'Er warf das Handtuch.',
      answer: 'Er gab auf.',
      distractors: ['Er gewann.', 'Er räumte auf.'],
      optionsAreGerman: true,
      topic: 'style',
      explanation: 'المعنى المباشر: [[aufgeben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقولها بأسلوب محايد؟',
      german: 'Sie hielt die Rede aus dem Stegreif.',
      answer: 'Sie hielt die Rede ohne Vorbereitung.',
      distractors: ['Sie hielt die Rede sehr laut.', 'Sie las die Rede vor.'],
      optionsAreGerman: true,
      topic: 'style',
      explanation: '[[aus dem Stegreif]] = بلا تحضير.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا يغيّر الصحفي التعبير؟',
      german: 'Nagel auf den Zopf getroffen: neuer Friseur eröffnet',
      answer: 'للمزاح والتلاعب بالكلمات',
      distractors: ['لأنّه لا يعرف التعبير', 'لأنّ التعبير ممنوع'],
      topic: 'meaning',
      explanation: 'الأصل [[auf den Kopf]]، و[[Zopf]] تناسب الحلّاق.',
    ),
    WordOrderExercise(
      sentence: 'Er hat den Nagel auf den Kopf getroffen.',
      translation: 'أصاب كبد الحقيقة.',
      topic: 'form',
      explanation:
          'في Perfekt يتصرّف [[haben]] في المكان الثاني، و[[getroffen]] في '
          'الآخر، وبينهما الصورة: [[den Nagel auf den Kopf]].',
    ),
  ],
  words: c1IdiomsAdvancedWords,
);

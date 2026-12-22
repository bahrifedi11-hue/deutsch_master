import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_ellipsis.dart';

const c1Ellipsis = Lesson(
  id: 'c1-27-ellipsis',
  levelCode: 'C1',
  title: 'الحذف والاختصار',
  titleGerman: 'Ellipsen',
  sections: [
    ExplanationSection(
      title: 'نحذف ما تكرّر',
      body: 'الفعل أو الفاعل المشترك نذكره مرّة واحدة:',
      phrases: [
        Phrase('Er trinkt Tee und sie Kaffee.', 'هو يشرب شاياً وهي قهوة.'),
        Phrase(
          'Sie kam, sah sich um und ging wieder.',
          'جاءت ونظرت حولها ثم ذهبت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'جزء من كلمة',
      body: 'الشرطة القصيرة تعوّض الجزء المشترك من الكلمة:',
      phrases: [
        Phrase(
          'Wir müssen die Kisten auf- und abladen.',
          'علينا أن نحمّل الصناديق وننزّلها.',
        ),
        Phrase(
          'Haupt- und Nebeneingang sind geschlossen.',
          'المدخل الرئيسي والمدخل الجانبي مغلقان.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'العناوين',
      body: 'بلا أداة وبلا فعل مساعد، وغالباً في المضارع أو Partizip II:',
      phrases: [
        Phrase('Minister zurückgetreten', 'استقالة الوزير'),
        Phrase('Dieb stiehlt Polizeiauto', 'سارق يسرق سيّارة شرطة'),
      ],
    ),
    ExplanationSection(
      title: 'ما لا يُحذف',
      body: 'إذا اختلفت الحالة أو العدد نكرّر الكلمة:',
      phrases: [
        Phrase(
          'Ich kenne ihn und vertraue ihm.',
          'أعرفه وأثق به. (Akkusativ ثم Dativ)',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Mein Vater ist Koch, meine Mutter Ärztin.',
      'أبي طبّاخ وأمّي طبيبة.',
    ),
    Phrase(
      'Obst- und Gemüsehändler verkaufen heute länger.',
      'باعة الفواكه والخضر يبيعون اليوم مدّة أطول.',
    ),
    Phrase('Zug entgleist: niemand verletzt', 'خروج قطار عن السكّة: لا إصابات'),
    Phrase(
      'Kommst du mit? – Ja, gern, aber erst um acht.',
      'هل تأتي معنا؟ – نعم بكل سرور، لكن في الثامنة.',
    ),
    Phrase('Ich helfe ihr und unterstütze sie.', 'أساعدها وأدعمها.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Hin- und ___ kosten zusammen 40 Euro.',
      translation: 'الذهاب والإياب معاً بـ40 يورو.',
      answer: 'Rückfahrt',
      distractors: ['Fahrt', 'Rück'],
      explanation:
          'الجزء المشترك [[-fahrt]] يُذكر في الكلمة الثانية: [[Hinfahrt '
          'und Rückfahrt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما العنوان الصحفي الصحيح؟',
      answer: 'Präsident besucht Schule',
      distractors: [
        'Der Präsident hat gestern eine Schule besucht',
        'Präsident die Schule besuchen',
      ],
      optionsAreGerman: true,
      explanation: 'العنوان بلا أدوات وفي المضارع.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich sehe ihn und helfe ihm.',
      distractors: ['Ich sehe und helfe ihm.', 'Ich sehe ihn und helfe.'],
      optionsAreGerman: true,
      explanation:
          '[[sehen]] مع Akkusativ و[[helfen]] مع Dativ: لا نحذف الضمير.',
    ),
    WordOrderExercise(
      sentence: 'Er spielt Gitarre und sie Klavier.',
      translation: 'هو يعزف على الغيتار وهي على البيانو.',
      explanation: 'الفعل [[spielt]] مشترك ويُذكر مرّة واحدة.',
    ),
    TypingExercise(
      prompt:
          'اكتب الكلمة كاملة: [[Sommer- und Winterreifen = ___ und '
          'Winterreifen]]',
      answer: 'Sommerreifen',
      explanation: 'الشرطة تعوّض [[-reifen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mein Bruder wohnt in Kiel, meine Schwester ___ Ulm.',
      translation: 'أخي يسكن في كيل وأختي في أولم.',
      answer: 'in',
      distractors: ['wohnen', 'nach'],
      topic: 'share',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاختصار الصحيح؟',
      german: 'Spielplätze und Parkplätze',
      answer: 'Spiel- und Parkplätze',
      distractors: ['Spiel und Parkplätze', 'Spielplätze und Park-'],
      optionsAreGerman: true,
      topic: 'hyphen',
    ),
    MultipleChoiceExercise(
      prompt: 'ما العنوان الصحفي الصحيح؟',
      answer: 'Brücke eingestürzt',
      distractors: ['Die Brücke ist eingestürzt', 'Eine Brücke sie stürzt ein'],
      optionsAreGerman: true,
      topic: 'headline',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich mag sie und vertraue ihr.',
      distractors: ['Ich mag und vertraue ihr.', 'Ich mag sie und vertraue.'],
      optionsAreGerman: true,
      topic: 'keep',
    ),
    WordOrderExercise(
      sentence: 'Tim bringt Brot mit und Lea Käse.',
      translation: 'تيم يحضر خبزاً وليا جبناً.',
      topic: 'share',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er lernt Spanisch und sein Freund ___.',
      translation: 'هو يتعلّم الإسبانية وصديقه الإيطالية.',
      answer: 'Italienisch',
      distractors: ['lernt es', 'auf Italienisch'],
      topic: 'share',
      explanation: 'الفعل محذوف: [[lernt]] مشترك.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حُذف؟',
      german: 'Ich nehme Fisch, du Fleisch.',
      answer: 'nimmst',
      distractors: ['nehme ich', 'isst er'],
      optionsAreGerman: true,
      topic: 'share',
      explanation: 'الفعل نفسه مع [[du]]: [[du nimmst]].',
    ),
    WordOrderExercise(
      sentence: 'Sie stand auf und verließ den Raum.',
      translation: 'نهضت وغادرت الغرفة.',
      topic: 'share',
      explanation: 'الفاعل [[sie]] مشترك فلا نكرّره.',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة كاملة: [[ein- und aussteigen = ___ und aussteigen]]',
      answer: 'einsteigen',
      topic: 'hyphen',
      explanation: 'الشرطة تعوّض [[-steigen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاختصار الصحيح؟',
      german: 'Vormittag und Nachmittag',
      answer: 'Vor- und Nachmittag',
      distractors: ['Vor und Nachmittag', 'Vormit- und Nachtag'],
      optionsAreGerman: true,
      topic: 'hyphen',
      explanation: 'الجزء المشترك [[-mittag]] يبقى في الكلمة الثانية.',
    ),
    FillBlankExercise(
      sentence: 'Kaffee- und ___ stehen im Schrank.',
      translation: 'فناجين القهوة وأكواب الشاي في الخزانة.',
      answer: 'Teetassen',
      distractors: ['Tee', 'Tassen Tee'],
      topic: 'hyphen',
      explanation:
          'التحويل: [[Kaffeetassen und Teetassen]] → [[Kaffee- und '
          'Teetassen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى عنوان صحفي:',
      german: 'Ein Hund hat gestern ein Kind gerettet.',
      answer: 'Hund rettet Kind',
      distractors: [
        'Ein Hund ein Kind gerettet',
        'Hund hat das Kind gestern gerettet',
      ],
      optionsAreGerman: true,
      topic: 'headline',
      explanation: 'بلا أداة وفي المضارع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الكاملة لهذا العنوان؟',
      german: 'Verhandlungen gescheitert',
      answer: 'Die Verhandlungen sind gescheitert.',
      distractors: [
        'Verhandlungen scheitern lassen.',
        'Die Verhandlungen haben gescheitert.',
      ],
      optionsAreGerman: true,
      topic: 'headline',
      explanation: 'نضيف الأداة والفعل المساعد [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا تُحذف الأدوات في العناوين؟',
      answer: 'لتوفير المكان ولفت الانتباه',
      distractors: ['لأنّها خاطئة', 'لأنّ الاسم بلا جنس'],
      topic: 'headline',
      explanation: 'العنوان القصير يُقرأ بنظرة واحدة.',
    ),
    FillBlankExercise(
      sentence: 'Ich danke dir und liebe ___.',
      translation: 'أشكرك وأحبّك.',
      answer: 'dich',
      distractors: ['dir', 'du'],
      topic: 'keep',
      explanation:
          '[[danken]] مع Dativ و[[lieben]] مع Akkusativ: نذكر الضميرين.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا لا نحذف الضمير هنا؟',
      german: 'Er begrüßt sie und gratuliert ihr.',
      answer: 'الحالتان مختلفتان',
      distractors: ['الفاعل مختلف', 'الزمن مختلف'],
      topic: 'keep',
      explanation: '[[begrüßen]] + Akkusativ، و[[gratulieren]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حذف خاطئ؟',
      answer: 'Wir suchen und helfen Menschen in Not.',
      distractors: [
        'Wir suchen und finden Menschen in Not.',
        'Wir besuchen und pflegen Menschen in Not.',
      ],
      optionsAreGerman: true,
      topic: 'keep',
      explanation:
          '[[suchen]] مع Akkusativ و[[helfen]] مع Dativ: الحالة تختلف.',
    ),
    FillBlankExercise(
      sentence: 'Der Koch ist neu, die Kellner ___ alt.',
      translation: 'الطبّاخ جديد والنادلون قدامى.',
      answer: 'sind',
      distractors: ['ist', 'bleibt es'],
      topic: 'keep',
      explanation: 'العدد يختلف: نكتب الفعل من جديد.',
    ),
    TypingExercise(
      prompt: 'أكمل بضمير: [[Sie ruft ihren Opa an und hilft ___.]]',
      answer: 'ihm',
      topic: 'keep',
      explanation: '[[helfen]] مع Dativ: [[ihm]].',
    ),
    WordOrderExercise(
      sentence: 'Er kocht und sie deckt den Tisch.',
      translation: 'هو يطبخ وهي تعدّ المائدة.',
      topic: 'share',
      explanation: 'هنا فعلان مختلفان: لا نحذف شيئاً.',
    ),
  ],
  words: c1EllipsisWords,
);

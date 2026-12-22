import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_middle_field.dart';

const b2MiddleField = Lesson(
  id: 'b2-37-middle-field',
  levelCode: 'B2',
  title: 'ترتيب الكلمات وسط الجملة',
  titleGerman: 'Wortstellung im Mittelfeld',
  sections: [
    ExplanationSection(
      title: 'الاسم والضمير',
      body:
          'اسمان: Dativ قبل Akkusativ. الضمير يأتي قبل الاسم. ضميران: '
          'Akkusativ قبل Dativ:',
      phrases: [
        Phrase('Ich gebe dem Kind das Buch.', 'أعطي الطفل الكتاب.'),
        Phrase('Ich gebe ihm das Buch.', 'أعطيه الكتاب.'),
        Phrase('Ich gebe es dem Kind.', 'أعطيه للطفل.'),
        Phrase('Ich gebe es ihm.', 'أعطيه إيّاه.'),
      ],
    ),
    ExplanationSection(
      title: 'المعلوم قبل الجديد',
      body:
          'المعلوم ([[der, das, dieser]]) يأتي مبكّراً، والجديد ([[ein, '
          'kein]]) يأتي متأخّراً:',
      phrases: [
        Phrase('Ich habe das Auto gestern gekauft.', 'اشتريت السيارة أمس.'),
        Phrase('Ich habe gestern ein Auto gekauft.', 'اشتريت سيارة أمس.'),
      ],
    ),
    ExplanationSection(
      title: 'الظروف: TeKaMoLo',
      body:
          '[[temporal]] (متى؟) ← [[kausal]] (لماذا؟) ← [[modal]] (كيف؟) ← '
          '[[lokal]] (أين؟)',
      phrases: [
        Phrase(
          'Sie fährt morgen wegen der Arbeit mit dem Zug nach Bonn.',
          'تسافر غداً بسبب العمل بالقطار إلى بون.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التأكيد',
      body:
          'ما نريد تأكيده نضعه في المكان الأول أو قرب الآخر. هذا الترتيب '
          'عادة قويّة لا قانون صارم:',
      phrases: [
        Phrase(
          'Nach Bonn fährt sie morgen, nicht nach Köln.',
          'إلى بون تسافر غداً، لا إلى كولونيا.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Kannst du mir das bitte erklären?',
      'هل يمكنك أن تشرح لي ذلك من فضلك؟',
    ),
    Phrase(
      'Der Vater liest den Kindern jeden Abend eine Geschichte vor.',
      'يقرأ الأب للأطفال قصّة كل مساء.',
    ),
    Phrase('Er hat es ihr noch nicht gesagt.', 'لم يقله لها بعد.'),
    Phrase(
      'Wir gehen heute zu Fuß zur Schule.',
      'نذهب اليوم إلى المدرسة مشياً.',
    ),
    Phrase('Sie hat sich den Film allein angesehen.', 'شاهدت الفيلم وحدها.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich zeige dir die Wohnung.',
      distractors: ['Ich zeige die dir Wohnung.', 'Ich dir zeige die Wohnung.'],
      optionsAreGerman: true,
      explanation: 'الضمير [[dir]] قبل الاسم [[die Wohnung]].',
    ),
    FillBlankExercise(
      sentence: 'Hast du Mia das Geld gegeben? – Ja, ich habe ___ gegeben.',
      translation: 'هل أعطيت ميا المال؟ – نعم، أعطيته لها.',
      answer: 'es ihr',
      distractors: ['ihr es', 'sie ihm'],
      explanation: 'ضميران: Akkusativ [[es]] قبل Dativ [[ihr]].',
    ),
    WordOrderExercise(
      sentence: 'Er fährt heute mit dem Bus.',
      translation: 'يذهب اليوم بالحافلة.',
      explanation: 'متى [[heute]]، ثم كيف [[mit dem Bus]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe ___ gekauft. Es ist rot.',
      translation: 'اشتريت سيارة أمس. لونها أحمر.',
      answer: 'gestern ein Auto',
      distractors: ['ein Auto es gestern', 'gestern Auto ein'],
      explanation: 'المعلومة الجديدة [[ein Auto]] تأتي بعد الظرف.',
    ),
    TypingExercise(
      prompt:
          'ضع ضميرين مكان الاسمين: [[Ich gebe dem Mann den Schlüssel. → '
          'Ich gebe ___.]] (كلمتان)',
      answer: 'ihn ihm',
      explanation: 'Akkusativ [[ihn]] قبل Dativ [[ihm]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie schenkt ihrem Sohn ein Rad.',
      distractors: [
        'Sie schenkt ein Rad es ihrem Sohn.',
        'Sie ihrem Sohn schenkt ein Rad.',
      ],
      optionsAreGerman: true,
      topic: 'nouns',
    ),
    FillBlankExercise(
      sentence: 'Den Brief? Ich habe ___ schon geschickt.',
      translation: 'الرسالة؟ أرسلتها إليه.',
      answer: 'ihn ihm',
      distractors: ['ihm ihn', 'er ihm'],
      topic: 'pronouns',
    ),
    WordOrderExercise(
      sentence: 'Wir fliegen im Sommer nach Rom.',
      translation: 'نسافر في الصيف إلى روما.',
      topic: 'tekamolo',
    ),
    MultipleChoiceExercise(
      prompt: 'أي ترتيب هو ترتيب TeKaMoLo؟',
      answer: 'wann – warum – wie – wo',
      distractors: ['wo – wie – warum – wann', 'wie – wo – wann – warum'],
      optionsAreGerman: true,
      topic: 'tekamolo',
    ),
    MultipleChoiceExercise(
      prompt: 'المعلومة الجديدة هي الهدية. ما الترتيب المناسب؟',
      answer: 'Er hat dem Chef ein Geschenk gegeben.',
      distractors: [
        'Er hat ein Geschenk es dem Chef gegeben.',
        'Er hat gegeben dem Chef ein Geschenk.',
      ],
      optionsAreGerman: true,
      topic: 'nouns',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Kellner bringt den Gästen die Karte.',
      distractors: [
        'Der Kellner den Gästen bringt die Karte.',
        'Der Kellner bringt den Gästen sie die Karte.',
      ],
      optionsAreGerman: true,
      topic: 'nouns',
      explanation: 'اسمان: Dativ [[den Gästen]] قبل Akkusativ [[die Karte]].',
    ),
    FillBlankExercise(
      sentence: 'Ich kaufe ___ neue Schuhe.',
      translation: 'أشتري لأختي حذاءً جديداً.',
      answer: 'meiner Schwester',
      distractors: ['meine Schwester', 'meines Schwester'],
      topic: 'nouns',
      explanation: 'الشخص في Dativ، ويأتي قبل الشيء.',
    ),
    WordOrderExercise(
      sentence: 'Sie erklärt dem Schüler eine Aufgabe.',
      translation: 'تشرح للتلميذ تمريناً.',
      topic: 'nouns',
      explanation:
          'Dativ [[dem Schüler]] أولاً، والمعلومة الجديدة [[eine Aufgabe]] '
          'في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم الذي يأتي أولاً غالباً في وسط الجملة؟',
      answer: 'Dativ',
      distractors: ['Akkusativ', 'Genitiv'],
      optionsAreGerman: true,
      topic: 'nouns',
      explanation: 'مثال: [[Ich gebe dem Kind das Buch.]]',
    ),
    FillBlankExercise(
      sentence: 'Wo ist das Buch? – Ich habe ___ zurückgegeben.',
      translation: 'أين الكتاب؟ – أعدته إليهم.',
      answer: 'es ihnen',
      distractors: ['ihnen es', 'sie es'],
      topic: 'pronouns',
      explanation: 'ضميران: Akkusativ قبل Dativ.',
    ),
    TypingExercise(
      prompt:
          'ضع ضميرين: [[Er erklärt der Frau das Problem. → Er erklärt '
          '___.]] (كلمتان)',
      answer: 'es ihr',
      topic: 'pronouns',
      explanation:
          '[[das Problem → es]]، و[[der Frau → ihr]]، والترتيب: Akkusativ '
          'أولاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Kannst du es mir sagen?',
      distractors: ['Kannst du mir es zu sagen?', 'Kannst es du mir sagen?'],
      optionsAreGerman: true,
      topic: 'pronouns',
      explanation: 'الفاعل [[du]]، ثم [[es]]، ثم [[mir]].',
    ),
    WordOrderExercise(
      sentence: 'Ich zeige ihr die Stadt.',
      translation: 'أريها المدينة.',
      topic: 'pronouns',
      explanation: 'الضمير [[ihr]] قبل الاسم [[die Stadt]].',
    ),
    FillBlankExercise(
      sentence: 'Sie fährt ___ nach Wien.',
      translation: 'تسافر غداً بالقطار إلى فيينا.',
      answer: 'morgen mit dem Zug',
      distractors: ['mit morgen dem Zug', 'dem Zug mit morgen'],
      topic: 'tekamolo',
      explanation: 'الزمن أولاً، ثم الطريقة، ثم المكان.',
    ),
    WordOrderExercise(
      sentence: 'Er bleibt heute zu Hause.',
      translation: 'يبقى اليوم في البيت.',
      topic: 'tekamolo',
      explanation: 'الزمن [[heute]] قبل المكان [[zu Hause]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة تجيب عن سؤال «كيف؟» في الجملة؟',
      german: 'Wir gehen heute gemeinsam ins Kino.',
      answer: 'gemeinsam',
      distractors: ['heute', 'ins Kino'],
      optionsAreGerman: true,
      topic: 'tekamolo',
      explanation: '[[heute]] زمن، و[[ins Kino]] مكان، و[[gemeinsam]] طريقة.',
    ),
    TypingExercise(
      prompt: 'أكمل باسم الجزء الأخير: [[temporal – kausal – modal – ___]]',
      answer: 'lokal',
      topic: 'tekamolo',
      explanation: 'المكان يأتي في الآخر: [[lokal]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي ترتيب صحيح؟',
      answer: 'Sie arbeitet seit Mai in Berlin.',
      distractors: [
        'Sie arbeitet in seit Mai Berlin.',
        'Sie seit Mai arbeitet in Berlin.',
      ],
      optionsAreGerman: true,
      topic: 'tekamolo',
      explanation: 'الزمن [[seit Mai]] قبل المكان [[in Berlin]].',
    ),
    FillBlankExercise(
      sentence: 'Das Fahrrad? Ich schenke ___.',
      translation: 'الدراجة؟ سأهديها لك.',
      answer: 'es dir',
      distractors: ['dir es', 'dich es'],
      topic: 'pronouns',
      explanation: '[[es]] في Akkusativ قبل [[dir]] في Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat es mir gestern erzählt.',
      distractors: [
        'Er hat gestern erzählt es mir.',
        'Er hat mir gestern es erzählt.',
      ],
      optionsAreGerman: true,
      topic: 'pronouns',
      explanation: 'الضميران مبكّراً بعد [[hat]]، ثم الظرف.',
    ),
  ],
  words: b2MiddleFieldWords,
);

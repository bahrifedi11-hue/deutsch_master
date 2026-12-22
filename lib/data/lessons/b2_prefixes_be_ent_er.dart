import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_prefixes_be_ent_er.dart';

const b2PrefixesBeEntEr = Lesson(
  id: 'b2-31-prefixes-be-ent-er',
  levelCode: 'B2',
  title: 'البادئات be- و ent- و er-',
  titleGerman: 'Untrennbare Präfixe I',
  sections: [
    ExplanationSection(
      title: 'البادئة be-',
      body: 'تجعل الفعل يأخذ Akkusativ بلا حرف جر:',
      phrases: [
        Phrase(
          'Ich antworte auf die Frage. → Ich beantworte die Frage.',
          'أجيب عن السؤال.',
        ),
        Phrase(
          'Er steigt auf den Berg. → Er besteigt den Berg.',
          'يصعد الجبل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'البادئة ent-',
      body: 'لها معنيان: الابتعاد أو الإزالة، والبداية:',
      phrases: [
        Phrase('Der Dieb ist der Polizei entkommen.', 'أفلت السارق من الشرطة.'),
        Phrase('So entsteht ein neues Problem.', 'هكذا تنشأ مشكلة جديدة.'),
      ],
    ),
    ExplanationSection(
      title: 'البادئة er-',
      body: 'غالباً نتيجة نصل إليها:',
      phrases: [
        Phrase('Wir haben das Ziel erreicht.', 'وصلنا إلى الهدف.'),
        Phrase('Wer hat das Telefon erfunden?', 'من اخترع الهاتف؟'),
      ],
    ),
    ExplanationSection(
      title: 'غير منفصلة',
      body:
          'هذه البادئات لا تنفصل أبداً، وبلا نبر، وPartizip II بلا '
          '[[ge-]]. و[[zu]] تأتي قبل الفعل:',
      phrases: [
        Phrase('Sie hat alle Fragen beantwortet.', 'أجابت عن كل الأسئلة.'),
        Phrase(
          'Er versucht, das Team zu entlasten.',
          'يحاول أن يخفّف العبء عن الفريق.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Bitte begründen Sie Ihre Antwort.', 'علّلوا إجابتكم من فضلكم.'),
    Phrase(
      'Das neue Programm entlastet die Mitarbeiter.',
      'يخفّف البرنامج الجديد العبء عن الموظّفين.',
    ),
    Phrase('Sie hat gestern eine Liste erstellt.', 'أعدّت قائمة أمس.'),
    Phrase('Man hat ihm den Führerschein entzogen.', 'سُحبت منه رخصة القيادة.'),
    Phrase(
      'Bei dem Brand entstand ein großer Schaden.',
      'نشأ ضرر كبير عن الحريق.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Kannst du bitte die E-Mail ___?',
      translation: 'هل يمكنك أن تجيب عن الرسالة الإلكترونية؟',
      answer: 'beantworten',
      distractors: ['antworten auf', 'geantwortet'],
      explanation:
          'المفعول [[die E-Mail]] بلا حرف جر، فنستعمل [[beantworten]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat die Tabelle gestern ___.',
      translation: 'أعدّ الجدول أمس.',
      answer: 'erstellt',
      distractors: ['geerstellt', 'erstellen'],
      explanation: 'بعد [[er-]] لا توجد [[ge-]]: [[erstellt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich beantworte deine Frage.',
      distractors: [
        'Ich beantworte auf deine Frage.',
        'Ich antworte deine Frage.',
      ],
      optionsAreGerman: true,
      explanation: '[[be-]] مع Akkusativ بلا حرف جر.',
    ),
    WordOrderExercise(
      sentence: 'Der Täter ist gestern Nacht entkommen.',
      translation: 'أفلت الجاني ليلة أمس.',
      explanation: '[[ist]] ثانياً، وPartizip II [[entkommen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب Partizip II: [[begründen → sie hat ___]]',
      answer: 'begründet',
      explanation: 'البادئة [[be-]] غير منفصلة، فلا [[ge-]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bitte ___ Sie alle Fragen schriftlich!',
      translation: 'أجيبوا عن كل الأسئلة كتابياً!',
      answer: 'beantworten',
      distractors: ['antworten', 'antworten auf'],
      topic: 'be',
    ),
    FillBlankExercise(
      sentence: 'Der Hund ist aus dem Garten ___.',
      translation: 'هرب الكلب من الحديقة.',
      answer: 'entkommen',
      distractors: ['entgekommen', 'geentkommen'],
      topic: 'participle',
    ),
    MultipleChoiceExercise(
      prompt: 'أي بادئة تعني هنا الابتعاد؟',
      german:
          'Der Fahrer musste den Führerschein abgeben, man hat ihn ihm '
          '___zogen.',
      answer: 'ent',
      distractors: ['be', 'er'],
      optionsAreGerman: true,
      topic: 'ent',
    ),
    MultipleChoiceExercise(
      prompt: 'أي فعل يعبّر عن نتيجة وصلنا إليها؟',
      answer: 'erreichen',
      distractors: ['entkommen', 'bekämpfen'],
      optionsAreGerman: true,
      topic: 'er',
    ),
    WordOrderExercise(
      sentence: 'Sie hat ihre Entscheidung gut begründet.',
      translation: 'علّلت قرارها جيّداً.',
      topic: 'participle',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er betritt das Zimmer.',
      distractors: ['Er betritt in das Zimmer.', 'Er tritt das Zimmer.'],
      optionsAreGerman: true,
      topic: 'be',
      explanation: '[[betreten]] مع Akkusativ بلا حرف جر: يدخل الغرفة.',
    ),
    FillBlankExercise(
      sentence: 'Wir sprechen über das Problem. = Wir ___ das Problem.',
      translation: 'نناقش المشكلة.',
      answer: 'besprechen',
      distractors: ['sprechen', 'entsprechen'],
      topic: 'be',
      explanation: 'التحويل: [[sprechen über → besprechen]] + Akkusativ.',
    ),
    TypingExercise(
      prompt:
          'أضف البادئة المناسبة واكتب المصدر: [[auf eine Frage antworten = '
          'eine Frage ___]]',
      answer: 'beantworten',
      topic: 'be',
      explanation: '[[be-]] تحذف حرف الجر: [[beantworten]].',
    ),
    WordOrderExercise(
      sentence: 'Bitte beantworten Sie meine Frage!',
      translation: 'أجب عن سؤالي من فضلك!',
      topic: 'be',
      explanation: 'الأمر الرسمي: الفعل ثم [[Sie]] ثم المفعول.',
    ),
    FillBlankExercise(
      sentence: 'Durch den Regen ___ ein kleiner See.',
      translation: 'نشأت بحيرة صغيرة بسبب المطر.',
      answer: 'entstand',
      distractors: ['verstand', 'bestand'],
      topic: 'ent',
      explanation: '[[entstehen]] = ينشأ (بداية).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[entlasten]]؟',
      answer: 'weniger Arbeit geben',
      distractors: ['mehr Arbeit geben', 'Arbeit suchen'],
      optionsAreGerman: true,
      topic: 'ent',
      explanation: '[[ent-]] = إزالة: [[die Last]] هي الحمل.',
    ),
    FillBlankExercise(
      sentence: 'Der Arzt will ihm das Medikament ___.',
      translation: 'يريد الطبيب أن يمنع عنه الدواء.',
      answer: 'entziehen',
      distractors: ['beziehen', 'erziehen'],
      topic: 'ent',
      explanation: '[[entziehen]] = يسحب من شخص شيئاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[er-]] في هذه الجملة؟',
      german: 'Er hat eine Maschine erfunden.',
      answer: 'نتيجة جديدة',
      distractors: ['ابتعاد', 'تكرار'],
      topic: 'er',
      explanation: '[[erfinden]]: وصل إلى شيء جديد.',
    ),
    FillBlankExercise(
      sentence: 'Nach drei Stunden ___ wir den Gipfel.',
      translation: 'وصلنا إلى القمّة بعد ثلاث ساعات.',
      answer: 'erreichten',
      distractors: ['entkamen', 'beantworteten'],
      topic: 'er',
      explanation: '[[erreichen]] = يصل إلى هدف، مع Akkusativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل يبدأ بـ[[er-]]: [[Nach langer Arbeit haben sie ihr '
          'Ziel ___.]] (وصلوا إليه)',
      answer: 'erreicht',
      topic: 'er',
      explanation: '[[erreichen]]، وPartizip II بلا [[ge-]]: [[erreicht]].',
    ),
    FillBlankExercise(
      sentence: 'Die Firma hat das Haus letztes Jahr ___.',
      translation: 'اشترت الشركة البيت السنة الماضية.',
      answer: 'erworben',
      distractors: ['geworben', 'erwerben'],
      topic: 'participle',
      explanation: 'Partizip II من [[erwerben]] هو [[erworben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat alle Daten erfasst.',
      distractors: [
        'Er hat alle Daten geerfasst.',
        'Er hat alle Daten ergefasst.',
      ],
      optionsAreGerman: true,
      topic: 'participle',
      explanation: 'بلا [[ge-]] مع البادئة [[er-]].',
    ),
    TypingExercise(
      prompt: 'اكتب Partizip II: [[bewirken → das hat viel ___]]',
      answer: 'bewirkt',
      topic: 'participle',
      explanation: '[[be-]] غير منفصلة: [[bewirkt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie versucht, uns zu entlasten.',
      distractors: [
        'Sie versucht, uns entzulasten.',
        'Sie versucht, uns entlasten zu.',
      ],
      optionsAreGerman: true,
      topic: 'participle',
      explanation: 'البادئة لا تنفصل، فتأتي [[zu]] قبل الفعل كلّه.',
    ),
    WordOrderExercise(
      sentence: 'Das Gespräch hat nichts bewirkt.',
      translation: 'لم يُحدث الحديث أي أثر.',
      topic: 'participle',
      explanation: '[[hat]] ثانياً، وPartizip II [[bewirkt]] في الآخر.',
    ),
  ],
  words: b2PrefixesBeEntErWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_past_sein_haben.dart';

const a1PastSeinHaben = Lesson(
  id: 'a1-35-past-sein-haben',
  levelCode: 'A1',
  title: 'الماضي: war و hatte',
  titleGerman: 'Präteritum von sein und haben',
  sections: [
    ExplanationSection(
      title: 'sein في الماضي: war',
      body:
          'مع [[sein]] نستعمل عادةً [[Präteritum]] بدل [[Perfekt]]:\n'
          '[[Gestern war ich müde.]] أسهل من [[Gestern bin ich müde gewesen.]]',
      phrases: [
        Phrase('ich war · du warst · er/sie war', 'كنتُ · كنتَ · كان/كانت'),
        Phrase('wir waren · ihr wart · sie/Sie waren', 'كنّا · كنتم · كانوا'),
      ],
    ),
    ExplanationSection(
      title: 'haben في الماضي: hatte',
      body: 'وكذلك [[haben]]: [[Früher hatte ich keinen Computer.]]',
      phrases: [
        Phrase(
          'ich hatte · du hattest · er/sie hatte',
          'كان عندي · عندك · عنده',
        ),
        Phrase(
          'wir hatten · ihr hattet · sie/Sie hatten',
          'كان عندنا · عندكم · عندهم',
        ),
      ],
    ),
    ExplanationSection(
      title: 'seit و vor',
      body:
          '[[seit]] لشيء بدأ في الماضي ومستمرّ الآن، والفعل في المضارع: '
          '[[Ich wohne seit zwei Jahren hier.]]\n'
          '[[vor]] لشيء انتهى في الماضي: [[Vor drei Jahren war ich in Wien.]]',
    ),
    ExplanationSection(
      title: 'السيرة الذاتية',
      body: 'جمل لتحكي عن حياتك:',
      phrases: [
        Phrase('Als Kind war ich sehr ruhig.', 'في صغري كنت هادئاً جداً.'),
        Phrase(
          'Von 2008 bis 2014 war ich in der Grundschule.',
          'من 2008 إلى 2014 كنت في المدرسة الابتدائية.',
        ),
        Phrase(
          'Ich habe mein Studium 2023 abgeschlossen.',
          'أنهيت دراستي سنة 2023.',
        ),
        Phrase(
          'Ich habe zwei Jahre Erfahrung als Verkäufer.',
          'عندي سنتان خبرة كبائع.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Wo warst du gestern?', 'أين كنت أمس؟'),
    Phrase('Wir hatten keine Zeit.', 'لم يكن عندنا وقت.'),
    Phrase(
      'Damals waren meine Eltern noch jung.',
      'آنذاك كان والداي لا يزالان شابّين.',
    ),
    Phrase('Hattet ihr einen schönen Urlaub?', 'هل كانت عطلتكم جميلة؟'),
    Phrase(
      'Ich lerne seit sechs Monaten Deutsch.',
      'أتعلّم الألمانية منذ ستّة أشهر.',
    ),
    Phrase(
      'Vor einem Jahr hatte ich noch keine Stelle.',
      'قبل سنة لم تكن عندي وظيفة بعدُ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Gestern ___ ich krank.',
      translation: 'أمس كنت مريضاً.',
      answer: 'war',
      distractors: ['bin', 'hatte'],
      explanation: '[[sein]] في الماضي مع [[ich]]: [[war]].',
    ),
    FillBlankExercise(
      sentence: 'Früher ___ wir einen Hund.',
      translation: 'في الماضي كان عندنا كلب.',
      answer: 'hatten',
      distractors: ['waren', 'hattet'],
      explanation: '[[haben]] في الماضي مع [[wir]]: [[hatten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة مع [[du]]؟',
      answer: 'du warst',
      distractors: ['du war', 'du wart'],
      optionsAreGerman: true,
      explanation: '[[du warst]] (مثل المضارع: [[-st]]).',
    ),
    MultipleChoiceExercise(
      prompt: 'تسكن هنا منذ ثلاث سنوات حتى الآن. ماذا تقول؟',
      answer: 'Ich wohne seit drei Jahren hier.',
      distractors: [
        'Ich wohne vor drei Jahren hier.',
        'Ich war seit drei Jahren hier.',
      ],
      optionsAreGerman: true,
      explanation: 'مستمرّ حتى الآن: [[seit]] + المضارع.',
    ),
    WordOrderExercise(
      sentence: 'Als Kind hatte ich viele Träume.',
      translation: 'في صغري كانت عندي أحلام كثيرة.',
      explanation: 'بعد [[Als Kind]] الفعل [[hatte]] ثانياً.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wo ___ ihr am Wochenende?',
      translation: 'أين كنتم في نهاية الأسبوع؟',
      answer: 'wart',
      distractors: ['warst', 'waren'],
      topic: 'war',
    ),
    FillBlankExercise(
      sentence: 'Meine Großeltern ___ sehr arm.',
      translation: 'كان جدّاي فقيرين جداً.',
      answer: 'waren',
      distractors: ['war', 'hatten'],
      topic: 'war',
    ),
    FillBlankExercise(
      sentence: '___ du gestern Zeit?',
      translation: 'هل كان عندك وقت أمس؟',
      answer: 'Hattest',
      distractors: ['Hattet', 'Warst'],
      topic: 'hatte',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ damals keine Arbeit.',
      translation: 'آنذاك لم يكن عندها عمل.',
      answer: 'hatte',
      distractors: ['hattest', 'war'],
      topic: 'hatte',
    ),
    FillBlankExercise(
      sentence: 'Ich lerne ___ einem Jahr Deutsch.',
      translation: 'أتعلّم الألمانية منذ سنة.',
      answer: 'seit',
      distractors: ['vor', 'für'],
      topic: 'seit-vor',
    ),
  ],
  support: [
    // ── war ──
    FillBlankExercise(
      sentence: 'Das Wetter ___ gestern schön.',
      translation: 'كان الطقس جميلاً أمس.',
      answer: 'war',
      distractors: ['waren', 'hatte'],
      topic: 'war',
      explanation: '[[das Wetter]] مفرد: [[war]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصيغة الصحيحة مع [[wir]]؟',
      answer: 'wir waren',
      distractors: ['wir wart', 'wir war'],
      optionsAreGerman: true,
      topic: 'war',
      explanation:
          'ماضي [[sein]] هو [[war]]، ومع [[wir]] نضيف [[-en]]: [[wir waren]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wo ___ du gestern?]] (كنتَ)',
      answer: 'warst',
      topic: 'war',
      explanation:
          'ماضي [[sein]] هو [[war]]، ومع [[du]] نضيف [[-st]]: [[du warst]].',
    ),
    WordOrderExercise(
      sentence: 'Damals war ich zwölf Jahre alt.',
      translation: 'آنذاك كان عمري اثنتي عشرة سنة.',
      topic: 'war',
      explanation:
          '[[Damals]] في المكان الأول، ثم الفعل [[war]] في المكان الثاني، ثم '
          'الفاعل [[ich]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Klein, wo ___ Sie im Urlaub?',
      translation: 'سيّد كلاين، أين كنت في العطلة؟',
      answer: 'waren',
      distractors: ['war', 'wart'],
      topic: 'war',
      explanation: 'مع [[Sie]]: [[waren]].',
    ),
    // ── hatte ──
    FillBlankExercise(
      sentence: 'Ihr ___ viel Glück!',
      translation: 'كان الحظّ معكم!',
      answer: 'hattet',
      distractors: ['hattest', 'hatten'],
      topic: 'hatte',
      explanation:
          'ماضي [[haben]] يبدأ بـ[[hatt-]]، ومع [[ihr]] نضيف [[-et]]: [[ihr '
          'hattet]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Als Kind hatte er eine Katze.',
      distractors: [
        'Als Kind er hatte eine Katze.',
        'Als Kind hattet er eine Katze.',
      ],
      optionsAreGerman: true,
      topic: 'hatte',
      explanation: 'الفعل ثانياً، و[[er hatte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ gestern Kopfschmerzen.]] (كان عندي)',
      answer: 'hatte',
      topic: 'hatte',
      explanation:
          'ماضي [[haben]] يبدأ بـ[[hatt-]]، ومع [[ich]] نضيف [[-e]]: [[ich '
          'hatte]].',
    ),
    WordOrderExercise(
      sentence: 'Wir hatten keine Zeit.',
      translation: 'لم يكن عندنا وقت.',
      topic: 'hatte',
      explanation:
          'ماضي [[haben]] يبدأ بـ[[hatt-]]، ومع [[wir]] نضيف [[-en]]: [[wir '
          'hatten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصيغة الصحيحة مع [[du]]؟',
      answer: 'du hattest',
      distractors: ['du hattet', 'du hatte'],
      optionsAreGerman: true,
      topic: 'hatte',
      explanation:
          'ماضي [[haben]] يبدأ بـ[[hatt-]]، ومع [[du]] نضيف [[-est]]: [[du '
          'hattest]].',
    ),
    // ── seit و vor ──
    FillBlankExercise(
      sentence: '___ zwei Jahren war ich in Berlin.',
      translation: 'قبل سنتين كنت في برلين.',
      answer: 'Vor',
      distractors: ['Seit', 'Für'],
      topic: 'seit-vor',
      explanation:
          'السفر حدث انتهى قبل مدّة: [[vor]] + Dativ. أمّا [[seit]] فلشيء ما '
          'زال مستمرّاً. [[vor zwei Jahren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Sie arbeitet seit Mai hier.',
      answer: 'تعمل هنا منذ مايو (وحتى الآن).',
      distractors: ['عملت هنا في مايو فقط.', 'ستعمل هنا في مايو.'],
      topic: 'seit-vor',
      explanation: '[[seit]] = منذ، والعمل مستمرّ.',
    ),
    FillBlankExercise(
      sentence: 'Wir wohnen ___ 2020 in Graz.',
      translation: 'نسكن في غراتس منذ 2020.',
      answer: 'seit',
      distractors: ['vor', 'bis'],
      topic: 'seit-vor',
      explanation:
          'نسكن منذ ذلك الوقت وما زلنا نسكن (الفعل في المضارع): [[seit]]. '
          'أمّا [[vor]] فلحدث انتهى.',
    ),
    WordOrderExercise(
      sentence: 'Vor drei Tagen hatte ich Geburtstag.',
      translation: 'قبل ثلاثة أيام كان عيد ميلادي.',
      topic: 'seit-vor',
      explanation: '[[Vor drei Tagen]] ثم الفعل [[hatte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich lerne ___ März Deutsch.]] (منذ)',
      answer: 'seit',
      topic: 'seit-vor',
      explanation: '[[seit]] + بداية مستمرّة.',
    ),
  ],
  words: a1PastSeinHabenWords,
);

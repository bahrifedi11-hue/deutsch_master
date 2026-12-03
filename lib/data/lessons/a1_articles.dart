import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_articles.dart';

const a1Articles = Lesson(
  id: 'a1-06-articles',
  levelCode: 'A1',
  titleArabic: 'أدوات التعريف والتنكير',
  titleGerman: 'der, die, das, ein, eine',
  sections: [
    ExplanationSection(
      title: 'ثلاثة أجناس',
      body:
          'لكل اسم في الألمانية جنس: مذكّر أداته [[der]]، ومؤنّث أداته [[die]]، '
          'ومحايد أداته [[das]].\n'
          'الجنس لا يطابق العربية دائماً: [[die Lampe]] مؤنّث، و[[das Sofa]] '
          'محايد، و[[das Mädchen]] (البنت) محايد. لذلك نحفظ كل اسم مع أداته.',
      phrases: [
        Phrase('der Schrank', 'الخزانة (مذكّر)'),
        Phrase('die Lampe', 'المصباح (مؤنّث)'),
        Phrase('das Regal', 'الرفّ (محايد)'),
      ],
    ),
    ExplanationSection(
      title: 'علامات تساعدك',
      body:
          'بعض النهايات تدلّ على الجنس:\n'
          '- مؤنّث: [[-ung, -heit, -keit, -ion]]: [[die Übung]]، [[die Lektion]].\n'
          '- محايد: [[-chen, -lein]]: [[das Mädchen]]، [[das Tischlein]].\n'
          '- مذكّر: الأيام والشهور والفصول: [[der Montag]]، [[der Mai]].\n'
          'وفي الاسم المركّب، الكلمة الأخيرة تحدّد الجنس: [[kühl + der Schrank = der Kühlschrank]].',
    ),
    ExplanationSection(
      title: 'النكرة: ein و eine',
      body:
          'للشيء غير المعروف نستعمل النكرة: [[ein]] للمذكّر والمحايد، و[[eine]] '
          'للمؤنّث.\n'
          'نستعمل النكرة لما نذكره أول مرّة، ثم المعرفة حين يصير معروفاً: '
          '[[Da ist ein Sofa. Das Sofa ist neu.]]',
      phrases: [
        Phrase('ein Schrank', 'خزانة'),
        Phrase('eine Lampe', 'مصباح'),
        Phrase('ein Regal', 'رفّ'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Das ist ein Spiegel. Der Spiegel ist alt.',
      'هذه مرآة. المرآة قديمة.',
    ),
    Phrase('Im Zimmer ist eine Lampe.', 'في الغرفة مصباح.'),
    Phrase('Die Vase ist schön.', 'المزهرية جميلة.'),
    Phrase('Das Kissen ist weich.', 'الوسادة ناعمة.'),
    Phrase('Hier ist ein Kühlschrank.', 'هنا ثلّاجة.'),
    Phrase('Die Zeitung ist von heute.', 'الجريدة من اليوم.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Lampe]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      explanation:
          '[[Lampe]] اسم مؤنّث: [[die Lampe]]. احفظ الاسم مع أداته دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Wohnung]]؟ انظر إلى النهاية.',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      explanation: 'الأسماء المنتهية بـ[[-ung]] مؤنّثة: [[die Wohnung]].',
    ),
    FillBlankExercise(
      sentence: 'Da ist ___ Schrank.',
      translation: 'هناك خزانة.',
      answer: 'ein',
      distractors: ['eine', 'der'],
      explanation:
          '[[Schrank]] مذكّر، والنكرة للمذكّر [[ein]]: [[ein Schrank]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist eine Kerze. ___ Kerze ist rot.',
      translation: 'هذه شمعة. الشمعة حمراء.',
      answer: 'Die',
      distractors: ['Eine', 'Das'],
      explanation: 'ذكرنا الشمعة أول مرّة بـ[[eine]]، والآن صارت معروفة، فنستعمل [[die]].',
    ),
    TypingExercise(
      prompt: 'اكتب الأداة المعرّفة لـ[[Sofa]]',
      answer: 'das',
      explanation: '[[Sofa]] محايد: [[das Sofa]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Teppich]]؟',
      answer: 'der',
      distractors: ['die', 'das'],
      optionsAreGerman: true,
      topic: 'gender',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Brötchen]]؟ انظر إلى النهاية.',
      answer: 'das',
      distractors: ['der', 'die'],
      optionsAreGerman: true,
      topic: 'clues',
    ),
    FillBlankExercise(
      sentence: 'Im Bad ist ___ Waschmaschine.',
      translation: 'في الحمّام غسّالة.',
      answer: 'eine',
      distractors: ['ein', 'einen'],
      topic: 'ein-eine',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Regal.',
      translation: 'هذا رفّ.',
      answer: 'ein',
      distractors: ['eine', 'die'],
      topic: 'ein-eine',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Kühlschrank]]؟',
      answer: 'der',
      distractors: ['die', 'das'],
      optionsAreGerman: true,
      topic: 'clues',
    ),
  ],
  support: [
    // ── الجنس ──
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Spiegel]]؟',
      answer: 'der',
      distractors: ['die', 'das'],
      optionsAreGerman: true,
      topic: 'gender',
      explanation: '[[Spiegel]] مذكّر: [[der Spiegel]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Bild]]؟',
      answer: 'das',
      distractors: ['der', 'die'],
      optionsAreGerman: true,
      topic: 'gender',
      explanation: '[[Bild]] محايد: [[das Bild]].',
    ),
    FillBlankExercise(
      sentence: '___ Vase ist leer.',
      translation: 'المزهرية فارغة.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      topic: 'gender',
      explanation: '[[Vase]] مؤنّث: [[die Vase]].',
    ),
    TypingExercise(
      prompt: 'اكتب الأداة المعرّفة لـ[[Koffer]]',
      answer: 'der',
      topic: 'gender',
      explanation: '[[Koffer]] مذكّر: [[der Koffer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Mädchen]] (بنت)؟',
      answer: 'das',
      distractors: ['die', 'der'],
      optionsAreGerman: true,
      topic: 'gender',
      explanation:
          '[[Mädchen]] (بنت) محايد في الألمانية، رغم أن المعنى مؤنّث، بسبب '
          'النهاية [[-chen]].',
    ),
    // ── العلامات ──
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Zeitung]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'clues',
      explanation: 'النهاية [[-ung]] تعني اسماً مؤنّثاً: [[die Zeitung]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Freiheit]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'clues',
      explanation: 'النهاية [[-heit]] تعني اسماً مؤنّثاً: [[die Freiheit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Häuschen]] (بيت صغير)؟',
      answer: 'das',
      distractors: ['der', 'die'],
      optionsAreGerman: true,
      topic: 'clues',
      explanation: 'النهاية [[-chen]] تعني اسماً محايداً: [[das Häuschen]].',
    ),
    FillBlankExercise(
      sentence: '___ Dienstag ist mein Lieblingstag.',
      translation: 'يوم الثلاثاء هو يومي المفضّل.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      topic: 'clues',
      explanation: 'أيام الأسبوع كلها مذكّرة: [[der Dienstag]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Kleiderschrank]]؟',
      answer: 'der',
      distractors: ['die', 'das'],
      optionsAreGerman: true,
      topic: 'clues',
      explanation:
          'في الاسم المركّب، الكلمة الأخيرة تحدّد الجنس: [[der Schrank]] ← '
          '[[der Kleiderschrank]].',
    ),
    // ── ein / eine ──
    FillBlankExercise(
      sentence: 'Ich habe ___ Kamera.',
      translation: 'عندي كاميرا.',
      answer: 'eine',
      distractors: ['ein', 'der'],
      topic: 'ein-eine',
      explanation: '[[Kamera]] مؤنّث، والنكرة للمؤنّث [[eine]].',
    ),
    FillBlankExercise(
      sentence: 'Dort ist ___ Sessel.',
      translation: 'هناك كرسيّ بذراعين.',
      answer: 'ein',
      distractors: ['eine', 'die'],
      topic: 'ein-eine',
      explanation: '[[Sessel]] مذكّر، والنكرة [[ein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صحيح؟',
      answer: 'ein Kissen',
      distractors: ['eine Kissen', 'einen Kissen'],
      optionsAreGerman: true,
      topic: 'ein-eine',
      explanation: '[[Kissen]] محايد ([[das Kissen]])، والنكرة للمحايد [[ein]] كالمذكّر.',
    ),
    WordOrderExercise(
      sentence: 'Das ist eine Decke.',
      translation: 'هذه بطّانية.',
      topic: 'ein-eine',
      explanation: '[[Decke]] مؤنّث: [[eine Decke]].',
    ),
    TypingExercise(
      prompt: 'اكتب أداة النكرة لـ[[Tasche]] (مؤنّث)',
      answer: 'eine',
      topic: 'ein-eine',
      explanation: 'المؤنّث نكرته [[eine]]: [[eine Tasche]].',
    ),
  ],
  words: a1ArticlesWords,
);

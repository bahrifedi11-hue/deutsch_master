import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_adjective_indefinite.dart';

const a2AdjectiveIndefinite = Lesson(
  id: 'a2-16-adjective-indefinite',
  levelCode: 'A2',
  title: 'نهايات الصفة بعد ein/kein/mein',
  titleGerman: 'Adjektivdeklination: unbestimmter Artikel',
  sections: [
    ExplanationSection(
      title: 'الصفة تُظهر الجنس',
      body:
          'الأداة [[ein]] لا تُظهر الفرق بين المذكّر والمحايد، فتُظهره '
          'الصفة بنهاية [[der]] أو [[das]]:\n'
          '[[ein netter Mann]] (der)، [[ein kleines Kind]] (das)، '
          '[[eine nette Frau]] (die).\n'
          'و[[kein]] و[[mein/dein/sein…]] مثل [[ein]].',
    ),
    ExplanationSection(
      title: 'Nominativ وAkkusativ',
      body: 'يتغيّر المذكّر وحده في Akkusativ:',
      phrases: [
        Phrase('ein netter Mann → einen netten Mann', 'رجل لطيف'),
        Phrase('eine nette Frau → eine nette Frau', 'امرأة لطيفة'),
        Phrase('ein kleines Kind → ein kleines Kind', 'طفل صغير'),
      ],
    ),
    ExplanationSection(
      title: 'Dativ والجمع: -en',
      body:
          'في Dativ كلّه، وفي الجمع بعد [[kein]] أو [[mein]]: [[-en]]:\n'
          '[[mit einem netten Mann]]، [[mit einer netten Frau]]\n'
          '[[meine neuen Freunde]]، [[keine guten Ideen]].',
    ),
  ],
  examples: [
    Phrase('Mein Bruder ist ein fleißiger Student.', 'أخي طالب مجتهد.'),
    Phrase('Sie hat einen lustigen Freund.', 'لها صديق مرح.'),
    Phrase('Das ist ein kluges Kind.', 'هذا طفل ذكيّ.'),
    Phrase(
      'Ich arbeite mit einer geduldigen Kollegin.',
      'أعمل مع زميلة صبورة.',
    ),
    Phrase(
      'Meine neuen Nachbarn sind sehr sympathisch.',
      'جيراني الجدد لطفاء جدّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er ist ein ___ Mensch.',
      translation: 'هو إنسان صادق.',
      answer: 'ehrlicher',
      distractors: ['ehrliche', 'ehrlichen'],
      explanation: '[[der Mensch]]: بعد [[ein]] في Nominativ: [[-er]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist ein ___ Kind.]] (neugierig)',
      answer: 'neugieriges',
      distractors: ['neugierige', 'neugierigen'],
      optionsAreGerman: true,
      explanation: '[[das Kind]]: بعد [[ein]]: [[-es]].',
    ),
    FillBlankExercise(
      sentence: 'Wir suchen einen ___ Babysitter.',
      translation: 'نبحث عن جليس أطفال يُعتمد عليه.',
      answer: 'zuverlässigen',
      distractors: ['zuverlässiger', 'zuverlässige'],
      explanation: 'Akkusativ المذكّر: [[einen …-en]].',
    ),
    WordOrderExercise(
      sentence: 'Sie ist eine sehr kreative Frau.',
      translation: 'هي امرأة مبدعة جدّاً.',
      explanation: 'المؤنّث: [[eine kreative Frau]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich spreche mit meinem ___ Onkel.]] (lustig)',
      answer: 'lustigen',
      explanation: 'Dativ: [[-en]] دائماً.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mein Vater ist ein ___ Mann.',
      translation: 'أبي رجل جادّ.',
      answer: 'ernster',
      distractors: ['ernste', 'ernstes'],
      topic: 'gender-ending',
    ),
    FillBlankExercise(
      sentence: 'Das war ein ___ Abend.',
      translation: 'كانت أمسية مضحكة.',
      answer: 'lustiger',
      distractors: ['lustiges', 'lustigen'],
      topic: 'gender-ending',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe einen geizigen Chef.',
      distractors: [
        'Ich habe einen geiziger Chef.',
        'Ich habe ein geiziger Chef.',
      ],
      optionsAreGerman: true,
      topic: 'gender-ending',
    ),
    FillBlankExercise(
      sentence: 'Sie wohnt mit einer ___ Freundin zusammen.',
      translation: 'تسكن مع صديقة خجولة.',
      answer: 'schüchternen',
      distractors: ['schüchterne', 'schüchterner'],
      topic: 'dative-plural',
    ),
    FillBlankExercise(
      sentence: 'Das sind meine ___ Kollegen.',
      translation: 'هؤلاء زملائي الجدد.',
      answer: 'neuen',
      distractors: ['neue', 'neuer'],
      topic: 'dative-plural',
    ),
  ],
  support: [
    // ── الجنس في Nominativ وAkkusativ ──
    FillBlankExercise(
      sentence: 'Das ist ein ___ Buch.',
      translation: 'هذا كتاب ممتع.',
      answer: 'interessantes',
      distractors: ['interessante', 'interessanter'],
      topic: 'gender-ending',
      explanation:
          '[[ein]] لا تبيّن الجنس، فتبيّنه الصفة: [[das Buch]] محايد ← '
          'النهاية [[-es]]: [[ein interessantes Buch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقول [[ein netter Mann]] و[[ein nettes Kind]]؟',
      answer: 'لأنّ [[ein]] لا يُظهر الجنس، فتُظهره الصفة',
      distractors: ['لأنّ Kind جمع', 'لأنّ الصفة بعد الفعل'],
      topic: 'gender-ending',
      explanation: '[[-er]] من [[der]]، و[[-es]] من [[das]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist eine ___ Person.',
      translation: 'هي شخص منفتح.',
      answer: 'offene',
      distractors: ['offener', 'offenes'],
      topic: 'gender-ending',
      explanation: 'المؤنّث: [[eine offene Person]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ist ein ___ Junge.]] (frech)',
      answer: 'frecher',
      topic: 'gender-ending',
      explanation: 'مذكّر في Nominativ: [[ein frecher Junge]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe ein großzügiges Geschenk bekommen.',
      translation: 'حصلت على هدية سخيّة.',
      topic: 'gender-ending',
      explanation: '[[das Geschenk]] في Akkusativ: [[ein großzügiges]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat keinen ___ Charakter.',
      translation: 'ليس له طبع سهل.',
      answer: 'einfachen',
      distractors: ['einfacher', 'einfaches'],
      topic: 'gender-ending',
      explanation: 'Akkusativ المذكّر بعد [[keinen]]: [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Mein Sohn ist ein ___ Schüler.]]',
      answer: 'fauler',
      distractors: ['faule', 'faulen'],
      optionsAreGerman: true,
      topic: 'gender-ending',
      explanation:
          '[[ein]] لا تبيّن الجنس، فتبيّنه الصفة: [[der Schüler]] مذكّر ← '
          'النهاية [[-er]]: [[ein fauler Schüler]].',
    ),
    // ── Dativ والجمع ──
    FillBlankExercise(
      sentence: 'Ich telefoniere mit meinem ___ Bruder.',
      translation: 'أتكلّم بالهاتف مع أخي الأكبر.',
      answer: 'älteren',
      distractors: ['älterer', 'ältere'],
      topic: 'dative-plural',
      explanation: 'Dativ: [[meinem älteren Bruder]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟',
      answer: 'mit einer klugen Frau',
      distractors: ['mit einer kluge Frau', 'mit einer kluger Frau'],
      optionsAreGerman: true,
      topic: 'dative-plural',
      explanation: 'Dativ: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat keine ___ Ideen.',
      translation: 'ليست له أفكار جيّدة.',
      answer: 'guten',
      distractors: ['gute', 'guter'],
      topic: 'dative-plural',
      explanation: 'الجمع بعد [[keine]]: [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Meine ___ Freunde kommen heute.]] (alt)',
      answer: 'alten',
      topic: 'dative-plural',
      explanation: 'الجمع بعد [[meine]]: [[-en]].',
    ),
    WordOrderExercise(
      sentence: 'Sie spielt mit ihrem kleinen Bruder.',
      translation: 'تلعب مع أخيها الصغير.',
      topic: 'dative-plural',
      explanation: 'Dativ: [[ihrem kleinen Bruder]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sprechen mit einem ___ Lehrer.',
      translation: 'نتحدّث مع معلّم صبور.',
      answer: 'geduldigen',
      distractors: ['geduldiger', 'geduldige'],
      topic: 'dative-plural',
      explanation: 'Dativ: [[einem geduldigen Lehrer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das sind seine ___ Stärken.]]',
      answer: 'größten',
      distractors: ['größte', 'größter'],
      optionsAreGerman: true,
      topic: 'dative-plural',
      explanation: 'الجمع بعد [[seine]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Sie wohnt bei einer ___ Familie.',
      translation: 'تسكن عند عائلة لطيفة.',
      answer: 'netten',
      distractors: ['nette', 'netter'],
      topic: 'dative-plural',
      explanation: 'بعد [[bei]] (Dativ): [[einer netten Familie]].',
    ),
  ],
  words: a2AdjectiveIndefiniteWords,
);

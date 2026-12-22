import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_foreign_suffixes.dart';

const b2ForeignSuffixes = Lesson(
  id: 'b2-47-foreign-suffixes',
  levelCode: 'B2',
  title: 'كلمات دولية: -tion و -tät و -ismus',
  titleGerman: 'Fremdwörter und ihre Suffixe',
  sections: [
    ExplanationSection(
      title: 'نهايات مؤنّثة',
      body:
          '[[-tion]] · [[-tät]] · [[-ie]] · [[-ik]] · [[-ur]] · [[-enz]]. '
          'الجمع غالباً [[-en]]:',
      phrases: [
        Phrase(
          'die Reaktion, die Kreativität, die Energie, die Politik, die '
              'Kultur, die Intelligenz',
          'ردّ الفعل، الإبداع، الطاقة، السياسة، الثقافة، الذكاء',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نهايات مذكّرة',
      body: '[[-ismus]] · [[-or]] · [[-ant]] · [[-ent]] · [[-ist]]:',
      phrases: [
        Phrase(
          'der Optimismus, der Motor, der Praktikant, der Student, der '
              'Tourist',
          'التفاؤل، المحرّك، المتدرّب، الطالب، السائح',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نهايات محايدة',
      body:
          '[[-ment]] · [[-um]]. توجد استثناءات قليلة، مثل [[der Moment]] '
          'و[[der Konsum]]:',
      phrases: [
        Phrase(
          'das Instrument, das Dokument, das Zentrum, das Museum',
          'الآلة، الوثيقة، المركز، المتحف',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأفعال بـ-ieren',
      body: 'Partizip II بلا [[ge-]] وينتهي بـ[[-t]]:',
      phrases: [
        Phrase('Er hat sofort reagiert.', 'تفاعل فوراً.'),
        Phrase('Der Film hat mich motiviert.', 'حفّزني الفيلم.'),
      ],
    ),
  ],
  examples: [
    Phrase('Ihre Reaktion war sehr freundlich.', 'كان ردّ فعلها لطيفاً جداً.'),
    Phrase(
      'Mit Kreativität findet man immer eine Lösung.',
      'بالإبداع يجد المرء حلّاً دائماً.',
    ),
    Phrase(
      'Der Tourismus ist wichtig für die Region.',
      'السياحة مهمّة للمنطقة.',
    ),
    Phrase('Er hat zwei Jahre in Wien studiert.', 'درس سنتين في فيينا.'),
    Phrase(
      'Das Experiment dauerte nur eine Stunde.',
      'استغرقت التجربة ساعة واحدة فقط.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ Diskussion war sehr interessant.',
      translation: 'كان النقاش مثيراً جداً للاهتمام.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      explanation: 'النهاية [[-ion]] مؤنّثة.',
    ),
    FillBlankExercise(
      sentence: 'Er hat auf meine Nachricht nicht ___.',
      translation: 'لم يتفاعل مع رسالتي.',
      answer: 'reagiert',
      distractors: ['gereagiert', 'reagieren'],
      explanation: 'الأفعال بـ[[-ieren]] بلا [[ge-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي مجموعة كلّها مذكّرة؟',
      answer: 'Motor, Egoismus, Student',
      distractors: ['Motor, Museum, Student', 'Kultur, Egoismus, Energie'],
      optionsAreGerman: true,
      explanation: '[[-or]] و[[-ismus]] و[[-ent]] مذكّرة.',
    ),
    WordOrderExercise(
      sentence: 'Die Reaktion der Zuschauer war sehr positiv.',
      translation: 'كان ردّ فعل المشاهدين إيجابياً جداً.',
      explanation: 'الاسم مع Genitiv، ثم الفعل [[war]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالأداة: [[___ Dokument liegt auf dem Tisch.]]',
      answer: 'Das',
      explanation: 'النهاية [[-ment]] محايدة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ Qualität ist hier besser.',
      translation: 'الجودة هنا أفضل.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      topic: 'feminine',
    ),
    FillBlankExercise(
      sentence: '___ Kapitalismus ist ein Wirtschaftssystem.',
      translation: 'الرأسمالية نظام اقتصادي.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      topic: 'masculine',
    ),
    FillBlankExercise(
      sentence: '___ Zentrum der Stadt ist sehr alt.',
      translation: 'مركز المدينة قديم جداً.',
      answer: 'Das',
      distractors: ['Der', 'Die'],
      topic: 'neuter',
    ),
    FillBlankExercise(
      sentence: 'Mein Trainer hat mich immer ___.',
      translation: 'كان مدرّبي يحفّزني دائماً.',
      answer: 'motiviert',
      distractors: ['gemotiviert', 'motivieren'],
      topic: 'verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'أي مجموعة كلّها مؤنّثة؟',
      answer: 'Musik, Natur, Nation',
      distractors: ['Musik, Motor, Nation', 'Musik, Museum, Natur'],
      optionsAreGerman: true,
      topic: 'feminine',
    ),
  ],
  support: [
    TypingExercise(
      prompt: 'أكمل بالأداة: [[___ Universität hat 20 000 Studenten.]]',
      answer: 'Die',
      topic: 'feminine',
      explanation: 'النهاية [[-tät]] مؤنّثة.',
    ),
    FillBlankExercise(
      sentence: 'Er hat viel ___ Fantasie seiner Kinder gelernt.',
      translation: 'تعلّم الكثير من خيال أطفاله.',
      answer: 'von der',
      distractors: ['von dem', 'von den'],
      topic: 'feminine',
      explanation: 'النهاية [[-ie]] مؤنّثة، وDativ: [[der Fantasie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Konferenz]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'feminine',
      explanation: 'النهاية [[-enz]] مؤنّثة.',
    ),
    FillBlankExercise(
      sentence: '___ Tourist fragt nach dem Weg.',
      translation: 'يسأل السائح عن الطريق.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      topic: 'masculine',
      explanation: 'النهاية [[-ist]] لشخص مذكّر.',
    ),
    TypingExercise(
      prompt: 'أكمل بالأداة: [[___ Optimismus hilft im Leben.]]',
      answer: 'Der',
      topic: 'masculine',
      explanation: 'النهاية [[-ismus]] مذكّرة دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة مذكّرة؟',
      answer: 'Direktor',
      distractors: ['Direktion', 'Instrument'],
      optionsAreGerman: true,
      topic: 'masculine',
      explanation:
          'النهاية [[-or]] مذكّرة، و[[-ion]] مؤنّثة، و[[-ment]] محايدة.',
    ),
    WordOrderExercise(
      sentence: 'Der Assistent schreibt gerade das Protokoll.',
      translation: 'يكتب المساعد المحضر الآن.',
      topic: 'masculine',
      explanation: '[[der Assistent]] ثم الفعل، والمفعول في الآخر.',
    ),
    FillBlankExercise(
      sentence: '___ Instrument kostet viel Geld.',
      translation: 'هذه الآلة تكلّف مالاً كثيراً.',
      answer: 'Dieses',
      distractors: ['Diese', 'Dieser'],
      topic: 'neuter',
      explanation: 'النهاية [[-ment]] محايدة: [[dieses]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[das Museum]]؟',
      answer: 'die Museen',
      distractors: ['die Museums', 'die Museume'],
      optionsAreGerman: true,
      topic: 'neuter',
      explanation: 'كثير من الأسماء بـ[[-um]] جمعها [[-en]]: [[die Museen]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالأداة: [[___ Experiment war ein Erfolg.]]',
      answer: 'Das',
      topic: 'neuter',
      explanation: 'النهاية [[-ment]] محايدة.',
    ),
    FillBlankExercise(
      sentence: 'Wir haben lange über den Plan ___.',
      translation: 'ناقشنا الخطّة طويلاً.',
      answer: 'diskutiert',
      distractors: ['gediskutiert', 'diskutieren'],
      topic: 'verbs',
      explanation: 'الأفعال بـ[[-ieren]] بلا [[ge-]]: [[diskutiert]].',
    ),
    TypingExercise(
      prompt: 'اكتب Partizip II: [[reparieren → er hat das Rad ___]]',
      answer: 'repariert',
      topic: 'verbs',
      explanation: 'بلا [[ge-]] وينتهي بـ[[-t]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie hat uns gut informiert.',
      distractors: [
        'Sie hat uns gut geinformiert.',
        'Sie hat uns gut informieren.',
      ],
      optionsAreGerman: true,
      topic: 'verbs',
      explanation: 'Partizip II من [[informieren]] هو [[informiert]].',
    ),
    WordOrderExercise(
      sentence: 'Er hat auf die Kritik reagiert.',
      translation: 'تفاعل مع النقد.',
      topic: 'verbs',
      explanation: '[[hat]] ثانياً، و[[reagiert]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة ليست مؤنّثة؟',
      answer: 'Mechanismus',
      distractors: ['Situation', 'Mentalität'],
      optionsAreGerman: true,
      topic: 'feminine',
      explanation: 'النهاية [[-ismus]] مذكّرة.',
    ),
  ],
  words: b2ForeignSuffixesWords,
);

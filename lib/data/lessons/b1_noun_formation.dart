import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_noun_formation.dart';

const b1NounFormation = Lesson(
  id: 'b1-38-noun-formation',
  levelCode: 'B1',
  title: 'المجتمع والقيم: كيف تُبنى الأسماء؟',
  titleGerman: 'Nomen bilden: -ung, -heit, -keit, -schaft',
  sections: [
    ExplanationSection(
      title: 'من الفعل: -ung',
      body: 'نأخذ جذر الفعل ونضيف [[-ung]]:',
      phrases: [
        Phrase('entscheiden → die Entscheidung', 'يقرّر ← القرار'),
        Phrase('wohnen → die Wohnung', 'يسكن ← الشقّة'),
        Phrase('einladen → die Einladung', 'يدعو ← الدعوة'),
      ],
    ),
    ExplanationSection(
      title: 'من الصفة: -heit و-keit',
      body:
          'كلتاهما للمعنى المجرّد. [[-keit]] تأتي بعد [[-ig, -lich, -bar, '
          '-sam]]، و[[-heit]] مع معظم الصفات الأخرى:',
      phrases: [
        Phrase('gesund → die Gesundheit', 'صحّي ← الصحّة'),
        Phrase('frei → die Freiheit', 'حرّ ← الحرّية'),
        Phrase('möglich → die Möglichkeit', 'ممكن ← الإمكانية'),
        Phrase('einsam → die Einsamkeit', 'وحيد ← الوحدة'),
      ],
    ),
    ExplanationSection(
      title: '-schaft: مجموعة أو علاقة',
      body: 'هذه النهاية تأتي غالباً بعد اسم شخص:',
      phrases: [
        Phrase('der Freund → die Freundschaft', 'الصديق ← الصداقة'),
        Phrase('der Nachbar → die Nachbarschaft', 'الجار ← الجيرة'),
      ],
    ),
    ExplanationSection(
      title: 'قاعدة ذهبية',
      body:
          'كلّ الأسماء المنتهية بـ[[-ung, -heit, -keit, -schaft]] مؤنّثة، '
          'وجمعها [[-en]]: [[die Einladung → die Einladungen]].\n'
          'وإذا عرفت الأصل فهمت الكلمة الجديدة بلا قاموس.',
    ),
  ],
  examples: [
    Phrase('Die Entscheidung war richtig.', 'كان القرار صحيحاً.'),
    Phrase('Gesundheit ist wichtiger als Geld.', 'الصحّة أهمّ من المال.'),
    Phrase(
      'Unsere Freundschaft dauert schon zwanzig Jahre.',
      'تدوم صداقتنا منذ عشرين سنة.',
    ),
    Phrase(
      'Es gibt viele Möglichkeiten, anderen zu helfen.',
      'توجد إمكانيات كثيرة لمساعدة الآخرين.',
    ),
    Phrase(
      'Danke für die Einladung und die schöne Feier!',
      'شكراً على الدعوة والاحتفال الجميل!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'entscheiden → die ___',
      translation: 'يقرّر ← القرار',
      answer: 'Entscheidung',
      distractors: ['Entscheidheit', 'Entscheidschaft'],
      explanation: 'من الفعل نبني الاسم بـ[[-ung]].',
    ),
    FillBlankExercise(
      sentence: 'freundlich → die ___',
      translation: 'لطيف ← اللطف',
      answer: 'Freundlichkeit',
      distractors: ['Freundlichheit', 'Freundlichung'],
      explanation: 'بعد [[-lich]] تأتي [[-keit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أداة الأسماء المنتهية بـ[[-schaft]]؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      explanation: '[[-ung, -heit, -keit, -schaft]]: كلّها مؤنّثة.',
    ),
    TypingExercise(
      prompt: 'ابنِ الاسم من [[krank]]: [[die ___]]',
      answer: 'Krankheit',
      explanation: 'صفة بسيطة: [[krank + heit]].',
    ),
    WordOrderExercise(
      sentence: 'Die Gesundheit der Kinder ist uns wichtig.',
      translation: 'صحّة الأطفال مهمّة لنا.',
      explanation:
          '[[die Gesundheit]] مؤنّث مفرد، والفعل [[ist]] في المكان الثاني.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'من أيّ فعل جاءت [[die Wohnung]]؟',
      answer: 'wohnen',
      distractors: ['gewinnen', 'wünschen'],
      optionsAreGerman: true,
      topic: 'ung',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم من [[möglich]]؟',
      answer: 'die Möglichkeit',
      distractors: ['die Möglichheit', 'die Möglichung'],
      optionsAreGerman: true,
      topic: 'heit-keit',
    ),
    FillBlankExercise(
      sentence: '___ Freundschaft mit ihr ist mir wichtig.',
      translation: 'الصداقة معها مهمّة لي.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      topic: 'gender',
    ),
    TypingExercise(
      prompt: 'ابنِ الاسم من [[einladen]]: [[die ___]]',
      answer: 'Einladung',
      topic: 'ung',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة تأخذ [[-heit]]؟',
      answer: 'gesund',
      distractors: ['traurig', 'ehrlich'],
      optionsAreGerman: true,
      topic: 'heit-keit',
    ),
  ],
  support: [
    TypingExercise(
      prompt: 'ابنِ الاسم من [[prüfen]]: [[die ___]]',
      answer: 'Prüfung',
      topic: 'ung',
      explanation: 'جذر الفعل [[prüf-]] + [[-ung]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم من [[erklären]]؟',
      answer: 'die Erklärung',
      distractors: ['das Erklärung', 'die Erklärheit'],
      optionsAreGerman: true,
      topic: 'ung',
      explanation: 'من الفعل بـ[[-ung]]، والاسم مؤنّث.',
    ),
    FillBlankExercise(
      sentence: 'sich bewerben → die ___',
      translation: 'يتقدّم لوظيفة ← طلب التوظيف',
      answer: 'Bewerbung',
      distractors: ['Bewerbheit', 'Bewerbkeit'],
      topic: 'ung',
      explanation: 'من الفعل: [[-ung]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[die Änderung]]؟ الفعل [[ändern]] معناه «يغيّر».',
      answer: 'das, was man anders macht',
      distractors: ['das, was man kauft', 'das, was man vergisst'],
      optionsAreGerman: true,
      topic: 'ung',
      explanation: '[[ändern → die Änderung]]: التغيير.',
    ),
    TypingExercise(
      prompt: 'من أيّ فعل جاءت [[die Übung]]؟',
      answer: 'üben',
      topic: 'ung',
      explanation: '[[üben → die Übung]]: يتدرّب ← التمرين.',
    ),
    FillBlankExercise(
      sentence: 'traurig → die ___',
      translation: 'حزين ← الحزن',
      answer: 'Traurigkeit',
      distractors: ['Traurigheit', 'Traurigung'],
      topic: 'heit-keit',
      explanation: 'بعد [[-ig]] تأتي [[-keit]].',
    ),
    FillBlankExercise(
      sentence: 'schön → die ___',
      translation: 'جميل ← الجمال',
      answer: 'Schönheit',
      distractors: ['Schönkeit', 'Schönschaft'],
      topic: 'heit-keit',
      explanation: 'صفة بسيطة: [[-heit]].',
    ),
    TypingExercise(
      prompt: 'ابنِ الاسم من [[pünktlich]]: [[die ___]]',
      answer: 'Pünktlichkeit',
      topic: 'heit-keit',
      explanation: 'بعد [[-lich]]: [[-keit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بعد أيّ نهاية نستعمل [[-keit]]؟',
      answer: '-bar',
      distractors: ['-ung', '-schaft'],
      optionsAreGerman: true,
      topic: 'heit-keit',
      explanation:
          'بعد [[-ig, -lich, -bar, -sam]]: مثل [[dankbar → die '
          'Dankbarkeit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من أيّ صفة جاءت [[die Dunkelheit]]؟',
      answer: 'dunkel',
      distractors: ['dünn', 'dunstig'],
      optionsAreGerman: true,
      topic: 'heit-keit',
      explanation: '[[dunkel + heit]]: الظلام.',
    ),
    FillBlankExercise(
      sentence: 'Wir hatten ___ schöne Nachbarschaft.',
      translation: 'كانت لنا جيرة جميلة.',
      answer: 'eine',
      distractors: ['ein', 'einen'],
      topic: 'gender',
      explanation: '[[-schaft]] مؤنّث: [[eine Nachbarschaft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[die Krankheit]]؟',
      answer: 'die Krankheiten',
      distractors: ['die Krankheite', 'die Krankheits'],
      optionsAreGerman: true,
      topic: 'gender',
      explanation: 'جمع هذه الأسماء بـ[[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Ich freue mich über ___ Einladung.',
      translation: 'أنا سعيد بالدعوة.',
      answer: 'die',
      distractors: ['den', 'das'],
      topic: 'gender',
      explanation: '[[-ung]] مؤنّث، وفي Akkusativ: [[die]].',
    ),
    TypingExercise(
      prompt: 'اكتب الأداة: [[___ Lösung des Problems ist einfach.]]',
      answer: 'Die',
      topic: 'gender',
      explanation: '[[die Lösung]] من [[lösen]]، والأسماء بـ[[-ung]] مؤنّثة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة مؤنّثة؟',
      answer: 'Freundlichkeit',
      distractors: ['Freund', 'Frühling'],
      optionsAreGerman: true,
      topic: 'gender',
      explanation: '[[-keit]] تدلّ دائماً على المؤنّث.',
    ),
  ],
  words: b1NounFormationWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_adjectives_prep.dart';

const b1AdjectivesPrep = Lesson(
  id: 'b1-25-adjectives-prep',
  levelCode: 'B1',
  title: 'العمل التطوّعي: صفات مع حرف جرّ',
  titleGerman: 'Adjektive mit Präposition',
  sections: [
    ExplanationSection(
      title: 'الصفة وحرفها',
      body: 'كما في الأفعال، لكثير من الصفات حرف جرّ ثابت:',
      phrases: [
        Phrase('stolz auf (+ Akkusativ)', 'فخور بـ'),
        Phrase('verantwortlich für (+ Akkusativ)', 'مسؤول عن'),
        Phrase('zufrieden mit (+ Dativ)', 'راضٍ عن'),
        Phrase('interessiert an (+ Dativ)', 'مهتمّ بـ'),
        Phrase('abhängig von (+ Dativ)', 'معتمد على'),
        Phrase('begeistert von (+ Dativ)', 'متحمّس لـ'),
        Phrase('überzeugt von (+ Dativ)', 'مقتنع بـ'),
        Phrase('bereit zu (+ Dativ)', 'مستعدّ لـ'),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'الصفة مع [[sein]] تأتي غالباً في الآخر، والحرف مع اسمه قبلها أو '
          'بعدها:\n'
          '[[Sie ist für das Projekt verantwortlich.]]\n'
          '[[Sie ist verantwortlich für das Projekt.]]',
    ),
    ExplanationSection(
      title: 'مع جملة كاملة',
      body: 'نستعمل [[da(r)]] + الحرف كما في الدرس 24:',
      phrases: [
        Phrase(
          'Ich bin stolz darauf, dass wir so viel Geld gesammelt haben.',
          'أنا فخور بأنّنا جمعنا هذا المال الكثير.',
        ),
        Phrase(
          'Wir sind davon überzeugt, dass es klappt.',
          'نحن مقتنعون بأنّ الأمر سينجح.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Unsere Gruppe ist stolz auf das neue Projekt.',
      'مجموعتنا فخورة بالمشروع الجديد.',
    ),
    Phrase(
      'Frau Klein ist für die Kasse verantwortlich.',
      'السيّدة كلاين مسؤولة عن الصندوق.',
    ),
    Phrase(
      'Ich bin an der Arbeit mit Kindern interessiert.',
      'أنا مهتمّ بالعمل مع الأطفال.',
    ),
    Phrase('Sind Sie mit dem Ergebnis zufrieden?', 'هل أنتم راضون عن النتيجة؟'),
    Phrase(
      'Alle waren von der Idee begeistert.',
      'كان الجميع متحمّسين للفكرة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich bin sehr stolz ___ dich.',
      translation: 'أنا فخور بك جدّاً.',
      answer: 'auf',
      distractors: ['an', 'mit'],
      explanation: '[[stolz auf]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Verein ist von ___ Hilfe der Stadt abhängig.',
      translation: 'تعتمد الجمعية على مساعدة المدينة.',
      answer: 'der',
      distractors: ['die', 'den'],
      explanation: '[[abhängig von]] + Dativ: [[die Hilfe → der Hilfe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يناسب؟ [[Wer ist ___ die Einladungen verantwortlich?]]',
      answer: 'für',
      distractors: ['von', 'um'],
      optionsAreGerman: true,
      explanation: '[[verantwortlich für]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Wir sind mit unserer neuen Wohnung sehr zufrieden.',
      translation: 'نحن راضون جدّاً عن شقّتنا الجديدة.',
      explanation: '[[mit unserer neuen Wohnung]] قبل الصفة [[zufrieden]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich bin ___ überzeugt, dass du es schaffst.]] (von)',
      answer: 'davon',
      explanation: 'قبل جملة [[dass]] نقول [[davon]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bist du ___ einem Praktikum interessiert?',
      translation: 'هل أنت مهتمّ بتدريب عملي؟',
      answer: 'an',
      distractors: ['für', 'auf'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: 'Sie ist stolz auf ___ Sohn.',
      translation: 'هي فخورة بابنها.',
      answer: 'ihren',
      distractors: ['ihrem', 'ihrer'],
      topic: 'case',
    ),
    FillBlankExercise(
      sentence: 'Er ist immer ___ Hilfe bereit.',
      translation: 'هو مستعدّ دائماً للمساعدة.',
      answer: 'zur',
      distractors: ['für', 'an'],
      topic: 'preposition',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Sie ist ___, dass viele Leute kommen.]]',
      answer: 'davon begeistert',
      distractors: ['von begeistert', 'begeistert dass'],
      optionsAreGerman: true,
      topic: 'da-compound',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder sind von dem Clown begeistert.',
      translation: 'الأطفال متحمّسون للمهرّج.',
      topic: 'case',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Bist du ___ deiner Note zufrieden?',
      translation: 'هل أنت راضٍ عن درجتك؟',
      answer: 'mit',
      distractors: ['auf', 'für'],
      topic: 'preposition',
      explanation: '[[zufrieden mit]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأتي مع [[stolz]]؟',
      answer: 'auf',
      distractors: ['von', 'an'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: '[[stolz auf]]: فخور بـ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir sind ___ deiner Idee überzeugt.]]',
      answer: 'von',
      topic: 'preposition',
      explanation: '[[überzeugt von]]: مقتنع بـ.',
    ),
    FillBlankExercise(
      sentence: 'Ein Baby ist ___ seinen Eltern abhängig.',
      translation: 'يعتمد الرضيع على والديه.',
      answer: 'von',
      distractors: ['auf', 'an'],
      topic: 'preposition',
      explanation: '[[abhängig von]]، لا [[auf]] كما في العربية.',
    ),
    WordOrderExercise(
      sentence: 'Der Lehrer ist für seine Klasse verantwortlich.',
      translation: 'المعلّم مسؤول عن صفّه.',
      topic: 'preposition',
      explanation: '[[für seine Klasse]] ثمّ الصفة في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Er ist mit ___ Arbeit zufrieden.',
      translation: 'هو راضٍ عن عمله.',
      answer: 'seiner',
      distractors: ['seine', 'seinen'],
      topic: 'case',
      explanation: '[[mit]] + Dativ: [[die Arbeit → seiner Arbeit]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sind für ___ Kuchen verantwortlich.',
      translation: 'نحن مسؤولون عن الكعكة.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'case',
      explanation: '[[für]] + Akkusativ: [[den Kuchen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin an dem Kurs interessiert.',
      distractors: [
        'Ich bin an den Kurs interessiert.',
        'Ich bin an der Kurs interessiert.',
      ],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[interessiert an]] + Dativ: [[dem Kurs]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Meine Eltern sind stolz auf ___.]] (ich)',
      answer: 'mich',
      topic: 'case',
      explanation: '[[stolz auf]] + Akkusativ: [[mich]].',
    ),
    WordOrderExercise(
      sentence: 'Sie ist von ihrem neuen Job begeistert.',
      translation: 'هي متحمّسة لعملها الجديد.',
      topic: 'case',
      explanation: '[[von]] + Dativ: [[ihrem neuen Job]].',
    ),
    FillBlankExercise(
      sentence: 'Er ist stolz ___, dass seine Tochter studiert.',
      translation: 'هو فخور بأنّ ابنته تدرس في الجامعة.',
      answer: 'darauf',
      distractors: ['auf', 'worauf'],
      topic: 'da-compound',
      explanation: 'قبل جملة [[dass]]: [[darauf]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bin damit zufrieden, dass alles fertig ist.',
      distractors: [
        'Ich bin mit zufrieden, dass alles fertig ist.',
        'Ich bin womit zufrieden, dass alles fertig ist.',
      ],
      optionsAreGerman: true,
      topic: 'da-compound',
      explanation: '[[zufrieden mit]] قبل جملة: [[damit zufrieden]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Wer ist ___ verantwortlich, dass die Tür zu ist?]] (für)',
      answer: 'dafür',
      topic: 'da-compound',
      explanation: '[[verantwortlich für]] قبل جملة [[dass]]: [[dafür]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'أكمل السؤال عن شيء: [[___ bist du so stolz? – Auf mein '
          'Zeugnis.]]',
      answer: 'Worauf',
      distractors: ['Darauf', 'Auf wen'],
      optionsAreGerman: true,
      topic: 'da-compound',
      explanation: 'السؤال عن شيء مع [[auf]]: [[worauf]].',
    ),
    FillBlankExercise(
      sentence: 'Das Essen war gut. Alle waren ___ begeistert.',
      translation: 'كان الطعام جيّداً. أُعجب به الجميع.',
      answer: 'davon',
      distractors: ['von', 'wovon'],
      topic: 'da-compound',
      explanation: 'الطعام شيء: [[von dem Essen → davon]].',
    ),
  ],
  words: b1AdjectivesPrepWords,
);

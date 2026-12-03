import '../../models/exercise.dart';
import '../../models/lesson.dart';

const a0Pronouns = Lesson(
  id: 'a0-08-pronouns',
  levelCode: 'A0',
  titleArabic: 'الضمائر الشخصية',
  titleGerman: 'Personalpronomen',
  sections: [
    ExplanationSection(
      title: 'المفرد',
      body:
          'الضمائر تحلّ محلّ الأسماء. ولاحظ أن [[ich]] يُكتب بحرف صغير، إلا في '
          'أول الجملة.',
      phrases: [
        Phrase('ich', 'أنا', hint: 'إيش'),
        Phrase('du', 'أنتَ / أنتِ (غير رسمي)', hint: 'دو'),
        Phrase('er', 'هو', hint: 'إير'),
        Phrase('sie', 'هي', hint: 'زي'),
        Phrase('es', 'هو/هي (للمحايد)', hint: 'إس'),
      ],
    ),
    ExplanationSection(
      title: 'الجمع والضمير الرسمي',
      body:
          'في الجمع لا يوجد مثنّى في الألمانية: [[wir]] تعني «نحن» لاثنين أو '
          'أكثر.\n'
          'وانتبه: [[sie]] بحرف صغير قد تعني «هي» أو «هم»، أمّا [[Sie]] بحرف '
          'كبير فهي «حضرتك» أو «حضراتكم» للتعامل الرسمي.',
      phrases: [
        Phrase('wir', 'نحن', hint: 'ڤير'),
        Phrase('ihr', 'أنتم (غير رسمي)', hint: 'إير'),
        Phrase('sie', 'هم / هنّ', hint: 'زي'),
        Phrase('Sie', 'حضرتك / حضراتكم (رسمي)', hint: 'زي'),
      ],
    ),
    ExplanationSection(
      title: 'الضمير يغيّر نهاية الفعل',
      body:
          'كما رأيت في درس التعارف، تتغيّر نهاية الفعل مع كل ضمير. هذا '
          'الفعل [[wohnen]] (يسكن) مع كل الضمائر:',
      phrases: [
        Phrase('ich wohne · du wohnst', 'أسكن · تسكن'),
        Phrase('er/sie/es wohnt', 'يسكن / تسكن'),
        Phrase('wir wohnen · ihr wohnt', 'نسكن · تسكنون'),
        Phrase('sie/Sie wohnen', 'يسكنون / تسكن حضرتك'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich wohne in Hamburg.', 'أسكن في هامبورغ.'),
    Phrase('Du kommst aus Syrien.', 'أنت من سوريا.'),
    Phrase('Er heißt Yusuf.', 'اسمه يوسف.'),
    Phrase('Sie heißt Mona.', 'اسمها منى.'),
    Phrase('Wir lernen Deutsch.', 'نحن نتعلّم الألمانية.'),
    Phrase('Ihr wohnt in Köln.', 'أنتم تسكنون في كولونيا.'),
    Phrase('Sie kommen aus Marokko.', 'هم من المغرب.'),
    Phrase('Woher kommen Sie, Herr Weber?', 'من أين حضرتك يا سيد ڤيبر؟'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الضمير؟',
      german: 'wir',
      answer: 'نحن',
      distractors: ['أنتم', 'هم'],
    ),
    MultipleChoiceExercise(
      prompt: 'تتحدّث عن صديقك أحمد. أيّ ضمير تستعمل؟',
      answer: 'er',
      distractors: ['sie', 'es'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: '___ lernen Deutsch.',
      translation: 'نحن نتعلّم الألمانية.',
      answer: 'Wir',
      distractors: ['Ich', 'Du'],
    ),
    WordOrderExercise(sentence: 'Sie heißt Mona.', translation: 'اسمها منى.'),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذا الضمير؟',
      german: 'ihr',
      answer: 'أنتم',
      distractors: ['نحن', 'هو'],
    ),
    MultipleChoiceExercise(
      prompt: 'تخاطب مديرك في العمل بأدب. أيّ ضمير تستعمل؟',
      answer: 'Sie',
      distractors: ['du', 'ihr'],
      optionsAreGerman: true,
    ),
    FillBlankExercise(
      sentence: '___ wohnst in Berlin.',
      translation: 'أنت تسكن في برلين.',
      answer: 'Du',
      distractors: ['Er', 'Wir'],
    ),
    FillBlankExercise(
      sentence: 'Er ___ in Wien.',
      translation: 'هو يسكن في ڤيينا.',
      answer: 'wohnt',
      distractors: ['wohne', 'wohnen'],
    ),
    WordOrderExercise(
      sentence: 'Wir kommen aus Tunesien.',
      translation: 'نحن من تونس.',
    ),
  ],
);

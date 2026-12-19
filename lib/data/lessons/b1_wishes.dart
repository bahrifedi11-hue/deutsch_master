import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_wishes.dart';

const b1Wishes = Lesson(
  id: 'b1-32-wishes',
  levelCode: 'B1',
  title: 'أحلام وأمنيات: ليتني أستطيع!',
  titleGerman: 'Irreale Wünsche',
  sections: [
    ExplanationSection(
      title: 'Konjunktiv II للأمنيات',
      body: 'نتمنّى شيئاً غير موجود الآن. نستعمل هذه الأشكال:',
      phrases: [
        Phrase('ich wäre, du wärst, er wäre, wir wären', 'من sein'),
        Phrase('ich hätte, du hättest, er hätte, wir hätten', 'من haben'),
        Phrase('ich könnte, müsste, dürfte', 'من الأفعال المساعدة'),
        Phrase('ich würde + Infinitiv', 'مع بقيّة الأفعال'),
      ],
    ),
    ExplanationSection(
      title: 'Wenn ich doch … hätte!',
      body:
          'نبدأ بـ[[wenn]] ونضيف [[doch]] أو [[nur]]، والفعل في الآخر.\n'
          'ويمكن حذف [[wenn]]، فيأتي الفعل أوّلاً:',
      phrases: [
        Phrase('Wenn ich doch mehr Zeit hätte!', 'ليت عندي وقتاً أكثر!'),
        Phrase('Wenn er nur hier wäre!', 'ليته هنا!'),
        Phrase('Hätte ich nur mehr Geld!', 'ليت عندي مالاً أكثر!'),
      ],
    ),
    ExplanationSection(
      title: 'Ich wünschte, …',
      body:
          'بعد [[ich wünschte]] (أتمنّى لو) تأتي جملة رئيسية مع Konjunktiv '
          'II:',
      phrases: [
        Phrase(
          'Ich wünschte, ich könnte fliegen.',
          'أتمنّى لو أستطيع الطيران.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أشكال خاصّة شائعة',
      body:
          'بعض الأفعال الشائعة لها شكل خاصّ نستعمله بدل [[würde]]:\n'
          '[[kommen → käme]]، [[gehen → ginge]]، [[wissen → wüsste]]، [[es '
          'gibt → es gäbe]].\n'
          '[[Wenn ich nur die Antwort wüsste!]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich wünschte, ich hätte ein Haus am Meer.',
      'أتمنّى لو كان لي بيت على البحر.',
    ),
    Phrase('Wenn doch schon Sommer wäre!', 'ليت الصيف جاء!'),
    Phrase('Wäre ich nur nicht so müde!', 'ليتني لست متعباً هكذا!'),
    Phrase(
      'Ich wünschte, du könntest hier sein.',
      'أتمنّى لو كان بإمكانك أن تكون هنا.',
    ),
    Phrase('Wenn es doch mehr freie Tage gäbe!', 'ليت هناك أيّام عطلة أكثر!'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe kein Auto. Wenn ich doch ein Auto ___!',
      translation: 'ليس عندي سيّارة. ليت عندي سيّارة!',
      answer: 'hätte',
      distractors: ['habe', 'wäre'],
      explanation: 'أمنية غير واقعية من [[haben]]: [[hätte]].',
    ),
    FillBlankExercise(
      sentence: 'Ich wünschte, ich ___ am Strand.',
      translation: 'أتمنّى لو كنت على الشاطئ.',
      answer: 'wäre',
      distractors: ['bin', 'hätte'],
      explanation: '[[am Strand sein]]، وKonjunktiv II من [[sein]]: [[wäre]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ أمنية صحيحة؟',
      answer: 'Wenn er nur anrufen würde!',
      distractors: ['Wenn er nur würde anrufen!', 'Wenn er nur anrufen wird!'],
      optionsAreGerman: true,
      explanation: '[[würde]] في آخر جملة [[wenn]]، بعد المصدر.',
    ),
    WordOrderExercise(
      sentence: 'Ich wünschte, ich könnte länger schlafen.',
      translation: 'أتمنّى لو أستطيع النوم أطول.',
      explanation:
          'بعد [[ich wünschte]] جملة رئيسية: [[könnte]] ثانياً، والمصدر في '
          'الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل (بلا [[wenn]]): [[___ ich nur mehr Geduld!]] (haben)',
      answer: 'Hätte',
      explanation: 'بلا [[wenn]] يأتي الفعل أوّلاً: [[Hätte ich nur …!]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ist nicht hier. Ich wünschte, er ___ hier.',
      translation: 'هو ليس هنا. أتمنّى لو كان هنا.',
      answer: 'wäre',
      distractors: ['ist', 'hätte'],
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: 'Wenn wir doch länger bleiben ___!',
      translation: 'ليتنا نستطيع البقاء أطول!',
      answer: 'könnten',
      distractors: ['können', 'konnten'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Hätte ich nur mehr Platz!',
      distractors: [
        'Ich hätte nur mehr Platz wenn!',
        'Hätte nur mehr Platz ich!',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
    FillBlankExercise(
      sentence: 'Wenn ich nur ihre Adresse ___!',
      translation: 'ليتني أعرف عنوانها!',
      answer: 'wüsste',
      distractors: ['weiß', 'wusste'],
      topic: 'special',
    ),
    WordOrderExercise(
      sentence: 'Wenn es doch endlich regnen würde!',
      translation: 'ليت المطر ينزل أخيراً!',
      topic: 'order',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich wünschte, wir ___ einen Garten.',
      translation: 'أتمنّى لو كانت لنا حديقة.',
      answer: 'hätten',
      distractors: ['haben', 'wären'],
      topic: 'form',
      explanation: '[[wir]] مع Konjunktiv II من [[haben]]: [[hätten]].',
    ),
    FillBlankExercise(
      sentence: 'Wenn du doch näher wohnen ___!',
      translation: 'ليتك تسكن أقرب!',
      answer: 'würdest',
      distractors: ['wirst', 'wurdest'],
      topic: 'form',
      explanation: 'مع [[du]]: [[würdest]] + المصدر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wenn ich doch reich ___!]] (sein)',
      answer: 'wäre',
      topic: 'form',
      explanation: 'Konjunktiv II من [[sein]]: [[wäre]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن أمنية غير واقعية؟',
      answer: 'Ich wünschte, ich hätte Flügel.',
      distractors: ['Ich habe Flügel bestellt.', 'Ich werde Flügel haben.'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[ich wünschte]] + Konjunktiv II.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الواقع؟',
      german: 'Wenn ich nur schwimmen könnte!',
      answer: 'لا يستطيع المتكلّم السباحة.',
      distractors: ['يسبح المتكلّم جيّداً.', 'سبح المتكلّم أمس.'],
      topic: 'form',
      explanation: 'نتمنّى بـKonjunktiv II ما ليس موجوداً الآن.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل بعد [[wenn]]؟',
      answer: 'am Ende: Wenn ich doch Zeit hätte!',
      distractors: [
        'an Position 2: Wenn ich hätte doch Zeit!',
        'am Anfang: Wenn hätte ich doch Zeit!',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: '[[wenn]] تبدأ جملة فرعية، فالفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: '___ ich nur größer!',
      translation: 'ليتني أطول!',
      answer: 'Wäre',
      distractors: ['Wenn', 'Hätte'],
      topic: 'order',
      explanation:
          'بلا [[wenn]] يأتي الفعل أوّلاً، و[[größer sein]] من [[sein]]: '
          '[[wäre]].',
    ),
    WordOrderExercise(
      sentence: 'Wenn ich doch nur fliegen könnte!',
      translation: 'ليتني أستطيع الطيران!',
      topic: 'order',
      explanation: '[[könnte]] آخر كلمة، وقبلها المصدر [[fliegen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich wünschte, sie wäre meine Chefin.',
      distractors: [
        'Ich wünschte, sie meine Chefin wäre.',
        'Ich wünschte, wäre sie meine Chefin.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'بعد [[ich wünschte]] نستعمل ترتيب الجملة الرئيسية.',
    ),
    WordOrderExercise(
      sentence: 'Hätte ich nur ein bisschen mehr Mut!',
      translation: 'ليت عندي شجاعة أكثر قليلاً!',
      topic: 'order',
      explanation: 'الفعل [[hätte]] أوّلاً، ثمّ الفاعل [[ich]].',
    ),
    FillBlankExercise(
      sentence: 'Wenn der Bus nur schneller ___!',
      translation: 'ليت الحافلة تأتي أسرع!',
      answer: 'käme',
      distractors: ['kommt', 'kam'],
      topic: 'special',
      explanation: 'Konjunktiv II من [[kommen]]: [[käme]].',
    ),
    FillBlankExercise(
      sentence: 'Ich wünschte, es ___ keinen Krieg.',
      translation: 'أتمنّى لو لم تكن هناك حرب.',
      answer: 'gäbe',
      distractors: ['gibt', 'gab'],
      topic: 'special',
      explanation: '[[es gibt → es gäbe]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالشكل الخاصّ من [[wissen]]: [[Wenn ich nur mehr ___!]]',
      answer: 'wüsste',
      topic: 'special',
      explanation: '[[wissen → ich wüsste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Konjunktiv II من [[gehen]]؟',
      answer: 'ginge',
      distractors: ['ging', 'geht'],
      optionsAreGerman: true,
      topic: 'special',
      explanation: '[[ging]] هو Präteritum، و[[ginge]] هو Konjunktiv II.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ شكلين لهما نفس المعنى؟',
      answer: 'er käme = er würde kommen',
      distractors: ['er kam = er würde kommen', 'er käme = er ist gekommen'],
      optionsAreGerman: true,
      topic: 'special',
      explanation: 'الشكل الخاصّ يقوم مقام [[würde]] + المصدر.',
    ),
  ],
  words: b1WishesWords,
);

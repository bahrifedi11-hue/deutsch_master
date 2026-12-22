import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_generalizing_relative.dart';

const b2GeneralizingRelative = Lesson(
  id: 'b2-28-generalizing-relative',
  levelCode: 'B2',
  title: 'كلّ من وكلّ ما: wer … und was …',
  titleGerman: 'Relativsätze mit wer, wen, wem',
  sections: [
    ExplanationSection(
      title: 'wer = كلّ من',
      body:
          'نتكلّم عن أي شخص، لا عن شخص معيّن. الفعل في آخر الجملة الأولى، '
          'ويمكن أن تبدأ الثانية بـ[[der]]:',
      phrases: [
        Phrase(
          'Wer viel liest, (der) lernt schnell.',
          'من يقرأ كثيراً يتعلّم بسرعة.',
        ),
        Phrase(
          'Wer Fragen hat, kann mich anrufen.',
          'من عنده أسئلة يمكنه الاتّصال بي.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحالات: wer, wen, wem',
      body:
          'الحالة تتبع الفعل في الجملة نفسها:\n'
          'Nominativ: [[wer]] · Akkusativ: [[wen]] · Dativ: [[wem]]',
      phrases: [
        Phrase(
          'Wen das interessiert, der soll sich melden.',
          'من يهمّه هذا فليتّصل بنا.',
        ),
        Phrase(
          'Wem das nicht gefällt, der kann gehen.',
          'من لا يعجبه هذا يمكنه أن يذهب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'متى يجب أن نذكر der / den / dem؟',
      body:
          'إذا اختلفت الحالة في الجملتين يجب أن نذكر الضمير. وإذا كانت '
          'نفسها فهو اختياري:',
      phrases: [
        Phrase('Wer mir hilft, dem danke ich.', 'من يساعدني أشكره.'),
        Phrase('Wer lügt, den mag niemand.', 'من يكذب لا يحبّه أحد.'),
      ],
    ),
    ExplanationSection(
      title: 'was = كلّ ما',
      body: 'للأشياء نستعمل [[was]]، ويمكن أن تأتي بعدها [[das]]:',
      phrases: [
        Phrase(
          'Was du heute kannst besorgen, das verschiebe nicht auf morgen.',
          'لا تؤجّل عمل اليوم إلى الغد. (مثل)',
        ),
        Phrase('Was billig ist, ist nicht immer gut.', 'ليس كل رخيص جيّداً.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Wer zuerst kommt, mahlt zuerst.',
      'من يأتي أولاً يُخدم أولاً. (مثل)',
    ),
    Phrase('Wer nicht wagt, der nicht gewinnt.', 'من لا يجرؤ لا يفوز. (مثل)'),
    Phrase(
      'Wem nicht zu raten ist, dem ist nicht zu helfen.',
      'من لا يقبل النصيحة لا يمكن مساعدته. (مثل)',
    ),
    Phrase(
      'Wer den Pfennig nicht ehrt, ist des Talers nicht wert.',
      'من لا يقدّر القليل لا يستحقّ الكثير. (مثل)',
    ),
    Phrase(
      'Was man nicht im Kopf hat, hat man in den Beinen.',
      'من ينسى يتعب رجليه. (مثل)',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ zu spät kommt, muss draußen warten.',
      translation: 'من يتأخّر عليه أن ينتظر في الخارج.',
      answer: 'Wer',
      distractors: ['Wen', 'Wem'],
      explanation: 'فاعل الفعل [[kommt]] في Nominativ: [[wer]].',
    ),
    FillBlankExercise(
      sentence: '___ das Buch gehört, der soll es abholen.',
      translation: 'من كان الكتاب له فليأخذه.',
      answer: 'Wem',
      distractors: ['Wer', 'Wen'],
      explanation: '[[gehören]] مع Dativ: [[wem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: 'Wer mich einlädt, ___ bringe ich Blumen mit.',
      answer: 'dem',
      distractors: ['der', 'den'],
      optionsAreGerman: true,
      explanation:
          '[[mitbringen]] مع Dativ للشخص، فالحالة مختلفة ويجب ذكر [[dem]].',
    ),
    WordOrderExercise(
      sentence: 'Wer Hunger hat, kann schon essen.',
      translation: 'من كان جائعاً يمكنه أن يأكل الآن.',
      explanation: 'الفعل [[hat]] في آخر الجملة الأولى، ثم [[kann]] مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[___ er sagt, ist nicht wahr.]] (كلّ ما)',
      answer: 'Was',
      explanation: 'للأشياء والكلام: [[was]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ gesund leben will, sollte Sport treiben.',
      translation: 'من يريد أن يعيش بصحّة جيّدة عليه أن يمارس الرياضة.',
      answer: 'Wer',
      distractors: ['Was', 'Wem'],
      topic: 'wer',
    ),
    FillBlankExercise(
      sentence: '___ man nicht kennt, dem vertraut man nicht.',
      translation: 'من لا نعرفه لا نثق به.',
      answer: 'Wen',
      distractors: ['Wer', 'Wem'],
      topic: 'case',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: 'Wer immer lügt, ___ glaubt man nicht.',
      answer: 'dem',
      distractors: ['der', 'den'],
      optionsAreGerman: true,
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: '___ du suchst, liegt auf dem Tisch.',
      translation: 'ما تبحث عنه موجود على الطاولة.',
      answer: 'Was',
      distractors: ['Wer', 'Wen'],
      topic: 'was',
    ),
    WordOrderExercise(
      sentence: 'Wer müde ist, soll ins Bett gehen.',
      translation: 'من كان متعباً فليذهب إلى السرير.',
      topic: 'wer',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ raucht, schadet seiner Gesundheit.',
      translation: 'من يدخّن يضرّ بصحّته.',
      answer: 'Wer',
      distractors: ['Wem', 'Was'],
      topic: 'wer',
      explanation: 'شخص غير معيّن، وهو الفاعل: [[wer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من المقصود في هذه الجملة؟',
      german: 'Wer arbeitet, braucht auch Pausen.',
      answer: 'jeder, der arbeitet',
      distractors: ['ein bestimmter Kollege', 'niemand'],
      optionsAreGerman: true,
      topic: 'wer',
      explanation: '[[wer]] هنا = كلّ من.',
    ),
    WordOrderExercise(
      sentence: 'Wer Sport macht, bleibt länger gesund.',
      translation: 'من يمارس الرياضة يبقى بصحّة جيّدة مدّة أطول.',
      topic: 'wer',
      explanation: 'الفعل [[macht]] في آخر الجملة الأولى، ثم [[bleibt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wer Zeit hat, kann mitkommen.',
      distractors: [
        'Wer hat Zeit, kann mitkommen.',
        'Wer Zeit hat, er kann mitkommen.',
      ],
      optionsAreGerman: true,
      topic: 'wer',
      explanation: 'الفعل في الآخر، وبعد الفاصلة فعل الجملة الرئيسية.',
    ),
    FillBlankExercise(
      sentence: '___ ich liebe, dem sage ich die Wahrheit.',
      translation: 'من أحبّه أقول له الحقيقة.',
      answer: 'Wen',
      distractors: ['Wer', 'Wem'],
      topic: 'case',
      explanation: '[[lieben]] مع Akkusativ: [[wen]].',
    ),
    FillBlankExercise(
      sentence: '___ kalt ist, der soll eine Jacke anziehen.',
      translation: 'من يشعر بالبرد فليلبس سترة.',
      answer: 'Wem',
      distractors: ['Wer', 'Wen'],
      topic: 'case',
      explanation: '[[Mir ist kalt]]: مع Dativ، إذن [[wem]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـ[[wer]] أو [[wen]] أو [[wem]]: [[___ man hilft, der '
          'freut sich.]]',
      answer: 'Wem',
      topic: 'case',
      explanation: '[[helfen]] مع Dativ: [[wem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: '___ ich treffe, den grüße ich.',
      answer: 'Wen',
      distractors: ['Wer', 'Wem'],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[treffen]] مع Akkusativ: [[wen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: 'Wer zu viel redet, ___ hört man nicht gern zu.',
      answer: 'dem',
      distractors: ['den', 'der'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[zuhören]] مع Dativ: [[dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل:',
      german: 'Wer hier wohnt, ___ kenne ich.',
      answer: 'den',
      distractors: ['der', 'dem'],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[kennen]] مع Akkusativ: [[den]].',
    ),
    FillBlankExercise(
      sentence: 'Wen ich einlade, ___ muss auch kommen.',
      translation: 'من أدعوه يجب أن يأتي.',
      answer: 'der',
      distractors: ['den', 'dem'],
      topic: 'pronoun',
      explanation: 'فاعل [[muss kommen]] في Nominativ: [[der]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى يجوز حذف [[der]] في أول الجملة الثانية؟',
      answer: 'إذا كانت الحالة نفسها في الجملتين',
      distractors: ['إذا كانت الحالتان مختلفتين', 'إذا كانت الجملة في الماضي'],
      topic: 'pronoun',
      explanation: 'مثال: [[Wer viel liest, (der) lernt schnell.]]',
    ),
    FillBlankExercise(
      sentence: '___ teuer ist, ist nicht immer besser.',
      translation: 'ليس كل غالٍ أفضل.',
      answer: 'Was',
      distractors: ['Wer', 'Wem'],
      topic: 'was',
      explanation: 'الكلام عن أشياء: [[was]].',
    ),
    WordOrderExercise(
      sentence: 'Was er kocht, schmeckt immer gut.',
      translation: 'ما يطبخه لذيذ دائماً.',
      topic: 'was',
      explanation: 'الفعل [[kocht]] في الآخر، ثم [[schmeckt]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ du nicht verstehst, kannst du mich '
          'fragen.]] (كلّ ما)',
      answer: 'Was',
      topic: 'was',
      explanation: 'الكلام عن شيء غير معيّن: [[was]].',
    ),
  ],
  words: b2GeneralizingRelativeWords,
);

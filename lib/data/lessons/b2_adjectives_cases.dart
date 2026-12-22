import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_adjectives_cases.dart';

const b2AdjectivesCases = Lesson(
  id: 'b2-30-adjectives-cases',
  levelCode: 'B2',
  title: 'صفات مع Dativ أو مع حرف جر',
  titleGerman: 'Rektion der Adjektive',
  sections: [
    ExplanationSection(
      title: 'صفات مع Dativ',
      body:
          'الشخص الذي يشعر بالشيء في Dativ: [[egal, klar, peinlich, '
          'wichtig, fremd]].\n'
          '[[ähnlich]] و[[dankbar]] أيضاً مع Dativ:',
      phrases: [
        Phrase('Das ist mir egal.', 'هذا لا يهمّني.'),
        Phrase('Der Fehler war ihr peinlich.', 'كان الخطأ محرجاً لها.'),
        Phrase('Er ist seinem Vater ähnlich.', 'هو شبيه بأبيه.'),
      ],
    ),
    ExplanationSection(
      title: 'صفات مع حرف جر',
      body:
          'نحفظ حرف الجر والحالة مع الصفة:\n'
          '[[neidisch auf]] (Akk.) · [[zuständig für]] (Akk.) · '
          '[[verantwortlich für]] (Akk.) · [[angewiesen auf]] (Akk.) · '
          '[[empört über]] (Akk.)\n'
          '[[fähig zu]] (Dat.) · [[zufrieden mit]] (Dat.)',
      phrases: [
        Phrase('Er ist neidisch auf seinen Bruder.', 'يغار من أخيه.'),
        Phrase('Sie ist zu allem fähig.', 'هي قادرة على كل شيء.'),
      ],
    ),
    ExplanationSection(
      title: 'مع جملة: da(r)- + حرف الجر',
      body: 'إذا جاءت بعد الصفة جملة نستعمل [[darauf, dafür, dazu …]]:',
      phrases: [
        Phrase(
          'Ich bin darauf angewiesen, dass der Bus pünktlich kommt.',
          'أعتمد على أن تأتي الحافلة في موعدها.',
        ),
        Phrase(
          'Wer ist dafür verantwortlich, dass die Tür offen war?',
          'من المسؤول عن أنّ الباب كان مفتوحاً؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ähneln و ähnlich sehen',
      body: 'الفعلان مع Dativ أيضاً:',
      phrases: [
        Phrase('Sie ähnelt ihrer Mutter.', 'تشبه أمّها.'),
        Phrase('Du siehst deinem Onkel ähnlich.', 'تشبه خالك.'),
      ],
    ),
  ],
  examples: [
    Phrase('Ich bin auf deine Hilfe angewiesen.', 'أنا معتمد على مساعدتك.'),
    Phrase('Es war ihm peinlich, zu spät zu kommen.', 'أحرجه أن يصل متأخّراً.'),
    Phrase(
      'Viele waren empört über die Entscheidung.',
      'غضب كثيرون من القرار.',
    ),
    Phrase('Mir ist klar, dass du recht hast.', 'واضح لي أنّك على حق.'),
    Phrase(
      'Er ist nicht fähig, allein zu leben.',
      'هو غير قادر على العيش وحده.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Seine Meinung ist ___ egal.',
      translation: 'رأيه لا يهمّني.',
      answer: 'mir',
      distractors: ['mich', 'ich'],
      explanation: '[[egal]] مع Dativ: [[mir]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist neidisch ___ ihre Schwester.',
      translation: 'تغار من أختها.',
      answer: 'auf',
      distractors: ['für', 'mit'],
      explanation: 'الصفة مع حرف الجر: [[neidisch auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir sind auf das Auto angewiesen.',
      distractors: [
        'Wir sind von dem Auto angewiesen.',
        'Wir sind für das Auto angewiesen.',
      ],
      optionsAreGerman: true,
      explanation: 'الصفة مع حرف الجر: [[angewiesen auf]].',
    ),
    WordOrderExercise(
      sentence: 'Der Sohn sieht seinem Vater sehr ähnlich.',
      translation: 'يشبه الابن أباه كثيراً.',
      explanation: '[[ähnlich sehen]] مع Dativ، و[[ähnlich]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Ich bin ___ verantwortlich, dass alle da '
          'sind.]]',
      answer: 'dafür',
      explanation: '[[verantwortlich für]]، وبعدها جملة: [[dafür, dass]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Name ist ___ peinlich.',
      translation: 'الاسم محرج له.',
      answer: 'ihm',
      distractors: ['ihn', 'er'],
      topic: 'dative',
    ),
    FillBlankExercise(
      sentence: 'Wer ist ___ die Küche zuständig?',
      translation: 'من المسؤول عن المطبخ؟',
      answer: 'für',
      distractors: ['auf', 'zu'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: 'Er ist ___ angewiesen, dass man ihm hilft.',
      translation: 'يعتمد على أن يساعده أحد.',
      answer: 'darauf',
      distractors: ['dafür', 'dazu'],
      topic: 'da',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie ähnelt ihrem Bruder.',
      distractors: ['Sie ähnelt ihren Bruder.', 'Sie ähnelt auf ihren Bruder.'],
      optionsAreGerman: true,
      topic: 'similar',
    ),
    WordOrderExercise(
      sentence: 'Mir ist das Ergebnis nicht wichtig.',
      translation: 'النتيجة غير مهمّة لي.',
      topic: 'dative',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Das Essen dort war ___ fremd.',
      translation: 'كان الطعام هناك غريباً عليها.',
      answer: 'ihr',
      distractors: ['sie', 'ihre'],
      topic: 'dative',
      explanation: '[[fremd]] مع Dativ: [[ihr]].',
    ),
    TypingExercise(
      prompt: 'أكمل بضمير في Dativ: [[Ist es ___ egal, wo wir essen?]] (du)',
      answer: 'dir',
      topic: 'dative',
      explanation: '[[egal]] مع Dativ: [[dir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Uns ist das nicht klar.',
      distractors: ['Wir ist das nicht klar.', 'Unser ist das nicht klar.'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: '[[klar]] مع Dativ: [[uns]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sind ___ sehr dankbar.',
      translation: 'نحن ممتنّون لكم جداً.',
      answer: 'euch',
      distractors: ['eure', 'euer'],
      topic: 'dative',
      explanation: '[[dankbar]] مع Dativ: [[euch]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist zu großen Leistungen ___.',
      translation: 'هي قادرة على إنجازات كبيرة.',
      answer: 'fähig',
      distractors: ['neidisch', 'zuständig'],
      topic: 'preposition',
      explanation: 'مع [[zu]] تأتي الصفة [[fähig]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist empört ___ seine Worte.',
      translation: 'هي غاضبة من كلامه.',
      answer: 'über',
      distractors: ['zu', 'für'],
      topic: 'preposition',
      explanation: 'المعنى نفسه: [[empört über]] + Akkusativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Die Eltern sind für ihre Kinder verantwortlich. '
          'Das Kind ist ___ seine Eltern angewiesen.]]',
      answer: 'auf',
      topic: 'preposition',
      explanation: 'المعنى نفسه: [[angewiesen auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er ist neidisch auf den Erfolg.',
      distractors: [
        'Er ist neidisch auf dem Erfolg.',
        'Er ist neidisch für den Erfolg.',
      ],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: '[[neidisch auf]] مع Akkusativ: [[den Erfolg]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ist ___ fähig, das Team zu leiten.',
      translation: 'هي قادرة على قيادة الفريق.',
      answer: 'dazu',
      distractors: ['darauf', 'darüber'],
      topic: 'da',
      explanation: '[[fähig zu]]، وبعدها جملة: [[dazu]].',
    ),
    FillBlankExercise(
      sentence: 'Er war ___ empört, dass niemand kam.',
      translation: 'كان غاضباً لأنّ أحداً لم يأت.',
      answer: 'darüber',
      distractors: ['darauf', 'dafür'],
      topic: 'da',
      explanation: 'المعنى نفسه: [[empört über]]: [[darüber, dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich bin darauf neidisch, dass er reisen kann.',
      distractors: [
        'Ich bin auf neidisch, dass er reisen kann.',
        'Ich bin dafür neidisch, dass er reisen kann.',
      ],
      optionsAreGerman: true,
      topic: 'da',
      explanation: '[[neidisch auf]]، وقبل الجملة [[darauf]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Bist du ___ zuständig, die Tür zu '
          'schließen?]]',
      answer: 'dafür',
      topic: 'da',
      explanation: '[[zuständig für]]، وبعدها جملة: [[dafür]].',
    ),
    FillBlankExercise(
      sentence: 'Das Mädchen ähnelt ___ Großmutter.',
      translation: 'تشبه البنت جدّتها.',
      answer: 'ihrer',
      distractors: ['ihre', 'ihren'],
      topic: 'similar',
      explanation: '[[ähneln]] مع Dativ المؤنّث: [[ihrer]].',
    ),
    WordOrderExercise(
      sentence: 'Du siehst deiner Mutter ähnlich.',
      translation: 'تشبه أمّك.',
      topic: 'similar',
      explanation: '[[deiner Mutter]] في Dativ، و[[ähnlich]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er ähnelt seinem Onkel.',
      answer: 'Er sieht seinem Onkel ähnlich.',
      distractors: ['Er sieht seinen Onkel oft.', 'Er mag seinen Onkel.'],
      optionsAreGerman: true,
      topic: 'similar',
      explanation: '[[ähneln]] = [[ähnlich sehen]] في المظهر.',
    ),
  ],
  words: b2AdjectivesCasesWords,
);

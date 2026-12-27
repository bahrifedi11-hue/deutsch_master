import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_verbs_prep_dat.dart';

const b1VerbsPrepDat = Lesson(
  id: 'b1-23-verbs-prep-dat',
  levelCode: 'B1',
  title: 'مخاوف ومشكلات: أفعال مع حرف جرّ (Dativ)',
  titleGerman: 'Verben mit Präposition + Dativ',
  sections: [
    ExplanationSection(
      title: 'نفس الفكرة، لكن Dativ',
      body: 'مع هذه الأفعال يأتي الاسم بعد الحرف في Dativ:',
      phrases: [
        Phrase('teilnehmen an', 'يشارك في'),
        Phrase('abhängen von', 'يتوقّف على'),
        Phrase('bestehen aus', 'يتكوّن من'),
        Phrase('leiden unter', 'يعاني من'),
        Phrase('sich fürchten vor', 'يخاف من'),
        Phrase('warnen vor', 'يحذّر من'),
        Phrase('zweifeln an', 'يشكّ في'),
        Phrase('gehören zu', 'ينتمي إلى'),
      ],
    ),
    ExplanationSection(
      title: 'حروف سهلة وحروف صعبة',
      body:
          '[[aus]] و[[von]] و[[zu]] و[[mit]] و[[nach]] تأخذ دائماً Dativ، '
          'فلا مشكلة معها: [[Das hängt vom Wetter ab.]]\n'
          'أمّا [[an]] و[[auf]] و[[in]] و[[über]] و[[unter]] و[[vor]] '
          'فتأخذ Akkusativ أو Dativ حسب الفعل.\n'
          'مع [[vor]] و[[unter]] في هذه الأفعال الحالة دائماً Dativ.',
      phrases: [
        Phrase(
          'Ich denke an den Kurs.',
          'أفكّر في الدورة. (denken an + Akkusativ)',
        ),
        Phrase(
          'Ich nehme an dem Kurs teil.',
          'أشارك في الدورة. (teilnehmen an + Dativ)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا تنسَ البادئة',
      body:
          '[[teilnehmen]] و[[abhängen]] فعلان منفصلان: [[Sie nimmt an '
          'einem Kurs teil.]] · [[Es hängt von dir ab.]]',
    ),
  ],
  examples: [
    Phrase('Viele Menschen leiden unter Stress.', 'يعاني ناس كثيرون من الضغط.'),
    Phrase(
      'Mein Sohn fürchtet sich vor großen Hunden.',
      'يخاف ابني من الكلاب الكبيرة.',
    ),
    Phrase('Der Erfolg hängt von deiner Arbeit ab.', 'يتوقّف النجاح على عملك.'),
    Phrase(
      'Die Polizei warnt vor Dieben im Zentrum.',
      'تحذّر الشرطة من لصوص في وسط المدينة.',
    ),
    Phrase(
      'Zwanzig Personen haben an dem Kurs teilgenommen.',
      'شارك عشرون شخصاً في الدورة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das hängt ___ deiner Chefin ab.',
      translation: 'هذا يتوقّف على مديرتك.',
      answer: 'von',
      distractors: ['an', 'auf'],
      explanation: '[[abhängen von]] + Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Sie leidet unter ___ Lärm der Straße.',
      translation: 'تعاني من ضجيج الشارع.',
      answer: 'dem',
      distractors: ['den', 'der'],
      explanation: '[[leiden unter]] + Dativ: [[dem Lärm]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'أيّ حرف يناسب؟ [[Ich nehme nächste Woche ___ einem Seminar '
          'teil.]]',
      answer: 'an',
      distractors: ['in', 'bei'],
      optionsAreGerman: true,
      explanation: 'الفعل مع حرفه: [[teilnehmen an]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Die Ärztin warnt vor zu viel Sonne.',
      translation: 'تحذّر الطبيبة من كثرة الشمس.',
      explanation: '[[vor]] ثمّ ما نحذّر منه: [[zu viel Sonne]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Team besteht ___ fünf Personen.]]',
      answer: 'aus',
      explanation: '[[bestehen aus]]: يتكوّن من.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Fürchtest du dich ___ Spinnen?',
      translation: 'هل تخاف من العناكب؟',
      answer: 'vor',
      distractors: ['von', 'an'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: 'Niemand zweifelt an ___ Ehrlichkeit.',
      translation: 'لا أحد يشكّ في صدقه.',
      answer: 'seiner',
      distractors: ['seine', 'seinen'],
      topic: 'case',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يأتي معه Dativ بعد الحرف؟',
      answer: 'teilnehmen an',
      distractors: ['denken an', 'warten auf'],
      optionsAreGerman: true,
      topic: 'acc-or-dat',
    ),
    FillBlankExercise(
      sentence: 'Das Frühstück besteht ___ Brot, Käse und Obst.',
      translation: 'يتكوّن الفطور من خبز وجبن وفواكه.',
      answer: 'aus',
      distractors: ['von', 'mit'],
      topic: 'preposition',
    ),
    WordOrderExercise(
      sentence: 'Unsere Reise hängt vom Wetter ab.',
      translation: 'تتوقّف رحلتنا على الطقس.',
      topic: 'case',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Man hat uns ___ dem Sturm gewarnt.',
      translation: 'حذّرونا من العاصفة.',
      answer: 'vor',
      distractors: ['von', 'über'],
      topic: 'preposition',
      explanation: '[[warnen vor]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأتي مع [[leiden]]؟ [[Er leidet ___ der Hitze.]]',
      answer: 'unter',
      distractors: ['über', 'vor'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: '[[leiden unter]]: يعاني من.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Dieses Haus gehört ___ unserer Firma.]] (ينتمي إلى)',
      answer: 'zu',
      topic: 'preposition',
      explanation: '[[gehören zu]]: ينتمي إلى، جزء من.',
    ),
    FillBlankExercise(
      sentence: 'Ich zweifle ___ seinen Worten.',
      translation: 'أشكّ في كلامه.',
      answer: 'an',
      distractors: ['auf', 'vor'],
      topic: 'preposition',
      explanation: '[[zweifeln an]] + Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Alle Schüler nehmen an dem Ausflug teil.',
      translation: 'يشارك كلّ التلاميذ في النزهة.',
      topic: 'preposition',
      explanation: '[[nehmen … teil]] فعل منفصل: البادئة [[teil]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Der Preis hängt von ___ Größe ab.',
      translation: 'يتوقّف السعر على الحجم.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'case',
      explanation: '[[von]] + Dativ، و[[die Größe]] مؤنّث: [[der Größe]].',
    ),
    FillBlankExercise(
      sentence: 'Er fürchtet sich vor ___ Prüfung.',
      translation: 'يخاف من الامتحان.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'case',
      explanation:
          '[[sich fürchten vor]] + Dativ: [[die Prüfung → der Prüfung]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich leide unter dem Wetter.',
      distractors: [
        'Ich leide unter das Wetter.',
        'Ich leide unter den Wetter.',
      ],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[leiden unter]] + Dativ: [[dem Wetter]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie warnt uns vor ___ Hund.]] (der)',
      answer: 'dem',
      topic: 'case',
      explanation: '[[warnen vor]] + Dativ: [[dem Hund]].',
    ),
    WordOrderExercise(
      sentence: 'Wir zweifeln an dem Plan des Chefs.',
      translation: 'نشكّ في خطّة المدير.',
      topic: 'case',
      explanation: '[[an dem Plan]] في Dativ، وبعده Genitiv: [[des Chefs]].',
    ),
    FillBlankExercise(
      sentence: 'Ich denke an ___ Urlaub.',
      translation: 'أفكّر في العطلة.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'acc-or-dat',
      explanation: 'انتبه: [[denken an]] يأخذ Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Wir nehmen an ___ Wettkampf teil.',
      translation: 'نشارك في المنافسة.',
      answer: 'dem',
      distractors: ['den', 'das'],
      topic: 'acc-or-dat',
      explanation: '[[teilnehmen an]] يأخذ Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er wartet auf den Arzt.',
      distractors: ['Er wartet auf dem Arzt.', 'Er wartet an den Arzt.'],
      optionsAreGerman: true,
      topic: 'acc-or-dat',
      explanation: '[[warten auf]] يأخذ Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حالة تأتي بعد [[vor]] مع [[warnen]] و[[sich fürchten]]؟',
      answer: 'Dativ',
      distractors: ['Akkusativ', 'Genitiv'],
      optionsAreGerman: true,
      topic: 'acc-or-dat',
      explanation:
          '[[vor]] مع هذه الأفعال لا يدلّ على اتّجاه، فيأتي بعده Dativ: '
          '[[warnen vor dem Hund]]، [[sich fürchten vor dem Hund]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich nehme an ___ Kurs teil.]] (ein)',
      answer: 'einem',
      topic: 'acc-or-dat',
      explanation: '[[teilnehmen an]] + Dativ: [[einem Kurs]].',
    ),
  ],
  words: b1VerbsPrepDatWords,
);

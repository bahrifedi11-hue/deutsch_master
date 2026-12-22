import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_konjunktiv_one_past.dart';

const b2KonjunktivOnePast = Lesson(
  id: 'b2-12-konjunktiv-one-past',
  levelCode: 'B2',
  title: 'نقل الكلام في الماضي: Konjunktiv I',
  titleGerman: 'Indirekte Rede: Vergangenheit',
  sections: [
    ExplanationSection(
      title: 'زمن واحد للماضي',
      body:
          'في الكلام المنقول توجد صيغة واحدة للماضي: Konjunktiv I من '
          '[[haben]] أو [[sein]] مع Partizip II.',
      phrases: [
        Phrase('Er sagt, er habe nichts gesehen.', 'يقول إنّه لم ير شيئاً.'),
        Phrase('Sie sagt, sie sei früh gegangen.', 'تقول إنّها ذهبت مبكّراً.'),
      ],
    ),
    ExplanationSection(
      title: 'ثلاثة أزمنة تصير زمناً واحداً',
      body:
          'Präteritum وPerfekt وPlusquamperfekt في الكلام المباشر لها '
          'الصيغة نفسها في الكلام المنقول:',
      phrases: [
        Phrase(
          '„Ich sah ihn.“ → Er sagt, er habe ihn gesehen.',
          '«رأيته». ← يقول إنّه رآه.',
        ),
        Phrase(
          '„Ich habe ihn gesehen.“ → Er sagt, er habe ihn gesehen.',
          '«لقد رأيته». ← يقول إنّه رآه.',
        ),
        Phrase(
          '„Ich hatte ihn gesehen.“ → Er sagt, er habe ihn gesehen.',
          '«كنت قد رأيته». ← يقول إنّه رآه.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'haben أم sein؟',
      body:
          'القاعدة هي قاعدة Perfekt نفسها: أفعال الحركة وتغيّر الحالة مع '
          '[[sein]]، والباقي مع [[haben]].\n'
          'في الجمع: [[sie seien gegangen]]. أمّا [[haben]] في الجمع '
          'فنستعمل لها [[hätten]] (الدرس 14).',
      phrases: [
        Phrase(
          'Der Zeuge sagt, die Männer seien weggelaufen.',
          'يقول الشاهد إنّ الرجال هربوا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في Passiv',
      body: 'نستعمل [[sei]] + Partizip II + [[worden]]:',
      phrases: [
        Phrase('Sie sagt, sie sei gesehen worden.', 'تقول إنّ أحداً رآها.'),
        Phrase(
          'Er sagt, das Geld sei gestohlen worden.',
          'يقول إنّ المال سُرق.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Angeklagte sagt, er sei an diesem Abend zu Hause gewesen.',
      'يقول المتّهم إنّه كان في البيت تلك الليلة.',
    ),
    Phrase(
      'Die Zeugin erklärt, sie habe einen Schrei gehört.',
      'تصرّح الشاهدة بأنّها سمعت صرخة.',
    ),
    Phrase(
      'Der Verteidiger betont, sein Mandant habe nichts gewusst.',
      'يؤكّد المحامي أنّ موكّله لم يكن يعرف شيئاً.',
    ),
    Phrase(
      'Die Polizei teilt mit, der Täter sei gefasst worden.',
      'تفيد الشرطة بأنّ الجاني قُبض عليه.',
    ),
    Phrase(
      'Er behauptet, die Tür sei offen gewesen.',
      'يزعم أنّ الباب كان مفتوحاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Zeuge sagt, er ___ das Auto genau gesehen.',
      translation: 'يقول الشاهد إنّه رأى السيارة بوضوح.',
      answer: 'habe',
      distractors: ['sei', 'werde'],
      explanation: 'الفعل [[sehen]] مع [[haben]]: [[er habe gesehen]].',
    ),
    FillBlankExercise(
      sentence: 'Sie sagt, sie ___ sofort nach Hause gefahren.',
      translation: 'تقول إنّها عادت إلى البيت فوراً.',
      answer: 'sei',
      distractors: ['habe', 'werde'],
      explanation: 'فعل حركة مع [[sein]]: [[sie sei gefahren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Er sagt: „Ich schlief.“',
      answer: 'Er sagt, er habe geschlafen.',
      distractors: ['Er sagt, er schlafe.', 'Er sagt, er sei geschlafen.'],
      optionsAreGerman: true,
      explanation: 'الكلام المباشر في الماضي: [[habe]] + Partizip II.',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, das Geld sei gestohlen worden.',
      translation: 'يقول إنّ المال سُرق.',
      explanation:
          'في Passiv: [[sei]] في المكان الثاني، ثم [[gestohlen worden]] في '
          'الآخر.',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى كلام منقول: [[„Ich habe geschlafen.“ → Sie sagt, sie '
          '___ geschlafen.]]',
      answer: 'habe',
      explanation: 'Konjunktiv I من [[haben]] مع [[sie]] (مفرد): [[habe]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Mann sagt, er ___ das Geld gefunden.',
      translation: 'يقول الرجل إنّه وجد المال.',
      answer: 'habe',
      distractors: ['sei', 'werde'],
      topic: 'haben',
    ),
    FillBlankExercise(
      sentence: 'Die Zeugin sagt, der Täter ___ schnell weggelaufen.',
      translation: 'تقول الشاهدة إنّ الجاني هرب بسرعة.',
      answer: 'sei',
      distractors: ['habe', 'werde'],
      topic: 'sein',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Sie sagt: „Ich war krank.“',
      answer: 'Sie sagt, sie sei krank gewesen.',
      distractors: [
        'Sie sagt, sie sei krank.',
        'Sie sagt, sie habe krank gewesen.',
      ],
      optionsAreGerman: true,
      topic: 'tense',
    ),
    FillBlankExercise(
      sentence: 'Er sagt, er sei auf der Straße geschlagen ___.',
      translation: 'يقول إنّه تعرّض للضرب في الشارع.',
      answer: 'worden',
      distractors: ['geworden', 'werden'],
      topic: 'passive',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, er habe nichts gehört.',
      translation: 'يقول إنّه لم يسمع شيئاً.',
      topic: 'haben',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Frau sagt, sie ___ die Polizei gerufen.',
      translation: 'تقول المرأة إنّها اتّصلت بالشرطة.',
      answer: 'habe',
      distractors: ['sei', 'werde'],
      topic: 'haben',
      explanation: '[[rufen]] مع [[haben]]: [[sie habe gerufen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Er sagt, er ___ den Brief gestern geschrieben.]] (haben)',
      answer: 'habe',
      topic: 'haben',
      explanation: 'مع [[er]]: [[habe]].',
    ),
    WordOrderExercise(
      sentence: 'Sie sagt, sie habe alles vergessen.',
      translation: 'تقول إنّها نسيت كل شيء.',
      topic: 'haben',
      explanation: '[[habe]] في المكان الثاني، وPartizip II في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er sagt, er habe lange gewartet.',
      distractors: [
        'Er sagt, er sei lange gewartet.',
        'Er sagt, er habe lange warten.',
      ],
      optionsAreGerman: true,
      topic: 'haben',
      explanation: '[[warten]] مع [[haben]]، ثم Partizip II: [[gewartet]].',
    ),
    FillBlankExercise(
      sentence: 'Tom sagt, der Zug ___ pünktlich angekommen.',
      translation: 'يقول توم إنّ القطار وصل في موعده.',
      answer: 'sei',
      distractors: ['habe', 'werde'],
      topic: 'sein',
      explanation: '[[ankommen]] مع [[sein]]: [[sei angekommen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie sagt, sie ___ im Büro geblieben.]] (sein)',
      answer: 'sei',
      topic: 'sein',
      explanation: '[[bleiben]] مع [[sein]]: [[sie sei geblieben]].',
    ),
    FillBlankExercise(
      sentence: 'Der Lehrer sagt, die Kinder ___ schon gegangen.',
      translation: 'يقول المعلّم إنّ الأطفال ذهبوا.',
      answer: 'seien',
      distractors: ['sei', 'haben'],
      topic: 'sein',
      explanation: 'الفاعل جمع: [[seien gegangen]].',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, dass sie gestern gekommen sei.',
      translation: 'يقول إنّها جاءت أمس.',
      topic: 'sein',
      explanation: 'مع [[dass]] يأتي الفعل المصرَّف [[sei]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا قال الرجل مباشرة؟',
      german: 'Er sagt, er habe Hunger gehabt.',
      answer: '„Ich hatte Hunger.“',
      distractors: ['„Ich habe Hunger.“', '„Ich werde Hunger haben.“'],
      optionsAreGerman: true,
      topic: 'tense',
      explanation: '[[habe … gehabt]] ماضٍ، أي [[hatte]] في الكلام المباشر.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Er sagt: „Ich ging nach Hause.“',
      answer: 'Er sagt, er sei nach Hause gegangen.',
      distractors: [
        'Er sagt, er gehe nach Hause.',
        'Er sagt, er habe nach Hause gegangen.',
      ],
      optionsAreGerman: true,
      topic: 'tense',
      explanation: 'الماضي مع فعل حركة: [[sei gegangen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كم صيغة للماضي في الكلام المنقول؟',
      answer: 'واحدة',
      distractors: ['اثنتان', 'ثلاث'],
      topic: 'tense',
      explanation: 'الأزمنة الثلاثة في الكلام المباشر تصير صيغة واحدة.',
    ),
    FillBlankExercise(
      sentence: '„Ich hatte Glück.“ → Er sagt, er habe Glück ___.',
      translation: '«كنت محظوظاً». ← يقول إنّه كان محظوظاً.',
      answer: 'gehabt',
      distractors: ['haben', 'hatte'],
      topic: 'tense',
      explanation: 'الماضي: [[habe]] + Partizip II من [[haben]]: [[gehabt]].',
    ),
    FillBlankExercise(
      sentence: 'Sie sagt, ihr Auto ___ repariert worden.',
      translation: 'تقول إنّ سيارتها أُصلحت.',
      answer: 'sei',
      distractors: ['habe', 'werde'],
      topic: 'passive',
      explanation: 'Passiv في الماضي: [[sei … worden]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Mann sagt, er sei gestern verhaftet ___.]] (Passiv)',
      answer: 'worden',
      topic: 'passive',
      explanation: 'في Passiv نستعمل [[worden]] بلا [[ge-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie sagt, sie sei nicht gefragt worden.',
      answer: 'Niemand hat sie gefragt.',
      distractors: ['Sie hat niemanden gefragt.', 'Sie wird bald gefragt.'],
      optionsAreGerman: true,
      topic: 'passive',
      explanation: 'Passiv: لم يسألها أحد.',
    ),
  ],
  words: b2KonjunktivOnePastWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_modal_verbs_1.dart';

const a1ModalVerbs1 = Lesson(
  id: 'a1-16-modal-verbs-1',
  levelCode: 'A1',
  titleArabic: 'الأفعال المساعدة (1): können، wollen، möchten',
  titleGerman: 'Modalverben 1',
  sections: [
    ExplanationSection(
      title: 'فعلان في الجملة',
      body:
          'الفعل المساعد يأتي مصرَّفاً في المكان الثاني، والفعل الأصلي يأتي '
          'في المصدر في آخر الجملة:\n'
          '[[Ich | kann | gut | schwimmen.]]\n'
          '[[Wir | wollen | am Samstag | Fußball spielen.]]',
    ),
    ExplanationSection(
      title: 'التصريف',
      body: 'مع [[ich]] و[[er/sie/es]] لا توجد نهاية، ويتغيّر حرف العلّة في المفرد:',
      phrases: [
        Phrase('ich kann · du kannst · er kann', 'أستطيع · تستطيع · يستطيع'),
        Phrase(
          'wir können · ihr könnt · sie können',
          'نستطيع · تستطيعون · يستطيعون',
        ),
        Phrase('ich will · du willst · er will', 'أريد · تريد · يريد'),
        Phrase('wir wollen · ihr wollt · sie wollen', 'نريد · تريدون · يريدون'),
        Phrase('ich möchte · du möchtest · er möchte', 'أودّ · تودّ · يودّ'),
        Phrase(
          'wir möchten · ihr möchtet · sie möchten',
          'نودّ · تودّون · يودّون',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المعنى',
      body:
          '[[können]]: القدرة أو الإمكان: [[Ich kann Gitarre spielen.]]\n'
          '[[wollen]]: الإرادة والنيّة القويّة: [[Ich will Deutsch lernen.]]\n'
          '[[möchten]]: الرغبة المهذّبة: [[Ich möchte etwas trinken.]]\n'
          'و[[möchten]] يأتي أيضاً مع اسم وحده: [[Ich möchte einen Tee.]]',
    ),
  ],
  examples: [
    Phrase('Kannst du Auto fahren?', 'هل تستطيع قيادة السيارة؟'),
    Phrase(
      'Ich kann ein bisschen Klavier spielen.',
      'أستطيع العزف على البيانو قليلاً.',
    ),
    Phrase(
      'Er will nächstes Jahr in Berlin studieren.',
      'يريد أن يدرس في برلين السنة القادمة.',
    ),
    Phrase('Möchtest du einen Kaffee?', 'هل تودّ قهوة؟'),
    Phrase('Wir können heute nicht kommen.', 'لا نستطيع المجيء اليوم.'),
    Phrase('Sie möchte zeichnen lernen.', 'تودّ أن تتعلّم الرسم.'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich kann gut schwimmen.',
      distractors: ['Ich kann schwimmen gut.', 'Ich schwimmen kann gut.'],
      optionsAreGerman: true,
      explanation:
          'الفعل المساعد [[kann]] ثانياً، والمصدر [[schwimmen]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'Er ___ sehr gut zeichnen.',
      translation: 'يستطيع الرسم جيداً جداً.',
      answer: 'kann',
      distractors: ['kannt', 'könnt'],
      explanation: 'مع [[er]] لا نهاية: [[er kann]].',
    ),
    FillBlankExercise(
      sentence: '___ du ein Stück Kuchen?',
      translation: 'هل تودّ قطعة كعك؟',
      answer: 'Möchtest',
      distractors: ['Möchte', 'Möchtet'],
      explanation: 'مع [[du]]: [[möchtest]]. و[[möchten]] يأتي مع اسم وحده للطلب المهذّب.',
    ),
    WordOrderExercise(
      sentence: 'Wir wollen am Sonntag wandern.',
      translation: 'نريد أن نتنزّه في الجبال يوم الأحد.',
      explanation: '[[wollen]] ثانياً، و[[wandern]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تطلب بأدب في المقهى. ماذا تقول؟',
      answer: 'Ich möchte einen Tee, bitte.',
      distractors: ['Ich will einen Tee!', 'Ich kann einen Tee.'],
      optionsAreGerman: true,
      explanation:
          '[[möchten]] للطلب المهذّب. [[wollen]] قويّة وقد تبدو غير مهذّبة.',
    ),
  ],
  quiz: [
    WordOrderExercise(
      sentence: 'Kannst du das bitte übersetzen?',
      translation: 'هل تستطيع ترجمة هذا من فضلك؟',
      topic: 'position',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie will Ärztin werden.',
      distractors: ['Sie will werden Ärztin.', 'Sie werden will Ärztin.'],
      optionsAreGerman: true,
      topic: 'position',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ gut Deutsch sprechen.',
      translation: 'أنتم تستطيعون التكلّم بالألمانية جيداً.',
      answer: 'könnt',
      distractors: ['kann', 'können'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ nächstes Jahr nach Kanada.',
      translation: 'أريد السفر إلى كندا السنة القادمة.',
      answer: 'will',
      distractors: ['wille', 'willst'],
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Ich kann leider nicht kommen.',
      answer: 'للأسف لا أستطيع المجيء.',
      distractors: ['للأسف لا أريد المجيء.', 'للأسف لا أودّ المجيء.'],
      topic: 'meaning',
    ),
  ],
  support: [
    // ── مكان الفعلين ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir möchten heute Pizza essen.',
      distractors: [
        'Wir möchten essen heute Pizza.',
        'Wir essen möchten heute Pizza.',
      ],
      optionsAreGerman: true,
      topic: 'position',
      explanation: '[[möchten]] ثانياً، والمصدر [[essen]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Ich kann ein bisschen Gitarre spielen.',
      translation: 'أستطيع العزف على الغيتار قليلاً.',
      topic: 'position',
      explanation: '[[kann]] ثانياً، و[[spielen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Morgen will ich früh ___.',
      translation: 'غداً أريد أن أنهض مبكّراً.',
      answer: 'aufstehen',
      distractors: ['stehe auf', 'aufstehe'],
      topic: 'position',
      explanation: 'بعد الفعل المساعد يأتي المصدر كاملاً في الآخر، والفعل المنفصل لا ينفصل: [[aufstehen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي المصدر في جملة فيها فعل مساعد؟',
      answer: 'في آخر الجملة',
      distractors: ['في المكان الثاني', 'في أوّل الجملة'],
      topic: 'position',
      explanation: 'الفعل المساعد في المكان الثاني، والمصدر في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل بالمصدر: [[Kannst du Auto ___?]] (يقود)',
      answer: 'fahren',
      topic: 'position',
      explanation: '[[Auto fahren]] = يقود السيارة، والمصدر في الآخر.',
    ),
    // ── التصريف ──
    FillBlankExercise(
      sentence: 'Du ___ gut singen.',
      translation: 'أنت تستطيع الغناء جيداً.',
      answer: 'kannst',
      distractors: ['kann', 'könnst'],
      topic: 'forms',
      explanation: '[[können]] مع [[du]]: [[kannst]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ einen Kaffee.',
      translation: 'هي تودّ قهوة.',
      answer: 'möchte',
      distractors: ['möchtet', 'möchtest'],
      topic: 'forms',
      explanation: '[[möchten]] مع [[sie]] (هي): [[möchte]] بلا [[-t]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[wir]] + [[wollen]]',
      answer: 'wir wollen',
      distractors: ['wir will', 'wir wollt'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation: 'في الجمع يعود حرف العلّة الأصلي: [[wir wollen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اختر الصيغة الصحيحة: [[er]] + [[können]]',
      answer: 'er kann',
      distractors: ['er kannt', 'er könnt'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation: 'مع [[er]] لا نهاية: [[er kann]].',
    ),
    TypingExercise(
      prompt: 'اكتب [[wollen]] مع [[du]]',
      answer: 'willst',
      topic: 'forms',
      explanation: '[[du willst]]: حرف العلّة [[i]] في المفرد.',
    ),
    // ── المعنى ──
    FillBlankExercise(
      sentence: 'Ich ___ nicht schwimmen. Ich habe es nie gelernt.',
      translation: 'لا أستطيع السباحة. لم أتعلّمها أبداً.',
      answer: 'kann',
      distractors: ['will', 'möchte'],
      topic: 'meaning',
      explanation: 'الحديث عن القدرة: [[können]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[wollen]]؟',
      answer: 'يريد',
      distractors: ['يستطيع', 'يجب'],
      topic: 'meaning',
      explanation: '[[wollen]] = يريد (نيّة قويّة).',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Möchten Sie etwas trinken?',
      answer: 'هل تودّ أن تشرب شيئاً؟',
      distractors: ['هل تستطيع أن تشرب شيئاً؟', 'هل يجب أن تشرب شيئاً؟'],
      topic: 'meaning',
      explanation: '[[möchten]] للعرض أو الطلب المهذّب.',
    ),
    FillBlankExercise(
      sentence: 'Hier ___ man gut essen. Das Restaurant ist super.',
      translation: 'هنا يمكن أن تأكل جيداً. المطعم ممتاز.',
      answer: 'kann',
      distractors: ['will', 'möchte'],
      topic: 'meaning',
      explanation: '[[können]] للإمكان أيضاً: [[Hier kann man …]]',
    ),
    WordOrderExercise(
      sentence: 'Ich will jetzt nicht schlafen.',
      translation: 'لا أريد أن أنام الآن.',
      topic: 'meaning',
      explanation: '[[will]] = أريد، و[[schlafen]] في الآخر.',
    ),
  ],
  words: a1ModalVerbs1Words,
);

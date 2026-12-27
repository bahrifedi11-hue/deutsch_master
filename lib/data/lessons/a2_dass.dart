import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_dass.dart';

const a2Dass = Lesson(
  id: 'a2-19-dass',
  levelCode: 'A2',
  title: 'الرأي: dass',
  titleGerman: 'Nebensätze mit dass',
  sections: [
    ExplanationSection(
      title: 'dass بعد أفعال الرأي',
      body:
          'بعد [[glauben، denken، finden، meinen، wissen، hoffen، sagen]] '
          'نستعمل [[dass]] (أنّ):\n'
          '[[Ich finde, dass wir mehr Energie sparen müssen.]]\n'
          'وكذلك بعد [[Es ist wichtig, …]] و[[Ich bin sicher, …]].',
    ),
    ExplanationSection(
      title: 'الفعل في الآخر',
      body: 'مثل [[weil]]: الفعل المصرَّف في آخر جملة [[dass]]:',
      phrases: [
        Phrase(
          'Ich glaube, dass Plastik gefährlich ist.',
          'أظنّ أنّ البلاستيك خطير.',
        ),
        Phrase(
          'Es ist wichtig, dass wir den Müll trennen.',
          'من المهمّ أن نفرز النفايات.',
        ),
        Phrase(
          'Ich hoffe, dass du morgen kommen kannst.',
          'أتمنّى أن تستطيع المجيء غداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفعل المنفصل يتّصل',
      body:
          '[[Er wirft den Müll weg.]] ← [[…, dass er den Müll wegwirft.]]\n'
          '[[Sie macht das Licht aus.]] ← [[…, dass sie das Licht ausmacht.]]',
    ),
  ],
  examples: [
    Phrase(
      'Ich denke, dass das Fahrrad umweltfreundlich ist.',
      'أعتقد أنّ الدرّاجة صديقة للبيئة.',
    ),
    Phrase(
      'Wir wissen, dass der Klimawandel ein Problem ist.',
      'نعرف أنّ التغيّر المناخي مشكلة.',
    ),
    Phrase(
      'Es ist wichtig, dass man Strom spart.',
      'من المهمّ توفير الكهرباء.',
    ),
    Phrase(
      'Meine Nachbarin sagt, dass ich den Müll falsch trenne.',
      'جارتي تقول إنّي أفرز النفايات بشكل خاطئ.',
    ),
    Phrase(
      'Ich hoffe, dass weniger Leute Plastik wegwerfen.',
      'أتمنّى أن يرمي عدد أقلّ من الناس البلاستيك.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich glaube, dass Plastik schlecht für das Meer ___.',
      translation: 'أظنّ أنّ البلاستيك سيّئ للبحر.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      explanation: 'في جملة [[dass]] الفعل المصرَّف في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich finde, dass wir Strom sparen müssen.',
      distractors: [
        'Ich finde, dass wir müssen Strom sparen.',
        'Ich finde, dass müssen wir Strom sparen.',
      ],
      optionsAreGerman: true,
      explanation: 'الفعل المساعد [[müssen]] في الآخر بعد المصدر.',
    ),
    FillBlankExercise(
      sentence: 'Es ist wichtig, ___ wir den Müll trennen.',
      translation: 'من المهمّ أن نفرز النفايات.',
      answer: 'dass',
      distractors: ['weil', 'deshalb'],
      explanation: 'بعد [[Es ist wichtig, …]] نستعمل [[dass]].',
    ),
    WordOrderExercise(
      sentence: 'Ich hoffe, dass du bald kommst.',
      translation: 'أتمنّى أن تأتي قريباً.',
      explanation: '[[dass du bald kommst]]: الفعل في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er sagt, dass er die Flaschen ___.]] (wegwerfen)',
      answer: 'wegwirft',
      explanation: 'الفعل المنفصل يتّصل في الآخر: [[wegwirft]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich weiß, dass du recht ___.',
      translation: 'أعرف أنّك على حقّ.',
      answer: 'hast',
      distractors: ['hat', 'bist'],
      topic: 'dass-order',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie meint, dass das Auto zu viel Energie braucht.',
      distractors: [
        'Sie meint, dass das Auto braucht zu viel Energie.',
        'Sie meint, dass braucht das Auto zu viel Energie.',
      ],
      optionsAreGerman: true,
      topic: 'dass-order',
    ),
    FillBlankExercise(
      sentence: 'Wir hoffen, dass die Stadt mehr Radwege ___.',
      translation: 'نأمل أن تبني المدينة مزيداً من مسارات الدرّاجات.',
      answer: 'baut',
      distractors: ['bauen', 'gebaut'],
      topic: 'dass-order',
    ),
    FillBlankExercise(
      sentence: 'Ich bin sicher, dass er das Licht ___.',
      translation: 'أنا متأكّد أنّه يطفئ الضوء.',
      answer: 'ausmacht',
      distractors: ['macht aus', 'ausmachen'],
      topic: 'separable',
    ),
    WordOrderExercise(
      sentence: 'Ich finde, dass man weniger wegwerfen sollte.',
      translation: 'أرى أنّه يجب أن نرمي أقلّ.',
      topic: 'dass-order',
    ),
  ],
  support: [
    // ── ترتيب dass ──
    FillBlankExercise(
      sentence: 'Ich denke, dass Mülltrennung wichtig ___.',
      translation: 'أعتقد أنّ فرز النفايات مهمّ.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'dass-order',
      explanation: 'الفعل [[ist]] في آخر جملة [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بعد أيّ فعل نستعمل [[dass]] غالباً؟',
      answer: 'بعد أفعال الرأي مثل [[glauben]] و[[finden]]',
      distractors: ['بعد [[Warum?]]', 'بعد [[deshalb]]'],
      topic: 'dass-order',
      explanation:
          '[[dass]] تأتي بعد أفعال الرأي والمعرفة، لأنّ الجملة بعدها هي مضمون '
          'الرأي: [[Ich glaube, dass …]]، [[Ich finde, dass …]].',
    ),
    FillBlankExercise(
      sentence: 'Er sagt, dass er kein Auto ___.',
      translation: 'يقول إنّه ليست لديه سيّارة.',
      answer: 'hat',
      distractors: ['habe', 'ist'],
      topic: 'dass-order',
      explanation: 'الفعل [[hat]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Es ist schade, dass so viele Leute Plastik ___.]] '
          '(kaufen)',
      answer: 'kaufen',
      topic: 'dass-order',
      explanation: 'الفاعل جمع: [[viele Leute kaufen]]، في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Ich glaube, dass er morgen kommt.',
      translation: 'أظنّ أنّه يأتي غداً.',
      topic: 'dass-order',
      explanation:
          'بعد [[dass]] جملة فرعية، فيذهب الفعل المصرَّف إلى آخرها: [[dass er '
          'morgen kommt]].',
    ),
    FillBlankExercise(
      sentence: 'Wir wissen, dass wir Energie sparen ___.',
      translation: 'نعرف أنّه يجب أن نوفّر الطاقة.',
      answer: 'müssen',
      distractors: ['muss', 'gemusst'],
      topic: 'dass-order',
      explanation: 'الفعل المساعد المصرَّف في الآخر: [[sparen müssen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es ist gut, dass du recycelst.',
      distractors: [
        'Es ist gut, dass recycelst du.',
        'Es ist gut, dass du recyceln.',
      ],
      optionsAreGerman: true,
      topic: 'dass-order',
      explanation:
          'بعد [[dass]] جملة فرعية، فيذهب الفعل المصرَّف إلى آخرها: [[dass du '
          'recycelst]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe gehört, dass es morgen regnen ___.',
      translation: 'سمعت أنّها ستمطر غداً.',
      answer: 'soll',
      distractors: ['sollen', 'sollst'],
      topic: 'dass-order',
      explanation: '[[es]] مع [[soll]]، في الآخر.',
    ),
    // ── الفعل المنفصل ──
    FillBlankExercise(
      sentence: 'Ich finde gut, dass du das Licht ___.',
      translation: 'أرى أنّه من الجيّد أنّك تطفئ الضوء.',
      answer: 'ausmachst',
      distractors: ['machst aus', 'ausmachen'],
      topic: 'separable',
      explanation: 'في جملة [[dass]] يتّصل الفعل المنفصل: [[ausmachst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er sagt, dass er den Müll rausbringt.',
      distractors: [
        'Er sagt, dass er bringt den Müll raus.',
        'Er sagt, dass er den Müll bringt raus.',
      ],
      optionsAreGerman: true,
      topic: 'separable',
      explanation: '[[rausbringen]] يتّصل في الآخر: [[rausbringt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich hoffe, dass der Zug pünktlich ___.]] (ankommen)',
      answer: 'ankommt',
      topic: 'separable',
      explanation:
          'في الجملة الفرعية بعد [[dass]] لا ينفصل [[ankommen]]، ويأتي كلمة '
          'واحدة في الآخر: [[dass der Zug ankommt]].',
    ),
    WordOrderExercise(
      sentence: 'Sie weiß, dass ihr Mann heute einkauft.',
      translation: 'تعرف أنّ زوجها يتسوّق اليوم.',
      topic: 'separable',
      explanation:
          'في الجملة الفرعية بعد [[dass]] لا ينفصل [[einkaufen]]، ويأتي كلمة '
          'واحدة في الآخر: [[einkauft]].',
    ),
    FillBlankExercise(
      sentence: 'Es ärgert mich, dass er so viel ___.',
      translation: 'يزعجني أنّه يرمي الكثير.',
      answer: 'wegwirft',
      distractors: ['wirft weg', 'wegwerfen'],
      topic: 'separable',
      explanation:
          'في الجملة الفرعية بعد [[dass]] لا ينفصل [[wegwerfen]]، ويأتي كلمة '
          'واحدة في الآخر: [[dass er … wegwirft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يحدث للفعل المنفصل في جملة [[dass]]؟',
      answer: 'يتّصل بالبادئة في آخر الجملة',
      distractors: ['يبقى منفصلاً', 'يأتي بعد [[dass]] مباشرة'],
      topic: 'separable',
      explanation: '[[Er kauft ein.]] ← [[…, dass er einkauft.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich glaube, dass der Kurs um neun ___.',
      translation: 'أظنّ أنّ الدورة تبدأ في التاسعة.',
      answer: 'anfängt',
      distractors: ['fängt an', 'anfangen'],
      topic: 'separable',
      explanation:
          'في الجملة الفرعية بعد [[dass]] لا ينفصل [[anfangen]]، ويأتي كلمة '
          'واحدة في الآخر: [[dass der Kurs … anfängt]].',
    ),
  ],
  words: a2DassWords,
);

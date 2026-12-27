import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_argumentative_text.dart';

const c1ArgumentativeText = Lesson(
  id: 'c1-51-argumentative-text',
  levelCode: 'C1',
  title: 'المقال الحجاجي المتقدّم',
  titleGerman: 'Der argumentative Aufsatz',
  sections: [
    ExplanationSection(
      title: 'البناء',
      body:
          'الأطروحة ← الحجج (من الأضعف إلى الأقوى) ← حجّة الخصم والردّ '
          'عليها ← موقف مفصّل:',
      phrases: [
        Phrase(
          'Mehr Kameras bedeuten nicht automatisch mehr Sicherheit.',
          'كاميرات أكثر لا تعني تلقائياً أمناً أكثر. (أطروحة)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الردّ على الخصم',
      body: 'نعرض حجّته بإنصاف، ثم نردّ:',
      phrases: [
        Phrase(
          'Befürworter verweisen auf aufgeklärte Taten. Dem ist '
              'entgegenzuhalten, dass viele Taten ohne Kamera geklärt werden.',
          'يشير المؤيّدون إلى جرائم كُشفت. ويُردّ على ذلك بأنّ جرائم كثيرة '
              'تُكشف بلا كاميرا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الانتقال',
      body:
          '[[nicht zuletzt]] وأخيراً لا آخراً · [[es liegt nahe, … zu …]] '
          'من المنطقي أن · [[hinzu kommt, dass]] يُضاف إلى ذلك أنّ:',
      phrases: [
        Phrase(
          'Hinzu kommt, dass die Anlagen teuer sind.',
          'يُضاف إلى ذلك أنّ الأجهزة غالية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'موقف مفصّل',
      body: 'لا «نعم» مطلقة ولا «لا» مطلقة، وبلا تكرار [[ich finde]]:',
      phrases: [
        Phrase(
          'Kameras sind dort sinnvoll, wo eine konkrete Gefahr besteht.',
          'الكاميرات معقولة حيث يوجد خطر محدّد.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Es liegt nahe, zuerst nach den Ursachen zu fragen.',
      'من المنطقي أن نسأل أولاً عن الأسباب.',
    ),
    Phrase(
      'Nicht zuletzt spielt das Vertrauen der Bürger eine Rolle.',
      'وأخيراً لا آخراً لثقة المواطنين دور.',
    ),
    Phrase(
      'Zugegeben, manche fühlen sich dadurch sicherer.',
      'صحيح أنّ بعض الناس يشعرون بأمان أكثر.',
    ),
    Phrase(
      'Die Freiheit des einen endet, wo die des anderen beginnt.',
      'تنتهي حرّية المرء حيث تبدأ حرّية غيره.',
    ),
    Phrase(
      'Entscheidend ist letztlich das richtige Maß.',
      'الحاسم في النهاية هو الحدّ المناسب.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Dem ist ___, dass auch Kameras Fehler machen.',
      translation: 'يُردّ على ذلك بأنّ الكاميرات تخطئ أيضاً.',
      answer: 'entgegenzuhalten',
      distractors: ['entgegenhalten', 'entgegengehalten'],
      explanation: 'القالب: [[dem ist entgegenzuhalten, dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ترتيب المقال الأفضل؟',
      answer: 'أطروحة، حجج، ردّ على الخصم، موقف',
      distractors: ['موقف، نكتة، أطروحة، حجج', 'حجّة الخصم فقط'],
      explanation: 'نقود القارئ خطوة خطوة إلى الموقف.',
    ),
    FillBlankExercise(
      sentence: 'Es liegt ___, die Bürger selbst zu fragen.',
      translation: 'من المنطقي أن نسأل المواطنين أنفسهم.',
      answer: 'nahe',
      distractors: ['nahezu', 'fern'],
      explanation: '[[es liegt nahe]] = من المنطقي.',
    ),
    WordOrderExercise(
      sentence: 'Hinzu kommt, dass die Technik teuer ist.',
      translation: 'يُضاف إلى ذلك أنّ التقنية غالية.',
      explanation: '[[hinzu kommt, dass]] تضيف حجّة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Nicht ___ geht es um Vertrauen.]] (وأخيراً '
          'لا آخراً)',
      answer: 'zuletzt',
      explanation: '[[nicht zuletzt]] تقدّم حجّة مهمّة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Es liegt nahe, die Regeln ___ prüfen.',
      translation: 'من المنطقي أن نراجع القواعد.',
      answer: 'zu',
      distractors: ['um', 'dass'],
      topic: 'trans',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تردّ على حجّة الخصم؟',
      answer: 'Dem ist entgegenzuhalten, dass die Kosten steigen.',
      distractors: [
        'Hinzu kommt, dass die Kosten steigen.',
        'Zum Beispiel steigen die Kosten.',
      ],
      optionsAreGerman: true,
      topic: 'counter',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصلح أطروحة؟',
      answer: 'Mehr Kontrolle schafft nicht mehr Vertrauen.',
      distractors: [
        'Was ist eigentlich Kontrolle?',
        'Gestern war ich im Rathaus.',
      ],
      optionsAreGerman: true,
      topic: 'structure',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ موقف مفصّل؟',
      answer: 'Kontrollen sind nur bei konkreter Gefahr sinnvoll.',
      distractors: [
        'Kontrollen sind immer gut.',
        'Kontrollen sind immer schlecht.',
      ],
      optionsAreGerman: true,
      topic: 'position',
    ),
    WordOrderExercise(
      sentence: 'Nicht zuletzt spielt auch das Geld eine Rolle.',
      translation: 'وأخيراً لا آخراً للمال دور أيضاً.',
      topic: 'trans',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الأطروحة؟',
      answer: 'الرأي الذي يدافع عنه النصّ',
      distractors: ['مثال من الحياة', 'قائمة المراجع'],
      topic: 'structure',
      explanation: 'جملة واحدة واضحة في البداية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نضع أقوى حجّة عادةً؟',
      answer: 'في آخر الحجج',
      distractors: ['في العنوان', 'لا نذكرها'],
      topic: 'structure',
      explanation: 'ما يُقرأ أخيراً يبقى في الذاكرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي لا يصلح حجّة؟',
      answer: 'Das war schon immer so.',
      distractors: [
        'Das senkt die Kosten um 20 Prozent.',
        'Das zeigen drei Studien.',
      ],
      optionsAreGerman: true,
      topic: 'structure',
      explanation: '«كان هكذا دائماً» عادة لا دليل.',
    ),
    FillBlankExercise(
      sentence: '___ kommt, dass viele die Regeln nicht kennen.',
      translation: 'يُضاف إلى ذلك أنّ كثيرين لا يعرفون القواعد.',
      answer: 'Hinzu',
      distractors: ['Dazwischen', 'Vorbei'],
      topic: 'trans',
      explanation: '[[hinzu kommt, dass]] = يُضاف إلى ذلك.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Es liegt ___, zuerst mit den Nachbarn zu '
          'reden.]] (من المنطقي)',
      answer: 'nahe',
      topic: 'trans',
      explanation: '[[naheliegen]]: منطقي وقريب إلى الذهن.',
    ),
    WordOrderExercise(
      sentence: 'Es liegt nahe, nach den Gründen zu fragen.',
      translation: 'من المنطقي أن نسأل عن الأسباب.',
      topic: 'trans',
      explanation: 'بعد [[es liegt nahe]] يأتي [[zu]] + المصدر.',
    ),
    FillBlankExercise(
      sentence: '___ ist entgegenzuhalten, dass nicht alle ein Handy haben.',
      translation: 'يُردّ على ذلك بأنّ الجميع لا يملكون هاتفاً.',
      answer: 'Dem',
      distractors: ['Das', 'Den'],
      topic: 'counter',
      explanation:
          'المعنى نفسه: [[jemandem etwas entgegenhalten]]: Dativ [[dem]].',
    ),
    FillBlankExercise(
      sentence: '___, der Plan ist teuer. Aber er rettet Leben.',
      translation: 'صحيح أنّ الخطّة مكلفة. لكنّها تنقذ أرواحاً.',
      answer: 'Zugegeben',
      distractors: ['Vorausgesetzt', 'Beispielsweise'],
      topic: 'counter',
      explanation: 'نعترف بنقطة ثم نردّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نعرض حجّة الخصم؟',
      answer: 'بإنصاف وبلا سخرية',
      distractors: ['بشكل خاطئ ليسهل الردّ', 'لا نذكرها أبداً'],
      topic: 'counter',
      explanation: 'الردّ المنصف أقوى إقناعاً.',
    ),
    WordOrderExercise(
      sentence: 'Befürworter verweisen auf die niedrigen Kosten.',
      translation: 'يشير المؤيّدون إلى التكاليف المنخفضة.',
      topic: 'counter',
      explanation: 'المعنى نفسه: [[verweisen auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نستبدل [[Ich finde]]؟',
      german: 'Ich finde, das Gesetz ist zu streng.',
      answer: 'Vieles spricht dafür, dass das Gesetz zu streng ist.',
      distractors: [
        'Ich finde halt, es ist zu streng.',
        'Meiner Oma ist es zu streng.',
      ],
      optionsAreGerman: true,
      topic: 'position',
      explanation: 'أسلوب موضوعي بلا تكرار «أنا».',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تفصّل الموقف؟',
      answer: 'Das gilt allerdings nur für große Städte.',
      distractors: ['Das gilt immer und überall.', 'Punkt, Ende.'],
      optionsAreGerman: true,
      topic: 'position',
      explanation: 'نحدّد أين يصحّ الرأي.',
    ),
    FillBlankExercise(
      sentence: 'Entscheidend ist ___, ob die Maßnahme wirkt.',
      translation: 'الحاسم في النهاية هل الإجراء فعّال.',
      answer: 'letztlich',
      distractors: ['kürzlich', 'neulich'],
      topic: 'position',
      explanation: '[[letztlich]] = في النهاية.',
    ),
    WordOrderExercise(
      sentence: 'Kameras sind nur an gefährlichen Orten sinnvoll.',
      translation: 'الكاميرات معقولة في الأماكن الخطيرة فقط.',
      topic: 'position',
      explanation: 'موقف محدّد بشرط.',
    ),
    FillBlankExercise(
      sentence: 'Nicht ___ ist auch die Umwelt betroffen.',
      translation: 'وأخيراً لا آخراً تتأثّر البيئة أيضاً.',
      answer: 'zuletzt',
      distractors: ['zuerst', 'endlich'],
      topic: 'trans',
      explanation:
          '[[zuletzt]] تعني «في الآخر»، ونفيها يقول: آخر ما نذكره، لكنّه مهمّ '
          'أيضاً: [[nicht zuletzt]].',
    ),
  ],
  words: c1ArgumentativeTextWords,
);

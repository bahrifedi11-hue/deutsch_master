import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_particles_advanced.dart';

const c1ParticlesAdvanced = Lesson(
  id: 'c1-34-particles-advanced',
  levelCode: 'C1',
  title: 'كلمات صغيرة مجتمعة: doch mal و ja wohl',
  titleGerman: 'Kombinierte Modalpartikeln',
  sections: [
    ExplanationSection(
      title: 'تجتمع بترتيب ثابت',
      body:
          '[[doch mal]] يخفّف الطلب · [[ja wohl]] يعبّر عن الاستنكار · '
          '[[denn wohl]] في سؤال فيه حيرة · [[doch wohl nicht]] أرجو ألّا '
          'يكون:',
      phrases: [
        Phrase('Komm doch mal vorbei!', 'مرّ بنا في وقت ما!'),
        Phrase('Das ist ja wohl ein Witz!', 'لا بدّ أنّ هذه نكتة!'),
        Phrase(
          'Du willst doch wohl nicht schon gehen?',
          'لا تقل إنّك ذاهب الآن!',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ruhig و bloß و schon',
      body:
          '[[ruhig (mal)]] إذن لطيف · [[bloß (nicht)]] تحذير قويّ · '
          '[[schon]] طمأنة:',
      phrases: [
        Phrase('Du kannst ruhig mal fragen.', 'اسأل، لا تتردّد.'),
        Phrase('Vergiss bloß nicht den Schlüssel!', 'إيّاك أن تنسى المفتاح!'),
        Phrase('Das wird schon klappen.', 'ستنجح الأمور، لا تقلق.'),
      ],
    ),
    ExplanationSection(
      title: 'etwa في السؤال',
      body: 'يعبّر عن دهشة أو عتاب، ونتوقّع الجواب «لا»:',
      phrases: [
        Phrase('Hast du etwa alles gegessen?', 'لا تقل إنّك أكلت كل شيء!'),
      ],
    ),
    ExplanationSection(
      title: 'نترجم النبرة لا الكلمة',
      body:
          'الكلمة الصغيرة لا تتأكّد بالصوت ولا تقف في أول الجملة. نسأل: '
          'ماذا يشعر المتكلّم؟',
      phrases: [
        Phrase('Was machst du denn da?', 'ماذا تفعل هناك؟ (باهتمام أو دهشة)'),
      ],
    ),
  ],
  examples: [
    Phrase('Setz dich doch mal hin!', 'اجلس قليلاً!'),
    Phrase('Sag das bloß nicht deiner Mutter!', 'إيّاك أن تقول هذا لأمّك!'),
    Phrase('Er wird schon noch kommen.', 'سيأتي، لا تقلق.'),
    Phrase('Wo ist denn wohl meine Brille?', 'أين يا ترى نظّارتي؟'),
    Phrase(
      'Das kann doch wohl nicht wahr sein!',
      'لا يمكن أن يكون هذا صحيحاً!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ruf ___ mal an, wenn du Zeit hast!',
      translation: 'اتّصل في وقت ما إن كان عندك وقت!',
      answer: 'doch',
      distractors: ['etwa', 'denn'],
      explanation: 'طلب لطيف: [[doch mal]].',
    ),
    FillBlankExercise(
      sentence: 'Fass das ___ nicht an, es ist heiß!',
      translation: 'إيّاك أن تلمس هذا، إنّه ساخن!',
      answer: 'bloß',
      distractors: ['ruhig', 'etwa'],
      explanation: 'تحذير قويّ: [[bloß nicht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يشعر المتكلّم؟',
      german: 'Das ist ja wohl die Höhe!',
      answer: 'غضب واستنكار',
      distractors: ['طمأنينة', 'فضول'],
      explanation: '[[ja wohl]] = لا يُعقل هذا!',
    ),
    WordOrderExercise(
      sentence: 'Du kannst ruhig mal früher gehen.',
      translation: 'يمكنك أن تذهب أبكر، لا مشكلة.',
      explanation: '[[ruhig mal]] بعد الفعل: إذن لطيف.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة صغيرة: [[Mach dir keine Sorgen, das wird ___ '
          'klappen.]] (طمأنة)',
      answer: 'schon',
      explanation: '[[schon]] تطمئن السامع.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Kommt ___ mal zum Essen! Wir freuen uns.',
      translation: 'تعالوا للأكل عندنا في وقت ما! يسرّنا ذلك.',
      answer: 'doch',
      distractors: ['etwa', 'wohl nicht'],
      topic: 'combi',
    ),
    FillBlankExercise(
      sentence: 'Hast du ___ mein Eis gegessen? Das glaube ich nicht!',
      translation: 'لا تقل إنّك أكلت مثلّجاتي! لا أصدّق ذلك!',
      answer: 'etwa',
      distractors: ['ruhig', 'doch mal'],
      topic: 'question',
    ),
    FillBlankExercise(
      sentence: 'Nimm ___ noch ein Stück, es ist genug da.',
      translation: 'خذ قطعة أخرى، لا تتردّد، يوجد ما يكفي.',
      answer: 'ruhig',
      distractors: ['bloß nicht', 'etwa'],
      topic: 'tone',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يشعر المتكلّم؟',
      german: 'Komm bloß nicht zu spät!',
      answer: 'تحذير',
      distractors: ['دعوة لطيفة', 'شكّ'],
      topic: 'warn',
    ),
    WordOrderExercise(
      sentence: 'Das kann doch wohl nicht wahr sein!',
      translation: 'لا يمكن أن يكون هذا صحيحاً!',
      topic: 'combi',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Schau doch mal aus dem Fenster!',
      distractors: [
        'Schau mal doch aus dem Fenster!',
        'Doch mal schau aus dem Fenster!',
      ],
      optionsAreGerman: true,
      topic: 'combi',
      explanation: 'الترتيب ثابت: [[doch]] قبل [[mal]].',
    ),
    FillBlankExercise(
      sentence: 'Du willst ___ wohl nicht allein fahren?',
      translation: 'لا تقل إنّك تريد السفر وحدك!',
      answer: 'doch',
      distractors: ['ruhig', 'mal'],
      topic: 'combi',
      explanation: '[[doch wohl nicht]] = أرجو ألّا يكون ذلك.',
    ),
    FillBlankExercise(
      sentence: 'Das ist ja ___ nicht dein Ernst!',
      translation: 'لا بدّ أنّك تمزح!',
      answer: 'wohl',
      distractors: ['etwa', 'ruhig'],
      topic: 'combi',
      explanation: '[[ja wohl]] للاستنكار.',
    ),
    WordOrderExercise(
      sentence: 'Hilf mir doch mal in der Küche!',
      translation: 'ساعدني قليلاً في المطبخ!',
      topic: 'combi',
      explanation: '[[doch mal]] بعد الضمير.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يشعر المتكلّم؟',
      german: 'Hast du etwa geraucht?',
      answer: 'دهشة وعتاب',
      distractors: ['فرح', 'طمأنينة'],
      topic: 'question',
      explanation: '[[etwa]]: نتمنّى أن يكون الجواب «لا».',
    ),
    FillBlankExercise(
      sentence: 'Was ist ___ hier passiert?',
      translation: 'ماذا حدث هنا؟ (بدهشة)',
      answer: 'denn',
      distractors: ['bloß nicht', 'ruhig'],
      topic: 'question',
      explanation: '[[denn]] تجعل السؤال أقرب وأدفأ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جواب نتوقّع؟',
      german: 'Bist du etwa krank?',
      answer: 'Nein',
      distractors: ['Ja', 'Vielleicht morgen'],
      optionsAreGerman: true,
      topic: 'question',
      explanation: 'مع [[etwa]] نتمنّى الجواب «لا».',
    ),
    FillBlankExercise(
      sentence: 'Keine Angst, du schaffst das ___!',
      translation: 'لا تخف، ستنجح!',
      answer: 'schon',
      distractors: ['etwa', 'bloß'],
      topic: 'tone',
      explanation: 'طمأنة: [[schon]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Du darfst ruhig lachen.',
      answer: 'يمكنك أن تضحك، لا بأس',
      distractors: ['اضحك بصوت منخفض', 'لا تضحك'],
      topic: 'tone',
      explanation: '[[ruhig]] هنا إذن، لا «بهدوء».',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تعطي إذناً لطيفاً؟',
      answer: 'ruhig',
      distractors: ['etwa', 'bloß'],
      optionsAreGerman: true,
      topic: 'tone',
      explanation: '[[ruhig]] = لا تتردّد.',
    ),
    FillBlankExercise(
      sentence: 'Geh ___ nicht in den Wald, es wird dunkel!',
      translation: 'إيّاك أن تذهب إلى الغابة، الظلام يحلّ!',
      answer: 'bloß',
      distractors: ['ruhig', 'schon'],
      topic: 'warn',
      explanation: 'تحذير قويّ مع النفي.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة صغيرة: [[Trink das ___ nicht, das ist Gift!]]',
      answer: 'bloß',
      topic: 'warn',
      explanation: '[[bloß nicht]] = إيّاك.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تحذير؟',
      answer: 'Verlier bloß nicht die Karte!',
      distractors: [
        'Du kannst die Karte ruhig behalten.',
        'Zeig mir doch mal die Karte!',
      ],
      optionsAreGerman: true,
      topic: 'warn',
      explanation: '[[bloß nicht]] للتحذير.',
    ),
    WordOrderExercise(
      sentence: 'Sag ihr bloß nichts von dem Geschenk!',
      translation: 'إيّاك أن تخبرها عن الهديّة!',
      topic: 'warn',
      explanation: '[[bloß]] قبل النفي [[nichts]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الترجمة الأفضل للنبرة؟',
      german: 'Komm doch mal her!',
      answer: 'تعال إلى هنا قليلاً!',
      distractors: ['لكن تعال مرّة إلى هنا!', 'تعال هنا فوراً وإلا!'],
      topic: 'combi',
      explanation: 'ننقل اللطف، لا نترجم [[doch]] و[[mal]] حرفياً.',
    ),
  ],
  words: c1ParticlesAdvancedWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_concessive_connectors.dart';

const b2ConcessiveConnectors = Lesson(
  id: 'b2-03-concessive-connectors',
  levelCode: 'B2',
  title: 'التعارض: dennoch و allerdings و jedoch',
  titleGerman: 'Konzessive Konnektoren',
  sections: [
    ExplanationSection(
      title: 'الكلمة dennoch',
      body:
          '[[dennoch]] تعني [[trotzdem]]، وهي أكثر رسمية. تصف نتيجة لا '
          'نتوقّعها. إذا جاءت في أول الجملة يأتي الفعل بعدها مباشرة:',
      phrases: [
        Phrase(
          'Das Handy ist teuer. Dennoch kaufen es viele.',
          'الهاتف غالٍ، ومع ذلك يشتريه كثيرون.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة allerdings',
      body:
          '[[allerdings]] (لكن / غير أنّ) تحدّ من المعنى: ما قلناه صحيح، '
          'لكن فيه عيب أو شرط:',
      phrases: [
        Phrase(
          'Das Angebot ist gut, allerdings gilt es nur heute.',
          'العرض جيد، غير أنّه صالح اليوم فقط.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة jedoch',
      body:
          '[[jedoch]] مثل [[aber]]، لكنّها رسمية. تأتي في أول الجملة أو في '
          'وسطها بعد الفعل:',
      phrases: [
        Phrase(
          'Die Werbung ist lustig, jedoch verstehen sie nicht alle.',
          'الإعلان مضحك، لكن لا يفهمه الجميع.',
        ),
        Phrase(
          'Die Werbung ist lustig. Nicht alle verstehen sie jedoch.',
          'الإعلان مضحك. لكن لا يفهمه الجميع.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لا تخلط بينها وبين obwohl',
      body:
          '[[obwohl]] تبدأ جملة فرعية، والفعل في آخرها. أمّا [[dennoch]] '
          'فتأتي في جملة رئيسية، في الجزء الثاني:',
      phrases: [
        Phrase('Obwohl es teuer ist, kaufe ich es.', 'مع أنّه غالٍ أشتريه.'),
        Phrase(
          'Es ist teuer, dennoch kaufe ich es.',
          'هو غالٍ، ومع ذلك أشتريه.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ich brauche keine neuen Schuhe, dennoch habe ich welche gekauft.',
      'لا أحتاج إلى حذاء جديد، ومع ذلك اشتريت واحداً.',
    ),
    Phrase(
      'Das Gerät ist praktisch, allerdings ziemlich laut.',
      'الجهاز عملي، غير أنّه صاخب نوعاً ما.',
    ),
    Phrase(
      'Viele kennen die Firma, jedoch kaufen nur wenige dort ein.',
      'كثيرون يعرفون الشركة، لكنّ القليل يشترون منها.',
    ),
    Phrase(
      'Die Anzeige war groß. Sie hatte jedoch keinen Erfolg.',
      'كان الإعلان كبيراً، لكنّه لم ينجح.',
    ),
    Phrase(
      'Er hatte wenig Geld. Dennoch half er allen.',
      'كان ماله قليلاً، ومع ذلك ساعد الجميع.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Pullover war nicht billig. ___ habe ich ihn genommen.',
      translation: 'لم تكن السترة رخيصة. ومع ذلك أخذتها.',
      answer: 'Dennoch',
      distractors: ['Obwohl', 'Deshalb'],
      explanation:
          'نتيجة غير متوقّعة، والفعل [[habe]] بعدها مباشرة: [[dennoch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es regnet, dennoch gehen wir spazieren.',
      distractors: [
        'Es regnet, dennoch wir gehen spazieren.',
        'Es regnet, dennoch wir spazieren gehen.',
      ],
      optionsAreGerman: true,
      explanation: '[[dennoch]] في المكان الأول، والفعل في المكان الثاني.',
    ),
    FillBlankExercise(
      sentence: 'Die Jacke ist schön, ___ ist sie mir zu groß.',
      translation: 'السترة جميلة، غير أنّها كبيرة عليّ.',
      answer: 'allerdings',
      distractors: ['deshalb', 'obwohl'],
      explanation:
          'عيب يحدّ من المدح، والفعل [[ist]] بعدها مباشرة: [[allerdings]].',
    ),
    WordOrderExercise(
      sentence: 'Das Produkt ist gut, jedoch kennt es niemand.',
      translation: 'المنتج جيد، لكن لا أحد يعرفه.',
      explanation: 'بعد [[jedoch]] في أول الجملة يأتي الفعل [[kennt]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Er ist krank, ___ geht er zur Arbeit.]] (ومع ذلك، رسمية '
          'تبدأ بـ[[d]])',
      answer: 'dennoch',
      explanation: '[[dennoch]] = [[trotzdem]]، والفعل بعدها مباشرة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Werbung ist dumm. ___ funktioniert sie.',
      translation: 'الإعلان سخيف. ومع ذلك ينجح.',
      answer: 'Dennoch',
      distractors: ['Obwohl', 'Deshalb'],
      topic: 'dennoch',
    ),
    FillBlankExercise(
      sentence: 'Das Hotel ist günstig, ___ liegt es weit vom Strand.',
      translation: 'الفندق رخيص، غير أنّه بعيد عن الشاطئ.',
      answer: 'allerdings',
      distractors: ['deshalb', 'obwohl'],
      topic: 'allerdings',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er sucht lange, findet jedoch nichts.',
      distractors: [
        'Er sucht lange, obwohl findet nichts.',
        'Er sucht lange, jedoch nichts findet.',
      ],
      optionsAreGerman: true,
      topic: 'jedoch',
    ),
    WordOrderExercise(
      sentence: 'Es ist spät, dennoch arbeitet sie weiter.',
      translation: 'الوقت متأخّر، ومع ذلك تواصل العمل.',
      topic: 'dennoch',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Obwohl es kalt ist, schwimmt er.',
      distractors: [
        'Obwohl es ist kalt, schwimmt er.',
        'Dennoch es kalt ist, schwimmt er.',
      ],
      optionsAreGerman: true,
      topic: 'order',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wir haben verloren. ___ war es ein schöner Tag.',
      translation: 'خسرنا. ومع ذلك كان يوماً جميلاً.',
      answer: 'Dennoch',
      distractors: ['Obwohl', 'Deshalb'],
      topic: 'dennoch',
      explanation: 'الخسارة لا تجعلنا نتوقّع يوماً جميلاً: [[dennoch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لها معنى [[dennoch]]؟',
      answer: 'trotzdem',
      distractors: ['deshalb', 'außerdem'],
      optionsAreGerman: true,
      topic: 'dennoch',
      explanation: '[[dennoch]] و[[trotzdem]] بالمعنى نفسه: ومع ذلك.',
    ),
    WordOrderExercise(
      sentence: 'Sie hat Angst, dennoch fliegt sie.',
      translation: 'هي خائفة، ومع ذلك تسافر بالطائرة.',
      topic: 'dennoch',
      explanation: 'الفعل [[fliegt]] بعد [[dennoch]] مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تصف نتيجة غير متوقّعة؟',
      answer: 'Er ist müde, dennoch lernt er.',
      distractors: [
        'Er ist müde, deshalb schläft er.',
        'Er ist müde, denn er lernt viel.',
      ],
      optionsAreGerman: true,
      topic: 'dennoch',
      explanation: 'التعب لا يجعلنا نتوقّع الدراسة: [[dennoch]].',
    ),
    FillBlankExercise(
      sentence: 'Der Film ist spannend, ___ dauert er drei Stunden.',
      translation: 'الفيلم مشوّق، غير أنّه يستغرق ثلاث ساعات.',
      answer: 'allerdings',
      distractors: ['obwohl', 'weil'],
      topic: 'allerdings',
      explanation: 'الفعل بعدها مباشرة، والمعنى تحفّظ: [[allerdings]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تفعل [[allerdings]]؟',
      german: 'Das Auto ist schnell, allerdings braucht es viel Benzin.',
      answer: 'Sie nennt einen Nachteil.',
      distractors: ['Sie nennt einen Grund.', 'Sie nennt ein Ziel.'],
      optionsAreGerman: true,
      topic: 'allerdings',
      explanation: 'استهلاك البنزين عيب يحدّ من المدح.',
    ),
    WordOrderExercise(
      sentence: 'Allerdings habe ich keine Zeit.',
      translation: 'غير أنّني لا أملك وقتاً.',
      topic: 'allerdings',
      explanation: '[[allerdings]] في المكان الأول، ثم الفعل [[habe]].',
    ),
    FillBlankExercise(
      sentence: 'Der Laden ist klein, ___ findet man dort alles.',
      translation: 'المتجر صغير، لكنّ المرء يجد فيه كل شيء.',
      answer: 'jedoch',
      distractors: ['obwohl', 'weil'],
      topic: 'jedoch',
      explanation:
          'الفعل [[findet]] مباشرة بعدها، فهي جملة رئيسية: [[jedoch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لها معنى [[jedoch]]؟',
      answer: 'aber',
      distractors: ['also', 'denn'],
      optionsAreGerman: true,
      topic: 'jedoch',
      explanation: '[[jedoch]] = [[aber]] بأسلوب رسمي.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Das klingt gut. Es ist ___ nicht wahr.]] (لكن، رسمية '
          'تبدأ بـ[[j]])',
      answer: 'jedoch',
      topic: 'jedoch',
      explanation: '[[jedoch]] يمكن أن تأتي في وسط الجملة بعد الفعل.',
    ),
    WordOrderExercise(
      sentence: 'Sie hat jedoch nicht geantwortet.',
      translation: 'لكنّها لم تجب.',
      topic: 'jedoch',
      explanation: '[[jedoch]] هنا بعد الفعل المصرَّف [[hat]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es ist teuer, jedoch kaufen es viele.',
      distractors: [
        'Es ist teuer, jedoch viele es kaufen.',
        'Es ist teuer, jedoch es viele kaufen.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation:
          'إذا جاءت [[jedoch]] في المكان الأول يأتي الفعل بعدها مباشرة.',
    ),
    FillBlankExercise(
      sentence: '___ das Angebot gut ist, kaufe ich nichts.',
      translation: 'مع أنّ العرض جيد لا أشتري شيئاً.',
      answer: 'Obwohl',
      distractors: ['Dennoch', 'Allerdings'],
      topic: 'order',
      explanation: 'الفعل [[ist]] في آخر الجملة، فهي جملة فرعية: [[obwohl]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Das Essen war kalt, dennoch ___ es uns geschmeckt.]] '
          '(الفعل المساعد [[haben]])',
      answer: 'hat',
      topic: 'order',
      explanation: 'الفعل المصرَّف مع [[es]] بعد [[dennoch]] مباشرة: [[hat]].',
    ),
    WordOrderExercise(
      sentence: 'Dennoch bleibt er immer freundlich.',
      translation: 'ومع ذلك يبقى لطيفاً دائماً.',
      topic: 'order',
      explanation: '[[dennoch]] أولاً، ثم الفعل، ثم الفاعل.',
    ),
  ],
  words: b2ConcessiveConnectorsWords,
);

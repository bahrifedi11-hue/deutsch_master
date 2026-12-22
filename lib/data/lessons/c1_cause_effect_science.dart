import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_cause_effect_science.dart';

const c1CauseEffectScience = Lesson(
  id: 'c1-39-cause-effect-science',
  levelCode: 'C1',
  title: 'السبب والنتيجة في النصّ العلمي',
  titleGerman: 'Ursache und Wirkung',
  sections: [
    ExplanationSection(
      title: 'من النتيجة إلى السبب',
      body:
          '[[… ist auf … zurückzuführen]] (+ Akkusativ) و[[… beruht auf '
          '…]]:',
      phrases: [
        Phrase(
          'Der Anstieg ist auf den Verkehr zurückzuführen.',
          'يعود الارتفاع إلى حركة المرور.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'من السبب إلى النتيجة',
      body:
          '[[… hat … zur Folge]] و[[… führt zu …]] و[[… bewirkt …]] و[[… '
          'verursacht …]]. الفاعل هو السبب:',
      phrases: [
        Phrase(
          'Die Hitze hat eine Trockenheit zur Folge.',
          'ينتج عن الحرّ جفاف.',
        ),
        Phrase('Rauchen verursacht Krankheiten.', 'يسبّب التدخين أمراضاً.'),
      ],
    ),
    ExplanationSection(
      title: 'فروق',
      body:
          '[[auslösen]]: يُطلق الشيء فجأة. [[verursachen]]: يسبّب، غالباً '
          'شيئاً سلبياً. [[bewirken]]: يُحدث أثراً. [[bedingen]]: يكون '
          'شرطاً له:',
      phrases: [
        Phrase(
          'Ein kleiner Funke löste den Brand aus.',
          'شرارة صغيرة أشعلت الحريق.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الارتباط ليس سبباً',
      body:
          '[[korrelieren]]: يتغيّر الشيئان معاً، وقد يكون السبب شيئاً '
          'ثالثاً:',
      phrases: [
        Phrase(
          'Eisverkauf und Sonnenbrände korrelieren. Die Ursache ist die '
              'Sonne.',
          'يرتبط بيع المثلّجات بحروق الشمس. والسبب هو الشمس.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Schaden ist auf einen Fehler zurückzuführen.',
      'يعود الضرر إلى خطأ.',
    ),
    Phrase(
      'Das Medikament bewirkt, dass man besser schläft.',
      'يجعل الدواء النوم أفضل.',
    ),
    Phrase('Die Nachricht löste Panik aus.', 'أثار الخبر ذعراً.'),
    Phrase(
      'Wasserdampf und Temperatur beeinflussen sich gegenseitig.',
      'يؤثّر بخار الماء والحرارة كلّ منهما في الآخر.',
    ),
    Phrase(
      'Ob das eine das andere verursacht, bleibt offen.',
      'هل يسبّب أحدهما الآخر؟ يبقى السؤال مفتوحاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Unfall ist ___ Glatteis zurückzuführen.',
      translation: 'يعود الحادث إلى الجليد على الطريق.',
      answer: 'auf',
      distractors: ['aus', 'zu'],
      explanation: 'المعنى نفسه: [[zurückzuführen sein auf]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Regen hatte Hochwasser ___ Folge.',
      translation: 'نتجت عن المطر فيضانات.',
      answer: 'zur',
      distractors: ['in', 'als'],
      explanation: 'القالب: [[etwas zur Folge haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين السبب في هذه الجملة؟',
      german: 'Der Sturm verursachte große Schäden.',
      answer: 'der Sturm',
      distractors: ['große Schäden', 'die Schäden und der Sturm'],
      optionsAreGerman: true,
      explanation: 'فاعل [[verursachen]] هو السبب.',
    ),
    WordOrderExercise(
      sentence: 'Der Lärm löste einen Streit aus.',
      translation: 'أثار الضجيج شجاراً.',
      explanation: '[[auslösen]] منفصل: [[aus]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جرّ: [[Zu wenig Schlaf führt ___ Fehlern.]]',
      answer: 'zu',
      explanation: 'المعنى نفسه: [[führen zu]] + Dativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Verspätung ist auf ___ Streik zurückzuführen.',
      translation: 'يعود التأخّر إلى الإضراب.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'back',
    ),
    FillBlankExercise(
      sentence: 'Die Reform hatte viele Proteste zur ___.',
      translation: 'نتجت عن الإصلاح احتجاجات كثيرة.',
      answer: 'Folge',
      distractors: ['Ursache', 'Lage'],
      topic: 'forward',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب شرارة تبدأ حدثاً فجأة؟',
      answer: 'auslösen',
      distractors: ['umfassen', 'beruhen'],
      optionsAreGerman: true,
      topic: 'diff',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نستنتج؟',
      german: 'A und B korrelieren.',
      answer: 'A وB يتغيّران معاً، والسبب غير معروف',
      distractors: ['A يسبّب B بالتأكيد', 'B يسبّب A بالتأكيد'],
      topic: 'corr',
    ),
    WordOrderExercise(
      sentence: 'Der Klimawandel verursacht hohe Kosten.',
      translation: 'يسبّب تغيّر المناخ تكاليف عالية.',
      topic: 'forward',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Sein Erfolg ist auf harte Arbeit ___.',
      translation: 'يعود نجاحه إلى العمل الجادّ.',
      answer: 'zurückzuführen',
      distractors: ['zurückgeführt haben', 'zurück'],
      topic: 'back',
      explanation: 'القالب: [[ist auf … zurückzuführen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين السبب في هذه الجملة؟',
      german: 'Der Ausfall ist auf einen Kurzschluss zurückzuführen.',
      answer: 'der Kurzschluss',
      distractors: ['der Ausfall', 'beide zugleich'],
      optionsAreGerman: true,
      topic: 'back',
      explanation: 'السبب يأتي بعد [[auf]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جرّ: [[Die Krankheit ist ___ ein Virus '
          'zurückzuführen.]]',
      answer: 'auf',
      topic: 'back',
      explanation: 'المعنى نفسه: [[zurückzuführen auf]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Das Ergebnis ist auf Zufall zurückzuführen.',
      translation: 'تعود النتيجة إلى الصدفة.',
      topic: 'back',
      explanation: '[[ist]] ثانياً و[[zurückzuführen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Der hohe Preis ___ zu weniger Verkäufen.',
      translation: 'يؤدّي السعر المرتفع إلى مبيعات أقلّ.',
      answer: 'führt',
      distractors: ['bewirkt', 'hat'],
      topic: 'forward',
      explanation: 'مع [[zu]] نستعمل [[führen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Sturm hatte Stromausfälle zur Folge.',
      answer: 'Der Sturm verursachte Stromausfälle.',
      distractors: [
        'Stromausfälle verursachten den Sturm.',
        'Der Sturm folgte auf Stromausfälle.',
      ],
      optionsAreGerman: true,
      topic: 'forward',
      explanation: 'السبب: العاصفة، والنتيجة: انقطاع الكهرباء.',
    ),
    FillBlankExercise(
      sentence: 'Die neue Ampel ___, dass weniger Unfälle passieren.',
      translation: 'تجعل الإشارة الجديدة الحوادث أقلّ.',
      answer: 'bewirkt',
      distractors: ['beruht', 'führt'],
      topic: 'forward',
      explanation: '[[bewirken, dass]] = يُحدث أثراً.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب شيئاً سلبياً غالباً؟',
      answer: 'verursachen',
      distractors: ['ermöglichen', 'fördern'],
      optionsAreGerman: true,
      topic: 'diff',
      explanation: 'المعنى نفسه: [[Schäden, Kosten, Lärm verursachen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[auslösen]]: [[Ein Funke hat die '
          'Explosion ___.]]',
      answer: 'ausgelöst',
      topic: 'diff',
      explanation: 'حدث مفاجئ: [[auslösen, hat ausgelöst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[Ursache]] و[[Auslöser]]؟',
      answer: 'الأولى السبب العميق، والثاني ما يبدأ الحدث',
      distractors: ['لا فرق', 'الثاني نتيجة'],
      topic: 'diff',
      explanation: 'مثلاً: التوتّر سبب، والشجار شرارة.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا يرتبط حجم الحذاء بمهارة القراءة عند الأطفال؟',
      answer: 'السبب شيء ثالث: العمر',
      distractors: ['الحذاء الكبير يعلّم القراءة', 'القراءة تكبّر القدم'],
      topic: 'corr',
      explanation: 'ارتباط بلا سببية.',
    ),
    FillBlankExercise(
      sentence: 'Zwei Werte steigen zusammen. Sie ___.',
      translation: 'يرتفع مقداران معاً. إنّهما مترابطان.',
      answer: 'korrelieren',
      distractors: ['verursachen', 'bewirken'],
      topic: 'corr',
      explanation: '[[korrelieren]] لا يقول شيئاً عن السبب.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة حذرة علمياً؟',
      answer: 'Kaffee und Schlafdauer hängen zusammen.',
      distractors: [
        'Kaffee ist an allem schuld.',
        'Kaffee verursacht immer Schlaflosigkeit.',
      ],
      optionsAreGerman: true,
      topic: 'corr',
      explanation: 'تذكر العلاقة بلا سبب لم يُثبت.',
    ),
    WordOrderExercise(
      sentence: 'Beide Werte korrelieren, die Ursache ist unklar.',
      translation: 'المقداران مترابطان، والسبب غير واضح.',
      topic: 'corr',
      explanation: 'ارتباط لا يثبت سبباً.',
    ),
    MultipleChoiceExercise(
      prompt: 'من هو السبب؟',
      german: 'Die Mieten steigen, weil zu wenig gebaut wird.',
      answer: 'قلّة البناء',
      distractors: ['ارتفاع الإيجار', 'المستأجرون'],
      topic: 'forward',
      explanation: 'السبب في جملة [[weil]].',
    ),
  ],
  words: c1CauseEffectScienceWords,
);

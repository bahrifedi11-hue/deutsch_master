import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_genitive_prepositions.dart';

const b1GenitivePrepositions = Lesson(
  id: 'b1-07-genitive-prepositions',
  levelCode: 'B1',
  title: 'اضطرابات في المواصلات: حروف جرّ مع Genitiv',
  titleGerman: 'Präpositionen mit Genitiv',
  sections: [
    ExplanationSection(
      title: 'السبب: wegen و aufgrund',
      body:
          '[[wegen]] (بسبب) تأتي بعدها حالة Genitiv. و[[aufgrund]] لها نفس '
          'المعنى، لكنّها رسمية أكثر:',
      phrases: [
        Phrase(
          'Wegen des Streiks fällt der Zug aus.',
          'أُلغي القطار بسبب الإضراب.',
        ),
        Phrase(
          'Aufgrund einer Störung fahren heute keine S-Bahnen.',
          'لا تسير قطارات المدينة اليوم بسبب عطل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'trotz و statt',
      body:
          '[[trotz]] (رغم) عكس [[wegen]]: السبب موجود، لكن تحدث نتيجة غير '
          'متوقّعة. و[[statt]] (بدلاً من):',
      phrases: [
        Phrase('Trotz des Regens fahren wir Rad.', 'نركب الدرّاجة رغم المطر.'),
        Phrase('Statt des Zuges kommt ein Bus.', 'تأتي حافلة بدلاً من القطار.'),
      ],
    ),
    ExplanationSection(
      title: 'الزمن والمكان',
      body:
          '[[während]] (أثناء)، و[[innerhalb]] (داخل / خلال)، '
          'و[[außerhalb]] (خارج):',
      phrases: [
        Phrase('während der Fahrt', 'أثناء الرحلة'),
        Phrase('innerhalb einer Stunde', 'خلال ساعة'),
        Phrase('außerhalb der Stadt', 'خارج المدينة'),
      ],
    ),
    ExplanationSection(
      title: 'في الكلام',
      body:
          'قد تسمع في الكلام اليومي Dativ بعد [[wegen]]: [[wegen dem '
          'Regen]]. لكن في الكتابة والامتحان نستعمل Genitiv: [[wegen des '
          'Regens]].',
    ),
  ],
  examples: [
    Phrase(
      'Wegen des Schnees hat der Zug zwanzig Minuten Verspätung.',
      'تأخّر القطار عشرين دقيقة بسبب الثلج.',
    ),
    Phrase(
      'Trotz der Kälte warten viele Leute auf dem Bahnsteig.',
      'ينتظر ناس كثيرون على الرصيف رغم البرد.',
    ),
    Phrase(
      'Während der Fahrt darf man nicht mit dem Fahrer sprechen.',
      'لا يجوز التحدّث مع السائق أثناء الرحلة.',
    ),
    Phrase(
      'Innerhalb der Stadt fährt man höchstens 50.',
      'داخل المدينة لا تتجاوز السرعة 50.',
    ),
    Phrase(
      'Statt eines Zuges kommt heute ein Bus.',
      'تأتي اليوم حافلة بدلاً من قطار.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wegen ___ Streiks fahren heute keine Busse.',
      translation: 'لا تسير الحافلات اليوم بسبب الإضراب.',
      answer: 'des',
      distractors: ['der', 'den'],
      explanation:
          'بعد [[wegen]] تأتي حالة Genitiv: [[der Streik → des Streiks]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Trotz des Regens spielen die Kinder draußen.',
      answer: 'المطر ينزل، ومع ذلك يلعب الأطفال في الخارج.',
      distractors: [
        'لا يلعب الأطفال في الخارج بسبب المطر.',
        'يلعب الأطفال في الخارج لأنّ الجوّ جميل.',
      ],
      explanation: '[[trotz]] تعني «رغم»: المطر موجود، لكنّه لا يمنع اللعب.',
    ),
    FillBlankExercise(
      sentence: '___ der Pause trinken wir einen Kaffee.',
      translation: 'نشرب قهوة أثناء الاستراحة.',
      answer: 'Während',
      distractors: ['Trotz', 'Statt'],
      explanation: 'أثناء: [[während]] + Genitiv.',
    ),
    WordOrderExercise(
      sentence: 'Innerhalb einer Stunde waren alle Karten weg.',
      translation: 'نفدت كلّ التذاكر خلال ساعة.',
      explanation:
          '[[innerhalb einer Stunde]] في المكان الأوّل، ثمّ الفعل '
          '[[waren]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Trotz ___ Wetters fahren wir los.]] (das Wetter)',
      answer: 'des',
      explanation: '[[das Wetter]] محايد: [[des Wetters]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wegen ___ Baustelle ist die Straße gesperrt.',
      translation: 'الشارع مغلق بسبب الأشغال.',
      answer: 'der',
      distractors: ['des', 'die'],
      topic: 'genitiv-form',
    ),
    FillBlankExercise(
      sentence: '___ des Schnees kamen alle pünktlich.',
      translation: 'وصل الجميع في الموعد رغم الثلج.',
      answer: 'Trotz',
      distractors: ['Wegen', 'Während'],
      topic: 'meaning',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir wohnen ___ der Stadt, in einem ruhigen Dorf.]]',
      answer: 'außerhalb',
      distractors: ['während', 'innerhalb'],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة في الكتابة؟',
      answer: 'Während des Unterrichts ist das Handy aus.',
      distractors: [
        'Während den Unterricht ist das Handy aus.',
        'Während der Unterrichts ist das Handy aus.',
      ],
      optionsAreGerman: true,
      topic: 'genitiv-form',
    ),
    WordOrderExercise(
      sentence: 'Statt eines Briefes schrieb sie eine E-Mail.',
      translation: 'كتبت رسالة إلكترونية بدلاً من رسالة ورقية.',
      topic: 'meaning',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Trotz ___ Verspätung waren wir rechtzeitig da.',
      translation: 'وصلنا في الوقت المناسب رغم التأخير.',
      answer: 'der',
      distractors: ['des', 'die'],
      topic: 'genitiv-form',
      explanation: '[[die Verspätung]] مؤنّث: [[der Verspätung]].',
    ),
    FillBlankExercise(
      sentence: 'Während ___ Urlaubs habe ich viel gelesen.',
      translation: 'قرأت كثيراً أثناء العطلة.',
      answer: 'des',
      distractors: ['der', 'dem'],
      topic: 'genitiv-form',
      explanation: '[[der Urlaub]] مذكّر: [[des Urlaubs]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[wegen ___]]',
      answer: 'des Unfalls',
      distractors: ['des Unfall', 'der Unfalls'],
      optionsAreGerman: true,
      topic: 'genitiv-form',
      explanation: 'مذكّر في Genitiv: الأداة [[des]] والاسم مع [[-s]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wegen ___ Krankheit bleibt sie zu Hause.]] (ihr)',
      answer: 'ihrer',
      topic: 'genitiv-form',
      explanation: '[[die Krankheit]] مؤنّث، فنقول [[ihrer Krankheit]].',
    ),
    FillBlankExercise(
      sentence: 'Innerhalb ___ Woche bekommen Sie eine Antwort.',
      translation: 'تصلك الإجابة خلال أسبوع.',
      answer: 'einer',
      distractors: ['eines', 'einem'],
      topic: 'genitiv-form',
      explanation: '[[die Woche]] مؤنّث: [[innerhalb einer Woche]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة في الكتابة؟',
      answer: 'Statt des Autos nehmen wir das Rad.',
      distractors: [
        'Statt der Autos nehmen wir das Rad.',
        'Statt den Auto nehmen wir das Rad.',
      ],
      optionsAreGerman: true,
      topic: 'genitiv-form',
      explanation:
          '[[statt]] + Genitiv. السيّارة هنا مفردة ومحايدة: [[das Auto → '
          'des Autos]].',
    ),
    WordOrderExercise(
      sentence: 'Wegen des Sturms bleiben wir heute zu Hause.',
      translation: 'نبقى اليوم في البيت بسبب العاصفة.',
      topic: 'genitiv-form',
      explanation: '[[wegen des Sturms]] في المكان الأوّل، والفعل بعدها.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[trotz]]؟',
      answer: 'رغم',
      distractors: ['بسبب', 'أثناء'],
      topic: 'meaning',
      explanation: '[[Trotz der Hitze arbeitet er.]]: يعمل رغم الحرّ.',
    ),
    FillBlankExercise(
      sentence: '___ der Hitze schlafe ich schlecht.',
      translation: 'أنام نوماً سيّئاً بسبب الحرّ.',
      answer: 'Wegen',
      distractors: ['Trotz', 'Statt'],
      topic: 'meaning',
      explanation: 'الحرّ هو السبب: [[wegen]].',
    ),
    FillBlankExercise(
      sentence: '___ des Films darf man nicht telefonieren.',
      translation: 'لا يجوز التحدّث في الهاتف أثناء الفيلم.',
      answer: 'Während',
      distractors: ['Wegen', 'Statt'],
      topic: 'meaning',
      explanation: 'أثناء: [[während]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'أيّ حرف يناسب الإعلان الرسمي؟ [[___ des Sturms fährt heute kein '
          'Zug.]]',
      answer: 'Aufgrund',
      distractors: ['Trotz', 'Statt'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'العاصفة سبب الإلغاء: [[aufgrund]] (بسبب، رسمي).',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ des Regens gehen wir spazieren.]] (رغم)',
      answer: 'Trotz',
      topic: 'meaning',
      explanation: 'رغم: [[trotz]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يسكن توم؟',
      german: 'Tom wohnt außerhalb des Zentrums.',
      answer: 'ليس في وسط المدينة',
      distractors: ['في وسط المدينة', 'قرب محطّة المركز'],
      topic: 'meaning',
      explanation: '[[außerhalb]] تعني «خارج».',
    ),
    FillBlankExercise(
      sentence: '___ des Fleisches nehme ich heute Fisch.',
      translation: 'آخذ اليوم السمك بدلاً من اللحم.',
      answer: 'Statt',
      distractors: ['Trotz', 'Während'],
      topic: 'meaning',
      explanation: 'بدلاً من: [[statt]].',
    ),
    WordOrderExercise(
      sentence: 'Trotz der Müdigkeit arbeitete er weiter.',
      translation: 'واصل العمل رغم التعب.',
      topic: 'meaning',
      explanation:
          '[[trotz der Müdigkeit]] أوّلاً، ثمّ الفعل [[arbeitete]] '
          'والبادئة [[weiter]] في الآخر.',
    ),
  ],
  words: b1GenitivePrepositionsWords,
);

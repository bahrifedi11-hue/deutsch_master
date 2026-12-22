import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_nominal_causal.dart';

const b2NominalCausal = Lesson(
  id: 'b2-21-nominal-causal',
  levelCode: 'B2',
  title: 'السبب بالاسم: wegen و aus و vor و durch',
  titleGerman: 'Nominalisierung: Grund',
  sections: [
    ExplanationSection(
      title: 'من الجملة إلى الاسم',
      body:
          'في النصوص الرسمية والأخبار نقول السبب باسم بدل جملة كاملة. '
          '[[wegen]] و[[aufgrund]] و[[infolge]] مع Genitiv:',
      phrases: [
        Phrase(
          'Weil die Preise steigen, kaufen die Leute weniger.',
          'لأنّ الأسعار ترتفع يشتري الناس أقلّ.',
        ),
        Phrase(
          'Wegen der steigenden Preise kaufen die Leute weniger.',
          'بسبب الأسعار المرتفعة يشتري الناس أقلّ.',
        ),
        Phrase(
          'Infolge des Anstiegs der Preise kaufen die Leute weniger.',
          'نتيجة ارتفاع الأسعار يشتري الناس أقلّ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كيف نحوّل؟',
      body:
          'الفعل يصير اسماً: [[ansteigen → der Anstieg]]، والفاعل يصير '
          'Genitiv: [[der Anstieg der Preise]].\n'
          'والصفة تبقى صفة قبل الاسم: [[weil das Wetter schlecht ist → '
          'wegen des schlechten Wetters]].',
      phrases: [
        Phrase(
          'Aufgrund der hohen Kosten schließt das Geschäft.',
          'يغلق المحلّ بسبب التكاليف العالية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'aus أم vor؟',
      body:
          'الكلمتان مع Dativ وبلا أداة:\n'
          '[[aus]]: شعور يدفعنا إلى فعل نختاره. [[vor]]: ردّة فعل في الجسم '
          'لا نتحكّم فيها.',
      phrases: [
        Phrase('Er schwieg aus Angst.', 'سكت خوفاً.'),
        Phrase('Er zitterte vor Angst.', 'ارتجف من الخوف.'),
      ],
    ),
    ExplanationSection(
      title: 'durch: الوسيلة أو السبب المباشر',
      body: '[[durch]] مع Akkusativ:',
      phrases: [
        Phrase(
          'Durch den Streik verlor die Firma viel Geld.',
          'خسرت الشركة مالاً كثيراً بسبب الإضراب.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Aufgrund der Inflation sparen viele Familien.',
      'بسبب التضخّم توفّر عائلات كثيرة.',
    ),
    Phrase(
      'Aus Liebe zu ihrem Mann zog sie nach Köln.',
      'انتقلت إلى كولونيا حبّاً لزوجها.',
    ),
    Phrase('Die Kinder schrien vor Freude.', 'صرخ الأطفال من الفرح.'),
    Phrase(
      'Wegen des Rückgangs der Nachfrage sinkt der Umsatz.',
      'بسبب تراجع الطلب ينخفض حجم المبيعات.',
    ),
    Phrase(
      'Durch einen Fehler im System gingen Daten verloren.',
      'ضاعت بيانات بسبب خطأ في النظام.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Weil es stark regnet, fällt das Spiel aus. → Wegen ___ fällt '
          'das Spiel aus.',
      translation: 'بسبب المطر الشديد أُلغيت المباراة.',
      answer: 'des starken Regens',
      distractors: ['der starke Regen', 'starker Regen ist'],
      explanation: '[[wegen]] مع Genitiv: [[des starken Regens]].',
    ),
    FillBlankExercise(
      sentence: 'Sie weinte ___ Glück.',
      translation: 'بكت من السعادة.',
      answer: 'vor',
      distractors: ['aus', 'durch'],
      explanation: 'البكاء هنا ردّة فعل لا نتحكّم فيها: [[vor Glück]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'weil die Kosten ansteigen',
      answer: 'infolge des Anstiegs der Kosten',
      distractors: [
        'infolge die Kosten steigen an',
        'infolge der Anstieg der Kosten',
      ],
      optionsAreGerman: true,
      explanation:
          '[[infolge]] مع Genitiv، والفعل صار اسماً: [[des Anstiegs]].',
    ),
    WordOrderExercise(
      sentence: 'Durch den Unfall entstand ein langer Stau.',
      translation: 'بسبب الحادث حدث ازدحام طويل.',
      explanation: '[[durch den Unfall]] في المكان الأول، ثم الفعل مباشرة.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Er half ihr ___ Mitleid.]] (سبب إرادي)',
      answer: 'aus',
      explanation: 'شعور دفعه إلى فعل اختاره: [[aus]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ des hohen Verlusts schließt die Firma.',
      translation: 'تغلق الشركة بسبب الخسارة الكبيرة.',
      answer: 'Aufgrund',
      distractors: ['Durch', 'Weil'],
      topic: 'nominal',
    ),
    FillBlankExercise(
      sentence: 'Vor ___ konnte er nicht schlafen.',
      translation: 'لم يستطع النوم من الألم.',
      answer: 'Schmerzen',
      distractors: ['die Schmerzen', 'Schmerz haben'],
      topic: 'ausvor',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'weil die Nachfrage zurückgeht',
      answer: 'wegen des Rückgangs der Nachfrage',
      distractors: [
        'wegen die Nachfrage geht zurück',
        'wegen dem Rückgang die Nachfrage',
      ],
      optionsAreGerman: true,
      topic: 'transform',
    ),
    FillBlankExercise(
      sentence: 'Sie lügt nur ___ Angst vor der Strafe.',
      translation: 'تكذب فقط خوفاً من العقاب.',
      answer: 'aus',
      distractors: ['vor', 'durch'],
      topic: 'ausvor',
    ),
    WordOrderExercise(
      sentence: 'Durch den Regen wurde die Straße glatt.',
      translation: 'صار الشارع زلقاً بسبب المطر.',
      topic: 'durch',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Infolge ___ stieg der Fluss.',
      translation: 'ارتفع منسوب النهر نتيجة الأمطار.',
      answer: 'der Regenfälle',
      distractors: ['die Regenfälle', 'den Regenfällen'],
      topic: 'nominal',
      explanation: '[[infolge]] مع Genitiv الجمع: [[der Regenfälle]].',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة Genitiv: [[Wegen ___ Streiks fährt heute kein Zug.]]',
      answer: 'des',
      topic: 'nominal',
      explanation: '[[der Streik]] في Genitiv: [[des Streiks]].',
    ),
    WordOrderExercise(
      sentence: 'Wegen der hohen Preise sparen alle.',
      translation: 'الجميع يوفّر بسبب الأسعار العالية.',
      topic: 'nominal',
      explanation: '[[wegen]] + Genitiv في المكان الأول، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة أسلوبها اسمي؟',
      answer: 'Aufgrund der Krise fehlt Geld.',
      distractors: [
        'Weil es eine Krise gibt, fehlt Geld.',
        'Es gibt eine Krise, deshalb fehlt Geld.',
      ],
      optionsAreGerman: true,
      topic: 'nominal',
      explanation: 'السبب اسم مع حرف جر، لا جملة فيها فعل.',
    ),
    FillBlankExercise(
      sentence: 'Er wurde rot ___ Wut.',
      translation: 'احمرّ وجهه من الغضب.',
      answer: 'vor',
      distractors: ['aus', 'durch'],
      topic: 'ausvor',
      explanation: 'ردّة فعل في الجسم: [[vor Wut]].',
    ),
    FillBlankExercise(
      sentence: '___ Neugier öffnete sie den Brief.',
      translation: 'فتحت الرسالة فضولاً.',
      answer: 'Aus',
      distractors: ['Vor', 'Durch'],
      topic: 'ausvor',
      explanation: 'الشعور دفعها إلى فعل اختارته: [[aus Neugier]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Kind lachte vor Freude.',
      distractors: [
        'Das Kind lachte vor der Freude.',
        'Das Kind lachte aus die Freude.',
      ],
      optionsAreGerman: true,
      topic: 'ausvor',
      explanation: '[[vor]] هنا بلا أداة: [[vor Freude]].',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Wir zitterten ___ Kälte.]]',
      answer: 'vor',
      topic: 'ausvor',
      explanation: 'الارتجاف ردّة فعل في الجسم: [[vor Kälte]].',
    ),
    FillBlankExercise(
      sentence:
          'Weil der Gewinn gestiegen ist, … → Wegen des gestiegenen ___ …',
      translation: 'لأنّ الربح ارتفع … ← بسبب الربح المرتفع …',
      answer: 'Gewinns',
      distractors: ['Gewinn', 'Gewinne'],
      topic: 'transform',
      explanation: 'المفرد المذكّر في Genitiv ينتهي بـ[[-s]]: [[des Gewinns]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'weil das Wetter schlecht ist',
      answer: 'wegen des schlechten Wetters',
      distractors: [
        'wegen das Wetter schlecht',
        'wegen des Wetters ist schlecht',
      ],
      optionsAreGerman: true,
      topic: 'transform',
      explanation: 'الصفة تنتقل إلى ما قبل الاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة بـ[[weil]]:',
      german: 'wegen ihrer Krankheit',
      answer: 'weil sie krank ist',
      distractors: ['weil ihre krank ist', 'weil sie ist krank'],
      optionsAreGerman: true,
      topic: 'transform',
      explanation: 'الاسم [[Krankheit]] يصير الصفة [[krank]] مع [[sein]].',
    ),
    TypingExercise(
      prompt:
          'حوّل الفعل إلى اسم: [[Die Preise steigen an. → der ___ der '
          'Preise]]',
      answer: 'Anstieg',
      topic: 'transform',
      explanation: 'التحويل: [[ansteigen → der Anstieg]].',
    ),
    FillBlankExercise(
      sentence: '___ einen Sturm fiel der Strom aus.',
      translation: 'انقطع التيّار بسبب عاصفة.',
      answer: 'Durch',
      distractors: ['Aus', 'Vor'],
      topic: 'durch',
      explanation: 'سبب مباشر مع Akkusativ: [[durch einen Sturm]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Durch den Brand entstand großer Schaden.',
      distractors: [
        'Durch dem Brand entstand großer Schaden.',
        'Durch des Brandes entstand großer Schaden.',
      ],
      optionsAreGerman: true,
      topic: 'durch',
      explanation: '[[durch]] مع Akkusativ: [[den Brand]].',
    ),
    WordOrderExercise(
      sentence: 'Durch seine Hilfe fand sie Arbeit.',
      translation: 'وجدت عملاً بفضل مساعدته.',
      topic: 'durch',
      explanation: '[[durch seine Hilfe]] أولاً، ثم الفعل [[fand]].',
    ),
  ],
  words: b2NominalCausalWords,
);

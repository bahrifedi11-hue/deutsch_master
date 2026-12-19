import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_consequence.dart';

const b1Consequence = Lesson(
  id: 'b1-19-consequence',
  levelCode: 'B1',
  title: 'توفير الطاقة: النتيجة والطريقة',
  titleGerman: 'Konsekutiv- und Modalsätze: sodass und indem',
  sections: [
    ExplanationSection(
      title: 'sodass: النتيجة',
      body:
          '[[sodass]] (بحيث / فـ) تبدأ جملة فرعية فيها نتيجة ما قبلها، '
          'وتأتي دائماً بعد الجملة الرئيسية:',
      phrases: [
        Phrase(
          'Es war sehr kalt, sodass wir die Heizung anmachten.',
          'كان الجوّ بارداً جدّاً فشغّلنا التدفئة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'so … dass: النتيجة مع صفة',
      body:
          'إذا أردنا التشديد على درجة الصفة، نضع [[so]] قبلها و[[dass]] '
          'بعد الفاصلة:',
      phrases: [
        Phrase(
          'Es war so kalt, dass wir die Heizung anmachten.',
          'كان الجوّ بارداً إلى درجة أنّنا شغّلنا التدفئة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'indem: الطريقة',
      body:
          '[[indem]] (عن طريق أن) تجيب عن السؤال [[Wie?]]. والفعل المصرَّف '
          'في الآخر:',
      phrases: [
        Phrase(
          'Man spart Energie, indem man das Licht ausschaltet.',
          'يوفّر المرء الطاقة بإطفاء الضوء.',
        ),
        Phrase(
          'Wie lernst du Wörter? – Indem ich sie laut lese.',
          'كيف تتعلّم الكلمات؟ – بقراءتها بصوت عالٍ.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'قارن',
      body:
          '[[Er trainiert viel, sodass er stark wird.]] النتيجة: صار '
          'قوياً.\n'
          '[[Er wird stark, indem er viel trainiert.]] الطريقة: يتمرّن '
          'كثيراً.',
    ),
  ],
  examples: [
    Phrase(
      'Der Strom fiel aus, sodass wir Kerzen brauchten.',
      'انقطعت الكهرباء فاحتجنا إلى شموع.',
    ),
    Phrase(
      'Die Rechnung war so hoch, dass wir erschraken.',
      'كانت الفاتورة مرتفعة إلى درجة أنّنا فزعنا.',
    ),
    Phrase(
      'Wir sparen Wasser, indem wir nur kurz duschen.',
      'نوفّر الماء بالاستحمام لمدّة قصيرة.',
    ),
    Phrase(
      'Das Haus ist so warm, dass man keine Heizung braucht.',
      'البيت دافئ إلى درجة أنّه لا حاجة إلى التدفئة.',
    ),
    Phrase(
      'Man schützt die Umwelt, indem man weniger Auto fährt.',
      'يحمي المرء البيئة بالتقليل من قيادة السيّارة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Bus kam nicht, ___ ich zu Fuß gehen musste.',
      translation: 'لم تأتِ الحافلة، فاضطررت إلى المشي.',
      answer: 'sodass',
      distractors: ['indem', 'obwohl'],
      explanation: 'المشي نتيجة عدم مجيء الحافلة: [[sodass]].',
    ),
    FillBlankExercise(
      sentence: 'Man spart Geld, ___ man zu Hause kocht.',
      translation: 'يوفّر المرء المال بالطبخ في البيت.',
      answer: 'indem',
      distractors: ['sodass', 'obwohl'],
      explanation: 'الطبخ في البيت هو الطريقة: [[indem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es war so laut, dass ich nichts hörte.',
      distractors: [
        'Es war so laut, dass ich hörte nichts.',
        'Es war laut so, dass ich nichts hörte.',
      ],
      optionsAreGerman: true,
      explanation: '[[so]] قبل الصفة، والفعل في آخر جملة [[dass]].',
    ),
    WordOrderExercise(
      sentence: 'Er hilft uns, indem er die Kinder abholt.',
      translation: 'يساعدنا بأن يأخذ الأطفال من المدرسة.',
      explanation:
          '[[indem]] بعد الفاصلة، والفعل [[abholt]] في الآخر كلمة واحدة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Film war ___ langweilig, dass ich einschlief.]]',
      answer: 'so',
      explanation: '[[so]] + صفة، ثمّ [[dass]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Fenster war offen, ___ es im Zimmer kalt wurde.',
      translation: 'كانت النافذة مفتوحة، فصارت الغرفة باردة.',
      answer: 'sodass',
      distractors: ['indem', 'damit'],
      topic: 'sodass',
    ),
    FillBlankExercise(
      sentence: 'Du kannst Strom sparen, ___ du die Geräte ausmachst.',
      translation: 'يمكنك توفير الكهرباء بإطفاء الأجهزة.',
      answer: 'indem',
      distractors: ['sodass', 'obwohl'],
      topic: 'indem',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Die Tasche war ___, dass ich sie nicht tragen konnte.]]',
      answer: 'so schwer',
      distractors: ['schwer so', 'sehr schwer'],
      optionsAreGerman: true,
      topic: 'so-dass',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الطريقة؟',
      german: 'Ich lerne Deutsch, indem ich Filme sehe.',
      answer: 'Filme sehen',
      distractors: ['Deutsch lernen', 'einen Kurs besuchen'],
      optionsAreGerman: true,
      topic: 'indem',
    ),
    WordOrderExercise(
      sentence: 'Er sprach so leise, dass niemand ihn verstand.',
      translation: 'تكلّم بصوت منخفض إلى درجة أنّ أحداً لم يفهمه.',
      topic: 'so-dass',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Es regnete stark, sodass das Fest nicht stattfinden ___.',
      translation: 'أمطرت بغزارة، فلم يمكن إقامة الحفل.',
      answer: 'konnte',
      distractors: ['können', 'kann'],
      topic: 'sodass',
      explanation:
          'الجملة الرئيسية في الماضي، والفعل المصرَّف في الآخر: [[konnte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما النتيجة؟',
      german:
          'Ich hatte den Schlüssel verloren, sodass ich draußen warten '
          'musste.',
      answer: 'Ich wartete draußen.',
      distractors: ['Ich fand den Schlüssel.', 'Ich verlor den Schlüssel.'],
      optionsAreGerman: true,
      topic: 'sodass',
      explanation: 'ما بعد [[sodass]] هو النتيجة.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Der Zug hatte Verspätung, ___ wir den Termin '
          'verpassten.]] (فـ / بحيث)',
      answer: 'sodass',
      topic: 'sodass',
      explanation: 'النتيجة: [[sodass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er war krank, sodass er nicht kam.',
      distractors: [
        'Er war krank, sodass er kam nicht.',
        'Sodass er nicht kam, er war krank.',
      ],
      optionsAreGerman: true,
      topic: 'sodass',
      explanation: 'الفعل في الآخر، وجملة [[sodass]] تأتي دائماً ثانياً.',
    ),
    WordOrderExercise(
      sentence: 'Das Licht ging aus, sodass niemand etwas sah.',
      translation: 'انطفأ الضوء، فلم يرَ أحد شيئاً.',
      topic: 'sodass',
      explanation:
          '[[sodass]] ثمّ الفاعل [[niemand]]، والفعل [[sah]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Wasser ist ___ kalt, dass niemand schwimmen will.',
      translation: 'الماء بارد إلى درجة أنّ أحداً لا يريد السباحة.',
      answer: 'so',
      distractors: ['sehr', 'zu'],
      topic: 'so-dass',
      explanation: 'مع [[dass]] بعد الفاصلة نستعمل [[so]] قبل الصفة.',
    ),
    FillBlankExercise(
      sentence: 'Er fuhr so schnell, ___ ich Angst bekam.',
      translation: 'قاد بسرعة إلى درجة أنّني خفت.',
      answer: 'dass',
      distractors: ['damit', 'weil'],
      topic: 'so-dass',
      explanation: '[[so schnell … dass]]: درجة ثمّ نتيجة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich war so müde, ___ ich sofort einschlief.]]',
      answer: 'dass',
      topic: 'so-dass',
      explanation: '[[so]] + صفة + [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'حوّل: [[Das Essen war sehr scharf, sodass ich viel Wasser '
          'trank.]]',
      answer: 'Das Essen war so scharf, dass ich viel Wasser trank.',
      distractors: [
        'Das Essen war scharf, so ich trank viel Wasser.',
        'Das Essen war so scharf, dass ich trank viel Wasser.',
      ],
      optionsAreGerman: true,
      topic: 'so-dass',
      explanation:
          'نضع [[so]] قبل الصفة، و[[dass]] بعد الفاصلة، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Das Buch ist so spannend, dass ich nicht aufhören kann.',
      translation: 'الكتاب مشوّق إلى درجة أنّني لا أستطيع التوقّف.',
      topic: 'so-dass',
      explanation:
          'في آخر جملة [[dass]] المصدر ثمّ الفعل المساعد: [[aufhören '
          'kann]].',
    ),
    FillBlankExercise(
      sentence: 'Sie bleibt gesund, indem sie viel Sport ___.',
      translation: 'تحافظ على صحّتها بممارسة الرياضة كثيراً.',
      answer: 'macht',
      distractors: ['machen', 'zu machen'],
      topic: 'indem',
      explanation: 'بعد [[indem]] فعل مصرَّف في الآخر: [[sie … macht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يناسب جملة [[indem]]؟',
      answer: 'Wie?',
      distractors: ['Wozu?', 'Wann?'],
      optionsAreGerman: true,
      topic: 'indem',
      explanation: '[[indem]] تشرح الطريقة: كيف؟',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich halte das Haus warm, ___ ich die Fenster '
          'schließe.]] (عن طريق أن)',
      answer: 'indem',
      topic: 'indem',
      explanation: 'الطريقة: [[indem]].',
    ),
    WordOrderExercise(
      sentence: 'Man lernt eine Sprache, indem man sie spricht.',
      translation: 'يتعلّم المرء اللغة بالتكلّم بها.',
      topic: 'indem',
      explanation: '[[indem]] ثمّ [[man]]، والفعل [[spricht]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt:
          'طريقة أم نتيجة؟ أكمل: [[Er weckt mich, ___ er laut Musik '
          'macht.]]',
      answer: 'indem',
      distractors: ['sodass', 'obwohl'],
      optionsAreGerman: true,
      topic: 'indem',
      explanation: 'الموسيقى العالية هي الطريقة التي يوقظني بها.',
    ),
  ],
  words: b1ConsequenceWords,
);

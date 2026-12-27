import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_travel_problems.dart';

const a2TravelProblems = Lesson(
  id: 'a2-29-travel-problems',
  levelCode: 'A2',
  title: 'مشاكل في الطريق: deshalb و trotzdem',
  titleGerman: 'Probleme unterwegs: deshalb und trotzdem',
  sections: [
    ExplanationSection(
      title: 'نتيجة متوقّعة أم غير متوقّعة؟',
      body:
          '[[deshalb]] (لذلك): النتيجة التي ننتظرها.\n'
          '[[trotzdem]] (مع ذلك): النتيجة التي لا ننتظرها.',
      phrases: [
        Phrase(
          'Der Zug ist ausgefallen, deshalb nehmen wir den Bus.',
          'أُلغي القطار، لذلك نأخذ الحافلة.',
        ),
        Phrase(
          'Es gab eine Panne, trotzdem sind wir pünktlich angekommen.',
          'تعطّلت السيّارة، ومع ذلك وصلنا في الموعد.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفعل بعده مباشرة',
      body:
          'الكلمتان في المكان الأوّل من الجملة الثانية، والفعل المصرَّف '
          'بعدهما مباشرة، ثمّ الفاعل:\n'
          '[[…, trotzdem fahren wir los.]]\n'
          'ويمكن أن تأتي بعد نقطة: [[Es regnet. Trotzdem gehen wir spazieren.]]',
    ),
    ExplanationSection(
      title: 'الفرق مع weil',
      body:
          '[[weil]] يرسل الفعل إلى الآخر، وهو للسبب:\n'
          '[[Wir nehmen den Bus, weil der Zug ausgefallen ist.]]\n'
          '[[deshalb]] للنتيجة: [[Der Zug ist ausgefallen, deshalb nehmen wir '
          'den Bus.]]',
    ),
  ],
  examples: [
    Phrase(
      'Die Piloten streiken, deshalb fällt unser Flug aus.',
      'الطيّارون مُضربون، لذلك أُلغيت رحلتنا.',
    ),
    Phrase(
      'Mein Koffer ist verloren, trotzdem bin ich gut gelaunt.',
      'حقيبتي ضائعة، ومع ذلك مزاجي جيّد.',
    ),
    Phrase(
      'Es gibt eine Baustelle, deshalb müssen wir die Umleitung fahren.',
      'هناك ورشة أشغال، لذلك علينا أن نسلك التحويلة.',
    ),
    Phrase(
      'Der Zug hatte Verspätung. Trotzdem habe ich den Anschluss bekommen.',
      'تأخّر القطار. ومع ذلك لحقت بالقطار الموالي.',
    ),
    Phrase(
      'Ich hatte eine Reiseversicherung, deshalb habe ich das Geld '
          'zurückbekommen.',
      'كان عندي تأمين سفر، لذلك استرجعت المال.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Bus kommt nicht, ___ nehmen wir ein Taxi.',
      translation: 'الحافلة لا تأتي، لذلك نأخذ سيّارة أجرة.',
      answer: 'deshalb',
      distractors: ['trotzdem', 'weil'],
      explanation: 'نتيجة متوقّعة: [[deshalb]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das Wetter war schlecht, ___ war der Urlaub schön.]]',
      answer: 'trotzdem',
      distractors: ['deshalb', 'weil'],
      optionsAreGerman: true,
      explanation: 'نتيجة غير متوقّعة: [[trotzdem]].',
    ),
    FillBlankExercise(
      sentence: 'Wir hatten eine Panne, trotzdem ___ wir pünktlich.',
      translation: 'تعطّلت السيّارة، ومع ذلك كنّا في الموعد.',
      answer: 'waren',
      distractors: ['wir waren', 'sind gewesen'],
      explanation: 'بعد [[trotzdem]] الفعل مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Es regnet, trotzdem gehen wir spazieren.',
      translation: 'إنّها تمطر، ومع ذلك نتمشّى.',
      explanation: '[[trotzdem gehen wir]]: الفعل ثمّ الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Der Flug ist storniert, ___ bekommen wir das Geld '
          'zurück.]] (لذلك)',
      answer: 'deshalb',
      explanation: 'نتيجة متوقّعة: [[deshalb]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Es gibt einen Streik, ___ fahren keine Züge.',
      translation: 'هناك إضراب، لذلك لا تسير القطارات.',
      answer: 'deshalb',
      distractors: ['trotzdem', 'denn'],
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Ich war krank, ___ bin ich zur Arbeit gegangen.',
      translation: 'كنت مريضاً، ومع ذلك ذهبت إلى العمل.',
      answer: 'trotzdem',
      distractors: ['deshalb', 'weil'],
      topic: 'meaning',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Zug ist ausgefallen, deshalb kommen wir später.',
      distractors: [
        'Der Zug ist ausgefallen, deshalb wir kommen später.',
        'Der Zug ist ausgefallen, deshalb wir später kommen.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Der Koffer ist weg, trotzdem bleibe ich ruhig.',
      translation: 'الحقيبة ضاعت، ومع ذلك أبقى هادئاً.',
      topic: 'word-order',
    ),
    FillBlankExercise(
      sentence: 'Wir sind zu spät, ___ der Zug Verspätung hatte.',
      translation: 'تأخّرنا لأنّ القطار كان متأخّراً.',
      answer: 'weil',
      distractors: ['deshalb', 'trotzdem'],
      topic: 'word-order',
    ),
  ],
  support: [
    // ── المعنى ──
    FillBlankExercise(
      sentence: 'Die Straße ist gesperrt, ___ fahren wir die Umleitung.',
      translation: 'الطريق مغلق، لذلك نسلك التحويلة.',
      answer: 'deshalb',
      distractors: ['trotzdem', 'weil'],
      topic: 'meaning',
      explanation: 'نتيجة متوقّعة: [[deshalb]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[trotzdem]]؟',
      answer: 'مع ذلك',
      distractors: ['لذلك', 'لأنّ'],
      topic: 'meaning',
      explanation: 'نتيجة لا ننتظرها.',
    ),
    FillBlankExercise(
      sentence: 'Das Hotel war teuer, ___ war das Zimmer schmutzig.',
      translation: 'كان الفندق غالياً، ومع ذلك كانت الغرفة متّسخة.',
      answer: 'trotzdem',
      distractors: ['deshalb', 'denn'],
      topic: 'meaning',
      explanation: 'غير متوقّع: [[trotzdem]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich habe den Anschluss verpasst, ___ komme ich später.]] '
          '(لذلك)',
      answer: 'deshalb',
      topic: 'meaning',
      explanation: '[[deshalb]] للنتيجة المتوقّعة.',
    ),
    WordOrderExercise(
      sentence: 'Es war kalt, trotzdem sind wir geschwommen.',
      translation: 'كان الجوّ بارداً، ومع ذلك سبحنا.',
      topic: 'meaning',
      explanation: 'غير متوقّع: [[trotzdem]].',
    ),
    FillBlankExercise(
      sentence: 'Ich hatte keine Versicherung, ___ musste ich alles bezahlen.',
      translation: 'لم يكن عندي تأمين، لذلك اضطررت إلى دفع كلّ شيء.',
      answer: 'deshalb',
      distractors: ['trotzdem', 'weil'],
      topic: 'meaning',
      explanation: 'نتيجة متوقّعة: [[deshalb]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir haben wenig Geld, ___ machen wir Urlaub.]]',
      answer: 'trotzdem',
      distractors: ['deshalb', 'denn'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'قليل من المال ومع ذلك عطلة: غير متوقّع.',
    ),
    // ── ترتيب الجملة ──
    FillBlankExercise(
      sentence: 'Der Reifen war platt, deshalb ___ wir zur Werkstatt gefahren.',
      translation: 'كان الإطار مثقوباً، لذلك ذهبنا إلى الورشة.',
      answer: 'sind',
      distractors: ['wir sind', 'haben'],
      topic: 'word-order',
      explanation: 'بعد [[deshalb]] الفعل مباشرة، و[[fahren]] مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يأتي بعد [[trotzdem]] مباشرة؟',
      answer: 'الفعل المصرَّف',
      distractors: ['الفاعل', 'المصدر'],
      topic: 'word-order',
      explanation:
          '[[trotzdem]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[trotzdem fahren wir]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben uns beschwert, ___ das Zimmer zu laut war.',
      translation: 'اشتكينا لأنّ الغرفة كانت صاخبة جدّاً.',
      answer: 'weil',
      distractors: ['deshalb', 'trotzdem'],
      topic: 'word-order',
      explanation: 'الفعل [[war]] في الآخر، إذن [[weil]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالفعل: [[Es gab einen Stau, trotzdem ___ wir pünktlich.]] '
          '(sein، الماضي)',
      answer: 'waren',
      topic: 'word-order',
      explanation:
          '[[trotzdem]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[trotzdem waren wir]].',
    ),
    WordOrderExercise(
      sentence: 'Der Flug fällt aus, deshalb bleiben wir im Hotel.',
      translation: 'أُلغيت الرحلة، لذلك نبقى في الفندق.',
      topic: 'word-order',
      explanation:
          '[[deshalb]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[deshalb bleiben wir]].',
    ),
    FillBlankExercise(
      sentence: 'Mein Pass ist abgelaufen. ___ kann ich nicht fliegen.',
      translation: 'جوازي منتهي الصلاحية. لذلك لا أستطيع السفر بالطائرة.',
      answer: 'Deshalb',
      distractors: ['Trotzdem', 'Weil'],
      topic: 'word-order',
      explanation: 'بعد نقطة: [[Deshalb kann ich …]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es gab eine Umleitung, trotzdem sind wir pünktlich.',
      distractors: [
        'Es gab eine Umleitung, trotzdem wir sind pünktlich.',
        'Es gab eine Umleitung, trotzdem wir pünktlich sind.',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation:
          '[[trotzdem]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[trotzdem sind wir]].',
    ),
    FillBlankExercise(
      sentence:
          'Der Koffer ist nicht angekommen, deshalb ___ ich zum Fundbüro.',
      translation: 'لم تصل الحقيبة، لذلك أذهب إلى مكتب المفقودات.',
      answer: 'gehe',
      distractors: ['ich gehe', 'gehen'],
      topic: 'word-order',
      explanation:
          '[[deshalb]] في المكان الأول، فيأتي الفعل بعدها مباشرة ثم الفاعل: '
          '[[deshalb gehe ich]].',
    ),
  ],
  words: a2TravelProblemsWords,
);

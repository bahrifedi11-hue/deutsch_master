import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_wenn.dart';

const a2Wenn = Lesson(
  id: 'a2-20-wenn',
  levelCode: 'A2',
  title: 'الشرط: wenn',
  titleGerman: 'Nebensätze mit wenn',
  sections: [
    ExplanationSection(
      title: 'wenn للشرط',
      body:
          '[[wenn]] (إذا) تفتح جملة فرعية، والفعل المصرَّف في آخرها:\n'
          '[[Ich gehe zur Bank, wenn ich Geld brauche.]]\n'
          '[[Du bekommst Zinsen, wenn du Geld sparst.]]',
    ),
    ExplanationSection(
      title: 'إذا بدأت الجملة بـ wenn',
      body:
          'بعد الفاصلة يأتي الفعل الرئيسي أوّلاً، ثمّ الفاعل. ويمكن أن '
          'نضع [[dann]] قبله:',
      phrases: [
        Phrase(
          'Wenn du Geld brauchst, gehst du zum Geldautomaten.',
          'إذا احتجت مالاً تذهب إلى الصرّاف الآلي.',
        ),
        Phrase(
          'Wenn das Geld knapp ist, (dann) spare ich.',
          'إذا كان المال شحيحاً (فإنّي) أوفّر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'falls',
      body:
          '[[falls]] بمعنى «في حال»، وترتيبها مثل [[wenn]]:\n'
          '[[Falls Sie Fragen haben, rufen Sie uns an.]]',
    ),
  ],
  examples: [
    Phrase(
      'Wenn ich mein Gehalt bekomme, bezahle ich die Miete.',
      'عندما أتقاضى راتبي أدفع الإيجار.',
    ),
    Phrase(
      'Du musst deine PIN eingeben, wenn du Geld abhebst.',
      'يجب أن تدخل رقمك السرّي إذا سحبت مالاً.',
    ),
    Phrase(
      'Wenn du die IBAN hast, kannst du das Geld überweisen.',
      'إذا كان عندك رقم الحساب تستطيع تحويل المال.',
    ),
    Phrase(
      'Falls die Karte nicht funktioniert, zahle ich bar.',
      'في حال لم تعمل البطاقة أدفع نقداً.',
    ),
    Phrase(
      'Wenn man Schulden hat, sollte man weniger ausgeben.',
      'إذا كانت على المرء ديون فعليه أن ينفق أقلّ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich kaufe ein neues Handy, wenn ich mehr Geld ___.',
      translation: 'أشتري هاتفاً جديداً إذا كان عندي مال أكثر.',
      answer: 'habe',
      distractors: ['hat', 'bin'],
      explanation: 'الفعل في آخر جملة [[wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wenn ich Zeit habe, gehe ich zur Bank.',
      distractors: [
        'Wenn ich Zeit habe, ich gehe zur Bank.',
        'Wenn ich habe Zeit, gehe ich zur Bank.',
      ],
      optionsAreGerman: true,
      explanation: 'بعد جملة [[wenn]] في البداية: الفعل [[gehe]] أوّلاً.',
    ),
    FillBlankExercise(
      sentence: 'Wenn das Konto leer ist, ___ ich kein Geld abheben.',
      translation: 'إذا كان الحساب فارغاً لا أستطيع سحب المال.',
      answer: 'kann',
      distractors: ['ich kann', 'können'],
      explanation: 'الفعل الرئيسي يأتي مباشرة بعد الفاصلة: [[kann ich]].',
    ),
    WordOrderExercise(
      sentence: 'Ruf mich an, wenn du Hilfe brauchst.',
      translation: 'اتّصل بي إذا احتجت مساعدة.',
      explanation: '[[wenn du Hilfe brauchst]]: الفعل في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Wenn du Geld ___, musst du die PIN eingeben.]] '
          '(abheben)',
      answer: 'abhebst',
      explanation: 'الفعل المنفصل يتّصل في الآخر: [[abhebst]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir fahren in den Urlaub, wenn wir genug Geld gespart ___.',
      translation: 'نسافر في عطلة عندما نكون قد وفّرنا مالاً كافياً.',
      answer: 'haben',
      distractors: ['hat', 'sind'],
      topic: 'wenn-order',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich zahle bar, wenn die Karte nicht funktioniert.',
      distractors: [
        'Ich zahle bar, wenn die Karte funktioniert nicht.',
        'Ich zahle bar, wenn funktioniert die Karte nicht.',
      ],
      optionsAreGerman: true,
      topic: 'wenn-order',
    ),
    FillBlankExercise(
      sentence: 'Wenn du willst, ___ ich dir 20 Euro.',
      translation: 'إذا أردت أعطيك عشرين يورو.',
      answer: 'gebe',
      distractors: ['ich gebe', 'geben'],
      topic: 'main-clause',
    ),
    WordOrderExercise(
      sentence: 'Wenn das Geld knapp ist, kaufe ich weniger.',
      translation: 'إذا كان المال شحيحاً أشتري أقلّ.',
      topic: 'main-clause',
    ),
    FillBlankExercise(
      sentence: '___ Sie Fragen haben, rufen Sie die Bank an.',
      translation: 'في حال كانت لديك أسئلة اتّصل بالبنك.',
      answer: 'Falls',
      distractors: ['Deshalb', 'Denn'],
      topic: 'wenn-order',
    ),
  ],
  support: [
    // ── ترتيب wenn ──
    FillBlankExercise(
      sentence: 'Ich gehe zum Geldautomaten, wenn ich Bargeld ___.',
      translation: 'أذهب إلى الصرّاف الآلي إذا احتجت نقوداً.',
      answer: 'brauche',
      distractors: ['brauchen', 'braucht'],
      topic: 'wenn-order',
      explanation: 'الفعل [[brauche]] في آخر جملة [[wenn]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين الفعل المصرَّف في جملة [[wenn]]؟',
      answer: 'في آخرها',
      distractors: ['بعد [[wenn]] مباشرة', 'في أوّل الجملة'],
      topic: 'wenn-order',
      explanation: 'مثل [[weil]] و[[dass]]: [[…, wenn ich Zeit habe.]]',
    ),
    FillBlankExercise(
      sentence: 'Die Bank gibt dir einen Kredit, wenn du einen Job ___.',
      translation: 'البنك يعطيك قرضاً إذا كان لديك عمل.',
      answer: 'hast',
      distractors: ['hat', 'habe'],
      topic: 'wenn-order',
      explanation:
          'بعد [[wenn]] جملة فرعية، فيذهب الفعل المصرَّف إلى آخرها: [[wenn du '
          'einen Job hast]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich überweise das Geld, wenn ich die IBAN ___.]] '
          '(bekommen)',
      answer: 'bekomme',
      topic: 'wenn-order',
      explanation: '[[wenn ich … bekomme]]: الفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Ich spare Geld, wenn ich weniger ausgebe.',
      translation: 'أوفّر المال عندما أنفق أقلّ.',
      topic: 'wenn-order',
      explanation: '[[ausgeben]] يتّصل في الآخر: [[ausgebe]].',
    ),
    FillBlankExercise(
      sentence: 'Ruf die Bank an, falls die Karte weg ___.',
      translation: 'اتّصل بالبنك في حال ضاعت البطاقة.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'wenn-order',
      explanation: '[[falls]] مثل [[wenn]]: الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[falls]]؟',
      answer: 'في حال',
      distractors: ['لأنّ', 'لذلك'],
      topic: 'wenn-order',
      explanation: '[[falls]] قريبة من [[wenn]] للشرط.',
    ),
    // ── الجملة الرئيسية بعد wenn ──
    FillBlankExercise(
      sentence: 'Wenn ich mein Gehalt bekomme, ___ ich die Rechnung.',
      translation: 'عندما أتقاضى راتبي أدفع الفاتورة.',
      answer: 'bezahle',
      distractors: ['ich bezahle', 'bezahlen'],
      topic: 'main-clause',
      explanation: 'بعد جملة [[wenn]]: الفعل أوّلاً ثمّ الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wenn es regnet, nehme ich den Bus.',
      distractors: [
        'Wenn es regnet, ich nehme den Bus.',
        'Wenn regnet es, nehme ich den Bus.',
      ],
      optionsAreGerman: true,
      topic: 'main-clause',
      explanation: '[[…, nehme ich]]: الفعل مباشرة بعد الفاصلة.',
    ),
    FillBlankExercise(
      sentence: 'Wenn du Schulden hast, ___ du sparen.',
      translation: 'إذا كانت عليك ديون يجب أن توفّر.',
      answer: 'musst',
      distractors: ['du musst', 'müssen'],
      topic: 'main-clause',
      explanation:
          'جملة [[wenn]] كلّها في المكان الأول، فتبدأ الجملة الرئيسية بالفعل '
          'بعد الفاصلة: [[…, musst du sparen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالكلمة التي يمكن أن تأتي بعد الفاصلة: '
          '[[Wenn ich Zeit habe, ___ gehe ich zur Bank.]]',
      answer: 'dann',
      topic: 'main-clause',
      explanation: 'يمكن أن نضع [[dann]] قبل الفعل الرئيسي.',
    ),
    WordOrderExercise(
      sentence: 'Wenn ich Geld abhebe, nehme ich die Quittung mit.',
      translation: 'عندما أسحب المال آخذ الإيصال معي.',
      topic: 'main-clause',
      explanation:
          'جملة [[wenn]] كلّها في المكان الأول، فتبدأ الجملة الرئيسية بالفعل '
          'بعد الفاصلة: [[…, nehme ich … mit]].',
    ),
    FillBlankExercise(
      sentence: 'Falls Sie Hilfe brauchen, ___ Sie bitte die Hotline an.',
      translation: 'في حال احتجت مساعدة اتّصل بخطّ الخدمة من فضلك.',
      answer: 'rufen',
      distractors: ['Sie rufen', 'ruft'],
      topic: 'main-clause',
      explanation:
          'جملة [[falls]] كلّها في المكان الأول، فتبدأ الجملة الرئيسية بالفعل '
          'بعد الفاصلة: [[…, rufen Sie … an]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wenn das Wetter schön ist, ___]]',
      answer: 'gehen wir spazieren.',
      distractors: ['wir gehen spazieren.', 'spazieren wir gehen.'],
      optionsAreGerman: true,
      topic: 'main-clause',
      explanation: 'الفعل [[gehen]] أوّلاً بعد الفاصلة.',
    ),
    FillBlankExercise(
      sentence: 'Wenn der Automat kaputt ist, ___ ich in die Bank.',
      translation: 'إذا كان الصرّاف معطّلاً أدخل البنك.',
      answer: 'gehe',
      distractors: ['ich gehe', 'geht'],
      topic: 'main-clause',
      explanation:
          'جملة [[wenn]] كلّها في المكان الأول، فتبدأ الجملة الرئيسية بالفعل '
          'بعد الفاصلة: [[…, gehe ich]].',
    ),
  ],
  words: a2WennWords,
);

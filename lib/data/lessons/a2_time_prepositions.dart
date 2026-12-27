import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_time_prepositions.dart';

const a2TimePrepositions = Lesson(
  id: 'a2-08-time-prepositions',
  levelCode: 'A2',
  title: 'حروف الجرّ الزمنية',
  titleGerman: 'Temporale Präpositionen',
  sections: [
    ExplanationSection(
      title: 'am، im، um',
      body: 'ثلاثة حروف للوقت:',
      phrases: [
        Phrase(
          'am Montag · am 3. Mai · am Abend',
          'الأيام والتواريخ وأجزاء اليوم',
        ),
        Phrase('im Mai · im Sommer · im Jahr 2020', 'الشهور والفصول'),
        Phrase('um acht Uhr · um Mitternacht', 'الساعة'),
      ],
    ),
    ExplanationSection(
      title: 'vor، nach، seit + Dativ',
      body:
          '[[vor]]: قبل ([[vor dem Kurs]]) أو منذ مدّة في الماضي '
          '([[vor zwei Jahren]]).\n'
          '[[nach]]: بعد ([[nach der Arbeit]]).\n'
          '[[seit]]: منذ، والشيء ما زال مستمرّاً، والفعل في المضارع: '
          '[[Ich lerne seit einem Jahr Deutsch.]]',
    ),
    ExplanationSection(
      title: 'in، ab، von … bis، für',
      body:
          '[[in]] + Dativ: بعد مدّة في المستقبل: [[in zwei Wochen]].\n'
          '[[ab]]: ابتداءً من: [[ab Montag]]، [[ab nächster Woche]].\n'
          '[[von … bis]]: من … إلى: [[von 9 bis 12 Uhr]].\n'
          '[[für]] + Akkusativ: مدّة مخطّطة: [[für drei Monate]].',
    ),
  ],
  examples: [
    Phrase(
      'Der Kurs beginnt am Montag um 18 Uhr.',
      'الدورة تبدأ يوم الاثنين في السادسة مساءً.',
    ),
    Phrase(
      'Ich mache seit einem Jahr eine Weiterbildung.',
      'أتابع تكويناً منذ سنة.',
    ),
    Phrase('In drei Wochen ist die Prüfung.', 'بعد ثلاثة أسابيع الامتحان.'),
    Phrase(
      'Vor zwei Jahren habe ich einen Kurs für Anfänger besucht.',
      'قبل سنتين حضرت دورة للمبتدئين.',
    ),
    Phrase(
      'Der Unterricht ist von Montag bis Donnerstag.',
      'الحصص من الاثنين إلى الخميس.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Kurs beginnt ___ Oktober.',
      translation: 'الدورة تبدأ في أكتوبر.',
      answer: 'im',
      distractors: ['am', 'um'],
      explanation: 'الشهور مع [[im]]: [[im Oktober]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich lerne ___ drei Monaten Deutsch.]] (وما زلت)',
      answer: 'seit',
      distractors: ['vor', 'in'],
      optionsAreGerman: true,
      explanation: 'الاستمرار حتّى الآن: [[seit]].',
    ),
    FillBlankExercise(
      sentence: 'Wir treffen uns ___ halb acht.',
      translation: 'نلتقي في السابعة والنصف.',
      answer: 'um',
      distractors: ['am', 'im'],
      explanation: 'الساعة مع [[um]].',
    ),
    WordOrderExercise(
      sentence: 'Nach dem Unterricht gehe ich in die Bibliothek.',
      translation: 'بعد الحصّة أذهب إلى المكتبة.',
      explanation:
          '[[nach]] + Dativ: [[nach dem Unterricht]]، ثمّ الفعل ثانياً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Prüfung ist ___ zwei Wochen.]] (بعد أسبوعين)',
      answer: 'in',
      explanation: 'بعد مدّة في المستقبل: [[in zwei Wochen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das neue Semester beginnt ___ 1. September.',
      translation: 'الفصل الجديد يبدأ في الأوّل من سبتمبر.',
      answer: 'am',
      distractors: ['im', 'um'],
      topic: 'am-im-um',
    ),
    FillBlankExercise(
      sentence: '___ Winter gibt es einen Kurs für Fortgeschrittene.',
      translation: 'في الشتاء هناك دورة للمتقدّمين.',
      answer: 'Im',
      distractors: ['Am', 'Um'],
      topic: 'am-im-um',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe vor einem Jahr die Prüfung bestanden.',
      distractors: [
        'Ich habe seit einem Jahr die Prüfung bestanden.',
        'Ich habe vor ein Jahr die Prüfung bestanden.',
      ],
      optionsAreGerman: true,
      topic: 'vor-seit-in',
    ),
    FillBlankExercise(
      sentence: 'Sie unterrichtet ___ zehn Jahren an der Volkshochschule.',
      translation: 'تُدرّس منذ عشر سنوات في الجامعة الشعبية.',
      answer: 'seit',
      distractors: ['vor', 'für'],
      topic: 'vor-seit-in',
    ),
    FillBlankExercise(
      sentence: 'Der Kurs ist ___ Montag bis Freitag.',
      translation: 'الدورة من الاثنين إلى الجمعة.',
      answer: 'von',
      distractors: ['ab', 'seit'],
      topic: 'ab-von-bis',
    ),
  ],
  support: [
    // ── am / im / um ──
    FillBlankExercise(
      sentence: 'Der Unterricht endet ___ 12 Uhr.',
      translation: 'الحصّة تنتهي في الثانية عشرة.',
      answer: 'um',
      distractors: ['am', 'im'],
      topic: 'am-im-um',
      explanation: 'الساعة: [[um]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir haben ___ Wochenende frei.]]',
      answer: 'am',
      distractors: ['im', 'um'],
      optionsAreGerman: true,
      topic: 'am-im-um',
      explanation: 'الأيام وعطلة نهاية الأسبوع: [[am]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kurse beginnen wieder ___ Januar.',
      translation: 'الدورات تبدأ من جديد في يناير.',
      answer: 'im',
      distractors: ['am', 'um'],
      topic: 'am-im-um',
      explanation: 'الشهور: [[im]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich lerne immer ___ Abend.]]',
      answer: 'am',
      topic: 'am-im-um',
      explanation:
          'أجزاء اليوم: [[am Morgen, am Abend]] (لكن [[in der Nacht]]).',
    ),
    WordOrderExercise(
      sentence: 'Am Dienstag habe ich um neun Uhr Unterricht.',
      translation: 'يوم الثلاثاء عندي حصّة في التاسعة.',
      topic: 'am-im-um',
      explanation:
          'الأيام بـ[[am]]، والساعة بـ[[um]]: [[am Dienstag]] و[[um neun '
          'Uhr]].',
    ),
    // ── vor / seit / in ──
    FillBlankExercise(
      sentence: '___ einer Woche habe ich mich angemeldet.',
      translation: 'قبل أسبوع سجّلت.',
      answer: 'Vor',
      distractors: ['Seit', 'In'],
      topic: 'vor-seit-in',
      explanation: 'حدث انتهى في الماضي: [[vor einer Woche]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[in einem Monat]]؟',
      answer: 'بعد شهر',
      distractors: ['قبل شهر', 'منذ شهر'],
      topic: 'vor-seit-in',
      explanation: '[[in]] + مدّة: في المستقبل.',
    ),
    FillBlankExercise(
      sentence: 'Wir wohnen ___ 2019 in Köln.',
      translation: 'نسكن في كولونيا منذ 2019.',
      answer: 'seit',
      distractors: ['vor', 'in'],
      topic: 'vor-seit-in',
      explanation: 'ما زلنا نسكن: [[seit]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Zertifikat bekommen Sie ___ zwei Wochen.]]',
      answer: 'in',
      topic: 'vor-seit-in',
      explanation: 'في المستقبل: [[in zwei Wochen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich mache seit einem Jahr einen Kurs.',
      translation: 'أتابع دورة منذ سنة.',
      topic: 'vor-seit-in',
      explanation: '[[seit]] + Dativ + المضارع.',
    ),
    // ── ab / von … bis / für ──
    FillBlankExercise(
      sentence: '___ nächster Woche beginnt der Unterricht um neun.',
      translation: 'ابتداءً من الأسبوع القادم تبدأ الحصّة في التاسعة.',
      answer: 'Ab',
      distractors: ['Seit', 'Vor'],
      topic: 'ab-von-bis',
      explanation: 'بداية في المستقبل تستمرّ: [[ab]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich fahre ___ drei Wochen nach Spanien.]] (مدّة مخطّطة)',
      answer: 'für',
      distractors: ['seit', 'vor'],
      optionsAreGerman: true,
      topic: 'ab-von-bis',
      explanation: 'مدّة مخطّطة: [[für]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Die Sprechstunde ist von 10 ___ 12 Uhr.',
      translation: 'ساعات الاستقبال من العاشرة إلى الثانية عشرة.',
      answer: 'bis',
      distractors: ['zu', 'nach'],
      topic: 'ab-von-bis',
      explanation: 'البداية بـ[[von]] والنهاية بـ[[bis]]: [[von … bis]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ Montag bin ich im Urlaub.]] (ابتداءً من)',
      answer: 'ab',
      topic: 'ab-von-bis',
      explanation: '[[ab Montag]]: ابتداءً من الاثنين.',
    ),
    WordOrderExercise(
      sentence: 'Der Kurs dauert von Mai bis Juli.',
      translation: 'الدورة تدوم من مايو إلى يوليو.',
      topic: 'ab-von-bis',
      explanation:
          'المدّة لها بداية بـ[[von]] ونهاية بـ[[bis]]، ومع الشهور لا نضع '
          'أداة: [[von Mai bis Juli]].',
    ),
  ],
  words: a2TimePrepositionsWords,
);

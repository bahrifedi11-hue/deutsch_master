import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_modal_verbs_2.dart';

const a1ModalVerbs2 = Lesson(
  id: 'a1-17-modal-verbs-2',
  levelCode: 'A1',
  titleArabic: 'الأفعال المساعدة (2): müssen، dürfen، sollen',
  titleGerman: 'Modalverben 2',
  sections: [
    ExplanationSection(
      title: 'müssen: يجب',
      body:
          '[[müssen]] للضرورة: [[Ich muss heute arbeiten.]]\n'
          'تنبيه مهمّ: [[nicht müssen]] تعني «لا داعي»، وليس «ممنوع»: '
          '[[Du musst nicht kommen.]] = لا داعي أن تأتي.',
      phrases: [
        Phrase('ich muss · du musst · er muss', 'يجب عليّ · عليك · عليه'),
        Phrase(
          'wir müssen · ihr müsst · sie müssen',
          'يجب علينا · عليكم · عليهم',
        ),
      ],
    ),
    ExplanationSection(
      title: 'dürfen: مسموح',
      body:
          '[[dürfen]] للإذن: [[Darf ich hier parken?]] = هل يُسمح لي بالوقوف هنا؟\n'
          'و[[nicht dürfen]] = ممنوع: [[Hier darf man nicht rauchen.]]',
      phrases: [
        Phrase('ich darf · du darfst · er darf', 'يُسمح لي · لك · له'),
        Phrase('wir dürfen · ihr dürft · sie dürfen', 'يُسمح لنا · لكم · لهم'),
      ],
    ),
    ExplanationSection(
      title: 'sollen: طلب من شخص آخر',
      body:
          '[[sollen]] لنصيحة أو تعليمات يقولها شخص آخر: '
          '[[Der Arzt sagt, ich soll viel trinken.]]\n'
          'وفي السؤال نطلب بها رأياً: [[Soll ich das Fenster aufmachen?]] '
          '(هل أفتح النافذة؟)',
      phrases: [
        Phrase(
          'ich soll · du sollst · er soll',
          'عليّ · عليك · عليه (حسب طلب أحد)',
        ),
        Phrase('wir sollen · ihr sollt · sie sollen', 'علينا · عليكم · عليهم'),
      ],
    ),
    ExplanationSection(
      title: 'man: الضمير العامّ',
      body:
          '[[man]] يعني «أيّ شخص» أو «الناس»، ويأخذ تصريف [[er]]: '
          '[[Hier darf man parken.]] · [[Im Amt muss man warten.]]',
    ),
  ],
  examples: [
    Phrase(
      'Im Amt muss man oft lange warten.',
      'في المكتب الحكومي يجب الانتظار طويلاً غالباً.',
    ),
    Phrase('Hier darf man nicht parken.', 'الوقوف ممنوع هنا.'),
    Phrase(
      'Sie müssen das Formular unterschreiben.',
      'يجب أن توقّع الاستمارة.',
    ),
    Phrase(
      'Du musst nicht warten. Ich komme allein.',
      'لا داعي أن تنتظر. سآتي وحدي.',
    ),
    Phrase(
      'Die Ärztin sagt, ich soll im Bett bleiben.',
      'الطبيبة تقول إنّ عليّ البقاء في السرير.',
    ),
    Phrase('Darf ich Sie etwas fragen?', 'هل يُسمح لي أن أسألك شيئاً؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ morgen früh aufstehen.',
      translation: 'يجب أن أنهض مبكّراً غداً.',
      answer: 'muss',
      distractors: ['müsse', 'musst'],
      explanation: '[[müssen]] مع [[ich]]: [[muss]] بلا نهاية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Du musst heute nicht kochen.',
      answer: 'لا داعي أن تطبخ اليوم.',
      distractors: ['ممنوع أن تطبخ اليوم.', 'يجب أن تطبخ اليوم.'],
      explanation:
          '[[nicht müssen]] = لا داعي. أما «ممنوع» فهي [[nicht dürfen]].',
    ),
    FillBlankExercise(
      sentence: 'Hier ___ man nicht rauchen.',
      translation: 'التدخين ممنوع هنا.',
      answer: 'darf',
      distractors: ['muss', 'dürft'],
      explanation:
          '«ممنوع» = [[nicht dürfen]]. و[[man]] يأخذ تصريف [[er]]: [[darf]].',
    ),
    FillBlankExercise(
      sentence: 'Der Arzt sagt, ich ___ viel schlafen.',
      translation: 'الطبيب يقول إنّ عليّ أن أنام كثيراً.',
      answer: 'soll',
      distractors: ['darf', 'sollst'],
      explanation: 'نصيحة من شخص آخر (الطبيب): [[sollen]] ← [[ich soll]].',
    ),
    WordOrderExercise(
      sentence: 'Darf ich hier parken?',
      translation: 'هل يُسمح لي بالوقوف هنا؟',
      explanation: 'سؤال إذن: [[Darf ich …]] والمصدر [[parken]] في الآخر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir ___ das Formular ausfüllen.',
      translation: 'يجب أن نملأ الاستمارة.',
      answer: 'müssen',
      distractors: ['muss', 'müsst'],
      topic: 'muessen',
    ),
    MultipleChoiceExercise(
      prompt: 'لا داعي أن تحضر يوم السبت. أيّ جملة صحيحة؟',
      answer: 'Du musst am Samstag nicht kommen.',
      distractors: [
        'Du darfst am Samstag nicht kommen.',
        'Du sollst am Samstag kommen.',
      ],
      optionsAreGerman: true,
      topic: 'muessen',
    ),
    MultipleChoiceExercise(
      prompt: 'على باب المتحف لافتة: التصوير ممنوع. ماذا تعني؟',
      answer: 'Hier darf man nicht fotografieren.',
      distractors: [
        'Hier muss man nicht fotografieren.',
        'Hier soll man fotografieren.',
      ],
      optionsAreGerman: true,
      topic: 'duerfen',
    ),
    FillBlankExercise(
      sentence: 'Meine Mutter sagt, ich ___ mein Zimmer aufräumen.',
      translation: 'أمّي تقول إنّ عليّ أن أرتّب غرفتي.',
      answer: 'soll',
      distractors: ['darf', 'kann'],
      topic: 'sollen',
    ),
    FillBlankExercise(
      sentence: 'Im Kino ___ man leise sein.',
      translation: 'في السينما يجب أن يكون المرء هادئاً.',
      answer: 'muss',
      distractors: ['müssen', 'musst'],
      topic: 'man',
    ),
  ],
  support: [
    // ── müssen ──
    FillBlankExercise(
      sentence: '___ du heute arbeiten?',
      translation: 'هل يجب أن تعمل اليوم؟',
      answer: 'Musst',
      distractors: ['Muss', 'Müsst'],
      topic: 'muessen',
      explanation: '[[müssen]] مع [[du]]: [[musst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Sie müssen nicht warten.]]؟',
      answer: 'لا داعي أن تنتظر.',
      distractors: ['ممنوع أن تنتظر.', 'يجب أن تنتظر.'],
      topic: 'muessen',
      explanation: '[[nicht müssen]] = لا داعي.',
    ),
    WordOrderExercise(
      sentence: 'Wir müssen die Gebühr bezahlen.',
      translation: 'يجب أن ندفع الرسوم.',
      topic: 'muessen',
      explanation: '[[müssen]] ثانياً، و[[bezahlen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب [[müssen]] مع [[er]]',
      answer: 'muss',
      topic: 'muessen',
      explanation: '[[er muss]] بلا نهاية.',
    ),
    // ── dürfen ──
    FillBlankExercise(
      sentence: 'Kinder ___ hier nicht spielen.',
      translation: 'لا يُسمح للأطفال باللعب هنا.',
      answer: 'dürfen',
      distractors: ['darf', 'dürft'],
      topic: 'duerfen',
      explanation: 'الأطفال جمع ([[sie]]): [[dürfen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Hier dürfen Sie parken.',
      answer: 'مسموح لك بالوقوف هنا.',
      distractors: ['يجب أن تقف هنا.', 'لا داعي أن تقف هنا.'],
      topic: 'duerfen',
      explanation: '[[dürfen]] = مسموح.',
    ),
    FillBlankExercise(
      sentence: '___ ich das Fenster aufmachen? – Ja, gern.',
      translation: 'هل يُسمح لي بفتح النافذة؟ – نعم، تفضّل.',
      answer: 'Darf',
      distractors: ['Muss', 'Darfst'],
      topic: 'duerfen',
      explanation: 'نطلب الإذن بـ[[Darf ich …?]]',
    ),
    TypingExercise(
      prompt: 'اكتب [[dürfen]] مع [[du]]',
      answer: 'darfst',
      topic: 'duerfen',
      explanation: '[[du darfst]]: حرف العلّة [[a]] في المفرد.',
    ),
    // ── sollen ──
    FillBlankExercise(
      sentence: 'Die Lehrerin sagt, wir ___ die Übung machen.',
      translation: 'المعلّمة تقول إنّ علينا حلّ التمرين.',
      answer: 'sollen',
      distractors: ['soll', 'sollt'],
      topic: 'sollen',
      explanation: 'تعليمات من المعلّمة: [[wir sollen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'تسأل صديقك: هل أُحضر الخبز؟',
      answer: 'Soll ich Brot mitbringen?',
      distractors: ['Muss ich Brot mitbringen?', 'Darf ich Brot mitbringen?'],
      optionsAreGerman: true,
      topic: 'sollen',
      explanation: 'نسأل عن رغبة الآخر بـ[[Soll ich …?]]',
    ),
    WordOrderExercise(
      sentence: 'Der Arzt sagt, du sollst Tabletten nehmen.',
      translation: 'الطبيب يقول إنّ عليك أن تأخذ الأقراص.',
      topic: 'sollen',
      explanation: '[[du sollst]] لأنّ الطلب من الطبيب.',
    ),
    // ── man ──
    FillBlankExercise(
      sentence: 'Hier ___ man gut essen.',
      translation: 'هنا يمكن للمرء أن يأكل جيداً.',
      answer: 'kann',
      distractors: ['können', 'kannst'],
      topic: 'man',
      explanation: '[[man]] يأخذ تصريف [[er]]: [[man kann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Im Museum darf man nicht essen.',
      answer: 'الأكل ممنوع في المتحف.',
      distractors: ['الرجل لا يأكل في المتحف.', 'لا داعي للأكل في المتحف.'],
      topic: 'man',
      explanation: '[[man]] ضمير عامّ (أيّ شخص)، وليس [[der Mann]] (الرجل).',
    ),
    FillBlankExercise(
      sentence: 'Im Amt muss ___ eine Nummer ziehen.',
      translation: 'في المكتب الحكومي يجب أن يأخذ المرء رقماً.',
      answer: 'man',
      distractors: ['Mann', 'men'],
      topic: 'man',
      explanation: '[[man]] بحرف صغير و[[n]] واحدة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wie schreibt ___ das?]] (كيف يُكتب هذا؟)',
      answer: 'man',
      topic: 'man',
      explanation: '[[man]] للسؤال العامّ: [[Wie schreibt man das?]]',
    ),
  ],
  words: a1ModalVerbs2Words,
);

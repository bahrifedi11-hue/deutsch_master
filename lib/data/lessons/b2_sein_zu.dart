import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_sein_zu.dart';

const b2SeinZu = Lesson(
  id: 'b2-07-sein-zu',
  levelCode: 'B2',
  title: 'بديل Passiv: الصيغة sein + zu',
  titleGerman: 'sein + zu + Infinitiv',
  sections: [
    ExplanationSection(
      title: 'ما معنى هذه الصيغة؟',
      body:
          '[[sein + zu]] مع المصدر لها معنى Passiv مع فعل مساعد. الفاعل هو '
          'الشيء الذي يُفعل به. ولها معنيان، يمكن أو يجب:',
      phrases: [
        Phrase('Die Aufgabe ist leicht zu lösen.', 'يمكن حل المهمّة بسهولة.'),
        Phrase('Die Regeln sind zu beachten.', 'يجب مراعاة القواعد.'),
      ],
    ),
    ExplanationSection(
      title: 'يمكن أم يجب؟',
      body:
          'السياق يحدّد المعنى. مع [[leicht]] و[[schwer]] و[[kaum]] يكون '
          'المعنى غالباً «يمكن». وفي التعليمات والأنظمة يكون غالباً «يجب».\n'
          'هذه الصيغة رسمية في التعليمات. في الكلام اليومي نقول غالباً '
          '[[man muss]] أو [[man kann]].',
      phrases: [
        Phrase('Die Schrift ist kaum zu lesen.', 'لا تكاد الكتابة تُقرأ.'),
        Phrase('Der Helm ist immer zu tragen.', 'يجب ارتداء الخوذة دائماً.'),
      ],
    ),
    ExplanationSection(
      title: 'مع الأفعال المنفصلة',
      body: 'تأتي [[zu]] بين الجزأين، وتُكتب كلمة واحدة:',
      phrases: [Phrase('Das Licht ist auszuschalten.', 'يجب إطفاء النور.')],
    ),
    ExplanationSection(
      title: 'في الماضي',
      body: 'نغيّر [[sein]] فقط:',
      phrases: [Phrase('Das war nicht zu ändern.', 'لم يكن تغيير ذلك ممكناً.')],
    ),
  ],
  examples: [
    Phrase(
      'Der Text ist ohne Wörterbuch nicht zu verstehen.',
      'لا يمكن فهم النص بلا قاموس.',
    ),
    Phrase(
      'Fenster und Türen sind abends zu schließen.',
      'يجب إغلاق النوافذ والأبواب مساءً.',
    ),
    Phrase(
      'Das Formular ist bis Freitag abzugeben.',
      'يجب تسليم الاستمارة حتى يوم الجمعة.',
    ),
    Phrase('Der Lärm war kaum auszuhalten.', 'لم تكد الضوضاء تُحتمل.'),
    Phrase(
      'Die Maschine ist einmal im Jahr zu prüfen.',
      'يجب فحص الآلة مرة في السنة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Tür ist immer ___.',
      translation: 'يجب إغلاق الباب دائماً.',
      answer: 'zu schließen',
      distractors: ['geschlossen werden', 'schließen'],
      explanation: 'بعد [[sein]] تأتي [[zu]] مع المصدر: [[ist zu schließen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Schutzbrille ist im Labor zu tragen.',
      answer: 'Man muss sie tragen.',
      distractors: ['Man darf sie nicht tragen.', 'Man hat sie getragen.'],
      optionsAreGerman: true,
      explanation: 'تعليمات في العمل: المعنى «يجب».',
    ),
    FillBlankExercise(
      sentence: 'Die Geräte sind nach der Arbeit ___.',
      translation: 'يجب إطفاء الأجهزة بعد العمل.',
      answer: 'auszuschalten',
      distractors: ['zu ausschalten', 'ausgeschaltet werden'],
      explanation: 'في الفعل المنفصل تأتي [[zu]] في الوسط: [[auszuschalten]].',
    ),
    WordOrderExercise(
      sentence: 'Die Anleitung ist leicht zu verstehen.',
      translation: 'تعليمات الاستعمال سهلة الفهم.',
      explanation: '[[ist]] في المكان الثاني، و[[zu verstehen]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'حوّل بصيغة [[sein + zu]]: [[Man muss die Rechnung sofort '
          'bezahlen. → Die Rechnung ist sofort ___.]] (كلمتان)',
      answer: 'zu bezahlen',
      explanation:
          'المفعول [[die Rechnung]] صار فاعلاً، وفي الآخر [[zu bezahlen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Dieses Problem ist schnell ___.',
      translation: 'يمكن حل هذه المشكلة بسرعة.',
      answer: 'zu lösen',
      distractors: ['gelöst werden', 'lösen'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Seine Schrift ist kaum zu lesen.',
      answer: 'Man kann sie fast nicht lesen.',
      distractors: ['Man muss sie lesen.', 'Man darf sie nicht lesen.'],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Die Formulare sind heute ___.',
      translation: 'يجب تسليم الاستمارات اليوم.',
      answer: 'abzugeben',
      distractors: ['zu abgeben', 'abgegeben werden'],
      topic: 'separable',
    ),
    FillBlankExercise(
      sentence: 'Der Unfall ___ nicht zu verhindern. Alles ging zu schnell.',
      translation: 'لم يكن منع الحادث ممكناً. حدث كل شيء بسرعة كبيرة.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      topic: 'past',
    ),
    WordOrderExercise(
      sentence: 'Die Regeln sind genau zu beachten.',
      translation: 'يجب مراعاة القواعد بدقة.',
      topic: 'form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Hände ___ vor der Arbeit zu waschen.',
      translation: 'يجب غسل اليدين قبل العمل.',
      answer: 'sind',
      distractors: ['werden', 'müssen'],
      topic: 'form',
      explanation:
          'مع [[zu]] + مصدر بمعنى Passiv نستعمل [[sein]]: [[sind zu '
          'waschen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das ist leicht zu machen.',
      distractors: ['Das ist leicht machen.', 'Das ist leicht zu gemacht.'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[zu]] مع المصدر: [[zu machen]].',
    ),
    WordOrderExercise(
      sentence: 'Der Weg ist leicht zu finden.',
      translation: 'يمكن إيجاد الطريق بسهولة.',
      topic: 'form',
      explanation: '[[zu finden]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Man kann das Wort schwer übersetzen. → Das Wort '
          'ist schwer ___.]]',
      answer: 'zu übersetzen',
      topic: 'form',
      explanation:
          '[[übersetzen]] بمعنى «يترجم» فعل غير منفصل، فتأتي [[zu]] قبله.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Helm ist auf der Baustelle zu tragen.',
      answer: 'Der Helm muss getragen werden.',
      distractors: [
        'Der Helm wird gerade getragen.',
        'Der Helm darf getragen werden.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'في التعليمات المعنى «يجب»: [[muss getragen werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تعبّر عن الإمكان؟',
      answer: 'Das Haus ist leicht zu finden.',
      distractors: [
        'Der Ausweis ist vorzuzeigen.',
        'Die Regeln sind zu beachten.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation:
          'مع [[leicht]] يكون المعنى «يمكن». الجملتان الأخريان تعليمات.',
    ),
    FillBlankExercise(
      sentence:
          '„Die Aufgabe ist nicht zu schaffen“ heißt: Man ___ sie nicht '
          'schaffen.',
      translation: '«المهمّة لا يمكن إنجازها» تعني: لا يستطيع أحد إنجازها.',
      answer: 'kann',
      distractors: ['muss', 'soll'],
      topic: 'meaning',
      explanation: 'مع [[nicht]] هنا المعنى عدم الإمكان: [[kann nicht]].',
    ),
    WordOrderExercise(
      sentence: 'Dieser Fehler ist leicht zu erklären.',
      translation: 'يمكن شرح هذا الخطأ بسهولة.',
      topic: 'meaning',
      explanation: '[[leicht zu erklären]]: يمكن شرحه بسهولة.',
    ),
    FillBlankExercise(
      sentence: 'Der Müll ist jeden Tag ___.',
      translation: 'يجب إخراج القمامة كل يوم.',
      answer: 'hinauszubringen',
      distractors: ['zu hinausbringen', 'hinausgebracht werden'],
      topic: 'separable',
      explanation: '[[hinausbringen]] منفصل: [[zu]] بين الجزأين.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Ausweis ist mitzubringen.',
      distractors: [
        'Der Ausweis ist zu mitbringen.',
        'Der Ausweis ist mitbringen.',
      ],
      optionsAreGerman: true,
      topic: 'separable',
      explanation: '[[mitbringen]] منفصل: [[mitzubringen]] كلمة واحدة.',
    ),
    TypingExercise(
      prompt:
          'حوّل بصيغة [[sein + zu]]: [[Man muss das Formular ausfüllen. → '
          'Das Formular ist ___.]] (كلمة واحدة)',
      answer: 'auszufüllen',
      topic: 'separable',
      explanation: '[[zu]] بين [[aus]] و[[füllen]]: [[auszufüllen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Musik ___ im ganzen Haus zu hören, bis die Polizei kam.',
      translation: 'كانت الموسيقى تُسمع في البيت كله حتى جاءت الشرطة.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      topic: 'past',
      explanation: 'الماضي من [[ist zu hören]] هو [[war zu hören]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة في الماضي؟',
      answer: 'Das war nicht zu glauben.',
      distractors: [
        'Das ist nicht zu glauben.',
        'Das wird nicht zu glauben sein.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'نغيّر [[sein]] فقط: [[war]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Die Schmerzen ___ gestern kaum '
          'auszuhalten.]] (sein)',
      answer: 'waren',
      topic: 'past',
      explanation: 'الفاعل جمع و[[gestern]] ماضٍ: [[waren]].',
    ),
    WordOrderExercise(
      sentence: 'Der Brief war schwer zu lesen.',
      translation: 'كانت الرسالة صعبة القراءة.',
      topic: 'past',
      explanation: '[[war]] في المكان الثاني، و[[zu lesen]] في الآخر.',
    ),
  ],
  words: b2SeinZuWords,
);

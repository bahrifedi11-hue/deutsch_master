import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_work_culture.dart';

const c1WorkCulture = Lesson(
  id: 'c1-50-work-culture',
  levelCode: 'C1',
  title: 'ثقافة العمل والنجاح المهني',
  titleGerman: 'Arbeitswelt der Zukunft',
  sections: [
    ExplanationSection(
      title: 'مراسلات الشركات',
      body:
          '[[bezugnehmend auf]] + Akkusativ = إشارةً إلى · [[wie '
          'besprochen]] كما اتّفقنا · [[zeitnah]] في وقت قريب:',
      phrases: [
        Phrase(
          'Bezugnehmend auf Ihr Schreiben vom 3. Mai teilen wir Ihnen mit, '
              'dass …',
          'إشارةً إلى رسالتكم المؤرّخة في 3 مايو نعلمكم أنّ …',
        ),
        Phrase(
          'Wie besprochen sende ich Ihnen das Angebot.',
          'كما اتّفقنا أرسل لكم العرض.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المحضر',
      body: 'المضارع وPassiv وجمل قصيرة، بلا رأي: من؟ ماذا تقرّر؟ حتى متى؟',
      phrases: [
        Phrase(
          'Der Umzug wird auf Juni verschoben. Zuständig: Frau Kern.',
          'يُؤجّل الانتقال إلى يونيو. المسؤولة: السيّدة كيرن.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التفاوض',
      body:
          'العرض، ثم الشرط مع [[sofern / vorausgesetzt, dass]]، ثم الحلّ '
          'الوسط:',
      phrases: [
        Phrase(
          'Wir können liefern, vorausgesetzt, dass Sie bis Freitag '
              'bestellen.',
          'نستطيع التوريد بشرط أن تطلبوا حتى الجمعة.',
        ),
        Phrase(
          'Könnten wir uns in der Mitte treffen?',
          'هل يمكن أن نلتقي في منتصف الطريق؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الوضوح مع اللطف',
      body: 'نذكر موعداً محدّداً بدل [[zeitnah]] إن كان الأمر مهمّاً:',
      phrases: [
        Phrase(
          'Bitte antworten Sie bis zum 10. Juni.',
          'أجيبوا من فضلكم حتى 10 يونيو.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Anbei erhalten Sie das Protokoll der Sitzung.',
      'تجدون مرفقاً محضر الجلسة.',
    ),
    Phrase(
      'Es wird beschlossen, zwei Stellen auszuschreiben.',
      'تقرّر الإعلان عن وظيفتين.',
    ),
    Phrase(
      'Sofern Sie einverstanden sind, beginnen wir am Montag.',
      'إن كنتم موافقين نبدأ يوم الاثنين.',
    ),
    Phrase(
      'Unser letztes Angebot liegt bei 4000 Euro.',
      'عرضنا الأخير 4000 يورو.',
    ),
    Phrase(
      'Für Rückfragen stehe ich gern zur Verfügung.',
      'أنا في خدمتكم للاستفسار.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Bezugnehmend ___ Ihre Anfrage senden wir Ihnen die Preise.',
      translation: 'إشارةً إلى طلبكم نرسل لكم الأسعار.',
      answer: 'auf',
      distractors: ['an', 'zu'],
      explanation: 'المعنى نفسه: [[bezugnehmend auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب المحضر؟',
      answer: 'Der Antrag wird angenommen.',
      distractors: [
        'Ich fand die Sitzung furchtbar lang.',
        'Herr Wolf war mal wieder schlecht gelaunt.',
      ],
      optionsAreGerman: true,
      explanation: 'مضارع وPassiv بلا رأي.',
    ),
    FillBlankExercise(
      sentence: 'Wir liefern sofort, ___ dass Sie heute bezahlen.',
      translation: 'نورّد فوراً بشرط أن تدفعوا اليوم.',
      answer: 'vorausgesetzt',
      distractors: ['bezugnehmend', 'trotzdem'],
      explanation: '[[vorausgesetzt, dass]] = بشرط أن.',
    ),
    WordOrderExercise(
      sentence: 'Wie besprochen sende ich Ihnen den Vertrag.',
      translation: 'كما اتّفقنا أرسل لكم العقد.',
      explanation: '[[wie besprochen]] في المكان الأول ثم الفعل.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Für Rückfragen stehe ich gern zur ___.]]',
      answer: 'Verfügung',
      explanation:
          '[[die Verfügung]] مؤنّث: [[zu + der = zur]]. والفعل [[stehen]] '
          'يعني «يكون متاحاً»: [[zur Verfügung stehen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bezugnehmend auf ___ Brief vom 2. Juli …',
      translation: 'إشارةً إلى رسالتكم المؤرّخة في 2 يوليو …',
      answer: 'Ihren',
      distractors: ['Ihrem', 'Ihr'],
      topic: 'mail',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب المحضر؟',
      answer: 'Das Budget wird um 5 % erhöht.',
      distractors: [
        'Endlich mehr Geld, super!',
        'Ich glaube, das Budget reicht nie.',
      ],
      optionsAreGerman: true,
      topic: 'minutes',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تقترح حلّاً وسطاً؟',
      answer: 'Könnten wir uns auf 4500 Euro einigen?',
      distractors: ['5000 Euro oder gar nichts!', 'Das ist mir egal.'],
      optionsAreGerman: true,
      topic: 'negotiate',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة أوضح من [[zeitnah]]؟',
      answer: 'bis Freitag, 12 Uhr',
      distractors: ['bald', 'demnächst'],
      optionsAreGerman: true,
      topic: 'clear',
    ),
    WordOrderExercise(
      sentence: 'Der Termin wird auf Montag verschoben.',
      translation: 'يُؤجّل الموعد إلى يوم الاثنين.',
      topic: 'minutes',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[wie besprochen]]؟',
      answer: 'كما اتّفقنا في الحديث',
      distractors: ['كما كُتب في الجريدة', 'بلا اتّفاق'],
      topic: 'mail',
      explanation: 'نذكّر بحديث سابق.',
    ),
    FillBlankExercise(
      sentence: '___ erhalten Sie unsere Rechnung.',
      translation: 'تجدون مرفقاً فاتورتنا.',
      answer: 'Anbei',
      distractors: ['Dabei', 'Vorbei'],
      topic: 'mail',
      explanation: '[[anbei]] = مرفقاً مع هذه الرسالة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جرّ: [[Bezugnehmend ___ Ihr Angebot haben wir noch '
          'Fragen.]]',
      answer: 'auf',
      topic: 'mail',
      explanation: 'المعنى نفسه: [[bezugnehmend auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي يُذكر في المحضر؟',
      answer: 'القرارات والمسؤولون والمواعيد',
      distractors: ['مزاج المشاركين', 'رأي الكاتب'],
      topic: 'minutes',
      explanation: 'المحضر موضوعي وقصير.',
    ),
    FillBlankExercise(
      sentence: 'Es ___ beschlossen, einen Azubi einzustellen.',
      translation: 'تقرّر توظيف متدرّب.',
      answer: 'wird',
      distractors: ['werden', 'hat'],
      topic: 'minutes',
      explanation: 'المحضر في المضارع: [[es wird beschlossen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب المحضر:',
      german: 'Wir haben den Plan akzeptiert.',
      answer: 'Der Plan wird angenommen.',
      distractors: ['Wir mögen den Plan total.', 'Der Plan nimmt uns an.'],
      optionsAreGerman: true,
      topic: 'minutes',
      explanation: 'Passiv في المضارع بلا [[wir]].',
    ),
    WordOrderExercise(
      sentence: 'Die Sitzung wird um elf Uhr beendet.',
      translation: 'تنتهي الجلسة في الحادية عشرة.',
      topic: 'minutes',
      explanation: 'مضارع Passiv: [[wird … beendet]].',
    ),
    FillBlankExercise(
      sentence: '___ Sie zustimmen, unterschreiben wir morgen.',
      translation: 'إن وافقتم نوقّع غداً.',
      answer: 'Sofern',
      distractors: ['Obwohl', 'Damit'],
      topic: 'negotiate',
      explanation: '[[sofern]] = إذا، شرط رسمي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة فيها شرط؟',
      answer:
          'Wir sind einverstanden, vorausgesetzt, dass die Qualität stimmt.',
      distractors: [
        'Wir sind einverstanden und freuen uns.',
        'Wir waren nie einverstanden.',
      ],
      optionsAreGerman: true,
      topic: 'negotiate',
      explanation: '[[vorausgesetzt, dass]] تُدخل الشرط.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Treffen wir uns in der Mitte!',
      answer: 'لنتّفق على حلّ وسط',
      distractors: ['لنلتقِ في وسط المدينة دائماً', 'لننهِ الحديث'],
      topic: 'negotiate',
      explanation: 'كل طرف يتنازل قليلاً.',
    ),
    WordOrderExercise(
      sentence: 'Unser letztes Angebot liegt bei tausend Euro.',
      translation: 'عرضنا الأخير ألف يورو.',
      topic: 'negotiate',
      explanation: '[[liegen bei]] + Dativ مع الأسعار.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة واضحة ولطيفة؟',
      answer: 'Bitte schicken Sie uns die Daten bis zum 5. März.',
      distractors: ['Schicken Sie das irgendwann.', 'Daten her, sofort!'],
      optionsAreGerman: true,
      topic: 'clear',
      explanation: 'موعد محدّد + [[bitte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا قد تسبّب [[zeitnah]] سوء فهم؟',
      answer: 'كل شخص يفهم مدّة مختلفة',
      distractors: ['لأنّها كلمة ممنوعة', 'لأنّها تعني «أبداً»'],
      topic: 'clear',
      explanation: 'لا تحدّد يوماً.',
    ),
    FillBlankExercise(
      sentence: 'Bitte antworten Sie bis ___ 8. April.',
      translation: 'أجيبوا من فضلكم حتى 8 أبريل.',
      answer: 'zum',
      distractors: ['am', 'im'],
      topic: 'clear',
      explanation: '[[bis zum]] + تاريخ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ موضوع لرسالة عمل أوضح؟',
      answer: 'Terminverschiebung: Sitzung am 12. Mai',
      distractors: ['Hallo', 'Wichtig!!!'],
      optionsAreGerman: true,
      topic: 'mail',
      explanation: 'الموضوع يقول المضمون فوراً.',
    ),
  ],
  words: c1WorkCultureWords,
);

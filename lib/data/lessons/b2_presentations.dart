import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_presentations.dart';

const b2Presentations = Lesson(
  id: 'b2-54-presentations',
  levelCode: 'B2',
  title: 'تقديم عرض أمام الجمهور',
  titleGerman: 'Präsentieren',
  sections: [
    ExplanationSection(
      title: 'الافتتاح',
      body: 'تحيّة، ثم الموضوع، ثم الخطّة:',
      phrases: [
        Phrase(
          'Guten Tag! Mein Thema heute ist die Zukunft der Arbeit.',
          'مرحباً! موضوعي اليوم هو مستقبل العمل.',
        ),
        Phrase(
          'Mein Vortrag gliedert sich in drei Teile.',
          'ينقسم عرضي إلى ثلاثة أجزاء.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الانتقال',
      body: 'نقول للجمهور دائماً أين نحن:',
      phrases: [
        Phrase(
          'Damit komme ich zum nächsten Punkt.',
          'بهذا أنتقل إلى النقطة التالية.',
        ),
        Phrase(
          'Auf dieser Folie sehen Sie ein Beispiel.',
          'ترون في هذه الشريحة مثالاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأسئلة',
      body: 'يمكن أن نؤجّل السؤال بلطف:',
      phrases: [
        Phrase('Darauf gehe ich später ein.', 'سأتطرّق إلى ذلك لاحقاً.'),
        Phrase(
          'Das ist eine gute Frage. Leider weiß ich das nicht genau.',
          'هذا سؤال جيّد. للأسف لا أعرف ذلك بدقّة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الخاتمة',
      body: 'تلخيص ← شكر ← أسئلة:',
      phrases: [
        Phrase(
          'Zum Schluss möchte ich das Wichtigste zusammenfassen.',
          'في الختام أريد أن ألخّص الأهمّ.',
        ),
        Phrase(
          'Vielen Dank für Ihre Aufmerksamkeit! Haben Sie noch Fragen?',
          'شكراً جزيلاً على انتباهكم! هل عندكم أسئلة؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Zuerst gebe ich Ihnen einen Überblick über das Thema.',
      'أولاً أعطيكم نظرة عامّة عن الموضوع.',
    ),
    Phrase(
      'Im zweiten Teil geht es um die Kosten.',
      'الجزء الثاني عن التكاليف.',
    ),
    Phrase(
      'Wie Sie hier sehen, wächst der Markt.',
      'كما ترون هنا، ينمو السوق.',
    ),
    Phrase(
      'Kommen wir nun zum dritten Punkt.',
      'لننتقل الآن إلى النقطة الثالثة.',
    ),
    Phrase(
      'Fragen beantworte ich gern am Ende.',
      'أجيب عن الأسئلة بسرور في الآخر.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Mein Vortrag ___ sich in vier Teile.',
      translation: 'ينقسم عرضي إلى أربعة أجزاء.',
      answer: 'gliedert',
      distractors: ['geht', 'teilt mit'],
      explanation: 'لعرض الخطّة: [[sich gliedern in]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Damit ___ ich zum letzten Punkt.',
      translation: 'بهذا أنتقل إلى النقطة الأخيرة.',
      answer: 'komme',
      distractors: ['kommt', 'bekomme'],
      explanation: 'جملة الانتقال: [[Damit komme ich zu …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول هذه الجملة؟',
      german: 'Vielen Dank für Ihre Aufmerksamkeit!',
      answer: 'في آخر العرض',
      distractors: ['قبل التحية', 'عند تغيير الشريحة'],
      explanation: 'نشكر الجمهور في الخاتمة.',
    ),
    WordOrderExercise(
      sentence: 'Auf diese Frage gehe ich später ein.',
      translation: 'سأتطرّق إلى هذا السؤال لاحقاً.',
      explanation: '[[eingehen auf]] منفصل: [[ein]] في آخر الجملة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Zum ___ fasse ich alles kurz zusammen.]] '
          '(في الختام)',
      answer: 'Schluss',
      explanation: 'لبداية الخاتمة: [[zum Schluss]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'بماذا نبدأ العرض؟',
      answer: 'بالتحية والموضوع',
      distractors: ['بالأسئلة', 'بالتلخيص'],
      topic: 'opening',
    ),
    FillBlankExercise(
      sentence: 'Das Thema gliedert sich ___ drei Punkte.',
      translation: 'ينقسم الموضوع إلى ثلاث نقاط.',
      answer: 'in',
      distractors: ['auf', 'an'],
      topic: 'opening',
    ),
    FillBlankExercise(
      sentence: 'Kommen wir nun ___ nächsten Thema!',
      translation: 'لننتقل الآن إلى الموضوع التالي!',
      answer: 'zum',
      distractors: ['am', 'vom'],
      topic: 'transition',
    ),
    MultipleChoiceExercise(
      prompt: 'سؤال صعب أثناء العرض. ما الجواب اللطيف؟',
      answer: 'Darauf gehe ich am Ende ein.',
      distractors: ['Stören Sie mich nicht!', 'Das ist eine dumme Frage.'],
      optionsAreGerman: true,
      topic: 'questions',
    ),
    WordOrderExercise(
      sentence: 'Zum Schluss danke ich Ihnen für Ihre Aufmerksamkeit.',
      translation: 'في الختام أشكركم على انتباهكم.',
      topic: 'closing',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Heute möchte ich Ihnen unser Projekt ___.',
      translation: 'أريد أن أقدّم لكم اليوم مشروعنا.',
      answer: 'vorstellen',
      distractors: ['stellen', 'verstellen'],
      topic: 'opening',
      explanation: 'يقدّم شيئاً للجمهور: [[vorstellen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تعرض خطّة العرض؟',
      answer: 'Mein Vortrag besteht aus drei Teilen.',
      distractors: ['Vielen Dank fürs Zuhören.', 'Haben Sie noch Fragen?'],
      optionsAreGerman: true,
      topic: 'opening',
      explanation: 'نقول عدد الأجزاء في البداية.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Zuerst gebe ich einen Überblick ___ das Thema.]]',
      answer: 'über',
      topic: 'opening',
      explanation: 'التعبير: [[einen Überblick geben über]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Mein Thema heute ist der Umweltschutz.',
      translation: 'موضوعي اليوم هو حماية البيئة.',
      topic: 'opening',
      explanation: 'الموضوع أولاً، ثم الفعل [[ist]].',
    ),
    FillBlankExercise(
      sentence: 'Auf der nächsten ___ sehen Sie eine Grafik.',
      translation: 'ترون في الشريحة التالية رسماً بيانياً.',
      answer: 'Folie',
      distractors: ['Stimme', 'Uhr'],
      topic: 'transition',
      explanation: 'الصفحة في العرض اسمها [[die Folie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة للانتقال؟',
      answer: 'Damit komme ich zum zweiten Teil.',
      distractors: [
        'Guten Morgen, meine Damen und Herren!',
        'Vielen Dank für Ihre Fragen!',
      ],
      optionsAreGerman: true,
      topic: 'transition',
      explanation: '[[Damit komme ich zu …]] تنقلنا إلى الجزء التالي.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ Sie hier sehen, steigt die Zahl.]] (كما)',
      answer: 'Wie',
      topic: 'transition',
      explanation: 'للإشارة إلى الشريحة: [[Wie Sie hier sehen, …]]',
    ),
    FillBlankExercise(
      sentence: 'Auf dieses Problem ___ ich gleich noch ein.',
      translation: 'سأتطرّق إلى هذه المشكلة بعد قليل.',
      answer: 'gehe',
      distractors: ['komme', 'mache'],
      topic: 'questions',
      explanation: 'الفعل: [[eingehen auf]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لا تعرف الجواب. ماذا تقول؟',
      answer: 'Das weiß ich leider nicht genau.',
      distractors: ['Fragen Sie nicht so viel!', 'Das ist mir egal.'],
      optionsAreGerman: true,
      topic: 'questions',
      explanation: 'نعترف بلطف أنّنا لا نعرف.',
    ),
    MultipleChoiceExercise(
      prompt: 'لم تفهم السؤال. ماذا تقول؟',
      answer: 'Könnten Sie die Frage bitte wiederholen?',
      distractors: ['Sprechen Sie richtig!', 'Nein, danke.'],
      optionsAreGerman: true,
      topic: 'questions',
      explanation: 'طلب لطيف مع Konjunktiv II.',
    ),
    WordOrderExercise(
      sentence: 'Fragen beantworte ich gern am Ende.',
      translation: 'أجيب عن الأسئلة بسرور في الآخر.',
      topic: 'questions',
      explanation: 'المفعول [[Fragen]] أولاً، ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Vielen Dank für Ihre ___!',
      translation: 'شكراً جزيلاً على انتباهكم!',
      answer: 'Aufmerksamkeit',
      distractors: ['Aufmerksam', 'Merkmale'],
      topic: 'closing',
      explanation: 'الجملة المعتادة في آخر العرض.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ترتيب الخاتمة؟',
      answer: 'تلخيص – شكر – أسئلة',
      distractors: ['أسئلة – تحيّة – موضوع', 'شكر – خطّة – تلخيص'],
      topic: 'closing',
      explanation: 'نلخّص الأهمّ، ثم نشكر، ثم نأخذ الأسئلة.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Haben Sie noch ___?]] (أسئلة)',
      answer: 'Fragen',
      topic: 'closing',
      explanation: 'نفتح باب الأسئلة في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة مناسبة للخاتمة؟',
      answer: 'Ich fasse das Wichtigste noch einmal zusammen.',
      distractors: [
        'Ich stelle Ihnen zuerst mein Thema vor.',
        'Im ersten Teil geht es um die Geschichte.',
      ],
      optionsAreGerman: true,
      topic: 'closing',
      explanation: 'التلخيص من أجزاء الخاتمة.',
    ),
  ],
  words: b2PresentationsWords,
);

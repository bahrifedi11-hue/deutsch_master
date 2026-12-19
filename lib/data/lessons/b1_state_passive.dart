import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_state_passive.dart';

const b1StatePassive = Lesson(
  id: 'b1-14-state-passive',
  levelCode: 'B1',
  title: 'تجديد الشقّة: عملية أم حالة؟',
  titleGerman: 'Zustandspassiv',
  sections: [
    ExplanationSection(
      title: 'عملية أم حالة؟',
      body:
          'مع [[werden]] نصف العمل وهو يحدث. ومع [[sein]] نصف الحالة بعد '
          'انتهاء العمل:',
      phrases: [
        Phrase('Die Wand wird gestrichen.', 'يجري طلاء الجدار الآن. (عملية)'),
        Phrase('Die Wand ist gestrichen.', 'الجدار مطليّ. (حالة، انتهى العمل)'),
      ],
    ),
    ExplanationSection(
      title: 'الشكل',
      body: '[[sein]] + Partizip II. وفي الماضي [[war]] + Partizip II:',
      phrases: [
        Phrase('Die Fenster sind geputzt.', 'النوافذ نظيفة (نُظّفت).'),
        Phrase('Die Tür war schon geschlossen.', 'كان الباب مغلقاً من قبل.'),
      ],
    ),
    ExplanationSection(
      title: 'قارن',
      body:
          'كلمة [[schon]] (من قبل) كثيراً ما تأتي مع الحالة، وكلمة '
          '[[gerade]] (الآن) مع العملية.',
      phrases: [
        Phrase(
          'Das Geschäft wird um 18 Uhr geschlossen.',
          'يُغلق المحلّ في السادسة. (يحدث حينها)',
        ),
        Phrase(
          'Das Geschäft ist ab 18 Uhr geschlossen.',
          'المحلّ مغلق ابتداءً من السادسة. (حالة)',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Boden ist geputzt, und die Lampen sind repariert.',
      'الأرض منظّفة، والمصابيح مُصلَحة.',
    ),
    Phrase('Das Bad wird gerade gestrichen.', 'يجري طلاء الحمّام الآن.'),
    Phrase(
      'Als wir kamen, war der Tisch schon gedeckt.',
      'عندما جئنا كانت المائدة جاهزة من قبل.',
    ),
    Phrase('Das Paket ist schon gepackt.', 'الطرد محزوم من قبل.'),
    Phrase('Die Küche war noch nicht geputzt.', 'لم يكن المطبخ قد نُظّف بعد.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Alles fertig! Die Wände ___ schon gestrichen.',
      translation: 'انتهى كلّ شيء! الجدران مطليّة.',
      answer: 'sind',
      distractors: ['werden', 'haben'],
      explanation: 'العمل انتهى وهذه حالة: [[sein]] + Partizip II.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Das Zimmer wird gerade geputzt.',
      answer: 'يجري تنظيف الغرفة الآن.',
      distractors: ['الغرفة نظيفة من قبل.', 'ستُنظَّف الغرفة غداً.'],
      explanation: '[[werden]] مع [[gerade]]: العمل يحدث الآن.',
    ),
    FillBlankExercise(
      sentence: 'Als ich kam, ___ das Fenster schon geöffnet.',
      translation: 'عندما جئت كانت النافذة مفتوحة من قبل.',
      answer: 'war',
      distractors: ['wird', 'hatte'],
      explanation: 'حالة في الماضي: [[war geöffnet]].',
    ),
    WordOrderExercise(
      sentence: 'Die alte Lampe ist jetzt endlich repariert.',
      translation: 'المصباح القديم مُصلَح الآن أخيراً.',
      explanation: '[[ist]] في المكان الثاني، و[[repariert]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل (حالة): [[Wir haben den Koffer gepackt. Der Koffer ___ '
          'gepackt.]]',
      answer: 'ist',
      explanation: 'النتيجة بعد العمل: [[ist gepackt]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصف حالة بعد انتهاء العمل؟',
      answer: 'Das Auto ist repariert.',
      distractors: ['Das Auto wird repariert.', 'Man repariert das Auto.'],
      optionsAreGerman: true,
      topic: 'process-state',
    ),
    FillBlankExercise(
      sentence: 'Sei leise bitte, das Regal ___ gerade aufgebaut!',
      translation: 'اهدأ من فضلك، يجري تركيب الرفّ الآن!',
      answer: 'wird',
      distractors: ['ist', 'hat'],
      topic: 'process-state',
    ),
    FillBlankExercise(
      sentence: 'Wir kamen zu spät: Das Museum ___ schon geschlossen.',
      translation: 'وصلنا متأخّرين: كان المتحف مغلقاً.',
      answer: 'war',
      distractors: ['wird', 'hat'],
      topic: 'past-state',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Die Betten sind schon ___.]]',
      answer: 'gemacht',
      distractors: ['machen', 'macht'],
      optionsAreGerman: true,
      topic: 'form',
    ),
    WordOrderExercise(
      sentence: 'Der Boden im Flur ist noch nicht geputzt.',
      translation: 'أرض الممرّ غير منظّفة بعد.',
      topic: 'form',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟',
      german: 'Die Tür ist geschlossen.',
      answer: 'نصف الحالة: الباب مغلق.',
      distractors: [
        'نصف العمل: أحد يغلق الباب الآن.',
        'نصف المستقبل: سيُغلق الباب غداً.',
      ],
      topic: 'process-state',
      explanation: '[[ist]] + Partizip II: النتيجة بعد العمل.',
    ),
    FillBlankExercise(
      sentence: 'Die Straße ___ seit gestern gesperrt.',
      translation: 'الشارع مغلق منذ أمس.',
      answer: 'ist',
      distractors: ['wird', 'hat'],
      topic: 'process-state',
      explanation: 'حالة مستمرّة منذ أمس: [[ist gesperrt]].',
    ),
    FillBlankExercise(
      sentence: 'Im Moment ___ die Fenster von zwei Männern geputzt.',
      translation: 'ينظّف رجلان النوافذ في هذه اللحظة. (Passiv)',
      answer: 'werden',
      distractors: ['sind', 'haben'],
      topic: 'process-state',
      explanation: 'العمل يحدث الآن، والفاعل مذكور مع [[von]]: [[werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تقول إنّ العمل لم ينتهِ بعد؟',
      answer: 'Die Küche wird gestrichen.',
      distractors: ['Die Küche ist gestrichen.', 'Die Küche war gestrichen.'],
      optionsAreGerman: true,
      topic: 'process-state',
      explanation: '[[wird gestrichen]]: العمل ما زال جارياً.',
    ),
    MultipleChoiceExercise(
      prompt: 'نظّفت المرآة قبل ساعة. ماذا تقول الآن؟',
      answer: 'Der Spiegel ist geputzt.',
      distractors: ['Der Spiegel wird geputzt.', 'Der Spiegel putzt.'],
      optionsAreGerman: true,
      topic: 'process-state',
      explanation: 'العمل انتهى، فنصف الحالة مع [[sein]].',
    ),
    FillBlankExercise(
      sentence: 'Als die Gäste kamen, ___ die Getränke schon gekühlt.',
      translation: 'عندما جاء الضيوف كانت المشروبات مبرّدة.',
      answer: 'waren',
      distractors: ['war', 'werden'],
      topic: 'past-state',
      explanation: 'جمع وحالة في الماضي: [[waren]].',
    ),
    TypingExercise(
      prompt:
          'أكمل في الماضي: [[Um zehn Uhr ___ das Café noch geschlossen.]] '
          '(sein)',
      answer: 'war',
      topic: 'past-state',
      explanation: 'حالة في الماضي: [[war geschlossen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصف حالة في الماضي؟',
      answer: 'Der Tisch war gedeckt.',
      distractors: ['Der Tisch ist gedeckt.', 'Der Tisch wird gedeckt.'],
      optionsAreGerman: true,
      topic: 'past-state',
      explanation: '[[war]] + Partizip II.',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung ___ frisch gestrichen, als wir einzogen.',
      translation: 'كانت الشقّة مطليّة حديثاً عندما انتقلنا إليها.',
      answer: 'war',
      distractors: ['waren', 'hat'],
      topic: 'past-state',
      explanation: '[[die Wohnung]] مفرد: [[war gestrichen]].',
    ),
    WordOrderExercise(
      sentence: 'Alle Plätze waren leider schon reserviert.',
      translation: 'كانت كلّ الأماكن محجوزة للأسف.',
      topic: 'past-state',
      explanation: '[[waren]] في المكان الثاني، و[[reserviert]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Essen ist ___.',
      translation: 'الطعام جاهز (انتهى طبخه).',
      answer: 'gekocht',
      distractors: ['kochen', 'kocht'],
      topic: 'form',
      explanation: 'بعد [[ist]] يأتي Partizip II.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Brief ist ___.]] (schreiben)',
      answer: 'geschrieben',
      topic: 'form',
      explanation: 'Partizip II من [[schreiben]] هو [[geschrieben]].',
    ),
    FillBlankExercise(
      sentence: 'Die Bilder ___ schon aufgehängt.',
      translation: 'الصور معلّقة من قبل.',
      answer: 'sind',
      distractors: ['ist', 'hat'],
      topic: 'form',
      explanation: '[[die Bilder]] جمع: [[sind]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Stühle sind repariert.',
      distractors: [
        'Die Stühle sind reparieren.',
        'Die Stühle haben repariert.',
      ],
      optionsAreGerman: true,
      topic: 'form',
      explanation: '[[sein]] + Partizip II.',
    ),
    WordOrderExercise(
      sentence: 'Die Handtücher sind schon gewaschen und gebügelt.',
      translation: 'المناشف مغسولة ومكويّة من قبل.',
      topic: 'form',
      explanation: 'فعل مساعد واحد [[sind]] يكفي لصيغتي Partizip II.',
    ),
  ],
  words: b1StatePassiveWords,
);

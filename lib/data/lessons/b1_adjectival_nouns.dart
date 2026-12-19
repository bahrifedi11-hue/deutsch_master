import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_adjectival_nouns.dart';

const b1AdjectivalNouns = Lesson(
  id: 'b1-41-adjectival-nouns',
  levelCode: 'B1',
  title: 'هجرة واندماج: الصفة تصير اسماً',
  titleGerman: 'Nominalisierte Adjektive',
  sections: [
    ExplanationSection(
      title: 'للأشخاص',
      body:
          'تصير الصفة اسماً إذا كتبناها بحرف كبير، لكنّها تحتفظ بنهايات '
          'الصفة.\n'
          'كأنّ كلمة [[Mann]] أو [[Frau]] محذوفة: [[der kranke Mann → der '
          'Kranke]].',
      phrases: [
        Phrase(
          'der Deutsche, die Deutsche, die Deutschen',
          'الألماني، الألمانية، الألمان',
        ),
        Phrase(
          'ein Deutscher, eine Deutsche, viele Deutsche',
          'ألماني، ألمانية، ألمان كثيرون',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في كلّ الحالات',
      body: 'نستعمل نفس الجدول (الدرس 9):',
      phrases: [
        Phrase('Ich kenne den Verwandten.', 'أعرف القريب. (Akkusativ)'),
        Phrase('Ich helfe dem Kranken.', 'أساعد المريض. (Dativ)'),
        Phrase('mit einer Bekannten', 'مع إحدى المعارف (Dativ المؤنّث)'),
        Phrase('die Rechte der Angestellten', 'حقوق الموظّفين (Genitiv الجمع)'),
      ],
    ),
    ExplanationSection(
      title: 'من Partizip أيضاً',
      body:
          '[[angestellt → der Angestellte]] · [[reisend → der Reisende]] · '
          '[[verletzt → der Verletzte]]',
    ),
    ExplanationSection(
      title: 'للأشياء: محايد',
      body:
          'بعد [[etwas, nichts, viel, wenig]] تأخذ الصفة [[-es]] وحرفاً '
          'كبيراً.\n'
          'وبعد [[alles]] تأخذ [[-e]]: [[alles Gute!]] ومع الأداة: [[das '
          'Gute]] (الخير).',
      phrases: [
        Phrase('etwas Neues', 'شيء جديد'),
        Phrase('nichts Besonderes', 'لا شيء خاصّ'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Ein Bekannter von mir arbeitet im Rathaus.',
      'أحد معارفي يعمل في البلدية.',
    ),
    Phrase('Die Kranken liegen im zweiten Stock.', 'المرضى في الطابق الثاني.'),
    Phrase(
      'Gibt es etwas Neues? – Nein, nichts Besonderes.',
      'هل من جديد؟ – لا، لا شيء خاصّ.',
    ),
    Phrase(
      'Viele Deutsche lernen in der Schule Englisch.',
      'يتعلّم ألمان كثيرون الإنجليزية في المدرسة.',
    ),
    Phrase('Alles Gute zum Geburtstag!', 'كلّ الخير بمناسبة عيد ميلادك!'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ein ___ hat mir den Weg gezeigt.',
      translation: 'دلّني ألماني على الطريق.',
      answer: 'Deutscher',
      distractors: ['Deutsche', 'Deutschen'],
      explanation: 'مذكّر بعد [[ein]] في Nominativ: [[-er]].',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte etwas ___ essen.',
      translation: 'أريد أن آكل شيئاً دافئاً.',
      answer: 'Warmes',
      distractors: ['Warme', 'Warmer'],
      explanation: 'بعد [[etwas]] محايد بـ[[-es]] وبحرف كبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Der Arzt hilft dem Kranken.',
      distractors: [
        'Der Arzt hilft dem kranken.',
        'Der Arzt hilft dem Kranker.',
      ],
      optionsAreGerman: true,
      explanation: 'اسم بحرف كبير، وDativ بعد [[dem]] بـ[[-en]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Verwandten leben in verschiedenen Ländern.',
      translation: 'يعيش أقاربي في بلدان مختلفة.',
      explanation: 'جمع بعد [[meine]]: [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Alles ___ zum neuen Jahr!]] (gut)',
      answer: 'Gute',
      explanation: 'بعد [[alles]] تأخذ الصفة [[-e]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der ___ wartet vor dem Büro. (angestellt)',
      translation: 'ينتظر الموظّف أمام المكتب.',
      answer: 'Angestellte',
      distractors: ['Angestellter', 'Angestellten'],
      topic: 'person-nom',
    ),
    FillBlankExercise(
      sentence: 'Ich habe gestern einen alten ___ getroffen.',
      translation: 'التقيت أمس أحد معارفي القدامى.',
      answer: 'Bekannten',
      distractors: ['Bekannter', 'Bekannte'],
      topic: 'person-cases',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Sie wohnt bei ___.]]',
      answer: 'einer Verwandten',
      distractors: ['eine Verwandte', 'einer Verwandter'],
      optionsAreGerman: true,
      topic: 'person-cases',
    ),
    FillBlankExercise(
      sentence: 'Heute ist nichts ___ passiert.',
      translation: 'لم يحدث اليوم شيء مهمّ.',
      answer: 'Wichtiges',
      distractors: ['Wichtige', 'Wichtigen'],
      topic: 'neuter',
    ),
    WordOrderExercise(
      sentence: 'Viele Deutsche verbringen den Urlaub zu Hause.',
      translation: 'يقضي ألمان كثيرون العطلة في البيت.',
      topic: 'person-nom',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Frau Meier liegt im Bett. Die ___ spricht sehr leise.',
      translation: 'السيّدة ماير في الفراش. تتكلّم المريضة بصوت منخفض جدّاً.',
      answer: 'Kranke',
      distractors: ['Kranker', 'Kranken'],
      topic: 'person-nom',
      explanation: 'مؤنّث في Nominativ بعد [[die]]: [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Lukas ist ___.]]',
      answer: 'ein Verwandter von mir',
      distractors: ['ein Verwandte von mir', 'ein Verwandten von mir'],
      optionsAreGerman: true,
      topic: 'person-nom',
      explanation: 'بعد [[ein]] مع المذكّر: [[-er]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die ___ kamen ins Krankenhaus.]] (verletzt, جمع)',
      answer: 'Verletzten',
      topic: 'person-nom',
      explanation: 'جمع بعد [[die]]: [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Zwei Deutsche wohnen hier.',
      distractors: [
        'Zwei Deutschen wohnen hier.',
        'Zwei deutsche wohnen hier.',
      ],
      optionsAreGerman: true,
      topic: 'person-nom',
      explanation: 'جمع بلا أداة بعد عدد: [[-e]]، وبحرف كبير.',
    ),
    WordOrderExercise(
      sentence: 'Die Angestellten bekommen mehr Geld.',
      translation: 'يحصل الموظّفون على مال أكثر.',
      topic: 'person-nom',
      explanation: 'جمع بعد [[die]]: [[Angestellten]]، والفعل جمع.',
    ),
    FillBlankExercise(
      sentence: 'Wir helfen den ___. (arm)',
      translation: 'نساعد الفقراء.',
      answer: 'Armen',
      distractors: ['Arme', 'Armer'],
      topic: 'person-cases',
      explanation: 'جمع في Dativ بعد [[den]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist die Meinung eines ___. (bekannt)',
      translation: 'هذا رأي أحد المعارف.',
      answer: 'Bekannten',
      distractors: ['Bekannter', 'Bekanntes'],
      topic: 'person-cases',
      explanation: 'Genitiv بعد [[eines]]: [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ist mit einer ___ verheiratet.]] (deutsch, مؤنّث)',
      answer: 'Deutschen',
      topic: 'person-cases',
      explanation: 'Dativ بعد [[einer]]: [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich kenne den Kranken.',
      distractors: ['Ich kenne den Kranke.', 'Ich kenne den Kranker.'],
      optionsAreGerman: true,
      topic: 'person-cases',
      explanation: 'Akkusativ المذكّر بعد [[den]]: [[-en]].',
    ),
    WordOrderExercise(
      sentence: 'Er besucht seinen kranken Verwandten im Krankenhaus.',
      translation: 'يزور قريبه المريض في المستشفى.',
      topic: 'person-cases',
      explanation: 'الصفة والاسم لهما نفس النهاية: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe dir etwas ___ mitgebracht.',
      translation: 'أحضرت لك شيئاً جميلاً.',
      answer: 'Schönes',
      distractors: ['Schöne', 'Schönen'],
      topic: 'neuter',
      explanation: 'بعد [[etwas]]: [[-es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'nichts Neues',
      distractors: ['nichts neues', 'nichts Neue'],
      optionsAreGerman: true,
      topic: 'neuter',
      explanation: 'اسم محايد بحرف كبير و[[-es]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ___ an der Stadt ist der Fluss.]] (schön)',
      answer: 'Schöne',
      topic: 'neuter',
      explanation: 'مع الأداة [[das]] في Nominativ: [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'Im Fernsehen gibt es wenig ___.',
      translation: 'لا يوجد في التلفاز إلّا القليل من الأشياء المشوّقة.',
      answer: 'Spannendes',
      distractors: ['Spannende', 'Spannender'],
      topic: 'neuter',
      explanation: 'بعد [[wenig]]: [[-es]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[nichts Besonderes]]؟',
      german: 'Was machst du heute? – Nichts Besonderes.',
      answer: 'nur normale Dinge',
      distractors: ['viele tolle Dinge', 'etwas Gefährliches'],
      optionsAreGerman: true,
      topic: 'neuter',
      explanation: '[[besonders]] = خاصّ: لا شيء خاصّ.',
    ),
  ],
  words: b1AdjectivalNounsWords,
);

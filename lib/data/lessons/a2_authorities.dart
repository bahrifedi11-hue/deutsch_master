import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_authorities.dart';

const a2Authorities = Lesson(
  id: 'a2-32-authorities',
  levelCode: 'A2',
  titleArabic: 'في الإدارة: الطلب المهذّب',
  titleGerman: 'Auf dem Amt: höfliche Bitten',
  sections: [
    ExplanationSection(
      title: 'Könnten Sie …? و Würden Sie …?',
      body:
          'هاتان الصيغتان أكثر تهذيباً من [[Können Sie …?]]، والمصدر في '
          'الآخر:\n'
          '[[Könnten Sie mir bitte das Formular erklären?]]\n'
          '[[Würden Sie bitte langsamer sprechen?]]',
    ),
    ExplanationSection(
      title: 'Ich hätte gern … و Dürfte ich …?',
      body: 'لطلب شيء أو إذن بلطف:',
      phrases: [
        Phrase('Ich will einen Termin.', 'مباشر جدّاً، قد يبدو فظّاً'),
        Phrase('Ich hätte gern einen Termin.', 'مهذّب: أودّ موعداً'),
        Phrase('Dürfte ich kurz etwas fragen?', 'هل تسمح لي بسؤال قصير؟'),
        Phrase('Könnte ich bitte einen Stift haben?', 'هل يمكنني أخذ قلم؟'),
      ],
    ),
    ExplanationSection(
      title: 'التصريف',
      body:
          '[[ich könnte، du könntest، er könnte، wir könnten، Sie könnten]]\n'
          '[[ich dürfte، Sie dürften]]\n'
          'وننهي الطلب عادةً بـ[[bitte]] و[[Vielen Dank!]]',
    ),
  ],
  examples: [
    Phrase(
      'Könnten Sie mir sagen, wo das Bürgeramt ist?',
      'هل يمكنك أن تقول لي أين مكتب البلدية؟',
    ),
    Phrase(
      'Ich hätte gern einen Termin für die Verlängerung.',
      'أودّ موعداً من أجل التجديد.',
    ),
    Phrase(
      'Würden Sie bitte die Kopie beglaubigen?',
      'هل يمكنك المصادقة على النسخة من فضلك؟',
    ),
    Phrase(
      'Dürfte ich das Formular mit nach Hause nehmen?',
      'هل يمكنني أخذ الاستمارة معي إلى البيت؟',
    ),
    Phrase(
      'Könnten Sie das bitte noch einmal wiederholen?',
      'هل يمكنك أن تعيد ذلك مرّة أخرى من فضلك؟',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ Sie mir bitte helfen?',
      translation: 'هل يمكنك مساعدتي من فضلك؟',
      answer: 'Könnten',
      distractors: ['Könntest', 'Konnten'],
      explanation: 'الطلب المهذّب مع [[Sie]]: [[Könnten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ طلب هو الأكثر تهذيباً؟',
      answer: 'Ich hätte gern ein Formular.',
      distractors: ['Ich will ein Formular.', 'Gib mir ein Formular.'],
      optionsAreGerman: true,
      explanation: '[[Ich hätte gern …]] بدل [[Ich will …]].',
    ),
    FillBlankExercise(
      sentence: 'Würden Sie bitte langsamer ___?',
      translation: 'هل يمكنك أن تتكلّم ببطء أكثر من فضلك؟',
      answer: 'sprechen',
      distractors: ['sprechen Sie', 'spricht'],
      explanation: 'المصدر في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Könnten Sie mir das Formular erklären?',
      translation: 'هل يمكنك أن تشرح لي الاستمارة؟',
      explanation: '[[Könnten]] أوّلاً، والمصدر [[erklären]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ ich kurz etwas fragen?]] (طلب إذن مهذّب)',
      answer: 'Dürfte',
      explanation: 'لطلب الإذن: [[Dürfte ich …?]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ Sie mir bitte eine Wartenummer geben?',
      translation: 'هل يمكنك أن تعطيني رقم انتظار من فضلك؟',
      answer: 'Könnten',
      distractors: ['Können du', 'Konnten'],
      topic: 'polite-forms',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ gern einen Termin am Montag.',
      translation: 'أودّ موعداً يوم الاثنين.',
      answer: 'hätte',
      distractors: ['will', 'würde'],
      topic: 'polite-forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل بأكثر صيغة تهذيباً: [[___ ich hier warten?]]',
      answer: 'Dürfte',
      distractors: ['Muss', 'Will'],
      optionsAreGerman: true,
      topic: 'polite-forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Würden Sie mir bitte den Bescheid schicken?',
      distractors: [
        'Würden Sie schicken mir bitte den Bescheid?',
        'Würden Sie mir bitte den Bescheid schickt?',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
    ),
    WordOrderExercise(
      sentence: 'Könnten Sie mir bitte die Adresse geben?',
      translation: 'هل يمكنك أن تعطيني العنوان من فضلك؟',
      topic: 'word-order',
    ),
  ],
  support: [
    // ── الصيغ المهذّبة ──
    FillBlankExercise(
      sentence: '___ Sie das bitte buchstabieren?',
      translation: 'هل يمكنك تهجئة ذلك من فضلك؟',
      answer: 'Würden',
      distractors: ['Wurden', 'Würdest'],
      topic: 'polite-forms',
      explanation: 'مع [[Sie]]: [[Würden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقول [[Könnten Sie …?]] بدل [[Können Sie …?]]؟',
      answer: 'لأنّها أكثر تهذيباً',
      distractors: ['لأنّها للماضي', 'لأنّها للجمع فقط'],
      topic: 'polite-forms',
      explanation: 'Konjunktiv II يجعل الطلب ألطف.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ gern meine Aufenthaltserlaubnis verlängern.',
      translation: 'أودّ أن أجدّد تصريح إقامتي.',
      answer: 'würde',
      distractors: ['hätte', 'wäre'],
      topic: 'polite-forms',
      explanation: 'مع فعل آخر في المصدر: [[würde gern]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ gern eine Bescheinigung.]] (haben)',
      answer: 'hätte',
      topic: 'polite-forms',
      explanation: '[[Ich hätte gern …]].',
    ),
    WordOrderExercise(
      sentence: 'Dürfte ich das Fenster öffnen?',
      translation: 'هل تسمح لي بفتح النافذة؟',
      topic: 'polite-forms',
      explanation: '[[Dürfte ich …?]] لطلب الإذن.',
    ),
    FillBlankExercise(
      sentence: '___ du mir bitte kurz helfen?',
      translation: 'هل يمكنك مساعدتي قليلاً من فضلك؟',
      answer: 'Könntest',
      distractors: ['Könnten', 'Konntest'],
      topic: 'polite-forms',
      explanation: 'مع [[du]]: [[Könntest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة نستعمل لطلب الإذن بلطف؟',
      answer: 'Dürfte ich …?',
      distractors: ['Muss ich …?', 'Will ich …?'],
      optionsAreGerman: true,
      topic: 'polite-forms',
      explanation: '[[Dürfte ich hier rauchen?]]',
    ),
    FillBlankExercise(
      sentence: 'Guten Tag, ich ___ gern zu Frau Schulz.',
      translation: 'مرحباً، أودّ أن أذهب إلى السيّدة شولتس.',
      answer: 'möchte',
      distractors: ['will', 'muss'],
      topic: 'polite-forms',
      explanation: '[[möchte]] أكثر تهذيباً من [[will]].',
    ),
    // ── ترتيب الجملة ──
    FillBlankExercise(
      sentence: 'Könnten Sie mir bitte die Formulare ___?',
      translation: 'هل يمكنك أن ترسل لي الاستمارات من فضلك؟',
      answer: 'schicken',
      distractors: ['schickt', 'geschickt'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي المصدر في [[Könnten Sie …?]]؟',
      answer: 'في آخر الجملة',
      distractors: ['بعد [[Sie]] مباشرة', 'في أوّل الجملة'],
      topic: 'word-order',
      explanation: '[[Könnten Sie mir bitte helfen?]]',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Würden Sie bitte hier ___?]] (unterschreiben)',
      answer: 'unterschreiben',
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Würden Sie mir bitte einen Termin geben?',
      translation: 'هل يمكنك أن تعطيني موعداً من فضلك؟',
      topic: 'word-order',
      explanation: '[[Würden Sie …]] والمصدر [[geben]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Dürfte ich Ihnen eine Frage ___?',
      translation: 'هل تسمح لي أن أطرح عليك سؤالاً؟',
      answer: 'stellen',
      distractors: ['stelle', 'gestellt'],
      topic: 'word-order',
      explanation: 'المصدر [[stellen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Könnten Sie das bitte wiederholen?',
      distractors: [
        'Könnten Sie wiederholen das bitte?',
        'Könnten das Sie bitte wiederholen?',
      ],
      optionsAreGerman: true,
      topic: 'word-order',
      explanation: 'المصدر [[wiederholen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Würden Sie bitte die Kopie ___?',
      translation: 'هل يمكنك المصادقة على النسخة من فضلك؟',
      answer: 'beglaubigen',
      distractors: ['beglaubigt', 'beglaubige'],
      topic: 'word-order',
      explanation: 'المصدر في الآخر.',
    ),
  ],
  words: a2AuthoritiesWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_restaurant.dart';

const a1Restaurant = Lesson(
  id: 'a1-20-restaurant',
  levelCode: 'A1',
  title: 'في المطعم والمقهى',
  titleGerman: 'Im Restaurant',
  sections: [
    ExplanationSection(
      title: 'الطلب',
      body:
          'نطلب بأدب بإحدى هذه العبارات، والاسم بعدها في Akkusativ:\n'
          '[[Ich nehme einen Salat.]] · [[Ich möchte einen Tee.]] · '
          '[[Ich hätte gern eine Suppe.]]\n'
          '[[Ich hätte gern]] مهذّبة جداً، لأنّ [[hätte]] '
          '(من [[haben]]) تجعل الطلب ألطف من [[ich will]].',
      phrases: [
        Phrase('Was möchten Sie trinken?', 'ماذا تريد أن تشرب؟'),
        Phrase('Ein Glas Wasser, bitte.', 'كأس ماء من فضلك.'),
        Phrase('Ich nehme das Hähnchen.', 'آخذ الدجاج.'),
        Phrase('Ich hätte gern einen Kaffee.', 'أودّ قهوة.'),
      ],
    ),
    ExplanationSection(
      title: 'السؤال عن الطبق',
      body: 'قبل أن تطلب، يمكنك أن تسأل:',
      phrases: [
        Phrase('Was ist das?', 'ما هذا؟'),
        Phrase('Ist das scharf?', 'هل هذا حارّ؟'),
        Phrase('Ist da Fleisch drin?', 'هل فيه لحم؟'),
        Phrase('Ist da Alkohol drin?', 'هل فيه كحول؟'),
      ],
    ),
    ExplanationSection(
      title: 'الدفع',
      body:
          'نطلب الحساب: [[Die Rechnung, bitte.]] أو [[Ich möchte bezahlen.]]\n'
          'النادل يسأل: [[Zusammen oder getrennt?]] (معاً أو كلّ واحد وحده؟)\n'
          'والإكرامية في ألمانيا حوالي 10%: إذا كان الحساب 18 يورو تقول '
          '[[Zwanzig, bitte.]] أو [[Stimmt so.]] (الباقي لك).',
    ),
  ],
  examples: [
    Phrase('Die Speisekarte, bitte.', 'قائمة الطعام من فضلك.'),
    Phrase('Als Vorspeise nehme ich einen Salat.', 'كمقبّلات آخذ سلطة.'),
    Phrase('Ich hätte gern eine Tasse Tee.', 'أودّ فنجان شاي.'),
    Phrase('Ist die Suppe scharf?', 'هل الحساء حارّ؟'),
    Phrase(
      'Zusammen oder getrennt? – Getrennt, bitte.',
      'معاً أو منفصلين؟ – منفصلين من فضلك.',
    ),
    Phrase(
      'Das macht 18 Euro. – Zwanzig, bitte. Stimmt so.',
      'المبلغ 18 يورو. – عشرون، والباقي لك.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'تريد أن تطلب قهوة بأدب. ماذا تقول؟',
      answer: 'Ich hätte gern einen Kaffee.',
      distractors: ['Ich habe gern einen Kaffee.', 'Kaffee! Jetzt!'],
      optionsAreGerman: true,
      explanation: '[[Ich hätte gern …]] عبارة مهذّبة للطلب.',
    ),
    FillBlankExercise(
      sentence: 'Ich nehme ___ Salat.',
      translation: 'آخذ سلطة.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      explanation:
          '[[der Salat]] مذكّر ومفعول به لـ[[nehmen]]: [[einen Salat]].',
    ),
    MultipleChoiceExercise(
      prompt: 'انتهيت من الأكل وتريد الدفع. ماذا تقول؟',
      answer: 'Die Rechnung, bitte.',
      distractors: ['Die Speisekarte, bitte.', 'Guten Appetit!'],
      optionsAreGerman: true,
      explanation: '[[die Rechnung]] = الحساب.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى سؤال النادل؟',
      german: 'Zusammen oder getrennt?',
      answer: 'هل تدفعون معاً أم كلّ واحد وحده؟',
      distractors: ['هل تريدون مقبّلات؟', 'هل الطعام لذيذ؟'],
      explanation: '[[zusammen]] = معاً، و[[getrennt]] = منفصلين.',
    ),
    WordOrderExercise(
      sentence: 'Ist da Fleisch drin?',
      translation: 'هل فيه لحم؟',
      explanation:
          'سؤال بنعم أو لا: الفعل [[ist]] أولاً. و[[drin]] تعني «في الداخل»، '
          'وتأتي في آخر الجملة: [[Ist da … drin?]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich ___ gern eine Suppe.',
      translation: 'أودّ حساءً.',
      answer: 'hätte',
      distractors: ['habe', 'hatte'],
      topic: 'ordering',
    ),
    FillBlankExercise(
      sentence: 'Als Hauptspeise nehme ich ___ Hähnchen.',
      translation: 'كطبق رئيسي آخذ الدجاج.',
      answer: 'das',
      distractors: ['den', 'die'],
      topic: 'ordering',
    ),
    MultipleChoiceExercise(
      prompt: 'تريد أن تعرف هل الطبق فيه فلفل. ماذا تسأل؟',
      answer: 'Ist das scharf?',
      distractors: ['Ist das süß?', 'Ist das satt?'],
      optionsAreGerman: true,
      topic: 'asking',
    ),
    MultipleChoiceExercise(
      prompt: 'الحساب 9 يورو وتعطي 10، والباقي إكرامية. ماذا تقول؟',
      answer: 'Stimmt so.',
      distractors: ['Getrennt, bitte.', 'Die Rechnung, bitte.'],
      optionsAreGerman: true,
      topic: 'paying',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte bitte bezahlen.',
      translation: 'أريد أن أدفع من فضلك.',
      topic: 'paying',
    ),
  ],
  support: [
    // ── الطلب ──
    FillBlankExercise(
      sentence: 'Ein ___ Wasser, bitte.',
      translation: 'كأس ماء من فضلك.',
      answer: 'Glas',
      distractors: ['Teller', 'Löffel'],
      topic: 'ordering',
      explanation: 'الماء في كأس: [[ein Glas Wasser]].',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte ___ Tee.',
      translation: 'أودّ شاياً.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      topic: 'ordering',
      explanation: '[[der Tee]] مذكّر ومفعول به: [[einen Tee]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ طلب مهذّب؟',
      answer: 'Ich nehme die Suppe, bitte.',
      distractors: ['Suppe!', 'Gib Suppe!'],
      optionsAreGerman: true,
      topic: 'ordering',
      explanation: '[[Ich nehme …, bitte.]] طلب مهذّب.',
    ),
    WordOrderExercise(
      sentence: 'Ich hätte gern eine Tasse Kaffee.',
      translation: 'أودّ فنجان قهوة.',
      topic: 'ordering',
      explanation: '[[Ich hätte gern]] + ما تطلبه.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Was möchten Sie ___?]] (ماذا تريد أن تشرب؟)',
      answer: 'trinken',
      topic: 'ordering',
      explanation: 'بعد [[möchten]] المصدر في الآخر: [[trinken]].',
    ),
    // ── السؤال عن الطبق ──
    MultipleChoiceExercise(
      prompt: 'لا تعرف طبقاً في القائمة. ماذا تسأل؟',
      answer: 'Was ist das?',
      distractors: ['Wie spät ist es?', 'Wo ist das?'],
      optionsAreGerman: true,
      topic: 'asking',
      explanation: '[[Was ist das?]] = ما هذا؟',
    ),
    FillBlankExercise(
      sentence: 'Ist da Alkohol ___?',
      translation: 'هل فيه كحول؟',
      answer: 'drin',
      distractors: ['da', 'aus'],
      topic: 'asking',
      explanation: '[[Ist da … drin?]] = هل فيه …؟',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[scharf]] في الطعام؟',
      answer: 'حارّ (فيه فلفل)',
      distractors: ['حلو', 'بارد'],
      topic: 'asking',
      explanation: '[[scharf]] = حارّ. أما [[heiß]] فساخن الحرارة.',
    ),
    WordOrderExercise(
      sentence: 'Ist die Suppe scharf?',
      translation: 'هل الحساء حارّ؟',
      topic: 'asking',
      explanation: 'سؤال نعم/لا: [[Ist]] أولاً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ist da ___ drin?]] (لحم)',
      answer: 'Fleisch',
      topic: 'asking',
      explanation: '[[Ist da Fleisch drin?]] = هل فيه لحم؟',
    ),
    // ── الدفع ──
    FillBlankExercise(
      sentence: 'Zusammen oder ___?',
      translation: 'معاً أو منفصلين؟',
      answer: 'getrennt',
      distractors: ['satt', 'süß'],
      topic: 'paying',
      explanation: '[[getrennt]] = كلّ واحد يدفع وحده.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[das Trinkgeld]]؟',
      answer: 'إكرامية',
      distractors: ['مشروب', 'الحساب'],
      topic: 'paying',
      explanation: '[[das Trinkgeld]] = المال الإضافي للنادل.',
    ),
    MultipleChoiceExercise(
      prompt: 'النادل يقول: [[Das macht 14 Euro.]] ماذا يعني؟',
      answer: 'المبلغ 14 يورو.',
      distractors: ['الطعام يستغرق 14 دقيقة.', 'الطاولة رقم 14.'],
      topic: 'paying',
      explanation: '[[Das macht …]] = المبلغ …',
    ),
    FillBlankExercise(
      sentence: 'Die ___, bitte!',
      translation: 'الحساب من فضلك!',
      answer: 'Rechnung',
      distractors: ['Speisekarte', 'Gabel'],
      topic: 'paying',
      explanation: '[[die Rechnung]] = الحساب.',
    ),
    TypingExercise(
      prompt: 'اكتب: «الباقي لك» (عبارة من كلمتين)',
      answer: 'Stimmt so',
      topic: 'paying',
      explanation: '[[Stimmt so.]] = احتفظ بالباقي.',
    ),
  ],
  words: a1RestaurantWords,
);

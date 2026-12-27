import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_adjective_formation.dart';

const b1AdjectiveFormation = Lesson(
  id: 'b1-39-adjective-formation',
  levelCode: 'B1',
  title: 'عمل وعقود: كيف تُبنى الصفات؟',
  titleGerman: 'Adjektive bilden: un-, -los, -bar, -lich, -ig',
  sections: [
    ExplanationSection(
      title: 'un-: العكس',
      body: 'نضع [[un-]] قبل الصفة فيصير المعنى عكسه:',
      phrases: [
        Phrase('freundlich → unfreundlich', 'لطيف ← غير لطيف'),
        Phrase('möglich → unmöglich', 'ممكن ← مستحيل'),
      ],
    ),
    ExplanationSection(
      title: '-los: بلا',
      body: 'نضيف [[-los]] إلى اسم:',
      phrases: [
        Phrase('die Arbeit → arbeitslos', 'عمل ← عاطل (بلا عمل)'),
        Phrase('die Hilfe → hilflos', 'مساعدة ← عاجز'),
        Phrase('die Kosten → kostenlos', 'تكاليف ← مجّاني'),
      ],
    ),
    ExplanationSection(
      title: '-bar: يمكن أن',
      body: 'نضيف [[-bar]] إلى جذر الفعل:',
      phrases: [
        Phrase('essen → essbar', 'يأكل ← صالح للأكل'),
        Phrase('bezahlen → bezahlbar', 'يدفع ← سعره معقول'),
      ],
    ),
    ExplanationSection(
      title: '-lich و-ig: من الاسم',
      body:
          'أحياناً تتغيّر حروف العلّة: [[Tag → täglich]].\n'
          'كلّ هذه الكلمات صفات عادية وتأخذ نهايات الصفة: [[ein '
          'arbeitsloser Mann]].',
      phrases: [
        Phrase('der Beruf → beruflich', 'المهنة ← مهني'),
        Phrase('der Tag → täglich', 'اليوم ← يومي'),
        Phrase('der Hunger → hungrig', 'الجوع ← جائع'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Das Praktikum ist leider unbezahlt.',
      'التدريب العملي بلا أجر للأسف.',
    ),
    Phrase(
      'Der Plan ist gut und in einem Monat machbar.',
      'الخطّة جيّدة ويمكن تنفيذها في شهر.',
    ),
    Phrase('Seit dem Sommer ist er arbeitslos.', 'هو عاطل عن العمل منذ الصيف.'),
    Phrase(
      'Sie telefoniert beruflich sehr viel.',
      'تتحدّث في الهاتف كثيراً بحكم عملها.',
    ),
    Phrase(
      'Die Schrift ist klein, aber noch lesbar.',
      'الخطّ صغير، لكن ما زالت قراءته ممكنة.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما عكس [[glücklich]]؟',
      answer: 'unglücklich',
      distractors: ['glücklos', 'glückbar'],
      optionsAreGerman: true,
      explanation: 'العكس بـ[[un-]] قبل الصفة.',
    ),
    FillBlankExercise(
      sentence: 'Dieses Wasser ist nicht ___.',
      translation: 'هذا الماء غير صالح للشرب.',
      answer: 'trinkbar',
      distractors: ['trinklos', 'untrinken'],
      explanation: '[[trinken + bar]]: يمكن شربه.',
    ),
    TypingExercise(
      prompt: 'ابنِ صفة بـ[[-los]] من [[die Hilfe]] (بلا مساعدة، عاجز)',
      answer: 'hilflos',
      explanation: 'نحذف [[-e]] ونضيف [[-los]]: [[hilflos]].',
    ),
    WordOrderExercise(
      sentence: 'Der Eintritt ist für Kinder kostenlos.',
      translation: 'الدخول مجّاني للأطفال.',
      explanation: '[[kostenlos]] صفة مع [[sein]] في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'der Beruf → ___',
      translation: 'المهنة ← مهني',
      answer: 'beruflich',
      distractors: ['berufbar', 'berufung'],
      explanation: 'من الاسم نبني الصفة بـ[[-lich]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ماذا يعني [[arbeitslos]]؟',
      answer: 'ohne Arbeit',
      distractors: ['mit viel Arbeit', 'gern arbeiten'],
      optionsAreGerman: true,
      topic: 'un-los',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني [[Das Ziel ist erreichbar.]]؟',
      answer: 'Man kann das Ziel erreichen.',
      distractors: [
        'Man darf das Ziel nicht erreichen.',
        'Man hat das Ziel schon erreicht.',
      ],
      optionsAreGerman: true,
      topic: 'bar',
    ),
    FillBlankExercise(
      sentence: 'Das Formular ist noch ___, es fehlt die Unterschrift.',
      translation: 'الاستمارة غير كاملة بعد، ينقص التوقيع.',
      answer: 'unvollständig',
      distractors: ['vollständig', 'vollständiglos'],
      topic: 'un-los',
    ),
    TypingExercise(
      prompt: 'ابنِ صفة بـ[[-ig]] من [[der Hunger]]',
      answer: 'hungrig',
      topic: 'lich-ig',
    ),
    MultipleChoiceExercise(
      prompt: 'من أيّ اسم جاءت [[täglich]]؟',
      answer: 'der Tag',
      distractors: ['die Tasche', 'der Teller'],
      optionsAreGerman: true,
      topic: 'lich-ig',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما عكس [[höflich]]؟',
      answer: 'unhöflich',
      distractors: ['höflos', 'höfbar'],
      optionsAreGerman: true,
      topic: 'un-los',
      explanation: '[[un-]] تعكس معنى الصفة.',
    ),
    TypingExercise(
      prompt: 'اكتب العكس بـ[[un-]]: [[wichtig]]',
      answer: 'unwichtig',
      topic: 'un-los',
      explanation: '[[un + wichtig]]: غير مهمّ.',
    ),
    FillBlankExercise(
      sentence: 'Er hat kein Haus und keine Wohnung, er ist ___.',
      translation: 'ليس له بيت ولا شقّة، فهو بلا مأوى.',
      answer: 'obdachlos',
      distractors: ['unobdach', 'obdachbar'],
      topic: 'un-los',
      explanation: '[[-los]] تعني «بلا»: [[das Obdach]] المأوى.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني [[eine schlaflose Nacht]]؟',
      answer: 'eine Nacht ohne Schlaf',
      distractors: ['eine Nacht mit viel Schlaf', 'eine Nacht zum Schlafen'],
      optionsAreGerman: true,
      topic: 'un-los',
      explanation: '[[schlaf + los]]: بلا نوم.',
    ),
    TypingExercise(
      prompt: 'ابنِ صفة بـ[[-los]] من [[der Erfolg]]',
      answer: 'erfolglos',
      topic: 'un-los',
      explanation: '[[erfolg + los]]: بلا نجاح.',
    ),
    FillBlankExercise(
      sentence: 'Das Auto ist alt, aber noch ___.',
      translation: 'السيّارة قديمة، لكن ما زال إصلاحها ممكناً.',
      answer: 'reparierbar',
      distractors: ['reparierlos', 'repariert'],
      topic: 'bar',
      explanation: '[[reparieren + bar]]: يمكن إصلاحها.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[essbar]]؟',
      answer: 'Man kann es essen.',
      distractors: ['Man hat es gegessen.', 'Man muss es kochen.'],
      optionsAreGerman: true,
      topic: 'bar',
      explanation: '[[-bar]] تعني «يمكن».',
    ),
    TypingExercise(
      prompt: 'ابنِ صفة بـ[[-bar]] من [[hören]]',
      answer: 'hörbar',
      topic: 'bar',
      explanation: 'جذر الفعل [[hör-]] + [[-bar]]: مسموع.',
    ),
    MultipleChoiceExercise(
      prompt: 'إلى ماذا نضيف [[-bar]]؟',
      answer: 'zum Verbstamm: les- + bar',
      distractors: ['zum Plural: Bücher + bar', 'zum Artikel: das + bar'],
      optionsAreGerman: true,
      topic: 'bar',
      explanation: '[[lesen → lesbar]]: جذر الفعل + [[-bar]].',
    ),
    FillBlankExercise(
      sentence: 'Die Miete ist hoch, aber für uns ___.',
      translation: 'الإيجار مرتفع، لكنّنا نقدر على دفعه.',
      answer: 'bezahlbar',
      distractors: ['bezahllos', 'unbezahlt'],
      topic: 'bar',
      explanation: '[[bezahlen + bar]]: يمكن دفعه.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصفة من [[der Freund]]؟',
      answer: 'freundlich',
      distractors: ['freundbar', 'freundig'],
      optionsAreGerman: true,
      topic: 'lich-ig',
      explanation: '[[Freund + lich]]: لطيف.',
    ),
    TypingExercise(
      prompt: 'ابنِ صفة بـ[[-ig]] من [[die Sonne]]',
      answer: 'sonnig',
      topic: 'lich-ig',
      explanation: 'نحذف [[-e]] ونضيف [[-ig]]: مشمس.',
    ),
    FillBlankExercise(
      sentence: 'Die Zeitschrift erscheint ___, also zwölfmal im Jahr.',
      translation: 'تصدر المجلّة شهرياً، أي اثنتي عشرة مرّة في السنة.',
      answer: 'monatlich',
      distractors: ['monatlos', 'monatig'],
      topic: 'lich-ig',
      explanation: '[[der Monat → monatlich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من أيّ كلمة جاءت [[ängstlich]]؟',
      answer: 'die Angst',
      distractors: ['eng', 'das Amt'],
      optionsAreGerman: true,
      topic: 'lich-ig',
      explanation: 'مع [[-lich]] تتغيّر [[a]] إلى [[ä]] أحياناً.',
    ),
    WordOrderExercise(
      sentence: 'Er ist im Moment beruflich in Hamburg.',
      alsoCorrect: ['Er ist beruflich im Moment in Hamburg.'],
      translation: 'هو الآن في هامبورغ بحكم عمله.',
      topic: 'lich-ig',
      explanation: '[[beruflich]] قبل المكان [[in Hamburg]].',
    ),
  ],
  words: b1AdjectiveFormationWords,
);

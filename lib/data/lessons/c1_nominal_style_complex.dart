import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_nominal_style_complex.dart';

const c1NominalStyleComplex = Lesson(
  id: 'c1-11-nominal-style-complex',
  levelCode: 'C1',
  title: 'الجملة الاسمية المركّبة وتفكيكها',
  titleGerman: 'Komplexer Nominalstil',
  sections: [
    ExplanationSection(
      title: 'سلسلة من الأسماء',
      body:
          'في لغة الإدارة تتوالى الأسماء بـGenitiv. نقرؤها من اليسار إلى '
          'اليمين، كل اسم تابع لما قبله:',
      phrases: [
        Phrase(
          'die Durchführung der Überprüfung der Ergebnisse',
          'إجراء مراجعة النتائج',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نفكّكها إلى أفعال',
      body: 'نسأل: ما الفعل الحقيقي؟ ومن الفاعل؟',
      phrases: [
        Phrase(
          'Die Durchführung der Kontrolle erfolgt durch das Amt. → Das Amt '
              'führt die Kontrolle durch.',
          'يتمّ إجراء التفتيش من قِبل المكتب ← يجري المكتب التفتيش.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'مفعول الفعل وفاعله في الأسلوب الاسمي',
      body:
          'المفعول يصير Genitiv (أو [[von]] بلا أداة)، والفاعل مع '
          '[[durch]] + Akkusativ:',
      phrases: [
        Phrase(
          'die Entdeckung der Insel durch einen Seemann',
          'اكتشاف الجزيرة على يد بحّار',
        ),
        Phrase('die Beschaffung von Medikamenten', 'توفير الأدوية'),
      ],
    ),
    ExplanationSection(
      title: 'متى يكون ثقيلاً؟',
      body:
          'أكثر من اسمين متتابعين في Genitiv يصعب فهمهما. في النصّ الجيّد '
          'نخلط الأسلوبين:',
      phrases: [
        Phrase(
          'Das Amt prüft die Anträge und stellt das Geld bereit.',
          'يراجع المكتب الطلبات ويوفّر المال.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Überprüfung der Anträge durch die Behörde dauert Wochen.',
      'تدوم مراجعة الطلبات من قِبل الدائرة أسابيع.',
    ),
    Phrase(
      'Nach Maßgabe des Gesetzes entscheidet die nächste Instanz.',
      'وفقاً للقانون تقرّر الجهة القضائية الأعلى.',
    ),
    Phrase(
      'Die Bereitstellung von Wohnraum bleibt schwierig.',
      'يبقى توفير المساكن صعباً.',
    ),
    Phrase(
      'Die Abwicklung des Vertrags übernimmt eine Anwältin.',
      'تتولّى محامية إنجاز العقد.',
    ),
    Phrase(
      'Die Rahmenbedingungen haben sich verbessert.',
      'تحسّنت الظروف العامّة.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الجملة الفعلية المقابلة؟',
      german: 'die Überprüfung der Daten durch den Arzt',
      answer: 'Der Arzt überprüft die Daten.',
      distractors: [
        'Die Daten überprüfen den Arzt.',
        'Der Arzt wird überprüft.',
      ],
      optionsAreGerman: true,
      explanation:
          'الاسم بعد [[durch]] هو الفاعل، والاسم في Genitiv هو المفعول.',
    ),
    FillBlankExercise(
      sentence: 'die Entdeckung des Planeten ___ eine Studentin',
      translation: 'اكتشاف الكوكب على يد طالبة',
      answer: 'durch',
      distractors: ['von der', 'mit'],
      explanation: 'الفاعل في الأسلوب الاسمي مع [[durch]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'die Beschaffung ___ Lebensmitteln',
      translation: 'توفير الموادّ الغذائية',
      answer: 'von',
      distractors: ['der', 'durch'],
      explanation: 'اسم جمع بلا أداة: نستعمل [[von]] بدل Genitiv.',
    ),
    WordOrderExercise(
      sentence: 'Das Amt führt die Kontrolle morgen durch.',
      alsoCorrect: ['Das Amt führt morgen die Kontrolle durch.'],
      translation: 'يجري المكتب التفتيش غداً.',
      explanation: 'أسلوب فعلي: [[durchführen]] منفصل، والبادئة في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة في Genitiv: [[die Durchführung ___ Projekts]]',
      answer: 'des',
      explanation: 'التحويل: [[das Projekt → des Projekts]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'die Zerstörung der Brücke ___ den Sturm',
      translation: 'تدمير الجسر بسبب العاصفة',
      answer: 'durch',
      distractors: ['von', 'aus'],
      topic: 'agent',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الفعلية المقابلة؟',
      german: 'die Bereitstellung der Räume durch die Stadt',
      answer: 'Die Stadt stellt die Räume bereit.',
      distractors: [
        'Die Räume stellen die Stadt bereit.',
        'Die Stadt wird bereitgestellt.',
      ],
      optionsAreGerman: true,
      topic: 'verbal',
    ),
    FillBlankExercise(
      sentence: 'die Prüfung ___ Verträgen',
      translation: 'مراجعة عقود',
      answer: 'von',
      distractors: ['die', 'durch'],
      topic: 'object',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة أثقل على القارئ؟',
      answer: 'die Prüfung der Kosten der Reparatur der Heizung',
      distractors: ['die Prüfung der Kosten', 'Wir prüfen die Kosten.'],
      optionsAreGerman: true,
      topic: 'heavy',
    ),
    WordOrderExercise(
      sentence: 'Die Behörde überprüft alle Anträge.',
      translation: 'تراجع الدائرة كل الطلبات.',
      topic: 'verbal',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'die Gründung des Vereins ___ drei Frauen',
      translation: 'تأسيس الجمعية على يد ثلاث نساء',
      answer: 'durch',
      distractors: ['aus', 'mit'],
      topic: 'agent',
      explanation: 'الفاعل مع [[durch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من الفاعل الحقيقي هنا؟',
      german: 'die Befragung der Zeugen durch die Polizei',
      answer: 'الشرطة',
      distractors: ['الشهود', 'لا نعرف'],
      topic: 'agent',
      explanation: 'ما بعد [[durch]] هو الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[die Kritik am Plan ___ die Opposition]] (الفاعل)',
      answer: 'durch',
      topic: 'agent',
      explanation: 'الفاعل مع [[durch]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الفعلية المقابلة؟',
      german: 'die Beschaffung der Geräte',
      answer: 'Man beschafft die Geräte.',
      distractors: [
        'Die Geräte beschaffen etwas.',
        'Die Geräte sind beschafft worden, bevor man sie sah.',
      ],
      optionsAreGerman: true,
      topic: 'verbal',
      explanation: 'الاسم [[Beschaffung]] من الفعل [[beschaffen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Abwicklung erfolgt schnell. → Man ___ alles schnell ab.',
      translation: 'يتمّ الإنجاز بسرعة ← يُنجَز كل شيء بسرعة.',
      answer: 'wickelt',
      distractors: ['wickeln', 'gewickelt'],
      topic: 'verbal',
      explanation: '[[abwickeln]] منفصل: [[man wickelt … ab]].',
    ),
    WordOrderExercise(
      sentence: 'Wir stellen das Geld sofort bereit.',
      translation: 'نوفّر المال فوراً.',
      topic: 'verbal',
      explanation: '[[bereitstellen]] منفصل: [[bereit]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'حوّل الفعل إلى اسم: [[Wir überprüfen den Plan. → die ___ des '
          'Plans]]',
      answer: 'Überprüfung',
      topic: 'verbal',
      explanation: 'الفعل + [[-ung]]: اسم مؤنّث.',
    ),
    FillBlankExercise(
      sentence: 'die Übersetzung ___ Romans',
      translation: 'ترجمة الرواية',
      answer: 'des',
      distractors: ['den', 'der'],
      topic: 'object',
      explanation: 'المفعول يصير Genitiv: [[des Romans]].',
    ),
    FillBlankExercise(
      sentence: 'die Einladung ___ Gästen',
      translation: 'دعوة ضيوف',
      answer: 'von',
      distractors: ['des', 'durch'],
      topic: 'object',
      explanation: 'جمع بلا أداة: [[von]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'die Kontrolle des Gepäcks',
      distractors: ['die Kontrolle das Gepäck', 'die Kontrolle dem Gepäck'],
      optionsAreGerman: true,
      topic: 'object',
      explanation: 'المفعول بعد الاسم في Genitiv.',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[die Planung ___ Reise]] (Genitiv)',
      answer: 'der',
      topic: 'object',
      explanation: '[[die Reise]] في Genitiv: [[der Reise]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نخفّف هذه الجملة؟',
      german: 'Die Durchführung der Planung der Feier erfolgt morgen.',
      answer: 'Wir planen die Feier morgen.',
      distractors: [
        'Die Durchführung der Planung ist morgen.',
        'Die Planung der Feier der Durchführung erfolgt morgen.',
      ],
      optionsAreGerman: true,
      topic: 'heavy',
      explanation: 'فعل واحد واضح بدل ثلاثة أسماء.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل بسلسلة من أربعة أسماء؟',
      answer: 'نحوّل بعضها إلى أفعال',
      distractors: ['نضيف اسماً خامساً', 'نحذف كل الأدوات'],
      topic: 'heavy',
      explanation: 'الأفعال تُظهر من يفعل ماذا.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تناسب هذه الجملة؟',
      german: 'Die Abwicklung erfolgt nach Maßgabe der Verordnung.',
      answer: 'في رسالة من الإدارة',
      distractors: ['في حديث مع طفل', 'في بطاقة عيد ميلاد'],
      topic: 'heavy',
      explanation: 'أسلوب اسمي ثقيل: لغة الإدارة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة أسهل للفهم؟',
      answer: 'Wenn wir die Daten geprüft haben, rufen wir Sie an.',
      distractors: [
        'Nach erfolgter Durchführung der Prüfung der Daten erfolgt ein '
            'Anruf.',
        'Nach der Prüfung der Daten erfolgt die Durchführung eines '
            'Anrufs.',
      ],
      optionsAreGerman: true,
      topic: 'heavy',
      explanation: 'الجملة الفعلية فيها فاعل واضح.',
    ),
  ],
  words: c1NominalStyleComplexWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_genitive_prepositions_two.dart';

const b2GenitivePrepositionsTwo = Lesson(
  id: 'b2-24-genitive-prepositions-two',
  levelCode: 'B2',
  title: 'حروف جر رسمية مع Genitiv',
  titleGerman: 'Genitivpräpositionen II',
  sections: [
    ExplanationSection(
      title: 'السبب والموقف',
      body: '[[angesichts]] (نظراً إلى / أمام) و[[mangels]] (لعدم وجود):',
      phrases: [
        Phrase(
          'Angesichts der Lage müssen wir sparen.',
          'نظراً إلى الوضع علينا أن نوفّر.',
        ),
        Phrase(
          'Er wurde mangels Beweisen freigesprochen.',
          'بُرّئ لعدم وجود أدلّة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الوسيلة',
      body: '[[anhand]] (بالاستناد إلى) و[[mithilfe]] (بمساعدة):',
      phrases: [
        Phrase(
          'Sie erklärt es anhand eines Beispiels.',
          'تشرح ذلك بالاستناد إلى مثال.',
        ),
        Phrase(
          'Mithilfe einer App findet er den Weg.',
          'يجد الطريق بمساعدة تطبيق.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الموضوع والمناسبة',
      body: '[[hinsichtlich]] (بخصوص) و[[anlässlich]] (بمناسبة):',
      phrases: [
        Phrase(
          'Hinsichtlich des Termins habe ich eine Frage.',
          'عندي سؤال بخصوص الموعد.',
        ),
        Phrase(
          'Anlässlich des Jubiläums gibt es ein Fest.',
          'تُقام حفلة بمناسبة الذكرى السنوية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الاختيار بين شيئين',
      body: '[[zugunsten]] (لصالح) و[[anstelle]] (بدلاً من):',
      phrases: [
        Phrase(
          'Die Stadt entschied zugunsten der Familien.',
          'قرّرت المدينة لصالح العائلات.',
        ),
        Phrase(
          'Anstelle eines Briefes schickte er eine E-Mail.',
          'أرسل بريداً إلكترونياً بدلاً من رسالة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بلا أداة في الجمع',
      body:
          'إذا كان الاسم جمعاً بلا أداة ولا صفة نستعمل [[von]] + Dativ. '
          'وبعد [[mangels]] يأتي Dativ مباشرة:',
      phrases: [
        Phrase(
          'Er zeigt es anhand von Beispielen.',
          'يبيّن ذلك بالاستناد إلى أمثلة.',
        ),
        Phrase(
          'Mithilfe von Freunden fand sie eine Wohnung.',
          'وجدت شقّة بمساعدة أصدقاء.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Angesichts der hohen Zahl der Anträge dauert die Bearbeitung '
          'länger.',
      'نظراً إلى العدد الكبير من الطلبات تستغرق المعالجة وقتاً أطول.',
    ),
    Phrase(
      'Anhand der Unterlagen prüft das Amt den Fall.',
      'تفحص الدائرة الحالة بالاستناد إلى الوثائق.',
    ),
    Phrase(
      'Anlässlich seines Geburtstags lud er alle ein.',
      'دعا الجميع بمناسبة عيد ميلاده.',
    ),
    Phrase(
      'Sie verzichtete zugunsten ihres Bruders auf das Haus.',
      'تنازلت عن البيت لصالح أخيها.',
    ),
    Phrase(
      'Hinsichtlich der Kosten gibt es noch keine Entscheidung.',
      'لا يوجد قرار بعد بخصوص التكاليف.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Lehrer erklärt die Regel ___ eines Beispiels.',
      translation: 'يشرح المعلّم القاعدة بالاستناد إلى مثال.',
      answer: 'anhand',
      distractors: ['anlässlich', 'mangels'],
      explanation: 'مثال نستند إليه في الشرح: [[anhand]].',
    ),
    FillBlankExercise(
      sentence: 'Anlässlich ___ Hochzeit bekamen sie viele Geschenke.',
      translation: 'حصلا على هدايا كثيرة بمناسبة زواجهما.',
      answer: 'ihrer',
      distractors: ['ihre', 'ihren'],
      explanation: '[[anlässlich]] مع Genitiv، والمؤنّث: [[ihrer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[anstelle]]؟',
      german: 'Anstelle des Chefs kam seine Kollegin.',
      answer: 'Nicht der Chef kam, sondern die Kollegin.',
      distractors: [
        'Der Chef und die Kollegin kamen.',
        'Die Kollegin kam wegen des Chefs.',
      ],
      optionsAreGerman: true,
      explanation: '[[anstelle]] = بدلاً من.',
    ),
    WordOrderExercise(
      sentence: 'Mithilfe eines Wörterbuchs übersetzt sie den Text.',
      translation: 'تترجم النص بمساعدة قاموس.',
      explanation: 'حرف الجر مع Genitiv في المكان الأول، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Er lernt mithilfe ___ Videos.]] (جمع بلا '
          'أداة)',
      answer: 'von',
      explanation: 'مع جمع بلا أداة: [[mithilfe von]] + Dativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ des starken Sturms bleiben alle Schulen zu.',
      translation: 'نظراً إلى العاصفة القويّة تبقى كل المدارس مغلقة.',
      answer: 'Angesichts',
      distractors: ['Anhand', 'Zugunsten'],
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Anstelle ___ nahm er Tee.',
      translation: 'تناول شاياً بدلاً من القهوة.',
      answer: 'des Kaffees',
      distractors: ['dem Kaffee', 'den Kaffee'],
      topic: 'genitive',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie erklärt es anhand von Bildern.',
      distractors: [
        'Sie erklärt es anhand Bildern.',
        'Sie erklärt es anhand von Bilder.',
      ],
      optionsAreGerman: true,
      topic: 'von',
    ),
    FillBlankExercise(
      sentence: 'Die Spende geht ___ kranker Kinder.',
      translation: 'التبرّع لصالح أطفال مرضى.',
      answer: 'zugunsten',
      distractors: ['hinsichtlich', 'mangels'],
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Hinsichtlich des Preises sind wir uns einig.',
      translation: 'نحن متّفقون بخصوص السعر.',
      topic: 'genitive',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ des Feiertags bleibt das Amt geschlossen.',
      translation: 'تبقى الدائرة مغلقة بمناسبة العيد.',
      answer: 'Anlässlich',
      distractors: ['Anhand', 'Mithilfe'],
      topic: 'meaning',
      explanation: 'مناسبة: [[anlässlich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[mangels]]؟',
      german: 'mangels Zeit',
      answer: 'weil Zeit fehlt',
      distractors: ['weil viel Zeit da ist', 'seit langer Zeit'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[der Mangel]] = النقص، فـ[[mangels]] = لعدم وجود.',
    ),
    FillBlankExercise(
      sentence: '___ eines Computers löst sie die Aufgabe schnell.',
      translation: 'تحلّ المهمّة بسرعة بمساعدة حاسوب.',
      answer: 'Mithilfe',
      distractors: ['Anlässlich', 'Mangels'],
      topic: 'meaning',
      explanation: 'الحاسوب أداة: [[mithilfe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[hinsichtlich]]؟',
      answer: 'in Bezug auf',
      distractors: ['statt', 'trotz'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[hinsichtlich]] = بخصوص.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Statt des Buches kaufte er eine Zeitung. = '
          '___ des Buches kaufte er eine Zeitung.]] (تبدأ بـ[[An]])',
      answer: 'Anstelle',
      topic: 'meaning',
      explanation: '[[anstelle]] = [[statt]]، والاثنتان مع Genitiv.',
    ),
    FillBlankExercise(
      sentence: 'Angesichts ___ Problems brauchen wir Hilfe.',
      translation: 'نحتاج إلى مساعدة أمام هذه المشكلة.',
      answer: 'dieses',
      distractors: ['diesem', 'dieser'],
      topic: 'genitive',
      explanation: '[[das Problem]] في Genitiv: [[dieses Problems]].',
    ),
    FillBlankExercise(
      sentence: 'Anhand ___ Liste prüft er die Namen.',
      translation: 'يراجع الأسماء بالاستناد إلى القائمة.',
      answer: 'der',
      distractors: ['die', 'des'],
      topic: 'genitive',
      explanation: '[[die Liste]] في Genitiv: [[der Liste]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'zugunsten der Armen',
      distractors: ['zugunsten die Armen', 'zugunsten den Armen'],
      optionsAreGerman: true,
      topic: 'genitive',
      explanation: '[[zugunsten]] مع Genitiv الجمع: [[der Armen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة Genitiv: [[Hinsichtlich ___ Vertrags gibt es '
          'Fragen.]]',
      answer: 'des',
      topic: 'genitive',
      explanation: '[[der Vertrag]] في Genitiv: [[des Vertrags]].',
    ),
    WordOrderExercise(
      sentence: 'Anlässlich der Wahl spricht der Bürgermeister.',
      translation: 'يلقي رئيس البلدية كلمة بمناسبة الانتخابات.',
      topic: 'genitive',
      explanation: 'حرف الجر مع Genitiv أولاً، ثم الفعل [[spricht]].',
    ),
    FillBlankExercise(
      sentence: 'Anhand ___ Fotos erkannte man den Täter.',
      translation: 'عُرف الجاني بالاستناد إلى صور.',
      answer: 'von',
      distractors: ['mit', 'aus'],
      topic: 'von',
      explanation: 'جمع بلا أداة: [[anhand von Fotos]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Mithilfe von Nachbarn fanden wir die Katze.',
      distractors: [
        'Mithilfe Nachbarn fanden wir die Katze.',
        'Mithilfe mit Nachbarn fanden wir die Katze.',
      ],
      optionsAreGerman: true,
      topic: 'von',
      explanation: 'جمع بلا أداة ولا صفة: [[mithilfe von]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[von]] بعد [[anhand]]؟',
      answer: 'مع جمع بلا أداة',
      distractors: ['مع مفرد له أداة', 'في كل الحالات'],
      topic: 'von',
      explanation: '[[anhand eines Beispiels]] لكن [[anhand von Beispielen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Anstelle ___ Blumen brachte er Schokolade '
          'mit.]]',
      answer: 'von',
      topic: 'von',
      explanation: '[[Blumen]] جمع بلا أداة: [[anstelle von]].',
    ),
    WordOrderExercise(
      sentence: 'Anhand von Zahlen zeigt er das Problem.',
      translation: 'يبيّن المشكلة بالاستناد إلى أرقام.',
      topic: 'von',
      explanation: '[[anhand von Zahlen]] أولاً، ثم الفعل.',
    ),
  ],
  words: b2GenitivePrepositionsTwoWords,
);

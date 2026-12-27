import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_functional_verb_advanced.dart';

const c1FunctionalVerbAdvanced = Lesson(
  id: 'c1-15-functional-verb-advanced',
  levelCode: 'C1',
  title: 'نفس الاسم وأفعال مختلفة: in Gang setzen',
  titleGerman: 'Funktionsverbgefüge III',
  sections: [
    ExplanationSection(
      title: 'ثلاثة معانٍ',
      body: 'الاسم يبقى والفعل يغيّر المعنى: سبب، وبداية، وحالة:',
      phrases: [
        Phrase('Er setzte die Maschine in Gang.', 'شغّل الآلة. (سبب)'),
        Phrase('Die Verhandlungen kamen in Gang.', 'انطلقت المفاوضات. (بداية)'),
        Phrase('Das Projekt ist in Gang.', 'المشروع جارٍ. (حالة)'),
      ],
    ),
    ExplanationSection(
      title: 'أزواج أخرى',
      body:
          '[[zur Sprache bringen → zur Sprache kommen]] · [[in Kontakt '
          'bringen → in Kontakt stehen]] · [[in Bewegung setzen → in '
          'Bewegung sein]]',
      phrases: [
        Phrase('Sie brachte das Problem zur Sprache.', 'طرحت المشكلة للنقاش.'),
      ],
    ),
    ExplanationSection(
      title: 'تعابير الخطاب السياسي',
      body:
          '[[in Kauf nehmen]] يقبل بضرر · [[außer Acht lassen]] يُهمل · '
          '[[in Abrede stellen]] ينكر · [[auf Ablehnung stoßen]] يُقابَل '
          'بالرفض:',
      phrases: [
        Phrase('Der Vorschlag stieß auf Ablehnung.', 'قوبل الاقتراح بالرفض.'),
      ],
    ),
    ExplanationSection(
      title: 'شكل ثابت',
      body:
          'لا نغيّر الأداة ولا العدد، والنفي مع [[nicht]]: [[Wir dürfen '
          'das nicht außer Acht lassen]]',
      phrases: [
        Phrase(
          'Diesen Punkt dürfen wir nicht außer Acht lassen.',
          'لا يجوز أن نُهمل هذه النقطة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Verkehr kam völlig zum Erliegen.',
      'توقّفت حركة المرور تماماً.',
    ),
    Phrase(
      'Die Regierung muss schnell Abhilfe schaffen.',
      'على الحكومة أن تعالج الأمر بسرعة.',
    ),
    Phrase('Sie zog eine neue Reform in Erwägung.', 'فكّرت في إصلاح جديد.'),
    Phrase(
      'Der Verein wurde 1995 ins Leben gerufen.',
      'أُسّست الجمعية سنة 1995.',
    ),
    Phrase('Er nahm den Verlust in Kauf.', 'قبل بالخسارة.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Reform ___ 2019 in Gang.',
      translation: 'انطلق الإصلاح سنة 2019.',
      answer: 'kam',
      distractors: ['setzte', 'nahm'],
      explanation: 'البداية بلا ذكر السبب: [[in Gang kommen]].',
    ),
    FillBlankExercise(
      sentence: 'Der Streik brachte den Verkehr zum ___.',
      translation: 'أدّى الإضراب إلى توقّف حركة المرور.',
      answer: 'Erliegen',
      distractors: ['Erleben', 'Unterliegen'],
      explanation:
          'المصدر يصير اسماً بعد [[zum]]: [[erliegen → das Erliegen]] '
          '(التوقّف التامّ). [[bringen]] يسبّب، و[[kommen]] يحدث: [[zum '
          'Erliegen bringen / kommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Sie nahm lange Wege in Kauf.',
      answer: 'قبلت بطول الطريق',
      distractors: ['اشترت طرقاً', 'رفضت الطريق'],
      explanation: '[[in Kauf nehmen]] = يقبل بشيء مزعج من أجل هدف.',
    ),
    WordOrderExercise(
      sentence: 'Er stellte seinen Mut unter Beweis.',
      translation: 'أثبت شجاعته.',
      explanation: '[[unter Beweis stellen]]: التعبير في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Man muss Abhilfe ___.]]',
      answer: 'schaffen',
      explanation:
          '[[schaffen]] هنا تعني «يوجِد» حلاً لم يكن موجوداً، والاسم '
          '[[Abhilfe]] بلا أداة: [[Abhilfe schaffen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der neue Direktor ___ viele Reformen in Gang.',
      translation: 'أطلق المدير الجديد إصلاحات كثيرة.',
      answer: 'setzte',
      distractors: ['kam', 'war'],
      topic: 'cause',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Der Plan stieß auf Ablehnung.',
      answer: 'رُفضت الخطّة',
      distractors: ['نجحت الخطّة', 'تأخّرت الخطّة'],
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Der Minister stellte die Vorwürfe in ___.',
      translation: 'أنكر الوزير التهم.',
      answer: 'Abrede',
      distractors: ['Rede', 'Anrede'],
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: 'Die Produktion ist schon in ___.',
      translation: 'الإنتاج جارٍ الآن.',
      answer: 'Gang',
      distractors: ['Weg', 'Lauf nehmen'],
      topic: 'cause',
    ),
    WordOrderExercise(
      sentence: 'Wir dürfen die Kosten nicht außer Acht lassen.',
      translation: 'لا يجوز أن نُهمل التكاليف.',
      topic: 'form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Gespräche ___ endlich in Gang.',
      translation: 'انطلقت المحادثات أخيراً.',
      answer: 'kamen',
      distractors: ['setzten', 'stellten'],
      topic: 'cause',
      explanation: 'بداية بلا فاعل مسبّب: [[kommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق؟',
      german: 'Er setzt die Uhr in Gang. / Die Uhr ist in Gang.',
      answer: 'الأولى سبب والثانية حالة',
      distractors: ['الأولى حالة والثانية سبب', 'لا فرق'],
      topic: 'cause',
      explanation: '[[setzen]] يسبّب، و[[sein]] يصف.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[Ein Funke ___ die Reaktion in Gang.]] (سبّبت، ماضٍ)',
      answer: 'setzte',
      topic: 'cause',
      explanation: 'الشرارة هي السبب: [[in Gang setzen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تصف حالة؟',
      answer: 'Die Arbeiten sind in Gang.',
      distractors: [
        'Die Arbeiten kommen in Gang.',
        'Man setzt die Arbeiten in Gang.',
      ],
      optionsAreGerman: true,
      topic: 'cause',
      explanation: '[[in Gang sein]] = جارٍ الآن.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Das Thema steht zur Debatte.',
      answer: 'الموضوع مطروح للنقاش',
      distractors: ['انتهى النقاش', 'الموضوع ممنوع'],
      topic: 'meaning',
      explanation: '[[zur Debatte stehen]] = مطروح للنقاش.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Sie ließ den Rat außer Acht.',
      answer: 'أهملت النصيحة',
      distractors: ['اتّبعت النصيحة', 'طلبت نصيحة'],
      topic: 'meaning',
      explanation: '[[außer Acht lassen]] = لا ينتبه إلى.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er rief eine Stiftung ins Leben.',
      answer: 'Er gründete eine Stiftung.',
      distractors: [
        'Er rettete eine Stiftung.',
        'Er rief bei einer Stiftung an.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[ins Leben rufen]] = يؤسّس.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني التعبير؟',
      german: 'Wir ziehen einen Umzug in Erwägung.',
      answer: 'نفكّر في الانتقال',
      distractors: ['انتقلنا', 'نرفض الانتقال'],
      topic: 'meaning',
      explanation: '[[in Erwägung ziehen]] = يدرس إمكانية.',
    ),
    FillBlankExercise(
      sentence: 'Der Verkehr kam zum ___.',
      translation: 'توقّفت حركة المرور.',
      answer: 'Erliegen',
      distractors: ['Liegen', 'Ergeben'],
      topic: 'form',
      explanation: '[[zum Erliegen kommen]] = يتوقّف تماماً.',
    ),
    FillBlankExercise(
      sentence: 'Sie konnte ihr Können unter ___ stellen.',
      translation: 'استطاعت أن تثبت مهارتها.',
      answer: 'Beweis',
      distractors: ['Ausweis', 'Hinweis'],
      topic: 'form',
      explanation: '[[unter Beweis stellen]] = يثبت بالفعل.',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Wir müssen Verspätungen in Kauf ___.]]',
      answer: 'nehmen',
      topic: 'form',
      explanation: '[[in Kauf nehmen]] = يقبل بالضرر.',
    ),
    FillBlankExercise(
      sentence: 'Die Idee stieß ___ Ablehnung.',
      translation: 'قوبلت الفكرة بالرفض.',
      answer: 'auf',
      distractors: ['an', 'in'],
      topic: 'form',
      explanation: 'المعنى نفسه: [[stoßen auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er stellt die Tat in Abrede.',
      distractors: [
        'Er stellt die Tat in die Abrede.',
        'Er stellt die Tat in Abreden.',
      ],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'التعبير بلا أداة وبالمفرد.',
    ),
    WordOrderExercise(
      sentence: 'Der Antrag stieß auf breite Ablehnung.',
      translation: 'قوبل الطلب برفض واسع.',
      topic: 'form',
      explanation: 'يمكن إضافة صفة هنا: [[breite Ablehnung]].',
    ),
    WordOrderExercise(
      sentence: 'Die Firma will schnell Abhilfe schaffen.',
      translation: 'تريد الشركة معالجة الأمر بسرعة.',
      topic: 'form',
      explanation: '[[Abhilfe schaffen]] في آخر الجملة.',
    ),
  ],
  words: c1FunctionalVerbAdvancedWords,
);

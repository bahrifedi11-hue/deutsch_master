import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_euphemisms.dart';

const c1Euphemisms = Lesson(
  id: 'c1-32-euphemisms',
  levelCode: 'C1',
  title: 'تلطيف الكلام ولغة السياسة',
  titleGerman: 'Euphemismen und politische Sprache',
  sections: [
    ExplanationSection(
      title: 'الكلمة اللطيفة',
      body:
          'نستعملها أحياناً أدباً ([[verstorben]] بدل [[tot]])، وأحياناً '
          'لإخفاء الحقيقة ([[freisetzen]] بدل [[entlassen]]):',
      phrases: [
        Phrase(
          'Die Firma setzt 200 Mitarbeiter frei. = Sie entlässt 200 '
              'Mitarbeiter.',
          '«تحرّر» الشركة 200 موظّف = تسرّحهم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أمثلة شائعة',
      body:
          '[[Preisanpassung]] = رفع السعر · [[Nullwachstum]] = لا نموّ · '
          '[[bildungsfern]] = بلا تعليم كافٍ · [[Kollateralschaden]] = '
          'قتلى مدنيون:',
      phrases: [
        Phrase(
          'Zum Januar kommt eine Preisanpassung.',
          'في يناير يأتي «تعديل الأسعار».',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كلمات مشحونة',
      body:
          'الكلمة نفسها قد تحمل حكماً. نقارن بين الكلمة المحايدة والكلمة '
          'المشحونة:',
      phrases: [
        Phrase(
          'Die Partei spricht von einer „Flut“, die Statistik von 3000 '
              'Personen.',
          'يتكلّم الحزب عن «طوفان»، والإحصائية عن 3000 شخص.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ثلاثة أسئلة',
      body: 'من يقول؟ ولمن؟ ولماذا هذه الكلمة وليس غيرها؟',
      phrases: [
        Phrase(
          'Wer von „Rettung“ spricht, will Zustimmung.',
          'من يتكلّم عن «إنقاذ» يريد الموافقة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Er ist gestern friedlich eingeschlafen.', 'توفّي أمس بسلام.'),
    Phrase(
      'Man sollte die Gefahr nicht verharmlosen.',
      'لا ينبغي التهوين من الخطر.',
    ),
    Phrase(
      'Das Unwort des Jahres wird im Januar gewählt.',
      'تُختار أسوأ كلمة في السنة في يناير.',
    ),
    Phrase(
      '„Kostenbewusst“ heißt hier einfach: billig.',
      '«مراعٍ للتكاليف» تعني هنا ببساطة: رخيص.',
    ),
    Phrase(
      'Populisten versprechen einfache Lösungen.',
      'الشعبويون يعدون بحلول بسيطة.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ماذا تعني العبارة في الحقيقة؟',
      german: 'Der Verlag passt seine Preise an.',
      answer: 'الأسعار ترتفع',
      distractors: ['الأسعار تنخفض', 'الأسعار تُنشر'],
      explanation: '[[Preisanpassung]] كلمة لطيفة لرفع السعر.',
    ),
    FillBlankExercise(
      sentence: '„Freisetzen“ klingt besser als „___“.',
      translation: '«يحرّر» أجمل وقعاً من «يسرّح».',
      answer: 'entlassen',
      distractors: ['einstellen', 'befördern'],
      explanation: 'المعنى الحقيقي لـ[[freisetzen]] في العمل: [[entlassen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة محايدة؟',
      answer: 'Zuwanderung',
      distractors: ['Flut', 'Welle'],
      optionsAreGerman: true,
      explanation: 'الأخريان صورتان لكارثة طبيعية، فتخيفان.',
    ),
    WordOrderExercise(
      sentence: 'Dieses Wort beschönigt die Wirklichkeit.',
      translation: 'هذه الكلمة تجمّل الواقع.',
      explanation: '[[beschönigen]] + Akkusativ = يجمّل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة (لطيفة بدل [[gestorben]]): [[Sein Opa ist '
          'letzte Nacht ___.]] (ein-)',
      answer: 'eingeschlafen',
      explanation: 'تعبير لطيف عن الموت: [[einschlafen]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة لطيفة تخفي تسريح الموظّفين؟',
      answer: 'Personalabbau',
      distractors: ['Entlassung', 'Kündigung'],
      optionsAreGerman: true,
      topic: 'euph',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني العبارة في الحقيقة؟',
      german: 'Die Lage ist eine Herausforderung.',
      answer: 'الوضع صعب',
      distractors: ['الوضع ممتاز', 'الوضع انتهى'],
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Ein neutrales Wort für „Kampf gegen Müll“ ist „___“.',
      translation: 'كلمة محايدة بدل «حرب على النفايات» هي هذه.',
      answer: 'Müllvermeidung',
      distractors: ['Müllkrieg', 'Müllschlacht'],
      topic: 'neutral',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يساعد على كشف الدعاية؟',
      answer: 'Wem nützt dieses Wort?',
      distractors: ['Wie viele Buchstaben hat das Wort?', 'Ist das Wort alt?'],
      optionsAreGerman: true,
      topic: 'ask',
    ),
    WordOrderExercise(
      sentence: 'Man darf die Gefahr nicht verharmlosen.',
      translation: 'لا يجوز التهوين من الخطر.',
      topic: 'meaning',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة لطيفة بدل [[alt]] للأشخاص؟',
      answer: 'im besten Alter',
      distractors: ['uralt', 'abgelaufen'],
      optionsAreGerman: true,
      topic: 'euph',
      explanation: 'تعبير لطيف مؤدّب.',
    ),
    FillBlankExercise(
      sentence: '„Seniorenresidenz“ sagt man statt „___“.',
      translation: 'نقول «إقامة كبار السنّ» بدل هذه الكلمة.',
      answer: 'Altersheim',
      distractors: ['Kinderheim', 'Krankenhaus'],
      topic: 'euph',
      explanation: 'كلمة ألطف لدار المسنّين.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقول [[verstorben]] بدل [[tot]]؟',
      answer: 'احتراماً ولطفاً',
      distractors: ['لأنّها أقصر', 'لأنّ المعنى مختلف'],
      topic: 'euph',
      explanation: 'التلطيف هنا أدب لا خداع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني العبارة في الحقيقة؟',
      german: 'Wir müssen uns leider von Ihnen trennen.',
      answer: 'أنت مسرّح من العمل',
      distractors: ['نحن مسافرون', 'نريد أن نتزوّج'],
      topic: 'meaning',
      explanation: 'لغة الشركات عند التسريح.',
    ),
    FillBlankExercise(
      sentence: '„Nullwachstum“ bedeutet: Die Wirtschaft wächst ___.',
      translation: '«نموّ صفري» تعني: الاقتصاد لا ينمو.',
      answer: 'nicht',
      distractors: ['schnell', 'langsam'],
      topic: 'meaning',
      explanation: '[[null]] = لا شيء.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[„Kleiner Unfall“? Du darfst die Katastrophe nicht '
          '___.]] (يهوّن من)',
      answer: 'verharmlosen',
      topic: 'meaning',
      explanation: '[[verharmlosen]] = يهوّن من شيء خطير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عنوان محايد؟',
      answer: '200 Menschen protestieren vor dem Rathaus',
      distractors: [
        'Chaoten belagern das Rathaus',
        'Helden stürmen das Rathaus',
      ],
      optionsAreGerman: true,
      topic: 'neutral',
      explanation: 'يذكر العدد والمكان بلا حكم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تحمل حكماً سلبياً؟',
      answer: 'Gerede',
      distractors: ['Gespräch', 'Diskussion'],
      optionsAreGerman: true,
      topic: 'neutral',
      explanation: '[[Gerede]] = كلام فارغ.',
    ),
    FillBlankExercise(
      sentence:
          'Statt „Asylflut“ schreibt eine seriöse Zeitung „steigende Zahl '
          'der ___“.',
      translation:
          'بدل «طوفان اللجوء» تكتب الجريدة الجادّة «عدد متزايد من طلبات '
          'اللجوء».',
      answer: 'Asylanträge',
      distractors: ['Asylwelle', 'Eindringlinge'],
      topic: 'neutral',
      explanation: 'كلمة إدارية بلا صورة مخيفة.',
    ),
    WordOrderExercise(
      sentence: 'Neutrale Wörter helfen bei einer sachlichen Diskussion.',
      translation: 'الكلمات المحايدة تساعد على نقاش موضوعي.',
      topic: 'neutral',
      explanation: 'كلمات بلا حكم: نقاش موضوعي.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نسأل أولاً عند خطاب سياسي؟',
      answer: 'من يتكلّم ولأيّ هدف؟',
      distractors: ['كم دقيقة دام الخطاب؟', 'ما لون القاعة؟'],
      topic: 'ask',
      explanation: 'الهدف يفسّر اختيار الكلمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يفعل كاتب ناقد بكلمة مشحونة؟',
      answer: 'يضعها بين علامتي اقتباس أو يشرحها',
      distractors: ['يكرّرها كما هي', 'يكتبها بحرف كبير'],
      topic: 'ask',
      explanation: 'هكذا يُظهر أنّها ليست كلمته.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا قد يقول حزب [[Rettungspaket]]؟',
      german: 'Das Rettungspaket kostet 40 Milliarden.',
      answer: 'كلمة «إنقاذ» تجلب الموافقة',
      distractors: ['لأنّه طرد في البريد', 'لأنّ الرقم صغير'],
      topic: 'ask',
      explanation: 'الصورة الإيجابية تغطّي الكلفة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نقارن لنكشف التجميل؟',
      answer: 'الكلمة بالواقع الذي تصفه',
      distractors: ['الكلمة بترجمتها فقط', 'الكلمة بطولها'],
      topic: 'ask',
      explanation: 'نسأل: ماذا يحدث فعلاً؟',
    ),
    WordOrderExercise(
      sentence: 'Das klingt schön, bedeutet aber etwas anderes.',
      translation: 'هذا وقعه جميل، لكنّ معناه شيء آخر.',
      topic: 'euph',
      explanation: 'نفرّق بين وقع الكلمة ومعناها.',
    ),
  ],
  words: c1EuphemismsWords,
);

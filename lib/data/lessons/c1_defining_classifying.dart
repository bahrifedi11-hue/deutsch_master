import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_defining_classifying.dart';

const c1DefiningClassifying = Lesson(
  id: 'c1-38-defining-classifying',
  levelCode: 'C1',
  title: 'التعريف والتصنيف',
  titleGerman: 'Definieren und Klassifizieren',
  sections: [
    ExplanationSection(
      title: 'التعريف',
      body: 'ثلاثة قوالب ثابتة:',
      phrases: [
        Phrase(
          'Unter einem Säugetier versteht man ein Tier, das seine Jungen '
              'säugt.',
          'نقصد بالثديّ حيواناً يُرضع صغاره.',
        ),
        Phrase(
          'Der Wal wird als Säugetier bezeichnet.',
          'يُسمّى الحوت حيواناً ثديّاً.',
        ),
        Phrase('Der Hund gilt als treu.', 'يُعتبر الكلب وفيّاً.'),
      ],
    ),
    ExplanationSection(
      title: 'التعريف الجيّد',
      body: 'النوع العامّ أولاً، ثم الفرق عن غيره:',
      phrases: [
        Phrase(
          'Ein Stuhl ist ein Möbelstück, auf dem eine Person sitzen kann.',
          'الكرسي قطعة أثاث يستطيع شخص أن يجلس عليها.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التصنيف',
      body:
          '[[sich einteilen lassen in]] + Akkusativ · [[umfassen]] + '
          'Akkusativ · [[zählen zu]] و[[gehören zu]] + Dativ:',
      phrases: [
        Phrase(
          'Tiere lassen sich in zwei Gruppen einteilen.',
          'يمكن تقسيم الحيوانات إلى مجموعتين.',
        ),
        Phrase(
          'Die Katze zählt zu den Raubtieren.',
          'تُعدّ القطّة من الحيوانات المفترسة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أخطاء شائعة',
      body: 'لا نعرّف الكلمة بنفسها، ولا بمثال فقط:',
      phrases: [
        Phrase(
          'Falsch: Ein Lehrer ist jemand, der lehrt.',
          'خطأ: المعلّم هو من يعلّم.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Unter Evolution versteht man die langsame Entwicklung der '
          'Lebewesen.',
      'نقصد بالتطوّر النموّ البطيء للكائنات الحيّة.',
    ),
    Phrase('Die Gruppe umfasst etwa 40 Arten.', 'تضمّ المجموعة نحو 40 نوعاً.'),
    Phrase('Schlangen gehören zu den Reptilien.', 'الثعابين من الزواحف.'),
    Phrase(
      'Dieses Merkmal fehlt bei Vögeln.',
      'هذه السمة غير موجودة عند الطيور.',
    ),
    Phrase(
      '„Obst“ ist der Oberbegriff für Äpfel, Birnen und Pflaumen.',
      '«الفواكه» هي الكلمة العامّة للتفّاح والإجاص والبرقوق.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Unter einem Reptil ___ man ein Tier mit trockener Haut.',
      translation: 'نقصد بالزاحف حيواناً ذا جلد جافّ.',
      answer: 'versteht',
      distractors: ['bezeichnet', 'gilt'],
      explanation: 'القالب: [[unter … versteht man …]]',
    ),
    FillBlankExercise(
      sentence: 'Der Delfin zählt ___ den Säugetieren.',
      translation: 'يُعدّ الدلفين من الثديّات.',
      answer: 'zu',
      distractors: ['in', 'als'],
      explanation: 'المعنى نفسه: [[zählen zu]] + Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Pflanzen lassen sich ___ mehrere Gruppen einteilen.',
      translation: 'يمكن تقسيم النباتات إلى عدّة مجموعات.',
      answer: 'in',
      distractors: ['zu', 'auf'],
      explanation: 'المعنى نفسه: [[einteilen in]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ تعريف جيّد؟',
      answer: 'Ein Messer ist ein Werkzeug zum Schneiden.',
      distractors: [
        'Ein Messer ist ein Messer.',
        'Ein Messer ist zum Beispiel in der Küche.',
      ],
      optionsAreGerman: true,
      explanation: 'النوع العامّ ([[Werkzeug]]) ثم الفرق ([[zum Schneiden]]).',
    ),
    WordOrderExercise(
      sentence: 'Der Löwe gilt als König der Tiere.',
      translation: 'يُعتبر الأسد ملك الحيوانات.',
      explanation: 'المعنى نفسه: [[gelten als]] + Nominativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Fledermaus wird ___ Säugetier bezeichnet.',
      translation: 'يُسمّى الخفّاش حيواناً ثديّاً.',
      answer: 'als',
      distractors: ['für', 'zu'],
      topic: 'define',
    ),
    FillBlankExercise(
      sentence:
          '___ einem Ökosystem versteht man die Einheit von Lebewesen und '
          'Umgebung.',
      translation: 'نقصد بالنظام البيئي وحدة الكائنات الحيّة وبيئتها.',
      answer: 'Unter',
      distractors: ['Über', 'Mit'],
      topic: 'define',
    ),
    FillBlankExercise(
      sentence: 'Rosen gehören ___ den Blumen.',
      translation: 'الورود من الأزهار.',
      answer: 'zu',
      distractors: ['in', 'bei'],
      topic: 'classify',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الخطأ في هذا التعريف؟',
      german: 'Ein Fahrer ist jemand, der fährt.',
      answer: 'يعرّف الكلمة بنفسها',
      distractors: ['طويل جدّاً', 'فيه مصدر'],
      topic: 'good',
    ),
    WordOrderExercise(
      sentence: 'Die Liste umfasst alle bekannten Arten.',
      translation: 'تضمّ القائمة كل الأنواع المعروفة.',
      topic: 'classify',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er gilt ___ der beste Kenner der Vögel.',
      translation: 'يُعتبر أفضل عارف بالطيور.',
      answer: 'als',
      distractors: ['wie', 'für'],
      topic: 'define',
      explanation: 'المعنى نفسه: [[gelten als]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Unter Lyrik ___ man Gedichte.]]',
      answer: 'versteht',
      topic: 'define',
      explanation: 'القالب: [[unter … versteht man]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wasser wird als Lebensquelle bezeichnet.',
      distractors: [
        'Wasser bezeichnet als Lebensquelle.',
        'Wasser wird Lebensquelle bezeichnen.',
      ],
      optionsAreGerman: true,
      topic: 'define',
      explanation: 'Passiv مع [[als]]: [[wird als … bezeichnet]].',
    ),
    WordOrderExercise(
      sentence: 'Unter einem Wald versteht man viele Bäume.',
      translation: 'نقصد بالغابة أشجاراً كثيرة.',
      topic: 'define',
      explanation: '[[unter]] + Dativ، ثم الفعل، ثم [[man]].',
    ),
    FillBlankExercise(
      sentence: 'Man kann Bücher ___ Romane und Sachbücher einteilen.',
      translation: 'يمكن تقسيم الكتب إلى روايات وكتب معرفية.',
      answer: 'in',
      distractors: ['zu', 'als'],
      topic: 'classify',
      explanation: 'المعنى نفسه: [[einteilen in]] + Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Kurs ___ zehn Einheiten.',
      translation: 'تضمّ الدورة عشر وحدات.',
      answer: 'umfasst',
      distractors: ['zählt zu', 'gehört'],
      topic: 'classify',
      explanation: '[[umfassen]] + Akkusativ = يضمّ.',
    ),
    FillBlankExercise(
      sentence: 'Österreich zählt ___ den Alpenländern.',
      translation: 'تُعدّ النمسا من بلدان الألب.',
      answer: 'zu',
      distractors: ['in', 'als'],
      topic: 'classify',
      explanation: 'المعنى نفسه: [[zählen zu]] + Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جرّ: [[Der Tee gehört ___ den Getränken.]]',
      answer: 'zu',
      topic: 'classify',
      explanation: '[[gehören zu]] + Dativ = من ضمن.',
    ),
    MultipleChoiceExercise(
      prompt: 'ممّ يتكوّن التعريف الجيّد؟',
      answer: 'نوع عامّ + فرق',
      distractors: ['مثال فقط', 'رأي + مثال'],
      topic: 'good',
      explanation: '[[Oberbegriff]] ثم [[Merkmal]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ تعريف جيّد؟',
      answer: 'Ein Bäcker ist ein Handwerker, der Brot herstellt.',
      distractors: [
        'Ein Bäcker ist einer, der bäckt.',
        'Ein Bäcker ist Herr Kunz.',
      ],
      optionsAreGerman: true,
      topic: 'good',
      explanation: 'نوع عامّ [[Handwerker]] ثم الفرق.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما النوع العامّ لـ[[Geige, Flöte, Trommel]]؟',
      answer: 'Musikinstrument',
      distractors: ['Orchester', 'Konzert'],
      optionsAreGerman: true,
      topic: 'good',
      explanation: 'كلّها آلات موسيقية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق الذي يميّز الطيور؟',
      german: 'Vögel sind Tiere, die …',
      answer: 'Federn haben',
      distractors: ['leben', 'fressen'],
      optionsAreGerman: true,
      topic: 'good',
      explanation: 'السمة المميّزة لا توجد عند غيرها.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الخطأ في هذا التعريف؟',
      german: 'Ein Säugetier ist zum Beispiel ein Pferd.',
      answer: 'يعطي مثالاً بلا تعريف',
      distractors: ['يعرّف الكلمة بنفسها', 'لا خطأ فيه'],
      topic: 'good',
      explanation: 'المثال يأتي بعد التعريف لا مكانه.',
    ),
    FillBlankExercise(
      sentence: 'Der Pinguin ist ein Vogel, ___ nicht fliegen kann.',
      translation: 'البطريق طائر لا يستطيع الطيران.',
      answer: 'der',
      distractors: ['den', 'das'],
      topic: 'good',
      explanation: 'الفرق في جملة موصولة، والموصول فاعل مذكّر.',
    ),
    WordOrderExercise(
      sentence: 'Die Tiere lassen sich nach Größe einteilen.',
      translation: 'يمكن تصنيف الحيوانات حسب الحجم.',
      topic: 'classify',
      explanation: '[[nach]] + Dativ = حسب (معيار التصنيف).',
    ),
  ],
  words: c1DefiningClassifyingWords,
);

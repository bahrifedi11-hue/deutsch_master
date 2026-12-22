import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_education_science_system.dart';

const c1EducationScienceSystem = Lesson(
  id: 'c1-49-education-science-system',
  levelCode: 'C1',
  title: 'الجامعة والبحث في البلدان الناطقة بالألمانية',
  titleGerman: 'Hochschule und Forschung',
  sections: [
    ExplanationSection(
      title: 'كلمات مركّبة طويلة',
      body: 'نبدأ من الآخر: الجزء الأخير هو المعنى الأساسي ويعطي الأداة:',
      phrases: [
        Phrase(
          'die Hochschulzugangsberechtigung = die Berechtigung für den '
              'Zugang zur Hochschule',
          'حقّ الالتحاق بالجامعة',
        ),
        Phrase(
          'das Auswahlverfahren = das Verfahren, mit dem ausgewählt wird',
          'إجراء الاختيار',
        ),
      ],
    ),
    ExplanationSection(
      title: 'رسالة إلى أستاذ',
      body: 'المخاطبة باللقب، ثم من أنا، ثم الطلب، ثم الختام:',
      phrases: [
        Phrase(
          'Sehr geehrte Frau Professorin Lang,',
          'السيّدة الأستاذة لانغ المحترمة،',
        ),
        Phrase(
          'ich studiere im vierten Semester Biologie und möchte Sie um ein '
              'Gutachten bitten.',
          'أدرس الأحياء في الفصل الرابع وأودّ أن أطلب منكم رسالة توصية.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المسار الدراسي بأسلوب اسمي',
      body: 'في السيرة الذاتية بلا أفعال: اسم + زمن:',
      phrases: [
        Phrase(
          '2019–2022: Studium der Chemie an der Universität Lauental',
          '2019–2022: دراسة الكيمياء في جامعة لاونتال',
        ),
      ],
    ),
    ExplanationSection(
      title: 'عبارات مفيدة',
      body:
          '[[sich bewerben um]] + Akkusativ · [[zugelassen werden]] · '
          '[[eine Prüfung ablegen]]:',
      phrases: [
        Phrase('Sie hat sich um ein Stipendium beworben.', 'تقدّمت بطلب منحة.'),
      ],
    ),
  ],
  examples: [
    Phrase('Für den Kurs besteht Anwesenheitspflicht.', 'حضور الدورة إجباري.'),
    Phrase(
      'Mit freundlichen Grüßen, Samir Haddad',
      'مع أطيب التحيات، سمير حدّاد',
    ),
    Phrase(
      'Über einen Termin in Ihrer Sprechzeit würde ich mich freuen.',
      'يسرّني أن أحصل على موعد في ساعة استقبالكم.',
    ),
    Phrase(
      'Das Projekt wird durch Drittmittel finanziert.',
      'يُموَّل المشروع من تمويل خارجي.',
    ),
    Phrase(
      'Nach dem Abschluss des Masters begann sie ihre Promotion.',
      'بعد إنهاء الماجستير بدأت الدكتوراه.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er bewirbt sich ___ ein Stipendium.',
      translation: 'يتقدّم بطلب منحة.',
      answer: 'um',
      distractors: ['an', 'nach'],
      explanation: 'المعنى نفسه: [[sich bewerben um]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المعنى الأساسي للكلمة؟',
      german: 'die Studienplatzvergabe',
      answer: 'Vergabe',
      distractors: ['Studium', 'Platz'],
      optionsAreGerman: true,
      explanation: 'الجزء الأخير هو الأساس: [[die Vergabe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ بداية تناسب رسالة إلى أستاذ؟',
      answer: 'Sehr geehrter Herr Professor Wolf,',
      distractors: ['Hallo Wolf,', 'Hi Prof,'],
      optionsAreGerman: true,
      explanation: 'المخاطبة الرسمية مع اللقب.',
    ),
    WordOrderExercise(
      sentence: 'Ich möchte Sie um ein Gutachten bitten.',
      translation: 'أودّ أن أطلب منكم رسالة توصية.',
      explanation: '[[jemanden um etwas bitten]]: Akkusativ ثم [[um]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالاسم من [[studieren]]: [[2018–2021: ___ der Physik]]',
      answer: 'Studium',
      explanation: 'في السيرة الذاتية أسلوب اسمي.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ neue Prüfungsordnung gilt ab Oktober.',
      translation: 'لائحة الامتحانات الجديدة سارية من أكتوبر.',
      answer: 'Die',
      distractors: ['Das', 'Der'],
      topic: 'compound',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ختام يناسب رسالة إلى أستاذة؟',
      answer: 'Mit freundlichen Grüßen',
      distractors: ['Bis dann!', 'Küsschen'],
      optionsAreGerman: true,
      topic: 'letter',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سطر يناسب سيرة ذاتية؟',
      answer: '2020: Abschluss des Studiums',
      distractors: [
        '2020 habe ich endlich fertig studiert',
        '2020: Studium war fertig, juhu!',
      ],
      optionsAreGerman: true,
      topic: 'cv',
    ),
    FillBlankExercise(
      sentence: 'Die Studentin wurde zum Studium ___.',
      translation: 'قُبلت الطالبة في الدراسة.',
      answer: 'zugelassen',
      distractors: ['losgelassen', 'zulassen'],
      topic: 'phrases',
    ),
    WordOrderExercise(
      sentence: 'Ich würde mich über einen Termin freuen.',
      translation: 'يسرّني أن أحصل على موعد.',
      topic: 'letter',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ Auswahlgespräch dauert zwanzig Minuten.',
      translation: 'تستغرق مقابلة الاختيار عشرين دقيقة.',
      answer: 'Das',
      distractors: ['Die', 'Der'],
      topic: 'compound',
      explanation: 'الجزء الأخير يعطي الأداة: [[das Gespräch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني الكلمة؟',
      german: 'die Semesterabschlussfeier',
      answer: 'حفلة نهاية الفصل',
      distractors: ['امتحان نهاية الفصل', 'بداية الفصل'],
      topic: 'compound',
      explanation: 'نقرأ من الآخر: [[Feier]] ثم [[Abschluss]] ثم [[Semester]].',
    ),
    TypingExercise(
      prompt:
          'اكتب الكلمة الأساسية: [[die Hochschulzugangsberechtigung → die '
          '___]]',
      answer: 'Berechtigung',
      topic: 'compound',
      explanation: 'الجزء الأخير هو الأساس.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب أجزاء الرسالة:',
      answer: 'المخاطبة، من أنا، الطلب، الختام',
      distractors: [
        'الطلب، الختام، المخاطبة، من أنا',
        'من أنا، الختام، المخاطبة، الطلب',
      ],
      topic: 'letter',
      explanation: 'من التعريف بالنفس إلى الطلب.',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte Sie ___ einen Termin bitten.',
      translation: 'أودّ أن أطلب منكم موعداً.',
      answer: 'um',
      distractors: ['für', 'nach'],
      topic: 'letter',
      explanation: 'المعنى نفسه: [[bitten um]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي لا يناسب رسالة إلى أستاذ؟',
      answer: 'Ich brauche das bis morgen!',
      distractors: ['Vielen Dank im Voraus.', 'Ich wäre Ihnen sehr dankbar.'],
      optionsAreGerman: true,
      topic: 'letter',
      explanation: 'لا أوامر في رسالة طلب.',
    ),
    WordOrderExercise(
      sentence: 'Ich studiere im dritten Semester Medizin.',
      translation: 'أدرس الطبّ في الفصل الثالث.',
      topic: 'letter',
      explanation: 'نعرّف بأنفسنا في أول الرسالة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب الاسمي؟',
      german: 'Ich arbeitete als Assistent.',
      answer: 'Tätigkeit als Assistent',
      distractors: ['Ich als Assistent tätig', 'Assistent arbeiten'],
      optionsAreGerman: true,
      topic: 'cv',
      explanation: 'في السيرة الذاتية: اسم + [[als]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالاسم من [[teilnehmen]]: [[2021: ___ an einem Sprachkurs]]',
      answer: 'Teilnahme',
      topic: 'cv',
      explanation: 'المعنى نفسه: [[die Teilnahme an]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سطر يناسب سيرة ذاتية؟',
      answer: '2017–2018: Aufenthalt in Spanien',
      distractors: [
        '2017 war ich mal so in Spanien',
        'Spanien war super schön',
      ],
      optionsAreGerman: true,
      topic: 'cv',
      explanation: 'زمن + اسم، بلا رأي.',
    ),
    FillBlankExercise(
      sentence: 'Er hat sich um ein Stipendium ___.',
      translation: 'تقدّم بطلب منحة.',
      answer: 'beworben',
      distractors: ['geworben', 'bewerbt'],
      topic: 'phrases',
      explanation: 'Partizip II من [[sich bewerben]]: [[beworben]].',
    ),
    FillBlankExercise(
      sentence: 'Im Juli muss sie drei Prüfungen ___.',
      translation: 'عليها أن تجتاز ثلاثة امتحانات في يوليو.',
      answer: 'ablegen',
      distractors: ['hinlegen', 'auflegen'],
      topic: 'phrases',
      explanation: '[[eine Prüfung ablegen]] = يجتاز امتحاناً (رسمي).',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جرّ: [[Er bewirbt sich ___ einen Studienplatz.]]',
      answer: 'um',
      topic: 'phrases',
      explanation: 'المعنى نفسه: [[sich bewerben um]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Das Projekt wird von einer Stiftung finanziert.',
      translation: 'تموّل المشروع مؤسّسة خيرية.',
      topic: 'phrases',
      explanation: 'Passiv مع [[von]] + Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نفهم كلمة مركّبة طويلة؟',
      answer: 'نقسمها ونبدأ من آخرها',
      distractors: ['نترجم أول حرفين', 'نتجاهلها'],
      topic: 'compound',
      explanation: 'الأساس في الآخر، وما قبله يوضّحه.',
    ),
  ],
  words: c1EducationScienceSystemWords,
);

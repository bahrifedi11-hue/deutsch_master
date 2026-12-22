import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_shortening_compounds.dart';

const b2ShorteningCompounds = Lesson(
  id: 'b2-49-shortening-compounds',
  levelCode: 'B2',
  title: 'كلمات طويلة واختصارات',
  titleGerman: 'Komplexe Komposita und Kurzwörter',
  sections: [
    ExplanationSection(
      title: 'نقرأ من الآخر',
      body:
          'الكلمة الأخيرة هي الأساس، وهي التي تحدّد الأداة والجمع. الكلمات '
          'قبلها تشرحها:',
      phrases: [
        Phrase(
          'die Krankenversicherungskarte = die Karte der Versicherung für '
              'Kranke',
          'بطاقة التأمين الصحّي',
        ),
        Phrase(
          'das Haustürschloss = das Schloss an der Tür des Hauses',
          'قفل باب البيت',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الحروف بين الأجزاء',
      body:
          'كثيراً ما نجد [[-s-]] أو [[-n-]] أو [[-en-]] بين الأجزاء. بعد '
          '[[-ung, -heit, -keit, -ion, -tät, -schaft]] نجد دائماً تقريباً '
          '[[-s-]]:',
      phrases: [
        Phrase(
          'die Wohnungssuche, die Sicherheitskontrolle',
          'البحث عن سكن، التفتيش الأمني',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الاختصارات',
      body:
          'الأداة من الكلمة الأخيرة، والجمع غالباً [[-s]]، والنبر على آخر '
          'حرف:',
      phrases: [
        Phrase('die EU = die Europäische Union', 'الاتّحاد الأوروبي'),
        Phrase('der Lkw / die Lkws = der Lastkraftwagen', 'الشاحنة / الشاحنات'),
        Phrase(
          'die GmbH = die Gesellschaft mit beschränkter Haftung',
          'شركة ذات مسؤولية محدودة',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كلمات مقصوصة',
      body:
          'في الكلام اليومي نأخذ جزءاً من الكلمة، والأداة هي أداة الكلمة '
          'الكاملة:',
      phrases: [
        Phrase(
          'die Uni, der Azubi, das Abo, die Info',
          'الجامعة، المتدرّب المهني، الاشتراك، المعلومة',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Hast du deine Krankenversicherungskarte dabei?',
      'هل معك بطاقة التأمين الصحّي؟',
    ),
    Phrase('Der Pkw stand vor der Uni.', 'كانت السيارة واقفة أمام الجامعة.'),
    Phrase('Unser Azubi lernt sehr schnell.', 'يتعلّم متدرّبنا بسرعة كبيرة.'),
    Phrase(
      'Die EU hat 27 Mitgliedsstaaten.',
      'في الاتّحاد الأوروبي 27 دولة عضواً.',
    ),
    Phrase(
      'Die Aufenthaltsgenehmigung gilt zwei Jahre.',
      'تصريح الإقامة صالح سنتين.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما هي [[die Haustürschlüsselkopie]]؟',
      answer: 'eine Kopie',
      distractors: ['ein Schlüssel', 'eine Tür'],
      optionsAreGerman: true,
      explanation: 'نقرأ من الآخر: [[Kopie]] هي الأساس.',
    ),
    FillBlankExercise(
      sentence: '___ Straßenbahnhaltestelle ist gleich um die Ecke.',
      translation: 'محطّة الترام قريبة جداً.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      explanation: 'الكلمة الأخيرة [[die Haltestelle]] تحدّد الأداة.',
    ),
    FillBlankExercise(
      sentence: '___ Lkw steht auf der Brücke.',
      translation: 'الشاحنة واقفة على الجسر.',
      answer: 'Der',
      distractors: ['Die', 'Das'],
      explanation: 'من [[der Lastkraftwagen]]: [[der Lkw]].',
    ),
    WordOrderExercise(
      sentence: 'Mein Abo läuft Ende des Jahres aus.',
      translation: 'ينتهي اشتراكي في آخر السنة.',
      explanation: 'الفعل [[läuft]] ثانياً، و[[aus]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة الكاملة بلا أداة: [[die Uni = die ___]]',
      answer: 'Universität',
      explanation: 'كلمة مقصوصة من [[die Universität]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ Arbeitszeitmodell gefällt allen.',
      translation: 'نظام أوقات العمل هذا يعجب الجميع. (das Modell)',
      answer: 'Das',
      distractors: ['Der', 'Die'],
      topic: 'last',
    ),
    MultipleChoiceExercise(
      prompt: 'ما هو [[der Geburtstagskuchenteller]]؟',
      answer: 'ein Teller',
      distractors: ['ein Kuchen', 'ein Geburtstag'],
      optionsAreGerman: true,
      topic: 'last',
    ),
    FillBlankExercise(
      sentence: 'Wir fahren mit ___ Pkw. (der Wagen)',
      translation: 'نسافر بالسيارة.',
      answer: 'dem',
      distractors: ['der', 'den'],
      topic: 'abbreviation',
    ),
    FillBlankExercise(
      sentence: 'die Sicherheit + die Regel → die ___',
      translation: 'قاعدة السلامة',
      answer: 'Sicherheitsregel',
      distractors: ['Sicherheitregel', 'Sicherheitenregel'],
      topic: 'linking',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الكلمة الكاملة من [[der Azubi]]؟',
      answer: 'der Auszubildende',
      distractors: ['der Ausländer', 'der Ausbilder'],
      optionsAreGerman: true,
      topic: 'short',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ Kinderzimmerfenster ist offen.',
      translation: 'نافذة غرفة الأطفال مفتوحة.',
      answer: 'Das',
      distractors: ['Der', 'Die'],
      topic: 'last',
      explanation: 'الأداة من الكلمة الأخيرة: [[das Fenster]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالأداة: [[___ Wochenendausflug war schön.]] (der Ausflug)',
      answer: 'Der',
      topic: 'last',
      explanation: 'الكلمة الأخيرة تحدّد الأداة: [[der Ausflug]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما هو [[das Autobahnraststättenpersonal]]؟',
      answer: 'Menschen, die dort arbeiten',
      distractors: ['eine lange Autobahn', 'ein Platz für Autos'],
      optionsAreGerman: true,
      topic: 'last',
      explanation: 'نقرأ من الآخر: [[das Personal]] هم العاملون.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة هي نوع من الحقائب؟',
      answer: 'die Schultasche',
      distractors: ['die Taschenlampe', 'das Taschengeld'],
      optionsAreGerman: true,
      topic: 'last',
      explanation: 'الكلمة الأخيرة هي الأساس: [[die Tasche]].',
    ),
    FillBlankExercise(
      sentence: '___ EU hat viele Mitglieder. (die Union)',
      translation: 'للاتّحاد الأوروبي أعضاء كثيرون.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      topic: 'abbreviation',
      explanation: 'من [[die Europäische Union]].',
    ),
    FillBlankExercise(
      sentence: 'Auf der Autobahn sind heute viele ___.',
      translation: 'على الطريق السريع شاحنات كثيرة اليوم.',
      answer: 'Lkws',
      distractors: ['Lkwen', 'Lkwe'],
      topic: 'abbreviation',
      explanation: 'جمع الاختصارات غالباً بـ[[-s]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بالأداة: [[___ GmbH gehört zwei Schwestern.]] (die '
          'Gesellschaft)',
      answer: 'Die',
      topic: 'abbreviation',
      explanation: 'الأداة من [[die Gesellschaft]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين النبر في [[EU]] و[[Pkw]]؟',
      answer: 'على الحرف الأخير',
      distractors: ['على الحرف الأول', 'لا يوجد نبر'],
      topic: 'abbreviation',
      explanation:
          'في الاختصارات التي نقرؤها حرفاً حرفاً يكون النبر على آخر حرف.',
    ),
    FillBlankExercise(
      sentence: 'die Wohnung + die Suche → die ___',
      translation: 'البحث عن سكن',
      answer: 'Wohnungssuche',
      distractors: ['Wohnungsuche', 'Wohnungensuche'],
      topic: 'linking',
      explanation: 'بعد [[-ung]] تأتي [[-s-]].',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة بلا أداة: [[die Prüfung + der Termin → der ___]]',
      answer: 'Prüfungstermin',
      topic: 'linking',
      explanation: 'بعد [[-ung]] تأتي [[-s-]]: [[Prüfungstermin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'die Freundschaftskarte',
      distractors: ['die Freundschaftkarte', 'die Freundschaftenkarte'],
      optionsAreGerman: true,
      topic: 'linking',
      explanation: 'بعد [[-schaft]] تأتي [[-s-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الكلمة الكاملة من [[das Abo]]؟',
      answer: 'das Abonnement',
      distractors: ['der Abend', 'die Abholung'],
      optionsAreGerman: true,
      topic: 'short',
      explanation: 'كلمة مقصوصة من [[das Abonnement]] = الاشتراك.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe eine wichtige ___ für dich.',
      translation: 'عندي معلومة مهمّة لك.',
      answer: 'Info',
      distractors: ['Uni', 'Demo'],
      topic: 'short',
      explanation: 'من [[die Information]].',
    ),
    WordOrderExercise(
      sentence: 'Die Uni beginnt erst im Oktober.',
      translation: 'تبدأ الدراسة في الجامعة في أكتوبر فقط.',
      topic: 'short',
      explanation: '[[die Uni]] ثم الفعل ثم الزمن.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نستعمل كلمات مثل [[Uni]] و[[Azubi]] خاصّة؟',
      answer: 'في الكلام اليومي',
      distractors: ['في نصوص القوانين', 'في الأدب القديم فقط'],
      topic: 'short',
      explanation: 'الكلمات المقصوصة من الكلام اليومي.',
    ),
  ],
  words: b2ShorteningCompoundsWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_infinitive_perfect_passive.dart';

const b2InfinitivePerfectPassive = Lesson(
  id: 'b2-41-infinitive-perfect-passive',
  levelCode: 'B2',
  title: 'المصدر في الماضي وفي Passiv',
  titleGerman: 'Infinitiv Perfekt und Passiv',
  sections: [
    ExplanationSection(
      title: 'المصدر في الماضي',
      body:
          'الفعل حدث قبل فعل الجملة الرئيسية: Partizip II + [[zu haben]] '
          'أو [[zu sein]]:',
      phrases: [
        Phrase(
          'Ich freue mich, dich getroffen zu haben.',
          'يسعدني أنّني التقيت بك.',
        ),
        Phrase(
          'Er behauptet, pünktlich angekommen zu sein.',
          'يزعم أنّه وصل في موعده.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المصدر العادي أم الماضي؟',
      body:
          'المصدر العادي: في الوقت نفسه أو بعده. المصدر في الماضي: قبله. '
          'زمن الجملة الرئيسية لا يغيّر شيئاً:',
      phrases: [
        Phrase('Sie hofft, den Preis zu gewinnen.', 'تأمل أن تفوز بالجائزة.'),
        Phrase(
          'Sie ist stolz, den Preis gewonnen zu haben.',
          'هي فخورة بأنّها فازت بالجائزة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المصدر في Passiv',
      body: 'Partizip II + [[zu werden]]: يُفعل بالشخص شيء:',
      phrases: [
        Phrase('Er hofft, eingeladen zu werden.', 'يأمل أن يُدعى.'),
        Phrase(
          'Niemand möchte gern belogen werden.',
          'لا أحد يحبّ أن يُكذب عليه.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'Passiv في الماضي',
      body: 'Partizip II + [[worden zu sein]]:',
      phrases: [
        Phrase(
          'Sie behauptet, nicht gefragt worden zu sein.',
          'تزعم أنّها لم تُسأل.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Es tut mir leid, dich gekränkt zu haben.',
      'يؤسفني أنّني جرحت شعورك.',
    ),
    Phrase(
      'Er bereut es, so früh gegangen zu sein.',
      'يندم على أنّه ذهب مبكّراً جداً.',
    ),
    Phrase(
      'Wir danken Ihnen dafür, uns geholfen zu haben.',
      'نشكركم على أنّكم ساعدتمونا.',
    ),
    Phrase('Ich habe Angst, ausgelacht zu werden.', 'أخاف أن يُضحك عليّ.'),
    Phrase(
      'Sie erinnert sich, ihn einmal gesehen zu haben.',
      'تتذكّر أنّها رأته مرّة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Es tut ihm leid, dich angelogen zu ___.',
      translation: 'يؤسفه أنّه كذب عليك.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      explanation: '[[anlügen]] مع [[haben]]، والفعل حدث من قبل.',
    ),
    FillBlankExercise(
      sentence: 'Sie ist froh, gesund nach Hause gekommen zu ___.',
      translation: 'هي سعيدة بأنّها عادت إلى البيت سالمة.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      explanation: '[[kommen]] فعل حركة مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er hofft, dass man ihn einlädt.',
      answer: 'Er hofft, eingeladen zu werden.',
      distractors: [
        'Er hofft, eingeladen zu haben.',
        'Er hofft, jemanden einzuladen.',
      ],
      optionsAreGerman: true,
      explanation:
          'المعنى نفسه: [[man lädt ihn ein]] = Passiv: [[eingeladen zu '
          'werden]].',
    ),
    WordOrderExercise(
      sentence: 'Ich glaube, ihn schon gesehen zu haben.',
      translation: 'أظنّ أنّني رأيته من قبل.',
      explanation: 'Partizip II ثم [[zu haben]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Er bereut, dass er das gesagt hat. → Er bereut, '
          'das gesagt ___.]]',
      answer: 'zu haben',
      explanation: 'الماضي: Partizip II + [[zu haben]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich erinnere mich, das Buch gelesen zu ___.',
      translation: 'أتذكّر أنّني قرأت الكتاب.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'past',
    ),
    FillBlankExercise(
      sentence: 'Er gibt zu, zu schnell gefahren zu ___.',
      translation: 'يعترف بأنّه قاد بسرعة كبيرة.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'past',
    ),
    FillBlankExercise(
      sentence: 'Das Kind hat Angst, bestraft zu ___.',
      translation: 'يخاف الطفل أن يُعاقَب.',
      answer: 'werden',
      distractors: ['haben', 'sein worden'],
      topic: 'passive',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حدث أولاً؟',
      german: 'Sie freut sich, die Prüfung bestanden zu haben.',
      answer: 'die Prüfung',
      distractors: ['die Freude', 'beides gleichzeitig'],
      optionsAreGerman: true,
      topic: 'time',
    ),
    WordOrderExercise(
      sentence: 'Sie hofft, bald operiert zu werden.',
      translation: 'تأمل أن تُجرى لها العملية قريباً.',
      topic: 'passive',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er behauptet, nichts gehört zu haben.',
      distractors: [
        'Er behauptet, nichts zu gehört haben.',
        'Er behauptet, nichts gehört haben zu.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'الترتيب: Partizip II ثم [[zu]] ثم [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Wir sind stolz, das geschafft zu ___.',
      translation: 'نحن فخورون بأنّنا نجحنا في ذلك.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'past',
      explanation: '[[schaffen]] مع [[haben]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Sie glaubt, dass sie eingeschlafen ist. → Sie '
          'glaubt, eingeschlafen ___.]]',
      answer: 'zu sein',
      topic: 'past',
      explanation: '[[einschlafen]] مع [[sein]]: [[zu sein]].',
    ),
    WordOrderExercise(
      sentence: 'Er bereut es, geschwiegen zu haben.',
      translation: 'يندم على أنّه سكت.',
      topic: 'past',
      explanation: '[[geschwiegen]] ثم [[zu haben]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Der Hund liebt es, gestreichelt zu ___.',
      translation: 'يحبّ الكلب أن يُمسح عليه.',
      answer: 'werden',
      distractors: ['haben', 'sein'],
      topic: 'passive',
      explanation: 'الكلب لا يفعل، بل يُفعل به: Passiv مع [[werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Sie möchte nicht, dass man sie stört.',
      answer: 'Sie möchte nicht gestört werden.',
      distractors: [
        'Sie möchte nicht gestört haben.',
        'Sie möchte nicht stören.',
      ],
      optionsAreGerman: true,
      topic: 'passive',
      explanation: 'بعد [[möchte]] يأتي المصدر بلا [[zu]]: [[gestört werden]].',
    ),
    FillBlankExercise(
      sentence: 'Er behauptet, nicht informiert worden zu ___.',
      translation: 'يزعم أنّه لم يُبلَّغ.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'passive',
      explanation: 'Passiv في الماضي: [[worden zu sein]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Er hofft, dass er gewählt wird. → Er hofft, '
          'gewählt ___.]]',
      answer: 'zu werden',
      topic: 'passive',
      explanation: 'Passiv في الحاضر: Partizip II + [[zu werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة حدث الفعل الثاني من قبل؟',
      answer: 'Ich freue mich, dich gesehen zu haben.',
      distractors: [
        'Ich freue mich, dich zu sehen.',
        'Ich freue mich darauf, dich zu sehen.',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'المصدر في الماضي: [[gesehen zu haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي جملة الفعل الثاني في المستقبل؟',
      answer: 'Sie plant, nach Wien zu ziehen.',
      distractors: [
        'Sie bereut, nach Wien gezogen zu sein.',
        'Sie erinnert sich, in Wien gewohnt zu haben.',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'المصدر العادي بعد [[planen]] يعني المستقبل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er war froh, dass er Arbeit gefunden hatte.',
      answer: 'Er war froh, Arbeit gefunden zu haben.',
      distractors: [
        'Er war froh, Arbeit zu finden.',
        'Er war froh, gefunden zu werden.',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'وجد العمل قبل أن يفرح، فنستعمل المصدر في الماضي.',
    ),
    FillBlankExercise(
      sentence: 'Ich verspreche dir, morgen ___.',
      translation: 'أعدك بأن أتّصل غداً.',
      answer: 'anzurufen',
      distractors: ['angerufen zu haben', 'angerufen zu werden'],
      topic: 'time',
      explanation: 'الفعل في المستقبل، فنستعمل المصدر العادي.',
    ),
    WordOrderExercise(
      sentence: 'Er hofft, nicht erkannt zu werden.',
      translation: 'يأمل ألّا يتعرّف عليه أحد.',
      topic: 'passive',
      explanation: 'Passiv: [[erkannt zu werden]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Sie gibt zu, den Termin ___.',
      translation: 'تعترف بأنّها نسيت الموعد.',
      answer: 'vergessen zu haben',
      distractors: ['vergessen zu sein', 'vergessen zu werden'],
      topic: 'past',
      explanation: '[[vergessen]] مع [[haben]]، والفعل حدث من قبل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er ist traurig, nicht eingeladen worden zu sein.',
      distractors: [
        'Er ist traurig, nicht eingeladen geworden zu sein.',
        'Er ist traurig, nicht eingeladen worden zu haben.',
      ],
      optionsAreGerman: true,
      topic: 'passive',
      explanation: 'في Passiv [[worden]] بلا [[ge-]]، مع [[sein]].',
    ),
  ],
  words: b2InfinitivePerfectPassiveWords,
);

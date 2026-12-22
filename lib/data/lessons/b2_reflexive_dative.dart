import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_reflexive_dative.dart';

const b2ReflexiveDative = Lesson(
  id: 'b2-35-reflexive-dative',
  levelCode: 'B2',
  title: 'الأفعال المنعكسة مع Dativ، و einander',
  titleGerman: 'Reflexiv und reziprok',
  sections: [
    ExplanationSection(
      title: 'متى يكون sich في Dativ؟',
      body:
          'إذا كان في الجملة مفعول آخر في Akkusativ، يكون الضمير المنعكس '
          'في Dativ: [[mir, dir, sich, uns, euch, sich]].',
      phrases: [
        Phrase('Ich wasche mich.', 'أغتسل.'),
        Phrase('Ich wasche mir die Hände.', 'أغسل يديّ.'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال دائماً مع Dativ',
      body:
          '[[sich etwas merken]] · [[sich etwas vornehmen]] · [[sich etwas '
          'vorstellen]] · [[sich etwas aneignen]]',
      phrases: [
        Phrase('Ich merke mir den Namen.', 'أحفظ الاسم.'),
        Phrase('Stell dir vor, ich habe gewonnen!', 'تخيّل، لقد فزت!'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال منعكسة دائماً مع Akkusativ',
      body:
          '[[sich weigern]] · [[sich beeilen]] · [[sich konzentrieren]]. '
          'لا توجد هذه الأفعال هنا بلا [[sich]]:',
      phrases: [Phrase('Ich weigere mich, das zu tun.', 'أرفض أن أفعل ذلك.')],
    ),
    ExplanationSection(
      title: 'التبادل: einander',
      body: '«بعضهم بعضاً». مع حرف الجر تُكتب كلمة واحدة:',
      phrases: [
        Phrase(
          'Sie helfen einander. = Sie helfen sich gegenseitig.',
          'يساعد بعضهم بعضاً.',
        ),
        Phrase(
          'Wir lernen miteinander und voneinander.',
          'نتعلّم معاً، ويتعلّم بعضنا من بعض.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Hast du dir die Telefonnummer gemerkt?', 'هل حفظت رقم الهاتف؟'),
    Phrase(
      'Ich habe mir vorgenommen, jeden Tag zu üben.',
      'عزمت على أن أتمرّن كل يوم.',
    ),
    Phrase('Er hat sich die Sprache selbst angeeignet.', 'تعلّم اللغة بنفسه.'),
    Phrase('Sie weigert sich, darüber zu sprechen.', 'ترفض الكلام عن ذلك.'),
    Phrase(
      'Die Kinder spielen friedlich miteinander.',
      'يلعب الأطفال معاً بهدوء.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich kann ___ keine Zahlen merken.',
      translation: 'لا أستطيع حفظ الأرقام.',
      answer: 'mir',
      distractors: ['mich', 'sich'],
      explanation:
          'يوجد مفعول آخر [[keine Zahlen]]، فالضمير في Dativ: [[mir]].',
    ),
    FillBlankExercise(
      sentence: 'Putzt du ___ die Zähne?',
      translation: 'هل تنظّف أسنانك؟',
      answer: 'dir',
      distractors: ['dich', 'sich'],
      explanation: 'المفعول [[die Zähne]] في Akkusativ، فالضمير [[dir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Die beiden vertrauen einander.',
      answer: 'Er vertraut ihr und sie vertraut ihm.',
      distractors: [
        'Er vertraut ihr, aber sie ihm nicht.',
        'Beide vertrauen niemandem.',
      ],
      optionsAreGerman: true,
      explanation: '[[einander]]: كل واحد يثق بالآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er weigert sich, das Formular zu unterschreiben.',
      translation: 'يرفض أن يوقّع الاستمارة.',
      explanation: '[[sich weigern]]، ثم فاصلة، ثم [[zu]] + المصدر.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Sie sprechen oft ___.]] (mit + einander)',
      answer: 'miteinander',
      explanation: 'حرف الجر مع [[einander]] كلمة واحدة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Hast du ___ für morgen etwas vorgenommen?',
      translation: 'هل نويت شيئاً للغد؟',
      answer: 'dir',
      distractors: ['dich', 'sich'],
      topic: 'dative',
    ),
    FillBlankExercise(
      sentence: 'Ich weigere ___, länger zu warten.',
      translation: 'أرفض أن أنتظر أكثر.',
      answer: 'mich',
      distractors: ['mir', 'sich'],
      topic: 'accusative',
    ),
    FillBlankExercise(
      sentence:
          'Tom und Lea haben sich getrennt. Sie wohnen jetzt weit ___ '
          'entfernt.',
      translation: 'انفصل توم وليا. يسكنان الآن بعيداً أحدهما عن الآخر.',
      answer: 'voneinander',
      distractors: ['miteinander', 'füreinander'],
      topic: 'einander',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich habe mir den Arm gebrochen.',
      distractors: [
        'Ich habe mich den Arm gebrochen.',
        'Ich habe sich den Arm gebrochen.',
      ],
      optionsAreGerman: true,
      topic: 'dative',
    ),
    WordOrderExercise(
      sentence: 'Wir haben uns das Haus angesehen.',
      translation: 'شاهدنا البيت.',
      topic: 'dative',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Zieh ___ eine warme Jacke an!',
      translation: 'البس سترة دافئة!',
      answer: 'dir',
      distractors: ['dich', 'sich'],
      topic: 'dative',
      explanation: 'المفعول [[eine Jacke]] في Akkusativ، فالضمير [[dir]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالضمير: [[Ich wasche ___ die Haare.]]',
      answer: 'mir',
      topic: 'dative',
      explanation: 'المفعول [[die Haare]]، فالضمير في Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Stell dir vor, es schneit!',
      distractors: [
        'Stell dich vor, es schneit!',
        'Stell sich vor, es schneit!',
      ],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: '[[sich etwas vorstellen]] = يتخيّل، مع Dativ.',
    ),
    WordOrderExercise(
      sentence: 'Sie merkt sich jedes neue Wort.',
      translation: 'تحفظ كل كلمة جديدة.',
      topic: 'dative',
      explanation: 'الفعل ثانياً، ثم [[sich]]، ثم المفعول.',
    ),
    FillBlankExercise(
      sentence: 'Wir müssen ___ beeilen.',
      translation: 'علينا أن نسرع.',
      answer: 'uns',
      distractors: ['wir', 'sich'],
      topic: 'accusative',
      explanation: '[[sich beeilen]] مع [[wir]]: [[uns]].',
    ),
    FillBlankExercise(
      sentence: 'Konzentrier ___ auf die Aufgabe!',
      translation: 'ركّز على المهمّة!',
      answer: 'dich',
      distractors: ['dir', 'sich'],
      topic: 'accusative',
      explanation: 'لا يوجد مفعول آخر، فالضمير في Akkusativ: [[dich]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالضمير: [[Du weigerst ___ immer, mir zu helfen.]]',
      answer: 'dich',
      topic: 'accusative',
      explanation: '[[sich weigern]] مع Akkusativ: [[dich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich ziehe mich schnell an.',
      distractors: ['Ich ziehe mir schnell an.', 'Ich ziehe sich schnell an.'],
      optionsAreGerman: true,
      topic: 'accusative',
      explanation: 'بلا مفعول آخر: [[mich]] في Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Gute Nachbarn helfen ___.',
      translation: 'الجيران الطيّبون يساعد بعضهم بعضاً.',
      answer: 'einander',
      distractors: ['voneinander', 'miteinander'],
      topic: 'einander',
      explanation: '[[helfen]] بلا حرف جر، فنقول [[einander]] وحدها.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Wir haben lange nichts ___ gehört.]] (von + '
          'einander)',
      answer: 'voneinander',
      topic: 'einander',
      explanation: 'حرف الجر [[von]] مع [[einander]] كلمة واحدة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie denken oft aneinander.',
      distractors: [
        'Sie denken oft an einander sich.',
        'Sie denken oft einanderan.',
      ],
      optionsAreGerman: true,
      topic: 'einander',
      explanation:
          'المعنى نفسه: [[denken an]] + [[einander]] = [[aneinander]].',
    ),
    WordOrderExercise(
      sentence: 'Die Geschwister streiten nie miteinander.',
      translation: 'لا يتشاجر الإخوة أبداً.',
      topic: 'einander',
      explanation: '[[streiten mit]]: [[miteinander]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Meine Eltern haben ___ ein neues Auto gekauft.',
      translation: 'اشترى والداي لنفسيهما سيارة جديدة.',
      answer: 'sich',
      distractors: ['ihnen selbst', 'ihr'],
      topic: 'dative',
      explanation: 'مع [[sie]] (الجمع) الضمير المنعكس هو [[sich]] دائماً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما حالة الضمير؟',
      german: 'Ich kaufe mir ein Eis.',
      answer: 'Dativ',
      distractors: ['Akkusativ', 'Nominativ'],
      optionsAreGerman: true,
      topic: 'dative',
      explanation: 'المفعول [[ein Eis]] في Akkusativ، و[[mir]] في Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما حالة الضمير؟',
      german: 'Ich freue mich.',
      answer: 'Akkusativ',
      distractors: ['Dativ', 'Genitiv'],
      optionsAreGerman: true,
      topic: 'accusative',
      explanation: 'لا يوجد مفعول آخر: [[mich]] في Akkusativ.',
    ),
  ],
  words: b2ReflexiveDativeWords,
);

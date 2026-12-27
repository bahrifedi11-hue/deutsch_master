import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_free_speech_discussion.dart';

const c1FreeSpeechDiscussion = Lesson(
  id: 'c1-53-free-speech-discussion',
  levelCode: 'C1',
  title: 'النقاش الحرّ والمقاطعة اللطيفة',
  titleGerman: 'Diskussion moderieren',
  sections: [
    ExplanationSection(
      title: 'إدارة النقاش',
      body: 'نعطي الكلمة، ونلخّص، ونعود إلى الموضوع:',
      phrases: [
        Phrase('Frau Sommer, Sie haben das Wort.', 'السيّدة زومر، الكلمة لكم.'),
        Phrase(
          'Um auf unsere Frage zurückzukommen: Wer bezahlt das?',
          'لنعد إلى سؤالنا: من يدفع ذلك؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المقاطعة بلباقة',
      body: 'نستأذن أولاً، ونقول شيئاً قصيراً، ثم نعيد الكلمة:',
      phrases: [
        Phrase(
          'Wenn ich da kurz einhaken darf: Das stimmt so nicht.',
          'إن سمحتم لي أن أتدخّل قليلاً: هذا ليس دقيقاً.',
        ),
        Phrase('Lassen Sie mich bitte ausreden.', 'دعوني أكمل كلامي من فضلكم.'),
      ],
    ),
    ExplanationSection(
      title: 'كسب الوقت',
      body: 'عبارة قصيرة تعطينا ثواني للتفكير:',
      phrases: [
        Phrase('Das ist eine berechtigte Frage.', 'هذا سؤال في محلّه.'),
        Phrase('Da muss ich kurz nachdenken.', 'عليّ أن أفكّر قليلاً.'),
      ],
    ),
    ExplanationSection(
      title: 'السؤال الذي لا نريد جوابه',
      body: 'نقول ذلك بوضوح بدل التهرّب:',
      phrases: [
        Phrase(
          'Dazu möchte ich im Moment nichts sagen.',
          'لا أريد أن أقول شيئاً عن هذا الآن.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Darf ich dazu etwas ergänzen?', 'هل لي أن أضيف شيئاً إلى هذا؟'),
    Phrase('Fassen wir kurz zusammen.', 'لنلخّص باختصار.'),
    Phrase('Sie sind meiner Frage ausgewichen.', 'تهرّبتم من سؤالي.'),
    Phrase(
      'Einen Moment, Herr Lind war zuerst dran.',
      'لحظة، كان دور السيّد ليند أولاً.',
    ),
    Phrase(
      'Damit sind wir am Ende unserer Sendung.',
      'بهذا نصل إلى نهاية برنامجنا.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Um ___ das Thema zurückzukommen: Was kostet es?',
      translation: 'لنعد إلى الموضوع: كم يكلّف؟',
      answer: 'auf',
      distractors: ['zu', 'über'],
      explanation: 'المعنى نفسه: [[zurückkommen auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تقاطع بلباقة؟',
      answer: 'Darf ich da kurz einhaken?',
      distractors: ['Seien Sie doch mal still!', 'Blödsinn!'],
      optionsAreGerman: true,
      explanation: 'الاستئذان أولاً.',
    ),
    FillBlankExercise(
      sentence: 'Lassen Sie mich bitte ___!',
      translation: 'دعوني أكمل كلامي من فضلكم!',
      answer: 'ausreden',
      distractors: ['überreden', 'bereden'],
      explanation: '[[ausreden lassen]] = يتركه يكمل كلامه.',
    ),
    WordOrderExercise(
      sentence: 'Darf ich dazu kurz etwas sagen?',
      alsoCorrect: [
        'Darf ich kurz etwas dazu sagen?',
        'Darf ich kurz dazu etwas sagen?',
      ],
      translation: 'هل لي أن أقول شيئاً قصيراً عن هذا؟',
      explanation: 'الفعل في الآخر بعد [[dürfen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Frau Beck, Sie haben das ___.]] (الكلمة لكم)',
      answer: 'Wort',
      explanation: 'عبارة إعطاء الكلمة: [[Sie haben das Wort]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wenn ich da kurz einhaken ___, …',
      translation: 'إن سمحتم لي أن أتدخّل قليلاً …',
      answer: 'darf',
      distractors: ['dürfen', 'darfst'],
      topic: 'interrupt',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة تكسب وقتاً للتفكير؟',
      answer: 'Das ist eine berechtigte Frage.',
      distractors: ['Die Sendung ist zu Ende.', 'Ja.'],
      optionsAreGerman: true,
      topic: 'time',
    ),
    FillBlankExercise(
      sentence: 'Kommen wir auf Ihre erste Frage ___.',
      translation: 'لنعد إلى سؤالكم الأول.',
      answer: 'zurück',
      distractors: ['hinaus', 'hinunter'],
      topic: 'lead',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جواب متهرّب؟',
      german: 'Haben Sie das gewusst?',
      answer: 'Wissen Sie, das Leben ist kompliziert.',
      distractors: ['Nein, davon wusste ich nichts.', 'Ja, seit März.'],
      optionsAreGerman: true,
      topic: 'evade',
    ),
    WordOrderExercise(
      sentence: 'Darf ich an dieser Stelle etwas ergänzen?',
      alsoCorrect: ['Darf ich etwas an dieser Stelle ergänzen?'],
      translation: 'هل لي أن أضيف شيئاً هنا؟',
      topic: 'interrupt',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعطي الكلمة لشخص؟',
      answer: 'Herr Lind, was meinen Sie dazu?',
      distractors: ['Herr Lind, jetzt nicht!', 'Ich rede weiter.'],
      optionsAreGerman: true,
      topic: 'lead',
      explanation: 'سؤال مباشر باسم المتكلّم.',
    ),
    FillBlankExercise(
      sentence: '___ wir kurz zusammen, was bisher gesagt wurde.',
      translation: 'لنلخّص باختصار ما قيل حتى الآن.',
      answer: 'Fassen',
      distractors: ['Halten', 'Legen'],
      topic: 'lead',
      explanation: '[[zusammenfassen]] = يلخّص.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يفعل المدير إذا خرج الضيف عن الموضوع؟',
      answer: 'يعيده بلطف إلى السؤال',
      distractors: ['يطرده فوراً', 'يتكلّم عن نفسه'],
      topic: 'lead',
      explanation: 'المعنى نفسه: [[Um auf unsere Frage zurückzukommen …]]',
    ),
    WordOrderExercise(
      sentence: 'Kommen wir zu unserer Frage zurück.',
      translation: 'لنعد إلى سؤالنا.',
      topic: 'lead',
      explanation: '[[zurückkommen zu / auf]]: الجزء [[zurück]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تدافع عن حقّك في الكلام بلباقة؟',
      answer: 'Ich würde das gern noch zu Ende führen.',
      distractors: ['Mund zu!', 'Sie reden sowieso nur Unsinn.'],
      optionsAreGerman: true,
      topic: 'interrupt',
      explanation: 'طلب مهذّب مع [[würde gern]].',
    ),
    FillBlankExercise(
      sentence: 'Entschuldigung, wenn ich Sie ___, aber die Zeit läuft.',
      translation: 'عفواً على المقاطعة، لكنّ الوقت يمرّ.',
      answer: 'unterbreche',
      distractors: ['unterhalte', 'unterschreibe'],
      topic: 'interrupt',
      explanation: '[[unterbrechen]] = يقاطع.',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Darf ich ___ einhaken?]] (قليلاً)',
      answer: 'kurz',
      topic: 'interrupt',
      explanation: '[[kurz]] تعد بأنّ التدخّل قصير.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نقول [[kurz]] عند المقاطعة؟',
      answer: 'لنطمئن المتكلّم أنّنا لن نطيل',
      distractors: ['لأنّ الجملة قصيرة', 'لنغضبه'],
      topic: 'interrupt',
      explanation: 'هكذا تصير المقاطعة ألطف.',
    ),
    FillBlankExercise(
      sentence: 'Gute Frage, da muss ich kurz ___.',
      translation: 'سؤال جيّد، عليّ أن أفكّر قليلاً.',
      answer: 'nachdenken',
      distractors: ['nachholen', 'nachgeben'],
      topic: 'time',
      explanation: 'عبارة تكسب ثواني.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة تكسب وقتاً؟',
      answer: 'Lassen Sie mich kurz überlegen.',
      distractors: ['Auf Wiedersehen.', 'Das Wetter ist schön.'],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'نطلب لحظة تفكير بصراحة.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل عبارات كسب الوقت؟',
      answer: 'عندما نحتاج إلى ثوانٍ للتفكير',
      distractors: ['في كل جملة', 'عندما ينتهي النقاش'],
      topic: 'time',
      explanation: 'الإكثار منها يبدو تهرّباً.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نقول إذا لا نريد الجواب؟',
      answer: 'Dazu möchte ich heute nichts sagen.',
      distractors: ['Fragen Sie nicht so dumm!', 'Das geht Sie gar nichts an!'],
      optionsAreGerman: true,
      topic: 'evade',
      explanation: 'الصراحة أفضل من التهرّب.',
    ),
    FillBlankExercise(
      sentence: 'Der Minister ___ der Frage aus.',
      translation: 'يتهرّب الوزير من السؤال.',
      answer: 'weicht',
      distractors: ['weckt', 'weint'],
      topic: 'evade',
      explanation: 'المعنى نفسه: [[ausweichen]] + Dativ: [[weicht … aus]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جواب مباشر؟',
      german: 'Treten Sie zurück?',
      answer: 'Nein.',
      distractors: [
        'Darüber wird viel geredet.',
        'Schauen Sie, das ist eine lange Geschichte.',
      ],
      optionsAreGerman: true,
      topic: 'evade',
      explanation: 'نعم أو لا أولاً، ثم الشرح.',
    ),
    WordOrderExercise(
      sentence: 'Sie sind meiner Frage schon wieder ausgewichen.',
      translation: 'تهرّبتم من سؤالي مرّة أخرى.',
      topic: 'evade',
      explanation: '[[ausweichen]] مع [[sein]]: [[ist ausgewichen]].',
    ),
  ],
  words: c1FreeSpeechDiscussionWords,
);

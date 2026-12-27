import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_adversative_clauses.dart';

const b2AdversativeClauses = Lesson(
  id: 'b2-04-adversative-clauses',
  levelCode: 'B2',
  title: 'المقابلة: während و hingegen و wohingegen',
  titleGerman: 'Adversativsätze',
  sections: [
    ExplanationSection(
      title: 'الرابطة während للمقابلة',
      body:
          '[[während]] لها معنيان. الزمن: حدثان في الوقت نفسه. والمقابلة: '
          'شيئان مختلفان. في الحالتين يأتي الفعل في الآخر.\n'
          'كيف نعرف؟ في المقابلة نقارن بين شخصين أو شيئين مختلفين.',
      phrases: [
        Phrase(
          'Während er gern reist, bleibt sie lieber zu Hause.',
          'بينما يحبّ هو السفر تفضّل هي البقاء في البيت.',
        ),
        Phrase(
          'Während ich koche, höre ich Musik.',
          'أثناء الطبخ أستمع إلى الموسيقى.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمتان hingegen و dagegen',
      body:
          'كلتاهما ظرف في جملة رئيسية بمعنى «أمّا … فـ». تأتيان بعد الفعل '
          'أو بعد الكلمة التي نقارنها مباشرة:',
      phrases: [
        Phrase(
          'Er reist gern. Sie hingegen bleibt zu Hause.',
          'هو يحبّ السفر. أمّا هي فتبقى في البيت.',
        ),
        Phrase(
          'Früher heiratete man jung. Heute wartet man dagegen länger.',
          'قديماً كان الناس يتزوّجون صغاراً. أمّا اليوم فينتظرون أكثر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الرابطة wohingegen',
      body:
          '[[wohingegen]] رسمية. تأتي دائماً في الجملة الثانية، والفعل في '
          'الآخر:',
      phrases: [
        Phrase(
          'Mein Opa schreibt Briefe, wohingegen ich nur Nachrichten '
              'schicke.',
          'جدّي يكتب رسائل، في حين أرسل أنا رسائل قصيرة فقط.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التعبير im Gegensatz zu',
      body: 'بعد [[im Gegensatz zu]] (على عكس) يأتي اسم أو ضمير في Dativ:',
      phrases: [
        Phrase(
          'Im Gegensatz zu meinen Eltern lebe ich in der Stadt.',
          'على عكس والديّ أعيش في المدينة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Während die Großeltern acht Kinder hatten, haben wir nur eins.',
      'بينما كان للجدّين ثمانية أطفال ليس لنا إلّا طفل واحد.',
    ),
    Phrase(
      'Die Jungen nutzen das Handy. Die Älteren hingegen lesen die '
          'Zeitung.',
      'الشباب يستعملون الهاتف. أمّا الأكبر سنّاً فيقرؤون الجريدة.',
    ),
    Phrase(
      'Mein Bruder ist ruhig, wohingegen meine Schwester viel redet.',
      'أخي هادئ، في حين تتكلم أختي كثيراً.',
    ),
    Phrase(
      'Im Gegensatz zu dir stehe ich gern früh auf.',
      'على عكسك أحبّ أن أستيقظ باكراً.',
    ),
    Phrase(
      'Im Norden regnet es oft, im Süden dagegen selten.',
      'في الشمال ينزل المطر كثيراً، أمّا في الجنوب فنادراً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: '___ meine Mutter streng ist, erlaubt mein Vater fast alles.',
      translation: 'بينما أمّي صارمة يسمح أبي بكل شيء تقريباً.',
      answer: 'Während',
      distractors: ['Hingegen', 'Dagegen'],
      explanation: 'جملة فرعية، والفعل [[ist]] في آخرها: [[während]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة فيها مقابلة، لا زمن؟',
      answer: 'Während er spart, gibt sie viel aus.',
      distractors: [
        'Während er schlief, klingelte das Telefon.',
        'Während wir aßen, regnete es.',
      ],
      optionsAreGerman: true,
      explanation: 'هنا نقارن بين شخصين مختلفين: هو يوفّر وهي تنفق.',
    ),
    FillBlankExercise(
      sentence: 'Im Gegensatz zu ___ Bruder spielt er kein Instrument.',
      translation: 'على عكس أخيه لا يعزف هو على أي آلة.',
      answer: 'seinem',
      distractors: ['seinen', 'sein'],
      explanation: 'بعد [[im Gegensatz zu]] يأتي Dativ: [[seinem Bruder]].',
    ),
    WordOrderExercise(
      sentence: 'Während sie arbeitet, ist er arbeitslos.',
      translation: 'بينما تعمل هي فإنّه هو عاطل عن العمل.',
      explanation:
          'الفعل [[arbeitet]] في آخر الجملة الفرعية، ثم [[ist]] مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich mag Tee, ___ meine Frau Kaffee mag.]] (رسمية، تبدأ '
          'بـ[[wo]])',
      answer: 'wohingegen',
      explanation:
          'الفعل [[mag]] في الآخر، والجملة الثانية مقابلة: [[wohingegen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '___ der Vater arbeitet, ist der Großvater schon in Rente.',
      translation: 'بينما يعمل الأب فإنّ الجدّ متقاعد منذ مدّة.',
      answer: 'Während',
      distractors: ['Hingegen', 'Dagegen'],
      topic: 'waehrend',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hingegen wohnt allein.',
      distractors: ['Er hingegen allein wohnt.', 'Hingegen er wohnt allein.'],
      optionsAreGerman: true,
      topic: 'hingegen',
    ),
    FillBlankExercise(
      sentence: 'Früher schrieb man Briefe, ___ man heute E-Mails schickt.',
      translation:
          'قديماً كان الناس يكتبون رسائل، في حين يرسلون اليوم رسائل '
          'إلكترونية.',
      answer: 'wohingegen',
      distractors: ['hingegen', 'dagegen'],
      topic: 'wohingegen',
    ),
    FillBlankExercise(
      sentence: 'Im Gegensatz zu ___ Schwester ist sie sportlich.',
      translation: 'على عكس أختها هي رياضية.',
      answer: 'ihrer',
      distractors: ['ihre', 'ihren'],
      topic: 'gegensatz',
    ),
    WordOrderExercise(
      sentence: 'Während er viel verdient, hat sie wenig Geld.',
      translation: 'بينما يكسب هو كثيراً فإنّ مالها قليل.',
      topic: 'waehrend',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '___ die Stadt wächst, werden die Dörfer kleiner.',
      translation: 'بينما تكبر المدينة تصغر القرى.',
      answer: 'Während',
      distractors: ['Dagegen', 'Hingegen'],
      topic: 'waehrend',
      explanation: 'مقارنة في جملة فرعية، والفعل [[wächst]] في آخرها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة فيها معنى الزمن؟',
      answer: 'Während ich lerne, höre ich Musik.',
      distractors: [
        'Während er reich ist, ist sie arm.',
        'Während ich Tee mag, mag er Kaffee.',
      ],
      optionsAreGerman: true,
      topic: 'waehrend',
      explanation: 'شخص واحد يفعل شيئين في الوقت نفسه: هذا زمن.',
    ),
    WordOrderExercise(
      sentence: 'Während sie viel liest, sieht er nur fern.',
      translation: 'بينما تقرأ هي كثيراً يشاهد هو التلفاز فقط.',
      topic: 'waehrend',
      explanation: 'الفعل [[liest]] في الآخر، ثم [[sieht]] مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي الفعل في جملة [[während]]؟',
      answer: 'am Ende',
      distractors: ['an Position 2', 'am Anfang'],
      optionsAreGerman: true,
      topic: 'waehrend',
      explanation: '[[während]] تبدأ جملة فرعية، فالفعل في آخرها.',
    ),
    FillBlankExercise(
      sentence: 'Mein Vater tanzt gern. Ich ___ tanze nie.',
      translation: 'أبي يحبّ الرقص. أمّا أنا فلا أرقص أبداً.',
      answer: 'hingegen',
      distractors: ['während', 'wohingegen'],
      topic: 'hingegen',
      explanation: 'الفعل في المكان الثاني، فهي جملة رئيسية: [[hingegen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لها معنى [[hingegen]]؟',
      answer: 'dagegen',
      distractors: ['deswegen', 'danach'],
      optionsAreGerman: true,
      topic: 'hingegen',
      explanation: '[[hingegen]] و[[dagegen]] بالمعنى نفسه: أمّا … فـ.',
    ),
    FillBlankExercise(
      sentence: 'Am Tag ist es warm, in der Nacht ___ ist es kalt.',
      translation: 'في النهار الجوّ دافئ، أمّا في الليل فبارد.',
      answer: 'hingegen',
      distractors: ['während', 'wohingegen'],
      topic: 'hingegen',
      explanation:
          '[[hingegen]] بعد الكلمة التي نقارنها، والفعل [[ist]] بعدها، لا '
          'في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Er ist laut. Sie ___ ist leise.]] (أمّا هي، تبدأ '
          'بـ[[h]])',
      answer: 'hingegen',
      topic: 'hingegen',
      explanation: '[[hingegen]] مباشرة بعد [[sie]]، ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Er wohnt noch bei den Eltern, ___ sie schon allein lebt.',
      translation: 'ما زال يسكن مع والديه، في حين تعيش هي وحدها.',
      answer: 'wohingegen',
      distractors: ['hingegen', 'dagegen'],
      topic: 'wohingegen',
      explanation: 'الفعل [[lebt]] في الآخر، فهي جملة فرعية: [[wohingegen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين تأتي جملة [[wohingegen]]؟',
      answer: 'immer nach dem Hauptsatz',
      distractors: ['immer vor dem Hauptsatz', 'immer allein'],
      optionsAreGerman: true,
      topic: 'wohingegen',
      explanation: '[[wohingegen]] لا تبدأ الكلام، بل تأتي في الجزء الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Ich spare, wohingegen er alles ausgibt.',
      translation: 'أنا أوفّر، في حين ينفق هو كل شيء.',
      topic: 'wohingegen',
      explanation:
          '[[ausgibt]] فعل منفصل، ويُكتب كلمة واحدة في آخر الجملة الفرعية.',
    ),
    FillBlankExercise(
      sentence: 'Im Gegensatz ___ früher arbeiten heute mehr Frauen.',
      translation: 'على عكس الماضي تعمل اليوم نساء أكثر.',
      answer: 'zu',
      distractors: ['mit', 'von'],
      topic: 'gegensatz',
      explanation:
          'الاسم [[der Gegensatz]] يأخذ حرف الجرّ [[zu]] + Dativ، لأننا نقارن '
          'شيئاً بشيء: [[im Gegensatz zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Im Gegensatz zu mir isst er Fleisch.',
      distractors: [
        'Im Gegensatz zu mich isst er Fleisch.',
        'Im Gegensatz zu ich isst er Fleisch.',
      ],
      optionsAreGerman: true,
      topic: 'gegensatz',
      explanation: 'بعد [[zu]] يأتي Dativ: [[mir]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Im ___ zu dir habe ich keine Angst.]] (على عكس)',
      answer: 'Gegensatz',
      topic: 'gegensatz',
      explanation: 'التعبير: [[im Gegensatz zu]]، والاسم بحرف كبير.',
    ),
    WordOrderExercise(
      sentence: 'Im Gegensatz zu ihm rauche ich nicht.',
      translation: 'على عكسه أنا لا أدخّن.',
      topic: 'gegensatz',
      explanation: 'التعبير في المكان الأول، ثم الفعل [[rauche]].',
    ),
  ],
  words: b2AdversativeClausesWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_opinion_essay.dart';

const b2OpinionEssay = Lesson(
  id: 'b2-52-opinion-essay',
  levelCode: 'B2',
  title: 'كتابة رأي مفصّل',
  titleGerman: 'Die Erörterung',
  sections: [
    ExplanationSection(
      title: 'البناء',
      body:
          'مقدّمة ← حجج مع وضدّ ← خاتمة برأي واضح. نبدأ بالحجّة الأضعف '
          'وننتهي بالأقوى:',
      phrases: [
        Phrase(
          'In den letzten Jahren wird viel über dieses Thema diskutiert.',
          'في السنوات الأخيرة يُناقَش هذا الموضوع كثيراً.',
        ),
        Phrase(
          'Im Folgenden möchte ich die Vor- und Nachteile erörtern.',
          'فيما يلي أريد أن أناقش المزايا والعيوب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'حجج مع وحجج ضدّ',
      body: 'نقدّم كل حجّة بجملة قصيرة، والفعل في آخر جملة [[dass]]:',
      phrases: [
        Phrase(
          'Für ein Verbot spricht, dass Kinder besser schlafen.',
          'ما يؤيّد المنع أنّ الأطفال ينامون أفضل.',
        ),
        Phrase(
          'Dagegen lässt sich einwenden, dass Handys auch beim Lernen '
              'helfen.',
          'يمكن الاعتراض على ذلك بأنّ الهواتف تساعد أيضاً في التعلّم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كل حجّة ثلاثة أجزاء',
      body: 'ادّعاء ← تعليل ← مثال:',
      phrases: [
        Phrase(
          'Soziale Medien kosten Zeit. Man schaut nämlich ständig auf das '
              'Handy. Mein Bruder zum Beispiel verliert so zwei Stunden am Tag.',
          'وسائل التواصل تأخذ الوقت، لأنّ المرء ينظر دائماً إلى الهاتف. '
              'أخي مثلاً يضيّع هكذا ساعتين في اليوم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الخاتمة',
      body: 'نلخّص ثم نقول رأينا، بلا حجّة جديدة:',
      phrases: [
        Phrase(
          'Im Großen und Ganzen überwiegen die Vorteile.',
          'على العموم المزايا أكثر.',
        ),
        Phrase(
          'Ich bin daher der Meinung, dass klare Regeln besser sind als '
              'Verbote.',
          'لذلك أرى أنّ القواعد الواضحة أفضل من المنع.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Einerseits verbinden soziale Medien Menschen, andererseits '
          'machen sie manche einsam.',
      'وسائل التواصل تربط الناس من جهة، ومن جهة أخرى تجعل بعضهم وحيدين.',
    ),
    Phrase(
      'Ein weiteres Argument ist der Schutz der Privatsphäre.',
      'حجّة أخرى هي حماية الخصوصية.',
    ),
    Phrase(
      'Gegen diese These spricht, dass nicht alle süchtig werden.',
      'ما يعارض هذه الأطروحة أنّ الجميع لا يصيرون مدمنين.',
    ),
    Phrase(
      'Aus diesem Grund halte ich ein Verbot für falsch.',
      'لهذا السبب أعتبر المنع خطأ.',
    ),
    Phrase(
      'Zusammenfassend lässt sich sagen, dass die Eltern eine wichtige '
          'Rolle spielen.',
      'وخلاصة القول إنّ للوالدين دوراً مهمّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Für mehr Sport in der Schule ___, dass Kinder sich zu wenig '
          'bewegen.',
      translation:
          'ما يؤيّد زيادة الرياضة في المدرسة أنّ الأطفال يتحرّكون قليلاً '
          'جداً.',
      answer: 'spricht',
      distractors: ['sagt', 'redet'],
      explanation: 'حجّة مؤيّدة: [[für … spricht, dass]].',
    ),
    FillBlankExercise(
      sentence: 'Dagegen lässt sich ___, dass das viel Geld kostet.',
      translation: 'يمكن الاعتراض على ذلك بأنّه يكلّف مالاً كثيراً.',
      answer: 'einwenden',
      distractors: ['eingewendet', 'einzuwenden'],
      explanation: 'بعد [[lässt sich]] يأتي المصدر بلا [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الترتيب الصحيح لأجزاء الحجّة؟',
      answer: 'ادّعاء – تعليل – مثال',
      distractors: ['مثال – خاتمة – ادّعاء', 'تعليل – مقدّمة – مثال'],
      explanation: 'نقول الفكرة، ثم السبب، ثم المثال.',
    ),
    WordOrderExercise(
      sentence: 'Ein weiterer Vorteil ist der schnelle Kontakt.',
      translation: 'ميزة أخرى هي التواصل السريع.',
      explanation: 'جملة لإضافة حجّة: [[ein weiterer Vorteil ist …]]',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Einerseits ist das Handy praktisch, ___ '
          'macht es süchtig.]]',
      answer: 'andererseits',
      explanation: 'رابطة ثنائية: [[einerseits … andererseits]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          '___ das Verbot spricht, dass Jugendliche dann heimlich das '
          'Handy benutzen.',
      translation: 'ما يعارض المنع أنّ الشباب سيستعملون الهاتف حينها سرّاً.',
      answer: 'Gegen',
      distractors: ['Wegen', 'Trotz'],
      topic: 'argument',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نضع في الخاتمة؟',
      answer: 'خلاصة ورأياً واضحاً',
      distractors: ['حجّة جديدة', 'تعريف الموضوع أول مرّة'],
      topic: 'structure',
    ),
    FillBlankExercise(
      sentence: 'Im Großen und ___ finde ich die Idee gut.',
      translation: 'على العموم أجد الفكرة جيّدة.',
      answer: 'Ganzen',
      distractors: ['Kleinen', 'Vollen'],
      topic: 'conclusion',
    ),
    WordOrderExercise(
      sentence: 'Ich bin der Meinung, dass Regeln wichtig sind.',
      translation: 'أرى أنّ القواعد مهمّة.',
      topic: 'conclusion',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي مثال؟',
      answer: 'Meine Schwester zum Beispiel lernt mit Videos.',
      distractors: [
        'Videos sind gut für das Lernen.',
        'Denn mit Bildern lernt man leichter.',
      ],
      optionsAreGerman: true,
      topic: 'parts',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Für das Projekt ___, dass es wenig kostet.',
      translation: 'ما يؤيّد المشروع أنّ تكلفته قليلة.',
      answer: 'spricht',
      distractors: ['redet', 'meint'],
      topic: 'argument',
      explanation:
          '[[sprechen für]] تعني «يؤيّد»: الحجّة تأتي في جملة [[dass]]، ومعها '
          'الفعل في المفرد: [[für … spricht, dass]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[___ diese Idee spricht, dass sie gefährlich '
          'ist.]] (ضدّ)',
      answer: 'Gegen',
      topic: 'argument',
      explanation: 'حجّة معارضة: [[gegen … spricht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة حجّة معارضة؟',
      answer: 'Dagegen lässt sich einwenden, dass es teuer ist.',
      distractors: [
        'Dafür spricht, dass es billig ist.',
        'Ein weiterer Vorteil ist der Preis.',
      ],
      optionsAreGerman: true,
      topic: 'argument',
      explanation: '[[dagegen]] و[[einwenden]] للاعتراض.',
    ),
    WordOrderExercise(
      sentence: 'Dagegen spricht der hohe Preis.',
      translation: 'ما يعارض ذلك هو السعر العالي.',
      topic: 'argument',
      explanation: '[[dagegen]] أولاً، ثم الفعل، ثم الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نكتب في المقدّمة؟',
      answer: 'الموضوع ولماذا هو مهمّ',
      distractors: ['رأينا النهائي فقط', 'كل الحجج بالتفصيل'],
      topic: 'structure',
      explanation: 'المقدّمة تعرّف الموضوع، والرأي المفصّل يأتي في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'بأي حجّة ننتهي؟',
      answer: 'بأقوى حجّة',
      distractors: ['بأضعف حجّة', 'بمثال بلا حجّة'],
      topic: 'structure',
      explanation: 'القارئ يتذكّر الحجّة الأخيرة أكثر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة مناسبة لبداية النص؟',
      answer: 'Heute diskutieren viele über das Thema Handy.',
      distractors: [
        'Zusammenfassend lässt sich sagen, dass es Regeln braucht.',
        'Aus diesen Gründen bin ich dagegen.',
      ],
      optionsAreGerman: true,
      topic: 'structure',
      explanation: 'الجملتان الأخريان من الخاتمة.',
    ),
    FillBlankExercise(
      sentence: '___ lässt sich sagen, dass beide Seiten recht haben.',
      translation: 'خلاصة القول إنّ الطرفين على حق.',
      answer: 'Zusammenfassend',
      distractors: ['Erstens', 'Beispiel'],
      topic: 'conclusion',
      explanation: 'لبداية الخاتمة: [[zusammenfassend]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Ich bin der ___, dass wir mehr lesen '
          'sollten.]] (رأي)',
      answer: 'Meinung',
      topic: 'conclusion',
      explanation:
          'نعبّر عن الرأي بـ[[sein]] + Genitiv: [[die Meinung → der '
          'Meinung]]. وبعد [[dass]] الفعل في الآخر: [[Ich bin der Meinung, '
          'dass …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة رأي واضح في الخاتمة؟',
      answer: 'Meiner Meinung nach sollte man das Handy abends weglegen.',
      distractors: [
        'Manche sagen ja, manche sagen nein.',
        'Das Handy wurde im 20. Jahrhundert erfunden.',
      ],
      optionsAreGerman: true,
      topic: 'conclusion',
      explanation: '[[meiner Meinung nach]] تعطي رأينا.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ ein Verbot für falsch.',
      translation: 'أعتبر المنع خطأ.',
      answer: 'halte',
      distractors: ['denke', 'meine'],
      topic: 'conclusion',
      explanation: 'التعبير: [[etwas für … halten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي تعليل؟',
      german: 'Handys stören im Unterricht.',
      answer: 'Denn die Schüler hören nicht mehr zu.',
      distractors: [
        'Handys stören sehr.',
        'In meiner Klasse zum Beispiel klingelt oft eins.',
      ],
      optionsAreGerman: true,
      topic: 'parts',
      explanation: 'التعليل يجيب عن سؤال «لماذا؟»: [[denn …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جزء من الحجّة هذه الجملة؟',
      german: 'Mein Nachbar zum Beispiel arbeitet jetzt zu Hause.',
      answer: 'مثال',
      distractors: ['ادّعاء', 'خاتمة'],
      topic: 'parts',
      explanation: '[[zum Beispiel]] تدلّ على المثال.',
    ),
    FillBlankExercise(
      sentence: 'Das ist ein gutes Argument, ___ es viele Menschen betrifft.',
      translation: 'هذه حجّة جيّدة لأنّها تخصّ كثيراً من الناس.',
      answer: 'weil',
      distractors: ['obwohl', 'damit'],
      topic: 'parts',
      explanation: 'نعلّل بـ[[weil]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Viele Berufe ändern sich, ___ der Beruf des '
          'Lehrers.]] (مثلاً)',
      answer: 'zum Beispiel',
      topic: 'parts',
      explanation: 'للمثال: [[zum Beispiel]].',
    ),
  ],
  words: b2OpinionEssayWords,
);

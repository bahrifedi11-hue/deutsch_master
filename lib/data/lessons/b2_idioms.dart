import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_idioms.dart';

const b2Idioms = Lesson(
  id: 'b2-50-idioms',
  levelCode: 'B2',
  title: 'تعابير وصور: Redewendungen',
  titleGerman: 'Redewendungen',
  sections: [
    ExplanationSection(
      title: 'وحدة واحدة',
      body:
          'التعبير له معنى خاصّ، لا مجموع معاني كلماته. نتعلّمه كاملاً، '
          'ولا نغيّر الاسم فيه:',
      phrases: [
        Phrase(
          'Ich drücke dir die Daumen!',
          'أتمنّى لك الحظّ! (حرفياً: أضغط لك الإبهامين)',
        ),
        Phrase(
          'Unser Picknick ist ins Wasser gefallen.',
          'أُلغيت نزهتنا. (حرفياً: سقطت في الماء)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفعل يتغيّر كالعادة',
      body: 'نصرّف الفعل ونغيّر الضمير، والباقي ثابت:',
      phrases: [
        Phrase('Er hat ein Auge zugedrückt.', 'تغاضى عن الأمر.'),
        Phrase('Sie nimmt mich immer auf den Arm.', 'تمزح معي دائماً.'),
      ],
    ),
    ExplanationSection(
      title: 'أين نستعملها؟',
      body: 'أغلبها من الكلام اليومي. لا نستعملها في رسالة رسمية:',
      phrases: [
        Phrase('Ich habe die Nase voll! (umgangssprachlich)', 'طفح الكيل!'),
        Phrase(
          'Ich bin damit nicht zufrieden. (formell)',
          'لست راضياً عن ذلك.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نتعلّمها مع موقف',
      body: 'لا نترجم حرفياً، بل نتذكّر موقفاً:',
      phrases: [
        Phrase(
          'Kurz vor der Hochzeit bekam er kalte Füße.',
          'خاف وتردّد قبيل الزفاف.',
        ),
        Phrase(
          'Können wir unter vier Augen sprechen?',
          'هل يمكننا أن نتكلّم على انفراد؟',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Wegen des Regens fiel das Fest ins Wasser.',
      'أُلغيت الحفلة بسبب المطر.',
    ),
    Phrase('Da hast du aber Schwein gehabt!', 'كنت محظوظاً حقّاً!'),
    Phrase(
      'Mitten in der Rede verlor sie den Faden.',
      'نسيت ما كانت تقوله في وسط الكلمة.',
    ),
    Phrase('Sein Witz brach das Eis.', 'أزالت نكتته الحرج بين الناس.'),
    Phrase('Hör auf, um den heißen Brei zu reden!', 'كفى لفّاً ودوراناً!'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Morgen ist deine Prüfung? Ich drücke dir die ___!',
      translation: 'امتحانك غداً؟ أتمنّى لك الحظّ!',
      answer: 'Daumen',
      distractors: ['Hände', 'Finger'],
      explanation:
          'نضغط الإبهام داخل اليد لنتمنّى الحظّ، والشخص في Dativ: [[jemandem '
          'die Daumen drücken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Der Ausflug ist ins Wasser gefallen.',
      answer: 'Der Ausflug fand nicht statt.',
      distractors: [
        'Der Ausflug war am See.',
        'Alle wurden beim Ausflug nass.',
      ],
      optionsAreGerman: true,
      explanation: '[[ins Wasser fallen]] = يُلغى.',
    ),
    FillBlankExercise(
      sentence: 'Ich möchte mit dir unter vier ___ sprechen.',
      translation: 'أريد أن أتكلّم معك على انفراد.',
      answer: 'Augen',
      distractors: ['Ohren', 'Personen'],
      explanation:
          'شخصان لهما معاً أربع عيون، فالمعنى «على انفراد». وبعد [[unter]] '
          'يأتي Dativ: [[unter vier Augen]].',
    ),
    WordOrderExercise(
      sentence: 'Er hat den Faden verloren.',
      translation: 'نسي ما كان يقوله.',
      explanation: 'المفعول [[den Faden]] قبل Partizip II.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das war knapp! Da haben wir ___ gehabt.]] '
          '(حيوان، ومعناها حظّ)',
      answer: 'Schwein',
      explanation: 'التعبير: [[Schwein haben]] = يكون محظوظاً.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Du nimmst mich auf den Arm!',
      answer: 'Du machst Spaß mit mir.',
      distractors: ['Du trägst mich.', 'Du umarmst mich.'],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    FillBlankExercise(
      sentence: 'Ich habe die ___ voll von diesem Lärm!',
      translation: 'طفح كيلي من هذه الضوضاء!',
      answer: 'Nase',
      distractors: ['Hand', 'Tasche'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'في أي موقف نقول هذا؟',
      german: 'Tom hat Tomaten auf den Augen.',
      answer: 'Tom sieht etwas nicht, obwohl es vor ihm liegt.',
      distractors: [
        'Tom kocht eine Suppe mit Tomaten.',
        'Tom hat eine Allergie.',
      ],
      optionsAreGerman: true,
      topic: 'situation',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة مناسبة لرسالة رسمية؟',
      answer: 'Ich bin mit dem Service nicht zufrieden.',
      distractors: [
        'Ich habe die Nase voll vom Service.',
        'Der Service hat Tomaten auf den Augen.',
      ],
      optionsAreGerman: true,
      topic: 'register',
    ),
    WordOrderExercise(
      sentence: 'Der Lehrer hat ein Auge zugedrückt.',
      translation: 'تغاضى المعلّم عن الأمر.',
      topic: 'form',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie schwebt auf Wolke sieben.',
      answer: 'Sie ist verliebt und glücklich.',
      distractors: ['Sie sitzt im Flugzeug.', 'Sie ist sehr müde.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[auf Wolke sieben]] = في قمّة السعادة، غالباً بسبب الحبّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er steckt den Kopf in den Sand.',
      answer: 'Er will das Problem nicht sehen.',
      distractors: ['Er liegt am Strand.', 'Er sucht etwas im Sand.'],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'مثل النعامة: يتجاهل المشكلة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich fiel aus allen Wolken.',
      answer: 'Ich war völlig überrascht.',
      distractors: [
        'Ich hatte einen Unfall.',
        'Ich war sehr traurig über das Wetter.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[aus allen Wolken fallen]] = يتفاجأ تماماً.',
    ),
    FillBlankExercise(
      sentence: 'Red nicht um den heißen ___! Sag, was du willst!',
      translation: 'لا تلفّ وتدور! قل ماذا تريد!',
      answer: 'Brei',
      distractors: ['Tee', 'Topf'],
      topic: 'form',
      explanation:
          'من يدور حول الطبق الساخن لا يأكل منه، أي لا يدخل في الموضوع. '
          '[[um]] + Akkusativ: [[um den heißen Brei reden]].',
    ),
    FillBlankExercise(
      sentence: 'Vor dem Sprung bekam er ___ Füße.',
      translation: 'تردّد وخاف قبل القفزة.',
      answer: 'kalte',
      distractors: ['nasse', 'warme'],
      topic: 'form',
      explanation: 'التعبير: [[kalte Füße bekommen]] = يخاف ويتردّد.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sein Lachen hat das ___ gebrochen.]] (أزال '
          'الحرج)',
      answer: 'Eis',
      topic: 'form',
      explanation:
          'الحرج مثل جليد بين الناس، ومن يكسره يجعل الجوّ ودّياً: [[das Eis '
          'brechen]].',
    ),
    WordOrderExercise(
      sentence: 'Sie drückt ihrem Bruder die Daumen.',
      translation: 'تتمنّى الحظّ لأخيها.',
      topic: 'form',
      explanation: 'الشخص في Dativ [[ihrem Bruder]]، ثم [[die Daumen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تقول لصديق قبل امتحان مهمّ؟',
      answer: 'Ich drücke dir die Daumen!',
      distractors: [
        'Ich nehme dich auf den Arm!',
        'Du steckst den Kopf in den Sand!',
      ],
      optionsAreGerman: true,
      topic: 'situation',
      explanation: 'نتمنّى الحظّ بـ[[die Daumen drücken]].',
    ),
    MultipleChoiceExercise(
      prompt: 'جاء المطر وأُلغيت الحفلة. ماذا نقول؟',
      answer: 'Das Fest ist ins Wasser gefallen.',
      distractors: [
        'Das Fest ist auf Wolke sieben.',
        'Das Fest hat Schwein gehabt.',
      ],
      optionsAreGerman: true,
      topic: 'situation',
      explanation: '[[ins Wasser fallen]] = يُلغى.',
    ),
    MultipleChoiceExercise(
      prompt: 'كنت ستفوّت القطار، لكنّه تأخّر. ماذا تقول؟',
      answer: 'Da habe ich Schwein gehabt!',
      distractors: [
        'Da habe ich kalte Füße bekommen!',
        'Da habe ich den Faden verloren!',
      ],
      optionsAreGerman: true,
      topic: 'situation',
      explanation: '[[Schwein haben]] = حظّ غير متوقّع.',
    ),
    MultipleChoiceExercise(
      prompt: 'الشرطي لم يعطك غرامة. ماذا فعل؟',
      answer: 'Er hat ein Auge zugedrückt.',
      distractors: [
        'Er hat das Eis gebrochen.',
        'Er ist aus allen Wolken gefallen.',
      ],
      optionsAreGerman: true,
      topic: 'situation',
      explanation: '[[ein Auge zudrücken]] = يتغاضى عن خطأ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأسلوب المناسب لـ[[Schwein haben]]؟',
      answer: 'الكلام اليومي',
      distractors: ['رسالة إلى دائرة', 'نص قانوني'],
      topic: 'register',
      explanation: 'تعبير عامّي، بمعنى [[Glück haben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة أكثر رسمية؟',
      answer: 'Sie hatten großes Glück.',
      distractors: ['Sie haben Schwein gehabt.', 'Da hatten Sie echt Schwein!'],
      optionsAreGerman: true,
      topic: 'register',
      explanation: '[[Glück haben]] مناسبة لكل أسلوب.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب رسمي:',
      german: 'Das Treffen ist ins Wasser gefallen.',
      answer: 'Das Treffen musste abgesagt werden.',
      distractors: [
        'Das Treffen fiel in den Brei.',
        'Das Treffen war im Wasser.',
      ],
      optionsAreGerman: true,
      topic: 'register',
      explanation: 'في الأسلوب الرسمي: [[absagen]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat den ___ verloren und wusste nicht weiter.',
      translation: 'نسي ما كان يقوله ولم يعرف كيف يواصل.',
      answer: 'Faden',
      distractors: ['Satz', 'Weg nach'],
      topic: 'form',
      explanation:
          '[[der Faden]] هو الخيط الذي يربط الأفكار. من يفقده ينسى ما كان '
          'يقول: [[den Faden verlieren]].',
    ),
  ],
  words: b2IdiomsWords,
);

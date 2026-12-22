import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_literary_analysis.dart';

const c1LiteraryAnalysis = Lesson(
  id: 'c1-41-literary-analysis',
  levelCode: 'C1',
  title: 'تحليل نصّ أدبي',
  titleGerman: 'Literarische Texte deuten',
  sections: [
    ExplanationSection(
      title: 'من يحكي؟',
      body:
          'ثلاثة رواة: [[Ich-Erzähler]] يحكي قصّته · [[auktorialer '
          'Erzähler]] يعرف كل شيء ويعلّق · [[personaler Erzähler]] يرى '
          'بعيني شخصية واحدة:',
      phrases: [
        Phrase(
          'Ich wusste nicht, wer an der Tür stand.',
          'لم أكن أعرف من كان عند الباب. (راوٍ بضمير أنا)',
        ),
        Phrase(
          'Lena ahnte noch nicht, dass sie ihn nie wiedersehen würde.',
          'لم تكن لينا تعلم بعد أنّها لن تراه مرّة أخرى. (راوٍ يعرف كل شيء)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكاتب ليس الراوي',
      body:
          'الراوي شخصية يخترعها الكاتب. نكتب [[der Erzähler berichtet]] لا '
          '[[der Autor erlebt]]:',
      phrases: [
        Phrase(
          'Der Erzähler ist ein alter Fischer, die Autorin ist dreißig.',
          'الراوي صيّاد عجوز، والكاتبة في الثلاثين.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الوصف ثم التأويل',
      body: 'نذكر أولاً ما في النصّ، ثم معناه بحذر:',
      phrases: [
        Phrase(
          'Im Text regnet es ständig. Der Regen könnte für die Trauer '
              'stehen.',
          'في النصّ تمطر باستمرار. قد يرمز المطر إلى الحزن.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'لغة التحليل',
      body:
          '[[sich bedienen]] + Genitiv · [[stehen für]] · '
          '[[verdeutlichen]] · [[deuten als]]:',
      phrases: [
        Phrase(
          'Der Autor bedient sich einer Metapher, um die Angst zu '
              'verdeutlichen.',
          'يستعمل الكاتب استعارة ليوضّح الخوف.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Kurzgeschichte beginnt mitten in der Handlung.',
      'تبدأ القصّة القصيرة في وسط الأحداث.',
    ),
    Phrase(
      'Das Haus steht für die verlorene Kindheit.',
      'يرمز البيت إلى الطفولة الضائعة.',
    ),
    Phrase('Die Protagonistin bleibt ohne Namen.', 'تبقى البطلة بلا اسم.'),
    Phrase(
      'Das offene Ende lässt mehrere Deutungen zu.',
      'تسمح النهاية المفتوحة بعدّة تأويلات.',
    ),
    Phrase(
      'Der Erzähler weiß weniger als der Leser.',
      'يعرف الراوي أقلّ ممّا يعرفه القارئ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Autorin bedient sich ___ einfachen Sprache.',
      translation: 'تستعمل الكاتبة لغة بسيطة.',
      answer: 'einer',
      distractors: ['eine', 'einem'],
      explanation: '[[sich bedienen]] مع Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ راوٍ هنا؟',
      german: '„Ich schloss die Augen und zählte bis zehn.“',
      answer: 'Ich-Erzähler',
      distractors: ['auktorialer Erzähler', 'kein Erzähler'],
      optionsAreGerman: true,
      explanation: 'الضمير [[ich]] يحكي قصّته.',
    ),
    FillBlankExercise(
      sentence: 'Der leere Stuhl steht ___ den toten Vater.',
      translation: 'يرمز الكرسي الخالي إلى الأب المتوفّى.',
      answer: 'für',
      distractors: ['auf', 'mit'],
      explanation: '[[stehen für]] + Akkusativ = يرمز إلى.',
    ),
    WordOrderExercise(
      sentence: 'Der Regen könnte für Trauer stehen.',
      translation: 'قد يرمز المطر إلى الحزن.',
      explanation: '[[könnte]] تعبّر عن تأويل حذر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Nicht der Autor, sondern der ___ spricht im '
          'Text.]] (الراوي)',
      answer: 'Erzähler',
      explanation: 'نفرّق دائماً بين الكاتب والراوي.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ راوٍ هنا؟',
      german:
          '„Keiner im Dorf wusste es, doch das Unglück war schon '
          'unterwegs.“',
      answer: 'auktorialer Erzähler',
      distractors: ['Ich-Erzähler', 'personaler Erzähler'],
      optionsAreGerman: true,
      topic: 'narrator',
    ),
    MultipleChoiceExercise(
      prompt: 'الكاتبة شابّة، والنصّ يبدأ هكذا. ماذا نكتب في التحليل؟',
      german: '„Als alter Mann denke ich oft an früher.“',
      answer: 'Der Erzähler erinnert sich an früher.',
      distractors: ['Die Autorin ist ein alter Mann.', 'Die Leser sind alt.'],
      optionsAreGerman: true,
      topic: 'author',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تأويل لا وصف؟',
      answer: 'Der Winter könnte für die Einsamkeit stehen.',
      distractors: [
        'Die Geschichte spielt im Winter.',
        'Der Text hat drei Teile.',
      ],
      optionsAreGerman: true,
      topic: 'interpret',
    ),
    FillBlankExercise(
      sentence: 'Der Text bedient sich ___ Ironie.',
      translation: 'يستعمل النصّ السخرية.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'language',
    ),
    WordOrderExercise(
      sentence: 'Das dunkle Haus steht für die Angst.',
      translation: 'يرمز البيت المظلم إلى الخوف.',
      topic: 'language',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أيّ راوٍ يرى بعيني شخصية واحدة ويستعمل [[er / sie]]؟',
      answer: 'personaler Erzähler',
      distractors: ['auktorialer Erzähler', 'Ich-Erzähler'],
      optionsAreGerman: true,
      topic: 'narrator',
      explanation: 'نعرف أفكار هذه الشخصية وحدها.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ راوٍ يعرف المستقبل ويعلّق؟',
      answer: 'auktorialer Erzähler',
      distractors: ['Ich-Erzähler', 'personaler Erzähler'],
      optionsAreGerman: true,
      topic: 'narrator',
      explanation: 'يعرف كل شيء عن الجميع.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Wenn „ich“ erzählt, ist es ein '
          '___-Erzähler.]]',
      answer: 'Ich',
      topic: 'narrator',
      explanation: '[[Ich-Erzähler]] = راوٍ بضمير أنا.',
    ),
    MultipleChoiceExercise(
      prompt: 'الكاتبة عمرها 30 والراوي عجوز. ماذا يعني هذا؟',
      answer: 'الراوي شخصية مخترعة',
      distractors: ['الكاتبة تكذب', 'النصّ خاطئ'],
      topic: 'author',
      explanation: 'الكاتب غير الراوي.',
    ),
    FillBlankExercise(
      sentence: 'Der ___ des Romans ist ein Hund, der alles beobachtet.',
      translation: 'راوي الرواية كلب يراقب كل شيء.',
      answer: 'Erzähler',
      distractors: ['Autor', 'Verlag'],
      topic: 'author',
      explanation: 'الكلب لا يكتب، بل يحكي داخل القصّة.',
    ),
    MultipleChoiceExercise(
      prompt: 'من يكتب ومن يحكي؟',
      answer: 'الكاتب يكتب، والراوي يحكي',
      distractors: ['الراوي يكتب، والقارئ يحكي', 'هما الشخص نفسه دائماً'],
      topic: 'author',
      explanation: 'قاعدة أساسية في التحليل.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة وصف فقط؟',
      answer: 'Die Geschichte hat zwei Figuren.',
      distractors: [
        'Die Uhr steht wohl für den Tod.',
        'Das Meer könnte Freiheit bedeuten.',
      ],
      optionsAreGerman: true,
      topic: 'interpret',
      explanation: 'معلومة نراها في النصّ مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Das ___ man als Zeichen der Hoffnung deuten.',
      translation: 'يمكن أن نؤوّل هذا علامة على الأمل.',
      answer: 'kann',
      distractors: ['können', 'hat'],
      topic: 'interpret',
      explanation: 'تأويل حذر: [[kann man … deuten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يحتاج كل تأويل؟',
      answer: 'إلى دليل من النصّ',
      distractors: ['إلى رأي الكاتب', 'إلى صورة'],
      topic: 'interpret',
      explanation: 'نقتبس سطراً يدعم التأويل.',
    ),
    WordOrderExercise(
      sentence: 'Die Farbe Weiß könnte Unschuld bedeuten.',
      translation: 'قد يعني اللون الأبيض البراءة.',
      topic: 'interpret',
      explanation: '[[könnte]] تترك الباب مفتوحاً لتأويل آخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Bild ___ für die Freiheit.',
      translation: 'ترمز الصورة إلى الحرّية.',
      answer: 'steht',
      distractors: ['stellt', 'liegt'],
      topic: 'language',
      explanation: 'القالب: [[stehen für]].',
    ),
    FillBlankExercise(
      sentence: 'Der Dichter bedient sich ___ alten Wortes.',
      translation: 'يستعمل الشاعر كلمة قديمة.',
      answer: 'eines',
      distractors: ['einem', 'ein'],
      topic: 'language',
      explanation: '[[sich bedienen]] + Genitiv محايد: [[eines]].',
    ),
    TypingExercise(
      prompt: 'أكمل بكلمة واحدة: [[Man kann den Traum ___ Warnung deuten.]]',
      answer: 'als',
      topic: 'language',
      explanation: '[[deuten als]] = يؤوّله على أنّه.',
    ),
    WordOrderExercise(
      sentence: 'Die Autorin verdeutlicht damit seine Angst.',
      translation: 'توضّح الكاتبة بذلك خوفه.',
      topic: 'language',
      explanation: 'المعنى نفسه: [[verdeutlichen]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما ميزة القصّة القصيرة غالباً؟',
      answer: 'بداية مباشرة ونهاية مفتوحة',
      distractors: ['مئات الصفحات', 'نهاية سعيدة دائماً'],
      topic: 'narrator',
      explanation: 'تدخل في الحدث فوراً وتترك أسئلة.',
    ),
  ],
  words: c1LiteraryAnalysisWords,
);

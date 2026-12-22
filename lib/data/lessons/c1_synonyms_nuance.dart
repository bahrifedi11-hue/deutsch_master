import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_synonyms_nuance.dart';

const c1SynonymsNuance = Lesson(
  id: 'c1-21-synonyms-nuance',
  levelCode: 'C1',
  title: 'المترادفات والفروق الدقيقة',
  titleGerman: 'Synonyme und Nuancen',
  sections: [
    ExplanationSection(
      title: 'لا مترادف كامل',
      body:
          'الفرق في الشدّة أو الأسلوب أو الموقف. كل هذه الأفعال تعني '
          '«يقول»، لكن:',
      phrases: [
        Phrase('„Nein“, murmelte er leise.', 'تمتم بصوت خافت: «لا».'),
        Phrase(
          '„Das stimmt nicht“, entgegnete sie.',
          'ردّت معترضة: «هذا غير صحيح».',
        ),
      ],
    ),
    ExplanationSection(
      title: 'النظر',
      body:
          '[[ansehen]] عامّ · [[starren]] نظر طويل ثابت · [[mustern]] نظر '
          'فاحص من الرأس إلى القدم · [[erspähen]] يلمح من بعيد:',
      phrases: [
        Phrase('Der Pförtner musterte den Fremden.', 'تفحّص البوّاب الغريب.'),
      ],
    ),
    ExplanationSection(
      title: 'المشي',
      body:
          '[[gehen]] عامّ · [[schlendern]] بلا عجلة وباستمتاع · '
          '[[schleichen]] بلا صوت · [[taumeln]] يترنّح · [[eilen]] بسرعة:',
      phrases: [
        Phrase(
          'Wir schlenderten durch die Altstadt.',
          'تمشّينا على مهل في المدينة القديمة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلمة ورفيقتها',
      body:
          'نختار الفعل بحسب الاسم معه. في النصّ الرسمي [[einen Fehler '
          'begehen]]، وفي الكلام [[einen Fehler machen]]:',
      phrases: [
        Phrase(
          'Der Minister hat einen schweren Fehler begangen.',
          'ارتكب الوزير خطأ فادحاً.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      '„Hilfe!“, brüllte der Mann im Wasser.',
      'صرخ الرجل في الماء بأعلى صوته: «النجدة!»',
    ),
    Phrase(
      'Die Katze schleicht durch das hohe Gras.',
      'تتسلّل القطّة عبر العشب العالي.',
    ),
    Phrase(
      'Sie starrte minutenlang auf den Brief.',
      'حدّقت في الرسالة دقائق طويلة.',
    ),
    Phrase(
      '„Ich … ich weiß nicht“, stammelte er.',
      'تلعثم قائلاً: «أنا … أنا لا أعرف».',
    ),
    Phrase(
      'Er eilte zum Bahnhof, denn der Zug fuhr gleich.',
      'أسرع إلى المحطّة، فالقطار كان على وشك الانطلاق.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Baby schläft, bitte ___ Sie!',
      translation: 'الرضيع نائم، اهمسوا من فضلكم!',
      answer: 'flüstern',
      distractors: ['brüllen', 'jammern'],
      explanation: 'الموقف يحتاج إلى صوت خافت جدّاً: [[flüstern]].',
    ),
    FillBlankExercise(
      sentence: 'Nach dem dritten Glas ___ er zur Tür.',
      translation: 'بعد الكأس الثالثة ترنّح نحو الباب.',
      answer: 'taumelte',
      distractors: ['schlenderte', 'eilte'],
      explanation: 'المشي بلا توازن: [[taumeln]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب شخصاً يشتكي دائماً؟',
      answer: 'jammern',
      distractors: ['entgegnen', 'mustern'],
      optionsAreGerman: true,
      explanation: '[[jammern]] = يتذمّر ويشتكي.',
    ),
    WordOrderExercise(
      sentence: 'Der Dieb schlich leise durch den Garten.',
      translation: 'تسلّل السارق بهدوء عبر الحديقة.',
      explanation: '[[schleichen, schlich]] فعل حركة بلا صوت.',
    ),
    TypingExercise(
      prompt: 'أكمل بـPartizip II من [[begehen]]: [[Er hat einen Fehler ___.]]',
      answer: 'begangen',
      explanation:
          '[[einen Fehler begehen]] أسلوب رسمي، وPartizip II هو '
          '[[begangen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: '„Lauter, ich höre nichts!“, ___ der Trainer über den Platz.',
      translation: 'صرخ المدرّب عبر الملعب: «أعلى، لا أسمع شيئاً!»',
      answer: 'brüllte',
      distractors: ['flüsterte', 'murmelte'],
      topic: 'speak',
    ),
    FillBlankExercise(
      sentence: 'Am Horizont konnten wir endlich ein Schiff ___.',
      translation: 'استطعنا أخيراً أن نلمح سفينة في الأفق.',
      answer: 'erspähen',
      distractors: ['mustern', 'starren'],
      topic: 'look',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب نزهة هادئة بلا هدف؟',
      answer: 'schlendern',
      distractors: ['eilen', 'taumeln'],
      optionsAreGerman: true,
      topic: 'walk',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب تقريراً رسمياً؟',
      answer: 'Er hat eine Straftat begangen.',
      distractors: [
        'Er hat eine Straftat getan.',
        'Er hat eine Straftat gebaut.',
      ],
      optionsAreGerman: true,
      topic: 'colloc',
    ),
    WordOrderExercise(
      sentence: 'Sie musterte mich von Kopf bis Fuß.',
      translation: 'تفحّصتني من الرأس إلى القدم.',
      topic: 'look',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: '„Ich bin anderer Meinung“, ___ sie ruhig.',
      translation: 'ردّت بهدوء: «لي رأي آخر».',
      answer: 'entgegnete',
      distractors: ['jammerte', 'stammelte'],
      topic: 'speak',
      explanation: 'ردّ فيه اعتراض: [[entgegnen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يعبّر عن كلام متقطّع من الخوف؟',
      answer: 'stammeln',
      distractors: ['brüllen', 'erwidern'],
      optionsAreGerman: true,
      topic: 'speak',
      explanation: '[[stammeln]] = يتلعثم.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[murmeln]] و[[flüstern]]؟',
      answer: 'الأول غير واضح، والثاني خافت عن قصد',
      distractors: ['الأول أعلى صوتاً من الصراخ', 'لا فرق'],
      topic: 'speak',
      explanation: '[[murmeln]]: يتمتم لنفسه، [[flüstern]]: يهمس في أذن أحد.',
    ),
    TypingExercise(
      prompt: 'أكمل بالفعل [[erwidern]] في الماضي: [[„Danke, gut“, ___ er.]]',
      answer: 'erwiderte',
      topic: 'speak',
      explanation: '[[erwidern]] فعل منتظم غير منفصل: [[erwiderte]].',
    ),
    FillBlankExercise(
      sentence: 'Er ___ aus dem Fenster, ohne etwas zu sehen.',
      translation: 'كان يحدّق من النافذة ولا يرى شيئاً.',
      answer: 'starrte',
      distractors: ['erspähte', 'musterte'],
      topic: 'look',
      explanation: 'نظر ثابت طويل: [[starren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يعني النظر الفاحص؟',
      answer: 'mustern',
      distractors: ['starren', 'flüstern'],
      optionsAreGerman: true,
      topic: 'look',
      explanation: '[[mustern]] = يتفحّص شخصاً.',
    ),
    WordOrderExercise(
      sentence: 'Der Wanderer erspähte ein Licht im Tal.',
      translation: 'لمح المتجوّل ضوءاً في الوادي.',
      topic: 'look',
      explanation: '[[erspähen]] + Akkusativ: يلمح من بعيد.',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ zum Krankenhaus, denn es ging um Minuten.',
      translation: 'أسرعت إلى المستشفى، فكل دقيقة مهمّة.',
      answer: 'eilte',
      distractors: ['schlenderte', 'schlich'],
      topic: 'walk',
      explanation: 'السرعة: [[eilen]].',
    ),
    FillBlankExercise(
      sentence: 'Um niemanden zu wecken, ___ er die Treppe hinauf.',
      translation: 'صعد الدرج متسلّلاً كي لا يوقظ أحداً.',
      answer: 'schlich',
      distractors: ['eilte laut', 'brüllte'],
      topic: 'walk',
      explanation: 'بلا صوت: [[schleichen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Der Verletzte taumelte über die Straße.',
      answer: 'مشى مترنّحاً',
      distractors: ['مشى مستمتعاً', 'مشى متخفّياً'],
      topic: 'walk',
      explanation: '[[taumeln]] = يمشي بلا توازن.',
    ),
    WordOrderExercise(
      sentence: 'Abends schlendern wir gern am Fluss entlang.',
      translation: 'نحبّ أن نتمشّى مساءً على ضفّة النهر.',
      topic: 'walk',
      explanation: '[[entlang]] بعد الاسم في آخر الجملة.',
    ),
    FillBlankExercise(
      sentence: 'einen Fehler ___ (formell)',
      translation: 'يرتكب خطأ (رسمي)',
      answer: 'begehen',
      distractors: ['treiben', 'leisten'],
      topic: 'colloc',
      explanation: 'الرفيق الرسمي لـ[[Fehler]] هو [[begehen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل يناسب الاسم [[Entscheidung]]؟',
      answer: 'treffen',
      distractors: ['machen lassen', 'geben'],
      optionsAreGerman: true,
      topic: 'colloc',
      explanation: 'المعنى نفسه: [[eine Entscheidung treffen]].',
    ),
    TypingExercise(
      prompt: 'أكمل بفعل: [[Darf ich Ihnen eine Frage ___?]]',
      answer: 'stellen',
      topic: 'colloc',
      explanation: '[[eine Frage stellen]]، لا [[machen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نجد أيّ الأفعال ترافق اسماً معيّناً؟',
      answer: 'في قاموس أحاديّ اللغة',
      distractors: ['في دليل الهاتف', 'في خريطة المدينة'],
      topic: 'colloc',
      explanation: 'القاموس الألماني-الألماني يعطي الكلمات المرافقة.',
    ),
  ],
  words: c1SynonymsNuanceWords,
);

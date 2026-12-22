import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_text_connectors.dart';

const c1TextConnectors = Lesson(
  id: 'c1-05-text-connectors',
  levelCode: 'C1',
  title: 'روابط راقية: mithin و indes و gleichwohl',
  titleGerman: 'Gehobene Konnektoren',
  sections: [
    ExplanationSection(
      title: 'النتيجة',
      body:
          '[[mithin]] و[[somit]] و[[infolgedessen]] = وبالتالي. ظروف لا '
          'أدوات ربط: إذا جاءت أولاً يأتي الفعل بعدها مباشرة:',
      phrases: [
        Phrase(
          'Die Zahlen sind falsch, somit ist auch der Schluss falsch.',
          'الأرقام خاطئة، وبالتالي فالاستنتاج خاطئ أيضاً.',
        ),
        Phrase(
          'Der Fluss trat über die Ufer. Infolgedessen wurde die Straße '
              'gesperrt.',
          'فاض النهر، ونتيجة لذلك أُغلق الشارع.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التعارض',
      body:
          '[[gleichwohl]] و[[nichtsdestotrotz]] = ومع ذلك، و[[indes]] = '
          'لكن (في المقابل):',
      phrases: [
        Phrase(
          'Der Film ist lang. Gleichwohl langweilt er nie.',
          'الفيلم طويل، ومع ذلك لا يُملّ أبداً.',
        ),
        Phrase(
          'Die Kritiker lobten ihn. Das Publikum indes blieb zu Hause.',
          'مدحه النقّاد، لكنّ الجمهور بقي في البيت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الإضافة',
      body: '[[überdies]] و[[des Weiteren]] و[[ferner]] = علاوة على ذلك:',
      phrases: [
        Phrase(
          'Das Gerät ist teuer, überdies ist es schwer.',
          'الجهاز غالٍ، وعلاوة على ذلك ثقيل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المستوى',
      body:
          'هذه الكلمات للمقال والتعليق والنصّ الرسمي. مع صديق نقول '
          '[[also]] و[[trotzdem]] و[[außerdem]]:',
      phrases: [
        Phrase(
          'Ich bin müde, trotzdem komme ich mit.',
          'أنا متعب، ومع ذلك آتي معكم.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Er ist der einzige Zeuge und mithin besonders wichtig.',
      'هو الشاهد الوحيد، وبالتالي فهو مهمّ جدّاً.',
    ),
    Phrase(
      'Der Vorschlag ist teuer, nichtsdestotrotz verdient er Beachtung.',
      'الاقتراح مكلف، ومع ذلك يستحقّ الاهتمام.',
    ),
    Phrase(
      'Des Weiteren fordert die Autorin mehr Geld für Schulen.',
      'علاوة على ذلك تطالب الكاتبة بمزيد من المال للمدارس.',
    ),
    Phrase(
      'Ferner sei auf den Gastbeitrag auf Seite drei verwiesen.',
      'ونشير أيضاً إلى مقال الضيف في الصفحة الثالثة.',
    ),
    Phrase(
      'Viele reden vom Sparen, die Ausgaben indes steigen.',
      'يتكلّم كثيرون عن التوفير، لكنّ النفقات ترتفع.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Es gab keinen Schnee. ___ fiel das Rennen aus.',
      translation: 'لم يكن هناك ثلج، ونتيجة لذلك أُلغي السباق.',
      answer: 'Infolgedessen',
      distractors: ['Gleichwohl', 'Überdies'],
      explanation: 'غياب الثلج هو السبب والإلغاء نتيجته: [[infolgedessen]].',
    ),
    FillBlankExercise(
      sentence: 'Das Buch ist schwierig. ___ verkauft es sich gut.',
      translation: 'الكتاب صعب، ومع ذلك يُباع جيّداً.',
      answer: 'Gleichwohl',
      distractors: ['Mithin', 'Ferner'],
      explanation: 'نتيجة لا نتوقّعها: [[gleichwohl]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Antrag kam zu spät, somit ist er ungültig.',
      distractors: [
        'Der Antrag kam zu spät, somit er ist ungültig.',
        'Der Antrag kam zu spät, somit er ungültig ist.',
      ],
      optionsAreGerman: true,
      explanation: '[[somit]] ظرف في المكان الأول: الفعل بعده مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة تناسب رسالة إلى صديق؟',
      german: 'Ich habe kein Geld, ___ fahre ich mit.',
      answer: 'trotzdem',
      distractors: ['nichtsdestotrotz', 'gleichwohl'],
      optionsAreGerman: true,
      explanation: 'الأسلوب مع صديق بسيط: [[trotzdem]].',
    ),
    WordOrderExercise(
      sentence: 'Überdies fehlt es an guten Lehrern.',
      translation: 'وعلاوة على ذلك ينقص المعلّمون الجيّدون.',
      explanation: '[[überdies]] أولاً، ثم الفعل [[fehlt]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Beide Winkel sind gleich, ___ sind auch die Seiten gleich.',
      translation: 'الزاويتان متساويتان، وبالتالي فالضلعان متساويان أيضاً.',
      answer: 'somit',
      distractors: ['gleichwohl', 'indes'],
      topic: 'result',
    ),
    FillBlankExercise(
      sentence: 'Alle rieten ihm ab. ___ kaufte er das Schiff.',
      translation: 'نصحه الجميع بألّا يفعل، ومع ذلك اشترى السفينة.',
      answer: 'Nichtsdestotrotz',
      distractors: ['Infolgedessen', 'Des Weiteren'],
      topic: 'contrast',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung ist hell und groß, ___ liegt sie zentral.',
      translation: 'الشقّة منيرة وكبيرة، وعلاوة على ذلك فهي في وسط المدينة.',
      answer: 'überdies',
      distractors: ['gleichwohl', 'mithin'],
      topic: 'add',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ferner braucht die Schule neue Fenster.',
      distractors: [
        'Ferner die Schule braucht neue Fenster.',
        'Ferner die Schule neue Fenster braucht.',
      ],
      optionsAreGerman: true,
      topic: 'place',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة أسلوبها راقٍ (لتعليق في جريدة)؟',
      answer: 'Der Plan ist gleichwohl umstritten.',
      distractors: [
        'Aber der Plan ist halt umstritten.',
        'Der Plan ist trotzdem echt umstritten.',
      ],
      optionsAreGerman: true,
      topic: 'register',
    ),
  ],
  support: [
    TypingExercise(
      prompt:
          'أكمل بكلمة تعني «وبالتالي» وتبدأ بـ[[s]]: [[Er ist 17 und ___ '
          'noch nicht volljährig.]]',
      answer: 'somit',
      topic: 'result',
      explanation: '[[somit]] = وبالتالي.',
    ),
    FillBlankExercise(
      sentence: 'Der Zeuge schweigt, ___ fehlt der letzte Beweis.',
      translation: 'الشاهد صامت، وبالتالي ينقص الدليل الأخير.',
      answer: 'mithin',
      distractors: ['ferner', 'gleichwohl'],
      topic: 'result',
      explanation: 'نتيجة منطقية: [[mithin]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Zug fiel aus. Infolgedessen kam ich zu spät.',
      answer: 'Ich kam zu spät, weil der Zug ausfiel.',
      distractors: [
        'Der Zug fiel aus, weil ich zu spät kam.',
        'Ich kam zu spät, obwohl der Zug fuhr.',
      ],
      optionsAreGerman: true,
      topic: 'result',
      explanation: '[[infolgedessen]] تُدخل النتيجة.',
    ),
    FillBlankExercise(
      sentence: 'Die Suppe war kalt, ___ aß er sie auf.',
      translation: 'كان الحساء بارداً، ومع ذلك أكله كلّه.',
      answer: 'nichtsdestotrotz',
      distractors: ['infolgedessen', 'mithin'],
      topic: 'contrast',
      explanation: 'عكس المتوقّع: [[nichtsdestotrotz]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Eltern waren begeistert, die Kinder indes nicht.',
      answer: 'الأهل تحمّسوا، أمّا الأطفال فلا',
      distractors: ['الأهل والأطفال تحمّسوا', 'لا أحد تحمّس'],
      topic: 'contrast',
      explanation: '[[indes]] تضع طرفين في تعارض.',
    ),
    WordOrderExercise(
      sentence: 'Gleichwohl blieb sie bis zum Ende.',
      translation: 'ومع ذلك بقيت حتى النهاية.',
      topic: 'contrast',
      explanation: '[[gleichwohl]] أولاً، ثم الفعل، ثم الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Des ___ möchten wir auf die Kosten '
          'hinweisen.]] (علاوة على ذلك)',
      answer: 'Weiteren',
      topic: 'add',
      explanation: 'التعبير [[des Weiteren]] بحرف W كبير.',
    ),
    FillBlankExercise(
      sentence:
          'Der Autor kritisiert die Schulen. ___ fordert er kleinere '
          'Klassen.',
      translation: 'ينتقد الكاتب المدارس، ويطالب أيضاً بأقسام أصغر.',
      answer: 'Ferner',
      distractors: ['Gleichwohl', 'Infolgedessen'],
      topic: 'add',
      explanation: 'نقطة إضافية في القائمة: [[ferner]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة لا تفيد الإضافة؟',
      answer: 'gleichwohl',
      distractors: ['überdies', 'des Weiteren'],
      optionsAreGerman: true,
      topic: 'add',
      explanation: '[[gleichwohl]] للتعارض: «ومع ذلك».',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das Geld fehlt, infolgedessen ruht die Arbeit.',
      distractors: [
        'Das Geld fehlt, infolgedessen die Arbeit ruht.',
        'Das Geld fehlt, infolgedessen die Arbeit sie ruht.',
      ],
      optionsAreGerman: true,
      topic: 'place',
      explanation: '[[infolgedessen]] ظرف: الفعل بعده مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Der Autor hat indes keine Beweise.',
      translation: 'لكنّ الكاتب ليس عنده أدلّة.',
      topic: 'place',
      explanation: '[[indes]] قد تأتي وسط الجملة بعد الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Des Weiteren ___ die Firma neue Mitarbeiter.',
      translation: 'وعلاوة على ذلك تبحث الشركة عن موظّفين جدد.',
      answer: 'sucht',
      distractors: ['suchen', 'gesucht'],
      topic: 'place',
      explanation: 'بعد [[des Weiteren]] الفعل المصرّف في المكان الثاني.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي كلمة تناسب كلاماً عادياً مع الجيران؟',
      answer: 'außerdem',
      distractors: ['überdies', 'ferner'],
      optionsAreGerman: true,
      topic: 'register',
      explanation: 'في الكلام اليومي: [[außerdem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الكلمة الراقية التي تقابل [[also]]؟',
      german: 'Es ist also zu spät.',
      answer: 'mithin',
      distractors: ['ferner', 'indes'],
      optionsAreGerman: true,
      topic: 'register',
      explanation: '[[mithin]] = [[also]] في اللغة الراقية.',
    ),
    FillBlankExercise(
      sentence: 'In einem Vertrag steht statt „außerdem“ oft „___“.',
      translation: 'في العقود نجد كثيراً هذه الكلمة بدل «außerdem».',
      answer: 'ferner',
      distractors: ['indes', 'gleichwohl'],
      topic: 'register',
      explanation: 'المعنى نفسه (الإضافة) بأسلوب رسمي: [[ferner]].',
    ),
  ],
  words: c1TextConnectorsWords,
);

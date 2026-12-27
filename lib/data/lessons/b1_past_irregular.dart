import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_past_irregular.dart';

const b1PastIrregular = Lesson(
  id: 'b1-02-past-irregular',
  levelCode: 'B1',
  title: 'حكايات شعبية: الماضي غير المنتظم',
  titleGerman: 'Präteritum: unregelmäßige Verben',
  sections: [
    ExplanationSection(
      title: 'الجذر يتغيّر',
      body:
          'الأفعال غير المنتظمة لا تأخذ [[-te]]، بل يتغيّر جذرها. نحفظ الصيغة '
          'مع كلّ فعل:',
      phrases: [
        Phrase('gehen → ging · kommen → kam', 'يذهب · يأتي'),
        Phrase('sehen → sah · geben → gab', 'يرى · يعطي'),
        Phrase('finden → fand · sprechen → sprach', 'يجد · يتكلّم'),
        Phrase('schreiben → schrieb · fahren → fuhr', 'يكتب · يسافر / يقود'),
        Phrase('schlafen → schlief · fliegen → flog', 'ينام · يطير'),
      ],
    ),
    ExplanationSection(
      title: 'النهايات',
      body: 'لا نهاية مع [[ich]] و[[er/sie/es]]. وبقيّة النهايات كالمضارع:',
      phrases: [
        Phrase('ich ging · er/sie/es ging', 'بلا نهاية'),
        Phrase('du gingst · ihr gingt', 'النهاية [[-st]] و[[-t]]'),
        Phrase('wir gingen · sie/Sie gingen', 'النهاية [[-en]]'),
      ],
    ),
    ExplanationSection(
      title: 'ثلاثة أشكال لكلّ فعل',
      body:
          'نتعلّم الفعل بأشكاله الثلاثة: المصدر، ثمّ Präteritum، ثمّ Perfekt:\n'
          '[[fliegen – flog – ist geflogen]]\n'
          '[[finden – fand – hat gefunden]]\n'
          'وتبدأ الحكايات الشعبية عادةً بـ[[Es war einmal …]] (كان يا ما كان).',
    ),
  ],
  examples: [
    Phrase(
      'Es war einmal ein König, der drei Töchter hatte.',
      'كان يا ما كان ملك له ثلاث بنات.',
    ),
    Phrase(
      'Die Prinzessin ging allein in den Wald.',
      'ذهبت الأميرة وحدها إلى الغابة.',
    ),
    Phrase('Dort sah sie einen kleinen Zwerg.', 'هناك رأت قزماً صغيراً.'),
    Phrase(
      'Der Zwerg sprach mit ihr und gab ihr einen Ring.',
      'تكلّم القزم معها وأعطاها خاتماً.',
    ),
    Phrase(
      'Am Ende fanden sie den Weg nach Hause.',
      'في النهاية وجدوا الطريق إلى البيت.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Prinz ___ auf einem Pferd.',
      translation: 'جاء الأمير على حصان.',
      answer: 'kam',
      distractors: ['kommte', 'kamte'],
      explanation: '[[kommen → kam]]: يتغيّر الجذر، وبلا [[-te]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[finden]] مع [[wir]]؟',
      answer: 'wir fanden',
      distractors: ['wir findeten', 'wir fand'],
      optionsAreGerman: true,
      explanation:
          '[[finden → fand]]، ومع [[wir]] النهاية [[-en]]: [[fanden]].',
    ),
    FillBlankExercise(
      sentence: 'Die Königin ___ kein Wort.',
      translation: 'لم تقل الملكة كلمة واحدة.',
      answer: 'sprach',
      distractors: ['sprachte', 'spracht'],
      explanation: 'مع [[sie]] (هي) بلا نهاية: [[sprach]].',
    ),
    WordOrderExercise(
      sentence: 'Der Riese schlief unter einem Baum.',
      translation: 'نام العملاق تحت شجرة.',
      explanation: '[[schlafen → schlief]]، والفعل في المكان الثاني.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Mädchen ___ einen alten Mann.]] (sehen، Präteritum)',
      answer: 'sah',
      explanation: '[[sehen → sah]]، بلا نهاية مع [[es]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Hexe ___ dem Kind einen Apfel.',
      translation: 'أعطت الساحرة الطفلَ تفّاحة.',
      answer: 'gab',
      distractors: ['gebte', 'gabte'],
      topic: 'stem-change',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder ___ allein durch den Wald.',
      translation: 'سار الأطفال وحدهم عبر الغابة.',
      answer: 'gingen',
      distractors: ['ging', 'gingten'],
      topic: 'irregular-endings',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأشكال الثلاثة الصحيحة لـ[[fliegen]]؟',
      answer: 'fliegen – flog – ist geflogen',
      distractors: [
        'fliegen – fliegte – ist gefliegt',
        'fliegen – flog – hat gefliegen',
      ],
      optionsAreGerman: true,
      topic: 'three-forms',
    ),
    WordOrderExercise(
      sentence: 'Der Drache flog über das Schloss.',
      translation: 'طار التنّين فوق القصر.',
      topic: 'stem-change',
    ),
    FillBlankExercise(
      sentence: 'Du ___ mir damals keinen Brief.',
      translation: 'لم تكتب لي أيّ رسالة في ذلك الوقت.',
      answer: 'schriebst',
      distractors: ['schrieb', 'schriebt'],
      topic: 'irregular-endings',
    ),
  ],
  support: [
    // ── الجذر يتغيّر ──
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[gehen]] مع [[er]]؟',
      answer: 'er ging',
      distractors: ['er gehte', 'er gang'],
      optionsAreGerman: true,
      topic: 'stem-change',
      explanation:
          'فعل شاذّ في Präteritum: يتغيّر حرف العلّة بلا [[-te]]، ومع [[ich]] '
          'و[[er]] لا نضيف نهاية: [[gehen → ging]].',
    ),
    FillBlankExercise(
      sentence: 'Der Junge ___ mit dem Zug zu seiner Oma.',
      translation: 'سافر الولد بالقطار إلى جدّته.',
      answer: 'fuhr',
      distractors: ['fahrte', 'fuhrte'],
      topic: 'stem-change',
      explanation: '[[fahren → fuhr]]، بلا [[-te]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie ___ den Schlüssel unter dem Bett.]] (finden، Präteritum)',
      answer: 'fand',
      topic: 'stem-change',
      explanation:
          'فعل شاذّ في Präteritum: يتغيّر حرف العلّة بلا [[-te]]، ومع [[ich]] '
          'و[[er]] لا نضيف نهاية: [[finden → fand]].',
    ),
    FillBlankExercise(
      sentence: 'Die Prinzessin ___ hundert Jahre.',
      translation: 'نامت الأميرة مئة سنة.',
      answer: 'schlief',
      distractors: ['schlafte', 'schliefte'],
      topic: 'stem-change',
      explanation:
          'فعل شاذّ في Präteritum: يتغيّر حرف العلّة بلا [[-te]]، ومع [[ich]] '
          'و[[er]] لا نضيف نهاية: [[schlafen → schlief]].',
    ),
    WordOrderExercise(
      sentence: 'Der König schrieb einen langen Brief.',
      translation: 'كتب الملك رسالة طويلة.',
      topic: 'stem-change',
      explanation: '[[schreiben → schrieb]]، والفعل في المكان الثاني.',
    ),
    // ── النهايات ──
    FillBlankExercise(
      sentence: 'Ich ___ gestern einen guten Film.',
      translation: 'شاهدت أمس فيلماً جيّداً.',
      answer: 'sah',
      distractors: ['sahe', 'sahst'],
      topic: 'irregular-endings',
      explanation: 'مع [[ich]] بلا نهاية: [[ich sah]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[kommen]] مع [[ihr]]؟',
      answer: 'ihr kamt',
      distractors: ['ihr kamen', 'ihr kam'],
      optionsAreGerman: true,
      topic: 'irregular-endings',
      explanation: 'مع [[ihr]] النهاية [[-t]]: [[kamt]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ lange mit dem Zauberer.',
      translation: 'تكلّمنا طويلاً مع الساحر.',
      answer: 'sprachen',
      distractors: ['sprach', 'spracht'],
      topic: 'irregular-endings',
      explanation: 'مع [[wir]] النهاية [[-en]]: [[sprachen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Du ___ zu spät.]] (kommen، Präteritum)',
      answer: 'kamst',
      topic: 'irregular-endings',
      explanation: 'مع [[du]] النهاية [[-st]]: [[kamst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'مع أيّ ضمائر لا نضع نهاية في [[ging]]؟',
      answer: 'مع [[ich]] و[[er/sie/es]]',
      distractors: ['مع [[du]] و[[ihr]]', 'مع [[wir]] و[[sie]] (هم)'],
      topic: 'irregular-endings',
      explanation: '[[ich ging]]، [[er ging]]، لكن [[wir gingen]].',
    ),
    // ── الأشكال الثلاثة ──
    MultipleChoiceExercise(
      prompt: 'ما الأشكال الثلاثة الصحيحة لـ[[finden]]؟',
      answer: 'finden – fand – hat gefunden',
      distractors: [
        'finden – findete – hat gefindet',
        'finden – fand – ist gefanden',
      ],
      optionsAreGerman: true,
      topic: 'three-forms',
      explanation: '[[finden – fand – hat gefunden]]: ثلاث حركات: i – a – u.',
    ),
    TypingExercise(
      prompt: 'أكمل الأشكال الثلاثة: [[sprechen – sprach – hat ___]]',
      answer: 'gesprochen',
      topic: 'three-forms',
      explanation:
          'فعل شاذّ: يتغيّر حرف العلّة في Präteritum بلا [[-te]]، واسم '
          'المفعول ينتهي بـ[[-en]]: [[sprechen – sprach – hat gesprochen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الشكل الناقص؟ [[schreiben – ___ – hat geschrieben]]',
      answer: 'schrieb',
      distractors: ['schreibte', 'schreib'],
      optionsAreGerman: true,
      topic: 'three-forms',
      explanation:
          'فعل شاذّ: يتغيّر حرف العلّة في Präteritum بلا [[-te]]، واسم '
          'المفعول ينتهي بـ[[-en]]: [[schreiben – schrieb – hat '
          'geschrieben]].',
    ),
    FillBlankExercise(
      sentence: 'Der Vogel ist nach Süden ___.',
      translation: 'طار العصفور نحو الجنوب.',
      answer: 'geflogen',
      distractors: ['flog', 'gefliegt'],
      topic: 'three-forms',
      explanation: 'بعد [[ist]] نحتاج إلى الشكل الثالث: [[geflogen]].',
    ),
    TypingExercise(
      prompt: 'أكمل الأشكال الثلاثة: [[kommen – ___ – ist gekommen]]',
      answer: 'kam',
      topic: 'three-forms',
      explanation:
          'فعل شاذّ: يتغيّر حرف العلّة في Präteritum بلا [[-te]]، واسم '
          'المفعول ينتهي بـ[[-en]]: [[kommen – kam – ist gekommen]].',
    ),
  ],
  words: b1PastIrregularWords,
);

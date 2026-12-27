import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_perfect_mixed.dart';

const a2PerfectMixed = Lesson(
  id: 'a2-10-perfect-mixed',
  levelCode: 'A2',
  title: 'الماضي التامّ: الأفعال المختلطة و -ieren',
  titleGerman: 'Perfekt: Mischverben und Verben auf -ieren',
  sections: [
    ExplanationSection(
      title: 'الأفعال المختلطة',
      body:
          'لها [[ge-]] ونهاية [[-t]] مثل الأفعال المنتظمة، لكن جذعها '
          'يتغيّر مثل الشاذّة. احفظها:',
      phrases: [
        Phrase('bringen → gebracht', 'أحضر'),
        Phrase('denken → gedacht', 'فكّر'),
        Phrase('kennen → gekannt', 'عرف (شخصاً)'),
        Phrase('nennen → genannt', 'سمّى'),
        Phrase('brennen → gebrannt', 'احترق'),
        Phrase('wissen → gewusst', 'عرف (معلومة)'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال -ieren',
      body:
          'الأفعال التي تنتهي بـ[[-ieren]] تأخذ [[-t]] بلا [[ge-]]، '
          'ومعها [[haben]]:',
      phrases: [
        Phrase('telefonieren → telefoniert', 'تحدّث بالهاتف'),
        Phrase('diskutieren → diskutiert', 'تناقش'),
        Phrase('informieren → informiert', 'أعلم'),
        Phrase('funktionieren → funktioniert', 'اشتغل'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Hast du gewusst, dass die Sendung heute nicht kommt?',
      'هل عرفت أنّ البرنامج لا يُعرض اليوم؟',
    ),
    Phrase(
      'Die Journalistin hat den Namen nicht genannt.',
      'الصحفية لم تذكر الاسم.',
    ),
    Phrase(
      'Wir haben lange über den Artikel diskutiert.',
      'تناقشنا طويلاً حول المقال.',
    ),
    Phrase('Ich habe dir eine Zeitschrift mitgebracht.', 'أحضرت لك مجلّة.'),
    Phrase(
      'Gestern hat der Fernseher nicht funktioniert.',
      'أمس لم يعمل التلفاز.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich habe an meine Familie ___.',
      translation: 'فكّرت في عائلتي.',
      answer: 'gedacht',
      distractors: ['gedenkt', 'gedachten'],
      explanation: 'فعل مختلط: [[denken → gedacht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[telefonieren]]؟',
      answer: 'telefoniert',
      distractors: ['getelefoniert', 'telefonierten'],
      optionsAreGerman: true,
      explanation: '[[-ieren]] بلا [[ge-]]: [[telefoniert]].',
    ),
    FillBlankExercise(
      sentence: 'Hast du das ___? – Nein, das war neu für mich.',
      translation: 'هل عرفت ذلك؟ – لا، كان جديداً بالنسبة لي.',
      answer: 'gewusst',
      distractors: ['gewisst', 'geweißt'],
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[wissen → gewusst]].',
    ),
    WordOrderExercise(
      sentence: 'Der Journalist hat über das Feuer berichtet.',
      translation: 'الصحفي تحدّث عن الحريق.',
      explanation: '[[berichten]] (بادئة [[be-]]): [[berichtet]] بلا [[ge-]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[bringen]]',
      answer: 'gebracht',
      explanation: 'فعل مختلط: [[gebracht]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Kinder haben Blumen ___.',
      translation: 'الأطفال أحضروا وروداً.',
      answer: 'gebracht',
      distractors: ['gebringt', 'gebrungen'],
      topic: 'mixed-verbs',
    ),
    FillBlankExercise(
      sentence: 'Ich habe den Mann nicht ___.',
      translation: 'لم أعرف الرجل.',
      answer: 'gekannt',
      distractors: ['gekennt', 'gekonnt'],
      topic: 'mixed-verbs',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'In der Nacht hat ein Auto gebrannt.',
      distractors: [
        'In der Nacht hat ein Auto gebrennt.',
        'In der Nacht hat ein Auto gebrunnen.',
      ],
      optionsAreGerman: true,
      topic: 'mixed-verbs',
    ),
    FillBlankExercise(
      sentence: 'Wir haben über die Werbung ___.',
      translation: 'تناقشنا حول الإعلان.',
      answer: 'diskutiert',
      distractors: ['gediskutiert', 'diskutieren'],
      topic: 'ieren-verbs',
    ),
    FillBlankExercise(
      sentence: 'Hat das Internet gestern ___?',
      translation: 'هل اشتغل الإنترنت أمس؟',
      answer: 'funktioniert',
      distractors: ['gefunktioniert', 'funktionieren'],
      topic: 'ieren-verbs',
    ),
  ],
  support: [
    // ── الأفعال المختلطة ──
    FillBlankExercise(
      sentence: 'Er hat seinen Sohn Ali ___.',
      translation: 'سمّى ابنه علي.',
      answer: 'genannt',
      distractors: ['genennt', 'genommen'],
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[nennen → genannt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما اسم المفعول من [[denken]]؟',
      answer: 'gedacht',
      distractors: ['gedenkt', 'gedunken'],
      optionsAreGerman: true,
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[denken → gedacht]].',
    ),
    FillBlankExercise(
      sentence: 'Das habe ich nicht ___. Danke für die Information!',
      translation: 'لم أكن أعرف ذلك. شكراً على المعلومة!',
      answer: 'gewusst',
      distractors: ['gewissen', 'gewisst'],
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[wissen → gewusst]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[kennen]]',
      answer: 'gekannt',
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[kennen → gekannt]].',
    ),
    WordOrderExercise(
      sentence: 'Der Postbote hat das Paket gebracht.',
      translation: 'ساعي البريد أحضر الطرد.',
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر والنهاية [[-t]]. واسم المفعول في آخر '
          'الجملة: [[hat … gebracht]].',
    ),
    FillBlankExercise(
      sentence: 'Im Wald hat es ___. Die Feuerwehr ist gekommen.',
      translation: 'اشتعلت النار في الغابة. جاء رجال الإطفاء.',
      answer: 'gebrannt',
      distractors: ['gebrennt', 'gebrennen'],
      topic: 'mixed-verbs',
      explanation:
          'فعل مختلط: يتغيّر الجذر مثل الأفعال الشاذّة، والنهاية [[-t]] مثل '
          'المنتظمة: [[brennen → gebrannt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يجمع الأفعال المختلطة؟',
      answer: 'ge- و -t مع تغيّر الجذع',
      distractors: ['بلا ge- أبداً', 'تنتهي دائماً بـ -en'],
      topic: 'mixed-verbs',
      explanation: 'مثل [[bringen → gebracht]]: [[ge-]] و[[-t]] وجذع جديد.',
    ),
    // ── -ieren ──
    FillBlankExercise(
      sentence: 'Ich habe mit dem Kundenservice ___.',
      translation: 'تحدّثت بالهاتف مع خدمة الزبائن.',
      answer: 'telefoniert',
      distractors: ['getelefoniert', 'telefonierte'],
      topic: 'ieren-verbs',
      explanation: '[[-ieren]] بلا [[ge-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صيغة صحيحة؟',
      answer: 'informiert',
      distractors: ['geinformiert', 'informieret'],
      optionsAreGerman: true,
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[informieren → informiert]].',
    ),
    FillBlankExercise(
      sentence: 'Viele Leute haben den Bericht ___.',
      translation: 'علّق كثيرون على التقرير.',
      answer: 'kommentiert',
      distractors: ['gekommentiert', 'kommentieren'],
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[kommentieren → kommentiert]].',
    ),
    TypingExercise(
      prompt: 'اكتب اسم المفعول من [[studieren]]',
      answer: 'studiert',
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[studieren → studiert]].',
    ),
    WordOrderExercise(
      sentence: 'Wir haben lange über die Serie diskutiert.',
      translation: 'تناقشنا طويلاً حول المسلسل.',
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] بلا [[ge-]]، واسم المفعول في آخر الجملة: [[haben '
          '… diskutiert]].',
    ),
    FillBlankExercise(
      sentence: 'Die Zeitung hat uns gut ___.',
      translation: 'الجريدة أعلمتنا جيّداً.',
      answer: 'informiert',
      distractors: ['geinformiert', 'informieren'],
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[informieren → informiert]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفعل المساعد مع [[telefonieren]] في Perfekt؟',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      optionsAreGerman: true,
      topic: 'ieren-verbs',
      explanation:
          '[[telefonieren]] ليس حركة ولا تغيّر حال، فيأخذ [[haben]]: [[Ich '
          'habe telefoniert.]]',
    ),
    FillBlankExercise(
      sentence: 'Der Mechaniker hat das Auto ___.',
      translation: 'الميكانيكي أصلح السيّارة.',
      answer: 'repariert',
      distractors: ['gerepariert', 'reparieren'],
      topic: 'ieren-verbs',
      explanation:
          'أفعال [[-ieren]] لا تأخذ [[ge-]]، بل النهاية [[-t]] فقط: '
          '[[reparieren → repariert]].',
    ),
  ],
  words: a2PerfectMixedWords,
);

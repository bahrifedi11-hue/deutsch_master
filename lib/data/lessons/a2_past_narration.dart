import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_past_narration.dart';

const a2PastNarration = Lesson(
  id: 'a2-12-past-narration',
  levelCode: 'A2',
  title: 'السرد في الماضي',
  titleGerman: 'Erzählen in der Vergangenheit',
  sections: [
    ExplanationSection(
      title: 'Präteritum أم Perfekt؟',
      body:
          'في الكلام نحكي الماضي بـPerfekt عادةً. لكن مع [[sein]] و[[haben]] '
          'و[[werden]] والأفعال المساعدة و[[es gibt]] نستعمل Präteritum:\n'
          '[[Ich war zwanzig. Ich hatte kein Geld. Es gab viele '
          'Schwierigkeiten. Dann habe ich einen Kurs besucht.]]',
    ),
    ExplanationSection(
      title: 'werden → wurde',
      body: '[[werden]] (يصبح) في Präteritum:',
      phrases: [
        Phrase('ich wurde · du wurdest · er wurde', 'المفرد'),
        Phrase('wir wurden · ihr wurdet · sie wurden', 'الجمع'),
        Phrase('Es wurde kalt.', 'أصبح الجوّ بارداً.'),
      ],
    ),
    ExplanationSection(
      title: 'es gab',
      body:
          '[[es gibt]] في الماضي: [[es gab]]، والاسم بعده في Akkusativ:\n'
          '[[Damals gab es keinen Supermarkt im Dorf.]]',
    ),
  ],
  examples: [
    Phrase(
      'Vor zehn Jahren bin ich nach Deutschland eingewandert.',
      'قبل عشر سنوات هاجرت إلى ألمانيا.',
    ),
    Phrase(
      'Am Anfang war alles fremd und ich hatte oft Heimweh.',
      'في البداية كان كلّ شيء غريباً وكنت أحنّ إلى الوطن كثيراً.',
    ),
    Phrase(
      'Damals gab es noch keinen Integrationskurs.',
      'في ذلك الوقت لم تكن هناك دورة اندماج بعد.',
    ),
    Phrase('Nach zwei Jahren wurde es leichter.', 'بعد سنتين أصبح الأمر أسهل.'),
    Phrase('Meine Kinder sind hier aufgewachsen.', 'أطفالي نشؤوا هنا.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Im Dorf ___ es keine Apotheke.',
      translation: 'لم تكن في القرية صيدلية.',
      answer: 'gab',
      distractors: ['gibt', 'gegeben'],
      explanation:
          'الفاعل [[es]] مفرد دائماً، و[[geben]] شاذّ في الماضي: [[es gibt → '
          'es gab]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[werden]] مع [[er]]؟',
      answer: 'er wurde',
      distractors: ['er wird', 'er würde'],
      optionsAreGerman: true,
      explanation: '[[er wurde]]: أصبح.',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ sehr müde nach der Reise.',
      translation: 'كنّا متعبين جدّاً بعد الرحلة.',
      answer: 'waren',
      distractors: ['war', 'wart'],
      explanation: '[[sein]] في الماضي: [[wir waren]].',
    ),
    WordOrderExercise(
      sentence: 'Damals hatte ich keine Arbeit.',
      translation: 'في ذلك الوقت لم يكن عندي عمل.',
      explanation: '[[haben]] في الماضي: [[hatte]]، والفعل ثانياً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich bin in Tunis ___.]] (نشأت، aufwachsen)',
      answer: 'aufgewachsen',
      explanation: '[[aufwachsen]] منفصل ومع [[sein]]: [[aufgewachsen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Nach einem Jahr ___ mein Deutsch besser.',
      translation: 'بعد سنة أصبحت لغتي الألمانية أفضل.',
      answer: 'wurde',
      distractors: ['würde', 'wird'],
      topic: 'praeteritum-forms',
    ),
    FillBlankExercise(
      sentence: 'Früher ___ wir eine kleine Wohnung.',
      translation: 'في الماضي كانت عندنا شقّة صغيرة.',
      answer: 'hatten',
      distractors: ['hattet', 'hatte'],
      topic: 'praeteritum-forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Damals gab es keinen Bus.',
      distractors: ['Damals gab es kein Bus.', 'Damals gibt es keinen Bus.'],
      optionsAreGerman: true,
      topic: 'es-gab',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نحكي في الكلام: «زرتُ دورة»؟',
      answer: 'Ich habe einen Kurs besucht.',
      distractors: [
        'Ich besuchte einen Kurs gehabt.',
        'Ich war einen Kurs besucht.',
      ],
      optionsAreGerman: true,
      topic: 'perfekt-or-praeteritum',
    ),
    FillBlankExercise(
      sentence: 'Mit 25 ___ ich meine Heimat verlassen.',
      translation: 'في الخامسة والعشرين غادرت وطني.',
      answer: 'habe',
      distractors: ['bin', 'hatte'],
      topic: 'perfekt-or-praeteritum',
    ),
  ],
  support: [
    // ── war / hatte / wurde ──
    FillBlankExercise(
      sentence: 'Du ___ damals noch ein Kind.',
      translation: 'كنت في ذلك الوقت ما زلت طفلاً.',
      answer: 'warst',
      distractors: ['war', 'wart'],
      topic: 'praeteritum-forms',
      explanation:
          'ماضي [[sein]] هو [[war]]، ومع [[du]] نضيف [[-st]]: [[du warst]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما Präteritum من [[werden]] مع [[wir]]؟',
      answer: 'wir wurden',
      distractors: ['wir würden', 'wir wurdet'],
      optionsAreGerman: true,
      topic: 'praeteritum-forms',
      explanation:
          'ماضي [[werden]] هو [[wurd-]] + النهاية. مع [[wir]]: [[-en]] ← '
          '[[wir wurden]].',
    ),
    FillBlankExercise(
      sentence: 'Im ersten Jahr ___ sie oft Heimweh.',
      translation: 'في السنة الأولى كانت تحنّ إلى الوطن كثيراً.',
      answer: 'hatte',
      distractors: ['hat', 'hatten'],
      topic: 'praeteritum-forms',
      explanation:
          'ماضي [[haben]] يبدأ بـ[[hatt-]]، ومع [[sie]] (هي) نضيف [[-e]]: '
          '[[sie hatte]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ___ mit 30 Jahren Vater.]] (أصبح)',
      answer: 'wurde',
      topic: 'praeteritum-forms',
      explanation:
          'ماضي [[werden]] هو [[wurd-]] + النهاية. مع [[er]]: [[-e]] ← [[er '
          'wurde]].',
    ),
    WordOrderExercise(
      sentence: 'Am Anfang war alles fremd.',
      translation: 'في البداية كان كلّ شيء غريباً.',
      topic: 'praeteritum-forms',
      explanation: '[[war]] ثانياً بعد [[Am Anfang]].',
    ),
    // ── es gab ──
    FillBlankExercise(
      sentence: 'Damals ___ es noch kein Internet.',
      translation: 'في ذلك الوقت لم يكن هناك إنترنت بعد.',
      answer: 'gab',
      distractors: ['gibt', 'gabt'],
      topic: 'es-gab',
      explanation:
          'الفاعل [[es]] مفرد دائماً، و[[geben]] شاذّ في الماضي: [[es gibt → '
          'es gab]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Es gab viele Schwierigkeiten.]]؟',
      answer: 'كانت هناك صعوبات كثيرة.',
      distractors: ['هناك صعوبات كثيرة الآن.', 'ستكون هناك صعوبات كثيرة.'],
      topic: 'es-gab',
      explanation: '[[es gab]] ماضٍ.',
    ),
    FillBlankExercise(
      sentence: 'In unserem Dorf gab es ___ Arzt.',
      translation: 'لم يكن في قريتنا طبيب.',
      answer: 'keinen',
      distractors: ['kein', 'keiner'],
      topic: 'es-gab',
      explanation: 'بعد [[es gab]]: Akkusativ: [[keinen Arzt]].',
    ),
    TypingExercise(
      prompt: 'اكتب الماضي من [[es gibt]]',
      answer: 'es gab',
      topic: 'es-gab',
      explanation:
          'الفاعل [[es]] مفرد دائماً، و[[geben]] شاذّ في الماضي: [[es gibt → '
          'es gab]].',
    ),
    WordOrderExercise(
      sentence: 'Früher gab es hier einen Markt.',
      translation: 'في الماضي كان هنا سوق.',
      topic: 'es-gab',
      explanation: '[[gab]] ثانياً، و[[einen Markt]] Akkusativ.',
    ),
    // ── Perfekt أم Präteritum ──
    FillBlankExercise(
      sentence: 'Wir ___ 2015 nach Deutschland gekommen.',
      translation: 'جئنا إلى ألمانيا سنة 2015.',
      answer: 'sind',
      distractors: ['haben', 'waren'],
      topic: 'perfekt-or-praeteritum',
      explanation: 'الأفعال الأخرى في Perfekt: [[sind … gekommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ فعل نستعمله عادةً في Präteritum حتّى في الكلام؟',
      answer: 'haben',
      distractors: ['kaufen', 'lernen'],
      optionsAreGerman: true,
      topic: 'perfekt-or-praeteritum',
      explanation:
          '[[sein, haben, werden]] والأفعال المساعدة: Präteritum. '
          'الباقي: Perfekt.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ dort viele nette Menschen kennengelernt.',
      translation: 'تعرّفت هناك على أناس لطفاء كثيرين.',
      answer: 'habe',
      distractors: ['hatte', 'bin'],
      topic: 'perfekt-or-praeteritum',
      explanation: '[[kennenlernen]] في Perfekt مع [[haben]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie ___ ihre Heimat 2010 verlassen.]] (Perfekt)',
      answer: 'hat',
      topic: 'perfekt-or-praeteritum',
      explanation: '[[verlassen]] مع [[haben]]: [[hat … verlassen]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Kinder sind hier aufgewachsen.',
      translation: 'أطفالي نشؤوا هنا.',
      topic: 'perfekt-or-praeteritum',
      explanation: '[[sind … aufgewachsen]] (Perfekt مع [[sein]]).',
    ),
  ],
  words: a2PastNarrationWords,
);

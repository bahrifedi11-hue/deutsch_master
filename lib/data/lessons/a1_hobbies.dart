import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_hobbies.dart';

const a1Hobbies = Lesson(
  id: 'a1-28-hobbies',
  levelCode: 'A1',
  title: 'الهوايات ووقت الفراغ',
  titleGerman: 'Hobbys und Freizeit',
  sections: [
    ExplanationSection(
      title: 'gern و nicht gern',
      body:
          '[[gern]] بعد الفعل تعني «أحبّ أن أفعل»: [[Ich wandere gern.]]\n'
          'و[[nicht gern]] = لا أحبّ: [[Ich jogge nicht gern.]]\n'
          'والسؤال: [[Was machst du gern in der Freizeit?]]',
    ),
    ExplanationSection(
      title: 'كم مرّة؟',
      body:
          'كلمات التكرار من الأكثر إلى الأقلّ:\n'
          '[[immer]] > [[oft]] > [[manchmal]] > [[selten]] > [[nie]]\n'
          'تأتي بعد الفعل: [[Ich gehe oft ins Kino.]] أو في أوّل الجملة ثم الفعل: '
          '[[Manchmal angle ich am See.]]',
    ),
    ExplanationSection(
      title: 'الدعوة والرد',
      body: 'تدعو صديقك وتردّ على الدعوة:',
      phrases: [
        Phrase('Hast du Lust auf Kino?', 'هل ترغب في الذهاب إلى السينما؟'),
        Phrase('Kommst du mit?', 'هل تأتي معنا؟'),
        Phrase('Wollen wir am Samstag wandern?', 'هل نتجوّل يوم السبت؟'),
        Phrase('Gute Idee! / Gern!', 'فكرة جيدة! / بكلّ سرور!'),
        Phrase(
          'Leider kann ich nicht, ich muss arbeiten.',
          'للأسف لا أستطيع، يجب أن أعمل.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Was machst du gern in der Freizeit?',
      'ماذا تحبّ أن تفعل في وقت فراغك؟',
    ),
    Phrase(
      'Ich fotografiere gern und fahre oft Rad.',
      'أحبّ التصوير وأركب الدرّاجة كثيراً.',
    ),
    Phrase(
      'Mein Bruder spielt in einem Verein Fußball.',
      'أخي يلعب كرة القدم في نادٍ.',
    ),
    Phrase('Wir gehen selten ins Konzert.', 'نادراً ما نذهب إلى الحفلات.'),
    Phrase(
      'Hast du Lust auf die Ausstellung? – Gute Idee!',
      'هل ترغب في زيارة المعرض؟ – فكرة جيدة!',
    ),
    Phrase('Unsere Mannschaft gewinnt nie!', 'فريقنا لا يفوز أبداً!'),
  ],
  exercises: [
    WordOrderExercise(
      sentence: 'Ich wandere gern in den Bergen.',
      translation: 'أحبّ التجوّل في الجبال.',
      explanation: '[[gern]] بعد الفعل مباشرة.',
    ),
    MultipleChoiceExercise(
      prompt: 'رتّب من الأكثر إلى الأقلّ:',
      answer: 'immer – oft – manchmal – selten – nie',
      distractors: [
        'oft – immer – selten – manchmal – nie',
        'nie – selten – oft – manchmal – immer',
      ],
      optionsAreGerman: true,
      explanation: '[[immer]] دائماً، [[oft]] كثيراً، [[manchmal]] أحياناً، [[selten]] نادراً، [[nie]] أبداً.',
    ),
    FillBlankExercise(
      sentence: 'Manchmal ___ ich ins Kino.',
      translation: 'أحياناً أذهب إلى السينما.',
      answer: 'gehe',
      distractors: ['ich gehe', 'gehen'],
      explanation: 'بعد [[Manchmal]] في الأوّل يأتي الفعل ثانياً، ثم الفاعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'صديقك يدعوك إلى حفلة، ولا تستطيع. ماذا تقول؟',
      answer: 'Leider kann ich nicht.',
      distractors: ['Gute Idee!', 'Gern, ich komme mit.'],
      optionsAreGerman: true,
      explanation: '[[Leider kann ich nicht.]] = للأسف لا أستطيع.',
    ),
    FillBlankExercise(
      sentence: 'Hast du ___ auf Theater?',
      translation: 'هل ترغب في الذهاب إلى المسرح؟',
      answer: 'Lust',
      distractors: ['Zeit', 'gern'],
      explanation:
          '[[Lust haben auf]] + Akkusativ = يرغب في شيء. الاسم هو [[Lust]]، '
          'والحرف معه [[auf]]: [[Hast du Lust auf …?]]',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich jogge nicht gern.',
      distractors: ['Ich nicht gern jogge.', 'Ich jogge kein gern.'],
      optionsAreGerman: true,
      topic: 'gern',
    ),
    FillBlankExercise(
      sentence: 'Sie spielt ___ Gitarre. Das ist ihr Hobby.',
      translation: 'تحبّ العزف على الغيتار. هذه هوايتها.',
      answer: 'gern',
      distractors: ['nie', 'selten'],
      topic: 'gern',
    ),
    FillBlankExercise(
      sentence: 'Er trinkt ___ Kaffee, er mag keinen Kaffee.',
      translation: 'لا يشرب القهوة أبداً، لا يحبّها.',
      answer: 'nie',
      distractors: ['oft', 'immer'],
      topic: 'frequency',
    ),
    WordOrderExercise(
      sentence: 'Oft fahren wir am Wochenende Rad.',
      translation: 'كثيراً ما نركب الدرّاجة في نهاية الأسبوع.',
      topic: 'frequency',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تدعو صديقاً إلى التجوّل يوم السبت؟',
      answer: 'Wollen wir am Samstag wandern?',
      distractors: ['Wir wandern am Samstag nie.', 'Wanderst du nicht gern?'],
      optionsAreGerman: true,
      topic: 'invite',
    ),
  ],
  support: [
    // ── gern ──
    FillBlankExercise(
      sentence: 'Wir hören ___ Musik.',
      translation: 'نحبّ سماع الموسيقى.',
      answer: 'gern',
      distractors: ['Lust', 'liebe'],
      topic: 'gern',
      explanation: '[[gern]] بعد الفعل: [[Wir hören gern Musik.]]',
    ),
    WordOrderExercise(
      sentence: 'Mein Vater angelt gern.',
      translation: 'أبي يحبّ صيد السمك.',
      topic: 'gern',
      explanation: '[[gern]] بعد الفعل [[angelt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Ich fotografiere nicht gern.',
      answer: 'لا أحبّ التصوير.',
      distractors: ['لا أصوّر أبداً.', 'أحبّ التصوير كثيراً.'],
      topic: 'gern',
      explanation: '[[nicht gern]] = لا أحبّ.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Was machst du ___ in der Freizeit?]]',
      answer: 'gern',
      topic: 'gern',
      explanation: '[[Was machst du gern?]] = ماذا تحبّ أن تفعل؟',
    ),
    FillBlankExercise(
      sentence: 'Tanzt du ___? – Ja, sehr gern!',
      translation: 'هل تحبّ الرقص؟ – نعم، كثيراً!',
      answer: 'gern',
      distractors: ['Lust', 'nie'],
      topic: 'gern',
      explanation: 'السؤال: [[Tanzt du gern?]]',
    ),
    // ── التكرار ──
    MultipleChoiceExercise(
      prompt: 'ما معنى [[selten]]؟',
      answer: 'نادراً',
      distractors: ['دائماً', 'أحياناً'],
      topic: 'frequency',
      explanation: '[[selten]] = نادراً.',
    ),
    FillBlankExercise(
      sentence: 'Er ist ___ pünktlich, nie zu spät.',
      translation: 'هو دائماً في الموعد، لا يتأخّر أبداً.',
      answer: 'immer',
      distractors: ['selten', 'manchmal'],
      topic: 'frequency',
      explanation: '[[immer]] = دائماً.',
    ),
    FillBlankExercise(
      sentence: 'Selten ___ wir ins Konzert.',
      translation: 'نادراً ما نذهب إلى الحفلات.',
      answer: 'gehen',
      distractors: ['wir gehen', 'geht'],
      topic: 'frequency',
      explanation: 'بعد [[Selten]] الفعل ثانياً: [[gehen wir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة أكثر من [[manchmal]] وأقلّ من [[immer]]؟',
      answer: 'oft',
      distractors: ['nie', 'selten'],
      optionsAreGerman: true,
      topic: 'frequency',
      explanation: '[[immer > oft > manchmal]].',
    ),
    TypingExercise(
      prompt: 'اكتب بالألمانية: أحياناً',
      answer: 'manchmal',
      topic: 'frequency',
      explanation: '[[manchmal]] = أحياناً.',
    ),
    // ── الدعوة ──
    FillBlankExercise(
      sentence: 'Wir gehen ins Kino. Kommst du ___?',
      translation: 'نذهب إلى السينما. هل تأتي معنا؟',
      answer: 'mit',
      distractors: ['an', 'zu'],
      topic: 'invite',
      explanation:
          '[[mitkommen]] فعل منفصل: الجذر في مكان الفعل، والسابقة في آخر '
          'الجملة: [[Kommst du mit?]].',
    ),
    MultipleChoiceExercise(
      prompt: 'تقبل الدعوة بسرور. ماذا تقول؟',
      answer: 'Gute Idee!',
      distractors: ['Leider nicht.', 'Ich muss arbeiten.'],
      optionsAreGerman: true,
      topic: 'invite',
      explanation: '[[Gute Idee!]] = فكرة جيدة!',
    ),
    WordOrderExercise(
      sentence: 'Hast du Lust auf ein Spiel?',
      translation: 'هل ترغب في لعبة؟',
      topic: 'invite',
      explanation:
          'سؤال بنعم أو لا: الفعل [[Hast]] أولاً ثم [[du]]. ومع [[Lust]] '
          'نستعمل [[auf]]: [[Hast du Lust auf …?]]',
    ),
    FillBlankExercise(
      sentence: '___ wir am Sonntag joggen?',
      translation: 'هل نجري يوم الأحد؟',
      answer: 'Wollen',
      distractors: ['Will', 'Wollt'],
      topic: 'invite',
      explanation: 'اقتراح: [[Wollen wir …?]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ kann ich nicht.]] (للأسف)',
      answer: 'Leider',
      topic: 'invite',
      explanation: '[[Leider kann ich nicht.]] = للأسف لا أستطيع.',
    ),
  ],
  words: a1HobbiesWords,
);

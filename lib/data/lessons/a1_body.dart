import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_body.dart';

const a1Body = Lesson(
  id: 'a1-26-body',
  levelCode: 'A1',
  title: 'الجسم',
  titleGerman: 'Der Körper',
  sections: [
    ExplanationSection(
      title: 'المفرد والجمع',
      body:
          'كثير من أجزاء الجسم يأتي أزواجاً، فاحفظ الجمع معه:\n'
          '[[der Fuß / die Füße]] · [[die Hand / die Hände]] · [[der Zahn / die Zähne]]\n'
          '[[das Auge / die Augen]] · [[das Ohr / die Ohren]] · [[das Bein / die Beine]]\n'
          'وبعضها لا يتغيّر: [[der Finger / die Finger]] · [[das Knie / die Knie]]\n'
          'و[[die Haare]] تأتي غالباً في الجمع.',
    ),
    ExplanationSection(
      title: 'الوصف بـ haben و sein',
      body:
          'بـ[[haben]] الصفة قبل الاسم ولها نهاية، وفي الجمع بلا أداة [[-e]]: '
          '[[Sie hat lange Haare.]] [[Er hat blaue Augen.]]\n'
          'وبـ[[sein]] الصفة في الآخر بلا نهاية: [[Ihre Haare sind lang.]] '
          '[[Seine Augen sind blau.]]\n'
          'انتبه للفعل: [[Haare]] و[[Augen]] جمع، فنقول [[sind]].',
    ),
    ExplanationSection(
      title: 'أداة الملكية',
      body:
          'مع الجسم نستعمل أداة الملكية: [[Mein Rücken ist müde.]] '
          '[[Ihre Hände sind kalt.]]\n'
          '[[mein/dein/sein]] مع [[der]] و[[das]]، و[[meine/deine/seine]] مع [[die]] والجمع.',
    ),
  ],
  examples: [
    Phrase(
      'Er hat braune Augen und kurze Haare.',
      'عيناه بنّيّتان وشعره قصير.',
    ),
    Phrase('Meine Füße sind müde.', 'قدماي متعبتان.'),
    Phrase('Das Kind hat zwei neue Zähne.', 'الطفل عنده سنّان جديدتان.'),
    Phrase('Ihre Haut ist sehr hell.', 'بشرتها فاتحة جداً.'),
    Phrase('Mein Knie ist dick.', 'ركبتي منتفخة.'),
    Phrase(
      'Er ist stark, aber sein Rücken ist schwach.',
      'هو قويّ، لكن ظهره ضعيف.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Fuß]]؟',
      answer: 'die Füße',
      distractors: ['die Fußen', 'die Fuße'],
      optionsAreGerman: true,
      explanation: 'جمع شاذّ مع Umlaut: [[die Füße]].',
    ),
    FillBlankExercise(
      sentence: 'Seine Augen ___ grün.',
      translation: 'عيناه خضراوان.',
      answer: 'sind',
      distractors: ['ist', 'hat'],
      explanation: '[[Augen]] جمع، فالفعل [[sind]].',
    ),
    FillBlankExercise(
      sentence: 'Sie ___ lange Haare.',
      translation: 'شعرها طويل.',
      answer: 'hat',
      distractors: ['ist', 'sind'],
      explanation: 'الصفة قبل الاسم: [[haben]] ← [[Sie hat lange Haare.]]',
    ),
    FillBlankExercise(
      sentence: '___ Hand ist kalt.',
      translation: 'يدي باردة.',
      answer: 'Meine',
      distractors: ['Mein', 'Meinen'],
      explanation: '[[die Hand]] مؤنّث: [[meine Hand]].',
    ),
    WordOrderExercise(
      sentence: 'Mein Rücken tut weh.',
      translation: 'ظهري يؤلمني.',
      explanation: '[[der Rücken]] مذكّر: [[mein Rücken]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما جمع [[der Zahn]]؟',
      answer: 'die Zähne',
      distractors: ['die Zahnen', 'die Zahns'],
      optionsAreGerman: true,
      topic: 'plural',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[das Knie]]؟',
      answer: 'die Knie',
      distractors: ['die Knien', 'die Knies'],
      optionsAreGerman: true,
      topic: 'plural',
    ),
    FillBlankExercise(
      sentence: 'Die Haare ___ blond.',
      translation: 'الشعر أشقر.',
      answer: 'sind',
      distractors: ['ist', 'hat'],
      topic: 'describe',
    ),
    FillBlankExercise(
      sentence: 'Er ___ blaue Augen.',
      translation: 'عيناه زرقاوان.',
      answer: 'hat',
      distractors: ['ist', 'sind'],
      topic: 'describe',
    ),
    FillBlankExercise(
      sentence: 'Wie ist ___ Gesicht?',
      translation: 'كيف وجهه؟',
      answer: 'sein',
      distractors: ['seine', 'seinen'],
      topic: 'possessive',
    ),
  ],
  support: [
    // ── الجمع ──
    FillBlankExercise(
      sentence: 'Ich wasche meine ___.',
      translation: 'أغسل يديّ.',
      answer: 'Hände',
      distractors: ['Hand', 'Handen'],
      topic: 'plural',
      explanation: 'نصنع هذا الجمع بـUmlaut و[[-e]]: [[die Hand → die Hände]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما جمع [[das Auge]]؟',
      answer: 'die Augen',
      distractors: ['die Äuge', 'die Auges'],
      optionsAreGerman: true,
      topic: 'plural',
      explanation: 'نصنع هذا الجمع بـ[[-n]]: [[das Auge → die Augen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ اسم جمعه مثل مفرده؟',
      answer: 'der Finger',
      distractors: ['der Fuß', 'der Arm'],
      optionsAreGerman: true,
      topic: 'plural',
      explanation: '[[der Finger / die Finger]] لا يتغيّر.',
    ),
    TypingExercise(
      prompt: 'اكتب جمع [[der Mund]] (دون أداة)',
      answer: 'Münder',
      topic: 'plural',
      explanation:
          'نصنع هذا الجمع بـUmlaut و[[-er]]: [[der Mund → die Münder]].',
    ),
    FillBlankExercise(
      sentence: 'Ein Mensch hat zwei ___.',
      translation: 'للإنسان ساقان.',
      answer: 'Beine',
      distractors: ['Bein', 'Beinen'],
      topic: 'plural',
      explanation: 'نصنع هذا الجمع بـ[[-e]]: [[das Bein → die Beine]].',
    ),
    // ── الوصف ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ihre Haare sind kurz.',
      distractors: ['Ihre Haare ist kurz.', 'Ihre Haare hat kurz.'],
      optionsAreGerman: true,
      topic: 'describe',
      explanation: '[[Haare]] جمع: [[sind]].',
    ),
    FillBlankExercise(
      sentence: 'Das Baby ___ ein rundes Gesicht.',
      translation: 'الرضيع وجهه مستدير.',
      answer: 'hat',
      distractors: ['ist', 'sind'],
      topic: 'describe',
      explanation: 'الصفة قبل الاسم: [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Seine Nase ___ klein.',
      translation: 'أنفه صغير.',
      answer: 'ist',
      distractors: ['sind', 'hat'],
      topic: 'describe',
      explanation: '[[die Nase]] مفرد، والصفة في الآخر: [[ist]].',
    ),
    WordOrderExercise(
      sentence: 'Meine Schwester hat blonde Haare.',
      translation: 'أختي شعرها أشقر.',
      topic: 'describe',
      explanation: '[[hat]] + صفة + اسم.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ___ stark.]] (هو قويّ)',
      answer: 'ist',
      topic: 'describe',
      explanation: 'الصفة وحدها بعد [[sein]]: [[Er ist stark.]]',
    ),
    // ── أداة الملكية ──
    FillBlankExercise(
      sentence: '___ Füße sind kalt.',
      translation: 'قدماي باردتان.',
      answer: 'Meine',
      distractors: ['Mein', 'Meinen'],
      topic: 'possessive',
      explanation: 'الجمع: [[meine]].',
    ),
    FillBlankExercise(
      sentence: 'Ist ___ Bauch voll?',
      translation: 'هل بطنك ممتلئ؟',
      answer: 'dein',
      distractors: ['deine', 'deinen'],
      topic: 'possessive',
      explanation: '[[der Bauch]] مذكّر فاعل: [[dein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة صحيحة مع [[die Schulter]]؟',
      answer: 'ihre Schulter',
      distractors: ['ihr Schulter', 'ihren Schulter'],
      optionsAreGerman: true,
      topic: 'possessive',
      explanation: 'مؤنّث: [[ihre]].',
    ),
    WordOrderExercise(
      sentence: 'Sein Herz ist stark.',
      translation: 'قلبه قويّ.',
      topic: 'possessive',
      explanation: '[[das Herz]] محايد: [[sein]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ Ohr tut weh.]] (أذني)',
      answer: 'Mein',
      topic: 'possessive',
      explanation: '[[das Ohr]] محايد: [[mein]].',
    ),
  ],
  words: a1BodyWords,
);

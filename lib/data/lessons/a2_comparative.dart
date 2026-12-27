import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_comparative.dart';

const a2Comparative = Lesson(
  id: 'a2-13-comparative',
  levelCode: 'A2',
  title: 'صيغة المقارنة',
  titleGerman: 'Komparativ',
  sections: [
    ExplanationSection(
      title: '-er + als',
      body:
          'نزيد [[-er]] على الصفة، ونقارن بـ[[als]] (من):\n'
          '[[Berlin ist größer als Bonn.]] (برلين أكبر من بون)\n'
          '[[Das Dorf ist ruhiger als die Stadt.]]',
    ),
    ExplanationSection(
      title: 'Umlaut والشاذّة',
      body: 'كثير من الصفات القصيرة تأخذ [[Umlaut]]، وبعضها شاذّ:',
      phrases: [
        Phrase('alt → älter · jung → jünger', 'أكبر سنّاً · أصغر سنّاً'),
        Phrase('groß → größer · warm → wärmer', 'أكبر · أدفأ'),
        Phrase('gut → besser', 'أفضل'),
        Phrase('viel → mehr', 'أكثر'),
        Phrase('gern → lieber', 'أفضّل'),
        Phrase('hoch → höher', 'أعلى'),
      ],
    ),
    ExplanationSection(
      title: 'المساواة: so … wie',
      body:
          '[[Das Dorf ist so schön wie die Stadt.]] (القرية جميلة مثل المدينة)\n'
          'والنفي: [[nicht so … wie]]: [[Bonn ist nicht so groß wie Berlin.]]',
    ),
  ],
  examples: [
    Phrase(
      'In der Großstadt ist das Leben teurer als auf dem Land.',
      'في المدينة الكبيرة الحياة أغلى منها في الريف.',
    ),
    Phrase('Auf dem Land ist die Luft besser.', 'في الريف الهواء أفضل.'),
    Phrase('Meine Schwester ist älter als ich.', 'أختي أكبر منّي.'),
    Phrase(
      'Der Bus ist nicht so schnell wie die U-Bahn.',
      'الحافلة ليست بسرعة المترو.',
    ),
    Phrase(
      'Ich wohne lieber in einer Kleinstadt.',
      'أفضّل السكن في مدينة صغيرة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Stadt ist lauter ___ das Dorf.',
      translation: 'المدينة أكثر صخباً من القرية.',
      answer: 'als',
      distractors: ['wie', 'von'],
      explanation: 'في المقارنة بـ[[-er]]: [[als]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة المقارنة من [[gut]]؟',
      answer: 'besser',
      distractors: ['guter', 'güter'],
      optionsAreGerman: true,
      explanation: 'شاذّة: [[gut → besser]].',
    ),
    FillBlankExercise(
      sentence: 'Im Sommer ist es hier ___ als im Norden.',
      translation: 'في الصيف الجوّ هنا أدفأ منه في الشمال.',
      answer: 'wärmer',
      distractors: ['warmer', 'mehr warm'],
      explanation: '[[warm → wärmer]] بـ[[Umlaut]].',
    ),
    WordOrderExercise(
      sentence: 'Das Dorf ist so schön wie die Stadt.',
      translation: 'القرية جميلة مثل المدينة.',
      explanation: 'المساواة: [[so … wie]].',
    ),
    TypingExercise(
      prompt: 'اكتب صيغة المقارنة من [[viel]]',
      answer: 'mehr',
      explanation: 'شاذّة: [[viel → mehr]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mein Bruder ist zwei Jahre ___ als ich.',
      translation: 'أخي أكبر منّي بسنتين.',
      answer: 'älter',
      distractors: ['alter', 'mehr alt'],
      topic: 'comparative-forms',
    ),
    FillBlankExercise(
      sentence: 'Ich trinke ___ Tee als Kaffee.',
      translation: 'أفضّل الشاي على القهوة.',
      answer: 'lieber',
      distractors: ['gerner', 'mehr gern'],
      topic: 'comparative-forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Berg ist höher als der Turm.',
      distractors: [
        'Der Berg ist hocher als der Turm.',
        'Der Berg ist höher wie der Turm.',
      ],
      optionsAreGerman: true,
      topic: 'comparative-forms',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung ist so teuer ___ das Haus.',
      translation: 'الشقّة غالية مثل البيت.',
      answer: 'wie',
      distractors: ['als', 'so'],
      topic: 'als-wie',
    ),
    FillBlankExercise(
      sentence: 'Hamburg ist größer ___ Bremen.',
      translation: 'هامبورغ أكبر من بريمن.',
      answer: 'als',
      distractors: ['wie', 'so'],
      topic: 'als-wie',
    ),
  ],
  support: [
    // ── صيغ المقارنة ──
    FillBlankExercise(
      sentence: 'Die U-Bahn ist ___ als der Bus.',
      translation: 'المترو أسرع من الحافلة.',
      answer: 'schneller',
      distractors: ['schnellder', 'mehr schnell'],
      topic: 'comparative-forms',
      explanation:
          'للمقارنة نضيف [[-er]] إلى الصفة، ولا نستعمل [[mehr]]: [[schnell → '
          'schneller]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة المقارنة من [[groß]]؟',
      answer: 'größer',
      distractors: ['großer', 'grösser als'],
      optionsAreGerman: true,
      topic: 'comparative-forms',
      explanation: '[[groß → größer]] بـ[[Umlaut]].',
    ),
    FillBlankExercise(
      sentence: 'Auf dem Land sind die Mieten ___.',
      translation: 'في الريف الإيجارات أرخص.',
      answer: 'günstiger',
      distractors: ['günstigerer', 'mehr günstig'],
      topic: 'comparative-forms',
      explanation:
          'للمقارنة نضيف [[-er]] إلى الصفة، ولا نستعمل [[mehr]]: [[günstig → '
          'günstiger]].',
    ),
    TypingExercise(
      prompt: 'اكتب صيغة المقارنة من [[jung]]',
      answer: 'jünger',
      topic: 'comparative-forms',
      explanation:
          'كثير من الصفات القصيرة تأخذ Umlaut مع [[-er]]: [[jung → jünger]].',
    ),
    WordOrderExercise(
      sentence: 'In der Stadt gibt es mehr Verkehr.',
      translation: 'في المدينة حركة مرور أكثر.',
      topic: 'comparative-forms',
      explanation:
          'مقارنة شاذّة، لا تُبنى بـ[[-er]] من الكلمة نفسها: [[viel → mehr]].',
    ),
    FillBlankExercise(
      sentence: 'Heute ist das Wetter ___ als gestern.',
      translation: 'اليوم الطقس أفضل من أمس.',
      answer: 'besser',
      distractors: ['guter', 'güter'],
      topic: 'comparative-forms',
      explanation:
          'مقارنة شاذّة، لا تُبنى بـ[[-er]] من الكلمة نفسها: [[gut → '
          'besser]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة المقارنة من [[teuer]]؟',
      answer: 'teurer',
      distractors: ['teuerer', 'täurer'],
      optionsAreGerman: true,
      topic: 'comparative-forms',
      explanation: 'الصفة المنتهية بـ[[-er]] تحذف [[e]]: [[teurer]].',
    ),
    // ── als أم wie ──
    FillBlankExercise(
      sentence: 'Das Dorf ist nicht so laut ___ die Stadt.',
      translation: 'القرية ليست صاخبة مثل المدينة.',
      answer: 'wie',
      distractors: ['als', 'von'],
      topic: 'als-wie',
      explanation: '[[so … wie]] (ونفيها [[nicht so … wie]]).',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[als]]؟',
      answer: 'بعد صيغة المقارنة ([[-er]])',
      distractors: ['مع [[so]] للمساواة', 'مع الصفة العادية'],
      topic: 'als-wie',
      explanation:
          'مع الاختلاف وصيغة [[-er]] نقول [[als]]، ومع التساوي [[so … wie]]: '
          '[[größer als]]، و[[so groß wie]].',
    ),
    FillBlankExercise(
      sentence: 'Der Verkehr hier ist gefährlicher ___ im Dorf.',
      translation: 'المرور هنا أخطر منه في القرية.',
      answer: 'als',
      distractors: ['wie', 'so'],
      topic: 'als-wie',
      explanation: 'بعد [[-er]]: [[als]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Meine Wohnung ist so groß ___ deine.]]',
      answer: 'wie',
      topic: 'als-wie',
      explanation: 'المساواة: [[so … wie]].',
    ),
    WordOrderExercise(
      sentence: 'Die Luft ist hier besser als in der Stadt.',
      translation: 'الهواء هنا أفضل منه في المدينة.',
      topic: 'als-wie',
      explanation:
          'بعد صيغة المقارنة نقول [[als]]، لا [[wie]]: [[besser als]].',
    ),
    FillBlankExercise(
      sentence: 'Er ist genauso alt ___ ich.',
      translation: 'هو في نفس عمري.',
      answer: 'wie',
      distractors: ['als', 'von'],
      topic: 'als-wie',
      explanation:
          'عند التساوي نقول [[genauso]] + الصفة بلا [[-er]] + [[wie]]: '
          '[[genauso … wie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Kleinstadt ist ruhiger als die Großstadt.',
      distractors: [
        'Die Kleinstadt ist ruhiger wie die Großstadt.',
        'Die Kleinstadt ist so ruhiger als die Großstadt.',
      ],
      optionsAreGerman: true,
      topic: 'als-wie',
      explanation:
          'بعد صيغة المقارنة نقول [[als]]، لا [[wie]]: [[ruhiger als]].',
    ),
    FillBlankExercise(
      sentence: 'Berlin hat mehr Einwohner ___ Hamburg.',
      translation: 'في برلين سكّان أكثر من هامبورغ.',
      answer: 'als',
      distractors: ['wie', 'so'],
      topic: 'als-wie',
      explanation:
          'بعد صيغة المقارنة نقول [[als]]، لا [[wie]]: [[mehr … als]].',
    ),
  ],
  words: a2ComparativeWords,
);

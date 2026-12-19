import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_adjective_endings.dart';

const b1AdjectiveEndings = Lesson(
  id: 'b1-09-adjective-endings',
  levelCode: 'B1',
  title: 'الشخصية والطباع: نهايات الصفة كاملة',
  titleGerman: 'Adjektivdeklination: alle Kasus',
  sections: [
    ExplanationSection(
      title: 'بعد der / die / das',
      body:
          'نهايتان فقط: [[-e]] و[[-en]]. نستعمل [[-e]] في Nominativ '
          'المفرد، وفي Akkusativ للمؤنّث والمحايد. وفي كلّ ما عدا ذلك '
          '[[-en]]:',
      phrases: [
        Phrase('der nette Mann, die nette Frau, das nette Kind', 'Nominativ'),
        Phrase('den netten Mann', 'Akkusativ المذكّر'),
        Phrase('mit dem netten Mann, mit der netten Frau', 'Dativ'),
        Phrase(
          'des netten Mannes, der netten Frau, der netten Leute',
          'Genitiv',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بعد ein / kein / mein',
      body:
          'حين لا تُظهر [[ein]] جنس الاسم، تُظهره الصفة. وفي الحالات '
          'الأخرى [[-en]]:',
      phrases: [
        Phrase('ein netter Mann', 'المذكّر في Nominativ'),
        Phrase('ein nettes Kind', 'المحايد في Nominativ وAkkusativ'),
        Phrase('eine nette Frau', 'المؤنّث في Nominativ وAkkusativ'),
        Phrase(
          'mit einem netten Mann, eines netten Mannes',
          'مع رجل لطيف (Dativ) · رجل لطيف (Genitiv)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'بلا أداة',
      body:
          'تأخذ الصفة نهاية الأداة: [[frischer Kaffee]] (مثل [[der]])، '
          '[[kaltes Wasser]] (مثل [[das]])، [[mit großer Freude]] (مثل '
          '[[der]] في Dativ)، [[nette Leute]] (مثل [[die]]).\n'
          'استثناء: Genitiv المذكّر والمحايد يأخذ [[-en]]: [[trotz starken '
          'Regens]].',
    ),
    ExplanationSection(
      title: 'صفتان معاً',
      body:
          'الصفتان المتتاليتان تأخذان نفس النهاية: [[ein großer, '
          'geduldiger Lehrer]]، [[mit einer ruhigen, freundlichen Stimme]].',
    ),
  ],
  examples: [
    Phrase(
      'Mein neuer Chef ist ein ehrlicher Mensch.',
      'مديري الجديد إنسان صادق.',
    ),
    Phrase('Das ist das Büro des netten Kollegen.', 'هذا مكتب الزميل اللطيف.'),
    Phrase('Sie hat einen lustigen, klugen Bruder.', 'لها أخ مرح وذكي.'),
    Phrase(
      'Mit schlechter Laune lernt man nicht gut.',
      'لا يتعلّم الإنسان جيّداً وهو في مزاج سيّئ.',
    ),
    Phrase(
      'Wegen des schlechten Wetters blieben wir zu Hause.',
      'بقينا في البيت بسبب الطقس السيّئ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das ist die Tochter meines ___ Chefs.',
      translation: 'هذه ابنة مديري الجديد.',
      answer: 'neuen',
      distractors: ['neues', 'neuer'],
      explanation: 'في Genitiv بعد [[meines]] تأخذ الصفة دائماً [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Er ist ein ___ Mensch.',
      translation: 'هو إنسان هادئ.',
      answer: 'ruhiger',
      distractors: ['ruhige', 'ruhigen'],
      explanation:
          '[[ein]] لا تُظهر المذكّر، فتُظهره الصفة: [[ein ruhiger Mensch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe einen geduldigen Lehrer.',
      distractors: [
        'Ich habe einen geduldiger Lehrer.',
        'Ich habe einen geduldige Lehrer.',
      ],
      optionsAreGerman: true,
      explanation: 'المذكّر في Akkusativ: [[einen geduldigen Lehrer]].',
    ),
    WordOrderExercise(
      sentence: 'Die alte Frau hat ein gutes Herz.',
      translation: 'للمرأة العجوز قلب طيّب.',
      explanation:
          '[[die alte Frau]] بعد [[die]]: [[-e]]. و[[ein gutes Herz]] '
          'محايد: [[-es]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir sprechen mit den ___ Nachbarn.]] (nett)',
      answer: 'netten',
      explanation: 'الجمع في Dativ بعد [[den]]: [[-en]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Stimme der ___ Lehrerin ist leise.',
      translation: 'صوت المعلّمة الشابّة منخفض.',
      answer: 'jungen',
      distractors: ['junge', 'junger'],
      topic: 'definite',
    ),
    FillBlankExercise(
      sentence: 'Sie ist mit einem ___ Mann verheiratet.',
      translation: 'هي متزوّجة من رجل لطيف.',
      answer: 'freundlichen',
      distractors: ['freundlicher', 'freundliches'],
      topic: 'indefinite',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Das ist ein ___ Kind.]]',
      answer: 'fröhliches',
      distractors: ['fröhliche', 'fröhlicher'],
      optionsAreGerman: true,
      topic: 'indefinite',
    ),
    FillBlankExercise(
      sentence: 'Ich mag Menschen mit ___ Humor.',
      translation: 'أحبّ الناس أصحاب حسّ الفكاهة الجيّد.',
      answer: 'gutem',
      distractors: ['guten', 'guter'],
      topic: 'no-article',
    ),
    WordOrderExercise(
      sentence: 'Trotz des schlechten Wetters war er gut gelaunt.',
      translation: 'كان مزاجه جيّداً رغم الطقس السيّئ.',
      topic: 'definite',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Das Auto des ___ Nachbarn ist kaputt.',
      translation: 'سيّارة الجار العجوز معطّلة.',
      answer: 'alten',
      distractors: ['alte', 'alter'],
      topic: 'definite',
      explanation: 'بعد [[des]] تأخذ الصفة [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Der ___ Kollege hilft jedem.',
      translation: 'الزميل اللطيف يساعد الجميع.',
      answer: 'nette',
      distractors: ['netten', 'netter'],
      topic: 'definite',
      explanation: 'Nominativ بعد [[der]]: [[-e]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich mag die ___ Frau.]]',
      answer: 'ehrliche',
      distractors: ['ehrlichen', 'ehrlicher'],
      optionsAreGerman: true,
      topic: 'definite',
      explanation: 'المؤنّث في Akkusativ بعد [[die]]: [[-e]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie sitzt neben dem ___ Mann.]] (klein)',
      answer: 'kleinen',
      topic: 'definite',
      explanation: 'Dativ بعد [[dem]]: [[-en]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Ideen der jungen Leute sind gut.',
      distractors: [
        'Die Ideen der junge Leute sind gut.',
        'Die Ideen der junger Leute sind gut.',
      ],
      optionsAreGerman: true,
      topic: 'definite',
      explanation: 'الجمع في Genitiv بعد [[der]]: [[-en]].',
    ),
    FillBlankExercise(
      sentence: 'Er hat eine ___ Stimme.',
      translation: 'صوته جميل.',
      answer: 'schöne',
      distractors: ['schönen', 'schöner'],
      topic: 'indefinite',
      explanation: 'المؤنّث في Akkusativ بعد [[eine]]: [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist kein ___ Plan.',
      translation: 'هذه ليست خطّة جيّدة.',
      answer: 'guter',
      distractors: ['gute', 'gutes'],
      topic: 'indefinite',
      explanation: '[[der Plan]] مذكّر: [[kein guter Plan]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir haben einen ___ Hund.]] (groß)',
      answer: 'großen',
      topic: 'indefinite',
      explanation: 'المذكّر في Akkusativ: [[einen großen Hund]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[der Rat ___]]',
      answer: 'eines klugen Menschen',
      distractors: ['eines kluger Menschen', 'eines kluges Menschen'],
      optionsAreGerman: true,
      topic: 'indefinite',
      explanation: 'Genitiv بعد [[eines]]: دائماً [[-en]].',
    ),
    WordOrderExercise(
      sentence: 'Mein kleiner Bruder ist ein fauler Schüler.',
      translation: 'أخي الصغير تلميذ كسول.',
      topic: 'indefinite',
      explanation:
          '[[mein]] و[[ein]] لا تُظهران المذكّر، فتأخذ الصفتان [[-er]].',
    ),
    FillBlankExercise(
      sentence: '___ Leute sieht man gern.',
      translation: 'يحبّ الإنسان رؤية الناس اللطفاء.',
      answer: 'Nette',
      distractors: ['Netten', 'Netter'],
      topic: 'no-article',
      explanation: 'الجمع بلا أداة يأخذ نهاية [[die]]: [[-e]].',
    ),
    FillBlankExercise(
      sentence: 'Bei ___ Wetter sitzen wir im Garten.',
      translation: 'نجلس في الحديقة حين يكون الطقس جميلاً.',
      answer: 'schönem',
      distractors: ['schönes', 'schönen'],
      topic: 'no-article',
      explanation:
          '[[das Wetter]] في Dativ بلا أداة: نهاية [[dem]]، أي [[-em]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich trinke gern ___ Tee.]]',
      answer: 'heißen',
      distractors: ['heißer', 'heißes'],
      optionsAreGerman: true,
      topic: 'no-article',
      explanation:
          '[[der Tee]] في Akkusativ بلا أداة: نهاية [[den]]، أي [[-en]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er arbeitet mit ___ Geduld.]] (groß)',
      answer: 'großer',
      topic: 'no-article',
      explanation:
          '[[die Geduld]] في Dativ بلا أداة: نهاية [[der]]، أي [[-er]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تفعل الصفة إذا لم توجد أداة؟',
      answer: 'تأخذ نهاية الأداة',
      distractors: ['تأخذ دائماً [[-en]]', 'تبقى بلا نهاية'],
      topic: 'no-article',
      explanation:
          'مثل [[das Wasser → kaltes Wasser]]: النهاية [[-es]] من [[das]].',
    ),
  ],
  words: b1AdjectiveEndingsWords,
);

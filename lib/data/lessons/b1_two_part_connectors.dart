import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_two_part_connectors.dart';

const b1TwoPartConnectors = Lesson(
  id: 'b1-20-two-part-connectors',
  levelCode: 'B1',
  title: 'المسرح والفنون: الروابط الثنائية',
  titleGerman: 'Zweiteilige Konnektoren',
  sections: [
    ExplanationSection(
      title: 'الجمع بين شيئين',
      body:
          '[[Sie spielt sowohl Klavier als auch Geige.]]\n'
          '[[Das Stück ist nicht nur lustig, sondern auch klug.]]',
      phrases: [
        Phrase('sowohl … als auch', 'كلاهما (هذا وذاك أيضاً)'),
        Phrase('nicht nur …, sondern auch', 'ليس فقط … بل أيضاً'),
      ],
    ),
    ExplanationSection(
      title: 'النفي والاختيار',
      body:
          '[[Er mag weder Opern noch Ballett.]] بعد [[weder … noch]] لا '
          'نستعمل [[nicht]] أو [[kein]].\n'
          '[[Wir gehen entweder ins Theater oder ins Konzert.]]',
      phrases: [
        Phrase('weder … noch', 'لا هذا ولا ذاك'),
        Phrase('entweder … oder', 'إمّا هذا أو ذاك'),
      ],
    ),
    ExplanationSection(
      title: 'التعارض',
      body:
          '[[zwar …, aber]] (صحيح أنّ … لكن): نقبل نقطة، ثمّ نذكر ما '
          'يخالفها:\n'
          '[[Das Stück war zwar lang, aber spannend.]]',
    ),
    ExplanationSection(
      title: 'مع جملتين كاملتين',
      body:
          'إذا جاءت [[entweder]] أو [[zwar]] في أوّل الجملة، يأتي الفعل '
          'بعدها مباشرة: [[Zwar war es teuer, aber es hat sich gelohnt.]]\n'
          'وبعد [[noch]] يأتي الفعل مباشرة: [[Er hat weder angerufen, noch '
          'hat er geschrieben.]]\n'
          'أمّا [[oder]] و[[aber]] فلا تغيّران ترتيب الجملة.',
    ),
  ],
  examples: [
    Phrase(
      'Der Film ist sowohl traurig als auch lustig.',
      'الفيلم حزين ومضحك في آن واحد.',
    ),
    Phrase(
      'Ich habe weder Zeit noch Geld für die Oper.',
      'ليس عندي وقت ولا مال للأوبرا.',
    ),
    Phrase(
      'Entweder kommst du mit, oder du bleibst zu Hause.',
      'إمّا أن تأتي معنا أو تبقى في البيت.',
    ),
    Phrase(
      'Sie malt nicht nur Bilder, sondern schreibt auch Bücher.',
      'لا ترسم اللوحات فقط، بل تكتب الكتب أيضاً.',
    ),
    Phrase(
      'Die Karten sind zwar teuer, aber die Plätze sind sehr gut.',
      'صحيح أنّ التذاكر غالية، لكنّ الأماكن جيّدة جدّاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Er spricht weder Englisch ___ Französisch.',
      translation: 'لا يتكلّم الإنجليزية ولا الفرنسية.',
      answer: 'noch',
      distractors: ['oder', 'auch'],
      explanation:
          'الجزء الأول ينفي شيئاً، والجزء الثاني ينفي شيئاً آخر: [[weder … '
          'noch]]، ولا نضيف [[nicht]].',
    ),
    FillBlankExercise(
      sentence: 'Wir fahren ___ mit dem Bus oder mit dem Zug.',
      translation: 'نسافر إمّا بالحافلة أو بالقطار.',
      answer: 'entweder',
      distractors: ['weder', 'sowohl'],
      explanation: 'مع [[oder]] نستعمل [[entweder]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Lena mag sowohl Tee als auch Kaffee.',
      answer: 'Lena mag beides.',
      distractors: ['Lena mag nur Tee.', 'Lena mag nichts davon.'],
      optionsAreGerman: true,
      explanation: '[[sowohl … als auch]]: الاثنان معاً.',
    ),
    WordOrderExercise(
      sentence: 'Das Stück war nicht nur lang, sondern auch langweilig.',
      translation: 'لم تكن المسرحية طويلة فقط، بل كانت مملّة أيضاً.',
      explanation:
          '[[nicht nur]] قبل الصفة الأولى، و[[sondern auch]] بعد الفاصلة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Wohnung ist zwar klein, ___ schön.]]',
      answer: 'aber',
      explanation: '[[zwar … aber]]: نقبل نقطة ثمّ نذكر ما يخالفها.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Sie ist sowohl Malerin ___ auch Musikerin.',
      translation: 'هي رسّامة وموسيقية أيضاً.',
      answer: 'als',
      distractors: ['und', 'noch'],
      topic: 'both',
    ),
    FillBlankExercise(
      sentence: 'Ich esse ___ Fleisch noch Fisch.',
      translation: 'لا آكل اللحم ولا السمك.',
      answer: 'weder',
      distractors: ['entweder', 'sowohl'],
      topic: 'neither-either',
    ),
    FillBlankExercise(
      sentence: 'Das Museum ist ___ klein, aber sehr interessant.',
      translation: 'صحيح أنّ المتحف صغير، لكنّه مثير جدّاً للاهتمام.',
      answer: 'zwar',
      distractors: ['weder', 'entweder'],
      topic: 'zwar-aber',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er kann nicht nur singen, ___ tanzen.]]',
      answer: 'sondern auch',
      distractors: ['aber auch nicht', 'oder auch'],
      optionsAreGerman: true,
      topic: 'both',
    ),
    WordOrderExercise(
      sentence: 'Entweder gehen wir heute, oder wir gehen morgen.',
      translation: 'إمّا أن نذهب اليوم أو نذهب غداً.',
      topic: 'neither-either',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Das Buch gefällt ___ Kindern als auch Erwachsenen.',
      translation: 'يعجب الكتاب الأطفال والكبار معاً.',
      answer: 'sowohl',
      distractors: ['weder', 'entweder'],
      topic: 'both',
      explanation: 'مع [[als auch]] نستعمل [[sowohl]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعني «ليس فقط … بل أيضاً»؟',
      answer: 'Es ist nicht nur billig, sondern auch gut.',
      distractors: [
        'Es ist weder billig noch gut.',
        'Es ist zwar billig, aber nicht gut.',
      ],
      optionsAreGerman: true,
      topic: 'both',
      explanation:
          '[[nicht nur … sondern auch]]: الاثنان صحيحان، مع التشديد على '
          'الثاني.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie hat nicht nur Talent, ___ auch Geduld.]]',
      answer: 'sondern',
      topic: 'both',
      explanation:
          '«ليس فقط … بل أيضاً»: بعد [[nicht nur]] يأتي دائماً [[sondern '
          'auch]]: [[nicht nur …, sondern auch]].',
    ),
    FillBlankExercise(
      sentence: 'Er arbeitet nicht ___ am Tag, sondern auch in der Nacht.',
      translation: 'لا يعمل في النهار فقط، بل في الليل أيضاً.',
      answer: 'nur',
      distractors: ['weder', 'zwar'],
      topic: 'both',
      explanation:
          '«ليس فقط … بل أيضاً»: بعد [[nicht nur]] يأتي دائماً [[sondern '
          'auch]]: [[nicht nur … sondern auch]].',
    ),
    WordOrderExercise(
      sentence: 'Sie spricht sowohl Deutsch als auch Arabisch.',
      translation: 'تتكلّم الألمانية والعربية معاً.',
      topic: 'both',
      explanation: '[[sowohl]] قبل اللغة الأولى، و[[als auch]] قبل الثانية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Er hat weder Bruder noch Schwester.',
      answer: 'Er hat keine Geschwister.',
      distractors: ['Er hat viele Geschwister.', 'Er hat nur eine Schwester.'],
      optionsAreGerman: true,
      topic: 'neither-either',
      explanation: '[[weder … noch]]: لا هذا ولا ذاك.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich habe weder Hunger noch Durst.',
      distractors: [
        'Ich habe weder keinen Hunger noch Durst.',
        'Ich habe nicht weder Hunger noch Durst.',
      ],
      optionsAreGerman: true,
      topic: 'neither-either',
      explanation: 'النفي موجود في [[weder]]، فلا نضيف [[nicht]] أو [[kein]].',
    ),
    FillBlankExercise(
      sentence: 'Du kannst ___ anrufen oder eine E-Mail schreiben.',
      translation: 'يمكنك إمّا أن تتّصل أو تكتب رسالة إلكترونية.',
      answer: 'entweder',
      distractors: ['weder', 'zwar'],
      topic: 'neither-either',
      explanation: 'اختيار بين أمرين مع [[oder]]: [[entweder]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das ist weder gut ___ schlecht.]]',
      answer: 'noch',
      topic: 'neither-either',
      explanation:
          'الجزء الأول ينفي شيئاً، والجزء الثاني ينفي شيئاً آخر: [[weder … '
          'noch]]، ولا نضيف [[nicht]].',
    ),
    WordOrderExercise(
      sentence: 'Er trinkt weder Kaffee noch Tee.',
      translation: 'لا يشرب القهوة ولا الشاي.',
      topic: 'neither-either',
      explanation: '[[weder]] قبل الكلمة الأولى، و[[noch]] قبل الثانية.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يقول المتكلّم؟',
      german: 'Das Konzert war zwar kurz, aber wunderbar.',
      answer: 'أعجبه الحفل رغم أنّه قصير.',
      distractors: ['لم يعجبه الحفل لأنّه قصير.', 'كان الحفل طويلاً ورائعاً.'],
      topic: 'zwar-aber',
      explanation: 'الرأي المهمّ يأتي بعد [[aber]].',
    ),
    FillBlankExercise(
      sentence: 'Er ist zwar jung, ___ er hat viel Erfahrung.',
      translation: 'صحيح أنّه شابّ، لكنّ خبرته كبيرة.',
      answer: 'aber',
      distractors: ['oder', 'noch'],
      topic: 'zwar-aber',
      explanation: '[[zwar]] تأتي معها [[aber]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich bin ___ müde, aber ich komme mit.]] (صحيح أنّ)',
      answer: 'zwar',
      topic: 'zwar-aber',
      explanation: 'صحيح أنّ … لكن: [[zwar … aber]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Zwar regnet es, aber wir gehen spazieren.',
      distractors: [
        'Zwar es regnet, aber wir gehen spazieren.',
        'Zwar regnet es, aber gehen wir spazieren.',
      ],
      optionsAreGerman: true,
      topic: 'zwar-aber',
      explanation:
          '[[zwar]] في الأوّل ثمّ الفعل، وبعد [[aber]] الترتيب العادي.',
    ),
    WordOrderExercise(
      sentence: 'Der Weg ist zwar lang, aber sehr schön.',
      translation: 'صحيح أنّ الطريق طويل، لكنّه جميل جدّاً.',
      topic: 'zwar-aber',
      explanation: '[[zwar]] قبل الصفة الأولى، و[[aber]] بعد الفاصلة.',
    ),
  ],
  words: b1TwoPartConnectorsWords,
);

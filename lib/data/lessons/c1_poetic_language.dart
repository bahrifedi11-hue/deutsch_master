import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_poetic_language.dart';

const c1PoeticLanguage = Lesson(
  id: 'c1-42-poetic-language',
  levelCode: 'C1',
  title: 'لغة الشعر',
  titleGerman: 'Sprache der Lyrik',
  sections: [
    ExplanationSection(
      title: 'ترتيب حرّ',
      body: 'الشاعر يغيّر مكان الكلمات، ويضع Genitiv قبل الاسم بلا أداة بعده:',
      phrases: [
        Phrase('des Lebens Lauf = der Lauf des Lebens', 'مجرى الحياة'),
        Phrase(
          'Still ruht der See. = Der See ruht still.',
          'ساكنة ترقد البحيرة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الصوت',
      body:
          '[[der Reim]]: نهايات متشابهة ([[Nacht – Pracht]]). [[die '
          'Alliteration]]: بدايات متشابهة ([[Wind und Wetter]]). والإيقاع '
          'يأتي من المقاطع القويّة والضعيفة:',
      phrases: [
        Phrase('Wie leise liegt das Land im Licht!', 'ما أهدأ الأرض في النور!'),
      ],
    ),
    ExplanationSection(
      title: 'كلمات قديمة',
      body:
          '[[ward = wurde]] · [[gen Süden = nach Süden]] · [[das Antlitz = '
          'das Gesicht]] · [[das Haupt = der Kopf]]:',
      phrases: [
        Phrase(
          'Es ward Abend, und sie zogen gen Süden.',
          'حلّ المساء، ومضوا نحو الجنوب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كيف نقرأ قصيدة؟',
      body:
          'نقرأ بصوت عالٍ، ثم نعيد الجملة إلى ترتيبها العادي، ثم نسأل عن '
          'الصور والشعور:',
      phrases: [
        Phrase(
          'Dunkel war der Wald. → Der Wald war dunkel.',
          'مظلمة كانت الغابة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Des Tages Licht erlischt im Tal.', 'ينطفئ ضوء النهار في الوادي.'),
    Phrase(
      'Der Mond steht still, die Welt wird weit.',
      'القمر ساكن والعالم يتّسع.',
    ),
    Phrase('Kalt und klar kam der Morgen.', 'بارداً صافياً جاء الصباح.'),
    Phrase(
      'Sein Haupt war grau, sein Herz noch jung.',
      'كان رأسه أشيب وقلبه ما زال شابّاً.',
    ),
    Phrase(
      'Wind und Wellen weben ein Lied.',
      'تنسج الريح والأمواج أغنية. (تكرار الصوت [[W]])',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما الترتيب العادي؟',
      german: 'der Sonne Glanz',
      answer: 'der Glanz der Sonne',
      distractors: ['die Sonne des Glanzes', 'der Glanz die Sonne'],
      optionsAreGerman: true,
      explanation: 'Genitiv في الشعر قد يسبق الاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تتّفق في القافية مع [[Haus]]؟',
      answer: 'Maus',
      distractors: ['Hof', 'Hase'],
      optionsAreGerman: true,
      explanation: 'النهاية نفسها: [[-aus]].',
    ),
    FillBlankExercise(
      sentence: 'Es ___ dunkel, und die Vögel schwiegen. (alte Form)',
      translation: 'حلّ الظلام وسكتت الطيور. (صيغة قديمة)',
      answer: 'ward',
      distractors: ['ist', 'war gewesen'],
      explanation: '[[ward]] صيغة قديمة من [[wurde]].',
    ),
    WordOrderExercise(
      sentence: 'Still und dunkel lag der See.',
      translation: 'ساكنة مظلمة كانت البحيرة.',
      explanation: 'الصفتان في المكان الأول، ثم الفعل.',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة الحديثة: [[Antlitz = ___]]',
      answer: 'Gesicht',
      explanation: '[[das Antlitz]] كلمة شعرية قديمة للوجه.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما الترتيب العادي؟',
      german: 'des Waldes Stille',
      answer: 'die Stille des Waldes',
      distractors: ['der Wald der Stille', 'der stille Wald ist'],
      optionsAreGerman: true,
      topic: 'order',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأداة الصوتية هنا؟',
      german: 'Milch macht müde Männer munter.',
      answer: 'Alliteration',
      distractors: ['Reim', 'kein Klangmittel'],
      optionsAreGerman: true,
      topic: 'sound',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الكلمة؟',
      german: 'Sie ritten gen Osten.',
      answer: 'نحو',
      distractors: ['ضدّ', 'بعيداً عن'],
      topic: 'old',
    ),
    WordOrderExercise(
      sentence: 'Dunkel wurde es auf dem Meer.',
      translation: 'حلّ الظلام على البحر.',
      topic: 'order',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفعل أولاً بجملة شعرية صعبة الترتيب؟',
      answer: 'نعيدها إلى الترتيب العادي',
      distractors: ['نترجم كل كلمة وحدها', 'نتركها ونقرأ العنوان فقط'],
      topic: 'read',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما الترتيب العادي؟',
      german: 'Leise fällt der Schnee.',
      answer: 'Der Schnee fällt leise.',
      distractors: ['Der Schnee leise fällt.', 'Fällt leise der Schnee?'],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'الفاعل أولاً ثم الفعل ثم الظرف.',
    ),
    FillBlankExercise(
      sentence: 'Des ___ Wind weht kalt. (der Herbst)',
      translation: 'ريح الخريف تهبّ باردة.',
      answer: 'Herbstes',
      distractors: ['Herbst', 'Herbste'],
      topic: 'order',
      explanation: 'Genitiv مذكّر: [[des Herbstes]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا يغيّر الشاعر ترتيب الكلمات؟',
      answer: 'للإيقاع والتأكيد',
      distractors: ['لأنّه لا يعرف القواعد', 'ليقصّر النصّ'],
      topic: 'order',
      explanation: 'الترتيب يخدم الصوت والمعنى.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تتّفق في القافية مع [[Nacht]]؟',
      answer: 'Macht',
      distractors: ['Nase', 'Mond'],
      optionsAreGerman: true,
      topic: 'sound',
      explanation: 'النهاية نفسها: [[-acht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عبارة فيها [[Alliteration]]؟',
      answer: 'Haus und Hof',
      distractors: ['Tag und Nacht', 'Land und Meer'],
      optionsAreGerman: true,
      topic: 'sound',
      explanation: 'البداية نفسها: [[H – H]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة فيها قافية مع [[Rose]]: [[Ich schenke dir die rote '
          'Rose / und finde Geld in meiner ___.]] (بنطال)',
      answer: 'Hose',
      topic: 'sound',
      explanation: 'المعنى نفسه: [[Rose – Hose]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الكلمة؟',
      german: 'Er senkte das Haupt.',
      answer: 'الرأس',
      distractors: ['اليد', 'السيف'],
      topic: 'old',
      explanation: '[[das Haupt]] كلمة قديمة للرأس.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الصيغة الحديثة؟',
      german: 'Es ward Licht.',
      answer: 'Es wurde Licht.',
      distractors: ['Es war kein Licht.', 'Es wird Licht.'],
      optionsAreGerman: true,
      topic: 'old',
      explanation: 'المعنى نفسه: [[ward]] = [[wurde]].',
    ),
    FillBlankExercise(
      sentence: 'Die Schiffe fuhren ___ Norden. (alte Form)',
      translation: 'أبحرت السفن نحو الشمال. (كلمة قديمة)',
      answer: 'gen',
      distractors: ['zu', 'bei'],
      topic: 'old',
      explanation: '[[gen]] = [[nach]] مع الجهات.',
    ),
    TypingExercise(
      prompt: 'اكتب الكلمة الحديثة: [[das Haupt = der ___]]',
      answer: 'Kopf',
      topic: 'old',
      explanation: '[[Haupt]] بقيت في كلمات مثل [[Hauptstadt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كم مرّة نقرأ القصيدة قبل التحليل؟',
      answer: 'أكثر من مرّة وبصوت عالٍ',
      distractors: ['لا نقرؤها', 'مرّة واحدة بسرعة'],
      topic: 'read',
      explanation: 'الصوت جزء من المعنى.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نعيد الجملة الشعرية إلى ترتيبها العادي؟',
      answer: 'لنجد الفاعل والفعل بسهولة',
      distractors: ['لتصير القصيدة أجمل', 'لأنّ الشاعر أخطأ'],
      topic: 'read',
      explanation: 'بعد ذلك نرجع إلى الترتيب الأصلي ونسأل عن أثره.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يناسب قصيدة؟',
      answer: 'Welche Gefühle weckt das Bild?',
      distractors: ['Was kostet das Gedicht?', 'Wie alt ist das Papier?'],
      optionsAreGerman: true,
      topic: 'read',
      explanation: 'نسأل عن الصور والشعور.',
    ),
    WordOrderExercise(
      sentence: 'Klar und kalt kam die Nacht.',
      translation: 'صافية باردة جاءت الليلة.',
      topic: 'order',
      explanation: 'الصفتان أولاً، ثم الفعل، ثم الفاعل.',
    ),
    WordOrderExercise(
      sentence: 'Lies das Gedicht zuerst laut vor!',
      translation: 'اقرأ القصيدة أولاً بصوت عالٍ!',
      topic: 'read',
      explanation: '[[vorlesen]] منفصل: [[vor]] في الآخر.',
    ),
  ],
  words: c1PoeticLanguageWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_verb_prefix_nuance.dart';

const c1VerbPrefixNuance = Lesson(
  id: 'c1-23-verb-prefix-nuance',
  levelCode: 'C1',
  title: 'معاني البادئات: auf- و ab- و hin- و her-',
  titleGerman: 'Präfixe und Bedeutungsnuancen',
  sections: [
    ExplanationSection(
      title: 'auf-',
      body:
          'ثلاثة معانٍ: فتح ([[aufmachen]])، إكمال ([[aufessen]])، بداية '
          'مفاجئة ([[aufblühen, aufschreien]]):',
      phrases: [
        Phrase(
          'Seit dem Umzug blüht sie richtig auf.',
          'منذ الانتقال ازدهرت حقّاً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ab- و an-',
      body:
          '[[ab-]]: ابتعاد أو نقصان ([[abklingen, abstumpfen]]). [[an-]]: '
          'بداية قصيرة أو جزء ([[anbraten, anlesen]]):',
      phrases: [Phrase('Das Fieber klingt langsam ab.', 'تخفّ الحمّى ببطء.')],
    ),
    ExplanationSection(
      title: 'hin- و her- بالمعنى المجازي',
      body:
          '[[hinnehmen]] يتقبّل بلا اعتراض · [[hervorrufen]] يسبّب · '
          '[[herausfinden]] يكتشف · [[herausragen]] يبرز · [[hervorheben]] '
          'يُبرز:',
      phrases: [
        Phrase(
          'Diese Ungerechtigkeit nehme ich nicht hin.',
          'لا أتقبّل هذا الظلم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أجزاء أخرى',
      body:
          '[[zurecht-]]: [[zurechtkommen]] يتدبّر أمره · [[bloß-]]: '
          '[[bloßstellen]] يُحرج · [[entlang-]]: [[entlanggehen]] يمشي '
          'بمحاذاة:',
      phrases: [Phrase('Kommst du allein zurecht?', 'هل تتدبّر أمرك وحدك؟')],
    ),
  ],
  examples: [
    Phrase('Der Lärm rief Kopfschmerzen hervor.', 'سبّب الضجيج صداعاً.'),
    Phrase(
      'Er hob die Leistung der jungen Kollegen hervor.',
      'أبرز أداء الزملاء الشباب.',
    ),
    Phrase(
      'Wer jeden Tag Gewalt sieht, stumpft ab.',
      'من يرى العنف كل يوم يتبلّد إحساسه.',
    ),
    Phrase('Iss bitte deinen Teller auf!', 'أكمل صحنك من فضلك!'),
    Phrase(
      'Aus dem schüchternen Kind ist eine Sängerin herangereift.',
      'من الطفلة الخجولة نضجت مغنّية.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Schmerzen klingen langsam ___.',
      translation: 'تخفّ الآلام ببطء.',
      answer: 'ab',
      distractors: ['auf', 'hin'],
      explanation: 'نقصان تدريجي: [[abklingen]].',
    ),
    FillBlankExercise(
      sentence: 'Seine Worte riefen großen Ärger ___.',
      translation: 'سبّب كلامه غضباً كبيراً.',
      answer: 'hervor',
      distractors: ['hinaus', 'zurecht'],
      explanation: '[[hervorrufen]] = يسبّب.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[auf-]] هنا؟',
      german: 'Trink deinen Saft aus und iss alles auf!',
      answer: 'إكمال حتى النهاية',
      distractors: ['فتح', 'ابتعاد'],
      explanation: '[[aufessen]] = يأكل كل شيء.',
    ),
    WordOrderExercise(
      sentence: 'Diese Lüge nehme ich nicht hin.',
      translation: 'لا أتقبّل هذه الكذبة.',
      explanation: '[[hinnehmen]] منفصل: [[hin]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالجزء المنفصل: [[In der neuen Stadt kommt er gut ___.]] '
          '(يتدبّر أمره)',
      answer: 'zurecht',
      explanation: '[[zurechtkommen]] = يتدبّر أمره.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Im Frühling blühen die Rosen ___.',
      translation: 'في الربيع تتفتّح الورود.',
      answer: 'auf',
      distractors: ['ab', 'hin'],
      topic: 'auf',
    ),
    FillBlankExercise(
      sentence: 'Nach einer Woche klang die Entzündung ___.',
      translation: 'بعد أسبوع خفّ الالتهاب.',
      answer: 'ab',
      distractors: ['auf', 'hervor'],
      topic: 'ab',
    ),
    FillBlankExercise(
      sentence: 'Er nahm die Kritik schweigend ___.',
      translation: 'تقبّل النقد صامتاً.',
      answer: 'hin',
      distractors: ['her', 'auf'],
      topic: 'hinher',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يعني [[jemanden bloßstellen]]؟',
      answer: 'يُحرج شخصاً أمام الناس',
      distractors: ['يساعد شخصاً', 'يقدّم شخصاً لغيره'],
      topic: 'other',
    ),
    WordOrderExercise(
      sentence: 'Der Redner hob zwei Punkte besonders hervor.',
      translation: 'أبرز الخطيب نقطتين خاصّة.',
      topic: 'hinher',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[auf-]] هنا؟',
      german: 'Er schrie plötzlich auf.',
      answer: 'بداية مفاجئة',
      distractors: ['إكمال', 'ابتعاد'],
      topic: 'auf',
      explanation: '[[aufschreien]] = يصرخ فجأة.',
    ),
    FillBlankExercise(
      sentence: 'Mach bitte das Fenster ___, es ist heiß!',
      translation: 'افتح النافذة من فضلك، الجوّ حارّ!',
      answer: 'auf',
      distractors: ['ab', 'hin'],
      topic: 'auf',
      explanation: 'الفتح: [[aufmachen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[aufblühen]]: [[Seit der Hochzeit ist '
          'sie ___.]]',
      answer: 'aufgeblüht',
      topic: 'auf',
      explanation: '[[ge]] بين البادئة والفعل: [[auf-ge-blüht]].',
    ),
    FillBlankExercise(
      sentence: 'Wer zu viele schlimme Bilder sieht, stumpft ___.',
      translation: 'من يرى صوراً فظيعة كثيرة يتبلّد إحساسه.',
      answer: 'ab',
      distractors: ['auf', 'hervor'],
      topic: 'ab',
      explanation: 'نقصان الإحساس: [[abstumpfen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما المعنى المشترك؟',
      german: 'abklingen, abnehmen, abkühlen',
      answer: 'نقصان',
      distractors: ['زيادة', 'بداية'],
      topic: 'ab',
      explanation: '[[ab-]] هنا: شيء يقلّ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا تعني [[an-]] هنا؟',
      german: 'das Fleisch kurz anbraten',
      answer: 'بداية قصيرة فقط',
      distractors: ['حتى النهاية', 'من جديد'],
      topic: 'ab',
      explanation: '[[anbraten]] = يقلي قليلاً في البداية.',
    ),
    WordOrderExercise(
      sentence: 'Der Sturm klang erst am Morgen ab.',
      translation: 'لم تهدأ العاصفة إلا في الصباح.',
      topic: 'ab',
      explanation: '[[abklingen, klang ab]]: البادئة في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Medikament kann Übelkeit ___.',
      translation: 'قد يسبّب الدواء غثياناً.',
      answer: 'hervorrufen',
      distractors: ['hinnehmen', 'herausragen'],
      topic: 'hinher',
      explanation: '[[hervorrufen]] = يسبّب.',
    ),
    FillBlankExercise(
      sentence: 'Endlich hat sie den Grund ___gefunden.',
      translation: 'اكتشفت السبب أخيراً.',
      answer: 'heraus',
      distractors: ['hinein', 'herunter'],
      topic: 'hinher',
      explanation: '[[herausfinden]] = يكتشف.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sein Talent ragt heraus.',
      answer: 'موهبته أبرز من غيرها',
      distractors: ['موهبته عادية', 'موهبته مخفيّة'],
      topic: 'hinher',
      explanation: '[[herausragen]] = يبرز فوق غيره.',
    ),
    TypingExercise(
      prompt: 'أكمل بالجزء المنفصل: [[Der Lehrer hob ihren Fleiß ___.]] (أبرز)',
      answer: 'hervor',
      topic: 'hinher',
      explanation: 'المعنى نفسه: [[hervorheben, hob hervor]].',
    ),
    FillBlankExercise(
      sentence: 'Ohne Karte kommen wir hier nicht ___.',
      translation: 'بلا خريطة لا نتدبّر أمرنا هنا.',
      answer: 'zurecht',
      distractors: ['entlang', 'hin'],
      topic: 'other',
      explanation: '[[zurechtkommen]] = يتدبّر أمره.',
    ),
    FillBlankExercise(
      sentence: 'Wir gingen am Ufer ___.',
      translation: 'مشينا على امتداد الضفّة.',
      answer: 'entlang',
      distractors: ['zurecht', 'bloß'],
      topic: 'other',
      explanation: '[[entlanggehen]] = يمشي بمحاذاة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالجزء المنفصل: [[Der Chef stellte ihn vor allen ___.]] '
          '(أحرجه)',
      answer: 'bloß',
      topic: 'other',
      explanation: '[[bloßstellen]] = يُحرج أمام الناس.',
    ),
    WordOrderExercise(
      sentence: 'Kommst du mit dem Gerät zurecht?',
      translation: 'هل تعرف كيف تستعمل الجهاز؟',
      topic: 'other',
      explanation: 'المعنى نفسه: [[zurechtkommen mit]] + Dativ.',
    ),
  ],
  words: c1VerbPrefixNuanceWords,
);

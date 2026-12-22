import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_nominal_conditional.dart';

const b2NominalConditional = Lesson(
  id: 'b2-23-nominal-conditional',
  levelCode: 'B2',
  title: 'الشرط والتعارض بالاسم: bei و ohne و trotz',
  titleGerman: 'Nominalisierung: Bedingung',
  sections: [
    ExplanationSection(
      title: 'الشرط: bei و ohne',
      body: '[[wenn → bei]] مع Dativ، و[[wenn … nicht → ohne]] مع Akkusativ:',
      phrases: [
        Phrase(
          'Wenn es regnet, bleiben wir hier. → Bei Regen bleiben wir hier.',
          'إذا نزل المطر نبقى هنا. ← عند المطر نبقى هنا.',
        ),
        Phrase(
          'Wenn man keinen Ausweis hat, kommt man nicht hinein. → Ohne '
              'Ausweis kommt man nicht hinein.',
          'إذا لم تكن عندك هويّة لا تدخل. ← بلا هويّة لا تدخل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'التعارض: trotz و ungeachtet',
      body:
          '[[obwohl → trotz / ungeachtet]] مع Genitiv. [[ungeachtet]] '
          'رسمية جداً:',
      phrases: [
        Phrase(
          'Obwohl es kalt war, ging er schwimmen. → Trotz der Kälte ging '
              'er schwimmen.',
          'رغم أنّ الجوّ كان بارداً ذهب للسباحة. ← رغم البرد ذهب للسباحة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الهدف: zu و zwecks',
      body:
          '[[damit / um … zu → zu]] مع Dativ، و[[zwecks]] مع Genitiv (لغة '
          'الإدارات):',
      phrases: [
        Phrase(
          'Er braucht Ruhe, um sich zu erholen. → Er braucht Ruhe zur '
              'Erholung.',
          'يحتاج إلى الهدوء كي يستريح. ← يحتاج إلى الهدوء للاستراحة.',
        ),
        Phrase(
          'Zwecks Verlängerung des Visums brauchen wir Ihren Pass.',
          'نحتاج إلى جواز سفرك لتمديد التأشيرة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'جدول التحويل',
      body:
          '[[wenn → bei]] · [[wenn … nicht → ohne]]\n'
          '[[obwohl → trotz / ungeachtet]]\n'
          '[[um … zu / damit → zu / zwecks]]',
      phrases: [
        Phrase(
          'Bei guten Noten bekommt man ein Stipendium.',
          'عند الحصول على درجات جيّدة يحصل المرء على منحة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Bei Fragen wenden Sie sich an das Büro der Fakultät.',
      'عند وجود أسئلة توجّهوا إلى مكتب الكلّية.',
    ),
    Phrase(
      'Ohne die Hilfe des Professors hätte ich es nicht geschafft.',
      'لولا مساعدة الأستاذ لما نجحت في ذلك.',
    ),
    Phrase(
      'Trotz ihrer Krankheit schrieb sie die Abschlussarbeit.',
      'كتبت بحث التخرّج رغم مرضها.',
    ),
    Phrase(
      'Ungeachtet der hohen Gebühren studieren viele hier.',
      'يدرس كثيرون هنا رغم الرسوم العالية.',
    ),
    Phrase(
      'Zum Lernen geht sie in die Bibliothek.',
      'تذهب إلى المكتبة للدراسة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wenn man Probleme hat, … → ___ Problemen hilft das Institut.',
      translation: 'عند وجود مشاكل يساعد المعهد.',
      answer: 'Bei',
      distractors: ['Trotz', 'Ohne'],
      explanation: '[[wenn → bei]] مع Dativ: [[bei Problemen]].',
    ),
    FillBlankExercise(
      sentence: 'Obwohl er müde war, … → Trotz ___ lernte er weiter.',
      translation: 'واصل الدراسة رغم تعبه.',
      answer: 'seiner Müdigkeit',
      distractors: ['seine Müdigkeit', 'er müde war'],
      explanation: '[[trotz]] مع Genitiv: [[seiner Müdigkeit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'wenn man keine Erfahrung hat',
      answer: 'ohne Erfahrung',
      distractors: ['trotz Erfahrung', 'bei Erfahrung'],
      optionsAreGerman: true,
      explanation: '[[wenn … nicht / kein]] تصير [[ohne]].',
    ),
    WordOrderExercise(
      sentence: 'Trotz des Regens spielten die Kinder draußen.',
      translation: 'لعب الأطفال في الخارج رغم المطر.',
      explanation: '[[trotz]] + Genitiv في المكان الأول، ثم الفعل مباشرة.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Um zu schlafen, braucht er Ruhe. → ___ '
          'Schlafen braucht er Ruhe.]]',
      answer: 'Zum',
      explanation: 'الهدف باسم: [[zu dem = zum]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Wenn das Wetter schön ist, … → ___ schönem Wetter essen wir im '
          'Garten.',
      translation: 'عندما يكون الطقس جميلاً نأكل في الحديقة.',
      answer: 'Bei',
      distractors: ['Ohne', 'Trotz'],
      topic: 'condition',
    ),
    FillBlankExercise(
      sentence:
          'Obwohl es viele Fehler gab, … → ___ der vielen Fehler bestand '
          'sie die Prüfung.',
      translation: 'نجحت في الامتحان رغم الأخطاء الكثيرة.',
      answer: 'Trotz',
      distractors: ['Wegen', 'Bei'],
      topic: 'concession',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'wenn man kein Visum hat',
      answer: 'ohne Visum',
      distractors: ['bei Visum', 'trotz Visum'],
      optionsAreGerman: true,
      topic: 'condition',
    ),
    FillBlankExercise(
      sentence: '___ Verbesserung der Noten macht er einen Kurs.',
      translation: 'يأخذ دورة لتحسين درجاته.',
      answer: 'Zur',
      distractors: ['Zum', 'Um'],
      topic: 'purpose',
    ),
    WordOrderExercise(
      sentence: 'Ungeachtet der Kritik blieb sie ruhig.',
      translation: 'بقيت هادئة رغم النقد.',
      topic: 'concession',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wenn Gefahr besteht, … → ___ Gefahr rufen Sie die Polizei!',
      translation: 'اتّصلوا بالشرطة عند الخطر!',
      answer: 'Bei',
      distractors: ['Trotz', 'Zur'],
      topic: 'condition',
      explanation: '[[wenn → bei]] مع Dativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Wenn du mir nicht hilfst, schaffe ich es '
          'nicht. → ___ deine Hilfe schaffe ich es nicht.]]',
      answer: 'Ohne',
      topic: 'condition',
      explanation: '[[wenn … nicht → ohne]] مع Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'wenn es schneit',
      answer: 'bei Schnee',
      distractors: ['trotz Schnee', 'ohne Schnee'],
      optionsAreGerman: true,
      topic: 'condition',
      explanation: 'الشرط الموجب: [[bei]].',
    ),
    WordOrderExercise(
      sentence: 'Ohne Anmeldung bekommt man keinen Platz.',
      translation: 'بلا تسجيل لا يحصل المرء على مكان.',
      topic: 'condition',
      explanation: '[[ohne Anmeldung]] أولاً، ثم الفعل.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة:',
      german: 'bei Krankheit',
      answer: 'wenn man krank ist',
      distractors: ['obwohl man krank ist', 'damit man krank ist'],
      optionsAreGerman: true,
      topic: 'condition',
      explanation: 'التحويل: [[bei → wenn]].',
    ),
    FillBlankExercise(
      sentence: '___ seines Alters läuft er jeden Tag.',
      translation: 'يجري كل يوم رغم سنّه.',
      answer: 'Trotz',
      distractors: ['Wegen', 'Zwecks'],
      topic: 'concession',
      explanation: 'المعنى تعارض: [[trotz]] مع Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأكثر رسمية؟',
      answer: 'ungeachtet der Kosten',
      distractors: ['obwohl es teuer ist', 'auch wenn es teuer ist'],
      optionsAreGerman: true,
      topic: 'concession',
      explanation: '[[ungeachtet]] + Genitiv من لغة النصوص الرسمية.',
    ),
    FillBlankExercise(
      sentence: 'Trotz ___ Wetters fuhren wir ans Meer.',
      translation: 'ذهبنا إلى البحر رغم الطقس السيّئ.',
      answer: 'des schlechten',
      distractors: ['dem schlechtes', 'das schlechte'],
      topic: 'concession',
      explanation: '[[das Wetter]] في Genitiv: [[des schlechten Wetters]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة:',
      german: 'trotz seiner Angst',
      answer: 'obwohl er Angst hatte',
      distractors: ['weil er Angst hatte', 'wenn er Angst hatte'],
      optionsAreGerman: true,
      topic: 'concession',
      explanation: 'التحويل: [[trotz → obwohl]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Obwohl es laut war, schlief er. → ___ des Lärms '
          'schlief er.]]',
      answer: 'Trotz',
      topic: 'concession',
      explanation: 'التعارض مع اسم في Genitiv: [[trotz]].',
    ),
    FillBlankExercise(
      sentence: 'Er kam ___ Besprechung des Projekts.',
      translation: 'جاء لمناقشة المشروع.',
      answer: 'zur',
      distractors: ['zum', 'um'],
      topic: 'purpose',
      explanation: 'الهدف: [[zu der = zur]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[zwecks]]؟',
      german: 'zwecks Anmeldung',
      answer: 'für den Zweck der Anmeldung',
      distractors: ['nach der Anmeldung', 'trotz der Anmeldung'],
      optionsAreGerman: true,
      topic: 'purpose',
      explanation: '[[zwecks]] = لغرض. تُستعمل في لغة الإدارات.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'um sich zu erholen',
      answer: 'zur Erholung',
      distractors: ['trotz der Erholung', 'ohne Erholung'],
      optionsAreGerman: true,
      topic: 'purpose',
      explanation: '[[um … zu → zu]] مع Dativ: [[zur Erholung]].',
    ),
    WordOrderExercise(
      sentence: 'Zur Vorbereitung liest sie alte Prüfungen.',
      translation: 'تقرأ امتحانات قديمة للتحضير.',
      topic: 'purpose',
      explanation: 'الهدف [[zur Vorbereitung]] أولاً، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Er fährt nach Bonn, um zu arbeiten. → Er '
          'fährt ___ Arbeiten nach Bonn.]]',
      answer: 'zum',
      topic: 'purpose',
      explanation: 'المصدر صار اسماً محايداً: [[zum Arbeiten]].',
    ),
  ],
  words: b2NominalConditionalWords,
);

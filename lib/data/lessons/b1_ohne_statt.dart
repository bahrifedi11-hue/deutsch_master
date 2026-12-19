import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_ohne_statt.dart';

const b1OhneStatt = Lesson(
  id: 'b1-18-ohne-statt',
  levelCode: 'B1',
  title: 'تسوّق بذكاء: ohne … zu و statt … zu',
  titleGerman: 'Infinitivsätze mit ohne und statt',
  sections: [
    ExplanationSection(
      title: 'ohne … zu: من دون أن',
      body:
          'نذكر شيئاً كان متوقَّعاً ولم يحدث. الفاعل نفسه في الجزأين:\n'
          'لا نستعمل [[nicht]] مع [[ohne]]: النفي موجود في الكلمة نفسها.',
      phrases: [
        Phrase(
          'Er kaufte das Handy, ohne die Bewertungen zu lesen.',
          'اشترى الهاتف من دون أن يقرأ التقييمات.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'statt … zu: بدلاً من أن',
      body:
          'نفعل شيئاً مكان شيء آخر:\n'
          'يمكن أيضاً قول [[anstatt … zu]] بنفس المعنى.',
      phrases: [
        Phrase(
          'Statt das Gerät zu reparieren, kaufte sie ein neues.',
          'بدلاً من أن تصلح الجهاز اشترت جهازاً جديداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'فاعل مختلف: ohne dass',
      body: 'إذا اختلف الفاعل نستعمل [[ohne dass]] والفعل المصرَّف في الآخر:',
      phrases: [
        Phrase(
          'Er ging, ohne dass wir es merkten.',
          'ذهب من دون أن نلاحظ ذلك.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'يمكن أن نبدأ بهذا الجزء. عندها يأتي فعل الجملة الرئيسية بعد '
          'الفاصلة مباشرة: [[Ohne zu fragen, nahm er das Geld.]]',
    ),
  ],
  examples: [
    Phrase(
      'Kauf nie etwas im Internet, ohne die Preise zu vergleichen!',
      'لا تشترِ شيئاً من الإنترنت من دون أن تقارن الأسعار!',
    ),
    Phrase(
      'Statt zu warten, ging sie in ein anderes Geschäft.',
      'بدلاً من أن تنتظر ذهبت إلى محلّ آخر.',
    ),
    Phrase(
      'Er hat bestellt, ohne die Adresse zu kontrollieren.',
      'طلب من دون أن يتأكّد من العنوان.',
    ),
    Phrase(
      'Statt neue Kleidung zu kaufen, tauschen wir sie mit Freunden.',
      'بدلاً من شراء ملابس جديدة نتبادلها مع الأصدقاء.',
    ),
    Phrase(
      'Das Paket kam an, ohne dass jemand klingelte.',
      'وصل الطرد من دون أن يرنّ أحد الجرس.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sie unterschrieb, ___ den Vertrag zu lesen.',
      translation: 'وقّعت من دون أن تقرأ العقد.',
      answer: 'ohne',
      distractors: ['statt', 'um'],
      explanation: 'القراءة كانت متوقَّعة ولم تحدث: [[ohne … zu]].',
    ),
    FillBlankExercise(
      sentence: '___ zu kochen, bestellt er oft eine Pizza.',
      translation: 'بدلاً من أن يطبخ يطلب كثيراً بيتزا.',
      answer: 'Statt',
      distractors: ['Ohne', 'Um'],
      explanation: 'يفعل شيئاً مكان شيء آخر: [[statt … zu]].',
    ),
    WordOrderExercise(
      sentence: 'Er verließ den Laden, ohne etwas zu kaufen.',
      translation: 'غادر المحلّ من دون أن يشتري شيئاً.',
      explanation: '[[ohne]] بعد الفاصلة، و[[zu kaufen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie ging, ohne sich zu verabschieden.',
      distractors: [
        'Sie ging, ohne sich verabschieden.',
        'Sie ging, ohne sich nicht zu verabschieden.',
      ],
      optionsAreGerman: true,
      explanation: '[[ohne]] مع [[zu]] + المصدر، وبلا [[nicht]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er las die Nachricht, ohne ___ antworten.]]',
      answer: 'zu',
      explanation: 'بعد [[ohne]] يأتي المصدر مع [[zu]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Man soll nichts bestellen, ___ die Bedingungen zu lesen.',
      translation: 'لا ينبغي طلب شيء من دون قراءة الشروط.',
      answer: 'ohne',
      distractors: ['statt', 'um'],
      topic: 'ohne-zu',
    ),
    FillBlankExercise(
      sentence: '___ das alte Sofa zu reparieren, kauften sie ein neues.',
      translation: 'بدلاً من أن يصلحوا الأريكة القديمة اشتروا أريكة جديدة.',
      answer: 'Statt',
      distractors: ['Ohne', 'Um'],
      topic: 'statt-zu',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Preis wurde erhöht, ___ die Kunden es merkten.]]',
      answer: 'ohne dass',
      distractors: ['ohne', 'um'],
      optionsAreGerman: true,
      topic: 'ohne-dass',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Statt zu arbeiten, sah er fern.',
      distractors: [
        'Statt arbeiten, sah er fern.',
        'Statt zu arbeiten, er sah fern.',
      ],
      optionsAreGerman: true,
      topic: 'statt-zu',
    ),
    WordOrderExercise(
      sentence: 'Sie kaufte die Schuhe, ohne sie anzuprobieren.',
      translation: 'اشترت الحذاء من دون أن تجرّبه.',
      topic: 'ohne-zu',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Er fuhr los, ohne auf uns ___ warten.',
      translation: 'انطلق من دون أن ينتظرنا.',
      answer: 'zu',
      distractors: ['um', 'nicht'],
      topic: 'ohne-zu',
      explanation: 'بعد [[ohne]] تأتي [[zu]] قبل المصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا لم يفعل توم؟',
      german: 'Tom hat bezahlt, ohne die Rechnung zu prüfen.',
      answer: 'Er hat die Rechnung nicht geprüft.',
      distractors: [
        'Er hat nicht bezahlt.',
        'Er hat die Rechnung nicht bekommen.',
      ],
      optionsAreGerman: true,
      topic: 'ohne-zu',
      explanation: 'ما بعد [[ohne … zu]] لم يحدث.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Sie ging aus dem Haus, ohne ___.]]',
      answer: 'das Licht auszumachen',
      distractors: ['das Licht ausmachen', 'das Licht zu ausmachen'],
      optionsAreGerman: true,
      topic: 'ohne-zu',
      explanation: 'الفعل المنفصل: [[auszumachen]] كلمة واحدة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ging vorbei, ___ uns zu grüßen.]] (من دون أن)',
      answer: 'ohne',
      topic: 'ohne-zu',
      explanation: 'من دون أن: [[ohne … zu]].',
    ),
    WordOrderExercise(
      sentence: 'Man lernt nichts, ohne Fehler zu machen.',
      translation: 'لا يتعلّم الإنسان شيئاً من دون أن يخطئ.',
      topic: 'ohne-zu',
      explanation: '[[ohne]] ثمّ المفعول [[Fehler]]، و[[zu machen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Statt mit dem Auto zu ___, nimmt sie das Rad.',
      translation: 'بدلاً من أن تذهب بالسيّارة تأخذ الدرّاجة.',
      answer: 'fahren',
      distractors: ['fährt', 'gefahren'],
      topic: 'statt-zu',
      explanation: 'بعد [[zu]] يأتي المصدر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Statt zu sparen, gibt er alles aus.',
      answer: 'Er spart nicht.',
      distractors: ['Er spart viel.', 'Er gibt nichts aus.'],
      optionsAreGerman: true,
      topic: 'statt-zu',
      explanation: '[[statt zu sparen]]: كان يمكنه التوفير، لكنّه يفعل العكس.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ zu streiten, sollten wir reden.]] (بدلاً من أن)',
      answer: 'Statt',
      topic: 'statt-zu',
      explanation: 'بدلاً من أن: [[statt … zu]].',
    ),
    WordOrderExercise(
      sentence: 'Statt zu schlafen, spielt er am Computer.',
      translation: 'بدلاً من أن ينام يلعب على الحاسوب.',
      topic: 'statt-zu',
      explanation: 'بعد الفاصلة يأتي الفعل [[spielt]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: 'Ich repariere die Hose, ___ sie wegzuwerfen.',
      translation: 'أصلح البنطلون بدلاً من أن أرميه.',
      answer: 'statt',
      distractors: ['ohne', 'um'],
      topic: 'statt-zu',
      explanation: 'يوجد اختيار بين الإصلاح والرمي: [[statt]].',
    ),
    FillBlankExercise(
      sentence: 'Das Kind ging hinaus, ___ dass die Mutter es sah.',
      translation: 'خرج الطفل من دون أن تراه أمّه.',
      answer: 'ohne',
      distractors: ['um', 'nach'],
      topic: 'ohne-dass',
      explanation: 'الفاعل مختلف، وبعد الفراغ [[dass]]: [[ohne dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er half mir, ohne dass ich ihn bat.',
      distractors: [
        'Er half mir, ohne ich ihn bat.',
        'Er half mir, ohne dass ich bat ihn.',
      ],
      optionsAreGerman: true,
      topic: 'ohne-dass',
      explanation: 'مع فاعل مختلف: [[ohne dass]] والفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[ohne dass]] بدل [[ohne … zu]]؟',
      answer: 'إذا كان الفاعل مختلفاً',
      distractors: ['إذا كانت الجملة في المضارع', 'إذا كان الفعل منفصلاً'],
      topic: 'ohne-dass',
      explanation: '[[ohne … zu]] لا فاعل لها، فيجب أن يكون الفاعل نفسه.',
    ),
    FillBlankExercise(
      sentence: 'Sie hat gekündigt, ohne dass der Chef den Grund ___.',
      translation: 'استقالت من دون أن يعرف المدير السبب.',
      answer: 'kennt',
      distractors: ['zu kennen', 'kennen'],
      topic: 'ohne-dass',
      explanation: 'بعد [[dass]] فعل مصرَّف في الآخر: [[der Chef … kennt]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er ging, ohne ___ jemand es hörte.]]',
      answer: 'dass',
      topic: 'ohne-dass',
      explanation: 'الفاعل الثاني [[jemand]]، فنحتاج إلى [[ohne dass]].',
    ),
  ],
  words: b1OhneStattWords,
);

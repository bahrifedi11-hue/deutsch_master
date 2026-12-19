import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_time_clauses.dart';

const b1TimeClauses = Lesson(
  id: 'b1-05-time-clauses',
  levelCode: 'B1',
  title: 'بداية في بلد جديد: جمل الزمن',
  titleGerman: 'Temporalsätze: nachdem, bevor, seitdem, bis',
  sections: [
    ExplanationSection(
      title: 'nachdem: بعد أن',
      body:
          'ما يأتي بعد [[nachdem]] حدث أوّلاً. إذا كانت الجملة الرئيسية في '
          'الماضي، نستعمل معه Plusquamperfekt:\n'
          '[[Nachdem ich angekommen war, rief ich meine Eltern an.]]\n'
          'وإذا كانت في الحاضر، نستعمل Perfekt:\n'
          '[[Nachdem ich gegessen habe, lerne ich Deutsch.]]',
    ),
    ExplanationSection(
      title: 'bevor و bis و seitdem',
      body: 'مع هذه الروابط لا نحتاج إلى Plusquamperfekt:',
      phrases: [
        Phrase(
          'Bevor ich nach Deutschland kam, lernte ich Deutsch.',
          'قبل أن آتي إلى ألمانيا تعلّمت الألمانية.',
        ),
        Phrase('Warte, bis ich zurück bin!', 'انتظر حتى أعود!'),
        Phrase(
          'Seitdem ich hier wohne, fahre ich Rad.',
          'منذ أن سكنت هنا وأنا أركب الدرّاجة. (وما زلت: المضارع)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ترتيب الجملة',
      body:
          'الفعل المصرَّف في آخر الجملة الفرعية. وإذا بدأنا بها، يأتي فعل '
          'الجملة الرئيسية مباشرة بعد الفاصلة:\n'
          '[[Bevor ich gehe, trinke ich einen Kaffee.]]\n'
          '[[Ich trinke einen Kaffee, bevor ich gehe.]]',
    ),
  ],
  examples: [
    Phrase(
      'Nachdem ich die Prüfung bestanden hatte, feierte ich mit Freunden.',
      'بعد أن نجحت في الامتحان احتفلت مع أصدقاء.',
    ),
    Phrase(
      'Bevor wir umzogen, suchten wir lange eine Wohnung.',
      'قبل أن ننتقل بحثنا طويلاً عن شقّة.',
    ),
    Phrase(
      'Seitdem sie in Bonn arbeitet, sehen wir uns selten.',
      'منذ أن بدأت تعمل في بون صرنا نلتقي نادراً.',
    ),
    Phrase(
      'Ich bleibe bei dir, bis der Arzt kommt.',
      'سأبقى عندك حتى يأتي الطبيب.',
    ),
    Phrase(
      'Nachdem wir eingezogen waren, lernten wir die Nachbarn kennen.',
      'بعد أن انتقلنا إلى الشقّة تعرّفنا على الجيران.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Nachdem ich gegessen ___, ging ich spazieren.',
      translation: 'بعد أن أكلت ذهبت في نزهة.',
      answer: 'hatte',
      distractors: ['war', 'würde'],
      explanation:
          'الجملة الرئيسية في الماضي، فبعد [[nachdem]] يأتي Plusquamperfekt: '
          '[[gegessen hatte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ رابط مناسب؟ [[Warte hier, ___ der Bus kommt!]]',
      answer: 'bis',
      distractors: ['nachdem', 'seitdem'],
      optionsAreGerman: true,
      explanation: 'الانتظار يستمرّ حتى مجيء الحافلة: [[bis]].',
    ),
    FillBlankExercise(
      sentence: '___ ich nach Wien zog, lebte ich in Tunis.',
      translation: 'قبل أن أنتقل إلى فيينا كنت أعيش في تونس.',
      answer: 'Bevor',
      distractors: ['Nachdem', 'Seitdem'],
      explanation: 'قبل أن: [[bevor]].',
    ),
    WordOrderExercise(
      sentence: 'Seitdem ich hier wohne, lerne ich Deutsch.',
      translation: 'منذ أن سكنت هنا وأنا أتعلّم الألمانية.',
      explanation: 'الفعل [[wohne]] قبل الفاصلة، والفعل [[lerne]] بعدها.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Nachdem wir angekommen ___, tranken wir Tee.]] (sein)',
      answer: 'waren',
      explanation: '[[ankommen]] مع [[sein]]: [[angekommen waren]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Nachdem der letzte Gast gegangen ___, räumten wir auf.',
      translation: 'بعد أن ذهب آخر ضيف رتّبنا المكان.',
      answer: 'war',
      distractors: ['hatte', 'wurde'],
      topic: 'nachdem',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Nachdem sie umgezogen war, suchte sie Arbeit.',
      distractors: [
        'Nachdem sie umgezogen war, sie suchte Arbeit.',
        'Nachdem sie war umgezogen, suchte sie Arbeit.',
      ],
      optionsAreGerman: true,
      topic: 'nachdem',
    ),
    FillBlankExercise(
      sentence: '___ du gehst, mach bitte das Licht aus!',
      translation: 'قبل أن تذهب أطفئ الضوء من فضلك!',
      answer: 'Bevor',
      distractors: ['Seitdem', 'Dass'],
      topic: 'bevor-bis',
    ),
    FillBlankExercise(
      sentence: '___ er in Köln arbeitet, sehen wir ihn selten.',
      translation: 'منذ أن بدأ يعمل في كولونيا صرنا نراه نادراً.',
      answer: 'Seitdem',
      distractors: ['Bevor', 'Bis'],
      topic: 'seitdem',
    ),
    WordOrderExercise(
      sentence: 'Ich bleibe hier, bis du zurückkommst.',
      translation: 'سأبقى هنا حتى تعود.',
      topic: 'bevor-bis',
    ),
  ],
  support: [
    // ── nachdem ──
    FillBlankExercise(
      sentence: 'Nachdem wir die Wohnung gefunden ___, feierten wir.',
      translation: 'بعد أن وجدنا الشقّة احتفلنا.',
      answer: 'hatten',
      distractors: ['waren', 'würden'],
      topic: 'nachdem',
      explanation: '[[finden]] مع [[haben]]: [[gefunden hatten]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا حدث أوّلاً؟',
      german: 'Nachdem er den Kurs beendet hatte, fand er Arbeit.',
      answer: 'أنهى الدورة',
      distractors: ['وجد عملاً', 'حدث الاثنان معاً'],
      topic: 'nachdem',
      explanation: 'ما بعد [[nachdem]] يحدث أوّلاً.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Nachdem ich aufgestanden ___, machte ich Frühstück.]] (sein)',
      answer: 'war',
      topic: 'nachdem',
      explanation: '[[aufstehen]] مع [[sein]]: [[aufgestanden war]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل (الحاضر): [[Nachdem ich gegessen ___, gehe ich los.]]',
      answer: 'habe',
      distractors: ['hatte', 'bin'],
      optionsAreGerman: true,
      topic: 'nachdem',
      explanation:
          'الجملة الرئيسية في الحاضر ([[gehe]])، فنستعمل Perfekt: '
          '[[gegessen habe]].',
    ),
    WordOrderExercise(
      sentence: 'Nachdem er gegangen war, weinte sie.',
      translation: 'بعد أن ذهب بكت.',
      topic: 'nachdem',
      explanation: '[[war]] في آخر الجملة الفرعية، ثمّ [[weinte]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: '___ sie angekommen war, rief sie ihre Mutter an.',
      translation: 'بعد أن وصلت اتّصلت بأمّها.',
      answer: 'Nachdem',
      distractors: ['Bevor', 'Bis'],
      topic: 'nachdem',
      explanation: 'الوصول أوّلاً ثمّ المكالمة: [[nachdem]].',
    ),
    // ── bevor / bis ──
    MultipleChoiceExercise(
      prompt: 'ما معنى [[bevor]]؟',
      answer: 'قبل أن',
      distractors: ['بعد أن', 'منذ أن'],
      topic: 'bevor-bis',
      explanation: '[[Bevor ich schlafe, lese ich.]]: أقرأ أوّلاً ثمّ أنام.',
    ),
    FillBlankExercise(
      sentence: 'Wasch dir die Hände, ___ du isst!',
      translation: 'اغسل يديك قبل أن تأكل!',
      answer: 'bevor',
      distractors: ['seitdem', 'nachdem'],
      topic: 'bevor-bis',
      explanation: 'غسل اليدين أوّلاً ثمّ الأكل: [[bevor]].',
    ),
    FillBlankExercise(
      sentence: 'Wir warteten, ___ der Regen aufhörte.',
      translation: 'انتظرنا حتى توقّف المطر.',
      answer: 'bis',
      distractors: ['seitdem', 'bevor'],
      topic: 'bevor-bis',
      explanation: 'الانتظار استمرّ إلى نهاية المطر: [[bis]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich übe, ___ ich es kann.]] (حتى)',
      answer: 'bis',
      topic: 'bevor-bis',
      explanation: 'حتى: [[bis]].',
    ),
    WordOrderExercise(
      sentence: 'Bevor ich koche, kaufe ich ein.',
      translation: 'قبل أن أطبخ أتسوّق.',
      topic: 'bevor-bis',
      explanation:
          '[[koche]] في آخر الجملة الفرعية، و[[kaufe]] مباشرة بعد الفاصلة.',
    ),
    // ── seitdem ──
    FillBlankExercise(
      sentence: 'Seitdem ich Sport mache, ___ ich besser.',
      translation: 'منذ أن بدأت الرياضة صرت أنام أفضل.',
      answer: 'schlafe',
      distractors: ['schlafen', 'schläft'],
      topic: 'seitdem',
      explanation: 'الأمر مستمرّ إلى الآن، فنستعمل المضارع: [[schlafe ich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نستعمل [[seitdem]]؟',
      answer: 'لأمر بدأ في الماضي وما زال مستمرّاً',
      distractors: ['لأمر سيحدث غداً', 'لأمر حدث مرّة وانتهى'],
      topic: 'seitdem',
      explanation: '[[Seitdem ich hier wohne, …]]: وما زلت أسكن هنا.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ wir ein Kind haben, schlafen wir wenig.]] (منذ أن)',
      answer: 'Seitdem',
      topic: 'seitdem',
      explanation: 'منذ أن: [[seitdem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Seitdem er hier ist, lacht er viel.',
      distractors: [
        'Seitdem er ist hier, lacht er viel.',
        'Seitdem er hier ist, er lacht viel.',
      ],
      optionsAreGerman: true,
      topic: 'seitdem',
      explanation: '[[ist]] في آخر الجملة الفرعية، و[[lacht]] بعد الفاصلة.',
    ),
  ],
  words: b1TimeClausesWords,
);

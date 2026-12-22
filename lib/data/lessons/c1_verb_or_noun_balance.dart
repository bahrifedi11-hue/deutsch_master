import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_verb_or_noun_balance.dart';

const c1VerbOrNounBalance = Lesson(
  id: 'c1-14-verb-or-noun-balance',
  levelCode: 'C1',
  title: 'من الأسلوب الاسمي إلى الفعلي',
  titleGerman: 'Vom Nominal- zum Verbalstil',
  sections: [
    ExplanationSection(
      title: 'التحويل في ثلاث خطوات',
      body: 'حرف الجر يصير أداة ربط، والاسم يصير فعلاً، ونحدّد الفاعل والزمن:',
      phrases: [
        Phrase(
          'Trotz intensiver Suche blieb der Ring verschwunden.',
          'رغم البحث المكثّف بقي الخاتم مفقوداً.',
        ),
        Phrase(
          'Obwohl man intensiv gesucht hatte, blieb der Ring verschwunden.',
          'رغم أنّهم بحثوا كثيراً بقي الخاتم مفقوداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'جدول سريع',
      body:
          '[[wegen → weil]] · [[trotz → obwohl]] · [[bei → wenn / als]] · '
          '[[nach → nachdem]] · [[vor → bevor]] · [[zu → um … zu / damit]] '
          '· [[durch → indem]]',
      phrases: [
        Phrase(
          'Bei Regen bleiben wir hier. → Wenn es regnet, bleiben wir hier.',
          'عند المطر نبقى هنا ← إذا أمطرت نبقى هنا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نختار بحسب القارئ',
      body:
          'تقرير وعنوان خبر: أسلوب اسمي. شرح لطفل أو لغة سهلة: أسلوب فعلي '
          'وجمل قصيرة:',
      phrases: [
        Phrase(
          'Bei Nichtbeachtung droht eine Strafe. → Wer das nicht beachtet, '
              'muss zahlen.',
          'عند عدم الالتزام توجد غرامة ← من لا يلتزم يدفع.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'die Tatsache, dass …',
      body:
          'نربط جملة كاملة باسم: [[die Tatsache, dass …]] · [[der Umstand, '
          'dass …]]',
      phrases: [
        Phrase(
          'Die Tatsache, dass er schweigt, sagt viel.',
          'كونه صامتاً يقول الكثير.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Zur besseren Verständlichkeit gibt es Bilder. → Damit man alles '
          'besser versteht, gibt es Bilder.',
      'لفهم أفضل توجد صور ← لكي يفهم الجميع أفضل توجد صور.',
    ),
    Phrase(
      'Der Umstand, dass Geld fehlt, veranlasste sie zur Kündigung.',
      'كون المال ناقصاً دفعها إلى الاستقالة.',
    ),
    Phrase(
      'Durch tägliches Üben wird man besser. → Indem man täglich übt, '
          'wird man besser.',
      'بالتدرّب اليومي نتحسّن ← عندما نتدرّب يومياً نتحسّن.',
    ),
    Phrase(
      'Nach dem Essen schlief er ein. → Nachdem er gegessen hatte, '
          'schlief er ein.',
      'بعد الأكل نام ← بعد أن أكل نام.',
    ),
    Phrase(
      'Leichte Sprache hat kurze Sätze ohne Fremdwörter.',
      'اللغة السهلة جملها قصيرة بلا كلمات أجنبية.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Trotz ihrer Krankheit kam sie. → ___ sie krank war, kam sie.',
      translation: 'رغم مرضها جاءت.',
      answer: 'Obwohl',
      distractors: ['Weil', 'Damit'],
      explanation: '[[trotz]] يقابله [[obwohl]].',
    ),
    FillBlankExercise(
      sentence:
          'Vor der Abfahrt prüfte er alles. → ___ er abfuhr, prüfte er '
          'alles.',
      translation: 'قبل الانطلاق فحص كل شيء.',
      answer: 'Bevor',
      distractors: ['Nachdem', 'Obwohl'],
      explanation: '[[vor]] يقابله [[bevor]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب فعلي:',
      german: 'Wegen starken Schneefalls fiel die Schule aus.',
      answer: 'Weil es stark schneite, fiel die Schule aus.',
      distractors: [
        'Obwohl es stark schneite, fiel die Schule aus.',
        'Weil starker Schneefall, fiel die Schule aus.',
      ],
      optionsAreGerman: true,
      explanation: 'السبب مع [[weil]] وفعل حقيقي: [[schneite]].',
    ),
    WordOrderExercise(
      sentence: 'Die Tatsache, dass sie lügt, ist bekannt.',
      translation: 'كونها تكذب أمر معروف.',
      explanation: 'جملة [[dass]] بين فاصلتين، ثم الفعل الرئيسي.',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة ربط: [[Durch Sparen wird man reich. → ___ man spart, '
          'wird man reich.]]',
      answer: 'Indem',
      explanation: 'الوسيلة: [[durch → indem]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Nach ihrer Ankunft rief sie an. → ___ sie angekommen war, rief '
          'sie an.',
      translation: 'بعد وصولها اتّصلت.',
      answer: 'Nachdem',
      distractors: ['Bevor', 'Während'],
      topic: 'time',
    ),
    FillBlankExercise(
      sentence:
          'Wegen seiner Müdigkeit ging er heim. → ___ er müde war, ging er '
          'heim.',
      translation: 'بسبب تعبه ذهب إلى البيت.',
      answer: 'Weil',
      distractors: ['Obwohl', 'Damit'],
      topic: 'cause',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تناسب نصّاً باللغة السهلة؟',
      answer: 'Sie können hier Hilfe bekommen.',
      distractors: [
        'Die Inanspruchnahme der Hilfe ist möglich.',
        'Bei Bedarf erfolgt die Bereitstellung von Hilfe.',
      ],
      optionsAreGerman: true,
      topic: 'reader',
    ),
    FillBlankExercise(
      sentence: 'Die ___, dass niemand kam, machte ihn traurig.',
      translation: 'كون لا أحد جاء أحزنه.',
      answer: 'Tatsache',
      distractors: ['Ursache', 'Folge'],
      topic: 'fact',
    ),
    WordOrderExercise(
      sentence: 'Obwohl sie lange suchte, fand sie nichts.',
      translation: 'رغم أنّها بحثت طويلاً لم تجد شيئاً.',
      topic: 'cause',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Beim Kochen hört er Radio. → ___ er kocht, hört er Radio.',
      translation: 'عند الطبخ يسمع الراديو.',
      answer: 'Wenn',
      distractors: ['Bevor', 'Obwohl'],
      topic: 'time',
      explanation: 'عادة متكرّرة: [[bei → wenn]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة ربط: [[Vor dem Schlafen liest sie. → ___ sie '
          'schläft, liest sie.]]',
      answer: 'Bevor',
      topic: 'time',
      explanation: 'التحويل: [[vor → bevor]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب فعلي:',
      german: 'nach dem Ende des Films',
      answer: 'nachdem der Film zu Ende war',
      distractors: [
        'bevor der Film zu Ende war',
        'obwohl der Film zu Ende war',
      ],
      optionsAreGerman: true,
      topic: 'time',
      explanation: '[[nach → nachdem]] مع زمن سابق.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الزمن المناسب في الجملة الفرعية؟',
      german:
          'Nach der Prüfung feierte er. → Nachdem er die Prüfung …, '
          'feierte er.',
      answer: 'gemacht hatte',
      distractors: ['macht', 'machen wird'],
      optionsAreGerman: true,
      topic: 'time',
      explanation: 'الحدث الأسبق في الماضي: Plusquamperfekt.',
    ),
    FillBlankExercise(
      sentence:
          'Trotz des Regens spielten sie. → ___ es regnete, spielten sie.',
      translation: 'رغم المطر لعبوا.',
      answer: 'Obwohl',
      distractors: ['Weil', 'Indem'],
      topic: 'cause',
      explanation: 'التحويل: [[trotz → obwohl]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بأداة ربط: [[Aufgrund der Hitze schwitzten alle. → ___ es '
          'heiß war, schwitzten alle.]]',
      answer: 'Weil',
      topic: 'cause',
      explanation: 'التحويل: [[aufgrund → weil]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'weil sie erfolgreich ist',
      answer: 'wegen ihres Erfolgs',
      distractors: ['trotz ihres Erfolgs', 'nach ihrem Erfolg'],
      optionsAreGerman: true,
      topic: 'cause',
      explanation: 'السبب: [[wegen]] + Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'من القارئ المناسب لهذه الجملة؟',
      german: 'Bei Verlust des Schlüssels ist die Verwaltung zu informieren.',
      answer: 'سكّان عمارة يقرؤون لائحة',
      distractors: ['طفل في الخامسة', 'صديق في رسالة قصيرة'],
      topic: 'reader',
      explanation: 'الأسلوب الاسمي للوائح والإدارة.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نشرحها لطفل؟',
      german: 'Das Betreten des Rasens ist verboten.',
      answer: 'Du darfst nicht auf das Gras gehen.',
      distractors: [
        'Das Betreten ist nicht gestattet.',
        'Bei Betreten droht eine Strafe.',
      ],
      optionsAreGerman: true,
      topic: 'reader',
      explanation: 'فاعل واضح وفعل بسيط.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ عنوان يناسب جريدة؟',
      answer: 'Rücktritt des Ministers nach Kritik',
      distractors: [
        'Der Minister ist zurückgetreten, weil man ihn kritisiert hat',
        'Weißt du, dass der Minister weg ist?',
      ],
      optionsAreGerman: true,
      topic: 'reader',
      explanation: 'العناوين تفضّل الأسلوب الاسمي القصير.',
    ),
    WordOrderExercise(
      sentence: 'Wer das nicht versteht, darf gern fragen.',
      translation: 'من لا يفهم هذا فليسأل بكل سرور.',
      topic: 'reader',
      explanation: 'أسلوب فعلي واضح: [[wer …, darf …]]',
    ),
    FillBlankExercise(
      sentence: 'Der ___, dass er jung war, half ihm.',
      translation: 'كونه شابّاً ساعده.',
      answer: 'Umstand',
      distractors: ['Zustand', 'Abstand'],
      topic: 'fact',
      explanation: '[[der Umstand, dass …]] = كون الأمر كذا.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Die Tatsache, ___ es Fehler gab, blieb '
          'geheim.]]',
      answer: 'dass',
      topic: 'fact',
      explanation: 'بعد [[die Tatsache]] تأتي جملة [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Die Tatsache, dass er kam, freute uns.',
      distractors: [
        'Die Tatsache, dass kam er, freute uns.',
        'Die Tatsache, er kam dass, freute uns.',
      ],
      optionsAreGerman: true,
      topic: 'fact',
      explanation: 'الفعل في آخر جملة [[dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Umstand, dass es dunkel war, half dem Dieb.',
      answer: 'Dem Dieb half, dass es dunkel war.',
      distractors: [
        'Der Dieb hatte Angst im Dunkeln.',
        'Es war dunkel, trotzdem fand man den Dieb.',
      ],
      optionsAreGerman: true,
      topic: 'fact',
      explanation: '[[der Umstand, dass]] تحوّل الجملة كلّها إلى فاعل.',
    ),
  ],
  words: c1VerbOrNounBalanceWords,
);

import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_b1_1_daily.dart';

/// الكتابة B1، الجزء 1 (الشكل في `docs/schreiben_plan.md`).
const schreibenB1Part1 = WritingPart(
  id: 'schreiben-b1-1',
  levelCode: 'B1',
  number: 1,
  kind: WritingKind.message,
  minWords: 80,
  maxWords: 80,
  minutes: 20,
  opening: [
    Phrase(
      'wie geht es dir? Ich habe lange nichts von dir gehört.',
      'كيف حالك؟ لم أسمع عنك شيئاً منذ مدّة طويلة.',
    ),
    Phrase(
      'schade, dass du nicht dabei sein konntest!',
      'يا للأسف أنك لم تستطع أن تكون معنا!',
    ),
    Phrase('ich muss dir unbedingt etwas erzählen:', 'عليّ أن أحكي لك شيئاً:'),
  ],
  body: [
    Phrase('Am besten hat mir … gefallen, weil …', 'أكثر ما أعجبني هو… لأن…'),
    Phrase('Besonders toll finde ich, dass …', 'الرائع في رأيي أن…'),
    Phrase('Zuerst …, danach … und am Ende …', 'أوّلاً…، ثم…، وفي النهاية…'),
    Phrase('Hättest du Lust, … zu …?', 'هل ترغب في أن…؟'),
  ],
  closing: [
    Phrase(
      'Schreib mir bald, ob du Zeit hast.',
      'اكتب إليّ قريباً هل لديك وقت.',
    ),
    Phrase('Ich würde mich sehr freuen!', 'سيسعدني ذلك كثيراً!'),
    Phrase('Herzliche Grüße', 'مع تحياتي القلبية'),
  ],
  checklist: [
    'كتبت حوالي 80 كلمة.',
    'في رسالتي تحية ومقدّمة وخاتمة.',
    'ربطت الجمل بـ[[weil]] و[[deshalb]] و[[dass]] و[[danach]].',
    'كتبت ما حدث في الماضي بـ[[Perfekt]] أو [[Präteritum]].',
    'استعملت [[du]] في الرسالة كلها.',
  ],
  orderRule: 'الترتيب: التحية، ثم المقدّمة، ثم النقاط بترتيب المهمّة (وصف، تعليل، اقتراح)، ثم الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-b1-1-01',
      titleGerman: 'Der erste Tag im neuen Job',
      title: 'اليوم الأول في العمل الجديد',
      situation: Phrase(
        'Sie haben vor einer Woche eine neue Arbeit angefangen. Ihre Freundin Johanna möchte wissen, wie es Ihnen dort geht. Schreiben Sie ihr eine E-Mail.',
        'بدأت قبل أسبوع عملاً جديداً. تريد صديقتك [[Johanna]] أن تعرف كيف حالك هناك. اكتب إليها رسالة إلكترونية.',
      ),
      points: [
        Phrase(
          'Beschreiben Sie: Wie war Ihr erster Tag?',
          'صف: كيف كان يومك الأول؟',
        ),
        Phrase(
          'Begründen Sie: Was gefällt Ihnen besonders gut und warum?',
          'علّل: ما الذي يعجبك كثيراً ولماذا؟',
        ),
        Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
      ],
      model: [
        'Liebe Johanna,',
        'vielen Dank für deine Nachricht! Seit einer Woche arbeite ich jetzt in einer Bäckerei.',
        'Am ersten Tag war ich sehr nervös. Zuerst hat mir meine Chefin alles gezeigt, danach habe ich schon Brot verkauft.',
        'Am besten gefallen mir die Kollegen, weil sie so freundlich sind und mir immer helfen. Deshalb macht mir die Arbeit viel Spaß.',
        'Hättest du Lust, am Sonntag mit mir zu frühstücken? Ich bringe frische Brötchen mit!',
        'Schreib mir bald.\nHerzliche Grüße\nSamira',
      ],
      modelTranslation: 'عزيزتي يوهانا، شكراً جزيلاً على رسالتك! أعمل الآن منذ أسبوع في مخبز. في اليوم الأول كنت متوترة جداً. أوّلاً أرتني مديرتي كل شيء، وبعد ذلك بدأت أبيع الخبز. أكثر ما يعجبني هو الزملاء، لأنهم لطفاء جداً ويساعدونني دائماً. لذلك أستمتع كثيراً بالعمل. هل ترغبين في أن تفطري معي يوم الأحد؟ سأُحضر خبزاً طازجاً! اكتبي إليّ قريباً. مع تحياتي القلبية، سميرة',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تناسب بداية رسالة إلى صديقة؟',
          answer: 'vielen Dank für deine Nachricht!',
          distractors: [
            'hiermit bewerbe ich mich bei Ihnen.',
            'ich beziehe mich auf Ihr Schreiben.',
            'zum Schluss möchte ich sagen, dass …',
          ],
          optionsAreGerman: true,
          explanation: 'مع صديقة نستعمل [[du]] ونشكرها على رسالتها. أمّا [[Ihnen]] و[[Ihr]] فللرسمي، و[[zum Schluss]] للخاتمة.',
        ),
      ],
      message: 'Lieber Moritz,\nseit gestern habe ich endlich eine Wohnung! Sie ist klein, ___ sie hat einen Balkon. Ich mag sie besonders, ___ sie so ruhig liegt. Hast du Lust, mich am Samstag ___?\nHerzliche Grüße\nIlyas',
      gaps: [
        WritingGap(
          answer: 'aber',
          distractors: ['obwohl', 'denn'],
          explanation: '[[aber]] تعارض بين جملتين، والفعل [[hat]] في المكان الثاني؛ [[obwohl]] تضع الفعل في الآخر.',
        ),
        WritingGap(
          answer: 'weil',
          distractors: ['denn', 'deshalb'],
          explanation: 'الفعل [[liegt]] في آخر الجملة، إذن [[weil]].',
        ),
        WritingGap(
          answer: 'zu besuchen',
          distractors: ['besuchen', 'besucht'],
          explanation: 'بعد [[Lust haben]] يأتي المصدر مع [[zu]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-1-02',
      titleGerman: 'Ein Wochenende in den Bergen',
      title: 'عطلة نهاية أسبوع في الجبال',
      situation: Phrase(
        'Sie waren am Wochenende mit einer Gruppe in den Bergen. Ihr Freund Lukas konnte nicht mitkommen, weil er arbeiten musste. Schreiben Sie ihm eine E-Mail.',
        'كنت في نهاية الأسبوع مع مجموعة في الجبال. لم يستطع صديقك [[Lukas]] أن يأتي معكم لأنه كان عليه أن يعمل. اكتب إليه رسالة إلكترونية.',
      ),
      points: [
        Phrase('Beschreiben Sie: Was haben Sie gemacht?', 'صف: ماذا فعلتم؟'),
        Phrase(
          'Begründen Sie: Was war für Sie der schönste Moment und warum?',
          'علّل: ما أجمل لحظة عندك ولماذا؟',
        ),
        Phrase(
          'Schlagen Sie einen gemeinsamen Ausflug vor.',
          'اقترح نزهة معاً.',
        ),
      ],
      model: [
        'Lieber Lukas,',
        'schade, dass du am Wochenende nicht dabei sein konntest!',
        'Am Samstag sind wir sechs Stunden gewandert, und abends haben wir zusammen in der Hütte gekocht.',
        'Der schönste Moment war für mich der Sonntagmorgen. Wir sind früh aufgestanden, weil wir den Sonnenaufgang sehen wollten. So etwas habe ich noch nie erlebt!',
        'Hast du nächsten Monat Zeit? Wir könnten zusammen an einen See fahren und dort zelten.',
        'Sag mir Bescheid, ob dir die Idee gefällt!\nViele Grüße\nKarim',
      ],
      modelTranslation: 'عزيزي لوكاس، يا للأسف أنك لم تستطع أن تكون معنا في نهاية الأسبوع! يوم السبت مشينا ست ساعات في الجبال، وفي المساء طبخنا معاً في الكوخ. أجمل لحظة عندي كانت صباح الأحد. نهضنا باكراً لأننا أردنا أن نرى شروق الشمس. لم أعش شيئاً كهذا من قبل! هل لديك وقت في الشهر القادم؟ يمكننا أن نسافر معاً إلى بحيرة ونخيّم هناك. أخبرني هل تعجبك الفكرة! مع تحياتي الكثيرة، كريم',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة هي اقتراح لصديق؟',
          answer: 'Wir könnten zusammen schwimmen gehen.',
          distractors: [
            'Du musst mit mir schwimmen gehen.',
            'Wir sind zusammen schwimmen gegangen.',
            'Man darf hier nicht schwimmen.',
          ],
          optionsAreGerman: true,
          explanation: 'الاقتراح بـ[[Konjunktiv II]]: [[Wir könnten …]]. أمّا [[musst]] فأمر، و[[sind … gegangen]] ماضٍ.',
        ),
      ],
      message: 'Liebe Emma,\nam Freitag war ich mit Freunden im Theater. Das Stück hat ___ sehr gut gefallen. Nach der Vorstellung ___ wir noch in ein Café gegangen. ___ du in Berlin wärst, könnten wir öfter zusammen ausgehen!\nViele Grüße\nYasmin',
      gaps: [
        WritingGap(
          answer: 'mir',
          distractors: ['mich', 'ich'],
          explanation: '[[gefallen]] مع [[Dativ]]: [[Es hat mir gefallen]].',
        ),
        WritingGap(
          answer: 'sind',
          distractors: ['haben', 'werden'],
          explanation: '[[gehen]] فعل حركة: [[Perfekt]] مع [[sein]].',
        ),
        WritingGap(
          answer: 'Wenn',
          distractors: ['Als', 'Ob'],
          explanation: 'شرط غير واقعي: [[wenn]] مع [[Konjunktiv II]] ([[wärst]]، [[könnten]]).',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-1-03',
      titleGerman: 'Ein neues Hobby',
      title: 'هواية جديدة',
      situation: Phrase(
        'Sie besuchen seit zwei Monaten einen Kochkurs. Ihre Freundin Helena sucht auch ein neues Hobby. Schreiben Sie ihr eine E-Mail.',
        'تحضر منذ شهرين دورة طبخ. تبحث صديقتك [[Helena]] أيضاً عن هواية جديدة. اكتب إليها رسالة إلكترونية.',
      ),
      points: [
        Phrase(
          'Beschreiben Sie: Was machen Sie im Kurs?',
          'صف: ماذا تفعلون في الدورة؟',
        ),
        Phrase(
          'Begründen Sie: Warum haben Sie dieses Hobby gewählt?',
          'علّل: لماذا اخترت هذه الهواية؟',
        ),
        Phrase(
          'Laden Sie Helena zu einer Kursstunde ein.',
          'ادعُ [[Helena]] إلى حصّة في الدورة.',
        ),
      ],
      model: [
        'Liebe Helena,',
        'du hast mir geschrieben, dass du ein neues Hobby suchst. Vielleicht habe ich eine Idee für dich!',
        'Seit zwei Monaten gehe ich jeden Dienstag in einen Kochkurs. Wir kochen in kleinen Gruppen Gerichte aus verschiedenen Ländern, und danach essen wir alle zusammen.',
        'Ich habe den Kurs gewählt, weil ich nach der Arbeit nicht allein zu Hause sitzen wollte. Außerdem koche ich jetzt viel gesünder.',
        'Komm doch nächsten Dienstag einfach mit! Die erste Stunde ist kostenlos.',
        'Ich freue mich auf deine Antwort.\nLiebe Grüße\nMalek',
      ],
      modelTranslation: 'عزيزتي هيلينا، كتبتِ إليّ أنك تبحثين عن هواية جديدة. ربما لديّ فكرة لك! منذ شهرين أذهب كل ثلاثاء إلى دورة طبخ. نطبخ في مجموعات صغيرة أطباقاً من بلدان مختلفة، ثم نأكل جميعاً معاً. اخترت الدورة لأني لم أرد أن أجلس وحدي في البيت بعد العمل. وأنا أطبخ الآن أيضاً طعاماً صحّياً أكثر. تعالي معي يوم الثلاثاء القادم! الحصّة الأولى مجّانية. أنتظر جوابك بسرور. مع أحرّ التحيات، مالك',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعلّل اختيارك؟',
          answer: 'Ich mache das, weil es mich entspannt.',
          distractors: [
            'Ich mache das, obwohl es mich entspannt.',
            'Ich mache das, damit es mich entspannt hat.',
            'Ich mache das, bevor es mich entspannt.',
          ],
          optionsAreGerman: true,
          explanation: 'السبب بـ[[weil]]. أمّا [[obwohl]] فللتعارض، و[[bevor]] للوقت، و[[damit]] للهدف.',
        ),
      ],
      message: 'Lieber Anton,\nseit einem Monat lerne ich Gitarre. Am Anfang war es schwer, ___ jetzt kann ich schon drei Lieder spielen. Ich übe jeden Tag, ___ ich bald in einer Band spielen kann. Interessierst du dich auch ___ Musik?\nLiebe Grüße\nRami',
      gaps: [
        WritingGap(
          answer: 'aber',
          distractors: ['sondern', 'oder'],
          explanation:
              '[[sondern]] تأتي بعد النفي فقط؛ هنا لا نفي، إذن [[aber]].',
        ),
        WritingGap(
          answer: 'damit',
          distractors: ['um', 'deshalb'],
          explanation: 'الهدف بـ[[damit]] ثم فاعل وفعل في الآخر؛ [[um]] تحتاج إلى [[zu]] والمصدر.',
        ),
        WritingGap(
          answer: 'für',
          distractors: ['an', 'auf'],
          explanation: '[[sich interessieren für]] مع [[Akkusativ]].',
        ),
      ],
    ),
    ...schreibenB1Part1Daily,
  ],
);

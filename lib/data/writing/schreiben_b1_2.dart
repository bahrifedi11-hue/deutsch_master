import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_b1_2_daily.dart';

/// الكتابة B1، الجزء 2 (الشكل في `docs/schreiben_plan.md`).
const schreibenB1Part2 = WritingPart(
  id: 'schreiben-b1-2',
  levelCode: 'B1',
  number: 2,
  kind: WritingKind.post,
  minWords: 80,
  maxWords: 80,
  minutes: 25,
  opening: [
    Phrase(
      'Ich habe den Beitrag von … gelesen und möchte meine Meinung sagen.',
      'قرأت مشاركة… وأودّ أن أقول رأيي.',
    ),
    Phrase(
      'Das Thema finde ich sehr wichtig, denn …',
      'أجد هذا الموضوع مهمّاً جداً، لأن…',
    ),
    Phrase(
      'Zu diesem Thema habe ich eine klare Meinung.',
      'لديّ رأي واضح في هذا الموضوع.',
    ),
  ],
  body: [
    Phrase('Meiner Meinung nach ist …', 'في رأيي…'),
    Phrase('Ich bin (nicht) damit einverstanden, dass …', '(لا) أوافق على أن…'),
    Phrase('Einerseits …, andererseits …', 'من جهة…، ومن جهة أخرى…'),
    Phrase('Aus eigener Erfahrung weiß ich, dass …', 'أعرف من تجربتي أن…'),
  ],
  closing: [
    Phrase('Deshalb bin ich der Meinung, dass …', 'لذلك أرى أن…'),
    Phrase('Zusammenfassend kann man sagen, dass …', 'خلاصة القول إن…'),
    Phrase('Wie seht ihr das?', 'ما رأيكم أنتم؟'),
  ],
  checklist: [
    'كتبت حوالي 80 كلمة عن الموضوع نفسه.',
    'قلت رأيي بوضوح، وأعطيت سبباً واحداً على الأقل.',
    'أعطيت مثالاً أو تجربة شخصية.',
    'في النص مقدّمة وخاتمة.',
    'ربطت الأفكار بـ[[außerdem]] و[[trotzdem]] و[[deshalb]].',
  ],
  orderRule: 'الترتيب: الموضوع، ثم الرأي، ثم السبب، ثم المثال أو الرأي الآخر، ثم الخلاصة.',
  units: [
    WritingUnit(
      id: 'schreiben-b1-2-01',
      titleGerman: 'Handys in der Schule',
      title: 'الهواتف في المدرسة',
      situation: Phrase(
        'Sie haben im Radio eine Diskussion zum Thema „Handyverbot in der Schule“ gehört. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
        'سمعت في الإذاعة نقاشاً عن موضوع «منع الهاتف في المدرسة». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
      ),
      quote: 'Patrick, 9:14 Uhr: Ich finde ein Verbot richtig. Die Kinder schauen in jeder Pause nur auf das Display und sprechen nicht mehr miteinander.',
      points: [
        Phrase(
          'Schreiben Sie, ob Sie die Meinung richtig finden.',
          'اكتب هل تجد هذا الرأي صحيحاً.',
        ),
        Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
      ],
      model: [
        'Ich habe den Beitrag von Patrick gelesen. Das Thema ist wichtig, weil fast alle Kinder heute ein Handy haben.',
        'Meiner Meinung nach hat Patrick recht: In den Pausen sollen Kinder spielen und miteinander reden.',
        'Außerdem können sie sich im Unterricht besser konzentrieren, wenn das Handy ausgeschaltet ist.',
        'Trotzdem finde ich ein komplettes Verbot nicht gut. Mein Sohn hat zum Beispiel einen langen Schulweg und muss mich manchmal anrufen.',
        'Deshalb schlage ich eine einfache Regel vor: Das Handy darf in der Tasche bleiben, aber es ist bis zum Ende des Unterrichts aus.',
      ],
      modelTranslation: 'قرأت مشاركة باتريك. الموضوع مهم، لأن كل الأطفال تقريباً لديهم اليوم هاتف. في رأيي باتريك على حق: على الأطفال في الاستراحة أن يلعبوا ويتحدّثوا معاً. وهم يستطيعون أيضاً أن يركّزوا أكثر في الدرس عندما يكون الهاتف مغلقاً. مع ذلك لا أرى المنع الكامل جيداً. ابني مثلاً طريقه إلى المدرسة طويل، وعليه أن يتّصل بي أحياناً. لذلك أقترح قاعدة بسيطة: يبقى الهاتف في الحقيبة، لكنه مغلق حتى نهاية الدروس.',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعبّر عن رأيك؟',
          answer: 'Meiner Meinung nach ist das falsch.',
          distractors: [
            'Nach meine Meinung ist das falsch.',
            'Meine Meinung nach das ist falsch.',
            'Ich meine nach ist das falsch.',
          ],
          optionsAreGerman: true,
          explanation: '[[nach]] مع [[Dativ]]: [[meiner Meinung nach]]، ثم الفعل مباشرة في المكان الثاني.',
        ),
      ],
      message: 'Ich bin der Meinung, ___ Kinder weniger fernsehen sollten. Sie bewegen sich zu wenig. ___ schlafen viele Kinder schlecht. Andererseits gibt es auch gute Sendungen. Man sollte ___ gemeinsam feste Zeiten vereinbaren.',
      gaps: [
        WritingGap(
          answer: 'dass',
          distractors: ['ob', 'weil'],
          explanation: 'بعد [[Ich bin der Meinung]] تأتي جملة بـ[[dass]].',
        ),
        WritingGap(
          answer: 'Außerdem',
          distractors: ['Trotzdem', 'Obwohl'],
          explanation: 'نضيف حجّة أخرى في الاتجاه نفسه: [[außerdem]]. أمّا [[trotzdem]] فللتعارض.',
        ),
        WritingGap(
          answer: 'deshalb',
          distractors: ['denn', 'weil'],
          explanation: 'النتيجة بـ[[deshalb]] داخل الجملة الرئيسية؛ [[denn]] و[[weil]] للسبب.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-2-02',
      titleGerman: 'Kostenlos Bus fahren',
      title: 'ركوب الحافلة مجّاناً',
      situation: Phrase(
        'In Ihrer Stadt diskutiert man über kostenlose Busse und Bahnen. In einem Forum lesen Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
        'يناقش الناس في مدينتك فكرة الحافلات والقطارات المجّانية. قرأت هذا الرأي في منتدى. اكتب الآن رأيك في الموضوع.',
      ),
      quote: 'Renate, 18:40 Uhr: Kostenlose Busse? Das klingt schön, aber am Ende bezahlen wir alle dafür. Ich fahre lieber mit dem Auto.',
      points: [
        Phrase(
          'Schreiben Sie, was Sie über die Idee denken.',
          'اكتب رأيك في الفكرة.',
        ),
        Phrase(
          'Nennen Sie einen Vorteil und einen Nachteil.',
          'اذكر ميزة وعيباً.',
        ),
      ],
      model: [
        'Renate schreibt, dass am Ende alle für kostenlose Busse bezahlen. Zu diesem Thema habe ich eine andere Meinung.',
        'Ich finde die Idee sehr gut, denn dann würden mehr Menschen das Auto zu Hause lassen.',
        'Ein großer Vorteil wäre die bessere Luft in der Stadt. Außerdem könnten Familien mit wenig Geld öfter etwas unternehmen.',
        'Natürlich gibt es auch einen Nachteil: Die Busse wären morgens noch voller als heute.',
        'Die Stadt müsste also zuerst mehr Busse kaufen. Wenn das klappt, bin ich sicher, dass auch Renate gern mit dem Bus fährt!',
      ],
      modelTranslation: 'تكتب ريناته أن الجميع يدفعون في النهاية ثمن الحافلات المجّانية. لديّ رأي آخر في هذا الموضوع. أجد الفكرة جيدة جداً، لأن أناساً أكثر سيتركون عندها السيارة في البيت. الميزة الكبيرة هي هواء أفضل في المدينة. ويمكن أيضاً للعائلات قليلة المال أن تخرج أكثر. طبعاً هناك عيب أيضاً: ستكون الحافلات في الصباح أكثر ازدحاماً من اليوم. إذن على المدينة أن تشتري أوّلاً حافلات أكثر. وإذا نجح ذلك، فأنا متأكّد من أن ريناته أيضاً ستركب الحافلة بسرور!',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تذكر عيباً؟',
          answer: 'Dagegen spricht, dass es viel Geld kostet.',
          distractors: [
            'Dafür spricht, dass die Luft besser wird.',
            'Ein Vorteil ist, dass man Zeit spart.',
            'Ich bin dafür, weil es praktisch ist.',
          ],
          optionsAreGerman: true,
          explanation: '[[dagegen]] = ضدّ الفكرة، و[[dafür]] = معها. [[der Vorteil]] ميزة، و[[der Nachteil]] عيب.',
        ),
      ],
      message: 'Einerseits ist ein Auto praktisch, ___ ist es sehr teuer. In der Stadt finde ich oft ___ Parkplatz. Wenn die Bahn pünktlicher ___, würde ich mein Auto sofort verkaufen.',
      gaps: [
        WritingGap(
          answer: 'andererseits',
          distractors: ['außerdem', 'zuerst'],
          explanation: '[[einerseits … andererseits]]: وجهان لموضوع واحد.',
        ),
        WritingGap(
          answer: 'keinen',
          distractors: ['nicht', 'kein'],
          explanation: 'ننفي الاسم بلا أداة بـ[[kein]]، و[[der Parkplatz]] في [[Akkusativ]]: [[keinen]].',
        ),
        WritingGap(
          answer: 'wäre',
          distractors: ['war', 'ist'],
          explanation:
              'شرط غير واقعي: [[wäre]] في جملة [[wenn]] و[[würde]] في الأخرى.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-2-03',
      titleGerman: 'Arbeiten von zu Hause',
      title: 'العمل من البيت',
      situation: Phrase(
        'Sie haben einen Artikel über die Arbeit zu Hause gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
        'قرأت مقالاً عن العمل من البيت. تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
      ),
      quote: 'Oliver, 12:05 Uhr: Für mich gibt es nichts Besseres als die Arbeit zu Hause. Ich verstehe nicht, warum noch jemand ins Büro fährt!',
      points: [
        Phrase(
          'Schreiben Sie, ob Sie Olivers Meinung teilen.',
          'اكتب هل تشارك [[Oliver]] رأيه.',
        ),
        Phrase(
          'Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.',
          'علّل رأيك واحكِ عن تجربتك.',
        ),
      ],
      model: [
        'Oliver schreibt, dass es nichts Besseres als die Arbeit zu Hause gibt. Damit bin ich nur zum Teil einverstanden.',
        'Einerseits spart man viel Zeit, weil man nicht zur Arbeit fahren muss. Das finde ich auch gut.',
        'Andererseits fehlt der Kontakt zu den Kollegen. Letztes Jahr habe ich drei Monate nur zu Hause gearbeitet und mich oft allein gefühlt.',
        'Außerdem ist es nicht für alle möglich: Eine Ärztin oder ein Busfahrer kann nicht von zu Hause arbeiten.',
        'Am besten ist deshalb meiner Meinung nach eine Mischung: zwei Tage zu Hause und drei Tage im Büro.',
      ],
      modelTranslation: 'يكتب أوليفر أنه لا شيء أفضل من العمل في البيت. أوافقه جزئياً فقط. من جهة يوفّر الإنسان وقتاً كثيراً، لأنه لا يحتاج إلى أن يسافر إلى العمل. هذا يعجبني أيضاً. ومن جهة أخرى ينقص التواصل مع الزملاء. في العام الماضي عملت ثلاثة أشهر في البيت فقط، وشعرت كثيراً بالوحدة. وهو أيضاً غير ممكن للجميع: الطبيبة أو سائق الحافلة لا يستطيعان أن يعملا من البيت. لذلك الأفضل في رأيي هو المزج: يومان في البيت وثلاثة أيام في المكتب.',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تقول إنك توافق جزئياً؟',
          answer: 'Damit bin ich nur zum Teil einverstanden.',
          distractors: [
            'Damit bin ich völlig einverstanden.',
            'Das sehe ich ganz anders.',
            'Das ist mir egal.',
          ],
          optionsAreGerman: true,
          explanation: '[[zum Teil]] تعني جزئياً، و[[einverstanden sein mit]] تأخذ [[damit]] للأشياء.',
        ),
      ],
      message: 'Viele Firmen erlauben die Arbeit zu Hause. Ich finde das gut, ___ ich selbst lieber im Büro arbeite. Zu Hause kann ich ___ schlecht konzentrieren. ___ sollte jeder selbst entscheiden dürfen.',
      gaps: [
        WritingGap(
          answer: 'obwohl',
          distractors: ['weil', 'trotzdem'],
          explanation: 'تعارض مع الفعل في الآخر: [[obwohl]]. بعد [[trotzdem]] يأتي الفعل مباشرة.',
        ),
        WritingGap(
          answer: 'mich',
          distractors: ['mir', 'sich'],
          explanation:
              '[[sich konzentrieren]] مع [[ich]]: [[mich]] في [[Akkusativ]].',
        ),
        WritingGap(
          answer: 'Trotzdem',
          distractors: ['Obwohl', 'Denn'],
          explanation: 'بعدها الفعل [[sollte]] مباشرة، إذن [[trotzdem]].',
        ),
      ],
    ),
    ...schreibenB1Part2Daily,
  ],
);

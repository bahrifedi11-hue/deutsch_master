import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام B1 (الجزء 2): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenB1Part2Daily = [
  WritingUnit(
    id: 'schreiben-b1-2-04',
    titleGerman: 'Hausaufgaben abschaffen?',
    title: 'هل نلغي الواجبات المنزلية؟',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Hausaufgaben abschaffen?“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «هل نلغي الواجبات المنزلية؟». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Marion, 20:15 Uhr: Hausaufgaben sind sinnlos. Mein Sohn sitzt jeden Nachmittag drei Stunden am Schreibtisch und hat keine Zeit zum Spielen.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Marion schreibt, dass ihr Sohn jeden Tag drei Stunden Hausaufgaben macht. Das finde ich auch zu viel.',
      'Trotzdem bin ich nicht dafür, sie ganz abzuschaffen. Wer zu Hause übt, versteht den Unterricht besser und lernt, selbstständig zu arbeiten.',
      'Meine Tochter hatte zum Beispiel Probleme mit Mathematik. Erst durch kurze Übungen am Nachmittag wurde sie sicherer.',
      'Wichtig ist meiner Meinung nach die Menge: Eine halbe Stunde am Tag genügt, und am Wochenende sollten Kinder frei haben.',
      'Dann bleibt genug Zeit zum Spielen, denn auch dabei lernt man viel.',
    ],
    modelTranslation: 'تكتب ماريون أن ابنها يعمل كل يوم ثلاث ساعات في الواجبات المنزلية. أجد ذلك كثيراً أنا أيضاً. مع ذلك لست مع إلغائها تماماً. من يتدرّب في البيت يفهم الدروس أفضل ويتعلّم أن يعمل وحده. ابنتي مثلاً كانت لديها صعوبات في الرياضيات. لم تصبح أكثر ثقة إلا بتمارين قصيرة بعد الظهر. المهمّ في رأيي هو الكمّية: نصف ساعة في اليوم تكفي، ويجب أن يكون الأطفال أحراراً في عطلة نهاية الأسبوع. عندها يبقى وقت كافٍ للعب، فالإنسان يتعلّم منه الكثير أيضاً.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich finde, dass Kinder mehr spielen sollten.',
        distractors: [
          'Ich finde, dass Kinder sollten mehr spielen.',
          'Ich finde, Kinder mehr spielen sollten.',
          'Ich finde, dass sollten Kinder mehr spielen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass Kinder mehr spielen sollten]].',
      ),
    ],
    message: 'Ich bin ___, dass jedes Kind ein Instrument lernt. Musik macht Freude und ___ das Gedächtnis. Natürlich darf man niemanden dazu ___. Der Spaß sollte am wichtigsten sein.',
    gaps: [
      WritingGap(
        answer: 'dafür',
        distractors: ['davon', 'darum'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[ich bin dafür, dass …]].',
      ),
      WritingGap(
        answer: 'trainiert',
        distractors: ['trainieren', 'trainierst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Musik trainiert]].',
      ),
      WritingGap(
        answer: 'zwingen',
        distractors: ['gezwungen', 'zu zwingen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf … zwingen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-05',
    titleGerman: 'Einkaufen am Sonntag',
    title: 'التسوّق يوم الأحد',
    situation: Phrase(
      'Im Radio wurde über das Thema „Einkaufen am Sonntag“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «التسوّق يوم الأحد». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Detlef, 11:30 Uhr: Ich arbeite die ganze Woche bis abends. Warum sind die Geschäfte am Sonntag zu? Das ist doch altmodisch!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.',
        'علّل رأيك وقارن ببلدك.',
      ),
    ],
    model: [
      'Ich kann Detlef gut verstehen, denn ich arbeite auch oft lange. Trotzdem sehe ich das Thema anders.',
      'In meiner Heimat sind die Geschäfte jeden Tag offen. Das ist praktisch, aber mein Onkel hatte einen Laden und deshalb nie Zeit für seine Kinder.',
      'Am Anfang fand ich den ruhigen Sonntag in Deutschland langweilig. Heute genieße ich ihn: Man trifft Freunde, geht spazieren oder schläft einfach aus.',
      'Außerdem brauchen auch Verkäuferinnen einen freien Tag mit der Familie.',
      'Mein Vorschlag: Die Geschäfte könnten samstags länger öffnen. So hätten alle etwas davon.',
    ],
    modelTranslation: 'أفهم ديتلف جيداً، لأني أعمل أيضاً كثيراً حتى وقت متأخّر. مع ذلك أرى الموضوع بطريقة أخرى. المتاجر في بلدي مفتوحة كل يوم. هذا عملي، لكن عمّي كان لديه دكّان، ولذلك لم يكن لديه وقت لأطفاله أبداً. في البداية وجدت يوم الأحد الهادئ في ألمانيا مملاً. اليوم أستمتع به: يلتقي الإنسان بالأصدقاء، أو يتنزّه، أو ينام ببساطة حتى يشبع. والبائعات أيضاً يحتجن إلى يوم حرّ مع العائلة. اقتراحي: يمكن أن تفتح المتاجر يوم السبت مدّة أطول. هكذا يستفيد الجميع.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Meiner Ansicht nach braucht jeder einen freien Tag.',
        distractors: [
          'Meine Ansicht nach braucht jeder einen freien Tag.',
          'Meiner Ansicht nach jeder braucht einen freien Tag.',
          'Nach meiner Ansicht jeder einen freien Tag braucht.',
        ],
        optionsAreGerman: true,
        explanation: '[[nach]] بعد الكلمة مع [[Dativ]]، ثم الفعل في المكان الثاني: [[meiner Ansicht nach braucht …]].',
      ),
    ],
    message: 'Ich kaufe lieber auf dem Markt ein ___ im Supermarkt. Dort ist das Obst frischer, und man kann mit den Verkäufern ___. ___ ist der Markt nur zweimal pro Woche geöffnet.',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'denn'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[lieber auf dem Markt als im Supermarkt]].',
      ),
      WritingGap(
        answer: 'reden',
        distractors: ['redet', 'geredet'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[man kann … reden]].',
      ),
      WritingGap(
        answer: 'Leider',
        distractors: ['Gern', 'Endlich'],
        explanation: '[[leider]] تعبّر عن الأسف، وبعدها يأتي الفعل: [[Leider ist der Markt …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-06',
    titleGerman: 'Haustiere in der Stadt',
    title: 'الحيوانات الأليفة في المدينة',
    situation: Phrase(
      'In einem Forum wird über das Thema „Haustiere in der Stadt“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع «الحيوانات الأليفة في المدينة». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Ingrid, 8:47 Uhr: Hunde gehören aufs Land! In einer kleinen Stadtwohnung können sie nicht glücklich sein.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Ingrid meint, dass Hunde nur auf dem Land glücklich sind. Zum Teil hat sie recht, denn Tiere brauchen viel Platz und frische Luft.',
      'Ich glaube aber, dass die Menschen wichtiger sind als die Wohnung. Ein Hund auf dem Land, der immer allein ist, leidet auch.',
      'Meine Nachbarin hat zum Beispiel nur zwei Zimmer. Sie geht aber dreimal am Tag mit ihrem Hund in den Park. Er ist gesund und sehr fröhlich.',
      'Bevor man ein Tier kauft, sollte man sich deshalb fragen: Habe ich genug Zeit?',
      'Wer die nicht hat, sollte lieber ein Plüschtier nehmen!',
    ],
    modelTranslation: 'ترى إنغريد أن الكلاب سعيدة في الريف فقط. هي على حق جزئياً، لأن الحيوانات تحتاج إلى مكان واسع وهواء نقي. لكني أعتقد أن الناس أهمّ من الشقّة. الكلب الذي يعيش في الريف وهو وحيد دائماً يعاني أيضاً. جارتي مثلاً لديها غرفتان فقط. لكنها تذهب مع كلبها ثلاث مرّات في اليوم إلى الحديقة. هو في صحّة جيدة ومرح جداً. لذلك على الإنسان أن يسأل نفسه قبل أن يشتري حيواناً: هل لديّ وقت كافٍ؟ ومن ليس لديه وقت، فالأفضل أن يأخذ دمية محشوّة!',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich bin anderer Meinung als Ingrid.',
        distractors: [
          'Ich habe anderer Meinung als Ingrid.',
          'Ich bin andere Meinung wie Ingrid.',
          'Ich bin eine andere Meinung als Ingrid.',
        ],
        optionsAreGerman: true,
        explanation: '[[Meinung]] هنا في [[Genitiv]] بلا أداة، فتأخذ الصفة [[-er]]: [[anderer Meinung sein]].',
      ),
    ],
    message: 'Viele Kinder wünschen sich ein Tier. Die Eltern sollten vorher erklären, ___ viel Arbeit das ist. Ein Tier darf man nicht einfach ___, wenn es stört. ___ man unsicher ist, kann man zuerst im Tierheim helfen.',
    gaps: [
      WritingGap(
        answer: 'wie',
        distractors: ['was', 'so'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie viel Arbeit das ist]].',
      ),
      WritingGap(
        answer: 'weggeben',
        distractors: ['weggegeben', 'wegzugeben'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf … weggeben]].',
      ),
      WritingGap(
        answer: 'Wenn',
        distractors: ['Als', 'Ob'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[Wenn man unsicher ist]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-07',
    titleGerman: 'Freizeitstress bei Kindern',
    title: 'أوقات فراغ الأطفال المزدحمة',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Freizeitstress bei Kindern“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «أوقات فراغ الأطفال المزدحمة». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Carsten, 13:22 Uhr: Meine Tochter hat montags Ballett, dienstags Klavier, donnerstags Tennis und samstags Chinesisch. So wird aus ihr etwas!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.',
        'علّل رأيك وقدّم اقتراحاً.',
      ),
    ],
    model: [
      'Carsten hat für seine Tochter jeden Tag etwas geplant. Er meint es sicher gut, aber ich finde das übertrieben.',
      'Kinder brauchen auch Zeit, in der sie gar nichts tun müssen. Nur wenn ihnen langweilig ist, kommen sie auf eigene Ideen.',
      'Als Kind habe ich nachmittags einfach mit den Nachbarskindern gespielt. Dabei habe ich gelernt, zu teilen, zu streiten und mich wieder zu versöhnen.',
      'Mein Vorschlag wäre: höchstens zwei Kurse pro Woche, und die Tochter darf sie selbst aussuchen.',
      'Vielleicht mag sie Ballett gar nicht. Hat Carsten sie eigentlich schon einmal gefragt?',
    ],
    modelTranslation: 'خطّط كارستن لابنته شيئاً كل يوم. نيّته طيّبة بالتأكيد، لكني أجد ذلك مبالغاً فيه. الأطفال يحتاجون أيضاً إلى وقت لا يجب عليهم فيه أن يفعلوا أي شيء. عندما يشعرون بالملل فقط تأتيهم أفكار خاصة بهم. في طفولتي كنت ألعب بعد الظهر ببساطة مع أطفال الجيران. وتعلّمت بذلك أن أتقاسم وأتخاصم وأتصالح من جديد. اقتراحي: دورتان في الأسبوع على الأكثر، والابنة تختارهما بنفسها. ربما لا تحبّ الباليه أبداً. هل سألها كارستن مرّة؟',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich halte das für einen Fehler.',
        distractors: [
          'Ich halte das ein Fehler.',
          'Ich halte das für ein Fehler.',
          'Ich halte das als einen Fehler.',
        ],
        optionsAreGerman: true,
        explanation:
            'بعد [[für]] يأتي [[Akkusativ]]: [[für einen Fehler halten]].',
      ),
    ],
    message: '___ mein Sohn klein war, durfte er selbst entscheiden, was er spielt. Er hat viele Dinge ausprobiert, ___ sie immer zu Ende zu machen. Das ist kein Problem, ___ so findet man sein Talent.',
    gaps: [
      WritingGap(
        answer: 'Als',
        distractors: ['Wenn', 'Ob'],
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[Als mein Sohn klein war]].',
      ),
      WritingGap(
        answer: 'ohne',
        distractors: ['um', 'damit'],
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne sie zu Ende zu machen]].',
      ),
      WritingGap(
        answer: 'denn',
        distractors: ['weil', 'deshalb'],
        explanation: '[[denn]] تذكر السبب، والفعل بعدها في مكانه العادي: [[denn so findet man sein Talent]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-08',
    titleGerman: 'Bargeld oder Karte?',
    title: 'نقداً أم بالبطاقة؟',
    situation: Phrase(
      'Im Radio wurde über das Thema „Bargeld oder Karte?“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «نقداً أم بالبطاقة؟». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Hartmut, 7:55 Uhr: Bargeld sollte man abschaffen. Mit der Karte geht alles schneller, und niemand kann mir das Portemonnaie leeren.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Hartmut möchte das Bargeld abschaffen. Ich bezahle selbst meistens mit der Karte, aber diese Idee gefällt mir nicht.',
      'Natürlich hat die Karte einen großen Vorteil: Man muss kein Kleingeld suchen und kommt an der Kasse schneller voran.',
      'Aber es gibt auch einen Nachteil. Meine Oma ist 82 und zahlt nur bar, weil sie dann genau sieht, wie viel sie ausgibt. Was soll sie ohne Bargeld machen?',
      'Außerdem funktioniert die Technik nicht immer. Letzte Woche war das Kartengerät im Supermarkt kaputt.',
      'Am besten ist es deshalb, wenn jeder selbst wählen darf.',
    ],
    modelTranslation: 'يريد هارتموت أن يلغي النقد. أنا نفسي أدفع غالباً بالبطاقة، لكن هذه الفكرة لا تعجبني. طبعاً للبطاقة ميزة كبيرة: لا يحتاج الإنسان إلى أن يبحث عن قطع نقدية، ويتقدّم في الصندوق أسرع. لكن هناك عيباً أيضاً. جدّتي عمرها 82 ولا تدفع إلا نقداً، لأنها ترى عندها بالضبط كم تنفق. ماذا تفعل بلا نقد؟ ثم إن التقنية لا تعمل دائماً. في الأسبوع الماضي كان جهاز البطاقات في السوبرماركت معطّلاً. لذلك الأفضل أن يختار كل واحد بنفسه.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ein Nachteil ist, dass man leicht zu viel ausgibt.',
        distractors: [
          'Ein Nachteil ist, dass man gibt leicht zu viel aus.',
          'Ein Nachteil ist, dass leicht man zu viel ausgibt.',
          'Ein Nachteil ist, weil man leicht zu viel ausgibt.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass man zu viel ausgibt]].',
      ),
    ],
    message: 'Früher hat man alles bar ___. Heute kann man sogar mit der Uhr zahlen. Das ist bequem, ___ manchmal verliere ich den Überblick. Darum schreibe ich mir am Abend auf, ___ ich gekauft habe.',
    gaps: [
      WritingGap(
        answer: 'bezahlt',
        distractors: ['bezahlen', 'zahlte'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … bezahlt]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['sondern', 'denn'],
        explanation: '[[aber]] تربط بين فكرتين متعارضتين: [[aber manchmal verliere ich …]].',
      ),
      WritingGap(
        answer: 'was',
        distractors: ['dass', 'wer'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[was ich gekauft habe]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-09',
    titleGerman: 'Weniger Fleisch essen',
    title: 'أكل لحم أقلّ',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Weniger Fleisch essen“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «أكل لحم أقلّ». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Wolfgang, 19:40 Uhr: Ohne Fleisch werde ich nicht satt. Diese Diskussion geht mir auf die Nerven. Jeder soll essen, was er will!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.',
        'علّل رأيك واحكِ عن تجربتك.',
      ),
    ],
    model: [
      'Wolfgang findet, dass jeder essen soll, was er will. Im Prinzip stimme ich ihm zu, denn Verbote bringen wenig.',
      'Trotzdem sollten wir über unser Essen nachdenken. Weniger Fleisch ist gesünder und schützt das Klima.',
      'Früher gab es bei uns jeden Tag Fleisch. Vor einem Jahr haben meine Frau und ich zwei Tage pro Woche ohne Fleisch ausprobiert. Am Anfang fehlte mir etwas, aber dann entdeckte ich tolle Gerichte mit Linsen und Bohnen. Satt werde ich davon auch!',
      'Vielleicht probiert Wolfgang das einmal. Ich schicke ihm gern ein Rezept.',
      'Man muss ja nicht gleich Vegetarier werden.',
    ],
    modelTranslation: 'يرى فولفغانغ أن على كل واحد أن يأكل ما يريد. أوافقه من حيث المبدأ، لأن المنع لا يفيد كثيراً. مع ذلك علينا أن نفكّر في طعامنا. اللحم الأقلّ أكثر صحّة ويحمي المناخ. كان لدينا سابقاً لحم كل يوم. قبل سنة جرّبت مع زوجتي يومين في الأسبوع بلا لحم. في البداية كان ينقصني شيء، لكني اكتشفت بعدها أطباقاً رائعة بالعدس والفاصوليا. وأشبع منها أيضاً! ربما يجرّب فولفغانغ ذلك مرّة. أرسل إليه وصفة بسرور. فلا يجب أن يصبح الإنسان نباتياً في الحال.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Da stimme ich dir völlig zu.',
        distractors: [
          'Da stimme ich dich völlig zu.',
          'Da ich stimme dir völlig zu.',
          'Da zustimme ich dir völlig.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[ich stimme dir zu]].',
      ),
    ],
    message: 'Obst und Gemüse aus der Region sind gesund. ___ kosten sie oft mehr als Produkte aus dem Ausland. Ich kaufe sie trotzdem, ___ ich die Bauern unterstützen möchte. Man kann viel Geld sparen, ___ man selbst kocht.',
    gaps: [
      WritingGap(
        answer: 'Allerdings',
        distractors: ['Obwohl', 'Denn'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[Allerdings kosten sie mehr]].',
      ),
      WritingGap(
        answer: 'weil',
        distractors: ['obwohl', 'damit'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil ich … unterstützen möchte]].',
      ),
      WritingGap(
        answer: 'indem',
        distractors: ['damit', 'obwohl'],
        explanation: '[[indem]] تشرح الطريقة، والفعل في آخر الجملة: [[indem man selbst kocht]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-10',
    titleGerman: 'Jugendliche und Nebenjobs',
    title: 'المراهقون والعمل بعد المدرسة',
    situation: Phrase(
      'In einem Forum wird über das Thema „Jugendliche und Nebenjobs“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع «المراهقون والعمل بعد المدرسة». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Beate, 16:05 Uhr: Mein Sohn ist 16 und will im Supermarkt arbeiten. Ich finde, Schüler sollen lernen und nicht Regale füllen.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Beate möchte nicht, dass ihr Sohn neben der Schule arbeitet. Ihre Sorge kann ich verstehen, denn die Schule ist wichtig.',
      'Ich bin aber der Meinung, dass ein kleiner Job viele Vorteile hat. Jugendliche lernen, pünktlich zu sein und mit Geld umzugehen.',
      'Mit sechzehn habe ich selbst samstags in einer Bäckerei geholfen. Dort habe ich gelernt, freundlich mit schwierigen Kunden zu sprechen. Das hilft mir heute noch.',
      'Natürlich darf die Arbeit nicht zu viel werden. Sechs Stunden pro Woche sind genug.',
      'Wenn die Noten schlechter werden, kann der Sohn ja wieder aufhören.',
    ],
    modelTranslation: 'لا تريد بياته أن يعمل ابنها إلى جانب المدرسة. أفهم قلقها، لأن المدرسة مهمّة. لكني أرى أن للعمل الصغير ميزات كثيرة. يتعلّم المراهقون أن يكونوا دقيقين في المواعيد وأن يتصرّفوا في المال. عندما كنت في السادسة عشرة ساعدت أنا نفسي أيام السبت في مخبز. تعلّمت هناك أن أتحدّث بلطف مع زبائن صعبين. ما زال ذلك يفيدني اليوم. طبعاً يجب ألا يصبح العمل كثيراً. ستّ ساعات في الأسبوع تكفي. وإذا ساءت الدرجات، يستطيع الابن أن يتوقّف من جديد.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich sehe das genauso wie Beate.',
        distractors: [
          'Ich sehe das genauso als Beate.',
          'Ich sehe das so genau wie Beate ist.',
          'Ich das genauso sehe wie Beate.',
        ],
        optionsAreGerman: true,
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[genauso wie]].',
      ),
    ],
    message: 'Mit fünfzehn habe ich in den Ferien Zeitungen ___. Das war anstrengend, aber ich konnte mir ___ dem Geld ein Fahrrad kaufen. Heute rate ich jedem Jugendlichen, so etwas ___.',
    gaps: [
      WritingGap(
        answer: 'ausgetragen',
        distractors: ['austragen', 'trägt aus'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … ausgetragen]].',
      ),
      WritingGap(
        answer: 'von',
        distractors: ['für', 'aus'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[von dem Geld etwas kaufen]].',
      ),
      WritingGap(
        answer: 'auszuprobieren',
        distractors: ['ausprobieren', 'zu ausprobieren'],
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[auszuprobieren]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-11',
    titleGerman: 'Fernsehen beim Abendessen',
    title: 'التلفاز أثناء العشاء',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Fernsehen beim Abendessen“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «التلفاز أثناء العشاء». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Ulrike, 21:10 Uhr: Bei uns läuft beim Essen immer der Fernseher. So streitet sich wenigstens niemand!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Ulrikes Kommentar hat mich zum Lachen gebracht. Ganz einverstanden bin ich trotzdem nicht.',
      'Es stimmt, dass man vor dem Fernseher nicht streitet. Man redet aber auch nicht miteinander, und das finde ich schade.',
      'Für viele Familien ist das Abendessen die einzige Zeit, in der alle zusammen sind. Bei uns erzählt jeder, was am Tag gut und was schlecht war. So habe ich erfahren, dass mein Sohn in der Schule Probleme hatte.',
      'Außerdem isst man vor dem Bildschirm oft zu viel, weil man nicht aufpasst.',
      'Ein kleiner Streit am Tisch ist also besser als gar kein Gespräch.',
    ],
    modelTranslation: 'أضحكني تعليق أولريكه. مع ذلك لا أوافقها تماماً. صحيح أن الإنسان لا يتخاصم أمام التلفاز. لكنه لا يتحدّث مع غيره أيضاً، وأجد ذلك مؤسفاً. العشاء لعائلات كثيرة هو الوقت الوحيد الذي يكون فيه الجميع معاً. عندنا يحكي كل واحد ما كان جيداً وما كان سيئاً في اليوم. هكذا عرفت أن ابني كانت لديه مشكلات في المدرسة. ثم إن الإنسان يأكل أمام الشاشة كثيراً، لأنه لا ينتبه. إذن خصام صغير على المائدة أفضل من لا حديث أبداً.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich finde es schade, dass niemand mehr redet.',
        distractors: [
          'Ich finde es schade, dass niemand redet mehr nicht.',
          'Ich finde schade es, dass niemand mehr redet.',
          'Ich finde es schade, niemand mehr redet.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass niemand mehr redet]].',
      ),
    ],
    message: 'Die Zeit, ___ ich vor dem Fernseher verbringe, ist kürzer geworden. Statt Serien zu ___, lese ich jetzt. Seitdem ich das mache, schlafe ich viel ___.',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'das'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Zeit, die ich verbringe]].',
      ),
      WritingGap(
        answer: 'sehen',
        distractors: ['gesehen', 'sehe'],
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[statt Serien zu sehen]].',
      ),
      WritingGap(
        answer: 'besser',
        distractors: ['gut', 'am besten'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[viel besser]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-12',
    titleGerman: 'Fahrradhelm als Pflicht',
    title: 'خوذة الدراجة إجبارية',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Fahrradhelm als Pflicht“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «خوذة الدراجة إجبارية». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Bernd, 18:20 Uhr: Ein Helm sieht dumm aus und macht die Haare kaputt. Eine Pflicht wäre wirklich das Letzte!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Bernd schreibt, dass ein Helm dumm aussieht. Das mag sein, aber für mich ist das kein gutes Argument.',
      'Ein Unfall sieht nämlich noch viel schlimmer aus! Vor zwei Jahren wurde mein Bruder auf dem Weg zur Arbeit von einem Auto angefahren. Sein Helm war danach kaputt, sein Kopf zum Glück nicht.',
      'Seitdem fahre ich nie mehr ohne Helm. Eine Pflicht für Kinder würde ich deshalb sofort unterstützen.',
      'Bei Erwachsenen bin ich nicht so sicher. Vielleicht würden dann einige lieber wieder das Auto nehmen.',
      'Mein Tipp für Bernd: Es gibt inzwischen auch sehr schöne Helme.',
    ],
    modelTranslation: 'يكتب بيرند أن الخوذة تبدو سخيفة. ربما، لكن هذه ليست حجّة جيدة عندي. فالحادث يبدو أسوأ بكثير! قبل سنتين صدمت سيارة أخي في طريقه إلى العمل. تحطّمت خوذته بعدها، أمّا رأسه فلحسن الحظ لا. منذ ذلك الوقت لا أركب الدراجة أبداً بلا خوذة. لذلك أؤيّد فوراً أن تكون إجبارية للأطفال. أمّا مع الكبار فلست متأكّداً. ربما يفضّل بعضهم عندها أن يأخذوا السيارة من جديد. نصيحتي لبيرند: توجد الآن أيضاً خوذ جميلة جداً.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تذكر السبب؟',
        answer: 'Ich trage einen Helm, um mich zu schützen.',
        distractors: [
          'Ich trage einen Helm, um zu mich schützen.',
          'Ich trage einen Helm, um mich schützen.',
          'Ich trage einen Helm, damit mich zu schützen.',
        ],
        optionsAreGerman: true,
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um mich zu schützen]].',
      ),
    ],
    message: 'Auf unserer Straße ___ zu schnell gefahren. Die Kinder können dort nicht sicher spielen. Ich wünsche mir, dass die Stadt ein Schild ___. Wenn alle langsamer führen, ___ es weniger Unfälle.',
    gaps: [
      WritingGap(
        answer: 'wird',
        distractors: ['werden', 'ist'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[es wird gefahren]].',
      ),
      WritingGap(
        answer: 'aufstellt',
        distractors: ['stellt auf', 'aufstellen'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass die Stadt … aufstellt]].',
      ),
      WritingGap(
        answer: 'gäbe',
        distractors: ['gibt', 'gab'],
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[Wenn …, gäbe es weniger Unfälle]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-13',
    titleGerman: 'Großeltern als Babysitter',
    title: 'الجدّان جليسان للأطفال',
    situation: Phrase(
      'Im Radio wurde über das Thema „Großeltern als Babysitter“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «الجدّان جليسان للأطفال». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Gudrun, 10:32 Uhr: Ich bin 66 und liebe meine Enkel. Aber ich will nicht jeden Tag auf sie aufpassen. Ich habe mein Leben lang gearbeitet!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.',
        'علّل رأيك وقارن ببلدك.',
      ),
    ],
    model: [
      'Gudruns Beitrag hat mich zuerst überrascht. In meiner Heimat ist es ganz normal, dass die Großeltern jeden Tag für die Enkel da sind.',
      'Meine Oma hat uns zum Beispiel immer von der Schule abgeholt und für uns gekocht. Diese Zeit werde ich nie vergessen.',
      'Andererseits hat sie nie gesagt, dass sie müde ist. Heute glaube ich, dass sie sich oft eine Pause gewünscht hat.',
      'Deshalb finde ich es richtig, dass Gudrun ehrlich ist. Großeltern sind keine kostenlosen Babysitter.',
      'Am besten spricht die Familie offen darüber und vereinbart feste Tage. Dann freuen sich alle aufeinander.',
    ],
    modelTranslation: 'فاجأتني مشاركة غودرون أوّلاً. في بلدي من الطبيعي جداً أن يكون الجدّان كل يوم إلى جانب الأحفاد. جدّتي مثلاً كانت دائماً تأخذنا من المدرسة وتطبخ لنا. لن أنسى ذلك الوقت أبداً. من جهة أخرى لم تقل أبداً إنها متعبة. اليوم أعتقد أنها تمنّت كثيراً أن ترتاح. لذلك أجد من الصحيح أن تكون غودرون صريحة. الجدّان ليسا جليسين مجّانيين للأطفال. الأفضل أن تتحدّث العائلة عن ذلك بصراحة وتتّفق على أيام ثابتة. عندها يفرح الجميع باللقاء.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich finde es gut, offen darüber zu sprechen.',
        distractors: [
          'Ich finde es gut, offen darüber sprechen.',
          'Ich finde gut, es offen zu darüber sprechen.',
          'Ich finde es gut, offen zu sprechen über.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[es gut finden, … zu sprechen]].',
      ),
    ],
    message: 'Meine Eltern wohnen weit weg, ___ wir uns nur zweimal im Jahr sehen. Zum Glück gibt es Videoanrufe. Meine Mutter ___ den Kindern jeden Abend etwas vor. Ich bin froh, ___ sie sich so gut kennen.',
    gaps: [
      WritingGap(
        answer: 'sodass',
        distractors: ['obwohl', 'damit'],
        explanation: '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[sodass wir uns selten sehen]].',
      ),
      WritingGap(
        answer: 'liest',
        distractors: ['lest', 'lesen'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie liest … vor]].',
      ),
      WritingGap(
        answer: 'dass',
        distractors: ['ob', 'was'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[froh, dass sie sich kennen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-14',
    titleGerman: 'Urlaub im eigenen Land',
    title: 'عطلة في البلد نفسه',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Urlaub im eigenen Land“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «عطلة في البلد نفسه». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Cornelia, 15:48 Uhr: Warum müssen alle nach Thailand fliegen? In Deutschland gibt es auch schöne Seen und Berge.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Cornelia möchte, dass mehr Leute Urlaub in Deutschland machen. Ich finde, sie hat gute Argumente.',
      'Ein großer Vorteil ist, dass man nicht fliegen muss. Das ist besser für die Umwelt, und man ist schneller am Ziel. Letzten Sommer waren wir an einem See in Mecklenburg, nur zwei Stunden von Berlin entfernt. Es war herrlich ruhig.',
      'Einen Nachteil gibt es aber auch: das Wetter! Von sieben Tagen hat es an vier geregnet.',
      'Außerdem lernt man im Ausland andere Sprachen und Kulturen kennen.',
      'Ich würde deshalb abwechseln: ein Jahr zu Hause, ein Jahr weiter weg.',
    ],
    modelTranslation: 'تريد كورنيليا أن يقضي ناس أكثر عطلتهم في ألمانيا. أجد أن حججها جيدة. الميزة الكبيرة أن الإنسان لا يحتاج إلى الطائرة. هذا أفضل للبيئة، ويصل الإنسان أسرع. في الصيف الماضي كنّا عند بحيرة في مكلنبورغ، على بعد ساعتين فقط من برلين. كان الهدوء رائعاً. لكن هناك عيباً أيضاً: الطقس! أمطرت في أربعة أيام من سبعة. ثم إن الإنسان يتعرّف في الخارج على لغات وثقافات أخرى. لذلك أفضّل التناوب: سنة في البلد، وسنة أبعد من ذلك.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ein Vorteil ist, dass man Geld spart.',
        distractors: [
          'Ein Vorteil ist, dass man spart Geld.',
          'Ein Vorteil ist, dass Geld man spart.',
          'Ein Vorteil hat, dass man Geld spart.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass man Geld spart]].',
      ),
    ],
    message: 'Wir fahren jedes Jahr ans Meer. ___ Urlaub muss für mich gar nicht teuer sein. Man braucht nur gute Laune, ein Zelt ___ ein paar Freunde. ___ billiger der Urlaub ist, desto länger können wir bleiben!',
    gaps: [
      WritingGap(
        answer: 'Ein',
        distractors: ['Einen', 'Eine'],
        explanation: 'الفاعل في [[Nominativ]]: [[Ein Urlaub muss …]].',
      ),
      WritingGap(
        answer: 'und',
        distractors: ['denn', 'sondern'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ein Zelt und Freunde]].',
      ),
      WritingGap(
        answer: 'Je',
        distractors: ['Wie', 'So'],
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je billiger, desto länger]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-15',
    titleGerman: 'Pünktlichkeit',
    title: 'الدقّة في المواعيد',
    situation: Phrase(
      'In einem Forum wird über das Thema „Pünktlichkeit“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع «الدقّة في المواعيد». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Siegfried, 9:00 Uhr: Wer zu spät kommt, hat keinen Respekt vor anderen Menschen. Fünf Minuten sind schon zu viel!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.',
        'علّل رأيك وقارن ببلدك.',
      ),
    ],
    model: [
      'Siegfried hat seinen Beitrag genau um neun Uhr geschrieben. Das passt gut zum Thema!',
      'Ich finde Pünktlichkeit auch wichtig, vor allem bei der Arbeit. Wenn ein Kollege zu spät kommt, müssen alle anderen warten.',
      'Bei Freunden sehe ich das lockerer. Wenn man in meiner Heimat um acht eingeladen ist, kommt man gegen halb neun. Wer pünktlich ist, trifft den Gastgeber vielleicht noch unter der Dusche.',
      'Mit Respekt hat das wenig zu tun. Es ist einfach eine andere Gewohnheit.',
      'Wichtig ist nur, dass man kurz Bescheid sagt, wenn es länger dauert.',
    ],
    modelTranslation: 'كتب زيغفريد مشاركته في التاسعة تماماً. هذا يناسب الموضوع جيداً! أجد الدقّة في المواعيد مهمّة أيضاً، خاصة في العمل. إذا تأخّر زميل، فعلى كل الآخرين أن ينتظروا. مع الأصدقاء أنا أقلّ تشدّداً. إذا دُعي الإنسان في بلدي في الثامنة، يأتي نحو الثامنة والنصف. ومن يأتي في الموعد قد يجد صاحب الدعوة ما زال يستحمّ. لا علاقة كبيرة لذلك بالاحترام. هي ببساطة عادة أخرى. المهمّ فقط أن يخبر الإنسان غيره بسرعة عندما يتأخّر.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Das hat nichts mit Höflichkeit zu tun.',
        distractors: [
          'Das hat nichts von Höflichkeit zu tun.',
          'Das hat nichts mit Höflichkeit tun.',
          'Das ist nichts mit Höflichkeit zu tun.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[etwas zu tun haben mit]].',
      ),
    ],
    message: 'Mein Bus kommt oft zu spät. ___ gehe ich jeden Morgen zehn Minuten früher aus dem Haus. Mein Chef ist nämlich sehr streng, ___ um Pünktlichkeit geht. Einmal war er selbst zu spät. Das hat ___ gefreut!',
    gaps: [
      WritingGap(
        answer: 'Deshalb',
        distractors: ['Trotzdem', 'Weil'],
        explanation: '[[deshalb]] تذكر النتيجة ويأتي الفعل بعدها مباشرة: [[Deshalb gehe ich früher]].',
      ),
      WritingGap(
        answer: 'wenn es',
        distractors: ['ob es', 'dass es'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn es um Pünktlichkeit geht]].',
      ),
      WritingGap(
        answer: 'uns',
        distractors: ['wir', 'unser'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[Das hat uns gefreut]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-16',
    titleGerman: 'Taschengeld für Kinder',
    title: 'مصروف الأطفال',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Taschengeld für Kinder“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «مصروف الأطفال». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Jutta, 17:12 Uhr: Meine Kinder bekommen kein Taschengeld. Wenn sie etwas brauchen, kaufe ich es ihnen. Sie würden doch nur Süßigkeiten holen!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Jutta gibt ihren Kindern kein Taschengeld, weil sie nur Süßigkeiten kaufen würden. Das kann am Anfang wirklich passieren.',
      'Ich halte Taschengeld trotzdem für sinnvoll. Nur wer eigenes Geld hat, kann lernen, damit umzugehen.',
      'Mein Neffe hat zum Beispiel sein ganzes Geld am ersten Tag für Kaugummi ausgegeben. Danach musste er vier Wochen warten. Im nächsten Monat war er viel vorsichtiger!',
      'Natürlich muss es keine große Summe sein. Für ein Kind in der Grundschule reichen zwei Euro pro Woche.',
      'Fehler sind billiger, wenn man sie früh macht.',
    ],
    modelTranslation: 'لا تعطي يوتا أطفالها مصروفاً، لأنهم سيشترون به الحلويات فقط. قد يحدث ذلك فعلاً في البداية. مع ذلك أرى المصروف مفيداً. لا يتعلّم التصرّف في المال إلا من لديه مال خاص به. ابن أخي مثلاً أنفق كل نقوده في اليوم الأول على العلكة. بعدها كان عليه أن ينتظر أربعة أسابيع. في الشهر التالي كان أكثر حذراً بكثير! طبعاً لا يجب أن يكون المبلغ كبيراً. يكفي طفلاً في المدرسة الابتدائية يوروان في الأسبوع. الأخطاء أرخص عندما يرتكبها الإنسان مبكراً.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich halte diese Idee für sinnvoll.',
        distractors: [
          'Ich halte diese Idee sinnvoll.',
          'Ich halte dieser Idee für sinnvoll.',
          'Ich halte für sinnvoll diese Idee zu.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[halten für]].',
      ),
    ],
    message: 'Als Kind bekam ich jeden Samstag eine Mark. ___ für ein Fahrrad zu sparen, habe ich zwei Jahre lang nichts ausgegeben. Das Rad habe ich ___ noch! Kinder sollten früh lernen, ___ Dinge Geld kosten.',
    gaps: [
      WritingGap(
        answer: 'Um',
        distractors: ['Damit', 'Ohne'],
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um zu sparen]].',
      ),
      WritingGap(
        answer: 'immer',
        distractors: ['nie', 'schon'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[immer noch]].',
      ),
      WritingGap(
        answer: 'dass',
        distractors: ['ob', 'weil'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[lernen, dass Dinge Geld kosten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-17',
    titleGerman: 'Rauchen im Park',
    title: 'التدخين في الحديقة العامة',
    situation: Phrase(
      'In einem Forum wird über das Thema „Rauchen im Park“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع «التدخين في الحديقة العامة». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Norbert, 14:25 Uhr: Jetzt will die Stadt das Rauchen sogar im Park verbieten. Draußen stört es doch keinen Menschen!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.',
        'علّل رأيك وقدّم اقتراحاً.',
      ),
    ],
    model: [
      'Norbert glaubt, dass Rauchen im Park niemanden stört. Das sehe ich leider anders.',
      'Ich gehe fast täglich mit meiner kleinen Tochter auf den Spielplatz. Dort liegen überall Zigaretten im Sand. Einmal wollte sie sogar eine in den Mund stecken! Das ist gefährlich und eklig.',
      'Ein komplettes Verbot in allen Parks finde ich aber auch übertrieben, denn Raucher brauchen ebenfalls einen Platz.',
      'Ich schlage deshalb vor, dass man nur auf Spielplätzen und Liegewiesen nicht rauchen darf.',
      'Außerdem sollte die Stadt mehr Aschenbecher aufstellen. So wären alle zufrieden, hoffentlich auch Norbert.',
    ],
    modelTranslation: 'يعتقد نوربرت أن التدخين في الحديقة لا يزعج أحداً. للأسف أرى ذلك بطريقة أخرى. أذهب كل يوم تقريباً مع ابنتي الصغيرة إلى ساحة اللعب. هناك سجائر في الرمل في كل مكان. حتى إنها أرادت مرّة أن تضع واحدة في فمها! هذا خطير ومقرف. لكني أجد المنع الكامل في كل الحدائق مبالغاً فيه أيضاً، لأن المدخّنين يحتاجون إلى مكان كذلك. لذلك أقترح أن يُمنع التدخين فقط في ساحات اللعب والمروج. وعلى المدينة أن تضع منافض أكثر. هكذا يرضى الجميع، وأرجو أن يرضى نوربرت أيضاً.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح؟',
        answer: 'Ich schlage vor, dass man hier nicht raucht.',
        distractors: [
          'Ich vorschlage, dass man hier nicht raucht.',
          'Ich schlage vor, dass man raucht hier nicht.',
          'Ich schlage, dass man hier nicht raucht.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich schlage vor]].',
      ),
    ],
    message: 'In unserem Park ___ jeden Abend laute Musik gespielt. Die Nachbarn beschweren sich ___. Man könnte doch eine Zeit festlegen, ___ der Musik erlaubt ist, zum Beispiel bis acht Uhr.',
    gaps: [
      WritingGap(
        answer: 'wird',
        distractors: ['werden', 'hat'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[Musik wird gespielt]].',
      ),
      WritingGap(
        answer: 'darüber',
        distractors: ['dafür', 'daran'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich beschweren über]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['um', 'auf'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[eine Zeit, in der Musik erlaubt ist]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-18',
    titleGerman: 'Unterricht am Computer',
    title: 'التعليم عبر الحاسوب',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Unterricht am Computer“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «التعليم عبر الحاسوب». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Anke, 20:58 Uhr: Mein Englischkurs findet nur noch online statt. Perfekt! Ich lerne im Schlafanzug und spare die Fahrt.',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Ich musste lachen, als ich Ankes Kommentar las. Im Schlafanzug habe ich nämlich auch schon gelernt!',
      'Der größte Vorteil von Onlinekursen ist die Zeit, die man spart. Für Menschen, die auf dem Land wohnen oder kleine Kinder haben, ist das ideal.',
      'Trotzdem fehlt mir etwas. In meinem Onlinekurs hatten viele ihre Kamera aus, und ich kannte am Ende keinen einzigen Namen. In der Pause konnte man nicht zusammen Kaffee trinken.',
      'Eine Sprache lernt man aber mit Menschen.',
      'Für mich wäre deshalb ein gemischter Kurs am besten: einmal pro Woche online und einmal in der Schule.',
    ],
    modelTranslation: 'ضحكت عندما قرأت تعليق أنكه. فأنا أيضاً تعلّمت مرّة بملابس النوم! أكبر ميزة لدورات الإنترنت هي الوقت الذي يوفّره الإنسان. هذا مثالي لمن يسكنون في الريف أو لديهم أطفال صغار. مع ذلك ينقصني شيء. في دورتي على الإنترنت أطفأ كثيرون الكاميرا، ولم أعرف في النهاية أي اسم. ولم يكن ممكناً أن نشرب القهوة معاً في الاستراحة. لكن اللغة يتعلّمها الإنسان مع الناس. لذلك تكون الدورة المختلطة أفضل لي: مرّة في الأسبوع على الإنترنت ومرّة في المدرسة.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Mir fehlt der Kontakt zu den anderen.',
        distractors: [
          'Ich fehle den Kontakt zu den anderen.',
          'Mir fehlt den Kontakt zu den anderen.',
          'Mich fehlt der Kontakt zu den anderen.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[mir fehlt …]].',
      ),
    ],
    message: 'Mit einer App lerne ich jeden Tag zehn neue Wörter. ___ ich im Bus sitze, wiederhole ich sie. Das Programm ist kostenlos, ___ die Werbung nervt. Für die Grammatik brauche ich aber einen Lehrer, ___ mir alles erklärt.',
    gaps: [
      WritingGap(
        answer: 'Während',
        distractors: ['Damit', 'Nachdem'],
        explanation: '[[während]] لحدثين في الوقت نفسه، والفعل في آخر الجملة: [[Während ich im Bus sitze]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['sondern', 'denn'],
        explanation:
            '[[aber]] تربط بين فكرتين متعارضتين: [[aber die Werbung nervt]].',
      ),
      WritingGap(
        answer: 'der',
        distractors: ['den', 'dem'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[einen Lehrer, der mir alles erklärt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-19',
    titleGerman: 'Tiere im Zoo',
    title: 'الحيوانات في حديقة الحيوان',
    situation: Phrase(
      'Im Radio wurde über das Thema „Tiere im Zoo“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «الحيوانات في حديقة الحيوان». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Manuela, 12:40 Uhr: Zoos sind Gefängnisse für Tiere. Man sollte sie alle schließen!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Manuela möchte alle Zoos schließen. Als Kind hätte ich wahrscheinlich geweint, denn ich liebte den Zoo in unserer Stadt.',
      'Heute sehe ich auch die Probleme. Ich erinnere mich an einen Eisbären, der den ganzen Tag im Kreis lief. Das hat mich traurig gemacht.',
      'Andererseits sind einige Tierarten in der Natur fast verschwunden und leben nur noch, weil Zoos sie schützen. Außerdem lernen Kinder dort, Tiere zu achten.',
      'Statt alle Zoos zu schließen, sollte man deshalb strenge Regeln einführen.',
      'Große Tiere wie Eisbären und Elefanten gehören meiner Meinung nach nicht in einen Käfig.',
    ],
    modelTranslation: 'تريد مانويلا أن تغلق كل حدائق الحيوان. في طفولتي كنت سأبكي على الأرجح، لأني كنت أحبّ حديقة الحيوان في مدينتنا. اليوم أرى المشكلات أيضاً. أتذكّر دبّاً قطبياً كان يدور طوال اليوم في حلقة. أحزنني ذلك. من جهة أخرى كادت بعض أنواع الحيوانات أن تختفي من الطبيعة، ولا تعيش إلا لأن حدائق الحيوان تحميها. ويتعلّم الأطفال هناك أيضاً أن يحترموا الحيوانات. لذلك بدل إغلاق كل الحدائق يجب وضع قواعد صارمة. الحيوانات الكبيرة مثل الدببة القطبية والفيلة لا مكان لها في رأيي في قفص.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Einerseits ist es schön, andererseits auch traurig.',
        distractors: [
          'Einerseits ist es schön, anderseits es ist auch traurig.',
          'Einerseits es ist schön, andererseits auch traurig.',
          'Einer ist es schön, anderer auch traurig.',
        ],
        optionsAreGerman: true,
        explanation: '[[einerseits … andererseits]]: وجهان لموضوع واحد: [[einerseits …, andererseits …]].',
      ),
    ],
    message: 'Ich erinnere mich gern ___ meinen ersten Besuch im Zoo. Besonders die Affen, ___ laut geschrien haben, fand ich lustig. Heute würde ich lieber Tiere in der Natur ___.',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich erinnern an]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'denen'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Affen, die geschrien haben]].',
      ),
      WritingGap(
        answer: 'beobachten',
        distractors: ['beobachtet', 'zu beobachten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … beobachten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-20',
    titleGerman: 'Kassen ohne Personal',
    title: 'صناديق دفع بلا موظّفين',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Kassen ohne Personal“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «صناديق دفع بلا موظّفين». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Dominik, 16:33 Uhr: Endlich kann man im Supermarkt selbst scannen und bezahlen. Kein Warten mehr und keine langweiligen Gespräche!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Dominik freut sich über die neuen Kassen im Supermarkt. Wenn ich nur eine Flasche Milch brauche, benutze ich sie auch gern.',
      'Der Vorteil ist klar: Es geht schneller, besonders am Abend, wenn alle einkaufen.',
      'Einen Nachteil sehe ich aber bei älteren Menschen. Mein Nachbar lebt allein, und die Kassiererin ist manchmal die einzige Person, mit der er am Tag spricht. Für ihn ist das kein langweiliges Gespräch!',
      'Außerdem könnten viele Menschen ihre Arbeit verlieren.',
      'Ich hoffe deshalb, dass es immer beide Möglichkeiten gibt. Dann findet jeder die Kasse, die zu ihm passt.',
    ],
    modelTranslation: 'يفرح دومينيك بالصناديق الجديدة في السوبرماركت. عندما لا أحتاج إلا إلى زجاجة حليب أستعملها أنا أيضاً بسرور. الميزة واضحة: الأمر أسرع، خاصة في المساء عندما يتسوّق الجميع. لكني أرى عيباً لكبار السن. يعيش جاري وحده، وأحياناً تكون موظّفة الصندوق الشخص الوحيد الذي يتحدّث معه في اليوم. هذا ليس حديثاً مملاً عنده! وقد يفقد أناس كثيرون عملهم أيضاً. لذلك أرجو أن تبقى الإمكانيتان دائماً. عندها يجد كل واحد الصندوق الذي يناسبه.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Das ist die Lösung, die mir am besten gefällt.',
        distractors: [
          'Das ist die Lösung, der mir am besten gefällt.',
          'Das ist die Lösung, die mich am besten gefällt.',
          'Das ist die Lösung, die gefällt mir am besten.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Lösung, die mir gefällt]].',
      ),
    ],
    message: 'Im neuen Café bestellt man ___ einem Bildschirm. Das geht schnell, aber mir fehlt die freundliche Bedienung. Letzte Woche habe ich den falschen Kuchen bekommen, und niemand war da, ___ ich fragen konnte. ___ ich nächstes Mal wieder hingehe, weiß ich nicht.',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['in', 'unter'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[an einem Bildschirm]].',
      ),
      WritingGap(
        answer: 'den',
        distractors: ['der', 'dem'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[niemand, den ich fragen konnte]].',
      ),
      WritingGap(
        answer: 'Ob',
        distractors: ['Dass', 'Wenn'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[Ob ich wieder hingehe, weiß ich nicht]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-21',
    titleGerman: 'Plastik verbieten',
    title: 'منع البلاستيك',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Plastik verbieten“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «منع البلاستيك». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Torsten, 22:03 Uhr: Erst die Tüten, dann die Strohhalme. Was wird als Nächstes verboten? Mein kleiner Becher ändert doch nichts an der Welt!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.',
        'علّل رأيك واحكِ عن تجربتك.',
      ),
    ],
    model: [
      'Torsten denkt, dass ein einzelner Becher nichts ändert. Das klingt logisch, aber leider denken Millionen Menschen genauso.',
      'Im letzten Sommer war ich mit meiner Familie am Meer. Nach einem Sturm lag der ganze Strand voller Flaschen und Tüten. Meine Kinder haben zwei Stunden lang gesammelt, und danach waren drei Säcke voll!',
      'Seitdem nehme ich immer einen eigenen Becher und eine Stofftasche mit. Das ist nicht schwer, man muss sich nur daran gewöhnen.',
      'Verbote finde ich nicht schön, aber manchmal helfen sie uns, eine schlechte Gewohnheit zu ändern.',
      'Vielleicht probiert Torsten es einmal ohne Strohhalm. Der Saft schmeckt genauso gut!',
    ],
    modelTranslation: 'يظنّ تورستن أن كوباً واحداً لا يغيّر شيئاً. يبدو ذلك منطقياً، لكن للأسف يفكّر ملايين الناس بالطريقة نفسها. في الصيف الماضي كنت مع عائلتي على البحر. بعد عاصفة كان الشاطئ كله مليئاً بالزجاجات والأكياس. جمع أطفالي ساعتين، وبعدها امتلأت ثلاثة أكياس كبيرة! منذ ذلك الوقت آخذ معي دائماً كوبي الخاص وحقيبة من القماش. ليس ذلك صعباً، يحتاج الإنسان فقط إلى أن يتعوّد عليه. لا أحبّ المنع، لكنه يساعدنا أحياناً على تغيير عادة سيئة. ربما يجرّب تورستن مرّة بلا مصّاصة. طعم العصير جيد بالقدر نفسه!',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich bin dagegen, alles zu verbieten.',
        distractors: [
          'Ich bin dagegen, alles verbieten.',
          'Ich bin gegen, alles zu verbieten.',
          'Ich bin dagegen, zu alles verbieten.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[Ich bin dagegen, …]].',
      ),
    ],
    message: 'Früher haben wir jede Woche zwei Kisten Wasser gekauft. ___ wir gelesen haben, dass das Wasser aus dem Hahn sehr gut ist, trinken wir nur noch das. So müssen wir weniger ___ und sparen Geld. Man gewöhnt sich schnell ___.',
    gaps: [
      WritingGap(
        answer: 'Seitdem',
        distractors: ['Bevor', 'Damit'],
        explanation: '[[seitdem]] تعني منذ ذلك الوقت وحتى الآن: [[Seitdem wir das gelesen haben]].',
      ),
      WritingGap(
        answer: 'tragen',
        distractors: ['getragen', 'zu tragen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[müssen … tragen]].',
      ),
      WritingGap(
        answer: 'daran',
        distractors: ['darauf', 'dafür'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich gewöhnen an]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-22',
    titleGerman: 'Alte Menschen am Steuer',
    title: 'كبار السن خلف المقود',
    situation: Phrase(
      'Im Radio wurde über das Thema „Alte Menschen am Steuer“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «كبار السن خلف المقود». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Yvonne, 8:15 Uhr: Mein Vater ist 84 und fährt noch Auto. Ich habe jedes Mal Angst! Ab 75 sollte jeder einen Test machen müssen.',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase('Nennen Sie Gründe und ein Beispiel.', 'اذكر أسباباً ومثالاً.'),
    ],
    model: [
      'Yvonnes Sorge kann ich sehr gut verstehen, denn ich kenne das Problem aus meiner eigenen Familie.',
      'Mein Großvater hat mit 80 zweimal ein Stoppschild übersehen. Zum Glück ist nichts passiert. Freiwillig wollte er den Führerschein aber nicht abgeben, weil es in seinem Dorf keinen Bus gibt.',
      'Ein Test für ältere Fahrer wäre meiner Meinung nach fair: Man prüft die Augen und die Reaktion, und wer gesund ist, darf weiterfahren.',
      'Allerdings machen auch junge Leute viele Fehler. Vielleicht sollte einfach jeder alle zehn Jahre einen Test machen.',
      'Und auf dem Land brauchen wir mehr Busse!',
    ],
    modelTranslation: 'أفهم قلق إيفون جيداً جداً، لأني أعرف هذه المشكلة من عائلتي. جدّي في الثمانين لم ينتبه مرّتين إلى إشارة قف. لحسن الحظ لم يحدث شيء. لكنه لم يرد أن يسلّم رخصته باختياره، لأنه لا توجد حافلة في قريته. اختبار للسائقين المسنّين سيكون في رأيي عادلاً: تُفحص العينان وسرعة ردّ الفعل، ومن كان في صحّة جيدة يُسمح له بأن يواصل القيادة. لكن الشباب أيضاً يرتكبون أخطاء كثيرة. ربما على كل واحد أن يجري اختباراً كل عشر سنوات. وفي الريف نحتاج إلى حافلات أكثر!',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Man sollte jeden gleich behandeln.',
        distractors: [
          'Man sollte jeder gleich behandeln.',
          'Man sollten jeden gleich behandeln.',
          'Man sollte jeden gleich behandelt.',
        ],
        optionsAreGerman: true,
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[jeden gleich behandeln]].',
      ),
    ],
    message: 'Meine Tante fährt sehr vorsichtig, ___ sie schon 79 ist. Nachts lässt sie das Auto aber ___. Sie sagt immer: „Ich fahre nur, ___ ich mich gut fühle.“ Das finde ich vernünftig.',
    gaps: [
      WritingGap(
        answer: 'obwohl',
        distractors: ['trotzdem', 'weshalb'],
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl sie schon 79 ist]].',
      ),
      WritingGap(
        answer: 'stehen',
        distractors: ['steht', 'zu stehen'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[das Auto stehen lassen]].',
      ),
      WritingGap(
        answer: 'wenn',
        distractors: ['als', 'ob'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn ich mich gut fühle]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-23',
    titleGerman: 'Du oder Sie im Büro?',
    title: '«أنت» أم «حضرتك» في المكتب؟',
    situation: Phrase(
      'In einem Forum wird über das Thema „Du oder Sie im Büro?“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع ««أنت» أم «حضرتك» في المكتب؟». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Eckhard, 10:18 Uhr: In unserer neuen Firma duzen sich alle, auch den Chef. Ich finde das respektlos. Ein „Sie“ schafft Ordnung.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und vergleichen Sie mit Ihrer Heimat.',
        'علّل رأيك وقارن ببلدك.',
      ),
    ],
    model: [
      'Eckhard findet es respektlos, wenn sich alle duzen. Dieses Thema war für mich am Anfang ein echtes Rätsel!',
      'In meiner Muttersprache sagt man zu fast jedem „du“, sogar zum Bürgermeister. Höflich ist man durch den Ton und nicht durch ein kleines Wort.',
      'In meiner Firma duzen wir uns auch. Trotzdem hören alle auf die Chefin, denn sie ist fair und kennt ihre Arbeit.',
      'Bei Kunden oder älteren Leuten sage ich natürlich „Sie“, um niemanden zu verletzen.',
      'Respekt zeigt man meiner Meinung nach vor allem, indem man pünktlich ist, zuhört und hilft.',
    ],
    modelTranslation: 'يجد إيكهارد أن من قلّة الاحترام أن يخاطب الجميع بعضهم بـ«أنت». كان هذا الموضوع في البداية لغزاً حقيقياً لي! في لغتي الأم يقول الإنسان «أنت» للجميع تقريباً، حتى لرئيس البلدية. يكون الإنسان مهذّباً بنبرته لا بكلمة صغيرة. في شركتي نخاطب بعضنا أيضاً بـ«أنت». مع ذلك يسمع الجميع كلام المديرة، لأنها عادلة وتعرف عملها. مع الزبائن أو كبار السن أستعمل طبعاً صيغة الاحترام حتى لا أجرح أحداً. يُظهر الإنسان الاحترام في رأيي خاصة عندما يأتي في الموعد ويصغي ويساعد.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Respekt ist wichtiger als die Anrede.',
        distractors: [
          'Respekt ist wichtiger wie die Anrede.',
          'Respekt ist mehr wichtig als die Anrede.',
          'Respekt ist am wichtigsten als die Anrede.',
        ],
        optionsAreGerman: true,
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[wichtiger als]].',
      ),
    ],
    message: 'In meiner alten Firma habe ich mit ___ Kollegen immer „Sie“ gesagt. Nach zehn Jahren hat er mir ___ das Du angeboten. Ich habe mich sehr ___ gefreut!',
    gaps: [
      WritingGap(
        answer: 'einem',
        distractors: ['einen', 'eines'],
        explanation:
            'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit einem Kollegen]].',
      ),
      WritingGap(
        answer: 'endlich',
        distractors: ['nie', 'bald'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[endlich das Du anbieten]].',
      ),
      WritingGap(
        answer: 'darüber',
        distractors: ['dafür', 'davon'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich freuen über]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-24',
    titleGerman: 'Vier Tage arbeiten',
    title: 'العمل أربعة أيام',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Vier Tage arbeiten“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «العمل أربعة أيام». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Kerstin, 7:20 Uhr: Vier Tage arbeiten und drei Tage frei, bei gleichem Lohn? Davon träume ich! Aber welcher Chef macht da mit?',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Kerstin träumt von einer Woche mit vier Arbeitstagen. Meine Firma macht tatsächlich seit einem halben Jahr mit!',
      'Der Vorteil ist groß: Am Freitag erledige ich alles, was sonst liegen bleibt. Am Wochenende habe ich dann wirklich Zeit für meine Familie. Außerdem sind weniger Kollegen krank.',
      'Es gibt aber auch einen Nachteil. An den vier Tagen ist der Druck höher, und die Kaffeepausen sind kürzer geworden.',
      'Für ein Büro ist das Modell sicher gut. In einem Krankenhaus wäre es schwieriger, weil dort Personal fehlt.',
      'Kerstin sollte ihrem Chef einfach einen Test für drei Monate vorschlagen.',
    ],
    modelTranslation: 'تحلم كيرستين بأسبوع فيه أربعة أيام عمل. شركتي تشارك في ذلك فعلاً منذ نصف سنة! الميزة كبيرة: أنجز يوم الجمعة كل ما يتأخّر عادة. وفي عطلة نهاية الأسبوع يكون لديّ حقاً وقت لعائلتي. وعدد الزملاء المرضى أقلّ أيضاً. لكن هناك عيباً كذلك. في الأيام الأربعة يكون الضغط أكبر، وصارت استراحات القهوة أقصر. هذا النموذج جيد لمكتب بالتأكيد. أمّا في مستشفى فسيكون أصعب، لأن الموظّفين هناك قليلون. على كيرستين أن تقترح على مديرها ببساطة تجربة لثلاثة أشهر.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Ich träume von mehr freier Zeit.',
        distractors: [
          'Ich träume über mehr freie Zeit.',
          'Ich träume von mehr freie Zeit.',
          'Ich träume mehr von freier Zeit zu haben.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[träumen von + Dativ]].',
      ),
    ],
    message: 'Seit ich Teilzeit arbeite, bin ich viel ___. Ich verdiene zwar weniger, ___ ich habe mehr vom Leben. Mein Mann sagt, ___ er das auch gern machen würde.',
    gaps: [
      WritingGap(
        answer: 'zufriedener',
        distractors: ['zufrieden', 'am zufriedensten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[viel zufriedener]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['oder', 'denn'],
        explanation: 'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[zwar …, aber …]].',
      ),
      WritingGap(
        answer: 'dass',
        distractors: ['ob', 'wenn'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[er sagt, dass …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-25',
    titleGerman: 'Noten in der Schule',
    title: 'الدرجات في المدرسة',
    situation: Phrase(
      'Sie haben im Fernsehen eine Diskussion zum Thema „Noten in der Schule“ gesehen. Auf der Internetseite der Sendung finden Sie diese Meinung. Schreiben Sie nun Ihre Meinung zum Thema.',
      'شاهدت في التلفاز نقاشاً عن موضوع «الدرجات في المدرسة». وجدت هذا الرأي في موقع البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Heike, 19:25 Uhr: Kinder brauchen Noten. Ohne Noten strengt sich doch niemand an! Das Leben ist auch nicht immer nett.',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.',
        'علّل رأيك واحكِ عن تجربتك.',
      ),
    ],
    model: [
      'Heike ist der Meinung, dass sich Kinder ohne Noten nicht anstrengen. Bei manchen stimmt das vielleicht, bei mir war es aber anders.',
      'In Kunst hatte ich immer eine Vier. Irgendwann glaubte ich, dass ich nicht malen kann, und hörte damit auf. Erst mit dreißig habe ich wieder angefangen, und heute hängen meine Bilder in einem Café!',
      'Eine Zahl erklärt nicht, was gut war und was man verbessern kann. Ein kurzes Gespräch hilft viel mehr.',
      'In den letzten Schuljahren sind Noten wohl notwendig, zum Beispiel für die Universität.',
      'Kleine Kinder sollten aber ohne Angst lernen dürfen.',
    ],
    modelTranslation: 'ترى هايكه أن الأطفال لا يجتهدون بلا درجات. ربما يصحّ ذلك مع بعضهم، لكن الأمر كان مختلفاً معي. في الرسم كانت درجتي ضعيفة دائماً. وفي وقت ما صرت أعتقد أني لا أعرف الرسم، فتوقّفت عنه. لم أبدأ من جديد إلا في الثلاثين، واليوم صوري معلّقة في مقهى! الرقم لا يشرح ما كان جيداً وما يمكن تحسينه. حديث قصير يفيد أكثر بكثير. في السنوات الدراسية الأخيرة تكون الدرجات ضرورية على الأرجح، للجامعة مثلاً. لكن يجب أن يُسمح للأطفال الصغار بأن يتعلّموا بلا خوف.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Aus meiner Sicht sind Gespräche wichtiger.',
        distractors: [
          'Aus meiner Sicht Gespräche sind wichtiger.',
          'Aus meine Sicht sind Gespräche wichtiger.',
          'Aus meiner Sicht sind Gespräche wichtig als.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[aus meiner Sicht]].',
      ),
    ],
    message: 'Unsere Lehrerin ___ früher unter jeden Text einen netten Satz. Das hat uns mehr geholfen ___ eine Note. Einmal stand da: „Du kannst es, ___ du langsamer schreibst.“',
    gaps: [
      WritingGap(
        answer: 'schrieb',
        distractors: ['schreibt', 'geschrieben'],
        explanation: 'ما كان في الماضي يُكتب بصيغة [[Präteritum]]: [[früher schrieb sie]].',
      ),
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'denn'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[mehr als eine Note]].',
      ),
      WritingGap(
        answer: 'wenn',
        distractors: ['ob', 'als'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn du langsamer schreibst]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-26',
    titleGerman: 'Nachrichten lesen',
    title: 'قراءة الأخبار',
    situation: Phrase(
      'In einem Forum wird über das Thema „Nachrichten lesen“ gesprochen. Sie lesen diesen Beitrag. Schreiben Sie nun Ihre Meinung zum Thema.',
      'يتحدّث الناس في منتدى عن موضوع «قراءة الأخبار». تقرأ هذه المشاركة. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Volker, 6:50 Uhr: Ich lese keine Nachrichten mehr. Es ist sowieso alles schlecht, und seitdem schlafe ich wunderbar.',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und erzählen Sie von eigenen Erfahrungen.',
        'علّل رأيك واحكِ عن تجربتك.',
      ),
    ],
    model: [
      'Ich verstehe Volker, denn viele Nachrichten machen wirklich traurig. Im letzten Winter habe ich jede halbe Stunde auf mein Handy geschaut und war danach immer nervös.',
      'Trotzdem möchte ich wissen, was in der Welt passiert. Wer nichts liest, kann auch nicht mitreden und glaubt vielleicht falsche Geschichten.',
      'Ich habe deshalb eine einfache Regel gefunden: Ich lese nur einmal am Tag, und zwar nach dem Frühstück. Abends bleibt das Handy in der Küche.',
      'Außerdem suche ich bewusst nach guten Nachrichten. Die gibt es nämlich auch!',
      'So bin ich informiert und schlafe fast so gut wie Volker.',
    ],
    modelTranslation: 'أفهم فولكر، لأن أخباراً كثيرة تُحزن فعلاً. في الشتاء الماضي كنت أنظر كل نصف ساعة إلى هاتفي، وكنت متوتراً بعدها دائماً. مع ذلك أريد أن أعرف ماذا يحدث في العالم. من لا يقرأ شيئاً لا يستطيع أن يشارك في الحديث، وربما يصدّق قصصاً كاذبة. لذلك وجدت قاعدة بسيطة: أقرأ مرّة واحدة في اليوم، وذلك بعد الفطور. وفي المساء يبقى الهاتف في المطبخ. وأبحث أيضاً عن قصد عن أخبار جيدة. فهي موجودة أيضاً! هكذا أكون على علم بالأخبار، وأنام تقريباً مثل فولكر.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Mir ist es wichtig, gut informiert zu sein.',
        distractors: [
          'Mir ist es wichtig, gut informiert sein.',
          'Ich bin es wichtig, gut informiert zu sein.',
          'Mir ist es wichtig, zu gut informiert sein.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[wichtig, informiert zu sein]].',
      ),
    ],
    message: 'Morgens höre ich beim Frühstück Radio. In zehn Minuten erfahre ich alles, ___ wichtig ist. Lange Berichte lese ich erst am Wochenende, ___ ich dann mehr Ruhe habe. Nicht alles, was im Netz steht, sollte man ___.',
    gaps: [
      WritingGap(
        answer: 'was',
        distractors: ['das', 'dass'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[alles, was wichtig ist]].',
      ),
      WritingGap(
        answer: 'weil',
        distractors: ['obwohl', 'deshalb'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil ich mehr Ruhe habe]].',
      ),
      WritingGap(
        answer: 'glauben',
        distractors: ['geglaubt', 'zu glauben'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte man … glauben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-27',
    titleGerman: 'Alt und Jung unter einem Dach',
    title: 'كبار وشباب تحت سقف واحد',
    situation: Phrase(
      'Sie haben einen Artikel zum Thema „Alt und Jung unter einem Dach“ gelesen. Unter dem Artikel steht dieser Kommentar. Schreiben Sie nun Ihre Meinung zum Thema.',
      'قرأت مقالاً عن موضوع «كبار وشباب تحت سقف واحد». تحت المقال هذا التعليق. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Roswitha, 11:11 Uhr: Seit März wohnt eine Studentin bei mir. Sie zahlt keine Miete, dafür kauft sie ein und hilft mir im Garten. Wunderbar!',
    points: [
      Phrase(
        'Schreiben Sie, was Sie über das Thema denken.',
        'اكتب رأيك في الموضوع.',
      ),
      Phrase(
        'Nennen Sie einen Vorteil und einen Nachteil.',
        'اذكر ميزة وعيباً.',
      ),
    ],
    model: [
      'Roswithas Kommentar hat mir sehr gefallen. Ich habe noch nie von dieser Idee gehört und finde sie genial.',
      'Der Vorteil ist, dass beide Seiten etwas davon haben: Die Studentin findet in der teuren Stadt ein Zimmer, und Roswitha ist nicht mehr allein.',
      'Einen Nachteil könnte es aber auch geben. Junge Leute kommen oft spät nach Hause und hören laute Musik. Da braucht man Geduld und klare Regeln.',
      'Ich selbst habe ein Jahr bei meiner Oma gewohnt. Wir haben uns manchmal gestritten, aber noch öfter gelacht.',
      'Meiner Meinung nach sollte es in jeder Stadt so ein Projekt geben.',
    ],
    modelTranslation: 'أعجبني تعليق روزفيتا كثيراً. لم أسمع بهذه الفكرة من قبل، وأجدها عبقرية. الميزة أن الطرفين يستفيدان منها: تجد الطالبة غرفة في المدينة الغالية، ولم تعد روزفيتا وحيدة. لكن قد يكون هناك عيب أيضاً. يعود الشباب كثيراً في وقت متأخّر إلى البيت ويسمعون موسيقى صاخبة. هنا يحتاج الإنسان إلى الصبر وإلى قواعد واضحة. أنا نفسي سكنت سنة عند جدّتي. تخاصمنا أحياناً، لكننا ضحكنا أكثر من ذلك. في رأيي يجب أن يكون في كل مدينة مشروع كهذا.',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Beide Seiten profitieren davon.',
        distractors: [
          'Beide Seiten profitieren daran.',
          'Beide Seiten profitiert davon.',
          'Beide Seiten davon profitieren.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[davon profitieren]].',
      ),
    ],
    message: 'Ich wohne mit drei Leuten in einer WG. Jeder hat seine Aufgaben, zum Beispiel muss der Müll jeden Dienstag ___ werden. ___ wir einen Plan haben, gibt es kaum noch Streit. Ein eigenes Bad hätte ich ___ trotzdem gern!',
    gaps: [
      WritingGap(
        answer: 'weggebracht',
        distractors: ['wegbringen', 'wegzubringen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[muss weggebracht werden]].',
      ),
      WritingGap(
        answer: 'Seitdem',
        distractors: ['Bevor', 'Damit'],
        explanation: '[[seitdem]] تعني منذ ذلك الوقت وحتى الآن: [[Seitdem wir einen Plan haben]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['denn', 'oder'],
        explanation:
            '[[aber]] تربط بين فكرتين متعارضتين: [[hätte ich aber gern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-2-28',
    titleGerman: 'Feuerwerk an Silvester',
    title: 'الألعاب النارية ليلة رأس السنة',
    situation: Phrase(
      'Im Radio wurde über das Thema „Feuerwerk an Silvester“ diskutiert. Im Gästebuch der Sendung hat jemand diese Meinung geschrieben. Schreiben Sie nun Ihre Meinung zum Thema.',
      'ناقشت الإذاعة موضوع «الألعاب النارية ليلة رأس السنة». كتب أحد المستمعين هذا الرأي في سجلّ البرنامج. اكتب الآن رأيك في الموضوع.',
    ),
    quote: 'Jochen, 23:59 Uhr: Kein Feuerwerk an Silvester? Dann können wir auch gleich ins Bett gehen. Einmal im Jahr darf es doch laut sein!',
    points: [
      Phrase(
        'Schreiben Sie, ob Sie die Meinung richtig finden.',
        'اكتب هل تجد هذا الرأي صحيحاً.',
      ),
      Phrase(
        'Begründen Sie Ihre Meinung und machen Sie einen Vorschlag.',
        'علّل رأيك وقدّم اقتراحاً.',
      ),
    ],
    model: [
      'Jochen möchte an Silvester auf keinen Fall auf das Feuerwerk verzichten. Als Kind habe ich es auch geliebt, deshalb verstehe ich ihn.',
      'Trotzdem bin ich inzwischen dagegen, dass jeder selbst Raketen kauft. Jedes Jahr verletzen sich viele Menschen, und die Straßen sind am nächsten Morgen voller Müll. Mein Hund versteckt sich dann die ganze Nacht unter dem Bett.',
      'Ich habe aber einen Vorschlag: Die Stadt organisiert ein großes Feuerwerk am Fluss, und alle schauen gemeinsam zu.',
      'Das ist sicherer, billiger und bestimmt auch schöner.',
      'Danach darf Jochen gern bis zum Morgen tanzen!',
    ],
    modelTranslation: 'لا يريد يوخن أبداً أن يستغني عن الألعاب النارية ليلة رأس السنة. أحببتها أنا أيضاً في طفولتي، لذلك أفهمه. مع ذلك صرت ضدّ أن يشتري كل واحد الصواريخ بنفسه. كل سنة يُصاب ناس كثيرون، وفي الصباح التالي تمتلئ الشوارع بالقمامة. ويختبئ كلبي عندها طوال الليل تحت السرير. لكن لديّ اقتراح: تنظّم المدينة عرضاً كبيراً للألعاب النارية عند النهر، ويشاهده الجميع معاً. هذا أكثر أماناً وأرخص وأجمل أيضاً بالتأكيد. وبعدها يمكن ليوخن أن يرقص حتى الصباح!',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعبّر عن رأي وصيغتها صحيحة؟',
        answer: 'Darauf könnte ich leicht verzichten.',
        distractors: [
          'Davon könnte ich leicht verzichten.',
          'Darauf ich könnte leicht verzichten.',
          'Darauf könnte ich leicht verzichtet.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[darauf verzichten]].',
      ),
    ],
    message: 'Bei uns feiert man Neujahr mit der ganzen Familie. Um Mitternacht ___ alle auf die Straße und wünschen sich Glück. Manche ___ sich etwas Besonderes vor, zum Beispiel mehr Sport zu ___.',
    gaps: [
      WritingGap(
        answer: 'gehen',
        distractors: ['geht', 'gehst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[alle gehen]].',
      ),
      WritingGap(
        answer: 'nehmen',
        distractors: ['nimmt', 'nehmt'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie nehmen sich etwas vor]].',
      ),
      WritingGap(
        answer: 'machen',
        distractors: ['macht', 'gemacht'],
        explanation:
            'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[Sport zu machen]].',
      ),
    ],
  ),
];

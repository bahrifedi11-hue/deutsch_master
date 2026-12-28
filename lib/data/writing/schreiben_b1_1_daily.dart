import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام B1 (الجزء 1): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenB1Part1Daily = [
  WritingUnit(
    id: 'schreiben-b1-1-04',
    titleGerman: 'Meine erste eigene Wohnung',
    title: 'شقّتي الأولى',
    situation: Phrase(
      'Sie sind letzte Woche in Ihre erste eigene Wohnung gezogen. Ihre Freundin Carolin konnte beim Umzug nicht helfen. Schreiben Sie ihr eine E-Mail.',
      'انتقلت الأسبوع الماضي إلى أول شقّة خاصة بك. لم تستطع صديقتك [[Carolin]] أن تساعد في الانتقال. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Wie sieht die Wohnung aus?',
        'صف: كيف تبدو الشقّة؟',
      ),
      Phrase(
        'Begründen Sie: Was gefällt Ihnen am besten und warum?',
        'علّل: ما الذي يعجبك أكثر ولماذا؟',
      ),
      Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
    ],
    model: [
      'Liebe Carolin,',
      'endlich habe ich eine eigene Wohnung! Schade, dass du am Samstag krank warst.',
      'Die Wohnung liegt im dritten Stock und hat zwei helle Zimmer, eine kleine Küche und ein Bad ohne Fenster. Im Wohnzimmer stehen bis jetzt nur ein Sofa und zwölf Kartons.',
      'Am besten gefällt mir der Balkon, weil ich dort morgens in der Sonne frühstücken kann. Außerdem hört man die Straße kaum.',
      'Möchtest du mich am nächsten Sonntag besuchen? Dann koche ich etwas für uns, und du hilfst mir, die Bilder aufzuhängen.',
      'Melde dich bald!\nLiebe Grüße\nInes',
    ],
    modelTranslation: 'عزيزتي كارولين، أخيراً صارت لديّ شقّة خاصة! للأسف كنت مريضة يوم السبت. الشقّة في الطابق الثالث، وفيها غرفتان مضيئتان ومطبخ صغير وحمّام بلا نافذة. في غرفة الجلوس حتى الآن أريكة واثنا عشر صندوقاً فقط. أكثر ما يعجبني هو الشرفة، لأني أستطيع أن أفطر فيها صباحاً تحت الشمس. ولا يكاد يُسمع صوت الشارع. هل تريدين أن تزوريني يوم الأحد القادم؟ عندها أطبخ لنا شيئاً، وتساعدينني على تعليق الصور. اكتبي إليّ قريباً! مع أحرّ التحيات، إيناس',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح؟',
        answer: 'Wie wäre es, wenn wir zusammen kochen würden?',
        distractors: [
          'Wir haben gestern zusammen gekocht.',
          'Ich koche nie mit anderen Leuten.',
          'Du hättest besser kochen müssen.',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Wie wäre es, wenn …?]].',
      ),
    ],
    message: 'Lieber Philip,\nich habe endlich ein Zimmer gefunden, ___ nicht zu teuer ist. Es liegt ___ der Nähe der Universität. Kannst du mir helfen, die Möbel zu ___?\nLiebe Grüße\nAdam',
    gaps: [
      WritingGap(
        answer: 'das',
        distractors: ['der', 'die'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[ein Zimmer, das nicht zu teuer ist]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['an', 'auf'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[in der Nähe]].',
      ),
      WritingGap(
        answer: 'tragen',
        distractors: ['trägt', 'getragen'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[helfen, die Möbel zu tragen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-05',
    titleGerman: 'Ein Konzert unter freiem Himmel',
    title: 'حفلة في الهواء الطلق',
    situation: Phrase(
      'Sie waren gestern auf einem Konzert im Stadtpark. Ihr Freund Jonas liebt Musik, konnte aber nicht dabei sein. Schreiben Sie ihm eine E-Mail.',
      'كنت أمس في حفلة موسيقية في حديقة المدينة. يحبّ صديقك [[Jonas]] الموسيقى لكنه لم يستطع أن يحضر. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Wie war das Konzert?', 'صف: كيف كانت الحفلة؟'),
      Phrase(
        'Begründen Sie: Welches Lied hat Ihnen am besten gefallen und warum?',
        'علّل: أي أغنية أعجبتك أكثر ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie vor, zusammen ein Konzert zu besuchen.',
        'اقترح أن تحضرا حفلة معاً.',
      ),
    ],
    model: [
      'Lieber Jonas,',
      'gestern habe ich oft an dich gedacht, denn ich war auf einem tollen Konzert im Stadtpark!',
      'Es kamen ungefähr tausend Leute. Alle saßen auf Decken im Gras, und als es dunkel wurde, machten viele die Lichter an ihren Handys an.',
      'Am besten hat mir das letzte Lied gefallen, weil das ganze Publikum mitgesungen hat. Sogar ich, obwohl ich überhaupt nicht singen kann!',
      'Im August spielt die Band noch einmal in Freiburg. Hättest du Lust, mit mir hinzufahren? Ich könnte die Karten besorgen.',
      'Schreib mir schnell!\nViele Grüße\nZied',
    ],
    modelTranslation: 'عزيزي يوناس، فكّرت فيك كثيراً أمس، لأني كنت في حفلة رائعة في حديقة المدينة! جاء نحو ألف شخص. جلس الجميع على أغطية في العشب، وعندما حلّ الظلام أشعل كثيرون أضواء هواتفهم. أكثر ما أعجبني هو الأغنية الأخيرة، لأن الجمهور كله غنّى معها. حتى أنا، مع أني لا أعرف الغناء أبداً! في أغسطس تعزف الفرقة مرّة أخرى في فرايبورغ. هل ترغب في أن تسافر معي إليها؟ يمكنني أن أشتري التذاكر. اكتب إليّ بسرعة! مع تحياتي الكثيرة، زياد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Als es dunkel wurde, gingen wir nach Hause.',
        distractors: [
          'Wenn es dunkel wurde, gingen wir gestern nach Hause.',
          'Als es dunkel wurde, wir gingen nach Hause.',
          'Als wurde es dunkel, gingen wir nach Hause.',
        ],
        optionsAreGerman: true,
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[als es dunkel wurde]].',
      ),
    ],
    message: 'Liebe Tina,\nder Film gestern war so spannend, ___ ich danach nicht schlafen konnte. Eine Frau verliert ihr Gedächtnis und muss herausfinden, ___ sie ist. Du ___ ihn unbedingt sehen!\nLiebe Grüße\nMarwen',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['weil', 'ob'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[so spannend, dass ich nicht schlafen konnte]].',
      ),
      WritingGap(
        answer: 'wer',
        distractors: ['was', 'wen'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wer sie ist]].',
      ),
      WritingGap(
        answer: 'solltest',
        distractors: ['sollte', 'solltet'],
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[du solltest ihn sehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-06',
    titleGerman: 'Unser neuer Hund',
    title: 'كلبنا الجديد',
    situation: Phrase(
      'Ihre Familie hat seit einem Monat einen Hund. Ihre Freundin Emilia hat Sie gefragt, wie es mit ihm geht. Schreiben Sie ihr eine E-Mail.',
      'لدى عائلتك كلب منذ شهر. سألتك صديقتك [[Emilia]] كيف الحال معه. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie den Hund.', 'صف الكلب.'),
      Phrase(
        'Begründen Sie: Was hat sich in Ihrem Alltag geändert und warum?',
        'علّل: ما الذي تغيّر في حياتك اليومية ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie einen gemeinsamen Spaziergang vor.',
        'اقترح نزهة معاً.',
      ),
    ],
    model: [
      'Liebe Emilia,',
      'danke für deine Nachricht! Ja, Oskar ist jetzt seit vier Wochen bei uns.',
      'Er ist ein kleiner brauner Hund mit viel zu langen Ohren. Er ist sehr freundlich, aber leider frisst er auch Schuhe.',
      'Mein Alltag hat sich völlig verändert: Ich stehe jeden Tag um sechs Uhr auf, weil Oskar dann spazieren gehen will. Dadurch bin ich fitter als früher und kenne plötzlich alle Nachbarn.',
      'Komm doch am Wochenende vorbei! Wir könnten mit ihm zum See laufen und danach ein Eis essen.',
      'Bis bald und liebe Grüße\nSiwar',
    ],
    modelTranslation: 'عزيزتي إميليا، شكراً على رسالتك! نعم، أوسكار عندنا منذ أربعة أسابيع. هو كلب بنّي صغير وأذناه أطول من اللازم بكثير. هو لطيف جداً، لكنه يأكل الأحذية أيضاً للأسف. تغيّرت حياتي اليومية تماماً: أنهض كل يوم في السادسة، لأن أوسكار يريد عندها أن يتنزّه. بذلك صرت أكثر لياقة من قبل، وصرت فجأة أعرف كل الجيران. تعالي إلينا في عطلة نهاية الأسبوع! يمكننا أن نمشي معه إلى البحيرة ثم نأكل المثلّجات. إلى اللقاء قريباً وأحرّ التحيات، سوار',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تذكر السبب؟',
        answer: 'Ich bin müde, weil der Hund nachts bellt.',
        distractors: [
          'Ich bin müde, trotzdem bellt der Hund nachts.',
          'Ich bin müde, damit der Hund nachts bellt.',
          'Ich bin müde, bis der Hund nachts bellt.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil der Hund nachts bellt]].',
      ),
    ],
    message: 'Lieber Erik,\nunsere Katze hat gestern drei Junge ___! Sie sind noch ganz klein und schlafen den ganzen Tag. Wir suchen für sie ein Zuhause, in ___ man sie gut behandelt. Kennst du ___, der eine Katze möchte?\nViele Grüße\nEya',
    gaps: [
      WritingGap(
        answer: 'bekommen',
        distractors: ['bekommt', 'bekam'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … bekommen]].',
      ),
      WritingGap(
        answer: 'dem',
        distractors: ['das', 'den'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[ein Zuhause, in dem man sie gut behandelt]].',
      ),
      WritingGap(
        answer: 'jemanden',
        distractors: ['niemand', 'jemand'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[Kennst du jemanden?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-07',
    titleGerman: 'Die Prüfung ist geschafft',
    title: 'نجحت في الامتحان',
    situation: Phrase(
      'Sie haben Ihre Deutschprüfung bestanden. Ihr Freund Fabian hat Ihnen beim Lernen geholfen. Schreiben Sie ihm eine E-Mail.',
      'نجحت في امتحان الألمانية. ساعدك صديقك [[Fabian]] في التعلّم. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Wie war der Prüfungstag?',
        'صف: كيف كان يوم الامتحان؟',
      ),
      Phrase(
        'Begründen Sie: Was war am schwierigsten und warum?',
        'علّل: ما الأصعب ولماذا؟',
      ),
      Phrase(
        'Laden Sie Fabian zu einer kleinen Feier ein.',
        'ادعُ [[Fabian]] إلى حفلة صغيرة.',
      ),
    ],
    model: [
      'Lieber Fabian,',
      'ich habe die Prüfung bestanden! Ohne deine Hilfe hätte ich das nie geschafft.',
      'Am Morgen war ich so nervös, dass ich ohne Schuhe aus dem Haus gehen wollte. Im Prüfungsraum wurde ich dann aber ganz ruhig.',
      'Am schwierigsten war das Hören, weil die Leute sehr schnell gesprochen haben. Beim Sprechen hatte ich dagegen Glück: Das Thema war „Kochen“!',
      'Am Freitagabend feiere ich mit ein paar Freunden bei mir zu Hause. Natürlich musst du auch kommen. Ich mache Couscous.',
      'Sag mir bitte bis Mittwoch Bescheid.\nHerzliche Grüße\nAnouar',
    ],
    modelTranslation: 'عزيزي فابيان، نجحت في الامتحان! لولا مساعدتك لما نجحت أبداً. في الصباح كنت متوتراً حتى إني أردت أن أخرج من البيت بلا حذاء. لكني هدأت تماماً في قاعة الامتحان. الأصعب كان الاستماع، لأن الناس تكلّموا بسرعة كبيرة. أمّا في المحادثة فكنت محظوظاً: كان الموضوع «الطبخ»! مساء الجمعة أحتفل مع بعض الأصدقاء في بيتي. طبعاً يجب أن تأتي أنت أيضاً. سأحضّر الكسكسي. أخبرني من فضلك قبل يوم الأربعاء. مع تحياتي القلبية، أنور',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ohne dich hätte ich das nicht geschafft.',
        distractors: [
          'Ohne dir hätte ich das nicht geschafft.',
          'Ohne dich habe ich das nicht geschafft hätte.',
          'Ohne dich hätte ich das nicht schaffen.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte … geschafft]].',
      ),
    ],
    message: 'Liebe Sabrina,\n___ ich die Prüfung abgelegt hatte, bin ich sofort eingeschlafen. Die Ergebnisse bekommen wir erst ___ drei Wochen. ___ mir die Daumen!\nLiebe Grüße\nDhia',
    gaps: [
      WritingGap(
        answer: 'Nachdem',
        distractors: ['Bevor', 'Während'],
        explanation: 'بعد [[nachdem]] يأتي الحدث الأسبق، بـ[[Perfekt]] أو [[Plusquamperfekt]]: [[Nachdem ich die Prüfung abgelegt hatte]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['seit', 'vor'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[in drei Wochen]].',
      ),
      WritingGap(
        answer: 'Drück',
        distractors: ['Drückst', 'Drücken'],
        explanation:
            'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Drück mir die Daumen!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-08',
    titleGerman: 'Ein Tag ohne Strom',
    title: 'يوم بلا كهرباء',
    situation: Phrase(
      'Gestern gab es in Ihrem Viertel den ganzen Tag keinen Strom. Erzählen Sie Ihrer Freundin Marlene davon. Schreiben Sie ihr eine E-Mail.',
      'انقطعت الكهرباء أمس طوال اليوم في حيّك. احكِ لصديقتك [[Marlene]] عن ذلك. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Was haben Sie an diesem Tag gemacht?',
        'صف: ماذا فعلت في ذلك اليوم؟',
      ),
      Phrase(
        'Begründen Sie: Was war gut oder schlecht daran und warum?',
        'علّل: ما الجيد أو السيئ في ذلك ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie einen gemeinsamen Abend ohne Handy vor.',
        'اقترح أمسية معاً بلا هاتف.',
      ),
    ],
    model: [
      'Liebe Marlene,',
      'gestern ist etwas Verrücktes passiert: Von acht Uhr morgens bis abends hatten wir keinen Strom!',
      'Zuerst war ich wütend, weil ich keinen Kaffee kochen konnte. Dann klingelte meine Nachbarin mit einem Gaskocher, und plötzlich saßen sechs Leute aus dem Haus in meiner Küche.',
      'Am schönsten war der Abend. Wir haben bei Kerzenlicht Karten gespielt, und niemand hat auf sein Handy geschaut, denn alle Akkus waren leer.',
      'Das sollten wir wiederholen! Hast du am Samstag Zeit für einen Abend ohne Handy? Ich bringe Kerzen und Schokolade mit.',
      'Viele Grüße\nRihab',
    ],
    modelTranslation: 'عزيزتي مارلينه، حدث أمس شيء غريب: لم تكن لدينا كهرباء من الثامنة صباحاً حتى المساء! في البداية غضبت لأني لم أستطع أن أعدّ القهوة. ثم رنّت جارتي الجرس ومعها موقد غاز، وفجأة جلس ستة أشخاص من المبنى في مطبخي. الأجمل كان المساء. لعبنا الورق على ضوء الشموع، ولم ينظر أحد إلى هاتفه، لأن كل البطاريات كانت فارغة. علينا أن نكرّر ذلك! هل لديك وقت يوم السبت لأمسية بلا هاتف؟ سأُحضر شموعاً وشوكولاتة. مع تحياتي الكثيرة، رحاب',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Niemand hat uns etwas gesagt.',
        distractors: [
          'Niemand hat uns nichts gesagt.',
          'Niemanden hat uns etwas gesagt.',
          'Niemand haben uns etwas gesagt.',
        ],
        optionsAreGerman: true,
        explanation: 'الفاعل في [[Nominativ]]: [[niemand hat gesagt]].',
      ),
    ],
    message: 'Lieber Martin,\ngestern bin ich im Aufzug ___ geblieben. ___ zwanzig Minuten war ich mit einem Fremden allein. Wir haben die ganze Zeit über Fußball ___, und jetzt sind wir Freunde!\nViele Grüße\nRafik',
    gaps: [
      WritingGap(
        answer: 'stecken',
        distractors: ['steckt', 'gesteckt'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[stecken bleiben]].',
      ),
      WritingGap(
        answer: 'Über',
        distractors: ['Um', 'Gegen'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[über zwanzig Minuten]].',
      ),
      WritingGap(
        answer: 'geredet',
        distractors: ['reden', 'redeten'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … geredet]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-09',
    titleGerman: 'Besuch aus der Heimat',
    title: 'زيارة من الوطن',
    situation: Phrase(
      'Ihre Eltern haben Sie zum ersten Mal in Deutschland besucht. Ihre Freundin Greta möchte wissen, wie es war. Schreiben Sie ihr eine E-Mail.',
      'زارك والداك في ألمانيا لأول مرّة. تريد صديقتك [[Greta]] أن تعرف كيف كان ذلك. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Was haben Sie zusammen unternommen?',
        'صف: ماذا فعلتم معاً؟',
      ),
      Phrase(
        'Begründen Sie: Was hat Ihre Eltern überrascht und warum?',
        'علّل: ما الذي فاجأ والديك ولماذا؟',
      ),
      Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
    ],
    model: [
      'Liebe Greta,',
      'meine Eltern sind gestern wieder abgeflogen, und die Wohnung ist jetzt furchtbar still.',
      'Wir haben viel unternommen: Wir waren im Dom, sind mit dem Schiff gefahren und haben auf dem Markt eingekauft. Mein Vater hat dort sogar um den Preis der Tomaten verhandelt!',
      'Am meisten hat sie der Sonntag überrascht, weil alle Geschäfte geschlossen waren. „Ist heute ein Feiertag?“, hat meine Mutter gefragt.',
      'Sie hat so viel gekocht, dass mein Kühlschrank voll ist. Willst du morgen zum Essen kommen? Allein schaffe ich das nie!',
      'Liebe Grüße\nHiba',
    ],
    modelTranslation: 'عزيزتي غريتا، سافر والداي أمس بالطائرة، والشقّة الآن هادئة إلى حدّ مخيف. فعلنا أشياء كثيرة: كنّا في الكاتدرائية، وركبنا السفينة، وتسوّقنا في السوق. حتى إن أبي ساوم هناك على سعر الطماطم! أكثر ما فاجأهما يوم الأحد، لأن كل المتاجر كانت مغلقة. سألت أمي: «هل اليوم عطلة رسمية؟» طبخت كثيراً حتى امتلأت ثلاجتي. هل تريدين أن تأتي غداً للأكل؟ وحدي لن أنتهي منه أبداً! مع أحرّ التحيات، هبة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Liebe Oma, lieber Opa,',
        distractors: [
          'Lieber Oma, liebe Opa,',
          'Liebe Oma und Opa Lieber,',
          'Sehr geehrte Oma, sehr geehrter Opa,',
        ],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Lieber Leon,\nnächste Woche kommt mein Cousin zu Besuch, ___ ich mich sehr freue. Er war noch nie in Europa. ___ sollte ich ihm zuerst zeigen? Vielleicht kannst du uns die Altstadt ___.\nViele Grüße\nBadis',
    gaps: [
      WritingGap(
        answer: 'worauf',
        distractors: ['wofür', 'woran'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich freuen auf]].',
      ),
      WritingGap(
        answer: 'Was',
        distractors: ['Wer', 'Wen'],
        explanation: 'في السؤال: كلمة السؤال ثم الفعل ثم الفاعل: [[Was sollte ich ihm zeigen?]].',
      ),
      WritingGap(
        answer: 'zeigen',
        distractors: ['gezeigt', 'zeigst'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kannst … zeigen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-10',
    titleGerman: 'Mit dem Fahrrad zur Arbeit',
    title: 'بالدراجة إلى العمل',
    situation: Phrase(
      'Seit einem Monat fahren Sie mit dem Fahrrad zur Arbeit. Ihr Freund Sebastian steht jeden Morgen im Stau. Schreiben Sie ihm eine E-Mail.',
      'تذهب منذ شهر إلى العمل بالدراجة. يقف صديقك [[Sebastian]] كل صباح في الازدحام. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie Ihren neuen Weg zur Arbeit.',
        'صف طريقك الجديد إلى العمل.',
      ),
      Phrase(
        'Begründen Sie: Warum haben Sie das geändert?',
        'علّل: لماذا غيّرت ذلك؟',
      ),
      Phrase(
        'Schlagen Sie vor, es zusammen zu probieren.',
        'اقترح أن تجرّبا ذلك معاً.',
      ),
    ],
    model: [
      'Lieber Sebastian,',
      'wie geht es dir? Stehst du immer noch jeden Morgen im Stau?',
      'Ich fahre seit einem Monat mit dem Rad ins Büro. Der Weg führt zuerst am Fluss entlang und dann durch einen kleinen Wald. Oft sehe ich dort Rehe!',
      'Das Auto habe ich stehen lassen, weil mir das Parken zu teuer wurde. Außerdem hat mir mein Arzt mehr Bewegung empfohlen. Jetzt schlafe ich viel besser.',
      'Wir haben doch fast denselben Weg. Wollen wir am Montag zusammen fahren? Ich könnte dich um halb acht abholen.',
      'Schöne Grüße\nNidhal',
    ],
    modelTranslation: 'عزيزي سيباستيان، كيف حالك؟ هل ما زلت تقف كل صباح في الازدحام؟ أذهب منذ شهر إلى المكتب بالدراجة. الطريق يمرّ أوّلاً على طول النهر ثم في غابة صغيرة. كثيراً ما أرى هناك غزلاناً! تركت السيارة لأن موقفها صار غالياً جداً عليّ. وقد نصحني طبيبي أيضاً بحركة أكثر. الآن أنام أفضل بكثير. طريقنا واحد تقريباً. هل نذهب معاً يوم الاثنين؟ يمكنني أن أمرّ بك في السابعة والنصف. مع تحياتي الجميلة، نضال',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح؟',
        answer: 'Lass uns nächste Woche zusammen laufen gehen!',
        distractors: [
          'Letzte Woche sind wir laufen gegangen.',
          'Ich gehe lieber allein laufen.',
          'Warum bist du nicht laufen gegangen?',
        ],
        optionsAreGerman: true,
        explanation: 'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Lass uns laufen gehen!]].',
      ),
    ],
    message: 'Liebe Nele,\nseit ich mit dem Zug fahre, lese ich viel ___ als früher. Gestern war das Buch so gut, dass ich zu weit gefahren ___. Welches Buch kannst du ___ empfehlen?\nLiebe Grüße\nYosra',
    gaps: [
      WritingGap(
        answer: 'mehr',
        distractors: ['viele', 'am meisten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[mehr als früher]].',
      ),
      WritingGap(
        answer: 'bin',
        distractors: ['habe', 'hat'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ich bin gefahren]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[mir empfehlen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-11',
    titleGerman: 'Ein missglücktes Abendessen',
    title: 'عشاء فاشل',
    situation: Phrase(
      'Sie haben am Wochenende für Freunde gekocht, und alles ging schief. Erzählen Sie Ihrer Freundin Klara davon. Schreiben Sie ihr eine E-Mail.',
      'طبخت في عطلة نهاية الأسبوع لأصدقائك وفشل كل شيء. احكِ لصديقتك [[Klara]] عن ذلك. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Was ist passiert?', 'صف: ماذا حدث؟'),
      Phrase(
        'Begründen Sie: Warum war der Abend trotzdem schön?',
        'علّل: لماذا كانت الأمسية جميلة مع ذلك؟',
      ),
      Phrase(
        'Bitten Sie Klara, Ihnen das Kochen beizubringen.',
        'اطلب من [[Klara]] أن تعلّمك الطبخ.',
      ),
    ],
    model: [
      'Liebe Klara,',
      'du bist die beste Köchin, die ich kenne. Ich brauche dringend deinen Rat!',
      'Am Samstag hatte ich fünf Freunde zum Essen eingeladen. Während ich mit ihnen redete, verbrannte der Fisch im Ofen. Die Kartoffeln waren noch hart, und in den Nachtisch kam Salz statt Zucker.',
      'Trotzdem war es ein wunderbarer Abend, weil wir so viel gelacht haben. Am Ende bestellten wir sechs Pizzen.',
      'Könntest du mir ein paar einfache Gerichte beibringen? Vielleicht am Mittwoch bei mir? Den Einkauf bezahle natürlich ich.',
      'Herzliche Grüße\nMongi',
    ],
    modelTranslation: 'عزيزتي كلارا، أنت أفضل طبّاخة أعرفها. أحتاج بشدّة إلى نصيحتك! دعوت يوم السبت خمسة أصدقاء للأكل. بينما كنت أتحدّث معهم احترق السمك في الفرن. كانت البطاطس ما زالت قاسية، ووضعت في التحلية ملحاً بدل السكّر. مع ذلك كانت أمسية رائعة، لأننا ضحكنا كثيراً. في النهاية طلبنا ستّ بيتزات. هل يمكنك أن تعلّميني بعض الأطباق السهلة؟ ربما يوم الأربعاء عندي؟ طبعاً أنا أدفع ثمن المشتريات. مع تحياتي القلبية، منجي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Während ich kochte, klingelte das Telefon.',
        distractors: [
          'Während ich kochte, das Telefon klingelte.',
          'Während kochte ich, klingelte das Telefon.',
          'Während ich kochte, geklingelt das Telefon.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل في المكان الثاني حتى إذا بدأت الجملة بالوقت: [[klingelte das Telefon]].',
      ),
    ],
    message: 'Lieber Vincent,\ngestern habe ich Omas Suppe gekocht. Ich habe nur das Salz ___! ___ hat sie allen geschmeckt. Soll ich dir das Rezept ___?\nViele Grüße\nLotfi',
    gaps: [
      WritingGap(
        answer: 'vergessen',
        distractors: ['vergesse', 'vergaß'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … vergessen]].',
      ),
      WritingGap(
        answer: 'Trotzdem',
        distractors: ['Obwohl', 'Denn'],
        explanation: '[[trotzdem]] لعكس المتوقّع، وبعدها الفعل مباشرة: [[Trotzdem hat sie geschmeckt]].',
      ),
      WritingGap(
        answer: 'schicken',
        distractors: ['geschickt', 'schickst'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Soll ich … schicken?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-12',
    titleGerman: 'Mein neuer Sprachkurs',
    title: 'دورتي اللغوية الجديدة',
    situation: Phrase(
      'Sie besuchen seit zwei Wochen einen neuen Deutschkurs. Ihre frühere Mitschülerin Paula sucht auch einen Kurs. Schreiben Sie ihr eine E-Mail.',
      'تحضر منذ أسبوعين دورة ألمانية جديدة. زميلتك السابقة في الدورة [[Paula]] تبحث أيضاً عن دورة. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Wie läuft der Unterricht?',
        'صف: كيف تسير الدروس؟',
      ),
      Phrase(
        'Begründen Sie: Warum ist dieser Kurs besser als der alte?',
        'علّل: لماذا هذه الدورة أفضل من القديمة؟',
      ),
      Phrase(
        'Schlagen Sie Paula vor, einmal mitzukommen.',
        'اقترح على [[Paula]] أن تأتي معك مرّة.',
      ),
    ],
    model: [
      'Liebe Paula,',
      'ich habe gehört, dass du einen neuen Deutschkurs suchst. Vielleicht kann ich dir helfen.',
      'Seit zwei Wochen lerne ich in einer kleinen Schule am Hafen. Wir sind nur acht Leute und sprechen fast die ganze Zeit. Einmal pro Woche gehen wir zusammen ins Café und üben dort.',
      'Der Kurs ist besser als der alte, weil der Lehrer jeden Fehler freundlich erklärt. Außerdem lachen wir viel.',
      'Komm doch am Donnerstag einfach mit! Die erste Stunde kostet nichts, und danach könnten wir einen Kaffee trinken.',
      'Ich freue mich auf dich!\nLiebe Grüße\nSirine',
    ],
    modelTranslation: 'عزيزتي باولا، سمعت أنك تبحثين عن دورة ألمانية جديدة. ربما أستطيع أن أساعدك. أتعلّم منذ أسبوعين في مدرسة صغيرة عند الميناء. نحن ثمانية أشخاص فقط ونتكلّم طوال الوقت تقريباً. مرّة في الأسبوع نذهب معاً إلى المقهى ونتدرّب هناك. الدورة أفضل من القديمة، لأن المعلّم يشرح كل خطأ بلطف. ونضحك كثيراً أيضاً. تعالي معي يوم الخميس! الحصّة الأولى لا تكلّف شيئاً، وبعدها يمكننا أن نشرب القهوة. أنتظرك بسرور! مع أحرّ التحيات، سيرين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Je mehr ich übe, desto besser spreche ich.',
        distractors: [
          'Je mehr ich übe, desto gut spreche ich.',
          'Je mehr übe ich, desto besser spreche ich.',
          'Je viel ich übe, desto besser spreche ich.',
        ],
        optionsAreGerman: true,
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je mehr …, desto besser …]].',
      ),
    ],
    message: 'Lieber Oskar,\nunsere Lehrerin gibt uns jeden Tag viele Hausaufgaben. Ich schaffe sie nur, ___ ich im Bus lerne. Gestern habe ich ___ Lehrer aus dem alten Kurs getroffen. Er hat nach ___ gefragt!\nViele Grüße\nSaber',
    gaps: [
      WritingGap(
        answer: 'wenn',
        distractors: ['ob', 'als'],
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn ich im Bus lerne]].',
      ),
      WritingGap(
        answer: 'unseren',
        distractors: ['unser', 'unserem'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[unseren Lehrer]].',
      ),
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[nach dir]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-13',
    titleGerman: 'Der erste Schnee',
    title: 'أول ثلج',
    situation: Phrase(
      'Heute haben Sie zum ersten Mal in Ihrem Leben Schnee gesehen. Erzählen Sie Ihrem Freund Matteo davon. Schreiben Sie ihm eine E-Mail.',
      'رأيت اليوم الثلج لأول مرّة في حياتك. احكِ لصديقك [[Matteo]] عن ذلك. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Was haben Sie erlebt?', 'صف: ماذا عشت؟'),
      Phrase(
        'Begründen Sie: Wie haben Sie sich gefühlt und warum?',
        'علّل: كيف شعرت ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie einen Ausflug in den Schnee vor.',
        'اقترح نزهة في الثلج.',
      ),
    ],
    model: [
      'Lieber Matteo,',
      'du wirst es nicht glauben: Heute habe ich zum ersten Mal Schnee gesehen!',
      'Als ich am Morgen das Fenster öffnete, war die ganze Straße weiß. Ich lief sofort im Schlafanzug nach draußen. Die Kinder aus dem Haus zeigten mir, wie man einen Schneemann baut.',
      'Ich war glücklich wie ein kleiner Junge, weil ich Schnee nur aus Filmen kannte. Nur meine Füße waren weniger glücklich!',
      'In den Bergen soll es bis Sonntag schneien. Hättest du Lust, mit mir Schlitten zu fahren? Warme Schuhe habe ich inzwischen gekauft.',
      'Bis bald!\nDein Mokhtar',
    ],
    modelTranslation: 'عزيزي ماتيو، لن تصدّق ذلك: رأيت اليوم الثلج لأول مرّة! عندما فتحت النافذة صباحاً كان الشارع كله أبيض. ركضت فوراً إلى الخارج بملابس النوم. وأراني أطفال المبنى كيف يُصنع رجل الثلج. كنت سعيداً مثل ولد صغير، لأني لم أكن أعرف الثلج إلا من الأفلام. قدماي فقط كانتا أقلّ سعادة! يُقال إن الثلج سينزل في الجبال حتى يوم الأحد. هل ترغب في أن نتزلّج معاً على الزلاجة؟ اشتريت حذاءً دافئاً أيضاً. إلى اللقاء قريباً! صديقك مختار',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich war so froh wie noch nie.',
        distractors: [
          'Ich war so froh als noch nie.',
          'Ich war froher so wie nie.',
          'Ich war so froher wie noch nie.',
        ],
        optionsAreGerman: true,
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[so froh wie noch nie]].',
      ),
    ],
    message: 'Liebe Annett,\nhier regnet es seit fünf Tagen, ___ ich nur zu Hause sitze. ___ des schlechten Wetters habe ich wenigstens Zeit zum Lesen. Wie ___ das Wetter bei euch?\nLiebe Grüße\nDonia',
    gaps: [
      WritingGap(
        answer: 'sodass',
        distractors: ['damit', 'obwohl'],
        explanation: '[[sodass]] تذكر النتيجة، والفعل في آخر الجملة: [[sodass ich nur zu Hause sitze]].',
      ),
      WritingGap(
        answer: 'Wegen',
        distractors: ['Trotz', 'Statt'],
        explanation: '[[wegen]] للسبب، و[[trotz]] لعكس المتوقّع: [[wegen des schlechten Wetters]].',
      ),
      WritingGap(
        answer: 'ist',
        distractors: ['sind', 'hat'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Wie ist das Wetter?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-14',
    titleGerman: 'Ein Missverständnis im Büro',
    title: 'سوء فهم في المكتب',
    situation: Phrase(
      'Sie haben bei der Arbeit ein deutsches Wort falsch verstanden. Es war sehr lustig. Schreiben Sie Ihrer Freundin Viktoria eine E-Mail.',
      'فهمت في العمل كلمة ألمانية خطأً، وكان الأمر مضحكاً جداً. اكتب إلى صديقتك [[Viktoria]] رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie das Missverständnis.', 'صف سوء الفهم.'),
      Phrase(
        'Begründen Sie: Warum haben Sie das Wort falsch verstanden?',
        'علّل: لماذا فهمت الكلمة خطأً؟',
      ),
      Phrase(
        'Schlagen Sie vor, zusammen Deutsch zu üben.',
        'اقترح أن تتدرّبا معاً على الألمانية.',
      ),
    ],
    model: [
      'Liebe Viktoria,',
      'heute muss ich dir etwas Lustiges erzählen!',
      'Mein Chef sagte am Morgen: „Heute haben wir Tag der offenen Tür.“ Ich nahm das wörtlich und machte im ganzen Büro alle Türen auf, sogar die von der Toilette. Es war Januar, und nach zehn Minuten froren alle Kollegen.',
      'Ich hatte den Ausdruck noch nie gehört, deshalb wusste ich nicht, dass nur Besucher kommen. Zum Glück haben alle gelacht, auch der Chef.',
      'Wollen wir uns einmal pro Woche treffen und zusammen Deutsch üben? Vielleicht dienstags nach der Arbeit?',
      'Liebe Grüße\nCyrine',
    ],
    modelTranslation: 'عزيزتي فيكتوريا، يجب أن أحكي لك اليوم شيئاً مضحكاً! قال مديري صباحاً: «اليوم عندنا يوم الباب المفتوح». أخذت ذلك حرفياً وفتحت كل الأبواب في المكتب، حتى باب المرحاض. كنّا في يناير، وبعد عشر دقائق شعر كل الزملاء بالبرد. لم أسمع هذا التعبير من قبل، لذلك لم أعرف أن المقصود هو قدوم الزوّار فقط. لحسن الحظ ضحك الجميع، حتى المدير. هل نلتقي مرّة في الأسبوع ونتدرّب معاً على الألمانية؟ ربما أيام الثلاثاء بعد العمل؟ مع أحرّ التحيات، سيرين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich wusste nicht, was das Wort bedeutet.',
        distractors: [
          'Ich wusste nicht, was bedeutet das Wort.',
          'Ich wusste nicht, was das bedeutet Wort.',
          'Ich wusste nicht, dass was das Wort bedeutet.',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[was das Wort bedeutet]].',
      ),
    ],
    message: 'Lieber Hannes,\nheute habe ich meinen Chef aus Versehen ___! Er hat aber nur gelacht. Danach hat er mir das ___ angeboten. Jetzt weiß ich nicht mehr, ___ ich ihn ansprechen soll.\nViele Grüße\nWalid',
    gaps: [
      WritingGap(
        answer: 'geduzt',
        distractors: ['duzen', 'duzt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … geduzt]].',
      ),
      WritingGap(
        answer: 'Du',
        distractors: ['Dich', 'Dein'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[das Du anbieten]].',
      ),
      WritingGap(
        answer: 'wie',
        distractors: ['was', 'wer'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie ich ihn ansprechen soll]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-15',
    titleGerman: 'Freiwillige Arbeit im Tierheim',
    title: 'عمل تطوّعي في مأوى الحيوانات',
    situation: Phrase(
      'Sie helfen seit Kurzem jeden Samstag in einem Tierheim. Ihr Freund Timo sucht eine sinnvolle Aufgabe. Schreiben Sie ihm eine E-Mail.',
      'تساعد منذ مدّة قصيرة كل سبت في مأوى للحيوانات. يبحث صديقك [[Timo]] عن عمل مفيد. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie Ihre Aufgaben.', 'صف مهامّك.'),
      Phrase(
        'Begründen Sie: Warum machen Sie diese Arbeit gern?',
        'علّل: لماذا تحبّ هذا العمل؟',
      ),
      Phrase(
        'Laden Sie Timo ein, einmal mitzukommen.',
        'ادعُ [[Timo]] إلى أن يأتي معك مرّة.',
      ),
    ],
    model: [
      'Lieber Timo,',
      'du hast gesagt, dass dir am Wochenende oft langweilig ist. Ich hätte da eine Idee!',
      'Seit April helfe ich jeden Samstag im Tierheim. Morgens füttere ich die Katzen, danach gehe ich mit den Hunden spazieren. Manchmal muss ich auch putzen, das gehört dazu.',
      'Ich mache das gern, weil die Tiere so dankbar sind. Bei der Arbeit vergesse ich jeden Stress. Und ein alter Hund wartet schon immer an der Tür auf mich!',
      'Komm doch nächsten Samstag mit! Wir treffen uns um neun am Eingang.',
      'Viele Grüße\nSeifeddine',
    ],
    modelTranslation: 'عزيزي تيمو، قلت إنك تشعر كثيراً بالملل في عطلة نهاية الأسبوع. لديّ فكرة! أساعد منذ أبريل كل سبت في مأوى الحيوانات. في الصباح أطعم القطط، ثم أتنزّه مع الكلاب. أحياناً عليّ أن أنظّف أيضاً، فهذا جزء من العمل. أحبّ هذا العمل لأن الحيوانات ممتنّة جداً. أنسى فيه كل ضغط. وهناك كلب عجوز ينتظرني دائماً عند الباب! تعال معي يوم السبت القادم! نلتقي في التاسعة عند المدخل. مع تحياتي الكثيرة، سيف الدين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تذكر السبب؟',
        answer: 'Ich helfe dort, denn die Arbeit ist wichtig.',
        distractors: [
          'Ich helfe dort, aber die Arbeit ist wichtig.',
          'Ich helfe dort, oder die Arbeit ist wichtig.',
          'Ich helfe dort, sondern die Arbeit ist wichtig.',
        ],
        optionsAreGerman: true,
        explanation: '[[denn]] تذكر السبب، والفعل بعدها في مكانه العادي: [[denn die Arbeit ist wichtig]].',
      ),
    ],
    message: 'Liebe Ronja,\nam Sonntag haben wir im Park Müll ___. Es waren dreißig Leute da, von ___ ich nur zwei kannte. Danach gab es für alle Suppe. Nächstes Mal ___ du auch mitkommen!\nLiebe Grüße\nAmal',
    gaps: [
      WritingGap(
        answer: 'gesammelt',
        distractors: ['sammeln', 'sammelte'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … gesammelt]].',
      ),
      WritingGap(
        answer: 'denen',
        distractors: ['die', 'deren'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Leute, von denen ich zwei kannte]].',
      ),
      WritingGap(
        answer: 'musst',
        distractors: ['müsst', 'muss'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[du musst mitkommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-16',
    titleGerman: 'Ein großes Familienfest',
    title: 'حفل عائلي كبير',
    situation: Phrase(
      'Ihre Oma ist neunzig geworden, und die ganze Familie hat gefeiert. Ihre Freundin Luise konnte nicht kommen. Schreiben Sie ihr eine E-Mail.',
      'بلغت جدّتك التسعين واحتفلت العائلة كلها. لم تستطع صديقتك [[Luise]] أن تأتي. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie das Fest.', 'صف الحفل.'),
      Phrase(
        'Begründen Sie: Welches Geschenk war das schönste und warum?',
        'علّل: ما أجمل هدية ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie Luise vor, Ihre Oma zu besuchen.',
        'اقترح على [[Luise]] أن تزور جدّتك.',
      ),
    ],
    model: [
      'Liebe Luise,',
      'wir haben dich am Samstag sehr vermisst! Oma hat dreimal nach dir gefragt.',
      'Es waren über sechzig Gäste da, sogar ein Cousin aus Kanada. Nach dem Essen haben wir bis Mitternacht getanzt, und Oma ging als Letzte nach Hause.',
      'Das schönste Geschenk war ein Buch mit alten Fotos, weil jeder eine Geschichte dazu geschrieben hatte. Oma hat gelacht und geweint.',
      'Möchtest du sie am Sonntag mit mir besuchen? Sie zeigt dir bestimmt gern das Buch, und Kuchen ist auch noch da.',
      'Liebe Grüße\nSarra',
    ],
    modelTranslation: 'عزيزتي لويزه، اشتقنا إليك كثيراً يوم السبت! سألت جدّتي عنك ثلاث مرّات. حضر أكثر من ستين ضيفاً، حتى ابن عمّ من كندا. بعد الأكل رقصنا حتى منتصف الليل، وكانت جدّتي آخر من ذهب إلى البيت. أجمل هدية كانت كتاباً فيه صور قديمة، لأن كل واحد كتب قصة عنها. ضحكت جدّتي وبكت. هل تريدين أن تزوريها معي يوم الأحد؟ ستريك الكتاب بسرور بالتأكيد، وما زال هناك كعك أيضاً. مع أحرّ التحيات، سارة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Alle, die gekommen sind, haben getanzt.',
        distractors: [
          'Alle, der gekommen sind, haben getanzt.',
          'Alle, die sind gekommen, haben getanzt.',
          'Alle, die gekommen ist, haben getanzt.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[alle, die gekommen sind]].',
      ),
    ],
    message: 'Lieber Bastian,\nam Freitag heiratet meine Schwester, und ich ___ eine Rede halten. Ich habe Angst ___, dass ich alles vergesse. Kannst du mir helfen, etwas Lustiges zu ___?\nViele Grüße\nHamza',
    gaps: [
      WritingGap(
        answer: 'muss',
        distractors: ['musst', 'müssen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich muss … halten]].',
      ),
      WritingGap(
        answer: 'davor',
        distractors: ['dafür', 'darauf'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[Angst davor, dass …]].',
      ),
      WritingGap(
        answer: 'schreiben',
        distractors: ['geschrieben', 'schreibe'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[helfen, etwas zu schreiben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-17',
    titleGerman: 'Mein Handy ist weg',
    title: 'ضاع هاتفي',
    situation: Phrase(
      'Sie haben Ihr Handy verloren und eine Woche ohne Telefon gelebt. Ihr Freund Julius hat sich Sorgen gemacht. Schreiben Sie ihm eine E-Mail.',
      'أضعت هاتفك وعشت أسبوعاً بلا هاتف. قلق عليك صديقك [[Julius]]. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Wie haben Sie das Handy verloren?',
        'صف: كيف أضعت الهاتف؟',
      ),
      Phrase(
        'Begründen Sie: Was war ohne Handy besonders schwierig und warum?',
        'علّل: ما الصعب جداً بلا هاتف ولماذا؟',
      ),
      Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
    ],
    model: [
      'Lieber Julius,',
      'es tut mir leid, dass du dir Sorgen gemacht hast! Mir geht es gut, nur mein Handy ist weg.',
      'Letzten Montag bin ich im Bus eingeschlafen. Als ich aufwachte, musste ich schnell aussteigen, und das Handy blieb auf dem Sitz liegen.',
      'Am schwierigsten war der Weg zu neuen Adressen, weil ich keine Karte hatte. Ich habe so viele Leute gefragt, dass ich jetzt den halben Stadtteil kenne!',
      'Wollen wir uns am Donnerstag um sechs im Café Mokka treffen? Ich warte dort, ganz altmodisch, ohne Nachricht.',
      'Bis Donnerstag!\nDein Ayoub',
    ],
    modelTranslation: 'عزيزي يوليوس، أنا آسف لأنك قلقت! أنا بخير، هاتفي فقط ضاع. يوم الاثنين الماضي نمت في الحافلة. عندما استيقظت كان عليّ أن أنزل بسرعة، وبقي الهاتف على المقعد. الأصعب كان الطريق إلى عناوين جديدة، لأنه لم تكن لديّ خريطة. سألت ناساً كثيرين حتى صرت أعرف نصف الحيّ! هل نلتقي يوم الخميس في السادسة في مقهى موكا؟ سأنتظر هناك بالطريقة القديمة، بلا رسائل. إلى اللقاء يوم الخميس! صديقك أيوب',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe mir große Sorgen gemacht.',
        distractors: [
          'Ich habe mich große Sorgen gemacht.',
          'Ich habe mir große Sorgen genommen.',
          'Ich bin mir große Sorgen gemacht.',
        ],
        optionsAreGerman: true,
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[sich Sorgen machen]].',
      ),
    ],
    message: 'Liebe Charlotte,\ngestern habe ich meinen Schlüssel ___ Büro vergessen. Ich musste zwei Stunden warten, ___ mein Bruder kam. Jetzt habe ich einen zweiten Schlüssel ___ lassen.\nLiebe Grüße\nRahma',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['ins', 'in'],
        explanation: '[[in + dem = im]] مع المكان: [[im Büro]].',
      ),
      WritingGap(
        answer: 'bis',
        distractors: ['seit', 'nachdem'],
        explanation: '[[bis]] تحدّد النهاية: [[bis mein Bruder kam]].',
      ),
      WritingGap(
        answer: 'machen',
        distractors: ['gemacht', 'zu machen'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[einen Schlüssel machen lassen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-18',
    titleGerman: 'Endlich der Führerschein',
    title: 'أخيراً رخصة القيادة',
    situation: Phrase(
      'Sie haben beim dritten Mal die Führerscheinprüfung bestanden. Ihre Freundin Mira hat immer an Sie geglaubt. Schreiben Sie ihr eine E-Mail.',
      'نجحت في امتحان القيادة في المرّة الثالثة. صديقتك [[Mira]] آمنت بك دائماً. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Wie war die Prüfung?', 'صف: كيف كان الامتحان؟'),
      Phrase(
        'Begründen Sie: Warum hat es diesmal geklappt?',
        'علّل: لماذا نجح الأمر هذه المرّة؟',
      ),
      Phrase(
        'Schlagen Sie eine gemeinsame Fahrt vor.',
        'اقترح رحلة معاً بالسيارة.',
      ),
    ],
    model: [
      'Liebe Mira,',
      'du hattest recht: Beim dritten Mal klappt es! Seit gestern habe ich den Führerschein.',
      'Die Prüfung dauerte fast eine Stunde. Ich musste durch die Innenstadt fahren und zwischen zwei teuren Autos parken. Der Prüfer hat die ganze Zeit kein Wort gesagt.',
      'Diesmal hat es geklappt, weil ich vorher gut geschlafen und langsam geatmet habe, genau wie du es mir geraten hast.',
      'Wie wäre es mit einem Ausflug ans Meer? Mein Onkel leiht mir am Samstag sein Auto. Du darfst die Musik aussuchen.',
      'Danke für alles!\nDeine Emna',
    ],
    modelTranslation: 'عزيزتي ميرا، كنت على حق: في المرّة الثالثة ينجح الأمر! منذ أمس لديّ رخصة القيادة. استمرّ الامتحان ساعة تقريباً. كان عليّ أن أقود في وسط المدينة وأن أركن بين سيارتين غاليتين. لم يقل الممتحن كلمة واحدة طوال الوقت. نجح الأمر هذه المرّة لأني نمت جيداً قبله وتنفّست ببطء، تماماً كما نصحتني. ما رأيك في رحلة إلى البحر؟ عمّي يعيرني سيارته يوم السبت. يمكنك أن تختاري الموسيقى. شكراً على كل شيء! صديقتك آمنة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح؟',
        answer: 'Was hältst du davon, ans Meer zu fahren?',
        distractors: [
          'Warum bist du ans Meer gefahren?',
          'Ans Meer zu fahren ist verboten.',
          'Damals fuhren wir oft ans Meer.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[Was hältst du davon?]].',
      ),
    ],
    message: 'Lieber Theo,\nmein altes Auto ist schon wieder in der Werkstatt. Die Reparatur ist teurer, ___ ich gedacht habe. Ich überlege, ___ ich es verkaufen soll. Was ___ du an meiner Stelle machen?\nViele Grüße\nJamel',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'dass'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[teurer, als ich gedacht habe]].',
      ),
      WritingGap(
        answer: 'ob',
        distractors: ['dass', 'wenn'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob ich es verkaufen soll]].',
      ),
      WritingGap(
        answer: 'würdest',
        distractors: ['wirst', 'würde'],
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[Was würdest du machen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-19',
    titleGerman: 'Unser Gemüsegarten',
    title: 'حديقة خضارنا',
    situation: Phrase(
      'Sie haben mit Ihren Nachbarn einen kleinen Garten angelegt. Ihr Freund Konstantin interessiert sich für Pflanzen. Schreiben Sie ihm eine E-Mail.',
      'أنشأت مع جيرانك حديقة صغيرة. يهتمّ صديقك [[Konstantin]] بالنباتات. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie den Garten.', 'صف الحديقة.'),
      Phrase(
        'Begründen Sie: Warum macht Ihnen die Gartenarbeit Spaß?',
        'علّل: لماذا تستمتع بالعمل في الحديقة؟',
      ),
      Phrase(
        'Bitten Sie Konstantin um Rat und laden Sie ihn ein.',
        'اطلب من [[Konstantin]] نصيحة وادعُه.',
      ),
    ],
    model: [
      'Lieber Konstantin,',
      'erinnerst du dich an den hässlichen Hof hinter unserem Haus? Du würdest ihn nicht wiedererkennen!',
      'Im März haben wir dort mit fünf Nachbarn einen Garten angelegt. Jetzt wachsen da Tomaten, Salat und sehr viele Zucchini. In der Mitte steht eine Bank aus altem Holz.',
      'Mir macht das großen Spaß, weil ich den ganzen Tag im Büro sitze und dort endlich etwas mit den Händen tue.',
      'Nur unsere Paprika wird nicht rot. Hast du einen Tipp? Komm doch am Sonntag vorbei und sieh sie dir an!',
      'Viele Grüße\nChokri',
    ],
    modelTranslation: 'عزيزي كونستانتين، هل تتذكّر الفناء القبيح خلف مبنانا؟ لن تعرفه الآن! في مارس أنشأنا فيه مع خمسة جيران حديقة. الآن تنمو هناك طماطم وخسّ وكوسا كثير جداً. وفي الوسط مقعد من خشب قديم. أستمتع بذلك كثيراً، لأني أجلس طوال اليوم في المكتب، وهناك أعمل أخيراً شيئاً بيديّ. الفلفل فقط لا يصبح أحمر. هل لديك نصيحة؟ مرّ علينا يوم الأحد وانظر إليه! مع تحياتي الكثيرة، شكري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Blumen müssen täglich gegossen werden.',
        distractors: [
          'Die Blumen müssen täglich gießen werden.',
          'Die Blumen müssen täglich gegossen worden.',
          'Die Blumen müssen täglich werden gegossen.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[müssen gegossen werden]].',
      ),
    ],
    message: 'Liebe Henrike,\nauf meinem Balkon wachsen jetzt Kräuter, ___ ich jeden Abend zum Kochen brauche. Man muss sie nur ___ gießen. Soll ich ___ beim nächsten Besuch ein paar mitbringen?\nLiebe Grüße\nMeryem',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['den', 'das'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Kräuter, die ich brauche]].',
      ),
      WritingGap(
        answer: 'regelmäßig',
        distractors: ['regelmäßige', 'regelmäßigen'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[Man muss sie regelmäßig gießen]].',
      ),
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[ich bringe dir etwas mit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-20',
    titleGerman: 'Wieder gesund',
    title: 'شفيت',
    situation: Phrase(
      'Sie waren zehn Tage im Krankenhaus. Ihre Kollegin und Freundin Annika hat Ihnen Blumen geschickt. Schreiben Sie ihr eine E-Mail.',
      'كنت عشرة أيام في المستشفى. أرسلت إليك زميلتك وصديقتك [[Annika]] أزهاراً. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Bedanken Sie sich und beschreiben Sie: Wie geht es Ihnen jetzt?',
        'اشكرها وصف: كيف حالك الآن؟',
      ),
      Phrase(
        'Begründen Sie: Was hat Ihnen im Krankenhaus gutgetan und warum?',
        'علّل: ما الذي أراحك في المستشفى ولماذا؟',
      ),
      Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
    ],
    model: [
      'Liebe Annika,',
      'vielen Dank für die wunderschönen Blumen! Sie standen neben meinem Bett und haben das ganze Zimmer verschönert.',
      'Seit gestern bin ich wieder zu Hause. Das Bein tut kaum noch weh, aber ich soll noch zwei Wochen mit Krücken gehen.',
      'Am meisten haben mir die Gespräche mit meinem Zimmernachbarn geholfen, weil er immer Witze erzählte. Er ist 84 und lernt gerade Spanisch!',
      'Hast du am Samstagnachmittag Zeit? Du könntest zu mir kommen, denn die Treppe ist für mich noch zu anstrengend. Ich habe Tee und zu viel Schokolade.',
      'Herzliche Grüße\nNabil',
    ],
    modelTranslation: 'عزيزتي أنيكا، شكراً جزيلاً على الأزهار الرائعة! كانت بجانب سريري وجمّلت الغرفة كلها. أنا في البيت من جديد منذ أمس. لا تكاد ساقي تؤلمني، لكن عليّ أن أمشي أسبوعين آخرين بالعكّازات. أكثر ما ساعدني هو الحديث مع جاري في الغرفة، لأنه كان يحكي نكتاً دائماً. عمره 84 ويتعلّم الآن الإسبانية! هل لديك وقت بعد ظهر السبت؟ يمكنك أن تأتي إليّ، لأن الدرج ما زال متعباً جداً لي. لديّ شاي وشوكولاتة أكثر من اللازم. مع تحياتي القلبية، نبيل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mir geht es schon viel besser.',
        distractors: [
          'Ich gehe schon viel besser.',
          'Mich geht es schon viel besser.',
          'Mir gehe es schon viel besser.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[mir geht es besser]].',
      ),
    ],
    message: 'Lieber Simon,\nder Arzt hat gesagt, ___ ich mich mehr bewegen soll. Jetzt gehe ich jeden Tag eine halbe Stunde ___. Willst du mich begleiten? Zu zweit macht es ___ Spaß!\nViele Grüße\nTahar',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['ob', 'was'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich mich bewegen soll]].',
      ),
      WritingGap(
        answer: 'spazieren',
        distractors: ['zu spazieren', 'spaziert'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich gehe spazieren]].',
      ),
      WritingGap(
        answer: 'mehr',
        distractors: ['viele', 'meist'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[mehr Spaß]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-21',
    titleGerman: 'Auf dem Flohmarkt',
    title: 'في سوق الأشياء القديمة',
    situation: Phrase(
      'Sie haben am Sonntag auf einem Flohmarkt alte Sachen verkauft. Ihre Freundin Sophie wollte auch kommen, hat aber verschlafen. Schreiben Sie ihr eine E-Mail.',
      'بعت يوم الأحد أشياء قديمة في سوق للأشياء المستعملة. أرادت صديقتك [[Sophie]] أن تأتي أيضاً، لكنها تأخّرت في النوم. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Was haben Sie verkauft?', 'صف: ماذا بعت؟'),
      Phrase(
        'Begründen Sie: Was war das Lustigste und warum?',
        'علّل: ما أكثر شيء مضحك ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie vor, das nächste Mal zusammen zu verkaufen.',
        'اقترح أن تبيعا معاً في المرّة القادمة.',
      ),
    ],
    model: [
      'Liebe Sophie,',
      'na, hast du endlich ausgeschlafen? Du hast am Sonntag viel verpasst!',
      'Um sieben Uhr war mein Tisch fertig: Bücher, Geschirr, drei Lampen und mein altes Radio. Bis zum Mittag hatte ich fast alles verkauft und 85 Euro verdient.',
      'Am lustigsten war ein älterer Herr. Er kaufte meine Vase und kam nach einer Stunde zurück, weil seine Frau genau dieselbe schon zu Hause hatte!',
      'Der nächste Flohmarkt findet am 9. Juni statt. Sollen wir uns einen Tisch teilen? Ich rufe dich auch an, damit du rechtzeitig aufwachst.',
      'Liebe Grüße\nAida',
    ],
    modelTranslation: 'عزيزتي صوفي، هل نمت أخيراً بما يكفي؟ فاتك الكثير يوم الأحد! في السابعة كانت طاولتي جاهزة: كتب وأوانٍ وثلاثة مصابيح ومذياعي القديم. حتى الظهر كنت قد بعت كل شيء تقريباً وكسبت 85 يورو. أكثر ما أضحكني كان سيداً مسنّاً. اشترى مزهريتي ورجع بعد ساعة، لأن زوجته لديها في البيت مزهرية مثلها تماماً! السوق القادم في 9 يونيو. هل نتقاسم طاولة؟ سأتّصل بك أيضاً حتى تستيقظي في الوقت المناسب. مع أحرّ التحيات، عايدة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Markt findet jeden Sonntag statt.',
        distractors: [
          'Der Markt stattfindet jeden Sonntag.',
          'Der Markt findet statt jeden Sonntag an.',
          'Der Markt findet jeden Sonntag.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[findet … statt]].',
      ),
    ],
    message: 'Lieber Maximilian,\nich räume gerade meinen Keller auf und finde Dinge, ___ ich längst vergessen hatte. ___ sie wegzuwerfen, möchte ich sie verschenken. Hast du ___ für ein altes Rad?\nViele Grüße\nIssam',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'das'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[Dinge, die ich vergessen hatte]].',
      ),
      WritingGap(
        answer: 'Statt',
        distractors: ['Um', 'Nachdem'],
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[statt sie wegzuwerfen]].',
      ),
      WritingGap(
        answer: 'Interesse',
        distractors: ['Interessen', 'interessiert'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Interesse haben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-22',
    titleGerman: 'Eine Reise mit Hindernissen',
    title: 'رحلة مليئة بالعقبات',
    situation: Phrase(
      'Sie wollten übers Wochenende nach Prag fahren, aber die Reise lief anders als geplant. Schreiben Sie Ihrem Freund Laurenz eine E-Mail.',
      'أردت أن تسافر في عطلة نهاية الأسبوع إلى براغ، لكن الرحلة سارت على غير ما خُطّط لها. اكتب إلى صديقك [[Laurenz]] رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Was ist unterwegs passiert?',
        'صف: ماذا حدث في الطريق؟',
      ),
      Phrase(
        'Begründen Sie: Warum hat Ihnen die Reise trotzdem gefallen?',
        'علّل: لماذا أعجبتك الرحلة مع ذلك؟',
      ),
      Phrase('Schlagen Sie eine gemeinsame Reise vor.', 'اقترح رحلة معاً.'),
    ],
    model: [
      'Lieber Laurenz,',
      'viele Grüße aus … nein, nicht aus Prag! Dort bin ich nie angekommen.',
      'Unser Zug blieb wegen eines Sturms in einem winzigen Ort stehen. Es gab kein Hotel, deshalb durften wir in der Sporthalle schlafen. Die Leute aus dem Dorf brachten Decken und heiße Suppe.',
      'Trotzdem war es ein tolles Wochenende, weil ich dort sehr nette Menschen kennengelernt habe. Wir haben sogar zusammen Volleyball gespielt!',
      'Prag möchte ich aber noch sehen. Hättest du im Oktober Zeit mitzufahren? Diesmal nehmen wir den Bus.',
      'Schöne Grüße\nKhalil',
    ],
    modelTranslation: 'عزيزي لاورنتس، تحياتي من… لا، ليس من براغ! لم أصل إليها أبداً. توقّف قطارنا بسبب عاصفة في مكان صغير جداً. لم يكن هناك فندق، لذلك سُمح لنا بأن ننام في قاعة الرياضة. أحضر أهل القرية أغطية وشوربة ساخنة. مع ذلك كانت عطلة رائعة، لأني تعرّفت هناك على أناس لطفاء جداً. حتى إننا لعبنا الكرة الطائرة معاً! لكني ما زلت أريد أن أرى براغ. هل لديك وقت في أكتوبر لتسافر معي؟ هذه المرّة نأخذ الحافلة. مع تحياتي الجميلة، خليل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wegen eines Unfalls kam ich zu spät.',
        distractors: [
          'Wegen einem Unfalls kam ich zu spät.',
          'Wegen eines Unfalls ich kam zu spät.',
          'Weil eines Unfalls kam ich zu spät.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wegen]] و[[trotz]] و[[während]] يأتي [[Genitiv]]: [[wegen eines Unfalls]].',
      ),
    ],
    message: 'Liebe Franziska,\nwir sitzen seit zwei Stunden am Flughafen, ___ das Flugzeug hat Verspätung. Zum Glück habe ich ein Buch dabei. Ich habe versucht, dich ___, aber du bist nicht ans Telefon ___.\nLiebe Grüße\nHanen',
    gaps: [
      WritingGap(
        answer: 'denn',
        distractors: ['weil', 'deshalb'],
        explanation: '[[denn]] تذكر السبب، والفعل بعدها في مكانه العادي: [[denn das Flugzeug hat Verspätung]].',
      ),
      WritingGap(
        answer: 'anzurufen',
        distractors: ['zu anrufen', 'anrufen'],
        explanation: 'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[anzurufen]].',
      ),
      WritingGap(
        answer: 'gegangen',
        distractors: ['gehen', 'gingst'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[bist … gegangen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-23',
    titleGerman: 'Ein Buch, das man lesen muss',
    title: 'كتاب يجب أن يُقرأ',
    situation: Phrase(
      'Sie haben ein Buch gelesen, das Sie begeistert hat. Ihre Freundin Helene liest auch gern. Schreiben Sie ihr eine E-Mail.',
      'قرأت كتاباً أعجبك جداً. صديقتك [[Helene]] تحبّ القراءة أيضاً. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Worum geht es in dem Buch?',
        'صف: عمّ يتحدّث الكتاب؟',
      ),
      Phrase(
        'Begründen Sie: Warum hat es Ihnen so gut gefallen?',
        'علّل: لماذا أعجبك كثيراً؟',
      ),
      Phrase(
        'Schlagen Sie vor, das Buch zu tauschen und darüber zu sprechen.',
        'اقترح أن تتبادلا الكتب وتتحدّثا عنها.',
      ),
    ],
    model: [
      'Liebe Helene,',
      'gestern habe ich bis drei Uhr nachts gelesen und war heute im Büro schrecklich müde. Schuld ist „Der Garten am Fluss“!',
      'In dem Roman findet eine junge Frau im Haus ihrer Großmutter alte Briefe. Sie sucht den Mann, der sie geschrieben hat, und lernt dabei ihre Familie neu kennen.',
      'Das Buch hat mir so gefallen, weil die Personen echt wirken. Außerdem ist die Sprache einfach, sodass ich fast alles verstanden habe.',
      'Wollen wir tauschen? Du liest meinen Roman, ich lese deinen, und nächsten Monat sprechen wir beim Tee darüber.',
      'Liebe Grüße\nJihen',
    ],
    modelTranslation: 'عزيزتي هيلينه، قرأت أمس حتى الثالثة ليلاً، وكنت اليوم متعبة جداً في المكتب. السبب هو «الحديقة على النهر»! في الرواية تجد شابّة في بيت جدّتها رسائل قديمة. تبحث عن الرجل الذي كتبها، وبذلك تتعرّف على عائلتها من جديد. أعجبني الكتاب كثيراً لأن الشخصيات تبدو حقيقية. ولغته سهلة أيضاً، ففهمت كل شيء تقريباً. هل نتبادل؟ تقرئين روايتي وأقرأ روايتك، وفي الشهر القادم نتحدّث عنهما مع الشاي. مع أحرّ التحيات، جيهان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das ist der Film, von dem ich erzählt habe.',
        distractors: [
          'Das ist der Film, von den ich erzählt habe.',
          'Das ist der Film, dem ich von erzählt habe.',
          'Das ist der Film, von dem habe ich erzählt.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[der Film, von dem ich erzählt habe]].',
      ),
    ],
    message: 'Lieber Moriz,\nich habe eine Serie entdeckt, ___ Handlung in Tunis spielt! Je länger ich schaue, ___ spannender wird es. Du musst sie unbedingt sehen, ___ wir darüber reden können.\nViele Grüße\nNizar',
    gaps: [
      WritingGap(
        answer: 'deren',
        distractors: ['dessen', 'die'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[eine Serie, deren Handlung …]].',
      ),
      WritingGap(
        answer: 'desto',
        distractors: ['als', 'wie'],
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je länger, desto spannender]].',
      ),
      WritingGap(
        answer: 'damit',
        distractors: ['um', 'obwohl'],
        explanation: 'الهدف مع فاعل آخر: [[damit]] والفعل المصرّف في الآخر: [[damit wir darüber reden können]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-24',
    titleGerman: 'Neue Nachbarn',
    title: 'جيران جدد',
    situation: Phrase(
      'In die Wohnung neben Ihnen ist eine Familie eingezogen. Ihre frühere Nachbarin Dagmar möchte wissen, wie die Leute sind. Schreiben Sie ihr eine E-Mail.',
      'انتقلت عائلة إلى الشقّة التي بجانبك. تريد جارتك السابقة [[Dagmar]] أن تعرف كيف هم. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie die neuen Nachbarn.', 'صف الجيران الجدد.'),
      Phrase(
        'Begründen Sie: Warum verstehen Sie sich gut mit ihnen?',
        'علّل: لماذا تتفاهم معهم جيداً؟',
      ),
      Phrase('Laden Sie Dagmar ein.', 'ادعُ [[Dagmar]].'),
    ],
    model: [
      'Liebe Dagmar,',
      'seit du ausgezogen bist, war es bei uns sehr ruhig. Aber das ist jetzt vorbei!',
      'In deiner Wohnung lebt nun eine Familie aus Portugal mit vier Kindern und einem Papagei. Der Papagei kann schon „Guten Morgen“ auf Deutsch sagen, und zwar um fünf Uhr.',
      'Ich verstehe mich trotzdem gut mit ihnen, weil sie immer hilfsbereit sind. Letzte Woche haben sie meinen Tisch repariert, ohne Geld zu nehmen.',
      'Am 20. Mai machen wir ein Hoffest. Komm doch auch! Dann lernst du alle kennen, sogar den Papagei.',
      'Herzliche Grüße\nLatifa',
    ],
    modelTranslation: 'عزيزتي داغمار، منذ أن انتقلت كان المكان عندنا هادئاً جداً. لكن ذلك انتهى الآن! تعيش في شقّتك الآن عائلة من البرتغال مع أربعة أطفال وببغاء. الببغاء يستطيع أن يقول «صباح الخير» بالألمانية، وذلك في الخامسة صباحاً. مع ذلك أتفاهم معهم جيداً، لأنهم مستعدّون دائماً للمساعدة. الأسبوع الماضي صلّحوا طاولتي بلا أن يأخذوا مالاً. في 20 مايو نقيم حفلاً في الفناء. تعالي أنت أيضاً! عندها تتعرّفين على الجميع، حتى الببغاء. مع تحياتي القلبية، لطيفة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sie grüßt, ohne mich anzusehen.',
        distractors: [
          'Sie grüßt, ohne mich ansehen.',
          'Sie grüßt, ohne zu mich ansehen.',
          'Sie grüßt, ohne dass mich anzusehen.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne mich anzusehen]].',
      ),
    ],
    message: 'Lieber Gregor,\nseit gestern wohnt über mir ein Musiker. Er spielt Trompete, ___ er auch nachts tut! Ich habe schon mit ihm ___, aber er hat nur gelächelt. ___ soll ich jetzt machen?\nViele Grüße\nSofien',
    gaps: [
      WritingGap(
        answer: 'was',
        distractors: ['das', 'die'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[was er auch nachts tut]].',
      ),
      WritingGap(
        answer: 'gesprochen',
        distractors: ['sprechen', 'sprach'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … gesprochen]].',
      ),
      WritingGap(
        answer: 'Was',
        distractors: ['Wie viel', 'Wen'],
        explanation: 'في السؤال: كلمة السؤال ثم الفعل ثم الفاعل: [[Was soll ich machen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-25',
    titleGerman: 'Ein Sprachpartner aus Bremen',
    title: 'شريك لغوي من بريمن',
    situation: Phrase(
      'Sie treffen sich seit einem Monat mit einem Sprachpartner. Ihre Freundin Selina hat Ihnen diese Idee gegeben. Schreiben Sie ihr eine E-Mail.',
      'تلتقي منذ شهر بشريك لتبادل اللغات. صديقتك [[Selina]] هي التي أعطتك الفكرة. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase(
        'Beschreiben Sie: Wie laufen die Treffen ab?',
        'صف: كيف تسير اللقاءات؟',
      ),
      Phrase(
        'Begründen Sie: Was hilft Ihnen am meisten und warum?',
        'علّل: ما الذي يفيدك أكثر ولماذا؟',
      ),
      Phrase(
        'Schlagen Sie ein Treffen zu dritt vor.',
        'اقترح لقاءً بثلاثة أشخاص.',
      ),
    ],
    model: [
      'Liebe Selina,',
      'deine Idee mit dem Sprachpartner war Gold wert!',
      'Seit vier Wochen treffe ich mich jeden Dienstag mit Henrik aus Bremen. Zuerst sprechen wir dreißig Minuten Deutsch, danach dreißig Minuten Arabisch. Wir reden über alles, sogar über schlechte Filme.',
      'Am meisten hilft mir, dass er mich nicht sofort unterbricht. So habe ich weniger Angst, Fehler zu machen, und spreche viel flüssiger.',
      'Er möchte dich gern kennenlernen. Sollen wir nächsten Dienstag zu dritt essen gehen? Ich kenne ein gutes libanesisches Restaurant.',
      'Liebe Grüße\nBasma',
    ],
    modelTranslation: 'عزيزتي سيلينا، فكرتك عن الشريك اللغوي لا تُقدّر بثمن! منذ أربعة أسابيع ألتقي كل ثلاثاء بهنريك من بريمن. نتكلّم أوّلاً ثلاثين دقيقة بالألمانية، ثم ثلاثين دقيقة بالعربية. نتحدّث عن كل شيء، حتى عن الأفلام السيئة. أكثر ما يفيدني أنه لا يقاطعني فوراً. هكذا يقلّ خوفي من الأخطاء وأتكلّم بطلاقة أكبر بكثير. يودّ أن يتعرّف عليك. هل نذهب نحن الثلاثة إلى الأكل يوم الثلاثاء القادم؟ أعرف مطعماً لبنانياً جيداً. مع أحرّ التحيات، بسمة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe keine Angst, Fehler zu machen.',
        distractors: [
          'Ich habe keine Angst, Fehler machen.',
          'Ich habe keine Angst, zu Fehler machen.',
          'Ich habe keine Angst, dass Fehler machen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[keine Angst, Fehler zu machen]].',
      ),
    ],
    message: 'Lieber Valentin,\nich habe ein neues Wort gelernt: „Fernweh“. Es beschreibt den Wunsch, weit weg zu ___. In meiner Sprache gibt es ___ Wort dafür. Kennst ___ noch andere schöne Wörter?\nViele Grüße\nOussema',
    gaps: [
      WritingGap(
        answer: 'reisen',
        distractors: ['reist', 'gereist'],
        explanation:
            'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[den Wunsch, zu reisen]].',
      ),
      WritingGap(
        answer: 'kein',
        distractors: ['nicht', 'keinen'],
        explanation:
            'ننفي الاسم بـ[[kein]] وتأخذ نهاية الأداة: [[es gibt kein Wort]].',
      ),
      WritingGap(
        answer: 'du',
        distractors: ['ihr', 'Sie'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Kennst du …?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-26',
    titleGerman: 'Umzug in eine andere Stadt',
    title: 'الانتقال إلى مدينة أخرى',
    situation: Phrase(
      'Sie werden in zwei Monaten für Ihre Arbeit nach Hannover ziehen. Ihr bester Freund Leonard weiß es noch nicht. Schreiben Sie ihm eine E-Mail.',
      'ستنتقل بعد شهرين إلى هانوفر من أجل عملك. أقرب أصدقائك [[Leonard]] لا يعرف ذلك بعد. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie Ihre neue Stelle.', 'صف عملك الجديد.'),
      Phrase(
        'Begründen Sie: Warum fällt Ihnen der Umzug schwer?',
        'علّل: لماذا يصعب عليك الانتقال؟',
      ),
      Phrase(
        'Schlagen Sie vor, wie Sie in Kontakt bleiben können.',
        'اقترح كيف تبقيان على اتصال.',
      ),
    ],
    model: [
      'Lieber Leonard,',
      'ich muss dir etwas sagen, und du sollst es als Erster erfahren: Im März ziehe ich nach Hannover.',
      'Ich habe dort eine Stelle in einem großen Krankenhaus bekommen. Ich werde eine kleine Station leiten und verdiene deutlich mehr als jetzt.',
      'Trotzdem fällt mir der Umzug schwer, weil alle meine Freunde hier leben, vor allem du.',
      'Lass uns etwas ausmachen: Einmal im Monat besuchen wir uns, abwechselnd bei dir und bei mir. Der Zug braucht nur zwei Stunden. Was meinst du?',
      'Dein alter Freund\nMourad',
    ],
    modelTranslation: 'عزيزي ليونارد، عليّ أن أقول لك شيئاً، وأريد أن تكون أول من يعرف: في مارس أنتقل إلى هانوفر. حصلت هناك على عمل في مستشفى كبير. سأدير قسماً صغيراً وأكسب أكثر بوضوح من الآن. مع ذلك يصعب عليّ الانتقال، لأن كل أصدقائي يعيشون هنا، وأنت أوّلهم. لنتّفق على شيء: نزور بعضنا مرّة في الشهر، مرّة عندك ومرّة عندي. القطار يحتاج إلى ساعتين فقط. ما رأيك؟ صديقك القديم مراد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir werden uns bald wiedersehen.',
        distractors: [
          'Wir werden uns bald wiedergesehen.',
          'Wir werden bald uns zu wiedersehen.',
          'Wir wollen uns bald wiedersehen werden.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir werden … wiedersehen]].',
      ),
    ],
    message: 'Liebe Theresia,\nmorgen ist mein letzter Tag in der Firma. ___ fünf Jahren kenne ich dort jeden. Zum Abschied möchte ich ___ Kollegen einen Kuchen backen. Weißt du, ___ die meisten mögen?\nLiebe Grüße\nWided',
    gaps: [
      WritingGap(
        answer: 'Nach',
        distractors: ['Vor', 'Ab'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[nach fünf Jahren]].',
      ),
      WritingGap(
        answer: 'meinen',
        distractors: ['meine', 'meinem'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[meinen Kollegen einen Kuchen backen]].',
      ),
      WritingGap(
        answer: 'welchen',
        distractors: ['welcher', 'welches'],
        explanation:
            '[[welch-]] تأخذ نهاية أداة الاسم: [[welchen Kuchen sie mögen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-27',
    titleGerman: 'Sport nach Feierabend',
    title: 'رياضة بعد العمل',
    situation: Phrase(
      'Seit drei Monaten spielen Sie in einer Volleyballgruppe für Anfänger. Ihr Freund Rainer sitzt den ganzen Tag am Schreibtisch. Schreiben Sie ihm eine E-Mail.',
      'تلعب منذ ثلاثة أشهر في مجموعة كرة طائرة للمبتدئين. يجلس صديقك [[Rainer]] طوال اليوم إلى المكتب. اكتب إليه رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie das Training.', 'صف التدريب.'),
      Phrase(
        'Begründen Sie: Warum tut Ihnen der Sport gut?',
        'علّل: لماذا تفيدك الرياضة؟',
      ),
      Phrase(
        'Laden Sie Rainer zum Training ein.',
        'ادعُ [[Rainer]] إلى التدريب.',
      ),
    ],
    model: [
      'Lieber Rainer,',
      'was macht dein Rücken? Tut er immer noch weh? Dann habe ich etwas für dich!',
      'Seit drei Monaten spiele ich jeden Mittwoch Volleyball. Zuerst wärmen wir uns auf, danach spielen wir in zwei Mannschaften. Wir sind alle Anfänger, deshalb fliegt der Ball oft in die falsche Richtung.',
      'Der Sport tut mir gut, weil ich dabei die Arbeit völlig vergesse. Außerdem habe ich keine Rückenschmerzen mehr.',
      'Komm nächsten Mittwoch um sieben in die Sporthalle am Park! Du brauchst nur Turnschuhe und gute Laune.',
      'Sportliche Grüße\nLamine',
    ],
    modelTranslation: 'عزيزي راينر، كيف حال ظهرك؟ هل ما زال يؤلمك؟ إذن لديّ شيء لك! ألعب منذ ثلاثة أشهر كل أربعاء الكرة الطائرة. نقوم أوّلاً بالإحماء ثم نلعب في فريقين. كلّنا مبتدئون، لذلك تطير الكرة كثيراً في الاتجاه الخطأ. هذه الرياضة تفيدني، لأني أنسى فيها العمل تماماً. ولم يعد ظهري يؤلمني أيضاً. تعال يوم الأربعاء القادم في السابعة إلى قاعة الرياضة عند الحديقة! لا تحتاج إلا إلى حذاء رياضي ومزاج جيد. مع تحياتي الرياضية، الأمين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Du brauchst nichts mitzubringen.',
        distractors: [
          'Du brauchst nichts zu mitbringen.',
          'Du brauchst nichts mitbringst.',
          'Du brauchst nicht nichts mitzubringen.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[mitzubringen]].',
      ),
    ],
    message: 'Liebe Wiebke,\nich möchte schwimmen lernen, ___ ich schon vierzig bin! Der Kurs beginnt ___ Montag. Ein bisschen Angst habe ich schon. Hättest du Lust, mich zu ___?\nLiebe Grüße\nNajet',
    gaps: [
      WritingGap(
        answer: 'obwohl',
        distractors: ['bis', 'damit'],
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl ich schon vierzig bin]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Montag]].',
      ),
      WritingGap(
        answer: 'begleiten',
        distractors: ['begleitet', 'begleite'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[Lust, mich zu begleiten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-1-28',
    titleGerman: 'Das Klassentreffen',
    title: 'لقاء زملاء المدرسة',
    situation: Phrase(
      'Sie haben nach zehn Jahren Ihre alte Schulklasse wiedergesehen. Ihre Schulfreundin Friederike war nicht da. Schreiben Sie ihr eine E-Mail.',
      'رأيت زملاء صفّك القديم بعد عشر سنوات. لم تكن صديقتك من المدرسة [[Friederike]] هناك. اكتب إليها رسالة إلكترونية.',
    ),
    points: [
      Phrase('Beschreiben Sie: Wie war das Treffen?', 'صف: كيف كان اللقاء؟'),
      Phrase(
        'Begründen Sie: Wer hat Sie am meisten überrascht und warum?',
        'علّل: من فاجأك أكثر ولماذا؟',
      ),
      Phrase('Machen Sie einen Vorschlag für ein Treffen.', 'اقترح لقاءً.'),
    ],
    model: [
      'Liebe Friederike,',
      'warum warst du am Freitag nicht beim Klassentreffen? Alle haben nach dir gefragt!',
      'Wir waren achtzehn Leute und saßen im Garten eines Restaurants. Zuerst war es etwas steif, aber nach einer Stunde redeten alle durcheinander, genau wie früher im Unterricht.',
      'Am meisten hat mich Boris überrascht, weil er jetzt Lehrer ist. Er hat doch nie seine Hausaufgaben gemacht!',
      'Ich habe viele Fotos für dich gemacht. Können wir uns nächste Woche sehen? Dann erzähle ich dir alles in Ruhe.',
      'Liebe Grüße\nZeineb',
    ],
    modelTranslation: 'عزيزتي فريدريكه، لماذا لم تكوني يوم الجمعة في لقاء الصفّ؟ سأل الجميع عنك! كنّا ثمانية عشر شخصاً وجلسنا في حديقة مطعم. في البداية كان الجوّ رسمياً قليلاً، لكن بعد ساعة تكلّم الجميع في وقت واحد، تماماً كما كنّا في الدروس. أكثر من فاجأني هو بوريس، لأنه معلّم الآن. ولم يكن ينجز واجباته أبداً! التقطت صوراً كثيرة من أجلك. هل يمكننا أن نلتقي الأسبوع القادم؟ عندها أحكي لك كل شيء بهدوء. مع أحرّ التحيات، زينب',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Früher durften wir im Unterricht nicht sprechen.',
        distractors: [
          'Früher durften wir im Unterricht nicht gesprochen.',
          'Früher dürfen wir im Unterricht nicht sprachen.',
          'Früher wir durften im Unterricht nicht sprechen.',
        ],
        optionsAreGerman: true,
        explanation: 'في الماضي نستعمل صيغة الـ[[Präteritum]] للفعل المساعد: [[wir durften nicht sprechen]].',
      ),
    ],
    message: 'Lieber Gustav,\nich habe auf dem Dachboden unser altes Klassenfoto ___! Du stehst ganz links und trägst einen ___ Pullover. Weißt du noch, ___ das Mädchen neben dir hieß?\nViele Grüße\nMehrez',
    gaps: [
      WritingGap(
        answer: 'gefunden',
        distractors: ['finden', 'fand'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … gefunden]].',
      ),
      WritingGap(
        answer: 'roten',
        distractors: ['roter', 'rotes'],
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen roten Pullover]].',
      ),
      WritingGap(
        answer: 'wie',
        distractors: ['was', 'wen'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie das Mädchen hieß]].',
      ),
    ],
  ),
];

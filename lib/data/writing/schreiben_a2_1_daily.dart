import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية الرسائل القصيرة متاع A2 (الجزء 1): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenA2Part1Daily = [
  WritingUnit(
    id: 'schreiben-a2-1-04',
    titleGerman: 'Der Schlüssel',
    title: 'المفتاح',
    situation: Phrase(
      'Sie haben Ihren Schlüssel bei Ihrer Freundin Lea vergessen. Schreiben Sie ihr eine SMS.',
      'نسيت مفتاحك عند صديقتك [[Lea]]. اكتب إليها رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, was passiert ist.', 'قل ماذا حدث.'),
      Phrase('Beschreiben Sie den Schlüssel.', 'صف المفتاح.'),
      Phrase('Schlagen Sie ein Treffen vor.', 'اقترح لقاءً.'),
    ],
    model: [
      'Hallo Lea,',
      'ich habe meinen Schlüssel bei dir vergessen.',
      'Er hat einen roten Anhänger und liegt vielleicht im Bad.',
      'Kann ich ihn um acht Uhr abholen?',
      'Liebe Grüße\nSami',
    ],
    modelTranslation: 'مرحباً ليا، نسيت مفتاحي عندك. عليه تعليقة حمراء وربما هو في الحمّام. هل يمكنني أن آخذه في الثامنة؟ مع محبّتي، سامي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe meine Tasche im Bus vergessen.',
        distractors: [
          'Ich habe vergessen meine Tasche im Bus.',
          'Ich bin meine Tasche im Bus vergessen.',
          'Ich meine Tasche habe im Bus vergessen.',
        ],
        optionsAreGerman: true,
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … vergessen]].',
      ),
    ],
    message: 'Hallo Tim,\nhast du ___ Handy gesehen? Ich habe es gestern bei dir ___. Es liegt vielleicht auf ___ Sofa.\nBis später\nNora',
    gaps: [
      WritingGap(
        answer: 'mein',
        distractors: ['meinen', 'meine'],
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[mein Handy]].',
      ),
      WritingGap(
        answer: 'vergessen',
        distractors: ['vergesse', 'vergisst'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe es … vergessen]].',
      ),
      WritingGap(
        answer: 'dem',
        distractors: ['den', 'der'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[auf dem Sofa]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-05',
    titleGerman: 'Hilfe beim Umzug',
    title: 'مساعدة في الانتقال',
    situation: Phrase(
      'Sie ziehen am Samstag um. Schreiben Sie Ihrem Freund Jonas eine SMS.',
      'ستنتقل إلى مسكن جديد يوم السبت. اكتب إلى صديقك [[Jonas]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Erzählen Sie von Ihrem Umzug.', 'احكِ عن انتقالك.'),
      Phrase('Bitten Sie um Hilfe.', 'اطلب المساعدة.'),
      Phrase('Laden Sie ihn danach zum Essen ein.', 'ادعه بعد ذلك إلى الطعام.'),
    ],
    model: [
      'Hi Jonas,',
      'am Samstag ziehe ich in meine neue Wohnung um.',
      'Kannst du mir helfen, weil die Möbel schwer sind?',
      'Danach lade ich dich zum Essen ein!',
      'Viele Grüße\nRami',
    ],
    modelTranslation: 'مرحباً يوناس، سأنتقل يوم السبت إلى شقّتي الجديدة. هل يمكنك أن تساعدني لأن الأثاث ثقيل؟ بعد ذلك أدعوك إلى الطعام! تحياتي، رامي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Am Samstag ziehe ich um.',
        distractors: [
          'Am Samstag umziehe ich.',
          'Am Samstag ich ziehe um.',
          'Am Samstag ziehe um ich.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich ziehe um]].',
      ),
    ],
    message: 'Hallo Mia,\nich ziehe nächste Woche ___. Hilfst du ___? Wir fangen ___ neun Uhr an.\nLiebe Grüße\nAmin',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['aus', 'zu'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich ziehe um]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Hilfst du mir?]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um neun Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-06',
    titleGerman: 'Kino oder Restaurant?',
    title: 'سينما أم مطعم؟',
    situation: Phrase(
      'Ihre Freundin Vera möchte am Freitag ins Kino gehen, aber Sie kennen den Film schon. Antworten Sie ihr.',
      'تريد صديقتك [[Vera]] أن تذهب يوم الجمعة إلى السينما، لكنك تعرف الفيلم. أجبها.',
    ),
    points: [
      Phrase('Bedanken Sie sich für die Idee.', 'اشكرها على الفكرة.'),
      Phrase(
        'Sagen Sie, warum Sie den Film nicht sehen möchten.',
        'قل لماذا لا تريد أن ترى الفيلم.',
      ),
      Phrase('Machen Sie einen anderen Vorschlag.', 'قدّم اقتراحاً آخر.'),
    ],
    model: [
      'Liebe Vera,',
      'danke für deine Idee!',
      'Leider habe ich den Film schon letzte Woche gesehen.',
      'Wollen wir lieber zusammen essen gehen?',
      'Ich kenne ein gutes Restaurant.',
      'Bis bald\nYasser',
    ],
    modelTranslation: 'عزيزتي فيرا، شكراً على فكرتك! للأسف شاهدت الفيلم في الأسبوع الماضي. هل نذهب بدلاً من ذلك للأكل معاً؟ أعرف مطعماً جيّداً. إلى اللقاء قريباً، ياسر',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich komme nicht, weil ich arbeiten muss.',
        distractors: [
          'Ich komme nicht, weil ich muss arbeiten.',
          'Ich komme nicht, weil muss ich arbeiten.',
          'Ich komme nicht, weil arbeiten ich muss.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil ich arbeiten muss]].',
      ),
    ],
    message: 'Hallo Paul,\ndanke für ___ Einladung! Ich ___ das Theaterstück schon gesehen. Gehen wir ___ Museum?\nGruß\nSonja',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'das'],
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für die Einladung]].',
      ),
      WritingGap(
        answer: 'habe',
        distractors: ['bin', 'hat'],
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Ich habe … gesehen]].',
      ),
      WritingGap(
        answer: 'ins',
        distractors: ['im', 'in'],
        explanation:
            '[[in + das = ins]] مع الاتجاه إلى مكان محايد: [[ins Museum]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-07',
    titleGerman: 'Die Katze füttern',
    title: 'إطعام القطّة',
    situation: Phrase(
      'Sie fahren übers Wochenende weg. Schreiben Sie Ihrer Nachbarin Karin eine SMS.',
      'ستسافر في نهاية الأسبوع. اكتب إلى جارتك [[Karin]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, wohin Sie fahren.', 'قل إلى أين تسافر.'),
      Phrase('Bitten Sie Karin um etwas.', 'اطلب منها شيئاً.'),
      Phrase('Erklären Sie, wo der Schlüssel ist.', 'اشرح أين المفتاح.'),
    ],
    model: [
      'Liebe Karin,',
      'ich fahre bis Sonntag zu meiner Schwester nach Bonn.',
      'Kannst du bitte meine Katze füttern?',
      'Der Schlüssel liegt im Briefkasten.',
      'Ich bringe dir etwas mit!',
      'Danke\nFarah',
    ],
    modelTranslation: 'عزيزتي كارين، سأسافر حتى الأحد إلى أختي في بون. هل يمكنك أن تطعمي قطّتي من فضلك؟ المفتاح في صندوق البريد. سأُحضر لك شيئاً! شكراً، فرح',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Schlüssel liegt unter der Matte.',
        distractors: [
          'Der Schlüssel liegt unter die Matte.',
          'Der Schlüssel liegt unter den Matte.',
          'Den Schlüssel liegt unter der Matte.',
        ],
        optionsAreGerman: true,
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[unter der Matte]].',
      ),
    ],
    message: 'Hallo Herr Beck,\nich bin zwei Wochen ___ Urlaub. Können Sie bitte ___ Blumen gießen? Der Schlüssel ist bei ___ Schwester.\nVielen Dank\nLina Amor',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['in', 'am'],
        explanation: '[[in + dem = im]] مع المكان: [[im Urlaub]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[die Blumen gießen]].',
      ),
      WritingGap(
        answer: 'meiner',
        distractors: ['meine', 'meinen'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei meiner Schwester]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-08',
    titleGerman: 'Glückwunsch zur Prüfung',
    title: 'تهنئة بالنجاح',
    situation: Phrase(
      'Ihr Freund Mehmet hat die Prüfung bestanden. Schreiben Sie ihm eine SMS.',
      'نجح صديقك [[Mehmet]] في الامتحان. اكتب إليه رسالة قصيرة.',
    ),
    points: [
      Phrase('Gratulieren Sie ihm.', 'هنّئه.'),
      Phrase('Fragen Sie nach der Prüfung.', 'اسأل عن الامتحان.'),
      Phrase('Schlagen Sie eine kleine Feier vor.', 'اقترح احتفالاً صغيراً.'),
    ],
    model: [
      'Lieber Mehmet,',
      'herzlichen Glückwunsch zur bestandenen Prüfung!',
      'War der schriftliche Teil sehr schwer?',
      'Ich finde, wir müssen das feiern.',
      'Hast du morgen Abend Zeit für ein Eis?',
      'Viele Grüße\nBilel',
    ],
    modelTranslation: 'عزيزي محمد، مبروك نجاحك في الامتحان! هل كان الجزء الكتابي صعباً جداً؟ أرى أننا يجب أن نحتفل بذلك. هل عندك وقت مساء غد لتناول المثلّجات؟ مع تحياتي، بلال',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Lieber Mehmet,',
        distractors: ['Liebe Mehmet,', 'Lieber Herr Mehmet,', 'Lieb Mehmet,'],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Liebe Ina,\nich ___ gehört, dass du eine neue Arbeit ___. Das freut ___ sehr!\nAlles Gute\nKhaled',
    gaps: [
      WritingGap(
        answer: 'habe',
        distractors: ['bin', 'hat'],
        explanation: 'الماضي بـ[[haben]] مع أغلب الأفعال: [[Ich habe gehört]].',
      ),
      WritingGap(
        answer: 'hast',
        distractors: ['haben', 'hat'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[du … hast]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'ich'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[Das freut mich]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-09',
    titleGerman: 'Krank im Bett',
    title: 'مريض في الفراش',
    situation: Phrase(
      'Sie wollten heute mit Ihrem Kollegen Ralf Sport machen, aber Sie sind krank. Schreiben Sie ihm.',
      'كنت ستمارس الرياضة اليوم مع زميلك [[Ralf]]، لكنك مريض. اكتب إليه.',
    ),
    points: [
      Phrase('Sagen Sie ab.', 'ألغِ الموعد.'),
      Phrase('Erklären Sie, was Sie haben.', 'اشرح ممَّ تشكو.'),
      Phrase('Schlagen Sie einen neuen Tag vor.', 'اقترح يوماً جديداً.'),
    ],
    model: [
      'Hallo Ralf,',
      'leider kann ich heute nicht zum Sport kommen.',
      'Ich habe seit gestern Fieber und liege im Bett.',
      'Passt dir vielleicht der nächste Dienstag?',
      'Sportliche Grüße\nHichem',
    ],
    modelTranslation: 'مرحباً رالف، للأسف لا أستطيع أن آتي اليوم إلى الرياضة. عندي حمّى منذ أمس وأنا في الفراش. هل يناسبك الثلاثاء القادم؟ تحيات رياضية، هشام',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mir geht es heute nicht gut.',
        distractors: [
          'Ich geht es heute nicht gut.',
          'Mich geht es heute nicht gut.',
          'Mein geht es heute nicht gut.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Mir geht es nicht gut]].',
      ),
    ],
    message: 'Lieber Udo,\nich ___ heute beim Arzt. Er sagt, dass ich zu Hause bleiben ___. Mein Kopf tut ___ weh.\nBis bald\nDina',
    gaps: [
      WritingGap(
        answer: 'war',
        distractors: ['bin', 'hatte'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[ich war beim Arzt]].',
      ),
      WritingGap(
        answer: 'muss',
        distractors: ['müssen', 'musst'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich … bleiben muss]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[tut mir weh]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-10',
    titleGerman: 'Ein Buch zurückgeben',
    title: 'إعادة كتاب',
    situation: Phrase(
      'Ihre Freundin Greta hat Ihnen ein Buch geliehen. Schreiben Sie ihr eine SMS.',
      'أعارتك صديقتك [[Greta]] كتاباً. اكتب إليها رسالة قصيرة.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكرها.'),
      Phrase(
        'Sagen Sie, wie Sie das Buch gefunden haben.',
        'قل كيف وجدت الكتاب.',
      ),
      Phrase('Schreiben Sie, wann Sie es zurückgeben.', 'اكتب متى تعيده.'),
    ],
    model: [
      'Liebe Greta,',
      'vielen Dank für das Buch!',
      'Die Geschichte war so spannend, dass ich nachts gelesen habe.',
      'Ich gebe es dir am Montag im Kurs zurück.',
      'Schönes Wochenende\nMouna',
    ],
    modelTranslation: 'عزيزتي غريتا، شكراً جزيلاً على الكتاب! كانت القصّة مشوّقة جداً حتى إنني كنت أقرأ ليلاً. سأعيده إليك يوم الاثنين في الدورة. نهاية أسبوع سعيدة، منى',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich gebe dir das Geld morgen zurück.',
        distractors: [
          'Ich gebe dich das Geld morgen zurück.',
          'Ich gebe zurück dir das Geld morgen.',
          'Ich zurückgebe dir das Geld morgen.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich gebe … zurück]].',
      ),
    ],
    message: 'Hallo Max,\nich brauche ___ Kamera wieder. Kannst du sie ___ morgen mitbringen? Ich mache ___ Samstag einen Ausflug.\nGruß\nAdam',
    gaps: [
      WritingGap(
        answer: 'meine',
        distractors: ['meinen', 'mein'],
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[meine Kamera]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Kannst du sie mir mitbringen?]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Samstag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-11',
    titleGerman: 'Neue Telefonnummer',
    title: 'رقم هاتف جديد',
    situation: Phrase(
      'Sie haben ein neues Handy und eine neue Nummer. Schreiben Sie Ihrer Tante Ruth.',
      'عندك هاتف جديد ورقم جديد. اكتب إلى خالتك [[Ruth]].',
    ),
    points: [
      Phrase('Sagen Sie, warum Sie schreiben.', 'قل لماذا تكتب.'),
      Phrase(
        'Erklären Sie, was mit dem alten Handy war.',
        'اشرح ماذا حدث للهاتف القديم.',
      ),
      Phrase('Bitten Sie um einen Anruf.', 'اطلب مكالمة.'),
    ],
    model: [
      'Liebe Tante Ruth,',
      'das ist meine neue Nummer.',
      'Mein altes Handy ist ins Wasser gefallen und funktioniert nicht mehr.',
      'Ruf mich doch heute Abend an!',
      'Viele Grüße\nFadi',
    ],
    modelTranslation: 'عزيزتي الخالة روت، هذا رقمي الجديد. سقط هاتفي القديم في الماء ولم يعد يعمل. اتّصلي بي هذا المساء! مع تحياتي، فادي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Handy ist ins Wasser gefallen.',
        distractors: [
          'Mein Handy hat ins Wasser gefallen.',
          'Mein Handy ist gefallen ins Wasser.',
          'Mein Handy ist in Wasser fallen.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist … gefallen]].',
      ),
    ],
    message: 'Hallo Oma,\nich habe ein ___ Tablet. Jetzt können wir uns auch ___. Rufst du mich ___ Sonntag an?\nDein Elias',
    gaps: [
      WritingGap(
        answer: 'neues',
        distractors: ['neuer', 'neuen'],
        explanation: 'بعد [[ein / mein / kein]] مع المحايد تنتهي الصفة بـ[[-es]]: [[ein neues Tablet]].',
      ),
      WritingGap(
        answer: 'sehen',
        distractors: ['sieht', 'gesehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … sehen]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['um', 'im'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Sonntag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-12',
    titleGerman: 'Der Bus fährt nicht',
    title: 'الحافلة لا تسير',
    situation: Phrase(
      'Sie sind auf dem Weg zum Deutschkurs. Der Bus fährt heute nicht. Schreiben Sie Ihrer Lehrerin Anja.',
      'أنت في الطريق إلى دورة الألمانية. الحافلة لا تسير اليوم. اكتب إلى معلّمتك [[Anja]].',
    ),
    points: [
      Phrase('Sagen Sie, wo Sie sind.', 'قل أين أنت.'),
      Phrase('Erklären Sie das Problem.', 'اشرح المشكلة.'),
      Phrase('Schreiben Sie, wann Sie kommen.', 'اكتب متى تأتي.'),
    ],
    model: [
      'Hallo Anja,',
      'ich stehe noch an der Haltestelle.',
      'Heute fahren keine Busse, weil die Fahrer streiken.',
      'Ich gehe jetzt zu Fuß und bin um halb zehn da.',
      'Bis gleich\nOlfa',
    ],
    modelTranslation: 'مرحباً أنيا، ما زلت واقفة في الموقف. لا تسير الحافلات اليوم لأن السائقين مضربون. سأمشي الآن وأصل في التاسعة والنصف. إلى اللقاء بعد قليل، ألفة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich gehe zu Fuß, weil kein Bus fährt.',
        distractors: [
          'Ich gehe zu Fuß, weil fährt kein Bus.',
          'Ich gehe zu Fuß, weil kein fährt Bus.',
          'Ich gehe zu Fuß, weil es fährt kein Bus.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil kein Bus fährt]].',
      ),
    ],
    message: 'Lieber Sven,\nmein Zug hat ___ Stunde Verspätung. Ich glaube, dass ich erst um acht Uhr ___. Fangt ihr bitte ohne ___ an?\nHana',
    gaps: [
      WritingGap(
        answer: 'eine',
        distractors: ['ein', 'einen'],
        explanation: 'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[eine Stunde Verspätung]].',
      ),
      WritingGap(
        answer: 'komme',
        distractors: ['kommen', 'kommt'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich … komme]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'ich'],
        explanation: 'بعد [[ohne]] يأتي [[Akkusativ]]: [[ohne mich]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-13',
    titleGerman: 'Ein Tisch zu verschenken',
    title: 'طاولة مجّانية',
    situation: Phrase(
      'Sie haben im Internet gelesen, dass Herr Ulrich einen Tisch verschenkt. Schreiben Sie ihm.',
      'قرأت على الإنترنت أن السيد [[Ulrich]] يهدي طاولة. اكتب إليه.',
    ),
    points: [
      Phrase('Sagen Sie, dass Sie den Tisch möchten.', 'قل إنك تريد الطاولة.'),
      Phrase('Fragen Sie nach der Größe.', 'اسأل عن الحجم.'),
      Phrase('Schlagen Sie eine Zeit zum Abholen vor.', 'اقترح وقتاً لأخذها.'),
    ],
    model: [
      'Guten Tag Herr Ulrich,',
      'ich interessiere mich für den Tisch.',
      'Können Sie mir sagen, wie groß er ist?',
      'Ich könnte ihn morgen ab 17 Uhr abholen.',
      'Viele Grüße\nNidhal Sassi',
    ],
    modelTranslation: 'مرحباً سيد أولريش، أنا مهتمّ بالطاولة. هل يمكنك أن تقول لي ما حجمها؟ أستطيع أن آخذها غداً ابتداءً من الخامسة. مع تحياتي، نضال الساسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich interessiere mich für das Fahrrad.',
        distractors: [
          'Ich interessiere mich auf das Fahrrad.',
          'Ich interessiere für das Fahrrad.',
          'Ich interessiere mir für das Fahrrad.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich interessieren für]].',
      ),
    ],
    message: 'Hallo Frau Ernst,\nist ___ Schrank noch da? Ich interessiere ___ sehr für ihn. Kann ich ihn am ___ holen?\nMoez Turki',
    gaps: [
      WritingGap(
        answer: 'der',
        distractors: ['den', 'dem'],
        explanation: 'الفاعل في [[Nominativ]]: [[der Schrank ist da]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'sich'],
        explanation:
            'ضمير الفعل الانعكاسي يوافق الفاعل: [[ich interessiere mich]].',
      ),
      WritingGap(
        answer: 'Wochenende',
        distractors: ['Woche', 'Uhr'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[am Wochenende]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-14',
    titleGerman: 'Danke für die Hilfe',
    title: 'شكراً على المساعدة',
    situation: Phrase(
      'Ihr Nachbar Willi hat gestern Ihren Computer repariert. Schreiben Sie ihm eine SMS.',
      'صلّح جارك [[Willi]] أمس حاسوبك. اكتب إليه رسالة قصيرة.',
    ),
    points: [
      Phrase('Bedanken Sie sich bei ihm.', 'اشكره.'),
      Phrase(
        'Sagen Sie, wie der Computer jetzt funktioniert.',
        'قل كيف يعمل الحاسوب الآن.',
      ),
      Phrase('Bieten Sie ihm auch etwas an.', 'اعرض عليه شيئاً أيضاً.'),
    ],
    model: [
      'Lieber Willi,',
      'danke für deine Hilfe gestern!',
      'Mein Computer ist jetzt viel schneller als vorher.',
      'Brauchst du auch einmal Hilfe? Ich backe dir gern einen Kuchen!',
      'Herzliche Grüße\nIkram',
    ],
    modelTranslation: 'عزيزي فيلي، شكراً على مساعدتك أمس! حاسوبي الآن أسرع بكثير من قبل. هل تحتاج أنت أيضاً إلى مساعدة؟ يسرّني أن أخبز لك كعكة! مع أحرّ التحيات، إكرام',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Handy ist schneller als deins.',
        distractors: [
          'Mein Handy ist schneller wie deins.',
          'Mein Handy ist mehr schnell als deins.',
          'Mein Handy ist am schneller als deins.',
        ],
        optionsAreGerman: true,
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[schneller als]].',
      ),
    ],
    message: 'Liebe Elke,\nvielen Dank ___ deine Hilfe! Der Schrank steht jetzt ___ Schlafzimmer. Er ist schöner ___ der alte.\nDeine Rim',
    gaps: [
      WritingGap(
        answer: 'für',
        distractors: ['auf', 'von'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[danken für]].',
      ),
      WritingGap(
        answer: 'im',
        distractors: ['ins', 'in'],
        explanation: '[[in + dem = im]] مع المكان: [[im Schlafzimmer]].',
      ),
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'dass'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[schöner als]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-15',
    titleGerman: 'Wo bleibst du?',
    title: 'أين أنت؟',
    situation: Phrase(
      'Sie warten am Theater auf Ihren Freund Ole. Er kommt nicht. Schreiben Sie ihm eine SMS.',
      'تنتظر صديقك [[Ole]] عند المسرح. لم يأتِ. اكتب إليه رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, wo Sie warten.', 'قل أين تنتظر.'),
      Phrase('Fragen Sie, was los ist.', 'اسأل ماذا حدث.'),
      Phrase('Schreiben Sie, was Sie jetzt machen.', 'اكتب ماذا ستفعل الآن.'),
    ],
    model: [
      'Hallo Ole,',
      'ich warte seit zwanzig Minuten vor dem Theater.',
      'Ist etwas passiert?',
      'Das Stück beginnt gleich, deshalb gehe ich hinein.',
      'Deine Karte liegt an der Kasse.',
      'Bis gleich\nZied',
    ],
    modelTranslation: 'مرحباً أوله، أنتظر منذ عشرين دقيقة أمام المسرح. هل حدث شيء؟ ستبدأ المسرحية حالاً، لذلك سأدخل. تذكرتك عند الصندوق. إلى اللقاء بعد قليل، زياد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich warte auf dich.',
        distractors: [
          'Ich warte für dich.',
          'Ich warte dich.',
          'Ich warte auf dir.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[warten auf]].',
      ),
    ],
    message: 'Hallo Kim,\nich sitze schon ___ Café und warte ___ dich. Es ist voll, ___ habe ich einen Tisch genommen.\nRami',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['ins', 'in'],
        explanation: '[[in + dem = im]] مع المكان: [[im Café]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[warten auf]].',
      ),
      WritingGap(
        answer: 'deshalb',
        distractors: ['weil', 'dass'],
        explanation: '[[deshalb]] تذكر النتيجة ويأتي الفعل بعدها مباشرة: [[deshalb habe ich …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-16',
    titleGerman: 'Was soll ich mitbringen?',
    title: 'ماذا أُحضر معي؟',
    situation: Phrase(
      'Ihre Freundin Frieda hat Sie zum Grillen eingeladen. Antworten Sie mit einer SMS.',
      'دعتك صديقتك [[Frieda]] إلى حفل شواء. أجب برسالة قصيرة.',
    ),
    points: [
      Phrase('Bedanken Sie sich und sagen Sie zu.', 'اشكرها واقبل الدعوة.'),
      Phrase(
        'Fragen Sie, was Sie mitbringen können.',
        'اسأل ماذا يمكنك أن تُحضر.',
      ),
      Phrase('Schreiben Sie, was Sie nicht essen.', 'اكتب ما الذي لا تأكله.'),
    ],
    model: [
      'Liebe Frieda,',
      'vielen Dank für die Einladung, ich komme gern!',
      'Soll ich einen Salat oder Getränke mitbringen?',
      'Übrigens esse ich kein Schweinefleisch.',
      'Ich freue mich auf Samstag!',
      'Deine\nLatifa',
    ],
    modelTranslation: 'عزيزتي فريدا، شكراً جزيلاً على الدعوة، يسعدني أن آتي! هل أُحضر سلطة أم مشروبات؟ بالمناسبة، أنا لا آكل لحم الخنزير. أتطلّع إلى يوم السبت! لطيفة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich freue mich auf das Fest.',
        distractors: [
          'Ich freue mich für das Fest.',
          'Ich freue auf das Fest.',
          'Ich freue mir auf das Fest.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich freuen auf]].',
      ),
    ],
    message: 'Hallo Jan,\nwir feiern morgen ___ Garten. ___ du bitte Brot mitbringen? Wir freuen ___ auf dich!\nSalma und Ali',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['ins', 'in'],
        explanation: '[[in + dem = im]] مع المكان: [[im Garten]].',
      ),
      WritingGap(
        answer: 'Kannst',
        distractors: ['Kann', 'Könnt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Kannst du …?]].',
      ),
      WritingGap(
        answer: 'uns',
        distractors: ['sich', 'euch'],
        explanation: 'ضمير الفعل الانعكاسي يوافق الفاعل: [[wir freuen uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-17',
    titleGerman: 'Der neue Job',
    title: 'العمل الجديد',
    situation: Phrase(
      'Sie haben heute eine neue Arbeit bekommen. Schreiben Sie Ihrer Freundin Paula eine SMS.',
      'حصلت اليوم على عمل جديد. اكتب إلى صديقتك [[Paula]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Erzählen Sie die gute Nachricht.', 'احكِ الخبر السعيد.'),
      Phrase('Schreiben Sie, was Sie dort machen.', 'اكتب ماذا ستعمل هناك.'),
      Phrase('Laden Sie Paula ein.', 'ادعها.'),
    ],
    model: [
      'Liebe Paula,',
      'stell dir vor, ich habe die Stelle bekommen!',
      'Ab Mai arbeite ich als Köchin in einem großen Hotel.',
      'Kommst du am Sonntag zu mir?',
      'Liebe Grüße\nInes',
    ],
    modelTranslation: 'عزيزتي باولا، تخيّلي، حصلت على الوظيفة! سأعمل ابتداءً من مايو طبّاخة في فندق كبير. هل تأتين إليّ يوم الأحد؟ مع محبّتي، إيناس',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich arbeite in einem kleinen Büro.',
        distractors: [
          'Ich arbeite in ein kleines Büro.',
          'Ich arbeite in einem kleine Büro.',
          'Ich arbeite in einen kleinen Büro.',
        ],
        optionsAreGerman: true,
        explanation: 'في [[Dativ]] بعد الأداة تنتهي الصفة بـ[[-en]]: [[in einem kleinen Büro]].',
      ),
    ],
    message: 'Hallo Gabi,\nich habe eine neue ___ gefunden! Ich arbeite jetzt bei ___ Bäckerei. Der Chef ist sehr ___.\nLiebe Grüße\nNour',
    gaps: [
      WritingGap(
        answer: 'Arbeit',
        distractors: ['Arbeiten', 'Arbeiter'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[eine neue Arbeit]].',
      ),
      WritingGap(
        answer: 'einer',
        distractors: ['eine', 'einen'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei einer Bäckerei]].',
      ),
      WritingGap(
        answer: 'nett',
        distractors: ['nette', 'netter'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Der Chef ist nett]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-18',
    titleGerman: 'Ein Geschenk für Oma',
    title: 'هدية لجدّتي',
    situation: Phrase(
      'Ihre Oma wird achtzig. Sie suchen ein Geschenk. Schreiben Sie Ihrem Cousin Finn eine SMS.',
      'ستبلغ جدّتك الثمانين. تبحث عن هدية. اكتب إلى ابن عمّك [[Finn]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Erinnern Sie Finn an den Geburtstag.', 'ذكّره بعيد الميلاد.'),
      Phrase('Schlagen Sie ein Geschenk vor.', 'اقترح هدية.'),
      Phrase('Fragen Sie nach seiner Meinung.', 'اسأل عن رأيه.'),
    ],
    model: [
      'Hallo Finn,',
      'denkst du an Omas Geburtstag am zwölften Juni?',
      'Wir könnten ihr zusammen einen bequemen Sessel schenken.',
      'Der alte ist kaputt.',
      'Was meinst du?',
      'Viele Grüße\nMariem',
    ],
    modelTranslation: 'مرحباً فين، هل تتذكّر عيد ميلاد جدّتنا في الثاني عشر من يونيو؟ يمكننا أن نهديها معاً كرسياً مريحاً. القديم معطّل. ما رأيك؟ مع تحياتي، مريم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir schenken ihr eine Uhr.',
        distractors: [
          'Wir schenken sie eine Uhr.',
          'Wir schenken ihre eine Uhr.',
          'Wir ihr schenken eine Uhr.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Wir schenken ihr …]].',
      ),
    ],
    message: 'Liebe Tina,\nam Freitag hat Papa Geburtstag. Ich möchte ___ ein Buch schenken. Hast ___ eine bessere Idee? Ich brauche ___ Rat.\nLeo',
    gaps: [
      WritingGap(
        answer: 'ihm',
        distractors: ['ihn', 'er'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[ihm ein Buch schenken]].',
      ),
      WritingGap(
        answer: 'du',
        distractors: ['dich', 'dir'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Hast du …?]].',
      ),
      WritingGap(
        answer: 'deinen',
        distractors: ['dein', 'deine'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[deinen Rat]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-19',
    titleGerman: 'Ich bin in Wien!',
    title: 'أنا في فيينا!',
    situation: Phrase(
      'Sie machen gerade Urlaub in Wien. Schreiben Sie Ihrem Kollegen Bernd eine SMS.',
      'أنت الآن في عطلة في فيينا. اكتب إلى زميلك [[Bernd]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Schreiben Sie, wie es Ihnen gefällt.', 'اكتب كيف تعجبك المدينة.'),
      Phrase('Erzählen Sie, was Sie gemacht haben.', 'احكِ ماذا فعلت.'),
      Phrase(
        'Sagen Sie, wann Sie wieder im Büro sind.',
        'قل متى تعود إلى المكتب.',
      ),
    ],
    model: [
      'Hallo Bernd,',
      'Grüße aus Wien! Die Stadt gefällt mir sehr.',
      'Gestern habe ich ein Schloss besichtigt und Torte gegessen.',
      'Am Mittwoch bin ich wieder im Büro.',
      'Bis dann\nKhalil',
    ],
    modelTranslation: 'مرحباً بيرند، تحيات من فيينا! تعجبني المدينة كثيراً. زرت أمس قصراً وأكلت كعكة. سأعود إلى المكتب يوم الأربعاء. إلى اللقاء، خليل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das Hotel gefällt mir gut.',
        distractors: [
          'Das Hotel gefällt mich gut.',
          'Ich gefalle das Hotel gut.',
          'Das Hotel gefallen mir gut.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Das Hotel gefällt mir]].',
      ),
    ],
    message: 'Liebe Kollegen,\nwir sind ___ Meer! Das Wetter ist besser ___ zu Hause. Gestern ___ wir mit dem Schiff gefahren.\nEuer Tarek',
    gaps: [
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع [[Meer]] و[[See]] و[[Strand]] نستعمل [[am]] للمكان: [[am Meer]].',
      ),
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'denn'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[besser als]].',
      ),
      WritingGap(
        answer: 'sind',
        distractors: ['haben', 'ist'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[wir sind … gefahren]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-20',
    titleGerman: 'Lernen zu zweit',
    title: 'الدراسة معاً',
    situation: Phrase(
      'Sie haben nächste Woche eine Deutschprüfung. Schreiben Sie Ihrer Freundin Alma aus dem Kurs.',
      'عندك امتحان ألمانية الأسبوع القادم. اكتب إلى صديقتك [[Alma]] من الدورة.',
    ),
    points: [
      Phrase('Schlagen Sie vor, zusammen zu lernen.', 'اقترح أن تدرسا معاً.'),
      Phrase('Schreiben Sie, was für Sie schwer ist.', 'اكتب ما الصعب عندك.'),
      Phrase('Nennen Sie Ort und Zeit.', 'اذكر المكان والوقت.'),
    ],
    model: [
      'Liebe Alma,',
      'wollen wir zusammen für die Prüfung lernen?',
      'Ich finde den Dativ immer noch schwierig.',
      'Ich bin am Donnerstag ab vier in der Bibliothek.',
      'Bis dann\nJihen',
    ],
    modelTranslation: 'عزيزتي ألما، هل ندرس معاً للامتحان؟ ما زلت أجد حالة الجرّ صعبة. سأكون يوم الخميس ابتداءً من الرابعة في المكتبة. إلى اللقاء، جيهان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir lernen für die Prüfung.',
        distractors: [
          'Wir lernen auf die Prüfung.',
          'Wir lernen für der Prüfung.',
          'Wir für die Prüfung lernen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für die Prüfung]].',
      ),
    ],
    message: 'Hallo Kai,\nkannst du mir ___ Hausaufgabe erklären? Ich habe sie nicht ___. Ich bin bis sechs Uhr ___ der Schule.\nAida',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation: 'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[die Hausaufgabe erklären]].',
      ),
      WritingGap(
        answer: 'verstanden',
        distractors: ['verstehen', 'verstehe'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … verstanden]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['im', 'an'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[in der Schule]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-21',
    titleGerman: 'Der Hund ist weg',
    title: 'الكلب اختفى',
    situation: Phrase(
      'Ihr Hund Balu ist weggelaufen. Schreiben Sie Ihrem Nachbarn Horst eine SMS.',
      'هرب كلبك [[Balu]]. اكتب إلى جارك [[Horst]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, was passiert ist.', 'قل ماذا حدث.'),
      Phrase('Beschreiben Sie Ihren Hund.', 'صف كلبك.'),
      Phrase('Bitten Sie um Hilfe.', 'اطلب المساعدة.'),
    ],
    model: [
      'Hallo Horst,',
      'mein Hund Balu ist heute Morgen weggelaufen.',
      'Er ist klein, braun und hat ein blaues Halsband.',
      'Rufst du mich bitte an, wenn du ihn siehst?',
      'Danke\nMalek',
    ],
    modelTranslation: 'مرحباً هورست، هرب كلبي بالو صباح اليوم. هو صغير وبنّي وله طوق أزرق. هل تتّصل بي من فضلك إذا رأيته؟ شكراً، مالك',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ruf mich an, wenn du ihn siehst.',
        distractors: [
          'Ruf mich an, wenn du siehst ihn.',
          'Ruf mich an, wenn siehst du ihn.',
          'Ruf mich an, wenn ihn siehst du.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn du ihn siehst]].',
      ),
    ],
    message: 'Hallo Emma,\n___ du meine Katze gesehen? Sie ist weiß und hat einen ___ Schwanz. Sie ist seit ___ Abend weg.\nLina',
    gaps: [
      WritingGap(
        answer: 'Hast',
        distractors: ['Bist', 'Hat'],
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Hast du … gesehen?]].',
      ),
      WritingGap(
        answer: 'schwarzen',
        distractors: ['schwarzer', 'schwarze'],
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen schwarzen Schwanz]].',
      ),
      WritingGap(
        answer: 'gestern',
        distractors: ['heute', 'morgen'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[seit gestern Abend]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-22',
    titleGerman: 'Ich komme später nach Hause',
    title: 'سأتأخّر في العودة',
    situation: Phrase(
      'Sie kommen heute später nach Hause. Schreiben Sie Ihrer Mitbewohnerin Resi eine SMS.',
      'ستعود اليوم إلى البيت متأخّراً. اكتب إلى زميلتك في السكن [[Resi]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, warum Sie später kommen.', 'قل لماذا تتأخّر.'),
      Phrase(
        'Schreiben Sie etwas über das Abendessen.',
        'اكتب شيئاً عن العشاء.',
      ),
      Phrase('Bitten Sie Resi um einen Gefallen.', 'اطلب منها خدمة.'),
    ],
    model: [
      'Hallo Resi,',
      'ich komme erst um neun, weil wir eine Besprechung haben.',
      'Iss bitte ohne mich, ich esse in der Stadt.',
      'Kannst du die Wäsche aufhängen?',
      'Danke dir\nSonia',
    ],
    modelTranslation: 'مرحباً ريزي، لن آتي قبل التاسعة لأن عندنا اجتماعاً. كلي من فضلك من دوني، سآكل في المدينة. هل يمكنك أن تنشري الغسيل؟ شكراً لك، سنية',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich komme heute spät nach Hause.',
        distractors: [
          'Ich komme heute spät zu Hause.',
          'Ich komme heute spät in Hause.',
          'Ich nach Hause komme heute spät.',
        ],
        optionsAreGerman: true,
        explanation: '[[nach Hause]] للاتجاه، و[[zu Hause]] للمكان: [[Ich komme nach Hause]].',
      ),
    ],
    message: 'Hallo Vater,\nder Kurs ___ heute länger. Ich nehme den Bus ___ halb neun. Warte nicht ___ mich!\nMona',
    gaps: [
      WritingGap(
        answer: 'dauert',
        distractors: ['dauern', 'dauerst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Kurs dauert]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um halb neun]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[warten auf]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-23',
    titleGerman: 'Schwimmen am See',
    title: 'السباحة في البحيرة',
    situation: Phrase(
      'Morgen wird es sehr heiß. Schreiben Sie Ihrer Freundin Ella eine SMS.',
      'سيكون الجوّ حارّاً جداً غداً. اكتب إلى صديقتك [[Ella]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Machen Sie einen Vorschlag für morgen.', 'قدّم اقتراحاً للغد.'),
      Phrase(
        'Schreiben Sie, wie Sie dorthin kommen.',
        'اكتب كيف تصلان إلى هناك.',
      ),
      Phrase('Sagen Sie, was Ella mitbringen soll.', 'قل ماذا يجب أن تُحضر.'),
    ],
    model: [
      'Hi Ella,',
      'morgen wird es heiß. Wollen wir zum See fahren?',
      'Wir können um zehn den Zug nehmen, das dauert nur zwanzig Minuten.',
      'Bring bitte Sonnencreme mit!',
      'Kuss\nSana',
    ],
    modelTranslation: 'مرحباً إيلا، سيكون الجوّ حارّاً غداً. هل نذهب إلى البحيرة؟ يمكننا أن نأخذ القطار في العاشرة، يستغرق ذلك عشرين دقيقة فقط. أحضري معك كريم الشمس من فضلك! قبلاتي، سناء',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir fahren mit dem Zug.',
        distractors: [
          'Wir fahren mit der Zug.',
          'Wir fahren mit den Zug.',
          'Wir fahren bei dem Zug.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit dem Zug]].',
      ),
    ],
    message: 'Hallo Ben,\nes ist heute zu ___ für Sport. Gehen wir lieber ___ Eis essen? Ich hole dich ___ Hause ab.\nKarim',
    gaps: [
      WritingGap(
        answer: 'heiß',
        distractors: ['heißer', 'heiße'],
        explanation: '[[zu]] قبل الصفة تعني أكثر من اللازم: [[zu heiß]].',
      ),
      WritingGap(
        answer: 'ein',
        distractors: ['einen', 'eine'],
        explanation:
            'أداة المحايد لا تتغيّر في [[Akkusativ]]: [[ein Eis essen]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['nach', 'im'],
        explanation:
            '[[nach Hause]] للاتجاه، و[[zu Hause]] للمكان: [[zu Hause]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-24',
    titleGerman: 'Der Arzttermin',
    title: 'موعد الطبيب',
    situation: Phrase(
      'Sie sollten heute Ihren Freund Ludwig zum Arzt bringen, aber Ihr Auto ist kaputt. Schreiben Sie ihm.',
      'كنت ستوصل صديقك [[Ludwig]] اليوم إلى الطبيب، لكن سيارتك معطّلة. اكتب إليه.',
    ),
    points: [
      Phrase('Sagen Sie, was das Problem ist.', 'قل ما المشكلة.'),
      Phrase('Machen Sie einen anderen Vorschlag.', 'قدّم اقتراحاً آخر.'),
      Phrase('Bieten Sie Hilfe an.', 'اعرض المساعدة.'),
    ],
    model: [
      'Lieber Ludwig,',
      'mein Auto fährt heute leider nicht.',
      'Kannst du ein Taxi nehmen? Ich bezahle es natürlich.',
      'Nach dem Termin koche ich gern eine Suppe für dich.',
      'Liebe Grüße\nAymen',
    ],
    modelTranslation: 'عزيزي لودفيغ، سيارتي لا تسير اليوم للأسف. هل يمكنك أن تأخذ سيارة أجرة؟ سأدفع ثمنها طبعاً. وبعد الموعد يسرّني أن أطبخ لك حساءً. مع محبّتي، أيمن',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Nach dem Essen trinke ich Tee.',
        distractors: [
          'Nach dem Essen ich trinke Tee.',
          'Nach das Essen trinke ich Tee.',
          'Nach dem Essen Tee ich trinke.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل في المكان الثاني حتى إذا بدأت الجملة بالوقت: [[Nach dem Essen trinke ich …]].',
      ),
    ],
    message: 'Liebe Doris,\nich kann ___ heute nicht abholen. Mein Auto ist in ___ Werkstatt. Nimm bitte ___ Bus Nummer 8!\nHedi',
    gaps: [
      WritingGap(
        answer: 'dich',
        distractors: ['dir', 'du'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[dich abholen]].',
      ),
      WritingGap(
        answer: 'der',
        distractors: ['die', 'dem'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[in der Werkstatt]].',
      ),
      WritingGap(
        answer: 'den',
        distractors: ['der', 'dem'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[den Bus nehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-25',
    titleGerman: 'Fotos vom Ausflug',
    title: 'صور النزهة',
    situation: Phrase(
      'Sie haben mit Ihrer Kollegin Tina einen Ausflug gemacht. Sie hat viele Fotos. Schreiben Sie ihr.',
      'قمت بنزهة مع زميلتك [[Tina]]. عندها صور كثيرة. اكتب إليها.',
    ),
    points: [
      Phrase(
        'Schreiben Sie, wie der Tag für Sie war.',
        'اكتب كيف كان اليوم بالنسبة إليك.',
      ),
      Phrase('Bitten Sie um die Fotos.', 'اطلب الصور.'),
      Phrase('Schlagen Sie den nächsten Ausflug vor.', 'اقترح النزهة القادمة.'),
    ],
    model: [
      'Liebe Tina,',
      'der Tag in den Bergen war wunderschön!',
      'Kannst du mir bitte deine Fotos schicken?',
      'Meine sind nicht so gut.',
      'Nächstes Mal machen wir eine Radtour, ja?',
      'Grüße\nWael',
    ],
    modelTranslation: 'عزيزتي تينا، كان اليوم في الجبال رائعاً! هل يمكنك أن ترسلي إليّ صورك من فضلك؟ صوري ليست جيّدة. في المرّة القادمة نقوم بجولة بالدرّاجات، أليس كذلك؟ تحياتي، وائل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kannst du mir das Foto schicken?',
        distractors: [
          'Kannst du mich das Foto schicken?',
          'Kannst du schicken mir das Foto?',
          'Kannst du mir das Foto schickst?',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Kannst du mir … schicken?]].',
      ),
    ],
    message: 'Hallo zusammen,\nder Ausflug ___ super! Wir ___ viel gelacht. Ich schicke ___ heute die Bilder.\nEure Rania',
    gaps: [
      WritingGap(
        answer: 'war',
        distractors: ['wart', 'waren'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[der Ausflug war]].',
      ),
      WritingGap(
        answer: 'haben',
        distractors: ['sind', 'hat'],
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Wir haben … gelacht]].',
      ),
      WritingGap(
        answer: 'euch',
        distractors: ['ihr', 'uns'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich schicke euch die Bilder]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-26',
    titleGerman: 'Möbel kaufen',
    title: 'شراء الأثاث',
    situation: Phrase(
      'Sie brauchen ein neues Bett. Ihr Freund Rudi hat ein großes Auto. Schreiben Sie ihm eine SMS.',
      'تحتاج إلى سرير جديد. عند صديقك [[Rudi]] سيارة كبيرة. اكتب إليه رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, was Sie kaufen möchten.', 'قل ماذا تريد أن تشتري.'),
      Phrase(
        'Bitten Sie Rudi um Hilfe mit dem Auto.',
        'اطلب منه المساعدة بالسيارة.',
      ),
      Phrase(
        'Schreiben Sie, wann das Geschäft öffnet.',
        'اكتب متى يفتح المتجر.',
      ),
    ],
    model: [
      'Hallo Rudi,',
      'ich möchte am Samstag ein Bett kaufen, aber mein Auto ist zu klein.',
      'Könntest du mit mir fahren?',
      'Das Möbelhaus öffnet um zehn Uhr.',
      'Danke im Voraus\nBechir',
    ],
    modelTranslation: 'مرحباً رودي، أريد أن أشتري سريراً يوم السبت، لكن سيارتي صغيرة جداً. هل يمكنك أن تذهب معي؟ يفتح متجر الأثاث في العاشرة. شكراً مسبقاً، بشير',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Könntest du mir bitte helfen?',
        distractors: [
          'Könntest du mich bitte helfen?',
          'Könntest du mir bitte hilfst?',
          'Du könntest mir helfen bitte?',
        ],
        optionsAreGerman: true,
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Könntest du …?]].',
      ),
    ],
    message: 'Hi Anke,\nich suche einen ___ Tisch für die Küche. Weißt du, ___ es günstige Möbel gibt? Ich kann ___ Montag fahren.\nDalel',
    gaps: [
      WritingGap(
        answer: 'runden',
        distractors: ['runder', 'runde'],
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen runden Tisch]].',
      ),
      WritingGap(
        answer: 'wo',
        distractors: ['wohin', 'dass'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[Weißt du, wo es … gibt?]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Montag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-27',
    titleGerman: 'Kein Strom',
    title: 'انقطاع الكهرباء',
    situation: Phrase(
      'In Ihrer Wohnung gibt es keinen Strom. Schreiben Sie dem Hausmeister, Herrn Pohl.',
      'لا توجد كهرباء في شقّتك. اكتب إلى حارس المبنى السيد [[Pohl]].',
    ),
    points: [
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase('Fragen Sie, wann er kommen kann.', 'اسأل متى يستطيع أن يأتي.'),
      Phrase('Sagen Sie, wo man Sie findet.', 'قل أين يمكن أن يجدك.'),
    ],
    model: [
      'Guten Abend Herr Pohl,',
      'seit einer Stunde haben wir keinen Strom.',
      'Können Sie heute noch vorbeikommen?',
      'Ich warte bei meiner Nachbarin im dritten Stock.',
      'Mit freundlichen Grüßen\nAsma Jaziri',
    ],
    modelTranslation: 'مساء الخير سيد بول، لا كهرباء عندنا منذ ساعة. هل يمكنك أن تمرّ اليوم؟ سأنتظر عند جارتي في الطابق الثالث. مع أطيب التحيات، أسماء الجزيري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Könnten Sie heute vorbeikommen?',
        distractors: [
          'Kannst du heute vorbeikommen?',
          'Komm heute vorbei!',
          'Sie müssen heute kommen!',
        ],
        optionsAreGerman: true,
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Könnten Sie …?]].',
      ),
    ],
    message: 'Guten Tag Frau Reiter,\n___ gestern ist der Aufzug kaputt. Ich wohne im ___ Stock und kann schlecht laufen. ___ Sie bitte die Firma anrufen?\nEmna Sfar',
    gaps: [
      WritingGap(
        answer: 'Seit',
        distractors: ['Ab', 'Vor'],
        explanation:
            'بعد [[seit]] يأتي [[Dativ]]، والفعل في المضارع: [[seit gestern]].',
      ),
      WritingGap(
        answer: 'fünften',
        distractors: ['fünfter', 'fünfte'],
        explanation: 'في [[Dativ]] بعد الأداة تنتهي الصفة بـ[[-en]]: [[im fünften Stock]].',
      ),
      WritingGap(
        answer: 'Könnten',
        distractors: ['Konnten', 'Könntest'],
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Könnten Sie …?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-28',
    titleGerman: 'Falsche Adresse',
    title: 'عنوان خاطئ',
    situation: Phrase(
      'Ihre Freundin Nele besucht Sie heute zum ersten Mal. Sie findet das Haus nicht. Schreiben Sie ihr.',
      'تزورك صديقتك [[Nele]] اليوم لأوّل مرّة. لا تجد البيت. اكتب إليها.',
    ),
    points: [
      Phrase('Beschreiben Sie den Weg.', 'صف الطريق.'),
      Phrase('Beschreiben Sie Ihr Haus.', 'صف بيتك.'),
      Phrase('Sagen Sie, was Sie jetzt machen.', 'قل ماذا ستفعل الآن.'),
    ],
    model: [
      'Hallo Nele,',
      'geh an der Ampel links und dann bis zur Apotheke.',
      'Mein Haus ist gelb und hat eine grüne Tür.',
      'Ich komme jetzt nach unten.',
      'Bis gleich\nYosra',
    ],
    modelTranslation: 'مرحباً نيله، اتّجهي عند الإشارة إلى اليسار ثم حتى الصيدلية. بيتي أصفر وله باب أخضر. سأنزل الآن. إلى اللقاء بعد قليل، يسرى',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Geh bis zur Kreuzung.',
        distractors: [
          'Geh bis zum Kreuzung.',
          'Geh bis zu die Kreuzung.',
          'Gehst bis zur Kreuzung.',
        ],
        optionsAreGerman: true,
        explanation: '[[zu + der = zur]] مع المؤنّث: [[bis zur Kreuzung]].',
      ),
    ],
    message: 'Hallo Matti,\nmein Haus ist gegenüber ___ Post. Es ___ vier Stockwerke. Du musst zweimal ___.\nFethi',
    gaps: [
      WritingGap(
        answer: 'der',
        distractors: ['die', 'dem'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[gegenüber der Post]].',
      ),
      WritingGap(
        answer: 'hat',
        distractors: ['haben', 'ist'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[es hat]].',
      ),
      WritingGap(
        answer: 'klingeln',
        distractors: ['klingelst', 'geklingelt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[du musst … klingeln]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-29',
    titleGerman: 'Das Konzert fällt aus',
    title: 'أُلغي الحفل',
    situation: Phrase(
      'Sie wollten morgen mit Ihrem Freund Erik in ein Konzert gehen. Es findet nicht statt. Schreiben Sie ihm.',
      'كنت ستذهب غداً مع صديقك [[Erik]] إلى حفل موسيقي. لن يُقام. اكتب إليه.',
    ),
    points: [
      Phrase('Erklären Sie, was passiert ist.', 'اشرح ماذا حدث.'),
      Phrase(
        'Schreiben Sie etwas über das Geld für die Karten.',
        'اكتب شيئاً عن ثمن التذاكر.',
      ),
      Phrase('Schlagen Sie etwas anderes vor.', 'اقترح شيئاً آخر.'),
    ],
    model: [
      'Lieber Erik,',
      'das Konzert morgen fällt aus, weil der Sänger krank ist.',
      'Wir bekommen aber unser Geld zurück.',
      'Wollen wir trotzdem etwas zusammen kochen?',
      'Viele Grüße\nTaha',
    ],
    modelTranslation: 'عزيزي إريك، أُلغي حفل الغد لأن المغنّي مريض. لكننا سنسترجع نقودنا. هل نطبخ مع ذلك شيئاً معاً؟ مع تحياتي، طه',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Kurs fällt heute aus.',
        distractors: [
          'Der Kurs ausfällt heute.',
          'Der Kurs fällt aus heute.',
          'Der Kurs heute fällt aus.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[der Kurs fällt … aus]].',
      ),
    ],
    message: 'Hallo Pia,\ndas Fest ist nicht am Freitag, ___ am Samstag. Hast du ___ noch Zeit? Es beginnt um ___ Uhr.\nRayen',
    gaps: [
      WritingGap(
        answer: 'sondern',
        distractors: ['aber', 'oder'],
        explanation: '[[nicht … sondern]] تصحّح المعلومة: [[nicht am Freitag, sondern am Samstag]].',
      ),
      WritingGap(
        answer: 'da',
        distractors: ['dass', 'damit'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Hast du da Zeit?]].',
      ),
      WritingGap(
        answer: 'acht',
        distractors: ['achte', 'achten'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[um acht Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-30',
    titleGerman: 'Ein Paket für mich',
    title: 'طرد لي',
    situation: Phrase(
      'Heute kommt ein Paket für Sie, aber Sie sind bei der Arbeit. Schreiben Sie Ihrer Nachbarin Ute.',
      'سيصل اليوم طرد لك، لكنك في العمل. اكتب إلى جارتك [[Ute]].',
    ),
    points: [
      Phrase(
        'Bitten Sie Ute, das Paket zu nehmen.',
        'اطلب منها أن تستلم الطرد.',
      ),
      Phrase('Schreiben Sie, was in dem Paket ist.', 'اكتب ماذا في الطرد.'),
      Phrase('Sagen Sie, wann Sie es holen.', 'قل متى تأخذه.'),
    ],
    model: [
      'Liebe Ute,',
      'heute Nachmittag kommt ein Paket für mich.',
      'Kannst du es bitte annehmen?',
      'Es sind neue Schuhe für meinen Sohn.',
      'Ich hole es gegen sieben ab.',
      'Danke\nRaja',
    ],
    modelTranslation: 'عزيزتي أوته، سيصل بعد ظهر اليوم طرد لي. هل يمكنك أن تستلميه من فضلك؟ فيه حذاء جديد لابني. سآخذه نحو السابعة. شكراً، رجاء',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich hole das Paket bei dir ab.',
        distractors: [
          'Ich hole das Paket bei dich ab.',
          'Ich abhole das Paket bei dir.',
          'Ich hole ab das Paket bei dir.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei dir]].',
      ),
    ],
    message: 'Hallo Jens,\nliegt mein Brief bei ___? Der Postbote war um elf Uhr da, aber ich ___ im Garten. Ich komme ___ Mittag vorbei.\nNejib',
    gaps: [
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei dir]].',
      ),
      WritingGap(
        answer: 'war',
        distractors: ['bin', 'hatte'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[ich war im Garten]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Mittag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-31',
    titleGerman: 'Babysitter gesucht',
    title: 'نبحث عن جليسة',
    situation: Phrase(
      'Sie möchten am Freitagabend ausgehen und brauchen einen Babysitter. Schreiben Sie der Studentin Luisa.',
      'تريد أن تخرج مساء الجمعة وتحتاج إلى جليسة أطفال. اكتب إلى الطالبة [[Luisa]].',
    ),
    points: [
      Phrase('Fragen Sie Luisa, ob sie Zeit hat.', 'اسألها إن كان عندها وقت.'),
      Phrase('Erzählen Sie von Ihrem Kind.', 'احكِ عن طفلك.'),
      Phrase('Schreiben Sie, wie viel Sie bezahlen.', 'اكتب كم تدفع.'),
    ],
    model: [
      'Liebe Luisa,',
      'hast du am Freitag von 19 bis 23 Uhr Zeit?',
      'Unser Sohn ist vier und schläft meistens früh.',
      'Wir bezahlen zwölf Euro pro Stunde.',
      'Viele Grüße\nFamilie Mejri',
    ],
    modelTranslation: 'عزيزتي لويزا، هل عندك وقت يوم الجمعة من السابعة إلى الحادية عشرة مساءً؟ عمر ابننا أربع سنوات وينام باكراً في الغالب. ندفع اثني عشر يورو في الساعة. مع تحياتنا، عائلة الماجري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Weißt du, ob Luisa Zeit hat?',
        distractors: [
          'Weißt du, ob hat Luisa Zeit?',
          'Weißt du, ob Luisa hat Zeit?',
          'Weißt du, dass Luisa Zeit hat?',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob Luisa Zeit hat]].',
      ),
    ],
    message: 'Liebe Frau Wirth,\nich passe gern ___ Ihre Kinder auf. Ich habe schon viel ___. Am Sonntag kann ich ___ nicht.\nHela',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['für', 'um'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[aufpassen auf]].',
      ),
      WritingGap(
        answer: 'Erfahrung',
        distractors: ['Erfahren', 'Fahrung'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[viel Erfahrung]].',
      ),
      WritingGap(
        answer: 'leider',
        distractors: ['lieber', 'leid'],
        explanation: '[[leider]] تعبّر عن الأسف، وبعدها يأتي الفعل: [[Am Sonntag kann ich leider nicht]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-32',
    titleGerman: 'Essen für die Klasse',
    title: 'طعام للصفّ',
    situation: Phrase(
      'Ihr Deutschkurs macht am letzten Tag ein Fest. Schreiben Sie Ihrem Mitschüler Pawel.',
      'تقيم دورة الألمانية حفلاً في اليوم الأخير. اكتب إلى زميلك في الدورة [[Pawel]].',
    ),
    points: [
      Phrase('Schreiben Sie, was Sie kochen.', 'اكتب ماذا ستطبخ.'),
      Phrase('Fragen Sie, was Pawel macht.', 'اسأل ماذا سيُحضّر هو.'),
      Phrase('Erinnern Sie ihn an die Musik.', 'ذكّره بالموسيقى.'),
    ],
    model: [
      'Hallo Pawel,',
      'für das Fest mache ich einen großen Nudelsalat ohne Fleisch.',
      'Was bringst du mit?',
      'Vergiss bitte deine Gitarre nicht, damit können wir singen!',
      'Bis Freitag\nRym',
    ],
    modelTranslation: 'مرحباً بافل، سأُعدّ للحفل سلطة معكرونة كبيرة بلا لحم. ماذا تُحضر أنت؟ لا تنسَ غيتارك من فضلك، فبه يمكننا أن نغنّي! إلى يوم الجمعة، ريم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Vergiss deine Tasche nicht!',
        distractors: [
          'Vergisst deine Tasche nicht!',
          'Vergess deine Tasche nicht!',
          'Du vergiss deine Tasche nicht!',
        ],
        optionsAreGerman: true,
        explanation: 'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Vergiss …!]].',
      ),
    ],
    message: 'Hallo Lin,\n___ bitte Teller und Gläser mit! Wir sind zwölf ___. Der Raum ist ab fünf Uhr ___.\nOmar',
    gaps: [
      WritingGap(
        answer: 'Bring',
        distractors: ['Bringst', 'Bringt'],
        explanation: 'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Bring … mit!]].',
      ),
      WritingGap(
        answer: 'Personen',
        distractors: ['Person', 'Persona'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[zwölf Personen]].',
      ),
      WritingGap(
        answer: 'offen',
        distractors: ['offene', 'offener'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Der Raum ist offen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-33',
    titleGerman: 'Entschuldigung!',
    title: 'المعذرة!',
    situation: Phrase(
      'Sie hatten gestern Streit mit Ihrer Schwester Dana. Jetzt tut es Ihnen leid. Schreiben Sie ihr.',
      'تشاجرت أمس مع أختك [[Dana]]. أنت الآن آسف. اكتب إليها.',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase(
        'Erklären Sie, warum Sie so reagiert haben.',
        'اشرح لماذا كان ردّ فعلك هكذا.',
      ),
      Phrase('Schlagen Sie ein Treffen vor.', 'اقترح لقاءً.'),
    ],
    model: [
      'Liebe Dana,',
      'es tut mir leid, dass ich gestern so laut war.',
      'Ich hatte Stress bei der Arbeit.',
      'Hast du heute Zeit für einen Spaziergang?',
      'Ich hab dich lieb\nSeif',
    ],
    modelTranslation: 'عزيزتي دانا، أنا آسف لأنني كنت أمس عصبياً هكذا. كنت متوتّراً بسبب العمل. هل عندك وقت اليوم لنزهة؟ أحبّك، سيف',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es tut mir leid, dass ich zu spät bin.',
        distractors: [
          'Es tut mir leid, dass ich bin zu spät.',
          'Es tut mich leid, dass ich zu spät bin.',
          'Es tut mir leid, dass bin ich zu spät.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich zu spät bin]].',
      ),
    ],
    message: 'Lieber Marc,\nich habe unseren Termin ___. Bist du ___ böse? Ich ___ dich heute zum Essen ein.\nAchref',
    gaps: [
      WritingGap(
        answer: 'vergessen',
        distractors: ['vergisst', 'vergesse'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … vergessen]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'mein'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Bist du mir böse?]].',
      ),
      WritingGap(
        answer: 'lade',
        distractors: ['lädt', 'laden'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich lade … ein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-34',
    titleGerman: 'Ein guter Friseur',
    title: 'حلّاق جيّد',
    situation: Phrase(
      'Sie sind neu in der Stadt und suchen einen Friseur. Schreiben Sie Ihrer Kollegin Heike eine SMS.',
      'أنت جديد في المدينة وتبحث عن حلّاق. اكتب إلى زميلتك [[Heike]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Sagen Sie, warum Sie schreiben.', 'قل لماذا تكتب.'),
      Phrase('Fragen Sie nach einem guten Friseur.', 'اسأل عن حلّاق جيّد.'),
      Phrase('Fragen Sie nach dem Preis.', 'اسأل عن السعر.'),
    ],
    model: [
      'Hallo Heike,',
      'am Samstag bin ich auf einer Hochzeit und meine Haare sind zu lang.',
      'Kennst du hier einen guten Friseur?',
      'Und wie viel kostet ein Schnitt?',
      'Danke\nNizar',
    ],
    modelTranslation: 'مرحباً هايكه، سأكون يوم السبت في حفل زفاف وشعري طويل جداً. هل تعرفين هنا حلّاقاً جيّداً؟ وكم تكلّف القصّة؟ شكراً، نزار',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kennst du einen guten Zahnarzt?',
        distractors: [
          'Kennst du ein guter Zahnarzt?',
          'Kennst du einen guter Zahnarzt?',
          'Weißt du einen guten Zahnarzt?',
        ],
        optionsAreGerman: true,
        explanation: 'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[einen guten Zahnarzt]].',
      ),
    ],
    message: 'Hallo Jule,\nich war gestern ___ Friseur. Meine Haare sind jetzt viel ___. Gefallen sie ___?\nAmel',
    gaps: [
      WritingGap(
        answer: 'beim',
        distractors: ['bei', 'zum'],
        explanation:
            '[[bei + dem = beim]] مع المذكّر والمحايد: [[beim Friseur]].',
      ),
      WritingGap(
        answer: 'kürzer',
        distractors: ['kurz', 'kürzeste'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[viel kürzer]].',
      ),
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Gefallen sie dir?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-1-35',
    titleGerman: 'Fußball am Abend',
    title: 'كرة القدم مساءً',
    situation: Phrase(
      'Heute Abend spielt Ihre Lieblingsmannschaft. Schreiben Sie Ihrem Freund Volker eine SMS.',
      'يلعب فريقك المفضّل هذا المساء. اكتب إلى صديقك [[Volker]] رسالة قصيرة.',
    ),
    points: [
      Phrase('Laden Sie Volker zu sich ein.', 'ادعه إلى بيتك.'),
      Phrase('Sagen Sie, wer noch kommt.', 'قل من سيأتي أيضاً.'),
      Phrase('Schreiben Sie, was es zu essen gibt.', 'اكتب ماذا يوجد للأكل.'),
    ],
    model: [
      'Hi Volker,',
      'möchtest du das Spiel heute bei mir sehen?',
      'Meine Brüder und zwei Kollegen kommen auch.',
      'Es gibt Pizza und viel Obst.',
      'Um acht geht es los!',
      'Gruß\nMarwen',
    ],
    modelTranslation: 'مرحباً فولكر، هل تريد أن تشاهد المباراة اليوم عندي؟ سيأتي أيضاً إخوتي وزميلان. توجد بيتزا وفواكه كثيرة. نبدأ في الثامنة! تحياتي، مروان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es gibt heute Fisch mit Reis.',
        distractors: [
          'Es geben heute Fisch mit Reis.',
          'Es gibt heute Fisch mit den Reis.',
          'Heute es gibt Fisch mit Reis.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل في المكان الثاني حتى إذا بدأت الجملة بالوقت: [[Es gibt heute …]].',
      ),
    ],
    message: 'Hallo Fritz,\nunsere Mannschaft hat ___! Hast du das Spiel im Fernsehen ___? Der Torwart war am ___.\nIlyes',
    gaps: [
      WritingGap(
        answer: 'gewonnen',
        distractors: ['gewinnen', 'gewinnt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat gewonnen]].',
      ),
      WritingGap(
        answer: 'gesehen',
        distractors: ['sehen', 'sieht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Hast du … gesehen?]].',
      ),
      WritingGap(
        answer: 'besten',
        distractors: ['beste', 'besser'],
        explanation: 'التفضيل: [[am]] ثم الصفة مع [[-sten]]: [[am besten]].',
      ),
    ],
  ),
];

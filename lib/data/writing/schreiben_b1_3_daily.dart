import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام B1 (الجزء 3): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenB1Part3Daily = [
  WritingUnit(
    id: 'schreiben-b1-3-04',
    titleGerman: 'Zu spät zum Kurs',
    title: 'التأخّر عن الدورة',
    situation: Phrase(
      'Der Bus fährt nur einmal pro Stunde. Deshalb werden Sie ab nächster Woche immer zehn Minuten zu spät zum Deutschkurs kommen. Schreiben Sie Ihrer Kursleiterin, Frau Albrecht.',
      'لا تمرّ الحافلة إلا مرّة في الساعة، لذلك ستصل دائماً متأخّراً عشر دقائق إلى دورة الألمانية ابتداءً من الأسبوع القادم. اكتب إلى معلّمة الدورة السيدة [[Albrecht]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich höflich.', 'اعتذر بأدب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Fragen Sie, ob das ein Problem ist.', 'اسأل هل في ذلك مشكلة.'),
    ],
    model: [
      'Sehr geehrte Frau Albrecht,',
      'ab Montag werde ich leider immer etwa zehn Minuten zu spät zum Kurs kommen. Das tut mir sehr leid.',
      'Mein Bus fährt nur einmal pro Stunde, und ich arbeite bis 17 Uhr.',
      'Ist das für Sie in Ordnung?',
      'Mit freundlichen Grüßen\nHatem Jaziri',
    ],
    modelTranslation: 'السيدة ألبرشت المحترمة، ابتداءً من يوم الاثنين سأتأخّر للأسف دائماً نحو عشر دقائق عن الدورة. أنا آسف جداً. حافلتي لا تمرّ إلا مرّة في الساعة، وأنا أعمل حتى الخامسة مساءً. هل يناسبك ذلك؟ مع أطيب التحيات، حاتم الجزيري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich bitte um Entschuldigung für die Verspätung.',
        distractors: [
          'Tut mir echt leid, okay?',
          'Sei nicht sauer auf mich!',
          'Du weißt ja, wie der Bus ist.',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[Ich bitte um Entschuldigung]].',
      ),
    ],
    message: 'Sehr geehrter Herr Baumann,\nheute kann ich ___ nicht zum Unterricht kommen. ___ des Streiks fährt keine Bahn. Könnten Sie mir bitte die Aufgaben ___?\nMit freundlichen Grüßen\nZohra Khelifi',
    gaps: [
      WritingGap(
        answer: 'leider',
        distractors: ['gern', 'endlich'],
        explanation: '[[leider]] تعبّر عن الأسف، وبعدها يأتي الفعل: [[leider kann ich nicht kommen]].',
      ),
      WritingGap(
        answer: 'Wegen',
        distractors: ['Trotz', 'Während'],
        explanation:
            '[[wegen]] للسبب، و[[trotz]] لعكس المتوقّع: [[wegen des Streiks]].',
      ),
      WritingGap(
        answer: 'schicken',
        distractors: ['geschickt', 'schicke'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Könnten Sie … schicken?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-05',
    titleGerman: 'Absage beim Zahnarzt',
    title: 'إلغاء موعد طبيب الأسنان',
    situation: Phrase(
      'Sie haben am Mittwoch einen Termin beim Zahnarzt, Herrn Doktor Pfeiffer. Sie sind krank und können nicht kommen. Schreiben Sie an die Praxis.',
      'لديك يوم الأربعاء موعد عند طبيب الأسنان الدكتور [[Pfeiffer]]. أنت مريض ولا تستطيع أن تأتي. اكتب إلى العيادة.',
    ),
    points: [
      Phrase('Sagen Sie den Termin ab.', 'ألغِ الموعد.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Bitten Sie um einen anderen Termin.', 'اطلب موعداً آخر.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Pfeiffer,',
      'leider muss ich meinen Termin am Mittwoch um 9 Uhr absagen.',
      'Seit gestern habe ich hohes Fieber und muss im Bett bleiben.',
      'Wäre es möglich, nächste Woche zu kommen? Nachmittags passt es am besten.',
      'Vielen Dank für Ihr Verständnis.',
      'Mit freundlichen Grüßen\nOlfa Trabelsi',
    ],
    modelTranslation: 'الدكتور بفايفر المحترم، للأسف عليّ أن ألغي موعدي يوم الأربعاء في التاسعة. منذ أمس لديّ حرارة مرتفعة وعليّ أن أبقى في السرير. هل من الممكن أن آتي في الأسبوع القادم؟ أفضل وقت لي هو بعد الظهر. شكراً جزيلاً على تفهّمكم. مع أطيب التحيات، ألفة الطرابلسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wäre es möglich, morgen zu kommen?',
        distractors: [
          'Wäre es möglich, morgen kommen?',
          'Wäre es möglich, dass kommen morgen?',
          'Wäre es möglich, zu morgen kommen?',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[Es ist möglich, morgen zu kommen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Doktor Simon,\nseit drei Tagen habe ich ___ Halsschmerzen. Ich möchte einen Termin ___, aber das Telefon ist immer besetzt. Könnten Sie mich bitte ___?\nMit freundlichen Grüßen\nBechir Saidi',
    gaps: [
      WritingGap(
        answer: 'starke',
        distractors: ['starken', 'starker'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[starke Halsschmerzen]].',
      ),
      WritingGap(
        answer: 'vereinbaren',
        distractors: ['abholen', 'treffen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[einen Termin vereinbaren]].',
      ),
      WritingGap(
        answer: 'zurückrufen',
        distractors: ['zurückgerufen', 'rufen zurück'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Könnten Sie mich zurückrufen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-06',
    titleGerman: 'Einladung zur Betriebsfeier',
    title: 'دعوة إلى حفل الشركة',
    situation: Phrase(
      'Ihre Chefin, Frau Lindemann, hat alle Mitarbeiter mit Partnern zur Betriebsfeier eingeladen. Sie kommen gern, aber Ihr Partner kann nicht. Schreiben Sie Frau Lindemann.',
      'دعت مديرتك السيدة [[Lindemann]] جميع الموظّفين مع شركائهم إلى حفل الشركة. تأتي بسرور، لكن شريك حياتك لا يستطيع. اكتب إلى السيدة [[Lindemann]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Erklären Sie, warum Sie allein kommen.', 'اشرح لماذا تأتي وحدك.'),
      Phrase(
        'Fragen Sie, was Sie mitbringen können.',
        'اسأل ماذا يمكنك أن تُحضر.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Lindemann,',
      'herzlichen Dank für die Einladung zur Betriebsfeier. Ich komme sehr gern!',
      'Mein Mann kann mich leider nicht begleiten, weil er an diesem Abend arbeiten muss.',
      'Darf ich etwas zum Essen mitbringen, zum Beispiel einen Salat?',
      'Mit freundlichen Grüßen\nNadia Ferjani',
    ],
    modelTranslation: 'السيدة ليندمان المحترمة، شكراً من القلب على الدعوة إلى حفل الشركة. آتي بكل سرور! زوجي لا يستطيع للأسف أن يرافقني، لأن عليه أن يعمل في ذلك المساء. هل يمكنني أن أُحضر شيئاً للأكل، سلطة مثلاً؟ مع أطيب التحيات، نادية الفرجاني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich nehme Ihre Einladung gern an.',
        distractors: [
          'Klar, bin dabei!',
          'Ich nehme deine Einladung gern an.',
          'Super, bis dann!',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[Ihre Einladung]].',
      ),
    ],
    message: 'Sehr geehrter Herr Franke,\nvielen Dank ___ die Einladung zum Abendessen. Leider kann ich nicht kommen, ___ ich an diesem Tag in Wien bin. Ich ___ Ihnen einen schönen Abend.\nMit freundlichen Grüßen\nSlim Hamdi',
    gaps: [
      WritingGap(
        answer: 'für',
        distractors: ['über', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[danken für]].',
      ),
      WritingGap(
        answer: 'weil',
        distractors: ['deshalb', 'denn'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil ich in Wien bin]].',
      ),
      WritingGap(
        answer: 'wünsche',
        distractors: ['wünscht', 'wünschen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich wünsche Ihnen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-07',
    titleGerman: 'Reparatur der Heizung',
    title: 'تصليح التدفئة',
    situation: Phrase(
      'In Ihrer Wohnung ist seit dem Wochenende die Heizung kaputt. Schreiben Sie Ihrem Vermieter, Herrn Schuster.',
      'التدفئة في شقّتك معطّلة منذ عطلة نهاية الأسبوع. اكتب إلى صاحب البيت السيد [[Schuster]].',
    ),
    points: [
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase('Bitten Sie um eine schnelle Reparatur.', 'اطلب تصليحاً سريعاً.'),
      Phrase(
        'Schreiben Sie, wann Sie zu Hause sind.',
        'اكتب متى تكون في البيت.',
      ),
    ],
    model: [
      'Sehr geehrter Herr Schuster,',
      'seit Samstag funktioniert die Heizung in meiner Wohnung nicht mehr. Im Schlafzimmer sind es nur noch 14 Grad.',
      'Könnten Sie bitte so schnell wie möglich einen Handwerker schicken?',
      'Ich bin jeden Tag ab 16 Uhr zu Hause.',
      'Vielen Dank im Voraus!',
      'Mit freundlichen Grüßen\nRidha Mabrouk',
    ],
    modelTranslation: 'السيد شوستر المحترم، منذ يوم السبت لم تعد التدفئة تعمل في شقّتي. في غرفة النوم 14 درجة فقط. هل يمكنك أن ترسل عاملاً بأسرع ما يمكن من فضلك؟ أكون في البيت كل يوم ابتداءً من الرابعة مساءً. شكراً جزيلاً مقدّماً! مع أطيب التحيات، رضا مبروك',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich lasse die Heizung reparieren.',
        distractors: [
          'Ich lasse die Heizung repariert.',
          'Ich lasse die Heizung zu reparieren.',
          'Ich lasse reparieren die Heizung.',
        ],
        optionsAreGerman: true,
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[Ich lasse die Heizung reparieren]].',
      ),
    ],
    message: 'Sehr geehrte Frau Decker,\nim Badezimmer ___ Wasser von der Decke. Ich habe schon einen Eimer darunter ___. Bitte kommen Sie schnell, ___ der Schaden nicht größer wird!\nMit freundlichen Grüßen\nMonia Gharbi',
    gaps: [
      WritingGap(
        answer: 'tropft',
        distractors: ['tropfen', 'tropfst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Wasser tropft]].',
      ),
      WritingGap(
        answer: 'gestellt',
        distractors: ['stellen', 'stellt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … gestellt]].',
      ),
      WritingGap(
        answer: 'damit',
        distractors: ['um', 'weil'],
        explanation: 'الهدف مع فاعل آخر: [[damit]] والفعل المصرّف في الآخر: [[damit der Schaden nicht größer wird]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-08',
    titleGerman: 'Urlaub beantragen',
    title: 'طلب إجازة',
    situation: Phrase(
      'Ihr Bruder heiratet im August in Ihrer Heimat. Sie brauchen dafür zwei Wochen Urlaub. Schreiben Sie an die Leiterin der Personalabteilung, Frau Sommer.',
      'يتزوّج أخوك في أغسطس في بلدك. تحتاج لذلك إلى إجازة أسبوعين. اكتب إلى مسؤولة شؤون الموظّفين السيدة [[Sommer]].',
    ),
    points: [
      Phrase('Bitten Sie höflich um Urlaub.', 'اطلب الإجازة بأدب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Schreiben Sie, wer Ihre Arbeit übernimmt.',
        'اكتب من يقوم بعملك.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Sommer,',
      'ich möchte Sie um zwei Wochen Urlaub bitten, und zwar vom 4. bis zum 15. August.',
      'Mein Bruder heiratet, und das Fest findet in Marokko statt.',
      'Meine Kollegin Frau Yilmaz ist bereit, in dieser Zeit meine Aufgaben zu übernehmen.',
      'Mit freundlichen Grüßen\nYounes Alaoui',
    ],
    modelTranslation: 'السيدة زومر المحترمة، أودّ أن أطلب منك إجازة أسبوعين، من 4 إلى 15 أغسطس. أخي يتزوّج، والحفل في المغرب. زميلتي السيدة يلماز مستعدّة لأن تقوم بمهامّي في هذه المدّة. مع أطيب التحيات، يونس العلوي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte Sie um einen freien Tag bitten.',
        distractors: [
          'Ich möchte Ihnen um einen freien Tag bitten.',
          'Ich möchte Sie für einen freien Tag bitten.',
          'Ich möchte Sie um einem freien Tag bitten.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[jemanden um etwas bitten]].',
      ),
    ],
    message: 'Sehr geehrter Herr Voss,\nich möchte am Freitag gern zwei Stunden ___ gehen. Meine Tochter tritt in einem Schulkonzert ___. Am Montag würde ich dafür länger ___.\nMit freundlichen Grüßen\nImed Chebbi',
    gaps: [
      WritingGap(
        answer: 'früher',
        distractors: ['frühesten', 'früh als'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[zwei Stunden früher]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'ein'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie tritt auf]].',
      ),
      WritingGap(
        answer: 'arbeiten',
        distractors: ['gearbeitet', 'zu arbeiten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde länger arbeiten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-09',
    titleGerman: 'Eine Rechnung ist falsch',
    title: 'فاتورة خاطئة',
    situation: Phrase(
      'Sie haben von Ihrem Fitnessstudio eine Rechnung über 90 Euro bekommen, aber Ihr Vertrag kostet nur 30 Euro. Schreiben Sie dem Leiter, Herrn Kaiser.',
      'وصلتك من النادي الرياضي فاتورة بمبلغ 90 يورو، لكن عقدك يكلّف 30 يورو فقط. اكتب إلى المدير السيد [[Kaiser]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie den Fehler.', 'صف الخطأ.'),
      Phrase('Bitten Sie um eine neue Rechnung.', 'اطلب فاتورة جديدة.'),
    ],
    model: [
      'Sehr geehrter Herr Kaiser,',
      'gestern habe ich Ihre Rechnung für den Monat Mai erhalten. Leider stimmt sie nicht.',
      'Dort stehen 90 Euro, mein Vertrag kostet aber nur 30 Euro im Monat.',
      'Könnten Sie das bitte prüfen und mir eine neue Rechnung schicken?',
      'Mit freundlichen Grüßen\nLeila Mansour',
    ],
    modelTranslation: 'السيد كايزر المحترم، استلمت أمس فاتورتكم لشهر مايو. للأسف هي غير صحيحة. مكتوب فيها 90 يورو، لكن عقدي يكلّف 30 يورو في الشهر فقط. هل يمكنك أن تتحقّق من ذلك وترسل إليّ فاتورة جديدة من فضلك؟ مع أطيب التحيات، ليلى منصور',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'In der Rechnung ist leider ein Fehler.',
        distractors: [
          'Was soll diese Rechnung?',
          'Ihr könnt wohl nicht rechnen!',
          'Schau dir mal die Rechnung an!',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[In der Rechnung ist leider ein Fehler]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nich habe den Betrag schon am 3. Mai ___. Trotzdem haben Sie mir gestern noch ___ Rechnung geschickt. Bitte sagen Sie mir, ___ das Geld angekommen ist.\nMit freundlichen Grüßen\nTarek Belhadj',
    gaps: [
      WritingGap(
        answer: 'überwiesen',
        distractors: ['überweisen', 'überwies'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … überwiesen]].',
      ),
      WritingGap(
        answer: 'eine',
        distractors: ['einen', 'einer'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[noch eine Rechnung]].',
      ),
      WritingGap(
        answer: 'ob',
        distractors: ['dass', 'wenn'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob das Geld angekommen ist]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-10',
    titleGerman: 'Bücher zu spät zurück',
    title: 'إعادة الكتب متأخّرة',
    situation: Phrase(
      'Sie haben vergessen, zwei Bücher in die Bibliothek zurückzubringen, und sind jetzt verreist. Schreiben Sie der Bibliothekarin, Frau Ziegler.',
      'نسيت أن تعيد كتابين إلى المكتبة، وأنت الآن مسافر. اكتب إلى أمينة المكتبة السيدة [[Ziegler]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich höflich.', 'اعتذر بأدب.'),
      Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
      Phrase('Fragen Sie, was Sie bezahlen müssen.', 'اسأل كم عليك أن تدفع.'),
    ],
    model: [
      'Sehr geehrte Frau Ziegler,',
      'leider habe ich vergessen, zwei Bücher zurückzugeben. Bitte entschuldigen Sie das!',
      'Zurzeit bin ich bei meinen Eltern in Algier und komme erst am 20. März zurück.',
      'Ich bringe die Bücher sofort danach vorbei. Wie viel muss ich bezahlen?',
      'Mit freundlichen Grüßen\nAmine Bensaid',
    ],
    modelTranslation: 'السيدة تسيغلر المحترمة، نسيت للأسف أن أعيد كتابين. أرجو المعذرة! أنا حالياً عند والديّ في الجزائر ولن أعود إلا في 20 مارس. سأُحضر الكتب بعد ذلك فوراً. كم عليّ أن أدفع؟ مع أطيب التحيات، أمين بن سعيد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe vergessen, Sie anzurufen.',
        distractors: [
          'Ich habe vergessen, Sie zu anrufen.',
          'Ich habe vergessen, Sie anrufen.',
          'Ich habe vergessen, zu Sie anrufen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[anzurufen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Lange,\nich suche seit Wochen ein Buch, ___ bei Ihnen immer ausgeliehen ist. Wäre es möglich, es für mich zu ___? Ich komme sofort vorbei, ___ es wieder da ist.\nMit freundlichen Grüßen\nSalma Idrissi',
    gaps: [
      WritingGap(
        answer: 'das',
        distractors: ['der', 'den'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[ein Buch, das ausgeliehen ist]].',
      ),
      WritingGap(
        answer: 'reservieren',
        distractors: ['reserviert', 'reserviere'],
        explanation:
            'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[es zu reservieren]].',
      ),
      WritingGap(
        answer: 'wenn',
        distractors: ['als', 'ob'],
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[wenn es wieder da ist]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-11',
    titleGerman: 'Neuer Platz im Büro',
    title: 'مكان جديد في المكتب',
    situation: Phrase(
      'Ihr Schreibtisch steht direkt neben dem Drucker. Es ist laut, und Sie können sich nicht konzentrieren. Schreiben Sie Ihrem Abteilungsleiter, Herrn Reuter.',
      'مكتبك بجانب الطابعة مباشرة. المكان صاخب ولا تستطيع أن تركّز. اكتب إلى رئيس قسمك السيد [[Reuter]].',
    ),
    points: [
      Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
      Phrase('Bitten Sie um ein kurzes Gespräch.', 'اطلب لقاءً قصيراً.'),
    ],
    model: [
      'Sehr geehrter Herr Reuter,',
      'mein Schreibtisch steht direkt neben dem Drucker. Weil es dort sehr laut ist, kann ich mich schlecht konzentrieren.',
      'Im Zimmer 12 ist seit letzter Woche ein Platz frei. Könnte ich dorthin umziehen?',
      'Vielleicht haben Sie morgen fünf Minuten Zeit für mich?',
      'Mit freundlichen Grüßen\nDorra Hamza',
    ],
    modelTranslation: 'السيد رويتر المحترم، مكتبي بجانب الطابعة مباشرة. ولأن المكان صاخب جداً لا أستطيع أن أركّز جيداً. في الغرفة 12 مكان خالٍ منذ الأسبوع الماضي. هل يمكنني أن أنتقل إليها؟ ربما لديك غداً خمس دقائق من أجلي؟ مع أطيب التحيات، درّة حمزة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Hätten Sie morgen kurz Zeit für mich?',
        distractors: [
          'Hast du morgen kurz Zeit?',
          'Morgen will ich mit Ihnen reden!',
          'Komm morgen mal vorbei!',
        ],
        optionsAreGerman: true,
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Hätten Sie …?]].',
      ),
    ],
    message: 'Sehr geehrte Frau Busch,\nin unserem Büro ist es im Sommer über 30 Grad ___. Könnten wir morgens eine Stunde früher ___, um die kühle Zeit zu nutzen? Meine Kollegen sind auch ___.\nMit freundlichen Grüßen\nFares Nouri',
    gaps: [
      WritingGap(
        answer: 'heiß',
        distractors: ['heiße', 'heißes'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[es ist heiß]].',
      ),
      WritingGap(
        answer: 'anfangen',
        distractors: ['angefangen', 'anzufangen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Könnten wir … anfangen?]].',
      ),
      WritingGap(
        answer: 'dafür',
        distractors: ['darüber', 'davon'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[ich bin dafür]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-12',
    titleGerman: 'Das Kind bleibt zu Hause',
    title: 'الطفل يبقى في البيت',
    situation: Phrase(
      'Ihr Sohn Adam ist krank und kann heute nicht in die Schule gehen. Schreiben Sie seinem Lehrer, Herrn Winkler.',
      'ابنك [[Adam]] مريض ولا يستطيع أن يذهب اليوم إلى المدرسة. اكتب إلى معلّمه السيد [[Winkler]].',
    ),
    points: [
      Phrase('Entschuldigen Sie Ihr Kind.', 'اعتذر عن غياب طفلك.'),
      Phrase('Schreiben Sie, wie lange es fehlt.', 'اكتب كم سيغيب.'),
      Phrase('Fragen Sie nach den Hausaufgaben.', 'اسأل عن الواجبات المنزلية.'),
    ],
    model: [
      'Sehr geehrter Herr Winkler,',
      'mein Sohn Adam aus der Klasse 4b kann heute leider nicht zur Schule kommen.',
      'Er hat Bauchschmerzen und muss nach Meinung der Ärztin bis Donnerstag zu Hause bleiben.',
      'Könnten Sie seinem Freund Luca bitte die Hausaufgaben für ihn mitgeben? Vielen Dank!',
      'Mit freundlichen Grüßen\nHouda Ziani',
    ],
    modelTranslation: 'السيد فينكلر المحترم، ابني آدم من الصفّ 4 ب لا يستطيع للأسف أن يأتي اليوم إلى المدرسة. لديه ألم في البطن، وترى الطبيبة أن عليه أن يبقى في البيت حتى يوم الخميس. هل يمكنك أن تعطي صديقه لوكا الواجبات المنزلية من أجله؟ شكراً جزيلاً! مع أطيب التحيات، هدى الزياني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Er muss bis Freitag im Bett bleiben.',
        distractors: [
          'Er muss bis Freitag im Bett bleibt.',
          'Er muss bleiben bis Freitag im Bett.',
          'Er muss bis Freitag im Bett zu bleiben.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Er muss … bleiben]].',
      ),
    ],
    message: 'Sehr geehrte Frau Paulsen,\nmeine Tochter Lina möchte an der Klassenfahrt ___. Sie darf aber keine Nüsse essen, weil sie allergisch dagegen ___. An ___ kann ich mich in dieser Sache wenden?\nMit freundlichen Grüßen\nMehdi Rahal',
    gaps: [
      WritingGap(
        answer: 'teilnehmen',
        distractors: ['teilgenommen', 'teilzunehmen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[möchte … teilnehmen]].',
      ),
      WritingGap(
        answer: 'ist',
        distractors: ['sind', 'sein'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil sie allergisch ist]].',
      ),
      WritingGap(
        answer: 'wen',
        distractors: ['wem', 'wer'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich wenden an + Akkusativ]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-13',
    titleGerman: 'Eine Jacke vergessen',
    title: 'نسيان سترة',
    situation: Phrase(
      'Sie haben gestern Ihre Jacke im Restaurant „Linde“ vergessen. Schreiben Sie der Chefin des Restaurants, Frau Moser.',
      'نسيت أمس سترتك في مطعم [[Linde]]. اكتب إلى مديرة المطعم السيدة [[Moser]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie die Jacke.', 'صف السترة.'),
      Phrase(
        'Schreiben Sie, wann Sie sie abholen können.',
        'اكتب متى تستطيع أن تأخذها.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Moser,',
      'gestern Abend habe ich bei Ihnen meine Jacke vergessen.',
      'Sie ist dunkelblau und hat eine rote Kapuze. Wahrscheinlich hängt sie noch neben der Tür.',
      'Ich könnte sie am Freitag ab 18 Uhr abholen.',
      'Vielen Dank für Ihre Mühe!',
      'Mit freundlichen Grüßen\nAymen Khalil',
    ],
    modelTranslation: 'السيدة موزر المحترمة، نسيت أمس مساءً سترتي عندكم. هي زرقاء داكنة ولها غطاء رأس أحمر. ربما ما زالت معلّقة بجانب الباب. يمكنني أن آخذها يوم الجمعة ابتداءً من السادسة مساءً. شكراً جزيلاً على تعبكم! مع أطيب التحيات، أيمن خليل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Tasche, die ich suche, ist schwarz.',
        distractors: [
          'Die Tasche, der ich suche, ist schwarz.',
          'Die Tasche, die suche ich, ist schwarz.',
          'Die Tasche, das ich suche, ist schwarz.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Tasche, die ich suche]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren vom Fundbüro,\nam Montag habe ich ___ Regenschirm im Zug nach Ulm liegen lassen. Er ist grün und hat einen Griff ___ Holz. Ist er vielleicht bei Ihnen abgegeben ___?\nMit freundlichen Grüßen\nRania Sassi',
    gaps: [
      WritingGap(
        answer: 'meinen',
        distractors: ['mein', 'meinem'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[meinen Regenschirm]].',
      ),
      WritingGap(
        answer: 'aus',
        distractors: ['bei', 'mit'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ein Griff aus Holz]].',
      ),
      WritingGap(
        answer: 'worden',
        distractors: ['geworden', 'werden'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[ist abgegeben worden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-14',
    titleGerman: 'Den Kurs wechseln',
    title: 'تغيير الدورة',
    situation: Phrase(
      'Ihr Deutschkurs ist zu leicht für Sie. Sie möchten in einen höheren Kurs wechseln. Schreiben Sie dem Leiter der Sprachschule, Herrn Engel.',
      'دورة الألمانية سهلة جداً عليك. تريد أن تنتقل إلى دورة أعلى. اكتب إلى مدير مدرسة اللغة السيد [[Engel]].',
    ),
    points: [
      Phrase('Schreiben Sie, was Sie möchten.', 'اكتب ماذا تريد.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Fragen Sie, ob Sie einen Test machen müssen.',
        'اسأل هل عليك أن تجري اختباراً.',
      ),
    ],
    model: [
      'Sehr geehrter Herr Engel,',
      'ich besuche zurzeit den Kurs A2 bei Frau Kern und möchte gern in einen B1-Kurs wechseln.',
      'Die Lehrerin ist wunderbar, aber ich kenne fast alle Themen schon.',
      'Muss ich dafür zuerst einen Test machen? Ich hätte jeden Vormittag Zeit.',
      'Mit freundlichen Grüßen\nSana Omrani',
    ],
    modelTranslation: 'السيد إنغل المحترم، أحضر حالياً دورة المستوى الثاني عند السيدة كيرن، وأودّ أن أنتقل إلى دورة من المستوى الثالث. المعلّمة رائعة، لكني أعرف تقريباً كل الموضوعات. هل عليّ أن أجري اختباراً أوّلاً؟ لديّ وقت كل صباح. مع أطيب التحيات، سناء العمراني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Kurs ist leichter, als ich dachte.',
        distractors: [
          'Der Kurs ist leichter, wie ich dachte.',
          'Der Kurs ist leicht als ich dachte.',
          'Der Kurs ist mehr leicht, als ich dachte.',
        ],
        optionsAreGerman: true,
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[leichter, als ich dachte]].',
      ),
    ],
    message: 'Sehr geehrte Frau Fiedler,\nich interessiere mich ___ Ihren Abendkurs. In der Anzeige steht nicht, ___ er kostet. Könnten Sie mir bitte weitere Informationen ___?\nMit freundlichen Grüßen\nKhaled Amri',
    gaps: [
      WritingGap(
        answer: 'für',
        distractors: ['an', 'über'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich interessieren für]].',
      ),
      WritingGap(
        answer: 'wie viel',
        distractors: ['wie lange', 'wie oft'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie viel er kostet]].',
      ),
      WritingGap(
        answer: 'geben',
        distractors: ['gegeben', 'zu geben'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Könnten Sie mir … geben?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-15',
    titleGerman: 'Dank an den Nachbarn',
    title: 'شكر للجار',
    situation: Phrase(
      'Ihr älterer Nachbar, Herr Brückner, hat während Ihres Urlaubs Ihre Blumen gegossen. Schreiben Sie ihm.',
      'سقى جارك المسنّ السيد [[Brückner]] أزهارك أثناء إجازتك. اكتب إليه.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Schreiben Sie kurz, wie der Urlaub war.',
        'اكتب باختصار كيف كانت الإجازة.',
      ),
      Phrase('Laden Sie ihn ein.', 'ادعُه.'),
    ],
    model: [
      'Sehr geehrter Herr Brückner,',
      'herzlichen Dank, dass Sie sich um meine Blumen gekümmert haben! Sie sehen schöner aus als vorher.',
      'Unser Urlaub am Meer war sehr erholsam.',
      'Als kleines Dankeschön möchte ich Sie am Sonntag um 15 Uhr zu Kaffee und Kuchen einladen.',
      'Mit freundlichen Grüßen\nWafa Jebali',
    ],
    modelTranslation: 'السيد بروكنر المحترم، شكراً من القلب لأنك اعتنيت بأزهاري! تبدو أجمل من قبل. كانت إجازتنا على البحر مريحة جداً. وشكراً صغيراً لك أودّ أن أدعوك يوم الأحد في الثالثة إلى القهوة والكعك. مع أطيب التحيات، وفاء الجبالي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich danke Ihnen für die schönen Tage.',
        distractors: [
          'Ich danke Sie für die schönen Tage.',
          'Ich danke Ihnen über die schönen Tage.',
          'Ich danke für Ihnen die schönen Tage.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich danke Ihnen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Wolf,\n___ meines Umzugs am Samstag wird es im Treppenhaus leider etwas laut. Bitte ___ Sie mir nicht böse. Sobald ich fertig bin, ___ ich Sie gern zum Tee ein.\nMit freundlichen Grüßen\nKarim Lahmar',
    gaps: [
      WritingGap(
        answer: 'Während',
        distractors: ['Bis', 'Damit'],
        explanation: 'بعد [[wegen]] و[[trotz]] و[[während]] يأتي [[Genitiv]]: [[während meines Umzugs]].',
      ),
      WritingGap(
        answer: 'seien',
        distractors: ['sind', 'sein'],
        explanation: 'الأمر الرسمي: المصدر ثم [[Sie]]: [[Seien Sie …]].',
      ),
      WritingGap(
        answer: 'lade',
        distractors: ['ladet', 'lädt'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich lade Sie ein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-16',
    titleGerman: 'Fragen zur Wohnung',
    title: 'أسئلة عن شقّة',
    situation: Phrase(
      'Sie haben im Internet eine Anzeige für eine Dreizimmerwohnung gesehen. Schreiben Sie der Maklerin, Frau Stein.',
      'رأيت على الإنترنت إعلاناً عن شقّة بثلاث غرف. اكتب إلى وسيطة العقارات السيدة [[Stein]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Stellen Sie zwei Fragen zur Wohnung.', 'اطرح سؤالين عن الشقّة.'),
      Phrase(
        'Bitten Sie um einen Besichtigungstermin.',
        'اطلب موعداً لزيارة الشقّة.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Stein,',
      'Ihre Anzeige für die Dreizimmerwohnung in der Rosenstraße hat mir gut gefallen.',
      'Ich habe noch zwei Fragen: Sind die Nebenkosten im Preis enthalten, und darf man einen Hund haben?',
      'Gern würde ich die Wohnung diese Woche besichtigen. Wann passt es Ihnen?',
      'Mit freundlichen Grüßen\nSkander Toumi',
    ],
    modelTranslation: 'السيدة شتاين المحترمة، أعجبني إعلانك عن الشقّة ذات الغرف الثلاث في شارع الورود. لديّ سؤالان: هل المصاريف الإضافية داخلة في السعر، وهل يُسمح بكلب؟ أودّ أن أزور الشقّة هذا الأسبوع. متى يناسبك ذلك؟ مع أطيب التحيات، إسكندر التومي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Können Sie mir sagen, wann die Wohnung frei wird?',
        distractors: [
          'Können Sie mir sagen, wann wird die Wohnung frei?',
          'Können Sie mir sagen, wenn die Wohnung frei wird?',
          'Können Sie mich sagen, wann die Wohnung frei wird?',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wann die Wohnung frei wird]].',
      ),
    ],
    message: 'Sehr geehrter Herr Horn,\ndie Wohnung, ___ Sie mir gestern gezeigt haben, ist sehr schön. Leider ist sie für uns ___ klein. Haben Sie vielleicht noch andere ___?\nMit freundlichen Grüßen\nBasma Ouali',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'das'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Wohnung, die Sie gezeigt haben]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['sehr viel', 'mehr'],
        explanation: '[[zu]] قبل الصفة تعني أكثر من اللازم: [[zu klein]].',
      ),
      WritingGap(
        answer: 'Angebote',
        distractors: ['Angebot', 'Angeboten'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[andere Angebote]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-17',
    titleGerman: 'Einen Hund ausführen',
    title: 'المشي مع كلب',
    situation: Phrase(
      'Ihre Nachbarin, Frau Jansen, sucht jemanden, der ihren Hund zweimal pro Woche ausführt. Sie interessieren sich dafür. Schreiben Sie ihr.',
      'تبحث جارتك السيدة [[Jansen]] عن شخص يمشي مع كلبها مرّتين في الأسبوع. أنت مهتمّ بذلك. اكتب إليها.',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Schreiben Sie von Ihrer Erfahrung mit Hunden.',
        'اكتب عن خبرتك مع الكلاب.',
      ),
      Phrase('Schlagen Sie einen Termin vor.', 'اقترح موعداً.'),
    ],
    model: [
      'Sehr geehrte Frau Jansen,',
      'ich habe Ihren Zettel im Treppenhaus gelesen und würde gern mit Ihrem Hund spazieren gehen.',
      'Als Kind hatte ich selbst zwei Hunde, deshalb habe ich keine Angst.',
      'Darf ich am Samstagvormittag vorbeikommen, damit wir uns kennenlernen?',
      'Mit freundlichen Grüßen\nMarwa Tlili',
    ],
    modelTranslation: 'السيدة يانسن المحترمة، قرأت ورقتك على الدرج، وأودّ أن أمشي مع كلبك. كان لديّ في طفولتي كلبان، لذلك لا أخاف. هل يمكنني أن أمرّ صباح السبت حتى نتعرّف؟ مع أطيب التحيات، مروى التليلي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Als ich klein war, hatte ich eine Katze.',
        distractors: [
          'Wenn ich klein war, hatte ich eine Katze.',
          'Als ich klein war, ich hatte eine Katze.',
          'Als war ich klein, hatte ich eine Katze.',
        ],
        optionsAreGerman: true,
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[als ich klein war]].',
      ),
    ],
    message: 'Sehr geehrter Herr Maurer,\nSie suchen jemanden, ___ Ihnen im Garten hilft. Ich arbeite gern draußen und freue mich ___ eine Antwort. Am Wochenende hätte ich immer ___.\nMit freundlichen Grüßen\nBilel Haddad',
    gaps: [
      WritingGap(
        answer: 'der',
        distractors: ['den', 'dem'],
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[jemanden, der hilft]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'von'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich freuen auf]].',
      ),
      WritingGap(
        answer: 'Zeit',
        distractors: ['Zeiten', 'zeitig'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ich hätte Zeit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-18',
    titleGerman: 'Umzug: neue Adresse',
    title: 'انتقال: عنوان جديد',
    situation: Phrase(
      'Sie ziehen am 1. Oktober um. Informieren Sie Ihre Versicherung. Schreiben Sie an Ihren Berater, Herrn Thiele.',
      'تنتقل في 1 أكتوبر إلى مسكن جديد. أخبر شركة التأمين. اكتب إلى مستشارك السيد [[Thiele]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Nennen Sie Ihre neue Adresse.', 'اذكر عنوانك الجديد.'),
      Phrase('Fragen Sie, ob sich der Preis ändert.', 'اسأل هل يتغيّر السعر.'),
    ],
    model: [
      'Sehr geehrter Herr Thiele,',
      'am 1. Oktober ziehe ich um. Meine neue Adresse ist dann: Birkenweg 8, 50555 Neustadt.',
      'Die neue Wohnung ist 20 Quadratmeter größer als die alte. Muss ich für die Versicherung deshalb mehr bezahlen?',
      'Bitte schicken Sie mir eine kurze Antwort.',
      'Mit freundlichen Grüßen\nRym Chaouch',
    ],
    modelTranslation: 'السيد تيله المحترم، أنتقل في 1 أكتوبر. سيكون عنواني الجديد: بيركنفيغ 8، 50555 نويشتات. الشقّة الجديدة أكبر من القديمة بعشرين متراً مربّعاً. هل عليّ أن أدفع لذلك أكثر للتأمين؟ أرجو أن ترسل إليّ جواباً قصيراً. مع أطيب التحيات، ريم الشاوش',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ab Mai wohne ich in einer neuen Straße.',
        distractors: [
          'Ab Mai ich wohne in einer neuen Straße.',
          'Ab Mai wohne ich in eine neue Straße.',
          'Ab Mai wohne ich in einer neuer Straße.',
        ],
        optionsAreGerman: true,
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[in einer neuen Straße]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nhiermit teile ich Ihnen meine neue Telefonnummer ___. Die alte Nummer können Sie ab Juli nicht mehr ___. Bitte schicken Sie Briefe weiterhin an ___ Adresse.\nMit freundlichen Grüßen\nNizar Baccouche',
    gaps: [
      WritingGap(
        answer: 'mit',
        distractors: ['an', 'auf'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich teile Ihnen … mit]].',
      ),
      WritingGap(
        answer: 'benutzen',
        distractors: ['benutzt', 'zu benutzen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … benutzen]].',
      ),
      WritingGap(
        answer: 'meine',
        distractors: ['meinen', 'meiner'],
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[an meine Adresse]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-19',
    titleGerman: 'Fundstück im Bus',
    title: 'شيء وُجد في الحافلة',
    situation: Phrase(
      'Sie haben im Bus einen Schlüsselbund mit dem Namen „Dr. Heller“ gefunden. Sie kennen die Praxis. Schreiben Sie Frau Doktor Heller.',
      'وجدت في الحافلة مجموعة مفاتيح عليها اسم [[Dr. Heller]]. تعرف العيادة. اكتب إلى الدكتورة.',
    ),
    points: [
      Phrase('Schreiben Sie, was Sie gefunden haben.', 'اكتب ماذا وجدت.'),
      Phrase('Schreiben Sie, wo und wann das war.', 'اكتب أين ومتى كان ذلك.'),
      Phrase(
        'Schlagen Sie vor, wie sie die Schlüssel zurückbekommt.',
        'اقترح كيف تستردّ المفاتيح.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Doktor Heller,',
      'ich habe Ihren Schlüsselbund gefunden. An einem Schlüssel hängt ein Schild mit Ihrem Namen.',
      'Er lag heute Morgen gegen acht Uhr im Bus der Linie 5.',
      'Ich kann ihn morgen nach der Arbeit in Ihre Praxis bringen. Passt Ihnen das?',
      'Mit freundlichen Grüßen\nGhassen Rekik',
    ],
    modelTranslation: 'الدكتورة هيلر المحترمة، وجدت مجموعة مفاتيحك. على أحد المفاتيح لوحة عليها اسمك. كانت هذا الصباح نحو الثامنة في حافلة الخطّ 5. يمكنني أن أُحضرها غداً بعد العمل إلى عيادتك. هل يناسبك ذلك؟ مع أطيب التحيات، غسان الرقيق',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Tasche lag unter dem Sitz.',
        distractors: [
          'Die Tasche lag unter den Sitz.',
          'Die Tasche legte unter dem Sitz.',
          'Die Tasche lag unter der Sitz.',
        ],
        optionsAreGerman: true,
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[unter dem Sitz]].',
      ),
    ],
    message: 'Sehr geehrter Herr Ullrich,\ngestern hat ein Junge Ihre Brieftasche auf dem Parkplatz ___. Es ist alles noch drin, ___ das Geld als auch die Karten. Sie können sie bei mir zu Hause ___.\nMit freundlichen Grüßen\nThouraya Miled',
    gaps: [
      WritingGap(
        answer: 'gefunden',
        distractors: ['finden', 'fand'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … gefunden]].',
      ),
      WritingGap(
        answer: 'sowohl',
        distractors: ['weder', 'entweder'],
        explanation: 'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[sowohl das Geld als auch die Karten]].',
      ),
      WritingGap(
        answer: 'abholen',
        distractors: ['abgeholt', 'abzuholen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … abholen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-20',
    titleGerman: 'Referat verschieben',
    title: 'تأجيل عرض',
    situation: Phrase(
      'Sie sollen am Montag im Deutschkurs ein Referat halten, sind aber noch nicht fertig. Schreiben Sie Ihrem Lehrer, Herrn Dietrich.',
      'عليك أن تقدّم يوم الاثنين عرضاً في دورة الألمانية، لكنك لم تنتهِ بعد. اكتب إلى معلّمك السيد [[Dietrich]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich höflich.', 'اعتذر بأدب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Dietrich,',
      'es tut mir sehr leid, aber ich kann mein Referat am Montag noch nicht halten.',
      'Mein Computer ist abgestürzt, und alle meine Texte sind weg. Ich muss noch einmal von vorn anfangen.',
      'Wäre es möglich, dass ich am Donnerstag spreche?',
      'Mit freundlichen Grüßen\nIkram Bouzid',
    ],
    modelTranslation: 'السيد ديتريش المحترم، أنا آسفة جداً، لكني لا أستطيع أن أقدّم عرضي يوم الاثنين. تعطّل حاسوبي وضاعت كل نصوصي. عليّ أن أبدأ من جديد. هل من الممكن أن أتكلّم يوم الخميس؟ مع أطيب التحيات، إكرام بوزيد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich halte mein Referat nächste Woche.',
        distractors: [
          'Ich mache mein Referat halten nächste Woche.',
          'Ich gebe mein Referat nächste Woche halten.',
          'Ich nehme mein Referat nächste Woche.',
        ],
        optionsAreGerman: true,
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[ein Referat halten]].',
      ),
    ],
    message: 'Sehr geehrte Frau Professorin Adam,\n___ ich krank war, konnte ich meine Hausarbeit nicht pünktlich beenden. Könnte ich sie ausnahmsweise eine Woche ___ abgeben? Ein Attest vom Arzt lege ich ___.\nMit freundlichen Grüßen\nSeif Mahjoub',
    gaps: [
      WritingGap(
        answer: 'Weil',
        distractors: ['Deshalb', 'Denn'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[Weil ich krank war]].',
      ),
      WritingGap(
        answer: 'später',
        distractors: ['spät', 'am spätesten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[eine Woche später]].',
      ),
      WritingGap(
        answer: 'bei',
        distractors: ['vor', 'aus'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich lege … bei]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-21',
    titleGerman: 'Ein Praktikumsplatz',
    title: 'مكان للتدريب',
    situation: Phrase(
      'Sie möchten ein zweiwöchiges Praktikum in einer Tierarztpraxis machen. Schreiben Sie der Tierärztin, Frau Doktor Brehm.',
      'تريد أن تقوم بتدريب مدّته أسبوعان في عيادة بيطرية. اكتب إلى الطبيبة البيطرية الدكتورة [[Brehm]].',
    ),
    points: [
      Phrase('Stellen Sie sich kurz vor.', 'قدّم نفسك باختصار.'),
      Phrase('Erklären Sie Ihr Interesse.', 'اشرح اهتمامك.'),
      Phrase(
        'Fragen Sie, wann das Praktikum möglich ist.',
        'اسأل متى يكون التدريب ممكناً.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Doktor Brehm,',
      'mein Name ist Lina Ayoub, ich bin 19 Jahre alt und besuche einen B1-Kurs.',
      'Ich interessiere mich sehr für Tiere und möchte später in einer Tierarztpraxis arbeiten.',
      'Wäre im Juli oder August ein Praktikum von zwei Wochen möglich?',
      'Mit freundlichen Grüßen\nLina Ayoub',
    ],
    modelTranslation: 'الدكتورة بريم المحترمة، اسمي لينا أيوب، عمري 19 سنة، وأحضر دورة ألمانية. أهتمّ كثيراً بالحيوانات، وأريد أن أعمل فيما بعد في عيادة بيطرية. هل يكون تدريب مدّته أسبوعان ممكناً في يوليو أو أغسطس؟ مع أطيب التحيات، لينا أيوب',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Über eine positive Antwort würde ich mich freuen.',
        distractors: [
          'Antworte mir bitte schnell!',
          'Sag einfach Ja!',
          'Ich will eine positive Antwort!',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[würde ich mich freuen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Hartmann,\nin der Schule habe ich gehört, ___ Sie jedes Jahr Praktikanten nehmen. Ich koche gern und möchte die Arbeit eines ___ kennenlernen. Darf ich Ihnen meinen Lebenslauf ___?\nMit freundlichen Grüßen\nOussama Dali',
    gaps: [
      WritingGap(
        answer: 'dass',
        distractors: ['ob', 'weil'],
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[gehört, dass Sie … nehmen]].',
      ),
      WritingGap(
        answer: 'Kochs',
        distractors: ['Koch', 'Köche'],
        explanation: '[[Genitiv]] يعبّر عن الملكية أو الانتماء: [[des / der]]، والمذكّر والمحايد يأخذان [[-s]]: [[die Arbeit eines Kochs]].',
      ),
      WritingGap(
        answer: 'schicken',
        distractors: ['geschickt', 'zu schicken'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Darf ich … schicken?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-22',
    titleGerman: 'Der Sprachtest',
    title: 'اختبار اللغة',
    situation: Phrase(
      'Sie haben am Samstag eine Sprachprüfung, aber Sie haben noch keine Informationen zum Ort bekommen. Schreiben Sie der Mitarbeiterin des Prüfungszentrums, Frau Noack.',
      'لديك يوم السبت امتحان لغة، لكن لم تصلك بعد معلومات عن المكان. اكتب إلى موظّفة مركز الامتحانات السيدة [[Noack]].',
    ),
    points: [
      Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
      Phrase('Fragen Sie nach Ort und Uhrzeit.', 'اسأل عن المكان والوقت.'),
      Phrase('Bitten Sie um eine schnelle Antwort.', 'اطلب جواباً سريعاً.'),
    ],
    model: [
      'Sehr geehrte Frau Noack,',
      'ich habe mich im März für die Prüfung am Samstag angemeldet und auch schon bezahlt.',
      'Leider habe ich bis heute keine Einladung bekommen. Wo findet die Prüfung statt, und wann muss ich dort sein?',
      'Bitte antworten Sie mir möglichst bald.',
      'Mit freundlichen Grüßen\nFiras Kacem',
    ],
    modelTranslation: 'السيدة نواك المحترمة، سجّلت في مارس لامتحان يوم السبت ودفعت أيضاً. للأسف لم تصلني أي دعوة حتى اليوم. أين يُجرى الامتحان ومتى عليّ أن أكون هناك؟ أرجو أن تجيبيني في أقرب وقت. مع أطيب التحيات، فراس قاسم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe mich im Mai angemeldet.',
        distractors: [
          'Ich habe mir im Mai angemeldet.',
          'Ich bin mich im Mai angemeldet.',
          'Ich habe mich im Mai anmelden.',
        ],
        optionsAreGerman: true,
        explanation:
            'ضمير الفعل الانعكاسي يوافق الفاعل: [[ich habe mich angemeldet]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nvor vier Wochen habe ich die Prüfung ___. Wissen Sie schon, wann die Ergebnisse ___ werden? Ich brauche das Zertifikat, ___ mich an der Hochschule anzumelden.\nMit freundlichen Grüßen\nHend Souissi',
    gaps: [
      WritingGap(
        answer: 'abgelegt',
        distractors: ['ablegen', 'legt ab'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … abgelegt]].',
      ),
      WritingGap(
        answer: 'verschickt',
        distractors: ['verschicken', 'verschickten'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[verschickt werden]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['damit', 'weil'],
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um mich anzumelden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-23',
    titleGerman: 'Hotel: Zimmer mit Ruhe',
    title: 'فندق: غرفة هادئة',
    situation: Phrase(
      'Sie haben für nächste Woche ein Hotelzimmer gebucht. Sie schlafen schlecht und brauchen ein ruhiges Zimmer. Schreiben Sie dem Hotelchef, Herrn Aigner.',
      'حجزت للأسبوع القادم غرفة في فندق. نومك خفيف وتحتاج إلى غرفة هادئة. اكتب إلى مدير الفندق السيد [[Aigner]].',
    ),
    points: [
      Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
      Phrase('Bitten Sie um ein ruhiges Zimmer.', 'اطلب غرفة هادئة.'),
      Phrase('Fragen Sie nach dem Frühstück.', 'اسأل عن الفطور.'),
    ],
    model: [
      'Sehr geehrter Herr Aigner,',
      'ich habe vom 12. bis zum 14. Mai ein Einzelzimmer bei Ihnen gebucht.',
      'Weil ich schlecht schlafe, hätte ich gern ein Zimmer, das nicht zur Straße liegt.',
      'Außerdem möchte ich wissen, ab wann es Frühstück gibt, denn mein Zug fährt früh.',
      'Mit freundlichen Grüßen\nSihem Zouari',
    ],
    modelTranslation: 'السيد أيغنر المحترم، حجزت عندكم غرفة فردية من 12 إلى 14 مايو. لأن نومي سيئ أودّ غرفة لا تطلّ على الشارع. وأودّ أيضاً أن أعرف متى يبدأ الفطور، لأن قطاري يغادر باكراً. مع أطيب التحيات، سهام الزواري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich hätte gern ein Zimmer mit Balkon.',
        distractors: [
          'Ich hatte gern ein Zimmer mit Balkon haben.',
          'Ich hätte gern ein Zimmer mit Balkon nehme.',
          'Ich hätte gern einen Zimmer mit Balkon.',
        ],
        optionsAreGerman: true,
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Ich hätte gern …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Obermeier,\nIhr Hotel hat uns sehr ___. Leider haben wir im Zimmer 14 ein Buch ___. Können Sie es uns bitte ___? Die Kosten übernehmen wir natürlich.\nMit freundlichen Grüßen\nFamilie Kallel',
    gaps: [
      WritingGap(
        answer: 'gefallen',
        distractors: ['gefällt', 'gefiel'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat uns gefallen]].',
      ),
      WritingGap(
        answer: 'vergessen',
        distractors: ['vergisst', 'vergaß'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … vergessen]].',
      ),
      WritingGap(
        answer: 'nachschicken',
        distractors: ['nachgeschickt', 'nachzuschicken'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Können Sie … nachschicken?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-24',
    titleGerman: 'Kündigung im Sportverein',
    title: 'إلغاء الاشتراك في النادي',
    situation: Phrase(
      'Sie möchten Ihre Mitgliedschaft im Sportverein beenden, weil Sie in eine andere Stadt ziehen. Schreiben Sie dem Vorsitzenden, Herrn Petri.',
      'تريد أن تنهي عضويتك في النادي الرياضي لأنك تنتقل إلى مدينة أخرى. اكتب إلى رئيس النادي السيد [[Petri]].',
    ),
    points: [
      Phrase('Kündigen Sie die Mitgliedschaft.', 'ألغِ العضوية.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
    ],
    model: [
      'Sehr geehrter Herr Petri,',
      'hiermit kündige ich meine Mitgliedschaft im Sportverein zum 31. Dezember.',
      'Ich habe eine Stelle in Dresden gefunden und ziehe im Januar um.',
      'Für die schöne Zeit in der Volleyballgruppe danke ich dem ganzen Team herzlich. Bitte bestätigen Sie die Kündigung schriftlich.',
      'Mit freundlichen Grüßen\nAchref Jlassi',
    ],
    modelTranslation: 'السيد بيتري المحترم، بهذا ألغي عضويتي في النادي الرياضي ابتداءً من 31 ديسمبر. وجدت عملاً في دريسدن وأنتقل في يناير. أشكر الفريق كله من القلب على الوقت الجميل في مجموعة الكرة الطائرة. أرجو أن تؤكّد الإلغاء كتابياً. مع أطيب التحيات، أشرف الجلاصي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Hiermit kündige ich meinen Vertrag zum 30. Juni.',
        distractors: [
          'Ich habe keine Lust mehr auf den Vertrag.',
          'Mach bitte meinen Vertrag weg!',
          'Der Vertrag ist aus, tschüs!',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[Hiermit kündige ich]].',
      ),
    ],
    message: 'Sehr geehrte Frau Gerber,\nich möchte die Zeitung nicht ___ bekommen. Bitte beenden Sie das Abonnement so ___ wie möglich. ___ meiner langen Reisen habe ich keine Zeit zum Lesen.\nMit freundlichen Grüßen\nRaouf Triki',
    gaps: [
      WritingGap(
        answer: 'mehr',
        distractors: ['viel', 'sehr'],
        explanation: 'ننفي الفعل والجملة بـ[[nicht]]: [[nicht mehr bekommen]].',
      ),
      WritingGap(
        answer: 'bald',
        distractors: ['früher', 'am ehesten'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[so bald wie möglich]].',
      ),
      WritingGap(
        answer: 'Wegen',
        distractors: ['Trotz', 'Statt'],
        explanation: '[[wegen]] للسبب، و[[trotz]] لعكس المتوقّع: [[wegen meiner langen Reisen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-25',
    titleGerman: 'Musik am Abend',
    title: 'موسيقى في المساء',
    situation: Phrase(
      'Sie spielen Klavier. Ihre Nachbarin, Frau Seidel, hat sich über den Lärm am Abend beschwert. Schreiben Sie ihr.',
      'تعزف البيانو. اشتكت جارتك السيدة [[Seidel]] من الضجيج في المساء. اكتب إليها.',
    ),
    points: [
      Phrase('Entschuldigen Sie sich höflich.', 'اعتذر بأدب.'),
      Phrase(
        'Erklären Sie, warum Sie abends spielen.',
        'اشرح لماذا تعزف مساءً.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Seidel,',
      'es tut mir leid, dass meine Musik Sie gestört hat. Das wollte ich nicht.',
      'Ich komme erst um 18 Uhr nach Hause und übe gerade für ein Konzert.',
      'Ab jetzt spiele ich nur noch bis 20 Uhr. Wären Sie damit einverstanden?',
      'Mit freundlichen Grüßen\nMeriem Hached',
    ],
    modelTranslation: 'السيدة زايدل المحترمة، أنا آسفة لأن موسيقاي أزعجتك. لم أقصد ذلك. لا أعود إلى البيت إلا في السادسة مساءً، وأتدرّب حالياً من أجل حفلة موسيقية. من الآن سأعزف حتى الثامنة فقط. هل توافقين على ذلك؟ مع أطيب التحيات، مريم حشاد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es tut mir leid, dass ich so laut war.',
        distractors: [
          'Es tut mir leid, dass ich war so laut.',
          'Es tut mich leid, dass ich so laut war.',
          'Es tut mir leid, dass so laut ich war.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich so laut war]].',
      ),
    ],
    message: 'Sehr geehrter Herr Böhm,\nam Samstag feiere ich meinen Geburtstag mit einigen ___. Es könnte bis Mitternacht etwas lauter ___. Wenn es Sie stört, ___ Sie bitte einfach bei mir.\nMit freundlichen Grüßen\nTaha Ellouze',
    gaps: [
      WritingGap(
        answer: 'Freunden',
        distractors: ['Freunde', 'Freund'],
        explanation:
            'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit einigen Freunden]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['wird', 'geworden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Es könnte lauter werden]].',
      ),
      WritingGap(
        answer: 'klingeln',
        distractors: ['klingelt', 'klingelst'],
        explanation:
            'الأمر الرسمي: المصدر ثم [[Sie]]: [[Klingeln Sie bitte!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-26',
    titleGerman: 'Ein Konto eröffnen',
    title: 'فتح حساب',
    situation: Phrase(
      'Sie sind neu in der Stadt und möchten bei einer Bank ein Konto eröffnen. Schreiben Sie dem Bankberater, Herrn Lorentz.',
      'أنت جديد في المدينة وتريد أن تفتح حساباً في بنك. اكتب إلى مستشار البنك السيد [[Lorentz]].',
    ),
    points: [
      Phrase('Schreiben Sie, was Sie möchten.', 'اكتب ماذا تريد.'),
      Phrase(
        'Fragen Sie, welche Papiere Sie brauchen.',
        'اسأل أي أوراق تحتاج إليها.',
      ),
      Phrase('Bitten Sie um einen Termin.', 'اطلب موعداً.'),
    ],
    model: [
      'Sehr geehrter Herr Lorentz,',
      'ich bin vor zwei Wochen nach Neustadt gezogen und möchte bei Ihrer Bank ein Konto eröffnen.',
      'Könnten Sie mir bitte sagen, welche Papiere ich dafür mitbringen muss?',
      'Einen Termin hätte ich gern am Vormittag, weil ich nachmittags einen Sprachkurs besuche.',
      'Mit freundlichen Grüßen\nNour Haddad',
    ],
    modelTranslation: 'السيد لورنتس المحترم، انتقلت قبل أسبوعين إلى نويشتات وأريد أن أفتح حساباً في بنككم. هل يمكنك أن تقول لي أي أوراق عليّ أن أُحضر من فضلك؟ أودّ موعداً في الصباح، لأني أحضر دورة لغة بعد الظهر. مع أطيب التحيات، نور حداد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich weiß nicht, welchen Ausweis ich brauche.',
        distractors: [
          'Ich weiß nicht, welcher Ausweis ich brauche.',
          'Ich weiß nicht, welchen Ausweis brauche ich.',
          'Ich weiß nicht, welches Ausweis ich brauche.',
        ],
        optionsAreGerman: true,
        explanation: '[[welch-]] تأخذ نهاية أداة الاسم: [[welchen Ausweis ich brauche]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nmeine Bankkarte ist gestern gestohlen ___. Bitte sperren Sie sie sofort, ___ niemand damit bezahlen kann. Wie lange ___ es, bis ich eine neue Karte bekomme?\nMit freundlichen Grüßen\nChaima Ferchichi',
    gaps: [
      WritingGap(
        answer: 'worden',
        distractors: ['werden', 'geworden'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[ist gestohlen worden]].',
      ),
      WritingGap(
        answer: 'damit',
        distractors: ['um', 'bevor'],
        explanation: 'الهدف مع فاعل آخر: [[damit]] والفعل المصرّف في الآخر: [[damit niemand bezahlen kann]].',
      ),
      WritingGap(
        answer: 'dauert',
        distractors: ['dauern', 'dauerst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Wie lange dauert es?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-27',
    titleGerman: 'Hilfe beim Schulfest',
    title: 'المساعدة في حفل المدرسة',
    situation: Phrase(
      'Die Schule Ihrer Kinder feiert ein Fest. Die Direktorin, Frau Vogel, bittet die Eltern um Hilfe. Schreiben Sie ihr.',
      'تحتفل مدرسة أطفالك. تطلب المديرة السيدة [[Vogel]] من الأهل المساعدة. اكتب إليها.',
    ),
    points: [
      Phrase(
        'Schreiben Sie, wobei Sie helfen können.',
        'اكتب بماذا يمكنك أن تساعد.',
      ),
      Phrase(
        'Erklären Sie, wann Sie keine Zeit haben.',
        'اشرح متى لا وقت لديك.',
      ),
      Phrase('Stellen Sie eine Frage zum Fest.', 'اطرح سؤالاً عن الحفل.'),
    ],
    model: [
      'Sehr geehrte Frau Vogel,',
      'beim Schulfest helfe ich sehr gern mit. Ich könnte arabisches Gebäck backen und es am Stand verkaufen.',
      'Zwischen 14 und 15 Uhr geht es leider nicht, weil mein Sohn dann Fußball spielt.',
      'Wie viele Gäste erwarten Sie ungefähr?',
      'Mit freundlichen Grüßen\nAsma Belkacem',
    ],
    modelTranslation: 'السيدة فوغل المحترمة، أساعد بكل سرور في حفل المدرسة. يمكنني أن أخبز حلويات عربية وأبيعها في الكشك. بين الثانية والثالثة لا أستطيع للأسف، لأن ابني يلعب كرة القدم في ذلك الوقت. كم ضيفاً تنتظرون تقريباً؟ مع أطيب التحيات، أسماء بلقاسم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich helfe Ihnen gern beim Aufräumen.',
        distractors: [
          'Ich helfe Sie gern beim Aufräumen.',
          'Ich helfe Ihnen gern bei Aufräumen.',
          'Ich helfe Ihnen gern beim aufgeräumt.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich helfe Ihnen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kunze,\nbeim Elternabend konnte ich nicht dabei ___. Worüber wurde ___? Ich möchte wissen, ob ich meiner Tochter bei Mathematik helfen ___.\nMit freundlichen Grüßen\nLassaad Mokni',
    gaps: [
      WritingGap(
        answer: 'sein',
        distractors: ['war', 'gewesen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[konnte … dabei sein]].',
      ),
      WritingGap(
        answer: 'gesprochen',
        distractors: ['sprechen', 'sprach'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[Worüber wurde gesprochen?]].',
      ),
      WritingGap(
        answer: 'soll',
        distractors: ['sollst', 'sollen'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob ich … helfen soll]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-b1-3-28',
    titleGerman: 'Das bestellte Buch fehlt',
    title: 'الكتاب المطلوب لم يصل',
    situation: Phrase(
      'Sie haben in einer Buchhandlung ein Wörterbuch bestellt. Es ist nach drei Wochen noch nicht da. Schreiben Sie dem Buchhändler, Herrn Ritter.',
      'طلبت من مكتبة لبيع الكتب قاموساً. لم يصل بعد ثلاثة أسابيع. اكتب إلى بائع الكتب السيد [[Ritter]].',
    ),
    points: [
      Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
      Phrase(
        'Erklären Sie, warum Sie das Buch brauchen.',
        'اشرح لماذا تحتاج إلى الكتاب.',
      ),
      Phrase('Bitten Sie um eine schnelle Antwort.', 'اطلب جواباً سريعاً.'),
    ],
    model: [
      'Sehr geehrter Herr Ritter,',
      'vor drei Wochen habe ich bei Ihnen ein Wörterbuch bestellt. Leider habe ich seitdem nichts von Ihnen gehört.',
      'Ich brauche es dringend, weil ich im Juni eine Prüfung habe.',
      'Bitte teilen Sie mir schnell mit, wann ich es abholen kann.',
      'Mit freundlichen Grüßen\nWiem Gharbi',
    ],
    modelTranslation: 'السيد ريتر المحترم، طلبت منك قبل ثلاثة أسابيع قاموساً. للأسف لم أسمع منك شيئاً منذ ذلك الوقت. أحتاج إليه بسرعة، لأن لديّ امتحاناً في يونيو. أرجو أن تخبرني قريباً متى يمكنني أن آخذه. مع أطيب التحيات، وئام الغربي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Seit drei Wochen warte ich auf das Buch.',
        distractors: [
          'Seit drei Wochen warte ich für das Buch.',
          'Vor drei Wochen warte ich auf das Buch.',
          'Seit drei Wochen ich warte auf das Buch.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[warten auf]].',
      ),
    ],
    message: 'Sehr geehrte Frau Hübner,\ndie Lampe, die ich bei Ihnen gekauft habe, ___ schon kaputt. ___ ich sie zweimal benutzt hatte, ging sie nicht mehr an. Kann ich sie ___?\nMit freundlichen Grüßen\nHamdi Rezgui',
    gaps: [
      WritingGap(
        answer: 'ist',
        distractors: ['hat', 'wird'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Lampe ist kaputt]].',
      ),
      WritingGap(
        answer: 'Nachdem',
        distractors: ['Bevor', 'Damit'],
        explanation: 'بعد [[nachdem]] يأتي الحدث الأسبق، بـ[[Perfekt]] أو [[Plusquamperfekt]]: [[Nachdem ich sie benutzt hatte]].',
      ),
      WritingGap(
        answer: 'umtauschen',
        distractors: ['umgetauscht', 'umzutauschen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Kann ich sie umtauschen?]].',
      ),
    ],
  ),
];

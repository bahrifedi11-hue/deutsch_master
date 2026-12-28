import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية الرسائل الإلكترونية متاع A2 (الجزء 2): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenA2Part2Daily = [
  WritingUnit(
    id: 'schreiben-a2-2-04',
    titleGerman: 'Einen Kurs absagen',
    title: 'الاعتذار عن دورة',
    situation: Phrase(
      'Sie haben sich für einen Kochkurs angemeldet, aber Sie können nicht kommen. Schreiben Sie Frau Behrens eine E-Mail.',
      'سجّلت في دورة طبخ، لكنك لا تستطيع أن تأتي. اكتب بريداً إلكترونياً إلى السيدة [[Behrens]].',
    ),
    points: [
      Phrase(
        'Sagen Sie, dass Sie nicht kommen können.',
        'قل إنك لا تستطيع أن تأتي.',
      ),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Fragen Sie nach Ihrem Geld.', 'اسأل عن نقودك.'),
    ],
    model: [
      'Sehr geehrte Frau Behrens,',
      'leider kann ich am Kochkurs am 5. März nicht teilnehmen.',
      'Ich muss in dieser Woche für meine Firma nach Hamburg fahren.',
      'Bekomme ich mein Geld zurück?',
      'Mit freundlichen Grüßen\nLamia Chaari',
    ],
    modelTranslation: 'السيدة المحترمة بيرنس، للأسف لا أستطيع أن أشارك في دورة الطبخ في 5 مارس. يجب أن أسافر في ذلك الأسبوع إلى هامبورغ من أجل شركتي. هل أسترجع نقودي؟ مع أطيب التحيات، لمياء الشعري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrte Frau Behrens,',
        distractors: [
          'Sehr geehrter Frau Behrens,',
          'Sehr geehrte Behrens,',
          'Hallo Frau Behrens!',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Sehr geehrter Herr Lutz,\nich möchte ___ für den Tanzkurs anmelden. Können Sie mir sagen, ___ noch Plätze frei sind? Ich habe nur ___ Abend Zeit.\nMit freundlichen Grüßen\nAdel Ferchichi',
    gaps: [
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'sich'],
        explanation:
            'ضمير الفعل الانعكاسي يوافق الفاعل: [[ich melde mich an]].',
      ),
      WritingGap(
        answer: 'ob',
        distractors: ['dass', 'wenn'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob noch Plätze frei sind]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Abend]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-05',
    titleGerman: 'Lärm im Haus',
    title: 'ضجيج في المبنى',
    situation: Phrase(
      'In der Wohnung über Ihnen ist es nachts sehr laut. Schreiben Sie der Hausverwaltung, Herrn Seifert.',
      'الشقّة التي فوقك صاخبة جداً ليلاً. اكتب إلى إدارة المبنى، السيد [[Seifert]].',
    ),
    points: [
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase(
        'Schreiben Sie, was Sie schon gemacht haben.',
        'اكتب ماذا فعلت حتى الآن.',
      ),
      Phrase('Bitten Sie um Hilfe.', 'اطلب المساعدة.'),
    ],
    model: [
      'Sehr geehrter Herr Seifert,',
      'die Leute im dritten Stock hören jede Nacht laute Musik.',
      'Ich habe schon zweimal mit ihnen gesprochen, aber es hat nicht geholfen.',
      'Könnten Sie ihnen bitte einen Brief schreiben?',
      'Mit freundlichen Grüßen\nHassen Bouaziz',
    ],
    modelTranslation: 'السيد المحترم زايفرت، سكّان الطابق الثالث يسمعون كل ليلة موسيقى صاخبة. تكلّمت معهم مرّتين، لكن ذلك لم يُفد. هل يمكنكم أن تكتبوا إليهم رسالة من فضلكم؟ مع أطيب التحيات، حسان بوعزيز',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Könnten Sie bitte mit ihnen sprechen?',
        distractors: [
          'Kannst du bitte mit ihnen sprechen?',
          'Sprich bitte mit ihnen!',
          'Sie sprechen jetzt mit ihnen!',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Könnten Sie bitte …?]].',
      ),
    ],
    message: 'Sehr geehrte Frau Hahn,\nder Hund von ___ Nachbarn bellt den ganzen Tag. Ich kann nicht arbeiten, ___ ich zu Hause arbeite. Was ___ ich machen?\nMit freundlichen Grüßen\nSelma Ayari',
    gaps: [
      WritingGap(
        answer: 'meinem',
        distractors: ['meinen', 'mein'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[von meinem Nachbarn]].',
      ),
      WritingGap(
        answer: 'obwohl',
        distractors: ['deshalb', 'denn'],
        explanation: '[[obwohl]] تعبّر عن عكس المتوقّع والفعل في آخر الجملة: [[obwohl ich zu Hause arbeite]].',
      ),
      WritingGap(
        answer: 'kann',
        distractors: ['kannst', 'können'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Was kann ich machen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-06',
    titleGerman: 'Frage zum Praktikum',
    title: 'سؤال عن التدريب العملي',
    situation: Phrase(
      'Sie möchten im Sommer ein Praktikum im Hotel „Rosenhof“ machen. Schreiben Sie an die Chefin, Frau Adler.',
      'تريد أن تقوم في الصيف بتدريب عملي في فندق [[Rosenhof]]. اكتب إلى المديرة السيدة [[Adler]].',
    ),
    points: [
      Phrase('Sagen Sie, wer Sie sind.', 'قل من أنت.'),
      Phrase(
        'Erklären Sie, warum Sie das Praktikum möchten.',
        'اشرح لماذا تريد التدريب.',
      ),
      Phrase('Fragen Sie nach den Arbeitszeiten.', 'اسأل عن ساعات العمل.'),
    ],
    model: [
      'Sehr geehrte Frau Adler,',
      'ich bin Schülerin, 17 Jahre alt, und möchte Köchin werden.',
      'Deshalb interessiere ich mich für ein Praktikum in Ihrer Küche.',
      'Können Sie mir sagen, wie lange man am Tag arbeitet?',
      'Mit freundlichen Grüßen\nEya Mansouri',
    ],
    modelTranslation: 'السيدة المحترمة أدلر، أنا تلميذة عمري 17 سنة وأريد أن أصبح طبّاخة. لذلك أهتمّ بتدريب عملي في مطبخكم. هل يمكنك أن تقولي لي كم يعمل المرء في اليوم؟ مع أطيب التحيات، آية المنصوري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte Arzt werden.',
        distractors: [
          'Ich möchte Arzt bin.',
          'Ich möchte werden Arzt.',
          'Ich möchte einen Arzt werde.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[möchte … werden]].',
      ),
    ],
    message: 'Sehr geehrter Herr Ott,\nich suche ___ Ausbildung als Mechaniker. In der Schule hatte ich gute ___. Ich könnte im August ___.\nMit freundlichen Grüßen\nGhazi Rebai',
    gaps: [
      WritingGap(
        answer: 'eine',
        distractors: ['einen', 'ein'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[eine Ausbildung]].',
      ),
      WritingGap(
        answer: 'Noten',
        distractors: ['Note', 'Notizen'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[gute Noten]].',
      ),
      WritingGap(
        answer: 'anfangen',
        distractors: ['angefangen', 'fange an'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich könnte … anfangen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-07',
    titleGerman: 'Der Koffer ist kaputt',
    title: 'الحقيبة مكسورة',
    situation: Phrase(
      'Sie haben im Internet einen Koffer gekauft, aber er ist kaputt. Schreiben Sie dem Geschäft „Reisewelt“.',
      'اشتريت حقيبة عبر الإنترنت، لكنها مكسورة. اكتب إلى متجر [[Reisewelt]].',
    ),
    points: [
      Phrase('Schreiben Sie, was Sie gekauft haben.', 'اكتب ماذا اشتريت.'),
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase('Sagen Sie, was Sie möchten.', 'قل ماذا تريد.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'am 3. Juni habe ich bei Ihnen einen schwarzen Koffer gekauft.',
      'Leider ist ein Rad kaputt, deshalb kann ich ihn nicht benutzen.',
      'Ich hätte gern einen neuen Koffer.',
      'Mit freundlichen Grüßen\nAnouar Gharbi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، اشتريت من عندكم في 3 يونيو حقيبة سوداء. للأسف إحدى عجلاتها مكسورة، لذلك لا أستطيع أن أستعملها. أريد حقيبة جديدة. مع أطيب التحيات، أنور الغربي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich hätte gern mein Geld zurück.',
        distractors: [
          'Gib mir mein Geld zurück!',
          'Ich will sofort mein Geld!',
          'Kannst du mir mein Geld geben?',
        ],
        optionsAreGerman: true,
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Ich hätte gern …]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\ndie Lampe ___ gestern gekommen, aber sie ist zu klein. Ich möchte sie ___. Wer bezahlt ___ Post?\nMit freundlichen Grüßen\nSameh Dridi',
    gaps: [
      WritingGap(
        answer: 'ist',
        distractors: ['hat', 'sind'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist … gekommen]].',
      ),
      WritingGap(
        answer: 'zurückschicken',
        distractors: ['schicke zurück', 'zurückgeschickt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … zurückschicken]].',
      ),
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[die Post bezahlen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-08',
    titleGerman: 'Danke für den Kurs',
    title: 'شكراً على الدورة',
    situation: Phrase(
      'Ihr Deutschkurs ist zu Ende. Schreiben Sie Ihrem Lehrer, Herrn Lorenz, eine E-Mail.',
      'انتهت دورة الألمانية. اكتب بريداً إلكترونياً إلى معلّمك السيد [[Lorenz]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكره.'),
      Phrase(
        'Schreiben Sie, was Ihnen besonders gefallen hat.',
        'اكتب ما الذي أعجبك كثيراً.',
      ),
      Phrase('Fragen Sie nach dem nächsten Kurs.', 'اسأل عن الدورة القادمة.'),
    ],
    model: [
      'Lieber Herr Lorenz,',
      'vielen Dank für den schönen Kurs!',
      'Die Spiele haben mir besonders gefallen, weil wir dabei viel gesprochen haben.',
      'Wann beginnt denn der nächste Kurs, und unterrichten Sie dort auch?',
      'Herzliche Grüße\nChaima Khelifi',
    ],
    modelTranslation: 'عزيزي السيد لورنتس، شكراً جزيلاً على الدورة الجميلة! أعجبتني الألعاب كثيراً لأننا كنّا نتكلّم فيها كثيراً. متى تبدأ الدورة القادمة، وهل تدرّس فيها أنت أيضاً؟ مع أحرّ التحيات، شيماء الخليفي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Film hat mir gefallen.',
        distractors: [
          'Der Film ist mir gefallen.',
          'Der Film hat mich gefallen.',
          'Ich habe den Film gefallen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Der Film hat mir gefallen]].',
      ),
    ],
    message: 'Liebe Frau Marx,\nich habe bei ___ viel gelernt. Jetzt kann ich ___ Deutsch sprechen als vorher. ___ freue mich auf den neuen Kurs.\nIhr Houssem',
    gaps: [
      WritingGap(
        answer: 'Ihnen',
        distractors: ['Sie', 'Ihr'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei Ihnen]].',
      ),
      WritingGap(
        answer: 'besser',
        distractors: ['gut', 'beste'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[besser … als vorher]].',
      ),
      WritingGap(
        answer: 'Ich',
        distractors: ['Mich', 'Mir'],
        explanation: 'ضمير الفعل الانعكاسي يوافق الفاعل: [[Ich freue mich]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-09',
    titleGerman: 'Ein Zimmer für die Eltern',
    title: 'غرفة للوالدين',
    situation: Phrase(
      'Ihre Eltern besuchen Sie im Mai. Schreiben Sie der Pension „Lindenhof“ eine E-Mail.',
      'سيزورك والداك في مايو. اكتب بريداً إلكترونياً إلى نُزُل [[Lindenhof]].',
    ),
    points: [
      Phrase(
        'Sagen Sie, was für ein Zimmer Sie brauchen.',
        'قل أيّ غرفة تحتاج إليها.',
      ),
      Phrase(
        'Schreiben Sie, wann Ihre Eltern kommen.',
        'اكتب متى يأتي والداك.',
      ),
      Phrase('Fragen Sie nach dem Aufzug.', 'اسأل عن المصعد.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich suche ein ruhiges Doppelzimmer für meine Eltern.',
      'Sie kommen am 8. Mai an und bleiben fünf Nächte.',
      'Gibt es einen Aufzug, weil mein Vater nicht gut laufen kann?',
      'Mit freundlichen Grüßen\nMeher Slimani',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أبحث عن غرفة هادئة لشخصين لوالديّ. يصلان في 8 مايو ويبقيان خمس ليالٍ. هل يوجد مصعد، لأن أبي لا يمشي جيّداً؟ مع أطيب التحيات، ماهر السليماني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich brauche ein ruhiges Zimmer.',
        distractors: [
          'Ich brauche ein ruhige Zimmer.',
          'Ich brauche ein ruhigen Zimmer.',
          'Ich brauche ruhiges ein Zimmer.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[ein / mein / kein]] مع المحايد تنتهي الصفة بـ[[-es]]: [[ein ruhiges Zimmer]].',
      ),
    ],
    message: 'Sehr geehrte Frau Wolter,\nwir ___ im Juli zwei Zimmer reservieren. Haben Sie Zimmer ___ Balkon? Wie teuer ist eine ___ mit Frühstück?\nMit freundlichen Grüßen\nFamilie Hamdi',
    gaps: [
      WritingGap(
        answer: 'möchten',
        distractors: ['möchte', 'möchtet'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir möchten]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['von', 'bei'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Zimmer mit Balkon]].',
      ),
      WritingGap(
        answer: 'Nacht',
        distractors: ['Nächte', 'Nächten'],
        explanation: 'بعد [[ein / eine]] يأتي الاسم في المفرد: [[eine Nacht]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-10',
    titleGerman: 'Der Termin beim Amt',
    title: 'الموعد في الدائرة الرسمية',
    situation: Phrase(
      'Sie brauchen einen Termin beim Bürgeramt, weil Sie umgezogen sind. Schreiben Sie an Herrn Dietz.',
      'تحتاج إلى موعد في مكتب خدمات المواطنين لأنك انتقلت إلى مسكن جديد. اكتب إلى السيد [[Dietz]].',
    ),
    points: [
      Phrase(
        'Erklären Sie, warum Sie einen Termin brauchen.',
        'اشرح لماذا تحتاج إلى موعد.',
      ),
      Phrase('Schreiben Sie, wann Sie Zeit haben.', 'اكتب متى يكون عندك وقت.'),
      Phrase(
        'Fragen Sie, was Sie mitbringen müssen.',
        'اسأل ماذا يجب أن تُحضر.',
      ),
    ],
    model: [
      'Sehr geehrter Herr Dietz,',
      'ich bin umgezogen und möchte meine neue Adresse anmelden.',
      'Haben Sie am Mittwoch oder am Freitag einen Termin frei?',
      'Ich kann ab 14 Uhr.',
      'Welche Papiere muss ich mitbringen?',
      'Mit freundlichen Grüßen\nBasma Tlili',
    ],
    modelTranslation: 'السيد المحترم ديتس، انتقلت إلى مسكن جديد وأريد أن أسجّل عنواني الجديد. هل عندكم موعد شاغر يوم الأربعاء أو الجمعة؟ أستطيع ابتداءً من الثانية بعد الظهر. ما الأوراق التي يجب أن أُحضرها؟ مع أطيب التحيات، بسمة التليلي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich bin letzte Woche umgezogen.',
        distractors: [
          'Ich habe letzte Woche umgezogen.',
          'Ich bin letzte Woche geumzogen.',
          'Ich bin umgezogen letzte Woche.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ich bin … umgezogen]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nich ___ einen neuen Ausweis, weil ich meinen alten ___ habe. Wie viel ___ er?\nMit freundlichen Grüßen\nIssam Zouari',
    gaps: [
      WritingGap(
        answer: 'brauche',
        distractors: ['brauchen', 'braucht'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich brauche]].',
      ),
      WritingGap(
        answer: 'verloren',
        distractors: ['verliere', 'verlieren'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[verloren habe]].',
      ),
      WritingGap(
        answer: 'kostet',
        distractors: ['kosten', 'kostest'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[er kostet]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-11',
    titleGerman: 'Einladung vom Chef',
    title: 'دعوة من المدير',
    situation: Phrase(
      'Ihr Chef, Herr Falk, wird fünfzig und lädt Sie ein. Sie können nur kurz kommen. Schreiben Sie ihm.',
      'سيبلغ مديرك السيد [[Falk]] الخمسين ويدعوك. لا تستطيع أن تأتي إلا لوقت قصير. اكتب إليه.',
    ),
    points: [
      Phrase('Bedanken Sie sich für die Einladung.', 'اشكره على الدعوة.'),
      Phrase(
        'Erklären Sie, warum Sie früher gehen müssen.',
        'اشرح لماذا يجب أن تنصرف باكراً.',
      ),
      Phrase('Fragen Sie, wo gefeiert wird.', 'اسأل أين يُقام الحفل.'),
    ],
    model: [
      'Sehr geehrter Herr Falk,',
      'herzlichen Dank für Ihre Einladung, ich komme sehr gern.',
      'Leider muss ich um neun Uhr gehen, weil ich meine Kinder abhole.',
      'Feiern Sie im Büro oder in einem Restaurant?',
      'Mit freundlichen Grüßen\nKarima Belhadj',
    ],
    modelTranslation: 'السيد المحترم فالك، شكراً جزيلاً على دعوتك، يسعدني جداً أن آتي. للأسف يجب أن أنصرف في التاسعة لأنني سآخذ أولادي. هل تحتفل في المكتب أم في مطعم؟ مع أطيب التحيات، كريمة بلحاج',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrter Herr Falk,',
        distractors: [
          'Sehr geehrte Herr Falk,',
          'Sehr geehrter Falk,',
          'Lieber Chef Falk,',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Sehr geehrte Frau Doktor Sommer,\n___ Dank für die Einladung. Ich komme gern ___ meinem Mann. ___ wir etwas mitbringen?\nMit freundlichen Grüßen\nNadia Jebali',
    gaps: [
      WritingGap(
        answer: 'Vielen',
        distractors: ['Viel', 'Viele'],
        explanation:
            'في [[Akkusativ]] المذكّر تنتهي الصفة بـ[[-en]]: [[Vielen Dank]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['für', 'ohne'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit meinem Mann]].',
      ),
      WritingGap(
        answer: 'Sollen',
        distractors: ['Soll', 'Sollt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Sollen wir …?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-12',
    titleGerman: 'Mein Kind ist krank',
    title: 'طفلي مريض',
    situation: Phrase(
      'Ihre Tochter Mila ist krank und kann nicht in die Schule gehen. Schreiben Sie ihrer Lehrerin, Frau Bach.',
      'ابنتك [[Mila]] مريضة ولا تستطيع أن تذهب إلى المدرسة. اكتب إلى معلّمتها السيدة [[Bach]].',
    ),
    points: [
      Phrase('Sagen Sie, warum Mila nicht kommt.', 'قل لماذا لن تأتي ابنتك.'),
      Phrase('Schreiben Sie, wann sie wieder kommt.', 'اكتب متى تعود.'),
      Phrase('Fragen Sie nach den Hausaufgaben.', 'اسأل عن الواجبات.'),
    ],
    model: [
      'Sehr geehrte Frau Bach,',
      'meine Tochter Mila hat seit gestern Fieber und Halsschmerzen.',
      'Der Arzt sagt, dass sie bis Mittwoch im Bett bleiben muss.',
      'Können Sie mir bitte die Hausaufgaben schicken?',
      'Mit freundlichen Grüßen\nHanen Oueslati',
    ],
    modelTranslation: 'السيدة المحترمة باخ، ابنتي ميلا تعاني منذ أمس من الحمّى وألم في الحلق. يقول الطبيب إنها يجب أن تبقى في السرير حتى الأربعاء. هل يمكنك أن ترسلي إليّ الواجبات من فضلك؟ مع أطيب التحيات، حنان الوسلاتي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Arzt sagt, dass ich zu Hause bleiben muss.',
        distractors: [
          'Der Arzt sagt, dass ich muss zu Hause bleiben.',
          'Der Arzt sagt, dass muss ich zu Hause bleiben.',
          'Der Arzt sagt, dass ich zu Hause muss bleiben.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass ich … bleiben muss]].',
      ),
    ],
    message: 'Sehr geehrter Herr Pfeiffer,\nmein Sohn ___ morgen einen Termin beim Zahnarzt. Er kommt erst ___ zehn Uhr in die Schule. ___ das in Ordnung?\nMit freundlichen Grüßen\nLotfi Hammami',
    gaps: [
      WritingGap(
        answer: 'hat',
        distractors: ['haben', 'ist'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[mein Sohn hat]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um zehn Uhr]].',
      ),
      WritingGap(
        answer: 'Ist',
        distractors: ['Sind', 'Hat'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Ist das …?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-13',
    titleGerman: 'Eine Tasche im Zug vergessen',
    title: 'حقيبة منسيّة في القطار',
    situation: Phrase(
      'Sie haben Ihre Tasche im Zug vergessen. Schreiben Sie an das Fundbüro am Bahnhof.',
      'نسيت حقيبتك في القطار. اكتب إلى مكتب المفقودات في المحطة.',
    ),
    points: [
      Phrase(
        'Schreiben Sie, wann und wo Sie die Tasche vergessen haben.',
        'اكتب متى وأين نسيت الحقيبة.',
      ),
      Phrase('Beschreiben Sie die Tasche.', 'صف الحقيبة.'),
      Phrase(
        'Sagen Sie, wie man Sie erreichen kann.',
        'قل كيف يمكن التواصل معك.',
      ),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'gestern Abend habe ich meine Tasche im Zug nach Kassel vergessen.',
      'Sie ist aus braunem Leder und hat zwei kleine Fächer.',
      'Bitte rufen Sie mich an: 0151 555 7320.',
      'Mit freundlichen Grüßen\nMonia Ferjani',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، نسيت مساء أمس حقيبتي في القطار المتّجه إلى كاسل. هي من جلد بنّي ولها جيبان صغيران. أرجو أن تتّصلوا بي على الرقم 0151 555 7320. مع أطيب التحيات، منية الفرجاني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe meinen Schirm im Bus vergessen.',
        distractors: [
          'Ich bin meinen Schirm im Bus vergessen.',
          'Ich habe mein Schirm im Bus vergessen.',
          'Ich habe vergessen meinen Schirm im Bus.',
        ],
        optionsAreGerman: true,
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Ich habe … vergessen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Conrad,\nich habe in Ihrem Restaurant ___ Jacke vergessen. Sie hing ___ der Tür. Hat ___ jemand gefunden?\nMit freundlichen Grüßen\nSlim Bouazizi',
    gaps: [
      WritingGap(
        answer: 'meine',
        distractors: ['meinen', 'mein'],
        explanation: 'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[meine Jacke vergessen]].',
      ),
      WritingGap(
        answer: 'neben',
        distractors: ['zwischen', 'nach'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[neben der Tür]].',
      ),
      WritingGap(
        answer: 'sie',
        distractors: ['ihr', 'er'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[Hat sie jemand gefunden?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-14',
    titleGerman: 'Fahrrad gesucht',
    title: 'أبحث عن درّاجة',
    situation: Phrase(
      'Sie haben gelesen, dass Frau Ritter ein Fahrrad verkauft. Schreiben Sie ihr eine E-Mail.',
      'قرأت أن السيدة [[Ritter]] تبيع درّاجة. اكتب إليها بريداً إلكترونياً.',
    ),
    points: [
      Phrase(
        'Sagen Sie, wofür Sie das Fahrrad brauchen.',
        'قل لماذا تحتاج إلى الدرّاجة.',
      ),
      Phrase('Fragen Sie nach dem Zustand.', 'اسأل عن حالتها.'),
      Phrase('Schlagen Sie einen Termin vor.', 'اقترح موعداً.'),
    ],
    model: [
      'Sehr geehrte Frau Ritter,',
      'ich möchte Ihr Fahrrad kaufen, weil ich damit zur Arbeit fahren will.',
      'Wie alt ist es, und funktionieren die Bremsen gut?',
      'Ich könnte am Sonntagnachmittag zu Ihnen kommen und es ansehen.',
      'Freundliche Grüße\nAymen Trabelsi',
    ],
    modelTranslation: 'السيدة المحترمة ريتر، أريد أن أشتري درّاجتك لأنني أريد أن أذهب بها إلى العمل. كم عمرها، وهل تعمل الفرامل جيّداً؟ أستطيع أن آتي إليك بعد ظهر الأحد وأراها. مع تحياتي، أيمن الطرابلسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich spare, weil ich ein Auto kaufen will.',
        distractors: [
          'Ich spare, weil ich will ein Auto kaufen.',
          'Ich spare, weil will ich ein Auto kaufen.',
          'Ich spare, weil ich ein Auto will kaufen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil ich … kaufen will]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kern,\nich habe Ihre Anzeige ___ und möchte den Kühlschrank kaufen. Wie ___ ist er? Kann ich ihn schon ___ abholen?\nFreundliche Grüße\nNajla Turki',
    gaps: [
      WritingGap(
        answer: 'gelesen',
        distractors: ['lesen', 'liest'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … gelesen]].',
      ),
      WritingGap(
        answer: 'groß',
        distractors: ['größer', 'große'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Wie groß ist er?]].',
      ),
      WritingGap(
        answer: 'morgen',
        distractors: ['gestern', 'vorgestern'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[morgen abholen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-15',
    titleGerman: 'Schwimmkurs für Anfänger',
    title: 'دورة سباحة للمبتدئين',
    situation: Phrase(
      'Sie möchten schwimmen lernen. Schreiben Sie an die Schwimmschule „Delfin“.',
      'تريد أن تتعلّم السباحة. اكتب إلى مدرسة السباحة [[Delfin]].',
    ),
    points: [
      Phrase(
        'Schreiben Sie, warum Sie schwimmen lernen möchten.',
        'اكتب لماذا تريد أن تتعلّم السباحة.',
      ),
      Phrase('Sagen Sie, wann Sie Zeit haben.', 'قل متى يكون عندك وقت.'),
      Phrase('Fragen Sie nach dem Preis.', 'اسأل عن السعر.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich bin 34 und kann noch nicht schwimmen.',
      'Im Sommer möchte ich mit meinen Kindern ans Meer fahren.',
      'Gibt es einen Kurs am Abend, und was kostet er?',
      'Mit freundlichen Grüßen\nRamzi Ben Salah',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، عمري 34 سنة ولا أعرف السباحة بعد. أريد أن أذهب في الصيف مع أولادي إلى البحر. هل توجد دورة مسائية، وكم تكلّف؟ مع أطيب التحيات، رمزي بن صالح',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir fahren im Sommer ans Meer.',
        distractors: [
          'Wir fahren im Sommer am Meer.',
          'Wir fahren im Sommer nach Meer.',
          'Wir im Sommer fahren ans Meer.',
        ],
        optionsAreGerman: true,
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[ans Meer fahren]].',
      ),
    ],
    message: 'Liebes Team,\nich möchte gern tanzen ___. Haben Sie auch Kurse ___ Wochenende? Mein Partner hat keine Zeit, deshalb komme ich ___.\nViele Grüße\nOlfa Mnif',
    gaps: [
      WritingGap(
        answer: 'lernen',
        distractors: ['gelernt', 'lerne'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … lernen]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Wochenende]].',
      ),
      WritingGap(
        answer: 'allein',
        distractors: ['zusammen', 'gemeinsam'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ich komme allein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-16',
    titleGerman: 'Umzug: Wer hilft mir?',
    title: 'الانتقال: من يساعدني؟',
    situation: Phrase(
      'Sie ziehen am Ersten in eine neue Wohnung. Schreiben Sie Ihrem Kollegen Uwe eine E-Mail.',
      'ستنتقل في أوّل الشهر إلى شقّة جديدة. اكتب بريداً إلكترونياً إلى زميلك [[Uwe]].',
    ),
    points: [
      Phrase('Erzählen Sie von der neuen Wohnung.', 'احكِ عن الشقّة الجديدة.'),
      Phrase('Bitten Sie um Hilfe.', 'اطلب المساعدة.'),
      Phrase(
        'Schreiben Sie, was Sie danach machen möchten.',
        'اكتب ماذا تريد أن تفعل بعد ذلك.',
      ),
    ],
    model: [
      'Lieber Uwe,',
      'endlich habe ich eine Wohnung mit Garten gefunden!',
      'Kannst du mir am ersten Juli helfen, die schweren Möbel zu tragen?',
      'Danach grillen wir zusammen, und natürlich lade ich dich ein.',
      'Viele Grüße\nSabri',
    ],
    modelTranslation: 'عزيزي أوفه، وجدت أخيراً شقّة بحديقة! هل يمكنك أن تساعدني في الأوّل من يوليو على حمل الأثاث الثقيل؟ بعد ذلك نشوي معاً، وأنت ضيفي طبعاً. مع تحياتي، صبري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich lade dich zum Essen ein.',
        distractors: [
          'Ich einlade dich zum Essen.',
          'Ich lade dir zum Essen ein.',
          'Ich lade ein dich zum Essen.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich lade … ein]].',
      ),
    ],
    message: 'Liebe Britta,\nunsere neue Wohnung ist ___ als die alte. Sie liegt im ___ Stock. Kommst du uns bald ___?\nDeine Familie Khemiri',
    gaps: [
      WritingGap(
        answer: 'heller',
        distractors: ['hell', 'hellste'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[heller als die alte]].',
      ),
      WritingGap(
        answer: 'zweiten',
        distractors: ['zweite', 'zweiter'],
        explanation: 'في [[Dativ]] بعد الأداة تنتهي الصفة بـ[[-en]]: [[im zweiten Stock]].',
      ),
      WritingGap(
        answer: 'besuchen',
        distractors: ['besucht', 'besuchst'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Kommst du uns … besuchen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-17',
    titleGerman: 'Ein Tag im Museum',
    title: 'يوم في المتحف',
    situation: Phrase(
      'Sie möchten mit Ihrem Deutschkurs ins Museum gehen. Schreiben Sie an Frau Kunze vom Stadtmuseum.',
      'تريد أن تذهب مع دورة الألمانية إلى المتحف. اكتب إلى السيدة [[Kunze]] من متحف المدينة.',
    ),
    points: [
      Phrase(
        'Schreiben Sie, wie viele Personen kommen.',
        'اكتب كم شخصاً سيأتي.',
      ),
      Phrase(
        'Fragen Sie nach einer Führung in einfachem Deutsch.',
        'اسأل عن جولة مع مرشد بألمانية بسيطة.',
      ),
      Phrase('Fragen Sie nach dem Eintritt.', 'اسأل عن ثمن الدخول.'),
    ],
    model: [
      'Sehr geehrte Frau Kunze,',
      'wir sind ein Deutschkurs mit 15 Personen und möchten am 10. Oktober Ihr Museum besuchen.',
      'Gibt es Führungen in einfachem Deutsch?',
      'Wie viel müssen Studenten bezahlen?',
      'Mit freundlichen Grüßen\nHichem Karoui',
    ],
    modelTranslation: 'السيدة المحترمة كونتسه، نحن دورة ألمانية من 15 شخصاً ونريد أن نزور متحفكم في 10 أكتوبر. هل توجد جولات مع مرشد بألمانية بسيطة؟ كم يدفع الطلبة؟ مع أطيب التحيات، هشام القروي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wie viel kostet der Eintritt für Kinder?',
        distractors: [
          'Wie viel kosten der Eintritt für Kinder?',
          'Wie viele kostet der Eintritt für Kinder?',
          'Wie viel der Eintritt kostet für Kinder?',
        ],
        optionsAreGerman: true,
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Eintritt kostet]].',
      ),
    ],
    message: 'Sehr geehrter Herr Abel,\nwir haben ___ Führung am Montag sehr interessant gefunden. ___ Sie uns die Fotos schicken? Vielen Dank ___ Ihre Zeit!\nMit freundlichen Grüßen\nKurs A2',
    gaps: [
      WritingGap(
        answer: 'die',
        distractors: ['der', 'den'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[die Führung finden]].',
      ),
      WritingGap(
        answer: 'Könnten',
        distractors: ['Konnten', 'Könntet'],
        explanation:
            'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[Könnten Sie …?]].',
      ),
      WritingGap(
        answer: 'für',
        distractors: ['auf', 'um'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[danken für]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-18',
    titleGerman: 'Arbeiten am Samstag',
    title: 'العمل يوم السبت',
    situation: Phrase(
      'Ihre Chefin, Frau Noll, möchte, dass Sie am Samstag arbeiten. Sie haben schon etwas vor. Antworten Sie ihr.',
      'تريد مديرتك السيدة [[Noll]] أن تعمل يوم السبت. عندك شيء مخطَّط له. أجبها.',
    ),
    points: [
      Phrase('Sagen Sie, dass Sie nicht können.', 'قل إنك لا تستطيع.'),
      Phrase('Erklären Sie, was Sie vorhaben.', 'اشرح ماذا تنوي أن تفعل.'),
      Phrase('Schlagen Sie einen anderen Tag vor.', 'اقترح يوماً آخر.'),
    ],
    model: [
      'Sehr geehrte Frau Noll,',
      'es tut mir leid, aber am Samstag kann ich nicht arbeiten.',
      'Meine Schwester heiratet, und wir feiern den ganzen Tag.',
      'Ich könnte aber am Montag länger bleiben. Passt Ihnen das?',
      'Freundliche Grüße\nWalid Gharsalli',
    ],
    modelTranslation: 'السيدة المحترمة نول، أنا آسف، لكنني لا أستطيع أن أعمل يوم السبت. ستتزوّج أختي وسنحتفل طوال اليوم. لكن يمكنني أن أبقى وقتاً أطول يوم الاثنين. هل يناسبك ذلك؟ مع تحياتي، وليد الغرسلي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Passt Ihnen der Dienstag?',
        distractors: [
          'Passt dir der Dienstag?',
          'Passt euch der Dienstag, Leute?',
          'Dienstag, okay?',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Passt Ihnen …?]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kuhn,\nich möchte im August zwei Wochen Urlaub ___. Meine Kollegin kann meine Arbeit ___. Bitte sagen Sie mir, ob das ___.\nFreundliche Grüße\nSonia Mabrouk',
    gaps: [
      WritingGap(
        answer: 'nehmen',
        distractors: ['genommen', 'nimmt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … nehmen]].',
      ),
      WritingGap(
        answer: 'übernehmen',
        distractors: ['übernimmt', 'übernommen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … übernehmen]].',
      ),
      WritingGap(
        answer: 'geht',
        distractors: ['gehen', 'gehst'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[ob das geht]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-19',
    titleGerman: 'Besuch aus der Heimat',
    title: 'زيارة من الوطن',
    situation: Phrase(
      'Ihre Cousine Yasmin besucht Sie für eine Woche. Schreiben Sie Ihrer deutschen Freundin Greta.',
      'تزورك ابنة عمّك [[Yasmin]] لأسبوع. اكتب إلى صديقتك الألمانية [[Greta]].',
    ),
    points: [
      Phrase('Stellen Sie Ihre Cousine vor.', 'عرّف بابنة عمّك.'),
      Phrase(
        'Schreiben Sie, was Sie zusammen machen wollen.',
        'اكتب ماذا تريدان أن تفعلا معاً.',
      ),
      Phrase('Fragen Sie Greta nach einem Tipp.', 'اطلب من صديقتك نصيحة.'),
    ],
    model: [
      'Liebe Greta,',
      'nächste Woche kommt meine Cousine Yasmin aus Sousse zu mir.',
      'Sie ist zwanzig, sehr lustig und spricht ein bisschen Deutsch.',
      'Wir wollen den Hafen und den Zoo sehen.',
      'Hast du noch einen Tipp für uns?',
      'Liebe Grüße\nArij',
    ],
    modelTranslation: 'عزيزتي غريتا، ستأتي إليّ الأسبوع القادم ابنة عمّي ياسمين من سوسة. عمرها عشرون سنة ومرحة جداً وتتكلّم قليلاً من الألمانية. نريد أن نرى الميناء وحديقة الحيوان. هل عندك نصيحة أخرى لنا؟ مع محبّتي، أريج',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Meine Tante kommt aus der Schweiz.',
        distractors: [
          'Meine Tante kommt aus Schweiz.',
          'Meine Tante kommt von die Schweiz.',
          'Meine Tante aus der Schweiz kommt.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[aus der Schweiz]].',
      ),
    ],
    message: 'Lieber Moritz,\nmein Bruder ist ___ Montag bei mir. Er hat mir Datteln ___. Willst du ___ probieren?\nDein Chokri',
    gaps: [
      WritingGap(
        answer: 'seit',
        distractors: ['vor', 'in'],
        explanation:
            'بعد [[seit]] يأتي [[Dativ]]، والفعل في المضارع: [[seit Montag]].',
      ),
      WritingGap(
        answer: 'mitgebracht',
        distractors: ['mitbringen', 'mitbringt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … mitgebracht]].',
      ),
      WritingGap(
        answer: 'sie',
        distractors: ['ihnen', 'er'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[sie probieren]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-20',
    titleGerman: 'Der Internetanschluss',
    title: 'خطّ الإنترنت',
    situation: Phrase(
      'Seit drei Tagen funktioniert Ihr Internet nicht. Schreiben Sie an die Firma „Blitznetz“.',
      'لا يعمل الإنترنت عندك منذ ثلاثة أيام. اكتب إلى شركة [[Blitznetz]].',
    ),
    points: [
      Phrase('Beschreiben Sie das Problem.', 'صف المشكلة.'),
      Phrase(
        'Schreiben Sie, warum das Internet wichtig für Sie ist.',
        'اكتب لماذا الإنترنت مهمّ لك.',
      ),
      Phrase('Bitten Sie um einen schnellen Termin.', 'اطلب موعداً سريعاً.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'seit Montag habe ich zu Hause kein Internet.',
      'Ich arbeite aber am Computer und brauche es jeden Tag.',
      'Können Sie bitte schnell einen Techniker schicken?',
      'Mit freundlichen Grüßen\nFaten Jlassi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، ليس عندي إنترنت في البيت منذ يوم الاثنين. لكنني أعمل على الحاسوب وأحتاج إليه كل يوم. هل يمكنكم أن ترسلوا فنّياً بسرعة من فضلكم؟ مع أطيب التحيات، فاتن الجلاصي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Seit einer Woche ist der Fernseher kaputt.',
        distractors: [
          'Seit eine Woche ist der Fernseher kaputt.',
          'Seit einer Woche der Fernseher ist kaputt.',
          'Vor einer Woche ist der Fernseher kaputt.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[seit]] يأتي [[Dativ]]، والفعل في المضارع: [[seit einer Woche]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nmeine Rechnung ist falsch. Ich habe nur 20 Euro ___, aber auf der Rechnung ___ 45 Euro. Bitte prüfen Sie ___.\nMit freundlichen Grüßen\nTahar Romdhane',
    gaps: [
      WritingGap(
        answer: 'bezahlt',
        distractors: ['bezahlen', 'gebezahlt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … bezahlt]].',
      ),
      WritingGap(
        answer: 'stehen',
        distractors: ['liegen', 'stellen'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[auf der Rechnung stehen 45 Euro]].',
      ),
      WritingGap(
        answer: 'das',
        distractors: ['dass', 'der'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[Bitte prüfen Sie das]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-21',
    titleGerman: 'Nach der Reise',
    title: 'بعد الرحلة',
    situation: Phrase(
      'Sie waren eine Woche bei Familie Brandt in Bremen. Jetzt sind Sie wieder zu Hause. Schreiben Sie eine E-Mail.',
      'كنت أسبوعاً عند عائلة [[Brandt]] في بريمن. عدت الآن إلى البيت. اكتب بريداً إلكترونياً.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكرهم.'),
      Phrase(
        'Schreiben Sie, was Ihnen am besten gefallen hat.',
        'اكتب ما الذي أعجبك أكثر.',
      ),
      Phrase('Laden Sie die Familie ein.', 'ادعُ العائلة.'),
    ],
    model: [
      'Liebe Familie Brandt,',
      'ich bin gut angekommen und möchte Ihnen herzlich danken.',
      'Der Ausflug auf die Insel hat mir am besten gefallen.',
      'Kommen Sie doch im Frühling nach Tunis! Ich zeige Ihnen gern die Altstadt.',
      'Herzliche Grüße\nAmira',
    ],
    modelTranslation: 'عزيزتي عائلة برانت، وصلت بخير وأودّ أن أشكركم من القلب. أكثر ما أعجبني الرحلة إلى الجزيرة. تعالوا إلى تونس في الربيع! يسرّني أن أريكم المدينة العتيقة. مع أحرّ التحيات، أميرة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das Essen hat mir am besten geschmeckt.',
        distractors: [
          'Das Essen hat mir am beste geschmeckt.',
          'Das Essen hat mir besten geschmeckt.',
          'Das Essen hat mir am gutesten geschmeckt.',
        ],
        optionsAreGerman: true,
        explanation: 'التفضيل: [[am]] ثم الصفة مع [[-sten]]: [[am besten]].',
      ),
    ],
    message: 'Liebe Frau Winkler,\ndie Woche bei Ihnen ___ sehr schön. Ich habe viele nette Leute ___. Mein Deutsch ist jetzt auch ___ geworden.\nIhre Ghada',
    gaps: [
      WritingGap(
        answer: 'war',
        distractors: ['waren', 'hatte'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[die Woche war schön]].',
      ),
      WritingGap(
        answer: 'kennengelernt',
        distractors: ['kennenlernen', 'kennenlerne'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … kennengelernt]].',
      ),
      WritingGap(
        answer: 'besser',
        distractors: ['am besten', 'besten'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[besser geworden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-22',
    titleGerman: 'Deutsch im Betrieb',
    title: 'الألمانية في الشركة',
    situation: Phrase(
      'Ihre Firma bietet einen Deutschkurs an. Schreiben Sie an Frau Vogt vom Personalbüro.',
      'تقدّم شركتك دورة ألمانية. اكتب إلى السيدة [[Vogt]] من قسم الموظّفين.',
    ),
    points: [
      Phrase('Sagen Sie, dass Sie mitmachen möchten.', 'قل إنك تريد المشاركة.'),
      Phrase(
        'Schreiben Sie, was Sie besser lernen wollen.',
        'اكتب ماذا تريد أن تتعلّم أفضل.',
      ),
      Phrase(
        'Fragen Sie, wann der Kurs stattfindet.',
        'اسأل متى تُقام الدورة.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Vogt,',
      'ich möchte mich für den Deutschkurs anmelden.',
      'Mit Kunden kann ich gut sprechen, aber das Schreiben ist noch schwer für mich.',
      'Findet der Kurs während der Arbeitszeit oder am Abend statt?',
      'Freundliche Grüße\nOussama Ferjani',
    ],
    modelTranslation: 'السيدة المحترمة فوغت، أريد أن أسجّل في دورة الألمانية. أستطيع أن أتكلّم جيّداً مع الزبائن، لكن الكتابة ما زالت صعبة عليّ. هل تُقام الدورة أثناء وقت العمل أم مساءً؟ مع تحياتي، أسامة الفرجاني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich melde mich für den Kurs an.',
        distractors: [
          'Ich melde mir für den Kurs an.',
          'Ich anmelde mich für den Kurs.',
          'Ich melde für den Kurs mich an.',
        ],
        optionsAreGerman: true,
        explanation:
            'ضمير الفعل الانعكاسي يوافق الفاعل: [[ich melde mich … an]].',
      ),
    ],
    message: 'Sehr geehrte Frau Vogt,\nich habe schon einen Kurs ___. Ich verstehe jetzt viel, ___ ich spreche noch langsam. Gibt es ein Buch für ___ Kurs?\nFreundliche Grüße\nHatem Louati',
    gaps: [
      WritingGap(
        answer: 'besucht',
        distractors: ['besuchen', 'besuche'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … besucht]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['weil', 'wenn'],
        explanation: 'أداة الربط توافق المعنى: [[weil]] و[[denn]] للسبب، و[[deshalb]] للنتيجة، و[[aber]] للتعارض، و[[wenn]] للشرط: [[…, aber ich spreche noch langsam]].',
      ),
      WritingGap(
        answer: 'den',
        distractors: ['der', 'dem'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[für den Kurs]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-23',
    titleGerman: 'Zu Besuch im Krankenhaus',
    title: 'زيارة في المستشفى',
    situation: Phrase(
      'Ihr Kollege Anton hatte einen Unfall und liegt im Krankenhaus. Schreiben Sie ihm eine E-Mail.',
      'تعرّض زميلك [[Anton]] لحادث وهو في المستشفى. اكتب إليه بريداً إلكترونياً.',
    ),
    points: [
      Phrase('Fragen Sie, wie es ihm geht.', 'اسأل عن حاله.'),
      Phrase('Schreiben Sie, wann Sie ihn besuchen.', 'اكتب متى تزوره.'),
      Phrase('Fragen Sie, was er braucht.', 'اسأل ماذا يحتاج.'),
    ],
    model: [
      'Lieber Anton,',
      'wir haben von deinem Unfall gehört. Wie geht es dir heute?',
      'Tut das Bein noch weh?',
      'Am Donnerstag nach der Arbeit besuche ich dich.',
      'Brauchst du Bücher oder etwas Süßes?',
      'Gute Besserung\nMourad',
    ],
    modelTranslation: 'عزيزي أنتون، سمعنا بحادثك. كيف حالك اليوم؟ هل ما زالت ساقك تؤلمك؟ سأزورك يوم الخميس بعد العمل. هل تحتاج إلى كتب أو شيء حلو؟ مع تمنّياتي بالشفاء، مراد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mir tut der Kopf weh.',
        distractors: [
          'Mich tut der Kopf weh.',
          'Ich tue der Kopf weh.',
          'Mir tut weh der Kopf.',
        ],
        optionsAreGerman: true,
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Mir tut … weh]].',
      ),
    ],
    message: 'Liebe Sabine,\nich bin leider noch ___. Der Arzt hat mir Tabletten ___. Ich muss sie nach ___ Essen nehmen.\nDein Jamel',
    gaps: [
      WritingGap(
        answer: 'krank',
        distractors: ['kranke', 'kranken'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[ich bin krank]].',
      ),
      WritingGap(
        answer: 'verschrieben',
        distractors: ['verschreiben', 'verschreibt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … verschrieben]].',
      ),
      WritingGap(
        answer: 'dem',
        distractors: ['den', 'das'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[nach dem Essen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-24',
    titleGerman: 'Das Klassentreffen',
    title: 'لقاء زملاء الدراسة',
    situation: Phrase(
      'Ihre alte Klasse trifft sich nach zehn Jahren wieder. Schreiben Sie Ihrer Schulfreundin Marlene.',
      'يلتقي زملاء صفّك القديم بعد عشر سنوات. اكتب إلى صديقتك من المدرسة [[Marlene]].',
    ),
    points: [
      Phrase('Sagen Sie, ob Sie kommen.', 'قل إن كنت ستأتي.'),
      Phrase('Erzählen Sie von Ihrem Leben heute.', 'احكِ عن حياتك اليوم.'),
      Phrase('Fragen Sie nach der Übernachtung.', 'اسأل عن المبيت.'),
    ],
    model: [
      'Liebe Marlene,',
      'was für eine gute Idee! Natürlich komme ich zum Treffen.',
      'Ich bin jetzt Krankenpfleger und habe einen kleinen Sohn.',
      'Kennst du ein günstiges Hotel, oder kann ich bei dir schlafen?',
      'Bis bald\nAnis',
    ],
    modelTranslation: 'عزيزتي مارلينه، يا لها من فكرة جيّدة! سآتي إلى اللقاء طبعاً. أنا الآن ممرّض وعندي ابن صغير. هل تعرفين فندقاً رخيصاً، أم أستطيع أن أنام عندك؟ إلى اللقاء قريباً، أنيس',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Früher wollte ich Pilot werden.',
        distractors: [
          'Früher will ich Pilot werden.',
          'Früher ich wollte Pilot werden.',
          'Früher wollte ich Pilot geworden.',
        ],
        optionsAreGerman: true,
        explanation: 'في الماضي نستعمل صيغة الـ[[Präteritum]] للفعل المساعد: [[wollte … werden]].',
      ),
    ],
    message: 'Hallo Robert,\n___ du dich noch an mich? Wir ___ zusammen in der Schule. Ich möchte ___ gern wiedersehen!\nDeine Hayet',
    gaps: [
      WritingGap(
        answer: 'Erinnerst',
        distractors: ['Erinnern', 'Erinnert'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Erinnerst du dich …?]].',
      ),
      WritingGap(
        answer: 'waren',
        distractors: ['war', 'wart'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[wir waren in der Schule]].',
      ),
      WritingGap(
        answer: 'dich',
        distractors: ['dir', 'du'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[dich wiedersehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-25',
    titleGerman: 'Wohnung für ein Jahr',
    title: 'شقّة لسنة',
    situation: Phrase(
      'Sie suchen eine kleine Wohnung in Leipzig. Schreiben Sie dem Vermieter, Herrn Engel.',
      'تبحث عن شقّة صغيرة في لايبزيغ. اكتب إلى المؤجّر السيد [[Engel]].',
    ),
    points: [
      Phrase('Stellen Sie sich vor.', 'عرّف بنفسك.'),
      Phrase('Schreiben Sie, was Ihnen wichtig ist.', 'اكتب ما المهمّ عندك.'),
      Phrase(
        'Fragen Sie nach einem Besichtigungstermin.',
        'اسأل عن موعد لمعاينة الشقّة.',
      ),
    ],
    model: [
      'Sehr geehrter Herr Engel,',
      'ich bin Ingenieurin und arbeite ab September in Leipzig.',
      'Ich rauche nicht und habe keine Haustiere.',
      'Wichtig ist mir eine ruhige Lage.',
      'Wann kann ich die Wohnung ansehen?',
      'Mit freundlichen Grüßen\nRahma Ghorbel',
    ],
    modelTranslation: 'السيد المحترم إنغل، أنا مهندسة وسأعمل ابتداءً من سبتمبر في لايبزيغ. لا أدخّن وليس عندي حيوانات أليفة. المهمّ عندي موقع هادئ. متى أستطيع أن أرى الشقّة؟ مع أطيب التحيات، رحمة غربال',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Können Sie mir sagen, wie hoch die Miete ist?',
        distractors: [
          'Können Sie mir sagen, wie hoch ist die Miete?',
          'Können Sie mir sagen, wie ist hoch die Miete?',
          'Können Sie mir sagen, wie die Miete ist hoch?',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wie hoch die Miete ist]].',
      ),
    ],
    message: 'Sehr geehrte Frau Jansen,\nist die Wohnung noch ___? Wir sind eine Familie mit zwei ___. Wir brauchen eine Wohnung ___ einem Balkon.\nMit freundlichen Grüßen\nFamilie Saidi',
    gaps: [
      WritingGap(
        answer: 'frei',
        distractors: ['freie', 'freien'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Die Wohnung ist frei]].',
      ),
      WritingGap(
        answer: 'Kindern',
        distractors: ['Kinder', 'Kind'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[mit zwei Kindern]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['ohne', 'für'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit einem Balkon]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-26',
    titleGerman: 'Sport im Verein',
    title: 'الرياضة في النادي',
    situation: Phrase(
      'Sie möchten in einem Verein Volleyball spielen. Schreiben Sie dem Trainer, Herrn Busch.',
      'تريد أن تلعب الكرة الطائرة في نادٍ. اكتب إلى المدرّب السيد [[Busch]].',
    ),
    points: [
      Phrase('Schreiben Sie, wie gut Sie spielen.', 'اكتب كم تجيد اللعب.'),
      Phrase(
        'Fragen Sie, wann die Gruppe trainiert.',
        'اسأل متى تتدرّب المجموعة.',
      ),
      Phrase(
        'Fragen Sie, ob Sie einmal zusehen dürfen.',
        'اسأل إن كان يُسمح لك أن تحضر مرّة وتشاهد.',
      ),
    ],
    model: [
      'Sehr geehrter Herr Busch,',
      'ich habe früher in der Schule Volleyball gespielt, aber ich bin kein Profi.',
      'An welchen Tagen trainiert Ihre Gruppe?',
      'Darf ich nächste Woche einmal zusehen, bevor ich mich anmelde?',
      'Sportliche Grüße\nBilel Hajri',
    ],
    modelTranslation: 'السيد المحترم بوش، كنت ألعب الكرة الطائرة في المدرسة، لكنني لست محترفاً. في أيّ أيام تتدرّب مجموعتكم؟ هل يُسمح لي أن أشاهد مرّة الأسبوع القادم قبل أن أسجّل؟ تحيات رياضية، بلال الهاجري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Hier darf man nicht rauchen.',
        distractors: [
          'Hier darf man nicht raucht.',
          'Hier dürfen man nicht rauchen.',
          'Hier man darf nicht rauchen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf … rauchen]].',
      ),
    ],
    message: 'Lieber Herr Busch,\ndas Training gestern hat mir Spaß ___. Leider habe ich meine Schuhe in der Halle ___. Können Sie sie bitte bis Dienstag ___?\nIhre Nour',
    gaps: [
      WritingGap(
        answer: 'gemacht',
        distractors: ['machen', 'macht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … Spaß gemacht]].',
      ),
      WritingGap(
        answer: 'gelassen',
        distractors: ['lassen', 'lässt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … gelassen]].',
      ),
      WritingGap(
        answer: 'behalten',
        distractors: ['behält', 'behielt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Können Sie … behalten?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-27',
    titleGerman: 'Ein Kuchen für das Schulfest',
    title: 'كعكة لحفل المدرسة',
    situation: Phrase(
      'In der Schule Ihres Sohnes gibt es ein Sommerfest. Schreiben Sie Frau Albrecht vom Elternrat.',
      'في مدرسة ابنك حفل صيفي. اكتب إلى السيدة [[Albrecht]] من مجلس الأولياء.',
    ),
    points: [
      Phrase('Sagen Sie, was Sie mitbringen.', 'قل ماذا تُحضر.'),
      Phrase(
        'Schreiben Sie, wann Sie helfen können.',
        'اكتب متى تستطيع أن تساعد.',
      ),
      Phrase('Stellen Sie eine Frage zum Fest.', 'اطرح سؤالاً عن الحفل.'),
    ],
    model: [
      'Liebe Frau Albrecht,',
      'für das Sommerfest backe ich zwei Kuchen, einen mit Äpfeln und einen ohne Nüsse.',
      'Ich kann auch ab 13 Uhr beim Aufbauen helfen.',
      'Was machen wir, wenn es regnet?',
      'Viele Grüße\nDorra Cherif',
    ],
    modelTranslation: 'عزيزتي السيدة ألبرشت، سأخبز للحفل الصيفي كعكتين، واحدة بالتفّاح وواحدة بلا مكسّرات. يمكنني أيضاً أن أساعد في التحضير ابتداءً من الواحدة. ماذا نفعل إذا أمطرت؟ مع تحياتي، درّة الشريف',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wenn es regnet, feiern wir drinnen.',
        distractors: [
          'Wenn es regnet, wir feiern drinnen.',
          'Wenn regnet es, feiern wir drinnen.',
          'Wenn es regnet, feiern drinnen wir.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[Wenn es regnet, …]].',
      ),
    ],
    message: 'Liebe Eltern,\nam Freitag ___ unser Schulfest statt. Wir brauchen noch Hilfe, ___ viele Gäste kommen. Bitte schreiben Sie ___ bis Mittwoch.\nDer Elternrat',
    gaps: [
      WritingGap(
        answer: 'findet',
        distractors: ['finden', 'findest'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[findet … statt]].',
      ),
      WritingGap(
        answer: 'weil',
        distractors: ['deshalb', 'aber'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil viele Gäste kommen]].',
      ),
      WritingGap(
        answer: 'uns',
        distractors: ['wir', 'unser'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Schreiben Sie uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-28',
    titleGerman: 'Mein neues Hobby',
    title: 'هوايتي الجديدة',
    situation: Phrase(
      'Sie haben ein neues Hobby. Schreiben Sie Ihrem Brieffreund Klaus eine E-Mail.',
      'عندك هواية جديدة. اكتب بريداً إلكترونياً إلى صديق المراسلة [[Klaus]].',
    ),
    points: [
      Phrase('Erzählen Sie, was Sie machen.', 'احكِ ماذا تفعل.'),
      Phrase('Schreiben Sie, warum es Ihnen gefällt.', 'اكتب لماذا يعجبك ذلك.'),
      Phrase('Fragen Sie nach seinen Hobbys.', 'اسأل عن هواياته.'),
    ],
    model: [
      'Lieber Klaus,',
      'seit einem Monat lerne ich Gitarre.',
      'Ich übe jeden Abend eine halbe Stunde, weil ich mich dabei gut erholen kann.',
      'Meine Nachbarn sind leider nicht so begeistert!',
      'Und was machst du in deiner Freizeit?',
      'Viele Grüße\nYassine',
    ],
    modelTranslation: 'عزيزي كلاوس، أتعلّم العزف على الغيتار منذ شهر. أتمرّن كل مساء نصف ساعة لأنني أستريح بذلك جيّداً. جيراني للأسف ليسوا متحمّسين كثيراً! وأنت، ماذا تفعل في وقت فراغك؟ مع تحياتي، ياسين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich erhole mich am Wochenende.',
        distractors: [
          'Ich erhole mir am Wochenende.',
          'Ich erhole am Wochenende.',
          'Ich mich erhole am Wochenende.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الفعل الانعكاسي يوافق الفاعل: [[ich erhole mich]].',
      ),
    ],
    message: 'Liebe Hannelore,\nich fotografiere gern Tiere und ___. Am Sonntag war ich im Wald und habe ein Reh ___. Ich schicke ___ das Foto.\nDein Skander',
    gaps: [
      WritingGap(
        answer: 'Blumen',
        distractors: ['Blume', 'Baum'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[Tiere und Blumen]].',
      ),
      WritingGap(
        answer: 'gesehen',
        distractors: ['sehen', 'gesieht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … gesehen]].',
      ),
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich schicke dir das Foto]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-29',
    titleGerman: 'Eine Bitte an die Bibliothek',
    title: 'طلب إلى المكتبة',
    situation: Phrase(
      'Sie können Ihre Bücher nicht pünktlich zurückbringen. Schreiben Sie an die Bibliothek, Frau Stein.',
      'لا تستطيع أن تعيد كتبك في الوقت المحدّد. اكتب إلى المكتبة، السيدة [[Stein]].',
    ),
    points: [
      Phrase('Erklären Sie, warum es nicht geht.', 'اشرح لماذا لا يمكن ذلك.'),
      Phrase('Bitten Sie um mehr Zeit.', 'اطلب مزيداً من الوقت.'),
      Phrase(
        'Fragen Sie, ob Sie etwas bezahlen müssen.',
        'اسأل إن كان يجب أن تدفع شيئاً.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Stein,',
      'morgen muss ich drei Bücher zurückgeben, aber ich bin noch auf einer Dienstreise.',
      'Darf ich sie eine Woche länger behalten?',
      'Und muss ich dafür etwas bezahlen?',
      'Mit freundlichen Grüßen\nKamel Dhaouadi',
    ],
    modelTranslation: 'السيدة المحترمة شتاين، يجب أن أعيد غداً ثلاثة كتب، لكنني ما زلت في رحلة عمل. هل يُسمح لي أن أحتفظ بها أسبوعاً إضافياً؟ وهل يجب أن أدفع شيئاً مقابل ذلك؟ مع أطيب التحيات، كمال الذوادي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich muss das Buch morgen zurückgeben.',
        distractors: [
          'Ich muss das Buch morgen gebe zurück.',
          'Ich muss zurückgeben das Buch morgen.',
          'Ich musst das Buch morgen zurückgeben.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss … zurückgeben]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nich habe meinen Ausweis für die Bibliothek ___. Was kostet ___ neuer? Kann ich ihn ___ Internet bestellen?\nMit freundlichen Grüßen\nLeila Boughanmi',
    gaps: [
      WritingGap(
        answer: 'verloren',
        distractors: ['verlieren', 'verliert'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … verloren]].',
      ),
      WritingGap(
        answer: 'ein',
        distractors: ['eine', 'einen'],
        explanation:
            'الفاعل في [[Nominativ]]: [[Was kostet ein neuer Ausweis?]].',
      ),
      WritingGap(
        answer: 'im',
        distractors: ['am', 'um'],
        explanation: '[[in + dem = im]] مع المكان: [[im Internet]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-30',
    titleGerman: 'Kochen für Freunde',
    title: 'الطبخ للأصدقاء',
    situation: Phrase(
      'Sie möchten Ihren Freunden Vera und Stefan tunesisches Essen kochen. Schreiben Sie ihnen.',
      'تريد أن تطبخ لصديقيك [[Vera]] و[[Stefan]] طعاماً تونسياً. اكتب إليهما.',
    ),
    points: [
      Phrase('Laden Sie die beiden ein.', 'ادعُهما.'),
      Phrase('Beschreiben Sie das Essen.', 'صف الطعام.'),
      Phrase(
        'Fragen Sie, was die beiden nicht mögen.',
        'اسأل عمّا لا يحبّانه.',
      ),
    ],
    model: [
      'Liebe Vera, lieber Stefan,',
      'habt ihr am Samstagabend Zeit? Ich möchte für euch Couscous mit Fisch kochen.',
      'Das ist ziemlich scharf, aber sehr lecker!',
      'Gibt es etwas, was ihr nicht mögt?',
      'Bis Samstag\nEure Imen',
    ],
    modelTranslation: 'عزيزتي فيرا، عزيزي شتيفان، هل عندكما وقت مساء السبت؟ أريد أن أطبخ لكما الكسكسي بالسمك. هو حارّ إلى حدّ ما، لكنه لذيذ جداً! هل يوجد شيء لا تحبّانه؟ إلى يوم السبت، إيمان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich koche heute für euch.',
        distractors: [
          'Ich koche heute für ihr.',
          'Ich koche heute für euer.',
          'Ich heute koche für euch.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für euch]].',
      ),
    ],
    message: 'Liebe Imen,\ndanke für die Einladung, wir ___ gern! Ich esse leider keine ___, sonst mag ich alles. Sollen wir einen ___ mitbringen?\nVera und Stefan',
    gaps: [
      WritingGap(
        answer: 'kommen',
        distractors: ['kommt', 'komme'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir kommen]].',
      ),
      WritingGap(
        answer: 'Zwiebeln',
        distractors: ['Zwiebel', 'Salat'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[keine Zwiebeln]].',
      ),
      WritingGap(
        answer: 'Nachtisch',
        distractors: ['Suppe', 'Brot'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Nachtisch mitbringen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-31',
    titleGerman: 'Fehler in der Rechnung',
    title: 'خطأ في الفاتورة',
    situation: Phrase(
      'Sie waren im Hotel „Seeblick“. In der Rechnung ist ein Fehler. Schreiben Sie an das Hotel.',
      'كنت في فندق [[Seeblick]]. في الفاتورة خطأ. اكتب إلى الفندق.',
    ),
    points: [
      Phrase('Sagen Sie, wann Sie im Hotel waren.', 'قل متى كنت في الفندق.'),
      Phrase('Erklären Sie den Fehler.', 'اشرح الخطأ.'),
      Phrase(
        'Schreiben Sie, was das Hotel machen soll.',
        'اكتب ماذا يجب أن يفعل الفندق.',
      ),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'vom 2. bis 4. August war ich Gast in Ihrem Hotel.',
      'Auf der Rechnung stehen drei Nächte, aber ich bin nur zwei geblieben.',
      'Bitte schicken Sie mir eine neue Rechnung.',
      'Mit freundlichen Grüßen\nMounir Zghal',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، كنت ضيفاً في فندقكم من 2 إلى 4 أغسطس. في الفاتورة ثلاث ليالٍ، لكنني بقيت ليلتين فقط. أرجو أن ترسلوا إليّ فاتورة جديدة. مع أطيب التحيات، منير الزغل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir sind drei Tage geblieben.',
        distractors: [
          'Wir haben drei Tage geblieben.',
          'Wir sind drei Tage gebleibt.',
          'Wir sind geblieben drei Tage.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[wir sind … geblieben]].',
      ),
    ],
    message: 'Sehr geehrter Herr Zghal,\nder Fehler ___ uns sehr leid. Die neue Rechnung finden Sie ___ Anhang. Wir ___ uns auf Ihren nächsten Besuch.\nHotel Seeblick',
    gaps: [
      WritingGap(
        answer: 'tut',
        distractors: ['tun', 'tust'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Fehler tut uns leid]].',
      ),
      WritingGap(
        answer: 'im',
        distractors: ['am', 'ins'],
        explanation: '[[in + dem = im]] مع المكان: [[im Anhang]].',
      ),
      WritingGap(
        answer: 'freuen',
        distractors: ['freut', 'freue'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir freuen uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-32',
    titleGerman: 'Eine Reise planen',
    title: 'التخطيط لرحلة',
    situation: Phrase(
      'Sie möchten mit Ihrer Freundin Nora im Herbst verreisen. Schreiben Sie ihr eine E-Mail.',
      'تريد أن تسافر في الخريف مع صديقتك [[Nora]]. اكتب إليها بريداً إلكترونياً.',
    ),
    points: [
      Phrase('Schlagen Sie ein Ziel vor.', 'اقترح وجهة.'),
      Phrase(
        'Erklären Sie, warum es Ihnen dort gefällt.',
        'اشرح لماذا يعجبك المكان.',
      ),
      Phrase('Schreiben Sie etwas über das Geld.', 'اكتب شيئاً عن المال.'),
    ],
    model: [
      'Liebe Nora,',
      'wollen wir im Oktober zusammen nach Salzburg fahren?',
      'Dort gibt es Berge, Musik und viele gemütliche Cafés.',
      'Wenn wir jetzt buchen, ist die Zugfahrt billiger.',
      'Ich habe ungefähr 300 Euro. Und du?',
      'Liebe Grüße\nMaha',
    ],
    modelTranslation: 'عزيزتي نورا، هل نسافر معاً في أكتوبر إلى سالزبورغ؟ توجد هناك جبال وموسيقى ومقاهٍ كثيرة مريحة. إذا حجزنا الآن تكون رحلة القطار أرخص. عندي نحو 300 يورو. وأنت؟ مع محبّتي، مها',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Im Herbst fahren wir in die Berge.',
        distractors: [
          'Im Herbst wir fahren in die Berge.',
          'Im Herbst fahren wir in den Bergen.',
          'Im Herbst fahren wir nach die Berge.',
        ],
        optionsAreGerman: true,
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[in die Berge fahren]].',
      ),
    ],
    message: 'Liebe Maha,\ndas ist eine ___ Idee! Ich war noch nie ___ Österreich. Leider habe ich nur eine Woche ___.\nDeine Nora',
    gaps: [
      WritingGap(
        answer: 'tolle',
        distractors: ['toller', 'tolles'],
        explanation: 'بعد [[eine / die]] تنتهي الصفة في المفرد بـ[[-e]]: [[eine tolle Idee]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['nach', 'auf'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[in Österreich]].',
      ),
      WritingGap(
        answer: 'Urlaub',
        distractors: ['Arbeit', 'Feiertag'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[eine Woche Urlaub]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-33',
    titleGerman: 'Danke an die Ärztin',
    title: 'شكراً للطبيبة',
    situation: Phrase(
      'Sie waren lange krank. Jetzt geht es Ihnen wieder gut. Schreiben Sie Ihrer Ärztin, Frau Doktor Mai.',
      'كنت مريضاً مدّة طويلة. أنت الآن بخير. اكتب إلى طبيبتك الدكتورة [[Mai]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكرها.'),
      Phrase(
        'Schreiben Sie, was Sie jetzt wieder machen können.',
        'اكتب ماذا تستطيع أن تفعل الآن من جديد.',
      ),
      Phrase('Fragen Sie nach einem Kontrolltermin.', 'اسأل عن موعد للمراقبة.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Mai,',
      'ich möchte mich ganz herzlich für Ihre Hilfe bedanken.',
      'Ich kann endlich wieder arbeiten und sogar Rad fahren.',
      'Wann soll ich zur nächsten Kontrolle kommen?',
      'Mit freundlichen Grüßen\nRidha Belaid',
    ],
    modelTranslation: 'السيدة المحترمة الدكتورة ماي، أودّ أن أشكرك من القلب على مساعدتك. أستطيع أخيراً أن أعمل من جديد وحتى أن أركب الدرّاجة. متى يجب أن آتي إلى المراقبة القادمة؟ مع أطيب التحيات، رضا بلعيد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich bedanke mich für Ihre Hilfe.',
        distractors: [
          'Ich bedanke mir für Ihre Hilfe.',
          'Ich bedanke mich auf Ihre Hilfe.',
          'Ich bedanke für Ihre Hilfe.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich bedanken für]].',
      ),
    ],
    message: 'Guten Tag Herr Doktor Busse,\nich ___ die Tabletten seit einer Woche. Mein Rücken ___ nicht mehr weh. ___ ich weiter Sport machen?\nMit freundlichen Grüßen\nWided Amri',
    gaps: [
      WritingGap(
        answer: 'nehme',
        distractors: ['nehmen', 'nimmt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich nehme]].',
      ),
      WritingGap(
        answer: 'tut',
        distractors: ['tun', 'macht'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Rücken tut weh]].',
      ),
      WritingGap(
        answer: 'Darf',
        distractors: ['Dürfen', 'Darfst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Darf ich …?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-34',
    titleGerman: 'Hilfe beim Lernen',
    title: 'المساعدة في الدراسة',
    situation: Phrase(
      'Sie suchen jemanden, der mit Ihnen Deutsch spricht. Schreiben Sie an die Studentin Katrin.',
      'تبحث عن شخص يتكلّم معك الألمانية. اكتب إلى الطالبة [[Katrin]].',
    ),
    points: [
      Phrase(
        'Schreiben Sie, warum Sie Hilfe brauchen.',
        'اكتب لماذا تحتاج إلى المساعدة.',
      ),
      Phrase(
        'Sagen Sie, was Sie Katrin dafür anbieten.',
        'قل ماذا تعرض عليها مقابل ذلك.',
      ),
      Phrase('Schlagen Sie einen Ort vor.', 'اقترح مكاناً.'),
    ],
    model: [
      'Hallo Katrin,',
      'ich habe im Mai die A2-Prüfung und muss mehr sprechen.',
      'Wenn du mir hilfst, bringe ich dir Arabisch oder Französisch bei.',
      'Wir könnten uns im Café an der Universität treffen.',
      'Viele Grüße\nGhassen',
    ],
    modelTranslation: 'مرحباً كاترين، عندي امتحان المستوى الثاني في مايو ويجب أن أتكلّم أكثر. إذا ساعدتني أعلّمك العربية أو الفرنسية. يمكننا أن نلتقي في المقهى قرب الجامعة. مع تحياتي، غسان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wenn du Zeit hast, treffen wir uns.',
        distractors: [
          'Wenn du hast Zeit, treffen wir uns.',
          'Wenn du Zeit hast, wir treffen uns.',
          'Wenn hast du Zeit, treffen wir uns.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn du Zeit hast]].',
      ),
    ],
    message: 'Hallo Ghassen,\nich helfe ___ gern! Ich will schon lange Arabisch ___. Wir können uns ___ Dienstag im Café treffen.\nKatrin',
    gaps: [
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich helfe dir]].',
      ),
      WritingGap(
        answer: 'lernen',
        distractors: ['lerne', 'gelernt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Ich will … lernen]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Dienstag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a2-2-35',
    titleGerman: 'Der verlorene Schlüssel',
    title: 'المفتاح الضائع',
    situation: Phrase(
      'Sie haben den Schlüssel für die Haustür verloren. Schreiben Sie Ihrer Vermieterin, Frau Lang.',
      'أضعت مفتاح باب المبنى. اكتب إلى المؤجّرة السيدة [[Lang]].',
    ),
    points: [
      Phrase('Schreiben Sie, was passiert ist.', 'اكتب ماذا حدث.'),
      Phrase('Sagen Sie, wo Sie schon gesucht haben.', 'قل أين بحثت حتى الآن.'),
      Phrase('Fragen Sie nach einem neuen Schlüssel.', 'اسأل عن مفتاح جديد.'),
    ],
    model: [
      'Sehr geehrte Frau Lang,',
      'gestern habe ich leider meinen Haustürschlüssel verloren.',
      'Ich habe schon im Auto und im Büro gesucht, aber er ist nicht da.',
      'Kann ich einen neuen bekommen?',
      'Natürlich bezahle ich ihn.',
      'Mit freundlichen Grüßen\nSouad Hamrouni',
    ],
    modelTranslation: 'السيدة المحترمة لانغ، أضعت أمس للأسف مفتاح باب المبنى. بحثت في السيارة وفي المكتب، لكنه ليس هناك. هل يمكنني أن أحصل على مفتاح جديد؟ سأدفع ثمنه طبعاً. مع أطيب التحيات، سعاد الحمروني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe überall gesucht.',
        distractors: [
          'Ich bin überall gesucht.',
          'Ich habe überall gesuchen.',
          'Ich habe gesucht überall.',
        ],
        optionsAreGerman: true,
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[ich habe … gesucht]].',
      ),
    ],
    message: 'Liebe Frau Hamrouni,\nich habe Ihren Schlüssel ___! Er lag ___ dem Briefkasten. Sie können ihn heute bei ___ abholen.\nIhre Frau Lang',
    gaps: [
      WritingGap(
        answer: 'gefunden',
        distractors: ['finden', 'gefindet'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[Ich habe … gefunden]].',
      ),
      WritingGap(
        answer: 'unter',
        distractors: ['durch', 'gegen'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[unter dem Briefkasten]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei mir]].',
      ),
    ],
  ),
];

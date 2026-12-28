import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية رسائل A1: مع الثلاث الأوائل، وحدة لكل نهار من الـ56.
const schreibenA1Part2Daily = [
  WritingUnit(
    id: 'schreiben-a1-2-04',
    titleGerman: 'Nicht zur Arbeit',
    title: 'لن آتي إلى العمل',
    situation: Phrase(
      'Sie sind krank und können heute nicht arbeiten. Schreiben Sie an Ihre Chefin, Frau Reuter.',
      'أنت مريض ولا تستطيع أن تعمل اليوم. اكتب إلى مديرتك السيدة [[Reuter]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wie lange bleiben Sie zu Hause?', 'كم تبقى في البيت؟'),
      Phrase('Wann rufen Sie an?', 'متى تتّصل؟'),
    ],
    model: [
      'Liebe Frau Reuter,',
      'leider kann ich heute nicht arbeiten, denn ich habe Fieber.',
      'Der Arzt sagt: Ich muss drei Tage zu Hause bleiben.',
      'Ich rufe Sie morgen früh an.',
      'Viele Grüße\nKarim Haddad',
    ],
    modelTranslation: 'عزيزتي السيدة رويتر، للأسف لا أستطيع أن أعمل اليوم لأن عندي حمّى. يقول الطبيب إنّ عليّ أن أبقى ثلاثة أيام في البيت. سأتّصل بك غداً صباحاً. مع تحياتي، كريم حداد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Liebe Frau Reuter,',
        distractors: [
          'Lieber Frau Reuter,',
          'Liebe Reuter,',
          'Liebe Frau Chefin,',
        ],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Lieber Herr Vogel,\nmein Sohn ist krank und ich ___ zu Hause bleiben. Ich komme ___ Mittwoch wieder. Kann ich heute zu Hause ___?\nViele Grüße\nMona',
    gaps: [
      WritingGap(
        answer: 'muss',
        distractors: ['musst', 'müssen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich muss]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['um', 'im'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Mittwoch]].',
      ),
      WritingGap(
        answer: 'arbeiten',
        distractors: ['arbeite', 'gearbeitet'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Kann ich … arbeiten?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-05',
    titleGerman: 'Wir treffen uns später',
    title: 'نلتقي لاحقاً',
    situation: Phrase(
      'Sie treffen heute Ihre Freundin Jana, aber Sie müssen länger arbeiten. Schreiben Sie Jana.',
      'عندك موعد اليوم مع صديقتك [[Jana]]، لكن عليك أن تعمل أطول. اكتب إليها.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Neue Uhrzeit?', 'ما الوقت الجديد؟'),
      Phrase('Wo treffen Sie sich?', 'أين تلتقيان؟'),
    ],
    model: [
      'Liebe Jana,',
      'ich muss heute länger arbeiten und kann nicht um fünf Uhr kommen.',
      'Hast du auch um sieben Uhr Zeit?',
      'Wir können uns im Café am Markt treffen.',
      'Schreib mir bitte!',
      'Liebe Grüße\nSelim',
    ],
    modelTranslation: 'عزيزتي يانا، عليّ أن أعمل اليوم أطول ولا أستطيع أن آتي في الخامسة. هل لديك وقت في السابعة أيضاً؟ يمكننا أن نلتقي في المقهى عند السوق. اكتبي إليّ من فضلك! مع محبّتي، سليم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich kann heute nicht kommen.',
        distractors: [
          'Ich kann nicht kommen heute.',
          'Ich heute kann nicht kommen.',
          'Ich kann heute kommen nicht.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … kommen]].',
      ),
    ],
    message: 'Lieber Jonas,\nmein Bus kommt nicht. Ich bin erst ___ halb vier da. ___ du bitte warten? Wir trinken dann zusammen ___ Kaffee.\nBis gleich\nLeila',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um halb vier]].',
      ),
      WritingGap(
        answer: 'Kannst',
        distractors: ['Kann', 'Könnt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[du kannst]].',
      ),
      WritingGap(
        answer: 'einen',
        distractors: ['ein', 'eine'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Kaffee]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-06',
    titleGerman: 'Hotel in Dresden',
    title: 'فندق في دريسدن',
    situation: Phrase(
      'Sie möchten im August nach Dresden fahren. Schreiben Sie an die Touristeninformation.',
      'تريد أن تسافر في أغسطس إلى [[Dresden]]. اكتب إلى مكتب المعلومات السياحية.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase(
        'Bitten Sie um Informationen über die Stadt.',
        'اطلب معلومات عن المدينة.',
      ),
      Phrase('Bitten Sie um Hoteladressen.', 'اطلب عناوين فنادق.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich möchte im August vier Tage nach Dresden fahren.',
      'Können Sie mir bitte Informationen über die Stadt schicken?',
      'Ich brauche auch Adressen von billigen Hotels.',
      'Vielen Dank!',
      'Mit freundlichen Grüßen\nRim Toumi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أريد أن أسافر في أغسطس أربعة أيام إلى دريسدن. هل يمكنكم أن ترسلوا إليّ معلومات عن المدينة من فضلكم؟ أحتاج أيضاً إلى عناوين فنادق رخيصة. شكراً جزيلاً! مع أطيب التحيات، ريم التومي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Können Sie mir bitte einen Stadtplan schicken?',
        distractors: [
          'Schick mir einen Stadtplan!',
          'Kannst du mir einen Stadtplan schicken?',
          'Ich will den Stadtplan jetzt.',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[Können Sie mir bitte … schicken?]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nwir möchten im Mai ___ Weimar fahren. Gibt es dort ein Hotel ___ Garten? Wir sind vier ___.\nMit freundlichen Grüßen\nFamilie Saidi',
    gaps: [
      WritingGap(
        answer: 'nach',
        distractors: ['zu', 'in'],
        explanation:
            'مع المدن والبلدان بلا أداة نستعمل [[nach]]: [[nach Weimar]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['für', 'bei'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit Garten]].',
      ),
      WritingGap(
        answer: 'Personen',
        distractors: ['Person', 'Persone'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[vier Personen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-07',
    titleGerman: 'Danke für die Einladung',
    title: 'شكراً على الدعوة',
    situation: Phrase(
      'Ihr Freund Felix heiratet und lädt Sie ein. Sie können nicht kommen. Schreiben Sie ihm.',
      'صديقك [[Felix]] سيتزوّج ويدعوك. لا تستطيع أن تأتي. اكتب إليه.',
    ),
    points: [
      Phrase('Danken Sie für die Einladung.', 'اشكره على الدعوة.'),
      Phrase('Warum kommen Sie nicht?', 'لماذا لن تأتي؟'),
      Phrase('Was wünschen Sie Felix?', 'ماذا تتمنّى له؟'),
    ],
    model: [
      'Lieber Felix,',
      'vielen Dank für deine Einladung zur Hochzeit!',
      'Leider kann ich nicht kommen, denn ich bin im Juni in Marokko.',
      'Ich wünsche euch viel Glück und ein schönes Fest.',
      'Liebe Grüße\nYasmin',
    ],
    modelTranslation: 'عزيزي فيليكس، شكراً جزيلاً على دعوتك إلى حفل الزفاف! للأسف لا أستطيع أن آتي لأني في المغرب في يونيو. أتمنّى لكما حظّاً سعيداً وحفلاً جميلاً. مع محبّتي، ياسمين',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Lieber Felix,',
        distractors: ['Liebe Felix,', 'Sehr geehrter Felix,', 'Liebes Felix,'],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Liebe Sabine,\ndanke für ___ Einladung! Ich komme gern, ___ ich habe am Freitag frei. Meine Schwester ist hier. Kann sie auch ___?\nViele Grüße\nHatem',
    gaps: [
      WritingGap(
        answer: 'deine',
        distractors: ['dein', 'deinen'],
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für deine Einladung]].',
      ),
      WritingGap(
        answer: 'denn',
        distractors: ['oder', 'aber'],
        explanation: '[[denn]] تذكر السبب، والفعل بعدها في مكانه العادي: [[denn ich habe frei]].',
      ),
      WritingGap(
        answer: 'mitkommen',
        distractors: ['kommt mit', 'mitgekommen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Kann sie … mitkommen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-08',
    titleGerman: 'Die Heizung ist kaputt',
    title: 'التدفئة معطّلة',
    situation: Phrase(
      'In Ihrer Wohnung ist es kalt, die Heizung funktioniert nicht. Schreiben Sie an Ihren Vermieter, Herrn Lorenz.',
      'شقّتك باردة والتدفئة لا تعمل. اكتب إلى صاحب البيت السيد [[Lorenz]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Seit wann?', 'منذ متى؟'),
      Phrase('Wann sind Sie zu Hause?', 'متى تكون في البيت؟'),
    ],
    model: [
      'Sehr geehrter Herr Lorenz,',
      'meine Heizung ist seit gestern kaputt und die Wohnung ist sehr kalt.',
      'Können Sie bitte einen Handwerker schicken?',
      'Ich bin heute und morgen ab 16 Uhr zu Hause.',
      'Mit freundlichen Grüßen\nNabil Jaziri',
    ],
    modelTranslation: 'السيد لورنتس المحترم، التدفئة عندي معطّلة منذ أمس، والشقّة باردة جداً. هل يمكنك أن ترسل عامل صيانة من فضلك؟ أكون في البيت اليوم وغداً ابتداءً من الرابعة. مع أطيب التحيات، نبيل الجزيري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrter Herr Lorenz,',
        distractors: [
          'Sehr geehrte Herr Lorenz,',
          'Hallo Lorenz,',
          'Sehr geehrter Lorenz Herr,',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Sehr geehrte Frau Adler,\ndas Licht ___ Flur geht nicht. Es ist am Abend sehr dunkel. Wann ___ der Hausmeister? Ich habe leider ___ Lampe.\nMit freundlichen Grüßen\nInes Karoui',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['um', 'nach'],
        explanation: '[[in + dem = im]] مع المكان: [[im Flur]].',
      ),
      WritingGap(
        answer: 'kommt',
        distractors: ['komme', 'kommen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Hausmeister kommt]].',
      ),
      WritingGap(
        answer: 'keine',
        distractors: ['kein', 'nicht'],
        explanation:
            'ننفي الاسم بـ[[kein]] وتأخذ نهاية الأداة: [[keine Lampe]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-09',
    titleGerman: 'Mein Geburtstag',
    title: 'عيد ميلادي',
    situation: Phrase(
      'Sie werden dreißig und möchten feiern. Schreiben Sie an Ihre Freunde Eva und Tim.',
      'ستبلغ الثلاثين وتريد أن تحتفل. اكتب إلى صديقيك [[Eva]] و[[Tim]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Was gibt es zu essen?', 'ماذا يوجد للأكل؟'),
    ],
    model: [
      'Liebe Eva, lieber Tim,',
      'am Samstag werde ich dreißig und möchte mit euch feiern.',
      'Die Party beginnt um 18 Uhr bei mir im Garten.',
      'Es gibt Couscous, Salat und viel Kuchen.',
      'Könnt ihr kommen?',
      'Liebe Grüße\nMehdi',
    ],
    modelTranslation: 'عزيزتي إيفا، عزيزي تيم، سأبلغ الثلاثين يوم السبت وأريد أن أحتفل معكما. تبدأ الحفلة في السادسة مساءً عندي في الحديقة. هناك كسكسي وسلطة وكعك كثير. هل تستطيعان أن تأتيا؟ مع محبّتي، مهدي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Liebe Eva, lieber Tim,',
        distractors: [
          'Lieber Eva, liebe Tim,',
          'Liebe Eva und Tim lieber,',
          'Sehr geehrte Eva und Tim,',
        ],
        optionsAreGerman: true,
        explanation: 'كل اسم له تحيته: [[Liebe]] للمرأة و[[Lieber]] للرجل، والثانية بحرف صغير.',
      ),
    ],
    message: 'Hallo Marie,\nmein Geburtstag ist ___ April. Ich feiere mit ___ Familie im Restaurant. Hast du Lust? ___ bitte bis Montag!\nLiebe Grüße\nAya',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['am', 'um'],
        explanation: 'مع الشهور والفصول نستعمل [[im]]: [[im April]].',
      ),
      WritingGap(
        answer: 'meiner',
        distractors: ['meine', 'meinen'],
        explanation:
            'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit meiner Familie]].',
      ),
      WritingGap(
        answer: 'Antworte',
        distractors: ['Antwortest', 'Antworten'],
        explanation:
            'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Antworte bitte!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-10',
    titleGerman: 'Das Baby ist da',
    title: 'وُلد الطفل',
    situation: Phrase(
      'Ihre Kollegin Laura hat ein Baby bekommen. Schreiben Sie ihr.',
      'زميلتك [[Laura]] رُزقت بمولود. اكتب إليها.',
    ),
    points: [
      Phrase('Gratulieren Sie.', 'هنّئها.'),
      Phrase('Fragen Sie: Name?', 'اسأل عن الاسم.'),
      Phrase('Wann können Sie Laura besuchen?', 'متى يمكنك أن تزورها؟'),
    ],
    model: [
      'Liebe Laura,',
      'herzlichen Glückwunsch zu eurem Baby! Ich freue mich sehr für euch.',
      'Wie heißt das Kind und wie geht es dir?',
      'Ich möchte euch gern besuchen. Passt es am Sonntag um drei?',
      'Liebe Grüße\nSalma',
    ],
    modelTranslation: 'عزيزتي لورا، مبارك لكما المولود! أنا سعيدة جداً من أجلكما. ما اسم الطفل، وكيف حالك؟ أودّ أن أزوركما. هل يناسبكما يوم الأحد في الثالثة؟ مع محبّتي، سلمى',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Herzlichen Glückwunsch zum Baby!',
        distractors: [
          'Gute Besserung zum Baby!',
          'Guten Appetit zum Baby!',
          'Gute Reise zum Baby!',
        ],
        optionsAreGerman: true,
        explanation: 'التهنئة بـ[[Glückwunsch]]؛ أمّا [[Gute Besserung]] فللمريض، و[[Gute Reise]] للمسافر: [[Herzlichen Glückwunsch]].',
      ),
    ],
    message: 'Lieber Daniel,\ndu hast die Prüfung geschafft! Ich gratuliere ___! Das müssen wir feiern. Ich lade ___ zum Essen ein. ___ hast du Zeit?\nViele Grüße\nBilal',
    gaps: [
      WritingGap(
        answer: 'dir',
        distractors: ['dich', 'du'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich gratuliere dir.]].',
      ),
      WritingGap(
        answer: 'dich',
        distractors: ['dir', 'du'],
        explanation:
            'ضمير المفعول به في [[Akkusativ]]: [[Ich lade dich ein.]].',
      ),
      WritingGap(
        answer: 'Wann',
        distractors: ['Wo', 'Wer'],
        explanation: 'نسأل عن الوقت بـ[[wann]]: [[Wann hast du Zeit?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-11',
    titleGerman: 'Grüße aus dem Urlaub',
    title: 'تحيات من العطلة',
    situation: Phrase(
      'Sie machen Urlaub in Spanien. Schreiben Sie Ihrer Nachbarin, Frau Kruse, eine Postkarte.',
      'أنت في عطلة في إسبانيا. اكتب بطاقة بريدية إلى جارتك السيدة [[Kruse]].',
    ),
    points: [
      Phrase('Wie ist das Wetter?', 'كيف الطقس؟'),
      Phrase('Was machen Sie jeden Tag?', 'ماذا تفعل كل يوم؟'),
      Phrase('Wann kommen Sie zurück?', 'متى ترجع؟'),
    ],
    model: [
      'Liebe Frau Kruse,',
      'viele Grüße aus Spanien! Das Wetter ist toll, es sind 28 Grad.',
      'Wir schwimmen jeden Tag im Meer und essen viel Fisch.',
      'Am 20. Juli kommen wir zurück.',
      'Bis bald\nIhre Familie Mansouri',
    ],
    modelTranslation: 'عزيزتي السيدة كروزه، تحيات كثيرة من إسبانيا! الطقس رائع، والحرارة 28 درجة. نسبح كل يوم في البحر ونأكل سمكاً كثيراً. نرجع في 20 يوليو. إلى اللقاء قريباً، عائلة المنصوري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Morgen fahren wir ans Meer.',
        distractors: [
          'Morgen wir fahren ans Meer.',
          'Morgen fahren ans Meer wir.',
          'Wir morgen fahren ans Meer.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل في المكان الثاني حتى إذا بدأت الجملة بالوقت: [[Morgen fahren wir …]].',
      ),
    ],
    message: 'Liebe Oma,\nwir sind in den Bergen und das Wetter ___ schön. Gestern haben wir eine Wanderung ___. Das Essen ___ hier sehr gut.\nViele Grüße\ndeine Lina',
    gaps: [
      WritingGap(
        answer: 'ist',
        distractors: ['bist', 'sind'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[das Wetter ist]].',
      ),
      WritingGap(
        answer: 'gemacht',
        distractors: ['machen', 'macht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … gemacht]].',
      ),
      WritingGap(
        answer: 'schmeckt',
        distractors: ['schmecke', 'schmecken'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[das Essen schmeckt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-12',
    titleGerman: 'Fragen an die Bibliothek',
    title: 'أسئلة إلى المكتبة',
    situation: Phrase(
      'Sie möchten in der Stadtbibliothek Bücher ausleihen. Schreiben Sie eine E-Mail.',
      'تريد أن تستعير كتباً من مكتبة المدينة. اكتب رسالة إلكترونية.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Öffnungszeiten?', 'اسأل عن أوقات العمل.'),
      Phrase(
        'Fragen Sie: Was brauchen Sie für den Ausweis?',
        'اسأل ماذا تحتاج للحصول على البطاقة.',
      ),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich lerne Deutsch und möchte bei Ihnen Bücher ausleihen.',
      'Wann hat die Bibliothek am Wochenende geöffnet?',
      'Und welche Papiere brauche ich für den Ausweis?',
      'Vielen Dank im Voraus.',
      'Mit freundlichen Grüßen\nWalid Amri',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أتعلّم الألمانية وأريد أن أستعير كتباً عندكم. متى تفتح المكتبة في نهاية الأسبوع؟ وما الأوراق التي أحتاج إليها للبطاقة؟ شكراً جزيلاً مسبقاً. مع أطيب التحيات، وليد العمري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wann ist die Bibliothek geöffnet?',
        distractors: [
          'Wann die Bibliothek ist geöffnet?',
          'Ist wann die Bibliothek geöffnet?',
          'Wann geöffnet die Bibliothek ist?',
        ],
        optionsAreGerman: true,
        explanation:
            'في السؤال: كلمة السؤال ثم الفعل ثم الفاعل: [[Wann ist …?]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nich habe drei Bücher ___ Ihnen. Ich fahre in den Urlaub und möchte ___ länger behalten. Geht das ___ zum 15. August?\nMit freundlichen Grüßen\nHanan Zaki',
    gaps: [
      WritingGap(
        answer: 'von',
        distractors: ['für', 'an'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[von Ihnen]].',
      ),
      WritingGap(
        answer: 'sie',
        distractors: ['ihr', 'ihnen'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[die Bücher → sie]].',
      ),
      WritingGap(
        answer: 'bis',
        distractors: ['um', 'im'],
        explanation: '[[bis]] تحدّد النهاية: [[bis zum 15. August]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-13',
    titleGerman: 'Ein neuer Termin',
    title: 'موعد جديد',
    situation: Phrase(
      'Sie haben am Dienstag einen Termin beim Zahnarzt, aber Sie können nicht. Schreiben Sie an die Praxis.',
      'عندك موعد يوم الثلاثاء عند طبيب الأسنان، لكنك لا تستطيع أن تذهب. اكتب إلى العيادة.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Nennen Sie den Grund.', 'اذكر السبب.'),
      Phrase('Bitten Sie um einen neuen Termin.', 'اطلب موعداً جديداً.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich habe am Dienstag um neun Uhr einen Termin bei Ihnen.',
      'Leider muss ich an diesem Tag arbeiten.',
      'Haben Sie nächste Woche am Nachmittag einen Termin frei?',
      'Mit freundlichen Grüßen\nHedi Gharbi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، عندي موعد عندكم يوم الثلاثاء في التاسعة. للأسف عليّ أن أعمل في هذا اليوم. هل لديكم موعد خالٍ بعد الظهر في الأسبوع القادم؟ مع أطيب التحيات، الهادي الغربي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte einen neuen Termin.',
        distractors: [
          'Ich möchte ein neuer Termin.',
          'Ich möchten einen neuen Termin.',
          'Ich einen neuen Termin möchte.',
        ],
        optionsAreGerman: true,
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Termin]].',
      ),
    ],
    message: 'Liebe Frau Doktor Sommer,\nich ___ morgen um acht einen Termin. ___ habe ich kein Auto. Kann ich auch ___ zehn Uhr kommen?\nMit freundlichen Grüßen\nMajid Nouri',
    gaps: [
      WritingGap(
        answer: 'habe',
        distractors: ['hat', 'haben'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich habe]].',
      ),
      WritingGap(
        answer: 'Leider',
        distractors: ['Gern', 'Bitte'],
        explanation: '[[leider]] تعبّر عن الأسف، وبعدها يأتي الفعل: [[Leider habe ich kein Auto.]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um zehn Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-14',
    titleGerman: 'Blumen gießen',
    title: 'سقي الأزهار',
    situation: Phrase(
      'Sie fahren zwei Wochen weg. Ihr Nachbar Herr Yilmaz soll Ihre Blumen gießen. Schreiben Sie ihm.',
      'ستسافر أسبوعين، وتريد من جارك السيد [[Yilmaz]] أن يسقي أزهارك. اكتب إليه.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wie oft gießen?', 'كم مرّة يسقيها؟'),
      Phrase('Wo ist der Schlüssel?', 'أين المفتاح؟'),
    ],
    model: [
      'Lieber Herr Yilmaz,',
      'ich fahre morgen zwei Wochen nach Algerien.',
      'Können Sie bitte zweimal pro Woche meine Blumen gießen?',
      'Der Schlüssel ist bei Frau Beck im ersten Stock.',
      'Ich bringe Ihnen etwas Süßes mit!',
      'Viele Grüße\nAmel Brahimi',
    ],
    modelTranslation: 'عزيزي السيد يلماز، أسافر غداً أسبوعين إلى الجزائر. هل يمكنك أن تسقي أزهاري مرّتين في الأسبوع من فضلك؟ المفتاح عند السيدة بيك في الطابق الأوّل. سأُحضر لك شيئاً حلواً! مع تحياتي، أمل براهيمي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Lieber Herr Yilmaz,',
        distractors: [
          'Liebe Herr Yilmaz,',
          'Lieber Yilmaz Herr,',
          'Liebe Frau Yilmaz,',
        ],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Liebe Frau Beck,\nvielen Dank für ___ Hilfe! Die Blumen sind sehr schön. Ich habe Datteln für Sie ___. Kommen Sie doch heute ___ Tee!\nIhre Amel',
    gaps: [
      WritingGap(
        answer: 'Ihre',
        distractors: ['ihr', 'Ihren'],
        explanation: 'في المخاطبة الرسمية تُكتب أداة الملكية بحرف كبير: [[für Ihre Hilfe]].',
      ),
      WritingGap(
        answer: 'mitgebracht',
        distractors: ['mitbringen', 'bringt mit'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … mitgebracht]].',
      ),
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'nach'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum Tee]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-15',
    titleGerman: 'Das Fahrrad im Internet',
    title: 'الدرّاجة في الإنترنت',
    situation: Phrase(
      'Sie lesen im Internet: „Verkaufe Damenrad, fast neu. Peter Sauer“. Schreiben Sie an Herrn Sauer.',
      'قرأت في الإنترنت إعلاناً لبيع درّاجة نسائية شبه جديدة، وصاحبه [[Peter Sauer]]. اكتب إلى السيد [[Sauer]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
      Phrase('Wann können Sie das Rad sehen?', 'متى يمكنك أن ترى الدرّاجة؟'),
    ],
    model: [
      'Sehr geehrter Herr Sauer,',
      'Sie verkaufen ein Fahrrad und ich suche ein Rad für meine Tochter.',
      'Was kostet es und wie alt ist es?',
      'Kann ich es am Samstagvormittag sehen?',
      'Mit freundlichen Grüßen\nFarah Selmi',
    ],
    modelTranslation: 'السيد زاور المحترم، أنت تبيع درّاجة وأنا أبحث عن درّاجة لابنتي. كم ثمنها وكم عمرها؟ هل يمكنني أن أراها صباح السبت؟ مع أطيب التحيات، فرح السالمي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Was kostet das Fahrrad?',
        distractors: [
          'Was kosten das Fahrrad?',
          'Wie kostet das Fahrrad?',
          'Was das Fahrrad kostet?',
        ],
        optionsAreGerman: true,
        explanation:
            'في السؤال: كلمة السؤال ثم الفعل ثم الفاعل: [[Was kostet …?]].',
      ),
    ],
    message: 'Hallo Frau Mertens,\nich möchte ___ Tisch kaufen. Ist ___ aus Holz? Ich kann ihn heute Abend ___.\nViele Grüße\nAnis',
    gaps: [
      WritingGap(
        answer: 'den',
        distractors: ['der', 'dem'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[den Tisch]].',
      ),
      WritingGap(
        answer: 'er',
        distractors: ['es', 'sie'],
        explanation: 'الضمير يوافق جنس الاسم: [[der Tisch → er]].',
      ),
      WritingGap(
        answer: 'abholen',
        distractors: ['hole ab', 'abgeholt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Ich kann ihn … abholen.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-16',
    titleGerman: 'Die Wohnung in der Lindenstraße',
    title: 'الشقّة في شارع ليندن',
    situation: Phrase(
      'Sie suchen eine Wohnung und finden eine Anzeige: zwei Zimmer, Lindenstraße, Frau Hoffmann. Schreiben Sie ihr.',
      'تبحث عن شقّة، ووجدت إعلاناً عن شقّة بغرفتين في [[Lindenstraße]] عند السيدة [[Hoffmann]]. اكتب إليها.',
    ),
    points: [
      Phrase('Wer sind Sie?', 'من أنت؟'),
      Phrase('Fragen Sie: Miete?', 'اسأل عن الإيجار.'),
      Phrase('Wann können Sie die Wohnung sehen?', 'متى يمكنك أن ترى الشقّة؟'),
    ],
    model: [
      'Sehr geehrte Frau Hoffmann,',
      'ich bin Ingenieur, 29 Jahre alt, und suche eine Wohnung mit zwei Zimmern.',
      'Wie hoch ist die Miete?',
      'Kann ich die Wohnung am Donnerstag nach 17 Uhr sehen?',
      'Mit freundlichen Grüßen\nTarek Mourad',
    ],
    modelTranslation: 'السيدة هوفمان المحترمة، أنا مهندس، عمري 29 سنة، وأبحث عن شقّة بغرفتين. كم الإيجار؟ هل يمكنني أن أرى الشقّة يوم الخميس بعد الخامسة؟ مع أطيب التحيات، طارق مراد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrte Frau Hoffmann,',
        distractors: [
          'Sehr geehrter Frau Hoffmann,',
          'Liebe Hoffmann,',
          'Hallo du Frau Hoffmann,',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Sehr geehrter Herr Wolf,\nwir suchen eine Wohnung ___ Balkon. Wir haben zwei ___ und einen Hund. Sind Tiere bei Ihnen ___?\nMit freundlichen Grüßen\nFamilie Nasri',
    gaps: [
      WritingGap(
        answer: 'mit',
        distractors: ['für', 'bei'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit Balkon]].',
      ),
      WritingGap(
        answer: 'Kinder',
        distractors: ['Kind', 'Kindern'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[zwei Kinder]].',
      ),
      WritingGap(
        answer: 'erlaubt',
        distractors: ['erlauben', 'erlaube'],
        explanation: '[[erlaubt]] هي [[Partizip II]] من [[erlauben]] ومعناها مسموح: [[Tiere sind erlaubt.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-17',
    titleGerman: 'Wer passt auf Lina auf?',
    title: 'من يعتني بلينا؟',
    situation: Phrase(
      'Sie müssen am Freitagabend arbeiten und suchen jemanden für Ihre Tochter Lina. Schreiben Sie Ihrer Nachbarin Anne.',
      'عليك أن تعمل مساء الجمعة، وتبحث عن شخص يعتني بابنتك [[Lina]]. اكتب إلى جارتك [[Anne]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Von wann bis wann?', 'من متى إلى متى؟'),
      Phrase('Was braucht Lina?', 'ماذا تحتاج لينا؟'),
    ],
    model: [
      'Liebe Anne,',
      'am Freitagabend muss ich arbeiten. Kannst du bitte bei Lina bleiben?',
      'Ich brauche dich von 18 bis 22 Uhr.',
      'Lina isst um sieben und geht um acht ins Bett.',
      'Vielen Dank und liebe Grüße\nNour',
    ],
    modelTranslation: 'عزيزتي آنه، عليّ أن أعمل مساء الجمعة. هل يمكنك أن تبقي مع لينا من فضلك؟ أحتاج إليك من السادسة إلى العاشرة. تأكل لينا في السابعة وتذهب إلى السرير في الثامنة. شكراً جزيلاً ومع محبّتي، نور',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kannst du am Freitag kommen?',
        distractors: [
          'Kannst du kommen am Freitag?',
          'Du kannst am Freitag kommen kannst?',
          'Können du am Freitag kommen?',
        ],
        optionsAreGerman: true,
        explanation: 'سؤال نعم أو لا يبدأ بالفعل، والفعل الثاني في الآخر: [[Kannst du … kommen?]].',
      ),
    ],
    message: 'Liebe Tanja,\nich gehe morgen ___ Arzt. Kannst du meinen Sohn von der Schule ___? Er ist ___ ein Uhr fertig.\nDanke!\nHiba',
    gaps: [
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'nach'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum Arzt]].',
      ),
      WritingGap(
        answer: 'abholen',
        distractors: ['holst ab', 'abgeholt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Kannst du … abholen?]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um ein Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-18',
    titleGerman: 'Fragen zur Prüfung',
    title: 'أسئلة عن الامتحان',
    situation: Phrase(
      'Sie möchten die Prüfung A1 machen. Schreiben Sie an die Sprachschule „Lingua Plus“.',
      'تريد أن تجتاز امتحان [[A1]]. اكتب إلى مدرسة اللغات [[Lingua Plus]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Wann ist die Prüfung?', 'اسأل عن موعد الامتحان.'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich lerne seit sechs Monaten Deutsch und möchte bei Ihnen die Prüfung A1 machen.',
      'Wann ist der nächste Termin?',
      'Was kostet die Prüfung und wie bezahle ich?',
      'Mit freundlichen Grüßen\nReem Khalil',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أتعلّم الألمانية منذ ستة أشهر وأريد أن أجتاز عندكم امتحان المستوى الأوّل. متى الموعد القادم؟ كم يكلّف الامتحان وكيف أدفع؟ مع أطيب التحيات، ريم خليل',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich lerne seit einem Jahr Deutsch.',
        distractors: [
          'Ich lerne für einem Jahr Deutsch.',
          'Ich lerne seit ein Jahr Deutsch.',
          'Ich seit einem Jahr lerne Deutsch.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[seit einem Jahr]].',
      ),
    ],
    message: 'Liebe Frau Peters,\nich habe morgen Prüfung und bin nervös. ___ Zimmer ist es? Darf ich ein Wörterbuch ___? Muss ich meinen Pass ___?\nViele Grüße\nSamir',
    gaps: [
      WritingGap(
        answer: 'Welches',
        distractors: ['Welcher', 'Welche'],
        explanation: '[[welch-]] تأخذ نهاية أداة الاسم: [[das Zimmer → welches Zimmer]].',
      ),
      WritingGap(
        answer: 'benutzen',
        distractors: ['benutze', 'benutzt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Darf ich … benutzen?]].',
      ),
      WritingGap(
        answer: 'mitbringen',
        distractors: ['bringe mit', 'mitgebracht'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Muss ich … mitbringen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-19',
    titleGerman: 'Ein Platz im Abendkurs',
    title: 'مكان في الدورة المسائية',
    situation: Phrase(
      'Sie möchten einen Computerkurs an der Volkshochschule machen. Schreiben Sie eine E-Mail.',
      'تريد أن تتعلّم الحاسوب في دورة عند مركز تعليم الكبار [[Volkshochschule]]. اكتب رسالة إلكترونية.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann haben Sie Zeit?', 'متى لديك وقت؟'),
      Phrase('Fragen Sie: Anmeldung?', 'اسأل عن التسجيل.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich möchte einen Computerkurs für Anfänger machen.',
      'Ich arbeite bis 17 Uhr und habe nur am Abend Zeit.',
      'Gibt es noch Plätze?',
      'Wie kann ich mich anmelden?',
      'Mit freundlichen Grüßen\nOmar Fakhri',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أريد أن ألتحق بدورة حاسوب للمبتدئين. أعمل حتى الخامسة ولا وقت لديّ إلا في المساء. هل ما زالت هناك أماكن؟ كيف يمكنني أن أسجّل؟ مع أطيب التحيات، عمر فخري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Gibt es noch freie Plätze?',
        distractors: [
          'Geben es noch freie Plätze?',
          'Gibt noch es freie Plätze?',
          'Es gibt noch freie Plätze gibt?',
        ],
        optionsAreGerman: true,
        explanation: '[[es gibt]] لا تتغيّر مع الجمع: [[Gibt es …?]].',
      ),
    ],
    message: 'Hallo Miriam,\nich mache jetzt einen Kochkurs! Er ist immer ___ Donnerstag. Wir ___ dort Gerichte aus Indien. ___ du auch Lust?\nLiebe Grüße\nDina',
    gaps: [
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Donnerstag]].',
      ),
      WritingGap(
        answer: 'kochen',
        distractors: ['kocht', 'koche'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir kochen]].',
      ),
      WritingGap(
        answer: 'Hast',
        distractors: ['Habt', 'Hat'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[du hast]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-20',
    titleGerman: 'Meine Tasche ist weg',
    title: 'ضاعت حقيبتي',
    situation: Phrase(
      'Sie haben gestern Ihre Tasche im Zug vergessen. Schreiben Sie an das Fundbüro.',
      'نسيت أمس حقيبتك في القطار. اكتب إلى مكتب المفقودات.',
    ),
    points: [
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Wie sieht die Tasche aus?', 'كيف شكل الحقيبة؟'),
      Phrase('Was ist in der Tasche?', 'ماذا يوجد في الحقيبة؟'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'gestern habe ich im Zug nach Ulm meine Tasche vergessen.',
      'Sie ist klein und rot.',
      'In der Tasche sind meine Brille und zwei Bücher.',
      'Haben Sie sie gefunden?',
      'Mit freundlichen Grüßen\nMalika Rahal',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، نسيت حقيبتي أمس في القطار إلى أولم. هي صغيرة وحمراء. في الحقيبة نظّارتي وكتابان. هل وجدتموها؟ مع أطيب التحيات، مليكة رحال',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe meine Tasche verloren.',
        distractors: [
          'Ich habe verloren meine Tasche.',
          'Ich bin meine Tasche verloren.',
          'Ich habe meine Tasche verlieren.',
        ],
        optionsAreGerman: true,
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … verloren]].',
      ),
    ],
    message: 'Hallo Leon,\nich glaube, meine Jacke ist noch ___ dir. ___ ist blau. Kannst du sie morgen ___ Kurs mitbringen?\nDanke!\nIlias',
    gaps: [
      WritingGap(
        answer: 'bei',
        distractors: ['zu', 'nach'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei dir]].',
      ),
      WritingGap(
        answer: 'Sie',
        distractors: ['Er', 'Es'],
        explanation: 'الضمير يوافق جنس الاسم: [[die Jacke → sie]].',
      ),
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'nach'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum Kurs]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-21',
    titleGerman: 'Die falsche Größe',
    title: 'المقاس الخاطئ',
    situation: Phrase(
      'Sie haben im Internet eine Hose bestellt, aber sie ist zu klein. Schreiben Sie an das Geschäft „Modehaus Blum“.',
      'طلبت بنطالاً من الإنترنت، لكنه صغير جداً. اكتب إلى متجر [[Modehaus Blum]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Was möchten Sie?', 'ماذا تريد؟'),
      Phrase('Fragen Sie: Wohin schicken?', 'اسأل إلى أين ترسله.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich habe bei Ihnen eine Hose bestellt, aber sie ist zu klein.',
      'Ich brauche Größe 40.',
      'Können Sie die Hose umtauschen? Wohin soll ich sie schicken?',
      'Mit freundlichen Grüßen\nSonia Belaid',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، طلبت عندكم بنطالاً لكنه صغير جداً. أحتاج إلى مقاس 40. هل يمكنكم أن تبدّلوا البنطال؟ إلى أين أرسله؟ مع أطيب التحيات، سنية بلعيد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Hose ist mir zu groß.',
        distractors: [
          'Die Hose sind mir zu groß.',
          'Die Hose ist ich zu groß.',
          'Die Hose mir ist zu groß.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Sie ist mir zu groß.]].',
      ),
    ],
    message: 'Sehr geehrte Damen und Herren,\nich ___ vor drei Wochen Schuhe bestellt, aber sie sind noch ___ da. ___ kommt das Paket?\nMit freundlichen Grüßen\nAdel Hamdi',
    gaps: [
      WritingGap(
        answer: 'habe',
        distractors: ['bin', 'hat'],
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Ich habe … bestellt.]].',
      ),
      WritingGap(
        answer: 'nicht',
        distractors: ['kein', 'nichts'],
        explanation: 'ننفي الفعل والجملة بـ[[nicht]]: [[noch nicht da]].',
      ),
      WritingGap(
        answer: 'Wann',
        distractors: ['Wer', 'Was'],
        explanation: 'نسأل عن الوقت بـ[[wann]]: [[Wann kommt das Paket?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-22',
    titleGerman: 'Sport nach der Arbeit',
    title: 'رياضة بعد العمل',
    situation: Phrase(
      'Sie möchten Sport machen. Schreiben Sie an das Fitnessstudio „Aktiv“.',
      'تريد أن تمارس الرياضة. اكتب إلى النادي الرياضي [[Aktiv]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Kurse am Abend?', 'اسأل عن الحصص المسائية.'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich arbeite im Büro und möchte mehr Sport machen.',
      'Gibt es bei Ihnen auch Kurse am Abend?',
      'Was kostet ein Monat?',
      'Kann ich einmal kostenlos trainieren?',
      'Mit freundlichen Grüßen\nSkander Trabelsi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أعمل في مكتب وأريد أن أمارس الرياضة أكثر. هل توجد عندكم حصص في المساء أيضاً؟ كم يكلّف الشهر؟ هل يمكنني أن أتدرّب مرّة مجّاناً؟ مع أطيب التحيات، سكندر الطرابلسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Am Abend habe ich Zeit.',
        distractors: [
          'Am Abend ich habe Zeit.',
          'Ich am Abend habe Zeit.',
          'Am Abend Zeit ich habe.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل في المكان الثاني حتى إذا بدأت الجملة بالوقت: [[Am Abend habe ich …]].',
      ),
    ],
    message: 'Hallo Kevin,\nich spiele jetzt Fußball! Wir trainieren ___ Montag bis Mittwoch. Das macht viel ___. Möchtest du auch ___?\nBis dann\nYassin',
    gaps: [
      WritingGap(
        answer: 'von',
        distractors: ['seit', 'am'],
        explanation: '[[von … bis]] تحدّد البداية والنهاية: [[von Montag bis Mittwoch]].',
      ),
      WritingGap(
        answer: 'Spaß',
        distractors: ['Glück', 'Zeit'],
        explanation: '[[der Spaß]] هو المتعة، والفعل معه [[machen]]: [[Das macht Spaß.]].',
      ),
      WritingGap(
        answer: 'mitspielen',
        distractors: ['spielst mit', 'mitgespielt'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Möchtest du … mitspielen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-23',
    titleGerman: 'Picknick am Sonntag',
    title: 'نزهة يوم الأحد',
    situation: Phrase(
      'Das Wetter wird schön und Sie möchten ein Picknick machen. Schreiben Sie an Ihre Freundin Klara.',
      'سيكون الطقس جميلاً وتريد أن تخرج في نزهة. اكتب إلى صديقتك [[Klara]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Was bringt Klara mit?', 'ماذا تُحضر كلارا؟'),
    ],
    model: [
      'Liebe Klara,',
      'am Sonntag scheint die Sonne! Wir machen ein Picknick im Stadtpark.',
      'Wir treffen uns um elf Uhr am Eingang.',
      'Ich mache Sandwiches. Kannst du bitte Getränke mitbringen?',
      'Kommst du?',
      'Liebe Grüße\nMarwa',
    ],
    modelTranslation: 'عزيزتي كلارا، ستشرق الشمس يوم الأحد! سنخرج في نزهة إلى حديقة المدينة. نلتقي في الحادية عشرة عند المدخل. سأُعدّ الشطائر. هل يمكنك أن تُحضري مشروبات من فضلك؟ هل تأتين؟ مع محبّتي، مروى',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir treffen uns im Park.',
        distractors: [
          'Wir treffen im Park uns.',
          'Wir uns treffen im Park.',
          'Wir trifft uns im Park.',
        ],
        optionsAreGerman: true,
        explanation: '[[in + dem = im]] مع المكان: [[im Park]].',
      ),
    ],
    message: 'Hallo Max,\n___ Regen gehen wir nicht in den Park. Dann essen wir ___ mir zu Hause. Bringst du deine Gitarre ___?\nBis Sonntag\nBassem',
    gaps: [
      WritingGap(
        answer: 'Bei',
        distractors: ['Im', 'Um'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei Regen]].',
      ),
      WritingGap(
        answer: 'bei',
        distractors: ['zu', 'nach'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[bei mir]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['ab', 'an'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Bringst du … mit?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-24',
    titleGerman: 'Tom kommt nach Köln',
    title: 'توم يأتي إلى كولونيا',
    situation: Phrase(
      'Ihr Freund Tom kommt am Wochenende zu Ihnen nach Köln. Schreiben Sie ihm.',
      'صديقك [[Tom]] سيأتي إليك في نهاية الأسبوع إلى [[Köln]]. اكتب إليه.',
    ),
    points: [
      Phrase('Fragen Sie: Wann kommt er an?', 'اسأل متى يصل.'),
      Phrase('Wo treffen Sie ihn?', 'أين تلتقي به؟'),
      Phrase('Was machen Sie zusammen?', 'ماذا تفعلان معاً؟'),
    ],
    model: [
      'Lieber Tom,',
      'ich freue mich auf Samstag! Wann kommt dein Zug an?',
      'Ich hole dich am Bahnhof ab und warte am Ausgang.',
      'Am Nachmittag besuchen wir den Zoo, und abends kochen wir.',
      'Bis bald\nFares',
    ],
    modelTranslation: 'عزيزي توم، أتطلّع إلى يوم السبت! متى يصل قطارك؟ سآخذك من محطّة القطار وأنتظر عند المخرج. نزور بعد الظهر حديقة الحيوان، ونطبخ مساءً. إلى اللقاء قريباً، فارس',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich hole dich am Bahnhof ab.',
        distractors: [
          'Ich abhole dich am Bahnhof.',
          'Ich hole am Bahnhof dich abholen.',
          'Ich hole ab dich am Bahnhof.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich hole dich … ab.]].',
      ),
    ],
    message: 'Liebe Hannah,\nmein Zug fährt um 9 Uhr ab und ___ um 12 Uhr an. Holst du ___ ab? Ich habe einen großen ___.\nBis morgen\nRania',
    gaps: [
      WritingGap(
        answer: 'kommt',
        distractors: ['komme', 'kommst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Zug kommt … an]].',
      ),
      WritingGap(
        answer: 'mich',
        distractors: ['mir', 'ich'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[Holst du mich ab?]].',
      ),
      WritingGap(
        answer: 'Koffer',
        distractors: ['Tasche', 'Gepäck'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen großen Koffer]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-25',
    titleGerman: 'Danke für das Geschenk',
    title: 'شكراً على الهدية',
    situation: Phrase(
      'Ihre Tante Ingrid hat Ihnen zum Geburtstag ein Paket geschickt. Schreiben Sie ihr.',
      'أرسلت إليك خالتك [[Ingrid]] طرداً في عيد ميلادك. اكتب إليها.',
    ),
    points: [
      Phrase('Danken Sie für das Geschenk.', 'اشكرها على الهدية.'),
      Phrase('Wie war Ihr Geburtstag?', 'كيف كان عيد ميلادك؟'),
      Phrase('Laden Sie Ingrid ein.', 'ادعُ خالتك.'),
    ],
    model: [
      'Liebe Tante Ingrid,',
      'vielen Dank für dein Paket! Der Schal ist warm und sehr schön.',
      'Mein Geburtstag war toll, zehn Freunde waren hier.',
      'Besuchst du uns im Herbst?',
      'Liebe Grüße\ndeine Mariam',
    ],
    modelTranslation: 'عزيزتي الخالة إنغريد، شكراً جزيلاً على طردك! الوشاح دافئ وجميل جداً. كان عيد ميلادي رائعاً، وكان عشرة أصدقاء هنا. هل تزوريننا في الخريف؟ مع محبّتي، مريم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Vielen Dank für das Buch!',
        distractors: [
          'Vielen Dank auf das Buch!',
          'Viel Danke für das Buch!',
          'Vielen Dank zu das Buch!',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für das Buch]].',
      ),
    ],
    message: 'Lieber Onkel Hans,\ndas Buch ___ mir sehr. Ich lese jeden Abend zehn ___. Gestern ___ wir auch Kuchen gegessen.\nViele Grüße\nZied',
    gaps: [
      WritingGap(
        answer: 'gefällt',
        distractors: ['gefallen', 'gefalle'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[das Buch gefällt mir]].',
      ),
      WritingGap(
        answer: 'Seiten',
        distractors: ['Seite', 'Seites'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[zehn Seiten]].',
      ),
      WritingGap(
        answer: 'haben',
        distractors: ['sind', 'habe'],
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[wir haben … gegessen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-26',
    titleGerman: 'Mia ist krank',
    title: 'ميا مريضة',
    situation: Phrase(
      'Ihre Tochter Mia ist krank und kann nicht in den Kindergarten gehen. Schreiben Sie an die Erzieherin, Frau Lang.',
      'ابنتك [[Mia]] مريضة ولا تستطيع أن تذهب إلى الروضة. اكتب إلى المربّية السيدة [[Lang]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Was hat Mia?', 'ما بها؟'),
      Phrase('Wann kommt sie wieder?', 'متى تعود؟'),
    ],
    model: [
      'Liebe Frau Lang,',
      'Mia kann heute nicht in den Kindergarten kommen.',
      'Sie hat Husten und Schnupfen und schläft viel.',
      'Der Arzt sagt, sie kann am Montag wieder kommen.',
      'Ich rufe Sie morgen an.',
      'Viele Grüße\nSana Mejri',
    ],
    modelTranslation: 'عزيزتي السيدة لانغ، لا تستطيع ميا أن تأتي اليوم إلى الروضة. عندها سعال وزكام وتنام كثيراً. يقول الطبيب إنها تستطيع أن تعود يوم الاثنين. سأتّصل بك غداً. مع تحياتي، سناء الماجري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Meine Tochter hat Fieber.',
        distractors: [
          'Meine Tochter ist Fieber.',
          'Mein Tochter hat Fieber.',
          'Meine Tochter haben Fieber.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[meine Tochter]].',
      ),
    ],
    message: 'Lieber Herr Scholz,\nmein Sohn kann heute nicht ___ Schule kommen. ___ Kopf tut weh. Ich schicke Ihnen einen Brief ___ Arzt.\nViele Grüße\nMoncef Ayari',
    gaps: [
      WritingGap(
        answer: 'zur',
        distractors: ['zum', 'nach'],
        explanation: '[[zu + der = zur]] مع المؤنّث: [[zur Schule]].',
      ),
      WritingGap(
        answer: 'Sein',
        distractors: ['Ihr', 'Dein'],
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[der Sohn → sein Kopf]].',
      ),
      WritingGap(
        answer: 'vom',
        distractors: ['von', 'zum'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[vom Arzt (von dem Arzt)]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-27',
    titleGerman: 'Schicht tauschen',
    title: 'تبديل نوبة العمل',
    situation: Phrase(
      'Sie arbeiten am Samstag, aber Ihre Schwester heiratet. Schreiben Sie an Ihren Kollegen Marco.',
      'تعمل يوم السبت، لكن أختك تتزوّج. اكتب إلى زميلك [[Marco]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Was soll Marco machen?', 'ماذا تريد من ماركو؟'),
      Phrase('Wann arbeiten Sie für ihn?', 'متى تعمل بدلاً منه؟'),
    ],
    model: [
      'Hallo Marco,',
      'meine Schwester heiratet am Samstag, aber ich muss arbeiten.',
      'Kannst du bitte für mich arbeiten? Die Arbeit beginnt um 14 Uhr.',
      'Ich arbeite dann am Sonntag für dich.',
      'Vielen Dank!',
      'Viele Grüße\nHichem',
    ],
    modelTranslation: 'مرحباً ماركو، أختي تتزوّج يوم السبت، لكن عليّ أن أعمل. هل يمكنك أن تعمل بدلاً منّي من فضلك؟ يبدأ العمل في الثانية بعد الظهر. سأعمل إذن بدلاً منك يوم الأحد. شكراً جزيلاً! مع تحياتي، هشام',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kannst du für mich arbeiten?',
        distractors: [
          'Kannst du für mir arbeiten?',
          'Kannst du arbeiten für mich können?',
          'Kann du für mich arbeiten?',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für mich]].',
      ),
    ],
    message: 'Hallo Birgit,\nich ___ diese Woche am Abend. Meine Kinder sind ___ allein zu Hause. Können wir ___?\nDanke und Grüße\nOlfa',
    gaps: [
      WritingGap(
        answer: 'arbeite',
        distractors: ['arbeitet', 'arbeiten'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich arbeite]].',
      ),
      WritingGap(
        answer: 'dann',
        distractors: ['denn', 'wann'],
        explanation: '[[dann]] تعني في ذلك الوقت، و[[wann]] للسؤال: [[Sie sind dann allein.]].',
      ),
      WritingGap(
        answer: 'tauschen',
        distractors: ['tausche', 'getauscht'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Können wir tauschen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-28',
    titleGerman: 'Urlaub im September',
    title: 'عطلة في سبتمبر',
    situation: Phrase(
      'Sie möchten im September Urlaub machen. Schreiben Sie an Ihren Chef, Herrn Baumann.',
      'تريد أن تأخذ عطلة في سبتمبر. اكتب إلى مديرك السيد [[Baumann]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Von wann bis wann?', 'من متى إلى متى؟'),
      Phrase('Wer macht Ihre Arbeit?', 'من يقوم بعملك؟'),
    ],
    model: [
      'Sehr geehrter Herr Baumann,',
      'ich möchte vom 7. bis zum 18. September Urlaub nehmen.',
      'Ich fahre zu meinen Eltern nach Tunesien.',
      'Meine Kollegin Frau Ott kann meine Arbeit machen.',
      'Ist das möglich?',
      'Mit freundlichen Grüßen\nKais Jebali',
    ],
    modelTranslation: 'السيد باومان المحترم، أريد أن آخذ عطلة من 7 إلى 18 سبتمبر. سأسافر إلى والديّ في تونس. زميلتي السيدة أوت تستطيع أن تقوم بعملي. هل هذا ممكن؟ مع أطيب التحيات، قيس الجبالي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ich möchte im Mai Urlaub nehmen.',
        distractors: [
          'Ich will Urlaub, jetzt!',
          'Du gibst mir im Mai Urlaub.',
          'Gib mir im Mai Urlaub!',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[Ich möchte …]].',
      ),
    ],
    message: 'Liebe Frau Schmitt,\nich habe ___ nächster Woche Urlaub. Ich fahre zwei Wochen ___ Italien. Am 3. Juli ___ ich wieder im Büro.\nViele Grüße\nMeriem',
    gaps: [
      WritingGap(
        answer: 'ab',
        distractors: ['bis zum', 'um'],
        explanation:
            '[[ab]] تعني من هذا الوقت فما بعده: [[ab nächster Woche]].',
      ),
      WritingGap(
        answer: 'nach',
        distractors: ['in', 'zu'],
        explanation:
            'مع المدن والبلدان بلا أداة نستعمل [[nach]]: [[nach Italien]].',
      ),
      WritingGap(
        answer: 'bin',
        distractors: ['ist', 'bist'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich bin]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-29',
    titleGerman: 'Ein Tisch für acht',
    title: 'طاولة لثمانية',
    situation: Phrase(
      'Ihre Familie möchte im Restaurant „Zur Mühle“ essen. Schreiben Sie an das Restaurant.',
      'تريد عائلتك أن تأكل في مطعم [[Zur Mühle]]. اكتب إلى المطعم.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Tag, Uhrzeit, Personen?', 'اليوم والوقت وعدد الأشخاص؟'),
      Phrase('Fragen Sie: Essen ohne Fleisch?', 'اسأل عن أكل بلا لحم.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich möchte für Samstag, den 12. Oktober, einen Tisch reservieren.',
      'Wir sind acht Personen und kommen um 19 Uhr.',
      'Haben Sie auch Essen ohne Fleisch?',
      'Mit freundlichen Grüßen\nLamia Sassi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أريد أن أحجز طاولة ليوم السبت 12 أكتوبر. نحن ثمانية أشخاص ونأتي في السابعة مساءً. هل لديكم أكل بلا لحم أيضاً؟ مع أطيب التحيات، لمياء الساسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich möchte einen Tisch reservieren.',
        distractors: [
          'Ich möchte reservieren einen Tisch.',
          'Ich möchte eine Tisch reservieren.',
          'Ich möchte einen Tisch reserviere.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[möchte … reservieren]].',
      ),
    ],
    message: 'Hallo Paula,\nich habe einen Tisch ___ sechs Personen reserviert. Das Restaurant ist ___ Bahnhof. ___ wir uns um halb acht?\nBis morgen\nNizar',
    gaps: [
      WritingGap(
        answer: 'für',
        distractors: ['um', 'nach'],
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für sechs Personen]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['um', 'nach'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[am Bahnhof (an dem Bahnhof)]].',
      ),
      WritingGap(
        answer: 'Treffen',
        distractors: ['Trefft', 'Trifft'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir treffen uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-30',
    titleGerman: 'Kommst du mit ins Kino?',
    title: 'هل تأتي معي إلى السينما؟',
    situation: Phrase(
      'Sie möchten am Mittwoch ins Kino gehen. Schreiben Sie an Ihren Freund Lukas.',
      'تريد أن تذهب يوم الأربعاء إلى السينما. اكتب إلى صديقك [[Lukas]].',
    ),
    points: [
      Phrase('Welcher Film?', 'أيّ فيلم؟'),
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Wer kauft die Karten?', 'من يشتري التذاكر؟'),
    ],
    model: [
      'Hallo Lukas,',
      'am Mittwoch läuft der Film „Der letzte Zug“. Kommst du mit?',
      'Er beginnt um 20 Uhr im Kino am Markt.',
      'Ich kaufe die Karten, du bezahlst das Popcorn.',
      'Antworte mir schnell!',
      'Viele Grüße\nSofiane',
    ],
    modelTranslation: 'مرحباً لوكاس، يُعرض يوم الأربعاء فيلم «القطار الأخير». هل تأتي معي؟ يبدأ في الثامنة مساءً في السينما عند السوق. أنا أشتري التذاكر وأنت تدفع ثمن الفشار. أجبني بسرعة! مع تحياتي، سفيان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kommst du mit ins Kino?',
        distractors: [
          'Mitkommst du ins Kino?',
          'Kommst du ins Kino mitkommen?',
          'Du kommst mit ins Kino kommst?',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Kommst du mit?]].',
      ),
    ],
    message: 'Liebe Elif,\nder Film gestern ___ sehr lustig. Schade, du ___ nicht da. Nächste Woche gehen wir wieder ___ Kino.\nLiebe Grüße\nAsma',
    gaps: [
      WritingGap(
        answer: 'war',
        distractors: ['bin', 'hat'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[der Film war]].',
      ),
      WritingGap(
        answer: 'warst',
        distractors: ['war', 'waren'],
        explanation: 'ماضي [[sein]] هو [[war]]: [[du warst]].',
      ),
      WritingGap(
        answer: 'ins',
        distractors: ['im', 'in'],
        explanation:
            '[[in + das = ins]] مع الاتجاه إلى مكان محايد: [[ins Kino gehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-31',
    titleGerman: 'Hilfe beim Umzug',
    title: 'مساعدة في الانتقال',
    situation: Phrase(
      'Sie bekommen eine neue Wohnung und brauchen Hilfe. Schreiben Sie an Ihre Freunde.',
      'ستنتقل إلى شقّة جديدة وتحتاج إلى مساعدة. اكتب إلى أصدقائك.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann beginnt die Arbeit?', 'متى يبدأ العمل؟'),
      Phrase('Was gibt es danach?', 'ماذا بعد ذلك؟'),
    ],
    model: [
      'Hallo Leute,',
      'ich habe endlich eine neue Wohnung! Am 1. Oktober ziehe ich um.',
      'Könnt ihr mir helfen? Wir beginnen um neun Uhr.',
      'Danach gibt es Pizza für alle!',
      'Wer hat ein Auto?',
      'Danke\nAymen',
    ],
    modelTranslation: 'مرحباً جميعاً، أخيراً عندي شقّة جديدة! أنتقل في الأول من أكتوبر. هل يمكنكم أن تساعدوني؟ نبدأ في التاسعة. بعد ذلك بيتزا للجميع! من لديه سيارة؟ شكراً، أيمن',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Könnt ihr mir am Samstag helfen?',
        distractors: [
          'Könnt ihr mich am Samstag helfen?',
          'Können ihr mir am Samstag helfen?',
          'Könnt ihr helfen mir am Samstag?',
        ],
        optionsAreGerman: true,
        explanation:
            'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[mir helfen]].',
      ),
    ],
    message: 'Lieber Nico,\nder Schrank ist sehr ___. Kannst du ihn ___ mir tragen? Das Bett ist schon ___ der neuen Wohnung.\nDanke\nHela',
    gaps: [
      WritingGap(
        answer: 'schwer',
        distractors: ['schwere', 'schweren'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[Der Schrank ist schwer.]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['für', 'ohne'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit mir]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['im', 'ins'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[in der neuen Wohnung]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-32',
    titleGerman: 'Meine neue Adresse',
    title: 'عنواني الجديد',
    situation: Phrase(
      'Sie wohnen jetzt in Bonn. Schreiben Sie an Ihre alte Nachbarin, Frau Engel.',
      'تسكن الآن في [[Bonn]]. اكتب إلى جارتك السابقة السيدة [[Engel]].',
    ),
    points: [
      Phrase('Wie ist die Wohnung?', 'كيف الشقّة؟'),
      Phrase('Wie ist die Adresse?', 'ما العنوان؟'),
      Phrase('Laden Sie Frau Engel ein.', 'ادعُ السيدة إنغل.'),
    ],
    model: [
      'Liebe Frau Engel,',
      'wir wohnen jetzt in Bonn. Die Wohnung ist hell und hat einen Balkon.',
      'Unsere neue Adresse ist Rheinweg 8, 53111 Bonn.',
      'Besuchen Sie uns doch im Frühling!',
      'Viele Grüße\nFamilie Haddou',
    ],
    modelTranslation: 'عزيزتي السيدة إنغل، نسكن الآن في بون. الشقّة مضيئة ولها شرفة. عنواننا الجديد: طريق الراين رقم 8، 53111 بون. زورينا في الربيع! مع تحياتي، عائلة حدّو',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Unsere Wohnung hat drei Zimmer.',
        distractors: [
          'Unser Wohnung hat drei Zimmer.',
          'Unsere Wohnung haben drei Zimmer.',
          'Unsere Wohnung hat drei Zimmern.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[unsere Wohnung]].',
      ),
    ],
    message: 'Liebe Nele,\nich wohne jetzt ___ dritten Stock. Die Wohnung ist klein, ___ schön. Komm bald ___ Besuch!\nLiebe Grüße\nDonia',
    gaps: [
      WritingGap(
        answer: 'im',
        distractors: ['in', 'am'],
        explanation: '[[in + dem = im]] مع المكان: [[im dritten Stock]].',
      ),
      WritingGap(
        answer: 'aber',
        distractors: ['oder', 'denn'],
        explanation:
            '[[aber]] تربط بين فكرتين متعارضتين: [[klein, aber schön]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['nach', 'bei'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[zu Besuch]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-33',
    titleGerman: 'Die Klasse geht in den Zoo',
    title: 'الصفّ يذهب إلى حديقة الحيوان',
    situation: Phrase(
      'Die Klasse von Ihrem Sohn macht einen Ausflug. Sie haben Fragen. Schreiben Sie an den Lehrer, Herrn Wendler.',
      'صفّ ابنك سيخرج في رحلة، وعندك أسئلة. اكتب إلى المعلّم السيد [[Wendler]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Wann zurück?', 'اسأل عن وقت الرجوع.'),
      Phrase('Fragen Sie: Was mitbringen?', 'اسأل ماذا يجب أن يُحضر معه.'),
    ],
    model: [
      'Sehr geehrter Herr Wendler,',
      'am Freitag geht die Klasse in den Zoo. Mein Sohn Adam freut sich sehr.',
      'Wann kommen die Kinder zurück?',
      'Was muss Adam mitbringen?',
      'Braucht er Geld?',
      'Mit freundlichen Grüßen\nHouda Slim',
    ],
    modelTranslation: 'السيد فندلر المحترم، يذهب الصفّ يوم الجمعة إلى حديقة الحيوان. ابني آدم سعيد جداً بذلك. متى يرجع الأطفال؟ ماذا يجب أن يُحضر آدم معه؟ هل يحتاج إلى مال؟ مع أطيب التحيات، هدى سليم',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrter Herr Wendler,',
        distractors: [
          'Sehr geehrter Wendler,',
          'Sehr geehrten Herr Wendler,',
          'Tschüs Herr Wendler,',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Liebe Eltern,\nwir gehen morgen ___ Museum. Bitte geben Sie Ihrem Kind ___ Flasche Wasser mit. Wir sind ___ 15 Uhr zurück.\nViele Grüße\nIhre Frau Pohl',
    gaps: [
      WritingGap(
        answer: 'ins',
        distractors: ['im', 'in'],
        explanation: '[[in + das = ins]] مع الاتجاه إلى مكان محايد: [[ins Museum gehen]].',
      ),
      WritingGap(
        answer: 'eine',
        distractors: ['einen', 'ein'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[eine Flasche]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um 15 Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-34',
    titleGerman: 'Fußball für Kinder',
    title: 'كرة القدم للأطفال',
    situation: Phrase(
      'Ihr Sohn möchte Fußball spielen. Schreiben Sie an den Sportverein „SV Grünfeld“.',
      'يريد ابنك أن يلعب كرة القدم. اكتب إلى النادي الرياضي [[SV Grünfeld]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wie alt ist Ihr Sohn?', 'كم عمر ابنك؟'),
      Phrase('Fragen Sie: Training?', 'اسأل عن أوقات التدريب.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'mein Sohn spielt gern Fußball und sucht eine Mannschaft.',
      'Er ist acht Jahre alt.',
      'An welchen Tagen ist das Training und was kostet es im Jahr?',
      'Mit freundlichen Grüßen\nRidha Ben Ali',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، يحبّ ابني كرة القدم ويبحث عن فريق. عمره ثماني سنوات. في أيّ أيام يكون التدريب، وكم يكلّف في السنة؟ مع أطيب التحيات، رضا بن علي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Sohn ist neun Jahre alt.',
        distractors: [
          'Mein Sohn hat neun Jahre.',
          'Mein Sohn ist neun Jahren alt.',
          'Meine Sohn ist neun Jahre alt.',
        ],
        optionsAreGerman: true,
        explanation:
            'العمر مع [[sein]]، لا مع [[haben]]: [[Er ist … Jahre alt.]].',
      ),
    ],
    message: 'Hallo Herr Krämer,\nmeine Tochter kann heute nicht ___ Training kommen. Ihr Fuß ___ weh. Am Donnerstag ist sie ___ dabei.\nViele Grüße\nSihem',
    gaps: [
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'nach'],
        explanation:
            '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum Training]].',
      ),
      WritingGap(
        answer: 'tut',
        distractors: ['tun', 'tue'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Fuß tut weh]].',
      ),
      WritingGap(
        answer: 'wieder',
        distractors: ['weiter', 'zurück'],
        explanation: '[[wieder]] تعني مرّة أخرى، و[[weiter]] تعني الاستمرار: [[wieder dabei]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-35',
    titleGerman: 'Gitarre lernen',
    title: 'تعلّم الغيتار',
    situation: Phrase(
      'Sie lesen: „Gitarrenlehrer für Anfänger – Simon Feld“. Schreiben Sie an Herrn Feld.',
      'قرأت إعلاناً لمعلّم غيتار للمبتدئين اسمه [[Simon Feld]]. اكتب إلى السيد [[Feld]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
      Phrase('Fragen Sie: Wo ist der Unterricht?', 'اسأل عن مكان الدرس.'),
    ],
    model: [
      'Sehr geehrter Herr Feld,',
      'ich möchte Gitarre lernen, aber ich kann noch nichts.',
      'Was kostet eine Stunde bei Ihnen?',
      'Kommen Sie zu mir nach Hause oder ist der Unterricht bei Ihnen?',
      'Mit freundlichen Grüßen\nGhada Mzali',
    ],
    modelTranslation: 'السيد فلد المحترم، أريد أن أتعلّم الغيتار، لكنني لا أعرف شيئاً بعد. كم تكلّف ساعة عندك؟ هل تأتي إليّ في البيت أم يكون الدرس عندك؟ مع أطيب التحيات، غادة المزالي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich kann noch nicht gut spielen.',
        distractors: [
          'Ich kann noch nicht gut spiele.',
          'Ich kann noch kein gut spielen.',
          'Ich noch nicht gut spielen kann.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Ich kann … spielen.]].',
      ),
    ],
    message: 'Lieber Herr Feld,\nich ___ jeden Tag 20 Minuten. Das Lied ist schwer, aber ___. Am Montag habe ich ___ Zeit. Geht es am Dienstag?\nViele Grüße\nGhada',
    gaps: [
      WritingGap(
        answer: 'übe',
        distractors: ['übt', 'üben'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich übe]].',
      ),
      WritingGap(
        answer: 'schön',
        distractors: ['schöne', 'schönes'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Das Lied ist schön.]].',
      ),
      WritingGap(
        answer: 'keine',
        distractors: ['nicht', 'kein'],
        explanation:
            'ننفي الاسم بـ[[kein]] وتأخذ نهاية الأداة: [[keine Zeit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-36',
    titleGerman: 'Kein Internet',
    title: 'لا إنترنت',
    situation: Phrase(
      'Ihr Internet zu Hause funktioniert nicht. Schreiben Sie an die Firma „Netz24“.',
      'الإنترنت في بيتك لا يعمل. اكتب إلى شركة [[Netz24]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Seit wann?', 'منذ متى؟'),
      Phrase('Wie kann man Sie erreichen?', 'كيف يمكن الاتصال بك؟'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'mein Internet funktioniert seit drei Tagen nicht. Ich brauche es für meine Arbeit.',
      'Können Sie mir schnell helfen?',
      'Sie können mich ab 8 Uhr anrufen: 0151 223344.',
      'Mit freundlichen Grüßen\nWael Chouchane',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، الإنترنت عندي لا يعمل منذ ثلاثة أيام. أحتاج إليه في عملي. هل يمكنكم أن تساعدوني بسرعة؟ يمكنكم الاتصال بي ابتداءً من الثامنة: 0151223344. مع أطيب التحيات، وائل شوشان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Handy funktioniert nicht.',
        distractors: [
          'Mein Handy nicht funktioniert.',
          'Mein Handy funktioniert kein.',
          'Mein Handy ist nicht funktionieren.',
        ],
        optionsAreGerman: true,
        explanation: 'ننفي الفعل والجملة بـ[[nicht]]: [[funktioniert nicht]].',
      ),
    ],
    message: 'Hallo Robin,\nich ___ dir keine E-Mail schicken, denn mein Computer ist ___. Kannst du mir helfen? Ich ___ dich heute Abend an.\nDanke\nRached',
    gaps: [
      WritingGap(
        answer: 'kann',
        distractors: ['kannst', 'können'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich kann]].',
      ),
      WritingGap(
        answer: 'kaputt',
        distractors: ['kaputte', 'kaputten'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[Mein Computer ist kaputt.]].',
      ),
      WritingGap(
        answer: 'rufe',
        distractors: ['ruft', 'anrufe'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich rufe dich … an.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-37',
    titleGerman: 'Die Katze braucht Hilfe',
    title: 'القطّة تحتاج إلى مساعدة',
    situation: Phrase(
      'Sie fahren am Wochenende weg. Ihre Freundin Vera soll Ihre Katze füttern. Schreiben Sie ihr.',
      'ستسافر في نهاية الأسبوع، وتريد من صديقتك [[Vera]] أن تطعم قطّتك. اكتب إليها.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Was isst die Katze?', 'ماذا تأكل القطّة؟'),
      Phrase('Wann sind Sie zurück?', 'متى ترجع؟'),
    ],
    model: [
      'Liebe Vera,',
      'am Wochenende bin ich in Hannover. Kannst du bitte meine Katze füttern?',
      'Sie isst morgens und abends eine kleine Dose.',
      'Das Futter steht in der Küche.',
      'Am Sonntagabend bin ich zurück.',
      'Danke\nImen',
    ],
    modelTranslation: 'عزيزتي فيرا، سأكون في نهاية الأسبوع في هانوفر. هل يمكنك أن تطعمي قطّتي من فضلك؟ تأكل علبة صغيرة صباحاً ومساءً. الطعام في المطبخ. سأرجع مساء الأحد. شكراً، إيمان',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Meine Katze trinkt nur Wasser.',
        distractors: [
          'Mein Katze trinkt nur Wasser.',
          'Meine Katze trinken nur Wasser.',
          'Meine Katze nur trinkt Wasser.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[meine Katze]].',
      ),
    ],
    message: 'Liebe Imen,\ndeine Katze ist sehr lieb. Sie schläft jetzt ___ dem Sofa. Heute Morgen hat sie alles ___. Ich gebe ___ am Abend wieder Futter.\nBis Sonntag\nVera',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['für', 'nach'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[auf dem Sofa]].',
      ),
      WritingGap(
        answer: 'gegessen',
        distractors: ['essen', 'isst'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … gegessen]].',
      ),
      WritingGap(
        answer: 'ihr',
        distractors: ['sie', 'ihm'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich gebe ihr Futter.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-38',
    titleGerman: 'Ein Sprachpartner',
    title: 'شريك لغوي',
    situation: Phrase(
      'Sie lesen in der Zeitung: „Ich lerne Arabisch und suche einen Partner. Nina“. Schreiben Sie an Nina.',
      'قرأت في الجريدة أنّ [[Nina]] تتعلّم العربية وتبحث عن شريك للتدرّب. اكتب إليها.',
    ),
    points: [
      Phrase('Wer sind Sie?', 'من أنت؟'),
      Phrase('Was möchten Sie zusammen machen?', 'ماذا تريدان أن تفعلا معاً؟'),
      Phrase('Wann haben Sie Zeit?', 'متى لديك وقت؟'),
    ],
    model: [
      'Liebe Nina,',
      'ich heiße Hamdi, komme aus Tunesien und lerne Deutsch.',
      'Wir können zusammen sprechen: eine Stunde Arabisch und eine Stunde Deutsch.',
      'Ich habe am Dienstag und am Samstag Zeit.',
      'Und du?',
      'Viele Grüße\nHamdi',
    ],
    modelTranslation: 'عزيزتي نينا، اسمي حمدي، أنا من تونس وأتعلّم الألمانية. يمكننا أن نتحدّث معاً: ساعة بالعربية وساعة بالألمانية. لديّ وقت يومي الثلاثاء والسبت. وأنتِ؟ مع تحياتي، حمدي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich komme aus Algerien.',
        distractors: [
          'Ich komme von Algerien.',
          'Ich komme in Algerien.',
          'Ich komme aus algerisch.',
        ],
        optionsAreGerman: true,
        explanation: 'مع بلد الأصل نستعمل [[aus]]: [[aus Algerien]].',
      ),
    ],
    message: 'Hallo Hamdi,\ndanke für ___ E-Mail! Ich ___ schon ein bisschen Arabisch. Treffen wir uns am Samstag ___ Café?\nViele Grüße\nNina',
    gaps: [
      WritingGap(
        answer: 'deine',
        distractors: ['dein', 'deinen'],
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für deine E-Mail]].',
      ),
      WritingGap(
        answer: 'spreche',
        distractors: ['sprichst', 'spricht'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich spreche]].',
      ),
      WritingGap(
        answer: 'im',
        distractors: ['in', 'um'],
        explanation: '[[in + dem = im]] مع المكان: [[im Café]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-39',
    titleGerman: 'Ein gutes neues Jahr',
    title: 'سنة جديدة سعيدة',
    situation: Phrase(
      'Es ist Dezember. Schreiben Sie Ihren Freunden in Zürich eine Karte zum neuen Jahr.',
      'نحن في ديسمبر. اكتب إلى أصدقائك في زيورخ بطاقة بمناسبة السنة الجديدة.',
    ),
    points: [
      Phrase('Was wünschen Sie?', 'ماذا تتمنّى لهم؟'),
      Phrase('Wie war Ihr Jahr?', 'كيف كانت سنتك؟'),
      Phrase('Wann sehen Sie sich?', 'متى تلتقون؟'),
    ],
    model: [
      'Liebe Freunde,',
      'ich wünsche euch ein gutes neues Jahr und viel Glück!',
      'Mein Jahr war sehr schön: Ich habe Arbeit gefunden und lerne fleißig Deutsch.',
      'Im März komme ich nach Zürich.',
      'Liebe Grüße\nAnouar',
    ],
    modelTranslation: 'أصدقائي الأعزّاء، أتمنّى لكم سنة جديدة سعيدة وحظّاً كثيراً! كانت سنتي جميلة جداً: وجدت عملاً وأتعلّم الألمانية بجدّ. سآتي في مارس إلى زيورخ. مع محبّتي، أنور',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Im März besuche ich euch.',
        distractors: [
          'Im März ich besuche euch.',
          'Im März besuche ich ihr.',
          'Am März besuche ich euch.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الشهور والفصول نستعمل [[im]]: [[im März]].',
      ),
    ],
    message: 'Lieber Anouar,\nvielen Dank für die ___! Hier liegt viel Schnee und es ist ___. Wir freuen ___ auf dich!\nDeine Freunde aus Zürich',
    gaps: [
      WritingGap(
        answer: 'Karte',
        distractors: ['Brief', 'Karton'],
        explanation: 'بعد [[für]] يأتي [[Akkusativ]]: [[für die Karte]].',
      ),
      WritingGap(
        answer: 'kalt',
        distractors: ['kalte', 'kaltes'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Es ist kalt.]].',
      ),
      WritingGap(
        answer: 'uns',
        distractors: ['euch', 'wir'],
        explanation: 'ضمير الفعل الانعكاسي يوافق الفاعل: [[wir freuen uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-40',
    titleGerman: 'Stadtrundfahrt in Hamburg',
    title: 'جولة في هامبورغ',
    situation: Phrase(
      'Sie sind mit drei Freunden in Hamburg und möchten eine Stadtrundfahrt machen. Schreiben Sie an „Hafen-Tours“.',
      'أنت مع ثلاثة أصدقاء في [[Hamburg]] وتريدون أن تقوموا بجولة في المدينة. اكتب إلى [[Hafen-Tours]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wie viele Personen?', 'كم شخصاً؟'),
      Phrase('Fragen Sie: Sprache?', 'اسأل عن اللغة.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'wir sind vier Personen und möchten morgen eine Stadtrundfahrt machen.',
      'Wann beginnt die erste Tour und wie lange dauert sie?',
      'Gibt es die Tour auch auf Französisch?',
      'Mit freundlichen Grüßen\nRayen Cherif',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، نحن أربعة أشخاص ونريد أن نقوم غداً بجولة في المدينة. متى تبدأ الجولة الأولى وكم تستغرق؟ هل توجد الجولة بالفرنسية أيضاً؟ مع أطيب التحيات، ريان الشريف',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wie lange dauert die Fahrt?',
        distractors: [
          'Wie lange die Fahrt dauert?',
          'Wie lang dauern die Fahrt?',
          'Wann lange dauert die Fahrt?',
        ],
        optionsAreGerman: true,
        explanation: 'في السؤال: كلمة السؤال ثم الفعل ثم الفاعل: [[Wie lange dauert …?]].',
      ),
    ],
    message: 'Hallo Mama,\nHamburg ist toll! Gestern haben wir den Hafen ___. Heute gehen wir ___ ein Konzert. Es ist sehr ___, aber schön.\nLiebe Grüße\nRayen',
    gaps: [
      WritingGap(
        answer: 'gesehen',
        distractors: ['sehen', 'sieht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … gesehen]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['zu', 'nach'],
        explanation: 'مع الاتجاه يأتي بعد [[in]] الـ[[Akkusativ]]: [[in ein Konzert gehen]].',
      ),
      WritingGap(
        answer: 'windig',
        distractors: ['Wind', 'windige'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Es ist windig.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-41',
    titleGerman: 'Zimmer in der Jugendherberge',
    title: 'غرفة في بيت الشباب',
    situation: Phrase(
      'Sie möchten mit Ihrer Schwester in Freiburg übernachten. Schreiben Sie an die Jugendherberge.',
      'تريد أن تبيت مع أختك في [[Freiburg]]. اكتب إلى بيت الشباب.',
    ),
    points: [
      Phrase('Wann kommen Sie?', 'متى تأتي؟'),
      Phrase('Was für ein Zimmer brauchen Sie?', 'أيّ غرفة تحتاج؟'),
      Phrase('Fragen Sie: Frühstück?', 'اسأل عن الفطور.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'meine Schwester und ich kommen am 5. Mai nach Freiburg.',
      'Wir brauchen für zwei Nächte ein Zimmer mit zwei Betten.',
      'Ist das Frühstück im Preis inklusive?',
      'Mit freundlichen Grüßen\nNesrine Dridi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، نأتي أنا وأختي في 5 مايو إلى فرايبورغ. نحتاج إلى غرفة بسريرين لليلتين. هل الفطور ضمن السعر؟ مع أطيب التحيات، نسرين الدريدي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wir brauchen ein Zimmer mit Bad.',
        distractors: [
          'Wir brauchen einen Zimmer mit Bad.',
          'Wir brauchen ein Zimmer für Bad.',
          'Wir braucht ein Zimmer mit Bad.',
        ],
        optionsAreGerman: true,
        explanation: 'أداة المحايد لا تتغيّر في [[Akkusativ]]: [[ein Zimmer]].',
      ),
    ],
    message: 'Liebe Frau Dridi,\nwir haben noch ein Zimmer ___. Es kostet 58 Euro ___ Nacht. Das Frühstück gibt es ___ 7 bis 10 Uhr.\nViele Grüße\nIhr Team',
    gaps: [
      WritingGap(
        answer: 'frei',
        distractors: ['freie', 'freies'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[Das Zimmer ist frei.]].',
      ),
      WritingGap(
        answer: 'pro',
        distractors: ['zu', 'bei'],
        explanation: '[[pro]] تعني لكل واحد: [[58 Euro pro Nacht]].',
      ),
      WritingGap(
        answer: 'von',
        distractors: ['ab', 'seit'],
        explanation:
            '[[von … bis]] تحدّد البداية والنهاية: [[von 7 bis 10 Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-42',
    titleGerman: 'Den Führerschein machen',
    title: 'الحصول على رخصة القيادة',
    situation: Phrase(
      'Sie möchten den Führerschein machen. Schreiben Sie an die Fahrschule „Grün“.',
      'تريد أن تحصل على رخصة القيادة. اكتب إلى مدرسة القيادة [[Grün]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Fragen Sie: Welche Papiere?', 'اسأل عن الأوراق المطلوبة.'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich brauche für meine Arbeit einen Führerschein.',
      'Welche Papiere muss ich mitbringen und was kostet eine Fahrstunde?',
      'Kann ich die Prüfung auch auf Arabisch machen?',
      'Mit freundlichen Grüßen\nFadi Issa',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أحتاج إلى رخصة قيادة من أجل عملي. ما الأوراق التي يجب أن أُحضرها، وكم تكلّف ساعة القيادة؟ هل يمكنني أن أجتاز الامتحان بالعربية أيضاً؟ مع أطيب التحيات، فادي عيسى',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich brauche einen neuen Pass.',
        distractors: [
          'Ich brauche ein neuer Pass.',
          'Ich braucht einen neuen Pass.',
          'Ich brauche neuen einen Pass.',
        ],
        optionsAreGerman: true,
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Pass]].',
      ),
    ],
    message: 'Hallo Papa,\nich habe die Prüfung ___! Jetzt darf ich Auto ___. Kann ich am Samstag ___ Auto nehmen?\nLiebe Grüße\nFadi',
    gaps: [
      WritingGap(
        answer: 'geschafft',
        distractors: ['schaffen', 'schafft'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[habe … geschafft]].',
      ),
      WritingGap(
        answer: 'fahren',
        distractors: ['fahre', 'gefahren'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[Ich darf … fahren.]].',
      ),
      WritingGap(
        answer: 'dein',
        distractors: ['deine', 'deinen'],
        explanation: 'أداة المحايد لا تتغيّر في [[Akkusativ]]: [[dein Auto]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-43',
    titleGerman: 'Bellos Medikament',
    title: 'دواء بيلو',
    situation: Phrase(
      'Ihr Hund Bello ist krank. Schreiben Sie an die Tierärztin, Frau Doktor Ritter.',
      'كلبك [[Bello]] مريض. اكتب إلى الطبيبة البيطرية الدكتورة [[Ritter]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Seit wann?', 'منذ متى؟'),
      Phrase('Bitten Sie um einen Termin.', 'اطلب موعداً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Ritter,',
      'mein Hund Bello ist krank. Er frisst seit gestern nichts und ist sehr müde.',
      'Haben Sie heute noch einen Termin frei?',
      'Ich kann ab 15 Uhr kommen.',
      'Mit freundlichen Grüßen\nSyrine Kallel',
    ],
    modelTranslation: 'الدكتورة ريتر المحترمة، كلبي بيلو مريض. لا يأكل شيئاً منذ أمس وهو متعب جداً. هل لديك موعد خالٍ اليوم؟ يمكنني أن آتي ابتداءً من الثالثة. مع أطيب التحيات، سيرين القلال',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Hund ist seit gestern müde.',
        distractors: [
          'Der Hund ist für gestern müde.',
          'Der Hund sind seit gestern müde.',
          'Der Hund seit gestern ist müde.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[seit gestern]].',
      ),
    ],
    message: 'Liebe Frau Kallel,\ngeben Sie Bello die Tabletten ___ dem Essen. Er ___ viel trinken. ___ Sie mich morgen bitte an!\nViele Grüße\nDr. Ritter',
    gaps: [
      WritingGap(
        answer: 'nach',
        distractors: ['seit', 'für'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[nach dem Essen]].',
      ),
      WritingGap(
        answer: 'muss',
        distractors: ['müssen', 'musst'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[er muss]].',
      ),
      WritingGap(
        answer: 'Rufen',
        distractors: ['Ruft', 'Rufe'],
        explanation: 'الأمر الرسمي: المصدر ثم [[Sie]]: [[Rufen Sie … an!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-44',
    titleGerman: 'Ich komme zum Elternabend',
    title: 'سآتي إلى اجتماع الأهل',
    situation: Phrase(
      'Die Schule lädt zum Elternabend ein. Schreiben Sie an die Lehrerin, Frau Kaiser.',
      'تدعو المدرسة إلى اجتماع الأهل. اكتب إلى المعلّمة السيدة [[Kaiser]].',
    ),
    points: [
      Phrase('Kommen Sie?', 'هل ستأتي؟'),
      Phrase(
        'Sie sprechen nicht so gut Deutsch. Was brauchen Sie?',
        'لا تتكلّم الألمانية جيّداً. ماذا تحتاج؟',
      ),
      Phrase('Fragen Sie: Wie lange?', 'اسأل عن المدّة.'),
    ],
    model: [
      'Liebe Frau Kaiser,',
      'danke für die Einladung. Ich komme gern zum Elternabend.',
      'Mein Deutsch ist noch nicht so gut. Kann meine Schwester mitkommen und übersetzen?',
      'Wie lange dauert der Abend?',
      'Viele Grüße\nWafa Ferjani',
    ],
    modelTranslation: 'عزيزتي السيدة كايزر، شكراً على الدعوة. سآتي بكل سرور إلى اجتماع الأهل. لغتي الألمانية ليست جيّدة جداً بعد. هل يمكن لأختي أن تأتي معي وتترجم؟ كم تستغرق الأمسية؟ مع تحياتي، وفاء الفرجاني',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Liebe Frau Kaiser,',
        distractors: [
          'Lieber Frau Kaiser,',
          'Liebe Kaiser Frau,',
          'Liebes Frau Kaiser,',
        ],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Liebe Eltern,\nder Elternabend ist am 9. November ___ 19 Uhr. Wir sprechen ___ die Klassenfahrt. Bitte ___ Sie das Formular mit.\nViele Grüße\nEva Kaiser',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um 19 Uhr]].',
      ),
      WritingGap(
        answer: 'über',
        distractors: ['für', 'mit'],
        explanation: 'موضوع الكلام بعد [[sprechen]] يأتي مع [[über]] و[[Akkusativ]]: [[über die Klassenfahrt sprechen]].',
      ),
      WritingGap(
        answer: 'bringen',
        distractors: ['bringt', 'bring'],
        explanation: 'الأمر الرسمي: المصدر ثم [[Sie]]: [[Bringen Sie … mit!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-45',
    titleGerman: 'Es war ein tolles Fest',
    title: 'كانت حفلة رائعة',
    situation: Phrase(
      'Gestern waren Sie auf der Party von Ihrer Freundin Rosa. Schreiben Sie ihr.',
      'كنت أمس في حفلة صديقتك [[Rosa]]. اكتب إليها.',
    ),
    points: [
      Phrase('Danken Sie Rosa.', 'اشكر روزا.'),
      Phrase('Was war besonders gut?', 'ما الذي كان جميلاً جداً؟'),
      Phrase('Was haben Sie vergessen?', 'ماذا نسيت عندها؟'),
    ],
    model: [
      'Liebe Rosa,',
      'vielen Dank für den schönen Abend! Die Musik war super und das Essen hat toll geschmeckt.',
      'Ich habe meine Jacke vergessen. Sie ist braun.',
      'Kann ich sie morgen abholen?',
      'Liebe Grüße\nChokri',
    ],
    modelTranslation: 'عزيزتي روزا، شكراً جزيلاً على الأمسية الجميلة! كانت الموسيقى رائعة، وكان الأكل لذيذاً جداً. نسيت سترتي عندك. هي بنّية. هل يمكنني أن آخذها غداً؟ مع محبّتي، شكري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das Essen war sehr lecker.',
        distractors: [
          'Das Essen waren sehr lecker.',
          'Das Essen hat sehr lecker.',
          'Das Essen sehr lecker war.',
        ],
        optionsAreGerman: true,
        explanation: 'ماضي [[sein]] هو [[war]]: [[das Essen war]].',
      ),
    ],
    message: 'Lieber Chokri,\ndeine Jacke ist hier! ___ hängt im Flur. Ich bin morgen ___ 17 Uhr zu Hause. Wir haben viel ___!\nLiebe Grüße\nRosa',
    gaps: [
      WritingGap(
        answer: 'Sie',
        distractors: ['Er', 'Es'],
        explanation: 'الضمير يوافق جنس الاسم: [[die Jacke → sie]].',
      ),
      WritingGap(
        answer: 'ab',
        distractors: ['von', 'im'],
        explanation: '[[ab]] تعني من هذا الوقت فما بعده: [[ab 17 Uhr]].',
      ),
      WritingGap(
        answer: 'getanzt',
        distractors: ['tanzen', 'tanzt'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[haben … getanzt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-46',
    titleGerman: 'Eine Leiter leihen',
    title: 'استعارة سلّم',
    situation: Phrase(
      'Sie möchten eine Lampe aufhängen und haben keine Leiter. Schreiben Sie an Ihren Nachbarn, Herrn Sommer.',
      'تريد أن تعلّق مصباحاً وليس عندك سلّم. اكتب إلى جارك السيد [[Sommer]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann brauchen Sie die Leiter?', 'متى تحتاج إلى السلّم؟'),
      Phrase('Wann bringen Sie sie zurück?', 'متى تعيده؟'),
    ],
    model: [
      'Lieber Herr Sommer,',
      'ich habe eine neue Lampe für die Küche, aber keine Leiter.',
      'Kann ich Ihre Leiter am Samstagvormittag haben?',
      'Ich bringe sie am Mittag zurück.',
      'Vielen Dank!',
      'Viele Grüße\nTahar Mabrouk',
    ],
    modelTranslation: 'عزيزي السيد زومر، عندي مصباح جديد للمطبخ، لكن ليس عندي سلّم. هل يمكنني أن آخذ سلّمك صباح السبت؟ سأعيده ظهراً. شكراً جزيلاً! مع تحياتي، الطاهر مبروك',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Lieber Herr Sommer,',
        distractors: [
          'Liebe Herr Sommer,',
          'Lieber Sommer Herr,',
          'Liebe Herrn Sommer,',
        ],
        optionsAreGerman: true,
        explanation:
            'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، والفاصلة بعد الاسم.',
      ),
    ],
    message: 'Lieber Herr Mabrouk,\nSie können die Leiter gern haben. Ich bin ___ Samstag nicht da, aber ___ Frau gibt Ihnen den Schlüssel ___ Keller.\nViele Grüße\nJürgen Sommer',
    gaps: [
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Samstag]].',
      ),
      WritingGap(
        answer: 'meine',
        distractors: ['mein', 'meiner'],
        explanation: 'أداة الملكية توافق صاحبها، ونهايتها توافق الاسم بعدها: [[meine Frau]].',
      ),
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'nach'],
        explanation: '[[zu + dem = zum]] مع المذكّر والمحايد: [[der Schlüssel zum Keller]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-47',
    titleGerman: 'Arbeit im Supermarkt',
    title: 'عمل في السوبرماركت',
    situation: Phrase(
      'Sie lesen: „Supermarkt Frisch sucht Verkäufer, 20 Stunden pro Woche“. Schreiben Sie an den Supermarkt.',
      'قرأت أنّ سوبرماركت [[Frisch]] يبحث عن بائعين، 20 ساعة في الأسبوع. اكتب إليه.',
    ),
    points: [
      Phrase('Wer sind Sie?', 'من أنت؟'),
      Phrase('Wann können Sie arbeiten?', 'متى يمكنك أن تعمل؟'),
      Phrase('Fragen Sie: Wann beginnen?', 'اسأل عن موعد البداية.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich bin 24 Jahre alt und suche Arbeit als Verkäuferin.',
      'Ich kann jeden Tag am Vormittag arbeiten.',
      'Ich habe schon in einer Bäckerei gearbeitet.',
      'Wann kann ich beginnen?',
      'Mit freundlichen Grüßen\nRym Zouari',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، عمري 24 سنة وأبحث عن عمل بائعةً. يمكنني أن أعمل كل يوم قبل الظهر. عملت من قبل في مخبز. متى يمكنني أن أبدأ؟ مع أطيب التحيات، ريم الزواري',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich habe in einem Hotel gearbeitet.',
        distractors: [
          'Ich bin in einem Hotel gearbeitet.',
          'Ich habe gearbeitet in einem Hotel.',
          'Ich habe in einem Hotel arbeiten.',
        ],
        optionsAreGerman: true,
        explanation:
            'الماضي بـ[[haben]] مع أغلب الأفعال: [[Ich habe … gearbeitet.]].',
      ),
    ],
    message: 'Liebe Frau Zouari,\ndanke für Ihre E-Mail. Wir möchten ___ gern kennenlernen. Können Sie am Montag ___ zehn Uhr kommen? Bitte bringen Sie Ihren ___ mit.\nViele Grüße\nUwe Frisch',
    gaps: [
      WritingGap(
        answer: 'Sie',
        distractors: ['Ihnen', 'Ihr'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[Wir möchten Sie kennenlernen.]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['am', 'im'],
        explanation: 'مع الساعة نستعمل [[um]]: [[um zehn Uhr]].',
      ),
      WritingGap(
        answer: 'Lebenslauf',
        distractors: ['Papiere', 'Foto'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[Ihren Lebenslauf]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-48',
    titleGerman: 'Ein Taxi zum Flughafen',
    title: 'سيارة أجرة إلى المطار',
    situation: Phrase(
      'Sie fliegen am Mittwoch sehr früh und brauchen ein Taxi. Schreiben Sie an „Taxi Krause“.',
      'تسافر بالطائرة يوم الأربعاء مبكّراً جداً وتحتاج إلى سيارة أجرة. اكتب إلى [[Taxi Krause]].',
    ),
    points: [
      Phrase('Wann und wohin?', 'متى وإلى أين؟'),
      Phrase('Wie viele Personen und Koffer?', 'كم شخصاً وكم حقيبة؟'),
      Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
    ],
    model: [
      'Sehr geehrte Damen und Herren,',
      'ich brauche am Mittwoch um 4.30 Uhr ein Taxi zum Flughafen.',
      'Wir sind drei Personen und haben vier Koffer.',
      'Unsere Adresse ist Bergstraße 21.',
      'Was kostet die Fahrt?',
      'Mit freundlichen Grüßen\nLotfi Gabsi',
    ],
    modelTranslation: 'السيدات والسادة المحترمون، أحتاج يوم الأربعاء في الرابعة والنصف صباحاً إلى سيارة أجرة إلى المطار. نحن ثلاثة أشخاص ومعنا أربع حقائب. عنواننا شارع الجبل رقم 21. كم تكلّف الرحلة؟ مع أطيب التحيات، لطفي القابسي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Unser Flug geht um sechs Uhr.',
        distractors: [
          'Unsere Flug geht um sechs Uhr.',
          'Unser Flug geht am sechs Uhr.',
          'Unser Flug gehen um sechs Uhr.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الساعة نستعمل [[um]]: [[um sechs Uhr]].',
      ),
    ],
    message: 'Hallo Schwester,\nwir ___ gut angekommen! Der Flug hat zwei Stunden ___. Das Hotel liegt direkt ___ Strand.\nLiebe Grüße\nLotfi',
    gaps: [
      WritingGap(
        answer: 'sind',
        distractors: ['haben', 'ist'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[wir sind angekommen]].',
      ),
      WritingGap(
        answer: 'gedauert',
        distractors: ['dauert', 'dauern'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … gedauert]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[am Strand (an dem Strand)]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-49',
    titleGerman: 'Ein Praktikum im Hotel',
    title: 'تدريب عملي في فندق',
    situation: Phrase(
      'Sie möchten im Sommer ein Praktikum im „Hotel Seeblick“ machen. Schreiben Sie an Herrn Fischer.',
      'تريد أن تقوم في الصيف بتدريب عملي في [[Hotel Seeblick]]. اكتب إلى السيد [[Fischer]].',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann haben Sie Zeit?', 'متى لديك وقت؟'),
      Phrase('Welche Sprachen sprechen Sie?', 'أيّ لغات تتكلّم؟'),
    ],
    model: [
      'Sehr geehrter Herr Fischer,',
      'ich lerne Koch und möchte bei Ihnen ein Praktikum machen.',
      'Ich habe im Juli und im August Zeit.',
      'Ich spreche Arabisch, Französisch und ein bisschen Deutsch.',
      'Mit freundlichen Grüßen\nHazem Turki',
    ],
    modelTranslation: 'السيد فيشر المحترم، أتعلّم مهنة الطبخ وأريد أن أقوم عندكم بتدريب عملي. لديّ وقت في يوليو وأغسطس. أتكلّم العربية والفرنسية وقليلاً من الألمانية. مع أطيب التحيات، حازم التركي',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ تحية صحيحة في هذه الرسالة؟',
        answer: 'Sehr geehrter Herr Fischer,',
        distractors: [
          'Sehr geehrte Herr Fischer,',
          'Sehr geehrter Fischer Herr,',
          'Lieber Herr Hotel,',
        ],
        optionsAreGerman: true,
        explanation: 'رسالة رسمية: [[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]]، ثم اسم العائلة.',
      ),
    ],
    message: 'Lieber Hazem,\ndu kannst ___ 1. Juli anfangen. Du arbeitest fünf ___ pro Woche. Hast du noch ___?\nViele Grüße\nPeter Fischer',
    gaps: [
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am 1. Juli]].',
      ),
      WritingGap(
        answer: 'Tage',
        distractors: ['Tag', 'Tagen'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[fünf Tage]].',
      ),
      WritingGap(
        answer: 'Fragen',
        distractors: ['Frage', 'Fragt'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[Hast du noch Fragen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-50',
    titleGerman: 'Eine Überraschung für Sara',
    title: 'مفاجأة لسارة',
    situation: Phrase(
      'Ihre Freundin Sara wird 25. Sie planen eine Überraschung. Schreiben Sie an Saras Bruder Jakob.',
      'صديقتك [[Sara]] ستبلغ 25 سنة، وتخطّط لمفاجأة. اكتب إلى أخيها [[Jakob]].',
    ),
    points: [
      Phrase('Was planen Sie?', 'ما الذي تخطّط له؟'),
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Was soll Jakob machen?', 'ماذا تريد من ياكوب؟'),
    ],
    model: [
      'Lieber Jakob,',
      'Sara wird am Freitag 25 und wir machen eine Party für sie!',
      'Alle kommen um 18 Uhr zu mir.',
      'Kannst du mit Sara um halb sieben kommen?',
      'Sag ihr bitte nichts!',
      'Bis Freitag\nWided',
    ],
    modelTranslation: 'عزيزي ياكوب، تبلغ سارة 25 سنة يوم الجمعة، وسنقيم لها حفلة! يأتي الجميع إليّ في السادسة مساءً. هل يمكنك أن تأتي مع سارة في السادسة والنصف؟ لا تقل لها شيئاً من فضلك! إلى يوم الجمعة، وداد',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sag deiner Schwester bitte nichts!',
        distractors: [
          'Sagst deiner Schwester bitte nichts!',
          'Sag deine Schwester bitte nichts!',
          'Sagen du deiner Schwester nichts!',
        ],
        optionsAreGerman: true,
        explanation:
            'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Sag … nichts!]].',
      ),
    ],
    message: 'Liebe Wided,\ndas ist eine tolle ___! Sara freut sich bestimmt. Ich bringe eine Torte ___. Wie viele Leute ___?\nViele Grüße\nJakob',
    gaps: [
      WritingGap(
        answer: 'Idee',
        distractors: ['Ideen', 'Ideal'],
        explanation: 'بعد [[ein / eine]] يأتي الاسم في المفرد: [[eine Idee]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['an', 'aus'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich bringe … mit.]].',
      ),
      WritingGap(
        answer: 'kommen',
        distractors: ['kommt', 'komme'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Wie viele Leute kommen?]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-51',
    titleGerman: 'Zusammen zur Arbeit fahren',
    title: 'نذهب إلى العمل معاً',
    situation: Phrase(
      'Ihre Kollegin Ute wohnt in Ihrer Straße und fährt mit dem Auto zur Arbeit. Schreiben Sie ihr.',
      'زميلتك [[Ute]] تسكن في شارعك وتذهب إلى العمل بالسيارة. اكتب إليها.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann beginnen Sie?', 'متى تبدأ العمل؟'),
      Phrase('Was bezahlen Sie?', 'ماذا تدفع؟'),
    ],
    model: [
      'Liebe Ute,',
      'ich fahre immer mit dem Bus zur Arbeit, das dauert eine Stunde.',
      'Kann ich mit dir fahren? Wir beginnen beide um acht.',
      'Ich bezahle gern einen Teil vom Benzin.',
      'Viele Grüße\nZouhair',
    ],
    modelTranslation: 'عزيزتي أوته، أذهب دائماً إلى العمل بالحافلة، ويستغرق ذلك ساعة. هل يمكنني أن أذهب معك؟ نبدأ نحن الاثنين في الثامنة. أدفع بكل سرور جزءاً من ثمن البنزين. مع تحياتي، زهير',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich fahre mit dem Auto.',
        distractors: [
          'Ich fahre mit das Auto.',
          'Ich fahre bei dem Auto.',
          'Ich fahre mit den Auto.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit dem Auto]].',
      ),
    ],
    message: 'Lieber Zouhair,\ngern! Ich fahre jeden Morgen um halb acht ___. Wir treffen uns ___ dem Haus Nummer 12. ___ bitte pünktlich!\nBis morgen\nUte',
    gaps: [
      WritingGap(
        answer: 'los',
        distractors: ['auf', 'zu'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich fahre … los.]].',
      ),
      WritingGap(
        answer: 'vor',
        distractors: ['um', 'für'],
        explanation: 'بعد هذا الحرف يأتي [[Dativ]] هنا: [[vor dem Haus]].',
      ),
      WritingGap(
        answer: 'Sei',
        distractors: ['Bist', 'Sein'],
        explanation:
            'الأمر مع [[du]] بلا ضمير وبلا [[-st]]: [[Sei pünktlich!]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-52',
    titleGerman: 'Tschüs, lieber Kurs!',
    title: 'وداعاً يا دورتنا!',
    situation: Phrase(
      'Der Deutschkurs ist zu Ende. Sie möchten mit allen essen gehen. Schreiben Sie an die Gruppe.',
      'انتهت دورة الألمانية، وتريد أن تذهب مع الجميع لتناول الطعام. اكتب إلى المجموعة.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann und wo?', 'متى وأين؟'),
      Phrase('Bis wann antworten?', 'حتى متى يجيبون؟'),
    ],
    model: [
      'Hallo zusammen,',
      'unser Kurs ist zu Ende. Es war eine schöne Zeit mit euch!',
      'Gehen wir am Donnerstag zusammen essen?',
      'Ich kenne ein gutes Restaurant am Hafen.',
      'Bitte antwortet bis Dienstag!',
      'Viele Grüße\nMaha',
    ],
    modelTranslation: 'مرحباً جميعاً، انتهت دورتنا. كان وقتاً جميلاً معكم! هل نذهب يوم الخميس معاً لتناول الطعام؟ أعرف مطعماً جيّداً عند الميناء. أجيبوا حتى يوم الثلاثاء من فضلكم! مع تحياتي، مها',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Bitte antwortet bis Montag!',
        distractors: [
          'Bitte antworten ihr bis Montag!',
          'Bitte antwortest bis Montag!',
          'Bitte bis Montag antwortet ihr!',
        ],
        optionsAreGerman: true,
        explanation: 'الأمر مع [[ihr]] مثل المضارع، بلا ضمير: [[Antwortet bis Montag!]].',
      ),
    ],
    message: 'Liebe Maha,\nich komme gern ___! Der Kurs hat mir viel Spaß ___. Lernst du ___ B1 weiter?\nViele Grüße\nIgor',
    gaps: [
      WritingGap(
        answer: 'mit',
        distractors: ['ab', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich komme … mit.]].',
      ),
      WritingGap(
        answer: 'gemacht',
        distractors: ['machen', 'macht'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … gemacht]].',
      ),
      WritingGap(
        answer: 'bis',
        distractors: ['um', 'seit'],
        explanation: '[[bis]] تحدّد النهاية: [[bis B1]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-53',
    titleGerman: 'Das Buch von Anton',
    title: 'كتاب أنطون',
    situation: Phrase(
      'Sie haben noch ein Buch von Ihrem Freund Anton. Schreiben Sie ihm.',
      'ما زال عندك كتاب من صديقك [[Anton]]. اكتب إليه.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wie war das Buch?', 'كيف كان الكتاب؟'),
      Phrase('Wann geben Sie es zurück?', 'متى تعيده؟'),
    ],
    model: [
      'Hallo Anton,',
      'ich habe noch dein Buch. Es war sehr spannend, ich habe es in drei Tagen gelesen!',
      'Ich gebe es dir am Montag im Büro zurück.',
      'Hast du noch andere Krimis?',
      'Viele Grüße\nNajla',
    ],
    modelTranslation: 'مرحباً أنطون، ما زال كتابك عندي. كان مشوّقاً جداً، وقد قرأته في ثلاثة أيام! سأعيده إليك يوم الاثنين في المكتب. هل عندك قصص بوليسية أخرى؟ مع تحياتي، نجلاء',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich gebe dir das Buch morgen.',
        distractors: [
          'Ich gebe dich das Buch morgen.',
          'Ich geben dir das Buch morgen.',
          'Ich dir gebe das Buch morgen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ich gebe dir das Buch.]].',
      ),
    ],
    message: 'Liebe Najla,\nich habe zu Hause viele ___. Du kannst ___ gern lesen. Komm doch am Sonntag und trink einen Tee ___ uns!\nLiebe Grüße\nAnton',
    gaps: [
      WritingGap(
        answer: 'Bücher',
        distractors: ['Buch', 'Buchs'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[viele Bücher]].',
      ),
      WritingGap(
        answer: 'sie',
        distractors: ['ihnen', 'ihr'],
        explanation: 'ضمير المفعول به في [[Akkusativ]]: [[die Bücher → sie]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['für', 'nach'],
        explanation: 'بعد [[mit]] يأتي [[Dativ]] دائماً: [[mit uns]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-54',
    titleGerman: 'Dein Kuchen war so gut!',
    title: 'كعكتك كانت لذيذة!',
    situation: Phrase(
      'Ihre Freundin Emilia hat einen Kuchen gebacken und Sie möchten das Rezept haben. Schreiben Sie ihr.',
      'خبزت صديقتك [[Emilia]] كعكة، وتريد أن تحصل على الوصفة. اكتب إليها.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Für wen backen Sie?', 'لمن تخبز؟'),
      Phrase('Fragen Sie: Was kaufen?', 'اسأل ماذا يجب أن تشتري.'),
    ],
    model: [
      'Liebe Emilia,',
      'dein Apfelkuchen war so lecker! Kannst du mir bitte das Rezept schicken?',
      'Am Samstag kommen meine Eltern und ich möchte für sie backen.',
      'Was muss ich einkaufen?',
      'Liebe Grüße\nKhadija',
    ],
    modelTranslation: 'عزيزتي إيميليا، كانت كعكة التفاح لذيذة جداً! هل يمكنك أن ترسلي إليّ الوصفة من فضلك؟ يأتي والداي يوم السبت وأريد أن أخبز لهما. ماذا يجب أن أشتري؟ مع محبّتي، خديجة',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich backe einen Kuchen für dich.',
        distractors: [
          'Ich backe ein Kuchen für dich.',
          'Ich backe einen Kuchen für dir.',
          'Ich einen Kuchen backe für dich.',
        ],
        optionsAreGerman: true,
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[einen Kuchen]].',
      ),
    ],
    message: 'Liebe Khadija,\ndu brauchst fünf ___ und 200 Gramm Zucker. Der Kuchen ___ 40 Minuten im Ofen. Schmeckt er ___ Eltern?\nViele Grüße\nEmilia',
    gaps: [
      WritingGap(
        answer: 'Äpfel',
        distractors: ['Apfel', 'Apfels'],
        explanation: 'مع أكثر من واحد نستعمل الجمع: [[fünf Äpfel]].',
      ),
      WritingGap(
        answer: 'bleibt',
        distractors: ['bleiben', 'bleibe'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Kuchen bleibt]].',
      ),
      WritingGap(
        answer: 'deinen',
        distractors: ['deine', 'dein'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Er schmeckt deinen Eltern.]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-55',
    titleGerman: 'Zu laut in der Nacht',
    title: 'ضجيج في الليل',
    situation: Phrase(
      'Ihr Nachbar Moritz hört nachts laut Musik und Sie können nicht schlafen. Schreiben Sie ihm.',
      'جارك [[Moritz]] يسمع موسيقى عالية في الليل ولا تستطيع أن تنام. اكتب إليه.',
    ),
    points: [
      Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
      Phrase('Wann stehen Sie auf?', 'متى تستيقظ؟'),
      Phrase('Was soll Moritz machen?', 'ماذا تريد من موريتس؟'),
    ],
    model: [
      'Hallo Moritz,',
      'deine Musik ist nachts sehr laut und ich kann nicht schlafen.',
      'Ich stehe jeden Tag um fünf Uhr auf.',
      'Kannst du die Musik bitte ab 22 Uhr leise machen?',
      'Danke und viele Grüße\nRaouf',
    ],
    modelTranslation: 'مرحباً موريتس، موسيقاك عالية جداً في الليل ولا أستطيع أن أنام. أستيقظ كل يوم في الخامسة. هل يمكنك أن تخفض صوت الموسيقى ابتداءً من العاشرة من فضلك؟ شكراً ومع تحياتي، رؤوف',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich stehe um sechs Uhr auf.',
        distractors: [
          'Ich aufstehe um sechs Uhr.',
          'Ich stehe auf um sechs Uhr auf.',
          'Ich stehen um sechs Uhr auf.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich stehe … auf.]].',
      ),
    ],
    message: 'Lieber Raouf,\nes ___ mir leid! Das habe ich nicht gewusst. Heute mache ich die Musik früher ___. Komm doch ___ Freitag zum Essen!\nViele Grüße\nMoritz',
    gaps: [
      WritingGap(
        answer: 'tut',
        distractors: ['tun', 'tust'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[es tut mir leid]].',
      ),
      WritingGap(
        answer: 'aus',
        distractors: ['zu', 'mit'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Ich mache … aus.]].',
      ),
      WritingGap(
        answer: 'am',
        distractors: ['im', 'um'],
        explanation: 'مع الأيام والتواريخ نستعمل [[am]]: [[am Freitag]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-2-56',
    titleGerman: 'Gute Besserung, Jonas!',
    title: 'أتمنّى لك الشفاء يا يوناس!',
    situation: Phrase(
      'Ihr Freund Jonas ist im Krankenhaus. Schreiben Sie ihm.',
      'صديقك [[Jonas]] في المستشفى. اكتب إليه.',
    ),
    points: [
      Phrase('Fragen Sie: Wie geht es ihm?', 'اسأل عن حاله.'),
      Phrase('Wann besuchen Sie ihn?', 'متى تزوره؟'),
      Phrase('Was bringen Sie mit?', 'ماذا تُحضر معك؟'),
    ],
    model: [
      'Lieber Jonas,',
      'wie geht es dir heute? Hast du noch Schmerzen?',
      'Ich besuche dich morgen um 15 Uhr und bringe dir Obst und zwei Bücher mit.',
      'Brauchst du noch etwas?',
      'Gute Besserung!\nDein Seif',
    ],
    modelTranslation: 'عزيزي يوناس، كيف حالك اليوم؟ هل ما زال عندك ألم؟ سأزورك غداً في الثالثة بعد الظهر وأُحضر لك فاكهة وكتابين. هل تحتاج إلى شيء آخر؟ أتمنّى لك الشفاء! صديقك سيف',
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wie geht es dir heute?',
        distractors: [
          'Wie geht es dich heute?',
          'Wie gehst du dir heute?',
          'Wie es geht dir heute?',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Wie geht es dir?]].',
      ),
    ],
    message: 'Hallo Seif,\ndanke, es geht mir schon ___! Der Arzt sagt, ich darf am Montag nach ___. Bringst du mir bitte ___ Zeitung mit?\nViele Grüße\nJonas',
    gaps: [
      WritingGap(
        answer: 'besser',
        distractors: ['gut besser', 'guter'],
        explanation:
            'المقارنة من [[gut]] هي [[besser]]: [[Es geht mir besser.]].',
      ),
      WritingGap(
        answer: 'Hause',
        distractors: ['Haus', 'Häuser'],
        explanation:
            '[[nach Hause]] للاتجاه، و[[zu Hause]] للمكان: [[nach Hause]].',
      ),
      WritingGap(
        answer: 'eine',
        distractors: ['einen', 'ein'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[eine Zeitung]].',
      ),
    ],
  ),
];

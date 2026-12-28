import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية استمارات A1: مع الثلاث الأوائل، وحدة لكل نهار من الـ56.
const schreibenA1Part1Daily = [
  WritingUnit(
    id: 'schreiben-a1-1-04',
    titleGerman: 'Mitglied in der Bibliothek',
    title: 'عضوية في المكتبة',
    situation: Phrase(
      'Ihre Freundin Elena Petrova kommt aus Bulgarien und wohnt in Mainz, Rosenweg 7. Sie ist am 3. August 1995 geboren und Lehrerin von Beruf. Ihre Telefonnummer ist 06131 44 20 15. Sie möchte Bücher ausleihen. Der Ausweis kostet zehn Euro und Elena hat kein Bargeld, sie bezahlt mit Karte.',
      'صديقتك [[Elena Petrova]] من بلغاريا وتسكن في [[Mainz]]، في [[Rosenweg]] رقم 7. وُلدت في 3 أغسطس 1995، ومهنتها معلّمة. رقم هاتفها 06131 44 20 15. تريد أن تستعير كتباً. ثمن البطاقة عشرة يورو، وليس معها نقود، فتدفع بالبطاقة.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Petrova'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Elena Petrova]].',
      ),
      WritingField('Vorname', 'الاسم الشخصي', given: 'Elena'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '03.08.1995',
          '3.8.1995',
          '03.08.95',
          '3.8.95',
          '3. August 1995',
          '3 August 1995',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 3. August 1995 geboren]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Rosenweg 7',
      ),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Mainz'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Mainz]].',
      ),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Lehrerin'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[Lehrerin von Beruf]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Familienname]]؟',
        answer: 'Kowalski',
        distractors: ['Anna', 'Warschau', 'polnisch'],
        optionsAreGerman: true,
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-05',
    titleGerman: 'Ein Bankkonto',
    title: 'حساب في المصرف',
    situation: Phrase(
      'Ihr Nachbar Diego Ramos möchte ein Konto eröffnen. Er ist am 22. Januar 1990 in Lima geboren und kommt aus Peru. Er ist verheiratet und hat zwei Töchter und einen Sohn. Diego arbeitet als Fahrer bei der Firma Lenz. Er wohnt in 04109 Leipzig, Am Ring 16.',
      'جارك [[Diego Ramos]] يريد أن يفتح حساباً. وُلد في 22 يناير 1990 في ليما وهو من البيرو. هو متزوّج وعنده بنتان وابن. يعمل سائقاً في شركة [[Lenz]]. يسكن في 04109 [[Leipzig]]، [[Am Ring]] رقم 16.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Diego Ramos'),
      WritingField(
        'Geburtsort',
        'مكان الميلاد',
        answers: ['Lima'],
        explanation: '[[geboren in]] هو مكان الميلاد، لا مكان السكن الآن: [[in Lima geboren]].',
      ),
      WritingField('Heimatland', 'البلد الأصلي', given: 'Peru'),
      WritingField(
        'Familienstand (ledig / verheiratet)',
        'الحالة العائلية (أعزب / متزوّج)',
        answers: ['verheiratet'],
        explanation: '[[verheiratet]] لمن له زوج أو زوجة، و[[ledig]] لغير المتزوّج: [[Er ist verheiratet]].',
      ),
      WritingField(
        'Zahl der Kinder',
        'عدد الأطفال',
        answers: ['3', 'drei'],
        explanation: '[[Zahl]] يعني العدد: نعدّ الأبناء والبنات معاً: [[zwei Töchter und einen Sohn]].',
      ),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['04109'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 04109 Leipzig]].',
      ),
      WritingField(
        'Firma',
        'الشركة',
        answers: ['Lenz', 'Firma Lenz'],
        explanation:
            'بعد [[arbeiten bei]] يأتي اسم الشركة: [[bei der Firma Lenz]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Familienstand]]؟',
        answer: 'ledig',
        distractors: ['zwei Kinder', 'Hamburg', '35 Jahre'],
        optionsAreGerman: true,
        explanation:
            '[[verheiratet]] لمن له زوج أو زوجة، و[[ledig]] لغير المتزوّج.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-06',
    titleGerman: 'Zugticket nach Berlin',
    title: 'تذكرة قطار إلى برلين',
    situation: Phrase(
      'Ihre Kollegin Jasmin Vogt fährt am 12. April von Kassel nach Berlin. Ihr Mann und ihr Sohn Emil, sechs Jahre alt, kommen mit. Sie möchten um neun Uhr abfahren. Am 15. April fahren sie wieder nach Hause. Jasmin bezahlt das Ticket bar.',
      'زميلتك [[Jasmin Vogt]] تسافر في 12 أبريل من [[Kassel]] إلى [[Berlin]]. يأتي معها زوجها وابنها [[Emil]]، وعمره ست سنوات. يريدون أن ينطلقوا في التاسعة. يرجعون إلى البيت في 15 أبريل. تدفع [[Jasmin]] ثمن التذكرة نقداً.',
    ),
    fields: [
      WritingField(
        'Abfahrt in',
        'مكان الانطلاق',
        answers: ['Kassel'],
        explanation: '[[von … nach]]: المدينة بعد [[von]] هي مكان الانطلاق: [[von Kassel nach Berlin]].',
      ),
      WritingField('Reiseziel', 'وجهة السفر', given: 'Berlin'),
      WritingField('Datum', 'التاريخ', given: '12.04.'),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['9 Uhr', '9.00 Uhr', '9:00', '9.00', '9', 'neun Uhr'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um neun Uhr]].',
      ),
      WritingField(
        'Erwachsene',
        'عدد البالغين',
        answers: ['2', 'zwei'],
        explanation: '[[Erwachsene]] هم من بلغوا 18 سنة، والأطفال لا يُحسبون هنا: [[Jasmin … Ihr Mann]].',
      ),
      WritingField(
        'Hin und zurück (ja / nein)',
        'ذهاب وإياب (نعم / لا)',
        answers: ['ja'],
        explanation:
            'من يرجع أيضاً يكتب [[ja]]: [[fahren sie wieder nach Hause]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt das Ticket bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Hin und zurück]]؟',
        answer: 'nein',
        distractors: ['München', '3 Personen', '12 Uhr'],
        optionsAreGerman: true,
        explanation: 'من يرجع أيضاً يكتب [[ja]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-07',
    titleGerman: 'Beim neuen Arzt',
    title: 'عند الطبيب الجديد',
    situation: Phrase(
      'Ihr Freund Amadou Diallo geht zum ersten Mal zu Doktor Heine. Er ist 41 Jahre alt und Koch. Seit drei Tagen tut sein Rücken weh. Er nimmt keine Medikamente. Amadou ist bei der „Nordkasse“ versichert. Seine Frau heißt Aissatou, man kann sie im Notfall anrufen.',
      'صديقك [[Amadou Diallo]] يذهب لأوّل مرّة إلى الدكتور [[Heine]]. عمره 41 سنة وهو طبّاخ. يؤلمه ظهره منذ ثلاثة أيام. لا يأخذ أدوية. هو مؤمّن لدى [[Nordkasse]]. اسم زوجته [[Aissatou]]، ويمكن الاتصال بها عند الطوارئ.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Amadou Diallo'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['41', '41 Jahre', 'einundvierzig'],
        explanation:
            '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Er ist 41 Jahre alt]].',
      ),
      WritingField('Beruf', 'المهنة', given: 'Koch'),
      WritingField(
        'Schmerzen (wo?)',
        'مكان الألم',
        answers: ['Rücken', 'am Rücken', 'im Rücken'],
        explanation: 'نكتب عضو الجسم الذي يؤلم: [[tut sein Rücken weh]].',
      ),
      WritingField(
        'Medikamente (ja / nein)',
        'أدوية (نعم / لا)',
        answers: ['nein'],
        explanation:
            'من لا يأخذ أدوية يكتب [[nein]]: [[Er nimmt keine Medikamente]].',
      ),
      WritingField(
        'Krankenkasse',
        'شركة التأمين الصحي',
        answers: ['Nordkasse'],
        explanation: '[[Krankenkasse]] هي شركة التأمين الصحي، و[[versichert bei]] يأتي قبل اسمها: [[bei der „Nordkasse“ versichert]].',
      ),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: ['Aissatou', 'Aissatou Diallo'],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[Seine Frau heißt Aissatou]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Krankenkasse]]؟',
        answer: 'Gesund-Kasse',
        distractors: ['Kopf', 'Apotheke', 'dreimal'],
        optionsAreGerman: true,
        explanation: '[[Krankenkasse]] هي شركة التأمين الصحي، و[[versichert bei]] يأتي قبل اسمها.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-08',
    titleGerman: 'Paket nach Tunis',
    title: 'طرد إلى تونس',
    situation: Phrase(
      'Ihr Mitbewohner Nils Krug schickt seiner Freundin Olfa Trabelsi ein Paket. Sie wohnt in 1002 Tunis, Rue de Palestine 30. Im Paket sind Schuhe und ein Buch. Das Paket wiegt zwei Kilo. Nils wohnt in Trier, Marktstraße 4. Er bezahlt auf der Post mit Karte.',
      'زميلك في السكن [[Nils Krug]] يرسل طرداً إلى صديقته ألفة الطرابلسي. تسكن في 1002 تونس، [[Rue de Palestine]] رقم 30. في الطرد حذاء وكتاب. وزن الطرد كيلوان. يسكن [[Nils]] في [[Trier]]، [[Marktstraße]] رقم 4. يدفع في البريد بالبطاقة.',
    ),
    fields: [
      WritingField(
        'Empfänger',
        'المرسل إليه',
        answers: ['Olfa Trabelsi', 'Trabelsi', 'Trabelsi, Olfa'],
        explanation: '[[Empfänger]] هو من يستلم الطرد، و[[Absender]] من يرسله: [[schickt seiner Freundin Olfa Trabelsi]].',
      ),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['1002'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 1002 Tunis]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Rue de Palestine 30',
      ),
      WritingField(
        'Inhalt',
        'المحتوى',
        answers: [
          'Schuhe und ein Buch',
          'Schuhe, Buch',
          'Schuhe und Buch',
          'ein Buch und Schuhe',
          'Buch und Schuhe',
        ],
        explanation: '[[Inhalt]] هو ما يوجد في الداخل: [[Im Paket sind Schuhe und ein Buch]].',
      ),
      WritingField(
        'Gewicht (Kilo)',
        'الوزن (كيلو)',
        answers: ['2', 'zwei', '2 Kilo', '2 kg', 'zwei Kilo'],
        explanation: '[[wiegen]] يذكر الوزن: [[wiegt zwei Kilo]].',
      ),
      WritingField('Name', 'الاسم', given: 'Nils Krug'),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation:
            '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Empfänger]]؟',
        answer: 'Sofia Brandt',
        distractors: ['2 Kilo', 'ein Buch', 'gestern'],
        optionsAreGerman: true,
        explanation: '[[Empfänger]] هو من يستلم الطرد، و[[Absender]] من يرسله.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-09',
    titleGerman: 'Handyvertrag',
    title: 'عقد هاتف',
    situation: Phrase(
      'Ihre Schwester Dorra Khemiri kauft ein Handy. Sie ist am 9. Februar 2001 geboren und wohnt in Essen, Kirchplatz 2. Das Handy ist schwarz und kostet 180 Euro. Dorra möchte den Vertrag für ein Jahr. Er beginnt am 1. Juni. Ihre E-Mail-Adresse ist dorra@post.example.',
      'أختك درّة الخميري تشتري هاتفاً. وُلدت في 9 فبراير 2001 وتسكن في [[Essen]]، [[Kirchplatz]] رقم 2. الهاتف أسود وثمنه 180 يورو. تريد درّة العقد لمدّة سنة. يبدأ في 1 يونيو. عنوان بريدها الإلكتروني [[dorra@post.example]].',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Dorra Khemiri'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '09.02.2001',
          '9.2.2001',
          '09.02.01',
          '9.2.01',
          '9. Februar 2001',
          '9 Februar 2001',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 9. Februar 2001 geboren]].',
      ),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Essen'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Essen]].',
      ),
      WritingField('E-Mail', 'البريد الإلكتروني', given: 'dorra@post.example'),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['schwarz'],
        explanation:
            'اللون هنا صفة بلا نهاية وبحرف صغير: [[Das Handy ist schwarz]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['ein Jahr', '1 Jahr', '12 Monate', 'zwölf Monate'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[für ein Jahr]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.06.',
          '1.6.',
          '1. Juni',
          '01.06',
          '1.6',
          '1 Juni',
          'am 1. Juni',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[Er beginnt am 1. Juni]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Farbe]]؟',
        answer: 'dunkelblau',
        distractors: ['Größe 38', 'Handy', 'Samstag'],
        optionsAreGerman: true,
        explanation: 'اللون هنا صفة بلا نهاية وبحرف صغير.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-10',
    titleGerman: 'Kochkurs für zwei',
    title: 'دورة طبخ لشخصين',
    situation: Phrase(
      'Ihr Bruder Aymen Louati möchte mit seiner Frau einen Kochkurs machen. Sie arbeiten beide am Tag und haben nur am Abend Zeit. Am Dienstag geht Aymen zum Sport, aber am Mittwoch haben sie frei. Sie essen kein Fleisch. Der Kurs beginnt am 4. September. Aymens Telefonnummer ist 0170 61 52 43.',
      'أخوك أيمن اللواتي يريد أن يلتحق مع زوجته بدورة طبخ. يعملان نهاراً ولا وقت لهما إلا في المساء. يوم الثلاثاء يذهب أيمن إلى الرياضة، لكنهما حرّان يوم الأربعاء. لا يأكلان اللحم. تبدأ الدورة في 4 سبتمبر. رقم هاتف أيمن 0170 61 52 43.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Aymen Louati'),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['2', 'zwei'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[mit seiner Frau]].',
      ),
      WritingField(
        'Kurszeit (Vormittag / Abend)',
        'وقت الدورة (قبل الظهر / مساءً)',
        answers: ['Abend', 'am Abend', 'abends'],
        explanation: 'نختار الوقت الذي يكون فيه الشخص حرّاً، لا وقت عمله: [[nur am Abend Zeit]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Mittwoch', 'am Mittwoch', 'mittwochs'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[am Mittwoch haben sie frei]].',
      ),
      WritingField(
        'Essen (mit Fleisch / vegetarisch)',
        'الأكل (بلحم / نباتي)',
        answers: ['vegetarisch'],
        explanation:
            '[[vegetarisch]] تعني بلا لحم: [[Sie essen kein Fleisch]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '04.09.',
          '4.9.',
          '4. September',
          '04.09',
          '4.9',
          '4 September',
          'am 4. September',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[Der Kurs beginnt am 4. September]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0170 61 52 43'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Essen]]؟',
        answer: 'mit Fleisch',
        distractors: ['um acht Uhr', 'drei Kilo', 'Restaurant'],
        optionsAreGerman: true,
        explanation: '[[vegetarisch]] تعني بلا لحم.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-11',
    titleGerman: 'Im Hotel am See',
    title: 'في فندق البحيرة',
    situation: Phrase(
      'Ihre Chefin Beate Roth reist allein nach Konstanz. Sie kommt am 10. Mai an und bleibt drei Nächte. Sie fährt mit dem Zug und braucht keinen Parkplatz. Am Morgen möchte sie im Hotel essen. Frau Roth arbeitet bei der Firma Delta. Die Firma bezahlt mit Karte.',
      'مديرتك [[Beate Roth]] تسافر وحدها إلى [[Konstanz]]. تصل في 10 مايو وتبقى ثلاث ليالٍ. تسافر بالقطار ولا تحتاج إلى موقف سيارة. تريد أن تأكل صباحاً في الفندق. تعمل السيدة [[Roth]] في شركة [[Delta]]. تدفع الشركة بالبطاقة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Beate Roth'),
      WritingField('Anreise', 'يوم الوصول', given: '10.05.'),
      WritingField(
        'Abreise',
        'يوم المغادرة',
        answers: [
          '13.05.',
          '13.5.',
          '13. Mai',
          '13.05',
          '13.5',
          '13 Mai',
          'am 13. Mai',
        ],
        explanation: '[[Abreise]] هو يوم المغادرة: يوم الوصول زائد عدد الليالي: [[am 10. Mai an und bleibt drei Nächte]].',
      ),
      WritingField(
        'Zimmer (Einzelzimmer / Doppelzimmer)',
        'الغرفة (لشخص / لشخصين)',
        answers: ['Einzelzimmer'],
        explanation: '[[Einzelzimmer]] لشخص واحد، و[[Doppelzimmer]] لشخصين: [[reist allein]].',
      ),
      WritingField(
        'Frühstück (ja / nein)',
        'الفطور (نعم / لا)',
        answers: ['ja'],
        explanation: 'اكتب [[ja]] إذا أراد الشخص الفطور و[[nein]] إذا لم يُرده: [[Am Morgen möchte sie im Hotel essen]].',
      ),
      WritingField(
        'Parkplatz (ja / nein)',
        'موقف سيارة (نعم / لا)',
        answers: ['nein'],
        explanation: 'من يأتي بالسيارة يحتاج إلى [[Parkplatz]]: [[braucht keinen Parkplatz]].',
      ),
      WritingField(
        'Firma',
        'الشركة',
        answers: ['Delta', 'Firma Delta'],
        explanation:
            'بعد [[arbeiten bei]] يأتي اسم الشركة: [[bei der Firma Delta]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Zimmer]]؟',
        answer: 'Doppelzimmer',
        distractors: ['drei Nächte', 'im Mai', 'Frau Kern'],
        optionsAreGerman: true,
        explanation: '[[Einzelzimmer]] لشخص واحد، و[[Doppelzimmer]] لشخصين.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-12',
    titleGerman: 'Kindergartenplatz',
    title: 'مكان في الروضة',
    situation: Phrase(
      'Ihre Nachbarin Sevgi Aydin sucht einen Kindergartenplatz für ihren Sohn Can. Er ist am 30. März 2023 geboren. Zu Hause sprechen sie Türkisch. Sevgi arbeitet von acht bis zwölf Uhr, Can soll also am Vormittag kommen. Er kann am 1. August beginnen. Im Notfall kann man seine Oma Fatma anrufen.',
      'جارتك [[Sevgi Aydin]] تبحث عن مكان في الروضة لابنها [[Can]]. وُلد في 30 مارس 2023. يتكلّمون التركية في البيت. تعمل [[Sevgi]] من الثامنة إلى الثانية عشرة، فيجب أن يأتي [[Can]] قبل الظهر. يمكنه أن يبدأ في 1 أغسطس. عند الطوارئ يمكن الاتصال بجدّته [[Fatma]].',
    ),
    fields: [
      WritingField('Vorname', 'الاسم الشخصي', given: 'Can'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '30.03.2023',
          '30.3.2023',
          '30.03.23',
          '30.3.23',
          '30. März 2023',
          '30 März 2023',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 30. März 2023 geboren]].',
      ),
      WritingField(
        'Geschlecht (männlich / weiblich)',
        'الجنس (ذكر / أنثى)',
        answers: ['männlich'],
        explanation: '[[männlich]] تعني ذكر، و[[weiblich]] تعني أنثى: [[für ihren Sohn Can]].',
      ),
      WritingField(
        'Muttersprache',
        'اللغة الأم',
        answers: ['Türkisch'],
        explanation: '[[Muttersprache]] هي اللغة التي نتكلّمها في البيت منذ الطفولة: [[Zu Hause sprechen sie Türkisch]].',
      ),
      WritingField(
        'Kurszeit (Vormittag / Abend)',
        'وقت الدورة (قبل الظهر / مساءً)',
        given: 'Vormittag',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.08.',
          '1.8.',
          '1. August',
          '01.08',
          '1.8',
          '1 August',
          'am 1. August',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[am 1. August beginnen]].',
      ),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: ['Fatma', 'Oma Fatma', 'Oma'],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[seine Oma Fatma anrufen]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Geschlecht]]؟',
        answer: 'weiblich',
        distractors: ['Tochter', 'Lena', 'sieben'],
        optionsAreGerman: true,
        explanation: '[[männlich]] تعني ذكر، و[[weiblich]] تعني أنثى.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-13',
    titleGerman: 'Mein Rucksack ist weg',
    title: 'حقيبة ظهري ضاعت',
    situation: Phrase(
      'Ihr Freund Bogdan Ionescu hat gestern, am 18. Oktober, seinen Rucksack verloren. Er war in der Straßenbahn Linie 7. Der Rucksack ist grün. Darin sind ein Laptop und ein Pullover. Bogdan wohnt in Bochum. Man kann ihn unter 0162 90 80 70 anrufen.',
      'صديقك [[Bogdan Ionescu]] أضاع أمس، في 18 أكتوبر، حقيبة ظهره. كان في الترام رقم 7. الحقيبة خضراء. فيها حاسوب محمول وكنزة. يسكن [[Bogdan]] في [[Bochum]]. يمكن الاتصال به على الرقم 0162 90 80 70.',
    ),
    fields: [
      WritingField(
        'Gegenstand',
        'الشيء المفقود',
        answers: ['Rucksack', 'ein Rucksack'],
        explanation:
            '[[Gegenstand]] هو الشيء المفقود: [[seinen Rucksack verloren]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['grün'],
        explanation:
            'اللون هنا صفة بلا نهاية وبحرف صغير: [[Der Rucksack ist grün]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '18.10.',
          '18. Oktober',
          '18.10',
          '18 Oktober',
          'am 18. Oktober',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 18. Oktober]].',
      ),
      WritingField(
        'Wo?',
        'أين؟',
        answers: [
          'Straßenbahn',
          'in der Straßenbahn',
          'Straßenbahn Linie 7',
          'Straßenbahn 7',
          'in der Straßenbahn Linie 7',
        ],
        explanation: '[[wo]] تسأل عن المكان: [[in der Straßenbahn Linie 7]].',
      ),
      WritingField('Inhalt', 'المحتوى', given: 'Laptop, Pullover'),
      WritingField('Name', 'الاسم', given: 'Bogdan Ionescu'),
      WritingField(
        'Telefon',
        'الهاتف',
        answers: ['0162 90 80 70'],
        explanation:
            '[[die Telefonnummer]] هي رقم الهاتف: [[unter 0162 90 80 70]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Gegenstand]]؟',
        answer: 'Regenschirm',
        distractors: ['blau', 'gestern Abend', 'im Bus'],
        optionsAreGerman: true,
        explanation: '[[Gegenstand]] هو الشيء المفقود.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-14',
    titleGerman: 'Eine Wohnung suchen',
    title: 'البحث عن شقّة',
    situation: Phrase(
      'Ihre Freunde Milan und Ana Horvat suchen eine Wohnung in Mannheim. Sie haben ein Baby. Sie brauchen drei Zimmer und einen Balkon. Die Miete darf höchstens 900 Euro kosten. Milan arbeitet als Mechaniker, Ana ist im Moment zu Hause. Sie möchten am 1. November einziehen. Sie haben keine Tiere.',
      'صديقاك [[Milan]] و[[Ana Horvat]] يبحثان عن شقّة في [[Mannheim]]. عندهما طفل رضيع. يحتاجان إلى ثلاث غرف وشرفة. يجب ألا يزيد الإيجار على 900 يورو. يعمل [[Milan]] ميكانيكياً، و[[Ana]] في البيت الآن. يريدان أن ينتقلا في 1 نوفمبر. ليس عندهما حيوانات.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Horvat'),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['3', 'drei'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Milan und Ana … ein Baby]].',
      ),
      WritingField(
        'Zahl der Zimmer',
        'عدد الغرف',
        answers: ['3', 'drei'],
        explanation: 'نكتب عدد الغرف التي يريدها الشخص: [[drei Zimmer]].',
      ),
      WritingField(
        'Miete bis (Euro)',
        'أعلى إيجار (يورو)',
        answers: ['900', '900 Euro', '900 €'],
        explanation:
            '[[höchstens]] و[[bis]] يذكران أعلى مبلغ: [[höchstens 900 Euro]].',
      ),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Mechaniker'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[arbeitet als Mechaniker]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.11.',
          '1.11.',
          '1. November',
          '01.11',
          '1.11',
          '1 November',
          'am 1. November',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[am 1. November einziehen]].',
      ),
      WritingField('Wo?', 'أين؟', given: 'Mannheim'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Miete bis]]؟',
        answer: '650',
        distractors: ['65 Quadratmeter', 'drei Zimmer', 'Hauptstraße 6'],
        optionsAreGerman: true,
        explanation: '[[höchstens]] و[[bis]] يذكران أعلى مبلغ.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-15',
    titleGerman: 'Schwimmkurs für Kinder',
    title: 'دورة سباحة للأطفال',
    situation: Phrase(
      'Frau Lindner möchte ihre Tochter Paula zum Schwimmkurs anmelden. Paula ist acht Jahre alt und kann noch nicht schwimmen. Der Kurs ist immer am Samstag um zehn Uhr. Frau Lindner bezahlt bar. Paula nimmt keine Medikamente.',
      'السيدة [[Lindner]] تريد أن تسجّل ابنتها [[Paula]] في دورة السباحة. عمر [[Paula]] ثماني سنوات ولا تعرف السباحة بعد. الدورة دائماً يوم السبت في العاشرة. تدفع السيدة [[Lindner]] نقداً. لا تأخذ [[Paula]] أدوية.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Lindner'),
      WritingField(
        'Vorname',
        'الاسم الشخصي',
        answers: ['Paula'],
        explanation: '[[Vorname]] هو الاسم الشخصي: [[ihre Tochter Paula]].',
      ),
      WritingField(
        'Alter',
        'العمر',
        answers: ['8', 'acht', '8 Jahre', 'acht Jahre'],
        explanation: '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Paula ist acht Jahre alt]].',
      ),
      WritingField(
        'Schwimmen (ja / nein)',
        'يعرف السباحة (نعم / لا)',
        answers: ['nein'],
        explanation: '[[können]] يذكر القدرة، و[[nicht]] ينفيها: [[kann noch nicht schwimmen]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Samstag', 'am Samstag', 'samstags', 'Sonnabend'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[immer am Samstag]].',
      ),
      WritingField(
        'Medikamente (ja / nein)',
        'أدوية (نعم / لا)',
        given: 'nein',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Vorname]]؟',
        answer: 'Matteo',
        distractors: ['Rossi', 'Italien', 'acht'],
        optionsAreGerman: true,
        explanation: '[[Vorname]] هو الاسم الشخصي.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-16',
    titleGerman: 'Ein Tisch am Sonntag',
    title: 'طاولة يوم الأحد',
    situation: Phrase(
      'Ihr Onkel Rainer Pohl wird siebzig und möchte am Sonntag, dem 14. Juli, im Restaurant feiern. Es kommen zehn Erwachsene und vier Kinder. Sie möchten um halb eins essen. Das Wetter ist schön und alle wollen draußen sitzen. Seine Telefonnummer ist 0721 33 18 09.',
      'خالك [[Rainer Pohl]] سيبلغ السبعين، ويريد أن يحتفل يوم الأحد 14 يوليو في المطعم. يأتي عشرة بالغين وأربعة أطفال. يريدون أن يأكلوا في الثانية عشرة والنصف. الطقس جميل والجميع يريدون الجلوس في الخارج. رقم هاتفه 0721 33 18 09.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Rainer Pohl'),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '14.07.',
          '14.7.',
          '14. Juli',
          '14.07',
          '14.7',
          '14 Juli',
          'am 14. Juli',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[dem 14. Juli]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['12.30 Uhr', '12:30', '12:30 Uhr', '12.30', 'halb eins'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um halb eins]].',
      ),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['14', 'vierzehn'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[zehn Erwachsene und vier Kinder]].',
      ),
      WritingField(
        'Kinder',
        'عدد الأطفال',
        answers: ['4', 'vier'],
        explanation: 'هنا نكتب عدد الأطفال فقط: [[vier Kinder]].',
      ),
      WritingField(
        'Tisch (innen / draußen)',
        'الطاولة (في الداخل / في الخارج)',
        answers: ['draußen'],
        explanation: '[[draußen]] تعني في الخارج، و[[innen]] في الداخل: [[alle wollen draußen sitzen]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0721 33 18 09'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Uhrzeit]]؟',
        answer: '19.30 Uhr',
        distractors: ['sechs Personen', 'Freitag', 'am Fenster'],
        optionsAreGerman: true,
        explanation:
            'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-17',
    titleGerman: 'Praktikum im Büro',
    title: 'تدريب عملي في مكتب',
    situation: Phrase(
      'Ihr Cousin Rafik Mansour sucht ein Praktikum. Er ist am 11. Juli 2004 geboren und ledig. Er kommt aus Tunesien, seine Muttersprache ist Arabisch. Er spricht auch Französisch und Deutsch. Rafik hat einen Führerschein. Er kann 30 Stunden pro Woche arbeiten.',
      'ابن عمّك رفيق منصور يبحث عن تدريب عملي. وُلد في 11 يوليو 2004 وهو أعزب. هو من تونس، ولغته الأم العربية. يتكلّم أيضاً الفرنسية والألمانية. عند رفيق رخصة قيادة. يستطيع أن يعمل 30 ساعة في الأسبوع.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Rafik Mansour'),
      WritingField(
        'Familienstand (ledig / verheiratet)',
        'الحالة العائلية (أعزب / متزوّج)',
        answers: ['ledig'],
        explanation: '[[verheiratet]] لمن له زوج أو زوجة، و[[ledig]] لغير المتزوّج: [[und ledig]].',
      ),
      WritingField(
        'Heimatland',
        'البلد الأصلي',
        answers: ['Tunesien'],
        explanation:
            '[[kommen aus]] يذكر البلد الأصلي: [[kommt aus Tunesien]].',
      ),
      WritingField('Muttersprache', 'اللغة الأم', given: 'Arabisch'),
      WritingField(
        'Fremdsprachen',
        'اللغات الأجنبية',
        answers: [
          'Französisch und Deutsch',
          'Deutsch und Französisch',
          'Französisch, Deutsch',
          'Deutsch, Französisch',
        ],
        explanation: '[[Fremdsprachen]] هي اللغات الأخرى، لا اللغة الأم: [[spricht auch Französisch und Deutsch]].',
      ),
      WritingField(
        'Führerschein (ja / nein)',
        'رخصة القيادة (نعم / لا)',
        answers: ['ja'],
        explanation: '[[der Führerschein]] هو رخصة القيادة؛ [[kein]] تعني [[nein]]: [[hat einen Führerschein]].',
      ),
      WritingField(
        'Stunden pro Woche',
        'الساعات في الأسبوع',
        answers: ['30', 'dreißig', '30 Stunden'],
        explanation:
            '[[pro Woche]] تعني في الأسبوع الواحد: [[30 Stunden pro Woche]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Fremdsprachen]]؟',
        answer: 'Englisch und Spanisch',
        distractors: ['aus England', 'ledig', 'zwei Jahre'],
        optionsAreGerman: true,
        explanation: '[[Fremdsprachen]] هي اللغات الأخرى، لا اللغة الأم.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-18',
    titleGerman: 'Der Hund beim Tierarzt',
    title: 'الكلب عند البيطري',
    situation: Phrase(
      'Ihre Nachbarin Gisela Brand geht mit ihrem Tier zum Tierarzt. Der Hund heißt Rocky, ist fünf Jahre alt und braun. Er wiegt 12 Kilo. Sein Bein tut weh. Der Termin ist am Montag um 16 Uhr. Frau Brand wohnt in der Schulstraße 27.',
      'جارتك [[Gisela Brand]] تذهب مع حيوانها إلى الطبيب البيطري. اسم الكلب [[Rocky]]، وعمره خمس سنوات ولونه بنّي. وزنه 12 كيلو. تؤلمه ساقه. الموعد يوم الاثنين في الرابعة بعد الظهر. تسكن السيدة [[Brand]] في [[Schulstraße]] رقم 27.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Gisela Brand'),
      WritingField(
        'Tierart',
        'نوع الحيوان',
        answers: ['Hund', 'ein Hund'],
        explanation:
            '[[Tierart]] هو نوع الحيوان، لا اسمه: [[Der Hund heißt Rocky]].',
      ),
      WritingField(
        'Alter',
        'العمر',
        answers: ['5', 'fünf', '5 Jahre', 'fünf Jahre'],
        explanation:
            '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[ist fünf Jahre alt]].',
      ),
      WritingField(
        'Gewicht (Kilo)',
        'الوزن (كيلو)',
        answers: ['12', '12 Kilo', '12 kg', 'zwölf'],
        explanation: '[[wiegen]] يذكر الوزن: [[Er wiegt 12 Kilo]].',
      ),
      WritingField(
        'Schmerzen (wo?)',
        'مكان الألم',
        answers: ['Bein', 'am Bein', 'das Bein'],
        explanation: 'نكتب عضو الجسم الذي يؤلم: [[Sein Bein tut weh]].',
      ),
      WritingField('Wochentag', 'يوم الأسبوع', given: 'Montag'),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['16 Uhr', '16.00 Uhr', '16:00', '16.00', '16'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um 16 Uhr]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Tierart]]؟',
        answer: 'Katze',
        distractors: ['Mimi', 'grau', 'zwei Jahre'],
        optionsAreGerman: true,
        explanation: '[[Tierart]] هو نوع الحيوان، لا اسمه.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-19',
    titleGerman: 'Klassenfahrt',
    title: 'رحلة مدرسية',
    situation: Phrase(
      'Der Sohn von Frau Weiss, Leo, geht in die Klasse 4b. Die Klasse fährt am 20. Juni nach Weimar und schläft zwei Nächte dort. Leo ist zehn Jahre alt und isst kein Fleisch. Er kann gut schwimmen. Im Notfall soll die Schule seinen Vater Holger anrufen.',
      '[[Leo]] ابن السيدة [[Weiss]] في الصفّ [[4b]]. يسافر الصفّ في 20 يونيو إلى [[Weimar]] ويبيت هناك ليلتين. عمر [[Leo]] عشر سنوات ولا يأكل اللحم. يجيد السباحة. عند الطوارئ تتّصل المدرسة بأبيه [[Holger]].',
    ),
    fields: [
      WritingField('Vorname', 'الاسم الشخصي', given: 'Leo'),
      WritingField(
        'Klasse',
        'الصفّ',
        answers: ['4b', 'Klasse 4b'],
        explanation:
            '[[Klasse]] في المدرسة هو الصفّ: [[geht in die Klasse 4b]].',
      ),
      WritingField('Reiseziel', 'وجهة السفر', given: 'Weimar'),
      WritingField(
        'Zahl der Nächte',
        'عدد الليالي',
        answers: ['2', 'zwei'],
        explanation:
            'نعدّ الليالي بين الوصول والمغادرة: [[schläft zwei Nächte dort]].',
      ),
      WritingField(
        'Essen (mit Fleisch / vegetarisch)',
        'الأكل (بلحم / نباتي)',
        answers: ['vegetarisch'],
        explanation: '[[vegetarisch]] تعني بلا لحم: [[isst kein Fleisch]].',
      ),
      WritingField(
        'Schwimmen (ja / nein)',
        'يعرف السباحة (نعم / لا)',
        answers: ['ja'],
        explanation: '[[können]] يذكر القدرة، و[[nicht]] ينفيها: [[Er kann gut schwimmen]].',
      ),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: ['Holger', 'Holger Weiss', 'Vater', 'Vater Holger'],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[seinen Vater Holger anrufen]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Klasse]]؟',
        answer: '3a',
        distractors: ['Herr Lehmann', 'acht Uhr', 'Mathematik'],
        optionsAreGerman: true,
        explanation: '[[Klasse]] في المدرسة هو الصفّ.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-20',
    titleGerman: 'Bestellung im Internet',
    title: 'طلب عبر الإنترنت',
    situation: Phrase(
      'Ihre Mutter Najet Hamdi bestellt im Internet zwei Kissen. Sie möchte sie in Gelb. Najet wohnt in 50667 Köln, Domstraße 11. Sie arbeitet von Montag bis Donnerstag und ist nur am Freitag zu Hause. Sie hat keine Kreditkarte und bezahlt den Fahrer bar.',
      'أمّك ناجية حمدي تطلب وسادتين عبر الإنترنت. تريدهما باللون الأصفر. تسكن ناجية في 50667 [[Köln]]، [[Domstraße]] رقم 11. تعمل من الاثنين إلى الخميس ولا تكون في البيت إلا يوم الجمعة. ليس عندها بطاقة ائتمان، وتدفع للسائق نقداً.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Najet Hamdi'),
      WritingField(
        'Artikel',
        'السلعة',
        answers: ['Kissen', 'zwei Kissen', 'das Kissen'],
        explanation: '[[Artikel]] في الطلب هو السلعة، ونكتب الاسم بحرف كبير: [[zwei Kissen]].',
      ),
      WritingField('Anzahl', 'العدد', given: '2'),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['gelb'],
        explanation: 'اللون هنا صفة بلا نهاية وبحرف صغير: [[in Gelb]].',
      ),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['50667'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 50667 Köln]].',
      ),
      WritingField(
        'Liefertag',
        'يوم التوصيل',
        answers: ['Freitag', 'am Freitag', 'freitags'],
        explanation: '[[liefern]] يعني التوصيل: نختار اليوم الذي يكون فيه الشخص في البيت: [[nur am Freitag zu Hause]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt den Fahrer bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Artikel]]؟',
        answer: 'Lampe',
        distractors: ['drei Stück', 'weiß', '40 Euro'],
        optionsAreGerman: true,
        explanation: '[[Artikel]] في الطلب هو السلعة، ونكتب الاسم بحرف كبير.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-21',
    titleGerman: 'Musikschule',
    title: 'مدرسة الموسيقى',
    situation: Phrase(
      'Herr Okoye meldet seine Tochter Grace in der Musikschule an. Grace ist neun Jahre alt und möchte Klavier spielen. Sie hat bis 15 Uhr Schule. Am Donnerstag hat sie am Nachmittag Zeit, der Unterricht beginnt dann um 16 Uhr. Eine Stunde dauert 45 Minuten. Die Telefonnummer von Herrn Okoye ist 0231 70 14 66.',
      'السيد [[Okoye]] يسجّل ابنته [[Grace]] في مدرسة الموسيقى. عمر [[Grace]] تسع سنوات وتريد أن تعزف على البيانو. تكون في المدرسة حتى الثالثة. لها وقت بعد ظهر الخميس، ويبدأ الدرس حينها في الرابعة. تستغرق الحصّة 45 دقيقة. رقم هاتف السيد [[Okoye]] هو 0231 70 14 66.',
    ),
    fields: [
      WritingField('Vorname', 'الاسم الشخصي', given: 'Grace'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['9', 'neun', '9 Jahre', 'neun Jahre'],
        explanation: '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Grace ist neun Jahre alt]].',
      ),
      WritingField(
        'Instrument',
        'الآلة الموسيقية',
        answers: ['Klavier', 'das Klavier'],
        explanation: 'بعد [[spielen]] يأتي اسم الآلة بلا أداة: [[möchte Klavier spielen]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Donnerstag', 'am Donnerstag', 'donnerstags'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[Am Donnerstag]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['16 Uhr', '16.00 Uhr', '16:00', '16.00', '16'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[beginnt dann um 16 Uhr]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['45 Minuten', '45 Min', '45 Min.', '45'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[dauert 45 Minuten]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0231 70 14 66'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Instrument]]؟',
        answer: 'Geige',
        distractors: ['Musiklehrer', 'Konzert', 'laut'],
        optionsAreGerman: true,
        explanation: 'بعد [[spielen]] يأتي اسم الآلة بلا أداة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-22',
    titleGerman: 'Umzug nach Halle',
    title: 'الانتقال إلى هاله',
    situation: Phrase(
      'Ihre Freundin Linh Tran zieht um. Ihre alte Wohnung ist in Jena. Die neue Wohnung ist in 06108 Halle, Steinweg 19, im vierten Stock. Der Umzug ist am 28. Februar. Linh braucht ein großes Auto, aber sie hat keinen Führerschein. Sie wohnt allein.',
      'صديقتك [[Linh Tran]] تنتقل إلى مسكن جديد. شقّتها القديمة في [[Jena]]. الشقّة الجديدة في 06108 [[Halle]]، [[Steinweg]] رقم 19، في الطابق الرابع. الانتقال في 28 فبراير. تحتاج [[Linh]] إلى سيارة كبيرة، لكن ليس عندها رخصة قيادة. تسكن وحدها.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Linh Tran'),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        answers: ['Steinweg 19'],
        explanation: 'في العنوان يأتي اسم الشارع ثم رقم المنزل: [[in 06108 Halle, Steinweg 19]].',
      ),
      WritingField('Postleitzahl', 'الرمز البريدي', given: '06108'),
      WritingField(
        'Stock',
        'الطابق',
        answers: [
          '4',
          'vierter',
          '4.',
          'vier',
          'im vierten Stock',
          'vierter Stock',
          '4. Stock',
        ],
        explanation: '[[im … Stock]] يذكر الطابق: [[im vierten Stock]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '28.02.',
          '28.2.',
          '28. Februar',
          '28.02',
          '28.2',
          '28 Februar',
          'am 28. Februar',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 28. Februar]].',
      ),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['1', 'eins', 'eine'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Sie wohnt allein]].',
      ),
      WritingField(
        'Führerschein (ja / nein)',
        'رخصة القيادة (نعم / لا)',
        answers: ['nein'],
        explanation: '[[der Führerschein]] هو رخصة القيادة؛ [[kein]] تعني [[nein]]: [[hat keinen Führerschein]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Stock]]؟',
        answer: '2. Stock',
        distractors: ['zwei Zimmer', 'Garten', '60 Quadratmeter'],
        optionsAreGerman: true,
        explanation: '[[im … Stock]] يذكر الطابق.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-23',
    titleGerman: 'Englisch am Abend',
    title: 'الإنجليزية في المساء',
    situation: Phrase(
      'Ihr Kollege Pavel Novak kommt aus Tschechien und möchte Englisch lernen. Er arbeitet von sieben bis fünfzehn Uhr und kann nur am Abend. Der Kurs ist am Dienstag und beginnt am 15. Januar. Pavel wohnt in Zwickau, Lange Gasse 3.',
      'زميلك [[Pavel Novak]] من التشيك ويريد أن يتعلّم الإنجليزية. يعمل من السابعة إلى الثالثة بعد الظهر ولا يستطيع إلا في المساء. الدورة يوم الثلاثاء وتبدأ في 15 يناير. يسكن [[Pavel]] في [[Zwickau]]، [[Lange Gasse]] رقم 3.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Pavel Novak'),
      WritingField(
        'Heimatland',
        'البلد الأصلي',
        answers: ['Tschechien'],
        explanation:
            '[[kommen aus]] يذكر البلد الأصلي: [[kommt aus Tschechien]].',
      ),
      WritingField(
        'Kurs',
        'الدورة',
        answers: ['Englisch', 'Englischkurs'],
        explanation: 'بعد [[möchte … lernen]] أو [[einen …kurs machen]] نعرف الدورة المطلوبة: [[möchte Englisch lernen]].',
      ),
      WritingField(
        'Kurszeit (Vormittag / Abend)',
        'وقت الدورة (قبل الظهر / مساءً)',
        answers: ['Abend', 'am Abend', 'abends'],
        explanation: 'نختار الوقت الذي يكون فيه الشخص حرّاً، لا وقت عمله: [[kann nur am Abend]].',
      ),
      WritingField('Wochentag', 'يوم الأسبوع', given: 'Dienstag'),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '15.01.',
          '15.1.',
          '15. Januar',
          '15.01',
          '15.1',
          '15 Januar',
          'am 15. Januar',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[beginnt am 15. Januar]].',
      ),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Zwickau'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Zwickau]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Kurs]]؟',
        answer: 'Spanischkurs',
        distractors: ['Lehrerin', 'acht Wochen', 'Raum 12'],
        optionsAreGerman: true,
        explanation: 'بعد [[möchte … lernen]] أو [[einen …kurs machen]] نعرف الدورة المطلوبة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-24',
    titleGerman: 'Im Fitnessstudio',
    title: 'في النادي الرياضي',
    situation: Phrase(
      'Ihre Schwester Amira Zidi möchte im Fitnessstudio trainieren. Sie ist 27 Jahre alt und Krankenpflegerin. Sie nimmt einen Yogakurs und beginnt am 1. September. Sie möchte erst einmal nur drei Monate bleiben. Ihre Telefonnummer ist 0157 12 34 09. Amira bezahlt mit Karte.',
      'أختك أميرة الزيدي تريد أن تتدرّب في النادي الرياضي. عمرها 27 سنة وهي ممرّضة. تختار حصّة يوغا وتبدأ في 1 سبتمبر. تريد أن تبقى في البداية ثلاثة أشهر فقط. رقم هاتفها 0157 12 34 09. تدفع أميرة بالبطاقة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Amira Zidi'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['27', '27 Jahre', 'siebenundzwanzig'],
        explanation:
            '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Sie ist 27 Jahre alt]].',
      ),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Krankenpflegerin'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[und Krankenpflegerin]].',
      ),
      WritingField(
        'Kurs',
        'الدورة',
        answers: ['Yoga', 'Yogakurs'],
        explanation: 'بعد [[möchte … lernen]] أو [[einen …kurs machen]] نعرف الدورة المطلوبة: [[nimmt einen Yogakurs]].',
      ),
      WritingField('Beginn', 'البداية', given: '01.09.'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['drei Monate', '3 Monate'],
        explanation: '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[nur drei Monate bleiben]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Alter]]؟',
        answer: '52',
        distractors: ['verheiratet', 'Mai', 'Karlsruhe'],
        optionsAreGerman: true,
        explanation: '[[Alter]] هو العمر، ويُذكر مع [[sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-25',
    titleGerman: 'In der Fahrschule',
    title: 'في مدرسة القيادة',
    situation: Phrase(
      'Ihr Freund Yusuf Demir meldet sich in der Fahrschule an. Er ist am 6. Dezember 2002 in Izmir geboren und arbeitet als Verkäufer. Er wohnt in 70173 Stuttgart. Am besten passt ihm der Mittwoch, denn da hat er frei. Yusuf spricht Türkisch und Deutsch.',
      'صديقك [[Yusuf Demir]] يسجّل في مدرسة القيادة. وُلد في 6 ديسمبر 2002 في إزمير ويعمل بائعاً. يسكن في 70173 [[Stuttgart]]. أنسب يوم له الأربعاء لأنه حرّ فيه. يتكلّم [[Yusuf]] التركية والألمانية.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Demir'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '06.12.2002',
          '6.12.2002',
          '06.12.02',
          '6.12.02',
          '6. Dezember 2002',
          '6 Dezember 2002',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 6. Dezember 2002]].',
      ),
      WritingField(
        'Geburtsort',
        'مكان الميلاد',
        answers: ['Izmir'],
        explanation: '[[geboren in]] هو مكان الميلاد، لا مكان السكن الآن: [[in Izmir geboren]].',
      ),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Verkäufer'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[arbeitet als Verkäufer]].',
      ),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['70173'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 70173 Stuttgart]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Mittwoch', 'am Mittwoch', 'mittwochs'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[passt ihm der Mittwoch]].',
      ),
      WritingField('Wohnort', 'مكان السكن', given: 'Stuttgart'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Geburtsort]]؟',
        answer: 'Ankara',
        distractors: ['türkisch', '2002', 'Verkäufer'],
        optionsAreGerman: true,
        explanation: '[[geboren in]] هو مكان الميلاد، لا مكان السكن الآن.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-26',
    titleGerman: 'Fahrräder mieten',
    title: 'استئجار درّاجات',
    situation: Phrase(
      'Familie Berg macht Urlaub in Husum und mietet Fahrräder. Es sind zwei Erwachsene und drei Kinder. Sie möchten die Räder am 7. August um zehn Uhr abholen und vier Tage behalten. Herr Berg heißt Stefan und bezahlt bar.',
      'عائلة [[Berg]] في عطلة في [[Husum]] وتستأجر درّاجات. هم بالغان وثلاثة أطفال. يريدون أن يأخذوا الدرّاجات في 7 أغسطس في العاشرة وأن يحتفظوا بها أربعة أيام. اسم السيد [[Berg]] الشخصي [[Stefan]] ويدفع نقداً.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Berg'),
      WritingField(
        'Vorname',
        'الاسم الشخصي',
        answers: ['Stefan'],
        explanation: '[[Vorname]] هو الاسم الشخصي: [[Herr Berg heißt Stefan]].',
      ),
      WritingField(
        'Anzahl',
        'العدد',
        answers: ['5', 'fünf'],
        explanation: '[[Anzahl]] هو عدد القطع المطلوبة: [[zwei Erwachsene und drei Kinder]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '07.08.',
          '7.8.',
          '7. August',
          '07.08',
          '7.8',
          '7 August',
          'am 7. August',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 7. August]].',
      ),
      WritingField('Uhrzeit', 'الوقت', given: '10 Uhr'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['vier Tage', '4 Tage'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[vier Tage behalten]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Anzahl]]؟',
        answer: 'sechs Stück',
        distractors: ['rot', 'Fahrrad', 'Montag'],
        optionsAreGerman: true,
        explanation: '[[Anzahl]] هو عدد القطع المطلوبة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-27',
    titleGerman: 'Ein Flug nach Rom',
    title: 'رحلة إلى روما',
    situation: Phrase(
      'Ihre Freundin Chiara Bianchi bucht einen Flug. Sie fliegt am 23. Dezember von Hannover nach Rom, denn ihre Eltern wohnen dort. Am 2. Januar fliegt sie zurück. Chiara reist allein und hat einen Koffer. Sie isst kein Fleisch. Ihre E-Mail ist chiara@post.example.',
      'صديقتك [[Chiara Bianchi]] تحجز رحلة بالطائرة. تسافر في 23 ديسمبر من [[Hannover]] إلى روما لأن والديها يسكنان هناك. ترجع في 2 يناير. تسافر [[Chiara]] وحدها ومعها حقيبة. لا تأكل اللحم. بريدها الإلكتروني [[chiara@post.example]].',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Chiara Bianchi'),
      WritingField(
        'Abfahrt in',
        'مكان الانطلاق',
        answers: ['Hannover'],
        explanation: '[[von … nach]]: المدينة بعد [[von]] هي مكان الانطلاق: [[von Hannover nach Rom]].',
      ),
      WritingField(
        'Reiseziel',
        'وجهة السفر',
        answers: ['Rom'],
        explanation: '[[nach]] يذكر الوجهة: [[nach Rom]].',
      ),
      WritingField('Datum', 'التاريخ', given: '23.12.'),
      WritingField(
        'Hin und zurück (ja / nein)',
        'ذهاب وإياب (نعم / لا)',
        answers: ['ja'],
        explanation: 'من يرجع أيضاً يكتب [[ja]]: [[fliegt sie zurück]].',
      ),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['1', 'eins', 'eine'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[reist allein]].',
      ),
      WritingField(
        'Essen (mit Fleisch / vegetarisch)',
        'الأكل (بلحم / نباتي)',
        answers: ['vegetarisch'],
        explanation: '[[vegetarisch]] تعني بلا لحم: [[Sie isst kein Fleisch]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Reiseziel]]؟',
        answer: 'Lissabon',
        distractors: ['19 Uhr', 'Flugzeug', 'Einzelzimmer'],
        optionsAreGerman: true,
        explanation: '[[nach]] يذكر الوجهة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-28',
    titleGerman: 'Auf dem Campingplatz',
    title: 'في المخيّم',
    situation: Phrase(
      'Ihre Freunde Ole und Rike Jansen machen Camping an der Nordsee. Sie kommen am 3. Juli an und fahren am 8. Juli wieder ab. Sie haben zwei Kinder und einen Hund. Sie kommen mit dem Auto. Oles Handynummer ist 0174 20 19 18.',
      'صديقاك [[Ole]] و[[Rike Jansen]] يخيّمان على بحر الشمال. يصلان في 3 يوليو ويغادران في 8 يوليو. عندهما طفلان وكلب. يأتيان بالسيارة. رقم هاتف [[Ole]] المحمول 0174 20 19 18.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Jansen'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Ole und Rike Jansen]].',
      ),
      WritingField('Anreise', 'يوم الوصول', given: '03.07.'),
      WritingField(
        'Zahl der Nächte',
        'عدد الليالي',
        answers: ['5', 'fünf'],
        explanation: 'نعدّ الليالي بين الوصول والمغادرة: [[am 3. Juli an und fahren am 8. Juli]].',
      ),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['4', 'vier'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Ole und Rike Jansen … zwei Kinder]].',
      ),
      WritingField(
        'Tierart',
        'نوع الحيوان',
        answers: ['Hund', 'ein Hund'],
        explanation: '[[Tierart]] هو نوع الحيوان، لا اسمه: [[und einen Hund]].',
      ),
      WritingField(
        'Parkplatz (ja / nein)',
        'موقف سيارة (نعم / لا)',
        answers: ['ja'],
        explanation: 'من يأتي بالسيارة يحتاج إلى [[Parkplatz]]: [[kommen mit dem Auto]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0174 20 19 18'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Zahl der Nächte]]؟',
        answer: 'sieben Nächte',
        distractors: ['im Sommer', 'Zelt', 'Dienstag'],
        optionsAreGerman: true,
        explanation: 'نعدّ الليالي بين الوصول والمغادرة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-29',
    titleGerman: 'Eine Jacke im Internet',
    title: 'سترة عبر الإنترنت',
    situation: Phrase(
      'Ihr Vater Habib Saidi kauft im Internet eine Jacke. Er braucht Größe 52 und möchte sie in Braun. Er wohnt in 28195 Bremen, Weserstraße 5. Am Samstag ist er immer zu Hause. Er möchte zwei Stück, denn sein Bruder braucht auch eine Jacke.',
      'أبوك حبيب السعيدي يشتري سترة عبر الإنترنت. يحتاج إلى مقاس 52 ويريدها بنّية. يسكن في 28195 [[Bremen]]، [[Weserstraße]] رقم 5. يكون دائماً في البيت يوم السبت. يريد قطعتين لأن أخاه يحتاج أيضاً إلى سترة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Habib Saidi'),
      WritingField('Artikel', 'السلعة', given: 'Jacke'),
      WritingField(
        'Größe',
        'المقاس',
        answers: ['52'],
        explanation:
            '[[Größe]] هو المقاس، ويُكتب رقماً أو حرفاً: [[braucht Größe 52]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['braun'],
        explanation: 'اللون هنا صفة بلا نهاية وبحرف صغير: [[in Braun]].',
      ),
      WritingField(
        'Anzahl',
        'العدد',
        answers: ['2', 'zwei', 'zwei Stück', '2 Stück'],
        explanation: '[[Anzahl]] هو عدد القطع المطلوبة: [[zwei Stück]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        answers: ['Weserstraße 5'],
        explanation: 'في العنوان يأتي اسم الشارع ثم رقم المنزل: [[in 28195 Bremen, Weserstraße 5]].',
      ),
      WritingField(
        'Liefertag',
        'يوم التوصيل',
        answers: ['Samstag', 'am Samstag', 'samstags', 'Sonnabend'],
        explanation: '[[liefern]] يعني التوصيل: نختار اليوم الذي يكون فيه الشخص في البيت: [[Am Samstag ist er immer zu Hause]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Größe]]؟',
        answer: 'XL',
        distractors: ['rot', 'zwei', 'Hemd'],
        optionsAreGerman: true,
        explanation: '[[Größe]] هو المقاس، ويُكتب رقماً أو حرفاً.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-30',
    titleGerman: 'Neu beim Zahnarzt',
    title: 'مريض جديد عند طبيب الأسنان',
    situation: Phrase(
      'Ihre Tante Mounira Ghali geht zu einem neuen Zahnarzt. Sie ist am 17. April 1969 geboren. Sie ist bei der „Rheinkasse“ versichert und nimmt jeden Tag eine Tablette. Sie hat Zahnschmerzen, oben links. Mounira wohnt in Bonn und arbeitet als Köchin.',
      'خالتك منيرة غالي تذهب إلى طبيب أسنان جديد. وُلدت في 17 أبريل 1969. هي مؤمّنة لدى [[Rheinkasse]] وتأخذ كل يوم قرصاً. عندها ألم في الأسنان في الأعلى إلى اليسار. تسكن منيرة في [[Bonn]] وتعمل طبّاخة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Mounira Ghali'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '17.04.1969',
          '17.4.1969',
          '17.04.69',
          '17.4.69',
          '17. April 1969',
          '17 April 1969',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 17. April 1969 geboren]].',
      ),
      WritingField(
        'Krankenkasse',
        'شركة التأمين الصحي',
        answers: ['Rheinkasse'],
        explanation: '[[Krankenkasse]] هي شركة التأمين الصحي، و[[versichert bei]] يأتي قبل اسمها: [[bei der „Rheinkasse“ versichert]].',
      ),
      WritingField(
        'Medikamente (ja / nein)',
        'أدوية (نعم / لا)',
        answers: ['ja'],
        explanation: 'من لا يأخذ أدوية يكتب [[nein]]: [[nimmt jeden Tag eine Tablette]].',
      ),
      WritingField('Schmerzen (wo?)', 'مكان الألم', given: 'Zahn oben links'),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Bonn'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Bonn]].',
      ),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Köchin'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[arbeitet als Köchin]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Schmerzen]]؟',
        answer: 'Bauch',
        distractors: ['Husten', 'seit Montag', 'Tabletten'],
        optionsAreGerman: true,
        explanation: 'نكتب عضو الجسم الذي يؤلم.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-31',
    titleGerman: 'Der Fußballverein',
    title: 'نادي كرة القدم',
    situation: Phrase(
      'Frau Kone meldet ihren Sohn Ismael im Verein an. Ismael ist elf Jahre alt und möchte Fußball spielen. Seine Schuhgröße ist 37. Das Training ist am Montag um 17 Uhr. Im Notfall kann der Verein seine Schwester Mariam anrufen.',
      'السيدة [[Kone]] تسجّل ابنها [[Ismael]] في النادي. عمر [[Ismael]] إحدى عشرة سنة ويريد أن يلعب كرة القدم. مقاس حذائه 37. التدريب يوم الاثنين في الخامسة. عند الطوارئ يمكن للنادي أن يتّصل بأخته [[Mariam]].',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Kone'),
      WritingField(
        'Vorname',
        'الاسم الشخصي',
        answers: ['Ismael'],
        explanation: '[[Vorname]] هو الاسم الشخصي: [[ihren Sohn Ismael]].',
      ),
      WritingField(
        'Sportart',
        'نوع الرياضة',
        answers: ['Fußball'],
        explanation:
            'اسم الرياضة يُكتب بحرف كبير لأنه اسم: [[möchte Fußball spielen]].',
      ),
      WritingField(
        'Größe',
        'المقاس',
        answers: ['37'],
        explanation: '[[Größe]] هو المقاس، ويُكتب رقماً أو حرفاً: [[Seine Schuhgröße ist 37]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Montag', 'am Montag', 'montags'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[ist am Montag]].',
      ),
      WritingField('Uhrzeit', 'الوقت', given: '17 Uhr'),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: ['Mariam', 'Mariam Kone', 'Schwester Mariam'],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[seine Schwester Mariam anrufen]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Sportart]]؟',
        answer: 'Tennis',
        distractors: ['Trainerin', 'zwölf', 'Turnschuhe'],
        optionsAreGerman: true,
        explanation: 'اسم الرياضة يُكتب بحرف كبير لأنه اسم.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-32',
    titleGerman: 'Anmeldung im Bürgeramt',
    title: 'تسجيل السكن',
    situation: Phrase(
      'Ihre Bekannte Oksana Melnyk wohnt seit dem 1. März in 24103 Kiel, Fördeweg 22. Sie ist am 25. September 1988 in Odessa geboren. Sie kommt aus der Ukraine und ist verheiratet. Ihr Mann Taras und ihre Tochter wohnen auch in der Wohnung.',
      'معارفك [[Oksana Melnyk]] تسكن منذ 1 مارس في 24103 [[Kiel]]، [[Fördeweg]] رقم 22. وُلدت في 25 سبتمبر 1988 في أوديسا. هي من أوكرانيا ومتزوّجة. يسكن زوجها [[Taras]] وابنتها أيضاً في الشقّة.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Melnyk'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Oksana Melnyk]].',
      ),
      WritingField('Vorname', 'الاسم الشخصي', given: 'Oksana'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '25.09.1988',
          '25.9.1988',
          '25.09.88',
          '25.9.88',
          '25. September 1988',
          '25 September 1988',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 25. September 1988]].',
      ),
      WritingField(
        'Geburtsort',
        'مكان الميلاد',
        answers: ['Odessa'],
        explanation: '[[geboren in]] هو مكان الميلاد، لا مكان السكن الآن: [[in Odessa geboren]].',
      ),
      WritingField(
        'Familienstand (ledig / verheiratet)',
        'الحالة العائلية (أعزب / متزوّج)',
        answers: ['verheiratet'],
        explanation: '[[verheiratet]] لمن له زوج أو زوجة، و[[ledig]] لغير المتزوّج: [[und ist verheiratet]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Fördeweg 22',
      ),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['3', 'drei'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Ihr Mann Taras und ihre Tochter]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Straße, Hausnummer]]؟',
        answer: 'Goethestraße 45',
        distractors: ['80331 München', 'im Erdgeschoss', 'seit März'],
        optionsAreGerman: true,
        explanation: 'في العنوان يأتي اسم الشارع ثم رقم المنزل.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-33',
    titleGerman: 'Ein Nähkurs',
    title: 'دورة خياطة',
    situation: Phrase(
      'Ihre Schwiegermutter Zohra Meddeb möchte nähen lernen. Sie ist 60 Jahre alt und hat nur am Vormittag Zeit. Der Kurs beginnt am 9. Oktober und ist immer am Donnerstag. Er dauert zehn Wochen. Zohra wohnt in Kassel, Akazienweg 8.',
      'حماتك زهرة المدّب تريد أن تتعلّم الخياطة. عمرها 60 سنة ولا وقت لها إلا قبل الظهر. تبدأ الدورة في 9 أكتوبر وهي دائماً يوم الخميس. تستغرق عشرة أسابيع. تسكن زهرة في [[Kassel]]، [[Akazienweg]] رقم 8.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Zohra Meddeb'),
      WritingField(
        'Kurs',
        'الدورة',
        answers: ['Nähen', 'Nähkurs'],
        explanation: 'بعد [[möchte … lernen]] أو [[einen …kurs machen]] نعرف الدورة المطلوبة: [[möchte nähen lernen]].',
      ),
      WritingField(
        'Kurszeit (Vormittag / Abend)',
        'وقت الدورة (قبل الظهر / مساءً)',
        answers: ['Vormittag', 'am Vormittag', 'vormittags'],
        explanation: 'نختار الوقت الذي يكون فيه الشخص حرّاً، لا وقت عمله: [[nur am Vormittag Zeit]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '09.10.',
          '9.10.',
          '9. Oktober',
          '09.10',
          '9.10',
          '9 Oktober',
          'am 9. Oktober',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[beginnt am 9. Oktober]].',
      ),
      WritingField('Wochentag', 'يوم الأسبوع', given: 'Donnerstag'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['zehn Wochen', '10 Wochen'],
        explanation: '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[Er dauert zehn Wochen]].',
      ),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Kassel'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Kassel]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Kurszeit]]؟',
        answer: 'Nachmittag',
        distractors: ['am 5. Juni', 'zwei Stunden', 'Kursraum'],
        optionsAreGerman: true,
        explanation: 'نختار الوقت الذي يكون فيه الشخص حرّاً، لا وقت عمله.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-34',
    titleGerman: 'Der Stadtlauf',
    title: 'سباق المدينة',
    situation: Phrase(
      'Ihr Mitbewohner Emeka Obi möchte beim Stadtlauf mitmachen. Er ist Student, 23 Jahre alt, und läuft fünf Kilometer. Er kommt aus Nigeria. Er braucht ein T-Shirt in Größe L. Der Lauf ist am 11. Mai. Seine E-Mail ist emeka@post.example.',
      'زميلك في السكن [[Emeka Obi]] يريد أن يشارك في سباق المدينة. هو طالب، عمره 23 سنة، ويجري خمسة كيلومترات. هو من نيجيريا. يحتاج إلى قميص مقاس [[L]]. السباق في 11 مايو. بريده الإلكتروني [[emeka@post.example]].',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Emeka Obi'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['23', '23 Jahre', 'dreiundzwanzig'],
        explanation:
            '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[23 Jahre alt]].',
      ),
      WritingField(
        'Geschlecht (männlich / weiblich)',
        'الجنس (ذكر / أنثى)',
        answers: ['männlich'],
        explanation: '[[männlich]] تعني ذكر، و[[weiblich]] تعني أنثى: [[Er ist Student]].',
      ),
      WritingField(
        'Heimatland',
        'البلد الأصلي',
        answers: ['Nigeria'],
        explanation: '[[kommen aus]] يذكر البلد الأصلي: [[kommt aus Nigeria]].',
      ),
      WritingField(
        'Größe',
        'المقاس',
        answers: ['L', 'Größe L'],
        explanation:
            '[[Größe]] هو المقاس، ويُكتب رقماً أو حرفاً: [[in Größe L]].',
      ),
      WritingField('Datum', 'التاريخ', given: '11.05.'),
      WritingField(
        'E-Mail',
        'البريد الإلكتروني',
        answers: ['emeka@post.example'],
        explanation: 'عنوان البريد الإلكتروني فيه دائماً العلامة [[@]]: [[emeka@post.example]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Heimatland]]؟',
        answer: 'Portugal',
        distractors: ['Portugiesisch', 'Lissabon-Straße 2', 'ledig'],
        optionsAreGerman: true,
        explanation: '[[kommen aus]] يذكر البلد الأصلي.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-35',
    titleGerman: 'Blumen für Mama',
    title: 'أزهار لأمّي',
    situation: Phrase(
      'Ihr Bruder Malik Osmani schickt seiner Mutter Blumen zum Geburtstag. Sie heißt Hanife Osmani und wohnt in Ulm, Donauweg 13. Malik bestellt zwanzig Rosen in Rosa. Sie sollen am 5. März kommen. Er bezahlt mit Karte.',
      'أخوك [[Malik Osmani]] يرسل إلى أمّه أزهاراً في عيد ميلادها. اسمها [[Hanife Osmani]] وتسكن في [[Ulm]]، [[Donauweg]] رقم 13. يطلب [[Malik]] عشرين وردة وردية. يجب أن تصل في 5 مارس. يدفع بالبطاقة.',
    ),
    fields: [
      WritingField(
        'Empfänger',
        'المرسل إليه',
        answers: ['Hanife Osmani', 'Osmani, Hanife', 'Hanife'],
        explanation: '[[Empfänger]] هو من يستلم الطرد، و[[Absender]] من يرسله: [[Sie heißt Hanife Osmani]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Donauweg 13',
      ),
      WritingField('Wohnort', 'مكان السكن', given: 'Ulm'),
      WritingField(
        'Artikel',
        'السلعة',
        answers: ['Rosen', 'zwanzig Rosen', '20 Rosen'],
        explanation: '[[Artikel]] في الطلب هو السلعة، ونكتب الاسم بحرف كبير: [[zwanzig Rosen]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['rosa'],
        explanation: 'اللون هنا صفة بلا نهاية وبحرف صغير: [[in Rosa]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '05.03.',
          '5.3.',
          '5. März',
          '05.03',
          '5.3',
          '5 März',
          'am 5. März',
        ],
        explanation: '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 5. März]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Datum]]؟',
        answer: '21.11.',
        distractors: ['14 Uhr', 'Rosen', 'täglich'],
        optionsAreGerman: true,
        explanation: '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-36',
    titleGerman: 'Ins Krankenhaus',
    title: 'إلى المستشفى',
    situation: Phrase(
      'Ihr Nachbar Wilhelm Stark muss ins Krankenhaus, denn sein Knie ist kaputt. Er ist 74 Jahre alt und wohnt allein. Er nimmt jeden Morgen Medikamente. Er bleibt fünf Tage im Krankenhaus. Seine Tochter Petra Stark hilft ihm, man kann sie immer anrufen.',
      'جارك [[Wilhelm Stark]] يجب أن يدخل المستشفى لأن ركبته مصابة. عمره 74 سنة ويسكن وحده. يأخذ أدوية كل صباح. يبقى خمسة أيام في المستشفى. تساعده ابنته [[Petra Stark]]، ويمكن الاتصال بها دائماً.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Wilhelm Stark'),
      WritingField('Alter', 'العمر', given: '74'),
      WritingField(
        'Schmerzen (wo?)',
        'مكان الألم',
        answers: ['Knie', 'am Knie', 'das Knie'],
        explanation: 'نكتب عضو الجسم الذي يؤلم: [[sein Knie ist kaputt]].',
      ),
      WritingField(
        'Medikamente (ja / nein)',
        'أدوية (نعم / لا)',
        answers: ['ja'],
        explanation: 'من لا يأخذ أدوية يكتب [[nein]]: [[nimmt jeden Morgen Medikamente]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['fünf Tage', '5 Tage'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[bleibt fünf Tage]].',
      ),
      WritingField(
        'Geschlecht (männlich / weiblich)',
        'الجنس (ذكر / أنثى)',
        answers: ['männlich'],
        explanation: '[[männlich]] تعني ذكر، و[[weiblich]] تعني أنثى: [[sein Knie … Er ist 74 Jahre alt]].',
      ),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: [
          'Petra Stark',
          'Petra',
          'Tochter Petra',
          'Tochter Petra Stark',
        ],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[Seine Tochter Petra Stark]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Medikamente]]؟',
        answer: 'ja',
        distractors: ['Arzt', 'dreimal', 'Apotheke am Markt'],
        optionsAreGerman: true,
        explanation: 'من لا يأخذ أدوية يكتب [[nein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-37',
    titleGerman: 'Karten für ein Konzert',
    title: 'تذاكر لحفل موسيقي',
    situation: Phrase(
      'Ihre Kollegin Silvia Moser kauft Karten für ein Konzert. Sie geht mit ihrem Mann und zwei Freundinnen hin. Das Konzert ist am 30. November um 20 Uhr in Graz. Eine Karte kostet 25 Euro. Silvia bezahlt bar an der Kasse.',
      'زميلتك [[Silvia Moser]] تشتري تذاكر لحفل موسيقي. تذهب مع زوجها وصديقتين. الحفل في 30 نوفمبر في الثامنة مساءً في [[Graz]]. ثمن التذكرة 25 يورو. تدفع [[Silvia]] نقداً عند الصندوق.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Silvia Moser'),
      WritingField(
        'Wo?',
        'أين؟',
        answers: ['Graz', 'in Graz'],
        explanation: '[[wo]] تسأل عن المكان: [[in Graz]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '30.11.',
          '30. November',
          '30.11',
          '30 November',
          'am 30. November',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 30. November]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['20 Uhr', '20.00 Uhr', '20:00', '20.00', '20'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um 20 Uhr]].',
      ),
      WritingField(
        'Anzahl',
        'العدد',
        answers: ['4', 'vier', '4 Karten', 'vier Karten'],
        explanation: '[[Anzahl]] هو عدد القطع المطلوبة: [[mit ihrem Mann und zwei Freundinnen]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Wo]]؟',
        answer: 'Im Stadttheater',
        distractors: ['um acht', 'Sängerin', '25 Euro'],
        optionsAreGerman: true,
        explanation: '[[wo]] تسأل عن المكان.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-38',
    titleGerman: 'Nachhilfe in Mathe',
    title: 'دروس دعم في الرياضيات',
    situation: Phrase(
      'Herr Schuster sucht einen Lehrer für seine Tochter Nele. Nele geht in die Klasse 6a und braucht Hilfe in Mathematik. Sie hat am Mittwochnachmittag Zeit, von 15 bis 16 Uhr. Familie Schuster wohnt in Erfurt. Herr Schuster bezahlt jede Stunde bar.',
      'السيد [[Schuster]] يبحث عن معلّم لابنته [[Nele]]. [[Nele]] في الصفّ [[6a]] وتحتاج إلى مساعدة في الرياضيات. لها وقت بعد ظهر الأربعاء، من الثالثة إلى الرابعة. تسكن عائلة [[Schuster]] في [[Erfurt]]. يدفع السيد [[Schuster]] كل ساعة نقداً.',
    ),
    fields: [
      WritingField(
        'Vorname',
        'الاسم الشخصي',
        answers: ['Nele'],
        explanation: '[[Vorname]] هو الاسم الشخصي: [[seine Tochter Nele]].',
      ),
      WritingField(
        'Klasse',
        'الصفّ',
        answers: ['6a', 'Klasse 6a'],
        explanation:
            '[[Klasse]] في المدرسة هو الصفّ: [[geht in die Klasse 6a]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Mittwoch', 'am Mittwoch', 'mittwochs', 'Mittwochnachmittag'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[am Mittwochnachmittag Zeit]].',
      ),
      WritingField('Uhrzeit', 'الوقت', given: '15 Uhr'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['eine Stunde', '1 Stunde', '60 Minuten'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[von 15 bis 16 Uhr]].',
      ),
      WritingField('Wohnort', 'مكان السكن', given: 'Erfurt'),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[jede Stunde bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Dauer]]؟',
        answer: 'zwei Stunden',
        distractors: ['am Abend', 'um zwei Uhr', 'jeden Tag'],
        optionsAreGerman: true,
        explanation: '[[Dauer]] هي المدة، من الفعل [[dauern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-39',
    titleGerman: 'Der Handwerker kommt',
    title: 'عامل الصيانة قادم',
    situation: Phrase(
      'In der Wohnung von Ihrer Freundin Vesna Kralj ist die Dusche kaputt. Vesna wohnt in der Turmstraße 40 im zweiten Stock. Sie arbeitet viel und ist nur am Montag zu Hause. Der Handwerker kann ab acht Uhr kommen. Vesnas Handynummer ist 0160 48 47 46.',
      'الدُّش في شقّة صديقتك [[Vesna Kralj]] معطّل. تسكن [[Vesna]] في [[Turmstraße]] رقم 40 في الطابق الثاني. تعمل كثيراً ولا تكون في البيت إلا يوم الاثنين. يمكن لعامل الصيانة أن يأتي ابتداءً من الثامنة. رقم هاتف [[Vesna]] 0160 48 47 46.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Vesna Kralj'),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        answers: ['Turmstraße 40'],
        explanation: 'في العنوان يأتي اسم الشارع ثم رقم المنزل: [[in der Turmstraße 40]].',
      ),
      WritingField(
        'Stock',
        'الطابق',
        answers: [
          '2',
          'zweiter',
          '2.',
          'zwei',
          'zweiter Stock',
          'im zweiten Stock',
          '2. Stock',
        ],
        explanation: '[[im … Stock]] يذكر الطابق: [[im zweiten Stock]].',
      ),
      WritingField(
        'Problem',
        'المشكلة',
        answers: [
          'Dusche kaputt',
          'Dusche ist kaputt',
          'die Dusche ist kaputt',
          'kaputte Dusche',
          'Dusche',
        ],
        explanation: '[[kaputt sein]] و[[nicht funktionieren]] يذكران المشكلة: [[ist die Dusche kaputt]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Montag', 'am Montag', 'montags'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[nur am Montag zu Hause]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: [
          '8 Uhr',
          'ab 8 Uhr',
          '8.00 Uhr',
          '8:00',
          '8.00',
          '8',
          'acht Uhr',
          'ab acht Uhr',
        ],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[ab acht Uhr kommen]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0160 48 47 46'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Problem]]؟',
        answer: 'Heizung kaputt',
        distractors: ['Frau Kralj', 'morgen früh', 'zweiter Stock'],
        optionsAreGerman: true,
        explanation: '[[kaputt sein]] و[[nicht funktionieren]] يذكران المشكلة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-40',
    titleGerman: 'Die Monatskarte',
    title: 'البطاقة الشهرية',
    situation: Phrase(
      'Ihre Cousine Hajer Jlassi braucht eine Monatskarte. Sie ist Studentin und am 19. November 2003 geboren. Sie fährt jeden Tag mit der U-Bahn zur Universität. Die Karte soll ab dem 1. Oktober gelten. Hajer wohnt in Nürnberg. Sie bezahlt mit Karte.',
      'ابنة عمّك هاجر الجلاصي تحتاج إلى بطاقة شهرية. هي طالبة، ووُلدت في 19 نوفمبر 2003. تذهب كل يوم إلى الجامعة بالمترو. يجب أن تكون البطاقة صالحة من 1 أكتوبر. تسكن هاجر في [[Nürnberg]]. تدفع بالبطاقة.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Jlassi'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Hajer Jlassi]].',
      ),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '19.11.2003',
          '19.11.03',
          '19. November 2003',
          '19 November 2003',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 19. November 2003 geboren]].',
      ),
      WritingField('Wohnort', 'مكان السكن', given: 'Nürnberg'),
      WritingField(
        'Beruf',
        'المهنة',
        answers: ['Studentin'],
        explanation: 'بعد [[arbeiten als]] أو [[sein]] تأتي المهنة بلا أداة: [[Sie ist Studentin]].',
      ),
      WritingField(
        'Verkehrsmittel',
        'وسيلة النقل',
        answers: ['U-Bahn', 'mit der U-Bahn'],
        explanation: 'وسيلة النقل تأتي مع [[mit]] في النص، وفي الاستمارة نكتب الاسم فقط: [[mit der U-Bahn]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.10.',
          '1.10.',
          '1. Oktober',
          '01.10',
          '1.10',
          '1 Oktober',
          'am 1. Oktober',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[ab dem 1. Oktober]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        given: 'Karte',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Verkehrsmittel]]؟',
        answer: 'Straßenbahn',
        distractors: ['Bahnhof', 'jeden Tag', 'Monatskarte'],
        optionsAreGerman: true,
        explanation: 'وسيلة النقل تأتي مع [[mit]] في النص، وفي الاستمارة نكتب الاسم فقط.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-41',
    titleGerman: 'Tanzen zu zweit',
    title: 'الرقص لشخصين',
    situation: Phrase(
      'Ihre Nachbarn Jutta und Werner Kuhn möchten einen Tanzkurs machen. Sie haben am Freitag um 19 Uhr Zeit. Der Kurs beginnt am 21. Februar und dauert sechs Wochen. Werner bezahlt mit Karte. Das Telefon ist immer an: 0371 65 43 21.',
      'جاراك [[Jutta]] و[[Werner Kuhn]] يريدان أن يلتحقا بدورة رقص. لهما وقت يوم الجمعة في السابعة مساءً. تبدأ الدورة في 21 فبراير وتستغرق ستة أسابيع. يدفع [[Werner]] بالبطاقة. الهاتف مفتوح دائماً: 0371 65 43 21.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Kuhn'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Jutta und Werner Kuhn]].',
      ),
      WritingField('Kurs', 'الدورة', given: 'Tanzkurs'),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['2', 'zwei'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Jutta und Werner Kuhn]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: ['Freitag', 'am Freitag', 'freitags'],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[am Freitag um 19 Uhr]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '21.02.',
          '21.2.',
          '21. Februar',
          '21.02',
          '21.2',
          '21 Februar',
          'am 21. Februar',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[beginnt am 21. Februar]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['sechs Wochen', '6 Wochen'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[dauert sechs Wochen]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '0371 65 43 21'),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Anzahl der Personen]]؟',
        answer: '6',
        distractors: ['Paar', 'Samstag', 'sechs Uhr'],
        optionsAreGerman: true,
        explanation:
            '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-42',
    titleGerman: 'Pizza bestellen',
    title: 'طلب بيتزا',
    situation: Phrase(
      'Ihr Freund Matteo Ricci bestellt Essen nach Hause. Er möchte drei Pizzen, alle ohne Fleisch. Er wohnt in Kiel, Hafenstraße 9, im ersten Stock. Der Fahrer soll um 19 Uhr kommen. Matteo hat 40 Euro und bezahlt bar.',
      'صديقك [[Matteo Ricci]] يطلب الأكل إلى البيت. يريد ثلاث بيتزات، كلها بلا لحم. يسكن في [[Kiel]]، [[Hafenstraße]] رقم 9، في الطابق الأول. يجب أن يأتي السائق في السابعة مساءً. عند [[Matteo]] 40 يورو ويدفع نقداً.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Matteo Ricci'),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Hafenstraße 9',
      ),
      WritingField(
        'Stock',
        'الطابق',
        answers: [
          '1',
          'erster',
          '1.',
          'eins',
          'erster Stock',
          'im ersten Stock',
          '1. Stock',
        ],
        explanation: '[[im … Stock]] يذكر الطابق: [[im ersten Stock]].',
      ),
      WritingField(
        'Anzahl',
        'العدد',
        answers: ['3', 'drei', 'drei Pizzen', '3 Pizzen'],
        explanation: '[[Anzahl]] هو عدد القطع المطلوبة: [[drei Pizzen]].',
      ),
      WritingField(
        'Essen (mit Fleisch / vegetarisch)',
        'الأكل (بلحم / نباتي)',
        answers: ['vegetarisch'],
        explanation: '[[vegetarisch]] تعني بلا لحم: [[ohne Fleisch]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['19 Uhr', '19.00 Uhr', '19:00', '19.00', '19'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um 19 Uhr kommen]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Zahlungsweise]]؟',
        answer: 'mit Karte',
        distractors: ['12 Euro', 'Kasse', 'teuer'],
        optionsAreGerman: true,
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-43',
    titleGerman: 'Arbeit im Café',
    title: 'عمل في مقهى',
    situation: Phrase(
      'Ihre Mitbewohnerin Noor Khalaf möchte im Café „Morgenrot“ arbeiten. Sie ist 21 und Studentin. Sie kommt aus dem Irak. Sie hat schon ein Jahr als Kellnerin gearbeitet. Sie kann 15 Stunden pro Woche arbeiten, am liebsten am Vormittag. Sie kann am 1. April anfangen.',
      'زميلتك في السكن نور خلف تريد أن تعمل في مقهى [[Morgenrot]]. عمرها 21 سنة وهي طالبة. هي من العراق. عملت من قبل سنة نادلةً. تستطيع أن تعمل 15 ساعة في الأسبوع، وتفضّل قبل الظهر. يمكنها أن تبدأ في 1 أبريل.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Noor Khalaf'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['21', '21 Jahre', 'einundzwanzig'],
        explanation: '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Sie ist 21]].',
      ),
      WritingField(
        'Heimatland',
        'البلد الأصلي',
        answers: ['Irak', 'der Irak'],
        explanation: '[[kommen aus]] يذكر البلد الأصلي: [[aus dem Irak]].',
      ),
      WritingField('Beruf', 'المهنة', given: 'Kellnerin'),
      WritingField(
        'Stunden pro Woche',
        'الساعات في الأسبوع',
        answers: ['15', '15 Stunden', 'fünfzehn'],
        explanation:
            '[[pro Woche]] تعني في الأسبوع الواحد: [[15 Stunden pro Woche]].',
      ),
      WritingField(
        'Kurszeit (Vormittag / Abend)',
        'وقت الدورة (قبل الظهر / مساءً)',
        answers: ['Vormittag', 'am Vormittag', 'vormittags'],
        explanation: 'نختار الوقت الذي يكون فيه الشخص حرّاً، لا وقت عمله: [[am liebsten am Vormittag]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.04.',
          '1.4.',
          '1. April',
          '01.04',
          '1.4',
          '1 April',
          'am 1. April',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[am 1. April anfangen]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Stunden pro Woche]]؟',
        answer: '20 Stunden',
        distractors: ['20 Uhr', 'im Café', 'seit April'],
        optionsAreGerman: true,
        explanation: '[[pro Woche]] تعني في الأسبوع الواحد.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-44',
    titleGerman: 'Ferien auf dem Bauernhof',
    title: 'عطلة في المزرعة',
    situation: Phrase(
      'Familie Yildiz macht Ferien auf dem Bauernhof. Sie kommt am 25. Juli an und bleibt sieben Nächte. Es kommen die Eltern, die Oma und zwei Kinder. Alle möchten dort frühstücken. Ein Hund kommt auch mit. Herr Yildiz bezahlt mit Karte.',
      'عائلة [[Yildiz]] تقضي العطلة في مزرعة. تصل في 25 يوليو وتبقى سبع ليالٍ. يأتي الوالدان والجدّة وطفلان. يريد الجميع أن يفطروا هناك. يأتي معهم كلب أيضاً. يدفع السيد [[Yildiz]] بالبطاقة.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Yildiz'),
      WritingField('Anreise', 'يوم الوصول', given: '25.07.'),
      WritingField(
        'Zahl der Nächte',
        'عدد الليالي',
        answers: ['7', 'sieben'],
        explanation:
            'نعدّ الليالي بين الوصول والمغادرة: [[bleibt sieben Nächte]].',
      ),
      WritingField(
        'Erwachsene',
        'عدد البالغين',
        answers: ['3', 'drei'],
        explanation: '[[Erwachsene]] هم من بلغوا 18 سنة، والأطفال لا يُحسبون هنا: [[die Eltern, die Oma]].',
      ),
      WritingField(
        'Kinder',
        'عدد الأطفال',
        answers: ['2', 'zwei'],
        explanation: 'هنا نكتب عدد الأطفال فقط: [[zwei Kinder]].',
      ),
      WritingField(
        'Frühstück (ja / nein)',
        'الفطور (نعم / لا)',
        answers: ['ja'],
        explanation: 'اكتب [[ja]] إذا أراد الشخص الفطور و[[nein]] إذا لم يُرده: [[möchten dort frühstücken]].',
      ),
      WritingField(
        'Tierart',
        'نوع الحيوان',
        answers: ['Hund', 'ein Hund'],
        explanation:
            '[[Tierart]] هو نوع الحيوان، لا اسمه: [[Ein Hund kommt auch mit]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Kinder]]؟',
        answer: 'keine Kinder',
        distractors: ['Ferien', 'Eltern', 'Spielplatz'],
        optionsAreGerman: true,
        explanation: 'هنا نكتب عدد الأطفال فقط.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-45',
    titleGerman: 'Ein Auto mieten',
    title: 'استئجار سيارة',
    situation: Phrase(
      'Ihr Chef Klaus Hartmann mietet ein Auto. Er ist am 2. Mai 1971 geboren und hat einen Führerschein. Er holt das Auto am 16. September um acht Uhr in Münster ab. Er braucht es drei Tage. Er möchte kein weißes, sondern ein blaues Auto. Er bezahlt mit Karte.',
      'مديرك [[Klaus Hartmann]] يستأجر سيارة. وُلد في 2 مايو 1971 وعنده رخصة قيادة. يأخذ السيارة في 16 سبتمبر في الثامنة في [[Münster]]. يحتاج إليها ثلاثة أيام. لا يريد سيارة بيضاء بل زرقاء. يدفع بالبطاقة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Klaus Hartmann'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '02.05.1971',
          '2.5.1971',
          '02.05.71',
          '2.5.71',
          '2. Mai 1971',
          '2 Mai 1971',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 2. Mai 1971 geboren]].',
      ),
      WritingField(
        'Führerschein (ja / nein)',
        'رخصة القيادة (نعم / لا)',
        answers: ['ja'],
        explanation: '[[der Führerschein]] هو رخصة القيادة؛ [[kein]] تعني [[nein]]: [[hat einen Führerschein]].',
      ),
      WritingField('Wo?', 'أين؟', given: 'Münster'),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '16.09.',
          '16.9.',
          '16. September',
          '16.09',
          '16.9',
          '16 September',
          'am 16. September',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 16. September]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['drei Tage', '3 Tage'],
        explanation: '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[braucht es drei Tage]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['blau'],
        explanation:
            'اللون هنا صفة بلا نهاية وبحرف صغير: [[sondern ein blaues Auto]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Führerschein]]؟',
        answer: 'ja, seit 2015',
        distractors: ['Auto', '90 km', 'rot'],
        optionsAreGerman: true,
        explanation:
            '[[der Führerschein]] هو رخصة القيادة؛ [[kein]] تعني [[nein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-46',
    titleGerman: 'Babysitter gesucht',
    title: 'البحث عن جليسة أطفال',
    situation: Phrase(
      'Frau Costa sucht einen Babysitter für ihre Söhne Luis und Tomas. Luis ist drei und Tomas ist sechs Jahre alt. Der Babysitter soll am Samstagabend kommen, von 18 bis 23 Uhr. Zu Hause spricht die Familie Portugiesisch. Frau Costa wohnt in der Sonnenstraße 14.',
      'السيدة [[Costa]] تبحث عن جليسة أطفال لابنيها [[Luis]] و[[Tomas]]. عمر [[Luis]] ثلاث سنوات وعمر [[Tomas]] ست. يجب أن تأتي الجليسة مساء السبت من السادسة إلى الحادية عشرة. تتكلّم العائلة البرتغالية في البيت. تسكن السيدة [[Costa]] في [[Sonnenstraße]] رقم 14.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Costa'),
      WritingField(
        'Zahl der Kinder',
        'عدد الأطفال',
        answers: ['2', 'zwei'],
        explanation: '[[Zahl]] يعني العدد: نعدّ الأبناء والبنات معاً: [[ihre Söhne Luis und Tomas]].',
      ),
      WritingField(
        'Wochentag',
        'يوم الأسبوع',
        answers: [
          'Samstag',
          'am Samstag',
          'Samstagabend',
          'Sonnabend',
          'am Samstagabend',
        ],
        explanation: 'مع أيام الأسبوع نستعمل [[am]]، وفي الاستمارة يكفي اسم اليوم: [[am Samstagabend kommen]].',
      ),
      WritingField('Uhrzeit', 'الوقت', given: '18 Uhr'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['fünf Stunden', '5 Stunden'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[von 18 bis 23 Uhr]].',
      ),
      WritingField(
        'Muttersprache',
        'اللغة الأم',
        answers: ['Portugiesisch'],
        explanation: '[[Muttersprache]] هي اللغة التي نتكلّمها في البيت منذ الطفولة: [[spricht die Familie Portugiesisch]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        answers: ['Sonnenstraße 14'],
        explanation: 'في العنوان يأتي اسم الشارع ثم رقم المنزل: [[in der Sonnenstraße 14]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Zahl der Kinder]]؟',
        answer: 'eins',
        distractors: ['Mädchen', 'Schule', 'Familie Meier'],
        optionsAreGerman: true,
        explanation: '[[Zahl]] يعني العدد: نعدّ الأبناء والبنات معاً.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-47',
    titleGerman: 'Malwettbewerb',
    title: 'مسابقة رسم',
    situation: Phrase(
      'Die Bibliothek macht einen Malwettbewerb. Ihre Nichte Selin Kaya möchte mitmachen. Sie ist sieben Jahre alt und geht in die Klasse 2c. Sie hat eine Katze gemalt. Das Bild muss bis zum 31. Mai da sein. Selin wohnt mit ihrer Mutter in Ulm.',
      'تنظّم المكتبة مسابقة رسم. ابنة أخيك [[Selin Kaya]] تريد أن تشارك. عمرها سبع سنوات وهي في الصفّ [[2c]]. رسمت قطّة. يجب أن تصل اللوحة حتى 31 مايو. تسكن [[Selin]] مع أمّها في [[Ulm]].',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Kaya'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Selin Kaya]].',
      ),
      WritingField('Vorname', 'الاسم الشخصي', given: 'Selin'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['7', 'sieben', '7 Jahre', 'sieben Jahre'],
        explanation: '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[Sie ist sieben Jahre alt]].',
      ),
      WritingField(
        'Klasse',
        'الصفّ',
        answers: ['2c', 'Klasse 2c'],
        explanation:
            '[[Klasse]] في المدرسة هو الصفّ: [[geht in die Klasse 2c]].',
      ),
      WritingField(
        'Tierart',
        'نوع الحيوان',
        answers: ['Katze', 'eine Katze'],
        explanation:
            '[[Tierart]] هو نوع الحيوان، لا اسمه: [[eine Katze gemalt]].',
      ),
      WritingField('Datum', 'التاريخ', given: '31.05.'),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Ulm'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[in Ulm]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Wohnort]]؟',
        answer: 'Stuttgart',
        distractors: ['Schweizer Straße', 'aus Ungarn', 'zu Hause'],
        optionsAreGerman: true,
        explanation:
            '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-48',
    titleGerman: 'Wandern in den Alpen',
    title: 'المشي في جبال الألب',
    situation: Phrase(
      'Ihre Freundin Katrin Beer möchte am 6. August mit einer Gruppe wandern. Die Gruppe trifft sich um 7.30 Uhr am Bahnhof und ist am Abend wieder zu Hause. Katrin ist 38 Jahre alt. Sie isst kein Fleisch. Ihre Schwester Doris kann man im Notfall anrufen.',
      'صديقتك [[Katrin Beer]] تريد أن تمشي في 6 أغسطس مع مجموعة في الجبال. تلتقي المجموعة في السابعة والنصف عند محطّة القطار وترجع مساءً إلى البيت. عمر [[Katrin]] 38 سنة. لا تأكل اللحم. يمكن الاتصال بأختها [[Doris]] عند الطوارئ.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Katrin Beer'),
      WritingField(
        'Alter',
        'العمر',
        answers: ['38', '38 Jahre', 'achtunddreißig'],
        explanation:
            '[[Alter]] هو العمر، ويُذكر مع [[sein]]: [[ist 38 Jahre alt]].',
      ),
      WritingField('Datum', 'التاريخ', given: '06.08.'),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: [
          '7.30 Uhr',
          '7:30',
          '7:30 Uhr',
          '7.30',
          'halb acht',
          '07:30',
          '07.30 Uhr',
        ],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[um 7.30 Uhr am Bahnhof]].',
      ),
      WritingField(
        'Übernachtung (ja / nein)',
        'المبيت (نعم / لا)',
        answers: ['nein'],
        explanation: '[[übernachten]] يعني المبيت؛ من يرجع إلى البيت مساءً يكتب [[nein]]: [[am Abend wieder zu Hause]].',
      ),
      WritingField(
        'Essen (mit Fleisch / vegetarisch)',
        'الأكل (بلحم / نباتي)',
        answers: ['vegetarisch'],
        explanation: '[[vegetarisch]] تعني بلا لحم: [[isst kein Fleisch]].',
      ),
      WritingField(
        'Kontakt im Notfall',
        'للاتصال عند الطوارئ',
        answers: ['Doris', 'Schwester Doris', 'Doris Beer'],
        explanation: '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به: [[Ihre Schwester Doris]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Kontakt im Notfall]]؟',
        answer: 'meine Frau Karin',
        distractors: ['Krankenhaus', 'Tabletten', 'morgen'],
        optionsAreGerman: true,
        explanation:
            '[[im Notfall]] تعني عند الطوارئ: نكتب اسم الشخص الذي نتّصل به.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-49',
    titleGerman: 'Die A1-Prüfung',
    title: 'امتحان المستوى الأول',
    situation: Phrase(
      'Ihr Freund Tesfay Haile möchte die Prüfung A1 machen. Er ist am 12. Juni 1997 in Asmara geboren. Er kommt aus Eritrea und seine Muttersprache ist Tigrinya. Die Prüfung ist am 24. Januar. Sein Kurs war in der Sprachschule „Brücke“. Er bezahlt mit Karte.',
      'صديقك [[Tesfay Haile]] يريد أن يجتاز امتحان [[A1]]. وُلد في 12 يونيو 1997 في أسمرة. هو من إريتريا ولغته الأم التيغرينية. الامتحان في 24 يناير. كانت دورته في مدرسة اللغات [[Brücke]]. يدفع بالبطاقة.',
    ),
    fields: [
      WritingField(
        'Familienname',
        'اسم العائلة',
        answers: ['Haile'],
        explanation: '[[Familienname]] هو اسم العائلة، ويأتي بعد الاسم الشخصي: [[Tesfay Haile]].',
      ),
      WritingField('Vorname', 'الاسم الشخصي', given: 'Tesfay'),
      WritingField(
        'Geburtsdatum',
        'تاريخ الميلاد',
        answers: [
          '12.06.1997',
          '12.6.1997',
          '12.06.97',
          '12.6.97',
          '12. Juni 1997',
          '12 Juni 1997',
        ],
        explanation: '[[geboren am]] يأتي قبل تاريخ الميلاد: اليوم ثم الشهر ثم السنة: [[am 12. Juni 1997]].',
      ),
      WritingField(
        'Geburtsort',
        'مكان الميلاد',
        answers: ['Asmara'],
        explanation: '[[geboren in]] هو مكان الميلاد، لا مكان السكن الآن: [[in Asmara geboren]].',
      ),
      WritingField(
        'Muttersprache',
        'اللغة الأم',
        answers: ['Tigrinya'],
        explanation: '[[Muttersprache]] هي اللغة التي نتكلّمها في البيت منذ الطفولة: [[seine Muttersprache ist Tigrinya]].',
      ),
      WritingField('Datum', 'التاريخ', given: '24.01.'),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Muttersprache]]؟',
        answer: 'Persisch',
        distractors: ['aus dem Iran', 'Sprachschule', 'gut'],
        optionsAreGerman: true,
        explanation:
            '[[Muttersprache]] هي اللغة التي نتكلّمها في البيت منذ الطفولة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-50',
    titleGerman: 'Hilfe beim Sommerfest',
    title: 'المساعدة في حفل الصيف',
    situation: Phrase(
      'Die Schule macht am 29. Juni ein Sommerfest. Ihre Nachbarin Magda Wozniak möchte helfen. Sie hat ab 14 Uhr Zeit und kann drei Stunden bleiben. Sie bringt einen Kuchen mit. Ihr Sohn Jakub geht in die Klasse 1a. Ihre Telefonnummer ist 030 41 42 43.',
      'تقيم المدرسة في 29 يونيو حفلاً صيفياً. جارتك [[Magda Wozniak]] تريد أن تساعد. لها وقت ابتداءً من الثانية بعد الظهر ويمكنها أن تبقى ثلاث ساعات. تُحضر معها كعكة. ابنها [[Jakub]] في الصفّ [[1a]]. رقم هاتفها 030 41 42 43.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Magda Wozniak'),
      WritingField(
        'Klasse',
        'الصفّ',
        answers: ['1a', 'Klasse 1a'],
        explanation:
            '[[Klasse]] في المدرسة هو الصفّ: [[geht in die Klasse 1a]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '29.06.',
          '29.6.',
          '29. Juni',
          '29.06',
          '29.6',
          '29 Juni',
          'am 29. Juni',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 29. Juni]].',
      ),
      WritingField(
        'Uhrzeit',
        'الوقت',
        answers: ['14 Uhr', 'ab 14 Uhr', '14.00 Uhr', '14:00', '14.00', '14'],
        explanation: 'مع الساعة نستعمل [[um]]، وبعد الظهر نكتب الأرقام من 13 إلى 24: [[ab 14 Uhr Zeit]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['drei Stunden', '3 Stunden'],
        explanation: '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[kann drei Stunden bleiben]].',
      ),
      WritingField('Telefon', 'الهاتف', given: '030 41 42 43'),
      WritingField(
        'Inhalt',
        'المحتوى',
        answers: ['Kuchen', 'ein Kuchen', 'einen Kuchen'],
        explanation:
            '[[Inhalt]] هو ما يوجد في الداخل: [[bringt einen Kuchen mit]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Inhalt]]؟',
        answer: 'Laptop und Schlüssel',
        distractors: ['Rucksack', 'im Zug', 'schwarz'],
        optionsAreGerman: true,
        explanation: '[[Inhalt]] هو ما يوجد في الداخل.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-51',
    titleGerman: 'Stadtrundfahrt für die Gruppe',
    title: 'جولة في المدينة للمجموعة',
    situation: Phrase(
      'Ihre Lehrerin Frau Simon plant eine Stadtrundfahrt in Dresden. Im Kurs sind 15 Personen und Frau Simon kommt auch mit. Die Fahrt ist am 8. Mai um elf Uhr. Sie dauert zwei Stunden. Die Gruppe fährt mit dem Schiff. Frau Simon bezahlt mit Karte.',
      'معلّمتك السيدة [[Simon]] تخطّط لجولة في [[Dresden]]. في الدورة 15 شخصاً، وتأتي السيدة [[Simon]] معهم أيضاً. الجولة في 8 مايو في الحادية عشرة. تستغرق ساعتين. تذهب المجموعة بالسفينة. تدفع السيدة [[Simon]] بالبطاقة.',
    ),
    fields: [
      WritingField('Familienname', 'اسم العائلة', given: 'Simon'),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['16', 'sechzehn'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[15 Personen und Frau Simon]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '08.05.',
          '8.5.',
          '8. Mai',
          '08.05',
          '8.5',
          '8 Mai',
          'am 8. Mai',
        ],
        explanation: '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 8. Mai]].',
      ),
      WritingField('Uhrzeit', 'الوقت', given: '11 Uhr'),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['zwei Stunden', '2 Stunden'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[dauert zwei Stunden]].',
      ),
      WritingField(
        'Verkehrsmittel',
        'وسيلة النقل',
        answers: ['Schiff', 'das Schiff', 'mit dem Schiff'],
        explanation: 'وسيلة النقل تأتي مع [[mit]] في النص، وفي الاستمارة نكتب الاسم فقط: [[mit dem Schiff]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['Karte', 'mit Karte'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[bezahlt mit Karte]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Anzahl der Personen]]؟',
        answer: '17',
        distractors: ['Montag', 'Gruppe A', 'alle'],
        optionsAreGerman: true,
        explanation:
            '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-52',
    titleGerman: 'Parken vor dem Haus',
    title: 'الوقوف أمام البيت',
    situation: Phrase(
      'Ihre Nachbarin Dagmar Fuchs braucht einen Parkausweis. Sie wohnt in 65183 Wiesbaden, Wilhelmsplatz 6. Ihr Auto ist rot. Sie arbeitet bei der Firma Solaris. Der Ausweis soll am 1. Juli beginnen und ein Jahr gelten. Er kostet 60 Euro. Dagmar bezahlt bar.',
      'جارتك [[Dagmar Fuchs]] تحتاج إلى بطاقة موقف. تسكن في 65183 [[Wiesbaden]]، [[Wilhelmsplatz]] رقم 6. سيارتها حمراء. تعمل في شركة [[Solaris]]. يجب أن تبدأ البطاقة في 1 يوليو وتكون صالحة سنة. ثمنها 60 يورو. تدفع [[Dagmar]] نقداً.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Dagmar Fuchs'),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['65183'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 65183 Wiesbaden]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['rot'],
        explanation:
            'اللون هنا صفة بلا نهاية وبحرف صغير: [[Ihr Auto ist rot]].',
      ),
      WritingField('Firma', 'الشركة', given: 'Solaris'),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '01.07.',
          '1.7.',
          '1. Juli',
          '01.07',
          '1.7',
          '1 Juli',
          'am 1. Juli',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[am 1. Juli beginnen]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['ein Jahr', '1 Jahr', '12 Monate', 'zwölf Monate'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[ein Jahr gelten]].',
      ),
      WritingField(
        'Zahlungsweise (bar / Karte)',
        'طريقة الدفع (نقداً / بالبطاقة)',
        answers: ['bar'],
        explanation: '[[bar]] تعني نقداً، و[[mit Karte]] تعني بالبطاقة: [[Dagmar bezahlt bar]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Postleitzahl]]؟',
        answer: '20095',
        distractors: ['0221 45 67', 'Hausnummer 12', 'Hamburg'],
        optionsAreGerman: true,
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-53',
    titleGerman: 'Eine Katze gefunden',
    title: 'قطّة وُجدت في الشارع',
    situation: Phrase(
      'Ihr Bekannter Ivo Marek hat am 5. Dezember eine Katze gefunden. Sie war im Park und hatte großen Hunger. Die Katze ist weiß und noch klein. Ivo wohnt in Regensburg und kann die Katze eine Woche behalten. Seine Telefonnummer ist 0941 58 57 56.',
      'معارفك [[Ivo Marek]] وجد في 5 ديسمبر قطّة. كانت في الحديقة وكانت جائعة جداً. القطّة بيضاء وما زالت صغيرة. يسكن [[Ivo]] في [[Regensburg]] ويمكنه أن يحتفظ بالقطّة أسبوعاً. رقم هاتفه 0941 58 57 56.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Ivo Marek'),
      WritingField('Tierart', 'نوع الحيوان', given: 'Katze'),
      WritingField(
        'Wo?',
        'أين؟',
        answers: ['Park', 'im Park', 'der Park'],
        explanation: '[[wo]] تسأل عن المكان: [[Sie war im Park]].',
      ),
      WritingField(
        'Datum',
        'التاريخ',
        answers: [
          '05.12.',
          '5.12.',
          '5. Dezember',
          '05.12',
          '5.12',
          '5 Dezember',
          'am 5. Dezember',
        ],
        explanation:
            '[[am]] تأتي قبل التاريخ: اليوم ثم الشهر: [[am 5. Dezember]].',
      ),
      WritingField(
        'Farbe',
        'اللون',
        answers: ['weiß'],
        explanation:
            'اللون هنا صفة بلا نهاية وبحرف صغير: [[Die Katze ist weiß]].',
      ),
      WritingField(
        'Wohnort',
        'مكان السكن',
        answers: ['Regensburg'],
        explanation: '[[Wohnort]] هو المدينة التي يسكن فيها الشخص، من الفعل [[wohnen]]: [[wohnt in Regensburg]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['eine Woche', '1 Woche', '7 Tage', 'sieben Tage'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[eine Woche behalten]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Beginn]]؟',
        answer: '1. Februar',
        distractors: ['vier Wochen', 'Sprachkurs', 'um neun'],
        optionsAreGerman: true,
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-54',
    titleGerman: 'Hin und zurück nach Wien',
    title: 'ذهاب وإياب إلى فيينا',
    situation: Phrase(
      'Ihr Bruder Hamza Rezgui reist mit dem Zug von Passau nach Wien. Er fährt am 27. März hin und am 31. März zurück. Sein Freund Ali fährt auch mit. In Wien brauchen sie ein Zimmer für zwei Personen. Hamza bezahlt die Tickets mit Karte.',
      'أخوك حمزة الرزقي يسافر بالقطار من [[Passau]] إلى فيينا. يذهب في 27 مارس ويرجع في 31 مارس. يسافر معه صديقه علي أيضاً. يحتاجان في فيينا إلى غرفة لشخصين. يدفع حمزة ثمن التذاكر بالبطاقة.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Hamza Rezgui'),
      WritingField(
        'Abfahrt in',
        'مكان الانطلاق',
        answers: ['Passau'],
        explanation: '[[von … nach]]: المدينة بعد [[von]] هي مكان الانطلاق: [[von Passau nach Wien]].',
      ),
      WritingField('Reiseziel', 'وجهة السفر', given: 'Wien'),
      WritingField(
        'Anzahl der Personen',
        'عدد الأشخاص',
        answers: ['2', 'zwei'],
        explanation: '[[Anzahl der Personen]] هو عدد كل الأشخاص، ومنهم صاحب الطلب: [[Sein Freund Ali fährt auch mit]].',
      ),
      WritingField(
        'Hin und zurück (ja / nein)',
        'ذهاب وإياب (نعم / لا)',
        answers: ['ja'],
        explanation: 'من يرجع أيضاً يكتب [[ja]]: [[am 31. März zurück]].',
      ),
      WritingField(
        'Zimmer (Einzelzimmer / Doppelzimmer)',
        'الغرفة (لشخص / لشخصين)',
        answers: ['Doppelzimmer'],
        explanation: '[[Einzelzimmer]] لشخص واحد، و[[Doppelzimmer]] لشخصين: [[ein Zimmer für zwei Personen]].',
      ),
      WritingField(
        'Verkehrsmittel',
        'وسيلة النقل',
        answers: ['Zug', 'der Zug', 'mit dem Zug', 'Bahn'],
        explanation: 'وسيلة النقل تأتي مع [[mit]] في النص، وفي الاستمارة نكتب الاسم فقط: [[mit dem Zug]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Abfahrt in]]؟',
        answer: 'Salzburg',
        distractors: ['mit dem Bus', 'um elf', 'Reisepass'],
        optionsAreGerman: true,
        explanation: '[[von … nach]]: المدينة بعد [[von]] هي مكان الانطلاق.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-55',
    titleGerman: 'Die Zeitung jeden Morgen',
    title: 'الجريدة كل صباح',
    situation: Phrase(
      'Ihr Opa Friedrich Haas möchte jeden Samstag die „Neue Stadtzeitung“ lesen. Er wohnt in 87435 Kempten, Bachweg 1. Die erste Zeitung soll am 5. Oktober kommen. Er möchte sie erst einmal drei Monate lesen. Opa hat keine E-Mail-Adresse, aber ein Telefon: 0831 26 25 24. Er bezahlt bar.',
      'جدّك [[Friedrich Haas]] يريد أن يقرأ كل سبت جريدة [[Neue Stadtzeitung]]. يسكن في 87435 [[Kempten]]، [[Bachweg]] رقم 1. يجب أن تصل الجريدة الأولى في 5 أكتوبر. يريد أن يقرأها في البداية ثلاثة أشهر. ليس عند جدّك بريد إلكتروني، لكن عنده هاتف: 0831 26 25 24. يدفع نقداً.',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Friedrich Haas'),
      WritingField(
        'Postleitzahl',
        'الرمز البريدي',
        answers: ['87435'],
        explanation: '[[die Postleitzahl]] خمسة أرقام قبل اسم المدينة: [[in 87435 Kempten]].',
      ),
      WritingField(
        'Straße, Hausnummer',
        'الشارع ورقم المنزل',
        given: 'Bachweg 1',
      ),
      WritingField(
        'Liefertag',
        'يوم التوصيل',
        answers: [
          'Samstag',
          'am Samstag',
          'samstags',
          'Sonnabend',
          'jeden Samstag',
        ],
        explanation: '[[liefern]] يعني التوصيل: نختار اليوم الذي يكون فيه الشخص في البيت: [[jeden Samstag]].',
      ),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '05.10.',
          '5.10.',
          '5. Oktober',
          '05.10',
          '5.10',
          '5 Oktober',
          'am 5. Oktober',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[am 5. Oktober kommen]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['drei Monate', '3 Monate'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[drei Monate lesen]].',
      ),
      WritingField(
        'Telefon',
        'الهاتف',
        answers: ['0831 26 25 24'],
        explanation: '[[die Telefonnummer]] هي رقم الهاتف: [[ein Telefon: 0831 26 25 24]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[Telefon]]؟',
        answer: '0511 38 37 36',
        distractors: ['30159 Hannover', '14.02.1990', 'Handyvertrag'],
        optionsAreGerman: true,
        explanation: '[[die Telefonnummer]] هي رقم الهاتف.',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-a1-1-56',
    titleGerman: 'Deutsch lernen in Österreich',
    title: 'تعلّم الألمانية في النمسا',
    situation: Phrase(
      'Ihre Freundin Beatriz Lopes macht im Sommer einen Deutschkurs in Salzburg. Sie kommt aus Brasilien und spricht Portugiesisch. Der Kurs beginnt am 14. Juli und dauert vier Wochen. Beatriz braucht ein Zimmer für sich allein. Sie lernt am Vormittag. Ihre E-Mail ist beatriz@post.example.',
      'صديقتك [[Beatriz Lopes]] تتعلّم الألمانية في الصيف في دورة في سالزبورغ. هي من البرازيل وتتكلّم البرتغالية. تبدأ الدورة في 14 يوليو وتستغرق أربعة أسابيع. تحتاج [[Beatriz]] إلى غرفة لها وحدها. تدرس قبل الظهر. بريدها الإلكتروني [[beatriz@post.example]].',
    ),
    fields: [
      WritingField('Name', 'الاسم', given: 'Beatriz Lopes'),
      WritingField(
        'Heimatland',
        'البلد الأصلي',
        answers: ['Brasilien'],
        explanation:
            '[[kommen aus]] يذكر البلد الأصلي: [[kommt aus Brasilien]].',
      ),
      WritingField('Muttersprache', 'اللغة الأم', given: 'Portugiesisch'),
      WritingField(
        'Beginn',
        'البداية',
        answers: [
          '14.07.',
          '14.7.',
          '14. Juli',
          '14.07',
          '14.7',
          '14 Juli',
          'am 14. Juli',
        ],
        explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية: [[beginnt am 14. Juli]].',
      ),
      WritingField(
        'Dauer',
        'المدة',
        answers: ['vier Wochen', '4 Wochen'],
        explanation:
            '[[Dauer]] هي المدة، من الفعل [[dauern]]: [[dauert vier Wochen]].',
      ),
      WritingField(
        'Zimmer (Einzelzimmer / Doppelzimmer)',
        'الغرفة (لشخص / لشخصين)',
        answers: ['Einzelzimmer'],
        explanation: '[[Einzelzimmer]] لشخص واحد، و[[Doppelzimmer]] لشخصين: [[ein Zimmer für sich allein]].',
      ),
      WritingField(
        'E-Mail',
        'البريد الإلكتروني',
        answers: ['beatriz@post.example'],
        explanation: 'عنوان البريد الإلكتروني فيه دائماً العلامة [[@]]: [[beatriz@post.example]].',
      ),
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'ماذا تكتب في خانة [[E-Mail]]؟',
        answer: 'tom@post.example',
        distractors: ['Tom Lindgren', 'www.post.example', 'Postweg 5'],
        optionsAreGerman: true,
        explanation: 'عنوان البريد الإلكتروني فيه دائماً العلامة [[@]].',
      ),
    ],
  ),
];

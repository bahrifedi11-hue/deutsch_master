import '../../models/reading.dart';

/// نصوص A1 القصيرة (إعلانات، رسائل، لوحات، مواعيد… كيف قراءة امتحان A1): مع
/// الـ20 الأوائل في `a1_readings.dart`، نص لكل نهار من الـ56 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const a1Reading21 = ReadingPassage(
  id: 'a1-reading-21',
  levelCode: 'A1',
  afterLessonId: 'a1-08-nominative',
  title: 'Zu verkaufen',
  titleTranslation: 'للبيع',
  text:
      'Ich verkaufe ein Sofa. '
      'Es ist grau, modern und sehr bequem. '
      'Das Sofa ist zwei Jahre alt, aber es ist noch sauber. '
      'Es kostet 90 Euro.\n\n'
      'Ich habe auch einen Teppich. '
      'Er ist rot und nicht so groß. '
      'Er ist leider ein bisschen schmutzig, deshalb kostet er nur 10 Euro.\n\n'
      'Die Lampe ist kaputt. '
      'Ich möchte für sie kein Geld.\n\n'
      'Du findest mich in der Gartenstraße 5. '
      'Ich bin am Abend zu Hause. '
      'Tom',
  questions: [
    ReadingChoice(
      question: 'Wie ist das Sofa?',
      options: ['bequem', 'kaputt', 'hässlich'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was kostet der Teppich?',
      options: ['90 Euro', '10 Euro', '2 Euro'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Die Lampe kostet auch 10 Euro.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Tom ist am Abend zu Hause.', answer: true),
  ],
);

const a1Reading22 = ReadingPassage(
  id: 'a1-reading-22',
  levelCode: 'A1',
  afterLessonId: 'a1-09-accusative',
  title: 'Ein Paket ist da',
  titleTranslation: 'وصل طرد',
  text:
      'Liebe Frau Haddad,\n\n'
      'ich bin heute um elf Uhr bei Ihnen, aber Sie sind nicht zu Hause. '
      'Ihr Paket ist jetzt bei Frau Klein. '
      'Sie wohnt auch hier, Hausnummer 14.\n\n'
      'Sie bekommen auch einen Brief aus Frankreich. '
      'Er liegt im Briefkasten.\n\n'
      'Bitte holen Sie das Paket heute Abend. '
      'Frau Klein ist morgen nicht da.\n\n'
      'Viele Grüße\n\n'
      'Ihre Post',
  questions: [
    ReadingChoice(
      question: 'Wo ist das Paket?',
      options: ['im Briefkasten', 'bei Frau Klein', 'bei der Post'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Woher kommt der Brief?',
      options: ['aus Frankreich', 'aus Deutschland', 'aus Tunesien'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Frau Klein ist morgen zu Hause.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Frau Haddad ist um elf Uhr nicht zu Hause.',
      answer: true,
    ),
  ],
);

const a1Reading23 = ReadingPassage(
  id: 'a1-reading-23',
  levelCode: 'A1',
  afterLessonId: 'a1-10-accusative-pronouns',
  title: 'Die Party bei Nina',
  titleTranslation: 'حفلة نينا',
  text:
      'Hallo Samir,\n\n'
      'am Samstag mache ich eine Party. '
      'Ich lade dich ein! '
      'Meine Kollegen kommen und auch mein Bruder Paul. '
      'Kennst du ihn? '
      'Er ist sehr nett und lernt Arabisch.\n\n'
      'Wir tanzen und essen zusammen. '
      'Hast du eine Partnerin? '
      'Sie ist auch mein Gast. '
      'Du kannst aber auch allein kommen.\n\n'
      'Meine Wohnung ist klein, aber für uns ist sie groß genug.\n\n'
      'Ich warte auf euch!\n\n'
      'Deine Nina',
  questions: [
    ReadingChoice(
      question: 'Wann ist die Party?',
      options: ['am Samstag', 'am Sonntag', 'heute'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wer lernt Arabisch?',
      options: ['Nina', 'Samir', 'Paul'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Samir muss eine Partnerin haben.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Die Wohnung von Nina ist klein.',
      answer: true,
    ),
  ],
);

const a1Reading24 = ReadingPassage(
  id: 'a1-reading-24',
  levelCode: 'A1',
  afterLessonId: 'a1-11-negation',
  title: 'Wer geht mit?',
  titleTranslation: 'من يذهب معنا؟',
  text:
      'Lena: Hallo! '
      'Wer hat morgen Lust auf Pizza bei „Milano“?\n\n'
      'Omar: Ich nicht. '
      'Ich habe leider nicht genug Geld.\n\n'
      'Lena: Kein Problem, mein Bruder arbeitet dort. '
      'Wir bezahlen nichts.\n\n'
      'Omar: Wirklich? '
      'Dann komme ich gern!\n\n'
      'Mia: Und ich? '
      'Ich komme auch!\n\n'
      'Lena: Oh, der Tisch ist nur für drei Personen. '
      'Jonas, kommst du?\n\n'
      'Jonas: Nein, ich bin krank. '
      'Mia, dann bist du die Nummer drei.\n\n'
      'Mia: Danke, Jonas! '
      'Das ist ein Glück für mich.',
  questions: [
    ReadingChoice(
      question: 'Wer arbeitet bei „Milano“?',
      options: ['Omar', 'der Bruder von Lena', 'Jonas'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Warum kommt Jonas nicht?',
      options: ['Er ist krank.', 'Er hat kein Geld.', 'Er hat keine Lust.'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Omar muss für die Pizza bezahlen.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Mia kommt auch mit.', answer: true),
  ],
);

const a1Reading25 = ReadingPassage(
  id: 'a1-reading-25',
  levelCode: 'A1',
  afterLessonId: 'a1-12-possessives',
  title: 'Neu im Sportklub',
  titleTranslation: 'جديد في النادي الرياضي',
  text:
      'Name: Ich heiße Aylin Kaya.\n\n'
      'Alter: 26 Jahre\n\n'
      'Wohnort: Bremen\n\n'
      'Familie: Ich bin verheiratet. '
      'Unser Sohn heißt Can.\n\n'
      'Ich komme aus Izmir und wohne seit drei Jahren hier. '
      'Ich spiele gern Ball, aber ich bin nicht so gut. '
      'Mein Mann schwimmt lieber.\n\n'
      'Ich suche eine Freundin für den Sport. '
      'Ich habe am Montag und am Freitag Zeit. '
      'Meine E-Mail ist aylin@klub.example.',
  questions: [
    ReadingChoice(
      question: 'Wo wohnt Aylin?',
      options: ['in Izmir', 'in Bremen', 'in Berlin'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht ihr Mann gern?',
      options: ['schwimmen', 'Ball spielen', 'tanzen'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wann hat Aylin Zeit?',
      options: ['am Samstag', 'am Mittwoch', 'am Montag und am Freitag'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Aylin hat eine Tochter.', answer: false),
  ],
);

const a1Reading26 = ReadingPassage(
  id: 'a1-reading-26',
  levelCode: 'A1',
  afterLessonId: 'a1-13-time',
  title: 'Der Bus hat Verspätung',
  titleTranslation: 'الحافلة متأخّرة',
  text:
      'Es ist Viertel vor acht am Morgen. '
      'Herr Weber steht an der Straße und wartet auf den Bus. '
      'Der Bus kommt immer um zehn vor acht. '
      'Heute hat er Verspätung: zwanzig Minuten!\n\n'
      'Herr Weber ist nicht froh. '
      'Er arbeitet ab halb neun, und er ist immer pünktlich.\n\n'
      'Da kommt Frau Schmidt mit dem Auto. '
      '„Guten Morgen, Herr Weber! '
      'Ich fahre auch in die Stadt.“ '
      'Um zwanzig nach acht ist er da. '
      'Er hat noch zehn Minuten.',
  questions: [
    ReadingChoice(
      question: 'Wann kommt der Bus normalerweise?',
      options: ['um Viertel vor acht', 'um zehn vor acht', 'um halb neun'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie fährt Herr Weber heute in die Stadt?',
      options: ['mit dem Bus', 'mit dem Zug', 'mit dem Auto von Frau Schmidt'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Bus kommt heute zwanzig Minuten später.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Herr Weber kommt heute zu spät.',
      answer: false,
    ),
  ],
);

const a1Reading27 = ReadingPassage(
  id: 'a1-reading-27',
  levelCode: 'A1',
  afterLessonId: 'a1-13-time',
  title: 'Die Kursseite',
  titleTranslation: 'صفحة الدورات',
  text:
      'Deutsch lernen bei „Sprachhaus Linde“\n\n'
      'Kurs A: Montag bis Freitag, 9 bis 12 Uhr. '
      'Der Kurs dauert vier Wochen und kostet 280 Euro.\n\n'
      'Kurs B: Dienstag und Donnerstag, 18 bis 20 Uhr. '
      'Der Kurs dauert acht Wochen und kostet 190 Euro.\n\n'
      'Kurs C: nur am Samstag, von 10 bis 14 Uhr. '
      'Zehn Wochen, 210 Euro.\n\n'
      'In jedem Kurs sind zwölf Personen. '
      'Bücher kosten 25 Euro. '
      'Fragen? '
      'Frau Linde ist ab acht Uhr hier.',
  questions: [
    ReadingChoice(
      question: 'Herr Ali arbeitet jeden Tag bis 17 Uhr und am Samstag. Welcher Kurs passt?',
      options: ['Kurs A', 'Kurs B', 'Kurs C'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie lange dauert Kurs A?',
      options: ['vier Wochen', 'acht Wochen', 'zehn Wochen'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die Bücher kosten extra 25 Euro.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Kurs C ist am Sonntag.', answer: false),
  ],
);

const a1Reading28 = ReadingPassage(
  id: 'a1-reading-28',
  levelCode: 'A1',
  afterLessonId: 'a1-14-separable-verbs',
  title: 'Ein Brief von Mama',
  titleTranslation: 'رسالة من أمّي',
  text:
      'Hallo Leo,\n\n'
      'ich muss heute früh los. '
      'Bitte steh um sieben auf und mach den Wecker aus!\n\n'
      'Dein Brot ist auf dem Tisch. '
      'Räum nach der Schule dein Zimmer auf und kauf bitte Milch und Brot ein. '
      'Das Geld liegt neben dem Computer.\n\n'
      'Um 16 Uhr holst du deine Schwester ab. '
      'Sie ist bei Emma. '
      'Ich komme um 18 Uhr zurück. '
      'Dann essen wir und sehen zusammen fern.\n\n'
      'Du kannst mich immer anrufen!\n\n'
      'Mama',
  questions: [
    ReadingChoice(
      question: 'Was macht Leo nach der Schule zuerst?',
      options: [
        'Er sieht fern.',
        'Er räumt sein Zimmer auf.',
        'Er ruft Mama an.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo ist seine Schwester?',
      options: ['bei Emma', 'in der Schule', 'bei Mama'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Mama kommt um sechs Uhr am Abend zurück.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Leo hat kein Geld und kann nicht einkaufen.',
      answer: false,
    ),
  ],
);

const a1Reading29 = ReadingPassage(
  id: 'a1-reading-29',
  levelCode: 'A1',
  afterLessonId: 'a1-15-appointments',
  title: 'Ein neuer Termin',
  titleTranslation: 'موعد جديد',
  text:
      'Sehr geehrter Herr Amari,\n\n'
      'Ihr Termin am Dienstag, dem 4. '
      'Mai, passt leider nicht mehr. '
      'Frau Doktor Lenz ist in dieser Woche nicht da.\n\n'
      'Wir haben zwei neue Termine für Sie: am Montag, dem 10. '
      'Mai, um 9 Uhr oder am Mittwoch, dem 12. '
      'Mai, um 15.30 Uhr. '
      'Welcher Termin passt Ihnen?\n\n'
      'Bitte rufen Sie uns bis Freitag an. '
      'Unser Telefon ist täglich von 8 bis 12 Uhr an.\n\n'
      'Viele Grüße\n\n'
      'Nora Brandt',
  questions: [
    ReadingChoice(
      question: 'Warum gibt es einen neuen Termin?',
      options: [
        'Herr Amari ist krank.',
        'Frau Doktor Lenz ist nicht da.',
        'Es ist ein Feiertag.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann kann Herr Amari anrufen?',
      options: ['am Vormittag', 'am Nachmittag', 'am Abend'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Herr Amari kann zwei Termine wählen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Der alte Termin ist am 12. Mai.',
      answer: false,
    ),
  ],
);

const a1Reading30 = ReadingPassage(
  id: 'a1-reading-30',
  levelCode: 'A1',
  afterLessonId: 'a1-15-appointments',
  title: 'Der Kalender von Frau Roth',
  titleTranslation: 'تقويم السيدة روت',
  text:
      'Montag: Ab 8 Uhr arbeiten. '
      'Um 17 Uhr kommt Tante Inge.\n\n'
      'Dienstag: Feiertag! '
      'Lange schlafen, am Mittag Essen mit Peter.\n\n'
      'Mittwoch: Bis 14 Uhr arbeiten, dann Deutschkurs mit Selma.\n\n'
      'Donnerstag: Am Vormittag kein Termin. '
      'Ab 13 Uhr arbeiten.\n\n'
      'Freitag: Der letzte Tag vor den Ferien! '
      'Um 12 Uhr ist Schluss.\n\n'
      'Samstag: Um 6 Uhr nach Spanien, zwei Wochen Sonne!',
  questions: [
    ReadingChoice(
      question: 'An welchem Tag arbeitet Frau Roth nicht?',
      options: ['am Montag', 'am Dienstag', 'am Donnerstag'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht Frau Roth am Mittwochnachmittag?',
      options: [
        'Sie isst mit Peter.',
        'Sie besucht Tante Inge.',
        'Sie hat Deutschkurs.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Am Freitag arbeitet Frau Roth bis 17 Uhr.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Frau Roth ist zwei Wochen in Spanien.',
      answer: true,
    ),
  ],
);

const a1Reading31 = ReadingPassage(
  id: 'a1-reading-31',
  levelCode: 'A1',
  afterLessonId: 'a1-16-modal-verbs-1',
  title: 'Wer kann was?',
  titleTranslation: 'من يعرف ماذا؟',
  text:
      'In unserem Kurs machen wir eine Party. '
      'Jeder kann etwas!\n\n'
      'Bilal kann gut Gitarre spielen und möchte mit Elena spielen. '
      'Elena spielt Klavier.\n\n'
      'Rosa kann nähen. '
      'Sie macht Kleider für uns. '
      'Pedro will nicht tanzen, denn er ist müde. '
      'Er kann aber perfekt kochen.\n\n'
      'Und ich? '
      'Ich kann nicht singen und nicht tanzen. '
      'Aber ich fotografiere gern. '
      'Ich mache die Bilder von der Party!',
  questions: [
    ReadingChoice(
      question: 'Welches Instrument spielt Elena?',
      options: ['Gitarre', 'Klavier', 'kein Instrument'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht Pedro für die Party?',
      options: ['Er tanzt.', 'Er näht.', 'Er kocht.'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Rosa macht Kleider.', answer: true),
    ReadingTrueFalse(
      statement: 'Die Person im Text kann gut singen.',
      answer: false,
    ),
  ],
);

const a1Reading32 = ReadingPassage(
  id: 'a1-reading-32',
  levelCode: 'A1',
  afterLessonId: 'a1-17-modal-verbs-2',
  title: 'Schilder im Haus',
  titleTranslation: 'لوحات في المبنى',
  text:
      'Schild 1: Bitte Ruhe! '
      'Von 13 bis 15 Uhr und ab 22 Uhr darf man hier nicht laut sein.\n\n'
      'Schild 2: Rauchen ist im Haus verboten. '
      'Sie dürfen im Garten rauchen.\n\n'
      'Schild 3: Hier ist der Eingang für alle. '
      'Fahrräder bitte nicht vor die Tür stellen!\n\n'
      'Schild 4: Parken nur für Bewohner. '
      'Gäste müssen auf der Straße parken.\n\n'
      'Schild 5: Das Amt ist geschlossen. '
      'Es ist ab Montag wieder geöffnet.',
  questions: [
    ReadingChoice(
      question: 'Wo darf man rauchen?',
      options: ['im Haus', 'im Garten', 'im Amt'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Es ist 23 Uhr. Was ist verboten?',
      options: ['laut sein', 'schlafen', 'fernsehen'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Gäste dürfen vor dem Haus nicht parken, nur auf der Straße.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Das Amt ist heute geöffnet.', answer: false),
  ],
);

const a1Reading33 = ReadingPassage(
  id: 'a1-reading-33',
  levelCode: 'A1',
  afterLessonId: 'a1-17-modal-verbs-2',
  title: 'Beim Amt',
  titleTranslation: 'في الدائرة الرسمية',
  text:
      'Liebe Gäste,\n\n'
      'unser Amt ist am Montag, Dienstag und Donnerstag von 8 bis 16 Uhr geöffnet. '
      'Am Mittwoch ist geschlossen. '
      'Am Freitag können Sie nur bis 12 Uhr kommen.\n\n'
      'Sie möchten einen neuen Ausweis? '
      'Dann brauchen Sie ein Foto, Ihren alten Ausweis und 37 Euro. '
      'Für Kinder kostet er 23 Euro.\n\n'
      'Sie müssen am Eingang eine Nummer nehmen und warten. '
      'Hunde dürfen nicht mitkommen.',
  questions: [
    ReadingChoice(
      question: 'Wann ist das Amt geschlossen?',
      options: ['am Montag', 'am Mittwoch', 'am Donnerstag'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kostet ein Ausweis für Kinder?',
      options: ['37 Euro', '12 Euro', '23 Euro'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Für den Ausweis braucht man ein Foto.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Am Freitag ist das Amt um 15 Uhr geöffnet.',
      answer: false,
    ),
  ],
);

const a1Reading34 = ReadingPassage(
  id: 'a1-reading-34',
  levelCode: 'A1',
  afterLessonId: 'a1-18-weather',
  title: 'Das Wetter am Wochenende',
  titleTranslation: 'الطقس في نهاية الأسبوع',
  text:
      'Am Samstag scheint in München den ganzen Tag die Sonne. '
      'Es sind 24 Grad. '
      'In Hamburg ist es windig und kühl, nur 15 Grad.\n\n'
      'Am Sonntag kommt Regen aus Frankreich. '
      'Am Morgen ist es noch trocken, aber ab Mittag regnet es überall. '
      'Am Abend gibt es in München ein Gewitter.\n\n'
      'Machen Sie am Samstag einen Spaziergang! '
      'Am Sonntag bleiben Sie lieber zu Hause.',
  questions: [
    ReadingChoice(
      question: 'Wie ist das Wetter am Samstag in Hamburg?',
      options: ['sonnig und warm', 'windig und kühl', 'Es regnet.'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann beginnt am Sonntag der Regen?',
      options: ['am Morgen', 'am Mittag', 'am Abend'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'In München sind es am Samstag 24 Grad.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Am Sonntagabend gibt es in Hamburg ein Gewitter.',
      answer: false,
    ),
  ],
);

const a1Reading35 = ReadingPassage(
  id: 'a1-reading-35',
  levelCode: 'A1',
  afterLessonId: 'a1-19-food',
  title: 'Was esst ihr gern?',
  titleTranslation: 'ماذا تحبّون أن تأكلوا؟',
  text:
      'Sofia: Ich frühstücke jeden Morgen Brötchen mit Butter und Marmelade. '
      'Am Abend esse ich nur Salat.\n\n'
      'Mehdi: Ich esse kein Schweinefleisch. '
      'Am liebsten mag ich Hähnchen mit Reis. '
      'Meine Mutter kocht das am Freitag.\n\n'
      'Clara: Ich bin vegetarisch. '
      'Fleisch mag ich gar nicht. '
      'Ich esse viel Gemüse, Nudeln und Kartoffeln.\n\n'
      'Jan: Ich habe am Morgen keinen Hunger. '
      'Aber zu Mittag esse ich Suppe, Fleisch und Obst!',
  questions: [
    ReadingChoice(
      question: 'Wer isst kein Fleisch?',
      options: ['Sofia', 'Clara', 'Jan'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was isst Mehdi am liebsten?',
      options: ['Hähnchen mit Reis', 'Nudeln', 'Salat'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Sofia isst am Abend viel.', answer: false),
    ReadingTrueFalse(statement: 'Jan isst am Morgen nichts.', answer: true),
  ],
);

const a1Reading36 = ReadingPassage(
  id: 'a1-reading-36',
  levelCode: 'A1',
  afterLessonId: 'a1-19-food',
  title: 'Wir essen im Garten',
  titleTranslation: 'نأكل في الحديقة',
  text:
      'Liebe Nachbarn,\n\n'
      'am Sonntag, dem 6. '
      'Juni, frühstücken wir zusammen im Garten! '
      'Wir beginnen um zehn Uhr.\n\n'
      'Jeder bringt etwas mit. '
      'Familie Otto macht Eier und Brötchen. '
      'Frau Sari bringt Obst und Salat. '
      'Wir brauchen noch Butter, Käse und Bananen. '
      'Milch und Wasser sind da.\n\n'
      'Bei Regen frühstücken wir bei Familie Otto.\n\n'
      'Bitte sagen Sie uns bis Donnerstag, ob Sie kommen!\n\n'
      'Ihre Karin Vogt',
  questions: [
    ReadingChoice(
      question: 'Was bringt Frau Sari mit?',
      options: ['Eier', 'Obst und Salat', 'Käse'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was braucht man noch?',
      options: ['Milch', 'Wasser', 'Käse'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Bei Regen essen die Nachbarn nicht zusammen.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Sie beginnen um 10 Uhr.', answer: true),
  ],
);

const a1Reading37 = ReadingPassage(
  id: 'a1-reading-37',
  levelCode: 'A1',
  afterLessonId: 'a1-20-restaurant',
  title: 'Restaurant „Rosengarten“',
  titleTranslation: 'مطعم حديقة الورود',
  text:
      'Heute bei uns:\n\n'
      'Tomatensuppe 4,50 Euro\n\n'
      'Salat mit Ei 6 Euro\n\n'
      'Hähnchen mit Reis und Gemüse 11,50 Euro\n\n'
      'Nudeln mit Käse, vegetarisch 9 Euro\n\n'
      'Eis mit Obst 4 Euro\n\n'
      'Kinder essen immer für 5 Euro: Nudeln und ein Glas Saft.\n\n'
      'Am Montag ist das Restaurant geschlossen. '
      'Von Dienstag bis Freitag gibt es zwischen 12 und 14 Uhr zu jeder Hauptspeise einen Kaffee. '
      'Er kostet nichts!\n\n'
      'Bei uns können Sie nur bar bezahlen.',
  questions: [
    ReadingChoice(
      question:
          'Frau Li isst kein Fleisch. Was kann sie als Hauptspeise nehmen?',
      options: ['Hähnchen mit Reis', 'Nudeln mit Käse', 'Eis mit Obst'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kostet das Essen für Kinder?',
      options: ['4 Euro', '5 Euro', '9 Euro'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement:
          'Am Dienstag um 13 Uhr bekommt man einen Kaffee zur Hauptspeise.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Das Restaurant ist am Montag geöffnet.',
      answer: false,
    ),
  ],
);

const a1Reading38 = ReadingPassage(
  id: 'a1-reading-38',
  levelCode: 'A1',
  afterLessonId: 'a1-21-shopping',
  title: 'Angebote der Woche',
  titleTranslation: 'عروض الأسبوع',
  text:
      'Supermarkt Grün – unsere Angebote von Montag bis Samstag:\n\n'
      'Äpfel aus Deutschland, ein Kilo: 1,99 Euro\n\n'
      'Milch, ein Liter: 0,95 Euro\n\n'
      'Zwei Packungen Nudeln: nur 1,50 Euro\n\n'
      'Käse, 200 Gramm: 2,20 Euro\n\n'
      'Nur am Freitag und Samstag: frischer Fisch, 300 Gramm für 5 Euro.\n\n'
      'Sie kaufen für 50 Euro ein? '
      'Dann bekommen Sie eine Tasche und zahlen dafür nichts.\n\n'
      'Wir sind jeden Tag von 7 bis 21 Uhr für Sie da, am Sonntag ist geschlossen.',
  questions: [
    ReadingChoice(
      question: 'Wann gibt es den Fisch im Angebot?',
      options: [
        'von Montag bis Samstag',
        'am Freitag und Samstag',
        'am Sonntag',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was kosten zwei Packungen Nudeln?',
      options: ['1,50 Euro', '3 Euro', '0,95 Euro'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Supermarkt ist am Sonntag geöffnet.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Für 50 Euro Einkauf bekommt man eine Tasche.',
      answer: true,
    ),
  ],
);

const a1Reading39 = ReadingPassage(
  id: 'a1-reading-39',
  levelCode: 'A1',
  afterLessonId: 'a1-21-shopping',
  title: 'Die Jacke passt nicht',
  titleTranslation: 'السترة لا تناسب',
  text:
      'Frau Neumann ist im Geschäft. '
      'Sie hat eine neue Jacke, aber die Jacke ist zu eng. '
      'Sie möchte sie umtauschen.\n\n'
      '„Haben Sie die Rechnung?“, fragt die Frau an der Kasse. '
      'Frau Neumann sucht in ihrer Tasche. '
      'Sie findet die Rechnung nicht!\n\n'
      '„Oh nein! '
      'Sie liegt zu Hause auf dem Tisch.“\n\n'
      '„Das macht nichts“, sagt sie. '
      '„Kommen Sie morgen wieder.“\n\n'
      'Am nächsten Tag kommt Frau Neumann mit der Rechnung. '
      'Sie probiert die Jacke in Größe 42 an. '
      'Sie passt genau!',
  questions: [
    ReadingChoice(
      question: 'Was ist das Problem mit der Jacke?',
      options: ['Sie ist zu teuer.', 'Sie ist zu eng.', 'Sie ist schmutzig.'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo ist die Rechnung?',
      options: ['zu Hause', 'in der Tasche', 'im Geschäft'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Frau Neumann kommt am nächsten Tag wieder.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Jacke in Größe 42 passt nicht.',
      answer: false,
    ),
  ],
);

const a1Reading40 = ReadingPassage(
  id: 'a1-reading-40',
  levelCode: 'A1',
  afterLessonId: 'a1-22-housing',
  title: 'Zwei Wohnungen',
  titleTranslation: 'شقّتان',
  text:
      'Anzeige A: Schöne Wohnung, 45 Quadratmeter, ein Zimmer, Küche, Bad. '
      'Ruhig, mit Balkon. '
      'Dritter Stock, kein Aufzug. '
      'Miete 420 Euro und 80 Euro Nebenkosten. '
      'Ab 1. '
      'August.\n\n'
      'Anzeige B: Große Wohnung für Familien! '
      '95 Quadratmeter, vier Zimmer, zwei Bäder, Keller. '
      'Erster Stock. '
      'An der Hauptstraße, abends manchmal laut. '
      'Miete 1100 Euro mit Nebenkosten. '
      'Keine Hunde.\n\n'
      'Rufen Sie an: 0341 22 11 00, Herr Seidel.',
  questions: [
    ReadingChoice(
      question: 'Eine Studentin sucht eine kleine, ruhige Wohnung. Was passt?',
      options: ['Anzeige A', 'Anzeige B', 'keine Anzeige'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was kostet Wohnung A im Monat, alles zusammen?',
      options: ['420 Euro', '500 Euro', '1100 Euro'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'In Wohnung B sind Hunde verboten.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Im Haus von Wohnung A gibt es einen Aufzug.',
      answer: false,
    ),
  ],
);

const a1Reading41 = ReadingPassage(
  id: 'a1-reading-41',
  levelCode: 'A1',
  afterLessonId: 'a1-22-housing',
  title: 'Grüße aus der neuen Wohnung',
  titleTranslation: 'تحيات من الشقّة الجديدة',
  text:
      'Liebe Tante Eva,\n\n'
      'ich wohne jetzt in Köln! '
      'Meine Wohnung ist möbliert: Im Schlafzimmer stehen ein Bett und ein großer Schrank. '
      'Die Küche ist sehr klein, aber gemütlich.\n\n'
      'Der Vermieter heißt Herr Pfeiffer. '
      'Er wohnt unten und hilft mir immer.\n\n'
      'Mein Zimmer hat ein Fenster zum Garten. '
      'Am Morgen höre ich nichts, denn hier ist es ruhig.\n\n'
      'Komm mich bald besuchen! '
      'Du kannst im Wohnzimmer auf dem Sofa schlafen.\n\n'
      'Deine Lisa',
  questions: [
    ReadingChoice(
      question: 'Wo steht der Schrank?',
      options: ['in der Küche', 'im Schlafzimmer', 'im Wohnzimmer'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer wohnt unten im Haus?',
      options: ['die Tante', 'Lisa', 'der Vermieter'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Die Wohnung ist sehr laut.', answer: false),
    ReadingTrueFalse(
      statement: 'Tante Eva kann bei Lisa schlafen.',
      answer: true,
    ),
  ],
);

const a1Reading42 = ReadingPassage(
  id: 'a1-reading-42',
  levelCode: 'A1',
  afterLessonId: 'a1-23-imperative',
  title: 'So kommst du zu mir',
  titleTranslation: 'هكذا تصل إليّ',
  text:
      'Hallo Jamal,\n\n'
      'hier ist der Weg zu mir: Nimm am Rathaus den Bus Nummer 5. '
      'Fahr bis zur Haltestelle „Museum“. '
      'Geh dann geradeaus bis zur Ampel. '
      'An der Ampel gehst du nach rechts.\n\n'
      'Du siehst eine Kirche. '
      'Gegenüber ist ein Park. '
      'Geh durch den Park und über die kleine Brücke. '
      'Dann stehst du vor meinem Haus. '
      'Es ist gelb und hat die Nummer 18.\n\n'
      'Findest du es nicht? '
      'Dann kannst du mich anrufen!\n\n'
      'Bis später\n\n'
      'Tim',
  questions: [
    ReadingChoice(
      question: 'Wo steigt Jamal in den Bus?',
      options: ['am Museum', 'am Rathaus', 'am Park'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht er an der Ampel?',
      options: [
        'Er geht nach links.',
        'Er geht geradeaus.',
        'Er geht nach rechts.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Das Haus von Tim ist gelb.', answer: true),
    ReadingTrueFalse(
      statement: 'Der Park ist weit weg von der Kirche.',
      answer: false,
    ),
  ],
);

const a1Reading43 = ReadingPassage(
  id: 'a1-reading-43',
  levelCode: 'A1',
  afterLessonId: 'a1-24-transport',
  title: 'Am Bahnhof',
  titleTranslation: 'في محطّة القطار',
  text:
      'Achtung am Gleis 3! '
      'Der Zug nach Hamburg, Abfahrt 10.15 Uhr, hat heute 40 Minuten Verspätung.\n\n'
      'Der Zug nach Bremen fährt heute nicht von Gleis 7, sondern von Gleis 9 ab. '
      'Abfahrt ist um 10.30 Uhr.\n\n'
      'Nach Kassel gibt es heute keine direkte Verbindung. '
      'Bitte fahren Sie nach Hannover und steigen Sie dort um.\n\n'
      'Fahrkarten kaufen Sie bitte vor der Fahrt. '
      'Im Zug ist das nicht möglich.',
  questions: [
    ReadingChoice(
      question: 'Wann fährt der Zug nach Hamburg heute ab?',
      options: ['um 10.15 Uhr', 'um 10.40 Uhr', 'um 10.55 Uhr'],
      answer: 2,
    ),
    ReadingChoice(
      question: 'Wo fährt der Zug nach Bremen ab?',
      options: ['Gleis 9', 'Gleis 7', 'Gleis 3'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Nach Kassel muss man umsteigen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Man kann die Fahrkarte im Zug kaufen.',
      answer: false,
    ),
  ],
);

const a1Reading44 = ReadingPassage(
  id: 'a1-reading-44',
  levelCode: 'A1',
  afterLessonId: 'a1-24-transport',
  title: 'Mit dem Schiff nach Schweden',
  titleTranslation: 'بالسفينة إلى السويد',
  text:
      'Emma und Karim fahren nach Schweden. '
      'Karim möchte mit dem Flugzeug reisen: „Das geht schnell!“ '
      'Emma hat Angst im Flugzeug. '
      'Sie möchte mit dem Schiff fahren.\n\n'
      'Die Fahrkarten für das Schiff sind billig: 60 Euro hin und zurück. '
      'Aber die Fahrt dauert die ganze Nacht.\n\n'
      '„Gut“, sagt Karim. '
      '„Dann schlafen wir auf dem Schiff.“ '
      'Die Abfahrt ist um 20 Uhr, die Ankunft am Morgen um sieben. '
      'Und am Morgen sehen sie das Meer!',
  questions: [
    ReadingChoice(
      question: 'Warum möchte Emma nicht fliegen?',
      options: ['Es ist zu teuer.', 'Sie hat Angst.', 'Es dauert zu lange.'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wann kommen sie an?',
      options: ['um 20 Uhr', 'um 7 Uhr', 'am Mittag'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: '60 Euro kostet nur die Fahrt nach Schweden.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Karim ist einverstanden mit dem Schiff.',
      answer: true,
    ),
  ],
);

const a1Reading45 = ReadingPassage(
  id: 'a1-reading-45',
  levelCode: 'A1',
  afterLessonId: 'a1-25-work',
  title: 'Wir suchen Sie!',
  titleTranslation: 'نبحث عنك!',
  text:
      'Restaurant „Seestern“ '
      'sucht einen Koch oder eine Köchin, Vollzeit. '
      'Sie arbeiten von Dienstag bis Samstag, abends. '
      'Sie verdienen 2300 Euro im Monat.\n\n'
      'Friseur „Salon Rita“ '
      'sucht eine Kollegin in Teilzeit, 20 Stunden pro Woche. '
      'Nur am Vormittag!\n\n'
      'Firma „Blitz“ '
      'sucht Fahrer. '
      'Sie brauchen einen Führerschein und müssen früh aufstehen: Die Arbeit beginnt um fünf Uhr.\n\n'
      'Rufen Sie an oder schreiben Sie uns eine E-Mail!',
  questions: [
    ReadingChoice(
      question:
          'Frau Diaz hat Kinder und kann nur am Vormittag arbeiten. Was passt?',
      options: [
        'Restaurant „Seestern“',
        'Friseur „Salon Rita“',
        'Firma „Blitz“',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was braucht man bei der Firma „Blitz“?',
      options: ['einen Führerschein', 'Deutsch und Englisch', 'einen Computer'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Der Koch arbeitet am Montag.', answer: false),
    ReadingTrueFalse(
      statement: 'Die Arbeit bei „Blitz“ beginnt früh.',
      answer: true,
    ),
  ],
);

const a1Reading46 = ReadingPassage(
  id: 'a1-reading-46',
  levelCode: 'A1',
  afterLessonId: 'a1-26-body',
  title: 'Sport am Morgen',
  titleTranslation: 'رياضة الصباح',
  text:
      'Machen Sie jeden Morgen zehn Minuten Sport! '
      'So geht es:\n\n'
      '1. '
      'Stehen Sie gerade. '
      'Nehmen Sie die Arme hoch und machen Sie den Rücken lang.\n\n'
      '2. '
      'Legen Sie die Hände auf den Bauch. '
      'Atmen Sie langsam durch die Nase.\n\n'
      '3. '
      'Stehen Sie auf einem Bein. '
      'Zählen Sie bis zwanzig. '
      'Dann kommt das andere Bein.\n\n'
      '4. '
      'Laufen Sie zwei Minuten durch das Zimmer.\n\n'
      'Tut Ihr Knie weh? '
      'Dann machen Sie nur Nummer 1 und 2. '
      'Trinken Sie danach ein Glas Wasser!',
  questions: [
    ReadingChoice(
      question: 'Wo sind bei Nummer 2 die Hände?',
      options: ['auf dem Rücken', 'auf dem Bauch', 'auf dem Kopf'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wie lange dauert der Sport am Morgen?',
      options: ['2 Minuten', '10 Minuten', '20 Minuten'],
      answer: 1,
    ),
    ReadingTrueFalse(
      statement: 'Bei Problemen mit dem Knie macht man nur zwei Übungen.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Man soll vor dem Sport ein Glas Milch trinken.',
      answer: false,
    ),
  ],
);

const a1Reading47 = ReadingPassage(
  id: 'a1-reading-47',
  levelCode: 'A1',
  afterLessonId: 'a1-27-doctor',
  title: 'Leo ist krank',
  titleTranslation: 'ليو مريض',
  text:
      'Liebe Frau Sommer,\n\n'
      'mein Sohn Leo kann heute nicht in die Schule kommen. '
      'Er hat seit gestern Abend Fieber und Husten. '
      'Sein Hals tut auch weh.\n\n'
      'Wir waren heute Morgen beim Arzt. '
      'Leo muss drei Tage im Bett bleiben und dreimal am Tag eine Tablette nehmen. '
      'Am Donnerstag kann er wieder kommen.\n\n'
      'Können Sie bitte die Hausaufgaben seinem Freund Max geben? '
      'Er wohnt in unserem Haus.\n\n'
      'Viele Grüße\n\n'
      'Ines Karoui',
  questions: [
    ReadingChoice(
      question: 'Seit wann ist Leo krank?',
      options: ['seit heute Morgen', 'seit gestern Abend', 'seit drei Tagen'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer bringt Leo die Hausaufgaben?',
      options: ['Frau Sommer', 'der Arzt', 'Max'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Leo nimmt dreimal am Tag eine Tablette.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Leo kommt morgen wieder in die Schule.',
      answer: false,
    ),
  ],
);

const a1Reading48 = ReadingPassage(
  id: 'a1-reading-48',
  levelCode: 'A1',
  afterLessonId: 'a1-28-hobbies',
  title: 'Freizeit in der Stadt',
  titleTranslation: 'وقت الفراغ في المدينة',
  text:
      'Kino „Roxy“: Am Freitag um 20 Uhr läuft ein Film aus Italien. '
      'Sie bezahlen 8 Euro.\n\n'
      'Konzert im Park: Am Samstag ab 18 Uhr spielt die Gruppe „Blau“. '
      'Der Eintritt kostet nichts!\n\n'
      'Theater für Kinder: Am Sonntag um 11 Uhr. '
      'Kinder bezahlen 4 Euro, Eltern 7 Euro.\n\n'
      'Wandern mit dem Verein „Grün“: Am Sonntag um 8 Uhr am Bahnhof. '
      'Bitte gute Schuhe tragen und Wasser mitbringen!',
  questions: [
    ReadingChoice(
      question: 'Was kostet kein Geld?',
      options: ['das Kino', 'das Konzert', 'das Theater'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Frau Haas hat eine kleine Tochter. Was machen sie am Sonntag um 11 Uhr?',
      options: [
        'Sie wandern.',
        'Sie gehen ins Kino.',
        'Sie gehen ins Theater.',
      ],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Der Film im Kino kommt aus Italien.',
      answer: true,
    ),
    ReadingTrueFalse(
      statement: 'Die Wanderer treffen sich im Park.',
      answer: false,
    ),
  ],
);

const a1Reading49 = ReadingPassage(
  id: 'a1-reading-49',
  levelCode: 'A1',
  afterLessonId: 'a1-29-communication',
  title: 'Mein Handy ist kaputt',
  titleTranslation: 'هاتفي معطّل',
  text:
      'Hallo Marek,\n\n'
      'ich schreibe dir vom Laptop, denn mein Handy geht nicht mehr. '
      'Der Akku ist immer leer, und das Ladegerät ist auch alt. '
      'Du kannst mich heute nicht anrufen.\n\n'
      'Ich habe noch ein Problem: Ich habe mein Passwort vergessen und kann meine Nachrichten nicht lesen. '
      'Kannst du mir helfen? '
      'Du bist so gut mit Computern!\n\n'
      'Ich bin bis 18 Uhr online. '
      'Schreib mir bitte eine E-Mail. '
      'Morgen kaufe ich ein neues Handy.\n\n'
      'Danke! '
      'Deine Olga',
  questions: [
    ReadingChoice(
      question: 'Womit schreibt Olga die Nachricht?',
      options: ['mit dem Handy', 'mit dem Laptop', 'mit dem Tablet'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat Olga vergessen?',
      options: ['das Passwort', 'das Ladegerät', 'die Nummer von Marek'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Marek kann Olga heute anrufen.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Olga möchte morgen ein Handy kaufen.',
      answer: true,
    ),
  ],
);

const a1Reading50 = ReadingPassage(
  id: 'a1-reading-50',
  levelCode: 'A1',
  afterLessonId: 'a1-30-celebrations',
  title: 'Feste im Kurs',
  titleTranslation: 'أعياد في الدورة',
  text:
      'In unserem Kurs erzählen alle von ihrem Lieblingsfest.\n\n'
      'Fatima: „Ich liebe das Zuckerfest. '
      'Es kommt nach dem Ramadan. '
      'Wir besuchen die Familie, und die Kinder bekommen Geschenke.“\n\n'
      'Anna: „Bei uns ist Weihnachten wichtig. '
      'Am 24. '
      'Dezember essen wir zusammen und singen Lieder.“\n\n'
      'Wei: „Ich mag Neujahr. '
      'In China feiern wir es im Januar oder im Februar.“\n\n'
      'Und ich? '
      'Ich mag meinen Geburtstag. '
      'Da bekomme ich eine Torte mit Kerzen!',
  questions: [
    ReadingChoice(
      question: 'Wann ist das Zuckerfest?',
      options: ['im Januar', 'nach dem Ramadan', 'am 24. Dezember'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was macht die Familie von Anna an Weihnachten?',
      options: ['Sie essen und singen.', 'Sie reisen.', 'Sie tanzen.'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'In China feiert man Neujahr immer am 1. Januar.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Beim Zuckerfest bekommen die Kinder Geschenke.',
      answer: true,
    ),
  ],
);

const a1Reading51 = ReadingPassage(
  id: 'a1-reading-51',
  levelCode: 'A1',
  afterLessonId: 'a1-31-travel',
  title: 'Hotel am Strand',
  titleTranslation: 'فندق على الشاطئ',
  text:
      'Hotel „Möwe“ '
      '– Ihr Urlaub am Meer!\n\n'
      'Wir haben 20 Doppelzimmer und 6 Einzelzimmer. '
      'Alle Zimmer haben Bad und Fernseher. '
      'Ein Doppelzimmer kostet 85 Euro pro Nacht, ein Einzelzimmer 55 Euro. '
      'Das Frühstück ist inklusive.\n\n'
      'Bis zum Strand gehen Sie nur fünf Minuten. '
      'Sie können bei uns Fahrräder mieten, ein Tag kostet 9 Euro.\n\n'
      'Von November bis März ist das Hotel geschlossen. '
      'Unsere Rezeption ist von 7 bis 22 Uhr geöffnet.',
  questions: [
    ReadingChoice(
      question: 'Was kostet ein Zimmer für eine Person?',
      options: ['55 Euro', '85 Euro', '9 Euro'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Wann kann man im Hotel keinen Urlaub machen?',
      options: ['im Juli', 'im April', 'im Dezember'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Man muss das Frühstück extra bezahlen.',
      answer: false,
    ),
    ReadingTrueFalse(statement: 'Der Strand ist nicht weit.', answer: true),
  ],
);

const a1Reading52 = ReadingPassage(
  id: 'a1-reading-52',
  levelCode: 'A1',
  afterLessonId: 'a1-31-travel',
  title: 'Grüße aus Wien',
  titleTranslation: 'تحيات من فيينا',
  text:
      'Liebe Kollegen,\n\n'
      'viele Grüße aus Wien! '
      'Wir sind seit drei Tagen hier. '
      'Das Wetter ist leider nicht so gut: Es regnet viel. '
      'Aber wir besichtigen Museen und sitzen im Café.\n\n'
      'Unsere Pension ist klein und billig. '
      'Das Frühstück ist sehr gut.\n\n'
      'Heute fahren wir mit der Straßenbahn durch die Stadt. '
      'Morgen möchten wir auf einen Berg. '
      'Hoffentlich scheint dann die Sonne!\n\n'
      'Am Montag bin ich wieder im Büro und bringe einen Kuchen mit.\n\n'
      'Eure Marta',
  questions: [
    ReadingChoice(
      question: 'Wie ist das Wetter in Wien?',
      options: ['Es regnet viel.', 'Es schneit.', 'Es ist heiß.'],
      answer: 0,
    ),
    ReadingChoice(
      question: 'Was macht Marta heute?',
      options: [
        'Sie geht auf einen Berg.',
        'Sie fährt mit der Straßenbahn.',
        'Sie geht ins Büro.',
      ],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Die Pension ist teuer.', answer: false),
    ReadingTrueFalse(
      statement: 'Marta bringt den Kollegen einen Kuchen mit.',
      answer: true,
    ),
  ],
);

const a1Reading53 = ReadingPassage(
  id: 'a1-reading-53',
  levelCode: 'A1',
  afterLessonId: 'a1-32-perfect-regular',
  title: 'Wer hat was gemacht?',
  titleTranslation: 'من فعل ماذا؟',
  text:
      'Am Samstag haben wir zu Hause viel gearbeitet. '
      'Mama hat die Fenster geputzt. '
      'Papa hat das Fahrrad repariert. '
      'Mein Bruder Emil hat das Geschirr gespült und den Müll weggebracht.\n\n'
      'Und ich? '
      'Ich habe die Wäsche gemacht und die Pflanzen gegossen. '
      'Dann habe ich die Katze gefüttert.\n\n'
      'Tante Ute hat für uns gekocht. '
      'Um 18 Uhr war alles fertig und sauber. '
      'Am Abend haben wir Musik gehört und gelacht. '
      'Das war ein guter Tag!',
  questions: [
    ReadingChoice(
      question: 'Was hat Papa gemacht?',
      options: [
        'Er hat gekocht.',
        'Er hat das Fahrrad repariert.',
        'Er hat die Fenster geputzt.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wer hat den Müll weggebracht?',
      options: ['Emil', 'Tante Ute', 'Mama'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Tante Ute hat das Geschirr gespült.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Am Abend hat die Familie Musik gehört.',
      answer: true,
    ),
  ],
);

const a1Reading54 = ReadingPassage(
  id: 'a1-reading-54',
  levelCode: 'A1',
  afterLessonId: 'a1-33-perfect-irregular',
  title: 'Ein Tag auf dem Bauernhof',
  titleTranslation: 'يوم في المزرعة',
  text:
      'Gestern hat unser Kurs einen Ausflug gemacht. '
      'Wir haben einen Bauernhof besucht. '
      'Dort haben wir viele Tiere gesehen: Kühe, Pferde und einen alten Hund.\n\n'
      'Die Bäuerin hat uns alles gezeigt. '
      'Wir haben Brot gebacken und frische Milch getrunken. '
      'Zu Mittag haben wir auf dem Feld ein Picknick gemacht.\n\n'
      'Mein Freund Tim hat ein Pferd gefüttert. '
      'Er hatte zuerst Angst, aber dann hat er gelacht. '
      'Am Nachmittag haben wir im Fluss Fische gesehen. '
      'Es war wunderbar!',
  questions: [
    ReadingChoice(
      question: 'Was hat der Kurs auf dem Bauernhof gemacht?',
      options: [
        'Er hat Käse gekauft.',
        'Er hat Brot gebacken.',
        'Er hat dort geschlafen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Wo war das Picknick?',
      options: ['auf dem Feld', 'im Wald', 'im Haus'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Tim hatte zuerst Angst.', answer: true),
    ReadingTrueFalse(
      statement: 'Der Kurs hat keine Tiere gesehen.',
      answer: false,
    ),
  ],
);

const a1Reading55 = ReadingPassage(
  id: 'a1-reading-55',
  levelCode: 'A1',
  afterLessonId: 'a1-34-perfect-sein',
  title: 'Ein Unfall in der Goethestraße',
  titleTranslation: 'حادث في شارع غوته',
  text:
      'Am Mittwochmorgen um acht Uhr ist in der Goethestraße ein Unfall passiert. '
      'Ein Mann ist mit dem Fahrrad zur Arbeit gefahren. '
      'Plötzlich ist ein Hund auf die Straße gelaufen. '
      'Der Mann ist gefallen.\n\n'
      'Eine Frau hat alles gesehen und den Notruf gewählt. '
      'Der Krankenwagen ist nach zehn Minuten gekommen. '
      'Der Mann hatte Schmerzen im Arm, aber es geht ihm schon wieder gut.\n\n'
      'Der Hund ist weggelaufen. '
      'Wer kennt ihn? '
      'Er ist klein und schwarz.',
  questions: [
    ReadingChoice(
      question: 'Warum ist der Mann gefallen?',
      options: [
        'Die Straße war nass.',
        'Ein Hund ist auf die Straße gelaufen.',
        'Ein Auto ist gekommen.',
      ],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was hat die Frau gemacht?',
      options: [
        'Sie hat den Notruf gewählt.',
        'Sie hat den Hund gefangen.',
        'Sie ist weggelaufen.',
      ],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Krankenwagen ist nach zehn Minuten gekommen.',
      answer: true,
    ),
    ReadingTrueFalse(statement: 'Der Hund ist groß und weiß.', answer: false),
  ],
);

const a1Reading56 = ReadingPassage(
  id: 'a1-reading-56',
  levelCode: 'A1',
  afterLessonId: 'a1-35-past-sein-haben',
  title: 'Früher und heute',
  titleTranslation: 'قديماً واليوم',
  text:
      'Mein Großvater ist 80 Jahre alt. '
      'Er erzählt gern von früher.\n\n'
      '„Als Kind habe ich auf dem Dorf gelebt. '
      'Wir hatten kein Auto und kein Telefon. '
      'Meine Schule war klein: ein Zimmer für alle Kinder. '
      'Ich war gern dort.\n\n'
      'Mit 15 habe ich eine Ausbildung gemacht. '
      'Ich war 40 Jahre Mechaniker. '
      'Das war mein Traum!“\n\n'
      'Heute wohnt er in der Stadt. '
      'Er hat ein Tablet und schreibt mir jeden Tag eine Nachricht. '
      '„Heute ist vieles leichter“, sagt er. '
      '„Aber früher hatten wir mehr Zeit.“',
  questions: [
    ReadingChoice(
      question: 'Wo hat der Großvater als Kind gelebt?',
      options: ['in der Stadt', 'auf dem Dorf', 'im Ausland'],
      answer: 1,
    ),
    ReadingChoice(
      question: 'Was war er von Beruf?',
      options: ['Lehrer', 'Fahrer', 'Mechaniker'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Die Familie hatte früher ein Auto.',
      answer: false,
    ),
    ReadingTrueFalse(
      statement: 'Der Großvater schreibt heute Nachrichten mit dem Tablet.',
      answer: true,
    ),
  ],
);

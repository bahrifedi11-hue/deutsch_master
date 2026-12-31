import '../../models/reading.dart';
import 'a0_short_readings.dart';

/// نصوص القراءة لمستوى A0: بعد كل درس نص طويل (من الأقصر للأطول) ونص قصير
/// (`a0_short_readings.dart`). محتوى أصلي، والأسماء والأماكن خيالية.
const a0Readings = <ReadingPassage>[
  ReadingPassage(
    id: 'a0-reading-01',
    levelCode: 'A0',
    afterLessonId: 'a0-01-alphabet',
    title: 'Das Haus',
    titleTranslation: 'البيت',
    text:
        'Das Haus ist in der Stadt. Es ist groß und schön. Die Tür ist neu, '
        'und das Fenster ist klein. Auf dem Tisch liegen ein Buch, eine '
        'Zeitung und eine Uhr. Am Tisch steht ein Stuhl. Das Bett ist lang.\n\n'
        'Das Brot ist frisch, der Käse auch. Es gibt einen Apfel, einen '
        'Fisch, Milch und Wasser. Vor dem Haus ist eine Straße. Da fahren ein '
        'Auto und ein Zug. Hinter dem Haus ist die Schule. Da spielt man Ball, '
        'denn Sport ist schön. Das Land ist klein, aber die Liebe ist groß.',
    questions: [
      ReadingTrueFalse(statement: 'Das Haus ist klein.', answer: false),
      ReadingTrueFalse(statement: 'Das Brot ist frisch.', answer: true),
      ReadingChoice(
        question: 'Was ist hinter dem Haus?',
        options: ['die Schule', 'die Straße', 'der Zug'],
        answer: 0,
      ),
      ReadingChoice(
        question: 'Was ist neu?',
        options: ['das Fenster', 'die Tür', 'das Bett'],
        answer: 1,
      ),
    ],
  ),
  a0Reading11,
  ReadingPassage(
    id: 'a0-reading-02',
    levelCode: 'A0',
    afterLessonId: 'a0-02-greetings',
    title: 'Guten Morgen, Frau Weber!',
    titleTranslation: 'صباح الخير يا سيدة فيبر!',
    text:
        '„Guten Morgen, Frau Weber!“, sagt Herr Kaya. „Guten Morgen, Herr '
        'Kaya! Wie geht\'s?“ – „Danke, sehr gut. Und Ihnen?“ – „Es geht.“\n\n'
        'Später kommt Lina. Sie ist eine Freundin von Herrn Kaya. „Hallo, '
        'Lina! Willkommen!“ – „Hallo! Entschuldigung, ich bin spät.“ Dann '
        'kommt ein Freund von Lina, Tarek. „Guten Tag!“, sagt er. „Ein '
        'Wasser, bitte.“ – „Bitte schön.“ – „Danke!“ Ist alles gut? Ja, alles '
        'gut. Nichts ist schlecht. Frau Weber ist auch froh.\n\n'
        'Am Abend sagt Herr Kaya: „Guten Abend!“ Lina sagt: „Tschüss! Bis '
        'später!“ Tarek sagt: „Nein, nicht später. Auf Wiedersehen! Bis '
        'morgen!“ In der Nacht schreibt Lina: „Gute Nacht und viele Grüße!“',
    questions: [
      ReadingChoice(
        question: 'Wie geht es Herrn Kaya?',
        options: ['schlecht', 'sehr gut', 'es geht'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Lina ist eine Freundin von Herrn Kaya.',
        answer: true,
      ),
      ReadingTrueFalse(statement: 'Tarek sagt: „Gute Nacht!“', answer: false),
      ReadingChoice(
        question: 'Wer schreibt in der Nacht?',
        options: ['Tarek', 'Frau Weber', 'Lina'],
        answer: 2,
      ),
    ],
  ),
  a0Reading12,
  ReadingPassage(
    id: 'a0-reading-03',
    levelCode: 'A0',
    afterLessonId: 'a0-03-introductions',
    title: 'Neu im Dorf',
    titleTranslation: 'جديد في القرية',
    text:
        'Hallo! Mein Name ist Samir. Ich komme aus Tunesien, meine Heimat ist '
        'Sfax. Jetzt wohne ich in Deutschland, in einem Dorf. Ich bin Student '
        'und studiere in der Stadt. Ich spreche Arabisch, Französisch und '
        'Englisch. Deutsch ist eine schwere Sprache, aber schön.\n\n'
        'Mein Nachbar heißt Herr Berger. Er ist ein Mann aus Österreich. '
        'Meine Nachbarin heißt Amal. Woher kommt sie? Aus Marokko. Sie ist '
        'Studentin. „Freut mich!“, sagt sie. Ich sage: „Freut mich auch!“ '
        'Herr Berger spricht Deutsch und ein bisschen Englisch. Amal spricht '
        'Arabisch und Französisch.\n\n'
        'In der Straße wohnen auch Leute aus Ägypten, aus Syrien und aus der '
        'Schweiz. Meine Adresse ist Lindenstraße 4. Das Dorf ist klein, aber '
        'es ist schön hier.',
    questions: [
      ReadingChoice(
        question: 'Woher kommt Samir?',
        options: ['aus Marokko', 'aus Tunesien', 'aus Ägypten'],
        answer: 1,
      ),
      ReadingTrueFalse(
        statement: 'Herr Berger kommt aus Österreich.',
        answer: true,
      ),
      ReadingTrueFalse(statement: 'Amal ist Lehrerin.', answer: false),
      ReadingChoice(
        question: 'Wo wohnt Samir?',
        options: ['in einem Dorf', 'in der Schweiz', 'in Sfax'],
        answer: 0,
      ),
    ],
  ),
  a0Reading13,
  ReadingPassage(
    id: 'a0-reading-04',
    levelCode: 'A0',
    afterLessonId: 'a0-04-numbers',
    title: 'Ein Handy für Mira',
    titleTranslation: 'هاتف لميرا',
    text:
        'Mira ist zwölf Jahre alt. Sie möchte ein Handy. Ihr Freund Ben ist '
        'sechzehn, er hat schon eins. Im Laden kostet ein Handy neunzehn Euro, '
        'ein Handy kostet zwanzig Euro. Mira hat nur siebzehn Euro. Sie zählt: '
        'eins, zwei, drei, vier, fünf … „Oh nein, das ist nicht genug!“\n\n'
        'Der Mann im Laden sagt: „Das geht. Heute kostet das Handy nur '
        'fünfzehn Euro.“ Mira ist froh. Ihre Telefonnummer hat elf Zahlen. Die '
        'Nummer beginnt mit null: null, eins, sieben, sechs, acht, neun, zehn '
        '… Nein, falsch! Zehn ist keine Zahl im Handy. Mira lacht.\n\n'
        'Ihre Freundin ist dreizehn, Ben ist sechzehn. Herr Kaya '
        'ist achtzehn mal vier Jahre alt. Und Lina? Sie ist erst vierzehn.',
    questions: [
      ReadingChoice(
        question: 'Wie alt ist Mira?',
        options: ['zwölf', 'sechzehn', 'siebzehn'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Das Handy kostet heute fünfzehn Euro.',
        answer: true,
      ),
      ReadingTrueFalse(statement: 'Mira hat zwanzig Euro.', answer: false),
      ReadingChoice(
        question: 'Wie beginnt die Telefonnummer?',
        options: ['mit eins', 'mit zehn', 'mit null'],
        answer: 2,
      ),
    ],
  ),
  a0Reading14,
  ReadingPassage(
    id: 'a0-reading-05',
    levelCode: 'A0',
    afterLessonId: 'a0-05-colors',
    title: 'Die Farben am Meer',
    titleTranslation: 'الألوان على البحر',
    text:
        'Heute ist der Himmel blau und hell. Die Sonne ist gelb, eine Wolke ist '
        'weiß, eine Wolke ist grau. Das Meer ist blau und grün. Am Meer steht '
        'ein Baum. Er ist braun und grün. Das Gras ist auch grün.\n\n'
        'Nadia malt. Sie hat einen Stift: schwarz, rot, orange, rosa '
        'und lila. Ihre Lieblingsfarbe ist Rot. Sie malt eine Rose, eine Blume '
        'in Gelb, eine rote Tomate und eine gelbe Banane. Alles ist sehr '
        'bunt.\n\n'
        'Ihr Kleid ist weiß, ihre Tasche ist schwarz. In der Nacht ist der '
        'Himmel dunkel. Manchmal ist alles weiß, denn es gibt Schnee. Welche '
        'Farbe ist schön? Nadia sagt: „Jede Farbe! Rot, Blau, Grün und Gelb '
        'sind schön, Schwarz und Weiß auch.“',
    questions: [
      ReadingTrueFalse(statement: 'Der Himmel ist heute grau.', answer: false),
      ReadingChoice(
        question: 'Was ist Nadias Lieblingsfarbe?',
        options: ['Blau', 'Grün', 'Rot'],
        answer: 2,
      ),
      ReadingChoice(
        question: 'Welche Farbe hat die Tasche?',
        options: ['schwarz', 'weiß', 'lila'],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Nadia malt sehr bunt.', answer: true),
    ],
  ),
  a0Reading15,
  ReadingPassage(
    id: 'a0-reading-06',
    levelCode: 'A0',
    afterLessonId: 'a0-06-days-months',
    title: 'Ein Jahr mit Jonas',
    titleTranslation: 'سنة مع يوناس',
    text:
        'Jonas zählt: Ein Jahr hat zwölf Monate. Im Januar und im '
        'Februar ist Winter, und es gibt Schnee. Im März, im April und im Mai '
        'ist Frühling. Im Juni, im Juli und im August ist Sommer. Dann kommen '
        'der September, der Oktober, der November und der Dezember.\n\n'
        'Jonas hat im Mai Geburtstag. Eine Woche hat sieben Tage: Montag, '
        'Dienstag, Mittwoch, Donnerstag, Freitag, Samstag und Sonntag. Am '
        'Montag ist Schule. Am Samstag und am Sonntag ist Wochenende.\n\n'
        'Gestern war Freitag. Heute ist Samstag, und Jonas spielt Ball. Morgen '
        'ist Sonntag. Jeden Tag ist Jonas froh, aber am Wochenende ist er sehr '
        'froh. Ein Monat ist lang, ein Tag ist kurz. Und welcher Monat ist '
        'schön? Jonas sagt: „Der Mai, denn dann habe ich Geburtstag!“',
    questions: [
      ReadingChoice(
        question: 'Wann hat Jonas Geburtstag?',
        options: ['im Januar', 'im Mai', 'im Dezember'],
        answer: 1,
      ),
      ReadingTrueFalse(statement: 'Heute ist Samstag.', answer: true),
      ReadingTrueFalse(statement: 'Am Montag ist Wochenende.', answer: false),
      ReadingChoice(
        question: 'Was ist im Juli?',
        options: ['Winter', 'Frühling', 'Sommer'],
        answer: 2,
      ),
    ],
  ),
  a0Reading16,
  ReadingPassage(
    id: 'a0-reading-07',
    levelCode: 'A0',
    afterLessonId: 'a0-07-family',
    title: 'Das Foto von Familie Haddad',
    titleTranslation: 'صورة عائلة حدّاد',
    text:
        'Hier ist ein Foto von Familie Haddad. Vorne sitzen die Großeltern: '
        'der Großvater und die Großmutter. Sie haben einen Enkel und eine '
        'Enkelin. Dann kommen die Eltern: der Vater, Karim, und die Mutter, '
        'Leila. Karim ist der Ehemann von Leila, Leila ist die Ehefrau von '
        'Karim. Sie sind verheiratet.\n\n'
        'Sie haben einen Sohn und eine Tochter. Der Sohn ist ein Junge, Adam. '
        'Die Tochter ist ein Mädchen, Sara. Adam ist der Bruder von Sara, Sara '
        'ist die Schwester von Adam. Die Geschwister spielen gern zusammen. '
        'Und das Baby? Das Kind ist noch klein.\n\n'
        'Rechts stehen der Onkel und die Tante. Der Onkel ist noch ledig. Der '
        'Cousin und die Cousine sind auch da, der Neffe und die Nichte von '
        'Leila. Die Familie ist groß!',
    questions: [
      ReadingTrueFalse(
        statement: 'Karim und Leila sind verheiratet.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Wer ist Sara?',
        options: ['die Tante', 'die Mutter', 'die Tochter'],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Der Onkel ist verheiratet.', answer: false),
      ReadingChoice(
        question: 'Wer sitzt vorne?',
        options: ['die Großeltern', 'die Kinder', 'der Onkel'],
        answer: 0,
      ),
    ],
  ),
  a0Reading17,
  ReadingPassage(
    id: 'a0-reading-08',
    levelCode: 'A0',
    afterLessonId: 'a0-08-pronouns',
    title: 'Der Deutschkurs',
    titleTranslation: 'درس الألمانية',
    text:
        'Ich heiße Yasmin, und ich lerne Deutsch. Du lernst auch Deutsch? Toll! '
        'Unsere Lehrerin heißt Frau Lang. Sie ist sehr nett. Er, Herr Roth, '
        'ist ein Lehrer für Englisch. Es ist Montag, und wir sind in der '
        'Schule. Ihr seid auch da, oder? Und Sie, Herr Roth? Sie trinken '
        'Wasser.\n\n'
        'Wir lesen ein Buch, wir schreiben, und wir hören Deutsch. Frau Lang '
        'fragt, und Leila antwortet. Ich verstehe nicht alles, aber das ist gut so. '
        'Jeder Mensch lernt anders.\n\n'
        'Am Abend arbeite ich. Dann gehe ich nach Hause und koche. Wir essen '
        'zusammen. Mein Bruder kauft Brot, meine Schwester singt. Am Samstag '
        'spielen wir Ball, oder wir machen Sport. Am Sonntag fahre ich in die '
        'Stadt. Da sind viele Leute. In der Nacht schlafe ich gut.',
    questions: [
      ReadingChoice(
        question: 'Wie heißt die Lehrerin?',
        options: ['Frau Lang', 'Frau Roth', 'Yasmin'],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Yasmin versteht alles.', answer: false),
      ReadingTrueFalse(
        statement: 'Am Samstag spielen sie Ball oder machen Sport.',
        answer: true,
      ),
      ReadingChoice(
        question: 'Was trinkt Herr Roth?',
        options: ['Milch', 'Wasser', 'nichts'],
        answer: 1,
      ),
    ],
  ),
  a0Reading18,
  ReadingPassage(
    id: 'a0-reading-09',
    levelCode: 'A0',
    afterLessonId: 'a0-09-sein-haben',
    title: 'Ein schlechter Tag für Paul',
    titleTranslation: 'يوم سيّئ لبول',
    text:
        'Paul ist heute müde und krank. Er hat Kopfweh, sein Kopf ist heiß. Er '
        'geht zum Arzt. Die Ärztin ist sehr nett. Sie sagt: „Sie sind nicht '
        'sehr krank. Bald sind Sie wieder gesund.“\n\n'
        'Jetzt ist Paul wieder zu Hause. Seine Wohnung ist klein, nur ein '
        'Zimmer. Aber er hat einen Garten. Er hat Hunger und '
        'Durst. Aber er hat kein Brot und kein Geld. Und wo ist der Schlüssel? '
        'Er ist nicht hier! Paul ist wütend und traurig. Er hat Angst.\n\n'
        'Da kommt seine Nachbarin mit ihrem Hund. Sie hat eine Idee: „Ich habe '
        'Zeit. Ich fahre mit dem Fahrrad in die Stadt und kaufe Brot.“ Und '
        'die Katze? Sie sitzt auf dem Schlüssel! Paul lacht. Er hat nur eine '
        'Frage: „Warum bist du so nett?“ Jetzt ist er glücklich. Wir haben '
        'gute Nachbarn, und das kann sehr schön sein.',
    questions: [
      ReadingTrueFalse(statement: 'Paul ist heute krank.', answer: true),
      ReadingChoice(
        question: 'Wo ist der Schlüssel?',
        options: ['im Garten', 'unter der Katze', 'beim Arzt'],
        answer: 1,
      ),
      ReadingChoice(
        question: 'Was kauft die Nachbarin?',
        options: ['Brot', 'Milch', 'Wasser'],
        answer: 0,
      ),
      ReadingTrueFalse(statement: 'Paul hat keinen Garten.', answer: false),
    ],
  ),
  a0Reading19,
  ReadingPassage(
    id: 'a0-reading-10',
    levelCode: 'A0',
    afterLessonId: 'a0-10-w-questions',
    title: 'Wo ist der Bahnhof?',
    titleTranslation: 'أين محطة القطار؟',
    text:
        'Omar ist neu in der Stadt. Er hat viele Fragen. Wer hilft? Was ist '
        'wo? Er fragt eine Frau: „Entschuldigung, wo ist der Bahnhof?“ – „Der '
        'Bahnhof? Ist er weit oder nah?“, fragt Omar. „Nicht weit“, sagt '
        'sie. „Gehen Sie geradeaus, dann links. Da ist der Bus. Rechts ist '
        'eine Bank, links eine Apotheke.“\n\n'
        'Wohin fährt der Bus? Zum Bahnhof und zum Krankenhaus. Wann kommt er? '
        'Früh am Morgen und spät am Abend. Wie viel kostet das? Zwei Euro. '
        'Welcher Bus ist richtig? Der Bus zwölf. Der Bus vier ist falsch.\n\n'
        'Warum ist Omar in der Stadt? Er hat einen Kurs. Der Kurs beginnt um '
        'neun. Danach geht er in den Supermarkt. Wo ist hier eine Toilette? '
        'Im Supermarkt. Am Abend sieht Omar einen Film. Wie ist der Film? '
        'Sehr gut! Der Weg nach Hause ist kurz. Jetzt hat Omar auf jede Frage '
        'eine Antwort.',
    questions: [
      ReadingChoice(
        question: 'Welcher Bus fährt zum Bahnhof?',
        options: ['der Bus vier', 'der Bus zwei', 'der Bus zwölf'],
        answer: 2,
      ),
      ReadingTrueFalse(statement: 'Der Bahnhof ist sehr weit.', answer: false),
      ReadingChoice(
        question: 'Wie viel kostet der Bus?',
        options: ['zwei Euro', 'zwölf Euro', 'nichts'],
        answer: 0,
      ),
      ReadingTrueFalse(
        statement: 'Am Abend sieht Omar einen Film.',
        answer: true,
      ),
    ],
  ),
  a0Reading20,
  a0Reading21,
];

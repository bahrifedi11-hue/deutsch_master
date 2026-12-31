import '../../models/reading.dart';

/// نصوص A0 القصيرة (رسائل، إعلانات صغيرة): مع العشرة الأوائل في
/// `a0_readings.dart`، نص لكل نهار من الـ21 متاع المستوى
/// (`docs/daily_content_plan.md`). محتوى أصلي، والأسماء والأماكن خيالية.

const a0Reading11 = ReadingPassage(
  id: 'a0-reading-11',
  levelCode: 'A0',
  afterLessonId: 'a0-01-alphabet',
  title: 'Auf der Straße',
  titleTranslation: 'في الشارع',
  text:
      'Das ist eine Straße in der Stadt. Die Straße ist lang und schön. '
      'Hier ist ein Haus. Das Haus ist klein, aber die Tür ist groß. Hier '
      'ist auch eine Schule. Die Schule ist neu, und die Fenster sind '
      'groß.\n\n'
      'Auf der Straße ist ein Auto. Das Auto ist auch neu. Und da ist ein '
      'Zug. Der Zug ist sehr lang. Vor der Schule liegt ein Ball. Der '
      'Ball ist klein.\n\n'
      'Vor dem Haus steht ein Tisch. Auf dem Tisch liegen eine Zeitung '
      'und ein Apfel. Der Apfel ist frisch. Die Stadt ist schön!',
  questions: [
    ReadingTrueFalse(statement: 'Das Haus ist klein.', answer: true),
    ReadingChoice(
      question: 'Wie ist der Zug?',
      options: ['lang', 'klein', 'neu'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Die Tür ist klein.', answer: false),
    ReadingChoice(
      question: 'Was liegt auf dem Tisch?',
      options: ['ein Ball', 'ein Buch', 'ein Apfel'],
      answer: 2,
    ),
  ],
);

const a0Reading12 = ReadingPassage(
  id: 'a0-reading-12',
  levelCode: 'A0',
  afterLessonId: 'a0-02-greetings',
  title: 'Viele Grüße!',
  titleTranslation: 'تحيات كثيرة!',
  text:
      'Hallo, Lina!\n\n'
      'Wie geht\'s? Mir geht es sehr gut. Das Haus hier ist neu und schön. '
      'Die Stadt ist groß, und die Straße ist lang. Meine Freundin Sara '
      'ist auch hier. Sie sagt: „Willkommen, Lina!“ Bis morgen!\n\n'
      'Viele Grüße\n\n'
      'Tarek\n\n'
      'Guten Abend, Tarek!\n\n'
      'Danke, es geht. Die Schule ist gut. Das Brot ist frisch, und der '
      'Käse ist auch sehr gut. Nur das Bett ist schlecht, es ist klein! '
      'Entschuldigung, es ist schon Nacht. Gute Nacht und bis morgen!\n\n'
      'Lina',
  questions: [
    ReadingChoice(
      question: 'Wie geht es Tarek?',
      options: ['es geht', 'schlecht', 'sehr gut'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Das Haus ist neu.', answer: true),
    ReadingChoice(
      question: 'Was ist schlecht?',
      options: ['das Bett', 'der Käse', 'die Schule'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Lina schreibt: „Guten Morgen!“',
      answer: false,
    ),
  ],
);

const a0Reading13 = ReadingPassage(
  id: 'a0-reading-13',
  levelCode: 'A0',
  afterLessonId: 'a0-03-introductions',
  title: 'Meine Nachbarn',
  titleTranslation: 'جيراني',
  text:
      'Ich heiße Salma. Ich komme aus Ägypten, aber ich wohne in '
      'Österreich. Ich bin Studentin und spreche Arabisch und Englisch. '
      'Ich studiere Deutsch. Die Sprache ist schön.\n\n'
      'Mein Nachbar heißt Yunus. Er kommt aus Marokko. Er spricht '
      'Französisch, Arabisch und ein bisschen Deutsch. Er ist auch '
      'Student. Seine Adresse ist Rosenweg 2.\n\n'
      'Meine Nachbarin ist Frau Huber. Sie kommt aus der Schweiz und '
      'spricht Deutsch und Französisch. Sie sagt: „Willkommen im Dorf! '
      'Freut mich!“ Das Dorf ist klein, aber schön. Es ist jetzt auch '
      'meine Heimat.',
  questions: [
    ReadingChoice(
      question: 'Woher kommt Salma?',
      options: ['aus Österreich', 'aus Ägypten', 'aus der Schweiz'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Yunus ist Student.', answer: true),
    ReadingChoice(
      question: 'Wer spricht Englisch?',
      options: ['Frau Huber', 'Yunus', 'Salma'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Das Dorf ist groß.', answer: false),
  ],
);

const a0Reading14 = ReadingPassage(
  id: 'a0-reading-14',
  levelCode: 'A0',
  afterLessonId: 'a0-04-numbers',
  title: 'Meine Nummer',
  titleTranslation: 'رقمي',
  text:
      'Hallo, Omar!\n\n'
      'Ich habe ein Handy! Es ist neu und kostet nur achtzehn Euro. Meine '
      'Nummer ist jetzt: null, eins, fünf, sieben, drei, drei, acht, '
      'zwei, vier, sechs, neun.\n\n'
      'Ich wohne jetzt in der Stadt. Die Adresse ist Schulstraße 16. Das '
      'Haus ist zwanzig Jahre alt und schön. Mein Nachbar heißt Emil. Er '
      'ist zehn Jahre alt und zählt gern Autos: „Elf, zwölf, dreizehn, '
      'vierzehn!“\n\n'
      'Wie alt bist du jetzt? Ich bin neunzehn. Meine Freundin Ines ist '
      'auch neunzehn.\n\n'
      'Bis später!\n\n'
      'Rania',
  questions: [
    ReadingChoice(
      question: 'Was kostet das Handy?',
      options: ['achtzehn Euro', 'neunzehn Euro', 'zwanzig Euro'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Emil ist zwölf Jahre alt.', answer: false),
    ReadingChoice(
      question: 'Was zählt Emil?',
      options: ['Häuser', 'Autos', 'Fenster'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Rania und Ines sind neunzehn.', answer: true),
  ],
);

const a0Reading15 = ReadingPassage(
  id: 'a0-reading-15',
  levelCode: 'A0',
  afterLessonId: 'a0-05-colors',
  title: 'Wo ist meine Tasche?',
  titleTranslation: 'أين حقيبتي؟',
  text:
      'Entschuldigung! Wo ist meine Tasche? Sie ist rot und schwarz, '
      'nicht groß, aber sehr schön. Auf der Tasche ist eine Blume. Die '
      'Blume ist gelb.\n\n'
      'In der Tasche sind ein Handy, ein Buch und ein Stift. Das Handy '
      'ist grau, und das Buch ist blau. Der Stift ist grün. Da ist auch '
      'eine Banane. Sie ist nicht frisch, sie ist schon braun!\n\n'
      'Ich wohne in der Lindenstraße 12. Das Haus ist weiß, und die Tür '
      'ist orange. Meine Telefonnummer ist null, sieben, acht, acht, '
      'drei, fünf.\n\n'
      'Danke!\n\n'
      'Mona Peters',
  questions: [
    ReadingChoice(
      question: 'Welche Farbe hat die Blume?',
      options: ['rot', 'gelb', 'grün'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Das Buch ist blau.', answer: true),
    ReadingChoice(
      question: 'Was ist braun?',
      options: ['die Banane', 'das Handy', 'die Tür'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Das Haus ist rosa.', answer: false),
  ],
);

const a0Reading16 = ReadingPassage(
  id: 'a0-reading-16',
  levelCode: 'A0',
  afterLessonId: 'a0-06-days-months',
  title: 'Die Woche von Selma',
  titleTranslation: 'أسبوع سلمى',
  text:
      'Am Montag und am Mittwoch lernt Selma Deutsch. Am Dienstag macht '
      'sie Sport. Der Donnerstag ist lang: Schule am Morgen und Schule am '
      'Abend! Am Freitag kommt ihre Freundin Ida.\n\n'
      'Am Samstag hat Ida Geburtstag. Es ist Oktober, und Ida ist jetzt '
      'siebzehn Jahre alt. Selma hat eine Rose und ein Buch für sie.\n\n'
      'Heute ist Sonntag. Das Wochenende ist schön, aber kurz. Morgen ist '
      'wieder Montag. Im Dezember ist es auch schön: Dann ist es Winter, '
      'und es gibt Schnee.',
  questions: [
    ReadingChoice(
      question: 'Wann macht Selma Sport?',
      options: ['am Montag', 'am Freitag', 'am Dienstag'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Ida hat am Samstag Geburtstag.', answer: true),
    ReadingChoice(
      question: 'Welcher Tag ist heute?',
      options: ['Sonntag', 'Samstag', 'Montag'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Ida ist zwölf Jahre alt.', answer: false),
  ],
);

const a0Reading17 = ReadingPassage(
  id: 'a0-reading-17',
  levelCode: 'A0',
  afterLessonId: 'a0-07-family',
  title: 'Die Großmutter hat Geburtstag',
  titleTranslation: 'عيد ميلاد الجدّة',
  text:
      'Heute hat meine Großmutter Geburtstag. Die Familie ist zusammen. '
      'Mein Großvater sitzt am Tisch und liest die Zeitung. Meine Eltern '
      'sind auch da. Meine Mutter heißt Nora, mein Vater heißt Walid.\n\n'
      'Ich habe zwei Geschwister: einen Bruder und eine Schwester. Mein '
      'Bruder ist verheiratet. Seine Ehefrau heißt Julia, und sie haben '
      'ein Baby. Das Baby ist ein Mädchen. Meine Schwester ist noch '
      'ledig.\n\n'
      'Mein Onkel kommt aus Tunesien und meine Tante aus Österreich. Ihr '
      'Sohn ist mein Cousin. Er macht ein Foto. Meine Großmutter sagt: '
      '„Danke, das ist schön!“',
  questions: [
    ReadingChoice(
      question: 'Wer hat heute Geburtstag?',
      options: ['die Mutter', 'die Großmutter', 'die Tante'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Der Bruder ist verheiratet.', answer: true),
    ReadingTrueFalse(statement: 'Das Baby ist ein Junge.', answer: false),
    ReadingChoice(
      question: 'Wer macht ein Foto?',
      options: ['der Vater', 'der Großvater', 'der Cousin'],
      answer: 2,
    ),
  ],
);

const a0Reading18 = ReadingPassage(
  id: 'a0-reading-18',
  levelCode: 'A0',
  afterLessonId: 'a0-08-pronouns',
  title: 'Kommst du am Samstag?',
  titleTranslation: 'هل تأتين يوم السبت؟',
  text:
      'Hallo, Paula!\n\n'
      'Was machst du am Samstag? Meine Schwester und ich fahren in die '
      'Stadt. Wir kaufen ein Kleid und Stifte. Kommst du auch?\n\n'
      'Am Abend kochen wir zusammen. Mein Bruder kocht sehr gut! Wir '
      'essen Fisch und trinken Wasser. Dann spielen wir, und meine '
      'Schwester singt.\n\n'
      'Am Sonntag arbeite ich nicht. Ich schlafe lange und lese ein Buch. '
      'Am Montag bin ich in der Schule, und die Lehrerin fragt viel. Ich '
      'lerne jetzt jeden Tag. Lernst du auch?\n\n'
      'Antwortest du mir heute?\n\n'
      'Viele Grüße\n\n'
      'Karim',
  questions: [
    ReadingChoice(
      question: 'Was kaufen Karim und seine Schwester?',
      options: ['ein Kleid und Stifte', 'Milch und Brot', 'ein Buch'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Der Bruder von Karim kocht gut.',
      answer: true,
    ),
    ReadingChoice(
      question: 'Was macht Karim am Sonntag?',
      options: ['Er arbeitet.', 'Er fährt in die Stadt.', 'Er liest ein Buch.'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Am Abend trinken sie Milch.', answer: false),
  ],
);

const a0Reading19 = ReadingPassage(
  id: 'a0-reading-19',
  levelCode: 'A0',
  afterLessonId: 'a0-09-sein-haben',
  title: 'Ein Zimmer für dich',
  titleTranslation: 'غرفة لك',
  text:
      'Hallo!\n\n'
      'Wir sind drei Studenten und haben eine Wohnung in der Stadt. Wir '
      'haben ein Zimmer für dich. Es ist klein, aber hell. Es hat ein '
      'Bett, einen Tisch und zwei Stühle. Es kostet nicht viel Geld.\n\n'
      'Wir haben auch einen Garten, einen Hund und eine Katze. Hast du '
      'Angst? Nein? Gut! Der Hund ist sehr nett. Er ist nur müde und hat '
      'Hunger.\n\n'
      'Hast du am Samstag Zeit? Wir sind am Abend zu Hause. Hast du eine '
      'Frage? Meine Nummer ist null, vier, neun, eins, sechs, zwei.\n\n'
      'Felix, Mia und Can',
  questions: [
    ReadingChoice(
      question: 'Wie ist das Zimmer?',
      options: ['klein und hell', 'groß und dunkel', 'neu und bunt'],
      answer: 0,
    ),
    ReadingTrueFalse(
      statement: 'Die drei Studenten haben einen Garten.',
      answer: true,
    ),
    ReadingChoice(
      question: 'Was hat der Hund?',
      options: ['Durst', 'Angst', 'Hunger'],
      answer: 2,
    ),
    ReadingTrueFalse(
      statement: 'Am Samstag haben sie keine Zeit.',
      answer: false,
    ),
  ],
);

const a0Reading20 = ReadingPassage(
  id: 'a0-reading-20',
  levelCode: 'A0',
  afterLessonId: 'a0-10-w-questions',
  title: 'Der Weg zum Kurs',
  titleTranslation: 'الطريق إلى الدورة',
  text:
      'Hallo, Amira!\n\n'
      'Der Kurs beginnt am Montag. Hier ist der Weg: Du fährst mit dem '
      'Bus acht zum Bahnhof. Dann gehst du geradeaus, und an der Apotheke '
      'gehst du links. Die Schule ist rechts. Sie ist groß und weiß. Es '
      'ist nicht weit.\n\n'
      'Wann beginnt der Kurs? Um neun. Bitte komm nicht zu spät! Wie viel '
      'kostet der Bus? Drei Euro.\n\n'
      'Hast du Hunger? Der Supermarkt ist nah, und das Brot ist sehr '
      'frisch.\n\n'
      'Hast du noch eine Frage? Ich antworte früh am Morgen oder spät am '
      'Abend.\n\n'
      'Viele Grüße\n\n'
      'Frau Sommer',
  questions: [
    ReadingChoice(
      question: 'Wo ist die Schule?',
      options: ['links', 'rechts', 'geradeaus'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Der Kurs beginnt um neun.', answer: true),
    ReadingChoice(
      question: 'Welcher Bus fährt zum Bahnhof?',
      options: ['der Bus drei', 'der Bus neun', 'der Bus acht'],
      answer: 2,
    ),
    ReadingTrueFalse(statement: 'Der Supermarkt ist weit.', answer: false),
  ],
);

const a0Reading21 = ReadingPassage(
  id: 'a0-reading-21',
  levelCode: 'A0',
  afterLessonId: 'a0-10-w-questions',
  title: 'Der Film am Freitag',
  titleTranslation: 'فيلم يوم الجمعة',
  text:
      'Leo fragt: „Was machst du am Freitag, Hana?“ Hana antwortet: '
      '„Nichts. Warum?“ – „Es gibt einen Film. Er heißt: Der Hund am '
      'Meer.“ – „Wann beginnt er?“ – „Um acht.“ – „Und wo?“ – „In der '
      'Schillerstraße. Links ist die Bank, und rechts ist der '
      'Supermarkt.“\n\n'
      'Am Freitag ist Hana früh da. Aber wo ist Leo? Ist das die falsche '
      'Straße? Hana schreibt: „Wo bist du?“ Leo antwortet: '
      '„Entschuldigung, der Bus ist spät. Ich komme!“\n\n'
      'Der Film ist lang, aber schön. Dann gehen Leo und Hana zusammen '
      'nach Hause. Der Weg ist kurz.',
  questions: [
    ReadingChoice(
      question: 'Wann beginnt der Film?',
      options: ['um sieben', 'um acht', 'um neun'],
      answer: 1,
    ),
    ReadingTrueFalse(statement: 'Leo ist früh da.', answer: false),
    ReadingChoice(
      question: 'Warum kommt Leo spät?',
      options: ['Der Bus ist spät.', 'Er ist krank.', 'Er hat kein Geld.'],
      answer: 0,
    ),
    ReadingTrueFalse(statement: 'Der Film ist schön.', answer: true),
  ],
);

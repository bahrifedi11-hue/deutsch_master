import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam5 = LevelExam(
  id: 'a1-level-exam-5',
  levelCode: 'A1',
  number: 5,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: A1Lesson.presentRegular,
              question: 'Ihr ___ sehr schön! Habt ihr einen Kurs gemacht?',
              options: ['tanzen', 'tanze', 'tanzt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Was ___ du heute? – Meine neue Jacke.',
              options: ['trägst', 'tragst', 'trage'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Die Katze ___ eine Maus.',
              options: ['fangt', 'fängt', 'fangen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Bald ___ wir Ferien!',
              options: ['wir haben', 'hat', 'haben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Waschmaschine im Keller ist neu.',
              options: ['Die', 'Der', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Sessel am Fenster ist mein Lieblingsplatz.',
              options: ['Die', 'Der', 'Das'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Im Schrank liegen drei warme ___.',
              options: ['Pullovers', 'Pullovern', 'Pullover'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: '___ Küche in der neuen Wohnung ist sehr modern.',
              options: ['Die', 'Der', 'Den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Kannst du mir ___ Foto vom Fest schicken?',
              options: ['einen', 'ein', 'eine'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Mein Partner ruft mich jeden Tag an. Er liebt ___.',
              options: ['ich', 'mich', 'mir'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Möchtest du ___ trinken? – Ja, ein Wasser, bitte.',
              options: ['niemand', 'kein', 'etwas'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Bitte schreiben Sie hier ___ Geburtsdatum.',
              options: ['Ihr', 'Ihre', 'Ihren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Ich ___ dich um acht Uhr vom Bahnhof ab.',
              options: ['abhole', 'hole', 'holst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Meine Tochter ___ sehr gut zeichnen.',
              options: ['können', 'kannst', 'kann'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Kinder, ihr ___ hier nicht laut sein!',
              options: ['dürft', 'darf', 'dürfen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: 'Es ist 7:30 Uhr. Das heißt: Es ist ___ acht.',
              options: ['Viertel vor', 'halb', 'Viertel nach'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.appointments,
              question: 'Heute ist der ___ Mai, ein Feiertag.',
              options: ['ersten', 'eins', 'erste'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.imperative,
              question:
                  'Entschuldigung, wo ist die Post? – ___ Sie hier nach '
                  'rechts!',
              options: ['Gehen', 'Geht', 'Gehst'],
              answer: 0,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g19',
              lessonId: A1Lesson.numbers,
              question: 'Siebzig ist sieben ___ zehn.',
              options: ['plus', 'mal', 'minus'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Lies bitte den ersten ___ auf Seite zwölf.',
              options: ['Satz', 'Bleistift', 'Kugelschreiber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Heute sind es 35 Grad. Es ist sehr …',
              options: ['kalt', 'heiß', 'windig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Zum Frühstück esse ich ein ___ mit Butter und Honig.',
              options: ['Kartoffel', 'Suppe', 'Brötchen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question:
                  'Die Bedienung war sehr nett. Wir geben ihr fünf Euro …',
              options: ['Trinkgeld', 'Rechnung', 'Speisekarte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Im Supermarkt bezahlen Sie an der …',
              options: ['Dose', 'Kasse', 'Packung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question:
                  'Hier schlafen und spielen unsere Kinder. Das ist das …',
              options: ['Wohnzimmer', 'Badezimmer', 'Kinderzimmer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.transport,
              question: 'Wir fliegen nach Madrid. Das ___ startet um 9 Uhr.',
              options: ['Flugzeug', 'Schiff', 'Taxi'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Meine Tochter hat lange, schwarze …',
              options: ['Arme', 'Haare', 'Ohren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question: 'Mein Zahn tut sehr weh. Ich muss zum …',
              options: ['Augenarzt', 'Friseur', 'Zahnarzt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.hobbies,
              question:
                  'Das Spiel endet 3:1 für unsere Mannschaft. Wir haben …!',
              options: ['gewonnen', 'verloren', 'gewinnen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.celebrations,
              question: 'Was ___ wir Oma zum Geburtstag? – Vielleicht Blumen.',
              options: ['feiern', 'gratulieren', 'schenken'],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 13, seconds: 20),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Bürgeramt Nordstadt – Öffnungszeiten',
              body:
                  'Montag, Dienstag, Freitag: 8 bis 13 Uhr\nDonnerstag: 8 '
                  'bis 18 Uhr\nMittwoch geschlossen\nAm 3. Oktober ist '
                  'Feiertag: Das Amt bleibt geschlossen.\nEinen neuen Pass '
                  'können Sie hier beantragen. Für den Antrag brauchen Sie '
                  'ein Foto, Ihren alten Pass und 37,50 €. Die Unterschrift '
                  'machen Sie hier im Amt.\nBitte holen Sie vorher online '
                  'eine Nummer.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.modalVerbs2,
              statement: 'Am Mittwoch kann man nicht ins Amt gehen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.appointments,
              statement: 'Am 3. Oktober ist das Amt offen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.possessives,
              statement: 'Für den neuen Pass brauchen Sie Ihren alten Pass.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.time,
              statement: 'Am Donnerstag ist das Amt bis 18 Uhr offen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.numbers,
              statement: 'Der neue Pass kostet 73,50 €.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Kleinanzeigen',
              body:
                  '1) Wir suchen einen Fahrer mit Führerschein für unsere '
                  'Bäckerei, Teilzeit, morgens von 4 bis 8 Uhr. Bäckerei '
                  'Krume, Chef: Herr Bode, Tel. 0151 887 20.\n2) '
                  '3-Zimmer-Wohnung mit Kinderzimmer und Balkon, 780 € '
                  'warm, frei ab 1. Mai. Tel. 0160 443 19.\n3) Verkaufe '
                  'Waschmaschine, 4 Jahre alt, 120 €. Bitte bis Samstag '
                  'abholen! Auch Kleidung für Kinder, sehr billig.\n4) '
                  'Gitarrenunterricht für Kinder und Erwachsene, auch am '
                  'Wochenende. Musik ist eine Fähigkeit für das ganze '
                  'Leben!',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.work,
              question: 'Was sucht die Bäckerei?',
              options: ['einen Koch', 'einen Verkäufer', 'einen Fahrer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.work,
              question: 'Wann arbeitet man in der Bäckerei?',
              options: ['am frühen Morgen', 'am Abend', 'den ganzen Tag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.housing,
              question: 'Ab wann ist die Wohnung frei?',
              options: ['ab sofort', 'ab 1. Mai', 'ab 1. März'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.separableVerbs,
              question: 'Was muss man mit der Waschmaschine machen?',
              options: [
                'sie bis Samstag reparieren',
                'sie bis Samstag bezahlen',
                'sie bis Samstag abholen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.modalVerbs1,
              question:
                  'Sie möchten Gitarre lernen, aber Sie haben nur am '
                  'Samstag Zeit. Welche Anzeige passt?',
              options: ['Anzeige 4', 'Anzeige 1', 'Anzeige 3'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Postkarte',
              body:
                  'Hallo Lea,\nviele Grüße vom Bodensee! Wir schlafen in '
                  'einer Jugendherberge direkt am See. Gestern sind wir ins '
                  'Wasser gesprungen – sehr kalt! Die Kinder wollen jeden '
                  'Tag vom Steg springen. Am Nachmittag haben wir in der '
                  'Natur ein Picknick gemacht. Früher war ich nie gern in '
                  'den Bergen, aber jetzt finde ich sie super. Am Freitag '
                  'fahren wir zurück.\nBis bald!\nMalik',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.travel,
              statement: 'Malik übernachtet in einem Hotel.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.perfectSein,
              statement: 'Malik ist ins Wasser gesprungen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.perfectIrregular,
              statement: 'Malik hat im Restaurant zu Mittag gegessen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Heute findet Malik die Berge super.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.weather,
              statement: 'Das Wasser im See war warm.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Post am Marktplatz',
              body:
                  'Öffnungszeiten: Montag bis Freitag 9 bis 18 Uhr, Samstag '
                  '9 bis 12 Uhr\nBriefe in Deutschland: 0,95 €\nPakete bis '
                  '5 Kilo: 7,49 €\nSie möchten ein Paket schicken, aber Sie '
                  'haben keine Zeit? Auf unserer Webseite können Sie online '
                  'bezahlen. Dann legen Sie das Paket in eine '
                  'Packstation.\nBitte nicht vergessen: Schreiben Sie die '
                  'Adresse groß und deutlich, mit Hausnummer und '
                  'Postleitzahl. Wir wiegen Ihr Paket an der Kasse.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.accusative,
              question: 'Was kostet ein Paket mit 3 Kilo?',
              options: ['7,49 €', '0,95 €', '5,00 €'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.communication,
              question: 'Wo können Sie ein Paket online bezahlen?',
              options: ['an der Kasse', 'auf der Webseite', 'am Telefon'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.imperative,
              question: 'Was sollen Sie nicht vergessen?',
              options: [
                'eine Briefmarke kaufen',
                'den Pass mitbringen',
                'die Adresse deutlich schreiben',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.questions,
              question:
                  'Welche Frage passt? „___ ist die Post am Samstag offen?“ '
                  '– „Von 9 bis 12 Uhr.“',
              options: ['Wann', 'Warum', 'Wer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.negation,
              question:
                  'Sie möchten am Samstag um 14 Uhr einen Brief schicken. '
                  'Was stimmt?',
              options: [
                'Die Post ist dann offen.',
                'Der Brief kostet dann 7,49 €.',
                'Die Post ist dann nicht offen.',
              ],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع إلى الحوار القصير، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Was möchten Sie trinken?'),
                ListeningLine(
                  'Ein Glas Wasser, bitte. Und für meinen Sohn einen '
                  'Apfelsaft.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.restaurant,
                question: 'Was trinkt die Frau?',
                options: ['Apfelsaft', 'Wasser', 'Tee'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das macht zwölf Euro zwanzig.'),
                ListeningLine('Kann ich mit Karte bezahlen?', voice: 1),
                ListeningLine('Ja, natürlich. Hier an der Kasse.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.shopping,
                question: 'Wie viel kostet der Einkauf?',
                options: ['20,12 €', '12,02 €', '12,20 €'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was kochst du heute?'),
                ListeningLine(
                  'Kartoffeln mit Gemüse. Und morgen backe ich Brötchen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.food,
                question: 'Was gibt es heute?',
                options: [
                  'Kartoffeln mit Gemüse',
                  'Brötchen',
                  'Nudeln mit Soße',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nächster Halt: Rathaus. Bitte rechts aussteigen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.transport,
                question: 'Auf welcher Seite steigen die Fahrgäste aus?',
                options: ['links', 'rechts', 'hinten'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe eine starke Erkältung. Kann ich heute '
                  'Nachmittag kommen?',
                ),
                ListeningLine('Ja, um halb vier.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.doctor,
                question: 'Wann ist der Termin?',
                options: ['um 14:30 Uhr', 'um 16:30 Uhr', 'um 15:30 Uhr'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machst du am Wochenende?'),
                ListeningLine(
                  'Ich gehe jeden Samstag joggen, immer zehn Kilometer. Ich '
                  'kann nicht aufhören!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.hobbies,
                question: 'Wie weit läuft die Frau?',
                options: [
                  'zehn Kilometer',
                  'zwei Kilometer',
                  'zwanzig Kilometer',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Herr Weber ist gerade in einer Besprechung. Er kann Sie '
                  'um drei Uhr zurückrufen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.communication,
                question: 'Was macht Herr Weber um drei Uhr?',
                options: [
                  'Er hat eine Besprechung.',
                  'Er ruft zurück.',
                  'Er geht nach Hause.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Opferfest besuchen wir immer meine Großeltern. Die '
                  'ganze Familie kommt. Das ist bei uns Tradition.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.celebrations,
                question: 'Wen besucht die Familie am Opferfest?',
                options: ['Freunde', 'die Nachbarn', 'die Großeltern'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du die Pflanzen gegossen?'),
                ListeningLine(
                  'Ja, heute Morgen. Und ich habe die Katze gefüttert.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.perfectRegular,
                question: 'Was hat die Person noch gemacht?',
                options: [
                  'die Katze gefüttert',
                  'den Hund gefüttert',
                  'die Wäsche gewaschen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gibt es hier in der Nähe einen See?'),
                ListeningLine(
                  'Ja, mit dem Fahrrad sind es nur zehn Minuten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.travel,
                question: 'Wie kommt man schnell zum See?',
                options: ['mit dem Bus', 'zu Fuß', 'mit dem Fahrrad'],
                answer: 2,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر: هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben das ganze Wochenende gearbeitet: Wir haben '
                  'gekocht, geputzt und das Bad sauber gemacht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Familie hat am Wochenende nichts gemacht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe gestern einen alten Freund getroffen. Wir haben '
                  'lange gesprochen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Person hat einen Freund getroffen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin sofort zum Telefon gerannt und habe den Notruf '
                  'gewählt. Der Krankenwagen kommt gleich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.perfectSein,
                statement: 'Der Krankenwagen ist schon da.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In meiner Jugend war ich oft am Meer. Wir hatten ein '
                  'kleines Haus in Sousse.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.pastSeinHaben,
                statement: 'Die Familie hatte ein Haus am Meer.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Tochter malt jeden Tag. Sie malt am liebsten '
                  'Tiere.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Tochter malt gern Tiere.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich mag viele Sportarten, zum Beispiel Tennis und '
                  'Basketball.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person mag nur Tennis.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe zwei Schals, einen roten und einen blauen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.plural,
                statement: 'Die Person hat einen grünen Schal.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Mein Bruder ist sehr dünn, aber er isst viel.'),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.nominative,
                statement: 'Der Bruder ist dick.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Partner und ich heiraten im Juli. Wir laden dich '
                  'herzlich ein!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.accusativePronouns,
                statement: 'Die Hochzeit ist im Juli.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe mir beim Fußball den Arm verletzt. Die '
                  'Verletzung ist nicht schlimm.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.body,
                statement: 'Die Person hat ein Problem mit dem Bein.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

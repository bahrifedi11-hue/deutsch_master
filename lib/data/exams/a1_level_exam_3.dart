import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam3 = LevelExam(
  id: 'a1-level-exam-3',
  levelCode: 'A1',
  number: 3,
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
              question: 'Wie ___ ihr die neue Wohnung? – Sehr schön!',
              options: ['findet', 'findest', 'finden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentRegular,
              question: 'Ich ___ dir alles Gute und viel Glück!',
              options: ['wünschst', 'wünsche', 'wünscht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Kannst du mir helfen? – Natürlich ___ ich dir.',
              options: ['hilfe', 'hilft', 'helfe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.presentIrregular,
              question: 'Die Straßenbahn ___ direkt vor dem Hotel.',
              options: ['hält', 'haltet', 'halten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.wordOrder,
              question: 'Zuerst kaufen wir ein, danach ___ wir zusammen.',
              options: ['wir kochen', 'kochen', 'kocht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Regal im Flur ist voll mit Büchern.',
              options: ['Der', 'Die', 'Das'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.articles,
              question: '___ Kühlschrank ist leer. Wir müssen einkaufen.',
              options: ['Der', 'Die', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.plural,
              question: 'Ich habe zwei neue ___ für die Arbeit gekauft.',
              options: ['Hemds', 'Hemden', 'Hemde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.nominative,
              question: 'Der Turm ist sehr ___. Man sieht die ganze Stadt.',
              options: ['hohe', 'hoher', 'hoch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusative,
              question: 'Ich ___ morgen ein Paket von meiner Tante.',
              options: ['bekomme', 'bekommt', 'bekommen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Kinder, wir besuchen ___ am Samstag!',
              options: ['ihr', 'euch', 'euer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Meine Oma ist toll. Ich liebe ___ sehr.',
              options: ['ihr', 'ihre', 'sie'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.negation,
              question: '___ ist im Büro. Alle sind schon zu Hause.',
              options: ['Niemand', 'Nicht', 'Kein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.possessives,
              question: 'Wie ist ___ Vorname, Frau Ali?',
              options: ['Ihre', 'Ihr', 'Ihren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.separableVerbs,
              question:
                  'Abends trinke ich Kaffee, und dann kann ich nicht ___.',
              options: ['schlafe ein', 'einschläft', 'einschlafen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.modalVerbs1,
              question: '___ Sie einen Tee oder einen Kaffee?',
              options: ['Möchten', 'Möchtet', 'Möchtest'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Der Arzt sagt, ich ___ mehr Wasser trinken.',
              options: ['sollst', 'soll', 'sollen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.time,
              question: 'Der Film beginnt ___ 20 Uhr.',
              options: ['am', 'im', 'um'],
              answer: 2,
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
              question:
                  'Ich habe achtzig Euro und bezahle dreißig. Der Rest ist '
                  '…',
              options: ['fünfzig', 'fünfzehn', 'sechzig'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Kommst du nicht mit? – ___, ich komme mit!',
              options: ['Ja', 'Nein', 'Doch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Im Winter ist es hier sehr kalt, und ich ___ immer.',
              options: ['friere', 'schwitze', 'regne'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question:
                  'Ich esse kein Fleisch und keinen Fisch. Ich esse nur '
                  '___.',
              options: ['scharf', 'vegetarisch', 'süß'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Danke, ich möchte nichts mehr. Ich bin ___.',
              options: ['hungrig', 'durstig', 'satt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Fleisch und Wurst kaufen wir in der …',
              options: ['Metzgerei', 'Bäckerei', 'Apotheke'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Hier stehen unsere Betten. Das ist das …',
              options: ['Wohnzimmer', 'Schlafzimmer', 'Bad'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.body,
              question: 'Wir essen und sprechen mit dem …',
              options: ['Ohr', 'Auge', 'Mund'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.hobbies,
              question: 'Wir spielen zusammen in einer ___ Fußball.',
              options: ['Mannschaft', 'Freizeit', 'Ausstellung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.celebrations,
              question: 'Im ___ fasten viele Muslime einen Monat lang.',
              options: ['Silvester', 'Ramadan', 'Neujahr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.perfectRegular,
              question: 'Den Boden in der Küche mache ich mit dem ___ sauber.',
              options: ['Eimer', 'Werkzeug', 'Besen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.perfectIrregular,
              question: 'Durch unsere Stadt fließt ein langer …',
              options: ['Wald', 'Fluss', 'Hof'],
              answer: 1,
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
              heading: 'Lebenslauf',
              body:
                  'Vorname: Karim · Familienname: Nasser\nGeboren: 12. Mai '
                  '1998 in Alexandria\n2010–2016: Gymnasium in '
                  'Alexandria\n2017–2021: Studium an der Universität '
                  'Kairo\n2022: Praktikum in einem Hotel am Roten '
                  'Meer\nSeit 2023: Koch im Restaurant „Lindenhof“ in '
                  'Graz\nSprachen: Arabisch, Englisch, Deutsch '
                  '(A1)\nHobbys: wandern und kochen',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Karim war sechs Jahre auf dem Gymnasium.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.pastSeinHaben,
              statement: '2022 hatte Karim schon eine Stelle in Graz.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.possessives,
              statement: 'Karims Vorname ist Nasser.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.work,
              statement: 'Karim arbeitet jetzt als Koch.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.hobbies,
              statement: 'Karim geht gern wandern.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Supermarkt Frischland – Angebote vom 3. bis 8. Juni',
              body:
                  'Reis, 1 Kilo: 1,99 €\nApfelsaft, eine Flasche (1 Liter): '
                  '1,49 €\nGrüner Tee, 20 Beutel: 2,50 €\nHähnchen, 1 Kilo: '
                  '6,90 €\nNeu: vegetarisches Mittagessen zum Mitnehmen – '
                  'nur 4,90 €\nSie möchten etwas umtauschen? Mit dem '
                  'Kassenbon kein Problem, 14 Tage lang.\nWir liefern auch '
                  'nach Hause.\nÖffnungszeiten: Montag bis Samstag 7 bis 21 '
                  'Uhr',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.shopping,
              question: 'Was brauchen Sie zum Umtauschen?',
              options: ['den Kassenbon', 'den Pass', 'eine Kundenkarte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.food,
              question: 'Was kostet ein vegetarisches Mittagessen?',
              options: ['6,90 €', '4,90 €', '1,99 €'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.numbers,
              question: 'Sie kaufen zwei Kilo Reis. Was bezahlen Sie?',
              options: ['1,99 €', '3,99 €', '3,98 €'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.restaurant,
              question: 'Welche Getränke sind im Angebot?',
              options: [
                'Tee und Apfelsaft',
                'Kaffee und Milch',
                'Wasser und Cola',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.time,
              question: 'Bis wann ist der Supermarkt am Samstag offen?',
              options: ['bis 19 Uhr', 'bis 14 Uhr', 'bis 21 Uhr'],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body:
                  'Liebe Frau Demir,\nherzlich willkommen im Haus! Sie '
                  'können am 1. Oktober einziehen. Den Schlüssel bekommen '
                  'Sie am 30. September um 18 Uhr. Bitte beachten Sie: Der '
                  'Eingang für Fahrräder ist hinten im Hof. Den Müll '
                  'bringen alle am Dienstag und am Freitag raus. Haben Sie '
                  'Fragen? Sie erreichen mich täglich ab 17 Uhr unter 0176 '
                  '228 41.\nMit freundlichen Grüßen\nHerbert Moll, Ihr '
                  'Vermieter',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.housing,
              statement: 'Frau Demir zieht am 30. September ein.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.separableVerbs,
              statement: 'Herr Moll bringt den Müll für alle Mieter raus.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.modalVerbs2,
              statement:
                  'Mit dem Fahrrad soll Frau Demir den Eingang hinten im '
                  'Hof nehmen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.communication,
              statement: 'Herr Moll ist jeden Tag ab 17 Uhr erreichbar.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.appointments,
              statement: 'Frau Demir bekommt den Schlüssel am Abend.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Willkommen im Hotel Seeblick!',
              body:
                  'Sie können von 7 bis 10 Uhr im Restaurant im Erdgeschoss '
                  'frühstücken.\nZum Strand gehen Sie nur fünf Minuten zu '
                  'Fuß: Gehen Sie links bis zur Kreuzung und dann '
                  'geradeaus.\nIns Zentrum fährt die Straßenbahn Linie 4. '
                  'Die Haltestelle ist direkt vor dem Hotel. Eine Fahrkarte '
                  'hin und zurück kostet 4 €.\nLandkarten von der Stadt '
                  'bekommen Sie kostenlos an der Rezeption.\nZuletzt eine '
                  'Bitte: Geben Sie den Zimmerschlüssel bei der Abreise an '
                  'der Rezeption ab.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.travel,
              question: 'Wo bekommen Sie eine Landkarte?',
              options: [
                'im Restaurant',
                'an der Haltestelle',
                'an der Rezeption',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.imperative,
              question: 'Wie kommen Sie zum Strand?',
              options: [
                'links bis zur Kreuzung, dann geradeaus',
                'rechts bis zur Ampel, dann links',
                'mit der Straßenbahn Linie 4',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.transport,
              question: 'Wie fahren Sie ins Zentrum?',
              options: ['mit dem Bus', 'mit der Straßenbahn', 'mit der U-Bahn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.wordOrder,
              question: 'Welcher Satz ist richtig?',
              options: [
                'Zuletzt Sie geben den Schlüssel ab.',
                'Zuletzt geben den Schlüssel Sie ab.',
                'Zuletzt geben Sie den Schlüssel ab.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.negation,
              question: 'Was kostet eine Landkarte?',
              options: ['4 €', 'nichts', '2 €'],
              answer: 1,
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
                ListeningLine('Guten Tag, Ihre Versicherungskarte, bitte.'),
                ListeningLine(
                  'Hier, bitte. Ich habe seit gestern Bauchschmerzen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.doctor,
                question: 'Was hat der Mann?',
                options: ['Kopfschmerzen', 'Halsschmerzen', 'Bauchschmerzen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Können wir einen Termin vereinbaren?'),
                ListeningLine('Gern. Passt Ihnen das Datum 14. Mai?', voice: 1),
                ListeningLine('Ja, das passt gut.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.appointments,
                question: 'Wann ist der Termin?',
                options: ['am 14. Mai', 'am 4. Mai', 'am 24. Mai'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann ist die Ankunft in Salzburg?'),
                ListeningLine('Der Zug kommt um 16:20 Uhr an.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.transport,
                question: 'Wann kommt der Zug an?',
                options: ['16:02 Uhr', '16:20 Uhr', '18:20 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich arbeite jetzt bei einer neuen Firma.'),
                ListeningLine('Toll! Ist die Firma groß?', voice: 1),
                ListeningLine('Nein, wir sind nur zwölf Leute.'),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.work,
                question: 'Wie viele Leute arbeiten in der Firma?',
                options: ['zwanzig', 'zwei', 'zwölf'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Spielst du ein Instrument?'),
                ListeningLine(
                  'Noch nicht, aber ich möchte Trompete probieren.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Was möchte die Frau?',
                options: [
                  'Trompete probieren',
                  'Gitarre spielen',
                  'Klavier lernen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute Vormittag ist es warm und sonnig, aber am '
                  'Nachmittag regnet es.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.weather,
                question: 'Wann regnet es heute?',
                options: ['am Vormittag', 'am Nachmittag', 'den ganzen Tag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wir möchten ein Hotel direkt am Strand.'),
                ListeningLine(
                  'Das Hotel Möwe liegt nur zwei Minuten vom Meer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.travel,
                question: 'Wo liegt das Hotel Möwe?',
                options: ['im Zentrum', 'am Bahnhof', 'am Meer'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist passiert?'),
                ListeningLine(
                  'Ein Mann ist auf der Straße gestürzt. Der Krankenwagen '
                  'ist schon da.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.perfectSein,
                question: 'Wer ist schon da?',
                options: ['der Krankenwagen', 'die Polizei', 'die Feuerwehr'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Herzlichen Glückwunsch zum Geburtstag! Wie willst du '
                  'feiern?',
                ),
                ListeningLine(
                  'Ich mache am Freitag eine kleine Party zu Hause.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.celebrations,
                question: 'Wann ist die Party?',
                options: ['am Samstag', 'am Freitag', 'heute'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Pause trinken wir einen Tee. Kommst du mit?',
                ),
                ListeningLine(
                  'Ja, gern. Aber zuerst brauche ich noch einen Bleistift.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.questions,
                question: 'Was braucht der Mann zuerst?',
                options: ['einen Tee', 'einen Bleistift', 'eine Pause'],
                answer: 1,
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
                  'Gute Besserung! Wenn der Kopf wehtut, bleib im Bett und '
                  'trink viel Tee.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.doctor,
                statement: 'Die Person soll heute arbeiten gehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich war gestern Zeuge von einem Unfall. Zum Glück ist '
                  'nichts Schlimmes passiert.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.perfectSein,
                statement: 'Bei dem Unfall ist etwas Schlimmes passiert.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann dich nicht erreichen! Hast du kein Internet zu '
                  'Hause?',
                ),
                ListeningLine('Doch, aber mein Handy ist kaputt.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.communication,
                statement: 'Das Handy der zweiten Person ist kaputt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, wo ist die Polizei?'),
                ListeningLine(
                  'Fahren Sie hier geradeaus bis zur Kreuzung. Dort ist '
                  'sie, im Zentrum.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.imperative,
                statement: 'Die Polizei ist im Zentrum.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach der Grippe bin ich noch schwach. Mein Bauch tut '
                  'nicht mehr weh, aber ich bin sehr müde.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.body,
                statement: 'Die Person fühlt sich noch schwach.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du heute schon gestaubsaugt?'),
                ListeningLine(
                  'Nein, ich muss noch staubsaugen. Überall ist Dreck!',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Wohnung ist schon sauber.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Opa hat uns gestern eine Geschichte erzählt. Sie war '
                  'wunderbar, wir haben viel gelacht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Geschichte war traurig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich brauche ein Paar Schuhe und zwei Hüte für meine '
                  'Kinder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.plural,
                statement: 'Die Person kauft Hüte für ihre Kinder.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie findest du das Kleid?'),
                ListeningLine('Ehrlich? Ich finde es hässlich.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.nominative,
                statement: 'Die zweite Person findet das Kleid schön.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du das Paket bekommen?'),
                ListeningLine(
                  'Ja, heute Morgen. Aber was ist das für ein Ding?',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.accusative,
                statement: 'Die Person hat das Paket noch nicht bekommen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

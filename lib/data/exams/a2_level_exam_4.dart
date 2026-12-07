import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam4 = LevelExam(
  id: 'a2-level-exam-4',
  levelCode: 'A2',
  number: 4,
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
              lessonId: A2Lesson.dativeArticles,
              question:
                  'Soll ich die Kette einpacken? – Ja, bitte. Ich schenke sie '
                  '___ Schwester.',
              options: ['meine', 'meiner', 'meinen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Die Gäste mögen das Muster auf den Tellern. Es gefällt ___ '
                  'sehr.',
              options: ['ihnen', 'sie', 'ihr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question:
                  'Mein Mitbewohner ist für ein Jahr in Kanada. Er fehlt ___ '
                  'sehr.',
              options: ['uns', 'wir', 'unser'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Die Werkstatt ist jeden Tag offen, ___ am Sonntag.',
              options: ['außer', 'ohne', 'gegen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Nach der Niederlage hat der Trainer lange mit jedem '
                  'Sportler gesprochen. Er hat viel ___ das Team getan.',
              options: ['mit', 'für', 'bei'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Katze sitzt auf ___ Fensterbank.',
              options: ['die', 'den', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question: 'Die Bohrmaschine kommt zuletzt in ___ Transporter.',
              options: ['den', 'dem', 'der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Jede Teilnehmerin will die Prüfung bestehen. Sie ist ___ '
                  'Freitag.',
              options: ['im', 'am', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Ich muss die Arbeit beenden. Hast du die Kopie schon ___?',
              options: ['ausgedruckt', 'ausdrucken', 'geausdruckt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question:
                  'Im Haus nebenan hat es gestern ___. Zum Glück ist niemand '
                  'verletzt.',
              options: ['gebrennt', 'brennen', 'gebrannt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question: 'Als Schülerin ___ ich nur bis 21 Uhr ausgehen.',
              options: ['darf', 'durften', 'durfte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'In der Großstadt ist der Verkehr ___ als auf dem Land.',
              options: ['gefährlich', 'gefährlicher', 'am gefährlichsten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Der Pazifik ist das ___ Meer der Erde.',
              options: ['tiefste', 'tiefer', 'tiefsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Der Schauspieler ist attraktiv. Er hat eine Narbe auf der ___ '
                  'Stirn.',
              options: ['hohe', 'hoher', 'hohen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question:
                  'Mein Nachbar ist fleißig und nicht geizig. Er ist ein ___ Mann und '
                  'teilt gern.',
              options: ['fleißiger', 'großzügiger', 'nervöser'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Verkaufe Sofa in ___ Zustand, Marke „Comfy“, nur 80 Euro.',
              options: ['gutem', 'guten', 'gute'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Die Kinder müssen sich ausziehen und baden. Danach waschen '
                  'sie ___ die Haare mit Shampoo.',
              options: ['sich', 'ihnen', 'uns'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question: 'Das ist die Wohnung, ___ ich renoviert habe.',
              options: ['der', 'den', 'die'],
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
              lessonId: A2Lesson.dass,
              question: 'Autos und Fabriken ___ die Luft.',
              options: ['verschmutzen', 'sortieren', 'schützen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Ich habe kein ___ dabei. Kann ich mit Karte zahlen?',
              options: ['Konto', 'Kredit', 'Bargeld'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Ich weiß den Termin nicht genau. Ich muss noch einmal …',
              options: ['nachfragen', 'beenden', 'bestehen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Mein Sohn ist schlecht in Mathe. Er bekommt jetzt …',
              options: ['Unterricht', 'Nachhilfe', 'Ehrenamt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Orangen haben viel ___ C.',
              options: ['Kalorie', 'Fett', 'Vitamin'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question:
                  'Die Patientin hat sich in den Finger geschnitten. Der '
                  'Finger …',
              options: ['blutet', 'hustet', 'niest'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Ich habe in der Zeitung eine interessante ___ gefunden.',
              options: ['Kündigung', 'Stellenanzeige', 'Rechnung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Wir müssen das Firmenfest gut …',
              options: ['planen', 'bluten', 'brennen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Wir schlafen im Zelt auf einem …',
              options: ['Bahnsteig', 'Flughafen', 'Campingplatz'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question:
                  'Der Schlüssel passt nicht mehr ins ___. Ich rufe den '
                  'Hausmeister.',
              options: ['Schloss', 'Treppenhaus', 'Fenster'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Ihr Pass ist nur noch bis März …',
              options: ['persönlich', 'gültig', 'zuständig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Auf der ___ für die Hochzeit stehen 120 Namen.',
              options: ['Speisekarte', 'Einkaufsliste', 'Gästeliste'],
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
          instruction: 'اقرأ الإعلان. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Altbauwohnung in Grünfeld',
              body:
                  'Große 4-Zimmer-Wohnung im Westen der Stadt, frisch '
                  'renoviert. Warmmiete 1100 €. In der Küche sitzt man an '
                  'einem großen Tisch am Fenster. An der Wand im Flur ist '
                  'Platz für viele Bilder. Die Wohnung ist größer als die '
                  'meisten Wohnungen in der Straße, aber der Garten ist sehr '
                  'klein. Das Schloss an der Haustür ist neu. Der '
                  'Hausmeister wohnt im Erdgeschoss und hilft gern.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung ist frisch renoviert.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement:
                  'Die meisten Wohnungen in der Straße sind größer als diese.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Die Wohnung liegt im Osten der Stadt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'In der Küche steht ein großer Tisch.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Der Hausmeister wohnt nicht im Haus.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Job im Sommer: Hilfe für den Campingplatz',
              body:
                  'Der Campingplatz „Am Silbersee“ sucht für Juli und August '
                  'zwei fleißige Helfer. Sie arbeiten im Team mit fünf '
                  'Kollegen und helfen bei der Rezeption und im Kiosk. '
                  'Fremdsprachen sind ein Plus, weil viele Gäste aus den '
                  'Niederlanden kommen. Die Arbeit beginnt um 7 Uhr, und '
                  'zwischen 12 und 14 Uhr ist Pause. Ohne Führerschein geht '
                  'es leider nicht. Sie können bei uns kostenlos im Zelt '
                  'wohnen. Schreiben Sie uns kurz, wann Sie Zeit haben.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Wie lange dauert der Job?',
              options: ['ein Jahr', 'zwei Monate', 'zwei Wochen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Mit wie vielen Kollegen arbeitet man zusammen?',
              options: ['mit zwei', 'mit sieben', 'mit fünf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für Helfer sucht der Campingplatz?',
              options: ['fleißige Helfer', 'junge Helfer', 'nervöse Helfer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wann ist Pause?',
              options: ['um 7 Uhr', 'von 12 bis 14 Uhr', 'am Abend'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Was braucht man für den Job unbedingt?',
              options: ['ein Zelt', 'einen Führerschein', 'ein Fahrrad'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht von der Bahn',
              body:
                  'Sehr geehrte Frau Okafor,\nIhr Zug am 3. Mai hatte zwei '
                  'Stunden Verspätung. Deshalb bekommen Sie eine '
                  'Entschädigung von 25 Euro. Wir überweisen das Geld auf '
                  'Ihr Konto, Bargeld können wir leider nicht schicken. Wir '
                  'möchten Ihnen mitteilen, dass die Bahn mehr für die Umwelt '
                  'tun will: Neue Züge sind leiser und sauberer. Für '
                  'Fragen wenden Sie sich an unseren Kundenservice. Bitte '
                  'schicken Sie uns keine Kopie Ihres Tickets mehr, wir '
                  'haben schon alle Daten.\nIhre Bahn',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement:
                  'Frau Okafor soll eine Kopie vom Ticket '
                  'schicken.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Die Bahn will mehr für die Umwelt tun.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Neue Züge sind lauter als alte.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Frau Okafor bekommt das Geld bar.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Bei Fragen hilft der Kundenservice.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Karneval statt Kälte',
              body:
                  'Ich bin vor acht Jahren aus Brasilien nach Deutschland '
                  'eingewandert. Wer in ein neues Land einwandern will, muss '
                  'viel lernen. Deutsch war meine dritte Fremdsprache, deshalb '
                  'hatte ich am Anfang viel Stress. Im ersten Winter war ich '
                  'oft nervös und traurig. Dann hat mich eine Kollegin zum '
                  'Karneval in Köln eingeladen. Ich war überrascht: Die '
                  'Leute waren laut und lustig, fast wie zu Hause! Die '
                  'Gastfreundschaft von ihrer Familie war wunderbar. Jetzt '
                  'habe ich einen Plan: Eines Tages werde ich eine Tanzschule '
                  'eröffnen. Ich habe es schon beschlossen.\nLuana, 31',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie war der erste Winter für Luana?',
              options: ['schön', 'schwer', 'lustig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Wohin hat die Kollegin Luana eingeladen?',
              options: ['zum Karneval', 'zu einem Konzert', 'nach Brasilien'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was hat Luana an der Familie gefallen?',
              options: ['das Haus', 'das Auto', 'die Gastfreundschaft'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was will Luana eines Tages machen?',
              options: [
                'zurück nach Brasilien gehen',
                'eine Tanzschule eröffnen',
                'Deutsch unterrichten',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Warum hatte Luana am Anfang Stress?',
              options: [
                'wegen der neuen Sprache',
                'wegen der Arbeit',
                'wegen der Wohnung',
              ],
              answer: 0,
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
                ListeningLine(
                  'Letzter Aufruf für den Flug nach Madrid. Bitte kommen Sie '
                  'sofort zu Gate 7.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wohin geht der Flug?',
                options: ['nach Mailand', 'nach Madrid', 'nach Malta'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf der Autobahn A3 gibt es nach einem Unfall zehn '
                  'Kilometer Stau.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Was ist auf der A3 los?',
                options: ['Es schneit.', 'Es gibt Stau.', 'Alles ist frei.'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Unser Hotel war eine Katastrophe!'),
                ListeningLine(
                  'Dann schreiben Sie dem Reisebüro. Vielleicht bekommen Sie '
                  'Geld zurück.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was soll die Frau tun?',
                options: [
                  'dem Reisebüro schreiben',
                  'ins Hotel zurückfahren',
                  'nichts machen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Frau Kaya, wie geht es Ihnen heute?'),
                ListeningLine(
                  'Besser. Die Wunde blutet nicht mehr, aber sie tut noch '
                  'weh.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wie geht es der Patientin?',
                options: [
                  'Sie hat keine Schmerzen mehr.',
                  'Die Wunde blutet stark.',
                  'Es geht ihr besser.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie lange ist meine Aufenthaltserlaubnis gültig?',
                ),
                ListeningLine('Bis Ende Dezember nächstes Jahr.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Bis wann ist die Erlaubnis gültig?',
                options: [
                  'bis Ende Dezember nächstes Jahr',
                  'bis Ende Dezember dieses Jahr',
                  'bis Januar',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Ratschlag: Gehen Sie jeden Tag eine halbe Stunde '
                  'spazieren.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll der Patient jeden Tag machen?',
                options: ['schwimmen', 'Rad fahren', 'spazieren gehen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was hast du dem Lehrer geschenkt?'),
                ListeningLine('Dem Lehrer? Einen Kalender.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Was hat der Lehrer bekommen?',
                options: ['einen Kalender', 'ein Buch', 'eine Kette'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fehlt dir etwas?'),
                ListeningLine(
                  'Ja, mir fehlt mein Schlüssel. Ich finde ihn nicht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Was sucht der Mann?',
                options: ['sein Handy', 'seinen Schlüssel', 'seine Brille'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist dein Auto?'),
                ListeningLine(
                  'Seit Montag in der Werkstatt. Ich fahre mit dem Rad zur '
                  'Arbeit.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wie fährt die Frau zur Arbeit?',
                options: ['mit dem Auto', 'mit dem Bus', 'mit dem Rad'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Brautpaar kommt! Alle Gäste bitte vor die Kirche.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wohin sollen die Gäste gehen?',
                options: ['ins Restaurant', 'vor die Kirche', 'nach Hause'],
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
                  'Meine Eltern kommen morgen. Ich zeige ihnen die neue '
                  'Wohnung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Eltern kennen die Wohnung schon.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Häng das Bild bitte an die Wand über dem Sofa.'),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Das Bild soll über das Sofa.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Werbung im Radio hat mich auf die Idee gebracht: '
                  'Ich kaufe ein E-Bike.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Die Idee kommt aus dem Fernsehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern konnte ich nicht kommen, weil ich arbeiten musste.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person musste gestern arbeiten.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Mann mit der grünen Jacke ist mein Chef.'),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Der Chef trägt eine grüne Jacke.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir sind spät dran. Zieh dich schnell an, der Bus kommt '
                  'gleich!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die beiden haben viel Zeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Tochter muss sich kümmern: Ihr kleiner Bruder ist allein, '
                  'weil ich heute lange arbeite.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Die Tochter passt auf ihren Bruder auf.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin müde, weil die Nachbarn bis drei Uhr laut waren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Die Person hat gut geschlafen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zum Zuckerfest bekommen die Kinder bei uns neue Kleidung '
                  'und ein bisschen Geld.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Die Kinder bekommen zum Fest neue Kleidung.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir müssen noch beschließen, wo wir feiern. Aber eins ist klar: Im Herbst werden wir heiraten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Das Paar weiß schon, wo es feiert.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

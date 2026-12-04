import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam9 = LevelExam(
  id: 'a1-level-exam-9',
  levelCode: 'A1',
  number: 9,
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
              question: '___ du mir bitte den Weg zum Bahnhof?',
              options: ['Zeigst', 'Zeigt', 'Zeigen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Mein Vater ___ immer seinen Schlüssel.',
              options: ['vergesst', 'vergisst', 'vergessen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Vorsicht! Das Glas ___ sehr leicht.',
              options: ['brecht', 'brechen', 'bricht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Ich trinke keinen Kaffee, ___ Tee.',
              options: ['sondern', 'aber', 'oder'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Vase auf dem Tisch ist ein Geschenk.',
              options: ['Der', 'Die', 'Das'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Telefon klingelt! Gehst du ran?',
              options: ['Der', 'Die', 'Das'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Im Sommer trage ich fast nur ___.',
              options: ['T-Shirts', 'T-Shirt', 'T-Shirten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: '___ Anzug ist sehr elegant.',
              options: ['Den', 'Der', 'Die'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Ich klebe ___ Briefmarke auf den Umschlag.',
              options: ['einen', 'ein', 'eine'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Ohne ___ gehe ich nicht! Komm doch mit!',
              options: ['dich', 'du', 'dir'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Ich habe ___ zehn Euro. Das ist nicht genug.',
              options: ['nicht', 'nur', 'kein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Zeigen Sie mir bitte ___ Ausweis.',
              options: ['Ihr', 'Ihre', 'Ihren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Es ist so warm hier. Kannst du bitte das Fenster ___?',
              options: ['aufmachen', 'machst auf', 'aufmachst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Mein Sohn ___ später programmieren lernen.',
              options: ['willst', 'will', 'wollen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question:
                  'Im Museum ___ man nicht fotografieren. Das ist nicht '
                  'erlaubt.',
              options: ['dürfen', 'darfst', 'darf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: '___ Montag habe ich zwei Wochen Urlaub.',
              options: ['Ab', 'Um', 'Im'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.imperative,
              question: 'Die Apotheke ist direkt ___ der Bank.',
              options: ['zwischen', 'neben', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.appointments,
              question: 'Wir sehen uns ___ Woche wieder.',
              options: ['nächsten', 'nächster', 'nächste'],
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
              question: 'Zehnmal hundert ist …',
              options: ['tausend', 'zehntausend', 'hundertzehn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Bitte ___ Sie die Sätze mit dem richtigen Wort.',
              options: ['buchstabieren', 'wiederholen', 'ergänzen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Es donnert und blitzt. Das ist ein …',
              options: ['Gewitter', 'Nebel', 'Wind'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Zum Frühstück esse ich Brot mit Butter und …',
              options: ['Fleisch', 'Marmelade', 'Reis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Für das Steak brauche ich ein …',
              options: ['Löffel', 'Teller', 'Messer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Kann ich mit Karte zahlen? – Nein, leider nur …',
              options: ['bar', 'teuer', 'billig'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Wir wohnen im dritten …',
              options: ['Zimmer', 'Stock', 'Flur'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question:
                  'Er arbeitet im Krankenhaus und hilft den Patienten. Er '
                  'ist …',
              options: ['Mechaniker', 'Verkäufer', 'Krankenpfleger'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Ich sehe nicht gut. Ich muss zum Arzt für die …',
              options: ['Augen', 'Ohren', 'Füße'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question:
                  'Der Arzt will Sie ___. Bitte machen Sie den Mund auf. '
                  'Das wird nicht wehtun.',
              options: ['verschreiben', 'untersuchen', 'bezahlen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.hobbies,
              question: 'Am Samstag spielt meine Lieblingsband. Ich gehe ins …',
              options: ['Kino', 'Schwimmbad', 'Konzert'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.communication,
              question:
                  'Mein Handy ist schon wieder leer. Der ___ hält nicht '
                  'lange.',
              options: ['Laptop', 'Akku', 'Bildschirm'],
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
              heading: 'Einladung',
              body:
                  'Liebe Nachbarn,\nunsere Tochter Yasmin hat ihre Prüfung '
                  'geschafft! Das möchten wir feiern: am Samstag, 14. '
                  'September, ab 16 Uhr im Garten. Es gibt eine große '
                  'Torte, Tee und Saft. Für die Dekoration bringen die '
                  'Kinder Luftballons mit. Bitte sagen Sie bis Donnerstag '
                  'Bescheid, ob Sie kommen. Auch Freunde und Bekannte sind '
                  'willkommen. Bringen Sie gern ein Kissen mit, wir sitzen '
                  'auf dem Rasen. Bei Regen feiern wir in unserer Wohnung '
                  'im ersten Stock.\nFamilie Saleh',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.celebrations,
              statement: 'Die Familie feiert Yasmins Geburtstag.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.celebrations,
              statement: 'Bei Regen ist die Feier in der Wohnung.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.accusativePronouns,
              statement: 'Die Familie lädt die Nachbarn ein.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.appointments,
              statement: 'Die Nachbarn sollen bis Samstag Bescheid sagen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.housing,
              statement: 'Die Familie wohnt im Erdgeschoss.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Fahrplan Bus 12 – Richtung Inselhafen',
              body:
                  'Bahnhof ab: 7:15 · 7:45 · 8:15 Uhr\nMarktplatz: 7:22 · '
                  '7:52 · 8:22 Uhr\nInselhafen an: 7:40 · 8:10 · 8:40 '
                  'Uhr\nAm Sonntag fährt der Bus nur jede '
                  'Stunde.\nVerpassen Sie den letzten Bus nicht: Er fährt '
                  'um 23:15 Uhr ab Bahnhof.\nEine Fahrkarte kostet 2,60 €. '
                  'Sie können im Bus bar bezahlen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.transport,
              question:
                  'Sie sind um 7:50 Uhr am Marktplatz. Wann kommen Sie am '
                  'Inselhafen an?',
              options: ['um 8:10 Uhr', 'um 8:40 Uhr', 'um 7:40 Uhr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.transport,
              question: 'Wann fährt der letzte Bus ab Bahnhof?',
              options: ['um 22:15 Uhr', 'um 23:15 Uhr', 'um 8:15 Uhr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.time,
              question:
                  'Wie lange fährt der Bus vom Bahnhof bis zum Inselhafen?',
              options: ['15 Minuten', '40 Minuten', '25 Minuten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.shopping,
              question: 'Wie können Sie im Bus bezahlen?',
              options: ['bar', 'nur mit Karte', 'mit der App'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.numbers,
              question:
                  'Sie fahren mit Ihrer Mutter. Was kosten zwei Fahrkarten?',
              options: ['2,60 €', '6,20 €', '5,20 €'],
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
                  'Hallo Felix,\nwir sind seit drei Tagen in Lissabon. Die '
                  'Übernachtung im Hostel ist billig, aber das Zimmer ist '
                  'sehr klein. Gestern haben wir viele Sehenswürdigkeiten '
                  'besichtigt und sind mit der alten Straßenbahn gefahren. '
                  'Leider habe ich am ersten Tag meine Kamera im Taxi '
                  'vergessen! Heute fahren wir mit dem Schiff auf eine '
                  'kleine Insel. Der Fluss dort ist sehr breit. Ich habe '
                  'jetzt schon viele schöne Erinnerungen.\nBis bald\nAmira',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.travel,
              statement: 'Das Zimmer im Hostel ist groß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.travel,
              statement: 'Amira hat gestern Sehenswürdigkeiten besichtigt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.perfectSein,
              statement: 'Amira ist gestern mit der Straßenbahn gefahren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.perfectIrregular,
              statement: 'Amira hat ihre Kamera im Hotel vergessen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Amira hat schon viele schöne Erinnerungen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Wir suchen Sie!',
              body:
                  'Das Seniorenheim „Sonnengarten“ sucht ab Anfang März '
                  'eine Krankenpflegerin oder einen '
                  'Krankenpfleger.\nArbeitszeit: Teilzeit, 25 Stunden pro '
                  'Woche, auch am Wochenende\nSie haben Erfahrung in der '
                  'Pflege und sprechen gut Deutsch.\nAuch Menschen nach der '
                  'Ausbildung oder nach langer Zeit arbeitslos sind '
                  'willkommen.\nSie verdienen 18 € pro Stunde. Die Chefin, '
                  'Frau Brandl, freut sich auf Sie.\nSchicken Sie Ihre '
                  'Bewerbung bitte bis 15. Februar per E-Mail.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.work,
              question: 'Wie viele Stunden arbeitet man pro Woche?',
              options: ['15', '40', '25'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.pastSeinHaben,
              question: 'Was sollen die Bewerber haben?',
              options: [
                'Erfahrung in der Pflege',
                'einen Führerschein',
                'ein Auto',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.communication,
              question: 'Wie schicken Sie die Bewerbung?',
              options: ['mit der Post', 'per E-Mail', 'persönlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.negation,
              question: 'Wer ist auch willkommen?',
              options: [
                'nur junge Menschen',
                'nur Ärzte',
                'Menschen ohne Arbeit',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.possessives,
              question: 'Was sollen Sie bis 15. Februar schicken?',
              options: ['Ihren Ausweis', 'Ihre Bewerbung', 'Ihr Zeugnis'],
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
                ListeningLine('Was nehmen Sie als Hauptspeise?'),
                ListeningLine('Den Fisch mit Reis, bitte.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.restaurant,
                question: 'Was bestellt der Gast?',
                options: [
                  'Fleisch mit Reis',
                  'Fisch mit Kartoffeln',
                  'Fisch mit Reis',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viel Fleisch brauchen wir für das Fest?'),
                ListeningLine(
                  'Eine große Menge: mindestens drei Kilo.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.food,
                question: 'Wie viel Fleisch brauchen sie?',
                options: ['mindestens drei Kilo', 'ein Kilo', 'dreißig Kilo'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Praxis ist heute sehr voll. Die Wartezeit ist '
                  'ungefähr eine Stunde.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.doctor,
                question: 'Wie lange muss man warten?',
                options: [
                  'zehn Minuten',
                  'ungefähr eine Stunde',
                  'zwei Stunden',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welche Jahreszeit magst du am liebsten?'),
                ListeningLine(
                  'Den Herbst. Die Farben sind so schön.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.weather,
                question: 'Welche Jahreszeit mag die Frau am liebsten?',
                options: ['Sommer', 'Frühling', 'Herbst'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie oft gehst du schwimmen?'),
                ListeningLine('Oft, fast jeden Tag.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.hobbies,
                question: 'Wie oft geht die Person schwimmen?',
                options: ['fast jeden Tag', 'einmal im Monat', 'nie'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist der Marktplatz?'),
                ListeningLine(
                  'Gehen Sie geradeaus. Der Platz ist neben der Kirche.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.imperative,
                question: 'Wo ist der Marktplatz?',
                options: [
                  'gegenüber der Kirche',
                  'neben der Kirche',
                  'hinter dem Bahnhof',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du gut programmieren?'),
                ListeningLine(
                  'Ja, aber nicht perfekt. Ich lerne noch.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Wie gut programmiert die Person?',
                options: ['perfekt', 'gar nicht', 'gut, aber nicht perfekt'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie lange brauchen wir für die Aufgabe?'),
                ListeningLine(
                  'Keine Ahnung. Vielleicht zwanzig Minuten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.questions,
                question: 'Wie lange dauert die Aufgabe?',
                options: ['zwanzig Minuten', 'zehn Minuten', 'zwei Stunden'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann ist das Flugzeug gelandet?'),
                ListeningLine(
                  'Um halb elf. Es sollte schon um halb zehn landen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.perfectSein,
                question: 'Wann ist das Flugzeug gelandet?',
                options: ['um 11:30 Uhr', 'um 10:30 Uhr', 'um 9:30 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du den Müll rausgebracht?'),
                ListeningLine('Ja, und das Bad ist auch fertig.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.perfectRegular,
                question: 'Was ist fertig?',
                options: ['die Küche', 'das Bad', 'die Wäsche'],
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
                  'Ich stelle die Blumen in die Vase. Sie sind so schön.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Person stellt die Blumen in eine Vase.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe noch keinen Hunger. Ich esse später.'),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person hat jetzt Hunger.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für die Hochzeit brauche ich einen neuen Anzug und zwei '
                  'Hemden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.plural,
                statement: 'Die Person braucht zwei Anzüge.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Kühlschrank ist leer. Wir müssen heute einkaufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.nominative,
                statement: 'Im Kühlschrank ist viel Essen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf dem Paket steht kein Absender. Von wem ist es nur?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.accusative,
                statement: 'Die Person weiß, wer das Paket geschickt hat.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Abend möchte ich gern fernsehen, aber nur eine '
                  'Stunde.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.separableVerbs,
                statement: 'Die Person sieht am Abend lange fern.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hunde sind im Park erlaubt, aber nur an der Leine.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.modalVerbs2,
                statement: 'Hunde dürfen in den Park.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Herz schlägt so schnell! Ich bin die Treppe '
                  'hochgelaufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.body,
                statement: 'Die Person ist die Treppe hochgelaufen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe gestern die ganze Wohnung geputzt. Jetzt ist '
                  'alles sauber.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Wohnung ist jetzt sauber.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Urlaub habe ich zum ersten Mal auf einem Pferd '
                  'gesessen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Person hat im Urlaub auf einem Pferd gesessen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

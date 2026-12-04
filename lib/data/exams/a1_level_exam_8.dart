import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam8 = LevelExam(
  id: 'a1-level-exam-8',
  levelCode: 'A1',
  number: 8,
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
              question: 'Warum ___ das Baby? – Es hat Hunger.',
              options: ['weinen', 'weinst', 'weint'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: '___ du heute Nadia? – Ja, ich treffe sie um acht.',
              options: ['Triffst', 'Treffst', 'Trefft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Der Mann dort ___ ein Fahrrad! Ruf die Polizei!',
              options: ['stehlt', 'stiehlt', 'stehlen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Ich bleibe heute zu Hause, ___ ich bin krank.',
              options: ['aber', 'oder', 'denn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Spiegel im Bad ist sehr groß.',
              options: ['Der', 'Die', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Computer ist schon wieder kaputt!',
              options: ['Das', 'Der', 'Die'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Der Rock ist zu kurz. Haben Sie andere ___?',
              options: ['Rocks', 'Rocke', 'Röcke'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: '___ Gürtel passt gut zu der Hose.',
              options: ['Der', 'Den', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Der Postbote liefert heute ___ Päckchen.',
              options: ['einen', 'ein', 'eine'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Wo ist unsere Gruppe? – Ich sehe ___ nicht.',
              options: ['ihr', 'sie', 'ihn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Ich habe nur ___ Geld. Ich kann nicht viel kaufen.',
              options: ['viel', 'kein', 'wenig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Familienstand: geschieden. ___ Kinder wohnen bei mir.',
              options: ['Meine', 'Mein', 'Meinen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Ich ___ dich heute Abend an.',
              options: ['anrufe', 'rufe', 'rufst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Was ___ ihr am Wochenende machen?',
              options: ['will', 'wollen', 'wollt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Hier ___ man nicht parken.',
              options: ['darf', 'dürfen', 'darfst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: 'Der Laden ist von 9 ___ 18 Uhr offen.',
              options: ['um', 'bis', 'vor'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.imperative,
              question:
                  'Die Bank ist ___ der Post, auf der anderen Straßenseite.',
              options: ['zwischen', 'hinter', 'gegenüber'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.transport,
              question: 'Wann ___ der Zug in Berlin an?',
              options: ['kommt', 'ankommt', 'kommen'],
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
              question: 'Zweimal fünfzig ist …',
              options: ['tausend', 'hundert', 'fünfhundert'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question:
                  'Ich habe das nicht verstanden. Können Sie das bitte …?',
              options: ['wiederholen', 'ergänzen', 'ankreuzen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Heute scheint keine Sonne. Der Himmel ist …',
              options: ['trocken', 'bewölkt', 'heiß'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Ich esse kein Fleisch. Ich esse lieber …',
              options: ['Butter', 'Wurst', 'Gemüse'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Als ___ nehmen wir eine Tomatensuppe.',
              options: ['Vorspeise', 'Nachtisch', 'Gabel'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Brauchen Sie eine ___ für Ihre Einkäufe?',
              options: ['Kasse', 'Tüte', 'Packung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Im Haus gibt es keinen Aufzug. Wir nehmen die …',
              options: ['Tür', 'Küche', 'Treppe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question: 'Sie plant Brücken und Maschinen. Sie ist …',
              options: ['Ingenieurin', 'Friseurin', 'Kellnerin'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question:
                  'Ich habe zu lange am Computer gesessen. Jetzt tut mir '
                  'die ___ weh.',
              options: ['Fuß', 'Schulter', 'Knie'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question:
                  'Ich habe hohes Fieber und Husten. Vielleicht ist es eine '
                  '…',
              options: ['Krankmeldung', 'Praxis', 'Grippe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.communication,
              question: 'Das Dokument ist wichtig. Vergiss nicht, es zu …!',
              options: ['speichern', 'löschen', 'verlieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.celebrations,
              question: 'Zum Geburtstag backt Oma immer einen …',
              options: ['Torte', 'Brot', 'Kuchen'],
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
              heading: 'Hausordnung – Lindenstraße 8',
              body:
                  'Von 22 bis 6 Uhr und am Sonntag ist Ruhe im '
                  'Haus.\nFahrräder bitte nicht auf die Treppe stellen, '
                  'sondern in den Keller.\nDie Haustür machen wir ab 20 Uhr '
                  'zu.\nAutos parken nur auf dem Parkplatz hinter dem '
                  'Haus.\nDie Mülltonnen stehen im Hof. Dort wachsen auch '
                  'Blumen. Bitte trennen Sie den Müll.\nBitte keine Nägel '
                  'in die Wand schlagen!\nFragen? Rufen Sie die '
                  'Hausverwaltung an: 0221 450 33.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.housing,
              statement: 'Am Sonntag soll es im Haus ruhig sein.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.separableVerbs,
              statement: 'Die Haustür ist ab 20 Uhr zu.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.modalVerbs2,
              statement: 'Man darf vor dem Haus parken.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.perfectRegular,
              statement: 'Die Mülltonnen stehen im Keller.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.time,
              statement: 'In der Nacht ist von 22 bis 6 Uhr Ruhe.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Fahrkarte – Regionalbahn Nordland',
              body:
                  'Von: Kleinfeld · Nach: Hafenstadt\nDatum: 12. '
                  'Juni\nAbfahrt: 8:05 Uhr, Gleis 2 · Ankunft: 10:40 '
                  'Uhr\nUmsteigen in Brückendorf (an 9:20 Uhr / ab 9:31 '
                  'Uhr)\n2. Klasse, 1 Erwachsener, 1 Kind (6 Jahre)\nPreis: '
                  '38,40 €, bezahlt mit Karte',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.transport,
              question: 'Wann kommt der Zug in Hafenstadt an?',
              options: ['um 8:05 Uhr', 'um 9:31 Uhr', 'um 10:40 Uhr'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.travel,
              question: 'Wie viele Personen reisen?',
              options: ['zwei', 'eine', 'drei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.numbers,
              question: 'Wie viel kostet die Fahrt?',
              options: ['34,80 €', '38,40 €', '40,38 €'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.shopping,
              question: 'Wie hat die Person bezahlt?',
              options: ['bar', 'online', 'mit Karte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.wordOrder,
              question: 'Welcher Satz ist richtig?',
              options: [
                'Um 9:20 Uhr kommt der erste Zug in Brückendorf an.',
                'Um 9:20 Uhr der erste Zug kommt in Brückendorf an.',
                'Um 9:20 Uhr kommt an der erste Zug in Brückendorf.',
              ],
              answer: 0,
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
                  'Hallo Jana,\nwie geht es dir? Ich habe eine tolle '
                  'Neuigkeit: Meine Ausbildung als Ingenieurin ist fertig! '
                  'Mein Zeugnis ist sehr gut. Letzte Woche hatte ich schon '
                  'ein Gespräch bei einer Firma in Hamburg. Meine Zukunft '
                  'ist also im Norden! Am Samstag mache ich eine Party. '
                  'Kommst du? Bring bitte deinen Bruder mit, er ist immer '
                  'so lustig.\nDeine Rania',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.work,
              statement: 'Rania hat ihre Ausbildung beendet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Rania hatte ein schlechtes Zeugnis.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.pastSeinHaben,
              statement:
                  'Letzte Woche hatte Rania ein Gespräch bei einer Firma.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.possessives,
              statement: 'Jana soll ihren Bruder mitbringen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.appointments,
              statement: 'Die Party ist am Sonntag.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Radtour für alle!',
              body:
                  'Der Verein „Grüne Räder“ lädt ein: Am letzten Sonntag im '
                  'Mai wollen wir zusammen Rad fahren – 30 Kilometer am '
                  'Fluss entlang.\nTreffpunkt: 10 Uhr am Park, gegenüber '
                  'vom Rathaus.\nWir machen eine Pause mit Picknick. Bitte '
                  'bringen Sie Wasser und etwas zu essen mit.\nDie Tour ist '
                  'besonders schön für Familien. Am Ende gibt es Kuchen für '
                  'alle!\nAnmeldung bis Freitag in unserer App.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.hobbies,
              question: 'Wie weit fahren die Leute Rad?',
              options: ['30 Kilometer', '13 Kilometer', '3 Kilometer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.hobbies,
              question: 'Wo treffen sich die Leute?',
              options: ['am Fluss', 'am Park', 'im Rathaus'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.appointments,
              question: 'Wann ist die Radtour?',
              options: [
                'am ersten Sonntag im Mai',
                'jeden Sonntag',
                'am letzten Sonntag im Mai',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.communication,
              question: 'Wie melden Sie sich an?',
              options: ['in der App', 'am Telefon', 'per Brief'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.celebrations,
              question: 'Was gibt es am Ende für alle?',
              options: ['ein Picknick', 'Wasser', 'Kuchen'],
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
                ListeningLine('Kann ich bitte noch eine Gabel haben?'),
                ListeningLine('Natürlich, sofort.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.restaurant,
                question: 'Was möchte der Gast?',
                options: ['einen Löffel', 'eine Gabel', 'ein Messer'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Guten Abend, ich habe ein Zimmer reserviert.'),
                ListeningLine('Willkommen! Wie ist Ihr Name?', voice: 1),
                ListeningLine('Ali Mansour.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.travel,
                question: 'Wo ist der Gast?',
                options: ['am Bahnhof', 'im Restaurant', 'an der Rezeption'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Haben wir noch Butter?'),
                ListeningLine(
                  'Nein, aber im Kühlschrank ist noch Käse.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.food,
                question: 'Was ist noch im Kühlschrank?',
                options: ['Käse', 'Butter', 'Milch'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was tut Ihnen weh?'),
                ListeningLine('Der Hals. Ich kann kaum sprechen.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.doctor,
                question: 'Was tut dem Mann weh?',
                options: ['der Kopf', 'der Hals', 'der Bauch'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen ist es bewölkt, aber trocken. Am Wochenende kommt '
                  'die Sonne.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.weather,
                question: 'Wann scheint die Sonne?',
                options: ['morgen', 'heute', 'am Wochenende'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machst du am liebsten?'),
                ListeningLine(
                  'Ich stricke besonders gern. Gerade mache ich einen '
                  'Schal.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Was macht die Frau gerade?',
                options: ['einen Schal', 'eine Mütze', 'einen Pullover'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viele Übungen müssen wir machen?'),
                ListeningLine('Drei: Übung eins, zwei und vier.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.questions,
                question: 'Wie viele Übungen sind es?',
                options: ['vier', 'drei', 'zwei'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, wo ist der Park?'),
                ListeningLine(
                  'Gehen Sie hier geradeaus. Der Park ist gegenüber der '
                  'Schule.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.imperative,
                question: 'Wo ist der Park?',
                options: [
                  'neben der Schule',
                  'hinter der Kirche',
                  'gegenüber der Schule',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was hast du am Wochenende gemacht?'),
                ListeningLine(
                  'Wir haben eine Wanderung gemacht und viele Vögel '
                  'gesehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.perfectIrregular,
                question: 'Was hat die Person gesehen?',
                options: ['Vögel', 'Pferde', 'Kühe'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Plötzlich ist ein Hund auf die Straße gelaufen. Ich bin '
                  'sofort stehen geblieben.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.perfectSein,
                question: 'Wer ist auf die Straße gelaufen?',
                options: ['ein Kind', 'eine Katze', 'ein Hund'],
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
                  'Ich lege die Schlüssel immer auf den Tisch. Dann finde '
                  'ich sie schnell.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Person legt die Schlüssel in die Tasche.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Gürtel ist zu lang. Haben Sie auch kürzere Gürtel?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.plural,
                statement: 'Der Gürtel ist zu kurz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Die Hose ist zu eng. Ich brauche eine größere.'),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.nominative,
                statement: 'Die Hose passt gut.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du die Fahrkarte schon?'),
                ListeningLine('Ja, ich habe sie gestern gekauft.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.accusative,
                statement: 'Die Person hat die Fahrkarte schon gekauft.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir sind eine Gruppe von zehn Leuten. Können Sie uns '
                  'einen großen Tisch geben?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.accusativePronouns,
                statement: 'Die Gruppe braucht einen großen Tisch.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe keinen besonderen Wunsch zum Geburtstag. Ich '
                  'bin glücklich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.negation,
                statement: 'Die Person hat einen großen Wunsch.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin heute sehr viel gelaufen. Jetzt tun mir die Füße '
                  'weh.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.body,
                statement: 'Der Person tun die Füße weh.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich mache den Haushalt immer am Samstag. Heute habe ich '
                  'schon alles ordentlich gemacht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Person hat heute schon alles gemacht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern haben wir im Wald viele Pilze gefunden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Familie hat im Wald etwas gefunden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Baum im Garten ist dieses Jahr sehr gewachsen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectSein,
                statement: 'Der Baum ist klein geblieben.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

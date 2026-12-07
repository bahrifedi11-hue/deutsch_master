import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam2 = LevelExam(
  id: 'a2-level-exam-2',
  levelCode: 'A2',
  number: 2,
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
                  'Die Puppe mit der Schleife gehört Lea. Bitte gib sie ___ '
                  'Mädchen zurück.',
              options: ['das', 'dem', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question: 'Steht ___ die neue Sonnenbrille? – Ja, sie ist toll.',
              options: ['dir', 'dich', 'du'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Wem gehört der Zettel? – Er gehört ___.',
              options: ['ich', 'mich', 'mir'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Ich arbeite ___ einer Tankstelle in der Nähe.',
              options: ['bei', 'zu', 'nach'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Am Samstag spielen wir ___ den FC Rotbach.',
              options: ['ohne', 'gegen', 'durch'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Socken liegen unten in ___ Kommode.',
              options: ['die', 'dem', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question: 'Beim Umzug: Leg den Hammer bitte auf ___ Kiste!',
              options: ['die', 'der', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question: 'Frau Haas wird ___ zwei Wochen wieder unterrichten.',
              options: ['vor', 'in', 'seit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question: 'Kannst du das Protokoll bearbeiten? – Ich habe es schon ___.',
              options: ['bearbeitet', 'gebearbeitet', 'bearbeiten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Ich habe lange über deine Frage ___.',
              options: ['gedenkt', 'denken', 'nachgedacht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'In der Schulzeit ___ ich jeden Tag eine Uniform tragen.',
              options: ['muss', 'musste', 'musstest'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'In der Kleinstadt ist die Miete viel ___ als in Berlin.',
              options: ['günstiger', 'günstig', 'günstigste'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Asien ist der ___ Kontinent der Erde.',
              options: ['größten', 'größere', 'größte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question: 'Kennst du den ___ Mann neben der Tür?',
              options: ['junge', 'jungen', 'junger'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question:
                  'Sie ist eine sehr ___ Frau. Sie sagt immer offen, was sie '
                  'denkt.',
              options: ['offene', 'offener', 'offenen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question: 'Suche gebraucht___ Waschmaschine mit Garantie.',
              options: ['er', 'en', 'e'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Sie kann sich duschen, aber die Kinder baden ___ lieber '
                  'in der Badewanne.',
              options: ['sich', 'ihnen', 'euch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question:
                  'Die Kaution, ___ wir bezahlt haben, bekommen wir später '
                  'zurück.',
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
              question:
                  'Ich bin ___, dass wir weniger Auto fahren müssen. Das ist '
                  'meine Meinung.',
              options: ['überrascht', 'überzeugt', 'enttäuscht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question:
                  'Er hat 3000 Euro ___ bei der Bank. Er muss das Geld '
                  'zurückzahlen.',
              options: ['Zinsen', 'Konto', 'Schulden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Wer ist für die Rechnungen ___? – Frau Kern, Zimmer 12.',
              options: ['zuständig', 'deutlich', 'unklar'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question:
                  'Er arbeitet ___ als Trainer im Sportverein. Er bekommt '
                  'kein Geld dafür.',
              options: ['regelmäßig', 'ehrenamtlich', 'gestresst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Viel Obst und Gemüse: Das ist eine gesunde …',
              options: ['Diät', 'Fitness', 'Ernährung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Das Bein ist gebrochen. Der Patient bekommt einen …',
              options: ['Gips', 'Spritze', 'Salbe'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question: 'Zu einer Bewerbung gehören der Lebenslauf und das …',
              options: ['Gehalt', 'Anschreiben', 'Jobcenter'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Pünktlich sein ist für alle Mitarbeiter eine …',
              options: ['Pflicht', 'Pause', 'Frist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Unser ___ im Sommer ist Kreta. Wir fliegen im Juli.',
              options: ['Aufenthalt', 'Reiseführer', 'Reiseziel'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question:
                  'Zwischen 13 und 15 Uhr ist ___. Bitte keine laute Musik!',
              options: ['Mittagsruhe', 'Nachtruhe', 'Feierabend'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question:
                  'Für den neuen Ausweis brauchen Sie ein biometrisches …',
              options: ['Dokument', 'Passfoto', 'Formular'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Der Bruder meiner Frau ist mein …',
              options: ['Schwiegervater', 'Trauzeuge', 'Schwager'],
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
              heading: 'Zu vermieten: 2-Zimmer-Wohnung am Stadtpark',
              body:
                  'Helle Wohnung im 2. Stock, 55 m², mit Einbauküche und '
                  'Garage. Die Wohnung liegt im Süden der Stadt, die Gegend '
                  'ist lebendig, aber nicht laut. Die Miete ist 590 € warm, '
                  'also weniger als im Zentrum. Kaution: zwei Monatsmieten. '
                  'Im Bad ist ein neuer Wasserhahn. Die Kommode im '
                  'Schlafzimmer bleibt in der Wohnung. Ein Teil vom Keller '
                  'gehört auch zur Wohnung. Bei einer Störung der Heizung rufen Sie den Hausmeister an. Bitte beachten Sie die '
                  'Mittagsruhe im Haus.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung hat keine Küche.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Im Zentrum sind die Wohnungen teurer.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Die Wohnung liegt im Norden der Stadt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Im Schlafzimmer steht eine Kommode.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Im Haus gibt es eine Mittagsruhe.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Firma Brandt Logistik möchte Lagerhelfer einstellen',
              body:
                  'Wir sind seit 30 Jahren erfolgreich und haben 80 Mitarbeiter. Wir '
                  'suchen Lagerhelfer für die Früh- oder Spätschicht. Nach dem Feierabend fährt ein Firmenbus zum Bahnhof. '
                  'Wichtige Eigenschaften: Sie sind zuverlässig, und Ihre '
                  'Stärke ist die Arbeit im Team. Jährlich gibt es eine '
                  'kostenlose Weiterbildung. Gegen Rückenschmerzen bieten '
                  'wir einen Kurs mit viel Bewegung. Wer hätte nicht gern einen '
                  'sicheren Job? Schicken Sie Ihr Anschreiben und Ihren '
                  'Lebenslauf an Herrn Ott.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was soll man an Herrn Ott schicken?',
              options: [
                'ein Passfoto',
                'das Zeugnis',
                'Anschreiben und Lebenslauf',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Wie viele Mitarbeiter hat die Firma?',
              options: ['80', '18', '8'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was ist für die Firma wichtig?',
              options: [
                'Man arbeitet gern allein.',
                'Man arbeitet gut im Team.',
                'Man hat ein Auto.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wie oft gibt es eine Weiterbildung?',
              options: ['jeden Monat', 'jede Woche', 'einmal im Jahr'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Wofür ist der Kurs mit Bewegung?',
              options: [
                'gegen Rückenschmerzen',
                'für die Spätschicht',
                'für neue Chefs',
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
              heading: 'Ihre Reparatur – Technikmarkt Nord',
              body:
                  'Sehr geehrter Herr Yilmaz,\nwir haben Ihren Laptop '
                  'überprüft. Leider können wir ihn nicht reparieren. Sie '
                  'haben noch Garantie, deshalb bekommen Sie das Geld '
                  'zurück. Wir überweisen es in den nächsten Tagen auf Ihr '
                  'Konto. Falls Sie lieber einen neuen Laptop möchten: '
                  'Diese Woche gibt es viele Schnäppchen. Wir sind '
                  'überzeugt, dass Sie etwas finden. Für weitere Auskunft '
                  'rufen Sie bitte die 0421 an, das ist die Vorwahl von '
                  'unserer Filiale. Eine neue Verpackung brauchen Sie '
                  'nicht.\nIhr Technikmarkt Nord',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Der Technikmarkt hat den Laptop überprüft.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement:
                  'Herr Yilmaz muss den Laptop in einer neuen Verpackung '
                  'schicken.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Der Laptop hat keine Garantie mehr.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Herr Yilmaz bekommt das Geld auf sein Konto.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement:
                  'Für eine Auskunft soll Herr Yilmaz eine E-Mail '
                  'schreiben.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Oma Fatmas Geschichte',
              body:
                  'Meine Oma Fatma ist 1975 nach Deutschland gekommen. Sie '
                  'wurde Näherin in einer Fabrik. Am Anfang war sie oft '
                  'einsam, deshalb hat sie jeden Sonntag Frauen aus der '
                  'Nachbarschaft zum Tee eingeladen. Das wurde schnell eine '
                  'Gewohnheit. Bei uns ist es Sitte, dass die ganze Familie '
                  'zum Opferfest kommt. Dann gibt es Lamm, und der Tisch ist '
                  'sehr festlich. Letztes Jahr ist mein Opa gestorben. Die '
                  'Trauer war groß, und die Stimmung beim Fest war ruhig. '
                  'Jetzt hat Oma etwas Neues vor: Sie möchte mit meinem '
                  'Onkel ein kleines Unternehmen für Stoffe gründen. Kann man '
                  'sich vorstellen, was man mit 70 noch alles vorhaben kann?',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Was wurde Oma Fatma in Deutschland?',
              options: ['Lehrerin', 'Näherin', 'Köchin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Warum hat sie Frauen zum Tee eingeladen?',
              options: [
                'Sie war oft allein.',
                'Sie hatte Geburtstag.',
                'Sie wollte Stoffe verkaufen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was gibt es zum Opferfest?',
              options: ['Fisch', 'Kuchen', 'Lamm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was hat Oma Fatma vor?',
              options: [
                'Sie will in die Türkei ziehen.',
                'Sie will ein Unternehmen gründen.',
                'Sie will einen Kurs machen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wie war die Stimmung beim letzten Fest?',
              options: ['ruhig', 'lustig', 'laut'],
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
                ListeningLine('Verreist ihr in den Ferien?'),
                ListeningLine(
                  'Ja, nach Portugal. Die Unterkunft haben wir schon, eine '
                  'kleine Ferienwohnung am Meer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wo wohnt die Familie in Portugal?',
                options: [
                  'in einem Hotel',
                  'auf einem Campingplatz',
                  'in einer Ferienwohnung',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo, ich stehe auf der Autobahn. Ich habe eine Panne, '
                  'der Motor geht nicht mehr.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Was ist das Problem?',
                options: [
                  'Das Auto fährt nicht mehr.',
                  'Der Reifen ist platt.',
                  'Es gibt einen Stau.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist mit Ihrer Handtasche passiert?'),
                ListeningLine(
                  'Im Flugzeug ist Kaffee darauf gekommen. Der Schaden ist '
                  'groß, das Leder ist kaputt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was ist kaputt?',
                options: ['der Koffer', 'die Handtasche', 'das Handy'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Auf welcher Station liegt Herr Weiß?'),
                ListeningLine(
                  'Auf Station 3. Die Behandlung dauert noch eine Woche.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wie lange bleibt Herr Weiß noch im Krankenhaus?',
                options: ['drei Tage', 'drei Wochen', 'eine Woche'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bürgeramt Mitte, guten Tag. Die Sachbearbeiterin ist '
                  'heute nicht da. Bitte kommen Sie morgen ab acht Uhr.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Wann soll man kommen?',
                options: ['heute', 'morgen ab acht Uhr', 'am Montag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für Ihre Fitness sollten Sie dreimal pro Woche laufen. '
                  'Und vermeiden Sie Zucker am Abend.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll die Frau am Abend nicht essen?',
                options: ['Zucker', 'Gemüse', 'Brot'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du dem Nachbarn die Leiter zurückgegeben?'),
                ListeningLine(
                  'Noch nicht. Ich will sie ihm heute Abend zurückgeben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Wann bekommt der Nachbar die Leiter?',
                options: ['gestern', 'morgen früh', 'heute Abend'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In unserer Nachbarschaft hilft man sich. Wenn ich '
                  'verreise, gieße ich die Blumen nicht selbst. Das macht '
                  'Frau Roth.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wer gießt die Blumen?',
                options: ['Frau Roth', 'der Sohn', 'niemand'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, gibt es hier eine Apotheke?'),
                ListeningLine(
                  'Ja, gleich gegenüber vom Kino, bei der Post.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wo ist die Apotheke?',
                options: [
                  'hinter dem Kino',
                  'gegenüber vom Kino',
                  'neben dem Bahnhof',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer ist dein Trauzeuge?'),
                ListeningLine(
                  'Mein Schwager Jonas. Er war auch bei unserer Verlobung '
                  'dabei.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wer ist der Trauzeuge?',
                options: ['der Bruder', 'der Vater', 'der Schwager'],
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
                  'Das Hemd ist kariert und passt dir nicht, es ist zu groß.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Das Hemd ist zu klein.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte trag den Spiegel vorsichtig ins Auto. Er ist aus '
                  'Glas.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Der Spiegel soll ins Auto.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe die Sendung gestern verpasst. Auf welchem Sender '
                  'kommt sie noch einmal?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Die Person hat die Sendung gestern gesehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher gab es ein Verbot: Wir durften im Bus nicht essen. '
                  'Heute darf man das.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Früher durfte man im Bus nicht essen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich erkenne dich fast nicht! Dein Aussehen ist ganz '
                  'anders mit den kurzen Haaren. Du siehst so jung aus!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die Freundin hat jetzt kurze Haare.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben keine Zahnpasta mehr. Kannst du welche kaufen?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Es gibt noch viel Zahnpasta.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Worauf wartest du?'),
                ListeningLine(
                  'Auf meine Tochter. Sie ist noch im Tanzkurs. Für Tanzen kann sie '
                  'sich interessieren, für Mathe leider nicht.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Der Mann wartet auf seine Frau.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zug hatte eine Stunde Verspätung, deshalb habe ich '
                  'den Termin verpasst.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Die Person war pünktlich beim Termin.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn bei uns jemand heiratet, tanzt das ganze Dorf drei '
                  'Tage lang.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Bei einer Hochzeit tanzt das Dorf drei Tage.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In fünf Jahren werde ich hoffentlich mein eigenes '
                  'Restaurant haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person hat schon ein Restaurant.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

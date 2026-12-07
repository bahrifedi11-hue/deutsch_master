import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam7 = LevelExam(
  id: 'a2-level-exam-7',
  levelCode: 'A2',
  number: 7,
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
                  'Als Dank schenken wir ___ Nachbarn einen Gutschein fürs '
                  'Kino.',
              options: ['der', 'den', 'dem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Der Pullover aus Wolle ist nicht nach meinem Geschmack. Er '
                  'gefällt ___ nicht.',
              options: ['mir', 'mich', 'ich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Bitte folgen Sie ___! Ich zeige Ihnen den Weg.',
              options: ['mich', 'mir', 'ich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Nach dem Schwimmbad gehen wir noch ___ Fußgängerzone.',
              options: ['zum', 'zu', 'zur'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Er will trainieren, denn er läuft nächsten Monat ein '
                  'Rennen ___ den See.',
              options: ['um', 'mit', 'bei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Katze schläft hinter ___ Vorhang.',
              options: ['den', 'dem', 'der'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question:
                  'Wir müssen das Möbelstück noch aufbauen. Stell es erst '
                  'mal auf ___ Boden.',
              options: ['den', 'dem', 'der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Der Kursleiter sagt: Man kann sich nur ___ Kursbeginn '
                  'abmelden.',
              options: ['nach', 'seit', 'vor'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Kannst du die Liste ausdrucken? – Ich habe sie schon ___ '
                  'und in den Ordner gelegt.',
              options: ['ausdruckt', 'ausgedruckt', 'gedruckaus'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Wir haben im Kurs lange über den Artikel ___.',
              options: ['diskutiert', 'gediskutiert', 'diskutieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'Früher ___ wir unser Taschengeld sparen. Meine Eltern '
                  'wollten uns streng erziehen.',
              options: ['mussten', 'musste', 'müssen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question: 'Hamburg hat ___ Einwohner als Bremen.',
              options: ['viel', 'mehr', 'meisten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Die Alpen sind das ___ Gebirge Europas.',
              options: ['berühmteste', 'berühmter', 'berühmtesten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Der Mann mit dem ___ Kinn ist mein Onkel. Seine Haare sind '
                  'glatt.',
              options: ['spitze', 'spitzer', 'spitzen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Wir suchen einen ___ Babysitter. Er muss zuverlässig sein, aber nicht zu ernst.',
              options: ['ernster', 'ernsten', 'ernstes'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Der Händler bietet ___ Versand an. Der Versand ist gratis.',
              options: ['kostenlosen', 'kostenloser', 'kostenlose'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Meine Schwester will sich schminken. Wo hast du ___ den '
                  'Föhn hingelegt?',
              options: ['mich', 'dich', 'dir'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question:
                  'Die Wohnung, ___ wir morgen besichtigen, liegt in der '
                  'dritten Etage.',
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
              question: 'Mit dem Fahrrad fahren ist …',
              options: ['ungesund', 'umweltfreundlich', 'ärgerlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Für eine Überweisung brauche ich Ihre …',
              options: ['IBAN', 'Hausnummer', 'Vorwahl'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question: 'Alle Informationen zum Kurs finden Sie in dieser …',
              options: ['Broschüre', 'Warteschleife', 'Quittung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Ich bin seit zwei Jahren ___ im Schachclub.',
              options: ['Gast', 'Mitglied', 'Kunde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Pommes sind sehr …',
              options: ['fettig', 'fleißig', 'flexibel'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Die Ärztin gibt dem Kind eine ___ gegen Grippe.',
              options: ['Salbe', 'Spritze', 'Brille'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Morgen habe ich ein ___ bei einer großen Firma. Ich bin '
                  'nervös.',
              options: ['Meeting', 'Vorstellungsgespräch', 'Anschreiben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Am Freitag halte ich eine ___ über unser Projekt.',
              options: ['Besprechung', 'Kantine', 'Präsentation'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Wir fliegen in die ___, nach Antalya.',
              options: ['Türkei', 'Schweiz', 'USA'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Die Toilette ist verstopft. Wir brauchen einen …',
              options: ['Makler', 'Klempner', 'Bäcker'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question:
                  'Jedes Jahr muss ich beim Finanzamt meine ___ erklären.',
              options: ['Rente', 'Miete', 'Steuer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question:
                  'Meine Eltern sind seit 25 Jahren verheiratet. Sie feiern '
                  'ihr …',
              options: ['Jubiläum', 'Verlobung', 'Abitur'],
              answer: 0,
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
              heading: 'Besichtigung am Samstag: Wohnung in Altmühl',
              body:
                  'Die Wohnung liegt in der zweiten Etage und hat 3 Zimmer. '
                  'Altmühl hat nur 5000 Einwohner. Der Vorteil: Hier ist es '
                  'ruhig, und die Mieten sind niedriger als in der Stadt. '
                  'Das Café um die Ecke ist berühmt: Es ist das beste der Region. Ein Geldautomat ist im Supermarkt. '
                  'Im Wohnzimmer hängen neue Vorhänge. Bitte lüften Sie im '
                  'Winter zweimal am Tag. Besichtigung: Samstag, 11 Uhr.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Besichtigung ist am Sonntag.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'In der Stadt sind die Mieten höher.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Ein sehr bekanntes Café ist in der Nähe.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Im Wohnzimmer gibt es keine Vorhänge.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Im Winter soll man nicht lüften.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Verkäufer/in für unser Sportgeschäft',
              body:
                  'Sportgeschäft Lauf & Co. sucht ab sofort eine Verkäuferin '
                  'oder einen Verkäufer. Der Vertrag ist unbefristet. Sie '
                  'sind zuverlässig, höflich und können gut mit Kollegen '
                  'zusammenarbeiten. Am Samstag arbeiten Sie bis 18 Uhr, '
                  'dafür haben Sie montags frei. Nach dem '
                  'Vorstellungsgespräch arbeiten Sie einen Tag zur Probe. '
                  'Alle Mitarbeiter bekommen 20 % Rabatt auf Sportkleidung.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Wie ist der Vertrag?',
              options: ['befristet', 'unbefristet', 'nur für den Sommer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Was passiert nach dem Vorstellungsgespräch?',
              options: [
                'Man arbeitet einen Tag zur Probe.',
                'Man bekommt sofort den Vertrag.',
                'Man macht einen Kurs.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für eine Person sucht das Geschäft?',
              options: [
                'eine sportliche Person',
                'eine junge Person',
                'eine zuverlässige Person',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wann hat man frei?',
              options: ['am Montag', 'am Samstag', 'am Sonntag und Montag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Worauf bekommen Mitarbeiter Rabatt?',
              options: ['auf Essen', 'auf Sportkleidung', 'auf Tickets'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Ihre Zugreise am 12. Juni',
              body:
                  'Liebe Frau Petrova,\nleider ist Ihr Zug nach Prag '
                  'ausgefallen. Wir erstatten Ihnen den Preis für das Ticket. '
                  'Das Geld bekommen Sie in fünf Tagen auf Ihr Konto, bitte '
                  'prüfen Sie Ihre IBAN. Wir glauben, dass Züge die '
                  'umweltfreundlichste Art zu reisen sind, und hoffen, Sie '
                  'bald wieder bei uns zu sehen. Wenn Sie Fragen haben, hilft '
                  'Ihnen unser Kundenservice. Wann der nächste Zug nach Prag '
                  'fährt, steht in unserer App.\nIhre Bahn',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Der Zug nach Prag ist pünktlich gefahren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement:
                  'Die Bahn glaubt, dass Zugfahren gut für die Umwelt ist.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Frau Petrova bekommt das Geld sofort.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Frau Petrova soll ihre IBAN prüfen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Den nächsten Zug nach Prag findet man in der App.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Mein Weg in Deutschland',
              body:
                  'Ich heiße Daoud und komme aus Afghanistan. Meine Herkunft '
                  'ist mir wichtig, aber ich lebe gern hier. Integration '
                  'bedeutet für mich: die Sprache lernen und Freunde finden. '
                  'Am Anfang war es schwer, aber heute bin ich stolz auf '
                  'mich. Zum Fastenbrechen im Ramadan lade ich jedes Jahr '
                  'meine Kollegen ein. Sie sind immer froh, wenn sie kommen '
                  'dürfen. Ich träume von einem eigenen Restaurant. '
                  'Wahrscheinlich werde ich zuerst eine Ausbildung als Koch '
                  'machen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Was bedeutet Integration für Daoud?',
              options: [
                'viel Geld verdienen',
                'die Sprache lernen und Freunde finden',
                'ein Auto kaufen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie war der Anfang für Daoud?',
              options: ['leicht', 'lustig', 'schwer'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Wen lädt Daoud zum Fastenbrechen ein?',
              options: ['seine Kollegen', 'seine Lehrer', 'seine Nachbarn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was wird Daoud wahrscheinlich zuerst machen?',
              options: [
                'ein Restaurant eröffnen',
                'eine Ausbildung als Koch',
                'nach Afghanistan fliegen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wie fühlt sich Daoud heute?',
              options: ['stolz', 'einsam', 'traurig'],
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
                ListeningLine('Hast du die Tickets für das Konzert?'),
                ListeningLine(
                  'Ja, ich habe sie online gekauft. Sie sind auf meinem Handy.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wo sind die Tickets?',
                options: ['an der Kasse', 'auf dem Handy', 'in der Tasche'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Flug LX 204 muss heute leider ausfallen. Wir erstatten Ihnen den '
                  'Ticketpreis.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Was passiert mit dem Flug?',
                options: [
                  'Er hat Verspätung.',
                  'Er startet früher.',
                  'Er fliegt heute nicht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Unser Gepäck ist nicht angekommen!'),
                ListeningLine(
                  'Bitte füllen Sie dieses Formular aus. Wir bringen es Ihnen '
                  'ins Hotel.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Wohin bringt man das Gepäck?',
                options: ['ins Hotel', 'zum Bahnhof', 'nach Hause'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann ist die Untersuchung?'),
                ListeningLine(
                  'Morgen um halb acht. Bitte kommen Sie nüchtern.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wann ist die Untersuchung?',
                options: ['heute um acht', 'morgen um 7:30', 'morgen um 8:30'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich brauche eine Bescheinigung für meinen Chef.',
                ),
                ListeningLine(
                  'Kein Problem, Sie bekommen sie in fünf Minuten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Wann bekommt der Mann die Bescheinigung?',
                options: ['in fünf Tagen', 'nächste Woche', 'in fünf Minuten'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Winter habe ich drei Kilo zugenommen, weil ich keinen '
                  'Sport gemacht habe. Ich will nicht weiter zunehmen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was ist im Winter passiert?',
                options: [
                  'Die Frau hat zugenommen.',
                  'Die Frau hat abgenommen.',
                  'Die Frau war krank.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schenken wir der Lehrerin?'),
                ListeningLine(
                  'Einen Gutschein für die Buchhandlung.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Was bekommt die Lehrerin?',
                options: ['ein Buch', 'einen Gutschein', 'Blumen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte seien Sie höflich zu den Gästen und antworten Sie '
                  'ihnen immer freundlich.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wie sollen die Mitarbeiter mit den Gästen sprechen?',
                options: ['schnell', 'laut', 'freundlich'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann treffen wir uns?'),
                ListeningLine(
                  'Nach der Arbeit, um sechs, vor dem Schwimmbad.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wo treffen sich die beiden?',
                options: [
                  'vor dem Schwimmbad',
                  'im Büro',
                  'in der Fußgängerzone',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du schon ein Brautkleid?'),
                ListeningLine(
                  'Ja, ich trage das Kleid von meiner Mutter.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Woher hat die Braut ihr Kleid?',
                options: [
                  'aus einem Geschäft',
                  'von ihrer Mutter',
                  'von einer Freundin',
                ],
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
                  'Kannst du uns helfen? Wir verstehen die Aufgabe nicht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Personen brauchen Hilfe.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir bauen das Regal morgen auf. Heute stellen wir es nur '
                  'in die Ecke.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Das Regal ist schon fertig aufgebaut.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe den Artikel über Energie gelesen. Er war sehr '
                  'interessant.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Der Artikel war langweilig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als Kind habe ich kein Taschengeld bekommen. Ich musste im Laden '
                  'meines Vaters helfen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person musste als Kind im Laden helfen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Frau mit den glatten, schwarzen Haaren ist unsere neue '
                  'Nachbarin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die neue Nachbarin hat lockige Haare.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich muss mich noch schnell schminken, dann können wir '
                  'gehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Frau ist schon fertig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mit Lena kann man sich verabreden, aber sie kommt immer zu '
                  'spät.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Lena ist oft unpünktlich.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin so froh, weil ich die Prüfung bestanden habe!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Die Person hat die Prüfung bestanden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Muttertag frühstücken die Kinder mit der Mutter im Bett.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Am Muttertag kocht die Mutter für alle.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich träume davon, einmal nach Japan zu reisen. Vielleicht '
                  'werde ich nächstes Jahr fliegen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person war schon in Japan.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

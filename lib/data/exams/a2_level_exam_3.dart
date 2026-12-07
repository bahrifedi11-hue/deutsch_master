import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam3 = LevelExam(
  id: 'a2-level-exam-3',
  levelCode: 'A2',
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
              lessonId: A2Lesson.dativeArticles,
              question: '___ schenkst du den Ring? – Meiner Freundin.',
              options: ['Wer', 'Wem', 'Wen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Das Hemd ist gestreift, aber zu eng. Es passt ___ nicht. Er '
                  'probiert ein anderes in der Umkleidekabine.',
              options: ['ihn', 'er', 'ihm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Wie ___ euch die Suppe? – Sehr gut, danke!',
              options: ['schmeckt', 'schmecken', 'schmeckst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Ich gehe heute Nachmittag ___ Zahnarzt.',
              options: ['zur', 'zum', 'zu den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Er fährt nie ___ seinen Helm Fahrrad.',
              options: ['ohne', 'mit', 'von'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Lampe hängt über ___ Nachttisch.',
              options: ['den', 'der', 'dem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question: 'Stell den Karton bitte neben ___ Tür.',
              options: ['die', 'der', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Ich lerne ___ einem Jahr Deutsch. Jetzt habe ich die Note '
                  '„gut“.',
              options: ['vor', 'seit', 'in'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question: 'Wir haben das Problem in der Abteilung ___.',
              options: ['gebesprochen', 'besprechen', 'besprochen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question:
                  'Man kann den Hund Rex nennen. Wir haben ihn aber Bello ___.',
              options: ['genannt', 'genennt', 'nennen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question: 'Als Schüler ___ er immer Pilot werden.',
              options: ['will', 'wollte', 'wolltet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question: 'Das Fahrrad ist ___ als das Auto. Es ist gesünder.',
              options: ['gut', 'guter', 'besser'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Der Mount Everest ist der ___ Berg der Welt.',
              options: ['höchste', 'hochste', 'höchsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Können Sie den Mann beschreiben? – Ja, ich habe mit dem '
                  '___ Mann mit der Mütze gesprochen.',
              options: ['mittelgroße', 'mittelgroßen', 'mittelgroßer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Mein Onkel ist ein sehr ___ Mann.',
              options: ['großzügig', 'großzügige', 'großzügiger'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question: 'Wir verkaufen nur Obst von ___ Qualität. Legen Sie es online in den Warenkorb!',
              options: ['guter', 'gute', 'gutes'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question: 'Die Kinder müssen sich anziehen. Wir müssen ___ auch beeilen.',
              options: ['euch', 'uns', 'sich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question:
                  'Wir haben eine Wohnung gefunden, ___ eine neue Heizung '
                  'hat.',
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
                  'Die Sommer werden immer heißer. Viele Leute sprechen über '
                  'den …',
              options: ['Klimawandel', 'Strom', 'Abfall'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Bitte zahlen Sie den ___ von 45 Euro bis Freitag.',
              options: ['Lohn', 'Betrag', 'Schein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Ich bin nicht zuständig. Ich kann Sie aber an meinen '
                  'Kollegen …',
              options: ['mitteilen', 'nachfragen', 'weiterleiten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Niemand muss mitmachen. Die Teilnahme ist …',
              options: ['freiwillig', 'ehrlich', 'pünktlich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Pommes und Cola jeden Tag? Das ist sehr …',
              options: ['gesund', 'fit', 'ungesund'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Der Arm ist ___. Er muss sechs Wochen in Gips.',
              options: ['gebrochen', 'allergisch', 'operiert'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Ich habe keine Arbeit. Morgen habe ich einen Termin im …',
              options: ['Finanzamt', 'Jobcenter', 'Fundbüro'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Wer kann die Weihnachtsfeier für die Firma …?',
              options: ['präsentieren', 'zusammenarbeiten', 'organisieren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Flug, Hotel und Essen zu einem Preis: Das ist eine …',
              options: ['Pauschalreise', 'Kreuzfahrt', 'Dienstreise'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Ab 22 Uhr ist ___. Dann sollen alle leise sein.',
              options: ['Mittagsruhe', 'Nachtruhe', 'Pause'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Für die Aufenthaltserlaubnis gehe ich zur …',
              options: ['Tankstelle', 'Volkshochschule', 'Ausländerbehörde'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Die Schwester meines Mannes ist meine …',
              options: ['Schwägerin', 'Schwiegermutter', 'Braut'],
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
              heading: 'Wohnen über der Hauptstadt',
              body:
                  'Moderne 1-Zimmer-Wohnung im 12. Stock von einem Hochhaus, '
                  'im Osten der Hauptstadt. Von hier sehen Sie die ganze '
                  'Stadt! Viele sagen: Der Blick ist der schönste in Europa. '
                  'Kaltmiete 520 €, die Heizung ist neu. Das Haus ist sicher: '
                  'Ohne Code öffnet die Tür nicht. Die Klingel an der Tür '
                  'funktioniert mit Video. Lampen und Bilder hängen schon an '
                  'der Wand, und im Bad steht ein Hocker. Wenn etwas kaputtgehen sollte, kommt der '
                  'Hausmeister sofort. Ab 22 Uhr gilt die Nachtruhe.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung liegt in einem Hochhaus.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement:
                  'Ohne Code kann man ins Haus kommen. Das Haus ist nicht '
                  'sicher.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Viele finden den Blick sehr schön.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'An der Wand hängen noch keine Bilder.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Wenn etwas kaputt ist, kommt der Hausmeister.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Infotag in der Tischlerei Koch',
              body:
                  'Unser Betrieb sucht Auszubildende! Frau Lenz, unsere '
                  'Mitarbeiterin aus dem Büro, will monatlich einen Infotag '
                  'organisieren. Jeder Teilnehmer kann dort eine Stunde '
                  'mitarbeiten. Wer sich bewerben möchte, bringt bitte '
                  'seinen Lebenslauf mit. Wer schon woanders arbeitet, muss dort zuerst kündigen. Gute Noten sind schön, aber nicht '
                  'das Wichtigste: Wir suchen Leute, die ehrlich sind und gern mit '
                  'Holz arbeiten. Jeder hat eine Schwäche, das ist kein '
                  'Problem. Der Infotag ist ohne Anmeldung. Am Nachmittag '
                  'gibt es ein kleines Turnier im Fußball, auch Zuschauer sind '
                  'willkommen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was sollen Bewerber mitbringen?',
              options: ['ein Passfoto', 'den Lebenslauf', 'ein Zeugnis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Wer organisiert den Infotag?',
              options: ['der Chef', 'ein Lehrer', 'Frau Lenz'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für Leute sucht die Tischlerei?',
              options: [
                'ehrliche Leute',
                'Leute mit sehr guten Noten',
                'Sportler',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wie oft gibt es den Infotag?',
              options: ['jede Woche', 'jeden Monat', 'einmal im Jahr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Muss man sich anmelden?',
              options: [
                'Ja, im Büro.',
                'Ja, per E-Mail.',
                'Nein, es geht ohne Anmeldung.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'An alle Mitarbeiter der Firma Sonnberg',
              body:
                  'Liebe Kolleginnen und Kollegen,\nwir haben in der '
                  'Besprechung am Montag viel über die Kantine gesprochen. '
                  'Unser Chef meint, dass wir gegen den Klimawandel weniger '
                  'Fleisch kochen sollten. Einige behaupten, das Essen wird '
                  'dann teurer. Das stimmt nicht: Ab Juni ist das '
                  'Mittagessen sogar billiger. Die Kantine wird auch Obst '
                  'verkaufen. Sie bezahlen nicht mehr bar, sondern per '
                  'Überweisung am Monatsende. So kann jeder sehen, wie viel '
                  'er für das Essen ausgeben will. Weitere Informationen '
                  'erfahren Sie bei Frau Behr.\nViele Grüße\nIhre '
                  'Personalabteilung',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement:
                  'Die Mitarbeiter haben am Montag über die Kantine '
                  'gesprochen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Der Chef möchte mehr Fleisch in der Kantine.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'In der Kantine kann man bald Obst kaufen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Das Essen bezahlt man ab Juni bar.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Frau Behr gibt weitere Informationen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwischen zwei Ländern',
              body:
                  'Mein Vater ist 1990 aus Marokko ausgewandert. Er wollte '
                  'nie auswandern, aber er hatte keine Arbeit. Der '
                  'Unterschied zwischen Casablanca und Bochum war groß. Die '
                  'größte Schwierigkeit war das Wetter: Es war oft kalt und '
                  'grau, deshalb hatte er oft schlechte Laune. Heute ist er '
                  'in Rente. Jedes Jahr fliegt er im Sommer nach Marokko, '
                  'denn dort ist die ganze Verwandtschaft. Zur großen '
                  'Familienfeier gibt es abends ein Feuerwerk. Er hat die '
                  'Absicht, in zwei Jahren ganz zurückzugehen. Für uns Kinder '
                  'ist das eine große Veränderung. Ich habe ein komisches '
                  'Gefühl dabei, aber es ist keine Enttäuschung: Ich verstehe '
                  'ihn.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Warum ist der Vater ausgewandert?',
              options: [
                'Er hatte keine Arbeit.',
                'Er wollte studieren.',
                'Er hat geheiratet.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Was war für den Vater am schwierigsten?',
              options: ['die Sprache', 'das Essen', 'das Wetter'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was gibt es bei der Familienfeier am Abend?',
              options: ['ein Konzert', 'ein Feuerwerk', 'ein Fußballspiel'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question:
                  'Was wird der Vater in zwei Jahren wahrscheinlich '
                  'machen?',
              options: [
                'nach Marokko zurückgehen',
                'wieder arbeiten',
                'nach Bochum ziehen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wie findet der Sohn den Plan vom Vater?',
              options: [
                'Er ist sehr enttäuscht.',
                'Er versteht ihn.',
                'Er ist wütend.',
              ],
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
                ListeningLine('Haben Sie eine Buchung?'),
                ListeningLine(
                  'Ja, auf den Namen Aziz. Eine Ferienwohnung für zwei '
                  'Wochen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wie lange bleibt Herr Aziz?',
                options: ['eine Woche', 'zwei Wochen', 'zwei Tage'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir sind zu spät, weil ein Reifen kaputt war. Wir mussten '
                  'eine Stunde warten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Warum kommt die Familie zu spät?',
                options: [
                  'Es gab einen Stau.',
                  'Ein Reifen war kaputt.',
                  'Der Zug ist ausgefallen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das Zimmer ist schmutzig!'),
                ListeningLine(
                  'Sie können sich beschweren. Wir geben Ihnen als Ersatz '
                  'ein anderes Zimmer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was bekommt der Gast?',
                options: [
                  'sein Geld zurück',
                  'ein anderes Zimmer',
                  'ein Essen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Patient in Zimmer 5 hat starke Schmerzen. Wer kann ihn '
                  'jetzt behandeln?',
                ),
                ListeningLine('Doktor Ben Ali kommt sofort.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wer kommt zum Patienten?',
                options: ['eine Krankenschwester', 'die Familie', 'ein Arzt'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für die Verlängerung müssen Sie persönlich zur '
                  'Ausländerbehörde kommen. Bringen Sie alle Dokumente mit.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Was muss der Mann machen?',
                options: [
                  'selbst zur Behörde gehen',
                  'eine E-Mail schreiben',
                  'anrufen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin oft müde. Wie sollte man sich ernähren?',
                ),
                ListeningLine(
                  'Essen Sie morgens Vollkornbrot statt Weißbrot.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll der man morgens essen?',
                options: ['Weißbrot', 'Kuchen', 'Vollkornbrot'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Schöner Schmuck! Ist der Ring neu?'),
                ListeningLine(
                  'Ja, meine Tante hat ihn mir zum Geburtstag geschenkt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Von wem ist der Ring?',
                options: ['von der Tante', 'von der Mutter', 'von der Oma'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hörst du es klingeln? Ich glaube, die Nachbarin steht im '
                  'Treppenhaus. Kannst du die Tür aufmachen?',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wer ist vor der Tür?',
                options: ['der Postbote', 'die Nachbarin', 'der Hausmeister'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du heute bei mir vorbeikommen?'),
                ListeningLine(
                  'Ja, gern. Gibt es bei dir einen Parkplatz?',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Was fragt die Freundin?',
                options: [
                  'nach einem Parkplatz',
                  'nach der Adresse',
                  'nach der Zeit',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Schwester möchte sich verloben. Wir überreichen ihr '
                  'bei der Feier ein Fotoalbum.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Was bekommt die Schwester?',
                options: ['einen Gutschein', 'Blumen', 'ein Fotoalbum'],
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
                  'Mein Bruder hat Geburtstag. Ich kaufe ihm einen '
                  'gestreiften Pullover.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Der Bruder bekommt einen Pullover.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Nägel sind in der kleinen Kiste. Leg sie bitte nicht '
                  'auf den Boden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Die Nägel liegen auf dem Boden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe dir das Video gestern geschickt. Das Programm '
                  'hat nicht funktioniert, aber jetzt geht es.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Das Programm funktioniert jetzt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher war unser Lehrer streng. Wer frech war, hat eine Strafe bekommen. '
                  'Er musste nach der Schule bleiben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Der Lehrer war sehr locker.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Polizei fragt: Wie hat die Frau ausgesehen? – Sie war hübsch, '
                  'mittelgroß und hatte lange Haare.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die Frau hatte kurze Haare.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Seife ist alle. Ohne Seife kann man sich nicht richtig '
                  'waschen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Es gibt keine Seife mehr.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Über den Lärm von der Baustelle kann man sich ärgern. Aber ich freue mich '
                  'schon auf das Wochenende. Darauf warte ich die ganze '
                  'Woche.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Die Person freut sich auf das Wochenende.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin gestresst, weil ich morgen eine Präsentation '
                  'habe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Die Person ist ganz entspannt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als ich klein war, haben wir Silvester immer bei meiner '
                  'Tante gefeiert.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Die Familie hat Silvester bei der Tante gefeiert.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen wird es wahrscheinlich schneien. Nimm deine dicke '
                  'Jacke mit.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Morgen wird es warm und sonnig.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

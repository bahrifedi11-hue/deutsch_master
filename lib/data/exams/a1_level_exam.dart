import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 1 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam = LevelExam(
  id: 'a1-level-exam',
  levelCode: 'A1',
  number: 1,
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
              question: 'Wir ___ noch zwei Hefte für den Kurs.',
              options: ['braucht', 'brauchen', 'brauchst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentRegular,
              question: 'Die Lehrerin ___ die neue Regel noch einmal.',
              options: ['erkläre', 'erklären', 'erklärt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Der Junge ___ den Ball über den Zaun.',
              options: ['wirft', 'werft', 'werfen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.presentIrregular,
              question: 'Was ___ du? – Ich nehme die Suppe.',
              options: ['nehmst', 'nimmst', 'nehmen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.wordOrder,
              question:
                  'Zuerst ___ ich einen Kaffee, dann gehe ich zur Arbeit.',
              options: ['ich trinke', 'trinken', 'trinke'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.wordOrder,
              question: 'Siehst du das gelbe Haus? Dort ___ meine Tante.',
              options: ['wohnt', 'wohnen', 'sie wohnt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.articles,
              question: '___ Lampe auf dem Schreibtisch ist neu.',
              options: ['Der', 'Die', 'Das'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.plural,
              question: 'Im Winter trage ich warme ___.',
              options: ['Stiefeln', 'Stiefels', 'Stiefel'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.nominative,
              question: '___ Rucksack ist sehr schwer.',
              options: ['Der', 'Den', 'Die'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusative,
              question: 'Ich schreibe heute ___ Brief an meine Oma.',
              options: ['ein', 'eine', 'einen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.accusative,
              question: 'In unserer Stadt gibt es ___ Markt.',
              options: ['einen', 'ein', 'einer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Kennst du meinen Kollegen? – Ja, ich kenne ___ gut.',
              options: ['er', 'ihn', 'ihm'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Die Blumen sind für ___, Mama!',
              options: ['du', 'dir', 'dich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.negation,
              question: 'Ich habe heute ___ genug Zeit für das Kino.',
              options: ['nicht', 'kein', 'keine'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.possessives,
              question: 'Das ist ___ Wohnung. Wir wohnen hier seit Mai.',
              options: ['unser', 'unsere', 'unseren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.separableVerbs,
              question: 'Wann musst du morgen ___? – Um sechs Uhr.',
              options: ['aufstehst', 'stehst auf', 'aufstehen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.modalVerbs1,
              question: '___ du Gitarre spielen? – Ja, ein bisschen.',
              options: ['Kannst', 'Kann', 'Könnt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Im Kurs ___ man pünktlich sein. Das ist die Regel.',
              options: ['müssen', 'muss', 'musst'],
              answer: 1,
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
              question: 'Fünfzehn plus fünfzehn ist …',
              options: ['dreizehn', 'fünfzig', 'dreißig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question:
                  'Ich verstehe Sie nicht. Können Sie bitte ___ sprechen?',
              options: ['laut', 'langsam', 'leise'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.imperative,
              question: 'Wo hält der Bus? – An der ___ dort drüben.',
              options: ['Bibliothek', 'Kreuzung', 'Haltestelle'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.perfectRegular,
              question: 'Der Müll ist voll. Kannst du ihn bitte ___?',
              options: ['wegbringen', 'weggebracht', 'bringst weg'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.perfectIrregular,
              question: 'Auf dem ___ haben die Kinder Kühe und Pferde gesehen.',
              options: ['Flughafen', 'Bauernhof', 'Bahnsteig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.perfectSein,
              question: 'Ich bin vom Fahrrad ___, aber ich bin nicht verletzt.',
              options: ['gestürzen', 'stürzen', 'gestürzt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.pastSeinHaben,
              question: 'Letztes Jahr ___ ich ein Praktikum in einer Bank.',
              options: ['hatte', 'hattest', 'hatten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.food,
              question: 'Mira isst kein Fleisch, also auch kein ___.',
              options: ['Gemüse', 'Rindfleisch', 'Obst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Der Zahnarzt untersucht einen ___.',
              options: ['Fuß', 'Arm', 'Zahn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.celebrations,
              question: 'Am ersten Januar feiern wir ___.',
              options: ['Neujahr', 'Ostern', 'Weihnachten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.hobbies,
              question:
                  'Ich gehe nur ___ ins Kino, vielleicht zweimal im Jahr.',
              options: ['oft', 'selten', 'immer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.work,
              question:
                  'Herr Roth arbeitet in einem Kleidergeschäft. Sein Beruf: '
                  '…',
              options: ['Verkäufer', 'Koch', 'Mechaniker'],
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
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Wohnung zu vermieten',
              body:
                  '2 Zimmer, Küche, Bad, 55 qm, 3. Stock, mit '
                  'Aufzug\nMiete: 620 € + 110 € Nebenkosten\nDie Wohnung '
                  'ist hell und ruhig, aber nicht möbliert. Haustiere sind '
                  'leider nicht erlaubt.\nSie möchten die Wohnung mieten? '
                  'Schreiben Sie eine E-Mail an Familie Brandt: '
                  'brandt@post-nord.de',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.housing,
              statement: 'Das Haus hat einen Aufzug.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.housing,
              statement: 'Jeden Monat bezahlt man 620 Euro und nicht mehr.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.nominative,
              statement: 'Die Wohnung ist dunkel und laut.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.negation,
              statement: 'In der Wohnung gibt es keine Möbel.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.possessives,
              statement:
                  'Die Wohnung gehört Familie Brandt. Das ist ihre Wohnung.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Restaurant „Zum Anker“ – Mittagskarte',
              body:
                  'Vorspeisen: Tomatensuppe 4,50 € · Salat mit Ei 5,00 '
                  '€\nHauptspeisen: Rindfleisch mit Kartoffeln 14,90 € · '
                  'Gemüsereis (vegetarisch, scharf) 9,80 € · Fisch mit '
                  'Salzkartoffeln 12,50 €\nGetränke: Wasser 2,20 € · Saft '
                  '3,10 € · Tee 2,50 €\nMittagsangebot von 12 bis 15 Uhr: '
                  'Suppe, Hauptspeise und ein Getränk für nur 15 €.\nKinder '
                  'bekommen die Hälfte und bezahlen die Hälfte.\nWir kochen '
                  'ohne Schweinefleisch. Salz und Pfeffer stehen auf dem '
                  'Tisch.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.restaurant,
              question:
                  'Sie essen kein Fleisch und mögen es scharf. Was '
                  'bestellen Sie?',
              options: [
                'Rindfleisch mit Kartoffeln',
                'Gemüsereis',
                'Fisch mit Salzkartoffeln',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.restaurant,
              question: 'Was kostet ein Saft?',
              options: ['2,20 €', '2,50 €', '3,10 €'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.food,
              question: 'Was gibt es zum Rindfleisch?',
              options: ['Kartoffeln', 'Reis', 'Salat mit Ei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.numbers,
              question:
                  'Sie bestellen um 13 Uhr Suppe, Fisch und Tee als '
                  'Mittagsangebot. Was bezahlen Sie?',
              options: ['19,50 €', '15 €', '12,50 €'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.questions,
              question:
                  'Welche Frage passt? „___ gibt es das Mittagsangebot?“ – '
                  '„Von 12 bis 15 Uhr.“',
              options: ['Wer', 'Wann', 'Woher'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht',
              body:
                  'Liebe Frau Kaya,\nleider muss ich meinen Termin am '
                  'Donnerstag um 10 Uhr absagen. Mein Sohn ist seit '
                  'vorgestern krank. Können wir einen neuen Termin machen? '
                  'Ich kann am Montag ab 14 Uhr oder am Dienstag am '
                  'Vormittag. Die Dauer ist ja nur eine halbe Stunde. Ich '
                  'rufe Sie morgen noch einmal an.\nViele Grüße\nPaul '
                  'Wegner',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.appointments,
              statement: 'Herr Wegner kommt am Donnerstag um 10 Uhr.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.appointments,
              statement: 'Herr Wegner möchte einen neuen Termin.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.time,
              statement: 'Der Termin dauert dreißig Minuten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.separableVerbs,
              statement: 'Herr Wegner ruft morgen wieder an.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.modalVerbs1,
              statement: 'Am Montag kann Herr Wegner nur am Vormittag.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Stadtbibliothek – bitte lesen!',
              body:
                  'Öffnungszeiten: Montag bis Freitag 9 bis 19 Uhr, Samstag '
                  '10 bis 14 Uhr.\nBitte schalten Sie Ihr Handy aus. Hier '
                  'müssen alle leise sein.\nEssen und Getränke sind nicht '
                  'erlaubt.\nBücher können Sie drei Wochen ausleihen. Für '
                  'jeden Tag danach zahlen Sie eine Gebühr von 50 '
                  'Cent.\nRucksäcke und Taschen legen Sie bitte in die '
                  'Schränke.\nDas WLAN-Passwort bekommen Sie an der '
                  'Information. Die App der Bibliothek können Sie kostenlos '
                  'herunterladen. Sie ist sehr praktisch.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.imperative,
              question: 'Was sollen Sie mit dem Handy machen?',
              options: [
                'es einschalten',
                'es ausschalten',
                'laut telefonieren',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Was müssen alle in der Bibliothek?',
              options: ['Kaffee trinken', 'Rucksäcke mitbringen', 'leise sein'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.articles,
              question:
                  '„___ App der Bibliothek ist kostenlos.“ Welcher Artikel '
                  'passt?',
              options: ['Die', 'Der', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.plural,
              question: 'Was legen Sie in die Schränke?',
              options: [
                'Bücher und Hefte',
                'Rucksäcke und Taschen',
                'Handys und Getränke',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.communication,
              question: 'Wo bekommen Sie das WLAN-Passwort?',
              options: ['an der Information', 'in der App', 'im Internet'],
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
                ListeningLine('Entschuldigung, haben Sie die Uhrzeit?'),
                ListeningLine(
                  'Es ist Viertel nach zwölf. Schon Mittag!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.time,
                question: 'Wie spät ist es?',
                options: ['12:15 Uhr', '11:45 Uhr', '12:45 Uhr'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und jetzt der Wetterbericht für morgen: Im Norden regnet '
                  'es, im Süden scheint die Sonne. Die Temperatur liegt bei '
                  'zwölf Grad.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.weather,
                question: 'Wie ist das Wetter morgen im Süden?',
                options: ['Regen', 'sonnig', 'Schnee'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ein Kilo Tomaten, bitte.'),
                ListeningLine('Gern. Das macht zwei Euro vierzig.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.shopping,
                question: 'Was kosten die Tomaten?',
                options: ['4,20 €', '2,14 €', '2,40 €'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung am Bahnsteig drei: Die U-Bahn nach Nordpark '
                  'fährt heute nicht direkt. Bitte steigen Sie am Rathaus '
                  'um.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.transport,
                question: 'Was müssen die Fahrgäste machen?',
                options: [
                  'am Rathaus umsteigen',
                  'am Rathaus aussteigen und zu Fuß gehen',
                  'auf die nächste U-Bahn warten',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was fehlt Ihnen?'),
                ListeningLine(
                  'Ich habe seit drei Tagen Schmerzen im Bauch.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.doctor,
                question: 'Seit wann hat die Frau Schmerzen?',
                options: [
                  'seit drei Wochen',
                  'seit drei Tagen',
                  'seit gestern',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nehmen Sie eine Tablette nach dem Essen, dreimal am Tag.',
                ),
                ListeningLine('Gut, danke, Herr Doktor.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.doctor,
                question: 'Wie oft nimmt die Frau eine Tablette?',
                options: ['einmal am Tag', 'zweimal am Tag', 'dreimal am Tag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich möchte ein Doppelzimmer für drei Nächte reservieren.',
                ),
                ListeningLine('Gern. Für wann?', voice: 1),
                ListeningLine('Vom ersten bis zum vierten August.'),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.travel,
                question: 'Wie lange bleibt der Gast im Hotel?',
                options: ['drei Nächte', 'vier Nächte', 'eine Woche'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was ist dein Hobby?'),
                ListeningLine(
                  'Ich gehe gern in Ausstellungen, und am Wochenende '
                  'fotografiere ich.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.hobbies,
                question: 'Was macht die Frau am Wochenende?',
                options: [
                  'Sie wandert.',
                  'Sie fotografiert.',
                  'Sie spielt Fußball.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hallo, hier ist Nina. Ist Tarek da?'),
                ListeningLine(
                  'Einen Moment, bitte … Nein, er ist leider nicht da. Ich '
                  'gebe ihm eine Nachricht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.communication,
                question: 'Was macht die zweite Person?',
                options: [
                  'Sie ruft Tarek sofort.',
                  'Sie ruft morgen zurück.',
                  'Sie gibt Tarek eine Nachricht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was sind Sie von Beruf?'),
                ListeningLine(
                  'Ich bin Krankenpfleger. Ich arbeite Vollzeit im '
                  'Krankenhaus.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.work,
                question: 'Wie arbeitet der Mann?',
                options: ['Vollzeit', 'Teilzeit', 'gar nicht'],
                answer: 0,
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
                ListeningLine('Kann ich Ihnen helfen?'),
                ListeningLine(
                  'Ja, ich suche eine Jacke in Größe 38.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.shopping,
                statement: 'Die Kundin sucht eine Hose.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute ist das Wetter schön, aber am Abend wird es kalt. '
                  'Nimm eine Jacke und einen Regenschirm mit!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.weather,
                statement: 'Am Abend ist es warm.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Information für alle Fahrgäste: Der Zug nach Hamburg '
                  'fährt heute von Gleis fünf, nicht von Gleis zwei.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.transport,
                statement: 'Der Zug nach Hamburg fährt von Gleis fünf.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Bruder ist groß und blond. Er macht viel Sport, und '
                  'sein Körper ist stark.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.body,
                statement: 'Der Bruder hat blonde Haare.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zu Omas Fest am Samstag singen wir alle ein Lied. Sie '
                  'wird achtzig!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.celebrations,
                statement: 'Oma wird achtzig Jahre alt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen beginnt unser Urlaub am Meer. Ich muss heute '
                  'Abend noch packen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.travel,
                statement: 'Die Person hat ihren Koffer schon gepackt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Musst du heute noch spülen?'),
                ListeningLine(
                  'Nein, ich habe schon gespült. Aber die Wäsche ist noch '
                  'nicht trocken.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Person muss heute nicht mehr spülen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Wochenende haben wir auf einem Bauernhof viel erlebt. '
                  'Für die Kinder war es ein Abenteuer!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Familie war am Wochenende in der Stadt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fliegen Sie gern?'),
                ListeningLine(
                  'Nein, nicht so gern. Aber letzten Sommer bin ich nach '
                  'Rom geflogen. Der Flughafen dort war sehr groß.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectSein,
                statement: 'Der Mann ist nach Rom geflogen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher war ich Lehrerin. Mein Ziel ist jetzt eine Stelle '
                  'in einem Hotel.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.pastSeinHaben,
                statement: 'Die Frau war früher Lehrerin.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

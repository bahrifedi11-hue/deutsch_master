import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam7 = LevelExam(
  id: 'a1-level-exam-7',
  levelCode: 'A1',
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
              lessonId: A1Lesson.presentRegular,
              question: 'Warum ___ ihr so laut? Was ist so lustig?',
              options: ['lachen', 'lacht', 'lache'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Mein Sohn ___ jeden Morgen zur Schule.',
              options: ['lauft', 'laufen', 'läuft'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Meine Schwester ___ nächstes Jahr Ärztin.',
              options: ['wird', 'wirst', 'werden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Trinkst du lieber Tee ___ Kaffee?',
              options: ['aber', 'oder', 'denn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Bild an der Wand ist von meiner Tochter.',
              options: ['Der', 'Die', 'Das'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Radio in der Küche ist sehr alt.',
              options: ['Das', 'Die', 'Der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Im Winter tragen alle warme ___.',
              options: ['Mantels', 'Mäntel', 'Mantel'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: '___ Mantel ist mir leider zu groß.',
              options: ['Den', 'Die', 'Der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Bitte geben Sie ___ Formular am Schalter ab.',
              options: ['das', 'den', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question:
                  'Wir feiern im Juni unsere Hochzeit. Kommst du? Wir '
                  'brauchen ___!',
              options: ['dir', 'du', 'dich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Ich habe heute ___ Zeit. Ich muss arbeiten.',
              options: ['keine', 'nicht', 'kein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Wie alt ist ___ Tochter, Herr Ali?',
              options: ['Ihr', 'Ihre', 'Ihren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Kinder, ___ bitte euer Zimmer auf!',
              options: ['aufräumt', 'räumen', 'räumt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Meine Oma ___ sehr gut nähen.',
              options: ['kann', 'können', 'kannst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Im Bahnhof ___ Sie nicht rauchen.',
              options: ['darf', 'dürfen', 'darfst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: 'Der Kurs ___ zwei Stunden.',
              options: ['dauern', 'dauerst', 'dauert'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.appointments,
              question: 'Wir treffen uns am ___ März.',
              options: ['dritten', 'dritte', 'drei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.transport,
              question: 'Der Zug ___ um 9:15 Uhr ab.',
              options: ['abfährt', 'fährt', 'fahrt'],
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
              question: 'Achtzig plus zehn ist …',
              options: ['neunzehn', 'achtzehn', 'neunzig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Was ___ „Moschee“ auf Arabisch?',
              options: ['buchstabiert', 'bedeutet', 'schreibt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Es regnet den ganzen Tag. Meine Schuhe sind ganz …',
              options: ['sonnig', 'trocken', 'nass'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Mir ist kalt. Ich esse eine heiße …',
              options: ['Suppe', 'Obst', 'Salat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Die ___ bringt uns die Speisekarte.',
              options: ['Kundin', 'Kellnerin', 'Köchin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Für den Kuchen brauche ich 200 ___ Zucker.',
              options: ['Liter', 'Stück', 'Gramm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Die Wohnung ist nicht groß: nur 60 …',
              options: ['Quadratmeter', 'Zimmer', 'Stockwerke'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question: 'Er repariert Autos. Er ist …',
              options: ['Ingenieur', 'Mechaniker', 'Kellner'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question:
                  'Ich bin beim Fußball gefallen. Jetzt tut mir das ___ '
                  'weh.',
              options: ['Hand', 'Schulter', 'Knie'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question:
                  'Ich bin krank und kann nicht arbeiten. Der Chef braucht '
                  'eine …',
              options: ['Krankmeldung', 'Versicherungskarte', 'Sprechstunde'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.communication,
              question: 'Das Foto ist nicht schön. Ich ___ es.',
              options: ['speichere', 'lösche', 'drucke'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.celebrations,
              question: 'Im Frühling suchen die Kinder an ___ bunte Eier.',
              options: ['Ostern', 'Weihnachten', 'Silvester'],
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
              heading: 'Kino Lichtspiel – Programm am Wochenende',
              body:
                  'Freitag 20:00 Uhr: „Die Grenze“ (Drama, 2 '
                  'Stunden)\nSamstag 15:00 Uhr: „Tiere im Wald“ (für Kinder '
                  'ab 6 Jahren)\nSamstag 21:00 Uhr: „Der dritte Plan“ '
                  '(Krimi): Können Sie raten, wer der Dieb ist? Die Lösung '
                  'kommt erst am Ende.\nSonntag geschlossen\nPreise: '
                  'Erwachsene 9 €, Kinder 5 €. Am Freitag zahlen Studenten '
                  'nur die Hälfte.\nRauchen ist im Kino nicht erlaubt, nur '
                  'draußen vor dem Ausgang.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.hobbies,
              statement: 'Am Samstagnachmittag gibt es einen Film für Kinder.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.modalVerbs2,
              statement: 'Am Sonntag ist das Kino geschlossen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.numbers,
              statement: 'Ein Student zahlt am Freitag 4,50 €.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.time,
              statement: 'Der Film „Die Grenze“ dauert neunzig Minuten.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.negation,
              statement: 'Im Kino darf man rauchen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Schöne 2-Zimmer-Wohnung im Zentrum',
              body:
                  '65 Quadratmeter, 4. Stock, Balkon nach Süden – sehr '
                  'sonnig!\nKüche mit Herd und Kühlschrank, Bad mit '
                  'Fenster\nMiete: 690 € plus Nebenkosten 140 €\nKeine '
                  'Haustiere. Nichtraucher bevorzugt.\nBesichtigung: '
                  'Samstag, 11 Uhr. Rufen Sie uns an: 0157 663 81 (ab 17 '
                  'Uhr)',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.housing,
              question: 'Wie groß ist die Wohnung?',
              options: [
                '56 Quadratmeter',
                '65 Quadratmeter',
                '140 Quadratmeter',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.shopping,
              question: 'Was ist der Preis im Monat mit Nebenkosten?',
              options: ['690 €', '760 €', '830 €'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.weather,
              question: 'Wie ist der Balkon?',
              options: ['sonnig', 'klein', 'nass'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.appointments,
              question: 'Wann kann man die Wohnung ansehen?',
              options: [
                'am Sonntag um 11 Uhr',
                'am Samstag um 11 Uhr',
                'jeden Tag ab 17 Uhr',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.communication,
              question: 'Wann können Sie anrufen?',
              options: ['bis 17 Uhr', 'ab 17 Uhr', 'nur am Samstag'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Brief',
              body:
                  'Lieber Ben,\ndu fragst nach meiner Vergangenheit für '
                  'dein Schulprojekt. Also: Ich bin 1950 in einem kleinen '
                  'Dorf geboren. Wir hatten keinen Fernseher, nur ein '
                  'Radio. Nach der Schule war ich drei Jahre in einer '
                  'Ausbildung. Meinen Abschluss hatte ich mit 18. Danach '
                  'habe ich zwanzig Jahre in einer Autofabrik gearbeitet. '
                  'Mit 30 konnte ich einmal einen Jungen aus dem Fluss '
                  'retten – das ist meine wichtigste Geschichte!\nDein Opa',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.perfectSein,
              statement: 'Opa ist in einer großen Stadt geboren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Opas Familie hatte einen Fernseher.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Opa hatte mit 18 seinen Abschluss.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.perfectSein,
              statement: 'Opa hat einmal einen Jungen gerettet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.work,
              statement:
                  'Opa hat zwanzig Jahre in einer Autofabrik gearbeitet.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Pension Alpenblick – Informationen',
              body:
                  'Einzelzimmer: 55 € pro Nacht\nDoppelzimmer: 85 € pro '
                  'Nacht\nDas Frühstück ist inklusive.\nVon hier sind es '
                  'nur 10 Kilometer bis zur Grenze nach '
                  'Österreich.\nAusflüge: Wanderung zum Wasserfall (3 '
                  'Stunden), Fahrt mit dem Schiff auf dem See.\nBitte '
                  'bereiten Sie Ihre Fahrt gut vor: Im Winter brauchen Sie '
                  'Winterreifen.\nVerlassen Sie das Zimmer bitte am letzten '
                  'Tag bis 10 Uhr.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.travel,
              question:
                  'Sie reisen allein. Was kostet ein Zimmer für zwei '
                  'Nächte?',
              options: ['85 €', '110 €', '170 €'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.travel,
              question: 'Was ist im Preis?',
              options: [
                'das Abendessen',
                'die Fahrt mit dem Schiff',
                'das Frühstück',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.separableVerbs,
              question: 'Was sollen Sie im Winter gut vorbereiten?',
              options: ['die Fahrt', 'das Frühstück', 'die Wanderung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.perfectIrregular,
              question: 'Wie lange dauert die Wanderung zum Wasserfall?',
              options: ['zehn Stunden', 'drei Stunden', 'eine Stunde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.imperative,
              question:
                  'Bis wann sollen Sie am letzten Tag das Zimmer verlassen?',
              options: ['bis 10 Uhr', 'bis 12 Uhr', 'bis 11 Uhr'],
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
                ListeningLine('Wann fährt der Bus nach Kleinfeld ab?'),
                ListeningLine(
                  'Genau um 14:10 Uhr, von Haltestelle B.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.transport,
                question: 'Wann fährt der Bus ab?',
                options: ['14:10 Uhr', '14:00 Uhr', '10:14 Uhr'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, mein Teller ist schmutzig.'),
                ListeningLine(
                  'Oh, das tut mir leid. Ich bringe sofort einen neuen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.restaurant,
                question: 'Was ist das Problem?',
                options: [
                  'Das Essen ist kalt.',
                  'Der Teller ist schmutzig.',
                  'Die Suppe ist zu salzig.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was nimmst du mit auf den Ausflug?'),
                ListeningLine(
                  'Viel Obst: Äpfel, Bananen und Trauben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.food,
                question: 'Was nimmt die Person mit?',
                options: ['Brot', 'Getränke', 'Obst'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe Schnupfen und Halsschmerzen.'),
                ListeningLine(
                  'Trinken Sie viel Tee und bleiben Sie zwei Tage zu Hause.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.doctor,
                question: 'Wie lange soll die Frau zu Hause bleiben?',
                options: ['zwei Tage', 'eine Woche', 'drei Tage'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gehen wir heute Abend ins Kino?'),
                ListeningLine(
                  'Nein, lieber spazieren gehen. Das Wetter ist so schön.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.hobbies,
                question: 'Was möchte die zweite Person machen?',
                options: [
                  'ins Kino gehen',
                  'spazieren gehen',
                  'zu Hause bleiben',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Überqueren Sie die große Straße an der Ampel. Dann sehen '
                  'Sie die Moschee rechts.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.imperative,
                question: 'Wo sieht man die Moschee?',
                options: ['links', 'geradeaus', 'rechts'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Herzlichen Glückwunsch zum Abschluss!'),
                ListeningLine(
                  'Danke! Am Samstag feiern wir mit der ganzen Familie.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.celebrations,
                question: 'Wann ist die Feier?',
                options: ['am Samstag', 'am Sonntag', 'am Freitag'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich möchte diese Postkarte nach Ägypten schicken.',
                ),
                ListeningLine('Das kostet einen Euro zehn.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.accusative,
                question: 'Was kostet die Postkarte nach Ägypten?',
                options: ['1,00 €', '1,10 €', '10 €'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was bedeutet das Wort „gemütlich“?'),
                ListeningLine('Schau doch ins Wörterbuch!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.questions,
                question: 'Was soll die Person machen?',
                options: [
                  'den Lehrer fragen',
                  'im Internet suchen',
                  'im Wörterbuch nachschauen',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kannst du mir helfen? Ich muss morgen ein Kleid nähen.',
                ),
                ListeningLine('Klar, ich nähe ziemlich gut.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Wie gut näht die zweite Person?',
                options: ['ziemlich gut', 'gar nicht', 'ein bisschen'],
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
                ListeningLine(
                  'Kannst du bitte Brot holen? Der Bäcker ist gleich um die '
                  'Ecke.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.presentRegular,
                statement: 'Der Bäcker ist weit weg.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich komme gleich. Ich muss nur noch schnell die Schuhe '
                  'anziehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person kommt in einer Stunde.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich trage seit einem Jahr eine Brille. Jetzt sehe ich '
                  'alles genau.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.plural,
                statement: 'Die Person sieht mit der Brille gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Das Sofa ist alt, aber sehr bequem.')],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.nominative,
                statement: 'Das Sofa ist neu.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Beziehung mit Tom ist super. Er versteht mich '
                  'immer.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.accusativePronouns,
                statement: 'Tom versteht die Person gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Formular steht: Geschlecht – weiblich, Alter – 27.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.possessives,
                statement: 'Die Person ist eine Frau.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Bein tut so weh. Ich kann heute nicht laufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.body,
                statement: 'Die Person kann heute gut laufen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe heute alles erledigt: eingekauft, gekocht und '
                  'das Bad geputzt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Person hat heute eingekauft.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Küche ist keine Ordnung. Ich habe heute noch '
                  'nicht aufgeräumt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Die Küche ist ordentlich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vorher haben wir im Park ein Tier gesehen. Es war ein '
                  'kleiner Fuchs.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Kinder haben einen Hund gesehen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

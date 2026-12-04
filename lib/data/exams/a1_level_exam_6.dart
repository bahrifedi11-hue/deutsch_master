import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam6 = LevelExam(
  id: 'a1-level-exam-6',
  levelCode: 'A1',
  number: 6,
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
              question: 'Wir ___ im Sommer nach Spanien.',
              options: ['reisen', 'reist', 'reise'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Mein Bruder ___ heute die Wäsche.',
              options: ['wascht', 'wäscht', 'waschen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: '___ du, wo der Bahnhof ist?',
              options: ['Wisst', 'Wissen', 'Weißt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question:
                  'Ich möchte gern kommen, ___ ich habe leider keine Zeit.',
              options: ['aber', 'und', 'oder'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Teppich im Flur ist sehr alt.',
              options: ['Die', 'Der', 'Das'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Fernseher im Wohnzimmer ist kaputt.',
              options: ['Das', 'Die', 'Der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Es ist kalt. Wo sind meine ___?',
              options: ['Handschuhe', 'Handschuh', 'Handschuhs'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: 'Wie ist ___ neue Wohnung? – Klein, aber schön.',
              options: ['der', 'die', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Entschuldigung, ich suche ___ Briefkasten.',
              options: ['ein', 'eine', 'einen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question:
                  'Meine Partnerin kommt heute. Ich hole ___ vom Bahnhof '
                  'ab.',
              options: ['sie', 'ihr', 'ihre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Danke, ich habe ___ verstanden.',
              options: ['kein', 'alles', 'keine'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Mein Bruder und ___ Frau wohnen in Bern.',
              options: ['sein', 'seinen', 'seine'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Wir ___ jeden Samstag im Supermarkt ein.',
              options: ['kaufen', 'einkaufen', 'kauft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Ich ___ ein bisschen reiten, aber nicht gut.',
              options: ['kannst', 'kann', 'könnt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Bei der Behörde ___ Sie zuerst eine Nummer ziehen.',
              options: ['muss', 'musst', 'müssen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: 'Es ist 14:45 Uhr. Das ist Viertel ___ drei.',
              options: ['vor', 'nach', 'halb'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.imperative,
              question: '___ Sie an der Kirche links ab!',
              options: ['Abbiegen', 'Biegen', 'Biegt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.transport,
              question: 'Am Hauptbahnhof ___ Sie in die U2 um.',
              options: ['umsteigen', 'steigt', 'steigen'],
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
              question: 'Vierzig plus vierzig ist …',
              options: ['achtzig', 'achtzehn', 'vierundvierzig'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Wie schreibt man Ihren Namen? Können Sie ihn bitte …?',
              options: ['übersetzen', 'ergänzen', 'buchstabieren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question:
                  'Heute ist es nicht kalt, aber auch nicht warm. Es ist …',
              options: ['kühl', 'heiß', 'nass'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Zum Mittagessen esse ich gern einen grünen …',
              options: ['Ei', 'Salat', 'Suppe'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Im Restaurant bringt uns der ___ das Essen.',
              options: ['Kunde', 'Gast', 'Kellner'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Diese Woche sind Äpfel im …: Ein Kilo kostet nur 1 €.',
              options: ['Angebot', 'Stück', 'Laden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Die Miete ist 500 €, plus 120 € …',
              options: ['Flur', 'Nebenkosten', 'Balkon'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question: 'Mein Bruder schneidet Haare. Er ist …',
              options: ['Mechaniker', 'Koch', 'Friseur'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Eine Hand hat fünf …',
              options: ['Finger', 'Zähne', 'Füße'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question: 'Ich huste die ganze Nacht. Ich habe …',
              options: ['Fieber', 'Husten', 'Schnupfen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.celebrations,
              question: 'Am 24. und 25. Dezember feiern viele Menschen …',
              options: ['Ostern', 'Silvester', 'Weihnachten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.perfectIrregular,
              question:
                  'Mit den Kindern waren wir im ___ und haben Löwen '
                  'gesehen.',
              options: ['Wald', 'Zoo', 'Bauernhof'],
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
              heading: 'Anmeldung – Einwohnermeldeamt',
              body:
                  'Familienname: Haddad\nVorname: Omar\nGeschlecht: '
                  'männlich\nGeburtsdatum: 03.02.1995\nGeburtsort: '
                  'Damaskus\nStaatsangehörigkeit: syrisch\nVisum: gültig '
                  'bis Mai 2028\nNeue Adresse: Rosenweg 4, 2. '
                  'Stock\nEinzug: 15. März\nWichtig: Bitte melden Sie sich '
                  'in den ersten zwei Wochen nach dem Einzug bei der '
                  'Behörde an. Bitte das Formular vollständig ausfüllen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.possessives,
              statement: 'Omars Geburtsort ist Damaskus.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.housing,
              statement: 'Omar wohnt im Erdgeschoss.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.modalVerbs2,
              statement:
                  'Omar muss sich in den zwei Wochen nach dem Einzug '
                  'anmelden.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.appointments,
              statement: 'Omar zieht im April ein.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.numbers,
              statement: 'Omar ist im Jahr 1995 geboren.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Volkshochschule Kleinfeld – Kurse im Herbst',
              body:
                  'Angeln am Fluss: samstags 7 bis 11 Uhr, 40 €\nMusik für '
                  'Anfänger (Gitarre): dienstags 18 Uhr, 60 €\nKochen aus '
                  'aller Welt: donnerstags 17:30 Uhr, 75 € inklusive '
                  'Essen\nComputer für Senioren: mittwochs 10 Uhr, 50 €. '
                  'Bitte bringen Sie Ihren Laptop oder Ihr Tablet mit.\nIn '
                  'den Ferien gibt es keine Kurse.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.hobbies,
              question: 'Wann ist der Kurs „Angeln am Fluss“?',
              options: [
                'am Samstagmorgen',
                'am Dienstagabend',
                'am Mittwochvormittag',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.hobbies,
              question: 'Welcher Kurs kostet am meisten?',
              options: [
                'Musik für Anfänger',
                'Kochen aus aller Welt',
                'Angeln am Fluss',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.communication,
              question: 'Was müssen Sie zum Computerkurs mitbringen?',
              options: ['ein Handy', 'ein Heft', 'einen Laptop'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.appointments,
              question: 'Wann gibt es keine Kurse?',
              options: ['in den Ferien', 'am Wochenende', 'im Herbst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.food,
              question: 'Was stimmt für den Kochkurs?',
              options: [
                'Das Essen kostet extra.',
                'Es gibt kein Essen.',
                'Das Essen ist im Preis.',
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
              heading: 'E-Mail',
              body:
                  'Liebe Hanna,\nseit einer Woche sind wir im Ausland, in '
                  'Portugal! Wir haben ein Doppelzimmer mit Blick aufs Meer '
                  'und bleiben bis Mitte Juli. Am Samstag danach wollen wir '
                  'zurückkommen. Leider ist am Montag ein Dieb in unser '
                  'Auto eingestiegen und hat die Kamera mitgenommen. Wir '
                  'sind sofort zur Polizei gegangen. Jetzt geht es uns '
                  'wieder gut. Hast du unsere Katze gefüttert? Danke dafür! '
                  'Kannst du sie auch am Wochenende füttern?\nLiebe '
                  'Grüße\nDeine Mira',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.travel,
              statement: 'Mira macht Urlaub im Ausland.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.travel,
              statement: 'Mira schläft in einem Einzelzimmer.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.perfectSein,
              statement: 'Mira ist nicht zur Polizei gegangen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.perfectRegular,
              statement: 'Mira fragt, ob Hanna die Katze gefüttert hat.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.accusative,
              statement: 'Der Dieb hat die Kamera mitgenommen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Neu im Team: Paul Krämer',
              body:
                  'Paul ist 34 Jahre alt und arbeitet seit Juli als '
                  'Mechaniker in unserer Werkstatt. Damals, nach dem '
                  'Studium, hatte er keine Lust auf Büroarbeit. Er wollte '
                  'lieber mit den Händen arbeiten. Paul ist verheiratet, '
                  'seine Partnerin ist Friseurin. Sein Tagesablauf ist '
                  'immer gleich, und im Alltag fährt er mit dem Fahrrad zur '
                  'Arbeit. In seiner Freizeit repariert er alte Motorräder. '
                  'Zum Mittagessen trinkt er immer eine Tasse Tee – nie '
                  'Kaffee!',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.work,
              question: 'Was ist Paul von Beruf?',
              options: ['Friseur', 'Ingenieur', 'Mechaniker'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.pastSeinHaben,
              question: 'Was wollte Paul nach dem Studium nicht?',
              options: [
                'im Büro arbeiten',
                'mit den Händen arbeiten',
                'Motorräder reparieren',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.time,
              question: 'Seit wann arbeitet Paul in der Werkstatt?',
              options: ['seit zwei Jahren', 'seit Juli', 'seit dem Studium'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.restaurant,
              question: 'Was trinkt Paul zum Mittagessen?',
              options: ['Kaffee', 'Wasser', 'Tee'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.perfectRegular,
              question: 'Was macht Paul in seiner Freizeit?',
              options: [
                'Er fährt Motorrad.',
                'Er repariert Motorräder.',
                'Er verkauft Motorräder.',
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
                ListeningLine('Ist das ein Notfall?'),
                ListeningLine('Nein, ich habe nur starken Husten.', voice: 1),
                ListeningLine('Dann kommen Sie bitte morgen um neun.'),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.doctor,
                question: 'Wann soll der Mann kommen?',
                options: ['heute um neun', 'sofort', 'morgen um neun'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie komme ich zur Kirche?'),
                ListeningLine(
                  'Biegen Sie an der zweiten Straße rechts ab. Die Kirche '
                  'ist dann links.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.imperative,
                question: 'Wo biegt man ab?',
                options: [
                  'an der zweiten Straße rechts',
                  'an der ersten Straße rechts',
                  'an der zweiten Straße links',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist das Schiff nach Helgoland pünktlich?'),
                ListeningLine(
                  'Nein, es hat zwanzig Minuten Verspätung.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.transport,
                question: 'Wie viel Verspätung hat das Schiff?',
                options: ['zehn Minuten', 'zwanzig Minuten', 'zwei Stunden'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ein Stück Käsekuchen, bitte.'),
                ListeningLine('Gern. Das macht zwei Euro neunzig.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.shopping,
                question: 'Was kostet der Kuchen?',
                options: ['2,19 €', '9,20 €', '2,90 €'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir gratulieren dir zum Geburtstag! Wie alt bist du '
                  'jetzt?',
                ),
                ListeningLine('Einundzwanzig!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.celebrations,
                question: 'Wie alt ist die Person?',
                options: ['21', '12', '31'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Handy ist fast leer. Kann ich es hier laden?',
                ),
                ListeningLine(
                  'Natürlich, eine Sekunde. Dort ist eine Steckdose.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.communication,
                question: 'Was möchte die Person machen?',
                options: ['telefonieren', 'das Handy laden', 'ein Foto machen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo warst du damals während des Studiums?'),
                ListeningLine(
                  'In Dresden. Ich hatte dort ein kleines Zimmer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.pastSeinHaben,
                question: 'Wo hat die Person studiert?',
                options: ['in Berlin', 'in München', 'in Dresden'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du reiten?'),
                ListeningLine(
                  'Ja, ein bisschen. Mein Onkel hat ein Pferd.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Wie gut kann die Frau reiten?',
                options: ['ein bisschen', 'sehr gut', 'gar nicht'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute ist es windig und kühl, nur zehn Grad. Morgen wird '
                  'es wärmer.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.weather,
                question: 'Wie viel Grad sind es heute?',
                options: ['zwanzig', 'zehn', 'zwei'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was steht an der Tafel?'),
                ListeningLine(
                  'Das ist die Hausaufgabe für Montag: Seite dreißig, Übung '
                  'zwei.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.questions,
                question: 'Welche Übung ist die Hausaufgabe?',
                options: ['Übung 3', 'Übung 2', 'Übung 30'],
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
                  'Ich putze jeden Samstag die Wohnung. Am Sonntag mache '
                  'ich nichts.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Person putzt am Sonntag.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich komme sofort, aber zuerst muss ich noch '
                  'telefonieren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person telefoniert zuerst.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wo ist meine Jacke? Ich habe drei Jacken, aber ich finde '
                  'keine!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.plural,
                statement: 'Die Person findet ihre Jacke nicht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Fernseher ist kaputt. Wir müssen einen neuen '
                  'kaufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.nominative,
                statement: 'Der Fernseher funktioniert gut.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen bekommen wir Besuch. Meine Eltern besuchen uns '
                  'für eine Woche.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.accusativePronouns,
                statement: 'Die Eltern bleiben eine Woche.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Viel Glück bei der Prüfung morgen! Keine Sorge, du '
                  'schaffst das!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.negation,
                statement: 'Die Prüfung ist morgen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir gehen um acht Uhr los. Sei bitte pünktlich!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.separableVerbs,
                statement: 'Die Person will um neun Uhr losgehen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe mir in die Hand geschnitten. Jetzt tut der '
                  'Finger weh.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.body,
                statement: 'Der Person tut der Fuß weh.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Neulich habe ich im Zoo einen Elefanten gesehen. Er war '
                  'riesig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Person war neulich im Zoo.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Dieb ist schnell weggelaufen, aber die Polizei hat '
                  'ihn gefunden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectSein,
                statement: 'Die Polizei hat den Dieb gefunden.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

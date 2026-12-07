import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 1 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam = LevelExam(
  id: 'a2-level-exam',
  levelCode: 'A2',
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
              lessonId: A2Lesson.dativeArticles,
              question: 'Kannst du ___ Opa dein Handy leihen?',
              options: ['dem', 'den', 'der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Die Krawatte ist so altmodisch. Sie gefällt ___ nicht.',
              options: ['mich', 'mir', 'ich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Vielen Dank für den Gefallen! Ich danke ___ sehr.',
              options: ['du', 'dich', 'dir'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Ich fahre ___ dem Bus zum Einkaufszentrum.',
              options: ['mit', 'für', 'ohne'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Nach dem Spiel läuft jeder Spieler noch ___ den Wald.',
              options: ['aus', 'durch', 'mit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Der Laptop steht auf ___ Schreibtisch.',
              options: ['den', 'der', 'dem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question: 'Ihr könnt euch auf ___ Sofa setzen.',
              options: ['das', 'dem', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Der Kurs an der Volkshochschule beginnt ___ September.',
              options: ['am', 'im', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question: 'Hast du die Akte schon ___?',
              options: ['bearbeitet', 'gebearbeitet', 'bearbeiten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Wer hat den Kuchen zur Party ___?',
              options: ['gebringt', 'bringen', 'gebracht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'Mit vier Jahren ___ ich nicht allein in den Kindergarten '
                  'gehen.',
              options: ['durfte', 'darf', 'dürfen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'Auf dem Dorf ist es ruhiger ___ hier. Hier ist es zu laut.',
              options: ['wie', 'als', 'so'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Im Norden ist es im Januar am ___.',
              options: ['kaltesten', 'kälteste', 'kältesten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question: 'Die ___ Frau mit der schlanken Figur ist meine Tante.',
              options: ['blonde', 'blonden', 'blonder'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question:
                  'Er ist ein bisschen schüchtern, aber er hat einen sehr '
                  '___ Charakter.',
              options: ['netter', 'netten', 'nettes'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Kleinanzeige: Verkaufe ___ Fahrrad, Quittung vorhanden.',
              options: ['gebrauchte', 'gebrauchten', 'gebrauchtes'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Nach dem Sport muss man sich waschen. Ich dusche ___ immer '
                  'sofort.',
              options: ['mich', 'mir', 'sich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question:
                  'Der Mietvertrag, ___ du mir geschickt hast, ist nicht '
                  'unterschrieben.',
              options: ['der', 'den', 'dem'],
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
              lessonId: A2Lesson.dass,
              question: 'Kartoffelschalen gehören in den …',
              options: ['Biomüll', 'Plastik', 'Altpapier'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Unser Geld ist knapp. Für das neue Auto brauchen wir einen …',
              options: ['Schein', 'Kredit', 'Betrag'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question: 'Ihr ___ für alle Fragen zum Vertrag ist Herr Wolf.',
              options: ['Hinweis', 'Kundenservice', 'Ansprechpartner'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question:
                  'Sie hilft jeden Mittwoch den Senioren im Heim, ohne Geld. '
                  'Das ist ihr …',
              options: ['Ehrenamt', 'Interesse', 'Mitglied'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Rauchen ist sehr schlecht für die …',
              options: ['Ernährung', 'Gesundheit', 'Kalorie'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Die Wunde ist nur klein. Ein ___ reicht.',
              options: ['Gips', 'Röntgenbild', 'Pflaster'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Sie arbeitet schon seit zehn Jahren als Köchin. Sie hat '
                  'viel …',
              options: ['Berufserfahrung', 'Probezeit', 'Schicht'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Wer ist im Team für das neue Projekt …?',
              options: ['erfolgreich', 'verantwortlich', 'pünktlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question:
                  'Das Reisebüro sagt: Im Hotel bekommen wir Frühstück, Mittagessen und '
                  'Abendessen. Wir haben …',
              options: ['Halbpension', 'Saison', 'Vollpension'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question:
                  'Das Fenster ist ___. Es kommt immer kalte Luft herein.',
              options: ['undicht', 'verstopft', 'gebrochen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: '___ Sie mir bitte das Formular erklären?',
              options: ['Konnten', 'Könnten', 'Könntest'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question:
                  'Erst die Hochzeit, dann die Geburt des Babys! Nach der ___ '
                  'in der Kirche essen alle Gäste zusammen.',
              options: ['Rede', 'Verlobung', 'Zeremonie'],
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
              heading: '3-Zimmer-Wohnung in Lindenau',
              body:
                  'Schöne Wohnung in einem Neubau, ganz oben im 4. Stock, mit '
                  'Aufzug. Fläche: 78 m², Bad mit Dusche, Balkon nach Süden. '
                  'Die Gegend ist ländlich und ruhig, aber der Bus fährt alle '
                  '15 Minuten in die Stadt. Kaltmiete 690 €, die Wohnung ist '
                  'also 40 € günstiger als die Wohnung im Erdgeschoss. Am '
                  'meisten gefällt den Mietern der große Balkon. Bitte '
                  'beachten Sie die Hausordnung: Laute Musik nach 22 Uhr stört '
                  'die Nachbarn. Die Kündigung ist mit drei Monaten Frist '
                  'möglich.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung ist in einem alten Haus.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement:
                  'Die Wohnung im Erdgeschoss ist teurer als diese Wohnung.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Den Mietern gefällt das Bad am besten.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Die Wohnung liegt im vierten Stock.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Nach 22 Uhr darf man laut Musik hören.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Hotel Seeblick sucht Mitarbeiter (m/w/d)',
              body:
                  'Wir suchen ab 1. März eine Rezeptionistin oder einen '
                  'Rezeptionisten. Sie sind freundlich, flexibel und fit, und '
                  'Sie haben eine offene Persönlichkeit. Sie sprechen Deutsch '
                  'und Englisch. Wir bieten einen sicheren Arbeitsplatz in '
                  'einem jungen Team. Überstunden bezahlen wir extra. Jeden '
                  'Montag gibt es eine kurze Besprechung mit dem Chef. Ihre '
                  'Deutschkenntnisse sind noch nicht so gut? Kein Problem: '
                  'Ein Halbjahr lang bekommen Sie zweimal pro Woche '
                  'Unterricht bei uns im Hotel. Das Team würde sich über Ihre '
                  'Bewerbung freuen! Unser Erfolg sind zufriedene Gäste.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was sucht das Hotel?',
              options: [
                'einen Koch',
                'eine Person für die Rezeption',
                'einen Fahrer',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Was passiert jeden Montag?',
              options: [
                'Es gibt eine Besprechung.',
                'Die Mitarbeiter haben frei.',
                'Es gibt Unterricht.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für eine Person sucht das Hotel?',
              options: [
                'eine schüchterne Person',
                'eine ernste Person',
                'eine offene Person',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wie lange gibt es Deutschunterricht?',
              options: ['ein Jahr', 'sechs Monate', 'zwei Wochen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Was bekommen die Mitarbeiter für Überstunden?',
              options: ['extra Geld', 'nichts', 'einen freien Tag'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Ihre Bestellung bei Wohnwelt24',
              body:
                  'Liebe Frau Demir,\nvielen Dank für Ihre Bestellung. Wir '
                  'haben sie heute bearbeitet und abgeschickt. Wir freuen uns, '
                  'dass Sie bei uns bestellt haben. Unsere Pakete sind ohne '
                  'Plastik verpackt. Wenn Ihnen die Lampe nicht gefällt, '
                  'können Sie sie innerhalb von 30 Tagen kostenlos '
                  'zurückschicken. Bitte schreiben Sie Ihre Bestellnummer '
                  'deutlich auf das Paket. Sie möchten wissen, ob die Lampe '
                  'auch in Blau zu haben ist? Rufen Sie unseren '
                  'Kundenservice an.\nIhr Team von Wohnwelt24',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Das Paket ist schon abgeschickt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Im Paket ist viel Plastik.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Frau Demir muss für das Zurückschicken bezahlen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement:
                  'Frau Demir kann die Lampe zurückschicken, wenn sie ihr '
                  'nicht gefällt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement:
                  'Der Kundenservice sagt, ob es die Lampe auch in Blau gibt.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Mein neues Leben in Deutschland',
              body:
                  'Vor sechs Jahren bin ich aus Syrien nach Deutschland '
                  'gekommen. Am Anfang war alles schwierig: Ich hatte '
                  'Heimweh, und es gab keinen Deutschkurs in meinem Dorf. '
                  'Jedes Mal, wenn ich mit meiner Mutter telefoniert habe, '
                  'war ich traurig. Heute geht es mir gut. Im Ramadan '
                  'besuchen mich deutsche Freunde, und wir essen zusammen. '
                  'Ich erkläre ihnen jeden Brauch, und sie bringen immer '
                  'Süßigkeiten mit. Mein Vorsatz für das nächste Jahr: Ich '
                  'werde ein kleines Café gründen. Das wird eine große '
                  'Herausforderung! Wie wird mein Leben in zehn Jahren '
                  'aussehen? Das weiß ich nicht, aber ich bin optimistisch, '
                  'weil ich viel gelernt habe.\nRania, 34',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Was gab es in Ranias Dorf am Anfang nicht?',
              options: ['einen Arzt', 'einen Deutschkurs', 'einen Bus'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie hat sich Rania am Anfang gefühlt?',
              options: [
                'Sie hatte Heimweh.',
                'Sie war sehr zufrieden.',
                'Sie war stolz.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was bringen die Freunde im Ramadan mit?',
              options: ['Blumen', 'Bücher', 'Süßigkeiten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was wird Rania nächstes Jahr machen?',
              options: [
                'ein Café gründen',
                'nach Syrien zurückgehen',
                'einen Kurs besuchen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Warum ist Rania optimistisch?',
              options: [
                'weil sie viel Geld hat',
                'weil sie viel gelernt hat',
                'weil ihre Mutter kommt',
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
                ListeningLine(
                  'Achtung, bitte! Der Flug nach Tunis startet heute nicht '
                  'von Gate 12, sondern von Gate 20.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Von welchem Gate startet der Flug nach Tunis?',
                options: ['Gate 12', 'Gate 2', 'Gate 20'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist mein Koffer schon da?'),
                ListeningLine(
                  'Nein, er ist leider verloren. Bitte gehen Sie zum '
                  'Schalter neben dem Zoll.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Wohin soll der Mann gehen?',
                options: [
                  'zum Schalter neben dem Zoll',
                  'zum Gate',
                  'zum Taxi',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zug nach Köln fällt heute aus. Trotzdem können Sie '
                  'heute noch fahren: Um 14 Uhr fährt ein Bus als Ersatz.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Wie kommen die Leute heute nach Köln?',
                options: ['mit dem Zug', 'mit dem Bus', 'gar nicht'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie geht es meinem Vater?'),
                ListeningLine(
                  'Gut. Er war gestern in der Notaufnahme, aber wir können '
                  'ihn morgen schon entlassen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wann darf der Vater nach Hause?',
                options: ['heute', 'nächste Woche', 'morgen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann bekomme ich die Antwort vom Amt?'),
                ListeningLine(
                  'Der Sachbearbeiter schickt Ihnen den Bescheid in zwei '
                  'Wochen per Post.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Wie bekommt die Frau den Bescheid?',
                options: ['per E-Mail', 'per Post', 'am Telefon'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie haben Übergewicht, und Ihr Blutdruck ist zu hoch. Sie '
                  'sollten keine Zigarette mehr rauchen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was sagt der Arzt?',
                options: [
                  'Der Mann soll aufhören zu rauchen.',
                  'Der Mann soll mehr essen.',
                  'Der Mann ist ganz gesund.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schenkst du dem Kleinen zum Geburtstag?'),
                ListeningLine(
                  'Ich schenke dem Jungen ein Spielzeug, ein rotes Auto.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Was bekommt der Junge?',
                options: ['ein Buch', 'einen Ball', 'ein Spielzeugauto'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Entschuldigung, ich habe Ihr Fahrrad kaputt '
                  'gemacht.',
                ),
                ListeningLine(
                  'Das muss dir nicht leidtun. Es war schon alt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wie reagiert der Nachbar?',
                options: [
                  'Er ist nicht sauer.',
                  'Er ist sehr sauer.',
                  'Er möchte Geld.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo bist du gerade?'),
                ListeningLine(
                  'Ich bin noch unterwegs. Ich komme gerade vom Arzt und gehe '
                  'jetzt zu Fuß zur Post.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wohin geht die Frau jetzt?',
                options: ['zum Arzt', 'zur Post', 'nach Hause'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer kommt alles zur Hochzeit?'),
                ListeningLine(
                  'Die ganze Familie, auch meine Schwiegermutter aus Izmir.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wer kommt aus Izmir?',
                options: ['der Bruder', 'die Schwiegermutter', 'der Trauzeuge'],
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
                  'Der Anzug steht dir super, aber die Farbe gefällt mir '
                  'nicht so gut.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Der Person gefällt die Farbe vom Anzug sehr gut.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für das Streichen brauchen wir morgen noch einen Helfer '
                  'und einen zweiten Pinsel.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Morgen wird gestrichen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe die ganze Zeit an die Serie im Fernsehen gedacht. '
                  'Heute Abend kommt die letzte Folge.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Heute Abend kommt die erste Folge der Serie.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als Kind konnte ich nicht schwimmen. Meine Mutter musste '
                  'am Meer immer gut aufpassen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person konnte als Kind nicht schwimmen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Schwester ist mir sehr ähnlich. Auf alten Fotos '
                  'weiß niemand, wer wer ist.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die zwei Schwestern sind ganz verschieden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich putze mir jeden Abend die Zähne mit der neuen '
                  'Zahnbürste.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Person hat eine neue Zahnbürste.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben für die Kinder ein Fest vorbereitet. Die Kinder '
                  'werden sich freuen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Die Kinder wissen noch nichts von dem Fest.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er war voller Wut, weil der Bus schon wieder nicht '
                  'gekommen ist. Das war der Grund für seine schlechte Laune.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement:
                    'Der Mann war wütend, weil der Bus nicht gekommen ist.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns ist das so: Jedes Mal, wenn Gäste kommen, gibt es '
                  'zuerst Tee und Datteln.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Die Gäste bekommen zuerst Kaffee und Kuchen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nächstes Jahr werde ich mit dem Studium fertig sein. Dann '
                  'suche ich eine Stelle in Wien.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person sucht schon jetzt eine Stelle in Wien.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

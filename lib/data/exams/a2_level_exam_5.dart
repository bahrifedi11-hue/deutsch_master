import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam5 = LevelExam(
  id: 'a2-level-exam-5',
  levelCode: 'A2',
  number: 5,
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
                  'Lass ___ Kind das Geschenk selbst auspacken! Es ist ein '
                  'Armband.',
              options: ['den', 'dem', 'das'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Der Stoff ist sehr weich. Er wird ___ bestimmt gefallen, '
                  'Frau Brenner.',
              options: ['Ihnen', 'Sie', 'Ihr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question:
                  'Bei dem Lärm kann ich ___ nicht zuhören. Sprich bitte '
                  'lauter!',
              options: ['dich', 'dir', 'du'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question:
                  'Der Kiosk ist gleich ___ dem Bahnhof, auf der anderen '
                  'Seite.',
              options: ['gegenüber', 'durch', 'um'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Die Sportlerin ist ___ das Stadion gelaufen. Nach dem Sieg '
                  'hat sie vor Freude geweint.',
              options: ['um', 'aus', 'von'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Der Schlüssel steckt in ___ Tür.',
              options: ['die', 'der', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question: 'Kannst du die Leiter an ___ Wand schieben?',
              options: ['der', 'dem', 'die'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Wer am Kurs teilnehmen will, muss sich ___ Ende Mai '
                  'anmelden. Sonst kann man durchfallen.',
              options: ['bis', 'seit', 'ab'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Kannst du den Text verbessern? – Ich habe ihn schon ___.',
              options: ['geverbessert', 'verbessern', 'verbessert'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question:
                  'Ich muss mit dem Chef telefonieren. Ich habe noch nicht '
                  'mit ihm ___.',
              options: ['getelefoniert', 'telefoniert', 'telefonieren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question: 'Die ganze Klasse ___ gestern ein Gedicht lernen.',
              options: ['sollten', 'soll', 'sollte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'In der Kleinstadt ist die Luft ___ als in der Großstadt.',
              options: ['sauberer', 'sauber', 'am saubersten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Die Sahara ist die ___ Wüste der Welt.',
              options: ['heißeste', 'heißesten', 'heißer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Sie ist schlank und hat rote Haare. Die ___ Lippen hat sie '
                  'von ihrer Mutter.',
              options: ['volle', 'vollen', 'voller'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question:
                  'Er ist nicht faul, er ist klug. Er ist ein ___ Schüler.',
              options: ['kluger', 'klugen', 'kluges'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Das Modell gibt es jetzt mit ___ Lieferung. Die Lieferung '
                  'ist kostenlos.',
              options: ['schneller', 'schnelle', 'schnellem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Mein Sohn muss sich kämmen. Vor dem Spiegel kämmt er ___ '
                  'jeden Morgen zehn Minuten.',
              options: ['ihn', 'sich', 'ihm'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question:
                  'Der Makler, mit ___ wir gesprochen haben, hat eine '
                  'zentrale Wohnung für uns.',
              options: ['den', 'der', 'dem'],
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
              question: 'Alte Flaschen kann man …',
              options: ['recyceln', 'verschmutzen', 'verbessern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Ich brauche Bargeld. Ich muss am Automaten Geld …',
              options: ['überweisen', 'abheben', 'sparen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Im Zug hört man eine ___: „Nächster Halt: Lindenplatz.“',
              options: ['Hotline', 'Auskunft', 'Durchsage'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Woran muss man …? – An den Termin morgen um acht.',
              options: ['sich ärgern', 'sich erinnern', 'sich kümmern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question:
                  'Ich habe fünf Kilo abgenommen. Mein ___ ist jetzt 70 Kilo.',
              options: ['Gewicht', 'Blutdruck', 'Rezept'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Ich kann keine Nüsse essen. Ich habe eine …',
              options: ['Operation', 'Allergie', 'Wunde'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Sie arbeitet nur zehn Stunden pro Woche. Das ist ein …',
              options: ['Arbeitgeber', 'Lebenslauf', 'Minijob'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question:
                  'Nächste Woche fährt mein Chef für drei Tage nach Paris. '
                  'Das ist eine …',
              options: ['Dienstreise', 'Pauschalreise', 'Kreuzfahrt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Der ___ ist am Montag, der Rückflug am Freitag.',
              options: ['Abflug', 'Hinflug', 'Ausflug'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question:
                  'Im Bad ist schwarzer ___ an der Wand. Wir müssen mehr '
                  'lüften.',
              options: ['Müll', 'Lärm', 'Schimmel'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Mein Pass ist abgelaufen. Ich muss ihn …',
              options: ['verlängern', 'verlieren', 'verkaufen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question:
                  'Die Hochzeit feiern wir in einem großen ___ mit 200 Gästen.',
              options: ['Saal', 'Flur', 'Keller'],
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
              heading: 'Makler Fuchs: Ihre neue Wohnung im Zentrum',
              body:
                  'Zentral und trotzdem ruhig: 2 Zimmer im Stadtteil '
                  'Rosenhof, 60 m². Auf dem Boden liegt Parkett. Das Fenster im Wohnzimmer ist tief, man kann darauf sitzen. Im Bad gab '
                  'es letztes Jahr Schimmel, aber jetzt ist alles neu. Die '
                  'Reparatur hat der Vermieter bezahlt. Die Wohnung ist '
                  'heller als die alte Wohnung nebenan, und von hier ist '
                  'der Weg zum Bahnhof am kürzesten. Ein Kiosk und ein '
                  'Supermarkt sind direkt vor dem Haus.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung liegt weit weg vom Zentrum.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Die Wohnung nebenan ist dunkler.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Der Weg zum Bahnhof ist von hier sehr kurz.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Auf dem Boden liegt ein Teppich.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Der Mieter hat die Reparatur bezahlt.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Minijob im Büro – Firma Kellner & Sohn',
              body:
                  'Ihr neuer Arbeitgeber sucht eine Bürohilfe für zehn '
                  'Stunden pro Woche. Ihre Aufgaben: Post öffnen, Briefe '
                  'kopieren und einen kurzen Bericht für das Projekt '
                  '„Grüne Stadt“ schreiben. Der Kopierer ist manchmal kaputt, '
                  'dann brauchen wir einen klugen Kopf mit Geduld. Sie '
                  'müssen keine Dienstreisen machen. Die Arbeit beginnt am '
                  '1. Juni. Kaffee und Wasser sind für alle Mitarbeiter '
                  'kostenlos.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Wie viele Stunden arbeitet man pro Woche?',
              options: ['zwanzig', 'zehn', 'vierzig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Wofür schreibt man einen Bericht?',
              options: [
                'für das Projekt „Grüne Stadt“',
                'für den Chef im Urlaub',
                'für die Zeitung',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was braucht die Firma, wenn der Kopierer kaputt ist?',
              options: [
                'einen neuen Kopierer',
                'einen Techniker',
                'einen klugen Kopf mit Geduld',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wann beginnt die Arbeit?',
              options: ['am 1. Juni', 'am 1. Juli', 'sofort'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Was bekommen alle Mitarbeiter ohne Geld?',
              options: ['Mittagessen', 'Kaffee und Wasser', 'ein Ticket'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Info der Sparkasse Lindenfeld',
              body:
                  'Liebe Kundinnen und Kunden,\nab Oktober können Sie in der '
                  'Filiale Mühlstraße kein Geld mehr am Schalter abheben. '
                  'Bitte benutzen Sie den Automaten. Münzen nehmen wir weiter '
                  'am Schalter an. Wir freuen uns, dass Sie Interesse am '
                  'Umweltschutz haben: Kontoauszüge schicken wir ab jetzt '
                  'per E-Mail und nicht mehr auf Papier. Bei Fragen rufen '
                  'Sie unsere Hotline an. Sie ist kostenlos und 24 Stunden '
                  'erreichbar.\nIhre Sparkasse',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement:
                  'Ab Oktober kann man am Schalter kein Geld mehr abheben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Kontoauszüge kommen weiter auf Papier.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Die Hotline kostet Geld.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Münzen kann man noch am Schalter abgeben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Die Hotline ist nur am Vormittag erreichbar.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwei Sprachen, ein Zuhause',
              body:
                  'In unserer Schule haben wir ein Projekt über Migration '
                  'gemacht. Ich habe meine Oma interviewt. Sie ist aus Polen '
                  'gekommen. Ihre Muttersprache ist Polnisch, und sie hatte '
                  'am Anfang viel Pech: Ihre erste Wohnung war klein und '
                  'kalt, und sie hatte keine Freunde. Aber sie war nie faul: '
                  'Abends hat sie Deutsch gelernt. Im November feiern wir '
                  'immer Sankt Martin. Dann gehen wir mit einer Laterne durch '
                  'die Straßen, und Oma ist die Gastgeberin für die ganze '
                  'Familie. Irgendwann möchte ich auch Polnisch lernen. Die '
                  'Entscheidung ist schon gefallen!\nMax, 14',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Woher kommt die Oma?',
              options: ['aus Polen', 'aus Russland', 'aus Ungarn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Was hat die Oma abends gemacht?',
              options: [
                'Sie hat gearbeitet.',
                'Sie hat ferngesehen.',
                'Sie hat Deutsch gelernt.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was macht die Familie an Sankt Martin?',
              options: [
                'Sie geht mit Laternen durch die Straßen.',
                'Sie macht ein Feuerwerk.',
                'Sie fährt nach Polen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was will Max irgendwann machen?',
              options: [
                'nach Polen ziehen',
                'Polnisch lernen',
                'ein Buch schreiben',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Warum war der Anfang für die Oma schwer?',
              options: [
                'Sie hatte keine Arbeit.',
                'Sie war krank.',
                'Die Wohnung war schlecht und sie hatte keine Freunde.',
              ],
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
                ListeningLine('Nehmt ihr ein Zelt mit?'),
                ListeningLine(
                  'Nein, wir schlafen in einer Hütte am See.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wo schlafen die Freunde?',
                options: ['im Zelt', 'im Hotel', 'in einer Hütte'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen einer Baustelle gibt es eine Umleitung. Der Bus 12 '
                  'hält heute nicht am Markt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Wo hält der Bus 12 heute nicht?',
                options: ['am Markt', 'am Bahnhof', 'an der Schule'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war dein Urlaub?'),
                ListeningLine(
                  'Wir hatten Pech: Es hat jeden Tag geregnet.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Wie war das Wetter im Urlaub?',
                options: ['sonnig', 'regnerisch', 'heiß'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann ist die Operation?'),
                ListeningLine(
                  'Am Dienstag um neun. Vorher dürfen Sie nichts essen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Was darf der Patient vor der Operation nicht?',
                options: ['schlafen', 'trinken', 'essen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ihr Ausweis ist seit zwei Monaten abgelaufen. Sie brauchen '
                  'einen neuen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Was ist das Problem?',
                options: [
                  'Der Ausweis ist nicht mehr gültig.',
                  'Der Ausweis ist verloren.',
                  'Das Foto fehlt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du einen Tipp gegen Kopfschmerzen?'),
                ListeningLine(
                  'Trink mehr Wasser und mach eine Pause vom Bildschirm.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll der Mann trinken?',
                options: ['Kaffee', 'Wasser', 'Tee'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe der Kollegin zum Abschied Blumen gekauft.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Wer bekommt die Blumen?',
                options: ['die Kollegin', 'die Chefin', 'die Mutter'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum gehst du nicht ans Telefon?'),
                ListeningLine(
                  'Der Lärm von der Baustelle ist so laut. Ich habe es nicht '
                  'gehört.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Warum hat die Frau das Telefon nicht gehört?',
                options: [
                  'Sie hat geschlafen.',
                  'Es war zu laut.',
                  'Das Handy war aus.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wohnst du noch im selben Stadtteil?'),
                ListeningLine(
                  'Nein, seit März wohne ich bei meinem Freund in Altdorf.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wo wohnt die Frau jetzt?',
                options: [
                  'bei ihren Eltern',
                  'allein in Altdorf',
                  'bei ihrem Freund',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie sieht die Braut aus?'),
                ListeningLine(
                  'Wunderschön! Sie trägt ein langes weißes Kleid.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Was trägt die Braut?',
                options: [
                  'ein kurzes Kleid',
                  'ein langes Kleid',
                  'einen Anzug',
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
                  'Die Schuhe gefallen mir, aber sie sind mir zu teuer.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Person findet die Schuhe hässlich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Stell die Flaschen bitte in den Kühlschrank, nicht auf '
                  'den Tisch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Die Flaschen sollen in den Kühlschrank.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Den Bericht habe ich gestern Abend geschrieben. Ich habe '
                  'die ganze Zeit daran gedacht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Der Bericht ist fertig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich sollte um acht Uhr zu Hause sein, aber ich bin erst um '
                  'zehn gekommen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person war pünktlich zu Hause.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Siehst du die Frau mit dem roten Hut? Das ist meine Lehrerin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die Lehrerin trägt einen roten Hut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Schwimmen habe ich kein Handtuch. Kannst du mir '
                  'deins leihen?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Person hat ein Handtuch dabei.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich kann mich nicht erinnern, wo ich das Auto geparkt habe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Der Mann weiß nicht, wo sein Auto steht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vor der Prüfung war ich sehr aufgeregt und gestresst, aber '
                  'jetzt ist alles gut.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Die Person ist jetzt noch nervös.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Gastgeber hat uns zuerst Kaffee mit Kardamom gebracht. '
                  'Das ist bei ihnen so üblich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Die Gäste haben zuerst Kaffee bekommen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist eine wichtige Entscheidung. Ich werde noch eine '
                  'Woche darüber nachdenken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person hat schon entschieden.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam6 = LevelExam(
  id: 'a2-level-exam-6',
  levelCode: 'A2',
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
              lessonId: A2Lesson.dativeArticles,
              question:
                  'Das Parfüm ist für ___ Freundin. Haben Sie schönes '
                  'Geschenkpapier?',
              options: ['meine', 'meiner', 'meinem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Die Kleine kann sich noch nicht allein anziehen. Ich ziehe '
                  '___ das T-Shirt aus Baumwolle an.',
              options: ['sie', 'ihr', 'ihm'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Herr Lang ist sehr hilfsbereit. Wir vertrauen ___.',
              options: ['ihn', 'er', 'ihm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question:
                  'Gibt es hier in der Gegend eine Reinigung? – Ja, ___ der '
                  'Apotheke.',
              options: ['neben', 'durch', 'für'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Das Training ist wichtig ___ das Spiel am Sonntag. Wir '
                  'brauchen jeden Punkt.',
              options: ['mit', 'für', 'aus'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question:
                  'Der Vogel sitzt auf dem Dach, und das Bild hängt an ___ '
                  'Wand.',
              options: ['die', 'den', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question:
                  'Die Möbel sind da! Wir stellen den Schrank in ___ '
                  'Schlafzimmer. Wo sind die Schrauben?',
              options: ['das', 'dem', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Du musst dich ___ Freitag anmelden. Nach dem Kurs '
                  'bekommst du ein Zertifikat.',
              options: ['seit', 'um', 'bis'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Der Drucker funktioniert nicht. Hat der Techniker ihn '
                  'schon ___?',
              options: ['überprüft', 'geüberprüft', 'überprüfen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Ich habe mich in einer Zeitschrift ___.',
              options: ['informieren', 'informiert', 'geinformiert'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'Mein Klassenkamerad ___ gestern nicht kommen, er war krank.',
              options: ['kann', 'konnten', 'konnte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question: 'Die Landschaft in den Alpen ist noch ___ als hier.',
              options: ['schöner', 'schön', 'schönste'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Der Pazifik ist der ___ Ozean. Das ist ein Rekord.',
              options: ['größere', 'größte', 'größten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Das Mädchen mit den ___ Haaren ist meine Nichte. Ihre Haare '
                  'sind lockig.',
              options: ['lockige', 'lockiger', 'lockigen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Das war ein ___ Abend! Wir haben viel gelacht, kein Witz war zu dumm.',
              options: ['lustiger', 'lustige', 'lustigen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Verkaufe Kinderwagen, neuwertig und preiswert, mit ___ '
                  'Regenschutz.',
              options: ['neue', 'neuem', 'neuen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Mein Vater will sich rasieren. Er rasiert ___ jeden Morgen.',
              options: ['ihn', 'sich', 'ihm'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question: 'Die Wohnung, ___ im Erdgeschoss liegt, ist noch frei.',
              options: ['die', 'der', 'das'],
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
              lessonId: A2Lesson.dass,
              question:
                  'Papier, Glas und Plastik kommen in verschiedene Tonnen. Das '
                  'ist die …',
              options: ['Mülltrennung', 'Umwelt', 'Verpackung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Ich habe einen Schein von 200 Euro. Ich möchte ihn auf mein Konto …',
              options: ['abheben', 'ausgeben', 'einzahlen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question: 'Ich warte schon 20 Minuten in der ___ der Hotline.',
              options: ['Durchsage', 'Warteschleife', 'Vorwahl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question:
                  'Am Samstag gibt es im Rathaus eine ___ für neue Bürger.',
              options: ['Veranstaltung', 'Werkstatt', 'Umleitung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Ich möchte fünf Kilo …',
              options: ['zunehmen', 'aufnehmen', 'abnehmen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Ich bin ___ gegen Katzen. Ich muss immer niesen.',
              options: ['allergisch', 'gebrochen', 'operiert'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question: 'Der Vertrag ist ___: Er endet nach einem Jahr.',
              options: ['flexibel', 'befristet', 'gültig'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Danke für die gute ___! Das Projekt war ein Erfolg.',
              options: ['Zusammenarbeit', 'Kündigung', 'Überstunde'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question:
                  'Zehn Tage auf einem großen Schiff im Mittelmeer: Das ist '
                  'eine …',
              options: ['Dienstreise', 'Pauschalreise', 'Kreuzfahrt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Im Winter muss man die Wohnung gut …',
              options: ['heizen', 'heiraten', 'heißen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Für die Anmeldung vom Baby braucht das Amt die …',
              options: ['Mietbescheinigung', 'Geburtsurkunde', 'Quittung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question:
                  'Bei der Hochzeit gibt es kein Menü, sondern ein großes …',
              options: ['Feuerwerk', 'Brautpaar', 'Buffet'],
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
              heading: 'Wohnung ohne Provision',
              body:
                  'Wir vermieten direkt, Sie zahlen keine Provision. '
                  '3 Zimmer im Erdgeschoss mit Garten, ruhige Gegend. Das Dach '
                  'ist neu, und ein Handwerker hat letzten Monat alle Fenster '
                  'repariert. Man kann mit Gas heizen. Die Wohnung ist '
                  'kleiner als unsere Wohnung im ersten Stock, aber sie hat '
                  'den größten Garten im Haus. Ein Schrank steht schon im '
                  'Flur.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Man muss eine Provision bezahlen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Die Wohnung im ersten Stock ist größer.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Diese Wohnung hat den kleinsten Garten im Haus.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Im Flur steht ein Schrank.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Die Fenster sind noch kaputt.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Pflegehelfer gesucht – Seniorenhaus Abendrot',
              body:
                  'Wir suchen hilfsbereite Arbeitnehmer für unser Team. Der '
                  'Vertrag ist zuerst auf ein Jahr befristet. Sie arbeiten '
                  'im Früh- oder Spätdienst. Jeden Donnerstag gibt es ein '
                  'kurzes Meeting mit der Leitung. Sie haben noch kein '
                  'Zertifikat? Kein Problem: Sie können sich bei uns für '
                  'einen Kurs anmelden. Wir bezahlen den Kurs. Wichtig für '
                  'uns ist ein Mensch, der lustig und freundlich ist und gern '
                  'mit alten Menschen spricht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Wie lange ist der Vertrag zuerst?',
              options: ['ein Jahr', 'sechs Monate', 'unbefristet'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Wann ist das Meeting?',
              options: ['am Montag', 'am Freitag', 'am Donnerstag'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für einen Menschen sucht das Haus?',
              options: [
                'einen strengen Menschen',
                'einen lustigen Menschen',
                'einen ruhigen Menschen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Was macht man ohne Zertifikat?',
              options: [
                'Man macht einen Kurs.',
                'Man bekommt keinen Job.',
                'Man arbeitet nur nachts.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Wer bezahlt den Kurs?',
              options: [
                'der Arbeitnehmer',
                'das Jobcenter',
                'das Seniorenhaus',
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
              heading: 'Stadtverwaltung Weißenfels: Ihr Antrag',
              body:
                  'Sehr geehrter Herr Nwosu,\nwir haben Ihre Unterlagen für '
                  'die Verlängerung Ihres Aufenthalts überprüft. Leider fehlt '
                  'noch die Geburtsurkunde Ihrer Tochter. Bitte schicken Sie '
                  'uns eine Kopie bis zum 15. April. Wichtiger Hinweis: Wenn '
                  'wir die Kopie nicht bekommen, können wir den Antrag nicht '
                  'bearbeiten. Wir möchten auch die Umwelt schützen: Sie '
                  'können die Unterlagen auch per E-Mail schicken. Wie lange '
                  'die Bearbeitung dauert, können wir leider noch nicht '
                  'sagen.\nMit freundlichen Grüßen\nI. Sommer',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Das Amt hat die Unterlagen überprüft.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement:
                  'Herr Nwosu kann die Unterlagen auch per E-Mail '
                  'schicken.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Alle Unterlagen sind schon da.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Das Amt bearbeitet den Antrag auch ohne die Kopie.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement:
                  'Das Amt weiß schon, wie lange die Bearbeitung '
                  'dauert.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Drei Generationen unter einem Dach',
              body:
                  'In unserem Haus wohnen drei Generationen: meine Großeltern, '
                  'meine Eltern und wir Kinder. Meine Oma sagt, die Erziehung '
                  'war früher strenger. Sie durfte nicht allein ausgehen. '
                  'Mein Opa ist mit 40 nach Deutschland gekommen. Für ihn war '
                  'es ein Neuanfang mit vielen neuen Möglichkeiten. Im Ramadan '
                  'fasten wir zusammen, und meine Mutter ist eine wunderbare '
                  'Gastgeberin. Nächstes Jahr mache ich Abitur. Ich muss mich '
                  'entscheiden: Studium oder Ausbildung? Meine '
                  'Familie wird mir bestimmt helfen, denn wir vertrauen uns.\nYasmin, 18',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie war die Erziehung früher?',
              options: ['lockerer', 'strenger', 'genauso'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Was war Deutschland für den Opa?',
              options: ['ein Neuanfang', 'nur ein Urlaub', 'eine Enttäuschung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was macht die Familie im Ramadan zusammen?',
              options: ['Sie verreist.', 'Sie fastet.', 'Sie tanzt.'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was muss Yasmin entscheiden?',
              options: [
                'wo sie wohnen will',
                'wen sie heiraten will',
                'ob sie studiert oder eine Ausbildung macht',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Warum ist Yasmin sicher, dass die Familie hilft?',
              options: [
                'weil sie sich vertrauen',
                'weil die Familie reich ist',
                'weil der Opa Lehrer ist',
              ],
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
                ListeningLine('Wann ist dein Rückflug?'),
                ListeningLine(
                  'Am Sonntag um sechs Uhr morgens. Ich muss früh aufstehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wann fliegt die Frau zurück?',
                options: ['am Samstag', 'am Sonntag früh', 'am Sonntag Abend'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen einer Baustelle hatten wir eine Stunde Stau. '
                  'Das war ärgerlich.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Warum gab es Stau?',
                options: [
                  'wegen eines Unfalls',
                  'wegen Schnee',
                  'wegen einer Baustelle',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist das Ihr Koffer?'),
                ListeningLine(
                  'Nein, meiner ist grün und hat ein Schild mit meinem Namen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Wie sieht der Koffer der Frau aus?',
                options: ['grün', 'schwarz', 'rot'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Muss man mein Knie operieren?'),
                ListeningLine(
                  'Nein, zum Glück nicht. Sie brauchen nur viel Ruhe.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Was braucht der Mann?',
                options: ['eine Operation', 'viel Ruhe', 'eine Spritze'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für die Verlängerung bringen Sie bitte Ihren Pass und ein '
                  'neues Passfoto mit.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Was soll man mitbringen?',
                options: [
                  'den Mietvertrag',
                  'das Zeugnis',
                  'Pass und Passfoto',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viele Kalorien hat der Kuchen?'),
                ListeningLine('Ein Stück hat ungefähr 400 Kalorien.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Wie viele Kalorien hat ein Stück?',
                options: ['etwa 400', 'etwa 40', 'etwa 140'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schenkst du den Großeltern?'),
                ListeningLine('Den Großeltern? Eine Reise ans Meer.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Was bekommen die Großeltern?',
                options: ['eine Uhr', 'eine Reise', 'ein Parfüm'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du mir mit dem Umzug helfen?'),
                ListeningLine(
                  'Am Samstag leider nicht, aber am Sonntag gern.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wann kann der Freund helfen?',
                options: ['am Samstag', 'gar nicht', 'am Sonntag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Woher kommst du gerade?'),
                ListeningLine(
                  'Aus der Reinigung. Ich habe meinen Anzug abgeholt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Was hat der Mann abgeholt?',
                options: ['seinen Anzug', 'sein Paket', 'seine Brille'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist denn der Bräutigam?'),
                ListeningLine(
                  'Er steht schon vor dem Standesamt und wartet.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wo wartet der Bräutigam?',
                options: ['in der Kirche', 'vor dem Standesamt', 'im Saal'],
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
                  'Das Kleid steht dir gut, aber es ist dir zu lang.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Das Kleid ist zu kurz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Leg die Schrauben bitte in die kleine Box, sonst gehen sie '
                  'verloren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Die Schrauben sollen in eine Box.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe dich gestern nicht angerufen, weil ich mein Handy '
                  'im Büro vergessen habe.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Die Person hatte ihr Handy nicht dabei.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Als Kind wollte ich immer einen Hund, aber wir durften '
                  'keine Tiere in der Wohnung haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Familie hatte einen Hund.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das Baby hat so dicke Wangen! Es ist so süß.'),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Das Baby hat dicke Wangen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wo ist mein Kamm? Er war doch gestern noch im Bad.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Person findet ihren Kamm nicht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Man kann sich unterhalten, wenn der Film zu Ende ist. Jetzt bitte leise!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Man soll jetzt sprechen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er ist ganz verliebt. Seit Tagen denkt er nur an sie.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Der Mann ist enttäuscht von der Liebe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'An Weihnachten essen wir bei uns immer Gans mit Rotkohl.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'An Weihnachten gibt es Fisch.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen muss sie sich entscheiden, welche Wohnung sie '
                  'nimmt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Frau entscheidet morgen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

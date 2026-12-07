import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam10 = LevelExam(
  id: 'a2-level-exam-10',
  levelCode: 'A2',
  number: 10,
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
              question: 'Wir schreiben ___ Oma eine Karte aus dem Urlaub.',
              options: ['die', 'den', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Meine Schwester ist sehr sportlich. Ich kaufe ___ keine '
                  'Ohrringe, sondern Laufschuhe.',
              options: ['ihr', 'sie', 'ihm'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question:
                  'Ich habe eine Bitte: Bitte widersprich ___ nicht immer!',
              options: ['mich', 'mir', 'ich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question:
                  'Wir gehen zu Fuß. Kinder, bleibt bitte ___ dem Bürgersteig!',
              options: ['in', 'zu', 'auf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Der Ball ist ___ das Tor geflogen, nicht hinein. Ich mache lieber Yoga '
                  'als Fußball.',
              options: ['durch', 'gegen', 'ohne'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Steckdose ist unter ___ Schreibtisch.',
              options: ['dem', 'den', 'der'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question:
                  'Wir wollen die Wand streichen. Mach bitte das Licht an und '
                  'stell die Farbe auf ___ Zeitung.',
              options: ['der', 'die', 'dem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Wir sprechen regelmäßig ___ Montag über ein neues Thema.',
              options: ['im', 'um', 'am'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Entschuldigung, ich habe Sie ___. Bitte sprechen Sie '
                  'weiter. Man soll niemanden unterbrechen.',
              options: ['unterbrochen', 'unterbrecht', 'geunterbrochen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Das Thema ist sehr aktuell. Die Medien haben viel darüber ___.',
              options: ['berichten', 'berichtet', 'geberichtet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'Als Kind war ich brav. Meine Mutter ___ nie schimpfen.',
              options: ['muss', 'musste', 'müssten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question: 'Im Vergleich zu gestern ist der Stau heute ___.',
              options: ['länger', 'lang', 'am längsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question:
                  'An der Küste ist der Turm 80 Meter hoch. Er ist der ___ '
                  'Turm der Stadt.',
              options: ['höher', 'hoch', 'höchste'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Die Frau mit der ___ Frisur hat eine Tätowierung am Arm.',
              options: ['kurze', 'kurzen', 'kurzer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Unser Kater ist sehr neugierig. Er ist ein ___ Tier.',
              options: ['sympathisches', 'sympathischer', 'sympathischen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Bei Ihrer Bestellung bekommen Sie 10 % Rabatt auf ___ '
                  'Schuhe.',
              options: ['neuen', 'neue', 'neuer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question:
                  'Nach dem Urlaub kann man sich fühlen wie neu. Ich '
                  'fühle ___ heute super.',
              options: ['mir', 'mich', 'sich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question: 'Der Altbau, in ___ wir wohnen, hat eine tolle Lage.',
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
              question: 'Batterien darf man nicht in den Hausmüll …',
              options: ['wegwerfen', 'recyceln', 'trennen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Für den Kredit zahle ich jeden Monat 50 Euro …',
              options: ['Rabatt', 'Lohn', 'Zinsen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Die Lieferung ist kaputt angekommen. Ich schreibe eine …',
              options: ['Beschwerde', 'Bewerbung', 'Einladung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question:
                  'Nach dem Erdbeben haben viele Menschen eine ___ an das '
                  'Rote Kreuz geschickt.',
              options: ['Rechnung', 'Spende', 'Kündigung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Diabetes ist eine …',
              options: ['Krankheit', 'Diät', 'Ernährung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Die ___ im Krankenhaus ist von 14 bis 19 Uhr.',
              options: ['Mittagspause', 'Sprechstunde', 'Besuchszeit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Diese Woche arbeite ich nachts. Ich habe eine andere …',
              options: ['Schicht', 'Stelle', 'Kollegin'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question:
                  'Die ___ für den Bericht ist Freitag. Bis dann muss er '
                  'fertig sein.',
              options: ['Pflicht', 'Frist', 'Pause'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Frühstück und Abendessen sind im Preis: Das ist …',
              options: ['Vollpension', 'Übernachtung', 'Halbpension'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Das Wasser läuft nicht ab. Das Waschbecken ist …',
              options: ['verstopft', 'undicht', 'kaputtgegangen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Bitte ziehen Sie eine ___ und warten Sie.',
              options: ['Wartenummer', 'Hausnummer', 'Telefonnummer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Der Vater meiner Frau ist mein …',
              options: ['Schwager', 'Schwiegervater', 'Opa'],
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
          instruction: 'اقرأ الإعلان. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Schöner Altbau in bester Lage',
              body:
                  '2,5 Zimmer im dritten Stock, hohe Decken, Holzboden. Die '
                  'Lage ist super: Bis zum Markt sind es nur 200 Meter. Die '
                  'Wohnung ist ruhiger als die Wohnungen zur Hauptstraße. '
                  'Im Bad ist ein großes Waschbecken unter dem Spiegel. Wir '
                  'bitten Sie: Seien Sie rücksichtsvoll! Im Haus wohnen viele '
                  'Familien mit Babys.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Die Wohnung ist in einem Neubau.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Die Wohnungen zur Hauptstraße sind lauter.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Der Markt ist sehr weit weg.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Das Waschbecken ist unter dem Spiegel.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Im Haus wohnen keine Kinder.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Pflegekraft (m/w/d) für die Nachtschicht',
              body:
                  'Die Klinik am Rosenberg sucht eine Pflegekraft. '
                  'Qualifikation: abgeschlossene Ausbildung in der Pflege. '
                  'Sie arbeiten in der Nachtschicht und tragen die '
                  'Verantwortung für 20 Patienten. Sie sind sympathisch und '
                  'arbeiten selbstständig. Bitte reichen Sie Ihre Bewerbung '
                  'bis zum 30. September ein. Wer seine Bewerbung früher '
                  'einreichen kann, bekommt schneller einen Termin.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was für eine Qualifikation braucht man?',
              options: [
                'ein Studium',
                'eine Ausbildung in der Pflege',
                'einen Führerschein',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Für wie viele Patienten ist man verantwortlich?',
              options: ['für 20', 'für 2', 'für 12'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Wie soll die Pflegekraft arbeiten?',
              options: ['nur im Team', 'langsam', 'selbstständig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Bis wann muss man sich bewerben?',
              options: ['bis 30. August', 'bis 30. September', 'bis Oktober'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Wann arbeitet man?',
              options: ['in der Nacht', 'am Vormittag', 'nur am Wochenende'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Stadtwerke Birkenfeld: Ihre Abrechnung',
              body:
                  'Sehr geehrte Frau Ivanova,\nvielen Dank für Ihre '
                  'Beschwerde. Sie haben recht: Die Kosten für Ihren Strom '
                  'waren zu hoch. Wir haben die Rechnung überprüft und '
                  'schicken Ihnen 60 Euro zurück. Wir wissen, dass manche '
                  'Rechnungen unklar sind. Deshalb erklären wir sie ab '
                  'Januar besser. Wenn Sie noch Fragen haben, rufen Sie uns '
                  'an.\nIhre Stadtwerke',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Die Stadtwerke haben die Rechnung überprüft.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement:
                  'Die Stadtwerke sagen, dass alle Rechnungen klar sind.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Frau Ivanova bekommt 60 Euro zurück.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement: 'Die Stromkosten waren zu niedrig.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Frau Ivanova hat sich beschwert.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein neuer Schritt',
              body:
                  'Vor zehn Jahren war für mich in Deutschland alles fremd. '
                  'Aber ich habe meine Chance genutzt: Ich habe eine '
                  'Ausbildung als Friseurin gemacht. Mein Schwiegervater hat '
                  'mir sehr geholfen. Bei uns zu Hause ist das Gebet am '
                  'Freitag wichtig, und an Fasching tragen meine Kinder ein '
                  'Kostüm wie ihre Freunde. Jetzt mache ich den nächsten '
                  'Schritt: Ich werde mich mit einem eigenen Salon '
                  'selbstständig machen. Am Eröffnungstag wollen wir mit der '
                  'ganzen Familie anstoßen!\nNadia, 38',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie war Deutschland für Nadia am Anfang?',
              options: ['fremd', 'bekannt', 'langweilig'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Was hat Nadia gemacht?',
              options: [
                'ein Studium',
                'einen Sprachkurs in Wien',
                'eine Ausbildung als Friseurin',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Was tragen die Kinder an Fasching?',
              options: ['ein Kostüm', 'einen Anzug', 'eine Uniform'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was ist Nadias nächster Schritt?',
              options: [
                'ein Haus kaufen',
                'ein eigener Salon',
                'eine neue Ausbildung',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wer hat Nadia sehr geholfen?',
              options: ['ihre Mutter', 'ihr Schwiegervater', 'eine Lehrerin'],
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
                ListeningLine('Wie lange dauert Ihr Aufenthalt?'),
                ListeningLine('Fünf Nächte, bis Samstag.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wie viele Nächte bleibt der Gast?',
                options: ['drei', 'vier', 'fünf'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe meinen Schal im Zug vergessen. Wo ist das '
                  'Fundbüro?',
                ),
                ListeningLine('Gleich neben dem Gleis 1.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Was hat die Frau vergessen?',
                options: ['ihren Schal', 'ihre Tasche', 'ihr Handy'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zug hat zwanzig Minuten Verspätung. Ihren Anschluss '
                  'nach Linz erreichen Sie leider nicht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was ist das Problem?',
                options: [
                  'Der Zug ist zu voll.',
                  'Man verpasst den Anschluss.',
                  'Der Zug fährt nicht nach Linz.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Tragen Sie die Salbe zweimal am Tag auf die Haut auf.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wie oft soll man die Salbe benutzen?',
                options: ['einmal am Tag', 'dreimal am Tag', 'zweimal am Tag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo kann ich meinen Antrag einreichen?'),
                ListeningLine('Im Zimmer 104, im ersten Stock.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Wo ist Zimmer 104?',
                options: ['im Erdgeschoss', 'im ersten Stock', 'im Keller'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte trinken Sie keinen Alkohol, solange Sie die '
                  'Tabletten nehmen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll der Patient nicht trinken?',
                options: ['Alkohol', 'Wasser', 'Tee'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wem hast du die Karte geschickt?'),
                ListeningLine('Meinem Opa, er hat heute Namenstag.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Wer bekommt die Karte?',
                options: ['der Vater', 'der Onkel', 'der Opa'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich muss dir widersprechen: Das Konzert ist nicht am '
                  'Freitag, sondern am Samstag.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wann ist das Konzert?',
                options: ['am Freitag', 'am Samstag', 'am Sonntag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fährst du mit dem Bus?'),
                ListeningLine(
                  'Nein, ich gehe zu Fuß. Es sind nur zehn Minuten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wie kommt der Mann dorthin?',
                options: ['mit dem Bus', 'mit dem Fahrrad', 'zu Fuß'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Lasst uns auf das Brautpaar anstoßen! Zum Wohl!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Was machen die Gäste?',
                options: [
                  'Sie tanzen.',
                  'Sie stoßen auf das Brautpaar an.',
                  'Sie essen Kuchen.',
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
                  'Die Ohrringe gehören nicht mir, sondern meiner Schwester.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Ohrringe gehören der Schwester.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben das Wohnzimmer gelb gestrichen. Jetzt ist es '
                  'viel heller.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Das Wohnzimmer ist jetzt dunkler.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Tastatur funktioniert nicht. Ich habe Kaffee darauf '
                  'verschüttet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Auf die Tastatur ist Kaffee gekommen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher wollte ich nie Gemüse essen. Heute esse ich es '
                  'gern.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person isst heute kein Gemüse.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die neue Kollegin mit der Brille ist sehr nett.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Die neue Kollegin trägt eine Brille.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich fühle mich heute nicht gut. Ich bleibe zu Hause.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Person geht heute zur Arbeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Womit kann man sich beschäftigen, wenn es am Wochenende regnet? '
                  'Ich lese am liebsten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Die Person liest am Wochenende gern.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er ist eifersüchtig, weil seine Freundin oft mit ihrem '
                  'Kollegen essen geht. Gestern hat er sogar angefangen zu schreien.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Der Mann ist ganz ruhig geblieben.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns gibt es nach dem Gebet am Fest ein großes '
                  'Frühstück für alle.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Nach dem Gebet gibt es Frühstück.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In drei Jahren werde ich mich selbstständig machen. '
                  'Vorher sammle ich noch Erfahrung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person ist schon selbstständig.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

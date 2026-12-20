import '../../models/exam.dart';
import 'b1_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى B1. محتوى أصلي، والأسماء والأماكن خيالية.
const b1LevelExam2 = LevelExam(
  id: 'b1-level-exam-2',
  levelCode: 'B1',
  number: 2,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 16),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: B1Lesson.pastMixed,
              question: 'Wer ___ auf die Idee, ein Telefon zu erfinden?',
              options: ['kam', 'kommen', 'kommte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B1Lesson.nDeclension,
              question: 'Die Journalistin stellte dem ___ eine Frage.',
              options: ['Präsident', 'Präsidents', 'Präsidenten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B1Lesson.passivePresent,
              question: 'Hier ___ nur ein einziges Produkt produziert.',
              options: ['wird', 'ist', 'werden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B1Lesson.passiveModal,
              question: 'Ohne Genehmigung ___ hier nicht gebaut werden.',
              options: ['ist', 'hat', 'darf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B1Lesson.obwohl,
              question: 'Sie trainiert jeden Tag. ___ hat sie wenig Ausdauer.',
              options: ['Obwohl', 'Trotzdem', 'Deshalb'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B1Lesson.purpose,
              question:
                  'Er steht früh auf, ___ pünktlich in der Vorlesung zu sein.',
              options: ['um', 'weil', 'damit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B1Lesson.twoPartConnectors,
              question: 'Du kannst entweder anrufen ___ eine E-Mail schreiben.',
              options: ['und', 'noch', 'oder'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B1Lesson.jeDesto,
              question:
                  '___ mehr Ballaststoffe man isst, desto länger ist man satt.',
              options: ['Je', 'So', 'Desto'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B1Lesson.adjectivesPrep,
              question:
                  'Mit achtzehn wollte sie unabhängig ___ ihren Eltern sein.',
              options: ['an', 'mit', 'von'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B1Lesson.nounVerb,
              question: 'Man sollte auf ältere Menschen Rücksicht ___.',
              options: ['nehmen', 'stellen', 'machen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B1Lesson.relativePrepositions,
              question:
                  'Das ist das Ladekabel, ___ dem ich mein Handy auflade.',
              options: ['für', 'in', 'mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B1Lesson.relativeGenitive,
              question: 'Der Autor, ___ Roman ich gerade lese, kommt aus Graz.',
              options: ['dessen', 'deren', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B1Lesson.relativeWoWas,
              question:
                  'Alles, ___ er über die Wohngegend erzählt hat, stimmt.',
              options: ['das', 'was', 'wo'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B1Lesson.unrealConditions,
              question: 'Wenn alle weniger Fleisch essen würden, ___ es weniger Treibhausgase.',
              options: ['gäbe', 'gab', 'gibt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B1Lesson.pastSubjunctive,
              question:
                  'Schade! Du ___ diese Gelegenheit nicht versäumen sollen.',
              options: ['wärst', 'hättest', 'würdest'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B1Lesson.adjectivalNouns,
              question: 'Die Beratung für ___ findet jeden Dienstag statt.',
              options: ['Arbeitsloser', 'Arbeitsloses', 'Arbeitslose'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Wer trotz der Gefahr anderen hilft, ist …',
              options: ['feige', 'tapfer', 'eitel'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B1Lesson.relativeDative,
              question: 'Einen Menschen toll finden und so sein wollen wie er heißt: ihn …',
              options: ['bestrafen', 'warnen', 'bewundern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B1Lesson.participles,
              question: 'Pfeffer und Zimt sind …',
              options: ['Hülsenfrüchte', 'Gewürze', 'Getränke'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B1Lesson.statePassive,
              question: 'Was klebt man im Wohnzimmer an die Wand?',
              options: ['die Tapete', 'die Säge', 'den Dübel'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B1Lesson.passiveProcesses,
              question: 'Der Müll, den man nicht mehr verwenden kann, kommt auf die …',
              options: ['Bühne', 'Deponie', 'Vorlesung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B1Lesson.advice,
              question: 'Wer gibt anderen beruflich Tipps?',
              options: ['der Gast', 'der Dieb', 'der Berater'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B1Lesson.infinitive,
              question: 'Wer passt am Abend auf die Kinder auf, wenn die Eltern ausgehen?',
              options: ['der Babysitter', 'der Verkäufer', 'der Bürgermeister'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B1Lesson.nounFormation,
              question: 'Frauen und Männer haben die gleichen Rechte. Das nennt man …',
              options: [
                'Höflichkeit',
                'Gleichberechtigung',
                'Arbeitslosigkeit',
              ],
              answer: 1,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 12),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Die Frau, die den Regenschirm neu erfand',
              body: 'Schon mit neun Jahren baute Marta Lindner in der Werkstatt ihres Vaters kleine Maschinen. In ihrem Elternhaus war das normal: Ihre Eltern wollten sie nicht immer nur behüten, sie durfte alles ausprobieren. Nach der Schule machte sie eine Lehre als Mechanikerin. In der Berufsschule war sie das einzige Mädchen. Später kam ihr die Idee für ihre bekannteste Erfindung: einen Regenschirm, der auch bei starkem Wind nicht kaputtgeht. Zuerst lachten alle darüber. Heute wird der Schirm in dreißig Länder verkauft. Das Erbe ihrer Eltern, ein großes Haus, schenkte sie der Stadt. Auch die alte Werkstatt ist heute renoviert und als Museum geöffnet.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B1Lesson.pastRegular,
              statement: 'Marta durfte als Kind viel ausprobieren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B1Lesson.sentenceStructure,
              statement: 'In der Berufsschule lernten viele Mädchen mit Marta.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B1Lesson.genitive,
              statement: 'Marta wohnt heute im großen Haus ihrer Eltern.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B1Lesson.statePassive,
              statement: 'Die alte Werkstatt wird gerade renoviert.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Tipps für weniger Autos',
              body: 'Das eigene Auto steht meistens nur herum. Dabei gibt es gute andere Möglichkeiten. Beim Carsharing bezahlt man nur, wenn man wirklich fährt. Wer jeden Tag zur Arbeit muss, kann eine Fahrgemeinschaft gründen: Vier Kollegen, ein Auto, ein Viertel der Kosten. Das ist nicht nur billiger, sondern auch besser für das Klima. Für die Energiewende im Verkehr braucht es aber auch die Regierung. Eine Politikerin aus Bremen meint: „Die Erderwärmung wartet nicht auf uns.“ Manche sind dagegen, weil sie am Stadtrand wohnen, wo selten ein Bus fährt. Das ist ein wichtiges Argument.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B1Lesson.compounds,
              question: 'Was ist der Vorteil von Carsharing?',
              options: [
                'Man bekommt ein neues Auto.',
                'Man muss nie tanken.',
                'Man zahlt nur für die Fahrt.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B1Lesson.reportedSpeech,
              question: 'Was sagt die Politikerin?',
              options: [
                'Bremen braucht mehr Straßen.',
                'Man muss schnell etwas tun.',
                'Autos sind kein Problem.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B1Lesson.relativeWoWas,
              question: 'Welches Problem gibt es am Stadtrand?',
              options: [
                'Es gibt keine Parkplätze.',
                'Es ist dort zu laut.',
                'Es fahren wenige Busse.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Beratung für Arbeitslose',
              body: 'Sie suchen schon lange eine Stelle? Unsere Beraterin Frau Yildiz hilft Ihnen gern. Wir helfen bei Bewerbungen und erklären, welche Kurse in Frage kommen. Für Arbeitslose ist die Beratung kostenlos. Auch Angehörige dürfen mitkommen. Bitte bringen Sie Ihren Lebenslauf mit. Wichtig: Für Fragen zum Geld liegt die Zuständigkeit beim Amt, nicht bei uns. Wir haben montags bis donnerstags geöffnet. Ein Termin ist nicht nötig, aber es ist vernünftig, vorher anzurufen. Im Haus gibt es auch eine Tagesmutter für Ihre Kinder.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B1Lesson.adjectivalNouns,
              statement: 'Arbeitslose müssen für die Beratung nichts bezahlen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B1Lesson.advice,
              statement: 'Frau Yildiz hilft bei der Suche nach Arbeit.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B1Lesson.infinitive,
              statement: 'Man kann seine Kinder nicht mitbringen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B1Lesson.nounVerb,
              statement: 'Am Freitag ist die Beratung geöffnet.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Aus der Schlagzeile von gestern',
              body: '„Präsidentin stürzt auf Treppe!“ So hieß gestern die Schlagzeile einer Zeitung. Ein Augenzeuge, der angeblich daneben gestanden hatte, wollte alles genau berichten. Heute ist klar: Die Geschichte stimmt nicht. Die Präsidentin war gestern gar nicht im Land. Vermutlich wollte die Zeitung nur mehr Leser bekommen. In der Mediathek des Fernsehsenders kann man sehen, wo die Präsidentin wirklich war: Sie besuchte mit ihrem Lebenspartner eine Hochschule in Oslo und kletterte auf den Turm des alten Doms, obwohl sie Höhenangst hat, und ohne auszurutschen. „Ich bewundere ihre Ruhe“, sagte ein Student.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B1Lesson.daWoCompounds,
              question:
                  'Wo kann man sehen, was die Präsidentin gestern machte?',
              options: ['im Theater', 'in der Mediathek', 'in der Zeitung'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B1Lesson.assumptions,
              question: 'Warum schrieb die Zeitung das wahrscheinlich?',
              options: [
                'Sie wollte mehr Leser.',
                'Sie hatte ein Foto.',
                'Sie mag die Präsidentin.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B1Lesson.pastPerfect,
              question: 'Was stimmt über die Präsidentin?',
              options: [
                'Sie ist auf der Treppe ausgerutscht.',
                'Sie ist nicht gestürzt.',
                'Sie liegt im Krankenhaus.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B1Lesson.genitiveOrVon,
              question: 'Was besichtigte sie?',
              options: ['einen Dom', 'ein Schloss', 'ein Museum'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Meinung: Ist das gerecht?',
              body: 'In meiner Firma gibt es jeden Sommer fünf Praktikanten. Sie arbeiten acht Stunden am Tag, aber das Praktikum ist unbezahlt. Ich finde das nicht gerecht. Wer arbeitet, soll Geld bekommen! Der Chef sagt, dass ein Praktikum schon ein Luxus ist, weil die Arbeitslosigkeit hoch ist. Ich sehe das anders. Wertschätzung zeigt man auch mit Geld. Man muss nicht feige sein: Redet mit dem Chef! Wir haben es gemacht, und seit Mai bekommen alle Praktikanten 600 Euro.\nSabine, 34',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B1Lesson.adjectiveFormation,
              question: 'Was war das Problem in der Firma?',
              options: [
                'Niemand wollte dort arbeiten.',
                'Praktikanten bekamen kein Geld.',
                'Es gab zu viele Überstunden.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B1Lesson.adjectiveEndings,
              question: 'Was rät Sabine den Lesern?',
              options: [
                'nichts zu sagen',
                'sofort zu kündigen',
                'mit dem Chef zu sprechen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B1Lesson.wishes,
              question: 'Was passierte im Mai?',
              options: [
                'Die Praktikanten bekamen Geld.',
                'Der Chef ging weg.',
                'Die Praktikanten mussten gehen.',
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
          instruction: 'استمع، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Wie endet die Geschichte?'),
                ListeningLine(
                  'Der Prinz heiratet am Ende doch die Bäckerin.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B1Lesson.pastIrregular,
                question: 'Wen heiratet der Prinz?',
                options: ['niemanden', 'die Bäckerin', 'die Königin'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie lange hast du gebraucht, um dich einzuleben?',
                ),
                ListeningLine(
                  'Ungefähr ein Jahr. Ich konnte mich nur langsam einleben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B1Lesson.timeClauses,
                question: 'Wie lange dauerte es?',
                options: ['gar nicht lange', 'einen Monat', 'ein Jahr'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Statt des Busses fährt heute ein Taxi. Es wartet vor dem Bahnhof.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B1Lesson.genitivePrepositions,
                question: 'Womit kann man heute fahren?',
                options: ['mit dem Taxi', 'mit dem Bus', 'mit dem Zug'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Nachrichten berichten von einem Feuer in der Altstadt. Es gab keine Verletzten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B1Lesson.passivePast,
                question: 'Worum geht es?',
                options: ['um einen Unfall', 'um ein Fest', 'um ein Feuer'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Haben Sie eine Erlaubnis, hier zu parken?'),
                ListeningLine('Ja, der Zettel liegt im Auto.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B1Lesson.passiveModal,
                question: 'Wo ist die Erlaubnis?',
                options: ['zu Hause', 'im Auto', 'im Büro'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Durch Recycling wird aus alten Flaschen neues Glas gemacht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B1Lesson.passiveProcesses,
                question: 'Was entsteht aus alten Flaschen?',
                options: ['neues Glas', 'Papier', 'Strom'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, ich habe eine Reklamation. Diese Schuhe sind nach einer Woche kaputt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B1Lesson.ohneStatt,
                question: 'Was ist das Problem?',
                options: [
                  'Die Schuhe waren zu teuer.',
                  'Die Schuhe sind zu klein.',
                  'Die Schuhe sind kaputt.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was isst du da?'),
                ListeningLine(
                  'Rohkost: Karotten und Gurken. Ich möchte mich gesünder ernähren.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B1Lesson.jeDesto,
                question: 'Was isst die Person?',
                options: [
                  'rohes Gemüse',
                  'ein Stück Kuchen',
                  'eine heiße Suppe',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Zwiebeln schälen, klein schneiden und mit den Gewürzen in die Pfanne geben!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B1Lesson.participles,
                question: 'Wo hört man das?',
                options: [
                  'am Bahnhof',
                  'in einer Kochsendung',
                  'im Krankenhaus',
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
                ListeningLine('Wie soll ich anfangen?'),
                ListeningLine(
                  'Schreib „Sehr geehrte Frau Doktor Kaiser“. Du kennst sie ja nicht.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B1Lesson.textConnectors,
                statement: 'Die beiden schreiben an eine gute Freundin.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe keine Kraft mehr.'),
                ListeningLine('Komm, noch fünf Minuten!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B1Lesson.obwohl,
                statement: 'Die Person ist müde.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Verbrauch dieser Waschmaschine ist sehr niedrig, deshalb kostet sie etwas mehr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B1Lesson.consequence,
                statement: 'Die Maschine braucht wenig Strom.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir haben uns letztes Jahr getrennt. Die Scheidung war im März.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B1Lesson.verbsPrepAcc,
                statement: 'Das Paar ist noch zusammen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ob wir grillen, muss vom Wetter abhängen. Bei Regen bleiben wir drinnen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B1Lesson.verbsPrepDat,
                statement: 'Bei Regen wird nicht draußen gegrillt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich hätte auf dich hören sollen. Das Auto war wirklich schlecht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B1Lesson.pastSubjunctive,
                statement: 'Die Person hat das Auto nicht gekauft.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich fahre mit drei Nachbarn zusammen zur Arbeit. Wir teilen uns das Benzin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B1Lesson.compounds,
                statement: 'Die Person fährt allein zur Arbeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit März bin ich arbeitslos, aber nächste Woche habe ich ein Gespräch bei einer Bank.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B1Lesson.adjectiveFormation,
                statement: 'Die Person hat bald ein Gespräch bei einer Bank.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin dagegen, dass Kinder im Restaurant ihr Handy benutzen. Man soll miteinander reden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B1Lesson.arguments,
                statement:
                    'Die Person möchte im Restaurant keine Handys für Kinder.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

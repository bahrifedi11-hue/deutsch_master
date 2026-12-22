import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 1 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam = LevelExam(
  id: 'b2-level-exam',
  levelCode: 'B2',
  number: 1,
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
              lessonId: B2Lesson.temporalClauses,
              question: '___ ich in Zürich ankomme, rufe ich dich an.',
              options: ['Bevor', 'Sobald', 'Bis'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.seinZu,
              question: 'Der Notausgang ist immer frei ___.',
              options: ['gehalten', 'halten', 'zu halten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Wir können das Auto auch später versichern, ___, wir fahren heute noch los.',
              options: ['vorausgesetzt', 'sofern', 'es sei denn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.konjunktivOnePresent,
              question:
                  'Der Korrespondent berichtete, die Lage ___ wieder ruhig.',
              options: ['sei', 'seien', 'sein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.subjectivePast,
              question:
                  'Der Fund ist sehr klein. Es ___ ein Ring gewesen sein.',
              options: ['hatte', 'wollte', 'könnte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Die Strömung war zu stark, ___ dass man dort hätte schwimmen können.',
              options: ['als', 'so', 'ohne'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.nominalCausal,
              question: '___ der guten Ernte stieg der Gewinn der Bauern.',
              options: ['Infolge', 'Obwohl', 'Weil'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: '___ Teilnehmern musste der Kurs leider ausfallen.',
              options: ['Weil', 'Mangels', 'Dank'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Das von einem reichen Investor ___ Haus steht seit Jahren leer.',
              options: ['kaufende', 'gekauft', 'gekaufte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Die Zwillinge müssen ___ Vater ähnlich sehen, denn der Mutter gleichen sie nicht.',
              options: ['ihren', 'ihrem', 'ihr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.verbsPrepTwo,
              question: '___ diesem Thema muss die Regierung sich befassen.',
              options: ['Über', 'An', 'Mit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.negation,
              question: 'Den Schlüssel konnte ich ___ finden.',
              options: ['niemand', 'nirgendwo', 'nichts'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Es war ihr Entschluss, nach Island ___.',
              options: ['zu ziehen', 'gezogen worden zu sein', 'ziehen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.concessiveConditional,
              question: '___ alle niedergeschlagen sind, geben wir nicht auf.',
              options: ['Damit', 'Weil', 'Selbst wenn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.modalClauses,
              question: 'Die Suppe schmeckt gut, ___ ein Geschmacksverstärker drin ist.',
              options: ['ohne dass', 'ohne zu', 'anstatt zu'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.functionsOfEs,
              question: 'Durch den Orkan fielen viele Bäume um. ___ kam auch zu Stromausfällen.',
              options: ['Das', 'Es', 'Man'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: B2Lesson.passiveAllTenses,
              question: 'Nach einer Krankheit langsam wieder gesund werden: Das heißt …',
              options: ['erkranken', 'genesen', 'entziehen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.adversativeClauses,
              question:
                  'Die Wohnung hat keine Treppen und breite Türen. Sie ist …',
              options: ['abenteuerlustig', 'gleichgültig', 'altersgerecht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Einen Brief in viele kleine Stücke reißen: Das heißt, ihn zu …',
              options: ['verfahren', 'zerreißen', 'missachten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wer glaubt, dass alles gut wird, ist …',
              options: ['optimistisch', 'egoistisch', 'chronisch'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.nounsFromAdjectives,
              question:
                  'Wie viele Meter ist der Berg hoch? Man fragt nach der …',
              options: ['Höhe', 'Tiefe', 'Breite'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.idioms,
              question:
                  '„Das Fest wird wohl ins Wasser fallen“ bedeutet: Das Fest …',
              options: [
                'ist an einem See.',
                'wird sehr lustig.',
                'findet nicht statt.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.shorteningCompounds,
              question: 'Der Euro ist in vielen Ländern Europas die …',
              options: ['Währung', 'Verfassung', 'Sprache'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Wer hilft Verletzten direkt nach einem Unfall?',
              options: ['der Sanitäter', 'der Personaler', 'der Doktorand'],
              answer: 0,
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
              heading: 'Die Frau hinter dem gelben Haus',
              body: 'Fünfzehn Jahre lang wusste niemand, wer die abstrakten Bilder am gelben Haus in Lindau gemalt hatte. Jetzt kennt man die Malerin: Es ist die 71-jährige Hanne Rieger. „Ich male am liebsten abstrakt“, sagt sie, „denn so sieht jeder etwas anderes.“ Mit dem Malen begann sie erst nach ihrem Rücktritt als Geschäftsführerin einer großen Firma. Einen Kurs in der Erwachsenenbildung fand sie sinnvoll, aber zu kurz. Also übte sie allein weiter. Verkaufen will sie ihre Bilder nicht. „Sie sollen auf der Straße bleiben und mich überdauern“, sagt die weise alte Dame und lacht. „Wer Kunst sehen will, soll keinen Eintritt bezahlen müssen.“ Die Stadt möchte nun eine Förderung für weitere Hauswände geben.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.extendedParticipleTwo,
              statement: 'Frau Rieger hat früher eine Firma geleitet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.registerSummary,
              statement: 'In einem Kurs hat sie alles Wichtige gelernt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.apposition,
              statement: 'Die Stadt will Geld für neue Bilder geben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.nominalTemporal,
              statement: 'Man kann ihre Bilder in einem Geschäft kaufen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Neue Nachbarn aus aller Welt',
              body: 'Als Tomás und Ines ihre Tochter Lea abholten, war sie zwei Jahre alt. Die Adoption hatte vier Jahre gedauert. „Die Bearbeitung unserer Papiere nahm kein Ende“, erinnert sich Ines, „und ohne unsere Rechtsanwältin hätten wir es nicht geschafft.“ Am Anfang schlief Lea kaum und sprach kein Wort. Heute ist sie sechs, hat viel Temperament und erzählt allen im Haus, dass sie zwei Geburtstage hat: den echten und den Tag ihrer Ankunft. „Ich fühle mich bei euch geborgen“, sagte sie neulich. Das Wort hatte sie in einem Buch gehört. Die Eltern haben viel gelernt: „Man lernt voneinander, jeden Tag. Und man braucht Geduld.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.middleField,
              question: 'Was war vor der Adoption schwierig?',
              options: [
                'Lea wollte nicht mitkommen.',
                'Alles dauerte sehr lange.',
                'Die Anwältin war krank.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Wie war Lea am Anfang?',
              options: [
                'Sie redete den ganzen Tag.',
                'Sie schlief immer.',
                'Sie war sehr still.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.reflexiveDative,
              question: 'Was feiert Lea zweimal im Jahr?',
              options: [
                'den Namenstag ihrer Mutter',
                'ihren Geburtstag',
                'das neue Jahr',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Kein Netz, kein Problem?',
              body: 'Immer mehr Menschen halten ihr Handy am Tag länger als vier Stunden in der Hand. Das zeigt eine Grafik, die gestern veröffentlicht wurde. Jeder dritte Befragte hat Angst, etwas zu verpassen. Ist das schon eine Sucht? Der Arzt Paul Sieber rät zur Vorsicht: „Nicht jeder, der viel tippt, ist krank. Aber wer den Kopf in den Sand stecken will und sagt: Ich könnte jederzeit aufhören, der sollte es einmal probieren.“ Eltern sollten ihren Kindern das Handy nicht einfach entziehen, sondern feste Zeiten ausmachen. Und sie sollten selbst ein Vorbild sein. In seiner eigenen Familie liegen beim Essen alle Handys in einer Kiste, auch seins.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.describingGraphs,
              statement: 'Alle Befragten haben Angst, etwas zu verpassen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.opinionEssay,
              statement: 'Für Dr. Sieber ist jeder, der oft tippt, krank.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.generalizingRelative,
              statement: 'Eltern sollen mit ihren Kindern Regeln vereinbaren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.citingSources,
              statement: 'Bei Familie Sieber gibt es am Esstisch keine Handys.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Dorf wird wieder groß',
              body: 'Noch vor zehn Jahren schien die Gemeinde Altwies zu schrumpfen: Die Schule hatte geschlossen, der Bus fuhr nur zweimal am Tag. Das ganze Tal war nur noch dünn besiedelt. Dann hatte die Bürgermeisterin eine Idee. Wer ein altes Haus renovierte, bekam das Grundstück fast geschenkt. Es kamen junge Familien, ein Bäcker und sogar ein Doktorand, der hier in Ruhe schreiben wollte. Der wichtigste Meilenstein war die neue Schule. „Wir wollten unser Dorf voranbringen“, sagt die Bürgermeisterin, „und das kann man nur zusammen.“ Heute gibt es ein neues Problem: Es fehlen Parkplätze.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.causalClauses,
              question: 'Wie sah es vor zehn Jahren in Altwies aus?',
              options: [
                'Immer weniger Menschen lebten dort.',
                'Es gab zu viele Kinder.',
                'Das Dorf baute viele neue Häuser.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.futureTwo,
              question: 'Wie bekam das Dorf neue Einwohner?',
              options: [
                'Der Bus wurde kostenlos.',
                'Die Mieten wurden verboten.',
                'Grundstücke waren sehr billig.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.nominalConditional,
              question: 'Warum kam der Doktorand nach Altwies?',
              options: [
                'Er wollte dort Lehrer werden.',
                'Er suchte ein großes Labor.',
                'Er suchte einen ruhigen Ort.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Welches Problem gibt es heute?',
              options: [
                'Die Schule hat geschlossen.',
                'Man findet keinen Platz für das Auto.',
                'Der Bäcker ist weggezogen.',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Richtigstellung der Redaktion',
              body: 'In unserer Ausgabe vom 4. Mai haben wir berichtet, die Firma Nordbrot habe zu wenig Steuern bezahlt. Das war falsch. Ein ähnlicher Markenname hat zu der Verwechslung geführt. Guter Journalismus macht Fehler, aber er versteckt sie nicht. Deshalb folgt hier die Richtigstellung: Nordbrot hat alle Steuern bezahlt. Auch das Gütesiegel für Bio-Mehl trägt die Firma zu Recht. Wir bitten um Entschuldigung.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.reportedSubstitutes,
              question: 'Was war der Grund für den Fehler?',
              options: [
                'Ein Computer war kaputt.',
                'Zwei Namen waren fast gleich.',
                'Die Firma hatte gelogen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.comparisons,
              question: 'Was stimmt über Nordbrot?',
              options: [
                'Die Firma schuldet noch Steuern.',
                'Die Firma darf das Siegel benutzen.',
                'Die Firma verkauft kein Mehl.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Was möchte die Zeitung mit dem Text?',
              options: [
                'für Brot werben',
                'eine neue Firma vorstellen',
                'einen Fehler korrigieren',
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
          instruction: 'استمع، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ihr Paket konnten wir heute leider nicht zustellen. Sie können es ab morgen gegen ein Entgelt von zwei Euro liefern lassen oder kostenlos in der Filiale abholen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.receivePassive,
                question: 'Was kostet nichts?',
                options: [
                  'das Paket in der Filiale holen',
                  'die Lieferung am nächsten Tag',
                  'beides',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum geht das Licht an, wenn ich komme?'),
                ListeningLine(
                  'Da oben ist ein Sensor. Er merkt, dass sich jemand bewegt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.lassenSich,
                question: 'Warum geht das Licht an?',
                options: [
                  'Jemand drückt auf einen Schalter.',
                  'Ein Gerät merkt die Bewegung.',
                  'Es ist immer an.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hast du seine Mimik gesehen? Er wollte lächeln, aber er war wütend.',
                ),
                ListeningLine(
                  'Ja, und ich sah ihn erröten, als sein Chef kam.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.asIf,
                question: 'Wie fühlte sich der Mann wirklich?',
                options: ['Er war böse.', 'Er war fröhlich.', 'Er war müde.'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Personaler möchte Sie gern kennenlernen. Passt Ihnen Dienstag um zehn?',
                ),
                ListeningLine(
                  'Dienstag geht leider nicht, aber Mittwoch.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.reportedQuestions,
                question: 'Worum geht es?',
                options: [
                  'um ein Vorstellungsgespräch',
                  'um einen Arzttermin',
                  'um eine Prüfung',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir veranstalten im Juni ein Konzert im Park. Es werden drei Bands auftreten, und der Eintritt ist frei.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.impersonalPassive,
                question: 'Was erfährt man über das Konzert?',
                options: [
                  'Es findet in einer Halle statt.',
                  'Es kostet nichts.',
                  'Es spielt nur eine Band.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hat er etwas zugegeben?'),
                ListeningLine(
                  'Zuerst nicht. Aber nach drei Stunden wollte er endlich alles gestehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.konjunktivOnePast,
                question: 'Was tat der Mann am Ende?',
                options: [
                  'Er lief weg.',
                  'Er sagte gar nichts.',
                  'Er sagte die Wahrheit.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du den Mann im Film verstehen?'),
                ListeningLine(
                  'Nein, solche Schauspieler nuscheln eben. Machen wir die Untertitel an!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.modalParticles,
                question: 'Was ist das Problem?',
                options: [
                  'Man versteht den Schauspieler schlecht.',
                  'Der Film ist zu lang.',
                  'Der Ton ist aus.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du deine ganze Rede auswendig gelernt?'),
                ListeningLine(
                  'Nein, auf der Stichwortkarte stehen fünf Wörter. Das reicht mir.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.presentations,
                question: 'Was hilft der Person beim Reden?',
                options: [
                  'der ganze Text',
                  'ein Freund im Publikum',
                  'ein paar Wörter auf Papier',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwei Läufer dürfen beim Rennen am Sonntag nicht starten. Der Grund: Doping. Die Fans wollen die anderen Läufer trotzdem anfeuern.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.afterField,
                question: 'Warum dürfen die zwei Läufer nicht starten?',
                options: [
                  'Sie haben verbotene Mittel genommen.',
                  'Sie sind verletzt.',
                  'Sie sind zu spät gekommen.',
                ],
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
                ListeningLine('Wo bleibt Jan denn?'),
                ListeningLine(
                  'Er hat geschrieben, dass sie sich verspäten. Der Zug steht noch in Ulm.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.temporalClauses,
                statement: 'Jan ist schon angekommen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Frau am Telefon wollte vortäuschen, dass sie von der Bank ist. Ich habe sofort aufgelegt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.subjectiveSollenWollen,
                statement: 'Die Person hat der Frau nicht geglaubt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir senden jetzt eine Stunde Musik ohne Unterbrechung. Die Nachrichten kommen danach.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.prefixesVariable,
                statement: 'In der nächsten Stunde hört man auch Nachrichten.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was macht ihr in Prag?'),
                ListeningLine(
                  'Wir wollen die Stadt zu Fuß erkunden, ganz ohne Plan.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                statement: 'Die beiden haben eine geführte Tour gebucht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das neue Programm ist gut, und die Benutzeroberfläche ist so einfach, dass sogar mein Opa sie versteht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.lassenSich,
                statement: 'Das Programm ist leicht zu bedienen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Verspätung wird zur Folge haben, dass wir unser Geld zurückverlangen. Bitte antworten Sie bis Freitag.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.formalComplaintTwo,
                statement: 'Die Person ist mit der Leistung zufrieden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Tanz doch mit!'),
                ListeningLine(
                  'Ich habe da eine Hemmung, wenn alle zuschauen.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.negation,
                statement: 'Die Person tanzt nicht gern vor anderen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kinder unter zwölf Jahren dürfen hier nur baden, wenn Erwachsene sie beaufsichtigen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.seinZu,
                statement: 'Ein zehnjähriges Kind darf hier allein baden.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er hat meinen Geburtstag vergessen, aber für mich ist das keine große Kränkung. Er vergisst alles.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.infinitivePerfectPassive,
                statement: 'Die Person nimmt es ihm nicht übel.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

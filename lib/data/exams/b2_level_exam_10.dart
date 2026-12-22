import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam10 = LevelExam(
  id: 'b2-level-exam-10',
  levelCode: 'B2',
  number: 10,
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
              question: '___ meines Ruhestands habe ich endlich einen eigenen Rhythmus.',
              options: ['Seitdem', 'Seit Beginn', 'Sobald'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.concessiveConnectors,
              question:
                  'Das Angebot kann verlocken, ___ ist es wirklich so gut?',
              options: ['sondern', 'aber', 'obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.passiveAllTenses,
              question: 'Nach der Operation ___ er bis zur Genesung von einem Facharzt betreut.',
              options: ['wird', 'werden', 'hat'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.lassenSich,
              question: 'Die Technik ist noch nicht ausgereift, die Lampen sind aber schon per Handy ___.',
              options: ['steuern', 'gesteuerte', 'steuerbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.receivePassive,
              question: 'Den Schlüssel bekommen Sie an der Rezeption ___.',
              options: ['aushändigen', 'ausgehändigt', 'auszuhändigen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.konjunktivOnePast,
              question: 'Der Zeuge wollte aussagen, er ___ den Mann noch nie gesehen.',
              options: ['sei', 'werde', 'habe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Er ___ im Stau gestanden haben. Das sagt er selbst, aber mich kann er nicht täuschen. Es ist eine Ausrede.',
              options: ['muss', 'kann', 'will'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Er drohte zu ertrinken. Sie hätte ihn beinahe nicht mehr ___.',
              options: ['gerettet', 'retten', 'rettete'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: '___ einer Feier machten sie eine Reise.',
              options: ['Statt dass', 'Anstelle', 'Obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Die Stadt muss endlich Maßnahmen ___.',
              options: ['begreifen', 'stellen', 'ergreifen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.adjectivesCases,
              question: 'Der Sohn soll ___ Onkel stark ähneln: Er ist zu allem fähig.',
              options: ['seinem', 'seinen', 'sein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.reflexiveDative,
              question: 'Die Kinder spielen friedlich ___.',
              options: ['miteinander', 'sich miteinander', 'einander mit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.middleField,
              question:
                  'Er weiß es schon. Ich habe ___ vor zwei Tagen erklärt.',
              options: ['ihm es', 'ihn es', 'es ihm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.negation,
              question: 'Das Essen war keineswegs schlecht, ___ sehr gut.',
              options: ['denn', 'sondern', 'weil'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Sie wollte ihn nicht kränken. Es tut ihr leid, so laut gewesen zu ___.',
              options: ['sein', 'haben', 'werden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.concessiveConditional,
              question:
                  'Selbst wenn die Niedergeschlagenheit groß ist, ___ weiter.',
              options: ['wir machen', 'machen', 'machen wir'],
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
              lessonId: B2Lesson.seinZu,
              question: 'Womit kann man ein kleines Feuer löschen? Mit einem …',
              options: ['Farbstoff', 'Feuerlöscher', 'Schirmherr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Mal früh, mal spät, mal zu Hause arbeiten: Dafür braucht man …',
              options: ['Luftfeuchtigkeit', 'Schwerkraft', 'Flexibilität'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.extendedParticipleTwo,
              question: 'Er malt Bilder. Er ist …',
              options: ['Maler', 'Rechtsanwalt', 'Veranstalter'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.nominalTemporal,
              question: 'Jemandem offiziell ein Amt geben: Das heißt, ihn zu …',
              options: ['verdrängen', 'ernennen', 'ausgraben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.functionsOfEs,
              question: 'Es blitzt, und dann hört man es …',
              options: ['dämmern', 'betonen', 'donnern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.opinionEssay,
              question: 'Wer nicht mehr ohne sein Spiel leben kann, ist …',
              options: ['süchtig', 'gehoben', 'unberührt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question: 'Vorher war es besser. Das ist eine …',
              options: ['Entlastung', 'Verschlechterung', 'Geborgenheit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.idioms,
              question: '„Er wird aus allen Wolken fallen“ bedeutet: Er wird …',
              options: [
                'völlig überrascht sein.',
                'einen Unfall haben.',
                'Fallschirm springen.',
              ],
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
              heading: 'Der schnellste Koch der Alpen',
              body: 'Wenn auf der Hütte von Beat Zumstein die Glocke läutet, bleiben den Gästen zehn Minuten. Dann steht das Essen auf dem Tisch, und zwar für alle. „Wer beim Bestellen lange überlegt, bekommt Suppe“, sagt der Geschäftsführer, Koch und Kellner in einer Person. Sein größter Rückschlag war ein Sturm im Februar 2018, der das Dach wegtrug. Freunde halfen ihm bei der Umsetzung seines Plans: Das neue Dach ist rund. Nun bläst der Wind darüber hinweg. Die Natur rundherum ist fast unberührt. Einen Aufpreis für die Aussicht verlangt Zumstein nicht. Aber wer seinen Müll liegen lässt, muss den Boden wischen. Bisher waren es übrigens nur Erwachsene.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.apposition,
              statement: 'Zumstein kocht und bedient selbst.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.futureTwo,
              statement: 'Ein Sturm hat das Dach der Hütte zerstört.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.adjectiveSuffixesTwo,
              statement: 'Für den schönen Blick bezahlt man extra.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.registerSummary,
              statement: 'Oft müssen Kinder den Boden wischen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Haus wacht auf',
              body: 'Neun Jahre lang war die alte Post in Birkenau leer stehend und traurig anzusehen. Dann kam mit viel Optimismus der Verein „Offene Tür“. Wer übermütig sein will, sagte die Vorsitzende, der müsse jetzt mitmachen. Heute gibt es dort eine Dauerausstellung über Briefmarken, ein Café und einen Raum, in dem man Kleider tauscht. Vereine und Künstler fördern sich hier gegenseitig. Den Rechtsanwalt im ersten Stock hat niemand geplant: Er kam wegen eines Vertrags und blieb wegen des Apfelkuchens. „Wir wollen Leute motivieren, die sonst allein zu Hause sitzen“, sagt die Vorsitzende. Mit Erfolg: Samstags findet man kaum noch einen Stuhl.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.extendedParticipleOne,
              question: 'Was war das Haus früher?',
              options: ['eine Post', 'ein Café', 'eine Schule'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.formalComplaintTwo,
              question: 'Warum blieb der Anwalt?',
              options: [
                'Ihm schmeckte der Kuchen.',
                'Er fand keine andere Wohnung.',
                'Er sammelte Briefmarken.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wen möchte der Verein erreichen?',
              options: ['nur Künstler', 'reiche Sammler', 'einsame Menschen'],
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
              heading: 'Mehr Stadt, weniger Land',
              body: 'Die Verstädterung nimmt zu. Schon heute lebt weltweit mehr als die Hälfte der Menschen in Städten. Für das Jahr 2050 zeigt unsere Karte noch größere Zahlen, in manchen Regionen sogar eine Verdopplung. In fast jedem Mitgliedsstaat der EU wächst vor allem die Hauptstadt. Viele Städte müssen sich einsetzen, damit alle Platz finden. Architektin Lin meint: „Hohe Häuser allein helfen keineswegs. Menschen brauchen Bänke, Bäume und Brunnen.“ Sie hat eine Stichprobe gemacht: An einem Platz mit Bänken blieben die Leute elfmal länger als an einem ohne. Ihr Chef sei beim Zählen eingeschlafen, erzählt sie. Auf einer Bank.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: B2Lesson.causalClauses,
              statement:
                  'Weltweit leben mehr Menschen in Städten als auf dem Land.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.shorteningCompounds,
              statement: 'In der EU schrumpfen die Hauptstädte.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.citingSources,
              statement: 'An Plätzen mit Bänken bleiben die Menschen länger.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.verbsPrepTwo,
              statement: 'Frau Lin findet, dass hohe Häuser genügen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Regeln für unser Freibad',
              body: '1. Kinder unter acht Jahren dürfen nur unter Aufsicht ins Wasser. 2. Vom Rand zu springen ist verboten. Kein Sprung ist einen Unfall wert. 3. Bei Gewitter verlassen Sie bitte sofort das Becken. 4. Glasflaschen sind auf der Wiese nicht erlaubt. 5. Unser Rettungsdienst sitzt am roten Turm. Er hilft Ihnen gern, ist aber kein Babysitter. 6. Ballspiele sind auf der Wiese hinter dem Kiosk erlaubt. Dort gilt nur eine Spielregel: Wer den Ball ins Wasser schießt, kauft Eis für alle.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r12',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Wo findet man Hilfe?',
              options: ['hinter dem Kiosk', 'am roten Turm', 'auf der Wiese'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.afterField,
              question: 'Wo darf man Ball spielen?',
              options: ['im Becken', 'hinter dem Kiosk', 'am Rand des Beckens'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.functionsOfEs,
              question: 'Was muss man bei Gewitter tun?',
              options: [
                'im Wasser bleiben',
                'aus dem Wasser kommen',
                'den Turm hinaufsteigen',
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
              heading: 'Was der Wind erzählt',
              body: 'In der Bibliothek von Marrau liegt eine Schriftrolle, die niemand lesen kann. Manche sehen darin die Weisheit eines alten Volkes, andere eine Einkaufsliste. Der alte Bibliothekar lächelt über das Gerede. „Vielleicht steht da: Bitte Ruhe“, sagt er. Der Gesichtsausdruck und die Haltung der Besucher sind dabei immer gleich: Erst staunen sie, dann lachen sie.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.subjectivePast,
              question: 'Was ist das Problem mit der Schriftrolle?',
              options: [
                'Niemand findet sie.',
                'Sie ist verbrannt.',
                'Niemand versteht sie.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.generalizingRelative,
              question: 'Was denken manche über den Text?',
              options: [
                'Er ist ein Gedicht über den Wind.',
                'Er ist ganz neu.',
                'Er enthält altes Wissen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.nounsFromAdjectives,
              question: 'Wie reagiert der Bibliothekar auf die Leute?',
              options: ['mit Wut', 'mit einem Lächeln', 'mit Angst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.asIf,
              question: 'Was machen die Besucher zuerst?',
              options: [
                'Sie wundern sich.',
                'Sie schlafen ein.',
                'Sie bezahlen.',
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
                ListeningLine(
                  'Im Versicherungsfall rufen Sie bitte diese Nummer an. Halten Sie Papier und Stift bereit!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.conditionalClauses,
                question: 'Wann soll man anrufen?',
                options: [
                  'wenn ein Schaden passiert ist',
                  'wenn man eine Karte kaufen will',
                  'jeden Montag',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Auftritt beginnt um acht.'),
                ListeningLine('Und der Sänger?', voice: 1),
                ListeningLine('Der sitzt noch in der Badewanne.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.impersonalPassive,
                question: 'Was ist das Problem?',
                options: [
                  'Die Karten sind ausverkauft.',
                  'Das Licht ist kaputt.',
                  'Der Sänger ist noch nicht da.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach seiner Äußerung über das Wetter in England bekam der Minister 400 Regenschirme geschenkt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.konjunktivOnePresent,
                question: 'Was bekam der Minister?',
                options: [
                  'viele Briefe',
                  'viele Schirme',
                  'ein Ticket nach England',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich möchte etwas klarstellen: Der Kuchen war schon weg, als ich kam.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.reportedSubstitutes,
                question: 'Was meint die Person?',
                options: [
                  'Sie hat den Kuchen gebacken.',
                  'Sie hat den Kuchen nicht gegessen.',
                  'Sie möchte Kuchen kaufen.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Unser Umsatz ist im Juli stark gestiegen.'),
                ListeningLine('Kein Wunder, wir verkaufen ja Eis.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.nominalCausal,
                question: 'Warum war der Juli gut?',
                options: [
                  'Es war Sommer.',
                  'Es gab mehr Personal.',
                  'Die Preise waren niedriger.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wovon handelt deine Abschlussarbeit?'),
                ListeningLine(
                  'Von Schnecken. Ich komme nur langsam voran.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.nominalConditional,
                question: 'Worüber schreibt die Person?',
                options: ['über Autos', 'über Städte', 'über Tiere'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Dieser Staubsauger ist Testsieger.'),
                ListeningLine(
                  'Kann er auch leise sein? Mein Hund hat Angst.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.comparisons,
                question: 'Was ist der Kundin wichtig?',
                options: [
                  'dass das Gerät klein ist',
                  'dass das Gerät nicht laut ist',
                  'dass das Gerät rot ist',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Mein neues Hörgerät ist eine große Entlastung.'),
                ListeningLine(
                  'Für mich auch, Schatz! Ich muss nicht mehr schreien.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.prefixesBeEntEr,
                question: 'Wem hilft das Hörgerät?',
                options: ['beiden', 'nur dem Mann', 'niemandem'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf dieser Folie sehen Sie nichts. Das ist Absicht. Bitte schließen Sie jetzt die Augen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.presentations,
                question: 'Was sollen die Leute tun?',
                options: [
                  'den Text lesen',
                  'den Raum verlassen',
                  'die Augen zumachen',
                ],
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
                  'Mein Vater ist seit einem Jahr im Ruhestand. Er hat jetzt noch weniger Zeit als früher.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.adversativeClauses,
                statement: 'Der Vater langweilt sich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wie lautet eine höfliche Umschreibung für „Das schmeckt nicht“?',
                ),
                ListeningLine('„Es ist interessant.“', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.prefixesVariable,
                statement:
                    '„Es ist interessant“ kann eine versteckte Kritik sein.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist halt so: Kaum wäscht man das Auto, regnet es.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.modalParticles,
                statement: 'Die Person ärgert sich über den Regen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Oma färbt die Eier mit Zwiebeln. Dadurch, dass sie lange kochen, werden sie dunkelrot.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.modalClauses,
                statement: 'Oma benutzt für die Eier Gemüse.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nur jeder dritte Spieler ist Amateur, aber gerade der schoss das Tor.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.describingGraphs,
                statement: 'Das Tor schoss ein Spieler, der kein Profi ist.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher fand man kurze Röcke unsittlich. Meine Uroma trug trotzdem einen, sogar auf dem Fahrrad.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.prefixesVerZerMiss,
                statement: 'Die Uroma hielt sich nicht an die Regel.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Botschafterin kam zu Fuß, der Fahrer mit dem leeren Auto hinterher.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.seinZu,
                statement: 'Die Botschafterin fuhr mit dem Auto.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Nächstes Jahr wollen wir ein Kind adoptieren.'),
                ListeningLine(
                  'Dann sollten wir euch wohl die Daumen drücken!',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.idioms,
                statement: 'Der Freund wünscht dem Paar Glück.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war das Hotel?'),
                ListeningLine(
                  'Empfehlenswert, wenn man gern um fünf Uhr vom Hahn geweckt wird.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.adjectiveSuffixesTwo,
                statement:
                    'In der Nähe des Hotels gibt es ein Tier, das laut ist.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

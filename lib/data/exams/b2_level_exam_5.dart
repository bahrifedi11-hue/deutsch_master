import '../../models/exam.dart';
import 'b2_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى B2. محتوى أصلي، والأسماء والأماكن خيالية.
const b2LevelExam5 = LevelExam(
  id: 'b2-level-exam-5',
  levelCode: 'B2',
  number: 5,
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
              lessonId: B2Lesson.causalClauses,
              question: '___ immer mehr Leute wegziehen, gibt es im Dorf viel Leerstand.',
              options: ['Obwohl', 'Da', 'Damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: B2Lesson.concessiveConnectors,
              question: 'Der Slogan ist kurz, er bleibt ___ nicht im Kopf.',
              options: ['jedoch', 'weil', 'sondern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: B2Lesson.adversativeClauses,
              question: 'Sie steht früh auf, ___ er gern bis mittags schläft.',
              options: ['wohingegen', 'sondern', 'aber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: B2Lesson.conditionalClauses,
              question: 'Sie bekommen Schadenersatz, ___ Sie den Schaden sofort melden.',
              options: ['obwohl', 'sofern', 'damit'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: B2Lesson.lassenSich,
              question: 'Diese alte Schrift ist kaum noch ___.',
              options: ['lesen', 'gelesen', 'lesbar'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: B2Lesson.konjunktivOnePast,
              question: 'Man solle seinen Mandanten freisprechen, sagte der Verteidiger. Er ___ niemanden bedroht.',
              options: ['habe', 'sei', 'werde'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: B2Lesson.citingSources,
              question: 'Einer Studie ___ schlafen wir zu wenig.',
              options: ['wegen', 'damit', 'zufolge'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: B2Lesson.unrealConsequence,
              question: 'Der Berg war zu steil, als dass man ihn im Winter hätte bezwingen ___.',
              options: ['können', 'gekonnt', 'konnte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: B2Lesson.nominalCausal,
              question: '___ der Inflation kaufen die Leute weniger.',
              options: ['Weil', 'Aufgrund', 'Obwohl'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: B2Lesson.genitivePrepositionsTwo,
              question: '___ einer Karte erklärte sie uns den Weg.',
              options: ['Anstelle', 'Anhand', 'Zugunsten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: B2Lesson.nounVerbTwo,
              question: 'Wir müssen bis morgen eine Entscheidung ___.',
              options: ['stellen', 'bringen', 'treffen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: B2Lesson.prefixesBeEntEr,
              question: 'Der Regen hat ___, dass alles wieder grün ist.',
              options: ['entwirkt', 'bewirkt', 'gewirkt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: B2Lesson.verbsPrepTwo,
              question: 'Zu wenig Schlaf kann sich auswirken, zum Beispiel ___ die Laune.',
              options: ['an', 'über', 'auf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: B2Lesson.habenZuBrauchen,
              question: 'Du ___ nur zu klingeln, dann komme ich herunter.',
              options: ['brauchst', 'musst', 'sollst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: B2Lesson.concessiveConditional,
              question: 'Wie müde er ___ ist, er liest jeden Abend.',
              options: ['auch', 'doch nicht', 'sondern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: B2Lesson.modalClauses,
              question: 'Das Kind aß die Schokolade auf, ___ dass die Eltern es merkten.',
              options: ['statt', 'ohne', 'indem'],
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
              question: 'Die Creme hilft gegen den Schmerz. Sie soll ihn …',
              options: ['erobern', 'bloßstellen', 'lindern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: B2Lesson.temporalClauses,
              question:
                  'Zwei Dinge passieren im selben Moment. Sie passieren …',
              options: ['zeitgleich', 'dauerhaft', 'umgangssprachlich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: B2Lesson.reportedQuestions,
              question: 'Die ersten Wochen im neuen Job, in denen man alles lernt, heißen …',
              options: ['Grenzkontrolle', 'Versöhnung', 'Einarbeitung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: B2Lesson.subjectiveSollenWollen,
              question: 'Dieses Bild ist nicht echt. Es ist eine …',
              options: ['Übernahme', 'Scham', 'Fälschung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: B2Lesson.prefixesVerZerMiss,
              question:
                  'Er wollte „Tasche“ sagen und sagte „Flasche“. Das war ein …',
              options: ['Nachfolger', 'Versprecher', 'Aufwand'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: B2Lesson.prefixesVariable,
              question:
                  'Die Übersetzerin spricht vier Sprachen fließend. Sie ist …',
              options: ['konkurrenzfähig', 'hochwertig', 'mehrsprachig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: B2Lesson.idioms,
              question: 'Darf ein Polizist „ein Auge zudrücken“? Das bedeutet: Darf er …',
              options: [
                'einen kleinen Fehler verzeihen?',
                'im Dienst schlafen?',
                'schlecht sehen?',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: B2Lesson.afterField,
              question: 'Wir haben 0:5 verloren. Wir waren den anderen …',
              options: ['gedopt', 'unterlegen', 'angewiesen'],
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
              heading: 'Das Mädchen, das zu den Sternen wollte',
              body: 'Schon als Kind bat Lotte ihre Eltern jeden Abend, ihr etwas über die Raumfahrt vorzulesen. Ihr Bildungsweg war nicht gerade: Sie brach die Schule ab, arbeitete in einer Bäckerei und holte mit 24 das Abitur nach. Nach der Immatrikulation und viel Bürokratie wohnte sie zwei Jahre in einem Zimmer ohne Fenster. „Die Sterne kannte ich nur aus Büchern“, lacht sie. Heute leitet sie ein Institut für Astronomie. Bei Vorträgen in Schulen erzählt sie gern vom Scheitern: „Wer nie eine Sechs hatte, muss mir gar nicht zuhören.“ Um Regelmäßigkeit beim Lernen beneidet sie andere noch immer. Ihr Büro hat übrigens drei Fenster.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: B2Lesson.nounsFromAdjectives,
              statement:
                  'Lotte interessierte sich schon früh für die Raumfahrt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: B2Lesson.nominalConditional,
              statement: 'Lotte war immer eine sehr gute Schülerin.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: B2Lesson.registerSummary,
              statement: 'Das Abitur machte sie erst als Erwachsene.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: B2Lesson.adjectiveSuffixesTwo,
              statement: 'In ihrem Büro gibt es kein Fenster.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was ist drin in der Wurst?',
              body: 'Wer eine Zutatenliste liest, braucht manchmal ein Wörterbuch. Der Verein „Klarer Teller“ möchte das ändern. Sein Schwerpunkt: Kinder sollen verstehen, was sie essen. In Schulkantinen zeigt ein großes Säulendiagramm, wie viel Zucker in Säften steckt. Die Schlussfolgerung der Kinder war einfach: „Dann trinken wir eben Wasser!“ Schirmherr der Aktion ist ein bekannter Koch. Auch ein Influencer macht mit. Der verdient sein Geld normalerweise mit Werbung für Limonade, wie das Magazin „Gabel“ enthüllen konnte. Ein Hoch auf die Pressefreiheit! Aus Scham, sagt er, trinke er jetzt nur noch Tee.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: B2Lesson.describingGraphs,
              question: 'Was sieht man in den Kantinen?',
              options: [
                'wie viel das Essen kostet',
                'wie viel Zucker Säfte haben',
                'wer am schnellsten isst',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: B2Lesson.opinionEssay,
              question: 'Was beschlossen die Kinder?',
              options: [
                'mehr Saft zu trinken',
                'nicht mehr in der Kantine zu essen',
                'Wasser zu trinken',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: B2Lesson.apposition,
              question: 'Wer unterstützt die Aktion?',
              options: ['ein Minister', 'eine Saftfirma', 'ein berühmter Koch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: B2Lesson.konjunktivOnePresent,
              question: 'Womit verdiente der Influencer bisher Geld?',
              options: [
                'mit Büchern über Tee',
                'mit Werbung für süße Getränke',
                'mit Kochkursen',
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
              heading: 'Wohnen am Kanal: Mieter wehren sich',
              body: 'In der Kanalstraße 8 fällt seit Wochen die Heizung aus. Die Nachbarn munkeln, der neue Besitzer wolle das Haus leer haben. „Nach der Übernahme wurde alles schlechter“, sagt eine Mieterin. Zuerst schrieb jeder für sich einen Brief. Das half nichts. Nun beanstanden alle 22 Mieter gemeinsam den Zustand des Hauses und verlangen eine Mietminderung. Ihr Anwalt kann mit Fotos nachweisen, dass Wasser durch das Dach läuft. Der Besitzer sagt, er habe davon nichts gewusst. Fehlverhalten sehe er nicht. Vor dem Haus gab es früher eine Grünfläche, heute parken dort seine Autos.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r9',
              lessonId: B2Lesson.formalComplaintTwo,
              statement: 'Die Mieter wollen weniger Miete bezahlen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r10',
              lessonId: B2Lesson.reportedSubstitutes,
              statement:
                  'Der Besitzer gibt zu, dass er etwas falsch gemacht hat.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r11',
              lessonId: B2Lesson.extendedParticipleOne,
              statement: 'Im Haus gibt es zwei Probleme: Heizung und Dach.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: B2Lesson.negation,
              statement: 'Die Mieter haben von Anfang an zusammen geschrieben.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Freiwillige gesucht!',
              body: 'Bei Hochwasser zählt jede Hand. Deshalb sucht unser Verein Freiwillige, die im Notfall helfen. Teamfähigkeit und Bereitschaft auch am Wochenende sind wichtiger als Muskeln. Gegen eine Naturgewalt kann man nicht kämpfen, aber man kann sich vorbereiten: Jede Freiwillige und jeder Freiwillige lernt in zwei Tagen, wie man eine Anweisung klar weitergibt und auch dann ruhig bleibt, wenn alle unter Druck stehen. Auch die Vernetzung mit der Feuerwehr ist gut. Wir erfassen von Ihnen nur Name und Telefonnummer. Das Umweltbewusstsein kommt bei uns nicht zu kurz: Wir fahren mit dem Rad.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r13',
              lessonId: B2Lesson.functionsOfEs,
              question: 'Wobei hilft der Verein?',
              options: [
                'wenn es zu viel Wasser gibt',
                'wenn ein Haus brennt',
                'wenn jemand krank ist',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r14',
              lessonId: B2Lesson.seinZu,
              question: 'Was lernt man in den zwei Tagen?',
              options: [
                'in schwierigen Momenten ruhig zu bleiben',
                'schnell zu schwimmen',
                'Fahrräder zu reparieren',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r15',
              lessonId: B2Lesson.presentations,
              question: 'Was ist für den Verein nicht so wichtig?',
              options: [
                'dass man stark ist',
                'dass man am Wochenende Zeit hat',
                'dass man im Team arbeiten kann',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Karneval im Büro',
              body: 'Heute war ich als Zitrone im Büro. Der Chef hatte geschrieben, alle sollten sich verkleiden. Leider hatte nur ich die ganze Mail gelesen, also auch den letzten Satz: „Das war ein Scherz.“ Den habe ich aber zu spät gelesen. Niemand wollte mich bloßstellen. Im Gegenteil: Um zehn Uhr kam der Chef herein, als Banane.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: B2Lesson.impersonalPassive,
              question: 'Warum trug die Person ein Kostüm?',
              options: [
                'Sie hatte Geburtstag.',
                'Sie arbeitet im Theater.',
                'Sie hatte die Mail nicht richtig verstanden.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: B2Lesson.infinitivePerfectPassive,
              question: 'Wie war die Reaktion des Chefs?',
              options: [
                'Er zog auch ein Kostüm an.',
                'Er schickte sie nach Hause.',
                'Er war wütend.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: B2Lesson.foreignSuffixes,
              question: 'Wie waren die Kollegen?',
              options: ['egoistisch', 'neidisch', 'nett'],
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
                  'Wir putzen Ihre Fenster, und zwar innen und außen. Diese Dienstleistung kostet nur 30 Euro.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: B2Lesson.receivePassive,
                question: 'Was bietet die Firma an?',
                options: [
                  'Fenster zu verkaufen',
                  'Fenster zu putzen',
                  'Häuser zu bauen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum steht hier eine so dicke Mauer?'),
                ListeningLine(
                  'Man wollte die Stadt oft erobern. Geschafft hat es aber keiner. So überliefern es die alten Bücher.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: B2Lesson.subjectivePast,
                question: 'Wozu war die Mauer da?',
                options: [
                  'Sie war Teil einer Kirche.',
                  'Sie hielt Tiere auf.',
                  'Sie schützte die Stadt.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn du etwas vortragen musst, such den Blickkontakt!',
                ),
                ListeningLine('Ich schaue lieber auf mein Blatt.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: B2Lesson.asIf,
                question: 'Was soll die Person tun?',
                options: [
                  'die Leute ansehen',
                  'leiser sprechen',
                  'ihr Blatt lesen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nehmen Sie den blauen Mantel! Er ist hochwertig.',
                ),
                ListeningLine(
                  'Bei so einer großen Auswahl fällt es mir schwer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: B2Lesson.comparisons,
                question: 'Was ist für den Kunden das Problem?',
                options: [
                  'Der Mantel ist zu klein.',
                  'Es gibt zu viele Mäntel.',
                  'Alles ist ausverkauft.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Vergesslichkeit wird schlimmer. Gestern habe ich den Geburtstag meiner Frau vergessen.',
                ),
                ListeningLine('Oh! Den sollte man sich merken.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: B2Lesson.reflexiveDative,
                question: 'Was hat der Mann vergessen?',
                options: [
                  'den Namen seiner Frau',
                  'seinen Schlüssel',
                  'den Geburtstag seiner Frau',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Laut Haushaltsplan haben wir noch 40 Euro bis Monatsende.',
                ),
                ListeningLine('Dann gibt es heute wohl Nudeln.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: B2Lesson.middleField,
                question: 'Was ist das Problem?',
                options: [
                  'Die Familie hat wenig Geld.',
                  'Die Nudeln sind alle.',
                  'Der Herd ist kaputt.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sehr geehrte Fahrgäste, wegen einer Grenzkontrolle hält der Zug etwa zwanzig Minuten. Bitte halten Sie Ihre Ausweise bereit!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: B2Lesson.shorteningCompounds,
                question: 'Was brauchen die Fahrgäste?',
                options: ['eine neue Fahrkarte', 'ihren Ausweis', 'ihr Gepäck'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Darf ich im Brief an das Amt „kriegen“ schreiben?',
                ),
                ListeningLine('Nein, das ist umgangssprachlich.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: B2Lesson.modalParticles,
                question: 'Was ist richtig?',
                options: [
                  'Das Wort ist falsch geschrieben.',
                  'Das Wort passt nicht in den Brief.',
                  'Der Brief ist zu lang.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Nachfolger in unserem Start-up fängt am Montag an. Ich zeige ihm noch alles, und dann bin ich weg!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: B2Lesson.nominalTemporal,
                question: 'Was macht die Person bald?',
                options: [
                  'Sie verlässt die Firma.',
                  'Sie beginnt eine Ausbildung.',
                  'Sie wird die Chefin.',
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
                ListeningLine(
                  'Nicht trödeln, Mia! Der Bus kommt in drei Minuten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: B2Lesson.temporalClauses,
                statement: 'Mia soll sich beeilen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Aufwand war groß, aber es hat sich gelohnt: Die ganze Straße hat zusammen gefeiert.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: B2Lesson.futureTwo,
                statement: 'Das Fest hat wenig Arbeit gemacht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ihre Bilder hängen jetzt in einer Galerie in Bern. Dabei hat sie erst mit sechzig angefangen zu malen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: B2Lesson.extendedParticipleTwo,
                statement: 'Die Frau malt schon seit ihrer Kindheit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er hat lange gestritten. Dann kam die Einsicht, und er hat sich in aller Aufrichtigkeit entschuldigt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: B2Lesson.generalizingRelative,
                statement: 'Der Mann hat seinen Fehler verstanden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Unser Hund ist weggelaufen!'),
                ListeningLine(
                  'Wie auch immer: Ruhe bewahren. Wir hängen jetzt Zettel auf.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: B2Lesson.adjectivesCases,
                statement: 'Die beiden wollen den Hund suchen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Missbrauch der Karte wurde der Bank sofort gemeldet. Das Geld ist zum Glück noch da.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: B2Lesson.subjectiveSollenWollen,
                statement: 'Das Geld ist weg.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bitte schicken Sie uns eine kurze Zusammenfassung Ihres Lebenslaufs. Eine Seite reicht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: B2Lesson.reportedQuestions,
                statement: 'Man soll nicht mehr als eine Seite schreiben.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher gab es bei uns nur Landflucht. Jetzt kommen die Leute zurück, denn man kann ja zu Hause arbeiten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: B2Lesson.causalClauses,
                statement: 'Heute ziehen wieder Menschen aufs Land.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Regeln im Schwimmbad sind streng. Wer vom Rand springt, muss sofort gehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: B2Lesson.idioms,
                statement: 'Im Schwimmbad darf man vom Rand springen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

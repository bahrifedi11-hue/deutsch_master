import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam2 = LevelExam(
  id: 'c1-level-exam-2',
  levelCode: 'C1',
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
              lessonId: C1Lesson.insofarClauses,
              question: 'Können Sie genauer erklären, ___ sich die beiden Modelle unterscheiden?',
              options: ['inwiefern', 'insofern', 'sofern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.letAlone,
              question: 'Sie hat kaum Zeit zum Schlafen, ___ für ein Hobby.',
              options: ['geschweige denn', 'geschweige als', 'es sei denn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.restrictiveConnectors,
              question:
                  '___ man mich früher gefragt, hätte ich sofort Nein gesagt.',
              options: ['Würde', 'Hätte', 'Wäre'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.textConnectors,
              question: 'Der Antrag ist zu spät eingegangen. ___ fehlt eine Unterschrift.',
              options: ['Hingegen', 'Sofern', 'Ferner'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivOneWish,
              question:
                  'Es ___ genügen, wenn Sie uns eine kurze Mail schreiben.',
              options: ['durfte', 'dürfe', 'dürfte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Die Direktorin betonte, sie ___ davon nichts gewusst.',
              options: ['haben', 'sei', 'habe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Er ist ___ reich. In Wahrheit hat er hohe Schulden.',
              options: ['scheinbar', 'offensichtlich', 'sicherlich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.genitiveAttributeChains,
              question:
                  'Der Preis ___ Tasche meiner Schwester war viel zu hoch.',
              options: ['die', 'der', 'des'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ einer Frist von zehn Tagen müssen Sie das Geld zurückzahlen.',
              options: ['Während', 'Binnen', 'Trotz'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.verbOrNounBalance,
              question: 'Verständlicher Stil: Wir ___ Ihren Antrag so schnell wie möglich.',
              options: ['unterziehen', 'erfolgen', 'prüfen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Die seit Wochen ___ Straße ist endlich wieder frei.',
              options: ['sperrende', 'gesperrte', 'gesperrt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Er half mir beim Umzug, ___ ich ihn zum Essen einlud.',
              options: ['woraufhin', 'was', 'worüber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.rareRelatives,
              question:
                  '___, der den Hund gefunden hat, soll sich bitte melden.',
              options: ['Diejenige', 'Derjenige', 'Derselbe'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.appositionComplex,
              question: 'Wir trafen uns mit Dr. Falk, ___ Leiter des Museums.',
              options: ['dem', 'der', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.ellipsis,
              question: 'Mein Bruder studiert Physik und ich ___.',
              options: ['studiere es', 'Jura', 'auf Jura'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Vergiss ___ nicht deinen Ausweis, sonst lassen sie dich nicht hinein!',
              options: ['etwa', 'ruhig', 'bloß'],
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
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Das Problem dauert zu lange. Endlich muss jemand …',
              options: [
                'Abhilfe schaffen.',
                'zwischen den Zeilen lesen.',
                'in sich gehen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Die Eltern sind tot. Bis das Kind 18 ist, entscheidet sein …',
              options: ['Komplize', 'Vormund', 'Schlichter'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: 'Sie kann gut reden und findet immer die passenden Worte. Sie ist …',
              options: ['wortgewandt', 'rechtskräftig', 'rau'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.quotingSources,
              question:
                  'Wer ein Lied schreibt, dem gehört es. Das schützt das …',
              options: ['Velo', 'Reisetagebuch', 'Urheberrecht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Ich fahre mit dem Velo“, sagt die Zürcherin. In Berlin sagt man: mit dem …',
              options: ['Zug', 'Bus', 'Fahrrad'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.euphemisms,
              question: '„Freisetzen“ statt „entlassen“: So ein beschönigendes Wort ist ein …',
              options: ['Auslöser', 'Tippfehler', 'Euphemismus'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question: 'Ein Vertrag zwischen genau zwei Staaten ist …',
              options: ['tendenziös', 'bilateral', 'ironisch'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.creativeWriting,
              question: 'Die Haut an seinen Händen ist nicht glatt, sondern …',
              options: ['samtig', 'rau', 'grell'],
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
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Leben im Schrebergarten',
              body: 'Viele kennen Edda Thorn als Regisseurin großer Filme. Kaum jemand weiß, dass sie die Sommer in einem Schrebergarten verbringt. „Hier kann ich mich nicht verstellen“, sagt sie, „hier können Ideen sich entfalten.“ Im Schuppen steht ein altes Reisetagebuch neben dem anderen: vierzig Hefte, voller Zeichnungen und mit rauer Handschrift. Ihre Weggefährtin Ruth, eine Dozentin für Lyrik, liest ihr abends daraus vor. „Mit Wehmut?“ – „Nein“, entgegnet Edda und lacht, „mit Humor. Die Hefte sind voller Tippfehler des Lebens.“ Der Regisseur, mit dem sie ihren ersten Film drehte, wollte daraus ein Buch machen. Sie lehnte ab. „Manche Texte haben genau zwei Leserinnen“, sagt sie, „und das genügt.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.regionalSpoken,
              question: 'Wo verbringt Edda Thorn den Sommer?',
              options: [
                'in einem kleinen Garten',
                'auf Reisen im Ausland',
                'bei Dreharbeiten am Meer',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.participialClauses,
              question: 'Was steht in den Heften?',
              options: [
                'Rechnungen für ihre Filme',
                'Briefe an ihre Leser',
                'Notizen von ihren Reisen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.poeticLanguage,
              question: 'Was macht Ruth beruflich?',
              options: [
                'Sie unterrichtet Literatur.',
                'Sie dreht Filme.',
                'Sie verkauft Pflanzen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Warum ist aus den Heften kein Buch geworden?',
              options: [
                'Niemand interessierte sich dafür.',
                'Die Hefte sind verloren gegangen.',
                'Edda wollte sie nicht veröffentlichen.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Streit um Tierversuche',
              body: 'Darf man an Tieren forschen, um Menschen zu heilen? Über den Tierversuch wird seit Langem gestritten. Befürworter untermauern ihre Position mit Erfolgen der Medizin, etwa beim Schutz vor Ansteckung. Gegner sind der Auffassung, dass Mensch und Tier trotz gemeinsamer Evolution zu verschieden sind und die Ergebnisse oft abweichen. An der Universität Rottal soll nun eine Kommission die Verhältnismäßigkeit jedes einzelnen Projekts prüfen. Wer solche Versuche durchführen will, muss erklären, inwiefern es keine andere Methode gibt. „Ohne Empirie geht es in der Medizin nicht“, sagt der Vorsitzende, „aber mit etwas Vernunft lassen sich viele Versuche ersetzen.“ Tatsächlich ist die Zahl der Versuche dort in fünf Jahren von 60 auf 45 gesunken. Unter Umständen könne man bald ganz auf Mäuse verzichten.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.argumentativeText,
              statement: 'Die Kommission untersucht jedes Projekt für sich.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.hedging,
              statement: 'Die Zahl der Versuche ist in fünf Jahren gestiegen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.summarizingMultipleSources,
              statement: 'Die Gegner glauben, dass man Ergebnisse von Tieren immer auf Menschen übertragen kann.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.academicStyle,
              statement: 'Der Vorsitzende hält manche Versuche für ersetzbar.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.longSentences,
              statement: 'Es ist bereits sicher, dass bald keine Mäuse mehr gebraucht werden.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Vom Buchdruck zum Bildschirm',
              body: 'Als im 15. Jahrhundert der Buchdruck nach Europa kam, warnten manche: Zu viele Bücher würden die Menschen verwirren. Heute klingt das ironisch, doch bei jeder neuen Technik wiederholt sich die Angst. Nun heißt es, das Internet würde uns manipulieren. Dem Zeitgeist entsprechend sucht man schnell einen Schuldigen. Dabei ist ein Gedanke naheliegend: Nicht die Technik entscheidet, sondern wie wir sie benutzen. Die Globalisierung hat Wissen für fast alle zugänglich gemacht. Aber wer keinen Anschluss hat, den grenzt die neue Welt aus. „Wir dürfen niemanden ausgrenzen oder benachteiligen“, fordert deshalb die Bundeskanzlerin. Das erwarten auch ihre Wähler. Barrierefreiheit im Netz sei ein Symbol für eine offene Gesellschaft.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Wovor hatten manche im 15. Jahrhundert Angst?',
              options: [
                'vor zu vielen Büchern',
                'vor zu teurem Papier',
                'vor dem Lesen bei Nacht',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.pastTensesNarrative,
              question: 'Was wiederholt sich laut dem Text?',
              options: [
                'der Erfolg des Buches',
                'der Mangel an Papier',
                'die Sorge vor neuer Technik',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Was ist ein Vorteil der weltweiten Verbindung?',
              options: [
                'Alle Menschen sprechen eine Sprache.',
                'Viele Menschen kommen an Informationen.',
                'Bücher sind überall gratis.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.politicalSystem,
              question: 'Was fordert die Politikerin?',
              options: [
                'Das Internet soll verboten werden.',
                'Kinder sollen mehr Bücher kaufen.',
                'Alle sollen das Internet nutzen können.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Hinweise der Gemeinde Seeheim',
              body: 'Liebe Einwohner, zwischen der Gemeinde und der Firma Nordlicht gibt es eine Meinungsverschiedenheit über die neue Fabrik. Hierzu fand am Montag ein Gespräch statt. Ein Schlichter aus der Nachbarstadt half beiden Seiten, eine Vereinbarung zu treffen: Die Emission von Gasen muss bis 2030 um 20 Prozentpunkte stärker sinken als geplant. Auch den Lärm will man eindämmen. Dafür nutzt die Firma den Standortvorteil am Fluss und will alle Transporte per Schiff abwickeln. So wird der Betrieb zukunftsfähig, und seine Effizienz steigt. Das Urteil zum Bau ist inzwischen rechtskräftig. Wer Fragen hat, kann sich bis Freitag im Rathaus melden.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.politenessConflict,
              statement: 'Die Gemeinde und die Firma waren sich nicht einig.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.causeEffectScience,
              statement: 'Die Firma darf in Zukunft mehr Gase ausstoßen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'Im Text steht ein Ziel für das Jahr 2030.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.workCulture,
              statement:
                  'Die Firma will die Waren mit Lastwagen transportieren.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.nominalStyleComplex,
              statement: 'Fragen kann man nur schriftlich stellen.',
              answer: false,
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
                  'Der Roman ist spannend, und die Identifikation mit den Figuren fällt leicht, weil die Erzählperspektive ständig wechselt: Mal spricht die Mutter, mal der Sohn.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.literaryAnalysis,
                question: 'Was gefällt der Person an dem Buch?',
                options: [
                  'Verschiedene Figuren erzählen.',
                  'Es ist sehr kurz.',
                  'Es spielt am Meer.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Machst du nächstes Jahr dein Auslandssemester?'),
                ListeningLine(
                  'Ja, in Bergen. Die Dozentin für Erkenntnistheorie hat schon zugesagt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Was hat die Person vor?',
                options: [
                  'als Lehrerin zu arbeiten',
                  'eine Zeit lang im Ausland zu studieren',
                  'Urlaub in den Bergen zu machen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Dass man sich hier nicht die Hand gibt, mag Gäste befremden, aber es ist nicht unhöflich gemeint.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.cultureComparison,
                question: 'Was sagt die Person über den Brauch?',
                options: [
                  'Er wirkt auf Fremde seltsam.',
                  'Er ist verboten.',
                  'Er ist beleidigend gemeint.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In deinem Brief fehlt ein Komma, und hier ist noch ein Tippfehler. Sonst ist er perfekt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.punctuation,
                question: 'Wie findet die Person den Brief?',
                options: [
                  'fast fehlerfrei',
                  'völlig unverständlich',
                  'viel zu lang',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Er schreibt nur: „Alles bestens.“'),
                ListeningLine(
                  'Bei ihm muss man zwischen den Zeilen lesen. Es geht ihm schlecht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.idiomsAdvanced,
                question: 'Was meint die zweite Person?',
                options: [
                  'Er schreibt sehr lange Briefe.',
                  'Er ist glücklich.',
                  'Er sagt nicht direkt, wie es ihm geht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Herr Moll, wir sollten nicht abschweifen. Frau Kurz muss alles protokollieren, und unser Thema ist heute die Schule.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.freeSpeechDiscussion,
                question: 'Was kritisiert die Person?',
                options: [
                  'Herr Moll spricht zu leise.',
                  'Herr Moll bleibt nicht beim Thema.',
                  'Herr Moll kommt zu spät.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute Abend erklingt die neue Komposition von Lina Brandt zum ersten Mal. Die Uraufführung beginnt um acht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.appositionComplex,
                question: 'Was ist das Besondere an dem Abend?',
                options: [
                  'Der Eintritt ist frei.',
                  'Man hört ein ganz neues Werk.',
                  'Lina Brandt singt selbst.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie sind Werbetexter. Muss man wirklich jedes englische Wort eindeutschen?',
                ),
                ListeningLine(
                  'Nein, aber „Besprechung“ versteht meine Oma, „Meeting“ nicht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Warum ist die zweite Person für das deutsche Wort?',
                options: [
                  'Es ist kürzer.',
                  'Es klingt moderner.',
                  'Ältere Leute verstehen es besser.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Dieser Turm hat einen besonderen Baustil: unten rund und oben eckig.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.multiPartAttributes,
                question: 'Was ist an dem Turm ungewöhnlich?',
                options: ['seine Form', 'seine Farbe', 'sein Alter'],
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
                  'Die Laudatio auf den Preisträger hielt eine alte Freundin. Danach musste er selbst ein paar Tränen wegwischen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.konjunktivOneWish,
                statement: 'Der Preisträger war gerührt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er würde seine Frau nie hintergehen. Er sagt ihr wirklich alles.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.collocations,
                statement: 'Der Mann belügt seine Frau oft.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wollen wir den Bus nehmen?'),
                ListeningLine(
                  'Ach nein, lass uns lieber durch die Altstadt schlendern. Wir haben doch Zeit.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.synonymsNuance,
                statement: 'Die beiden haben es eilig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Du bist ja ein echter Held“, sagte sie spöttisch und verdrehte die Augen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.irony,
                statement: 'Die Frau meint ihr Lob ehrlich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher lebten drei Generationen unter einem Dach. Durch die Individualisierung wohnen heute viele allein.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.textReference,
                statement: 'Heute wohnen mehr Menschen allein als früher.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Man kann die Gäste nach Alter oder nach Interessen einteilen.',
                ),
                ListeningLine('Nach Interessen, das ist netter.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.definingClassifying,
                statement:
                    'Die Gäste sollen nach ihren Interessen gruppiert werden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zieltext soll nicht Wort für Wort gleich sein, sondern dieselbe Wirkung haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.mediationTranslation,
                statement: 'Bei der Übersetzung zählt vor allem die Wirkung.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Einige Zeitungen mutmaßen, dass neue Steuern kommen. Die Regierung will das noch heute dementieren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.zeroConditionalInversion,
                statement:
                    'Die Regierung sagt, es komme bald eine neue Steuer.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher war er schüchtern. Seit er im Theater spielt, ist er richtig aufgeblüht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.verbPrefixNuance,
                statement: 'Das Theater hat dem Mann gutgetan.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

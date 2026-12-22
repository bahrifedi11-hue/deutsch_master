import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam3 = LevelExam(
  id: 'c1-level-exam-3',
  levelCode: 'C1',
  number: 3,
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
              question: 'Es ist noch unklar, ___ die neue Regel auch für alte Häuser gilt.',
              options: ['insoweit', 'inwieweit', 'sofern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.letAlone,
              question: 'Der Keller ist feucht, ganz ___ schweigen von den kaputten Fenstern.',
              options: ['um', 'so', 'zu'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.restrictiveConnectors,
              question: 'Die Wohnung ist wie unsere alte, nur ___ sie einen Balkon hat.',
              options: ['ob', 'dass', 'weil'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: 'Er tat so, als ___ er den Mann noch nie gesehen.',
              options: ['hat', 'haben', 'hätte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.textConnectors,
              question: 'Alle Plätze sind besetzt, ___ können wir niemanden mehr aufnehmen.',
              options: ['somit', 'sodass', 'hingegen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question: '___ Sie so freundlich, das Fenster zu schließen?',
              options: ['Hätten', 'Wären', 'Würden'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Er ___ den Brief geschrieben haben, denn nur er kannte die Adresse.',
              options: ['muss', 'darf', 'will'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Die ___ der Rechnung dauerte nur wenige Minuten.',
              options: ['Überprüfung', 'überprüfen', 'überprüfte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ der Firma gibt es bisher keine Antwort.',
              options: ['Mangels', 'Binnen', 'Seitens'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Das von allen Gästen sehr ___ Essen kam aus einer kleinen Küche.',
              options: ['gelobte', 'lobende', 'gelobt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.relativeContinuing,
              question:
                  'Sie hat mir alles erklärt, ___ ich ihr sehr dankbar bin.',
              options: ['wofür', 'was', 'woran'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.participialClauses,
              question: 'Vom Regen ___, kamen die Kinder nach Hause.',
              options: ['durchnässend', 'durchnässen', 'durchnässt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: '___ das Wetter betrifft, hatten wir großes Glück.',
              options: ['Wie', 'Was', 'Dass'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.longSentences,
              question: 'Der Mann, der, als es brannte, sofort die Feuerwehr ___, ist mein Nachbar.',
              options: ['rufen', 'ruft er', 'rief'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.punctuation,
              question: 'Ich glaube, ___ das Kleid, das du trägst, meiner Schwester gehört.',
              options: ['das', 'was', 'dass'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.politicalSystem,
              question: 'Der Bundespräsident wird ___ fünf Jahre gewählt.',
              options: ['auf', 'in', 'bei'],
              answer: 0,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g17',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: 'Nach vielen Jahren kann eine Straftat nicht mehr bestraft werden. Sie ist …',
              options: ['globalisiert', 'verjährt', 'gastfreundlich'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.synonymsNuance,
              question:
                  'Ganz leise gehen, damit einen niemand hört: Das heißt …',
              options: ['schleichen', 'murmeln', 'sticheln'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Sie bestimmt in der Gruppe, was gemacht wird. Sie will immer …',
              options: [
                'Korrektur lesen.',
                'in Erwägung ziehen.',
                'den Ton angeben.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.punctuation,
              question: '„;“ – Dieses Zeichen heißt …',
              options: ['Gewölbe', 'Semikolon', 'Dementi'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Trottoir“ sagt man in der Schweiz für den …',
              options: ['Bahnhof', 'Gehweg', 'Garten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.educationScienceSystem,
              question: 'Mit wem studierst du? Mit einer …',
              options: ['Festnahme', 'Kommilitonin', 'Sinfonie'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.numbersDataLanguage,
              question:
                  'Früher kostete das Brot einen Euro, heute drei. Das ist …',
              options: ['das Dreifache.', 'die Hälfte.', 'ein Drittel.'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.creativeWriting,
              question: 'Welches Geräusch machen trockene Blätter im Wind?',
              options: ['ein Lächeln', 'ein Gewitter', 'ein Rascheln'],
              answer: 2,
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
              heading: 'Das Orchester im alten Bahnhof',
              body: 'Unter dem Gewölbe des stillgelegten Bahnhofs von Altbruck probt seit Mai ein ungewöhnlicher Klangkörper. Sechzig Menschen aus neunzehn Ländern spielen hier zusammen, viele von ihnen Laien. „Musik schafft Zugehörigkeit“, sagt die Leiterin Pia Orlow, „auch ohne viele Worte.“ Das Projekt ist inklusiv: Zwei Musikerinnen sind blind und lernen die Stücke nach Gehör. Am Samstag erklingt die erste Sinfonie. Der Lyriker Emil Tarn hat dazu kurze Texte geschrieben, die mal wehmütig, mal komisch sind. Als Laudator durfte er auch den ersten Förderpreis übergeben. „Zu sehen, wie schüchterne Menschen hier aufblühen, ist das größte Geschenk“, sagte er. Freie Entfaltung brauche eben nicht viel: einen Raum, Zeit und Geduld.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.appositionComplex,
              question: 'Wo übt das Orchester?',
              options: [
                'in einer Kirche',
                'in einem alten Bahnhofsgebäude',
                'in einer Schule',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.verbOrNounBalance,
              question: 'Wie lernen die zwei blinden Musikerinnen ihre Stücke?',
              options: [
                'aus großen Noten',
                'mit einem Computer',
                'durch Zuhören',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.poeticLanguage,
              question: 'Was hat Emil Tarn beigetragen?',
              options: [
                'Er hat das Orchester geleitet.',
                'Er hat Texte verfasst.',
                'Er hat Geige gespielt.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.verbPrefixNuance,
              question: 'Worüber freut sich Emil Tarn am meisten?',
              options: [
                'dass scheue Menschen offener werden',
                'dass er einen Preis gewonnen hat',
                'dass der Bahnhof verkauft wird',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Mehr Zeit statt mehr Geld?',
              body: 'Wenn es einem Land gut geht, wächst sein Bruttoinlandsprodukt, so lernen wir es in der Schule. Doch misst diese Zahl wirklich das Gemeinwohl? Die Soziologin Karla Wendt hat Zweifel. In einer globalisierten Welt, so ihr Argument, sage der Verkauf von Waren wenig darüber aus, wie zufrieden Menschen sind. Um das zu verdeutlichen, nennt sie ein Beispiel: „Nach jedem Unfall wird repariert, und die Wirtschaft wächst. Aber niemand ist glücklicher.“ Ihre Methode ist eine andere: Sie fragt nach Zeit, Gesundheit und Freunden. Kritiker melden einen Vorbehalt an: Gefühle könne man nicht messen. Wendt will das mit neuen Daten entkräften. Darüber hinaus fordert sie bessere Rahmenbedingungen für Familien, nicht zuletzt kürzere Arbeitszeiten.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.genitiveAttributeChains,
              statement: 'Karla Wendt hält das Bruttoinlandsprodukt für ein perfektes Maß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.textReference,
              statement:
                  'Sie nennt den Unfall als Beispiel für sinnvolles Wachstum.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.academicStyle,
              statement: 'Bei ihrer Methode geht es auch um Freundschaften.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.argumentativeText,
              statement:
                  'Die Kritiker glauben, dass man Gefühle nicht messen kann.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.letAlone,
              statement: 'Wendt wünscht sich, dass Eltern mehr arbeiten.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Wer hat es erfunden?',
              body: 'Ein Schüler aus Kornbach hat eine Flasche gebaut, die schmutziges Wasser reinigt. Sie ist billig und so effektiv wie teure Geräte. Als er dafür ein Patent anmelden wollte, erlebte er eine Überraschung: Eine Firma behauptete, der eigentliche Urheber sei ihr Ingenieur. „Das ist Verrat“, sagte der Schüler, denn genau diesem Ingenieur hatte er sein Modell gezeigt. Es kam zu einer Schlichtung. Beide Seiten legten ihre Zeichnungen vor, und man prüfte, ob sie übereinstimmen. Der Junge konnte beweisen, dass seine älter waren. Inzwischen darf er die Flasche bauen. Die Firma zog sogar in Erwägung, ihn einzustellen. Darf man so etwas verhältnismäßig nennen? Die Mitschüler reagierten mit Spott, er selbst mit Verstand: Er will zuerst die Schule beenden und danach studieren, trotz Numerus clausus.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Was kann die Flasche?',
              options: [
                'Sie hält Wasser lange warm.',
                'Sie macht Wasser sauber.',
                'Sie misst die Temperatur.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.collocations,
              question: 'Warum war der Schüler wütend?',
              options: [
                'Er hatte seine Zeichnungen verloren.',
                'Er bekam keine gute Note.',
                'Er hatte dem Ingenieur vertraut.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.quotingSources,
              question: 'Womit bewies der Schüler sein Recht?',
              options: [
                'mit älteren Zeichnungen',
                'mit einem Foto des Ingenieurs',
                'mit einem Brief der Schule',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.definingClassifying,
              question: 'Was will der Schüler als Nächstes tun?',
              options: [
                'seinen Schulabschluss machen',
                'sofort in der Firma anfangen',
                'ins Ausland ziehen',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Aus der Sitzung des Stadtrats',
              body: 'Protokollant: Jens Uhl. Der Rat spricht über die Digitalisierung der Ämter. Bis Herbst sollen alle Anträge online möglich sein. Frau Beer fragt, ob dadurch eine Benachteiligung älterer Menschen entsteht. Herr Sahin teilt die Sorge: Die Fehlerquote sei bei Online-Formularen hoch, und eine falsche Wortwahl könne Bürger zusätzlich verwirren. Es wird beschlossen, dass ein Schalter mit Personal geöffnet bleibt. Die Einteilung der Dienste übernimmt Frau Beer. Außerdem soll das Rathaus bis 2035 klimaneutral werden, auch zur Eindämmung der Kosten. Ob die alte Heizung ursächlich für die hohen Kosten ist, wird bis Juni geprüft.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.workCulture,
              statement: 'Ab Herbst soll man Anträge nur noch persönlich abgeben können.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.politenessConflict,
              statement: 'Frau Beer denkt an die Situation älterer Leute.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.causeEffectScience,
              statement: 'Der Grund für die hohen Kosten steht schon fest.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.filmTheatreReview,
              statement:
                  'Es soll weiterhin einen Schalter mit Mitarbeitern geben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.regionalSpoken,
              statement:
                  'Das Rathaus soll in Zukunft das Klima nicht mehr belasten.',
              answer: true,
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
                ListeningLine('Ist das ein Stuhl?'),
                ListeningLine(
                  'Genau genommen ist es ein Hocker, denn er hat keine Lehne.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.hedging,
                question: 'Warum ist es kein Stuhl?',
                options: [
                  'Er hat nur drei Beine.',
                  'Er ist zu klein.',
                  'Die Rückenlehne fehlt.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zuerst schrieb die Zeitung, der Trainer gehe. Dann kam das Dementi vom Verein: Er bleibt.',
                ),
                ListeningLine('Also war alles nur Mutmaßung!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.reportedSpeechMixed,
                question: 'Was stimmt nach Angabe des Vereins?',
                options: [
                  'Der Trainer bleibt.',
                  'Der Trainer hat gekündigt.',
                  'Der Trainer ist krank.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kennst du eine gute Kurzgeschichte für die neunte Klasse?',
                ),
                ListeningLine(
                  'Ja, „Die Brücke“. Sie hat nur drei Seiten und das Ende ist sehr einprägsam.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.literaryAnalysis,
                question: 'Was sagt die Person über das Ende?',
                options: [
                  'Es ist unverständlich.',
                  'Es ist zu lang.',
                  'Man vergisst es nicht so leicht.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Tochter sagt „nice“ und „safe“. Mich stört das.',
                ),
                ListeningLine(
                  'Sprachwandel gab es schon immer. Du bist ein Sprachpurist!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Wie sieht die zweite Person die neuen Wörter?',
                options: [
                  'Sie sollten verboten werden.',
                  'Sie sind schwer auszusprechen.',
                  'Sie sind ganz normal.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Arzt sagt, nach dieser Impfung hat man etwa zehn Jahre Immunität.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.summarizingMultipleSources,
                question: 'Was erfährt man über die Impfung?',
                options: [
                  'Sie wirkt nur kurz.',
                  'Sie schützt lange.',
                  'Sie ist sehr teuer.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Darf ich hier kurz einhaken? Nach dieser kleinen Abschweifung sollten wir über das Geld reden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.freeSpeechDiscussion,
                question: 'Was möchte die Person?',
                options: [
                  'eine Pause machen',
                  'zum eigentlichen Thema kommen',
                  'eine Geschichte erzählen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Oma kann wunderbar schildern, wie es früher war: in der Nachkriegszeit, beim ersten Fernseher, nach der Wende.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.pastTensesNarrative,
                question: 'Wovon erzählt die Oma gern?',
                options: [
                  'von der Vergangenheit',
                  'von ihren Plänen',
                  'vom Wetter',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie waren die Leute im Dorf?'),
                ListeningLine(
                  'Unglaublich gastfreundlich! Das ist eine schöne Eigenart dieser Gegend. Wir durften erst nach dem dritten Teller gehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.cultureComparison,
                question: 'Wie wurden die Gäste behandelt?',
                options: ['sehr herzlich', 'sehr kühl', 'sehr streng'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Text klingt noch ein bisschen fremd. Lass ihn doch von einem Muttersprachler lesen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.mediationTranslation,
                question: 'Was rät die Person?',
                options: [
                  'den Text wegzuwerfen',
                  'den Text auswendig zu lernen',
                  'den Text prüfen zu lassen',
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
                  'Ich möchte Sie bitten, die Handys auszuschalten. Die Regisseurin sagt gleich ein paar Worte.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.konjunktivOneWish,
                statement: 'Die Gäste sollen ihre Handys ausschalten.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hat der Rat den Vorschlag abgelehnt?'),
                ListeningLine(
                  'Nein, er wird ihn in der nächsten Woche ernsthaft in Erwägung ziehen.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.functionalVerbAdvanced,
                statement: 'Der Rat denkt über den Vorschlag nach.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Jeden Frühling bekomme ich Fernweh. Dann sehe ich mir stundenlang Landkarten an.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.rareRelatives,
                statement: 'Die Person möchte am liebsten zu Hause bleiben.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Tod der Eltern übernahm die Tante die Vormundschaft für die beiden Kinder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.homonymsFalseFriends,
                statement: 'Die Tante ist nun für die Kinder verantwortlich.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Dein Sarkasmus verletzt sie.'),
                ListeningLine('Ich weiß. Ich höre auf damit.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.irony,
                statement: 'Die zweite Person sieht ihren Fehler ein.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Bericht will nichts beschönigen: Drei von vier Projekten sind gescheitert, und von Manipulation der Daten ist auch die Rede.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.euphemisms,
                statement: 'Die meisten Projekte waren erfolgreich.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Müsst ihr beide immer sticheln?'),
                ListeningLine(
                  'Ach, das ist nur Spaß. So reden wir seit zwanzig Jahren.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.particlesAdvanced,
                statement: 'Die beiden meinen es nicht böse.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern Festnahme am Hafen, heute neue Sanktion gegen drei Firmen. Mehr dazu um acht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.ellipsis,
                statement: 'Es handelt sich um Nachrichten.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für den Fall, dass ich nicht mehr sprechen kann, habe ich eine Patientenverfügung geschrieben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.hedging,
                statement:
                    'Die Person hat ihre Wünsche schriftlich festgehalten.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam9 = LevelExam(
  id: 'c1-level-exam-9',
  levelCode: 'C1',
  number: 9,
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
              lessonId: C1Lesson.letAlone,
              question:
                  'Er hatte kein Geld für das Taxi, ___ denn für ein Hotel.',
              options: ['geschweige', 'erst', 'schweige'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.restrictiveConnectors,
              question: '___ es morgen regnen, verschieben wir das Fest.',
              options: ['Soll', 'Hätte', 'Sollte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.textConnectors,
              question: 'Die Brücke ist gesperrt. ___ müssen alle einen Umweg fahren.',
              options: ['Gleichwohl', 'Nichtsdestotrotz', 'Infolgedessen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Er schrieb, seine Eltern ___ gerade nicht zu Hause.',
              options: ['sei', 'seien', 'hätten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Das Licht ist aus. ___ schläft sie schon.',
              options: ['Scheinbare', 'Angeblicher', 'Anscheinend'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Für die ___ neuer Geräte fehlt das Geld.',
              options: ['Beschaffung', 'beschaffen', 'beschaffte'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: 'Er wohnt dort ___ Frau und drei Kindern.',
              options: ['seitens', 'nebst', 'binnen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Jetzt kann er sein Talent unter Beweis ___.',
              options: ['bringen', 'setzen', 'stellen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Das von Hand ___ Kleid war sehr teuer.',
              options: ['genähte', 'nähende', 'genäht'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Er entschuldigte sich, ___ alle ihm verziehen.',
              options: ['woraufhin', 'worüber', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.rareRelatives,
              question: 'Messer, Scheren und ___ gehören nicht ins Gepäck.',
              options: ['derjenige', 'dergleichen', 'derselbe'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.participialClauses,
              question: 'Offen ___, war das Konzert eine Katastrophe.',
              options: ['sagend', 'gesagt', 'sagen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.appositionComplex,
              question: 'Wir danken Herrn Pohl, ___ langjährigen Trainer.',
              options: ['unseren', 'unser', 'unserem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: 'Es war nicht der Regen, ___ mich gestört hat, sondern der Wind.',
              options: ['der', 'den', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.textReference,
              question: 'Er isst viel Obst und Gemüse; ___ morgens, Letzteres abends.',
              options: ['Folgendes', 'Ersteres', 'Dieser'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.punctuation,
              question: 'Ich weiß nicht, ob ___ stimmt, was er sagt.',
              options: ['dass', 'das', 'den'],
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
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Er sagt allen ehrlich, was er plant, und versteckt nichts. Er will …',
              options: [
                'das Zünglein an der Waage sein.',
                'mit offenen Karten spielen.',
                'auf Ablehnung stoßen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Der Vater ist wütend und will, dass sein Sohn später nichts bekommt. Er will ihn …',
              options: ['enterben', 'definieren', 'revolutionieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.collocations,
              question: '„Fleisch? Niemals!“ An ihm ändert sich nichts mehr: Als Vegetarier ist er …',
              options: ['grell', 'gentechnisch', 'eingefleischt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'An allem etwas auszusetzen haben und ständig schimpfen: Das heißt …',
              options: ['nörgeln', 'schnacken', 'appellieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.austrianSwissGerman,
              question: 'Im Spital in Bern arbeiten Ärzte. In Hamburg heißt das Haus …',
              options: ['Krankenhaus', 'Gasthaus', 'Rathaus'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.creativeWriting,
              question:
                  'Das Licht ist so stark, dass die Augen wehtun. Es ist …',
              options: ['schlicht', 'urig', 'grell'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.appositionComplex,
              question: 'Womit leitet ein Dirigent das Orchester?',
              options: [
                'mit der Bildunterschrift',
                'mit dem Taktstock',
                'mit der Strophe',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.euphemisms,
              question: 'Sie behauptet, nur sie kenne den Willen „des Volkes“, und verspricht einfache Lösungen. Das ist typisch für …',
              options: ['Populismus', 'Denkmalschutz', 'Willensfreiheit'],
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
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Das Leben ist kein Klischee',
              body: 'Mit 82 Jahren hat die Kabarettistin Trude Halm ihre Memoiren veröffentlicht. Wer jetzt Pathos erwartet, wird enttäuscht. Das Buch ist schlicht geschrieben und sehr pointiert. Sie erzählt von ihrer Kindheit in einer Diktatur, von der Flucht und von der ersten Bühne in einem urigen Keller. „Damals war es üblich, dass Frauen nur die Getränke brachten“, schreibt sie. „Als ich ans Mikrofon ging, begannen alle zu starren.“ Das Leitmotiv ihres Lebens sei die Neugier gewesen. Ihr Lektorat habe jedes Klischee gestrichen, „leider auch die guten“. Beim Festakt zu ihrem Geburtstag sang sie dann eine Strophe aus ihrem ersten Programm. Der Saal stand auf. Sie sagte nur: „Setzt euch, ich bin die Ältere.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.irony,
              question: 'Wie ist das Buch von Trude Halm?',
              options: [
                'lang und feierlich',
                'traurig und streng',
                'knapp und humorvoll',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.pastTensesNarrative,
              question: 'In was für einem Staat wuchs sie auf?',
              options: [
                'in einem ohne Freiheit',
                'in einem sehr reichen',
                'in einem sehr jungen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.synonymsNuance,
              question: 'Wie reagierten die Leute, als sie zum ersten Mal sprechen wollte?',
              options: [
                'Sie klatschten sofort.',
                'Sie gingen nach Hause.',
                'Sie sahen sie lange an.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.literaryAnalysis,
              question: 'Was war ihr im Leben immer wichtig?',
              options: [
                'viel Geld zu verdienen',
                'in Ruhe gelassen zu werden',
                'Neues kennenzulernen',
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
              heading: 'Strom, Streit und ein Dorf',
              body: 'Die Entscheidung in Kaltenfeld war knapp: Beim Volksentscheid stimmten 51 Prozent für den Abriss, 49 für den Erhalt des alten Turms. Er gehört zu einem Atomkraftwerk, das nie in Betrieb ging. Manche wollten ihn unter Denkmalschutz stellen. Andere fürchteten, der Turm werde hohe Kosten verursachen und neuen Streit hervorrufen. In der letzten Versammlung wurde sehr kontrovers diskutiert, und kurz drohte die Lage zu eskalieren. Eine Rednerin konnte mit viel Fingerspitzengefühl die Gemüter beruhigen: „Ich möchte an Sie appellieren, einander zuzuhören.“ Das Zünglein an der Waage könnten am Ende die jungen Wähler gewesen sein. Ein Atommuseum, sagten sie, brauche das Dorf nicht, wohl aber einen Badesee. Der soll 2027 fertig sein, noch vor dem Ende der Legislaturperiode.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.politicalSystem,
              statement: 'Die Mehrheit für den Abriss war sehr groß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.causeEffectScience,
              statement:
                  'In dem Atomkraftwerk wurde viele Jahre Strom produziert.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.multiPartAttributes,
              statement:
                  'Einige Bewohner wollten den Turm als Denkmal schützen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.zeroConditionalInversion,
              statement: 'In der Versammlung gab es auch heftige Momente.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.konjunktivTwoPolite,
              statement: 'Die Rednerin machte die Leute noch wütender.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was Affen über uns verraten',
              body: 'Der Mensch ist ein Säugetier, das über sich selbst nachdenkt. Aber ist er das einzige? Der Philosoph Adrian Moss und die Biologin Lea Quist haben gemeinsam ein Buch geschrieben, das man kaum einem Fach zuordnen kann. Können Affen sich schämen? Haben sie so etwas wie Willensfreiheit? Quist wollte dafür keine neuen Daten erheben, sondern alte neu lesen. Dabei fiel ihr eine Variable auf, die alle übersehen hatten: das Wetter. An heißen Tagen halfen die Tiere einander seltener. „Wir Menschen übrigens auch“, sagt Moss und lacht. Seine Darlegung ist auch für Laien verständlich, das Literaturverzeichnis aber umfasst sechzig Seiten. Wer keine Sekundärliteratur mag, kann es getrost überspringen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.longSentences,
              question: 'Womit beschäftigt sich das Buch?',
              options: [
                'mit der Pflege von Haustieren',
                'mit der Frage, was Affen fühlen und wollen',
                'mit dem Wetter in Afrika',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.academicStyle,
              question: 'Womit hat Lea Quist gearbeitet?',
              options: [
                'mit ganz neuen Versuchen',
                'mit schon vorhandenen Daten',
                'mit Interviews',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.definingClassifying,
              question: 'Was passierte an heißen Tagen?',
              options: [
                'Die Affen unterstützten sich weniger.',
                'Die Affen schliefen mehr.',
                'Die Affen spielten mehr.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.quotingSources,
              question: 'Was ist am Ende des Buches sehr lang?',
              options: [
                'das Interview',
                'die Liste der Quellen',
                'die Danksagung',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Stellenwechsel leicht gemacht?',
              body: 'In vielen Firmen ist die Fluktuation hoch: Nach zwei Jahren ist jeder Dritte wieder weg. Woran liegt das? Der Stipendiat Ole Brix hat 900 Beschäftigte befragt. Nicht das Gehalt sei das wichtigste Schlagwort, sondern der Respekt. Eine steile Hierarchie, in der niemand widersprechen darf, vertreibt gute Leute. Auch der Wunsch nach Selbstständigkeit spielt eine Rolle. Wer aus der Oberschicht kommt, wagt diesen Schritt häufiger, denn er kann Fehler bezahlen. Ein starker Sozialstaat könnte das ausgleichen, meint Brix. Und was rät er den Firmen? Mehr zuhören und weniger verklausuliert schreiben: „Wir trennen uns“ sei ehrlicher als „Wir optimieren das Team“.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.politenessConflict,
              statement: 'Brix hält fehlenden Respekt für einen wichtigen Grund, die Firma zu verlassen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.workCulture,
              statement: 'Menschen aus reichen Familien machen sich seltener selbstständig.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.educationScienceSystem,
              statement: 'Ole Brix hat eine Umfrage gemacht.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.verbOrNounBalance,
              statement: 'Brix empfiehlt den Firmen eine klare Sprache.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'Nach zwei Jahren ist die Hälfte der Beschäftigten nicht mehr da.',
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
                ListeningLine('Was macht ihr da am Zaun?'),
                ListeningLine(
                  'Ach, wir schnacken nur ein bisschen. Komm doch rüber!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.regionalSpoken,
                question: 'Was tun die Leute am Zaun?',
                options: [
                  'Sie unterhalten sich.',
                  'Sie reparieren etwas.',
                  'Sie streiten.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Fenster“ ist ein Lehnwort aus dem Lateinischen.',
                ),
                ListeningLine(
                  'Ach! Ich dachte, das ist ein ganz deutsches Wort.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Was hat die zweite Person gerade gelernt?',
                options: [
                  'wie man ein Fenster baut',
                  'woher ein Wort kommt',
                  'wie man Latein schreibt',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern in der Talkshow haben alle gleichzeitig geredet. Ich habe nach zehn Minuten ausgemacht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.freeSpeechDiscussion,
                question: 'Warum hat die Person nicht weitergesehen?',
                options: [
                  'Sie musste schlafen.',
                  'Das Thema war traurig.',
                  'Es war ein Durcheinander.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Sind diese Tomaten gentechnisch verändert?'),
                ListeningLine(
                  'Nein, die sind einfach so groß. Mein Vater ist ein guter Gärtner.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.hedging,
                question: 'Warum sind die Tomaten so groß?',
                options: [
                  'wegen der guten Pflege',
                  'wegen eines Labors',
                  'wegen des Regens',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In drei Dörfern ist eine Epidemie ausgebrochen. Trinken Sie bitte nur abgekochtes Wasser.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.summarizingMultipleSources,
                question: 'Was sollen die Menschen tun?',
                options: [
                  'nichts mehr essen',
                  'das Wasser vor dem Trinken kochen',
                  'die Dörfer verlassen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum wird das Handy teurer?'),
                ListeningLine(
                  'Wegen der Rohstoffknappheit. Es gibt nicht genug Kupfer.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.genitiveAttributeChains,
                question: 'Was ist der Grund für den Preis?',
                options: [
                  'Es fehlt an Käufern.',
                  'Die Löhne sind gesunken.',
                  'Es fehlt an Material.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Übertragung des Gedichts ins Deutsche ist schön, aber der Humor ist verloren gegangen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.mediationTranslation,
                question: 'Was fehlt in der deutschen Fassung?',
                options: ['der Titel', 'der Reim', 'der Witz'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unter dem Foto steht der falsche Name. Bitte ändern Sie die Bildunterschrift, bevor wir drucken.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.ellipsis,
                question: 'Was muss korrigiert werden?',
                options: [
                  'das Foto selbst',
                  'der Drucker',
                  'der Text unter einem Bild',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er möchte die Oper in einem Schwimmbad inszenieren.',
                ),
                ListeningLine('Mit Wasser?', voice: 1),
                ListeningLine('Ja, und mit einem Chor in Badehosen!'),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.filmTheatreReview,
                question: 'Was ist an dem Plan ungewöhnlich?',
                options: ['die Musik', 'die Uhrzeit', 'der Ort'],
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
                  'Unsere Stadt gibt sich weltoffen, aber im Rathaus gibt es Formulare nur auf Deutsch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.cultureComparison,
                statement: 'Die Person sieht einen Widerspruch.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Oma hat in den Sechzigern für die Bürgerrechte demonstriert. Darauf ist sie bis heute stolz.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.argumentativeText,
                statement: 'Die Oma bereut die Demonstrationen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beim Gipfeltreffen sitzen heute zwölf Regierungschefs an einem Tisch. Die Verständigung klappt mit Kopfhörern und viel Geduld.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.konjunktivOneWish,
                statement: 'Die Regierungschefs treffen sich online.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Viele loben die Exzellenz der Schule. Ich finde eher den Garten herausragend.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.verbPrefixNuance,
                statement: 'Der Person gefällt der Garten besonders gut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Dass das Rad unser Leben revolutionieren konnte, will ich nicht bestreiten. Aber das Bett war auch keine schlechte Erfindung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.insofarClauses,
                statement: 'Die Person findet das Rad unwichtig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Bundesrat hat zugestimmt: Die neue Verordnung verbietet Glasflaschen im Freibad. Bringen Sie bitte Plastikflaschen mit.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.restrictiveConnectors,
                statement: 'Glasflaschen sind im Freibad nicht mehr erlaubt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Schwarzfahren ist ein kleines Delikt, aber es kostet sechzig Euro.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.subjectiveModalityNuances,
                statement: 'Wer ohne Ticket fährt, muss bezahlen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Eine Marille noch, dann ist der Korb voll. Heute Abend koche ich Marmelade.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.poeticLanguage,
                statement: 'Die Person will etwas Süßes kochen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Medienlandschaft hat sich verändert: Früher gab es hier drei Zeitungen, heute nur noch eine.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.reportedSpeechMixed,
                statement: 'Es gibt heute mehr Zeitungen als früher.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam5 = LevelExam(
  id: 'c1-level-exam-5',
  levelCode: 'C1',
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
              lessonId: C1Lesson.insofarClauses,
              question: '___ ich weiß, ist das Museum montags geschlossen.',
              options: ['Sofern', 'Soweit', 'Insofern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.letAlone,
              question: 'Zu dem Fest kommen ___ zehn Leute, mehr sicher nicht.',
              options: ['allenfalls', 'mindestens', 'ebenfalls'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.restrictiveConnectors,
              question: '___ ich an deiner Stelle, ich würde den Vertrag nicht unterschreiben.',
              options: ['Wäre', 'Hätte', 'Würde'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.textConnectors,
              question: 'Der Angeklagte war zur Tatzeit im Krankenhaus. Er kann ___ nicht der Täter sein.',
              options: ['gleichwohl', 'mithin', 'hingegen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivOneWish,
              question: 'Wir ___ uns freuen, Sie bald wieder bei uns begrüßen zu dürfen.',
              options: ['wären', 'hätten', 'würden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Der Minister erklärte, er ___ von den Zahlungen nichts gewusst.',
              options: ['habe', 'haben', 'sei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question:
                  '___ früherer Absprachen gilt ab heute der neue Vertrag.',
              options: ['Damit', 'Obwohl', 'Unbeschadet'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.verbOrNounBalance,
              question: 'Klarer Stil: Wir ___ die Heizung nächste Woche.',
              options: ['reparieren', 'Reparatur', 'Durchführung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Der vor Jahren von einem Tischler ___ Schrank ist noch immer schön.',
              options: ['bauende', 'gebaute', 'gebaut'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Er kam zu spät zum Essen, ___ niemanden wunderte.',
              options: ['das', 'was', 'der'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.participialClauses,
              question: 'Kaum zu Hause ___, setzte sie sich ans Klavier.',
              options: ['ankommend', 'ankommen', 'angekommen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.synonymsNuance,
              question: '„Feuer!“, ___ der Junge aus vollem Hals.',
              options: ['flüsterte', 'brüllte', 'murmelte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.collocations,
              question: 'Wer einmal lügt, der hat das ___ seiner Freunde schnell verspielt.',
              options: ['Misstrauen', 'Verrat', 'Vertrauen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.wordOrderEmphasis,
              question:
                  'Es sind die Nachbarn, ___ uns am meisten geholfen haben.',
              options: ['die', 'was', 'denen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.ellipsis,
              question: 'Er studiert Medizin in Kiel, sie ___ in Mainz.',
              options: ['Theologie', 'studiert es', 'der Theologie'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Sag das ___ nicht deinem Bruder, sonst weiß es morgen die ganze Stadt!',
              options: ['denn', 'bloß', 'etwa'],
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
              question: 'Niemand will die Küche putzen, aber es muss sein. Wir müssen also …',
              options: [
                'auf der Strecke bleiben.',
                'Zweifel hegen.',
                'in den sauren Apfel beißen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.letAlone,
              question:
                  'Wer für wenig Geld viel arbeiten muss, bekommt einen …',
              options: ['Niedriglohn', 'Gedankenstrich', 'Föderalismus'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: 'Er hat mir Geld geliehen, und ich habe es noch nicht zurückgezahlt. Er ist mein …',
              options: ['Moderator', 'Verräter', 'Gläubiger'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Am Sonntag grillieren wir“, schreibt mein Freund aus Basel. Was machen sie?',
              options: [
                'Sie gehen schwimmen.',
                'Sie spielen Karten.',
                'Sie braten draußen Fleisch oder Gemüse.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.summarizingMultipleSources,
              question: 'Die Kranken dürfen zwei Wochen lang niemanden treffen. Sie sind in …',
              options: ['Melancholie', 'Quarantäne', 'Habilitation'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.creativeWriting,
              question:
                  'Alte Türen und Treppen machen oft Geräusche. Sie können …',
              options: ['grillieren', 'korrelieren', 'knarren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.regionalSpoken,
              question: 'Er ist reich, aber einfach und natürlich geblieben. Er ist …',
              options: ['bodenständig', 'destruktiv', 'ausweichend'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.irony,
              question: 'Er liegt mit zwei gebrochenen Beinen im Bett und macht darüber Witze. Das ist …',
              options: ['Sprachmittlung', 'Galgenhumor', 'eine Satire'],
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
              heading: '„Die Insel“ – ein Film mit offenen Fragen',
              body: 'Darf eine Regisseurin einen Roman so stark verändern? Die Verfilmung von „Die Insel“ sorgt für Streit. Im Buch flieht die Protagonistin, weil sie ihren Alltag nicht mehr erträgt; im Film sucht sie Selbstfindung und Ruhe. Der Ton ist lyrisch, viele Szenen kommen ganz ohne Worte aus, nur Geflüster und Wind sind zu hören. Über allem liegt eine leise Melancholie. Die Musik ist mitreißend, die Dirigentin Olga Rehm hat dafür mit einem jungen Orchester gearbeitet. Wer genau hinsieht, findet manche Anspielung auf alte Märchen. Unsere Kolumnistin, die den Film für uns rezensieren sollte, verließ das Kino mit gemischten Gefühlen: „Jede Interpretation ist erlaubt. Nur die Rastlosigkeit der Heldin, das Herz des Buches, ist leider auf der Strecke geblieben.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Worüber wird gestritten?',
              options: [
                'über die Preise im Kino',
                'über die Änderungen gegenüber dem Buch',
                'über die Länge der Musik',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.poeticLanguage,
              question: 'Wie ist die Stimmung des Films?',
              options: [
                'laut und fröhlich',
                'voller Spannung und Gewalt',
                'still und ein wenig traurig',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.appositionComplex,
              question: 'Wer hat an der Musik mitgewirkt?',
              options: [
                'ein berühmter Pianist',
                'die Hauptdarstellerin',
                'junge Musiker',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.literaryAnalysis,
              question: 'Was vermisst die Kolumnistin im Film?',
              options: [
                'die Märchen',
                'die Unruhe der Hauptfigur',
                'die Bilder vom Meer',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Wer entscheidet: Mensch oder Maschine?',
              body: 'Banken, Firmen und sogar Schulen überlassen immer mehr Entscheidungen einem Algorithmus. Das klingt gerecht, doch auch Programme machen Fehler. Der Soziologe Henrik Paulsen hat methodisch sauber untersucht, welche Merkmale sie benutzen. Sein Ergebnis: Oft korrelieren Wohnort und Einkommen, und so bekommen Menschen aus armen Vierteln schlechtere Angebote. „Das dürfen wir nicht hinnehmen“, sagt er. „Wir brauchen eine Ethik für Maschinen.“ Man müsse sie überwachen wie andere Geräte auch. Eine Verharmlosung des Problems sei gefährlich. Zugleich warnt er davor, alles zu verallgemeinern: In der Medizin seien manche Programme bahnbrechend. Man müsse differenziert urteilen und jeden Umstand prüfen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'Programme treffen laut dem Text immer gerechte Entscheidungen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.definingClassifying,
              statement: 'Paulsen hat untersucht, welche Eigenschaften die Programme beachten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.euphemisms,
              statement: 'Paulsen findet das Problem gefährlich.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.cultureComparison,
              statement: 'Er lehnt alle Programme grundsätzlich ab.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.hedging,
              statement: 'In der Medizin sieht Paulsen auch Vorteile.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Eine Stadt in der Krise',
              body: 'Als im Herbst die größte Fabrik von Rosenau schloss, hatten viele Familien Existenzangst. Die Rezession hatte die Region schwer getroffen, und ein Embargo machte die Rohstoffe teuer. Heute gilt Rosenau als Beispiel für gutes Krisenmanagement. Maßgeblich war die Bürgermeisterin. Sie wollte keine Schuldigen suchen, sondern neue Ideen in Gang setzen. Jede Führungskraft der alten Fabrik half zwei Entlassenen bei der Suche nach Arbeit. Eine Ausnahmeregelung erlaubte es, leere Hallen kostenlos zu nutzen, statt sie verfallen zu lassen. Heute sitzen dort kleine Betriebe, einer liefert sogar in mehrere Schwellenländer. Die Kriminalität, vor der viele gewarnt hatten, ist nicht gestiegen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Was machte die Lage in Rosenau schwierig?',
              options: [
                'die schlechte Wirtschaftslage',
                'ein großes Feuer',
                'ein Streit zwischen Nachbarn',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.politenessConflict,
              question: 'Was taten die Führungskräfte der Fabrik?',
              options: [
                'Sie halfen anderen, Arbeit zu finden.',
                'Sie verließen sofort die Stadt.',
                'Sie kauften die Hallen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Was wollte die Bürgermeisterin vor allem?',
              options: [
                'neue Projekte beginnen',
                'Schuldige bestrafen',
                'die Fabrik abreißen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Welche Sorge hat sich nicht bestätigt?',
              options: [
                'dass die Rohstoffe teurer werden',
                'dass die Fabrik schließt',
                'dass es mehr Verbrechen gibt',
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
              heading: 'Leserbriefe zum Artikel „Alles Dialekt?“',
              body: 'Ihr Artikel hat mir gefallen, aber ein Beleg fehlt: Wer sagt, dass Kinder mit zwei Sprachen langsamer lernen? Zweisprachigkeit ist ein Geschenk. Meine Enkel wechseln mühelos und zeigen dabei viel Sensibilität für Menschen. Zwischen dem Selbstbild unserer Schulen und der Wirklichkeit gibt es eine Diskrepanz: Man lobt die Vielfalt, aber zur Debatte stehen immer nur Probleme. Auch Ihr Sprachgebrauch stört mich. Wer Dialekt als „falsches Deutsch“ bezeichnet, will Menschen diffamieren. Und noch etwas zur Form: Bei Ihrer Satzlänge brauche ich eine Pause zum Atmen! Elfriede Maas, Lehrerin in Rente',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.mediationTranslation,
              statement: 'Frau Maas findet es gut, wenn Kinder mit zwei Sprachen aufwachsen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.quotingSources,
              statement: 'Sie hat im Artikel einen Beweis vermisst.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.rareRelatives,
              statement:
                  'Sie meint, dass Schulen so sind, wie sie sich selbst sehen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.registerYouthSlang,
              statement: 'Sie nennt Dialekt „falsches Deutsch“.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.punctuation,
              statement: 'Die Sätze im Artikel sind ihr zu lang.',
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
                ListeningLine('Wo warst du beim Mauerfall?'),
                ListeningLine(
                  'Ich war zwölf und habe geschlafen. Meine Eltern haben mich geweckt.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.pastTensesNarrative,
                question: 'Was hat die Person damals gemacht?',
                options: [
                  'Sie lag im Bett.',
                  'Sie stand an der Mauer.',
                  'Sie war auf Reisen.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Warum träume ich jede Nacht vom Fliegen?'),
                ListeningLine(
                  'Vielleicht will dein Unterbewusstsein dir etwas sagen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.longSentences,
                question: 'Worüber sprechen die beiden?',
                options: [
                  'über eine Flugreise',
                  'über Schlaftabletten',
                  'über Träume',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Moderator hat dreimal gefragt, aber die Ministerin antwortete immer nur ausweichend.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.freeSpeechDiscussion,
                question: 'Was war das Problem im Interview?',
                options: [
                  'Der Ton war kaputt.',
                  'Es gab keine klaren Antworten.',
                  'Die Ministerin kam nicht.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Verstehst du den Brief vom Amt?'),
                ListeningLine(
                  'Kein Wort. Das ist reine Fachsprache.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Warum ist der Brief schwer zu verstehen?',
                options: [
                  'wegen der Handschrift',
                  'wegen eines Flecks',
                  'wegen der vielen Fachwörter',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der alte Graf drohte seinem Sohn mit Enterbung, falls er zum Theater geht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.homonymsFalseFriends,
                question: 'Was könnte der Sohn verlieren?',
                options: [
                  'das Geld der Familie',
                  'seine Rolle am Theater',
                  'seine Freunde',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Spiel gab es Streit. Der Auslöser war eine dumme Bemerkung über die Mütze des Trainers.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.causeEffectScience,
                question: 'Womit begann der Streit?',
                options: [
                  'mit einem falschen Tor',
                  'mit einem Satz über eine Mütze',
                  'mit einem verlorenen Ball',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie schreibt gerade an ihrer Habilitation. In zwei Jahren kann sie Professorin werden.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Wo arbeitet die Frau vermutlich?',
                options: [
                  'in einem Kindergarten',
                  'in einer Bank',
                  'an einer Universität',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Damals entschied jede Siegermacht über ihren Teil der Stadt. Sie mussten ständig miteinander verhandeln.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.konjunktivTwoPolite,
                question: 'Was mussten die Mächte tun?',
                options: [
                  'miteinander sprechen',
                  'die Stadt verlassen',
                  'neue Straßen bauen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In Deutschland haben die Bundesländer viel zu sagen. Das nennt man Föderalismus.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.politicalSystem,
                question: 'Was erfährt man über die Bundesländer?',
                options: [
                  'Sie wurden abgeschafft.',
                  'Sie haben eigene Macht.',
                  'Sie haben alle die gleiche Größe.',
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
                  'In einer Notlage wählen Sie bitte die 112. Bleiben Sie ruhig und nennen Sie zuerst den Ort.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.zeroConditionalInversion,
                statement: 'Man soll zuerst sagen, wo man ist.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unsere Verfassung ist freiheitlich: Jeder darf seine Meinung sagen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.argumentativeText,
                statement: 'Man darf seine Meinung nicht offen äußern.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Das Gericht hat gegen uns entschieden.'),
                ListeningLine('Dann gehen wir zur nächsten Instanz!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.nominalStyleComplex,
                statement: 'Die beiden wollen weiterkämpfen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zum Gedenken an die Opfer schweigen wir nun eine Minute.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.konjunktivOneWish,
                statement: 'Es wird jetzt eine Minute lang Musik gespielt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hunde können Töne wahrnehmen, die für uns nicht zu hören sind.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.verbPrefixNuance,
                statement: 'Hunde hören mehr als Menschen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Darf ich Sie zitieren?'),
                ListeningLine('Ja, aber nur diesen einen Satz.', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.academicStyle,
                statement: 'Man darf einen Satz der Person verwenden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Alle eilen von Termin zu Termin, und die Arbeitsverdichtung nimmt zu. Ich kündige!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.workCulture,
                statement: 'Die Person hat bei der Arbeit genug Ruhe.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ihre Direktheit mag manchen erschrecken, aber ich weiß immer, woran ich bei ihr bin.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.textReference,
                statement: 'Die Person schätzt die offene Art der Frau.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Opa ist so dickköpfig! Er will den Arzt einfach nicht anrufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.particlesAdvanced,
                statement: 'Der Opa hat den Arzt schon angerufen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam8 = LevelExam(
  id: 'c1-level-exam-8',
  levelCode: 'C1',
  number: 8,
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
              question: 'Er spricht kein Wort Dänisch, ___ denn Isländisch.',
              options: ['ganz', 'geschweige', 'erst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.restrictiveConnectors,
              question: '___ Sie den Schlüssel finden, werfen Sie ihn bitte in den Briefkasten.',
              options: ['Obwohl', 'Damit', 'Falls'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: '___ das Wetter auch schlecht sein, wir feiern trotzdem draußen.',
              options: ['Mögen', 'Mag', 'Magst'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.textConnectors,
              question: 'Das Buch ist alt und teuer. ___ möchte ich es unbedingt haben.',
              options: ['Infolgedessen', 'Mithin', 'Nichtsdestotrotz'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivOneWish,
              question: '___ ich Sie bitten, noch einen Moment zu warten?',
              options: ['Dürfte', 'Durfte', 'Dürfe'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question:
                  'Um diese Zeit ___ er längst zu Hause sein. Ruf ihn doch an!',
              options: ['müsste', 'wollte', 'könne'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Die Reparatur ___ Daches hat drei Wochen gedauert.',
              options: ['der', 'dem', 'des'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: 'Er verkaufte das Haus ___ allen Möbeln.',
              options: ['seitens', 'samt', 'binnen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question:
                  'Durch den Schnee könnte der Verkehr ganz zum Erliegen ___.',
              options: ['bringen', 'gehen', 'kommen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Die noch zu ___ Fragen stehen auf Seite zwölf.',
              options: ['klärenden', 'geklärten', 'klären'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Der Fluss trat über die Ufer, ___ viele Keller voll Wasser liefen.',
              options: ['wodurch', 'was', 'wovon'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.rareRelatives,
              question: 'Ich möchte ___ danken, der mir meinen Hut zurückgebracht hat.',
              options: ['derjenige', 'denjenigen', 'demjenigen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.participialClauses,
              question: 'Frisch ___, sah das alte Fahrrad aus wie neu.',
              options: ['streichend', 'gestrichen', 'streichen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: 'Nicht der Preis stört mich, ___ die Farbe.',
              options: ['aber', 'sondern', 'denn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.punctuation,
              question: 'Statt lange zu ___, solltest du einfach anfangen.',
              options: ['redest', 'geredet', 'reden'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.quotingSources,
              question: 'Laut dem Bericht ___ die Zahl der Unfälle.',
              options: ['sinkt', 'gesunken', 'sinken'],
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
              lessonId: C1Lesson.synonymsNuance,
              question: 'Er beschwert sich den ganzen Tag: über das Essen, das Wetter, die Arbeit. Er muss einfach immer …',
              options: ['delegieren', 'formulieren', 'jammern'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.collocations,
              question: 'Ich würde ihm alles geben, ohne zu fragen. Ich habe zu ihm …',
              options: [
                'blindes Vertrauen.',
                'ein Streichquartett.',
                'den Reformstau.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Heute verstehe ich gar nichts, nicht einmal einfache Dinge. Ich muss …',
              options: [
                'ein Brett vor dem Kopf haben.',
                'Öl ins Feuer gießen.',
                'den Sündenbock spielen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.austrianSwissGerman,
              question:
                  'Der Paradeiser gehört in Wien in den Salat. Was ist das?',
              options: ['eine Gurke', 'eine Tomate', 'ein Ei'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.literaryAnalysis,
              question: '„Sein Herz ist aus Stein“ meint man nicht wörtlich, sondern …',
              options: ['stickig', 'prunkvoll', 'metaphorisch'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.quotingSources,
              question: 'Fremde Texte, zum Beispiel Primärliteratur, abschreiben und als eigene ausgeben: Das heißt …',
              options: ['verabschieden', 'plagiieren', 'propagieren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.registerYouthSlang,
              question: '„Meeting“ ist im Deutschen ein …',
              options: ['Anglizismus', 'Streichquartett', 'Vers'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.mediationTranslation,
              question: 'Auch der beste Simultandolmetscher findet hier nichts: Für dieses Wortspiel gibt es in keiner Sprache eine Lösung. Es ist …',
              options: ['diplomatisch', 'freiberuflich', 'unübersetzbar'],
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
              heading: 'Der Weltenbummler kehrt heim',
              body: 'Vierzig Jahre lang war Ulrich Brehm unterwegs: als Koch auf Schiffen, als Gärtner in Marokko, als Kellner in Lima. „Ich habe jeden Kulturschock erlebt, den es gibt“, erzählt er beim Plausch in seiner Küche. Entwurzelt habe er sich nie gefühlt, „denn meine Wurzeln hatte ich im Koffer“. Seit einem Jahr lebt er wieder in Garten am See, dem Ort seiner Kindheit. Dort hat er am Stammtisch alte Freunde getroffen und ein kleines Café eröffnet. Seine Offenheit zieht viele an. Nur eines stört ihn: „Hier riecht es nach nichts. Ich vermisse den Duft der Märkte, sogar den Gestank der Häfen.“ Aus dem Nachlass seiner Mutter hat er ein Klavier behalten. Spielen kann er nicht. „Aber es hört gut zu.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.participialClauses,
              question: 'Wie hat Ulrich Brehm gelebt?',
              options: [
                'Er arbeitete in vielen Ländern.',
                'Er blieb immer am selben Ort.',
                'Er war sein Leben lang Musiker.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.cultureComparison,
              question: 'Was meint er mit den „Wurzeln im Koffer“?',
              options: [
                'Er sammelte Pflanzen.',
                'Er fühlte sich überall ein wenig zu Hause.',
                'Er hatte immer Heimweh.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.creativeWriting,
              question: 'Was fehlt ihm in seinem Heimatort?',
              options: ['gute Musik', 'kräftige Gerüche', 'nette Leute'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Woher hat er das Klavier?',
              options: [
                'Es gehörte seiner Mutter.',
                'Er hat es in Lima gekauft.',
                'Ein Freund hat es ihm geschenkt.',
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
              heading: 'Was wächst denn da?',
              body: 'Auf dem Dach des Rathauses von Erlstadt steht seit einem Jahr eine Wiese. Klingt verrückt, hat aber einen Grund: Man will die Artenvielfalt in der Stadt fördern. Die Datenerhebung läuft noch, doch schon jetzt zählten Schüler 41 Arten von Insekten. Auch eine Forschungslücke wird dadurch kleiner: Bisher wusste niemand, wie weit Wildbienen in Städten fliegen. Der Bürgermeister möchte hervorheben, dass die Wiese kaum Geld kostet. Die Gründe dafür will er noch genauer darlegen, denn es gibt eine Kontroverse: Manche meinen, das Dach sei für Solaranlagen besser geeignet, zumal die Stadt auf Kernkraft verzichten wolle. „Beides geht zusammen“, entgegnet die Gärtnerin, „man muss nur anders denken.“ Die Mittel dafür werde die Stadt bereitstellen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.definingClassifying,
              statement:
                  'Auf dem Dach leben schon viele verschiedene Insekten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.numbersDataLanguage,
              statement: 'Die Zählung ist bereits abgeschlossen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.academicStyle,
              statement: 'Über den Flug der Bienen in Städten wusste man vorher wenig.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.causeEffectScience,
              statement: 'Die Gärtnerin meint, dass man sich zwischen Wiese und Solaranlage entscheiden muss.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.nominalStyleComplex,
              statement: 'Die Stadt will das Projekt finanzieren.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Gastbeitrag: Wem gehört die Straße?',
              body: 'Vor zehn Jahren wäre der Plan undenkbar gewesen: eine Innenstadt ohne Autos. Der Meinungsumschwung kam langsam. Zuerst fürchteten Händler um ihren Absatzmarkt, dann kamen mehr Kunden als je zuvor. Heute hält sogar die konservative Fraktion im Stadtrat das Projekt für richtig. Ich will nichts einräumen, was nicht stimmt: Es gab Fehler. Wer schlecht laufen kann, wurde zuerst vergessen. Der Vermittler der Stadt konnte das mit einem kostenlosen Taxi lösen. Eine Umverteilung von Platz macht nie alle glücklich, und eine Definition von Glück habe ich nicht. Philosophie ist schön, aber am Ende zählen Bänke, Bäume und Toiletten. Mein Appell an andere Städte: Fangen Sie klein an, und hören Sie zu! Die Mittelschicht zieht dann von selbst zurück ins Zentrum.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Was hat sich in zehn Jahren geändert?',
              options: [
                'der Name der Stadt',
                'das Klima',
                'die Einstellung zu dem Plan',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Was befürchteten die Händler am Anfang?',
              options: [
                'dass die Mieten sinken',
                'dass es zu viele Bäume gibt',
                'dass sie weniger verkaufen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question: 'Wie löste man das Problem für Menschen, die schlecht laufen?',
              options: [
                'mit kostenlosen Fahrten',
                'mit einem neuen Parkhaus',
                'mit längeren Öffnungszeiten',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.textReference,
              question: 'Wer kehrt laut dem Text in das Zentrum zurück?',
              options: [
                'nur reiche Leute',
                'Menschen mit mittlerem Einkommen',
                'nur Studenten',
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
              heading: 'Theater im Museum',
              body: 'Das alte Schloss Thurn, seit 2004 Weltkulturerbe, ist prunkvoll und meistens leer. Nun spielt dort die Gruppe „Offene Tür“. Die Inszenierung beginnt im Garten und endet in der Küche. Dazwischen erzählt ein Dichter in jedem Raum eine Strophe, und den letzten Vers dürfen die Gäste selbst schreiben. Es geht um ein Regime, das alle Uhren verbietet. Manches wirkt pathetisch, etwa der Monolog des Königs. Doch die Idee ist packend. Die Moderation übernimmt ein elfjähriges Mädchen, das nie lacht. Das Publikum dafür umso mehr. Der Untertitel lautet: „Eine Stunde ohne Zeit“.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.multiPartAttributes,
              statement: 'Das Schloss ist schlicht gebaut.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.filmTheatreReview,
              statement:
                  'Man bewegt sich während des Stücks durch verschiedene Orte.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.poeticLanguage,
              statement: 'Die Gäste schreiben selbst einen Teil des Textes.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.pastTensesNarrative,
              statement: 'In dem Stück sind Uhren verboten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.freeSpeechDiscussion,
              statement: 'Ein alter Schauspieler führt durch den Abend.',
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
                  'Nach der Matura möchte ich an Ihre Schule. Wie läuft das Auswahlverfahren?',
                ),
                ListeningLine(
                  'Zuerst ein Test, dann ein Gespräch. Von hundert Leuten bekommen drei den Platz.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Was sagt die zweite Person?',
                options: [
                  'Jeder bekommt einen Platz.',
                  'Es gibt nur wenige Plätze.',
                  'Es gibt keinen Test.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Bundestag hat das Gesetz heute mit großer Mehrheit verabschiedet.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.politicalSystem,
                question: 'Was ist heute passiert?',
                options: [
                  'Das Gesetz wurde beschlossen.',
                  'Das Gesetz wurde abgelehnt.',
                  'Die Wahl wurde verschoben.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Pandemie haben wir gelernt, per Video zu arbeiten.',
                ),
                ListeningLine(
                  'Und dabei sind wir geblieben. Das nennt man wohl Resilienz!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.summarizingMultipleSources,
                question: 'Wie arbeiten die beiden heute?',
                options: [
                  'zumindest teilweise am Bildschirm',
                  'nur noch im Büro',
                  'gar nicht mehr',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In meinem Arbeitszeugnis steht, dass ich alles selbst mache.',
                ),
                ListeningLine(
                  'Das ist nicht nur ein Lob. Lerne zu delegieren!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.politenessConflict,
                question: 'Was soll die erste Person tun?',
                options: [
                  'noch mehr arbeiten',
                  'anderen Aufgaben geben',
                  'sofort kündigen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er war im Fernsehen und hat wieder einfache Lösungen versprochen. Reißerisch, wie immer.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.euphemisms,
                question: 'Wie findet die Person den Auftritt?',
                options: [
                  'ehrlich und klug',
                  'übertrieben und billig',
                  'zu leise',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Die Antragstellung hat fristgerecht zu erfolgen.“',
                ),
                ListeningLine(
                  'Typisches Amtsdeutsch! Schreib doch: Stellen Sie den Antrag bis Freitag.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.verbOrNounBalance,
                question: 'Was macht die zweite Person?',
                options: [
                  'Sie stellt einen Antrag.',
                  'Sie lobt den Satz.',
                  'Sie schlägt einen einfacheren Satz vor.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Zur Hochzeit spielt ein Streichquartett.'),
                ListeningLine('Oh, wie schön! Keine laute Band?', voice: 1),
                ListeningLine('Nein, Opa verträgt doch keinen Lärm.'),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.appositionComplex,
                question: 'Warum gibt es keine Band?',
                options: [
                  'wegen der Kosten',
                  'wegen der Nachbarn',
                  'wegen des Großvaters',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Film zeigt die Kindheit eines Mannes, der später Straftäter und Terrorist wurde. Er entschuldigt nichts, aber er stellt Fragen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.argumentativeText,
                question: 'Was macht der Film?',
                options: [
                  'Er feiert den Mann.',
                  'Er sucht nach Erklärungen.',
                  'Er lacht über die Opfer.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Moralisch hat er recht, aber beweisen kann er es nicht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.longSentences,
                question: 'Was fehlt dem Mann?',
                options: ['ein Beweis', 'ein Freund', 'ein gutes Herz'],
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
                  'Der Kabarettist hat zwei Stunden über seine Schwiegermutter geredet. Und sie saß in der ersten Reihe und lachte.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.irony,
                statement: 'Die Schwiegermutter war beleidigt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In der Gentechnik gibt es große Hoffnungen, aber auch offene Fragen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.hedging,
                statement: 'Die Person sieht nur Vorteile.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ein guter Podcast ist meinungsbildend, sagt mein Lehrer.',
                ),
                ListeningLine(
                  'Dann solltest du mehr als einen hören.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.reportedSpeechMixed,
                statement:
                    'Die zweite Person rät, verschiedene Quellen zu hören.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie arbeitet freiberuflich als Fotografin. Ihre vielen Kunden schätzen ihre Verlässlichkeit.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.workCulture,
                statement: 'Die Frau ist bei einer Firma fest angestellt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Es ist stickig hier. Können wir ein Fenster öffnen?',
                ),
                ListeningLine(
                  'Klar, und danach gehen wir auf einen Plausch zu Lotte.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.regionalSpoken,
                statement: 'Die Person möchte frische Luft.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Mann auf dem Foto lächelt, aber darunter steht in einer Klammer „Trauerfeier“. Da stimmt etwas nicht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.ellipsis,
                statement: 'Bild und Text passen nicht zusammen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Redner sprach eine Stunde. Nach der Festrede gab es Suppe. Endlich!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.verbPrefixNuance,
                statement: 'Die Suppe gab es vor der Rede.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der ewige Zank um den Parkplatz hat aufgehört. Sie teilen ihn sich jetzt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.particlesAdvanced,
                statement:
                    'Die beiden haben eine Lösung für den Parkplatz gefunden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zu dem Engpass bei den Medikamenten kam es, weil nur eine Fabrik sie herstellt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.insofarClauses,
                statement: 'Es gibt mehrere Fabriken für diese Medikamente.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

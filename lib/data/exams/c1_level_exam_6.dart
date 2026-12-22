import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 6 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam6 = LevelExam(
  id: 'c1-level-exam-6',
  levelCode: 'C1',
  number: 6,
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
              question: 'Je länger der ___ über dieses Thema dauert, desto sachlicher wird er.',
              options: ['diskutieren', 'Diskurs', 'diskutiert'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.restrictiveConnectors,
              question: '___ sich die Lage ändern, informieren wir Sie sofort.',
              options: ['Wäre', 'Hätte', 'Sollte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.zeroConditionalInversion,
              question:
                  'Wie ___ auch sei, wir müssen jetzt eine Lösung finden.',
              options: ['das', 'den', 'dem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.textConnectors,
              question: 'Die einen feierten, die anderen ___ saßen still in der Ecke.',
              options: ['indes', 'sodass', 'sofern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question:
                  '___ es möglich, den Termin auf Mittwoch zu verschieben?',
              options: ['Hätte', 'Würde', 'Wäre'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question:
                  'Sie ___ zu Hause sein, denn in ihrem Zimmer brennt Licht.',
              options: ['dürfen', 'dürfte', 'wollte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Bei ___ dieses Angebots entstehen Ihnen keine Kosten.',
              options: [
                'Inanspruchnahme',
                'in Anspruch nehmen',
                'beanspruchen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Nicht nur der Verfall, auch die Lage ___ alten Fabrik zieht Fotografen an.',
              options: ['die', 'der', 'des'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ Ihrer Anfrage vom 2. Mai schicken wir Ihnen die neuen Preise.',
              options: ['Mangels', 'Betreffs', 'Trotz'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Man sollte die Kosten nicht außer Acht ___.',
              options: ['lassen', 'stellen', 'nehmen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Die auf dem Markt ___ Tomaten kommen aus Spanien.',
              options: ['anbietenden', 'angeboten', 'angebotenen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Der Strom fiel aus, ___ alle Kerzen suchten.',
              options: ['woraufhin', 'worüber', 'was'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.rareRelatives,
              question:
                  'Alle ___, die noch keinen Ausweis haben, warten bitte hier.',
              options: ['diejenigen', 'derjenige', 'dieselbe'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.participialClauses,
              question:
                  '___ gesagt, hat mir der Film nicht besonders gefallen.',
              options: ['Ehrlich', 'Ehrliche', 'Ehrlichkeit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.appositionComplex,
              question: 'Wir besuchten Frau Amsel, ___ frühere Lehrerin meiner Mutter.',
              options: ['der', 'die', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.wordOrderEmphasis,
              question: '___ Bruder kannst du alles erzählen, mir aber nicht.',
              options: ['Meinen', 'Mein', 'Meinem'],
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
              lessonId: C1Lesson.synonymsNuance,
              question: 'Vor Angst brachte er kein klares Wort heraus. Er begann zu …',
              options: ['stammeln', 'dirigieren', 'verfilmen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Bei Familie Kunze gab es schon wieder Streit. Umgangssprachlich: Es gab …',
              options: ['Duft', 'Reim', 'Zoff'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.quotingSources,
              question: 'Etwas mit eigenen Worten wiedergeben: Das heißt …',
              options: ['vererben', 'aussterben', 'paraphrasieren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.definingClassifying,
              question: '„Obst“ ist für Apfel, Birne und Kirsche der …',
              options: ['Bindestrich', 'Oberbegriff', 'Notstand'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.austrianSwissGerman,
              question: 'Im Jänner liegt in Innsbruck oft Schnee. Welcher Monat ist das?',
              options: ['Januar', 'Juni', 'November'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: 'Wer einer Bank Geld zurückzahlen muss, ist ihr …',
              options: ['Pionier', 'Schuldner', 'Kritiker'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.euphemisms,
              question: '„Die sollen alle verschwinden!“, schreibt jemand über eine Minderheit. Solche Texte sind …',
              options: ['Eigeninitiative', 'Rhetorik', 'Hetze'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.freeSpeechDiscussion,
              question: 'Sie hat auf jede Frage sofort eine witzige Antwort. Sie ist …',
              options: ['melancholisch', 'föderal', 'schlagfertig'],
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
              heading: 'Der Parfümeur vom Lindenhof',
              body: 'Ein Duft kann mehr erzählen als ein Foto, davon ist Leander Roth überzeugt. Seit dreißig Jahren mischt er im Kanton Aarental Parfüms, die an Orte erinnern: an eine Bibliothek, an nasses Gras, an die Küche der Großmutter. „Unsere Wahrnehmung beginnt mit der Nase“, sagt er, „meistens unbewusst.“ Sein Wissen will er an die Enkelin vererben, doch die studiert lieber Architektur. Roth nimmt es mit Bodenständigkeit: „Man muss auch einmal in sich gehen und loslassen können.“ Ein Sender wollte sein Leben verfilmen. Er sagte ab. Zu oft schon hätten Kritiker seine Arbeit als altmodisch bezeichnet. „Melancholisch bin ich nicht“, sagt er. „Mein Beruf wird nicht aussterben. Solange Menschen eine Nase haben, gibt es auch Erinnerungen.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.creativeWriting,
              question: 'Woran sollen die Parfüms erinnern?',
              options: [
                'an bestimmte Orte',
                'an berühmte Personen',
                'an Tiere',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Was wünscht sich Roth von seiner Enkelin?',
              options: [
                'dass sie einen Film dreht',
                'dass sie sein Wissen übernimmt',
                'dass sie in die Stadt zieht',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.longSentences,
              question: 'Was sagt Roth über das Riechen?',
              options: [
                'Es ist unwichtig.',
                'Man kann es nicht lernen.',
                'Es geschieht oft, ohne dass wir es merken.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Warum gibt es keinen Film über ihn?',
              options: [
                'Der Sender hatte kein Geld.',
                'Er wollte keinen.',
                'Seine Enkelin war dagegen.',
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
              heading: 'Ein Plan gegen Rückenschmerzen',
              body: 'Rückenschmerzen sind längst eine Volkskrankheit. Sie kosten das Gesundheitswesen jedes Jahr viel Geld. Eine neue Analyse zeigt nun eine Wechselwirkung zwischen Körper und Arbeit: Wer viel sitzt und wenig entscheiden darf, leidet öfter. Die Forscher mussten dafür eine riesige Datenmenge ordnen. Ihre Fragestellung war einfach: Was hilft wirklich? Die Antwort überrascht, denn teure Stühle halfen kaum. Wichtiger war der Führungsstil im Betrieb. Wo Chefs Eigeninitiative erlaubten, gab es weniger Kranke. Eine Verallgemeinerung sei allerdings nicht möglich, warnt die Soziologin Marie Klee: „Bei Selbstständigen sehen wir das Gegenteil. Dort führt zu viel Freiheit manchmal zur Selbstausbeutung.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.summarizingMultipleSources,
              statement: 'Rückenschmerzen sind ein seltenes Problem.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.academicStyle,
              statement: 'Die Forscher wollten herausfinden, was gegen die Schmerzen hilft.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.politenessConflict,
              statement: 'Teure Stühle waren die beste Lösung.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.cultureComparison,
              statement: 'Das Ergebnis gilt nicht für alle Berufe.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.workCulture,
              statement: 'Manche Selbstständige arbeiten zu viel.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwei Zonen, ein Fluss',
              body: 'In unserem Dorf verlief nach dem Krieg eine Grenze: Westlich des Flusses begann eine andere Besatzungszone. Die Teilung trennte sogar Geschwister. Meine Großmutter erzählte, wie ihr Bruder jeden Sonntag am anderen Ufer stand und winkte. Sprechen konnten sie nicht, dafür war der Fluss zu breit. Als der Waffenstillstand endlich zum Frieden wurde und die Brücke wieder stand, lief er als Erster hinüber. „Ich wollte ein Versprechen einlösen“, sagte er: Er hatte ihr am letzten Tag ein Fahrrad versprochen. Heute erinnert eine Gedenkfeier jedes Jahr an diesen Tag. Die Rede hält diesmal eine Schülerin. Sie hat dafür die Namen ihrer Ahnen gesammelt, die am Fluss gelebt haben.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.pastTensesNarrative,
              question: 'Wo standen die Geschwister am Sonntag?',
              options: [
                'auf der neuen Brücke',
                'an zwei verschiedenen Ufern',
                'in der Kirche',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.collocations,
              question: 'Was brachte der Bruder vermutlich mit?',
              options: ['ein Fahrrad', 'einen Brief', 'ein Boot'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.konjunktivOneWish,
              question: 'Was passiert heute einmal im Jahr?',
              options: [
                'Man erinnert gemeinsam an damals.',
                'Man baut eine neue Brücke.',
                'Man schwimmt durch den Fluss.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.politicalSystem,
              question: 'Wer spricht dieses Jahr?',
              options: ['eine Schülerin', 'der Bruder', 'die Großmutter'],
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
              heading: 'Glosse: Das Wort des Jahres',
              body: 'Jedes Jahr im Winter suchen kluge Leute ein Unwort. Ich habe einen Vorschlag: „zeitnah“. Kein Mensch weiß, was es heißt. Morgen? Im Mai? Wer mir „zeitnah“ schreibt, meint unmissverständlich: Rechnen Sie nicht mit mir. Ein Fachbegriff ist es auch nicht. Man merkt sofort, dass der Text von jemandem ohne Sprachgefühl stammt. Aber gut, ich will die Kirche im Dorf lassen. Es gibt Schlimmeres als ein Wort. Zum Beispiel den Bindestrich in „Wohl-Fühl-Tee“. Oder meine eigene Sturheit: Ich schreibe solche Texte seit zwanzig Jahren, und noch immer antwortet mir der Kundendienst: „Wir kümmern uns zeitnah.“',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.textConnectors,
              statement: 'Der Text ist humorvoll gemeint.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.irony,
              statement: 'Der Autor findet das Wort „zeitnah“ sehr präzise.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.verbOrNounBalance,
              statement:
                  'Der Autor schreibt zum ersten Mal einen solchen Text.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.idiomsAdvanced,
              statement: 'Der Autor sagt, dass es schlimmere Dinge gibt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.punctuation,
              statement: 'Auch eine Schreibweise stört ihn.',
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
                ListeningLine(
                  'Ohne Hilfe würden viele verelenden. Vom Existenzminimum kann man die Miete zahlen und essen, aber keine Bücher kaufen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.letAlone,
                question: 'Was sagt die Person über das Geld?',
                options: [
                  'Es reicht für schöne Reisen.',
                  'Es reicht nicht einmal für Brot.',
                  'Es reicht nur für das Nötigste.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wer ist im Film der Gegenspieler des Kommissars?',
                ),
                ListeningLine(
                  'Seine eigene Schwester. Das ist ja das Spannende!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.literaryAnalysis,
                question: 'Was macht den Film spannend?',
                options: [
                  'Der Kommissar stirbt am Anfang.',
                  'Es gibt keine Musik.',
                  'Zwei Geschwister kämpfen gegeneinander.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  '„Herz“ und „Schmerz“, das ist doch der älteste Reim der Welt!',
                ),
                ListeningLine('Stimmt. Ich suche etwas Besseres.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.poeticLanguage,
                question: 'Was macht die zweite Person gerade?',
                options: [
                  'Sie geht zum Arzt.',
                  'Sie schreibt ein Gedicht oder ein Lied.',
                  'Sie räumt den Keller auf.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist das, was die Firma macht, kriminell?'),
                ListeningLine(
                  'Nein, sie nutzt nur eine Gesetzeslücke. Ethisch finde ich es trotzdem falsch.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.hedging,
                question: 'Was denkt die zweite Person?',
                options: [
                  'Es ist verboten.',
                  'Es ist erlaubt, aber nicht richtig.',
                  'Es ist völlig in Ordnung.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Berichterstattung über den Unfall war schlimm. Die Zeitung hat sogar den Namen des Kindes gedruckt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.reportedSpeechMixed,
                question: 'Was kritisiert die Person?',
                options: [
                  'Die Zeitung hat zu viel Privates gezeigt.',
                  'Die Zeitung hat nichts geschrieben.',
                  'Das Kind hat gelogen.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei meinem Auslandsaufenthalt in Oslo habe ich gelernt, für mich selbst zu kochen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Was hat die Person in Oslo gelernt?',
                options: [
                  'Ski zu fahren',
                  'sich Essen zu machen',
                  'Norwegisch zu schreiben',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Übersetzen Sie bitte nicht Wort für Wort, sondern sinnentsprechend. Die Kunden sollen es leicht verstehen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.mediationTranslation,
                question: 'Was ist hier wichtig?',
                options: [
                  'die gleiche Zahl von Wörtern',
                  'die Rechtschreibung',
                  'die Verständlichkeit',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen des Hochwassers gilt im Süden der Notstand. Der Krisenstab trifft sich heute um zwölf.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.zeroConditionalInversion,
                question: 'Was ist im Süden passiert?',
                options: [
                  'Es gab ein Erdbeben.',
                  'Es gab eine Überschwemmung.',
                  'Es gab einen Streik.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Warum sind die Regale leer? Das schadet doch unserer Wettbewerbsfähigkeit!',
                ),
                ListeningLine(
                  'Die Lieferkette ist unterbrochen. Ein Schiff steckt im Kanal fest.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.genitiveAttributeChains,
                question: 'Warum fehlen die Waren?',
                options: [
                  'wegen zu vieler Kunden',
                  'wegen eines Feiertags',
                  'wegen eines Problems beim Transport',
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
                  'Der Text ist satirisch. Worauf wollte er mit dem Satz über die Schuhe anspielen?',
                ),
                ListeningLine('Na, auf deinen Unfall beim Tanzen!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.ellipsis,
                statement: 'Der Satz war eine Erinnerung an etwas Peinliches.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwischen den vielen Bewerbern konnte nur eine herausragen: die junge Frau aus Linz.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.verbPrefixNuance,
                statement: 'Die Frau aus Linz war besser als die anderen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher musste mein Uropa als Musiker umherziehen und jeden Abend in einem anderen Dorf spielen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.regionalSpoken,
                statement: 'Der Uropa hatte einen festen Arbeitsplatz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kurz vor Schluss konnte der Trainer das Ruder herumreißen. Am Ende stand es drei zu zwei.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.causeEffectScience,
                statement: 'Die Mannschaft hat doch noch gewonnen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit im Laden eine Überwachungskamera hängt, wird weniger gestohlen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.argumentativeText,
                statement: 'Die Kamera hat nichts gebracht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Plädoyer der Anwältin dauerte zwei Stunden. Danach waren viele müde, aber überzeugt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.registerYouthSlang,
                statement: 'Die Rede der Anwältin war kurz.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Fremdbild ist oft schlechter, als wir denken.',
                ),
                ListeningLine(
                  'Bei mir ist es umgekehrt: Andere mögen mich lieber als ich mich selbst.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.textReference,
                statement: 'Die zweite Person sieht sich selbst kritischer als die anderen sie.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Niemand konnte den Minister veranlassen, schneller zu arbeiten. Das Gesetzgebungsverfahren hat zwei Jahre gedauert. Jetzt tritt die Reform endlich in Kraft.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.numbersDataLanguage,
                statement: 'Die neuen Regeln gelten bald oder schon jetzt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Moderatorin lobte die Loyalität der Zuschauer: Manche schauen die Sendung seit dem ersten Tag.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.freeSpeechDiscussion,
                statement: 'Die Sendung hat treue Zuschauer.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

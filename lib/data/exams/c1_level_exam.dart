import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 1 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam = LevelExam(
  id: 'c1-level-exam',
  levelCode: 'C1',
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
              lessonId: C1Lesson.insofarClauses,
              question: 'Der Vergleich stimmt nur ___, als beide Städte am Meer liegen.',
              options: ['insoweit dass', 'insofern', 'dennoch'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.letAlone,
              question:
                  'Er kann nicht einmal ein Ei kochen, ___ ein ganzes Menü.',
              options: ['es sei denn', 'geschweige als', 'geschweige denn'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.restrictiveConnectors,
              question: '___ Sie Fragen haben, rufen Sie uns bitte an.',
              options: ['Hätten', 'Seien', 'Sollten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: '___ es Regen oder Schnee, wir gehen jeden Tag mit dem Hund hinaus.',
              options: ['Sei', 'Seien', 'Ist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivOneWish,
              question: '___ dieses Haus viele glückliche Jahre sehen!',
              options: ['Mag', 'Mochte', 'Möge'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Der Sprecher sagte, die Verletzten ___ bereits im Krankenhaus.',
              options: ['seien', 'sei', 'wäre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Nach ___ aller Tests kam das Gerät auf den Markt.',
              options: ['Durchführung', 'durchführen', 'durchgeführt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.genitiveAttributeChains,
              question: 'Die Kosten ___ Umbaus der alten Halle sind gestiegen.',
              options: ['der', 'des', 'dem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ Vertrags ist die Miete am ersten Tag des Monats zu zahlen.',
              options: ['Laut den', 'Laut die', 'Laut des'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.multiPartAttributes,
              question: 'Wir wohnten in einem von zwei Schwestern liebevoll ___ kleinen Hotel.',
              options: ['führenden', 'geführten', 'geführt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.relativeContinuing,
              question: 'Sie hat die Prüfung bestanden, ___ alle sehr überrascht hat.',
              options: ['das', 'die', 'was'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.participialClauses,
              question: 'In Rom ___, suchten sie zuerst ein Zimmer.',
              options: ['ankommend zu sein', 'angekommen', 'ankommen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.appositionComplex,
              question: 'Der Brief war an Herrn Adler, ___ alten Nachbarn, gerichtet.',
              options: ['unseren', 'unser', 'unserem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.wordOrderEmphasis,
              question:
                  'Es war meine Tante, ___ mir das Schwimmen beigebracht hat.',
              options: ['was', 'der', 'die'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.longSentences,
              question: 'Ich hoffe, dass das Paket, das ich gestern abgeschickt habe, bald ___.',
              options: ['ankommt', 'ankommen', 'kommt an'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.numbersDataLanguage,
              question:
                  '48 von 100 Gästen, also ___ die Hälfte, kamen mit dem Rad.',
              options: ['gut', 'knapp', 'über'],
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
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Er hat mutmaßlich eine Bank überfallen, nun sucht die Polizei ihn überall. Das heißt, sie … nach ihm.',
              options: ['plädiert', 'fahndet', 'appelliert'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Jemand ist gestorben. Seine Frau und seine Kinder sind die …',
              options: ['Stipendiaten', 'Virtuosen', 'Hinterbliebenen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.functionalVerbAdvanced,
              question:
                  'Ich weiß, dass der Weg lang ist, aber das will ich gern …',
              options: [
                'jemandem ins Wort fallen.',
                'in Kauf nehmen.',
                'aus dem Stegreif.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.konjunktivTwoPolite,
              question: 'Beide Seiten müssen nachgeben. Jede Seite macht ein …',
              options: ['Zugeständnis', 'Manuskript', 'Souveränität'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Zwei Nachbarn streiten. Ein Dritter hilft ihnen, den Streit zu …',
              options: ['schlichten', 'komponieren', 'erspähen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.austrianSwissGerman,
              question: 'Für den österreichischen Kuchen braucht man …',
              options: ['ein Trottoir', 'eine Matura', 'Topfen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.summarizingMultipleSources,
              question:
                  'Wer Grippe hat, soll zu Hause bleiben, denn Grippe ist …',
              options: ['ansteckend', 'samtig', 'vertraglich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.creativeWriting,
              question: 'Der Stoff ist weich und glatt. Er fühlt sich … an.',
              options: ['samtig', 'deftig', 'prekär'],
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
              heading: 'Der stille Virtuose',
              body: 'Als der Geiger Anton Relling im Alter von 88 Jahren starb, stand in den Zeitungen kaum etwas über ihn. Dabei war er in seiner Jugend ein gefeierter Virtuose, der ganze Konzerte aus dem Stegreif spielen konnte. Mit dreißig hörte er plötzlich auf, öffentlich aufzutreten, und begann, für Kinder zu komponieren. Für ihn war das ein Reifeprozess. „Der Applaus hat mich müde gemacht“, erzählte er später einem Weggefährten. Eine Würdigung bekam er erst jetzt: Seine Heimatstadt hat die Fassade der Musikschule mit einem großen Porträt geschmückt. Das Bild ist ein Blickfang und hat viel Aufsehen erregt. Die bunten Vögel darauf sollen die Töne symbolisieren. Streng genommen passt es nicht zu ihm, meint seine Tochter: „Mein Vater hätte sich lieber einen Baum gewünscht.“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.idiomsAdvanced,
              question: 'Was konnte Relling als junger Mann besonders gut?',
              options: [
                'Bilder für Schulen malen',
                'ohne Vorbereitung spielen',
                'Texte für Zeitungen schreiben',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.verbPrefixNuance,
              question: 'Warum trat er nicht mehr auf?',
              options: [
                'Er war schwer krank.',
                'Niemand kam zu seinen Konzerten.',
                'Er hatte genug vom Beifall.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.ellipsis,
              question: 'Wie wirkt das neue Bild auf die Menschen?',
              options: [
                'Es wird kaum bemerkt.',
                'Es fällt sofort auf.',
                'Es macht vielen Kindern Angst.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Was denkt die Tochter über das Bild?',
              options: [
                'Es entspricht nicht seinem Charakter.',
                'Es ist zu klein geraten.',
                'Es sollte im Museum hängen.',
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
              heading: 'Was ist typisch für uns?',
              body: '„Sind Menschen in der Großstadt kälter?“ Dieses Stereotyp hört man oft. Eine Gruppe von Studierenden zweifelte an seiner Plausibilität und hat es empirisch geprüft. In zwölf Städten ließen sie auf der Straße einen Schlüssel fallen. Das Ergebnis: In großen Städten halfen schätzungsweise sieben von zehn Personen, auf dem Dorf waren es acht. Die Abweichung ist also klein. Demgegenüber war ein anderer Unterschied deutlich: Wer es eilig hatte, half viel seltener. „Mit Individualismus oder Kultur hat das wenig zu tun“, sagt die Leiterin. „Hilfe hängt von der Zeit ab, die wir haben.“ Des Weiteren zeigte sich, dass ältere Leute häufiger stehen blieben. Der Schulabschluss spielte keine Rolle: Menschen mit Hochschulreife halfen nicht öfter als andere. Eine einfache Klassifikation in „kalt“ und „warm“ sei daher eine Übertreibung.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.academicStyle,
              statement: 'Die Studierenden haben ihre Frage mit einem Experiment untersucht.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.rareRelatives,
              statement: 'In Großstädten half fast niemand.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.textReference,
              statement: 'Wer keine Zeit hatte, half seltener.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.definingClassifying,
              statement:
                  'Die Leiterin teilt Menschen gern in zwei Gruppen ein.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Ein Kiez kämpft um seinen Markt',
              body: 'Seit 1920 gibt es im Kiez rund um den Lindenplatz einen Markt mit Suppen, Käse und Blumen, einen Ort, mit dem viele sich identifizieren. Das Essen ist einfach und deftig. Jetzt will die Stadt die Abwicklung an eine private Firma auslagern. Für viele Händler wäre das ein Vertrauensbruch, denn vertraglich war ihnen der Platz bis 2030 versprochen. Bei der Versammlung am Dienstag wuchs der Widerstand. „Wir fordern ein Mitspracherecht!“, rief eine Händlerin. Ein Vertreter der Stadt versuchte zu deeskalieren. Er wollte noch einmal bekräftigen, dass der Markt bleibt und sogar barrierefrei wird. Die Rechtslage sei allerdings kompliziert. Ob seine Überzeugungskraft reicht, wird sich zeigen: Die Händler haben ein Gutachten bestellt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r9',
              lessonId: C1Lesson.regionalSpoken,
              question: 'Was kann man auf dem Markt unter anderem essen?',
              options: [
                'nur kalte Salate',
                'ausschließlich Fisch',
                'kräftige, sättigende Gerichte',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.collocations,
              question: 'Warum ärgern sich die Händler?',
              options: [
                'Sie müssen ab sofort mehr Steuern zahlen.',
                'Der Markt war zu voll.',
                'Die Stadt hält ihr Versprechen vielleicht nicht.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.politenessConflict,
              question: 'Was verlangt die Händlerin?',
              options: [
                'Sie will einen neuen Stand geschenkt bekommen.',
                'Sie will mitentscheiden dürfen.',
                'Sie will den Markt schließen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.verbOrNounBalance,
              question: 'Was verspricht der Vertreter der Stadt?',
              options: [
                'Der Markt wird doppelt so groß.',
                'Auch Menschen im Rollstuhl sollen den Markt leicht besuchen können.',
                'Die Preise werden halbiert.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.restrictiveConnectors,
              question: 'Was ist laut dem Vertreter schwierig?',
              options: [
                'das Wetter im Winter',
                'die juristische Situation',
                'der Verkehr am Lindenplatz',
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
              heading: 'Energie im Wandel der Zeit',
              body: 'Die Industrialisierung wäre ohne Kohle nicht möglich gewesen. Sie trieb Maschinen an, heizte Wohnungen und galt als große Errungenschaft. Lange blieb sie der wichtigste Energieträger. Heute wissen wir, welche Folgen das hatte: Jedes Ökosystem auf der Erde ist inzwischen betroffen, und schon kleine Veränderungen können große Schäden auslösen. Die Politik befindet sich in einem Spannungsfeld: Sie muss das Klima schützen, zugleich aber Arbeitsplätze sichern. „Es geht um die Zukunftsfähigkeit ganzer Regionen“, sagt die Forscherin Mira Holm. Den Kritikern, die vor hohen Kosten warnen, lässt sich entgegenhalten, dass Nichtstun auf Dauer noch teurer wird.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.causeEffectScience,
              statement: 'Kleine Veränderungen in der Natur bleiben immer ohne Folgen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.argumentativeText,
              statement:
                  'Die Politik muss mehrere Ziele gleichzeitig beachten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.workCulture,
              statement: 'Mira Holm denkt an die Zukunft der Regionen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.pastTensesNarrative,
              statement:
                  'Kohle spielte in der Geschichte nur eine kleine Rolle.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.euphemisms,
              statement: 'Nach Meinung des Textes ist es am billigsten, nichts zu tun.',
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
                  'Der Bundeskanzler hat heute in einer Rede den Wahlkampf eröffnet. Seine Gegner nannten die Rede populistisch.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.politicalSystem,
                question: 'Wie bewerten die Gegner die Rede?',
                options: [
                  'Sie sei zu lang und langweilig gewesen.',
                  'Sie sei mutig und ehrlich gewesen.',
                  'Sie sei zu einfach und wolle nur gefallen.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Muss ich zu jeder Sitzung kommen?'),
                ListeningLine(
                  'Ja, in diesem Seminar gilt Anwesenheitspflicht. Zweimal dürfen Sie fehlen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Wie oft darf man fehlen?',
                options: ['höchstens zwei Mal', 'so oft man will', 'gar nicht'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe dein Manuskript gelesen. Die Geschichte ist wunderbar, aber an der Zeichensetzung musst du noch arbeiten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.punctuation,
                question: 'Was muss verbessert werden?',
                options: ['die Handlung', 'die Kommas und Punkte', 'der Titel'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was heißt denn „z. T.“?'),
                ListeningLine(
                  'Das ist eine Abkürzung und bedeutet „zum Teil“.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.registerYouthSlang,
                question: 'Worüber sprechen die beiden?',
                options: [
                  'über eine kurze Schreibweise',
                  'über einen Zug',
                  'über ein Teil im Auto',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns gibt es eine alte Gepflogenheit: Wer Geburtstag hat, bringt den Kuchen selbst mit.',
                ),
                ListeningLine('Ach so, dann backe ich heute Abend!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.cultureComparison,
                question: 'Wann hat die zweite Person vermutlich Geburtstag?',
                options: ['morgen', 'vor einer Woche', 'im nächsten Sommer'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ihr Text ist gut, aber ich vermisse die Quellenangabe. Woher stammen diese Zahlen?',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.quotingSources,
                question: 'Was fehlt im Text?',
                options: [
                  'der Name des Lesers',
                  'die Herkunft der Zahlen',
                  'ein Foto',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wollte sie nichts erwidern, als du dich entschuldigt hast?',
                ),
                ListeningLine(
                  'Nein, sie hat nur aus dem Fenster gesehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.synonymsNuance,
                question: 'Wie hat die Frau reagiert?',
                options: [
                  'Sie hat geschimpft.',
                  'Sie hat ihm verziehen.',
                  'Sie hat geschwiegen.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich mag den Erzähler in diesem Roman. Er ist ein Hund und versteht die Menschen nie ganz richtig.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.literaryAnalysis,
                question: 'Wer erzählt die Geschichte?',
                options: ['ein Tier', 'ein alter Mann', 'ein Kind'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Entschuldigen Sie, ich will niemandem ins Wort fallen, aber wir haben nur noch fünf Minuten.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.freeSpeechDiscussion,
                question: 'Was möchte die Person sagen?',
                options: [
                  'Das Thema ist langweilig.',
                  'Alle sollen lauter sprechen.',
                  'Die Zeit ist knapp.',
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
                ListeningLine('Ganz toll, jetzt regnet es auch noch!'),
                ListeningLine(
                  'Deine Ironie hilft uns jetzt auch nicht weiter.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.irony,
                statement: 'Die erste Person freut sich über den Regen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Bruder forscht an der Stammzelle. Er sagt, man wisse gewissermaßen erst die erste Seite von einem langen Buch.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.hedging,
                statement:
                    'Nach Meinung des Bruders weiß man schon fast alles.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bezugnehmend auf Ihr Schreiben teilen wir Ihnen mit, dass die Lieferung erst im März erfolgen kann.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.textConnectors,
                statement: 'Die Ware kommt später.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('In dem alten Gedicht steht „ihr Antlitz“.'),
                ListeningLine(
                  'Das heißt einfach „ihr Gesicht“. So würde heute niemand mehr sprechen.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.poeticLanguage,
                statement:
                    'Das Wort „Antlitz“ benutzt man heute im Alltag oft.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wenn der Ausgangstext schon unklar ist, kann auch die beste Übersetzung nicht klar sein.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.mediationTranslation,
                statement: 'Ein unklarer Originaltext ist ein Problem für die Übersetzung.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Seit zwei Jahren hat er nur kurze Verträge und kaum Geld. Seine Lage ist wirklich prekär.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.letAlone,
                statement: 'Der Mann lebt in finanzieller Sicherheit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Besetzung in dem Film war gut, aber es wurde ständig dieselbe Limonade gezeigt. Das ist doch Schleichwerbung!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.reportedSpeechMixed,
                statement: 'Die Person findet, dass in dem Film heimlich geworben wird.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zuerst war ich gegen den Plan, aber die Rednerin hat mich überzeugt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.wordOrderEmphasis,
                statement: 'Die Person ist jetzt für den Plan.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Abends werden unsere Gespräche oft philosophisch: Es geht um Glück, Freiheit und Wahrheitssuche.',
                ),
                ListeningLine('Und wer räumt den Tisch ab?', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.longSentences,
                statement:
                    'Die Gespräche drehen sich am Abend um große Lebensfragen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';
import 'c1_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى C1. محتوى أصلي، والأسماء والأماكن خيالية.
const c1LevelExam4 = LevelExam(
  id: 'c1-level-exam-4',
  levelCode: 'C1',
  number: 4,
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
              question: 'Ich stimme dir nur ___ zu, als auch ich den Preis zu hoch finde.',
              options: ['insoweit', 'inwieweit', 'soweit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: C1Lesson.letAlone,
              question:
                  'Im Sommer ist es hier laut, und am Wochenende erst ___.',
              options: ['geschweige', 'recht', 'kaum'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: C1Lesson.restrictiveConnectors,
              question: 'Der Flug ist teuer, ___ das Gepäck noch gar nicht bezahlt ist.',
              options: ['womit', 'wofür', 'wobei'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: C1Lesson.zeroConditionalInversion,
              question: 'Jeder braucht einen Freund, ___ es auch nur ein Hund.',
              options: ['seien', 'hat', 'sei'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: C1Lesson.konjunktivOneWish,
              question: 'Dem ganzen Team ___ unser herzlicher Dank.',
              options: ['gebühren', 'wünscht', 'gebührt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: C1Lesson.reportedSpeechMixed,
              question: 'Laut Polizei ___ niemand verletzt.',
              options: ['werden', 'wurde', 'wurden'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: C1Lesson.subjectiveModalityNuances,
              question: 'Der Zeuge ___ den Täter genau gesehen haben, aber niemand glaubt ihm.',
              options: ['will', 'lässt', 'darf'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: C1Lesson.nominalStyleComplex,
              question: 'Er verdient Geld nach ___ seiner Arbeitsstunden.',
              options: ['Laut', 'Mangels', 'Maßgabe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: C1Lesson.genitiveAttributeChains,
              question:
                  'Die Farbe der Tür ___ Hauses meiner Großeltern war blau.',
              options: ['des', 'der', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: C1Lesson.rareGenitivePrepositions,
              question: '___ der Zustimmung des Rates beginnt der Bau im Mai.',
              options: ['Vorbehaltlich', 'Obwohl', 'Sofern'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: C1Lesson.multiPartAttributes,
              question:
                  'Die ___ Kinder wurden von ihren Eltern ins Bett getragen.',
              options: ['einzuschlafenden', 'eingeschlafenen', 'eingeschlafen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: C1Lesson.rareRelatives,
              question: 'Sie trägt heute ___ Kleid wie gestern.',
              options: ['derselbe', 'dieselbe', 'dasselbe'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: C1Lesson.appositionComplex,
              question:
                  'Prag, ___ Hauptstadt Tschechiens, liegt an der Moldau.',
              options: ['die', 'der', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: C1Lesson.longSentences,
              question: 'Ob das Medikament, das er seit Wochen ___, wirklich hilft, weiß niemand.',
              options: ['nehmen', 'nimmt', 'nimmt es'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: C1Lesson.punctuation,
              question: 'Er ging aus dem Haus, ___ die Tür zu schließen.',
              options: ['statt dass', 'ohne', 'ohne dass'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Du kannst mich ___ mal anrufen, auch spät am Abend.',
              options: ['ruhig', 'bloß nicht', 'etwa'],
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
              lessonId: C1Lesson.functionalVerbAdvanced,
              question: 'Sie wollen eine Hilfsorganisation gründen. Sie wollen sie also …',
              options: [
                'außer Acht lassen.',
                'in Abrede stellen.',
                'ins Leben rufen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: C1Lesson.synonymsNuance,
              question: 'Er konnte nach dem Schlag kaum geradeaus gehen und begann zu …',
              options: ['flüstern', 'taumeln', 'knistern'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g19',
              lessonId: C1Lesson.irony,
              question: '„Na, das hast du ja großartig gemacht“, sagte er mit böser Stimme. Er war …',
              options: ['sarkastisch', 'zweisprachig', 'immun'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: C1Lesson.collocations,
              question: 'Man bemerkt etwas Seltsames und glaubt, dass jemand lügt. Das heißt: …',
              options: [
                'ein Versprechen einlösen',
                'Verdacht schöpfen',
                'den Ton angeben',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: C1Lesson.austrianSwissGerman,
              question: '„Hier darf man nicht parkieren“ steht auf einem Schild in Bern. Was ist verboten?',
              options: [
                'ein Picknick zu machen',
                'laut zu sein',
                'das Auto abzustellen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: C1Lesson.punctuation,
              question: '„Er sagte: Komm!“ – Nach „sagte“ steht ein …',
              options: ['Verwaltungsakt', 'Doppelpunkt', 'Trugschluss'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: C1Lesson.particlesAdvanced,
              question: 'Er hört nie auf andere und will immer recht haben. Er ist ein …',
              options: ['Dirigent', 'Protagonist', 'Dickkopf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: C1Lesson.summarizingMultipleSources,
              question: 'Diese Krankheit kann ich nicht mehr bekommen. Dagegen bin ich …',
              options: ['immun', 'rastlos', 'sensibel'],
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
              heading: 'Die Frau, die Stimmen sammelt',
              body: 'Die Lyrikerin Hanna Voss ist zweisprachig aufgewachsen: mit der Mutter sprach sie Finnisch, mit dem Vater Deutsch. Seit einem Jahr reist sie rastlos durch Europa und nimmt auf, wie Menschen ihre Kindheit beschreiben. „Fast alle reden zuerst von einer Sinneswahrnehmung“, erzählt sie, „vom Knistern des Ofens oder vom Geruch der Küche. Ein Feuer, das man knistern hört, bleibt ein Leben lang.“ Aus den Aufnahmen entsteht ein Drehbuch. Der Protagonist ist ein alter Mann, der sehnsüchtig auf Briefe wartet, die niemand mehr schreibt. Wie man das Ende interpretieren soll, will die Autorin nicht verraten. Eine erste Rezension nannte den Text „leise und mutig“. Zuletzt trug sie daraus bei einem Kammerkonzert vor.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r1',
              lessonId: C1Lesson.mediationTranslation,
              question: 'Welche Sprachen hat Hanna Voss als Kind gesprochen?',
              options: [
                'Finnisch und Deutsch',
                'nur Deutsch',
                'Finnisch und Englisch',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r2',
              lessonId: C1Lesson.creativeWriting,
              question: 'Woran erinnern sich die meisten Menschen zuerst?',
              options: [
                'an Namen und Zahlen',
                'an Reisen',
                'an Geräusche und Gerüche',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r3',
              lessonId: C1Lesson.literaryAnalysis,
              question: 'Worauf wartet die Hauptfigur?',
              options: ['auf einen Zug', 'auf Post', 'auf ihren Sohn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r4',
              lessonId: C1Lesson.filmTheatreReview,
              question: 'Wie hat die Kritik auf den Text reagiert?',
              options: ['positiv', 'gar nicht', 'mit Spott'],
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
              heading: 'Vier Tage sind genug?',
              body: 'Seit Januar arbeiten die sechzig Angestellten der Firma Holzer nur noch von Montag bis Donnerstag. Die Vier-Tage-Woche war die Idee der Belegschaft. Zuerst gab es Bedenken: Die Konjunktur sei schwach, und der Welthandel leide unter vielen Krisen. Nach acht Monaten lässt sich belegen, dass weniger Mitarbeiter krank sind. Ob das nur an der Arbeitszeit liegt, ist offen: Eine Korrelation ist noch keine Ursache, warnt eine Forscherin, die sich mit der Soziologie der Arbeit beschäftigt. Ihre Methodik ist einfach: Sie führt mit allen lange Gespräche. „Viele suchen Selbstverwirklichung“, sagt sie, „aber die wenigsten finden sie nur im Beruf.“ Auch Kunden melden sich, höflich und konstruktiv: Freitags sei niemand am Telefon.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r5',
              lessonId: C1Lesson.workCulture,
              statement:
                  'Die Angestellten arbeiten seit Januar freitags nicht mehr.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r6',
              lessonId: C1Lesson.academicStyle,
              statement: 'Die Forscherin wertet nur Statistiken aus.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r7',
              lessonId: C1Lesson.causeEffectScience,
              statement: 'Es ist bewiesen, dass die kürzere Arbeitszeit der einzige Grund für weniger Krankheit ist.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r8',
              lessonId: C1Lesson.verbPrefixNuance,
              statement: 'Nach Meinung der Forscherin sucht man sein Glück nicht nur bei der Arbeit.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r9',
              lessonId: C1Lesson.politenessConflict,
              statement: 'Einige Kunden sind mit dem Freitag unzufrieden.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Was die Maschine nicht weiß',
              body: 'Kann künstliche Intelligenz einen Menschen ersetzen, der zuhört? In einem Krankenhaus in Neustedt hat man es ausprobiert. Ein Programm sprach mit Patienten über die Organspende. Es konnte jede Tatsache erklären und wurde nie müde. Mit hoher Wahrscheinlichkeit gab es die richtige Antwort. Doch viele fühlten sich allein. „Es wich keiner Frage aus, aber es verstand mein Schweigen nicht“, sagte eine ältere Dame. „Man darf nicht ausweichen, wenn jemand Angst hat.“ Das Team hat daraus gelernt. Es will zwar vieles digitalisieren, die schwierigen Gespräche aber führen Menschen. Man müsse sensibel bleiben, meint der Leiter, denn mit der Zeit könne man abstumpfen. Es wäre ein Trugschluss zu glauben, dass gute Medizin nur aus Wissen besteht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r10',
              lessonId: C1Lesson.numbersDataLanguage,
              question: 'Was konnte das Programm besonders gut?',
              options: ['trösten', 'Pausen verstehen', 'Fakten erklären'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r11',
              lessonId: C1Lesson.freeSpeechDiscussion,
              question: 'Was fehlte der älteren Dame?',
              options: [
                'eine schnelle Antwort',
                'menschliches Verständnis',
                'ein bequemes Zimmer',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r12',
              lessonId: C1Lesson.hedging,
              question: 'Worum ging es in den Gesprächen mit dem Programm?',
              options: [
                'um das Essen im Krankenhaus',
                'darum, Organe zu spenden',
                'um die Kosten für das Bett',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r13',
              lessonId: C1Lesson.homonymsFalseFriends,
              question: 'Wer soll in Zukunft schwierige Gespräche führen?',
              options: ['das Programm', 'Menschen', 'niemand'],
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
              heading: 'Gerechte Regeln für alle',
              body: 'Leserbrief: In Ihrem Artikel über die Kameras in Schulen fehlt ein Perspektivwechsel. Fragen Sie doch einmal die Schüler! Eine Überwachung den ganzen Tag ist unverhältnismäßig. Wer Jugendliche wie Verbrecher behandelt, schafft ein Feindbild. Ich will Gewalt nicht verharmlosen. Aber wer Chancengleichheit und Inklusion ernst nimmt, gibt das Geld für Lehrer aus. Eine Demokratie steht auf mehr als einer Säule: Zur Gewaltenteilung gehört, dass auch eine Schulleitung kontrolliert wird. Der letzte Absatz Ihres Artikels, in dem Sie die Schüler wegen ihrer Jugendsprache verspotten, war unnötig. Eloquenz ist nicht alles. Martin Seiler, Hausmeister',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r14',
              lessonId: C1Lesson.argumentativeText,
              statement: 'Herr Seiler findet Kameras in Schulen übertrieben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: C1Lesson.verbOrNounBalance,
              statement:
                  'Er möchte, dass das Geld für Lehrkräfte verwendet wird.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r16',
              lessonId: C1Lesson.politicalSystem,
              statement:
                  'Er meint, dass Schulleitungen keine Kontrolle brauchen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r17',
              lessonId: C1Lesson.registerYouthSlang,
              statement: 'Der Artikel hat sich über die Sprache der Schüler lustig gemacht.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r18',
              lessonId: C1Lesson.euphemisms,
              statement: 'Herr Seiler hält Gewalt für harmlos.',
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
                  'Für die Prüfung musst du wissen, wann der Kalte Krieg endete und wann die Wiedervereinigung war.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: C1Lesson.pastTensesNarrative,
                question: 'Welches Fach lernt die Person?',
                options: ['Mathematik', 'Musik', 'Geschichte'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Treffen wir uns in der Mensa?'),
                ListeningLine(
                  'Lieber draußen, dort ist es zur Mittagszeit so laut.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: C1Lesson.educationScienceSystem,
                question: 'Warum will die zweite Person nicht in die Mensa?',
                options: [
                  'Es ist zu laut.',
                  'Das Essen ist schlecht.',
                  'Sie hat keinen Hunger.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('„Fisch dich glücklich“ steht über dem Laden.'),
                ListeningLine(
                  'Ein schönes Wortspiel für einen Fischhändler!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: C1Lesson.ellipsis,
                question: 'Was gefällt der zweiten Person?',
                options: [
                  'der frische Fisch',
                  'der witzige Satz',
                  'der niedrige Preis',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Dieser Käse riecht aber eigenartig.'),
                ListeningLine(
                  'Das muss so sein. Probier mal, der ist köstlich!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: C1Lesson.regionalSpoken,
                question: 'Wie findet die zweite Person den Käse?',
                options: ['sehr lecker', 'verdorben', 'zu teuer'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Kolumnist ist im Urlaub, deshalb gibt es diese Woche leider keinen lustigen Text auf Seite zwei.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: C1Lesson.textConnectors,
                question: 'Was fehlt diese Woche in der Zeitung?',
                options: [
                  'der Wetterbericht',
                  'die zweite Seite',
                  'der Text eines bestimmten Autors',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Beide Staaten drohen, einander zu sanktionieren. Die Lage könnte sich zuspitzen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: C1Lesson.konjunktivTwoPolite,
                question: 'Wie ist die Situation?',
                options: [
                  'Sie wird gefährlicher.',
                  'Sie hat sich beruhigt.',
                  'Sie ist gelöst.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Onkel wollte einen Regenschirm für Hunde patentieren lassen.',
                ),
                ListeningLine('Und, hat er Erfolg gehabt?', voice: 1),
                ListeningLine('Nein, den gab es schon.'),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: C1Lesson.relativeContinuing,
                question: 'Warum klappte der Plan des Onkels nicht?',
                options: [
                  'Seine Idee war nicht neu.',
                  'Hunde mögen keinen Regen.',
                  'Der Schirm war zu teuer.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wer gewinnt die Wahl?'),
                ListeningLine(
                  'Das wird bis zuletzt auf Messers Schneide stehen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: C1Lesson.idiomsAdvanced,
                question: 'Was sagt die zweite Person?',
                options: [
                  'Der Sieger steht fest.',
                  'Die Wahl fällt aus.',
                  'Das Ergebnis wird sehr knapp.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Zitat auf Seite drei stimmt nicht. Im Buch steht ein anderes Wort.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: C1Lesson.quotingSources,
                question: 'Was ist das Problem?',
                options: [
                  'Die Seite drei fehlt.',
                  'Eine Textstelle ist falsch wiedergegeben.',
                  'Das Buch ist verschwunden.',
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
                  'Ich möchte noch einmal zurückkommen auf Ihre Frage nach dem Preis. Er liegt bei vierhundert Euro.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                lessonId: C1Lesson.cultureComparison,
                statement: 'Jemand hat vorher nach dem Preis gefragt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie müssen den Fehler binnen einer Woche melden. Danach beginnt die Verjährung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: C1Lesson.rareGenitivePrepositions,
                statement: 'Man hat für die Meldung einen Monat Zeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Mutter macht seit Jahren Ahnenforschung. Sie hat herausgefunden, dass wir Verwandte in Kanada haben.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: C1Lesson.participialClauses,
                statement: 'Die Familie hat Verwandte in Kanada.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Kurs wird zwölf Abende umfassen und kostet neunzig Euro.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: C1Lesson.definingClassifying,
                statement: 'Der Kurs findet an zwölf Abenden statt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im engeren Sinne gehört er nicht zur Familie, aber wir fühlen uns ihm zugehörig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: C1Lesson.textReference,
                statement: 'Der Mann ist ein naher Verwandter.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ein Indiz ist noch kein Beweis. Die Polizei sucht weiter.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: C1Lesson.subjectiveModalityNuances,
                statement: 'Der Fall ist gelöst.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Unfall verlor er kurz das Bewusstsein, aber jetzt geht es ihm wieder gut.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: C1Lesson.wordOrderEmphasis,
                statement: 'Dem Mann geht es noch immer sehr schlecht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zwischen Herz und Verstand gibt es bei mir selten Übereinstimmung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: C1Lesson.poeticLanguage,
                statement:
                    'Herz und Verstand der Person sind sich meistens einig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Verein tut etwas für die Sprachpflege: Jeden Monat stellt er ein altes, fast vergessenes Wort vor.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: C1Lesson.registerYouthSlang,
                statement: 'Der Verein erfindet neue Wörter.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

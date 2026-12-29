import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe C1 – رقم 2».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheC1Exam02 = PracticeExam(
  id: 'goethe-c1-02',
  format: ExamFormat.goethe,
  levelCode: 'C1',
  number: 2,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'أكمل الفراغات المرقّمة في النص. اختر a أو b أو c أو d.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Das Comeback der Handschrift',
              body: 'Totgesagte leben länger, heißt es, und auf kaum etwas trifft das derzeit so sehr [1] wie auf das Schreiben mit der Hand. Noch vor wenigen Jahren wurde in mehreren Ländern ernsthaft [2] gezogen, die Schreibschrift aus dem Lehrplan zu streichen. Inzwischen hat sich das Blatt [3]. Schulen in Skandinavien, die als besonders digital galten, kaufen wieder Hefte.\n\nAusschlaggebend waren Untersuchungen, [4] denen sich Studierende, die in Vorlesungen mitschreiben, Zusammenhänge besser merken als jene, die tippen. Da man von Hand langsamer ist, sieht man sich gezwungen, das Gehörte zusammenzufassen, [5] es bloß abzuspeichern.\n\nVor voreiligen Schlüssen sei jedoch [6]. Die Versuche umfassten meist nur wenige Dutzend Personen, und nicht alle Ergebnisse ließen sich wiederholen. Zudem gibt es Kinder, denen das Schreiben mit dem Stift erhebliche Mühe bereitet; für sie ist die Tastatur ein [7]. Es kann also nicht darum gehen, das eine gegen das andere [8], sondern darum, wann welches Werkzeug den besseren Dienst leistet.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'auf kaum etwas trifft das derzeit so sehr ___',
              options: ['ein', 'auf', 'zu', 'an'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'wurde ernsthaft ___ gezogen, die Schreibschrift zu streichen',
              options: [
                'in Mitleidenschaft',
                'in Zweifel',
                'zur Rechenschaft',
                'in Erwägung',
              ],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Inzwischen hat sich das Blatt ___.',
              options: ['gewendet', 'gedreht', 'verändert', 'verschoben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Untersuchungen, ___ denen sich Studierende Zusammenhänge besser merken',
              options: ['mangels', 'laut', 'trotz', 'wegen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l5',
              question:
                  'das Gehörte zusammenzufassen, ___ es bloß abzuspeichern',
              options: ['außer', 'ohne', 'statt', 'um'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l6',
              question: 'Vor voreiligen Schlüssen sei jedoch ___.',
              options: ['gehütet', 'geraten', 'verzichtet', 'gewarnt'],
              answer: 3,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'für sie ist die Tastatur ein ___',
              options: ['Segen', 'Fluch', 'Verdienst', 'Zufall'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'das eine gegen das andere ___',
              options: [
                'aufzuspielen',
                'auszuspielen',
                'nachzuspielen',
                'vorzuspielen',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Wem gehört der Strand?',
              body: 'Es war ein Handtuch, das den Streit auslöste. Die Rentnerin Berta Klausen hatte es im August vergangenen Jahres dort ausgebreitet, wo sie es seit fünfzig Jahren ausbreitet, als ein junger Mann mit Funkgerät sie aufforderte, den Bereich zu verlassen: Er gehöre nun zum Hotel „Dünenschloss“. Frau Klausen blieb liegen. Am nächsten Tag kamen vierzig Nachbarn mit Handtüchern, in der Woche darauf ein Fernsehteam.\n\nRechtlich ist die Lage vertrackt. In den meisten Küstenländern ist das Ufer öffentliches Eigentum, Gemeinden dürfen Abschnitte jedoch verpachten. Sie tun das umso lieber, je leerer ihre Kassen sind. Im Fall des „Dünenschlosses“ überweist der Betreiber jährlich eine Summe, mit der die Gemeinde ihr Schwimmbad unterhält, das wiederum vor allem Einheimische nutzen. Bürgermeister Ralf Tensing verweist darauf bei jeder Gelegenheit. Wer den Strand zurückfordere, müsse auch sagen, welche Einrichtung stattdessen schließen solle.\n\nDiese Gegenüberstellung hält die Juristin Edda Marquardt für unredlich. Sie hat Verträge aus neunzehn Küstenorten verglichen und festgestellt, dass kaum eine Gemeinde geprüft hat, ob der verlangte Preis angemessen ist. Mancherorts bezahle ein Hotel für hundert Meter feinsten Sand weniger als ein Kioskbesitzer für seine Bude. Nicht die Verpachtung an sich sei der Skandal, sondern dass sie hinter verschlossenen Türen erfolge.\n\nDer Hotelbetreiber wiederum fühlt sich zu Unrecht an den Pranger gestellt. Er reinige den Strand täglich, beschäftige Rettungsschwimmer, und wer als Einheimischer eine Liege wolle, bekomme sie zum halben Preis. Das stimmt, wie eine Nachfrage ergibt, allerdings erst, seit das Fernsehen da war.\n\nMittlerweile zeichnet sich ein Kompromiss ab. Ein Streifen von zehn Metern entlang der Wasserlinie soll für alle zugänglich bleiben, und der Vertrag wird erstmals veröffentlicht. Marquardt sieht darin einen Anfang, Tensing einen Erfolg. Und Berta Klausen? Sie werde ihr Handtuch, sagt sie, auch künftig dorthin legen, wo sie es immer hingelegt habe, elf Meter vom Wasser entfernt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l9',
              question: 'Wie reagierte Frau Klausen auf die Aufforderung?',
              options: [
                'Sie ging und kam mit Nachbarn zurück.',
                'Sie rief das Fernsehen an.',
                'Sie weigerte sich zu gehen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Womit rechtfertigt der Bürgermeister die Verpachtung?',
              options: [
                'mit dem Nutzen für die Bewohner',
                'mit dem Schutz der Natur',
                'mit einem Gerichtsurteil',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Was kritisiert Edda Marquardt vor allem?',
              options: [
                'die Existenz von Hotels am Strand',
                'die fehlende Transparenz',
                'die hohen Preise der Kioske',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Was fand sie bei ihrem Vergleich heraus?',
              options: [
                'Manche Hotels zahlen auffallend wenig.',
                'Alle Gemeinden verlangen denselben Preis.',
                'Die Verträge sind ungültig.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l13',
              question: 'Was deutet der Autor über den Hotelbetreiber an?',
              options: [
                'Er will das Hotel verkaufen.',
                'Er sagt die Unwahrheit über die Rettungsschwimmer.',
                'Sein Entgegenkommen ist eine Folge des öffentlichen Drucks.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l14',
              question: 'Worin besteht der Kompromiss?',
              options: [
                'Einheimische bekommen kostenlose Liegen.',
                'Ein Teil des Strandes bleibt für alle offen.',
                'Das Hotel zahlt für das Fernsehen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l15',
              question: 'Was verrät der letzte Satz über Frau Klausen?',
              options: [
                'Sie gibt sich mit dem Kompromiss nicht zufrieden.',
                'Sie freut sich über das Ergebnis.',
                'Sie kommt künftig nicht mehr.',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'في النص فراغات مرقّمة. أيّ جملة تناسب كل فراغ؟ تبقى جمل بلا استعمال.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Die Kunst, ein Restaurant zu schließen',
              body: 'Wenn Restaurants schließen, geschieht das meist über Nacht: ein Zettel an der Tür, leere Fenster. Der Koch Matteo Brandl wollte es anders machen. [1] Zwei Jahre vor dem letzten Abend kündigte er ihn an.\n\nDie Reaktionen schwankten zwischen Bestürzung und Unglauben. [2] Dabei schrieb das Haus schwarze Zahlen, und an Reservierungen mangelte es nicht. Brandl hatte schlicht nachgerechnet, wie viele Abende er in achtzehn Jahren mit seinen Kindern verbracht hatte. [3]\n\nWas folgte, beschreibt er als die beste Zeit seines Berufslebens. Da es nichts mehr aufzubauen galt, konnte er ausprobieren. Er strich die Gerichte, die er nur noch kochte, weil sie erwartet wurden. [4] Einige Stammgäste blieben daraufhin weg, andere kamen plötzlich jede Woche.\n\nSchwieriger war die Lage für das Personal. [5] Brandl setzte sich deshalb mit jedem Einzelnen zusammen und fragte, was er oder sie danach machen wolle. Seine Stellvertreterin träumte von einem eigenen Lokal, der Spüler wollte eine Ausbildung nachholen. [6] Am Ende hatten elf von vierzehn eine neue Stelle, noch bevor die alte endete.\n\nDer letzte Abend verlief unspektakulär. Es gab Eintopf für alle, die je dort gearbeitet hatten. [7] Um Mitternacht löschte Brandl das Licht und vergaß, wie er lachend erzählt, seinen Mantel.\n\nOb sein Beispiel Schule macht? Beraterinnen, die Betriebe bei der Aufgabe begleiten, sind vorsichtig. [8] Wer aus Not schließt, hat selten zwei Jahre Zeit. Die Grundidee aber, das Ende ebenso sorgfältig zu planen wie den Anfang, halten sie für übertragbar.',
            ),
            ReadingText(
              heading: 'Sätze',
              body: 'a Das Ergebnis fiel niederschmetternd aus.\nb Wer bleibt schon in einem Betrieb, der ein Ablaufdatum hat?\nc An die Stelle des berühmten Kalbsbratens traten Rezepte seiner Großmutter.\nd Die Speisekarte wurde daraufhin ins Englische übersetzt.\ne Er plante den Abschied wie andere eine Eröffnung.\nf Reden wurden keine gehalten.\ng Brandl telefonierte, schrieb Zeugnisse und half bei Anträgen.\nh Solche Voraussetzungen seien die Ausnahme.\ni Gäste vermuteten eine Krankheit oder finanzielle Schwierigkeiten.\nj Aus diesem Grund eröffnete er noch im selben Jahr eine zweite Filiale.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l16',
              question: 'Lücke 1',
              letters: 'abcdefghij',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Lücke 2',
              letters: 'abcdefghij',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Lücke 3',
              letters: 'abcdefghij',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Lücke 4',
              letters: 'abcdefghij',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l20',
              question: 'Lücke 5',
              letters: 'abcdefghij',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l21',
              question: 'Lücke 6',
              letters: 'abcdefghij',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l22',
              question: 'Lücke 7',
              letters: 'abcdefghij',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l23',
              question: 'Lücke 8',
              letters: 'abcdefghij',
              answer: 'h',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'في أيّ نص تجد هذه المعلومة؟ إذا لم تكن في أيّ نص، اختر 0.',
          texts: [
            ReadingText(
              heading: 'Thema: Forschung mit Bürgerbeteiligung',
              body: 'Vier Personen berichten von ihren Erfahrungen mit sogenannter Bürgerwissenschaft.',
            ),
            ReadingText(
              heading: 'a Prof. Gudrun Weiss, Ornithologin',
              body: 'Ohne die zwanzigtausend Freiwilligen, die jeden Winter eine Stunde lang Vögel in ihrem Garten zählen, wüssten wir über den Rückgang der Spatzen so gut wie nichts. Kein Institut könnte so viele Leute bezahlen. Natürlich verwechselt der eine oder andere einen Finken. Bei dieser Menge fallen einzelne Irrtümer statistisch jedoch nicht ins Gewicht.',
            ),
            ReadingText(
              heading: 'b Hartmut Klee, Teilnehmer',
              body: 'Vier Jahre lang habe ich täglich den Pegel unseres Baches abgelesen, bei Wind und Wetter. Auf meine Frage, was dabei herausgekommen sei, bekam ich eine automatische Antwort. Ich verlange kein Geld, aber eine Zeile Dank und einen Link zur Veröffentlichung hätte ich schon erwartet. Beim nächsten Projekt erkundige ich mich vorher, wie man mit uns umgeht.',
            ),
            ReadingText(
              heading: 'c Dr. Nadim Saleh, Mediziner',
              body: 'Bei seltenen Krankheiten sind die Betroffenen oft besser informiert als wir. In unserem Verbund entscheiden sie mit, welche Fragen überhaupt untersucht werden. Dadurch haben wir uns mit der Müdigkeit beschäftigt, die wir für nebensächlich gehalten hatten und die den Alltag der Patienten am stärksten belastet. Die Abstimmung dauert länger, das ist wahr.',
            ),
            ReadingText(
              heading: 'd Vera Lindqvist, Lehrerin',
              body: 'Meine achte Klasse hat Mikroplastik im Fluss gemessen. Auf einmal wollten Schüler Tabellen auswerten, die sonst bei Prozentrechnung aus dem Fenster schauen. Ob unsere Zahlen der Wissenschaft genützt haben, kann ich nicht beurteilen. Für den Unterricht waren sie Gold wert. Leider endete die Förderung nach einem Jahr.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l24',
              question: 'Laien haben Einfluss darauf, worüber geforscht wird.',
              letters: 'abcd0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l25',
              question: 'Fehler Einzelner verändern das Gesamtergebnis nicht.',
              letters: 'abcd0',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l26',
              question: 'Die Beteiligten fühlten sich nicht genug gewürdigt.',
              letters: 'abcd0',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l27',
              question:
                  'Das Projekt weckte das Interesse an einem ungeliebten Fach.',
              letters: 'abcd0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l28',
              question:
                  'Die Teilnehmenden sollten für ihre Arbeit bezahlt werden.',
              letters: 'abcd0',
              answer: '0',
            ),
            LetterQuestion(
              id: 'l29',
              question: 'Das Vorhaben konnte aus finanziellen Gründen nicht weitergeführt werden.',
              letters: 'abcd0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l30',
              question: 'Die Zusammenarbeit kostet zusätzliche Zeit.',
              letters: 'abcd0',
              answer: 'c',
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 40),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'ستسمع بودكاست. أيّ شخص يقول هذا؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo bei „Nachgefragt“. Heute geht es um ein Gefühl, über das ungern gesprochen wird: Neid. Bei mir sind die Autorin Jule Sander und der Therapeut Konrad Wiese. Frau Sander, Sie haben ein ganzes Buch darüber geschrieben.',
                ),
                ListeningLine(
                  'Ja, und der Auslöser war peinlich. Eine Freundin gewann einen Literaturpreis, ich gratulierte ihr und habe danach zwei Tage lang schlecht geschlafen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Damit sind Sie in bester Gesellschaft. In meiner Praxis kommt das Thema ständig vor, nur nennt es fast niemand beim Namen. Die Leute sagen, sie seien „irritiert“.',
                  voice: 2,
                ),
                ListeningLine(
                  'Bei mir war es der Garten meines Bruders. Ich habe jahrelang behauptet, Gärten interessierten mich nicht.',
                ),
                ListeningLine(
                  'Wunderbar! Das ist die klassische Strategie: Man macht klein, was man selbst gern hätte.',
                  voice: 1,
                ),
                ListeningLine(
                  'Dabei kann Neid ein guter Ratgeber sein. Er zeigt uns ziemlich genau, was uns fehlt. Man beneidet ja nicht jeden um alles, sondern bestimmte Menschen um bestimmte Dinge.',
                  voice: 2,
                ),
                ListeningLine('Wird es durch die sozialen Medien schlimmer?'),
                ListeningLine(
                  'Früher verglich man sich mit den Nachbarn, heute mit der halben Welt. Das überfordert uns.',
                  voice: 2,
                ),
                ListeningLine(
                  'Ich sehe das etwas gelassener. Auch im Briefwechsel berühmter Dichter des achtzehnten Jahrhunderts finden Sie Neid auf jeder zweiten Seite.',
                  voice: 1,
                ),
                ListeningLine('Was hat Ihnen geholfen, Frau Sander?'),
                ListeningLine(
                  'Es auszusprechen. Ich habe meiner Freundin davon erzählt, und sie sagte: „Und ich beneide dich um deine Kinder.“ Danach war etwas zwischen uns leichter.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Der Erfolg einer anderen Person hat mir den Schlaf geraubt.',
                options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Viele umschreiben das Gefühl mit einem harmloseren Wort.',
                  options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h3',
                  question: 'Ich habe lange so getan, als sei mir etwas gleichgültig.',
                  options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Neid gibt Hinweise auf eigene Wünsche.',
                  options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h5',
                  question: 'Neid war schon in früheren Zeiten verbreitet.',
                  options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h6',
                  question:
                      'Ein ehrliches Gespräch hat eine Beziehung verbessert.',
                  options: ['Moderatorin', 'Frau Sander', 'Herr Wiese'],
                  answer: 1,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'ستسمع مقابلة. هل الجملة صحيحة، أم خاطئة، أم لا يقول النص شيئاً عنها؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Gast ist heute Aurel Kern, der letzte Leuchtturmwärter an der deutschen Küste, zumindest der letzte, der auch im Turm wohnt. Herr Kern, die Lampe läuft seit Jahrzehnten automatisch. Was machen Sie dort eigentlich?',
                ),
                ListeningLine(
                  'Das fragt das Amt auch jedes Jahr! Ich kontrolliere die Technik, melde das Wetter und halte das Gebäude instand. Salz frisst alles. Und im Sommer führe ich Gruppen hinauf.',
                  voice: 1,
                ),
                ListeningLine('Wie wird man das? Steht das in der Zeitung?'),
                ListeningLine(
                  'Bei mir war es so. Eine winzige Anzeige, ich war Schiffsmechaniker und hatte genug davon, monatelang weg zu sein. Es gab dreihundert Bewerbungen.',
                  voice: 1,
                ),
                ListeningLine('Warum hat man Sie genommen?'),
                ListeningLine(
                  'Ich habe im Gespräch gefragt, wo die Waschmaschine steht. Alle anderen haben vom Sonnenuntergang geschwärmt.',
                  voice: 1,
                ),
                ListeningLine('Fühlen Sie sich im Winter nicht einsam?'),
                ListeningLine(
                  'Im Februar, wenn drei Wochen lang Nebel ist, rede ich schon mal mit den Möwen. Aber ich habe Funk, Bücher und eine Schwester, die jeden Sonntag anruft.',
                  voice: 1,
                ),
                ListeningLine('Gab es gefährliche Momente?'),
                ListeningLine(
                  'Einen Sturm im Januar, vor sechs Jahren. Die Wellen haben die untere Tür eingedrückt, das Wasser stand bis zur vierten Stufe. Angst hatte ich erst hinterher.',
                  voice: 1,
                ),
                ListeningLine('Haben Sie je jemanden gerettet?'),
                ListeningLine(
                  'Ich nicht, dafür gibt es die Seenotretter. Aber einmal habe ich ein treibendes Schlauchboot gemeldet, darin saßen zwei Jungen, zwölf und vierzehn. Der Ältere hat mir später seine Führerscheinprüfung als Kapitän geschickt.',
                  voice: 1,
                ),
                ListeningLine('Der Turm soll nun Ferienwohnung werden.'),
                ListeningLine(
                  'Es wird diskutiert. Ich bin nicht grundsätzlich dagegen, ein Haus muss bewohnt sein. Aber wer dort Urlaub macht, wird die Tür nicht streichen.',
                  voice: 1,
                ),
                ListeningLine('Gehen Sie bald in den Ruhestand?'),
                ListeningLine(
                  'In drei Jahren. Wohin, weiß ich noch nicht. Nur eines steht fest: Es muss eine Treppe geben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                question:
                    'Herr Kern muss die Lampe jeden Abend selbst einschalten.',
                options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question:
                      'Er hat durch eine Zeitung von der Stelle erfahren.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h9',
                  question: 'Er war früher verheiratet.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Eine praktische Frage half ihm bei der Bewerbung.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h11',
                  question: 'Im Winter hat er keinerlei Kontakt zu Menschen.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Beim Sturm drang Wasser in den Turm ein.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question:
                      'Er hat zwei Jungen eigenhändig aus dem Meer geholt.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Die Ferienwohnung soll über tausend Euro pro Woche kosten.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Er lehnt die neuen Pläne vollständig ab.',
                  options: [
                    'Stimmt',
                    'Stimmt nicht',
                    'Dazu wird nichts gesagt',
                  ],
                  answer: 1,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen zum „Stadtgespräch“. Soll man leer stehende Büros in Wohnungen umwandeln? Darüber streiten die Architektin Paulina Rust und der Immobilienverwalter Detlef Hahn. Frau Rust, das klingt so naheliegend. Warum geschieht es kaum?',
                ),
                ListeningLine(
                  'Weil man Büros nicht einfach mit Betten füllen kann. In der Mitte eines Bürohauses ist es dunkel, und Wasser gibt es nur an zwei Stellen pro Etage.',
                  voice: 1,
                ),
                ListeningLine(
                  'Und weil es sich nicht rechnet. Ein Umbau kostet mitunter so viel wie ein Neubau, die Wohnungsmieten liegen aber niedriger als die für Büros.',
                  voice: 2,
                ),
                ListeningLine(
                  'Sofern man die Büros vermietet bekommt, Herr Hahn! Ihr Haus am Westring steht seit vier Jahren leer.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das bestreite ich nicht. Wir haben zwei Entwürfe eingereicht, beide wurden abgelehnt, weil Parkplätze fehlten. Für Menschen, die neben der U-Bahn wohnen!',
                  voice: 2,
                ),
                ListeningLine('Frau Rust, stimmen Sie ihm da zu?'),
                ListeningLine(
                  'Ausnahmsweise voll und ganz. Viele Vorschriften stammen aus den siebziger Jahren.',
                  voice: 1,
                ),
                ListeningLine('Gibt es gelungene Beispiele?'),
                ListeningLine(
                  'In Rotterdam hat man einen Lichthof in die Mitte geschnitten. Man verliert Fläche, gewinnt aber Wohnungen, in denen man gern lebt.',
                  voice: 1,
                ),
                ListeningLine(
                  'Solche Leuchtturmprojekte werden immer mit öffentlichem Geld bezahlt, das sollte man dazusagen.',
                  voice: 2,
                ),
                ListeningLine(
                  'Richtig, und ich finde das gut angelegt. Abreißen ist auch nicht umsonst: Im Beton steckt eine Menge Energie, die man dabei vernichtet.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das Argument leuchtet mir ein, nur fragt mich kein Investor danach. Solange der Abriss billiger ist, wird abgerissen.',
                  voice: 2,
                ),
                ListeningLine('Was müsste sich also ändern?'),
                ListeningLine(
                  'Schnellere Genehmigungen. Achtzehn Monate zu warten, kann sich kein kleiner Eigentümer leisten.',
                  voice: 2,
                ),
                ListeningLine(
                  'Und eine Abgabe auf Leerstand, damit Warten nicht belohnt wird.',
                  voice: 1,
                ),
                ListeningLine(
                  'Davon halte ich nichts, das trifft die Falschen.',
                  voice: 2,
                ),
                ListeningLine(
                  'Könnten Sie sich vorstellen, gemeinsam einen Entwurf zu versuchen?',
                ),
                ListeningLine(
                  'Warum nicht? Herr Hahn hat das Haus, ich hätte die Ideen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Rufen Sie mich an, aber bitte nach dem Quartalsende.',
                  voice: 2,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h16',
                question: 'Welches Problem nennt Frau Rust zuerst?',
                options: [
                  'die Wünsche der Mieter',
                  'die Bauweise der Bürohäuser',
                  'den Mangel an Handwerkern',
                ],
                answer: 1,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h17',
                  question: 'Was wirft sie Herrn Hahn vor?',
                  options: [
                    'dass er zu hohe Wohnungsmieten verlangt',
                    'dass er keine Entwürfe eingereicht hat',
                    'dass sein Gebäude ungenutzt ist',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Worin sind sich beide einig?',
                  options: [
                    'Einige Vorschriften sind überholt.',
                    'Leerstand sollte Geld kosten.',
                    'Umbauten sind immer billiger.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question:
                      'Was gibt Herr Hahn beim Beispiel Rotterdam zu bedenken?',
                  options: [
                    'Es ist misslungen.',
                    'Es wurde staatlich gefördert.',
                    'Es dauerte zu lange.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'Warum ist Frau Rust gegen den Abriss?',
                  options: [
                    'aus ästhetischen Gründen',
                    'wegen des Lärms',
                    'aus ökologischen Gründen',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h21',
                  question: 'Was sagt Herr Hahn über Investoren?',
                  options: [
                    'Für sie zählt der Preis.',
                    'Sie bevorzugen Wohnungen.',
                    'Sie achten auf die Umwelt.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h22',
                  question: 'Was schlägt Herr Hahn vor?',
                  options: [
                    'eine neue Steuer',
                    'mehr Parkplätze',
                    'kürzere Verfahren',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h23',
                  question: 'Wie endet das Gespräch?',
                  options: [
                    'Beide bleiben unversöhnlich.',
                    'Eine Zusammenarbeit ist denkbar.',
                    'Herr Hahn verkauft sein Haus.',
                  ],
                  answer: 1,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 4',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen, meine Damen und Herren. In der Reihe „Alltagsdinge“ beschäftigen wir uns heute mit einem Gegenstand, den Sie vermutlich alle in der Tasche haben, ohne ihn je bewusst betrachtet zu haben: dem Schlüssel. Die ältesten bekannten Schlösser waren aus Holz und stammen aus dem Gebiet des heutigen Irak. Der zugehörige Schlüssel war so groß, dass man ihn über der Schulter trug. Metallene Schlüssel, die in eine Hand passten, verdanken wir den Römern. Da ihre Kleidung keine Taschen besaß, trugen wohlhabende Bürger den Schlüssel als Ring am Finger. Praktisch war das durchaus, vor allem aber zeigte es jedem: Hier geht jemand, der etwas zu verschließen hat. Im Mittelalter wurde der Schlüsselbund zum Zeichen der Hausherrin. Wem er abgenommen wurde, der hatte nichts mehr zu sagen. In manchen Gegenden genügte es, dass eine Witwe die Schlüssel auf das Grab ihres Mannes legte, um zu erklären, dass sie für dessen Schulden nicht aufkommen werde. Das neunzehnte Jahrhundert brachte einen regelrechten Wettstreit. Ein Londoner Hersteller stellte ein Schloss in sein Schaufenster und versprach demjenigen, der es öffnete, zweihundert Goldmünzen. Siebenundsechzig Jahre lang blieb das Geld liegen. Dann kam ein amerikanischer Schlosser und brauchte einundfünfzig Stunden. Die Öffentlichkeit war entsetzt, die Branche hingegen profitierte, denn plötzlich wollte jeder ein besseres Schloss. Und heute? Hotels haben den Schlüssel längst durch Karten ersetzt, Autos öffnen sich, sobald wir uns nähern. Bequem ist das zweifellos. Zugleich hinterlässt jede Karte eine Spur, ein Schlüssel aus Metall dagegen verrät niemandem, wann Sie nach Hause gekommen sind. Ich halte das für einen unterschätzten Vorzug. Eine Beobachtung zum Schluss: In einer Umfrage gaben viele Befragte an, noch Schlüssel zu besitzen, von denen sie nicht mehr wissen, wohin sie gehören. Weggeworfen hatten sie sie trotzdem nicht. Offenbar steckt in jedem Schlüssel das Versprechen einer Tür.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h24',
                question: 'Was erfahren wir über die ersten Schlüssel?',
                options: [
                  'Sie wurden als Schmuck getragen.',
                  'Sie waren aus Metall.',
                  'Sie waren unhandlich groß.',
                ],
                answer: 2,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h25',
                  question: 'Warum trugen reiche Römer Schlüsselringe?',
                  options: [
                    'auch um ihren Wohlstand zu zeigen',
                    'weil Taschen verboten waren',
                    'um Diebe abzuschrecken',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Was bedeutete es, wenn eine Witwe die Schlüssel auf das Grab legte?',
                  options: [
                    'Sie verschenkte das Haus.',
                    'Sie wollte die Schulden nicht übernehmen.',
                    'Sie wollte wieder heiraten.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question:
                      'Welche Folge hatte die Öffnung des Londoner Schlosses?',
                  options: [
                    'Die Nachfrage nach sicheren Schlössern stieg.',
                    'Der Schlosser wurde bestraft.',
                    'Der Hersteller musste schließen.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question:
                      'Welchen Vorteil sieht der Redner im Metallschlüssel?',
                  options: [
                    'Er ist billiger.',
                    'Er wahrt die Privatsphäre.',
                    'Er geht seltener verloren.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Was ergab die Umfrage?',
                  options: [
                    'Viele verlieren ihre Schlüssel.',
                    'Viele bevorzugen Karten.',
                    'Viele behalten nutzlose Schlüssel.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Welchen Ton hat der Vortrag?',
                  options: [
                    'informativ und humorvoll',
                    'anklagend',
                    'rein technisch',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 75),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1: Diskussionsbeitrag',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'In einem Internetforum wird über das Thema „Sollten Museen Kunstwerke an ihre Herkunftsländer zurückgeben?“ diskutiert. Schreiben Sie einen Beitrag (circa 230 Wörter).',
          points: [
            'Beschreiben Sie, warum das Thema derzeit diskutiert wird.',
            'Erläutern Sie Argumente für die Rückgabe.',
            'Gehen Sie auf Gegenargumente ein.',
            'Nehmen Sie Stellung und machen Sie einen Vorschlag.',
          ],
          targetWords: 230,
          model: 'Wer durch ein großes europäisches Museum geht, sieht Statuen, Masken und Schmuck aus aller Welt. Lange hat kaum jemand gefragt, wie diese Stücke dorthin gelangt sind. Seit einigen Jahren ändert sich das, nicht zuletzt weil Forscherinnen aus den Herkunftsländern Akten auswerten und offen von Raub sprechen.\n\nFür eine Rückgabe spricht zunächst das Recht: Was gestohlen wurde, bleibt gestohlen, auch nach hundertfünfzig Jahren. Hinzu kommt, dass viele Gegenstände nicht als Kunst, sondern für religiöse Feste geschaffen wurden. In einer Vitrine verlieren sie ihren Sinn. Mich hat als Schüler in Tunis beschäftigt, dass wir bedeutende Mosaike unseres Landes nur aus Büchern über Paris kannten.\n\nGegner wenden ein, die Objekte seien in Europa besser geschützt und für mehr Menschen zugänglich. Das erste Argument klingt nach einem Dieb, der sich weigert, ein Fahrrad zurückzugeben, weil der Besitzer es nicht putzt. Das zweite wiegt schwerer. Allerdings ist Paris eben nur für diejenigen zugänglich, die ein Visum bekommen.\n\nIch bin deshalb grundsätzlich für die Rückgabe, halte aber einen pauschalen Beschluss für falsch, denn manches wurde tatsächlich gekauft oder geschenkt. Sinnvoll fände ich gemeinsame Kommissionen, die jeden Fall prüfen und ihre Ergebnisse veröffentlichen. Zurückgegebene Werke könnten anschließend auf Zeit verliehen werden, diesmal mit der Zustimmung der Eigentümer. So würde aus einem alten Unrecht vielleicht eine neue Form der Zusammenarbeit.\n\nWas meint ihr: Würdet ihr ein halb leeres Museum besuchen, das seine Geschichte ehrlich erzählt?',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2: Nachricht',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie wohnen seit Kurzem in einem Mietshaus. Der Aufzug ist seit Wochen außer Betrieb, was vor allem für eine ältere Nachbarin schwierig ist. Schreiben Sie an die Hausverwaltung, Herrn Ostermann (circa 120 Wörter).',
          points: [
            'Schildern Sie die Lage.',
            'Erklären Sie, welche Folgen sie hat.',
            'Zeigen Sie Verständnis für mögliche Gründe.',
            'Machen Sie Vorschläge und bitten Sie um Antwort.',
          ],
          targetWords: 120,
          model: 'Sehr geehrter Herr Ostermann,\n\nseit dem 4. Oktober ist der Aufzug im Haus Lessingstraße 12 außer Betrieb. Der Aushang, wonach die Reparatur „in Kürze“ erfolge, hängt inzwischen seit fünf Wochen dort.\n\nFür die meisten von uns ist das lediglich lästig, für Frau Wendt im fünften Stock hingegen hat es ernste Folgen. Sie ist auf einen Rollator angewiesen und hat ihre Wohnung in dieser Zeit nur zweimal verlassen können, einmal davon mit Hilfe des Rettungsdienstes.\n\nMir ist bewusst, dass Ersatzteile derzeit schwer zu bekommen sind und die Verzögerung womöglich nicht in Ihrer Hand liegt. Umso wichtiger wäre es, uns einen verbindlichen Termin zu nennen. Bis dahin könnten Sie beispielsweise einen Tragedienst beauftragen oder Frau Wendt vorübergehend die leere Wohnung im Erdgeschoss anbieten.\n\nFür eine Antwort bis Ende der Woche wäre ich Ihnen dankbar.\n\nMit freundlichen Grüßen\nHichem Zouari',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Vortrag halten',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Mehrsprachig aufwachsen“. Halten Sie einen Vortrag von etwa fünf Minuten.',
          points: [
            'Erläutern Sie verschiedene Situationen, in denen Kinder mehrsprachig aufwachsen.',
            'Nennen Sie Beispiele aus einem Land, das Sie kennen.',
            'Wägen Sie Chancen und Schwierigkeiten ab.',
            'Beziehen Sie Stellung.',
          ],
          phrases: [
            'Man unterscheidet im Wesentlichen …',
            'Entgegen der verbreiteten Annahme …',
            'Daraus ziehe ich den Schluss, dass …',
          ],
          model: [
            ListeningLine(
              'Sehr geehrte Damen und Herren, mehr als die Hälfte der Menschheit wächst mit mehr als einer Sprache auf, und dennoch wird darüber gesprochen, als handle es sich um eine Ausnahme. Man unterscheidet im Wesentlichen zwei Situationen. In der einen sprechen die Eltern verschiedene Sprachen, in der anderen unterscheidet sich die Sprache der Familie von der der Umgebung. In Tunesien kommt eine dritte hinzu: Zu Hause sprechen wir einen arabischen Dialekt, in der Schule lernen wir Hocharabisch, und ab der dritten Klasse Französisch. Als Kind habe ich nie darüber nachgedacht, in welcher Sprache ich gerade denke. Entgegen der verbreiteten Annahme verwirrt das Kinder nicht. Sie mischen zwar anfangs Wörter, doch das ist ein Zeichen von Einfallsreichtum und verschwindet meist von allein. Schwierigkeiten gibt es dennoch. Wer eine Sprache nur am Küchentisch spricht, kann in ihr vielleicht über das Essen reden, aber keinen Antrag schreiben. Hinzu kommt, dass Sprachen unterschiedlich angesehen sind. Ein Kind, das Englisch und Deutsch spricht, wird bewundert, eines, das Arabisch und Deutsch spricht, wird gefragt, warum es zu Hause nicht Deutsch rede. Genau hier liegt meines Erachtens das eigentliche Problem: nicht in den Köpfen der Kinder, sondern in der Bewertung durch die Erwachsenen. Daraus ziehe ich den Schluss, dass Schulen alle mitgebrachten Sprachen als Schatz behandeln sollten, etwa durch Unterricht in der Herkunftssprache. Eltern wiederum rate ich, mit ihren Kindern die Sprache zu sprechen, in der sie am besten trösten und schimpfen können. Vielen Dank.',
            ),
          ],
          checklist: [
            'بدأتُ بالموضوع وهيكل العرض، وختمتُ بشكر.',
            'تحدّثتُ عن كل النقاط بالترتيب.',
            'ذكرتُ إيجابيات وسلبيات.',
            'قلتُ رأيي بوضوح.',
            'استعملتُ روابط مثل [[außerdem]] و[[deshalb]] و[[obwohl]].',
          ],
          answerTime: Duration(seconds: 240),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Diskussion führen',
          instruction: 'ناقش السؤال: رأيك، والأسباب، والردّ على الرأي الآخر.',
          prompt: 'Diskutieren Sie mit Ihrem Partner: „Sollte ein Teil der Steuern von den Bürgern selbst verteilt werden dürfen?“',
          points: [
            'Vertreten Sie Ihren Standpunkt.',
            'Gehen Sie auf die Argumente des Partners ein.',
            'Suchen Sie nach einer Lösung, der beide zustimmen können.',
          ],
          phrases: [
            'Was mich daran überzeugt, ist …',
            'Sie setzen dabei voraus, dass …',
            'Könnten Sie sich damit anfreunden, …?',
          ],
          model: [
            ListeningLine(
              'Was mich daran überzeugt, ist die Vorstellung, dass Menschen sich wieder zuständig fühlen. Wer entscheidet, ob sein Geld in den Radweg oder in die Bücherei fließt, schimpft weniger auf „die da oben“.',
            ),
            ListeningLine(
              'Sie setzen dabei voraus, dass sich alle gleichermaßen beteiligen. Erfahrungsgemäß tun das vor allem diejenigen, die ohnehin gut vernetzt sind. Am Ende bekommt das reiche Viertel den dritten Spielplatz.',
              voice: 1,
            ),
            ListeningLine(
              'Diese Gefahr sehe ich auch. Man könnte die Beträge deshalb nach Stadtteilen aufteilen und dort, wo weniger Menschen mitmachen, Gespräche anbieten.',
            ),
            ListeningLine(
              'Und was geschieht mit Dingen, die niemand gern bezahlt, etwa der Kanalisation? Dafür wird keiner stimmen.',
              voice: 1,
            ),
            ListeningLine(
              'Pflichtaufgaben müssten selbstverständlich ausgenommen bleiben. Mir schwebt ein kleiner Anteil vor, vielleicht zwei Prozent.',
            ),
            ListeningLine(
              'Bei zwei Prozent stellt sich allerdings die Frage, ob sich der Aufwand lohnt.',
              voice: 1,
            ),
            ListeningLine(
              'Der Gewinn liegt weniger im Geld als im Gespräch darüber.',
            ),
            ListeningLine(
              'Das hat etwas für sich. Könnten Sie sich damit anfreunden, das Ganze zunächst drei Jahre lang in einer Stadt zu erproben?',
              voice: 1,
            ),
            ListeningLine(
              'Gern, und danach wird öffentlich ausgewertet, wer sich beteiligt hat.',
            ),
            ListeningLine('Dann sind wir uns einig.', voice: 1),
          ],
          checklist: [
            'قلتُ رأيي وبرّرتُه بحجّتين.',
            'رددتُ على حجّة مخالفة بلطف.',
            'استعملتُ عبارات النقاش، مثل [[Da bin ich anderer Meinung]].',
            'لخّصتُ النتيجة في النهاية.',
          ],
          answerTime: Duration(seconds: 240),
        ),
      ],
    ),
  ],
);

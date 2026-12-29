import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe B1 – رقم 2».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheB1Exam02 = PracticeExam(
  id: 'goethe-b1-02',
  format: ExamFormat.goethe,
  levelCode: 'B1',
  number: 2,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'E-Mail aus Lissabon',
              body: 'Lieber Moritz,\n\nnun bin ich schon seit fünf Wochen in Lissabon und habe mich immer noch nicht gemeldet. Entschuldige! Das Praktikum im Architekturbüro ist viel anstrengender, als ich dachte. Ich zeichne nicht nur Pläne, sondern besuche mit meiner Chefin auch Baustellen. Sie heißt Inês, ist kaum älter als ich und hat unglaublich viel Geduld mit meinem Portugiesisch.\n\nMit der Wohnung hatte ich erst Pech. Auf den Fotos im Internet sah sie wunderschön aus, in Wirklichkeit war das Bad voller Schimmel. Nach einer Woche bin ich ausgezogen, und der Vermieter hat mir nur die Hälfte des Geldes zurückgegeben. Jetzt wohne ich bei einer älteren Dame, die drei Zimmer an Studierende vermietet. Sonntags kocht sie für uns alle. Fisch natürlich, und du weißt ja, dass ich früher nie Fisch gegessen habe!\n\nSurfen, wie ich es geplant hatte, war ich noch kein einziges Mal. Dafür tanze ich zweimal pro Woche. Mein Vertrag geht eigentlich nur bis Dezember, aber Inês hat mich gefragt, ob ich bis zum Frühling bleiben möchte. Ich habe sofort Ja gesagt.\n\nWillst du mich nicht besuchen? Flüge im November sind günstig.\n\nDein Julius',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement:
                  'Julius hat Moritz schon oft aus Lissabon geschrieben.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement:
                  'Seine Chefin ärgert sich über seine Sprachkenntnisse.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement:
                  'Die erste Wohnung war schlechter als auf den Bildern.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Julius hat sein ganzes Geld zurückbekommen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Heute isst Julius auch Fisch.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l6',
              statement: 'Julius bleibt länger in Lissabon als geplant.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Text 1: Lernen unter Bäumen',
              body: 'An der Grundschule Moosbach findet der Unterricht jeden Mittwoch im Wald statt, auch bei Regen. Die Kinder messen Bäume, statt im Buch zu rechnen, und schreiben Texte über Tiere, die sie gesehen haben. „Am Anfang hatten viele Eltern Zweifel“, erzählt Schulleiter Jörg Tamm. „Sie fürchteten, dass die Kinder krank werden und zu wenig lernen.“ Das Gegenteil ist passiert: In den Klassen fehlen heute weniger Kinder als früher, und in den Tests sind die Ergebnisse gleich geblieben. Schwierig sei nur, genug Lehrkräfte zu finden, die im Januar vier Stunden draußen stehen möchten.',
            ),
            ReadingText(
              heading: 'Text 2: Reparieren statt wegwerfen',
              body: 'Wer sein kaputtes Radio nicht wegwerfen möchte, ist im „Café Kaputt“ richtig. Jeden zweiten Samstag helfen Freiwillige dabei, Geräte, Kleidung oder Spielzeug zu reparieren. Wichtig ist den Organisatoren, dass niemand seine Sachen einfach abgibt: Die Besucher sollen selbst mitmachen und etwas lernen. Bezahlen muss man nur die Ersatzteile. Etwa zwei von drei Geräten funktionieren danach wieder. „Manchmal ist nur ein Kabel locker“, sagt Elektrikerin Nadja Horn. Geschäfte sehen das Café übrigens nicht als Konkurrenz. Ein Händler aus der Nachbarschaft schickt sogar Kunden dorthin, wenn sich eine Reparatur bei ihm nicht lohnt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l7',
              question: 'In Text 1 geht es um …',
              options: [
                'den Bau einer neuen Schule.',
                'einen Schulausflug.',
                'Unterricht in der Natur.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Die Eltern hatten zuerst Angst, dass …',
              options: [
                'die Kinder schlechter lernen.',
                'der Unterricht zu teuer wird.',
                'der Weg zu gefährlich ist.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Ein Problem für die Schule ist, …',
              options: [
                'dass die Tests schlechter ausfallen.',
                'passende Lehrer zu bekommen.',
                'dass viele Kinder krank sind.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Im „Café Kaputt“ sollen die Besucher …',
              options: [
                'ihre Geräte abgeben und später abholen.',
                'alte Geräte verkaufen.',
                'bei der Reparatur mithelfen.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Kosten entstehen nur …',
              options: [
                'für neue Teile.',
                'für die Arbeit der Helfer.',
                'für den Kaffee.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Ein Händler in der Nähe …',
              options: [
                'arbeitet samstags im Café.',
                'empfiehlt das Café seinen Kunden.',
                'hat Angst, Kunden zu verlieren.',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر 0.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Abendschule Mitte: Schulabschluss nachholen, Montag bis Donnerstag ab 18 Uhr.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Lauftreff im Stadtpark: jeden Samstag, 5 oder 10 km, für alle, die nicht allein laufen wollen.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Tonstudio Echo: Nehmen Sie Ihr eigenes Lied auf! Mit professioneller Hilfe.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Bewerbungstraining: Wir verbessern Ihren Lebenslauf und üben das Vorstellungsgespräch.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Gartenzwerge: Kinder von 3 bis 6 entdecken die Natur, vormittags, auch in den Ferien.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Theatergruppe „Rampenlicht“ sucht Leute, die gern nähen, malen oder Licht machen.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Nachhilfe Physik und Chemie bis zum Abitur, einzeln, auch am Wochenende.',
            ),
            ReadingText(
              heading: 'h',
              body: 'Fotokurs für Fortgeschrittene: Porträts im Studio, eigene Kamera nötig.',
            ),
            ReadingText(
              heading: 'i',
              body: 'Fahrsicherheitstraining: Bremsen auf nasser Straße, ein Tag, mit dem eigenen Auto.',
            ),
            ReadingText(
              heading: 'j',
              body: 'Selbstverteidigung für Frauen: acht Abende, keine Vorkenntnisse nötig.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l13',
              question: 'Rasha hat nächste Woche ein Gespräch bei einer Firma und ist sehr nervös.',
              letters: 'abcdefghij0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Ole hat die Schule ohne Abschluss verlassen. Er arbeitet tagsüber.',
              letters: 'abcdefghij0',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Nele fühlt sich abends auf der Straße unsicher und möchte etwas lernen, das hilft.',
              letters: 'abcdefghij0',
              answer: 'j',
            ),
            LetterQuestion(
              id: 'l16',
              question: 'Yannik mag das Theater, möchte aber nicht auf der Bühne stehen.',
              letters: 'abcdefghij0',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Tamara möchte zum ersten Mal mit einer Kamera fotografieren lernen.',
              letters: 'abcdefghij0',
              answer: '0',
            ),
            LetterQuestion(
              id: 'l18',
              question:
                  'Sven hat den Führerschein, aber Angst, wenn es regnet.',
              letters: 'abcdefghij0',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Franka treibt Sport nur, wenn andere dabei sind.',
              letters: 'abcdefghij0',
              answer: 'b',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction:
              'اقرأ التعليقات. هل صاحب التعليق موافق؟ اختر Ja أو Nein.',
          texts: [
            ReadingText(
              heading: 'Thema: Schule erst um neun Uhr?',
              body: 'Ein Gymnasium möchte den Unterricht für alle Klassen erst um neun Uhr beginnen. Leserinnen und Leser schreiben ihre Meinung: Sollte die Schule später anfangen?',
            ),
            ReadingText(
              heading: 'Ingrid, 48',
              body: 'Mein Mann und ich müssen beide um halb acht aus dem Haus. Wer passt denn dann eine Stunde lang auf unseren Sohn auf? Daran hat wohl niemand gedacht.',
            ),
            ReadingText(
              heading: 'Kilian, 17',
              body: 'Vor zehn Uhr verstehe ich in Mathe kein Wort. Dass wir dafür nachmittags länger bleiben, wäre mir egal. Hauptsache, ich sitze nicht mehr halb schlafend da.',
            ),
            ReadingText(
              heading: 'Larissa, 39',
              body: 'Ich bin Ärztin und weiß, dass Jugendliche einen anderen Schlafrhythmus haben. Die Idee kommt für meine Begriffe zwanzig Jahre zu spät, aber sie kommt!',
            ),
            ReadingText(
              heading: 'Manfred, 66',
              body: 'Wir sind früher um sechs aufgestanden, und geschadet hat es uns nicht. Im Berufsleben wartet auch niemand, bis man ausgeschlafen hat.',
            ),
            ReadingText(
              heading: 'Nour, 15',
              body: 'Klar, ausschlafen klingt schön. Aber dann komme ich erst um fünf nach Hause und kann mein Training vergessen. Lasst bitte alles, wie es ist.',
            ),
            ReadingText(
              heading: 'Oskar, 42',
              body: 'Ich fahre den Schulbus. Um sieben ist es im Winter dunkel und glatt, und alle Straßen sind voll. Eine Stunde später wäre für alle sicherer.',
            ),
            ReadingText(
              heading: 'Pia, 28',
              body: 'Als Lehrerin sehe ich morgens müde Gesichter, stimmt. Die gehen aber einfach zu spät ins Bett. Mit einem späteren Beginn löst man dieses Problem nicht.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l20',
              question: 'Ist Ingrid für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Ist Kilian für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l22',
              question: 'Ist Larissa für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l23',
              question: 'Ist Manfred für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l24',
              question: 'Ist Nour für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l25',
              question: 'Ist Oskar für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l26',
              question: 'Ist Pia für einen späteren Schulbeginn?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 5',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Benutzungsregeln Freibad Sonnental',
              body: 'Öffnungszeiten: Mai bis September, täglich 9 bis 20 Uhr. Eine Stunde vor Schluss werden keine Karten mehr verkauft. Bei Gewitter muss das Wasser sofort verlassen werden; der Eintritt wird nicht zurückerstattet.\n\nKinder: Kinder unter zehn Jahren dürfen das Bad nur zusammen mit einer erwachsenen Person besuchen. Im Kinderbecken ist das Tragen von Schwimmwindeln Pflicht.\n\nWertsachen: Schließfächer stehen am Eingang kostenlos zur Verfügung. Für Gegenstände, die auf der Wiese liegen, übernehmen wir keine Verantwortung.\n\nEssen: Speisen und Getränke dürfen Sie mitbringen, jedoch keine Glasflaschen. Grillen ist nur auf dem Platz hinter dem Kiosk erlaubt.\n\nDauerkarten: Sie sind nicht übertragbar und müssen mit einem Foto versehen sein. Bei Verlust stellen wir für 5 Euro eine neue aus.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l27',
              question: 'Um 19:30 Uhr kann man …',
              options: [
                'keine Eintrittskarte mehr kaufen.',
                'noch bis 21 Uhr schwimmen.',
                'billiger ins Bad gehen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l28',
              question: 'Ein achtjähriges Kind …',
              options: [
                'bezahlt keinen Eintritt.',
                'braucht eine erwachsene Begleitung.',
                'darf nur ins Kinderbecken.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l29',
              question: 'Wenn auf der Wiese etwas gestohlen wird, …',
              options: [
                'hilft der Kiosk.',
                'bekommt man 5 Euro.',
                'bezahlt das Bad nichts.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l30',
              question: 'Eine Dauerkarte …',
              options: [
                'kann man nicht ersetzen.',
                'darf man keiner anderen Person geben.',
                'gilt für die ganze Familie.',
              ],
              answer: 1,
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
          instruction: 'ستسمع عدّة نصوص. أجب عن سؤالين لكل نص: صحيح أو خاطئ، ثم a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Herr Seidel, hier ist die Zahnarztpraxis Vogel. Wir müssen Ihren Termin am Donnerstag leider verschieben, weil Frau Doktor Vogel auf einer Fortbildung ist. Wir könnten Ihnen Freitag um acht oder nächsten Dienstag um fünfzehn Uhr anbieten. Geben Sie uns bitte bis heute Abend Bescheid.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Herr Seidel hat seinen Termin selbst abgesagt.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Was soll Herr Seidel tun?',
                  options: [
                    'einen neuen Termin wählen',
                    'zu einem anderen Arzt gehen',
                    'am Donnerstag früher kommen',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, Reisende nach Basel: Wegen eines technischen Defekts fällt der Zug um zehn Uhr zwölf aus. Ihre Fahrkarte gilt auch für den Schnellzug um zehn Uhr dreißig auf Gleis vier. Eine Reservierung für diesen Zug ist nicht nötig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Der Zug um 10:12 Uhr fährt nicht.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Was gilt für den Schnellzug?',
                  options: [
                    'Man muss einen Platz reservieren.',
                    'Man muss mehr bezahlen.',
                    'Man kann dieselbe Karte benutzen.',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und hier noch ein Tipp für alle Hobbygärtner: Gießen Sie Ihre Pflanzen im Sommer nicht mittags, sondern früh am Morgen. Dann verdunstet weniger Wasser. Und bitte nicht jeden Tag ein bisschen, lieber zweimal pro Woche richtig viel.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Man soll die Pflanzen jeden Tag gießen.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Wann ist die beste Zeit zum Gießen?',
                  options: ['am frühen Morgen', 'am Mittag', 'in der Nacht'],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hi Kathrin, ich bin\'s, Bastian. Stell dir vor, ich habe die Stelle in Leipzig bekommen! Ich fange schon am ersten Juni an. Jetzt suche ich ganz schnell eine Wohnung. Deine Cousine wohnt doch da, oder? Könntest du sie mal fragen, ob sie etwas weiß?',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Bastian hat eine neue Arbeit gefunden.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Worum bittet er Kathrin?',
                  options: [
                    'ihm beim Umzug zu helfen',
                    'mit ihm nach Leipzig zu fahren',
                    'mit ihrer Cousine zu sprechen',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Damen und Herren, die Vorstellung beginnt in fünf Minuten. Bitte nehmen Sie Ihre Plätze ein und schalten Sie Ihre Telefone aus. Ein Hinweis: Die Rolle des Königs spielt heute nicht Herr Falk, der leider erkrankt ist, sondern Herr Sommer. Wir danken für Ihr Verständnis.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Ein Schauspieler ist krank.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Wo hört man diesen Text?',
                  options: ['im Kino', 'im Theater', 'im Stadion'],
                  answer: 1,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen und herzlich willkommen zu unserer Stadtwanderung durch Altenburg! Ich heiße Rüdiger und lebe seit vierzig Jahren hier. Heute gehen wir ungefähr sechs Kilometer, aber keine Sorge, es geht fast immer geradeaus. Wir starten hier am alten Hafen. Schiffe sehen Sie heute keine mehr, denn der Fluss ist zu flach geworden. In den Lagerhäusern wohnen inzwischen Künstler. Danach kommen wir zum Markt. Dort steht das älteste Haus der Stadt, in dem früher Salz verkauft wurde. Salz war damals so wertvoll wie Gold! Gegen zwölf machen wir Pause. Ich habe in einem Gasthaus Plätze bestellt, bezahlen müssen Sie Ihr Essen natürlich selbst. Am Nachmittag steigen wir auf den Turm der Stadtmauer. Es sind hundertachtzig Stufen, wer das nicht möchte, wartet unten im Rosengarten. Um sechzehn Uhr sind wir wieder am Hafen. Falls es regnet, habe ich Schirme dabei.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Wie ist der Weg?',
                options: [
                  'meistens flach',
                  'sehr steil',
                  'nur für Sportliche geeignet',
                ],
                answer: 0,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Wer lebt heute in den Lagerhäusern am Hafen?',
                  options: ['Studenten', 'Künstler', 'Seeleute'],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Was wurde im ältesten Haus verkauft?',
                  options: ['Fisch', 'Gold', 'Salz'],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Was ist mit dem Mittagessen?',
                  options: [
                    'Es ist im Preis enthalten.',
                    'Jeder zahlt für sich.',
                    'Man bringt es selbst mit.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Wer nicht auf den Turm will, …',
                  options: [
                    'kann im Garten bleiben.',
                    'geht zum Hafen zurück.',
                    'wartet im Gasthaus.',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Mareike, setz dich doch! Du siehst müde aus.',
                ),
                ListeningLine(
                  'Bin ich auch. Seit wir den Hund haben, stehe ich jeden Tag um halb sechs auf.',
                  voice: 1,
                ),
                ListeningLine(
                  'Ihr habt einen Hund? Ich dachte, dein Mann ist dagegen.',
                ),
                ListeningLine(
                  'War er auch. Aber dann hat die Nachbarin gefragt, ob wir ihren Rocky nehmen können, weil sie ins Altersheim zieht. Und jetzt ist er es, der ihn am meisten verwöhnt!',
                  voice: 1,
                ),
                ListeningLine(
                  'Typisch! Und was macht ihr in den Ferien mit ihm?',
                ),
                ListeningLine(
                  'Wir fahren dieses Jahr nicht ans Meer, sondern mieten ein Haus an der Mosel. Da darf er mit.',
                  voice: 1,
                ),
                ListeningLine(
                  'Klingt gut. Ich komme leider gar nicht weg. In der Firma fehlen drei Leute, und ich habe das neue Projekt bekommen.',
                ),
                ListeningLine(
                  'Schon wieder Überstunden? Du wolltest doch weniger arbeiten, Holger.',
                  voice: 1,
                ),
                ListeningLine(
                  'Ja, ich weiß. Ab Herbst wird es besser, da kommt eine neue Kollegin. Ich habe mich sogar für einen Kochkurs angemeldet.',
                ),
                ListeningLine(
                  'Du? Du kannst doch nicht einmal Nudeln kochen!',
                  voice: 1,
                ),
                ListeningLine(
                  'Eben, deshalb. Meine Kinder haben mir den Kurs zum Geburtstag geschenkt.',
                ),
                ListeningLine('Wie süß! Dann lädst du uns bald ein.', voice: 1),
                ListeningLine(
                  'Versprochen. Du, ich muss los, die Pause ist gleich vorbei. Grüß deinen Mann!',
                ),
                ListeningLine(
                  'Mach ich. Und fang nicht wieder an, abends E-Mails zu schreiben!',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                statement: 'Mareike hat den Hund im Tierheim gefunden.',
                answer: false,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h17',
                  statement: 'Mareikes Mann mag den Hund inzwischen sehr.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h18',
                  statement:
                      'Mareikes Familie macht dieses Jahr Ferien am Meer.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h19',
                  statement: 'In Holgers Firma gibt es zu wenig Personal.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h20',
                  statement: 'Holger kann schon gut kochen.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h21',
                  statement: 'Holgers Kinder haben ihm einen Kurs geschenkt.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h22',
                  statement:
                      'Die beiden sprechen am Abend zu Hause miteinander.',
                  answer: false,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 4',
          instruction: 'ستسمع نقاشاً. من قال هذا؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen zu unserer Sendung! Heute fragen wir: Sollte man Autos aus der Innenstadt verbannen? Zu Gast sind Frau Wessel, die einen Blumenladen im Zentrum hat, und der Student Malte Krüger. Frau Wessel, Ihr Laden liegt in der Hauptstraße.',
                ),
                ListeningLine(
                  'Ja, und ich lebe von Kunden, die von außerhalb kommen. Wenn sie nicht mehr vor der Tür parken können, fahren sie ins Einkaufszentrum.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das glaube ich nicht. In anderen Städten sind nach dem Verbot sogar mehr Menschen gekommen, weil man dort in Ruhe bummeln kann.',
                  voice: 2,
                ),
                ListeningLine(
                  'Ich komme selbst mit dem Rad ins Studio und habe manchmal wirklich Angst im Verkehr.',
                ),
                ListeningLine(
                  'Eben! Letzten Monat bin ich angefahren worden, zum Glück ist nur das Rad kaputt.',
                  voice: 2,
                ),
                ListeningLine(
                  'Das tut mir leid. Gegen bessere Radwege habe ich ja nichts. Aber wie bekomme ich meine Ware? Blumen kann man nicht mit der Straßenbahn bringen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Lieferwagen dürften natürlich morgens fahren. Es geht um die vielen privaten Autos.',
                  voice: 2,
                ),
                ListeningLine('Und Menschen, die nicht gut laufen können?'),
                ListeningLine(
                  'Genau, an die denkt keiner. Meine Mutter ist achtzig, für sie ist der Weg vom Parkhaus viel zu weit.',
                  voice: 1,
                ),
                ListeningLine(
                  'Für sie braucht es Ausnahmen, da stimme ich Ihnen zu. Aber wichtiger wäre, dass Busse öfter fahren und weniger kosten.',
                  voice: 2,
                ),
                ListeningLine(
                  'Dann soll die Stadt zuerst die Busse verbessern und danach über Verbote reden, nicht umgekehrt.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das wäre vielleicht ein Kompromiss. Danke für das Gespräch!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h23',
                question: 'Ohne Parkplätze verliere ich Kunden.',
                options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h24',
                  question: 'Straßen ohne Autos ziehen mehr Besucher an.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h25',
                  question: 'Ich fahre mit dem Fahrrad zur Arbeit.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Ich hatte vor Kurzem einen Unfall.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question: 'Morgens sollten Lieferungen erlaubt sein.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question:
                      'Ein Mitglied meiner Familie kann nicht weit gehen.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Busfahren sollte billiger werden.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question: 'Erst müssen die Busse besser werden, dann kann man Autos verbieten.',
                  options: ['Moderator', 'Frau Wessel', 'Herr Krüger'],
                  answer: 1,
                  fixedOrder: true,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 60),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie sind vor einem Monat in eine neue Stadt gezogen. Schreiben Sie einem Freund eine E-Mail (circa 80 Wörter).',
          points: [
            'Beschreiben Sie: Wie sieht Ihre neue Wohnung aus?',
            'Begründen Sie: Was ist in der neuen Stadt besser oder schlechter als früher?',
            'Laden Sie Ihren Freund ein.',
          ],
          targetWords: 80,
          model: 'Lieber Fabian,\n\nseit einem Monat wohne ich jetzt in Rostock! Meine Wohnung liegt im vierten Stock und hat zwei helle Zimmer. Leider ist die Küche winzig, aber vom Balkon aus kann ich den Hafen sehen.\n\nHier gefällt mir vieles besser als früher, weil ich zu Fuß zur Arbeit gehen kann und das Meer so nah ist. Nur meine Freunde fehlen mir, denn ich kenne noch nicht viele Leute.\n\nHast du Lust, mich im Mai zu besuchen? Du kannst auf meinem neuen Sofa schlafen!\n\nViele Grüße\nIdris',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'Sie haben im Radio eine Diskussion zum Thema „Sollen Jugendliche neben der Schule arbeiten?“ gehört. Schreiben Sie Ihre Meinung ins Online-Forum (circa 80 Wörter).',
          points: ['Ihre Meinung', 'Vor- und Nachteile', 'Eigene Erfahrungen'],
          targetWords: 80,
          model: 'Ich habe die Diskussion mit großem Interesse gehört. Meiner Ansicht nach ist ein kleiner Job für Jugendliche sinnvoll. Sie verdienen eigenes Geld und lernen, pünktlich und zuverlässig zu sein. Mit sechzehn habe ich samstags in einer Bäckerei gearbeitet, und das hat mich selbstbewusster gemacht.\n\nAndererseits darf die Schule nicht darunter leiden. Eine Freundin von mir hat jeden Abend gekellnert und war im Unterricht ständig müde. Deshalb finde ich, dass Jugendliche höchstens acht Stunden pro Woche arbeiten sollten, am besten am Wochenende.',
        ),
        WritingTask(
          id: 'w3',
          title: 'Aufgabe 3',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie haben bei Ihrem Nachbarn, Herrn Ahrens, eine Leiter ausgeliehen und können sie nicht wie versprochen heute zurückbringen. Schreiben Sie ihm (circa 40 Wörter).',
          points: [
            'Entschuldigen Sie sich.',
            'Erklären Sie den Grund und nennen Sie einen neuen Termin.',
          ],
          targetWords: 40,
          model: 'Sehr geehrter Herr Ahrens,\n\nleider kann ich Ihnen die Leiter heute nicht zurückbringen, weil ich mit der Arbeit im Flur noch nicht fertig bin. Es tut mir wirklich leid! Ich bringe sie Ihnen morgen um 18 Uhr vorbei.\n\nMit freundlichen Grüßen\nMeriem Jaziri',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Gemeinsam etwas planen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Ihr Deutschkurs ist bald zu Ende. Sie sollen einen gemeinsamen Ausflug für alle Teilnehmer organisieren.',
          points: [
            'Wohin?',
            'Wann und wie lange?',
            'Verkehrsmittel?',
            'Essen und Kosten?',
          ],
          phrases: [
            'Was hältst du davon, wenn …?',
            'Ich fürchte, das ist zu …',
            'Dann einigen wir uns auf …',
          ],
          model: [
            ListeningLine(
              'Unser Kurs ist bald vorbei. Was hältst du davon, wenn wir alle zusammen in den Freizeitpark fahren?',
            ),
            ListeningLine(
              'Ich fürchte, das ist zu teuer. Der Eintritt kostet über vierzig Euro. Wir könnten lieber an den Waldsee fahren.',
              voice: 1,
            ),
            ListeningLine(
              'Stimmt, das ist billiger. Aber was machen wir, wenn es regnet?',
            ),
            ListeningLine(
              'Dann gehen wir ins Schlossmuseum, das ist gleich daneben.',
              voice: 1,
            ),
            ListeningLine(
              'Gut. Am besten fahren wir an einem Samstag, da müssen die meisten nicht arbeiten.',
            ),
            ListeningLine(
              'Ja, von zehn bis achtzehn Uhr. Nehmen wir den Zug? Mit einem Gruppenticket zahlt jeder nur acht Euro.',
              voice: 1,
            ),
            ListeningLine('Perfekt. Und das Essen?'),
            ListeningLine('Jeder bringt etwas für ein Picknick mit.', voice: 1),
            ListeningLine(
              'Dann einigen wir uns auf den Waldsee, am letzten Samstag im Juni. Ich kaufe das Ticket.',
            ),
            ListeningLine(
              'Und ich schreibe eine Liste, wer was mitbringt.',
              voice: 1,
            ),
          ],
          checklist: [
            'قدّمتُ اقتراحين على الأقلّ.',
            'رددتُ على اقتراح شريكي وذكرتُ السبب.',
            'تحدّثنا عن كل النقاط.',
            'اتّفقنا في النهاية على قرار واضح.',
          ],
          answerTime: Duration(seconds: 180),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Ein Thema präsentieren',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Fertiggerichte oder selbst kochen?“ Präsentieren Sie das Thema mit fünf Folien.',
          points: [
            'Thema und Inhalt vorstellen',
            'Eigene Erfahrungen',
            'Situation in Ihrem Heimatland',
            'Vor- und Nachteile, eigene Meinung',
            'Schluss und Dank',
          ],
          phrases: [
            'Ich möchte heute über … sprechen.',
            'Ich persönlich habe erlebt, dass …',
            'Zusammenfassend kann man sagen, dass …',
          ],
          model: [
            ListeningLine(
              'Guten Tag! Ich möchte heute über das Thema „Fertiggerichte oder selbst kochen“ sprechen. Meine Präsentation hat vier Teile: meine Erfahrungen, die Situation in meinem Heimatland, die Vor- und Nachteile und meine Meinung. Als ich angefangen habe zu studieren, habe ich fast jeden Abend eine Tiefkühlpizza gegessen. Nach ein paar Monaten habe ich mich nicht mehr wohlgefühlt. In Marokko kocht man noch viel zu Hause, vor allem freitags, wenn die ganze Familie Couscous isst. In den großen Städten kaufen aber immer mehr junge Leute Fertiggerichte, weil sie lange arbeiten. Der Vorteil von Fertiggerichten ist, dass sie schnell gehen. Man braucht keine Erfahrung in der Küche. Allerdings enthalten sie oft zu viel Salz und Zucker, und es entsteht viel Verpackungsmüll. Selbst kochen ist gesünder und meistens auch billiger, aber es kostet Zeit. Zusammenfassend kann man sagen, dass man beides verbinden kann: am Wochenende kochen und einen Teil einfrieren. Danke für Ihre Aufmerksamkeit.',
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
          id: 's3',
          title: 'Teil 3: Über ein Thema sprechen',
          instruction:
              'بعد العرض: أجب عن أسئلة شريكك، ثم علّق على عرضه واطرح سؤالاً.',
          prompt: 'Ihr Partner hat über „Fertiggerichte“ gesprochen. Geben Sie eine Rückmeldung und stellen Sie eine Frage. Antworten Sie dann auf eine Frage zu Ihrer Präsentation.',
          points: [
            'Rückmeldung geben',
            'Frage stellen',
            'Auf eine Frage antworten',
          ],
          phrases: [
            'Deine Präsentation war sehr klar.',
            'Mich interessiert noch, ob …',
            'Dazu kann ich sagen, dass …',
          ],
          model: [
            ListeningLine(
              'Deine Präsentation war sehr klar, und das Beispiel aus deinem Studium fand ich lustig. Mich interessiert noch, ob Kinder in der Schule kochen lernen sollten.',
            ),
            ListeningLine(
              'Dazu kann ich sagen, dass ich das sehr wichtig finde. In meiner Schule gab es das leider nicht. Wer früh kochen lernt, kauft später weniger Fertiggerichte. Wie ist das bei dir?',
              voice: 1,
            ),
            ListeningLine(
              'Bei uns hatten wir einmal pro Woche Kochunterricht, und das hat allen Spaß gemacht.',
            ),
          ],
          checklist: [
            'قلتُ شيئاً إيجابياً عن العرض.',
            'طرحتُ سؤالاً مفتوحاً.',
            'أجبتُ عن سؤال شريكي بأكثر من جملة.',
          ],
          answerTime: Duration(seconds: 90),
        ),
      ],
    ),
  ],
);

import '../../models/exam.dart';

/// «امتحان تدريبي على شكل telc B1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const telcB1Exam01 = PracticeExam(
  id: 'telc-b1-01',
  format: ExamFormat.telc,
  levelCode: 'B1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ النصوص والعناوين. أيّ عنوان يناسب كل نص؟',
          texts: [
            ReadingText(
              heading: 'Überschriften',
              body: 'a Ohne Kasse einkaufen\nb Museum nur noch für Erwachsene\nc Alte Bücher suchen neue Leser\nd Radfahrer bekommen eine Brücke\ne Zu wenig Schnee: Skilifte bleiben stehen\nf Feuerwehr rettet Storch\ng Großeltern zum Ausleihen\nh Mehr Unfälle mit Fahrrädern\ni Schüler kochen für Schüler\nj Neue Schule für Köche',
            ),
            ReadingText(
              heading: 'Text 1',
              body: 'Viele junge Familien haben keine Verwandten in der Nähe. Ein Verein in Celle bringt sie mit Senioren zusammen, die gern einmal in der Woche vorlesen, basteln oder auf den Spielplatz gehen. „Alle gewinnen“, sagt die Gründerin. „Die Kinder bekommen Zeit geschenkt, und die Älteren werden gebraucht.“',
            ),
            ReadingText(
              heading: 'Text 2',
              body: 'Aufregung am Kirchturm: Ein junger Vogel hatte sich mit dem Fuß in einem Seil verfangen und hing in vierzig Metern Höhe. Mit einer langen Leiter holten ihn die Helfer herunter. Nach einer Nacht beim Tierarzt konnte das Tier zu seinen Eltern zurückkehren.',
            ),
            ReadingText(
              heading: 'Text 3',
              body: 'Wer bisher mit dem Rad vom Nordviertel ins Zentrum wollte, musste einen Umweg von drei Kilometern machen oder sein Rad durch den Bahnhof tragen. Ab Mai ist das vorbei: Dann wird der neue Weg über die Gleise eröffnet, auf dem Autos nichts zu suchen haben.',
            ),
            ReadingText(
              heading: 'Text 4',
              body: 'In der Kantine der Gesamtschule Ost war das Essen teuer und schmeckte kaum jemandem. Nun stehen jeden Tag acht Jugendliche der Klassen neun und zehn selbst am Herd. Ein Koch hilft ihnen. Seitdem essen doppelt so viele Kinder in der Schule zu Mittag.',
            ),
            ReadingText(
              heading: 'Text 5',
              body: 'Eine ehemalige Telefonzelle am Marktplatz ist jetzt voller Romane, Krimis und Kochbücher. Jeder darf nehmen, was ihm gefällt, und hineinstellen, was er nicht mehr braucht. Kontrolliert wird nichts. „Es funktioniert erstaunlich gut“, meint die Buchhändlerin, die das Projekt betreut.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Text 1',
              letters: 'abcdefghij',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Text 2',
              letters: 'abcdefghij',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Text 3',
              letters: 'abcdefghij',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Text 4',
              letters: 'abcdefghij',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Text 5',
              letters: 'abcdefghij',
              answer: 'c',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Der Mann, der nicht aufhören will',
              body: 'Friedhelm Matthes ist 79 und steht noch immer jeden Morgen um vier Uhr auf dem Großmarkt. Seit 1968 verkauft er dort Obst. „Meine Frau sagt seit fünfzehn Jahren, ich soll aufhören“, erzählt er. „Aber was soll ich zu Hause? Kreuzworträtsel lösen?“\n\nAngefangen hat er als Aushilfe, weil er sich ein Motorrad kaufen wollte. Das Motorrad ist längst verkauft, der Stand geblieben. Vieles hat sich verändert: Früher kamen vor allem kleine Läden zu ihm, heute sind es Restaurants. Bestellt wird nicht mehr am Stand, sondern in der Nacht per Handy. Das hat ihm sein Enkel beigebracht.\n\nTraurig macht ihn, dass so viel weggeworfen wird. Eine Kiste Birnen mit braunen Flecken will niemand haben, obwohl sie wunderbar schmecken. Deshalb bringt er, was übrig bleibt, jeden Mittag in eine Suppenküche.\n\nEinen Nachfolger hat Matthes noch nicht. Seine Kinder haben andere Berufe, und junge Leute wollen nicht so früh aufstehen. Nur der Enkel, der gerade Betriebswirtschaft studiert, kommt in den Semesterferien mit. „Vielleicht wird ja doch noch etwas daraus“, sagt Matthes und lächelt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Herr Matthes arbeitet noch, weil …',
              options: [
                'er das Geld braucht.',
                'seine Frau es möchte.',
                'er sich zu Hause langweilen würde.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Warum hat er früher auf dem Markt angefangen?',
              options: [
                'Er wollte sich etwas kaufen.',
                'Er fand keine andere Stelle.',
                'Sein Vater hatte dort einen Stand.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Was ist heute anders?',
              options: [
                'Es kommen mehr kleine Läden.',
                'Die Kunden bestellen mit dem Handy.',
                'Der Markt beginnt später.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Was macht er mit Obst, das er nicht verkauft?',
              options: [
                'Er nimmt es mit nach Hause.',
                'Er wirft es weg.',
                'Er spendet es.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Was sagt der Text über den Enkel?',
              options: [
                'Er könnte den Stand vielleicht übernehmen.',
                'Er interessiert sich nicht für den Markt.',
                'Er arbeitet jeden Tag mit.',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر X.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Klavier, gut erhalten, kostenlos an Selbstabholer (3. Stock, kein Aufzug!)',
            ),
            ReadingText(
              heading: 'b',
              body: 'Malermeister Funk: Wohnungen und Fassaden, kostenlose Beratung vor Ort',
            ),
            ReadingText(
              heading: 'c',
              body: 'Mitfahrgelegenheit: jeden Freitag Köln–Hamburg, zwei Plätze frei, 20 €',
            ),
            ReadingText(
              heading: 'd',
              body:
                  'Chinesisch für den Beruf: Firmenkurse und Einzelunterricht',
            ),
            ReadingText(
              heading: 'e',
              body: 'Ferienwohnung im Allgäu, 4 Personen, auch im Winter, Nichtraucher',
            ),
            ReadingText(
              heading: 'f',
              body: 'Schreibbüro: Wir korrigieren Ihre Abschlussarbeit, 24-Stunden-Service',
            ),
            ReadingText(
              heading: 'g',
              body: 'Wochenmarkt Süd jetzt auch mittwochs von 14 bis 19 Uhr',
            ),
            ReadingText(
              heading: 'h',
              body: 'Umzugskartons, 30 Stück, fast neu, zusammen 15 €',
            ),
            ReadingText(
              heading: 'i',
              body: 'Zahnärztlicher Notdienst: Wochenende und Feiertage, Tel. 0800 77',
            ),
            ReadingText(
              heading: 'j',
              body:
                  'Erste-Hilfe-Kurs für Eltern: Was tun, wenn das Baby fällt?',
            ),
            ReadingText(
              heading: 'k',
              body: 'Second-Hand-Mode „Wieder da“: Abendkleider verleihen wir auch',
            ),
            ReadingText(
              heading: 'l',
              body: 'Tanzpartner gesucht: Sie, 45, Anfängerin, möchte Tango lernen',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l11',
              question: 'Sie sind zu einer Hochzeit eingeladen und möchten kein teures Kleid kaufen.',
              letters: 'abcdefghijklx',
              answer: 'k',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'Sie haben Ihre Masterarbeit fertig, sind aber bei der Rechtschreibung unsicher.',
              letters: 'abcdefghijklx',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l13',
              question: 'Sie ziehen nächste Woche um und haben noch nichts zum Einpacken.',
              letters: 'abcdefghijklx',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l14',
              question:
                  'Sie fahren jedes Wochenende zu Ihrer Freundin nach Hamburg.',
              letters: 'abcdefghijklx',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Ihre Wohnzimmerwände sollen eine neue Farbe bekommen, aber nicht von Ihnen.',
              letters: 'abcdefghijklx',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l16',
              question: 'Ihre Tochter möchte Klavierunterricht nehmen.',
              letters: 'abcdefghijklx',
              answer: 'x',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Sie haben gerade ein Kind bekommen und wollen im Notfall richtig handeln.',
              letters: 'abcdefghijklx',
              answer: 'j',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Sie haben an einem Sonntag starke Zahnschmerzen.',
              letters: 'abcdefghijklx',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Sie arbeiten vormittags und möchten auf dem Markt frisches Gemüse kaufen.',
              letters: 'abcdefghijklx',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l20',
              question: 'Sie suchen für den Sommer eine Wohnung am Meer.',
              letters: 'abcdefghijklx',
              answer: 'x',
            ),
          ],
        ),
      ],
    ),
    GrammarSection(
      timeLimit: Duration(minutes: 25),
      parts: [
        QuestionPart(
          title: 'Sprachbausteine, Teil 1',
          instruction: 'أكمل الفراغات المرقّمة في النص. اختر a أو b أو c.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body: 'Liebe Katharina,\n\nvielen Dank [1] deine lange E-Mail! Ich habe mich sehr gefreut, [2] du die Prüfung bestanden hast. Das müssen wir feiern!\n\nBei mir gibt es auch Neuigkeiten. Seit zwei Wochen [3] ich ein Praktikum in einem Tierpark. Es macht mir viel Spaß, [4] ich jeden Tag früh aufstehen muss. Am besten gefallen [5] die Affen. Gestern hat [6] mir sogar die Mütze gestohlen!\n\nDu hast gefragt, [7] ich im August Zeit habe. Leider muss ich bis zum 20. arbeiten, aber danach [8] ich dich gern besuchen. Ich war noch nie in der Stadt, in [9] du jetzt wohnst. Soll ich etwas mitbringen?\n\nIch freue mich schon [10] dich!\n\nDeine Nora',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'g1',
              question: 'vielen Dank ___ deine lange E-Mail',
              options: ['auf', 'für', 'über'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              question: 'sehr gefreut, ___ du die Prüfung bestanden hast',
              options: ['dass', 'ob', 'das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              question: 'Seit zwei Wochen ___ ich ein Praktikum',
              options: ['habe', 'wurde', 'mache'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              question: 'viel Spaß, ___ ich jeden Tag früh aufstehen muss',
              options: ['trotzdem', 'obwohl', 'denn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              question: 'Am besten gefallen ___ die Affen.',
              options: ['mir', 'mich', 'ich'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              question: 'Gestern hat ___ mir sogar die Mütze gestohlen!',
              options: ['einen', 'einer', 'ein'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              question: 'Du hast gefragt, ___ ich im August Zeit habe.',
              options: ['als', 'wenn', 'ob'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              question: 'danach ___ ich dich gern besuchen',
              options: ['würde', 'hätte', 'wäre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              question: 'in der Stadt, in ___ du jetzt wohnst',
              options: ['die', 'der', 'dem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              question: 'Ich freue mich schon ___ dich!',
              options: ['für', 'über', 'auf'],
              answer: 2,
            ),
          ],
        ),
        QuestionPart(
          title: 'Sprachbausteine, Teil 2',
          instruction: 'أكمل الفراغات بكلمات من القائمة. كل كلمة تُستعمل مرّة واحدة، وتبقى خمس كلمات.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Wörter',
              body: 'a AUFGRUND\nb BEI\nc BEREITS\nd DAMIT\ne DARÜBER\nf FALLS\ng GERN\nh IHNEN\ni INFORMATIONEN\nj OHNE\nk MÖCHTE\nl NACHDEM\nm SIE\nn WANN\no WÜRDEN',
            ),
            ReadingText(
              heading: 'Brief',
              body: 'Sehr geehrte Damen und Herren,\n\nich habe Ihre Anzeige im Stadtanzeiger gelesen und [1] mich für den Tanzkurs am Mittwoch anmelden. Da ich [2] zwei Jahre lang Salsa getanzt habe, bin ich keine Anfängerin mehr. [3] der Kurs schon voll ist, würde ich auch den Freitag nehmen.\n\nIch hätte noch einige Fragen: [4] beginnt der Kurs genau, und muss ich mit einem Partner kommen? [5] Sie mir bitte auch schreiben, ob es für Studierende einen Rabatt gibt? In der Anzeige steht [6] nichts. Außerdem brauche ich [7] zu den Parkplätzen [8] Ihrer Tanzschule.\n\nBitte schicken [9] mir eine kurze Bestätigung, [10] ich meinen Arbeitsplan ändern kann.\n\nMit freundlichen Grüßen\nLeonie Hartwig',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'g11',
              question: 'und ___ mich für den Tanzkurs anmelden',
              letters: 'abcdefghijklmno',
              answer: 'k',
            ),
            LetterQuestion(
              id: 'g12',
              question: 'Da ich ___ zwei Jahre lang Salsa getanzt habe',
              letters: 'abcdefghijklmno',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'g13',
              question: '___ der Kurs schon voll ist, würde ich auch den Freitag nehmen.',
              letters: 'abcdefghijklmno',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'g14',
              question: '___ beginnt der Kurs genau?',
              letters: 'abcdefghijklmno',
              answer: 'n',
            ),
            LetterQuestion(
              id: 'g15',
              question:
                  '___ Sie mir bitte auch schreiben, ob es einen Rabatt gibt?',
              letters: 'abcdefghijklmno',
              answer: 'o',
            ),
            LetterQuestion(
              id: 'g16',
              question: 'In der Anzeige steht ___ nichts.',
              letters: 'abcdefghijklmno',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'g17',
              question: 'Außerdem brauche ich ___ zu den Parkplätzen.',
              letters: 'abcdefghijklmno',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'g18',
              question: 'zu den Parkplätzen ___ Ihrer Tanzschule',
              letters: 'abcdefghijklmno',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'g19',
              question: 'Bitte schicken ___ mir eine kurze Bestätigung.',
              letters: 'abcdefghijklmno',
              answer: 'm',
            ),
            LetterQuestion(
              id: 'g20',
              question:
                  'eine Bestätigung, ___ ich meinen Arbeitsplan ändern kann',
              letters: 'abcdefghijklmno',
              answer: 'd',
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir fragen heute: Was bedeutet für Sie ein guter Nachbar?',
                ),
                ListeningLine(
                  'Für mich ist das jemand, der mich in Ruhe lässt. Ich will freundlich grüßen, aber bitte keine Einladungen zum Kaffee.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Sprecher 1 trinkt gern mit den Nachbarn Kaffee.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin alleinerziehend und arbeite im Schichtdienst. Ohne Frau Kunze von nebenan, die mal auf meinen Sohn aufpasst, würde ich das gar nicht schaffen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h2',
                statement: 'Sprecherin 2 bekommt Hilfe von einer Nachbarin.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns im Hochhaus kennt keiner den anderen. Ich habe versucht, das zu ändern, und ein Fest organisiert. Gekommen sind drei Leute. Das war ziemlich enttäuschend.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Zum Fest von Sprecher 3 kamen viele Nachbarn.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Nachbarn sind inzwischen meine besten Freunde. Wir haben sogar den Zaun zwischen unseren Gärten weggenommen, damit die Kinder zusammen spielen können.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h4',
                statement:
                    'Sprecherin 4 teilt sich den Garten mit ihren Nachbarn.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ein guter Nachbar? Der sagt mir direkt, wenn ihn etwas stört, und ruft nicht gleich die Polizei. Das habe ich leider auch schon erlebt.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement:
                    'Sprecher 5 möchte, dass man über Probleme offen spricht.',
                answer: true,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei uns im Studio ist heute Silke Radtke. Sie fährt seit elf Jahren einen Lastwagen durch ganz Europa. Frau Radtke, wie sind Sie dazu gekommen?',
                ),
                ListeningLine(
                  'Eher zufällig. Ich habe Friseurin gelernt, aber wegen einer Allergie musste ich den Beruf aufgeben. Mein Onkel hatte eine Transportfirma und hat gefragt, ob ich es nicht probieren will.',
                  voice: 1,
                ),
                ListeningLine('Was haben Ihre Eltern gesagt?'),
                ListeningLine(
                  'Meine Mutter war stolz. Mein Vater hat ein Jahr lang geglaubt, dass ich wieder aufhöre.',
                  voice: 1,
                ),
                ListeningLine('Wie viele Tage sind Sie unterwegs?'),
                ListeningLine(
                  'Meistens von Montag bis Freitag. Früher waren es oft drei Wochen am Stück, das mache ich nicht mehr, seit ich verheiratet bin.',
                  voice: 1,
                ),
                ListeningLine('Gibt es viele Frauen in Ihrem Beruf?'),
                ListeningLine(
                  'Es werden mehr, aber wir sind noch immer weniger als fünf von hundert.',
                  voice: 1,
                ),
                ListeningLine('Was ist das Schwierigste?'),
                ListeningLine(
                  'Nicht das Fahren, sondern die Pausen. Abends sind die Parkplätze voll, und saubere Duschen findet man selten.',
                  voice: 1,
                ),
                ListeningLine('Und das Schönste?'),
                ListeningLine(
                  'Wenn ich um fünf Uhr morgens über die Alpen fahre und die Sonne aufgeht. Dafür liebe ich meine Arbeit.',
                  voice: 1,
                ),
                ListeningLine('Was machen Sie in den Pausen?'),
                ListeningLine(
                  'Ich lerne Italienisch mit Hörkursen, weil ich oft in Mailand bin. Und ich koche selbst, im Wagen ist eine kleine Kochplatte. Das Essen an der Autobahn ist mir zu fett.',
                  voice: 1,
                ),
                ListeningLine('Hatten Sie schon einmal einen Unfall?'),
                ListeningLine(
                  'Zum Glück nie. Nur einmal bin ich im Schnee stecken geblieben, da haben mir Bauern mit dem Traktor geholfen.',
                  voice: 1,
                ),
                ListeningLine('Wie lange wollen Sie noch fahren?'),
                ListeningLine(
                  'Noch ein paar Jahre. Dann möchte ich junge Fahrerinnen ausbilden.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                statement: 'Frau Radtke wollte schon als Kind Lastwagenfahrerin werden.',
                answer: false,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h7',
                  statement: 'Sie konnte aus gesundheitlichen Gründen nicht als Friseurin arbeiten.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h8',
                  statement: 'Ihr Vater war von Anfang an überzeugt.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h9',
                  statement: 'Heute ist sie kürzer unterwegs als früher.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h10',
                  statement: 'In ihrem Beruf arbeiten fast so viele Frauen wie Männer.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h11',
                  statement:
                      'Am Abend ist es schwer, einen Parkplatz zu finden.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h12',
                  statement: 'Sie lernt unterwegs eine Sprache.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h13',
                  statement:
                      'Sie isst meistens in Restaurants an der Autobahn.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h14',
                  statement: 'Sie hatte schon mehrere Unfälle.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h15',
                  statement: 'Später möchte sie ihr Wissen weitergeben.',
                  answer: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie sind mit der Praxis für Krankengymnastik Beyer verbunden. Wir haben vom ersten bis zum fünfzehnten August Betriebsferien. In dringenden Fällen hilft Ihnen die Praxis Horn in der Lindenstraße.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                statement: 'Die Praxis Beyer ist Anfang August geschlossen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, eine Durchsage für die Besucher des Möbelhauses: Der Fahrer des grünen Kleinbusses wird gebeten, sofort zu seinem Wagen zu kommen. Sie stehen vor der Feuerwehreinfahrt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                statement: 'Der Kleinbus muss weggefahren werden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Verkehrsfunk: Auf der A drei zwischen Würzburg und Nürnberg ist die Unfallstelle inzwischen geräumt. Der Verkehr läuft wieder normal.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                statement: 'Auf der A 3 gibt es wegen eines Unfalls noch Stau.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Frau Winkler, hier Elektro Prinz. Ihre Kaffeemaschine lässt sich leider nicht mehr reparieren. Wir können Ihnen aber ein neues Gerät mit zwanzig Prozent Rabatt anbieten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                statement:
                    'Frau Winkler kann ihre reparierte Kaffeemaschine abholen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Gäste, unser Speisewagen befindet sich heute in der Mitte des Zuges. Wegen eines Defekts gibt es leider keine warmen Speisen, Getränke und belegte Brote sind aber erhältlich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                statement: 'Im Zug kann man heute etwas Kaltes essen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 30),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Brief',
          instruction:
              'اكتب رسالة، وتحدّث عن النقاط الأربع. لا تنسَ التحيّة والخاتمة.',
          prompt: 'Ihr Brieffreund Konstantin schreibt Ihnen: „Stell dir vor, meine Firma schickt mich für ein Jahr in dein Heimatland! Ich freue mich sehr, aber ich bin auch nervös. Was muss ich über das Leben bei euch wissen? Soll ich vorher die Sprache lernen? Und was packe ich ein?“ Antworten Sie Konstantin.',
          points: [
            'wie Sie seine Neuigkeit finden',
            'was im Alltag anders ist als in Deutschland',
            'ob er die Sprache lernen sollte',
            'was er mitnehmen sollte',
          ],
          targetWords: 120,
          model: 'Tunis, den 4. März\n\nLieber Konstantin,\n\ndas ist ja eine tolle Überraschung! Ich freue mich riesig, dass du bald nach Tunesien kommst. Endlich kann ich dir alles zeigen, wovon ich so oft erzählt habe.\n\nDu fragst, was hier anders ist. Die Menschen sind sehr offen, und du wirst bestimmt oft zum Essen eingeladen. Dafür musst du manchmal mehr Geduld haben, zum Beispiel bei Terminen. Im Sommer arbeiten viele nur bis zum frühen Nachmittag, weil es so heiß ist.\n\nIm Büro kannst du Französisch oder Englisch sprechen. Trotzdem solltest du ein paar Sätze Arabisch lernen, denn darüber freuen sich alle!\n\nPack leichte Kleidung ein, aber auch einen warmen Pullover: Im Winter ist es in den Wohnungen ziemlich kalt.\n\nSchreib mir bald, wann du ankommst. Ich hole dich natürlich vom Flughafen ab!\n\nHerzliche Grüße\nWalid',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Kontaktaufnahme',
          instruction: 'لكل كلمة في البطاقات، اطرح سؤالاً ثم أجب عنه، كأنّك تتحدّث مع شريك.',
          prompt: 'Lernen Sie Ihre Gesprächspartnerin kennen. Stellen Sie Fragen und antworten Sie.',
          points: [
            'Name und Herkunft',
            'Familie und Wohnung',
            'Deutschlernen',
            'Beruf oder Schule',
            'Reisen und Sprachen',
          ],
          phrases: [
            'Darf ich fragen, …?',
            'Wie lange … schon?',
            'Und wie ist das bei Ihnen?',
          ],
          model: [
            ListeningLine(
              'Guten Tag, mein Name ist Walid Gharbi. Darf ich fragen, woher Sie kommen?',
            ),
            ListeningLine(
              'Ich heiße Elena und komme aus Georgien. Und Sie?',
              voice: 1,
            ),
            ListeningLine('Aus Tunesien. Wie lange lernen Sie schon Deutsch?'),
            ListeningLine(
              'Seit anderthalb Jahren. Ich brauche es für meinen Beruf, ich bin Krankenpflegerin.',
              voice: 1,
            ),
            ListeningLine('Das klingt interessant. Haben Sie Familie hier?'),
            ListeningLine(
              'Ja, mein Mann arbeitet in Ulm, und wir haben eine Wohnung am Stadtrand. Und wie ist das bei Ihnen?',
              voice: 1,
            ),
            ListeningLine(
              'Ich lebe noch allein. In meiner Freizeit reise ich viel, zuletzt war ich in Prag. Welche Sprachen sprechen Sie noch?',
            ),
            ListeningLine('Russisch und ein bisschen Englisch.', voice: 1),
          ],
          checklist: [
            'طرحتُ سؤالاً لكل بطاقة.',
            'الفعل في مكانه: أوّلاً في سؤال نعم/لا، وبعد أداة السؤال في غيره.',
            'أجبتُ عن كل سؤال بجملة كاملة.',
          ],
          answerTime: Duration(seconds: 120),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Gespräch über ein Thema',
          instruction: 'تبادلا الرأي في الموضوع. اذكر تجربتك واسأل شريكك. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Thema: „Wie viel Zeit verbringen wir mit dem Handy?“ Berichten Sie, was Sie in einer Statistik gelesen haben: Junge Leute benutzen ihr Handy etwa vier Stunden am Tag. Sprechen Sie dann mit Ihrem Partner darüber.',
          points: [
            'Inhalt der Statistik',
            'Eigene Erfahrung',
            'Meinung',
            'Frage an den Partner',
          ],
          phrases: [
            'In meinem Text steht, dass …',
            'Bei mir ist das so: …',
            'Was denken Sie darüber?',
          ],
          model: [
            ListeningLine(
              'In meinem Text steht, dass junge Leute ihr Handy ungefähr vier Stunden am Tag benutzen. Das hat mich nicht überrascht. Bei mir ist das so: Ich schaue morgens als Erstes auf das Handy, und abends schlafe ich zu spät ein, weil ich noch Videos sehe. Deshalb lege ich es jetzt um zehn Uhr in die Küche. Was denken Sie darüber?',
            ),
            ListeningLine(
              'Vier Stunden finde ich zu viel. Allerdings benutze ich mein Handy auch zum Lernen und für die Fahrkarten. Man kann also nicht sagen, dass es immer verlorene Zeit ist.',
              voice: 1,
            ),
            ListeningLine(
              'Da haben Sie recht. Es kommt darauf an, was man damit macht. Sollten Kinder ein eigenes Handy haben?',
            ),
            ListeningLine(
              'Meiner Meinung nach erst ab zwölf Jahren, und mit klaren Regeln.',
              voice: 1,
            ),
          ],
          checklist: [
            'ذكرتُ رأيي مع سبب.',
            'أعطيتُ مثالاً من تجربتي.',
            'سألتُ شريكي وعلّقتُ على جوابه.',
          ],
          answerTime: Duration(seconds: 180),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Gemeinsam eine Aufgabe lösen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Ein Kollege geht in Rente. Sie sollen gemeinsam eine kleine Abschiedsfeier in der Firma vorbereiten.',
          points: [
            'Termin und Raum',
            'Essen und Getränke',
            'Geschenk',
            'Rede',
            'Wer macht was?',
          ],
          phrases: [
            'Zuerst sollten wir klären, …',
            'Damit bin ich nicht ganz einverstanden, weil …',
            'Ich übernehme …',
          ],
          model: [
            ListeningLine(
              'Zuerst sollten wir klären, wann wir feiern. Sein letzter Tag ist ein Freitag.',
            ),
            ListeningLine(
              'Am Freitagnachmittag wollen viele früh nach Hause. Wie wäre es mit Donnerstag um fünfzehn Uhr?',
              voice: 1,
            ),
            ListeningLine(
              'Einverstanden. Nehmen wir den großen Besprechungsraum?',
            ),
            ListeningLine(
              'Ja, den reserviere ich. Beim Essen dachte ich an ein Restaurant.',
              voice: 1,
            ),
            ListeningLine(
              'Damit bin ich nicht ganz einverstanden, weil das teuer wird. Wir könnten Kuchen und Brötchen bestellen.',
            ),
            ListeningLine(
              'Gut, das reicht auch. Und das Geschenk? Er angelt doch so gern.',
              voice: 1,
            ),
            ListeningLine(
              'Dann sammeln wir Geld für einen Gutschein, und alle unterschreiben eine Karte.',
            ),
            ListeningLine('Prima. Wer hält die Rede?', voice: 1),
            ListeningLine(
              'Das sollte die Chefin machen. Ich frage sie morgen.',
            ),
            ListeningLine(
              'Ich übernehme das Geschenk, und du bestellst das Essen.',
              voice: 1,
            ),
            ListeningLine('So machen wir es.'),
          ],
          checklist: [
            'قدّمتُ اقتراحين على الأقلّ.',
            'رددتُ على اقتراح شريكي وذكرتُ السبب.',
            'تحدّثنا عن كل النقاط.',
            'اتّفقنا في النهاية على قرار واضح.',
          ],
          answerTime: Duration(seconds: 180),
        ),
      ],
    ),
  ],
);

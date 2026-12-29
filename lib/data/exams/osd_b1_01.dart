import '../../models/exam.dart';

/// «امتحان تدريبي على شكل ÖSD B1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const osdB1Exam01 = PracticeExam(
  id: 'osd-b1-01',
  format: ExamFormat.osd,
  levelCode: 'B1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 65),
      parts: [
        ReadingPart(
          title: 'Aufgabe 1',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'Blog: Dreißig Tage ohne Zucker',
              body: 'Liebe Leserinnen und Leser,\n\nam ersten November habe ich mit einem Experiment begonnen: ein Monat ohne Zucker. Die Idee kam nicht von meiner Ärztin, wie manche von euch vermutet haben, sondern von meiner Kollegin Resi. Wir wollten es gemeinsam versuchen, aber sie hat schon nach vier Tagen aufgegeben. Das Geburtstagsfest ihres Neffen war schuld.\n\nDie erste Woche war die Hölle. Ich hatte Kopfschmerzen und war schlecht gelaunt, mein Mann ist mir aus dem Weg gegangen. Beim Einkaufen habe ich plötzlich jede Packung gelesen und war schockiert: Zucker steckt sogar in Wurst und in Essiggurken!\n\nAb der zweiten Woche wurde es leichter. Ich bin morgens ohne Wecker aufgewacht, und ein einfacher Apfel hat mir auf einmal wunderbar süß geschmeckt. Abgenommen habe ich übrigens nur ein Kilo, aber darum ging es mir auch nicht.\n\nUnd jetzt? Am ersten Dezember habe ich mir feierlich ein Stück Schokolade gekauft, und es war mir viel zu süß. Ich werde nicht für immer auf Zucker verzichten, aber im Kaffee brauche ich ihn nicht mehr.\n\nEure Burgi',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement: 'Burgis Ärztin hat ihr das Experiment empfohlen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement: 'Resi hat das Experiment nicht beendet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement: 'In der ersten Woche hat sich Burgi sehr wohlgefühlt.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Burgi war überrascht, wo überall Zucker drin ist.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Burgi wollte vor allem abnehmen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l6',
              statement: 'Burgi trinkt ihren Kaffee jetzt ohne Zucker.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Text 1: Musik für die Kühe',
              body: 'Auf dem Hof der Familie Zangerl in Tirol läuft im Stall seit einem Jahr Musik. Die Tochter Johanna, die Musik studiert, hatte im Winter im Stall Geige geübt, weil es ihr im Haus zu laut war. Dabei fiel ihrem Vater auf, dass die Tiere ruhiger standen und sich leichter melken ließen. Seitdem spielt ein kleiner Lautsprecher jeden Morgen langsame Stücke. Ob die Kühe dadurch mehr Milch geben, wird jetzt von einer Universität untersucht. Bei lauter Rockmusik, das weiß man schon, laufen sie auf die andere Seite des Stalls. Besucher dürfen sich das Konzert am Samstag kostenlos anhören.',
            ),
            ReadingText(
              heading: 'Text 2: Einkaufen ohne Kassa',
              body: 'In Wels hat das erste Geschäft ohne Personal eröffnet. Kundinnen und Kunden öffnen die Tür mit ihrer Bankkarte, nehmen, was sie brauchen, und bezahlen an einem Automaten. Der Laden ist rund um die Uhr offen, auch an Feiertagen. Besonders Menschen, die in der Nacht arbeiten, freuen sich darüber. Gestohlen werde kaum etwas, sagt Betreiber Alois Kern, denn überall seien Kameras. Größer sei ein anderes Problem: Manche älteren Kunden kommen mit dem Automaten nicht zurecht. Deshalb steht nun jeden Vormittag eine Mitarbeiterin bereit, die ihnen hilft.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l7',
              question: 'Text 1 berichtet darüber, …',
              options: [
                'dass ein Bauernhof schließt.',
                'wie man Musiker wird.',
                'wie Tiere auf Musik reagieren.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Johanna hat im Stall gespielt, weil …',
              options: [
                'ihr Vater sie darum gebeten hat.',
                'sie im Haus nicht in Ruhe üben konnte.',
                'die Universität es wollte.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Noch nicht sicher ist, ob …',
              options: [
                'die Kühe mehr Milch geben.',
                'die Kühe ruhiger werden.',
                'die Kühe Rockmusik mögen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Das Geschäft in Text 2 …',
              options: [
                'nimmt nur Bargeld.',
                'hat Tag und Nacht geöffnet.',
                'ist an Feiertagen geschlossen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Diebstahl ist dort selten, weil …',
              options: [
                'immer ein Verkäufer da ist.',
                'es nur billige Waren gibt.',
                'der Laden überwacht wird.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Am Vormittag …',
              options: [
                'bekommen Kunden Unterstützung.',
                'ist der Einkauf billiger.',
                'wird der Automat repariert.',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر 0.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Zimmerei Lechner bildet aus: Lehrstelle für handwerklich geschickte Jugendliche ab September.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Skilehrer gesucht: Dezember bis März, gute Englischkenntnisse, Unterkunft im Hotel.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Seniorenheim Abendsonne: Freiwillige zum Vorlesen und Spazierengehen willkommen.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Übersetzungsbüro Babel sucht freie Mitarbeiter für Arabisch und Türkisch, Arbeit von zu Hause.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Kinderbetreuung im Sommercamp: Juli und August, für Studierende der Pädagogik.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Taxi Donau: Fahrer für die Nacht gesucht, Führerschein seit mindestens drei Jahren.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Gärtnerei Grünwald: Aushilfe im Frühling, auch ohne Erfahrung, viel frische Luft.',
            ),
            ReadingText(
              heading: 'h',
              body: 'Radio Vielfalt: Praktikum in der Redaktion, sechs Monate, für Journalismus-Studierende.',
            ),
            ReadingText(
              heading: 'i',
              body: 'Kosmetikstudio zu verkaufen: gute Lage, feste Kundschaft, Besitzerin geht in Pension.',
            ),
            ReadingText(
              heading: 'j',
              body: 'Buchhaltung für kleine Firmen: Wir machen Ihre Steuern, schnell und günstig.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l13',
              question: 'Hamza spricht drei Sprachen und möchte nicht jeden Tag ins Büro fahren.',
              letters: 'abcdefghij0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Verena ist Pensionistin und möchte alten Menschen Zeit schenken.',
              letters: 'abcdefghij0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Der sechzehnjährige Paul arbeitet gern mit Holz und möchte einen Beruf lernen.',
              letters: 'abcdefghij0',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l16',
              question: 'Livia möchte ihr eigenes Geschäft haben und kennt sich mit Hautpflege aus.',
              letters: 'abcdefghij0',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Goran hat eine kleine Firma und versteht seine Steuerformulare nicht.',
              letters: 'abcdefghij0',
              answer: 'j',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Mira studiert, um Lehrerin zu werden, und sucht einen Ferienjob.',
              letters: 'abcdefghij0',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Leon sucht eine feste Stelle als Koch.',
              letters: 'abcdefghij0',
              answer: '0',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 4',
          instruction:
              'اقرأ التعليقات. هل صاحب التعليق موافق؟ اختر Ja أو Nein.',
          texts: [
            ReadingText(
              heading: 'Thema: Eintritt für Kirchen und Dome?',
              body: 'Immer mehr berühmte Kirchen verlangen von Touristen Eintritt. Leserinnen und Leser schreiben ihre Meinung: Ist es richtig, dass man dafür bezahlt?',
            ),
            ReadingText(
              heading: 'Adele, 57',
              body: 'Wissen Sie, was es kostet, ein so altes Dach zu reparieren? Irgendwoher muss das Geld kommen. Fünf Euro tun niemandem weh.',
            ),
            ReadingText(
              heading: 'Boris, 30',
              body: 'Eine Kirche ist kein Museum. Sie soll jedem offenstehen, egal ob arm oder reich. Wer spenden will, kann das ja freiwillig tun.',
            ),
            ReadingText(
              heading: 'Christl, 71',
              body: 'Ich gehe jeden Morgen in unseren Dom. Seit die Reisegruppen zahlen müssen, ist es dort endlich wieder still. Meinetwegen kann das so bleiben.',
            ),
            ReadingText(
              heading: 'Dario, 26',
              body: 'Mit vier Kindern zahlt meine Schwester im Urlaub schon genug. Wenn jetzt auch noch die Kirchen Geld wollen, bleibt sie eben draußen. Traurig!',
            ),
            ReadingText(
              heading: 'Elfriede, 49',
              body: 'Ich arbeite im Tourismus. Die Gäste fragen kein einziges Mal nach dem Preis, sie finden ihn selbstverständlich. Und ich ehrlich gesagt auch.',
            ),
            ReadingText(
              heading: 'Ferdl, 63',
              body: 'Die Kirche hat genug Geld, das sie nehmen könnte. Dass nun die Besucher zahlen sollen, ärgert mich jedes Mal.',
            ),
            ReadingText(
              heading: 'Gitti, 34',
              body: 'Zuerst war ich skeptisch. Aber für den Eintritt bekommt man jetzt eine gute Führung, und die Räume sind in besserem Zustand. Das hat mich überzeugt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l20',
              question: 'Findet Adele Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l21',
              question: 'Findet Boris Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l22',
              question: 'Findet Christl Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l23',
              question: 'Findet Dario Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l24',
              question: 'Findet Elfriede Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l25',
              question: 'Findet Ferdl Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l26',
              question: 'Findet Gitti Eintrittsgeld richtig?',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 5',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Leihordnung der Städtischen Bibliothek',
              body: 'Ausweis: Der Bibliotheksausweis kostet 24 Euro im Jahr, für Studierende und Lehrlinge die Hälfte. Kinder bis 14 Jahre bezahlen nichts, brauchen aber die Unterschrift eines Elternteils.\n\nLeihfristen: Bücher vier Wochen, Filme und Spiele eine Woche. Bücher können zweimal verlängert werden, sofern sie niemand anderer bestellt hat. Filme lassen sich nicht verlängern.\n\nGebühren: Bei verspäteter Rückgabe verrechnen wir 20 Cent pro Tag und Medium. Eine Erinnerung per E-Mail erhalten Sie zwei Tage vor dem Ende der Frist.\n\nSchäden: Beschädigte oder verlorene Medien müssen ersetzt werden. Bitte reparieren Sie nichts selbst, sondern zeigen Sie uns den Schaden.\n\nArbeitsplätze: Die Lernräume im zweiten Stock können online für höchstens drei Stunden pro Tag reserviert werden.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l27',
              question: 'Ein Lehrling bezahlt für den Ausweis …',
              options: ['24 Euro.', 'nichts.', '12 Euro.'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l28',
              question: 'Ein Buch kann man nicht länger behalten, wenn …',
              options: [
                'die Frist zwei Tage später endet.',
                'eine andere Person es haben möchte.',
                'man es schon einmal verlängert hat.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l29',
              question: 'Wenn eine Seite im Buch zerrissen ist, soll man …',
              options: [
                'es der Bibliothek zeigen.',
                'sofort 20 Cent bezahlen.',
                'sie selbst kleben.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l30',
              question: 'Einen Lernraum …',
              options: [
                'darf man den ganzen Tag benutzen.',
                'bekommen nur Studierende.',
                'kann man über das Internet buchen.',
              ],
              answer: 2,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 40),
      parts: [
        ListeningPart(
          title: 'Aufgabe 1',
          instruction: 'ستسمع عدّة نصوص. أجب عن سؤالين لكل نص: صحيح أو خاطئ، ثم a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Grüß Gott, Frau Wallner, hier Autohaus Reiter. Der Wagen, den Sie sich angesehen haben, ist leider schon verkauft. Wir bekommen aber nächste Woche ein ähnliches Modell herein, in Dunkelgrau, sogar mit weniger Kilometern. Rufen Sie mich an, wenn Sie eine Probefahrt machen möchten.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement:
                    'Das Auto, das Frau Wallner wollte, ist nicht mehr da.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Was ist bei dem anderen Auto anders?',
                  options: [
                    'Es ist billiger.',
                    'Es ist weniger gefahren.',
                    'Es ist älter.',
                  ],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung am Bahnsteig zwei: Der Regionalzug nach Villach fährt heute wegen Bauarbeiten nur bis Spittal. Für die Weiterfahrt stehen vor dem Bahnhof Busse bereit. Fahrräder können in den Bussen leider nicht mitgenommen werden.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Der Zug fährt heute direkt nach Villach.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Wer hat ein Problem?',
                  options: [
                    'Reisende mit Fahrrad',
                    'Reisende mit Kindern',
                    'Reisende ohne Fahrkarte',
                  ],
                  answer: 0,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen, hier ist Radio Alpenblick. In der Nacht hat es bis ins Tal geschneit. Die Straße über den Pass ist gesperrt. Schülerinnen und Schüler in Hinterberg dürfen heute zu Hause bleiben, die Schule öffnet erst morgen wieder.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Über den Pass kann man heute nicht fahren.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Was hören wir über Hinterberg?',
                  options: [
                    'Die Busse fahren später.',
                    'Die Schule ist heute geschlossen.',
                    'Es gibt keinen Strom.',
                  ],
                  answer: 1,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Servus Mario, da ist die Tante Hermi. Danke für das Paket! Der Schal ist wunderschön, aber die Handschuhe sind mir ein bisserl zu klein. Hast du vielleicht noch die Rechnung? Dann tausche ich sie selbst im Geschäft um. Bussi!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Tante Hermi gefällt der Schal nicht.',
                answer: false,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Was braucht Tante Hermi?',
                  options: [
                    'einen größeren Schal',
                    'die Adresse von Mario',
                    'die Rechnung',
                  ],
                  answer: 2,
                ),
              ],
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sehr geehrte Besucher, unser Aussichtsturm muss wegen starken Windes für eine Stunde geschlossen werden. Bereits gekaufte Karten behalten ihre Gültigkeit, auch an einem anderen Tag. Das Restaurant im Erdgeschoss bleibt geöffnet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Der Turm ist nur für kurze Zeit geschlossen.',
                answer: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Was ist mit den Karten?',
                  options: [
                    'Man kann sie später benutzen.',
                    'Man bekommt das Geld zurück.',
                    'Sie gelten nur heute.',
                  ],
                  answer: 0,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 2',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Herzlich willkommen im Tierheim Sonnenhof, schön, dass so viele zu unserem Tag der offenen Tür gekommen sind! Ich bin Ursula Prantl und leite das Heim seit neun Jahren. Im Moment leben hier siebzig Hunde, hundert Katzen und, das ist neu, zwei Esel. Die meisten Tiere kommen zu uns, weil ihre Besitzer krank werden oder umziehen. Viele Leute denken, dass die Tiere schwierig sind, aber das stimmt nur selten. Bevor jemand ein Tier mitnehmen darf, muss er es mindestens dreimal besuchen. So lernen sich beide Seiten kennen. Eine Katze kostet achtzig Euro, das ist weniger, als wir für den Tierarzt bezahlen. Unser größtes Problem ist das Geld: Das alte Dach ist undicht, und wir müssen es noch vor dem Winter erneuern. Deshalb gibt es heute Kuchen und einen Flohmarkt. Wer kein Tier haben kann, aber gern hilft, darf mit unseren Hunden spazieren gehen. Dafür müssen Sie achtzehn sein. Die Esel sehen Sie um vierzehn Uhr hinter dem Haus.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Was ist neu im Tierheim?',
                options: [
                  'Es gibt eine neue Leiterin.',
                  'Es gibt ein neues Dach.',
                  'Es gibt Esel.',
                ],
                answer: 2,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h12',
                  question: 'Warum kommen die meisten Tiere ins Heim?',
                  options: [
                    'wegen Problemen der Besitzer',
                    'weil sie krank sind',
                    'weil sie gefährlich sind',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h13',
                  question: 'Was muss man tun, bevor man ein Tier bekommt?',
                  options: [
                    'einen Kurs machen',
                    'es mehrmals besuchen',
                    'eine Prüfung ablegen',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h14',
                  question: 'Wofür braucht das Heim Geld?',
                  options: [
                    'für eine Reparatur',
                    'für einen neuen Tierarzt',
                    'für mehr Tiere',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h15',
                  question: 'Wer darf mit den Hunden spazieren gehen?',
                  options: [
                    'Kinder mit ihren Eltern',
                    'nur Mitarbeiter',
                    'Erwachsene',
                  ],
                  answer: 2,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 3',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sag einmal, Vera, stimmt es, dass du dein Auto verkauft hast?',
                ),
                ListeningLine(
                  'Ja, letzte Woche. Ich habe es kaum noch benutzt, und die Garage hat hundert Euro im Monat gekostet.',
                  voice: 1,
                ),
                ListeningLine(
                  'Und wie kommst du zu deinen Eltern? Die wohnen doch am Land.',
                ),
                ListeningLine(
                  'Mit dem Zug bis Melk, und dann holt mich mein Vater ab. Das ist sogar gemütlicher.',
                  voice: 1,
                ),
                ListeningLine(
                  'Hut ab. Ich könnte das nicht, mit drei Kindern.',
                ),
                ListeningLine(
                  'Bei euch ist das ja auch etwas anderes. Wie geht es denn der Kleinen?',
                  voice: 1,
                ),
                ListeningLine(
                  'Sie kommt im Herbst in den Kindergarten, und ich fange wieder zu arbeiten an. Halbtags, in der alten Firma.',
                ),
                ListeningLine('Freust du dich?', voice: 1),
                ListeningLine(
                  'Total! Ich war jetzt fünf Jahre zu Hause. Die Kollegen haben sogar gefragt, wann ich endlich komme.',
                ),
                ListeningLine('Das ist doch schön. Und dein Mann?', voice: 1),
                ListeningLine(
                  'Der Klaus nimmt sich zwei Monate frei, damit der Anfang nicht zu stressig wird.',
                ),
                ListeningLine(
                  'Super. Sag, spielst du noch im Orchester? Wir haben am zwanzigsten ein Konzert mit dem Chor, und uns fehlt eine Flöte.',
                  voice: 1,
                ),
                ListeningLine(
                  'Oje, meine Flöte liegt seit Jahren im Kasten. Da müsste ich viel üben.',
                ),
                ListeningLine(
                  'Du hast noch vier Wochen! Die erste Probe ist am Dienstag.',
                  voice: 1,
                ),
                ListeningLine(
                  'Dienstag geht nicht, da hat der Große Schwimmen. Aber gut, ab der Woche darauf bin ich dabei.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                statement: 'Vera hat ihr Auto wenig gebraucht.',
                answer: true,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h17',
                  statement: 'Vera kann ihre Eltern jetzt nicht mehr besuchen.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h18',
                  statement: 'Ihre Gesprächspartnerin sucht eine Stelle in einer neuen Firma.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h19',
                  statement: 'Die Kollegen freuen sich auf sie.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h20',
                  statement: 'Klaus wird einige Zeit nicht arbeiten.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h21',
                  statement:
                      'Sie hat in den letzten Jahren viel Flöte gespielt.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h22',
                  statement: 'Sie kommt schon am Dienstag zur ersten Probe.',
                  answer: false,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 4',
          instruction: 'ستسمع نقاشاً. من قال هذا؟',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend bei „Klartext“. Heute geht es ums Arbeiten von zu Hause. Bei mir sind die Grafikerin Tina Moser und der Firmenchef Herbert Lang. Frau Moser, Sie waren seit Monaten nicht im Büro.',
                ),
                ListeningLine(
                  'Richtig, und ich habe in dieser Zeit mehr geschafft als je zuvor. Niemand unterbricht mich.',
                  voice: 1,
                ),
                ListeningLine(
                  'Das mag für Sie stimmen. In meiner Firma sind aber gute Ideen immer in der Kaffeeküche entstanden, nicht am Bildschirm.',
                  voice: 2,
                ),
                ListeningLine(
                  'Bei uns im Sender arbeiten auch viele daheim. Ich gebe zu, dass ich das Studio vermissen würde.',
                ),
                ListeningLine(
                  'Natürlich fehlt mir manchmal das Gespräch. Deshalb treffe ich meine Kollegen einmal im Monat zum Essen.',
                  voice: 1,
                ),
                ListeningLine(
                  'Einmal im Monat! Neue Mitarbeiter lernen so doch niemanden kennen. Gerade die Jungen brauchen jemanden, der neben ihnen sitzt.',
                  voice: 2,
                ),
                ListeningLine('Und wie ist es mit den Kosten?'),
                ListeningLine(
                  'Ich gebe zu, wir könnten zwei Stockwerke vermieten, wenn alle zu Hause blieben. Trotzdem will ich das nicht.',
                  voice: 2,
                ),
                ListeningLine(
                  'Dafür zahle ich jetzt mehr für Heizung und Strom. Das sollte der Arbeitgeber übernehmen, finde ich.',
                  voice: 1,
                ),
                ListeningLine('Können Sie am Abend gut abschalten?'),
                ListeningLine(
                  'Das musste ich lernen. Ich schließe den Computer um fünf in eine Lade ein, sonst würde ich ewig weiterarbeiten.',
                  voice: 1,
                ),
                ListeningLine(
                  'Sehen Sie, wer ins Büro geht, hat dieses Problem nicht: Tür zu, Feierabend.',
                  voice: 2,
                ),
                ListeningLine('Wäre eine Mischung die Lösung?'),
                ListeningLine(
                  'Mit zwei Tagen daheim könnte ich leben, mehr aber nicht.',
                  voice: 2,
                ),
                ListeningLine('Vielen Dank fürs Kommen!'),
              ],
              question: ChoiceQuestion(
                id: 'h23',
                question:
                    'Zu Hause arbeite ich besser, weil mich keiner stört.',
                options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h24',
                  question: 'Gute Einfälle entstehen, wenn man sich persönlich trifft.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h25',
                  question: 'Ohne meinen Arbeitsplatz im Studio würde mir etwas fehlen.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h26',
                  question: 'Junge Kollegen brauchen direkte Hilfe.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h27',
                  question:
                      'Die Firma könnte mit weniger Räumen Geld verdienen.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 2,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h28',
                  question: 'Der Arbeitgeber sollte einen Teil der Stromkosten bezahlen.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h29',
                  question: 'Ich brauche eine feste Regel, um mit der Arbeit aufzuhören.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h30',
                  question:
                      'Ein Teil der Woche zu Hause wäre für mich in Ordnung.',
                  options: ['Moderator', 'Frau Moser', 'Herr Lang'],
                  answer: 2,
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
          prompt: 'Sie haben einen Kochkurs besucht. Ein Freund, der auch gern kocht, wollte mitmachen, war aber verreist. Schreiben Sie ihm eine E-Mail (circa 80 Wörter).',
          points: [
            'Beschreiben Sie: Wie war der Kurs?',
            'Begründen Sie: Welches Gericht war am schwierigsten und warum?',
            'Machen Sie einen Vorschlag für ein gemeinsames Essen.',
          ],
          targetWords: 80,
          model: 'Lieber Severin,\n\nschade, dass du beim Kochkurs nicht dabei sein konntest! Wir waren acht Leute, und die Köchin hat alles sehr genau erklärt. Zuerst haben wir eine Suppe gemacht, dann Knödel und zum Schluss einen Apfelstrudel.\n\nAm schwierigsten war der Strudel, weil der Teig so dünn sein muss, dass man durchsehen kann. Meiner ist zweimal gerissen! Geschmeckt hat er trotzdem.\n\nWollen wir das am nächsten Sonntag zusammen ausprobieren? Komm doch gegen elf zu mir, dann kaufen wir vorher alles frisch ein.\n\nLiebe Grüße\nFarida',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2',
          instruction: 'اكتب رأيك في الموضوع، مع الأسباب.',
          prompt: 'Sie haben in einem Online-Magazin einen Artikel zum Thema „Urlaub zu Hause statt Fernreise?“ gelesen. Schreiben Sie einen Kommentar (circa 80 Wörter).',
          points: ['Ihre Meinung', 'Ihre Gründe', 'Ein eigenes Erlebnis'],
          targetWords: 80,
          model: 'Der Artikel spricht mir aus der Seele. Ich bin der Meinung, dass man nicht jedes Jahr weit fliegen muss, um sich zu erholen. Flüge sind schlecht für das Klima, und oft kommt man müder zurück, als man weggefahren ist.\n\nLetzten Sommer bin ich mit meinen Kindern in Wien geblieben. Wir haben jeden Tag einen anderen Bezirk entdeckt und in der Donau gebadet. Das war einer der schönsten Urlaube überhaupt! Trotzdem verstehe ich, dass viele ihre Familie im Ausland besuchen möchten. Dann ist eine Reise natürlich wichtig.',
        ),
        WritingTask(
          id: 'w3',
          title: 'Aufgabe 3',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Ihre Vermieterin, Frau Haslinger, möchte am Montag Ihre Heizung überprüfen lassen. Sie sind aber nicht zu Hause. Schreiben Sie ihr (circa 40 Wörter).',
          points: [
            'Entschuldigen Sie sich.',
            'Erklären Sie den Grund und schlagen Sie eine Lösung vor.',
          ],
          targetWords: 40,
          model: 'Sehr geehrte Frau Haslinger,\n\nleider bin ich am Montag nicht zu Hause, weil ich beruflich in Linz bin. Das tut mir leid. Mein Nachbar, Herr Pokorny, hat einen Schlüssel und könnte den Techniker hereinlassen. Wäre das für Sie in Ordnung?\n\nMit freundlichen Grüßen\nKarim Nasri',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Aufgabe 1: Gemeinsam etwas planen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt:
              'Sie möchten mit Ihren Nachbarn ein Straßenfest organisieren.',
          points: [
            'Ort und Zeit?',
            'Essen und Musik?',
            'Programm für Kinder?',
            'Wer informiert die Nachbarn?',
          ],
          phrases: [
            'Meiner Meinung nach sollten wir …',
            'Da hast du recht, trotzdem …',
            'Könntest du dich um … kümmern?',
          ],
          model: [
            ListeningLine(
              'Schön, dass wir das Straßenfest zusammen planen. Meiner Meinung nach sollten wir an einem Samstag im September feiern.',
            ),
            ListeningLine(
              'Gute Idee, da sind alle aus dem Urlaub zurück. Machen wir es im Hof?',
              voice: 1,
            ),
            ListeningLine(
              'Der Hof ist zu klein für fünfzig Leute. Wir könnten die Straße sperren lassen.',
            ),
            ListeningLine(
              'Da hast du recht, aber dafür brauchen wir eine Erlaubnis von der Gemeinde. Ich rufe morgen dort an.',
              voice: 1,
            ),
            ListeningLine(
              'Super. Und das Essen? Jeder bringt einen Salat oder einen Kuchen mit.',
            ),
            ListeningLine(
              'Genau, und Herr Pokorny grillt. Bei der Musik bin ich für eine kleine Band.',
              voice: 1,
            ),
            ListeningLine(
              'Aber nur bis zweiundzwanzig Uhr, sonst beschwert sich jemand.',
            ),
            ListeningLine(
              'Einverstanden. Für die Kinder könnten wir Spiele vorbereiten.',
              voice: 1,
            ),
            ListeningLine(
              'Das mache ich mit meiner Tochter. Könntest du dich um die Einladungen kümmern?',
            ),
            ListeningLine(
              'Ja, ich hänge in jedem Haus ein Plakat auf.',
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
          title: 'Aufgabe 2: Ein Thema präsentieren',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Thema: „Mit Freunden oder allein reisen?“ Präsentieren Sie das Thema mit fünf Folien.',
          points: [
            'Thema und Inhalt vorstellen',
            'Eigene Erfahrungen',
            'Situation in Ihrem Heimatland',
            'Vor- und Nachteile, eigene Meinung',
            'Schluss und Dank',
          ],
          phrases: [
            'Das Thema meiner Präsentation lautet …',
            'Ein Beispiel dafür ist …',
            'Aus diesen Gründen bin ich der Meinung, dass …',
          ],
          model: [
            ListeningLine(
              'Guten Tag, das Thema meiner Präsentation lautet: „Mit Freunden oder allein reisen?“ Ich berichte zuerst von mir, dann von meinem Heimatland, und danach vergleiche ich beide Möglichkeiten. Vor zwei Jahren bin ich zum ersten Mal allein gereist, und zwar nach Slowenien. Am ersten Abend habe ich mich einsam gefühlt, aber schon am nächsten Tag habe ich in der Jugendherberge nette Leute getroffen. In Algerien reisen die meisten mit der Familie. Dass eine junge Frau allein unterwegs ist, finden manche noch ungewöhnlich, aber das ändert sich langsam. Wer allein reist, kann alles selbst entscheiden und lernt schneller neue Menschen kennen. Andererseits muss man alle Probleme allein lösen, und das Zimmer ist teurer. Mit Freunden hat man mehr Spaß, aber oft gibt es Streit, weil jeder etwas anderes sehen möchte. Aus diesen Gründen bin ich der Meinung, dass jeder einmal beides ausprobieren sollte. Vielen Dank für Ihre Aufmerksamkeit!',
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
          title: 'Aufgabe 3: Über ein Thema sprechen',
          instruction:
              'بعد العرض: أجب عن أسئلة شريكك، ثم علّق على عرضه واطرح سؤالاً.',
          prompt: 'Ihre Partnerin hat über das Reisen gesprochen. Geben Sie eine Rückmeldung und stellen Sie eine Frage. Antworten Sie dann auf eine Frage zu Ihrer Präsentation.',
          points: [
            'Rückmeldung geben',
            'Frage stellen',
            'Auf eine Frage antworten',
          ],
          phrases: [
            'Ich fand interessant, was du über … gesagt hast.',
            'Könntest du noch etwas über … erzählen?',
            'Ja, gern. …',
          ],
          model: [
            ListeningLine(
              'Ich fand interessant, was du über deine Reise nach Slowenien gesagt hast. Könntest du noch etwas über die Kosten erzählen?',
            ),
            ListeningLine(
              'Ja, gern. Ich habe in einer Woche ungefähr dreihundert Euro ausgegeben, weil ich selbst gekocht habe und mit dem Bus gefahren bin. Zu zweit wäre es natürlich billiger gewesen. Würdest du auch allein reisen?',
              voice: 1,
            ),
            ListeningLine(
              'Vielleicht ein Wochenende lang, aber nicht länger. Ich rede einfach zu gern!',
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

import '../../models/exam.dart';

/// «امتحان تدريبي على شكل ÖSD C1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const osdC1Exam01 = PracticeExam(
  id: 'osd-c1-01',
  format: ExamFormat.osd,
  levelCode: 'C1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 90),
      parts: [
        ReadingPart(
          title: 'Aufgabe 1',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Der Mann, der Wörter rettet',
              body: 'Alle paar Monate verschwindet ein Wort, ohne dass es jemand bemerkt. Niemand streicht es, niemand verbietet es; es wird nur eines Tages zum letzten Mal ausgesprochen. Der Klagenfurter Lehrer Anselm Wutte sammelt solche Wörter seit dreißig Jahren. In seinem Arbeitszimmer lagern vierzigtausend Karteikarten, auf denen Ausdrücke aus den Tälern seiner Heimat stehen, die meisten davon in keinem Wörterbuch verzeichnet.\n\nAngefangen hat es mit einer Verlegenheit. Wuttes Großvater hatte beim Heuen ein Wort für jenes Licht benutzt, das unmittelbar nach einem Gewitter über den Wiesen liegt. Nach der Beerdigung wollte der Enkel es in seiner Rede erwähnen, und es fiel ihm nicht mehr ein. Auch sonst wusste es niemand. Es ist bis heute verloren, und wenn man Wutte fragt, was ihn antreibt, dann erzählt er von diesem Wort.\n\nUnter Sprachwissenschaftlern ist seine Arbeit nicht unumstritten. Er notiere zwar fleißig, so der Vorwurf, halte aber selten fest, wer das Wort wann und in welchem Zusammenhang gebraucht habe; für die Forschung seien viele Karten daher wertlos. Wutte räumt das freimütig ein. Er sei kein Wissenschaftler und habe nie behauptet, einer zu sein. Als die Universität ihm anbot, die Sammlung zu übernehmen und nach ihren Regeln zu ordnen, sagte er dennoch zu, unter der Bedingung, dass seine handschriftlichen Bemerkungen erhalten bleiben.\n\nWer ihn für einen Nostalgiker hält, der über die Jugend schimpft, wird enttäuscht. Dass seine Schüler Ausdrücke aus dem Englischen und dem Türkischen mischen, bereitet ihm Vergnügen. Sprache sei schließlich kein Museum, sondern ein Markt: Was niemand mehr brauche, werde abgeräumt, und das sei in Ordnung. „Ich will die Wörter nicht zurückholen“, sagt er. „Ich will nur, dass jemand weiß, dass es sie gab.“\n\nSeit Kurzem hat er eine neue Beschäftigung. Er bittet seine Schüler, Wörter aufzuschreiben, die nur in ihrer eigenen Familie verwendet werden. Fast jedes Kind bringt welche mit, für die Fernbedienung etwa oder das letzte Stück Kuchen. Auch für sie hat Wutte einen Karton angelegt. Er ist bereits voll.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'Wie verschwinden Wörter laut Text?',
              options: [
                'durch neue Wörterbücher',
                'durch Verbote',
                'unbemerkt',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Was war der Anlass für die Sammlung?',
              options: [
                'ein vergessenes Wort',
                'ein Streit mit dem Großvater',
                'ein Auftrag der Schule',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Was bemängeln Fachleute an der Sammlung?',
              options: [
                'erfundene Wörter',
                'fehlende Angaben zur Herkunft',
                'die geringe Zahl der Wörter',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Wie steht Wutte zum Wandel der Sprache?',
              options: [
                'Er betrachtet ihn als natürlich.',
                'Er bekämpft ihn.',
                'Er bedauert den Einfluss des Englischen.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Was sammelt er neuerdings?',
              options: [
                'Wörter für Lebensmittel',
                'Fehler seiner Schüler',
                'Ausdrücke aus dem Familienleben',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 2',
          instruction: 'اقرأ النصوص والعناوين. أيّ عنوان يناسب كل نص؟',
          texts: [
            ReadingText(
              heading: 'Überschriften',
              body: 'a Schwimmende Gärten als Notlösung\nb Venedig verbietet Kreuzfahrtschiffe\nc Lesen verlängert das Leben, vielleicht\nd Bibliotheken kämpfen ums Überleben\ne Gericht entscheidet zugunsten der Hähne\nf Dorf verklagt Tierschutzverein\ng Schlaflos wegen des Mondes?\nh Raumfahrt: Menschen kehren zum Mond zurück\ni Wenn der Roboter Trost spendet\nj Pflegekräfte streiken gegen Roboter',
            ),
            ReadingText(
              heading: 'Text 1',
              body: 'Weil ein Zugezogener sich um fünf Uhr früh gestört fühlte, musste sich die Justiz mit dem Krähen eines Tieres namens Maurice befassen. Das Urteil fiel eindeutig aus: Wer aufs Land zieht, hat mit dessen Geräuschen zu leben. Inzwischen gibt es sogar ein Gesetz, das typische Laute und Gerüche der Provinz unter Schutz stellt.',
            ),
            ReadingText(
              heading: 'Text 2',
              body: 'Wo früher Reis wuchs, steht das Wasser in Teilen von Bangladesch mittlerweile die Hälfte des Jahres. Die Bauern greifen auf eine alte Technik zurück: Aus Wasserpflanzen flechten sie Matten, auf denen Kürbisse und Bohnen gedeihen. Steigt die Flut, steigt das Beet mit. Reich wird damit niemand, doch die Familien können bleiben.',
            ),
            ReadingText(
              heading: 'Text 3',
              body: 'Er blinzelt, brummt und schmiegt sich an, wenn man ihn streichelt. In einem Grazer Pflegeheim ist ein künstlicher Seehund im Einsatz, der auf Berührung reagiert. Bewohner, die sonst unruhig umhergehen, kommen in seiner Nähe zur Ruhe. Kritiker sprechen von Täuschung; die Leiterin entgegnet, auch ein Teddybär lüge nicht.',
            ),
            ReadingText(
              heading: 'Text 4',
              body: 'Wer mindestens eine halbe Stunde täglich in ein Buch schaut, lebt im Schnitt fast zwei Jahre länger, so das Ergebnis einer Langzeitstudie. Bevor man nun seinen Sportschuh gegen einen Roman tauscht: Ob die Bücher die Ursache sind oder ob gesunde, gebildete Menschen schlicht häufiger lesen, konnten auch die Autoren nicht abschließend klären.',
            ),
            ReadingText(
              heading: 'Text 5',
              body: 'Viele schwören darauf, dass sie in bestimmten Nächten kein Auge zutun. Im Schlaflabor ließ sich tatsächlich messen, dass Versuchspersonen rund um diese Tage etwas später einschliefen, obwohl sie in fensterlosen Räumen lagen. Der Unterschied betrug allerdings nur wenige Minuten, und andere Untersuchungen fanden gar keinen.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l6',
              question: 'Text 1',
              letters: 'abcdefghij',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l7',
              question: 'Text 2',
              letters: 'abcdefghij',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l8',
              question: 'Text 3',
              letters: 'abcdefghij',
              answer: 'i',
            ),
            LetterQuestion(
              id: 'l9',
              question: 'Text 4',
              letters: 'abcdefghij',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l10',
              question: 'Text 5',
              letters: 'abcdefghij',
              answer: 'g',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 3',
          instruction: 'في أيّ فقرة تجد هذه المعلومة؟ يمكن أن يتكرّر الحرف.',
          texts: [
            ReadingText(
              heading: 'Sieben Städte, sieben Ideen',
              body: 'Wie gehen Städte mit der Hitze um? Sieben kurze Berichte.',
            ),
            ReadingText(
              heading: 'a',
              body: 'In Medellín hat man dreißig Straßen dicht bepflanzt und dafür Menschen ohne Arbeit zu Gärtnern ausgebildet. Die Temperatur sank um zwei Grad, und die Beschäftigung blieb.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Los Angeles streicht Straßen weiß an. Tagsüber wird der Asphalt dadurch deutlich kühler, doch die reflektierten Strahlen treffen nun die Fußgänger. Ob man weitermacht, ist offen.',
            ),
            ReadingText(
              heading: 'c',
              body: 'In Wien öffnen an heißen Tagen klimatisierte Räume für alle, die zu Hause keine Abkühlung finden. Das Rote Kreuz verteilt dort Wasser, manche bleiben zum Kartenspielen.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Paris macht aus Schulhöfen grüne Inseln. Am Wochenende stehen sie der Nachbarschaft offen, was anfangs zu Streit über Müll und Lärm führte.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Sevilla gibt Hitzewellen Namen, so wie man es von Stürmen kennt. Eine Umfrage ergab, dass sich mehr Menschen vorsahen, wenn die Hitze „Zoe“ hieß.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Stuttgart achtet seit Jahrzehnten darauf, dass Hügel nicht bebaut werden, damit nachts kühle Luft in den Talkessel strömen kann. Bauherren klagen regelmäßig dagegen.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Singapur schreibt vor, dass jede Grünfläche, die einem Neubau weicht, am Gebäude selbst ersetzt werden muss, etwa auf dem Dach oder an der Fassade.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l11',
              question: 'Eine Maßnahme hatte eine unerwünschte Nebenwirkung für Passanten.',
              letters: 'abcdefg',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'Hier wurde zugleich ein soziales Problem angegangen.',
              letters: 'abcdefg',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l13',
              question: 'Die Stadt setzt auf die Wirkung von Sprache.',
              letters: 'abcdefg',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Was verloren geht, muss an anderer Stelle ausgeglichen werden.',
              letters: 'abcdefg',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Die Stadt schützt natürliche Luftströme.',
              letters: 'abcdefg',
              answer: 'f',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 4',
          instruction: 'اكتب كلمة واحدة في كل فراغ.',
          keepOrder: true,
          texts: [
            ReadingText(
              heading: 'Vom Glück, sich zu verlaufen',
              body: 'Früher gehörte es zum Reisen dazu, nicht [1] wissen, wo man ist. Heute zeigt ein blauer Punkt auf dem Bildschirm jederzeit an, [2] man sich befindet. Das ist praktisch, [3] auch ein wenig schade.\n\nWer sich verläuft, sieht nämlich genauer hin. Man achtet [4] Kirchtürme, Bäckereien und die Richtung, aus [5] der Wind kommt. Forscher haben festgestellt, dass bestimmte Bereiche des Gehirns umso aktiver sind, [6] häufiger man selbst den Weg sucht. Verlässt man sich dagegen ausschließlich [7] das Gerät, werden sie kaum gebraucht.\n\nNatürlich möchte niemand nachts [8] fremde Hilfe in einem Industriegebiet stehen. Aber an einem freien Nachmittag könnte man das Telefon ruhig einmal in [9] Tasche lassen. [10] schlimmsten Fall fragt man jemanden. Meine besten Reisegeschichten beginnen fast alle [11] dem Satz: „Eigentlich wollten wir ganz woanders hin.“\n\nIn Triest etwa suchten wir das Schloss und fanden [12] des Schlosses einen Hof, in dem alte Männer Karten spielten. Sie boten uns Stühle an, [13] ein Wort Deutsch zu sprechen. Das Schloss haben wir nie gesehen, [14] ich bis heute nicht bereue. Vielleicht besteht die Kunst des Reisens darin, sich [15] dem Unerwarteten nicht zu fürchten.',
            ),
          ],
          questions: [
            TextQuestion(
              id: 'l16',
              question: 'dazu, nicht ___ wissen, wo man ist',
              accepted: ['zu'],
            ),
            TextQuestion(
              id: 'l17',
              question: 'zeigt an, ___ man sich befindet',
              accepted: ['wo'],
            ),
            TextQuestion(
              id: 'l18',
              question: 'Das ist praktisch, ___ auch ein wenig schade.',
              accepted: ['aber', 'doch', 'jedoch'],
            ),
            TextQuestion(
              id: 'l19',
              question: 'Man achtet ___ Kirchtürme',
              accepted: ['auf'],
            ),
            TextQuestion(
              id: 'l20',
              question: 'die Richtung, aus ___ der Wind kommt',
              accepted: ['der', 'welcher'],
            ),
            TextQuestion(
              id: 'l21',
              question: 'umso aktiver, ___ häufiger man selbst den Weg sucht',
              accepted: ['je'],
            ),
            TextQuestion(
              id: 'l22',
              question: 'Verlässt man sich ausschließlich ___ das Gerät',
              accepted: ['auf'],
            ),
            TextQuestion(
              id: 'l23',
              question:
                  'nachts ___ fremde Hilfe in einem Industriegebiet stehen',
              accepted: ['ohne'],
            ),
            TextQuestion(
              id: 'l24',
              question:
                  'könnte man das Telefon ruhig einmal in ___ Tasche lassen',
              accepted: ['der'],
            ),
            TextQuestion(
              id: 'l25',
              question: '___ schlimmsten Fall fragt man jemanden.',
              accepted: ['im'],
            ),
            TextQuestion(
              id: 'l26',
              question: 'beginnen fast alle ___ dem Satz',
              accepted: ['mit'],
            ),
            TextQuestion(
              id: 'l27',
              question: 'und fanden ___ des Schlosses einen Hof',
              accepted: ['statt', 'anstatt', 'anstelle'],
            ),
            TextQuestion(
              id: 'l28',
              question:
                  'Sie boten uns Stühle an, ___ ein Wort Deutsch zu sprechen.',
              accepted: ['ohne'],
            ),
            TextQuestion(
              id: 'l29',
              question: 'Das Schloss haben wir nie gesehen, ___ ich bis heute nicht bereue.',
              accepted: ['was'],
            ),
            TextQuestion(
              id: 'l30',
              question: 'sich ___ dem Unerwarteten nicht zu fürchten',
              accepted: ['vor'],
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
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend, hier ist das „Journal am Abend“. Im Studio begrüße ich die Köchin und Autorin Leni Hofstätter, die ein Restaurant ohne Speisekarte führt. Frau Hofstätter, was sagen Sie einem Gast, der fragt, was es gibt?',
                ),
                ListeningLine(
                  'Dass ich es um elf Uhr vormittags selbst noch nicht gewusst habe. Bei mir liefern vier Bauern, und zwar das, was reif ist, nicht das, was ich bestelle.',
                  voice: 1,
                ),
                ListeningLine('Das klingt nach Stress.'),
                ListeningLine(
                  'Am Anfang war es Panik! Mein erster Koch hat nach drei Wochen gekündigt. Heute würde ich es umgekehrt sehen: Eine fixe Karte bedeutet, dass man das ganze Jahr gegen die Natur ankocht.',
                  voice: 1,
                ),
                ListeningLine('Wie kam es zu der Idee?'),
                ListeningLine(
                  'Aus Ärger. Ich habe in einem großen Hotel gearbeitet, und dort landeten jeden Abend vierzig Kilo einwandfreies Essen im Müll. Ich habe das abgewogen, ein Jahr lang, und die Liste dem Direktor vorgelegt.',
                  voice: 1,
                ),
                ListeningLine('Und seine Reaktion?'),
                ListeningLine(
                  'Er hat mich gelobt und nichts geändert. Da wusste ich, dass ich gehen muss.',
                  voice: 1,
                ),
                ListeningLine('Wie viel werfen Sie heute weg?'),
                ListeningLine(
                  'An einem schlechten Tag einen Kübel. Aus Schalen wird Suppe, aus altem Brot werden Knödel, das hat jede Großmutter gewusst. Neu ist daran gar nichts, das ärgert mich manchmal, wenn ich als Pionierin gefeiert werde.',
                  voice: 1,
                ),
                ListeningLine(
                  'Was machen Sie mit Gästen, die etwas nicht vertragen?',
                ),
                ListeningLine(
                  'Die rufen am Vortag an, das klappt gut. Schwieriger sind die, die etwas nicht mögen. Denen sage ich: Probieren Sie, und wenn es nicht schmeckt, zahlen Sie es nicht. In sechs Jahren ist das viermal passiert.',
                  voice: 1,
                ),
                ListeningLine('Können sich das nur Wohlhabende leisten?'),
                ListeningLine(
                  'Der Vorwurf trifft mich, weil etwas Wahres dran ist. Deshalb zahlt man bei uns am Mittwoch, was man kann. Ich hatte befürchtet, dass uns das ruiniert. Tatsächlich nehmen wir mittwochs kaum weniger ein, weil manche freiwillig mehr geben.',
                  voice: 1,
                ),
                ListeningLine('Sie unterrichten auch an Schulen.'),
                ListeningLine(
                  'Einmal pro Woche. Ich bringe den Kindern bei, wie man eine Zwiebel schneidet und wie man erkennt, ob ein Ei noch gut ist. Das Datum auf der Packung ist nämlich nur ein Vorschlag.',
                  voice: 1,
                ),
                ListeningLine('Gibt es Pläne für ein zweites Lokal?'),
                ListeningLine(
                  'Anfragen genug, sogar aus Dubai. Aber mein Konzept besteht darin, dass ich die Bauern beim Vornamen kenne. Das lässt sich nicht vervielfältigen. Lieber zeige ich anderen, wie sie es bei sich machen können.',
                  voice: 1,
                ),
                ListeningLine('Was essen Sie, wenn Sie allein sind?'),
                ListeningLine('Butterbrot. Im Stehen.', voice: 1),
                ListeningLine('Vielen Dank fürs Gespräch.'),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Wovon hängt das tägliche Angebot ab?',
                options: [
                  'von den Wünschen der Gäste',
                  'von der Ernte der Lieferanten',
                  'vom Wetterbericht',
                ],
                answer: 1,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h2',
                  question: 'Wie beurteilt sie eine feste Speisekarte?',
                  options: [
                    'Sie erleichtert die Arbeit.',
                    'Sie ist für Gäste unverzichtbar.',
                    'Sie widerspricht den Jahreszeiten.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h3',
                  question: 'Was hat sie im Hotel gemacht?',
                  options: [
                    'die Speisekarte geändert',
                    'den Abfall dokumentiert',
                    'den Direktor ersetzt',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h4',
                  question: 'Warum verließ sie das Hotel?',
                  options: [
                    'Man zog keine Konsequenzen.',
                    'Sie wurde entlassen.',
                    'Sie verdiente zu wenig.',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h5',
                  question: 'Was stört sie an öffentlichem Lob?',
                  options: [
                    'Es gilt nur ihrem Team.',
                    'Es kommt zu spät.',
                    'Ihre Methoden sind altbekannt.',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h6',
                  question: 'Was müssen Gäste mit Unverträglichkeiten tun?',
                  options: [
                    'sich vorher melden',
                    'eigenes Essen mitbringen',
                    'eine Gebühr zahlen',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h7',
                  question: 'Was geschieht am Mittwoch?',
                  options: [
                    'Es kochen Schulkinder.',
                    'Die Gäste bestimmen den Preis.',
                    'Das Lokal bleibt zu.',
                  ],
                  answer: 1,
                ),
                ChoiceQuestion(
                  id: 'h8',
                  question: 'Was hat sie dabei überrascht?',
                  options: [
                    'dass die Einnahmen stabil bleiben',
                    'dass niemand kommt',
                    'dass alle weniger zahlen',
                  ],
                  answer: 0,
                ),
                ChoiceQuestion(
                  id: 'h9',
                  question: 'Was lernen die Kinder bei ihr?',
                  options: [
                    'das Datum auf der Packung zu beachten',
                    'ein Restaurant zu führen',
                    'den Zustand von Lebensmitteln zu beurteilen',
                  ],
                  answer: 2,
                ),
                ChoiceQuestion(
                  id: 'h10',
                  question: 'Warum eröffnet sie kein zweites Lokal?',
                  options: [
                    'Es gibt kein Interesse.',
                    'Ihr Konzept beruht auf persönlichen Beziehungen.',
                    'Es fehlt ihr an Geld.',
                  ],
                  answer: 1,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 2',
          instruction: 'ستسمع محاضرة. أكمل الملاحظات بكلمة أو كلمتين أو برقم.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sehr geehrte Damen und Herren, willkommen zur Ringvorlesung „Umwelt und Gesellschaft“. Ich spreche heute über Lichtverschmutzung, also über künstliches Licht zur falschen Zeit am falschen Ort. In Europa können rund sechzig Prozent der Menschen von ihrem Wohnort aus die Milchstraße nicht mehr sehen. Das ist nicht nur ein ästhetischer Verlust. Betroffen sind zuerst die Tiere. In Deutschland sterben nach einer Schätzung in einer einzigen Sommernacht mehr als eine Milliarde Insekten an Straßenlampen. Sie umkreisen das Licht, bis sie erschöpft zu Boden fallen, und fehlen dann als Nahrung für Vögel und Fledermäuse. Zugvögel wiederum verlieren über hell erleuchteten Städten die Orientierung. Aber auch Pflanzen reagieren: Bäume, die neben einer Laterne stehen, werfen ihre Blätter bis zu drei Wochen später ab und sind dadurch anfälliger für Frost. Und der Mensch? Unser Körper bildet in der Dunkelheit ein Hormon, das den Schlaf steuert. Bereits schwaches Licht im Zimmer verringert dessen Produktion. Besonders ungünstig wirkt Licht mit einem hohen blauen Anteil. Woher kommt das viele Licht? Man denkt zuerst an die Straßenbeleuchtung. Messungen in Tucson haben jedoch gezeigt, dass sie nur für etwa ein Fünftel verantwortlich ist. Den größeren Teil verursachen Werbung, Parkplätze und beleuchtete Fassaden. Paradoxerweise hat die sparsame Leuchtdiode das Problem verschärft. Weil Licht billiger geworden ist, verwenden wir mehr davon; Ökonomen nennen das den Rückpralleffekt. Die gute Nachricht lautet: Kaum ein Umweltproblem ist so leicht zu lösen. Man braucht nur auf den Schalter zu drücken, und der Schaden hört sofort auf. Vier einfache Regeln genügen. Erstens: nur beleuchten, was nötig ist. Zweitens: die Lampen nach unten richten. Drittens: warmes statt kaltes Licht verwenden. Viertens: Bewegungsmelder einbauen. Der häufigste Einwand betrifft die Sicherheit. Eine britische Untersuchung in zweiundsechzig Gemeinden fand jedoch keinen Zusammenhang zwischen reduzierter Beleuchtung und der Zahl der Verbrechen. Wer sich selbst ein Bild machen möchte, ist herzlich eingeladen: Am kommenden Donnerstag gehen wir gemeinsam auf den Schöckl, um Sterne zu beobachten. Bitte lassen Sie Ihre Taschenlampe zu Hause oder kleben Sie eine rote Folie darüber.',
                ),
              ],
              question: TextQuestion(
                id: 'h11',
                question: 'Milchstraße unsichtbar für rund ___ Prozent der Menschen in Europa',
                accepted: ['60', 'sechzig', '60 %'],
              ),
              more: [
                TextQuestion(
                  id: 'h12',
                  question: 'Besonders viele Opfer unter den Tieren: ___',
                  accepted: ['Insekten', 'die Insekten'],
                ),
                TextQuestion(
                  id: 'h13',
                  question: 'Problem der Zugvögel: Verlust der ___',
                  accepted: ['Orientierung'],
                ),
                TextQuestion(
                  id: 'h14',
                  question: 'Bäume neben Lampen: Blätter fallen bis zu ___ Wochen später',
                  accepted: ['3', 'drei'],
                ),
                TextQuestion(
                  id: 'h15',
                  question: 'Licht in der Nacht stört ein ___, das den Schlaf steuert',
                  accepted: ['Hormon'],
                ),
                TextQuestion(
                  id: 'h16',
                  question:
                      'Anteil der Straßenbeleuchtung (Tucson): etwa ein ___',
                  accepted: ['Fünftel', '20 Prozent'],
                ),
                TextQuestion(
                  id: 'h17',
                  question:
                      'Folge billiger Leuchtdioden: Man verwendet ___ Licht',
                  accepted: ['mehr'],
                ),
                TextQuestion(
                  id: 'h18',
                  question: 'Lampen sollten nach ___ gerichtet sein',
                  accepted: ['unten'],
                ),
                TextQuestion(
                  id: 'h19',
                  question: 'Farbe des Lichts: besser ___',
                  accepted: ['warm', 'warmes Licht', 'warmes'],
                ),
                TextQuestion(
                  id: 'h20',
                  question: 'Termin der Sternbeobachtung: ___',
                  accepted: [
                    'Donnerstag',
                    'am Donnerstag',
                    'kommenden Donnerstag',
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 90),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 1: Formelle Antwort',
          instruction: 'اكتب رسالة رسمية، وتحدّث عن كل النقاط. لا تنسَ المخاطبة والخاتمة المناسبتين.',
          prompt: 'Sie haben sich um ein Stipendium für einen Forschungsaufenthalt in Graz beworben. Die Koordinatorin, Mag. Theresia Pichler, schreibt Ihnen: „Wir freuen uns, Ihnen einen Platz anbieten zu können. Leider beginnt das Programm bereits am 1. September statt im Oktober, und ein Zimmer im Gästehaus ist erst ab Mitte September frei. Bitte teilen Sie uns mit, ob Sie dennoch teilnehmen, und schicken Sie uns den fehlenden Sprachnachweis.“ Antworten Sie (circa 150 Wörter).',
          points: [
            'Dank und Zusage',
            'Schwierigkeit mit dem neuen Termin',
            'Unterkunft bis Mitte September',
            'Sprachnachweis',
          ],
          targetWords: 150,
          model: 'Sehr geehrte Frau Mag. Pichler,\n\nherzlichen Dank für Ihre Nachricht und die Zusage, über die ich mich außerordentlich freue. Selbstverständlich nehme ich den Platz gern an.\n\nDer vorgezogene Beginn stellt mich allerdings vor eine Schwierigkeit: Bis zum 4. September betreue ich an meiner Universität noch Prüfungen, von denen ich nicht freigestellt werden kann. Wäre es möglich, dass ich erst am 6. September anreise und an den ersten Veranstaltungen online teilnehme? Versäumtes würde ich selbstverständlich nachholen.\n\nWas die Unterkunft betrifft, so könnte ich die Zeit bis Mitte September in einer Pension überbrücken. Für einen Hinweis auf ein preiswertes Quartier in der Nähe des Instituts wäre ich Ihnen sehr verbunden. Darf ich davon ausgehen, dass das Zimmer im Gästehaus ab dem 15. September verbindlich für mich reserviert ist?\n\nDen Sprachnachweis finden Sie im Anhang. Das Original reiche ich nach, sobald ich es erhalten habe, voraussichtlich in der kommenden Woche.\n\nIch bedanke mich für Ihre Mühe und verbleibe\n\nmit freundlichen Grüßen\nDr. Asma Khelifi',
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2: Argumentativer Text',
          instruction: 'اختر موضوعاً واحداً، واكتب نصّاً حجاجياً: مقدّمة، وحجج مع أمثلة، وخاتمة.',
          prompt: 'Wählen Sie eines der drei Themen (mindestens 250 Wörter).\n\nThema 1: „Schulkinder sollten ihre Lehrer benoten dürfen.“\n\nThema 2: „Städte sollten für Autos eine Eintrittsgebühr verlangen.“\n\nThema 3: „Wer nicht wählen geht, darf sich nicht beschweren.“',
          points: [
            'Einleitung ins Thema',
            'Argumente und Gegenargumente',
            'Beispiele',
            'Persönliches Fazit',
          ],
          targetWords: 250,
          model: 'Thema 1\n\nSchülerinnen und Schüler werden vom ersten Schultag an beurteilt. Ihre Lehrkräfte hingegen erfahren oft jahrzehntelang nicht, wie ihr Unterricht ankommt. Sollte man den Spieß umdrehen und Kinder ihre Lehrer benoten lassen?\n\nDafür spricht, dass niemand so viele Stunden im Klassenzimmer verbringt wie die Kinder selbst. Sie merken sehr genau, ob jemand verständlich erklärt, gerecht ist oder die Hälfte der Klasse längst verloren hat. Eine Bekannte von mir, die in Linz Biologie unterrichtet, lässt jedes Semester einen anonymen Fragebogen ausfüllen. Erst dadurch erfuhr sie, dass ihre Tafelschrift ab der dritten Reihe unlesbar war. So banal die Erkenntnis klingt, sie hat ihren Unterricht verbessert.\n\nGegner befürchten, dass beliebte Lehrer belohnt und strenge bestraft würden. Dieser Einwand ist nicht von der Hand zu weisen. Eine Vierzehnjährige, die gerade eine schlechte Note bekommen hat, wird kaum ein ausgewogenes Urteil fällen. Schlimmer noch: Würden die Bewertungen veröffentlicht, wie es auf manchen Internetseiten geschieht, könnten sie Menschen bloßstellen, ohne dass diese sich wehren können.\n\nDaraus folgt für mich jedoch nicht, dass man auf Rückmeldungen verzichten sollte, sondern dass Noten das falsche Mittel sind. Eine Ziffer sagt weder Kindern noch Erwachsenen, was sie besser machen können. Sinnvoller wären konkrete Fragen: „Traust du dich nachzufragen?“, „Weißt du, wofür du etwas lernst?“ Die Antworten sollten zunächst nur die Lehrkraft selbst erhalten und anschließend mit der Klasse besprechen.\n\nMein Fazit lautet daher: Kinder sollen urteilen dürfen, aber nicht richten. Eine Schule, in der Kritik in beide Richtungen möglich ist, lehrt nebenbei etwas, das in keinem Lehrplan steht, nämlich wie man respektvoll sagt, was einen stört.',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Aufgabe 1: Telefongespräch',
          instruction: 'مكالمة هاتفية: اشرح المشكلة، واعتذر، واتّفق على حلّ.',
          prompt: 'Sie hatten zugesagt, am Samstag bei einer Veranstaltung des Kulturvereins zu dolmetschen. Nun können Sie nicht. Rufen Sie die Organisatorin, Frau Zeller, an.',
          points: [
            'Sagen Sie, worum es geht.',
            'Entschuldigen und erklären Sie sich.',
            'Reagieren Sie auf die Einwände.',
            'Einigen Sie sich auf eine Lösung.',
          ],
          phrases: [
            'Ich rufe Sie wegen … an.',
            'Es ist mir äußerst unangenehm, aber …',
            'Wäre Ihnen damit geholfen, wenn …?',
          ],
          model: [
            ListeningLine(
              'Guten Tag, Frau Zeller, hier spricht Asma Khelifi. Ich rufe Sie wegen der Veranstaltung am Samstag an.',
            ),
            ListeningLine(
              'Ah, Frau Khelifi! Wir freuen uns schon auf Sie.',
              voice: 1,
            ),
            ListeningLine(
              'Es ist mir äußerst unangenehm, aber ich muss Ihnen absagen. Meine Tochter wird am Freitag operiert, das hat sich gestern kurzfristig ergeben.',
            ),
            ListeningLine(
              'Oh, das tut mir leid. Hoffentlich nichts Schlimmes! Nur stehen wir jetzt ohne Dolmetscherin da, und die Einladungen sind verschickt.',
              voice: 1,
            ),
            ListeningLine(
              'Das verstehe ich vollkommen, deshalb habe ich mich schon umgehört. Ein Kollege, Herr Mansouri, hätte am Samstag Zeit. Er arbeitet regelmäßig für das Gericht.',
            ),
            ListeningLine('Kennt er sich denn mit Literatur aus?', voice: 1),
            ListeningLine(
              'Er hat selbst Gedichte übersetzt. Wäre Ihnen damit geholfen, wenn ich ihm heute noch meine Unterlagen schicke und er Sie um vier Uhr anruft?',
            ),
            ListeningLine(
              'Das wäre eine große Erleichterung. Bliebe das Honorar gleich?',
              voice: 1,
            ),
            ListeningLine(
              'Ja, das habe ich mit ihm geklärt. Ich fasse zusammen: Herr Mansouri übernimmt, er meldet sich um vier, und meine Notizen hat er bis dahin.',
            ),
            ListeningLine('Wunderbar. Alles Gute für Ihre Tochter!', voice: 1),
            ListeningLine(
              'Vielen Dank für Ihr Verständnis, Frau Zeller. Auf Wiederhören.',
            ),
          ],
          checklist: [
            'قدّمتُ نفسي وذكرتُ سبب الاتصال.',
            'اعتذرتُ وشرحتُ السبب.',
            'اقترحتُ حلّاً بديلاً.',
            'كرّرتُ الاتّفاق في النهاية.',
          ],
          answerTime: Duration(seconds: 210),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Aufgabe 2: Ein Bild auswählen',
          instruction: 'اختر مع شريكك صورة واحدة، وبرّر اختيارك.',
          prompt: 'Für ein Plakat zum Thema „Gemeinsam lernen“ stehen drei Bilder zur Wahl. Bild 1: Eine Großmutter erklärt einem Buben das Stricken. Bild 2: Studierende sitzen mit Laptops in einem Hörsaal. Bild 3: Zwei Männer verschiedener Herkunft reparieren gemeinsam ein Fahrrad.',
          points: [
            'Vergleichen Sie die Bilder.',
            'Begründen Sie Ihre Wahl.',
            'Gehen Sie auf Gegenargumente ein.',
            'Entscheiden Sie sich gemeinsam.',
          ],
          phrases: [
            'Verglichen mit Bild … wirkt …',
            'Dagegen ließe sich einwenden, dass …',
            'Dann plädiere ich für …',
          ],
          model: [
            ListeningLine(
              'Ich würde das zweite Bild gleich ausschließen. Verglichen mit den anderen wirkt es austauschbar, und die Studierenden schauen alle auf ihren Bildschirm. Gemeinsam ist daran wenig.',
            ),
            ListeningLine(
              'Da stimme ich Ihnen zu. Mir gefällt das erste am besten. Es dreht das Klischee um: ein Bub, der strickt!',
              voice: 1,
            ),
            ListeningLine(
              'Das stimmt, es ist originell. Dagegen ließe sich einwenden, dass nur eine Person lernt und die andere lehrt. Auf dem dritten Bild sieht man nicht, wer wem etwas zeigt.',
            ),
            ListeningLine(
              'Ein interessanter Gedanke. Aber besteht nicht die Gefahr, dass es belehrend wirkt, nach dem Motto „Seht her, Integration“?',
              voice: 1,
            ),
            ListeningLine(
              'Das hängt vom Text ab. Wenn darunter nur „Gemeinsam lernen“ steht, darf sich jeder seinen Teil denken. Außerdem spricht ein Fahrrad auch Leute an, die mit Schule schlechte Erfahrungen gemacht haben.',
            ),
            ListeningLine(
              'Dieses Argument überzeugt mich. Könnten wir das erste Bild für die Einladungskarte verwenden?',
              voice: 1,
            ),
            ListeningLine(
              'Gute Idee, dann geht es nicht verloren. Also plädiere ich für Bild drei auf dem Plakat und Bild eins auf der Karte.',
            ),
            ListeningLine('Einverstanden.', voice: 1),
          ],
          checklist: [
            'قارنتُ بين صورتين على الأقلّ.',
            'برّرتُ اختياري بالهدف والجمهور.',
            'رددتُ على اعتراض، ثم اتّفقنا.',
          ],
          answerTime: Duration(seconds: 180),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Aufgabe 3: Kurzpräsentation',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Halten Sie eine kurze Präsentation zum Thema „Braucht man heute noch Bargeld?“.',
          points: [
            'Einstieg',
            'Argumente für und gegen Bargeld',
            'Situation in einem Land, das Sie kennen',
            'Eigene Meinung',
          ],
          phrases: [
            'Lassen Sie mich mit einer Beobachtung beginnen: …',
            'Ein Aspekt, der oft übersehen wird, ist …',
            'Ich komme zu dem Ergebnis, dass …',
          ],
          model: [
            ListeningLine(
              'Meine Damen und Herren, lassen Sie mich mit einer Beobachtung beginnen: Als neulich in einem Grazer Supermarkt für eine Stunde der Strom ausfiel, konnten genau drei Kunden bezahlen, nämlich die mit Münzen in der Tasche. Braucht man heute noch Bargeld? Dagegen spricht, dass es unpraktisch ist, Kosten verursacht und Steuerbetrug erleichtert. Wer mit der Karte zahlt, ist schneller und muss nichts zählen. Ein Aspekt, der oft übersehen wird, ist die Freiheit, die im Bargeld steckt. Niemand erfährt, welches Buch ich kaufe oder wem ich etwas spende. Hinzu kommt, dass nicht alle Menschen ein Konto haben. In Tunesien, wo ich aufgewachsen bin, wird auf dem Markt fast ausschließlich bar bezahlt. Viele Kleinhändler könnten sich die Gebühren für Kartenzahlungen gar nicht leisten. In Schweden dagegen sieht man in Cafés Schilder mit der Aufschrift „Kein Bargeld“, und ältere Menschen protestieren dagegen, weil sie sich ausgeschlossen fühlen. Ich komme zu dem Ergebnis, dass beides nebeneinander bestehen sollte. Ich selbst zahle meistens mit dem Telefon. Trotzdem habe ich immer einen Zwanzig-Euro-Schein im Mantel, für den Stromausfall und für den Straßenmusiker. Vielen Dank für Ihre Aufmerksamkeit.',
            ),
          ],
          checklist: [
            'بدأتُ بالموضوع وهيكل العرض، وختمتُ بشكر.',
            'تحدّثتُ عن كل النقاط بالترتيب.',
            'ذكرتُ إيجابيات وسلبيات.',
            'قلتُ رأيي بوضوح.',
            'استعملتُ روابط مثل [[außerdem]] و[[deshalb]] و[[obwohl]].',
          ],
          answerTime: Duration(seconds: 210),
        ),
      ],
    ),
  ],
);

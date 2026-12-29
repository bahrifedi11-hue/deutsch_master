import '../../models/exam.dart';

/// «امتحان تدريبي على شكل telc B2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const telcB2Exam01 = PracticeExam(
  id: 'telc-b2-01',
  format: ExamFormat.telc,
  levelCode: 'B2',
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
              body: 'a Lärm macht Vögel stumm\nb Weniger Licht, mehr Sterne\nc Großstadtvögel singen anders\nd Neue Straßenlampen zu teuer\ne Studie: Lob schadet Kindern\nf Richtig loben will gelernt sein\ng Handwerk sucht dringend Nachwuchs\nh Akademiker entdecken das Handwerk\ni Pakete per Lastenrad\nj Mehr Unfälle durch Lieferdienste',
            ),
            ReadingText(
              heading: 'Text 1',
              body: 'In lauten Stadtvierteln beginnen Amseln bis zu fünf Stunden früher mit ihrem Gesang als im Wald. Zudem singen sie höher, damit sie den tiefen Verkehrslärm übertönen. Forscher vermuten, dass sich die Unterschiede inzwischen sogar vererben und so auf Dauer zwei getrennte Gruppen entstehen könnten.',
            ),
            ReadingText(
              heading: 'Text 2',
              body: 'Die Gemeinde Hochmoos schaltet ihre Laternen um 23 Uhr ab. Anfangs gab es Proteste, viele Bewohner fürchteten Einbrecher. Die Zahl der Straftaten ist jedoch nicht gestiegen. Gestiegen ist dagegen die Zahl der Besucher: Mit Fernrohren und Decken reisen sie an, um die Milchstraße zu sehen.',
            ),
            ReadingText(
              heading: 'Text 3',
              body: '„Du bist so klug!“ ist gut gemeint, setzt aber manche Kinder unter Druck: Sie meiden schwierige Aufgaben, um das Bild nicht zu gefährden. Psychologen raten, lieber die Anstrengung hervorzuheben: „Du hast nicht aufgegeben.“ Kinder, die so angesprochen werden, trauen sich mehr zu.',
            ),
            ReadingText(
              heading: 'Text 4',
              body: 'Bachelor in Philosophie, Meister im Tischlern: Was früher Kopfschütteln auslöste, wird häufiger. Fast jeder zehnte neue Lehrling hat bereits studiert. Als Gründe nennen die meisten den Wunsch, abends ein Ergebnis zu sehen, und nicht, wie man vermuten könnte, bessere Verdienstmöglichkeiten.',
            ),
            ReadingText(
              heading: 'Text 5',
              body: 'Ein Lieferwagen, der in zweiter Reihe parkt, ist für Radfahrer gefährlich und für alle ärgerlich. In der Innenstadt von Tannberg übernehmen nun Elektroräder mit großen Kisten die letzten Kilometer. Der Anbieter ist zufrieden: Weil die Suche nach Parkplätzen entfällt, schaffen die Fahrer mehr Sendungen pro Stunde.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Text 1',
              letters: 'abcdefghij',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Text 2',
              letters: 'abcdefghij',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Text 3',
              letters: 'abcdefghij',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Text 4',
              letters: 'abcdefghij',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Text 5',
              letters: 'abcdefghij',
              answer: 'i',
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Die Frau, die Gerüche sammelt',
              body: 'In Regalen, die bis zur Decke reichen, stehen tausende kleine Flaschen, alle beschriftet: „Schwimmbad, 1987“, „frisch gemähte Wiese“, „Bahnhof im Winter“. Die Chemikerin Livia Sandoz sammelt Gerüche. Angefangen hat es mit einem Verlust: Nach einer Grippe konnte sie ein halbes Jahr lang nichts riechen. „Erst da habe ich begriffen, dass ich nicht nur den Duft von Kaffee verloren hatte, sondern den Zugang zu meinen Erinnerungen“, sagt sie.\n\nWissenschaftlich ist das leicht zu erklären. Geruchsreize gelangen, anders als Bilder oder Töne, fast ohne Umweg in jene Regionen des Gehirns, die für Gefühle zuständig sind. Darum kann ein Hauch von Bohnerwachs einen Menschen schlagartig in das Treppenhaus der Großeltern versetzen.\n\nDieses Wissen nutzt Sandoz inzwischen für andere. Zweimal im Monat besucht sie mit ihren Flaschen Pflegeheime. Menschen mit Demenz, die kaum noch sprechen, beginnen beim Geruch von Heu oder Schultafel plötzlich zu erzählen. Heilen lasse sich die Krankheit damit nicht, betont sie, und sie ärgert sich über Zeitungen, die genau das behauptet haben. Doch für die Angehörigen seien diese Minuten von unschätzbarem Wert.\n\nSchwierig ist es, vergängliche Gerüche zu bewahren. Den Duft einer Telefonzelle etwa musste sie aus vierzehn Stoffen nachbauen, nachdem die letzte in ihrer Stadt abgebaut worden war. Museen haben Interesse an der Sammlung gezeigt, verkaufen möchte Sandoz sie aber nicht. Sie sucht vielmehr jemanden, der ihre Arbeit eines Tages fortführt. Einen Geruch hat sie übrigens nie zufriedenstellend hinbekommen: den von Regen auf heißem Asphalt.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Was war der Auslöser für die Sammlung?',
              options: [
                'eine Erkrankung',
                'eine Kindheitserinnerung',
                'ein Auftrag',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Was ist das Besondere an Gerüchen?',
              options: [
                'Sie bleiben länger im Gedächtnis als Zahlen.',
                'Sie werden bewusster wahrgenommen als Töne.',
                'Sie wirken besonders direkt auf Gefühle.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Was sagt Sandoz über ihre Besuche in Pflegeheimen?',
              options: [
                'Sie verlangsamen die Krankheit.',
                'Sie ermöglichen kostbare Momente.',
                'Sie werden von Zeitungen kritisiert.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Warum musste sie den Geruch der Telefonzelle künstlich herstellen?',
              options: [
                'Das Original gab es nicht mehr.',
                'Ein Museum hatte ihn bestellt.',
                'Das Original war zu schwach.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Was wünscht sich Sandoz?',
              options: [
                'ein eigenes Museum',
                'einen Käufer für die Sammlung',
                'eine Person, die ihr Werk weiterführt',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر X.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Rechtsberatung für Mieter: Ärger mit dem Vermieter? Erstgespräch 25 €, dienstags ohne Termin.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Fernstudium Umwelttechnik: berufsbegleitend, Abschluss nach sechs Semestern.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Stadtarchiv: Familienforschung leicht gemacht. Wir helfen beim Lesen alter Handschriften.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Gründerzentrum: günstige Büros und Beratung für junge Unternehmen, erste drei Monate frei.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Chor sucht Männerstimmen, Notenkenntnisse nicht erforderlich, zwei Auftritte pro Jahr.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Bildungsurlaub: Fünf Tage Rhetorik, von Arbeitgebern anerkannt, mit Zertifikat.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Haustausch weltweit: Ihre Wohnung gegen ein Haus in Kanada, sicher und geprüft.',
            ),
            ReadingText(
              heading: 'h',
              body: 'Notfallmappe: Wir erklären Vollmacht und Patientenverfügung, Vortrag im Rathaus, Eintritt frei.',
            ),
            ReadingText(
              heading: 'i',
              body: 'Alte Computer? Wir löschen Ihre Daten sicher und geben die Geräte an Schulen weiter.',
            ),
            ReadingText(
              heading: 'j',
              body: 'Ghostwriter gesucht: Erfolgreicher Sportler möchte seine Lebensgeschichte veröffentlichen.',
            ),
            ReadingText(
              heading: 'k',
              body: 'Dolmetscherin für Gebärdensprache, für Behörden, Arztbesuche und Feste.',
            ),
            ReadingText(
              heading: 'l',
              body: 'Solidarische Landwirtschaft: Sie zahlen monatlich, wir liefern Gemüse und laden zum Mithelfen ein.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l11',
              question: 'Beim Aufräumen haben Sie Briefe Ihrer Urgroßeltern gefunden, die Sie nicht entziffern können.',
              letters: 'abcdefghijklx',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l12',
              question: 'Ihre Heizung ist seit Wochen defekt, und die Hausverwaltung reagiert nicht.',
              letters: 'abcdefghijklx',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l13',
              question: 'Sie wollen im Sommer günstig ins Ausland und haben eine schöne Wohnung.',
              letters: 'abcdefghijklx',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l14',
              question:
                  'Zur Hochzeit Ihrer Tochter kommt eine gehörlose Freundin.',
              letters: 'abcdefghijklx',
              answer: 'k',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Sie möchten sich neben der Arbeit für einen Beruf im Umweltbereich qualifizieren.',
              letters: 'abcdefghijklx',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l16',
              question: 'Sie schreiben gut und suchen einen Auftrag für ein ganzes Buch.',
              letters: 'abcdefghijklx',
              answer: 'j',
            ),
            LetterQuestion(
              id: 'l17',
              question: 'Sie haben eine Geschäftsidee, aber noch keine Räume.',
              letters: 'abcdefghijklx',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Sie möchten Ihren alten Laptop für einen guten Preis verkaufen.',
              letters: 'abcdefghijklx',
              answer: 'x',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Bei Präsentationen im Büro sind Sie unsicher; Ihr Chef würde Sie für einen Kurs freistellen.',
              letters: 'abcdefghijklx',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l20',
              question: 'Ihr Vater möchte festlegen, wer für ihn entscheidet, falls er schwer erkrankt.',
              letters: 'abcdefghijklx',
              answer: 'h',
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
              heading: 'Schreiben an die Hausverwaltung',
              body: 'Sehr geehrte Frau Paulsen,\n\nich wende mich an Sie, [1] unsere Beschwerde vom 3. Mai bislang unbeantwortet geblieben ist. Seit nunmehr sechs Wochen wird im Haus gebaut, [2] dass wir vorher darüber informiert worden wären.\n\n[3] Baulärm lässt sich natürlich nicht vermeiden. Dass die Arbeiten aber regelmäßig vor sechs Uhr beginnen, widerspricht der Hausordnung, [4] Sie selbst verschickt haben. Mehrere Bewohner leiden [5] Schlafmangel, darunter eine Krankenschwester, die nachts arbeitet.\n\nWir bitten Sie [6], mit der Baufirma verbindliche Zeiten zu vereinbaren. Außerdem [7] der Aufzug dringend repariert werden, denn einige Mieter sind darauf [8].\n\nSollte sich bis zum Monatsende nichts ändern, sehen wir uns [9], die Miete zu mindern. Selbstverständlich sind wir jederzeit [10] einem Gespräch bereit.\n\nMit freundlichen Grüßen\nAnnette Vogler',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'g1',
              question: 'ich wende mich an Sie, ___ unsere Beschwerde unbeantwortet geblieben ist',
              options: ['denn', 'weil', 'deshalb'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              question: 'wird gebaut, ___ dass wir informiert worden wären',
              options: ['außer', 'statt', 'ohne'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              question: '___ Baulärm lässt sich nicht vermeiden.',
              options: ['Gewisser', 'Gewissen', 'Gewisse'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              question: 'der Hausordnung, ___ Sie selbst verschickt haben',
              options: ['der', 'die', 'deren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              question: 'Mehrere Bewohner leiden ___ Schlafmangel',
              options: ['über', 'bei', 'unter'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              question:
                  'Wir bitten Sie ___, verbindliche Zeiten zu vereinbaren',
              options: ['darauf', 'darum', 'dafür'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              question: 'Außerdem ___ der Aufzug repariert werden',
              options: ['müsste', 'hätte', 'wäre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              question: 'einige Mieter sind darauf ___',
              options: ['abhängig', 'angewiesen', 'gezwungen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              question: 'sehen wir uns ___, die Miete zu mindern',
              options: ['geraten', 'gebeten', 'gezwungen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              question: 'wir sind jederzeit ___ einem Gespräch bereit',
              options: ['zu', 'für', 'an'],
              answer: 0,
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
              body: 'a ALLERDINGS\nb ALS\nc ANSTATT\nd DADURCH\ne DESSEN\nf EHE\ng GEGENÜBER\nh INDEM\ni INFOLGE\nj JE\nk OBWOHL\nl SICH\nm SOWOHL\nn UMSO\no WEDER',
            ),
            ReadingText(
              heading: 'Warum wir gähnen',
              body: 'Jeder tut es, manchmal zwanzigmal am Tag, und doch weiß [1] die Medizin noch die Biologie genau, wozu es dient. Lange glaubte man, der Körper hole [2] beim Gähnen zusätzlichen Sauerstoff. Experimente haben das [3] widerlegt.\n\nEine neuere Theorie besagt, dass das Gehirn [4] gekühlt wird: Die eingeatmete Luft senkt die Temperatur des Blutes. Dafür spricht, dass Menschen im Winter häufiger gähnen [5] im Hochsommer.\n\nAnsteckend ist Gähnen übrigens auch. [6] näher uns ein Mensch steht, [7] eher gähnen wir mit. Selbst Hunde reagieren [8] ihren Besitzern auf diese Weise, [9] sie Fremde kaum beachten. Wer das Gähnen in einer Besprechung unterdrücken möchte, dem hilft es, [10] er durch die Nase atmet oder etwas Kaltes trinkt.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'g11',
              question: 'weiß ___ die Medizin noch die Biologie genau',
              letters: 'abcdefghijklmno',
              answer: 'o',
            ),
            LetterQuestion(
              id: 'g12',
              question:
                  'der Körper hole ___ beim Gähnen zusätzlichen Sauerstoff',
              letters: 'abcdefghijklmno',
              answer: 'l',
            ),
            LetterQuestion(
              id: 'g13',
              question: 'Experimente haben das ___ widerlegt.',
              letters: 'abcdefghijklmno',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'g14',
              question: 'dass das Gehirn ___ gekühlt wird',
              letters: 'abcdefghijklmno',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'g15',
              question: 'im Winter häufiger ___ im Hochsommer',
              letters: 'abcdefghijklmno',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'g16',
              question: '___ näher uns ein Mensch steht',
              letters: 'abcdefghijklmno',
              answer: 'j',
            ),
            LetterQuestion(
              id: 'g17',
              question: '___ eher gähnen wir mit',
              letters: 'abcdefghijklmno',
              answer: 'n',
            ),
            LetterQuestion(
              id: 'g18',
              question: 'Hunde reagieren ___ ihren Besitzern auf diese Weise',
              letters: 'abcdefghijklmno',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'g19',
              question: '___ sie Fremde kaum beachten',
              letters: 'abcdefghijklmno',
              answer: 'k',
            ),
            LetterQuestion(
              id: 'g20',
              question: 'dem hilft es, ___ er durch die Nase atmet',
              letters: 'abcdefghijklmno',
              answer: 'h',
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen, die Nachrichten. Die Gewerkschaft und die Bahn haben sich in der Nacht geeinigt. Der für Donnerstag angekündigte Streik findet nicht statt. Die Löhne steigen in zwei Stufen um insgesamt sechs Prozent.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Am Donnerstag wird bei der Bahn gestreikt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Prozess um den Diebstahl im Stadtmuseum hat der Angeklagte überraschend gestanden. Zwei der drei Gemälde konnten inzwischen in einer Garage sichergestellt werden. Vom dritten fehlt weiterhin jede Spur.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h2',
                statement:
                    'Eines der gestohlenen Bilder ist noch verschwunden.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Forschende der Universität Halden haben einen Klebstoff entwickelt, der sich mit warmem Wasser wieder lösen lässt. Dadurch könnten Geräte künftig leichter repariert werden. Bis zur Serienproduktion werde es aber mindestens drei Jahre dauern.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h3',
                statement: 'Den neuen Klebstoff kann man bereits kaufen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach den schweren Regenfällen ist die Lage an der Ruhla weiter angespannt. Zwar sinkt der Wasserstand langsam, die Bewohner der Altstadt dürfen jedoch frühestens morgen in ihre Häuser zurückkehren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h4',
                statement: 'Die Menschen in der Altstadt können heute noch nicht nach Hause.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zum Sport: Die Schwimmerin Karla Heinen beendet ihre Laufbahn. Als Grund nannte die Olympiasiegerin nicht ihre Verletzung, sondern den Wunsch, sich ihrem Medizinstudium zu widmen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Karla Heinen hört wegen einer Verletzung auf.',
                answer: false,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'In unserer Reihe „Ungewöhnliche Berufe“ begrüße ich heute Thilo Wegner. Er ist Baumpfleger und arbeitet in bis zu vierzig Metern Höhe. Herr Wegner, haben Sie nie Angst?',
                ),
                ListeningLine(
                  'Doch, und das ist gut so. Wer keine Angst mehr hat, wird leichtsinnig.',
                  voice: 1,
                ),
                ListeningLine('Wie wird man Baumpfleger?'),
                ListeningLine(
                  'Ich war Zimmermann und bin in meiner Freizeit geklettert. Ein Freund hat mich gefragt, ob ich aushelfen könnte. Danach habe ich eine Fortbildung gemacht, denn eine klassische Ausbildung gibt es dafür nicht.',
                  voice: 1,
                ),
                ListeningLine('Was machen Sie genau?'),
                ListeningLine(
                  'Die meisten denken, wir fällen Bäume. In Wirklichkeit wollen wir sie erhalten. Wir entfernen kranke Äste und prüfen, ob der Baum noch stabil steht.',
                  voice: 1,
                ),
                ListeningLine('Und wenn er nicht mehr stabil ist?'),
                ListeningLine(
                  'Dann muss er leider weg. Das führt oft zu Streit mit Anwohnern. Einmal hat sich eine Dame an eine Linde gekettet.',
                  voice: 1,
                ),
                ListeningLine('Wie ging das aus?'),
                ListeningLine(
                  'Ich habe ihr gezeigt, dass der Stamm innen hohl war. Da hat sie eingesehen, dass es nicht anders geht. Heute schickt sie mir jedes Jahr eine Weihnachtskarte.',
                  voice: 1,
                ),
                ListeningLine(
                  'Hat sich Ihre Arbeit durch das Klima verändert?',
                ),
                ListeningLine(
                  'Enorm. Früher waren die Sommer ruhig. Jetzt vertrocknen selbst alte Buchen, und nach Stürmen klingelt das Telefon ununterbrochen.',
                  voice: 1,
                ),
                ListeningLine('Welche Bäume würden Sie heute pflanzen?'),
                ListeningLine(
                  'Eine Mischung. Setzt man nur auf eine Art und kommt ein Schädling, verliert man alles.',
                  voice: 1,
                ),
                ListeningLine('Können Sie das bis zur Rente machen?'),
                ListeningLine(
                  'Körperlich wohl kaum. Ich bin zweiundfünfzig und spüre die Knie. Deshalb schreibe ich inzwischen häufiger Gutachten am Schreibtisch, auch wenn ich lieber draußen bin.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                statement: 'Herr Wegner hat bei der Arbeit überhaupt keine Angst mehr.',
                answer: false,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h7',
                  statement: 'Er hat eine dreijährige Ausbildung zum Baumpfleger gemacht.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h8',
                  statement: 'Er war früher in einem anderen Handwerk tätig.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h9',
                  statement:
                      'Seine Hauptaufgabe besteht darin, Bäume zu fällen.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h10',
                  statement: 'Manchmal gibt es Konflikte mit Menschen, die Bäume schützen wollen.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h11',
                  statement: 'Die Dame an der Linde ließ sich überzeugen.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h12',
                  statement:
                      'In den Sommern hat er heute weniger zu tun als früher.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h13',
                  statement:
                      'Er empfiehlt, verschiedene Baumarten zu pflanzen.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h14',
                  statement: 'Er spürt die körperliche Belastung.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h15',
                  statement: 'Die Arbeit am Schreibtisch gefällt ihm besser.',
                  answer: false,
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
                  'Verehrte Fahrgäste, unsere Weiterfahrt verzögert sich um etwa zwanzig Minuten, weil wir einen verspäteten Zug abwarten. Anschlüsse in Mannheim werden erreicht, mit Ausnahme des Zuges nach Saarbrücken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                statement:
                    'Wer nach Saarbrücken will, verpasst seinen Anschluss.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie haben die Hotline der Stadtwerke gewählt. Ihren Zählerstand können Sie uns bequem über unsere Internetseite mitteilen. Fragen zu Ihrer Rechnung beantworten wir werktags zwischen acht und sechzehn Uhr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                statement:
                    'Fragen zur Rechnung kann man auch am Sonntag stellen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Wetterdienst warnt vor Glätte. Vor allem auf Brücken kann es am frühen Morgen gefährlich werden. Im Laufe des Vormittags steigen die Temperaturen aber deutlich über null.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                statement: 'Ab mittags besteht kaum noch Glättegefahr.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Frau Issa, hier Kling von der Druckerei. Ihre Broschüren sind fertig, allerdings ist uns auf Seite vier ein Fehler aufgefallen, der schon in Ihrer Datei war. Sollen wir trotzdem ausliefern oder neu drucken? Bitte rufen Sie bis elf zurück.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                statement:
                    'Die Druckerei hat beim Drucken einen Fehler gemacht.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Theaterfreunde, da die Vorstellung am Samstag ausverkauft ist, geben wir am Sonntag um elf Uhr eine Zusatzvorstellung. Karten dafür erhalten Sie ausschließlich an der Tageskasse, also nicht im Internet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                statement: 'Die Karten für Sonntag muss man vor Ort kaufen.',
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
          instruction: 'اختر موضوعاً واحداً فقط، واكتب عن كل نقاطه.',
          prompt: 'Wählen Sie A oder B und schreiben Sie einen Brief (mindestens 150 Wörter).\n\nA: Sie haben zwei Wochen in der Sprachschule „Lingua Viva“ verbracht. Die Werbung hatte kleine Gruppen, moderne Räume und ein Freizeitprogramm versprochen. Die Wirklichkeit sah anders aus. Schreiben Sie eine Beschwerde.\n\nB: Sie haben in der Zeitung gelesen, dass ein Reiseveranstalter Reiseleiterinnen und Reiseleiter sucht. Schreiben Sie und bitten Sie um Informationen.',
          points: [
            'Grund für Ihr Schreiben',
            'Ihre Erfahrungen (A) oder Ihre Kenntnisse (B)',
            'Was Sie erwarten oder wissen möchten',
            'Bitte um Antwort',
          ],
          targetWords: 150,
          model: 'Beschwerde über den Intensivkurs vom 1. bis 14. Juli\n\nSehr geehrte Damen und Herren,\n\nvom 1. bis 14. Juli habe ich an Ihrem Intensivkurs teilgenommen. Leider muss ich Ihnen mitteilen, dass ich mit Ihren Leistungen sehr unzufrieden bin.\n\nIn Ihrer Broschüre werben Sie mit Gruppen von höchstens acht Personen. Tatsächlich waren wir siebzehn, sodass jeder von uns kaum zu Wort kam. Der Unterricht fand außerdem in einem Kellerraum ohne Fenster statt, obwohl moderne Räume versprochen waren. Als besonders ärgerlich empfand ich, dass das gesamte Freizeitprogramm ohne Erklärung ausfiel. Loben möchte ich dagegen unsere Lehrerin, Frau Costa, die sich trotz der Umstände große Mühe gegeben hat.\n\nDa wesentliche Teile des Angebots nicht erbracht wurden, erwarte ich, dass Sie mir die Hälfte der Kursgebühr, also 340 Euro, zurückerstatten. Die Rechnung und einige Fotos des Raumes lege ich bei.\n\nBitte antworten Sie mir bis spätestens 15. August. Andernfalls werde ich mich an die Verbraucherzentrale wenden.\n\nMit freundlichen Grüßen\nAmira Lahmar',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Über Erfahrungen sprechen',
          instruction: 'قدّم عرضاً قصيراً، وتحدّث عن كل النقاط بالترتيب.',
          prompt: 'Sprechen Sie etwa anderthalb Minuten über ein Buch oder einen Film, der Sie beeindruckt hat.',
          points: [
            'Worum geht es?',
            'Warum haben Sie ihn oder es gewählt?',
            'Was hat Ihnen nicht gefallen?',
            'Wem würden Sie ihn oder es empfehlen?',
          ],
          phrases: [
            'Die Handlung spielt in …',
            'Besonders beeindruckt hat mich, wie …',
            'Empfehlen würde ich … allen, die …',
          ],
          model: [
            ListeningLine(
              'Ich möchte Ihnen einen Dokumentarfilm vorstellen, den ich vor Kurzem gesehen habe. Er handelt von einem alten Fischer, der auf einer kleinen Insel als Letzter noch Holzboote baut. Ein Jahr lang begleitet ihn die Kamera bei der Arbeit an seinem letzten Boot. Gewählt habe ich den Film, weil mein Großvater selbst Fischer war und ich vieles wiedererkannt habe. Besonders beeindruckt hat mich, wie wenig gesprochen wird; trotzdem versteht man alles. Nicht so gut gefallen hat mir die Musik, die manchmal zu dramatisch ist. Außerdem hätte ich gern mehr über die Familie des Mannes erfahren. Empfehlen würde ich den Film allen, die ruhige Geschichten mögen und sich für altes Handwerk interessieren. Wer Spannung sucht, wird sich vermutlich langweilen.',
            ),
          ],
          checklist: [
            'بدأتُ بالموضوع وهيكل العرض، وختمتُ بشكر.',
            'تحدّثتُ عن كل النقاط بالترتيب.',
            'ذكرتُ إيجابيات وسلبيات.',
            'قلتُ رأيي بوضوح.',
            'استعملتُ روابط مثل [[außerdem]] و[[deshalb]] و[[obwohl]].',
          ],
          answerTime: Duration(seconds: 150),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Diskussion',
          instruction: 'ناقش السؤال: رأيك، والأسباب، والردّ على الرأي الآخر.',
          prompt: 'Sie haben in einer Zeitschrift gelesen: „Wer mit Freunden zusammenarbeitet, riskiert beides: die Freundschaft und den Job.“ Diskutieren Sie mit Ihrer Partnerin.',
          points: [
            'Ihre Meinung zum Text',
            'Beispiele und Erfahrungen',
            'Lösungen',
          ],
          phrases: [
            'Der Text behauptet, dass …',
            'Aus eigener Erfahrung kann ich sagen, …',
            'Dem kann ich nur teilweise zustimmen.',
          ],
          model: [
            ListeningLine(
              'Der Text behauptet, dass man mit Freunden besser nicht zusammenarbeiten sollte. Ich halte das für übertrieben. Mit Freunden kann man offener reden.',
            ),
            ListeningLine(
              'Dem kann ich nur teilweise zustimmen. Aus eigener Erfahrung kann ich sagen, dass es schwierig wird, sobald einer der Chef des anderen ist.',
              voice: 1,
            ),
            ListeningLine('Was ist denn passiert?'),
            ListeningLine(
              'Meine Freundin wurde meine Vorgesetzte und musste mir einen Urlaub ablehnen. Danach haben wir wochenlang kaum geredet.',
              voice: 1,
            ),
            ListeningLine(
              'Das kann ich verstehen. Aber vielleicht hätte euch ein klares Gespräch vorher geholfen.',
            ),
            ListeningLine(
              'Wahrscheinlich. Man müsste Regeln vereinbaren, zum Beispiel, dass am Abend nicht über die Arbeit gesprochen wird.',
              voice: 1,
            ),
            ListeningLine(
              'Und bei Geld sollte alles schriftlich festgehalten werden.',
            ),
            ListeningLine(
              'Genau. Unter solchen Bedingungen kann es funktionieren.',
              voice: 1,
            ),
            ListeningLine('Dann sind wir uns ja im Grunde einig.'),
          ],
          checklist: [
            'قلتُ رأيي وبرّرتُه بحجّتين.',
            'رددتُ على حجّة مخالفة بلطف.',
            'استعملتُ عبارات النقاش، مثل [[Da bin ich anderer Meinung]].',
            'لخّصتُ النتيجة في النهاية.',
          ],
          answerTime: Duration(seconds: 180),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Gemeinsam etwas planen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Ihre Sprachschule feiert ihr zehnjähriges Bestehen. Sie sollen mit Ihrem Partner das Fest organisieren.',
          points: [
            'Ort und Termin',
            'Programm',
            'Gäste und Einladungen',
            'Finanzierung',
            'Aufgabenverteilung',
          ],
          phrases: [
            'Ich würde vorschlagen, …',
            'Hast du auch bedacht, dass …?',
            'Fassen wir zusammen: …',
          ],
          model: [
            ListeningLine(
              'Wir sollen das Jubiläum der Schule organisieren. Ich würde vorschlagen, im Juni zu feiern, dann können wir den Hof nutzen.',
            ),
            ListeningLine(
              'Hast du auch bedacht, dass im Juni Prüfungen sind? Ende Mai wäre günstiger.',
              voice: 1,
            ),
            ListeningLine(
              'Guter Einwand. Dann nehmen wir den letzten Freitag im Mai. Beim Programm dachte ich an kurze Auftritte der Kurse.',
            ),
            ListeningLine(
              'Schön! Außerdem könnten ehemalige Schüler erzählen, was sie heute machen.',
              voice: 1,
            ),
            ListeningLine('Das ist eine tolle Idee. Wen laden wir ein?'),
            ListeningLine(
              'Alle Lehrkräfte, die ehemaligen Schüler und die Nachbarn, damit sich niemand über die Musik beschwert.',
              voice: 1,
            ),
            ListeningLine('Und wie finanzieren wir das?'),
            ListeningLine(
              'Wir könnten Geschäfte in der Umgebung um Unterstützung bitten und Kuchen verkaufen.',
              voice: 1,
            ),
            ListeningLine(
              'Fassen wir zusammen: Freitag, Ende Mai, im Hof. Ich spreche mit den Kursen, und du schreibst die Einladungen.',
            ),
            ListeningLine(
              'Einverstanden, und um die Geschäfte kümmern wir uns gemeinsam.',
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
      ],
    ),
  ],
);

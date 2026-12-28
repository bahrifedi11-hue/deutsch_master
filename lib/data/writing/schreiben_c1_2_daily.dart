import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام C1 (الجزء 2): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenC1Part2Daily = [
  WritingUnit(
    id: 'schreiben-c1-2-04',
    titleGerman: 'Absage an einen Auftraggeber',
    title: 'اعتذار لصاحب مشروع',
    situation: Phrase(
      'Sie arbeiten als freie Übersetzerin oder freier Übersetzer. Ein guter Kunde, Herr Dorn, bietet Ihnen einen eiligen Auftrag an, den Sie nicht annehmen können. Schreiben Sie ihm.',
      'تعمل مترجماً حرّاً. يعرض عليك زبون جيّد هو السيد [[Dorn]] عملاً عاجلاً لا تستطيع قبوله. اكتب إليه.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Dorn,',
      'haben Sie vielen Dank für Ihre Anfrage und das Vertrauen, das Sie mir seit Jahren entgegenbringen. Über das Thema der Broschüre habe ich mich besonders gefreut.',
      'Bedauerlicherweise bin ich bis Ende des Monats vollständig ausgelastet. Eine Übersetzung unter solchem Zeitdruck könnte ich nicht mit der Sorgfalt anfertigen, die Sie von mir gewohnt sind.',
      'Mir ist bewusst, dass der Termin der Messe feststeht und Sie kurzfristig in eine schwierige Lage geraten.',
      'Ich habe deshalb bereits mit meiner Kollegin Dalia Haddad gesprochen, die auf technische Texte spezialisiert ist und ab morgen Zeit hätte. Die abschließende Durchsicht würde ich gern selbst übernehmen, sodass die Begriffe einheitlich bleiben. Für Sie entstünden dadurch keinerlei Mehrkosten.',
      'Sollte Ihnen dieser Weg zusagen, stelle ich den Kontakt noch heute her.',
      'Mit freundlichen Grüßen\nRym Bachir',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Sollte Ihnen das zusagen, stelle ich den Kontakt her.',
        distractors: [
          'Sollte Ihnen das zusagen, ich stelle den Kontakt her.',
          'Sollte Sie das zusagen, stelle ich den Kontakt her.',
          'Wenn sollte Ihnen das zusagen, stelle ich den Kontakt her.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[sollte Ihnen das zusagen, stelle ich …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Lorch,\nzu meinem Bedauern bin ich derzeit vollständig ___. Gern stelle ich jedoch den Kontakt zu einer Kollegin ___. Für Sie würden dadurch keine zusätzlichen Kosten ___.\nMit freundlichen Grüßen\nMajdi Romdhane',
    gaps: [
      WritingGap(
        answer: 'ausgelastet',
        distractors: ['auslasten', 'lästig'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ausgelastet sein]].',
      ),
      WritingGap(
        answer: 'her',
        distractors: ['hin', 'an'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich stelle … her]].',
      ),
      WritingGap(
        answer: 'entstehen',
        distractors: ['entstanden', 'zu entstehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würden … entstehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-05',
    titleGerman: 'Beurteilung nicht einverstanden',
    title: 'اعتراض على تقييم',
    situation: Phrase(
      'Sie haben eine schriftliche Beurteilung Ihrer Arbeit erhalten, die Sie teilweise ungerecht finden. Schreiben Sie der Personalleiterin, Frau Eisenberg.',
      'تلقّيت تقييماً مكتوباً لعملك تراه غير عادل في جزء منه. اكتب إلى مديرة الموظّفين السيدة [[Eisenberg]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Erklären Sie, mit welchem Punkt Sie nicht einverstanden sind.',
        'اشرح النقطة التي لا توافق عليها.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Eisenberg,',
      'für die ausführliche Beurteilung vom 14. März danke ich Ihnen. Dass meine Zuverlässigkeit und mein Umgang mit Kunden so positiv bewertet werden, freut mich sehr.',
      'Nicht nachvollziehen kann ich hingegen die Aussage, ich zeigte im Team zu wenig Eigeninitiative.',
      'Allein im vergangenen Halbjahr habe ich den neuen Schichtplan entworfen, zwei Auszubildende betreut und die Umstellung des Lagers vorgeschlagen, durch die sich die Lieferzeiten nachweislich um einen Tag verkürzt haben. Möglicherweise sind diese Beiträge untergegangen, da sie überwiegend per E-Mail an Herrn Quade gerichtet waren.',
      'Ich möchte Sie daher um ein gemeinsames Gespräch mit Herrn Quade bitten. Sollten sich meine Angaben bestätigen, wäre ich dankbar, wenn der betreffende Absatz geändert würde.',
      'Terminlich richte ich mich gern nach Ihnen.',
      'Mit freundlichen Grüßen\nNizar Chahed',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Diese Aussage kann ich leider nicht nachvollziehen.',
        distractors: [
          'Diese Aussage ist eine Unverschämtheit.',
          'Da hat jemand wohl geschlafen.',
          'Sie haben keine Ahnung von meiner Arbeit.',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[nicht nachvollziehen können]].',
      ),
    ],
    message: 'Sehr geehrter Herr Wendland,\nin einem Punkt ___ die Beurteilung nicht den Tatsachen. Meine Vorschläge waren überwiegend ___ Herrn Quade gerichtet. Ich wäre Ihnen ___, wenn wir darüber sprechen könnten.\nMit freundlichen Grüßen\nHela Snoussi',
    gaps: [
      WritingGap(
        answer: 'entspricht',
        distractors: ['entsprechen', 'verspricht sich'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[die Beurteilung entspricht]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['für', 'bei'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[gerichtet an]].',
      ),
      WritingGap(
        answer: 'dankbar',
        distractors: ['bedankt', 'danken'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[Ihnen dankbar sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-06',
    titleGerman: 'Vermittlung im Kollegium',
    title: 'الوساطة بين المدرّسين',
    situation: Phrase(
      'An Ihrer Schule streiten sich zwei Gruppen von Lehrkräften über den Umgang mit Handys. Schreiben Sie dem Direktor, Herrn Falk.',
      'في مدرستك خلاف بين مجموعتين من المدرّسين حول التعامل مع الهواتف. اكتب إلى المدير السيد [[Falk]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Stellen Sie beide Standpunkte sachlich dar.',
        'اعرض الموقفين بموضوعية.',
      ),
      Phrase(
        'Beschreiben Sie die Folgen für die Schüler.',
        'صف النتائج على التلاميذ.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Falk,',
      'die Auseinandersetzung über Handys belastet inzwischen das gesamte Kollegium. Da ich mit Vertretern beider Seiten befreundet bin, wende ich mich an Sie.',
      'Die eine Gruppe wünscht ein vollständiges Verbot, weil Pausen ohne Bildschirm das Miteinander fördern. Die andere hält dies für weltfremd und möchte die Geräte gezielt im Unterricht einsetzen. Beide Haltungen sind gut begründet.',
      'Leidtragende sind momentan die Schüler. Was in der ersten Stunde erlaubt ist, wird in der zweiten bestraft, und mancher spielt die Lehrkräfte geschickt gegeneinander aus.',
      'Ich rege an, einen pädagogischen Nachmittag mit einer außenstehenden Moderatorin anzusetzen, zu dem auch Schülervertreter eingeladen werden. Bis dahin könnte eine einfache Übergangsregel gelten, etwa Handys in der Tasche, Ausnahmen nur nach Absprache.',
      'Bei der Vorbereitung unterstütze ich Sie gern.',
      'Mit freundlichen Grüßen\nLeïla Fakhfakh',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح مهذّب؟',
        answer: 'Ich rege an, einen gemeinsamen Nachmittag anzusetzen.',
        distractors: [
          'Ich rege mich auf über Sie.',
          'Setzen Sie endlich einen Nachmittag an!',
          'Ein Nachmittag muss her, sonst streike ich.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich rege an, …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Direktorin Haller,\nbeide Standpunkte sind gut ___. Eine einheitliche Regel ___ den Alltag erheblich erleichtern. Bis zur Entscheidung sollte eine Übergangslösung ___.\nMit freundlichen Grüßen\nBadr Naceur',
    gaps: [
      WritingGap(
        answer: 'begründet',
        distractors: ['begründen', 'Grund'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[die Standpunkte sind gut begründet]].',
      ),
      WritingGap(
        answer: 'würde',
        distractors: ['wäre', 'hätte'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[eine Regel würde … erleichtern]].',
      ),
      WritingGap(
        answer: 'gelten',
        distractors: ['gilt', 'gegolten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … gelten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-07',
    titleGerman: 'Mietminderung wegen Schimmel',
    title: 'تخفيض الإيجار بسبب العفن',
    situation: Phrase(
      'In Ihrem Schlafzimmer hat sich Schimmel gebildet, und die Vermieterin, Frau Tresser, reagiert nicht. Schreiben Sie ihr.',
      'ظهر عفن في غرفة نومك ولا تردّ المؤجّرة السيدة [[Tresser]]. اكتب إليها.',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie den Schaden und was Sie bisher unternommen haben.',
        'صف الضرر وما فعلته حتى الآن.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Tresser,',
      'bereits am 3. und am 19. November habe ich Sie telefonisch über den Schimmel in meinem Schlafzimmer unterrichtet. Da bislang nichts geschehen ist, wende ich mich nun schriftlich an Sie.',
      'Der Fleck an der Außenwand misst mittlerweile etwa einen Quadratmeter. Ich heize und lüfte regelmäßig, das Bett habe ich abgerückt. Ein Fachmann, dessen Gutachten ich beilege, führt die Feuchtigkeit auf ein undichtes Fallrohr zurück.',
      'Seit Wochen schlafen wir zu dritt im Wohnzimmer, und bei meinem Sohn wurde eine Atemwegserkrankung festgestellt.',
      'Ich fordere Sie höflich auf, den Schaden bis zum 15. Dezember beheben zu lassen. Handwerker kann ich an jedem Werktag ab 14 Uhr empfangen. Andernfalls sähe ich mich gezwungen, die Miete ab Januar angemessen zu mindern.',
      'Mit freundlichen Grüßen\nIssam Dallali',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Schaden ist auf ein undichtes Rohr zurückzuführen.',
        distractors: [
          'Der Schaden ist auf ein undichtes Rohr zurückgeführen.',
          'Der Schaden ist auf einem undichten Rohr zurückzuführen.',
          'Der Schaden hat auf ein undichtes Rohr zurückzuführen.',
        ],
        optionsAreGerman: true,
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[ist … zurückzuführen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Olbrich,\ntrotz mehrerer ___ wurde die Heizung noch nicht repariert. Ich bitte Sie, den Mangel umgehend beheben zu ___. Andernfalls sehe ich mich ___, die Miete zu mindern.\nMit freundlichen Grüßen\nSamia Lahmar',
    gaps: [
      WritingGap(
        answer: 'Anrufe',
        distractors: ['Anruf', 'Anrufen'],
        explanation:
            'حرف الجرّ هذا يأخذ [[Genitiv]]: [[trotz mehrerer Anrufe]].',
      ),
      WritingGap(
        answer: 'lassen',
        distractors: ['gelassen', 'lässt'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[beheben lassen]].',
      ),
      WritingGap(
        answer: 'gezwungen',
        distractors: ['zwingen', 'Zwang'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sich gezwungen sehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-08',
    titleGerman: 'Einladung zu einem Vortrag',
    title: 'دعوة لإلقاء محاضرة',
    situation: Phrase(
      'Sie organisieren die Vortragsreihe eines Kulturvereins und möchten die Historikerin Frau Doktor Amsel als Rednerin gewinnen. Schreiben Sie ihr.',
      'تنظّم سلسلة محاضرات في جمعية ثقافية وتريد أن تدعو المؤرّخة الدكتورة [[Amsel]]. اكتب إليها.',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, warum gerade diese Rednerin für Sie interessant ist.',
        'اشرح لماذا تهمّك هذه المتحدّثة بالذات.',
      ),
      Phrase(
        'Informieren Sie über Termin, Ort und Honorar.',
        'أخبرها عن الموعد والمكان والأجر.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Amsel,',
      'unser Verein „Brücke der Kulturen“ veranstaltet im Herbst eine Vortragsreihe über das Reisen in früheren Jahrhunderten. Es wäre uns eine große Ehre, Sie dafür zu gewinnen.',
      'Ihr Buch über Händler im Mittelmeerraum hat in unserem Lesekreis lebhafte Gespräche ausgelöst. Uns beeindruckt vor allem, wie anschaulich Sie aus Briefen und Rechnungen ganze Lebenswege erschließen.',
      'Vorgesehen ist Donnerstag, der 9. Oktober, um 19 Uhr im Saal der alten Mühle, der rund achtzig Personen fasst. Neben einem Honorar von 350 Euro übernehmen wir selbstverständlich die Fahrt und eine Übernachtung im Gasthof nebenan.',
      'Dürften wir bis Mitte Juni mit Ihrer Antwort rechnen? Sollte Ihnen der Termin nicht zusagen, finden wir gewiss einen anderen.',
      'Mit freundlichen Grüßen\nOlfa Ben Romdhane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Es wäre uns eine Ehre, Sie begrüßen zu dürfen.',
        distractors: [
          'Kommen Sie doch einfach mal rum!',
          'Wir brauchen noch jemanden, haben Sie Zeit?',
          'Sie müssen unbedingt kommen, klar?',
        ],
        optionsAreGerman: true,
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[es wäre uns eine Ehre]].',
      ),
    ],
    message: 'Sehr geehrter Herr Professor Dietz,\nwir würden uns freuen, Sie ___ Redner zu gewinnen. Die Reisekosten werden selbstverständlich von uns ___. Dürften wir ___ einer baldigen Antwort rechnen?\nMit freundlichen Grüßen\nHichem Barkaoui',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'für'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[als Redner]].',
      ),
      WritingGap(
        answer: 'übernommen',
        distractors: ['übernehmen', 'überkommen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … übernommen]].',
      ),
      WritingGap(
        answer: 'mit',
        distractors: ['auf', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[rechnen mit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-09',
    titleGerman: 'Beschwerde beim Reiseveranstalter',
    title: 'شكوى إلى منظّم الرحلات',
    situation: Phrase(
      'Ihre Bildungsreise nach Prag wurde anders durchgeführt als angekündigt. Schreiben Sie dem Kundendienstleiter, Herrn Ostermann.',
      'نُفّذت رحلتك الثقافية إلى براغ بشكل مختلف عمّا أُعلن. اكتب إلى رئيس خدمة الزبائن السيد [[Ostermann]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Beschreiben Sie zwei wesentliche Abweichungen vom Programm.',
        'صف اختلافين مهمّين عن البرنامج.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Ostermann,',
      'vom 4. bis zum 8. Mai habe ich an Ihrer Reise „Prag für Kenner“ teilgenommen. Die Anreise verlief reibungslos, und der Busfahrer war ausgesprochen hilfsbereit.',
      'Das Programm selbst wich jedoch erheblich von der Ausschreibung ab. Statt der zugesagten Kunsthistorikerin führte uns ein Student, der die Stadt nach eigenem Bekunden erst seit drei Wochen kannte. Zudem entfiel der Besuch der Klosterbibliothek ersatzlos, während wir zwei Stunden in einem Porzellangeschäft verbrachten.',
      'Gerade wegen der Bibliothek hatte ich diese Reise gewählt, da ich über alte Handschriften arbeite. Der Zweck meines Aufenthalts wurde somit weitgehend verfehlt.',
      'Als Ausgleich erwarte ich die Erstattung von dreißig Prozent des Reisepreises. Ihrer schriftlichen Stellungnahme sehe ich bis zum 10. Juni entgegen.',
      'Mit freundlichen Grüßen\nMahdi Toumi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Das Programm wich erheblich von der Ankündigung ab.',
        distractors: [
          'Das Programm war der letzte Mist.',
          'Sie haben uns nach Strich und Faden belogen.',
          'Ihr Student war eine Katastrophe!',
        ],
        optionsAreGerman: true,
        explanation:
            'النقد الموضوعي يصف الوقائع بلا اتّهام: [[abweichen von]].',
      ),
    ],
    message: 'Sehr geehrte Frau Seeger,\nder angekündigte Ausflug ist leider ___. Statt eines Doppelzimmers erhielten wir ___ Vierbettzimmer. Als ___ schlagen wir eine Gutschrift vor.\nMit freundlichen Grüßen\nYousra Ben Ali',
    gaps: [
      WritingGap(
        answer: 'entfallen',
        distractors: ['entfiel', 'gefallen aus'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist … entfallen]].',
      ),
      WritingGap(
        answer: 'ein',
        distractors: ['einen', 'einem'],
        explanation:
            'أداة المحايد لا تتغيّر في [[Akkusativ]]: [[ein Vierbettzimmer]].',
      ),
      WritingGap(
        answer: 'Ausgleich',
        distractors: ['ausgleichen', 'gleich'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[als Ausgleich]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-10',
    titleGerman: 'Verlängerung einer Frist',
    title: 'تمديد مهلة',
    situation: Phrase(
      'Sie schreiben eine Masterarbeit und brauchen wegen einer Erkrankung mehr Zeit. Schreiben Sie dem Vorsitzenden des Prüfungsausschusses, Herrn Professor Gerstner.',
      'تكتب رسالة ماجستير وتحتاج إلى وقت أكثر بسبب مرض. اكتب إلى رئيس لجنة الامتحانات الأستاذ [[Gerstner]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Beschreiben Sie den aktuellen Stand der Arbeit.',
        'صف وضع العمل الحالي.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Professor Gerstner,',
      'hiermit beantrage ich, die Abgabefrist für meine Masterarbeit über Hochwasserschutz in Kleinstädten um sechs Wochen zu verlängern.',
      'Infolge einer Lungenentzündung war ich vom 2. bis zum 28. Februar arbeitsunfähig, davon neun Tage im Krankenhaus. Die ärztlichen Bescheinigungen füge ich im Original bei.',
      'Der theoretische Teil und die Auswertung der Messdaten liegen bereits vor und wurden von meiner Betreuerin, Frau Doktor Amann, gegengelesen. Ausstehend sind die beiden letzten Interviews mit den Bürgermeistern sowie das Schlusskapitel.',
      'Als neuen Termin schlage ich den 15. Mai vor. Frau Doktor Amann hat dem bereits mündlich zugestimmt. Sofern Sie weitere Unterlagen benötigen, reiche ich diese umgehend nach.',
      'Für eine wohlwollende Prüfung meines Antrags danke ich Ihnen im Voraus.',
      'Mit freundlichen Grüßen\nAmal Kchaou',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Hiermit beantrage ich eine Verlängerung der Frist.',
        distractors: [
          'Ich pack das bis Mai einfach nicht.',
          'Die Frist muss weg!',
          'Verlängern Sie das mal bitte.',
        ],
        optionsAreGerman: true,
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[hiermit beantrage ich]].',
      ),
    ],
    message: 'Sehr geehrte Frau Doktor Thies,\n___ einer Operation konnte ich die Hausarbeit nicht rechtzeitig fertigstellen. Eine ärztliche Bescheinigung füge ich ___. Weitere Unterlagen reiche ich gern ___.\nMit freundlichen Grüßen\nWael Ferchichi',
    gaps: [
      WritingGap(
        answer: 'Infolge',
        distractors: ['Trotzdem', 'Weil'],
        explanation:
            'حرف الجرّ هذا يأخذ [[Genitiv]]: [[infolge einer Operation]].',
      ),
      WritingGap(
        answer: 'bei',
        distractors: ['an', 'zu'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich füge … bei]].',
      ),
      WritingGap(
        answer: 'nach',
        distractors: ['vor', 'ab'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich reiche … nach]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-11',
    titleGerman: 'Kürzung der Mittel für den Chor',
    title: 'تقليص دعم الجوقة',
    situation: Phrase(
      'Die Stadt will die Unterstützung für Ihren Chor streichen. Schreiben Sie der Leiterin des Kulturamts, Frau Hennig.',
      'تريد المدينة إلغاء الدعم المالي لجوقتك. اكتب إلى مديرة إدارة الثقافة السيدة [[Hennig]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie, was der Chor für die Stadt leistet.',
        'بيّن ما تقدّمه الجوقة للمدينة.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Hennig,',
      'mit Bestürzung haben die Mitglieder unseres Chors „Querklang“ erfahren, dass der jährliche Zuschuss ab Januar entfallen soll.',
      'Bei uns singen achtundvierzig Menschen aus siebzehn Ländern, vom Lehrling bis zur Rentnerin. Wir treten kostenlos in Pflegeheimen auf und haben im Vorjahr das Neujahrskonzert gestaltet. Für etliche Zugewanderte war der Chor der erste Ort, an dem sie Deutsch zu sprechen wagten.',
      'Dass die Stadt sparen muss und dabei schwierige Entscheidungen zu treffen hat, ist uns durchaus bewusst.',
      'Statt einer vollständigen Streichung schlagen wir eine schrittweise Kürzung über drei Jahre vor. In dieser Zeit könnten wir Förderer suchen und Benefizkonzerte veranstalten. Hilfreich wäre zudem, wenn wir den Probenraum in der Musikschule weiterhin unentgeltlich nutzen dürften.',
      'Gern laden wir Sie zu unserer nächsten Probe ein.',
      'Mit freundlichen Grüßen\nTahar Mansour',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Stadt hat schwierige Entscheidungen zu treffen.',
        distractors: [
          'Die Stadt hat schwierige Entscheidungen treffen.',
          'Die Stadt ist schwierige Entscheidungen zu treffen.',
          'Die Stadt hat zu schwierige Entscheidungen treffen.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[haben + zu + Infinitiv]] بمعنى يجب: [[hat … zu treffen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Stadtrat Mohr,\nohne den Zuschuss müsste unsere Theatergruppe ___ werden. Wir sind uns der angespannten Lage durchaus ___. Vielleicht ließe sich die Kürzung auf mehrere Jahre ___.\nMit freundlichen Grüßen\nSaloua Gharbi',
    gaps: [
      WritingGap(
        answer: 'aufgelöst',
        distractors: ['auflösen', 'gelöst auf'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müsste … aufgelöst werden]].',
      ),
      WritingGap(
        answer: 'bewusst',
        distractors: ['bekannt gemacht', 'wissend'],
        explanation: 'في [[Genitiv]] الجمع بلا أداة تنتهي الصفة بـ[[-er]]: [[sich einer Sache bewusst sein]].',
      ),
      WritingGap(
        answer: 'verteilen',
        distractors: ['verteilt', 'zu verteilen'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … verteilen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-12',
    titleGerman: 'Fehlerhafte Rechnung einer Werkstatt',
    title: 'فاتورة خاطئة من ورشة',
    situation: Phrase(
      'Eine Autowerkstatt berechnet Ihnen Arbeiten, die Sie nicht in Auftrag gegeben haben. Schreiben Sie dem Inhaber, Herrn Krumm.',
      'تطالبك ورشة سيّارات بثمن أعمال لم تطلبها. اكتب إلى المالك السيد [[Krumm]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Erklären Sie, welche Punkte der Rechnung nicht stimmen.',
        'اشرح أيّ بنود الفاتورة غير صحيحة.',
      ),
      Phrase(
        'Verweisen Sie auf das, was vereinbart war.',
        'ذكّره بما تمّ الاتفاق عليه.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Krumm,',
      'seit Jahren lasse ich meinen Wagen bei Ihnen warten und war mit der Arbeit Ihres Betriebs stets zufrieden. Auch diesmal wurden die Bremsen einwandfrei erneuert.',
      'Die Rechnung vom 22. April über 684 Euro enthält allerdings zwei Posten, die ich nicht nachvollziehen kann: den Austausch der Scheibenwischer sowie eine „Klimaanlagenpflege“ für 149 Euro. Mein Fahrzeug verfügt über keine Klimaanlage.',
      'In unserem Telefonat am 17. April hatten wir ausdrücklich vereinbart, dass zusätzliche Arbeiten nur nach Rücksprache ausgeführt werden. Einen Anruf habe ich nicht erhalten.',
      'Ich habe daher zunächst den unstrittigen Betrag von 498 Euro überwiesen und bitte um eine korrigierte Rechnung. Vermutlich handelt es sich um eine Verwechslung, die sich rasch aufklären lässt.',
      'Mit freundlichen Grüßen\nLassaad Hamdi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mein Wagen verfügt über keine Klimaanlage.',
        distractors: [
          'Mein Wagen verfügt an keine Klimaanlage.',
          'Mein Wagen verfügt über keiner Klimaanlage.',
          'Mein Wagen über keine Klimaanlage verfügt.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[verfügen über]].',
      ),
    ],
    message: 'Sehr geehrte Frau Zöller,\ndie Rechnung ___ einen Posten, den ich nicht bestellt habe. Zusätzliche Arbeiten sollten nur nach ___ ausgeführt werden. Vermutlich handelt es sich um eine ___.\nMit freundlichen Grüßen\nAhlem Jouini',
    gaps: [
      WritingGap(
        answer: 'enthält',
        distractors: ['enthalten', 'erhält sich'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Rechnung enthält]].',
      ),
      WritingGap(
        answer: 'Rücksprache',
        distractors: ['Rückgabe', 'Aussprache'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[nach Rücksprache]].',
      ),
      WritingGap(
        answer: 'Verwechslung',
        distractors: ['verwechseln', 'Wechsel'],
        explanation:
            'أداة المؤنّث لا تتغيّر في [[Akkusativ]]: [[eine Verwechslung]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-13',
    titleGerman: 'Mehr Verantwortung übernehmen',
    title: 'تحمّل مسؤولية أكبر',
    situation: Phrase(
      'In Ihrer Abteilung wird die Stelle der Teamleitung frei. Sie möchten sich dafür empfehlen. Schreiben Sie der Bereichsleiterin, Frau Doktor Kern.',
      'ستصبح وظيفة قيادة الفريق في قسمك شاغرة، وتريد أن ترشّح نفسك. اكتب إلى مديرة القطاع الدكتورة [[Kern]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, was Sie für die Aufgabe qualifiziert.',
        'صف ما يؤهّلك لهذه المهمّة.',
      ),
      Phrase(
        'Skizzieren Sie eine Idee für das Team.',
        'اعرض باختصار فكرة للفريق.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Kern,',
      'wie ich erfahren habe, wird die Leitung unseres Teams zum 1. Juli neu besetzt. Mit diesem Schreiben möchte ich mein Interesse an der Aufgabe bekunden.',
      'Seit sieben Jahren bin ich in der Abteilung tätig und habe Herrn Lohse während seiner Elternzeit fünf Monate lang vertreten. In dieser Phase ist es uns gelungen, den Rückstand bei den Prüfberichten vollständig abzubauen. Einen Lehrgang in Mitarbeiterführung habe ich im Winter abgeschlossen.',
      'Am Herzen liegt mir vor allem der Austausch zwischen erfahrenen und neuen Kollegen. Mir schwebt ein festes Tandem vor, in dem beide Seiten einmal pro Woche voneinander lernen.',
      'Über die Gelegenheit, Ihnen meine Vorstellungen persönlich zu erläutern, würde ich mich freuen. Wann würde es Ihnen passen?',
      'Mit freundlichen Grüßen\nMourad Aloui',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es ist uns gelungen, den Rückstand abzubauen.',
        distractors: [
          'Es hat uns gelungen, den Rückstand abzubauen.',
          'Es ist uns gelungen, den Rückstand abbauen.',
          'Wir sind gelungen, den Rückstand abzubauen.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[es ist uns gelungen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Vahl,\nseit vier Jahren bin ich in Ihrem Haus ___. Während der Abwesenheit meiner Vorgesetzten habe ich diese ___. Gern würde ich Ihnen meine Ideen persönlich ___.\nMit freundlichen Grüßen\nImen Rekik',
    gaps: [
      WritingGap(
        answer: 'tätig',
        distractors: ['tatsächlich', 'Tat'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[tätig sein]].',
      ),
      WritingGap(
        answer: 'vertreten',
        distractors: ['vertritt', 'vertraten'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … vertreten]].',
      ),
      WritingGap(
        answer: 'erläutern',
        distractors: ['erläutert', 'zu erläutern'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … erläutern]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-14',
    titleGerman: 'Datenpanne im Verein',
    title: 'تسرّب بيانات في الجمعية',
    situation: Phrase(
      'Durch Ihr Versehen wurde eine Mitgliederliste mit Adressen an Außenstehende verschickt. Schreiben Sie dem Vereinsvorsitzenden, Herrn Mattern.',
      'أُرسلت بسبب سهو منك قائمة بعناوين الأعضاء إلى أشخاص من الخارج. اكتب إلى رئيس الجمعية السيد [[Mattern]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Schildern Sie, wie es dazu gekommen ist.', 'اشرح كيف حدث ذلك.'),
      Phrase(
        'Erklären Sie, was Sie bereits unternommen haben.',
        'اشرح ما فعلته حتى الآن.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Mattern,',
      'mir ist gestern Abend ein schwerwiegender Fehler unterlaufen, für den ich mich in aller Form entschuldigen möchte.',
      'Beim Versand der Einladung zum Sommerfest habe ich versehentlich die vollständige Mitgliederliste angehängt. Die Nachricht ging auch an vierzehn Sponsoren, die somit Adressen und Telefonnummern von 212 Personen einsehen konnten. Ich hatte zwei ähnlich benannte Dateien verwechselt.',
      'Unmittelbar nach der Entdeckung habe ich sämtliche Empfänger angerufen. Dreizehn haben mir schriftlich bestätigt, die Datei gelöscht zu haben, einen erreiche ich erst morgen. Außerdem habe ich die Landesbehörde für Datenschutz um Auskunft gebeten.',
      'Ich halte es für geboten, alle Mitglieder noch heute offen zu informieren. Einen Entwurf füge ich bei. Künftig sollte zudem jeder Versand von einer zweiten Person geprüft werden.',
      'Mit freundlichen Grüßen\nRached Sellami',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mir ist ein schwerer Fehler unterlaufen.',
        distractors: [
          'Mir hat ein schwerer Fehler unterlaufen.',
          'Mich ist ein schwerer Fehler unterlaufen.',
          'Mir ist einen schweren Fehler unterlaufen.',
        ],
        optionsAreGerman: true,
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[mir ist ein Fehler unterlaufen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Kassel,\n___ habe ich Ihnen das falsche Dokument geschickt. Ich bitte Sie, die Datei umgehend zu ___. Künftig wird jede Nachricht vor dem Versand ___.\nMit freundlichen Grüßen\nManel Kooli',
    gaps: [
      WritingGap(
        answer: 'Versehentlich',
        distractors: ['Vergeblich', 'Verständlich'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[versehentlich = aus Versehen]].',
      ),
      WritingGap(
        answer: 'löschen',
        distractors: ['gelöscht', 'löscht'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[ich bitte Sie, … zu löschen]].',
      ),
      WritingGap(
        answer: 'geprüft',
        distractors: ['prüfen', 'Prüfung'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wird … geprüft]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-15',
    titleGerman: 'Zusammenarbeit beenden',
    title: 'إنهاء التعاون',
    situation: Phrase(
      'Ihr kleiner Verlag möchte den Vertrag mit einer Druckerei nicht verlängern. Schreiben Sie der Geschäftsführerin der Druckerei, Frau Albers.',
      'لا تريد دار النشر الصغيرة التي تملكها تجديد العقد مع مطبعة. اكتب إلى مديرة المطبعة السيدة [[Albers]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie, dass Ihnen die Entscheidung schwerfällt.',
        'بيّن أن القرار صعب عليك.',
      ),
      Phrase(
        'Machen Sie einen Vorschlag für die Zeit bis zum Vertragsende.',
        'قدّم اقتراحاً للفترة حتى نهاية العقد.',
      ),
    ],
    model: [
      'Sehr geehrte Frau Albers,',
      'für elf Jahre verlässlicher Zusammenarbeit möchte ich Ihnen und Ihrem Team herzlich danken. Etliche unserer schönsten Bände sind in Ihrem Haus entstanden.',
      'Umso unangenehmer ist mir die heutige Nachricht: Wir werden den Rahmenvertrag zum Jahresende nicht verlängern. Unsere Auflagen sind so klein geworden, dass sich der Offsetdruck nicht mehr rechnet und wir auf ein Verfahren umsteigen, das Sie nicht anbieten.',
      'Leichtgefallen ist uns dieser Schritt keineswegs, zumal Sie uns in schwierigen Jahren mehrfach Aufschub gewährt haben. Das haben wir nicht vergessen.',
      'Die drei Herbsttitel würden wir gern noch wie geplant bei Ihnen drucken lassen. Für Kunstbände, bei denen es auf höchste Qualität ankommt, möchten wir Sie auch künftig anfragen dürfen.',
      'Zu einem persönlichen Abschlussgespräch komme ich gern nach Kassel.',
      'Mit freundlichen Grüßen\nKaouther Meziane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Leichtgefallen ist uns dieser Schritt keineswegs.',
        distractors: [
          'Tja, so ist das Geschäft eben.',
          'Wir sind dann mal weg.',
          'Sie sind uns einfach zu teuer, tschüss.',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[leichtgefallen ist uns das keineswegs]].',
      ),
    ],
    message: 'Sehr geehrter Herr Bollmann,\nden Wartungsvertrag möchten wir zum 31. Dezember ___. Mit Ihrer Arbeit hat diese Entscheidung nichts zu ___. Offene Rechnungen werden selbstverständlich fristgerecht ___.\nMit freundlichen Grüßen\nWalid Azaiez',
    gaps: [
      WritingGap(
        answer: 'kündigen',
        distractors: ['gekündigt', 'zu kündigen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[möchten … kündigen]].',
      ),
      WritingGap(
        answer: 'tun',
        distractors: ['machen', 'getan'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[nichts zu tun haben mit]].',
      ),
      WritingGap(
        answer: 'beglichen',
        distractors: ['begleichen', 'vergleichen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … beglichen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-16',
    titleGerman: 'Barrierefreier Eingang',
    title: 'مدخل بلا عوائق',
    situation: Phrase(
      'Die Volkshochschule, an der Sie unterrichten, ist für Menschen im Rollstuhl nicht zugänglich. Schreiben Sie dem Leiter, Herrn Sandmann.',
      'جامعة الكبار التي تدرّس فيها لا يستطيع دخولها مستعملو الكراسي المتحرّكة. اكتب إلى المدير السيد [[Sandmann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Schildern Sie einen konkreten Fall.', 'احكِ عن حالة محدّدة.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Sandmann,',
      'als Kursleiterin für Spanisch möchte ich Sie auf ein Hindernis aufmerksam machen, das einen Teil der Bevölkerung von unserem Angebot ausschließt.',
      'Letzte Woche wollte eine junge Frau im Rollstuhl meinen Kurs besuchen. Vor den sieben Stufen am Eingang war Schluss. Zwei Teilnehmer boten an, sie hinaufzutragen, was sie verständlicherweise ablehnte. „Ich möchte lernen, nicht getragen werden“, sagte sie und fuhr nach Hause.',
      'Mir ist bekannt, dass das Gebäude unter Denkmalschutz steht und Umbauten langwierige Genehmigungen erfordern.',
      'Als Sofortmaßnahme könnte man meinen Kurs in die Grundschule nebenan verlegen, die ebenerdig zugänglich ist. Mittelfristig ließe sich vermutlich am Hofeingang eine Rampe anbringen. Der Behindertenbeirat der Stadt hat mir seine Beratung bereits zugesichert.',
      'Mit freundlichen Grüßen\nSonia Kallel',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Am Hofeingang ließe sich eine Rampe anbringen.',
        distractors: [
          'Am Hofeingang ließe sich eine Rampe angebracht.',
          'Am Hofeingang ließe eine Rampe sich anzubringen.',
          'Am Hofeingang ließen sich eine Rampe anbringen.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … anbringen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Museumsleiterin Hahn,\nich möchte Sie auf ein Problem ___ machen. Viele Besucher können die Schilder wegen der kleinen Schrift nicht ___. Größere Tafeln wären ohne hohen Aufwand ___.\nMit freundlichen Grüßen\nChokri Ayadi',
    gaps: [
      WritingGap(
        answer: 'aufmerksam',
        distractors: ['Aufmerksamkeit', 'merkbar'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[aufmerksam machen auf]].',
      ),
      WritingGap(
        answer: 'entziffern',
        distractors: ['entziffert', 'zu entziffern'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … entziffern]].',
      ),
      WritingGap(
        answer: 'machbar',
        distractors: ['gemacht worden', 'mächtig'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[die Tafeln wären machbar]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-17',
    titleGerman: 'Ein zu Unrecht verteiltes Lob',
    title: 'ثناء في غير مكانه',
    situation: Phrase(
      'In der Firmenzeitung wird ein Projekt gelobt, das hauptsächlich Ihre Kollegin entwickelt hat. Genannt werden nur Sie. Schreiben Sie dem Redaktionsleiter, Herrn Ullmann.',
      'تثني مجلّة الشركة على مشروع طوّرته زميلتك أساساً، لكنها ذكرت اسمك وحدك. اكتب إلى رئيس التحرير السيد [[Ullmann]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Stellen Sie richtig, wer woran gearbeitet hat.',
        'وضّح من عمل على ماذا.',
      ),
      Phrase(
        'Erklären Sie, warum Ihnen die Korrektur wichtig ist.',
        'اشرح لماذا التصحيح مهمّ لك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Ullmann,',
      'über den freundlichen Artikel in der Maiausgabe habe ich mich gefreut. Das neue Sortiersystem hat diese Aufmerksamkeit zweifellos verdient.',
      'In einem wesentlichen Punkt bedarf der Bericht jedoch einer Berichtigung. Die Idee und sämtliche Berechnungen stammen von meiner Kollegin Jasna Petrović. Mein Beitrag beschränkte sich darauf, die Einführung in den drei Hallen zu begleiten.',
      'Eine Richtigstellung liegt mir am Herzen, weil gute Einfälle nur dort entstehen, wo sie den richtigen Personen zugeschrieben werden. Zudem möchte ich nicht den Eindruck erwecken, mich mit fremden Federn zu schmücken.',
      'Vielleicht könnten Sie in der Juniausgabe ein kurzes Interview mit Frau Petrović veröffentlichen. Sie erklärt das System weit anschaulicher, als ich es vermag. Den Kontakt vermittle ich gern.',
      'Mit freundlichen Grüßen\nSlah Tounekti',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Bericht bedarf einer Berichtigung.',
        distractors: [
          'Der Bericht bedarf eine Berichtigung.',
          'Der Bericht bedarf einem Berichtigung.',
          'Der Bericht bedürfen einer Berichtigung.',
        ],
        optionsAreGerman: true,
        explanation: '[[Meinung]] هنا في [[Genitiv]] بلا أداة، فتأخذ الصفة [[-er]]: [[bedürfen + Genitiv: bedarf einer Berichtigung]].',
      ),
    ],
    message: 'Sehr geehrte Frau Redakteurin Lamm,\nin Ihrem Artikel hat sich ein Fehler ___. Das Zitat stammt nicht ___ mir, sondern von Frau Weiss. Ich bitte Sie um eine kurze ___.\nMit freundlichen Grüßen\nFares Oueslati',
    gaps: [
      WritingGap(
        answer: 'eingeschlichen',
        distractors: ['einschleichen', 'geschlichen ein'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ein Fehler hat sich eingeschlichen]].',
      ),
      WritingGap(
        answer: 'von',
        distractors: ['aus', 'bei'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[stammen von]].',
      ),
      WritingGap(
        answer: 'Richtigstellung',
        distractors: ['richtig', 'Richtung'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[eine Richtigstellung = eine Korrektur]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-18',
    titleGerman: 'Austausch mit einer Partnerschule',
    title: 'تبادل مع مدرسة شريكة',
    situation: Phrase(
      'Sie möchten einen Schüleraustausch zwischen Ihrer Schule in Tunis und einem Gymnasium in Lübeck aufbauen. Schreiben Sie der dortigen Schulleiterin, Frau Petersdorf.',
      'تريد أن تنشئ تبادلاً للتلاميذ بين مدرستك في تونس ومدرسة ثانوية في لوبيك. اكتب إلى مديرتها السيدة [[Petersdorf]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase(
        'Machen Sie einen Vorschlag für den Anfang.',
        'قدّم اقتراحاً للبداية.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Petersdorf,',
      'seit acht Jahren unterrichte ich Deutsch an einem Gymnasium in Tunis. Auf Ihrer Internetseite habe ich gelesen, dass Sie eine Partnerschule außerhalb Europas suchen, und würde unsere gern vorschlagen.',
      'Von einem Austausch würden beide Seiten profitieren. Unsere Schüler könnten ihr Deutsch im Alltag erproben, während Ihre Jugendlichen ein Land jenseits der Hotelanlagen kennenlernen. Zudem verbindet beide Städte eine lange Geschichte als Handelshafen, die sich hervorragend für ein gemeinsames Projekt eignet.',
      'Um den Aufwand gering zu halten, schlage ich vor, mit Videotreffen zweier Klassen zu beginnen. Bewährt sich die Zusammenarbeit, könnte im Frühjahr darauf eine Gruppe von zwölf Schülern reisen.',
      'Falls Sie grundsätzlich interessiert sind, würde ich Ihnen das Konzept gern in einem Telefonat vorstellen.',
      'Mit freundlichen Grüßen\nDorsaf Hentati',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Bewährt sich das Projekt, wird es ausgebaut.',
        distractors: [
          'Bewährt sich das Projekt, es wird ausgebaut.',
          'Bewährt das Projekt sich, ausgebaut wird es.',
          'Das Projekt bewährt sich, wenn wird es ausgebaut.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[bewährt sich …, wird es …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Behn,\ndas Thema ___ sich hervorragend für ein gemeinsames Projekt. Um die Kosten gering zu ___, könnten die Gäste in Familien wohnen. Bei ___ schicke ich Ihnen gern das ausführliche Konzept.\nMit freundlichen Grüßen\nKarima Zghal',
    gaps: [
      WritingGap(
        answer: 'eignet',
        distractors: ['eignen', 'geeignet'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[das Thema eignet sich]].',
      ),
      WritingGap(
        answer: 'halten',
        distractors: ['hält', 'gehalten'],
        explanation: 'الهدف مع الفاعل نفسه: [[um … zu]] ثم المصدر في الآخر: [[um … gering zu halten]].',
      ),
      WritingGap(
        answer: 'Interesse',
        distractors: ['interessiert', 'Interessen an'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[bei Interesse]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-19',
    titleGerman: 'Lärm durch Außengastronomie',
    title: 'ضوضاء من مقاهي الرصيف',
    situation: Phrase(
      'Unter Ihrem Fenster hat ein Restaurant bis nach Mitternacht Tische im Freien. Schreiben Sie der Wirtin, Frau Castell.',
      'تحت نافذتك مطعم يضع طاولات في الخارج إلى ما بعد منتصف الليل. اكتب إلى صاحبة المطعم السيدة [[Castell]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase('Beschreiben Sie, wodurch Sie gestört werden.', 'صف ما يزعجك.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Castell,',
      'seit der Eröffnung Ihres Lokals ist unser Platz deutlich lebendiger geworden, und Ihre Fischsuppe genießt in unserem Haus einen hervorragenden Ruf.',
      'Weniger angenehm sind für die Bewohner die Nächte. An warmen Abenden bleiben die Tische oft bis halb zwei besetzt, und anschließend werden die Metallstühle über das Pflaster gezogen. Mein Schlafzimmer liegt unmittelbar darüber, und um fünf Uhr beginnt meine Schicht.',
      'Selbstverständlich ist mir klar, dass Sie im Sommer das Geld verdienen, das Sie über den Winter bringen muss. Den Betrieb einschränken möchte ich keineswegs.',
      'Wäre es denkbar, die Gäste ab 23 Uhr nach drinnen zu bitten und die Stühle mit Filz zu versehen? Bei Letzterem helfe ich gern, ich bin gelernter Polsterer.',
      'Auf ein Gespräch, gern bei Fischsuppe, freut sich',
      'Ihr Nachbar\nMongi Belkacem',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة هي اقتراح مهذّب؟',
        answer: 'Wäre es denkbar, die Gäste ab 23 Uhr hineinzubitten?',
        distractors: [
          'Ab 23 Uhr ist Ruhe, verstanden?',
          'Schmeißen Sie die Leute doch raus.',
          'Ich hole sonst die Polizei!',
        ],
        optionsAreGerman: true,
        explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollte / könnte / würde]]: [[wäre es denkbar, …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Winkelmann,\nIhr Biergarten ___ im ganzen Viertel einen guten Ruf. Nach Mitternacht fühlen sich die Anwohner jedoch durch die Musik ___. ___ es möglich, diese ab 23 Uhr leiser zu stellen?\nMit freundlichen Grüßen\nHayet Mbarek',
    gaps: [
      WritingGap(
        answer: 'genießt',
        distractors: ['genießen', 'genossen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Biergarten genießt]].',
      ),
      WritingGap(
        answer: 'gestört',
        distractors: ['stören', 'Störung'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sich gestört fühlen]].',
      ),
      WritingGap(
        answer: 'Wäre',
        distractors: ['Würde', 'Hätte'],
        explanation: 'الطلب المهذّب بـ[[könnte / würde / hätte]]: [[wäre es möglich, …]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-20',
    titleGerman: 'Bitte um fachlichen Rat',
    title: 'طلب نصيحة من خبير',
    situation: Phrase(
      'Sie renovieren ein altes Haus und haben unter der Farbe Wandmalereien entdeckt. Schreiben Sie der Restauratorin Frau Lindwurm.',
      'ترمّم بيتاً قديماً واكتشفت رسوماً جدارية تحت الطلاء. اكتب إلى خبيرة الترميم السيدة [[Lindwurm]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Beschreiben Sie Ihre Entdeckung.', 'صف ما اكتشفته.'),
      Phrase('Stellen Sie zwei konkrete Fragen.', 'اطرح سؤالين محدّدين.'),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Lindwurm,',
      'das Denkmalamt hat mir Ihren Namen genannt. Bei der Renovierung unseres Hauses sind wir auf etwas gestoßen, das vermutlich in erfahrene Hände gehört.',
      'Als wir in der ehemaligen Backstube die Farbe entfernten, kamen auf etwa vier Quadratmetern Ranken, Vögel und die Jahreszahl 1794 zum Vorschein. Die Rottöne leuchten erstaunlich kräftig, an der unteren Kante bröckelt der Putz allerdings bereits. Wir haben sämtliche Arbeiten sofort eingestellt und den Raum abgeschlossen.',
      'Zwei Dinge beschäftigen uns besonders: Wie lässt sich die Malerei bis zu einer Untersuchung vor Feuchtigkeit schützen? Und welche Fördermittel kommen für private Eigentümer infrage?',
      'Drei Aufnahmen lege ich bei. Sofern Ihr Terminkalender es zulässt, wären wir für eine Besichtigung noch in diesem Monat ausgesprochen dankbar.',
      'Mit freundlichen Grüßen\nHabiba Slimane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Unter der Farbe kamen Bilder zum Vorschein.',
        distractors: [
          'Unter der Farbe kamen Bilder im Vorschein.',
          'Unter der Farbe Bilder kamen zum Vorschein.',
          'Unter die Farbe kamen Bilder zum Vorschein.',
        ],
        optionsAreGerman: true,
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zum Vorschein kommen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Alt,\nauf dem Dachboden bin ich ___ alte Briefe gestoßen. Wie lassen sie sich am besten ___? Kommt für die Übersetzung eine Förderung ___?\nMit freundlichen Grüßen\nAdnen Triki',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[stoßen auf]].',
      ),
      WritingGap(
        answer: 'aufbewahren',
        distractors: ['aufbewahrt', 'aufzubewahren'],
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[lassen sich … aufbewahren]].',
      ),
      WritingGap(
        answer: 'infrage',
        distractors: ['fraglich', 'gefragt'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[infrage kommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-21',
    titleGerman: 'Verspätete Lieferung erklären',
    title: 'شرح تأخّر التسليم',
    situation: Phrase(
      'Ihre Tischlerei kann eine Einbauküche nicht rechtzeitig liefern. Schreiben Sie dem Kunden, Herrn Rautenberg.',
      'لا تستطيع منجرتك تسليم مطبخ في الموعد. اكتب إلى الزبون السيد [[Rautenberg]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Rautenberg,',
      'der für den 6. Mai zugesagte Einbau Ihrer Küche wird sich leider um zwölf Tage verschieben. Für die Unannehmlichkeiten, die Ihnen dadurch entstehen, bitte ich aufrichtig um Entschuldigung.',
      'Bei der Endkontrolle haben wir festgestellt, dass sich die Eichenplatte leicht verzogen hat. Eine mangelhafte Arbeit möchte ich Ihnen nicht ausliefern, weshalb wir die Platte neu anfertigen.',
      'Dass Sie mit zwei kleinen Kindern kaum ohne Herd auskommen, kann ich als Vater gut nachempfinden.',
      'Schon morgen stellen wir Ihnen daher kostenlos eine Behelfsküche mit zwei Kochplatten und Spüle auf. Darüber hinaus verringert sich der Rechnungsbetrag um acht Prozent. Der neue Termin, Samstag, der 18. Mai, ist verbindlich; meine Mitarbeiter haben sich freiwillig dafür gemeldet.',
      'Für Rückfragen erreichen Sie mich jederzeit persönlich.',
      'Mit freundlichen Grüßen\nNaceur Bouazizi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Für die Unannehmlichkeiten bitte ich um Entschuldigung.',
        distractors: [
          'Sorry, hat halt nicht geklappt.',
          'Dafür kann ich doch nichts!',
          'Seien Sie nicht so ungeduldig.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[um Entschuldigung bitten]].',
      ),
    ],
    message: 'Sehr geehrte Frau Engels,\ndie Fertigstellung wird sich leider ___ eine Woche verschieben. Der neue Termin ist selbstverständlich ___. Als kleine Wiedergutmachung ___ wir Ihnen einen Preisnachlass.\nMit freundlichen Grüßen\nHatem Jaouadi',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['für', 'seit'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich verschieben um]].',
      ),
      WritingGap(
        answer: 'verbindlich',
        distractors: ['verbunden', 'Verbindung'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[der Termin ist verbindlich]].',
      ),
      WritingGap(
        answer: 'gewähren',
        distractors: ['gewährt', 'bewähren'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[wir gewähren Ihnen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-22',
    titleGerman: 'Fehlende Unterstützung im Studium',
    title: 'نقص المتابعة في الدراسة',
    situation: Phrase(
      'Seit Monaten bekommen Sie von Ihrem Betreuer keine Rückmeldung zu Ihrer Doktorarbeit. Schreiben Sie der Leiterin des Graduiertenzentrums, Frau Doktor Vogler.',
      'منذ أشهر لا يعطيك المشرف أيّ ردّ على أطروحتك. اكتب إلى مديرة مركز الدراسات العليا الدكتورة [[Vogler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie, wie sich die Situation auf Ihre Arbeit auswirkt.',
        'بيّن تأثير الوضع في عملك.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Vogler,',
      'in einer heiklen Angelegenheit bitte ich Sie um Rat und zugleich um Vertraulichkeit. Seit Oktober habe ich von meinem Betreuer keine inhaltliche Rückmeldung mehr erhalten.',
      'Drei Kapitel liegen ihm vor, auf fünf Nachfragen kam lediglich eine kurze Vertröstung. Ohne seine Einschätzung kann ich weder die Methode festlegen noch die Verlängerung meines Stipendiums beantragen, die bis zum 30. April eingereicht sein muss.',
      'Ich weiß, dass er neben der Lehre das neue Institut aufbaut, und schätze ihn fachlich außerordentlich. Eine Beschwerde liegt mir fern.',
      'Hilfreich wäre möglicherweise eine zweite Betreuungsperson, die ihn entlastet. Frau Professorin Sahin hat Interesse an meinem Thema signalisiert. Könnten Sie ein klärendes Gespräch zu dritt moderieren?',
      'Für Ihre Einschätzung wäre ich sehr dankbar.',
      'Mit freundlichen Grüßen\nAbir Marzouk',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Ich habe seit Oktober keine Rückmeldung erhalten.',
        distractors: [
          'Mein Betreuer ist stinkfaul.',
          'Er ignoriert mich absichtlich.',
          'So kann man mit Menschen nicht umgehen!',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[keine Rückmeldung erhalten]].',
      ),
    ],
    message: 'Sehr geehrter Herr Professor Rehm,\nohne Ihre Einschätzung ___ ich das Kapitel nicht abschließen. Der Antrag muss bis Freitag eingereicht ___. Könnten Sie mir ein kurzes Gespräch ___?\nMit freundlichen Grüßen\nGhazi Hamrouni',
    gaps: [
      WritingGap(
        answer: 'kann',
        distractors: ['können', 'gekonnt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich kann … abschließen]].',
      ),
      WritingGap(
        answer: 'sein',
        distractors: ['haben', 'worden'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[muss … eingereicht sein]].',
      ),
      WritingGap(
        answer: 'ermöglichen',
        distractors: ['möglich', 'ermöglicht'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnten Sie … ermöglichen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-23',
    titleGerman: 'Verbesserung der Einarbeitung',
    title: 'تحسين تدريب الموظّفين الجدد',
    situation: Phrase(
      'In dem Krankenhaus, in dem Sie arbeiten, kündigen viele neue Pflegekräfte schon nach kurzer Zeit. Schreiben Sie der Pflegedirektorin, Frau Matthiesen.',
      'في المستشفى الذي تعمل فيه يستقيل كثير من الممرّضين الجدد بعد مدّة قصيرة. اكتب إلى مديرة التمريض السيدة [[Matthiesen]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Nennen Sie die Gründe, die Ihnen bekannt sind.',
        'اذكر الأسباب التي تعرفها.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Matthiesen,',
      'innerhalb eines Jahres haben sieben von zwölf neuen Kolleginnen unsere Station wieder verlassen. Diese Zahl hat mich veranlasst, Ihnen zu schreiben.',
      'In Gesprächen wurden mir immer wieder dieselben Gründe genannt: Bereits in der zweiten Woche mussten sie allein Nachtdienste übernehmen, und für Fragen blieb keine Zeit. Wer im Ausland gelernt hat, kämpft zusätzlich mit Abkürzungen, die in keinem Wörterbuch stehen.',
      'Eine sorgfältige Einarbeitung käme allen zugute. Die Patienten wären sicherer, die Stammbelegschaft müsste nicht fortwährend einspringen, und das Haus sparte die beträchtlichen Kosten der Personalsuche.',
      'Ich schlage vor, dass neue Kräfte sechs Wochen lang ausschließlich im Tandem arbeiten. Eine Liste der gängigsten Abkürzungen habe ich bereits zusammengestellt.',
      'Gern erläutere ich Ihnen das Konzept im Gespräch.',
      'Mit freundlichen Grüßen\nRihab Chouikha',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Eine gute Einarbeitung käme allen zugute.',
        distractors: [
          'Eine gute Einarbeitung käme alle zugute.',
          'Eine gute Einarbeitung zugutekäme allen.',
          'Eine gute Einarbeitung kämen allen zugute.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[allen zugutekommen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Loos,\nviele Kollegen mussten in den letzten Wochen kurzfristig ___. Das führt auf Dauer ___ Erschöpfung. Ein fester Bereitschaftsplan könnte Abhilfe ___.\nMit freundlichen Grüßen\nZouhair Ammar',
    gaps: [
      WritingGap(
        answer: 'einspringen',
        distractors: ['eingesprungen', 'einzuspringen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[mussten … einspringen]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[führen zu]].',
      ),
      WritingGap(
        answer: 'schaffen',
        distractors: ['geschaffen', 'zu schaffen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Abhilfe schaffen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-24',
    titleGerman: 'Rückgabe eines Kunstwerks',
    title: 'إعادة عمل فنّي',
    situation: Phrase(
      'Sie haben auf einem Flohmarkt ein Gemälde gekauft und erfahren, dass es einem Museum gestohlen wurde. Schreiben Sie der Direktorin, Frau Steglitz.',
      'اشتريت لوحة من سوق للأشياء القديمة ثم علمت أنها سُرقت من متحف. اكتب إلى المديرة السيدة [[Steglitz]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Schildern Sie, wie Sie zu dem Bild gekommen sind.',
        'احكِ كيف حصلت على اللوحة.',
      ),
      Phrase(
        'Erklären Sie, woran Sie die Herkunft erkannt haben.',
        'اشرح كيف عرفت مصدرها.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Steglitz,',
      'in meinem Flur hängt seit drei Wochen ein kleines Ölgemälde, das aller Wahrscheinlichkeit nach Ihrem Haus gehört.',
      'Erworben habe ich es am 11. August auf dem Trödelmarkt in Bernau für vierzig Euro. Der Verkäufer, ein älterer Herr, gab an, es stamme aus einer Haushaltsauflösung. Eine Quittung wollte er nicht ausstellen, was mich hätte stutzig machen müssen.',
      'Beim Reinigen des Rahmens entdeckte ich auf der Rückseite einen halb abgekratzten Aufkleber mit Ihrem Wappen und der Nummer 1127. Eine Anfrage beim Landeskriminalamt bestätigte, dass die „Fischerin am Abend“ seit 1998 vermisst wird.',
      'Selbstverständlich möchte ich Ihnen das Bild ohne jede Gegenleistung zurückgeben. Am liebsten brächte ich es persönlich vorbei. Einen Wunsch hätte ich allerdings: es einmal an seinem richtigen Platz zu sehen.',
      'Mit freundlichen Grüßen\nTawfik Saidane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das hätte mich stutzig machen müssen.',
        distractors: [
          'Das hätte mich stutzig gemacht müssen.',
          'Das hätte mir stutzig machen müssen.',
          'Das müsste mich stutzig machen haben.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte … machen müssen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kommissar Bode,\nder Verkäufer gab an, das Rad ___ aus einer Erbschaft. Erst später fiel mir die eingeritzte Nummer ___. Ich bin gern bereit, meine Aussage schriftlich zu ___.\nMit freundlichen Grüßen\nMeher Zayani',
    gaps: [
      WritingGap(
        answer: 'stamme',
        distractors: ['stammen', 'gestammt'],
        explanation: 'في الكلام المنقول نستعمل [[Konjunktiv I]]: [[er gab an, das Rad stamme …]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'ein'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[fiel mir … auf]].',
      ),
      WritingGap(
        answer: 'bestätigen',
        distractors: ['bestätigt', 'Bestätigung'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereit, … zu bestätigen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-25',
    titleGerman: 'Vorschlag für ein Homeoffice-Modell',
    title: 'اقتراح نظام للعمل عن بعد',
    situation: Phrase(
      'Ihre Firma will alle Beschäftigten an fünf Tagen ins Büro zurückholen. Sie vertreten Ihre Abteilung. Schreiben Sie dem Geschäftsführer, Herrn Landgraf.',
      'تريد شركتك أن يعود كل الموظّفين إلى المكتب خمسة أيام. أنت ممثّل قسمك. اكتب إلى المدير العامّ السيد [[Landgraf]].',
    ),
    points: [
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Landgraf,',
      'Ihre Sorge, dass der Zusammenhalt unter der räumlichen Trennung leidet, teilen in unserer Abteilung viele. Spontane Gespräche am Kaffeeautomaten ersetzt keine Videokonferenz.',
      'Eine tägliche Präsenzpflicht hätte jedoch Folgen, die kaum in Ihrem Sinne sein dürften. Frau Yıldız, unsere beste Programmiererin, pendelt aus Celle. Sie hat bereits angedeutet, dass sie sich in diesem Fall umorientieren müsste, und sie ist nicht die Einzige.',
      'Eine ausgewogene Lösung verbände beide Anliegen: Das Unternehmen behielte erfahrene Kräfte und könnte eine Etage untervermieten, die Beschäftigten blieben flexibel.',
      'Konkret regen wir zwei gemeinsame Bürotage pro Woche an, dienstags und donnerstags, an denen sämtliche Besprechungen stattfinden. Nach sechs Monaten würden wir die Ergebnisse gemeinsam auswerten.',
      'Dürfen wir Ihnen die Zahlen dazu vorstellen?',
      'Mit freundlichen Grüßen\nNadia Khelil',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Ihre Sorge teilen wir, eine Pflicht hätte jedoch Nachteile.',
        distractors: [
          'Ihre Sorge ist völlig unbegründet.',
          'Kontrolle ist wohl Ihr Hobby.',
          'Ihre Sorge teilen wir, deshalb teilen wir sie nicht.',
        ],
        optionsAreGerman: true,
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[Ihre Sorge teilen wir, … jedoch]].',
      ),
    ],
    message: 'Sehr geehrte Frau Vorstandsvorsitzende Rauh,\nviele Beschäftigte haben ___, dass sie den Betrieb verlassen könnten. Eine flexible Lösung läge auch in Ihrem ___. Die Ergebnisse ließen sich nach einem halben Jahr ___.\nMit freundlichen Grüßen\nLamjed Ouali',
    gaps: [
      WritingGap(
        answer: 'angedeutet',
        distractors: ['andeuten', 'gedeutet an'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sie haben angedeutet]].',
      ),
      WritingGap(
        answer: 'Interesse',
        distractors: ['interessiert', 'Interessen'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[in Ihrem Interesse]].',
      ),
      WritingGap(
        answer: 'auswerten',
        distractors: ['ausgewertet', 'auszuwerten'],
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließen sich … auswerten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-26',
    titleGerman: 'Unfaire Notenvergabe',
    title: 'علامات غير عادلة',
    situation: Phrase(
      'Ihre Hausarbeit an der Universität wurde schlecht bewertet, und die Begründung überzeugt Sie nicht. Schreiben Sie der Dozentin, Frau Doktor Imhof.',
      'قُيّم بحثك الجامعي بعلامة ضعيفة ولم يقنعك التعليل. اكتب إلى المدرّسة الدكتورة [[Imhof]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase('Räumen Sie eine eigene Schwäche ein.', 'اعترف بنقطة ضعف عندك.'),
      Phrase(
        'Erklären Sie, welche Begründung Sie nicht überzeugt.',
        'اشرح أيّ تعليل لم يقنعك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Imhof,',
      'für die ausführlichen Anmerkungen zu meiner Hausarbeit über Märchen im Vergleich danke ich Ihnen. Aus Ihrem Seminar habe ich außerordentlich viel mitgenommen.',
      'Die Kritik an der zu knappen Einleitung nehme ich an. Hier hätte ich die Fragestellung deutlicher herausarbeiten müssen.',
      'Weniger einleuchtend ist für mich der Hinweis, es fehle an aktueller Forschungsliteratur. Von den neunzehn angeführten Titeln sind elf in den letzten fünf Jahren erschienen, darunter zwei auf Arabisch. Womöglich wurden diese übersehen, da sie in einem gesonderten Verzeichnis auf Seite 24 stehen.',
      'Ich möchte Sie daher bitten, diesen Punkt noch einmal zu prüfen. Alternativ könnte ich die Einleitung überarbeiten und die Arbeit erneut einreichen, falls die Prüfungsordnung dies zulässt.',
      'Ihre Sprechstunde besuche ich gern.',
      'Mit freundlichen Grüßen\nMalek Chatti',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Hier hätte ich deutlicher sein müssen.',
        distractors: [
          'Hier hätte ich deutlicher gemusst sein.',
          'Hier ich hätte deutlicher sein müssen.',
          'Hier habe ich deutlicher sein gemüsst.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte … sein müssen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Laub,\nIhre Kritik am Aufbau nehme ich gern ___. An aktuellen Quellen fehlt ___ meiner Arbeit jedoch nicht. Wäre es möglich, die Bewertung erneut zu ___?\nMit freundlichen Grüßen\nHazem Dridi',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['ab', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich nehme … an]].',
      ),
      WritingGap(
        answer: 'es',
        distractors: ['das', 'ihm'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[es fehlt an]].',
      ),
      WritingGap(
        answer: 'prüfen',
        distractors: ['geprüft', 'prüft'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[möglich sein, … zu prüfen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-27',
    titleGerman: 'Einspruch gegen einen Bescheid',
    title: 'اعتراض على قرار إداري',
    situation: Phrase(
      'Ihr Antrag auf Anerkennung Ihres Berufsabschlusses wurde abgelehnt. Schreiben Sie dem zuständigen Referatsleiter, Herrn Bachmann.',
      'رُفض طلب الاعتراف بشهادتك المهنية. اكتب إلى رئيس المصلحة المسؤول السيد [[Bachmann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Begründen Sie, warum Sie die Entscheidung für falsch halten.',
        'علّل لماذا ترى القرار خاطئاً.',
      ),
      Phrase(
        'Schlagen Sie einen Weg vor, die fehlenden Nachweise zu erbringen.',
        'اقترح طريقة لتقديم الإثباتات الناقصة.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Bachmann,',
      'gegen den Bescheid vom 3. Juni, mit dem mein Antrag auf Anerkennung als Elektroniker abgelehnt wurde, lege ich hiermit fristgerecht Einspruch ein.',
      'In der Begründung heißt es, meine Ausbildung habe keinen praktischen Teil enthalten. Das trifft nicht zu. Laut dem beigefügten Studienplan umfasste sie 1.400 Werkstattstunden. In der ersten Übersetzung war das Wort irrtümlich mit „Übungsstunden“ wiedergegeben worden; eine berichtigte Fassung liegt nun bei.',
      'Sollten dennoch Zweifel bestehen, wäre ich bereit, meine Kenntnisse in einer praktischen Prüfung oder während eines Anpassungslehrgangs nachzuweisen. Mein derzeitiger Arbeitgeber würde mich dafür freistellen.',
      'Ich bitte Sie um eine erneute Prüfung sowie um eine Eingangsbestätigung. Da mein Arbeitsvertrag davon abhängt, wäre ich für eine zügige Bearbeitung dankbar.',
      'Mit freundlichen Grüßen\nChaker Msakni',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Gegen den Bescheid lege ich Einspruch ein.',
        distractors: [
          'Gegen dem Bescheid lege ich Einspruch ein.',
          'Gegen den Bescheid ich lege Einspruch ein.',
          'Gegen den Bescheid einlege ich Einspruch.',
        ],
        optionsAreGerman: true,
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[Einspruch einlegen gegen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Regierungsrätin Thoma,\ndie Angabe im Bescheid trifft leider nicht ___. Eine berichtigte Übersetzung liegt diesem Schreiben ___. Ich bin bereit, meine Kenntnisse in einer Prüfung ___.\nMit freundlichen Grüßen\nIlhem Bouraoui',
    gaps: [
      WritingGap(
        answer: 'zu',
        distractors: ['an', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[trifft … zu]].',
      ),
      WritingGap(
        answer: 'bei',
        distractors: ['an', 'vor'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[liegt … bei]].',
      ),
      WritingGap(
        answer: 'nachzuweisen',
        distractors: ['nachweisen', 'zu nachweisen'],
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[nachzuweisen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-28',
    titleGerman: 'Kritik an einer Werbekampagne',
    title: 'نقد حملة إعلانية',
    situation: Phrase(
      'Die Firma, bei der Sie arbeiten, plant eine Werbung, die ältere Menschen lächerlich macht. Schreiben Sie der Marketingleiterin, Frau Sperling.',
      'تخطّط شركتك لإعلان يسخر من كبار السنّ. اكتب إلى مديرة التسويق السيدة [[Sperling]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Erklären Sie, was Sie an der Werbung stört.',
        'اشرح ما يزعجك في الإعلان.',
      ),
      Phrase(
        'Weisen Sie auf mögliche Folgen für die Firma hin.',
        'نبّه إلى النتائج الممكنة على الشركة.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Sperling,',
      'vielen Dank, dass Sie die neue Kampagne vorab allen Abteilungen gezeigt haben. Die Farben und die Musik finde ich ausgesprochen gelungen.',
      'Bedenken habe ich dagegen beim zweiten Film. Darin hält ein Großvater das Smartphone verkehrt herum ans Ohr, während die Enkel sich vor Lachen biegen. Die Szene soll witzig sein, stellt jedoch eine ganze Generation als hilflos dar.',
      'Abgesehen davon, dass ich dies für respektlos halte, könnte es uns schaden: Laut unserer eigenen Statistik sind vier von zehn Käufern älter als sechzig. In den sozialen Netzwerken verbreitet sich Empörung bekanntlich rasch.',
      'Wie wäre es, die Rollen umzukehren? Der Großvater löst mühelos, woran die Jugendlichen scheitern. Lachen dürften die Zuschauer weiterhin, nur eben mit ihm.',
      'Mit freundlichen Grüßen\nAnouar Laroussi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Die Szene stellt ältere Menschen als hilflos dar.',
        distractors: [
          'Die Szene ist einfach nur peinlich und dumm.',
          'Wer hat sich denn diesen Unsinn ausgedacht?',
          'Sie mögen wohl keine alten Leute.',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[jemanden als hilflos darstellen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kreativdirektor Pohl,\nim ersten Entwurf werden Köche leider ___ dumm dargestellt. Abgesehen ___, dass dies verletzend ist, könnte es Kunden kosten. Vielleicht ließen sich die Rollen einfach ___.\nMit freundlichen Grüßen\nOlfa Trabelsi',
    gaps: [
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'für'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[als dumm darstellen]].',
      ),
      WritingGap(
        answer: 'davon',
        distractors: ['damit', 'daran'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[abgesehen davon, dass]].',
      ),
      WritingGap(
        answer: 'umkehren',
        distractors: ['umgekehrt', 'umzukehren'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließen sich … umkehren]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-29',
    titleGerman: 'Ehrenamt neu organisieren',
    title: 'إعادة تنظيم العمل التطوّعي',
    situation: Phrase(
      'Sie koordinieren Freiwillige in einer Kleiderkammer, die überlastet sind. Schreiben Sie dem Vorsitzenden des Trägervereins, Herrn Pastor Lüders.',
      'تنسّق عمل متطوّعين مرهقين في مخزن ملابس خيري. اكتب إلى رئيس الجمعية المسؤولة السيد [[Lüders]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie die Lage der Freiwilligen.',
        'صف وضع المتطوّعين.',
      ),
      Phrase(
        'Erklären Sie, was ohne Veränderungen passieren würde.',
        'اشرح ماذا سيحدث دون تغيير.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Pastor Lüders,',
      'im Namen der vierzehn Freiwilligen unserer Kleiderkammer wende ich mich mit einem dringenden Anliegen an Sie.',
      'Die Zahl der Besucher hat sich seit dem Frühjahr verdoppelt, während drei Helferinnen aus Altersgründen aufgehört haben. An manchen Samstagen stehen zwei Personen hundertzwanzig Bedürftigen gegenüber. Hinzu kommen Säcke voller unbrauchbarer Spenden, deren Entsorgung uns ganze Abende kostet.',
      'Bliebe alles beim Alten, müssten wir die Öffnungszeiten spätestens im Herbst halbieren. Getroffen würden ausgerechnet jene, die auf uns angewiesen sind.',
      'Wir schlagen daher vor, für die Koordination eine Teilzeitstelle zu schaffen, für die der Landkreis Zuschüsse vergibt. Außerdem sollten Spenden nur noch nach Anmeldung entgegengenommen werden. Einen Antragsentwurf habe ich vorbereitet.',
      'Für ein baldiges Treffen wären wir dankbar.',
      'Mit freundlichen Grüßen\nJalila Kammoun',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Bliebe alles gleich, müssten wir schließen.',
        distractors: [
          'Bliebe alles gleich, wir müssten schließen.',
          'Alles bliebe gleich, müssten wir schließen.',
          'Wenn bliebe alles gleich, müssten wir schließen.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[bliebe …, müssten …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Dekanin Ohm,\ndie Zahl der Anfragen hat sich ___ Januar verdoppelt. Ohne weitere Hilfe ___ wir das Angebot einschränken. Zuschüsse müssen bis Ende des Monats ___ werden.\nMit freundlichen Grüßen\nNoômen Feki',
    gaps: [
      WritingGap(
        answer: 'seit',
        distractors: ['vor', 'ab dem'],
        explanation:
            'بعد [[seit]] يأتي [[Dativ]]، والفعل في المضارع: [[seit Januar]].',
      ),
      WritingGap(
        answer: 'müssten',
        distractors: ['müsstet', 'gemusst'],
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[ohne Hilfe müssten wir …]].',
      ),
      WritingGap(
        answer: 'beantragt',
        distractors: ['beantragen', 'Antrag'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müssen … beantragt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-30',
    titleGerman: 'Umzug des Büros',
    title: 'انتقال المكتب',
    situation: Phrase(
      'Ihr Unternehmen zieht an den Stadtrand. Viele Kollegen sind beunruhigt. Schreiben Sie als Teamsprecher der Leiterin der Verwaltung, Frau Hollmann.',
      'تنتقل شركتك إلى طرف المدينة وكثير من الزملاء قلقون. اكتب بصفتك متحدّثاً باسم الفريق إلى مديرة الإدارة السيدة [[Hollmann]].',
    ),
    points: [
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase(
        'Geben Sie die Sorgen der Belegschaft wieder.',
        'انقل مخاوف الموظّفين.',
      ),
      Phrase('Stellen Sie zwei Fragen zur Planung.', 'اطرح سؤالين عن التخطيط.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Hollmann,',
      'dass die Mieten in der Innenstadt einen Umzug nahelegen, leuchtet uns ein. Auch auf die hellen Räume, die Sie uns gezeigt haben, freuen sich viele.',
      'Gleichwohl herrscht Verunsicherung. Der neue Standort ist mit dem Bus nur stündlich zu erreichen, und nach 19 Uhr fährt gar keiner mehr. Vier Kolleginnen wüssten nicht, wie sie ihre Kinder rechtzeitig abholen sollen.',
      'Uns beschäftigen vor allem zwei Fragen: Wird es für Beschäftigte ohne Auto einen Zubringer geben? Und bleiben die bisherigen Gleitzeitregelungen bestehen?',
      'Als Übergangslösung könnten Fahrgemeinschaften gebildet und vergünstigt mit Parkplätzen versorgt werden. Ferner bitten wir Sie um eine Informationsveranstaltung, bevor die Arbeitsplätze verteilt werden. Gern sammeln wir im Vorfeld die Fragen des Teams.',
      'Mit freundlichen Grüßen\nTarek Mhadhbi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Standort ist nur mit dem Bus zu erreichen.',
        distractors: [
          'Der Standort ist nur mit dem Bus erreichen.',
          'Der Standort hat nur mit dem Bus zu erreichen.',
          'Der Standort ist nur mit den Bus zu erreichen.',
        ],
        optionsAreGerman: true,
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[ist … zu erreichen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Prokurist Weidner,\ndie Gründe für den Umzug leuchten uns ___. Dennoch ___ im Team große Unsicherheit. Wir bitten Sie, uns frühzeitig ___ weitere Schritte zu informieren.\nMit freundlichen Grüßen\nSamah Ben Hassine',
    gaps: [
      WritingGap(
        answer: 'ein',
        distractors: ['auf', 'zu'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[leuchten uns ein]].',
      ),
      WritingGap(
        answer: 'herrscht',
        distractors: ['herrschen', 'geherrscht'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Unsicherheit herrscht]].',
      ),
      WritingGap(
        answer: 'über',
        distractors: ['von', 'an'],
        explanation: 'موضوع الكلام بعد [[sprechen]] يأتي مع [[über]] و[[Akkusativ]]: [[informieren über]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-31',
    titleGerman: 'Gefährliche Kreuzung',
    title: 'تقاطع خطير',
    situation: Phrase(
      'An einer Kreuzung nahe einer Grundschule kommt es immer wieder zu Unfällen. Schreiben Sie dem Verkehrsdezernenten, Herrn Asmus.',
      'تقع حوادث متكرّرة عند تقاطع قرب مدرسة ابتدائية. اكتب إلى مسؤول المرور السيد [[Asmus]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie die Gefahr anhand konkreter Beobachtungen.',
        'صف الخطر بملاحظات محدّدة.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Asmus,',
      'an der Kreuzung Gartenstraße und Mühlenweg wurde am Dienstag ein siebenjähriger Junge angefahren. Es war der dritte Unfall in diesem Jahr, und wir Eltern möchten nicht auf den vierten warten.',
      'Drei Mütter haben eine Woche lang gezählt: Zwischen 7:30 und 8 Uhr überqueren durchschnittlich neunzig Kinder die Fahrbahn. Parkende Lieferwagen versperren die Sicht, und jedes dritte Auto fährt deutlich schneller als die erlaubten dreißig Kilometer pro Stunde.',
      'Dass eine Ampel hohe Kosten verursacht und langwierig geplant werden muss, verstehen wir.',
      'Kurzfristig würden ein Zebrastreifen, ein Halteverbot vor der Einmündung und zwei Tempoanzeigen genügen. Bis dahin stellen wir freiwillige Schulweghelfer, sofern die Stadt sie schult und versichert.',
      'Unser Protokoll liegt bei. Wann dürfen wir mit einem Ortstermin rechnen?',
      'Mit freundlichen Grüßen\nHanen Abdelkefi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Parkende Wagen versperren die Sicht.',
        distractors: [
          'Geparkte habende Wagen versperren die Sicht.',
          'Parkend Wagen versperren die Sicht.',
          'Parkenden Wagen versperren die Sicht.',
        ],
        optionsAreGerman: true,
        explanation: 'اسم الفاعل أو المفعول قبل الاسم يأخذ نهاية الصفة: [[parkende Wagen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Baudezernentin Kroll,\nan der Haltestelle ___ es immer wieder zu gefährlichen Situationen. Eine zusätzliche Lampe würde schon viel ___. Wann können wir mit einer Antwort ___?\nMit freundlichen Grüßen\nRiadh Slama',
    gaps: [
      WritingGap(
        answer: 'kommt',
        distractors: ['kommen', 'gekommen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[es kommt zu Situationen]].',
      ),
      WritingGap(
        answer: 'bewirken',
        distractors: ['bewirkt', 'wirken zu'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … bewirken]].',
      ),
      WritingGap(
        answer: 'rechnen',
        distractors: ['gerechnet', 'zu rechnen'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[rechnen mit]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-32',
    titleGerman: 'Ablehnung einer Beförderung',
    title: 'رفض ترقية',
    situation: Phrase(
      'Ihre Vorgesetzte, Frau Doktor Winter, bietet Ihnen die Leitung einer Filiale in Rostock an. Sie möchten nicht annehmen. Schreiben Sie ihr.',
      'تعرض عليك مديرتك الدكتورة [[Winter]] إدارة فرع في روستوك، وأنت لا تريد القبول. اكتب إليها.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie, dass Sie weiterhin gern für die Firma arbeiten.',
        'بيّن أنك ما زلت تحبّ العمل في الشركة.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Winter,',
      'Ihr Angebot, die Filiale in Rostock zu übernehmen, ehrt mich außerordentlich. Ich habe mir die Entscheidung nicht leicht gemacht und zehn Tage lang mit meiner Familie darüber beraten.',
      'Dennoch muss ich ablehnen. Mein Vater ist an Parkinson erkrankt, und seine Betreuung teile ich mir mit meiner Schwester. Aus fünfhundert Kilometern Entfernung ließe sich das nicht bewältigen.',
      'Mit meiner Verbundenheit zum Unternehmen hat das nichts zu tun. Nach wie vor komme ich jeden Morgen gern hierher, und neue Aufgaben reizen mich durchaus.',
      'Denkbar wäre, dass ich die neue Leitung in den ersten Monaten von hier aus berate und einmal im Monat nach Rostock reise. Auch die Schulung des dortigen Teams würde ich gern übernehmen.',
      'Ich hoffe auf Ihr Verständnis.',
      'Mit freundlichen Grüßen\nHafedh Boukadida',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Ihr Angebot ehrt mich, dennoch muss ich ablehnen.',
        distractors: [
          'Nö, darauf habe ich keine Lust.',
          'Rostock? Niemals!',
          'Suchen Sie sich bitte einen anderen Dummen.',
        ],
        optionsAreGerman: true,
        explanation: '[[dennoch]] لعكس المتوقّع، وبعدها الفعل مباشرة: [[dennoch muss ich …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Direktor Blume,\ndiese Entscheidung habe ich mir nicht leicht ___. Aus familiären Gründen kann ich die Stelle nicht ___. Bei der Einarbeitung würde ich gern ___.\nMit freundlichen Grüßen\nNour Zarrouk',
    gaps: [
      WritingGap(
        answer: 'gemacht',
        distractors: ['machen', 'getan'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe es mir nicht leicht gemacht]].',
      ),
      WritingGap(
        answer: 'annehmen',
        distractors: ['angenommen', 'anzunehmen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann … annehmen]].',
      ),
      WritingGap(
        answer: 'mitwirken',
        distractors: ['mitgewirkt', 'mitzuwirken'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … mitwirken]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-33',
    titleGerman: 'Kundin mit berechtigter Kritik',
    title: 'زبونة نقدها في محلّه',
    situation: Phrase(
      'Sie leiten ein kleines Hotel. Eine Gästin, Frau Hallstein, hat sich über Sauberkeit und Personal beschwert, größtenteils zu Recht. Schreiben Sie ihr.',
      'تدير فندقاً صغيراً. اشتكت نزيلة هي السيدة [[Hallstein]] من النظافة والعاملين، وهي محقّة في معظم شكواها. اكتب إليها.',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase(
        'Gehen Sie auf die einzelnen Kritikpunkte ein.',
        'ردّ على نقاط النقد واحدة واحدة.',
      ),
      Phrase(
        'Erklären Sie, was Sie bereits geändert haben.',
        'اشرح ما غيّرته حتى الآن.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Hallstein,',
      'Ihr Brief hat mich betroffen gemacht, denn der Aufenthalt, den Sie schildern, entspricht in keiner Weise unserem Anspruch. Bitte nehmen Sie meine aufrichtige Entschuldigung an.',
      'Dass Ihr Badezimmer bei der Ankunft nicht gereinigt war, ist unentschuldbar. Auch der gereizte Ton an der Rezeption hätte nicht vorkommen dürfen. Lediglich beim Lärm der Baustelle waren uns die Hände gebunden, darauf hätten wir Sie allerdings vorab hinweisen müssen.',
      'Inzwischen wird jedes Zimmer vor der Übergabe von einer zweiten Person kontrolliert. Zudem haben wir die Rezeption abends doppelt besetzt.',
      'Den Preis für die erste Nacht habe ich Ihnen heute zurücküberwiesen. Darüber hinaus würde ich Sie gern zu einem kostenlosen Wochenende einladen, damit Sie uns von unserer besseren Seite erleben.',
      'Mit freundlichen Grüßen\nFedia Mokrani',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das hätte nicht vorkommen dürfen.',
        distractors: [
          'Das hätte nicht vorgekommen dürfen.',
          'Das hätte nicht dürfen vorkommen.',
          'Das hat nicht vorkommen gedurft.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte nicht vorkommen dürfen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Lassen,\ndie von Ihnen geschilderten Mängel wurden inzwischen ___. Leider waren uns bei der Verspätung die Hände ___. Den Betrag erhalten Sie in den nächsten Tagen ___.\nMit freundlichen Grüßen\nAymen Jendoubi',
    gaps: [
      WritingGap(
        answer: 'behoben',
        distractors: ['beheben', 'gehoben an'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurden … behoben]].',
      ),
      WritingGap(
        answer: 'gebunden',
        distractors: ['binden', 'verbunden'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[jemandem sind die Hände gebunden]].',
      ),
      WritingGap(
        answer: 'zurück',
        distractors: ['hin', 'vor'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[Sie erhalten … zurück]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-34',
    titleGerman: 'Forschungspartner gesucht',
    title: 'البحث عن شريك في مشروع بحث',
    situation: Phrase(
      'Sie arbeiten an einem Projekt über Olivenbäume und Trockenheit und suchen ein Labor als Partner. Schreiben Sie der Institutsleiterin, Frau Professorin Eichler.',
      'تعمل في مشروع عن أشجار الزيتون والجفاف وتبحث عن مختبر شريك. اكتب إلى مديرة المعهد الأستاذة [[Eichler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie das Projekt in wenigen Sätzen.',
        'صف المشروع في جمل قليلة.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Professorin Eichler,',
      'mit großem Interesse habe ich Ihren Aufsatz über die Wasseraufnahme von Obstbäumen gelesen. Er berührt genau die Frage, an der unsere Arbeitsgruppe in Sfax seit drei Jahren forscht.',
      'Wir untersuchen, weshalb einzelne alte Olivensorten selbst nach zwei regenlosen Jahren noch Früchte tragen. Beobachtet haben wir bislang 340 Bäume an elf Standorten. Für die Analyse der Wurzelproben fehlen uns allerdings die Geräte, über die Ihr Labor verfügt.',
      'Aus einer Kooperation könnten beide Seiten Nutzen ziehen: Wir brächten eine einzigartige Sammlung und langjährige Messreihen ein, Sie die technische Ausstattung. Veröffentlichungen würden selbstverständlich gemeinsam verantwortet.',
      'Wären Sie zu einem ersten Gespräch per Video bereit? Eine Zusammenfassung unserer Daten füge ich bei.',
      'Mit freundlichen Grüßen\nDr. Saber Ghorbel',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Uns fehlen die Geräte, über die Ihr Labor verfügt.',
        distractors: [
          'Uns fehlen die Geräte, die Ihr Labor verfügt über.',
          'Uns fehlen die Geräte, über denen Ihr Labor verfügt.',
          'Uns fehlen die Geräte, über die verfügt Ihr Labor.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[die Geräte, über die … verfügt]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Moos,\nvon einer Zusammenarbeit könnten beide Seiten ___. Die Kosten würden wir uns ___. Wären Sie ___ einem ersten Treffen bereit?\nMit freundlichen Grüßen\nDr. Hager Selmi',
    gaps: [
      WritingGap(
        answer: 'profitieren',
        distractors: ['profitiert', 'zu profitieren'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnten … profitieren]].',
      ),
      WritingGap(
        answer: 'teilen',
        distractors: ['geteilt', 'zu teilen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wir würden uns … teilen]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['für', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[bereit sein zu]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-35',
    titleGerman: 'Austritt aus einem Projekt',
    title: 'الانسحاب من مشروع',
    situation: Phrase(
      'Sie sind Mitglied einer Bürgerinitiative, deren Ton Ihnen zu aggressiv geworden ist. Schreiben Sie der Sprecherin, Frau Ruprecht.',
      'أنت عضو في مبادرة مواطنين صار أسلوبها عدوانياً جداً في رأيك. اكتب إلى المتحدّثة السيدة [[Ruprecht]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Begründen Sie, warum Sie Ihre Mitarbeit beenden.',
        'علّل لماذا تنهي مشاركتك.',
      ),
      Phrase(
        'Machen Sie deutlich, dass Sie das Ziel weiterhin unterstützen.',
        'وضّح أنك ما زلت تؤيّد الهدف.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Ruprecht,',
      'was wir in anderthalb Jahren für den Erhalt des Auwalds erreicht haben, erfüllt mich mit Stolz. Ihrem unermüdlichen Einsatz ist das in hohem Maße zu verdanken.',
      'Umso schwerer fällt mir der Entschluss, mich aus dem Sprecherkreis zurückzuziehen. In den jüngsten Flugblättern wird die Bürgermeisterin persönlich herabgesetzt, und vorige Woche wurde sogar ihre Privatadresse verbreitet. Damit möchte ich meinen Namen nicht verbinden.',
      'Am Anliegen selbst hat sich für mich nichts geändert. Den Wald halte ich nach wie vor für unersetzlich.',
      'Ich rate dringend dazu, die Adresse zu entfernen und sich öffentlich zu entschuldigen. Sollte die Gruppe zu einem sachlichen Umgang zurückfinden, stehe ich für Baumzählungen und Führungen gern wieder bereit. Die Vereinskasse übergebe ich geordnet.',
      'Mit freundlichen Grüßen\nMonia Jemai',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'In den Flugblättern wird eine Person herabgesetzt.',
        distractors: [
          'Ihr seid alle völlig durchgeknallt.',
          'Die Flugblätter hat wohl ein Kind geschrieben.',
          'Sie haben den Verstand verloren.',
        ],
        optionsAreGerman: true,
        explanation:
            'النقد الموضوعي يصف الوقائع بلا اتّهام: [[wird … herabgesetzt]].',
      ),
    ],
    message: 'Sehr geehrter Herr Vorsitzender Fink,\naus dem Vorstand möchte ich mich zum Jahresende ___. An meiner Unterstützung für den Verein ___ das nichts. Alle Unterlagen übergebe ich vollständig ___ meine Nachfolgerin.\nMit freundlichen Grüßen\nKhalil Souissi',
    gaps: [
      WritingGap(
        answer: 'zurückziehen',
        distractors: ['zurückgezogen', 'zurückzuziehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte mich zurückziehen]].',
      ),
      WritingGap(
        answer: 'ändert',
        distractors: ['ändern', 'geändert'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[das ändert nichts an]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['für', 'bei'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[übergeben an]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-36',
    titleGerman: 'Honorar noch nicht bezahlt',
    title: 'أجر لم يُدفع بعد',
    situation: Phrase(
      'Sie haben für eine Agentur Fotos gemacht. Trotz einer Mahnung wurde Ihre Rechnung nicht bezahlt. Schreiben Sie dem Inhaber, Herrn Tesche.',
      'التقطت صوراً لوكالة ولم تُدفع فاتورتك رغم تذكير. اكتب إلى المالك السيد [[Tesche]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Fassen Sie die bisherigen Ereignisse zusammen.',
        'لخّص ما حدث حتى الآن.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Tesche,',
      'die Zusammenarbeit bei den Aufnahmen für das Weingut habe ich in angenehmer Erinnerung, und es freut mich, dass die Bilder inzwischen auf Plakaten im ganzen Tal hängen.',
      'Meine Rechnung vom 2. September über 1.860 Euro ist hingegen weiterhin offen. Auf die Zahlungserinnerung vom 10. Oktober habe ich keine Antwort erhalten, telefonisch wurde mir zweimal ein Rückruf zugesagt, der ausblieb.',
      'Als Selbstständige muss ich Reisekosten und Technik vorstrecken. Inzwischen kann ich deshalb meine eigene Miete nur mit Mühe aufbringen.',
      'Ich bitte Sie, den Betrag bis zum 25. November zu überweisen. Sollten Sie sich in einem Engpass befinden, wäre ich mit zwei Raten einverstanden, sofern wir dies schriftlich festhalten. Rechtliche Schritte würde ich uns beiden gern ersparen.',
      'Mit freundlichen Grüßen\nLilia Gasmi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'Auf meine Erinnerung habe ich keine Antwort erhalten.',
        distractors: [
          'Sie sind ein Betrüger!',
          'Typisch Agentur, nur große Töne.',
          'Zahlen Sie, sonst passiert was!',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[keine Antwort erhalten]].',
      ),
    ],
    message: 'Sehr geehrte Frau Kellermann,\nmeine Rechnung vom 3. Mai ist noch immer ___. Der zugesagte Rückruf ist leider ___. Eine Zahlung in zwei Raten sollten wir schriftlich ___.\nMit freundlichen Grüßen\nAmine Bouhlel',
    gaps: [
      WritingGap(
        answer: 'offen',
        distractors: ['geöffnet', 'öffentlich'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[eine offene Rechnung]].',
      ),
      WritingGap(
        answer: 'ausgeblieben',
        distractors: ['ausbleiben', 'geblieben aus'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist … ausgeblieben]].',
      ),
      WritingGap(
        answer: 'festhalten',
        distractors: ['festgehalten', 'festzuhalten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollten … festhalten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-37',
    titleGerman: 'Fortbildung für die ganze Abteilung',
    title: 'تكوين للقسم كلّه',
    situation: Phrase(
      'In Ihrer Behörde häufen sich Konflikte mit verärgerten Bürgern. Schreiben Sie der Amtsleiterin, Frau Doktor Seidel.',
      'تكثر في إدارتك المشكلات مع مواطنين غاضبين. اكتب إلى المديرة الدكتورة [[Seidel]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Nennen Sie ein Beispiel.', 'اذكر مثالاً.'),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Seidel,',
      'in den vergangenen Monaten sind die Gespräche am Schalter spürbar rauer geworden. Im Namen der Abteilung möchte ich Ihnen deshalb einen Vorschlag unterbreiten.',
      'Erst am Montag schlug ein Mann mit der Faust gegen die Scheibe, weil ihm zum dritten Mal ein anderes Formular genannt worden war. Unsere jüngste Kollegin hat danach eine Stunde geweint. Dabei war seine Verärgerung in der Sache durchaus verständlich.',
      'Ein Lehrgang in Gesprächsführung würde uns helfen, solche Situationen früher zu entschärfen. Die Bürger fühlten sich ernst genommen, und der Krankenstand ginge vermutlich zurück.',
      'Die Akademie in Hannover bietet zweitägige Kurse direkt am Arbeitsplatz an. Teilten wir uns in zwei Gruppen, bliebe der Schalter durchgehend geöffnet. Ein Angebot habe ich bereits eingeholt.',
      'Mit freundlichen Grüßen\nKaïs Mahjoub',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Teilten wir uns auf, bliebe der Schalter offen.',
        distractors: [
          'Teilten wir uns auf, der Schalter bliebe offen.',
          'Wir teilten uns auf, bliebe der Schalter offen.',
          'Würden teilten wir uns auf, bliebe der Schalter offen.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[teilten wir uns auf, bliebe …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Amtsrat Fromm,\nich möchte Ihnen einen Vorschlag ___. Viele Bürger fühlen sich nicht ernst ___. Ein Angebot der Akademie habe ich bereits ___.\nMit freundlichen Grüßen\nOlfa Rebai',
    gaps: [
      WritingGap(
        answer: 'unterbreiten',
        distractors: ['unterbreitet', 'unterzubreiten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … unterbreiten]].',
      ),
      WritingGap(
        answer: 'genommen',
        distractors: ['nehmen', 'zu nehmen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[sich ernst genommen fühlen]].',
      ),
      WritingGap(
        answer: 'eingeholt',
        distractors: ['einholen', 'geholt ein'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[ich habe … eingeholt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-38',
    titleGerman: 'Ausfall eines Konzerts',
    title: 'إلغاء حفل موسيقي',
    situation: Phrase(
      'Sie leiten ein kleines Festival. Ein bereits ausverkauftes Konzert muss ausfallen. Schreiben Sie der wichtigsten Förderin, Frau Baronin Hohenfels.',
      'تدير مهرجاناً صغيراً. يجب إلغاء حفل بيعت كل تذاكره. اكتب إلى أهمّ داعمة للمهرجان السيدة [[Hohenfels]].',
    ),
    points: [
      Phrase('Entschuldigen Sie sich.', 'اعتذر.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Erklären Sie, was mit den verkauften Karten geschieht.',
        'اشرح ما سيحدث للتذاكر المباعة.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Baronin Hohenfels,',
      'zu meinem größten Bedauern muss ich Ihnen mitteilen, dass das Eröffnungskonzert am 12. Juni nicht stattfinden kann. Ich entschuldige mich dafür umso mehr, als Sie es erst ermöglicht haben.',
      'Die Pianistin hat sich gestern bei einem Sturz das Handgelenk gebrochen. Ein gleichwertiger Ersatz ließ sich in der Kürze der Zeit nicht finden, und das eigens für sie geschriebene Werk beherrscht niemand sonst.',
      'Sämtliche Karteninhaber werden heute benachrichtigt und erhalten den vollen Preis zurück oder auf Wunsch eine Karte für ein anderes Konzert.',
      'Frau Orlova hat zugesagt, das Programm am 3. Oktober nachzuholen. An dem frei gewordenen Abend könnte unser Jugendorchester ein kostenloses Konzert im Park geben. Fänden Sie das in Ihrem Sinne?',
      'Mit freundlichen Grüßen\nRim Chaabane',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ein Ersatz ließ sich so schnell nicht finden.',
        distractors: [
          'Ein Ersatz ließ sich so schnell nicht gefunden.',
          'Ein Ersatz ließ so schnell nicht finden.',
          'Ein Ersatz ließen sich so schnell nicht finden.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließ sich nicht finden]].',
      ),
    ],
    message: 'Sehr geehrter Herr Intendant Roth,\ndie Lesung muss leider ___. Bereits gekaufte Karten ___ ihre Gültigkeit. Die Veranstaltung soll im Herbst ___ werden.\nMit freundlichen Grüßen\nSlim Karray',
    gaps: [
      WritingGap(
        answer: 'entfallen',
        distractors: ['entfällt', 'zu entfallen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss … entfallen]].',
      ),
      WritingGap(
        answer: 'behalten',
        distractors: ['behält', 'gehalten'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Karten behalten]].',
      ),
      WritingGap(
        answer: 'nachgeholt',
        distractors: ['nachholen', 'nachzuholen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[soll … nachgeholt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-39',
    titleGerman: 'Teilzeit in einer Führungsrolle',
    title: 'دوام جزئي في منصب قيادي',
    situation: Phrase(
      'Sie leiten eine Abteilung und möchten künftig nur noch vier Tage arbeiten. Schreiben Sie dem Vorstand, Herrn Doktor Behrendt.',
      'ترأس قسماً وتريد أن تعمل أربعة أيام فقط مستقبلاً. اكتب إلى عضو الإدارة العليا الدكتور [[Behrendt]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase('Entkräften Sie mögliche Bedenken.', 'ردّ على مخاوف محتملة.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Behrendt,',
      'ab dem 1. September würde ich meine Arbeitszeit gern auf vier Tage pro Woche verringern und möchte Ihnen darlegen, wie dies ohne Nachteile für die Abteilung gelingen kann.',
      'Nach der Geburt unserer Zwillinge möchten meine Frau und ich die Betreuung gerecht aufteilen. Sie kehrt in ihre Kanzlei zurück, ich übernehme den Freitag.',
      'Möglicherweise befürchten Sie, dass Entscheidungen dadurch liegen bleiben. Bereits heute vertritt mich jedoch Frau Nikolić während meiner Dienstreisen, und zwar ohne jede Verzögerung. Unsere Kunden schließen Verträge zudem fast nie freitags ab.',
      'Ich schlage vor, die Regelung zunächst für ein halbes Jahr zu vereinbaren. Frau Nikolić sollte für die zusätzliche Verantwortung angemessen vergütet werden; mein eingespartes Gehalt böte dafür Spielraum.',
      'Mit freundlichen Grüßen\nGhassen Turki',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das gelingt, ohne dass Entscheidungen liegen bleiben.',
        distractors: [
          'Das gelingt, ohne dass Entscheidungen bleiben liegen.',
          'Das gelingt, ohne Entscheidungen liegen bleiben.',
          'Das gelingt, ohne dass liegen Entscheidungen bleiben.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne dass … liegen bleiben]].',
      ),
    ],
    message: 'Sehr geehrte Frau Generaldirektorin Quint,\nich möchte Ihnen kurz ___, wie die Umstellung gelingen kann. Mögliche Bedenken nehme ich sehr ___. Die zusätzliche Arbeit sollte angemessen ___ werden.\nMit freundlichen Grüßen\nMariem Ayed',
    gaps: [
      WritingGap(
        answer: 'darlegen',
        distractors: ['dargelegt', 'darzulegen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … darlegen]].',
      ),
      WritingGap(
        answer: 'ernst',
        distractors: ['ernsthaftig', 'Ernsten'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[ernst nehmen]].',
      ),
      WritingGap(
        answer: 'vergütet',
        distractors: ['vergüten', 'gütig'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollte … vergütet werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-40',
    titleGerman: 'Ein Denkmal in Gefahr',
    title: 'مَعلم في خطر',
    situation: Phrase(
      'Eine alte Schmiede in Ihrem Dorf soll für einen Parkplatz abgerissen werden. Schreiben Sie der Leiterin der Denkmalbehörde, Frau Doktor Ziegler.',
      'تُراد إزالة ورشة حدادة قديمة في قريتك لبناء موقف سيّارات. اكتب إلى مديرة حماية المعالم الدكتورة [[Ziegler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie die Bedeutung des Gebäudes.',
        'بيّن أهمّية المبنى.',
      ),
      Phrase(
        'Gehen Sie auf die Argumente der Gemeinde ein.',
        'ناقش حجج البلدية.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Ziegler,',
      'in unserem Dorf soll im März die alte Schmiede an der Furt abgerissen werden. Ich bitte Sie eindringlich, das Vorhaben zu prüfen, bevor Tatsachen geschaffen werden.',
      'Das Gebäude stammt laut Kirchenbuch aus dem Jahr 1762 und besitzt noch die originale Esse samt Blasebalg. Drei Generationen meiner Familie haben dort gearbeitet. Eine vergleichbar erhaltene Werkstatt gibt es im gesamten Landkreis nicht mehr.',
      'Die Gemeinde beruft sich auf den schlechten Zustand des Daches und den Mangel an Parkplätzen. Beides ist nicht von der Hand zu weisen, rechtfertigt meines Erachtens aber keinen Abriss.',
      'Der Heimatverein wäre bereit, das Dach in Eigenleistung zu sichern und die Schmiede als Schauwerkstatt zu betreiben. Parken ließe sich ebenso gut hinter dem Feuerwehrhaus.',
      'Mit freundlichen Grüßen\nJamel Hadded',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Gemeinde beruft sich auf den schlechten Zustand.',
        distractors: [
          'Die Gemeinde beruft auf den schlechten Zustand.',
          'Die Gemeinde beruft sich an den schlechten Zustand.',
          'Die Gemeinde beruft sich auf dem schlechten Zustand.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich berufen auf]].',
      ),
    ],
    message: 'Sehr geehrter Herr Landrat Pape,\nder alte Bahnhof ist ein ___ Zeugnis unserer Geschichte. Der Zustand allein ___ keinen Abriss. Unser Verein wäre bereit, das Haus zu ___.\nMit freundlichen Grüßen\nNajoua Dhahri',
    gaps: [
      WritingGap(
        answer: 'einzigartiges',
        distractors: ['einzigartiger', 'einzigartigen'],
        explanation: 'بعد [[ein / mein / kein]] مع المحايد تنتهي الصفة بـ[[-es]]: [[ein einzigartiges Zeugnis]].',
      ),
      WritingGap(
        answer: 'rechtfertigt',
        distractors: ['rechtfertigen', 'gerechtfertigt'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[der Zustand rechtfertigt]].',
      ),
      WritingGap(
        answer: 'betreiben',
        distractors: ['betreibt', 'Betrieb'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[bereit, … zu betreiben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-41',
    titleGerman: 'Unterstützung für eine Schülerin',
    title: 'دعم لتلميذة',
    situation: Phrase(
      'Eine begabte Schülerin aus Ihrer Klasse kann sich das Musikinternat nicht leisten. Schreiben Sie der Vorsitzenden einer Stiftung, Frau von Rehden.',
      'تلميذة موهوبة في صفّك لا تستطيع دفع تكاليف مدرسة الموسيقى الداخلية. اكتب إلى رئيسة مؤسّسة خيرية السيدة [[von Rehden]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie die Fähigkeiten der Schülerin.',
        'صف قدرات التلميذة.',
      ),
      Phrase(
        'Schildern Sie ihre familiäre Situation mit Taktgefühl.',
        'صف وضعها العائلي بلباقة.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau von Rehden,',
      'als Klassenlehrer wende ich mich mit einer Bitte an Sie, die nicht mich betrifft, sondern eine außergewöhnliche fünfzehnjährige Schülerin.',
      'Amina spielt seit ihrem siebten Lebensjahr Cello, die ersten beiden Jahre auf einem geliehenen Instrument mit drei Saiten. Im Februar hat sie die Aufnahmeprüfung des Musikgymnasiums Weimar als Beste bestanden. Ihre Lehrer rühmen nicht allein die Technik, sondern vor allem ihre Reife im Zusammenspiel.',
      'Die Familie steht vollkommen hinter ihr. Die Kosten für das Internat übersteigen jedoch die Möglichkeiten der Mutter, die drei Kinder allein großzieht und nachts arbeitet.',
      'Käme Amina für eines Ihrer Stipendien infrage? Zeugnisse und Aufnahmen reiche ich mit dem Einverständnis der Mutter gern ein. Da der Platz bis zum 15. Mai bestätigt werden muss, wäre uns eine baldige Auskunft sehr wertvoll.',
      'Mit freundlichen Grüßen\nBilel Hammami',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Kosten übersteigen die Möglichkeiten der Mutter.',
        distractors: [
          'Die Kosten übersteigen den Möglichkeiten der Mutter.',
          'Die Kosten steigen die Möglichkeiten der Mutter über.',
          'Die Kosten übersteigt die Möglichkeiten der Mutter.',
        ],
        optionsAreGerman: true,
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Kosten übersteigen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Stifter Grau,\nmit dem ___ der Eltern sende ich Ihnen die Zeugnisse. Der Junge hat die Prüfung ___ Bester bestanden. Käme er für eine Förderung ___?\nMit freundlichen Grüßen\nWided Ben Salem',
    gaps: [
      WritingGap(
        answer: 'Einverständnis',
        distractors: ['einverstanden', 'Einverständnisse'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[mit dem Einverständnis]].',
      ),
      WritingGap(
        answer: 'als',
        distractors: ['wie', 'für'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[als Bester bestehen]].',
      ),
      WritingGap(
        answer: 'infrage',
        distractors: ['fraglich', 'gefragt'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[infrage kommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-42',
    titleGerman: 'Fehlinformation in der Zeitung',
    title: 'معلومة خاطئة في الجريدة',
    situation: Phrase(
      'Eine Zeitung hat über Ihr Restaurant falsche Behauptungen veröffentlicht. Schreiben Sie dem Chefredakteur, Herrn Merten.',
      'نشرت جريدة ادّعاءات خاطئة عن مطعمك. اكتب إلى رئيس التحرير السيد [[Merten]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Stellen Sie die Tatsachen richtig.', 'صحّح الوقائع.'),
      Phrase(
        'Erklären Sie, welche Folgen das für Sie hat.',
        'اشرح نتائج ذلك عليك.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Merten,',
      'unter der Überschrift „Schmutzige Küchen“ nennt Ihre Zeitung in der Ausgabe vom 7. Februar auch mein Restaurant „Jasmin“. Diese Darstellung ist nachweislich falsch.',
      'Die Lebensmittelkontrolle hat meinen Betrieb am 12. Januar geprüft und ohne jede Beanstandung freigegeben; den Bericht lege ich bei. Geschlossen wurde das „Jasmin Palast“ in der Hafenstraße, mit dem ich nichts zu tun habe. Ein Anruf der Redaktion hätte die Verwechslung sofort geklärt.',
      'Seit dem Erscheinen haben Gäste siebenundzwanzig Reservierungen storniert. Zwei Aushilfen musste ich bereits nach Hause schicken.',
      'Ich erwarte daher eine Berichtigung an derselben Stelle und in gleicher Größe, gedruckt wie online, spätestens am kommenden Freitag. Gern lade ich Ihren Autor außerdem in unsere Küche ein.',
      'Mit freundlichen Grüßen\nFathia Ben Mansour',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ein Anruf hätte die Verwechslung geklärt.',
        distractors: [
          'Ein Anruf hätte die Verwechslung klären.',
          'Ein Anruf wäre die Verwechslung geklärt.',
          'Ein Anruf hätte geklärt die Verwechslung.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte … geklärt]].',
      ),
    ],
    message: 'Sehr geehrte Frau Chefredakteurin Sommerfeld,\ndie Behauptung in Ihrem Artikel ist nachweislich ___. Mit dem genannten Betrieb habe ich nichts zu ___. Ich bitte um eine Berichtigung ___ derselben Stelle.\nMit freundlichen Grüßen\nLotfi Khemakhem',
    gaps: [
      WritingGap(
        answer: 'falsch',
        distractors: ['Fälschung', 'fälschlich zu'],
        explanation:
            'الصفة بعد [[sein]] بلا نهاية: [[ist nachweislich falsch]].',
      ),
      WritingGap(
        answer: 'tun',
        distractors: ['machen', 'haben'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[nichts zu tun haben mit]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'bei der'],
        explanation: 'مع المكان ([[wo?]]) يأتي [[Dativ]]، ومع الاتجاه ([[wohin?]]) يأتي [[Akkusativ]]: [[an derselben Stelle]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-43',
    titleGerman: 'Bitte um Aufschub einer Zahlung',
    title: 'طلب تأجيل دفعة',
    situation: Phrase(
      'Ihr kleiner Blumenladen kann eine Rate des Kredits nicht pünktlich zahlen. Schreiben Sie dem Kundenberater der Bank, Herrn Seidler.',
      'لا يستطيع متجر الزهور الصغير الذي تملكه دفع قسط القرض في موعده. اكتب إلى مستشار البنك السيد [[Seidler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Zeigen Sie, dass sich die Lage bald bessern wird.',
        'بيّن أن الوضع سيتحسّن قريباً.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Seidler,',
      'die Rate in Höhe von 720 Euro, die am 1. April fällig wird, kann ich voraussichtlich nicht pünktlich begleichen. Mir liegt daran, Sie rechtzeitig und offen darüber zu informieren.',
      'Ein Wasserrohrbruch im Nachbarhaus hat Ende Februar meinen Kühlraum zerstört. Ware im Wert von 3.400 Euro war verloren, ausgerechnet in der Woche vor dem Frauentag. Die Versicherung hat die Übernahme des Schadens zwar bestätigt, die Auszahlung lässt jedoch auf sich warten.',
      'Seit dem 10. März ist der Laden wieder geöffnet, und für Mai liegen mir Aufträge für elf Hochzeiten vor.',
      'Ich möchte Sie daher bitten, die Raten für April und Mai auszusetzen und an das Ende der Laufzeit zu verschieben. Sämtliche Belege habe ich beigefügt.',
      'Mit freundlichen Grüßen\nSouad Mabrouki',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Mir liegt daran, Sie rechtzeitig zu informieren.',
        distractors: [
          'Ich hab grad kein Geld, sorry.',
          'Die Bank ist doch reich genug.',
          'Ihr müsst eben warten.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[mir liegt daran, … zu]].',
      ),
    ],
    message: 'Sehr geehrte Frau Filialleiterin Ott,\ndie nächste Rate wird am 15. Mai ___. Die Auszahlung der Versicherung lässt leider auf sich ___. Wäre es möglich, die Zahlung um zwei Monate zu ___?\nMit freundlichen Grüßen\nFethi Zouaoui',
    gaps: [
      WritingGap(
        answer: 'fällig',
        distractors: ['gefallen', 'auffällig'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[die Rate wird fällig]].',
      ),
      WritingGap(
        answer: 'warten',
        distractors: ['gewartet', 'zu warten'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[sie lässt auf sich warten]].',
      ),
      WritingGap(
        answer: 'verschieben',
        distractors: ['verschoben', 'verschiebt'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[möglich sein, … zu verschieben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-44',
    titleGerman: 'Tauschbörse für Werkzeug',
    title: 'تبادل الأدوات بين الجيران',
    situation: Phrase(
      'Sie möchten in Ihrem Stadtteil einen Ort einrichten, an dem man Werkzeug leihen kann. Schreiben Sie dem Leiter des Bürgerhauses, Herrn Kuhnert.',
      'تريد أن تنشئ في حيّك مكاناً لاستعارة الأدوات. اكتب إلى مدير دار المواطنين السيد [[Kuhnert]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, wie das Angebot organisiert werden soll.',
        'اشرح كيف سيُنظَّم ذلك.',
      ),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Kuhnert,',
      'eine Bohrmaschine wird in ihrem gesamten Dasein angeblich nur wenige Minuten benutzt. Diese Überlegung hat uns, sieben Nachbarn aus der Weststadt, auf eine Idee gebracht: eine Werkzeugbibliothek.',
      'Rund sechzig Geräte haben wir bereits gesammelt. Ausgeliehen würde zweimal wöchentlich für jeweils zwei Stunden, gegen einen kleinen Jahresbeitrag, aus dem Reparaturen und eine Versicherung bezahlt werden. Sämtliche Dienste übernehmen Ehrenamtliche, darunter ein Elektriker im Ruhestand, der die Sicherheit prüft.',
      'Das Bürgerhaus gewänne neue Besucher, und die Bewohner würden Geld sparen und nebenbei einander kennenlernen.',
      'Was uns fehlt, ist ein trockener Raum. Käme der leer stehende Kellerraum neben der Küche dafür in Betracht? Unser Konzept umfasst vier Seiten und liegt diesem Schreiben bei.',
      'Mit freundlichen Grüßen\nHoucine Ferjani',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Was uns fehlt, ist ein trockener Raum.',
        distractors: [
          'Was fehlt uns, ist ein trockener Raum.',
          'Was uns fehlt, ein trockener Raum ist.',
          'Das uns fehlt, ist ein trockener Raum.',
        ],
        optionsAreGerman: true,
        explanation: 'الضمير [[was]] يعود على الجملة السابقة كلها: [[was uns fehlt, ist …]].',
      ),
    ],
    message: 'Sehr geehrte Frau Quartiersmanagerin Elm,\ndas Angebot soll ausschließlich von Ehrenamtlichen betreut ___. Für die Bewohner hätte ___ viele Vorteile. Käme das alte Lager als Standort ___ Betracht?\nMit freundlichen Grüßen\nRahma Gargouri',
    gaps: [
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[soll … betreut werden]].',
      ),
      WritingGap(
        answer: 'es',
        distractors: ['er', 'man'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[es hätte Vorteile]].',
      ),
      WritingGap(
        answer: 'in',
        distractors: ['im', 'zum'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[in Betracht kommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-45',
    titleGerman: 'Klare Worte an einen Geschäftspartner',
    title: 'كلام صريح لشريك تجاري',
    situation: Phrase(
      'Ihr Lieferant für Stoffe lässt seine Ware offenbar unter schlechten Bedingungen herstellen. Schreiben Sie dem Exportleiter, Herrn Doktor Falkner.',
      'يبدو أن مورّد الأقمشة لديك يصنع بضاعته في ظروف سيّئة. اكتب إلى مدير التصدير الدكتور [[Falkner]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase(
        'Nennen Sie die Vorwürfe und Ihre Quelle.',
        'اذكر الاتّهامات ومصدرك.',
      ),
      Phrase('Machen Sie Ihre Haltung deutlich.', 'وضّح موقفك.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Falkner,',
      'seit sechs Jahren verarbeitet unsere Schneiderei Ihre Stoffe. Qualität und Termintreue haben uns stets überzeugt, und gerade deshalb schreibe ich Ihnen, bevor ich Schlüsse ziehe.',
      'Eine unabhängige Organisation hat vorige Woche einen Bericht über Ihren Zulieferer in der Region Faisalabad veröffentlicht. Darin ist von Zwölfstundenschichten, verriegelten Notausgängen und einbehaltenen Löhnen die Rede. Die Seiten 14 bis 19 lege ich in Kopie bei.',
      'Unsere Kunden zahlen einen höheren Preis, weil wir ihnen faire Bedingungen zusagen. Ein solches Versprechen kann ich nur geben, wenn es stimmt.',
      'Ich bitte Sie bis zum 30. September um eine schriftliche Stellungnahme und um die Zustimmung zu einer unangekündigten Prüfung. Bis dahin ruhen unsere Bestellungen. An einer Fortsetzung der Zusammenarbeit wäre mir ernsthaft gelegen.',
      'Mit freundlichen Grüßen\nEmna Bouchnak',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تنتقد بموضوعية؟',
        answer: 'In dem Bericht ist von verriegelten Ausgängen die Rede.',
        distractors: [
          'Sie beuten die Leute schamlos aus!',
          'Blut klebt an Ihren Stoffen.',
          'Ihnen geht es doch nur ums Geld.',
        ],
        optionsAreGerman: true,
        explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[in dem Bericht ist von … die Rede]].',
      ),
    ],
    message: 'Sehr geehrte Frau Vertriebsleiterin Kranz,\nbevor ich Schlüsse ___, möchte ich Ihre Sicht hören. In dem Bericht ist ___ nicht gezahlten Löhnen die Rede. An einer weiteren Zusammenarbeit wäre mir sehr ___.\nMit freundlichen Grüßen\nNabila Jouini',
    gaps: [
      WritingGap(
        answer: 'ziehe',
        distractors: ['ziehen', 'gezogen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Schlüsse ziehen]].',
      ),
      WritingGap(
        answer: 'von',
        distractors: ['über', 'an'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[die Rede sein von]].',
      ),
      WritingGap(
        answer: 'gelegen',
        distractors: ['liegen', 'Gelegenheit'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[mir ist an etwas gelegen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-46',
    titleGerman: 'Nachfolge im Familienbetrieb',
    title: 'خلافة في شركة عائلية',
    situation: Phrase(
      'Der Inhaber der Bäckerei, in der Sie arbeiten, Herr Kleiber, geht in Rente und hat keinen Nachfolger. Sie möchten den Betrieb übernehmen. Schreiben Sie ihm.',
      'صاحب المخبز الذي تعمل فيه السيد [[Kleiber]] سيتقاعد وليس له خلف. تريد أن تأخذ المخبز. اكتب إليه.',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Erklären Sie, warum Sie den Betrieb übernehmen möchten.',
        'اشرح لماذا تريد أن تأخذ المخبز.',
      ),
      Phrase(
        'Skizzieren Sie, wie die Übergabe ablaufen könnte.',
        'بيّن باختصار كيف يمكن أن يتمّ التسليم.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Kleiber,',
      'vor neun Jahren haben Sie mir, der kaum drei Sätze Deutsch sprach, eine Lehrstelle gegeben. Dafür bin ich Ihnen bis heute zutiefst dankbar.',
      'Als Sie am Sonntag erzählten, dass Sie zum Jahresende aufhören und niemand den Betrieb weiterführt, habe ich zwei Nächte wach gelegen. Ich möchte nicht, dass aus dieser Backstube ein Wettbüro wird. Im Sommer habe ich meine Meisterprüfung bestanden, und unsere Kunden kenne ich beim Vornamen.',
      'Vorstellen könnte ich mir, dass wir den Laden sechs Monate gemeinsam führen. Den Kaufpreis würde ich teils über ein Gründungsdarlehen, teils in monatlichen Raten begleichen. Ihr Name bliebe selbstverständlich über der Tür.',
      'Darf ich Ihnen am Mittwoch nach Ladenschluss meine Berechnungen zeigen?',
      'Mit freundlichen Grüßen\nYassin Ben Amor',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Niemand führt den Betrieb weiter.',
        distractors: [
          'Niemand weiterführt den Betrieb.',
          'Niemand führen den Betrieb weiter.',
          'Niemand führt weiter den Betrieb zu.',
        ],
        optionsAreGerman: true,
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[führt … weiter]].',
      ),
    ],
    message: 'Sehr geehrte Frau Seniorchefin Harms,\ngern würde ich den Laden in Ihrem Sinne ___. Den Kaufpreis könnte ich in Raten ___. Ihre Erfahrung wäre mir in der Anfangszeit eine große ___.\nMit freundlichen Grüßen\nAnis Khelifi',
    gaps: [
      WritingGap(
        answer: 'weiterführen',
        distractors: ['weitergeführt', 'weiterzuführen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … weiterführen]].',
      ),
      WritingGap(
        answer: 'begleichen',
        distractors: ['beglichen', 'zu begleichen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich könnte … begleichen]].',
      ),
      WritingGap(
        answer: 'Hilfe',
        distractors: ['helfen', 'hilfreich'],
        explanation: 'بعد [[eine / die]] تنتهي الصفة في المفرد بـ[[-e]]: [[eine große Hilfe]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-47',
    titleGerman: 'Kritik am Stadtfest',
    title: 'نقد مهرجان المدينة',
    situation: Phrase(
      'Nach dem Stadtfest lagen überall Plastikbecher. Sie sind in einer Umweltgruppe aktiv. Schreiben Sie der Organisatorin, Frau Lemke.',
      'بعد مهرجان المدينة كانت الأكواب البلاستيكية في كل مكان. أنت ناشط في مجموعة بيئية. اكتب إلى المنظِّمة السيدة [[Lemke]].',
    ),
    points: [
      Phrase(
        'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
        'ابدأ بأدب واذكر شيئاً إيجابياً.',
      ),
      Phrase('Beschreiben Sie das Ausmaß des Problems.', 'صف حجم المشكلة.'),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Lemke,',
      'das diesjährige Stadtfest war ein voller Erfolg, und besonders die Bühne mit den Nachwuchsbands hat uns begeistert.',
      'Ein weniger erfreuliches Bild bot sich am Morgen danach. Unsere Gruppe hat zwischen Rathaus und Flussufer in vier Stunden mehr als sechstausend Einwegbecher eingesammelt. Etliche waren bereits ins Wasser geweht, wo Schwäne daran zupften.',
      'Wir wissen, dass Mehrweggeschirr zusätzliches Personal und Spülmöglichkeiten erfordert und viele Standbetreiber ohnehin knapp kalkulieren.',
      'Die Nachbarstadt hat dafür jedoch eine bemerkenswert einfache Lösung gefunden: Dort verleiht eine Genossenschaft Becher mit zwei Euro Pfand und reinigt sie selbst. Ein Angebot für zehntausend Stück haben wir eingeholt. Fünfzehn Freiwillige stünden Ihnen im nächsten Jahr an den Rückgabestellen zur Verfügung.',
      'Mit freundlichen Grüßen\nShirine Abbes',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Fünfzehn Freiwillige stünden zur Verfügung.',
        distractors: [
          'Fünfzehn Freiwillige stünden zum Verfügung.',
          'Fünfzehn Freiwillige zur Verfügung stünden.',
          'Fünfzehn Freiwilligen stünden zur Verfügung.',
        ],
        optionsAreGerman: true,
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zur Verfügung stehen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Marktleiter Busch,\nam Ende des Tages ___ sich ein trauriges Bild. Mehrwegbecher würden zusätzliches Personal ___. Unsere Gruppe hat bereits ein Angebot ___.\nMit freundlichen Grüßen\nZied Mhamdi',
    gaps: [
      WritingGap(
        answer: 'bot',
        distractors: ['bat', 'geboten'],
        explanation: 'ما كان في الماضي يُكتب بصيغة [[Präteritum]]: [[es bot sich ein Bild]].',
      ),
      WritingGap(
        answer: 'erfordern',
        distractors: ['erfordert', 'zu erfordern'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würden … erfordern]].',
      ),
      WritingGap(
        answer: 'eingeholt',
        distractors: ['einholen', 'einzuholen'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[hat … eingeholt]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-48',
    titleGerman: 'Dolmetscher im Krankenhaus',
    title: 'مترجم في المستشفى',
    situation: Phrase(
      'Im Krankenhaus, in dem Sie arbeiten, übersetzen oft Kinder für ihre Eltern. Schreiben Sie dem ärztlichen Direktor, Herrn Professor Stein.',
      'في المستشفى الذي تعمل فيه كثيراً ما يترجم الأطفال لوالديهم. اكتب إلى المدير الطبّي الأستاذ [[Stein]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase('Nennen Sie ein Beispiel.', 'اذكر مثالاً.'),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Professor Stein,',
      'als Pflegerin in der Notaufnahme erlebe ich nahezu täglich, dass Kinder für ihre Eltern dolmetschen. Auf die Gefahren dieser Praxis möchte ich Sie aufmerksam machen.',
      'Vorige Woche sollte ein elfjähriges Mädchen seiner Mutter mitteilen, dass ein Tumor gefunden worden war. Es schwieg eine Weile und sagte schließlich, der Arzt sei sehr zufrieden.',
      'Derartige Situationen überfordern Kinder maßlos. Zugleich drohen Behandlungsfehler, für die das Haus haftet: Wer nicht versteht, was er unterschreibt, hat rechtlich gesehen nicht eingewilligt.',
      'Ich schlage daher vor, einen telefonischen Dolmetscherdienst zu verpflichten, der rund um die Uhr erreichbar ist. Bis dahin könnten wir eine Liste mehrsprachiger Mitarbeiter anlegen, die bereit sind, im Notfall einzuspringen. Arabisch und Französisch würde ich übernehmen.',
      'Mit freundlichen Grüßen\nMeriem Louati',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wer nichts versteht, kann nicht einwilligen.',
        distractors: [
          'Wer nichts versteht, er kann nicht einwilligen.',
          'Wer versteht nichts, kann nicht einwilligen.',
          'Wer nichts versteht, kann nicht einzuwilligen.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[wer …, kann nicht einwilligen]].',
      ),
    ],
    message: 'Sehr geehrte Frau Oberärztin Hass,\nsolche Gespräche ___ viele Kinder. Außerdem ___ schwere Missverständnisse. Ein Telefondienst sollte rund um die ___ erreichbar sein.\nMit freundlichen Grüßen\nRachid Ayari',
    gaps: [
      WritingGap(
        answer: 'überfordern',
        distractors: ['überfordert', 'überzufordern'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Gespräche überfordern Kinder]].',
      ),
      WritingGap(
        answer: 'drohen',
        distractors: ['droht', 'gedroht'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Missverständnisse drohen]].',
      ),
      WritingGap(
        answer: 'Uhr',
        distractors: ['Zeit', 'Stunde'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[rund um die Uhr]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-49',
    titleGerman: 'Gutachten für einen Asylantrag',
    title: 'شهادة لدعم طلب لجوء',
    situation: Phrase(
      'Ein Schüler Ihrer Berufsschule soll abgeschoben werden. Schreiben Sie der Vorsitzenden der Härtefallkommission, Frau Doktor Reimann.',
      'سيُرحَّل تلميذ في مدرستك المهنية. اكتب إلى رئيسة لجنة الحالات الإنسانية الدكتورة [[Reimann]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Beschreiben Sie, wie sich der Schüler entwickelt hat.',
        'صف كيف تطوّر التلميذ.',
      ),
      Phrase(
        'Erklären Sie, welche Folgen eine Abschiebung hätte.',
        'اشرح نتائج ترحيله.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Reimann,',
      'seit zwei Jahren unterrichte ich Idris K., dessen Abschiebung für den 20. Juni angekündigt ist. Aus eigener Anschauung möchte ich Ihnen schildern, wer dort abgeschoben werden soll.',
      'Als Idris zu uns kam, saß er schweigend am Fenster. Heute erklärt er jüngeren Mitschülern den Satz des Pythagoras und hat die Zwischenprüfung zum Dachdecker mit der Note „gut“ bestanden. Gefehlt hat er in dieser Zeit an drei Tagen.',
      'Müsste er gehen, verlöre er zum zweiten Mal alles, was er sich aufgebaut hat. Der Betrieb, der seit Jahren vergeblich Nachwuchs sucht, stünde ohne seinen einzigen Lehrling da.',
      'Ich bitte Sie, ihm wenigstens den Abschluss der Ausbildung im kommenden Jahr zu ermöglichen. Für ein persönliches Zeugnis vor der Kommission stehe ich bereit.',
      'Mit freundlichen Grüßen\nSabeur Ouannes',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Müsste er gehen, verlöre er alles.',
        distractors: [
          'Müsste er gehen, er verlöre alles.',
          'Er müsste gehen, verlöre er alles.',
          'Müsste er gehen, verlöre alles ihn.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[müsste er …, verlöre er …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Kommissionsvorsitzender Arndt,\ndie Schülerin hat ___ in kurzer Zeit hervorragend entwickelt. ___ sie das Land verlassen, bliebe ihre Ausbildung ohne Abschluss. Ich bin gern bereit, als Zeugin ___.\nMit freundlichen Grüßen\nLatifa Chouchane',
    gaps: [
      WritingGap(
        answer: 'sich',
        distractors: ['ihr', 'sie'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sie hat sich entwickelt]].',
      ),
      WritingGap(
        answer: 'Müsste',
        distractors: ['Muss', 'Gemusst'],
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[müsste sie …, bliebe …]].',
      ),
      WritingGap(
        answer: 'auszusagen',
        distractors: ['aussagen', 'zu aussagen'],
        explanation:
            'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[auszusagen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-50',
    titleGerman: 'Der zu laute Kollege',
    title: 'الزميل العالي الصوت',
    situation: Phrase(
      'Ein direktes Gespräch mit einem Kollegen, der ständig laut telefoniert und andere unterbricht, blieb erfolglos. Schreiben Sie Ihrer Vorgesetzten, Frau Adler.',
      'لم ينفع حديث مباشر مع زميل يتحدّث في الهاتف بصوت عالٍ ويقاطع الآخرين. اكتب إلى مديرتك السيدة [[Adler]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, was Sie bereits versucht haben.',
        'اشرح ما حاولته حتى الآن.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Adler,',
      'es widerstrebt mir, über einen Kollegen zu schreiben. Da sich die Lage jedoch zuspitzt, möchte ich Sie um Ihre Vermittlung zwischen Herrn Brandt und unserem Team bitten.',
      'Im März habe ich ihn unter vier Augen darauf angesprochen, dass seine Telefonate über den Lautsprecher und das häufige Unterbrechen in Besprechungen viele belasten. Er zeigte sich einsichtig, nach wenigen Tagen war indes alles wie zuvor. Zwei Kolleginnen nehmen an Sitzungen nur noch widerwillig teil.',
      'Fachlich schätzen wir ihn alle. Vermutlich steht er wegen des Großauftrags aus Linz unter erheblichem Druck und bemerkt seine Wirkung gar nicht.',
      'Helfen könnten eine eigene Telefonkabine sowie eine feste Moderation in den Besprechungen. Führten Sie das für alle ein, müsste sich niemand bloßgestellt fühlen.',
      'Mit freundlichen Grüßen\nBouthaina Rekik',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Es widerstrebt mir, über einen Kollegen zu schreiben.',
        distractors: [
          'Der Typ nervt mich zu Tode.',
          'Werfen Sie ihn raus!',
          'Ich petze ja ungern, aber …',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[es widerstrebt mir, …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Bereichsleiter Fuchs,\nich habe den Kollegen bereits unter vier ___ angesprochen. Leider hat sich seither ___ geändert. Niemand soll sich dabei bloßgestellt ___.\nMit freundlichen Grüßen\nNejib Tlili',
    gaps: [
      WritingGap(
        answer: 'Augen',
        distractors: ['Ohren', 'Personen Augen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[unter vier Augen]].',
      ),
      WritingGap(
        answer: 'nichts',
        distractors: ['nicht', 'kein'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[nichts hat sich geändert]].',
      ),
      WritingGap(
        answer: 'fühlen',
        distractors: ['gefühlt', 'zu fühlen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[soll sich … fühlen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-51',
    titleGerman: 'Umstellung auf Ökostrom',
    title: 'التحوّل إلى كهرباء نظيفة',
    situation: Phrase(
      'Sie wohnen in einem Haus mit vierzig Eigentumswohnungen und schlagen eine Solaranlage auf dem Dach vor. Schreiben Sie dem Verwalter, Herrn Reichelt.',
      'تسكن في عمارة فيها أربعون شقّة مملوكة وتقترح ألواحاً شمسية على السطح. اكتب إلى المدير السيد [[Reichelt]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase(
        'Gehen Sie auf die Bedenken einiger Eigentümer ein.',
        'ردّ على مخاوف بعض المالكين.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Reichelt,',
      'das Dach unseres Hauses muss im kommenden Jahr ohnehin erneuert werden. Ich halte dies für den geeigneten Zeitpunkt, um zugleich eine Solaranlage zu errichten.',
      'Nach der Berechnung einer Fachfirma ließe sich ein Drittel unseres Strombedarfs selbst decken. Die Bewohner sparten jährlich rund 180 Euro je Wohnung, und der Wert der Immobilie stiege. Müssten Gerüst und Handwerker nur einmal bestellt werden, entfielen zudem doppelte Kosten.',
      'Einige Eigentümer fürchten hohe Ausgaben und verweisen auf ihr Alter. Diese Sorge nehme ich ernst. Bei einem Pachtmodell trägt allerdings der Anbieter sämtliche Investitionen.',
      'Ich bitte Sie, das Thema auf die Tagesordnung der Versammlung am 18. Oktober zu setzen und zwei Vergleichsangebote einzuholen. Den Vortrag würde ich selbst übernehmen.',
      'Mit freundlichen Grüßen\nHassen Bouafia',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ein Drittel des Bedarfs ließe sich selbst decken.',
        distractors: [
          'Ein Drittel des Bedarfs ließe sich selbst gedeckt.',
          'Ein Drittel des Bedarfs ließen sich selbst decken.',
          'Ein Drittel der Bedarf ließe sich selbst decken.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … decken]].',
      ),
    ],
    message: 'Sehr geehrte Frau Beiratsvorsitzende Kluge,\nich bitte Sie, das Thema auf die Tagesordnung zu ___. Die Kosten ___ sich innerhalb weniger Jahre. Bei Fragen stehe ich Ihnen gern zur ___.\nMit freundlichen Grüßen\nAmeur Zitouni',
    gaps: [
      WritingGap(
        answer: 'setzen',
        distractors: ['gesetzt', 'sitzen'],
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[ich bitte Sie, … zu setzen]].',
      ),
      WritingGap(
        answer: 'lohnen',
        distractors: ['lohnt', 'belohnen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Kosten lohnen sich]].',
      ),
      WritingGap(
        answer: 'Verfügung',
        distractors: ['verfügen', 'Verfügungen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zur Verfügung stehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-52',
    titleGerman: 'Rücktritt als Elternsprecher',
    title: 'الاستقالة من تمثيل الأولياء',
    situation: Phrase(
      'Sie waren drei Jahre lang Elternsprecher und möchten das Amt vorzeitig abgeben. Schreiben Sie der Schulleiterin, Frau Doktor Thielen.',
      'كنت ممثّل الأولياء ثلاث سنوات وتريد ترك المهمّة قبل نهايتها. اكتب إلى مديرة المدرسة الدكتورة [[Thielen]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase('Erklären Sie den Grund.', 'اشرح السبب.'),
      Phrase(
        'Sprechen Sie ein Thema an, das noch offen ist.',
        'تطرّق إلى موضوع ما زال مفتوحاً.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Thielen,',
      'für drei Jahre vertrauensvoller Zusammenarbeit danke ich Ihnen herzlich. Dass wir selbst in strittigen Fragen stets eine Lösung fanden, war nicht selbstverständlich.',
      'Zum 31. Januar möchte ich mein Amt niederlegen. Ich habe eine Stelle in Luxemburg angenommen und werde künftig nur an den Wochenenden hier sein. Den Aufgaben könnte ich nicht mehr gerecht werden.',
      'Am Herzen liegt mir noch das kostenlose Frühstück für Kinder, die mit leerem Magen kommen. Der Förderverein hat das Geld bereits zugesagt, es fehlt lediglich eine Küchenkraft am Morgen.',
      'Als Nachfolgerin schlage ich meine Stellvertreterin Frau Osei vor, die mit allen Vorgängen vertraut ist. Bis zur Neuwahl könnten wir die Sitzungen gemeinsam leiten. Die Unterlagen übergebe ich vollständig.',
      'Mit freundlichen Grüßen\nMaher Ben Achour',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Den Aufgaben könnte ich nicht mehr gerecht werden.',
        distractors: [
          'Die Aufgaben könnte ich nicht mehr gerecht werden.',
          'Den Aufgaben könnte ich nicht mehr gerecht sein werden.',
          'Den Aufgaben ich könnte nicht mehr gerecht werden.',
        ],
        optionsAreGerman: true,
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[einer Sache gerecht werden]].',
      ),
    ],
    message: 'Sehr geehrter Herr Vereinsvorstand Kahl,\nmein Amt möchte ich zum Monatsende ___. Meine Nachfolgerin ist mit allen Vorgängen ___. Bis zur Neuwahl ___ ich Sie gern weiter.\nMit freundlichen Grüßen\nCyrine Mabrouk',
    gaps: [
      WritingGap(
        answer: 'niederlegen',
        distractors: ['niedergelegt', 'niederzulegen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … niederlegen]].',
      ),
      WritingGap(
        answer: 'vertraut',
        distractors: ['Vertrauen', 'vertrauend'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[vertraut sein mit]].',
      ),
      WritingGap(
        answer: 'unterstütze',
        distractors: ['unterstützt', 'unterstützen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich unterstütze Sie]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-53',
    titleGerman: 'Vorstellung einer App für Senioren',
    title: 'عرض تطبيق لكبار السنّ',
    situation: Phrase(
      'Sie haben eine einfache App entwickelt, die ältere Menschen an Medikamente erinnert. Schreiben Sie der Leiterin eines Seniorenheims, Frau Wiegand.',
      'طوّرت تطبيقاً بسيطاً يذكّر كبار السنّ بأدويتهم. اكتب إلى مديرة دار للمسنّين السيدة [[Wiegand]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erläutern Sie den Nutzen für beide Seiten.',
        'بيّن الفائدة للطرفين.',
      ),
      Phrase(
        'Entkräften Sie Bedenken zum Datenschutz.',
        'طمئنها بخصوص حماية البيانات.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrte Frau Wiegand,',
      'meine Großmutter hat ihre Herztabletten eine Zeit lang doppelt genommen, weil sie sich nicht erinnern konnte. Aus dieser Sorge heraus ist eine App entstanden, die ich gern in Ihrem Haus erproben würde.',
      'Sie zeigt mit großen Bildern an, was wann einzunehmen ist, und lässt sich mit einem einzigen Finger bedienen. Die Bewohner gewännen Selbstständigkeit zurück, Ihre Pflegekräfte müssten weniger nachfragen und hätten mehr Zeit für Gespräche.',
      'Vermutlich denken Sie nun an den Datenschutz. Sämtliche Angaben verbleiben auf dem Gerät, es wird weder ein Konto noch eine Internetverbindung benötigt.',
      'Vorschlagen möchte ich einen kostenlosen Test mit zehn Freiwilligen über acht Wochen. Dürfte ich Ihnen das Programm in zwanzig Minuten persönlich vorführen? Ich richte mich ganz nach Ihrem Dienstplan.',
      'Mit freundlichen Grüßen\nOumayma Ghanmi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die App lässt sich mit einem Finger bedienen.',
        distractors: [
          'Die App lässt sich mit einem Finger bedient.',
          'Die App lässt mit einem Finger sich zu bedienen.',
          'Die App lassen sich mit einem Finger bedienen.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[lässt sich … bedienen]].',
      ),
    ],
    message: 'Sehr geehrter Herr Heimleiter Paul,\ndas Gerät zeigt an, wann das Medikament einzunehmen ___. Die Daten werden ___ gespeichert noch weitergegeben. Gern würde ich Ihnen das Programm persönlich ___.\nMit freundlichen Grüßen\nAyoub Rezgui',
    gaps: [
      WritingGap(
        answer: 'ist',
        distractors: ['hat', 'wird'],
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[ist … einzunehmen]].',
      ),
      WritingGap(
        answer: 'weder',
        distractors: ['nicht', 'entweder'],
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[weder … noch]].',
      ),
      WritingGap(
        answer: 'vorführen',
        distractors: ['vorgeführt', 'vorzuführen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … vorführen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-54',
    titleGerman: 'Widerspruch gegen eine Versetzung',
    title: 'الاعتراض على نقل وظيفي',
    situation: Phrase(
      'Ihre Firma will Sie gegen Ihren Willen in eine andere Abteilung versetzen. Schreiben Sie dem Personalchef, Herrn Doktor Zeller.',
      'تريد شركتك نقلك إلى قسم آخر ضدّ إرادتك. اكتب إلى مدير الموظّفين الدكتور [[Zeller]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, welche Nachteile die Versetzung hätte.',
        'اشرح عيوب هذا النقل.',
      ),
      Phrase(
        'Zeigen Sie Verständnis für die Situation der anderen Seite.',
        'أظهر تفهّماً لوضع الطرف الآخر.',
      ),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Zeller,',
      'am Freitag wurde mir mitgeteilt, dass ich ab dem 1. März in der Reklamation statt in der Entwicklung arbeiten soll. Mit dieser Entscheidung bin ich nicht einverstanden.',
      'In der Entwicklung betreue ich seit vier Jahren ein Messgerät, das im Mai auf den Markt kommt. Ein Wechsel in dieser Phase würde den Zeitplan gefährden und das Wissen dreier Jahre Arbeit zerstreuen. Mein Arbeitsvertrag nennt überdies ausdrücklich die Tätigkeit als Entwicklungsingenieurin.',
      'Dass in der Reklamation zwei Stellen unbesetzt sind und die Beschwerden sich häufen, ist mir bekannt.',
      'Als Kompromiss biete ich an, bis zur Markteinführung einen Tag pro Woche dort auszuhelfen. Danach könnte im Wechsel jeweils eine Person aus unserem Team für drei Monate einspringen. Darüber würde ich gern gemeinsam mit dem Betriebsrat sprechen.',
      'Mit freundlichen Grüßen\nInès Karoui',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Mit dieser Entscheidung bin ich nicht einverstanden.',
        distractors: [
          'Mit dieser Entscheidung habe ich nicht einverstanden.',
          'Mit diese Entscheidung bin ich nicht einverstanden.',
          'Für diese Entscheidung bin ich nicht einverstanden.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[einverstanden sein mit]].',
      ),
    ],
    message: 'Sehr geehrte Frau Doktor Engel,\n___ meines Vertrags bin ich ausschließlich für den Einkauf zuständig. Ein Wechsel würde das laufende Projekt ___. Als Kompromiss biete ich ___, zwei Tage pro Woche auszuhelfen.\nMit freundlichen Grüßen\nHsan Ferchiou',
    gaps: [
      WritingGap(
        answer: 'Laut',
        distractors: ['Trotz dass', 'Weil'],
        explanation:
            'حرف الجرّ هذا يأخذ [[Genitiv]]: [[laut meines Vertrags]].',
      ),
      WritingGap(
        answer: 'gefährden',
        distractors: ['Gefahr', 'gefährdet'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[würde … gefährden]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'aus'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[ich biete … an]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-55',
    titleGerman: 'Zugang zum Archiv',
    title: 'الدخول إلى الأرشيف',
    situation: Phrase(
      'Sie forschen über tunesische Arbeiter im Ruhrgebiet und möchten das Archiv einer Zeche nutzen, das nicht öffentlich ist. Schreiben Sie dem Archivleiter, Herrn Doktor Wessling.',
      'تبحث في تاريخ العمّال التونسيين في منطقة الرور وتريد استعمال أرشيف منجم غير مفتوح للعموم. اكتب إلى مدير الأرشيف الدكتور [[Wessling]].',
    ),
    points: [
      Phrase('Erklären Sie, warum Sie schreiben.', 'اشرح لماذا تكتب.'),
      Phrase(
        'Erklären Sie, welche Unterlagen Sie einsehen möchten.',
        'اشرح أيّ وثائق تريد أن تطّلع عليها.',
      ),
      Phrase(
        'Sichern Sie den Schutz persönlicher Daten zu.',
        'تعهّد بحماية البيانات الشخصية.',
      ),
      Phrase('Bitten Sie um eine Rückmeldung.', 'اطلب ردّاً.'),
    ],
    model: [
      'Sehr geehrter Herr Doktor Wessling,',
      'mein Großvater kam 1971 mit einem Pappkoffer in Herne an und arbeitete elf Jahre unter Tage. Heute schreibe ich an der Universität Bochum meine Dissertation über tunesische Bergleute und bitte Sie um Zugang zu Ihrem Archiv.',
      'Von besonderem Interesse sind für mich die Belegungslisten der Wohnheime, die Protokolle des Betriebsrats sowie die Werkszeitungen zwischen 1965 und 1985. Eine Anfrage beim Landesarchiv blieb ergebnislos.',
      'Selbstverständlich verpflichte ich mich, sämtliche Namen zu verfremden und nichts ohne Ihre Zustimmung zu veröffentlichen. Eine schriftliche Erklärung meiner Betreuerin liegt bei.',
      'Wäre ein Besuch in der zweiten Septemberhälfte möglich? Im Gegenzug überließe ich dem Archiv gern die vierzehn Interviews, die ich mit ehemaligen Bergleuten geführt habe.',
      'Mit freundlichen Grüßen\nGhada Mzoughi',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich verpflichte mich, alle Namen zu ändern.',
        distractors: [
          'Ich verpflichte, alle Namen zu ändern.',
          'Ich verpflichte mich, alle Namen ändern.',
          'Ich verpflichte mir, alle Namen zu ändern.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[ich verpflichte mich]].',
      ),
    ],
    message: 'Sehr geehrte Frau Archivarin Holst,\nfür meine Arbeit würde ich gern die alten Fotos ___. Ohne Ihre ___ werde ich nichts veröffentlichen. Im ___ überlasse ich Ihnen eine Kopie meiner Ergebnisse.\nMit freundlichen Grüßen\nMokhtar Dahmani',
    gaps: [
      WritingGap(
        answer: 'einsehen',
        distractors: ['eingesehen', 'einzusehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich würde … einsehen]].',
      ),
      WritingGap(
        answer: 'Zustimmung',
        distractors: ['zustimmen', 'Zustimmungen'],
        explanation:
            'هذه الكلمة وحدها توافق المعنى والأداة: [[ohne Ihre Zustimmung]].',
      ),
      WritingGap(
        answer: 'Gegenzug',
        distractors: ['Gegenteil', 'Gegensatz'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[im Gegenzug]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-2-56',
    titleGerman: 'Abschied nach zwanzig Jahren',
    title: 'وداع بعد عشرين سنة',
    situation: Phrase(
      'Sie verlassen nach zwanzig Jahren Ihre Firma. Schreiben Sie der Gründerin, Frau Doktor Hellmer.',
      'تغادر شركتك بعد عشرين سنة. اكتب إلى مؤسِّستها الدكتورة [[Hellmer]].',
    ),
    points: [
      Phrase('Bedanken Sie sich.', 'اشكر الشخص.'),
      Phrase(
        'Erinnern Sie an ein gemeinsames Erlebnis.',
        'ذكّرها بموقف عشتماه معاً.',
      ),
      Phrase('Äußern Sie taktvoll eine Kritik.', 'عبّر عن نقد بلباقة.'),
      Phrase('Machen Sie einen Vorschlag.', 'قدّم اقتراحاً.'),
    ],
    model: [
      'Sehr geehrte Frau Doktor Hellmer,',
      'am Freitag gebe ich meinen Schlüssel ab. Bevor ich gehe, möchte ich Ihnen für zwanzig Jahre danken, in denen ich vom Lagerhelfer zum Werksleiter werden durfte.',
      'Unvergessen bleibt mir der Winter 2009, als die Aufträge ausblieben. Sie standen auf einer Palette in der Halle und versprachen, niemanden zu entlassen. Ihr eigenes Gehalt haben Sie damals ein Jahr lang gestrichen, was wir erst viel später erfuhren.',
      'Gestatten Sie mir eine offene Bemerkung: Von dieser Nähe ist seit dem Verkauf an die Investoren wenig geblieben. Neue Mitarbeiter kennen die Geschäftsführung häufig nur aus Rundmails.',
      'Vielleicht ließe sich das Freitagsfrühstück in der Halle wiederbeleben. Es kostete kaum etwas und bewirkte mehr als jedes Seminar. Den Kaffee brächte ich gern persönlich vorbei.',
      'Mit herzlichen Grüßen\nSalah Bejaoui',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة مناسبة لرسالة رسمية؟',
        answer: 'Gestatten Sie mir eine offene Bemerkung.',
        distractors: [
          'Jetzt sag ich Ihnen mal was.',
          'Früher war alles besser, basta!',
          'Hören Sie mal gut zu!',
        ],
        optionsAreGerman: true,
        explanation: 'في رسالة رسمية نخاطب بـ[[Sie]]، ونطلب بـ[[Können Sie …?]] أو [[Ich möchte …]]: [[gestatten Sie mir …]].',
      ),
    ],
    message: 'Sehr geehrter Herr Doktor Rademacher,\nin den vergangenen Jahren ___ ich viel lernen. Besonders in Erinnerung bleibt ___ unsere Reise nach Wien. Den Kontakt zu Ihnen möchte ich gern ___.\nMit herzlichen Grüßen\nFaouzi Lahmar',
    gaps: [
      WritingGap(
        answer: 'durfte',
        distractors: ['darf man', 'gedurft'],
        explanation: 'ما كان في الماضي يُكتب بصيغة [[Präteritum]]: [[ich durfte viel lernen]].',
      ),
      WritingGap(
        answer: 'mir',
        distractors: ['mich', 'ich'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[in Erinnerung bleibt mir]].',
      ),
      WritingGap(
        answer: 'aufrechterhalten',
        distractors: ['aufrechtgehalten', 'aufrechtzuerhalten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[ich möchte … aufrechterhalten]].',
      ),
    ],
  ),
];

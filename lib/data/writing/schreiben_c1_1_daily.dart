import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';

/// بقية مهام C1 (الجزء 1): مهمّة لكل نهار، والأجزاء تتداول.
const schreibenC1Part1Daily = [
  WritingUnit(
    id: 'schreiben-c1-1-04',
    titleGerman: 'Vier Tage Arbeit, drei Tage frei',
    title: 'أربعة أيام عمل وثلاثة أيام راحة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte die Vier-Tage-Woche bei vollem Lohn zur Regel werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يصبح أسبوع العمل بأربعة أيام مع أجر كامل هو القاعدة؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Erläutern Sie, welche Branchen davon profitieren könnten.',
        'بيّن أيّ قطاعات قد تستفيد من ذلك.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Kaum eine Forderung wird in den Betrieben derzeit so lebhaft diskutiert wie die nach einem zusätzlichen freien Tag. Was vor zehn Jahren als Träumerei galt, wird inzwischen in zahlreichen Unternehmen erprobt.',
      'Die Ursachen dafür sind vielfältig. Zum einen klagen immer mehr Beschäftigte über Erschöpfung, zum anderen müssen Firmen angesichts des Personalmangels attraktiver werden. Hinzu kommt, dass digitale Werkzeuge manche Tätigkeit erheblich beschleunigt haben, ohne dass sich dies bislang in kürzeren Arbeitszeiten niedergeschlagen hätte.',
      'Profitieren könnten vor allem Branchen, in denen es auf Konzentration und Ideen ankommt, etwa Softwarefirmen, Agenturen oder Planungsbüros. Ein befreundeter Architekt berichtet, sein Team liefere in vier Tagen dieselbe Leistung wie zuvor in fünf, seit überflüssige Besprechungen gestrichen worden seien.',
      'Dem ist entgegenzuhalten, dass sich ein Pflegeheim oder ein Linienbus nicht schneller betreiben lässt. Wo Menschen rund um die Uhr versorgt werden müssen, wären zusätzliche Arbeitskräfte erforderlich, die schlicht fehlen. Eine starre Regel für alle würde folglich neue Ungerechtigkeiten schaffen.',
      'Meines Erachtens sollte die Vier-Tage-Woche deshalb nicht vorgeschrieben, wohl aber gefördert werden. Denkbar wäre, dass Betriebe sie zunächst ein Jahr lang testen und die Ergebnisse gemeinsam mit der Belegschaft auswerten. In Berufen mit Schichtdienst könnte die Entlastung anders aussehen, beispielsweise durch zusätzliche Urlaubstage.',
      'Letztlich geht es weniger um die Zahl der Tage als um die Frage, wie viel Raum wir der Arbeit in unserem Leben zugestehen wollen. Darüber lohnt es sich zu streiten.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تناسب نقاشاً موضوعياً؟',
        answer: 'Eine starre Regel würde neue Ungerechtigkeiten schaffen.',
        distractors: [
          'Eine starre Regel wäre totaler Quatsch.',
          'So eine Regel braucht echt kein Mensch.',
          'Die Chefs sind doch alle gleich.',
        ],
        optionsAreGerman: true,
        explanation: 'النص الموضوعي يعلّل بهدوء، بلا كلمات عامّية ولا إهانة: [[eine starre Regel würde …]].',
      ),
    ],
    message: 'Die Vier-Tage-Woche wird in vielen Betrieben ___. Angesichts des ___ müssen Firmen attraktiver werden. In der Pflege ließe sich das Modell nur mit mehr Personal ___.',
    gaps: [
      WritingGap(
        answer: 'erprobt',
        distractors: ['erproben', 'erprobend'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wird … erprobt]].',
      ),
      WritingGap(
        answer: 'Personalmangels',
        distractors: ['Personalmangel', 'Personalmängeln'],
        explanation: 'حرف الجرّ هذا يأخذ [[Genitiv]]: [[angesichts des Personalmangels]].',
      ),
      WritingGap(
        answer: 'umsetzen',
        distractors: ['umgesetzt', 'umzusetzen'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … umsetzen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-05',
    titleGerman: 'Wohnraum in Großstädten',
    title: 'السكن في المدن الكبرى',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Staat die Höhe der Mieten begrenzen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تحدّد الدولة سقفاً للإيجارات؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche weiteren Maßnahmen sinnvoll wären.',
        'بيّن أيّ إجراءات أخرى تكون مفيدة.',
      ),
    ],
    model: [
      'Wer heute in einer deutschen Großstadt eine bezahlbare Wohnung sucht, braucht Geduld, Glück und gute Nerven. Die Frage, ob der Staat eingreifen sollte, stellt sich daher mit wachsender Dringlichkeit.',
      'Dass die Mieten steigen, hat mehrere Gründe. Während immer mehr Menschen in die Städte ziehen, wird seit Jahren zu wenig gebaut. Zudem betrachten internationale Anleger Wohnungen als sichere Geldanlage, sodass Häuser den Besitzer wechseln, ohne dass jemals ein Bewohner gefragt wird.',
      'Welche Folgen das hat, zeigt das Beispiel meiner Nachbarin. Die Krankenschwester gibt mehr als die Hälfte ihres Lohnes für zwei Zimmer aus und überlegt, ihren Beruf in der Innenstadt aufzugeben. Verlieren die Städte solche Menschen, funktionieren sie irgendwann nicht mehr. Aus diesem Grund halte ich eine Obergrenze für vertretbar.',
      'Kritiker wenden ein, dass sich der Wohnungsbau dann nicht mehr lohne. Dieses Argument ist ernst zu nehmen, denn von einem Verbot allein entsteht keine einzige Wohnung. Neubauten sollten daher für einen bestimmten Zeitraum ausgenommen werden.',
      'Begrenzte Mieten können ohnehin nur ein Teil der Lösung sein. Ebenso wichtig wären mehr öffentliche Bauprojekte, die Umwandlung leer stehender Büros sowie Programme, die älteren Menschen den Umzug in kleinere Wohnungen erleichtern. Viele von ihnen würden gern tauschen, zahlen für die kleinere Wohnung aber paradoxerweise mehr.',
      'Wohnen ist kein Luxusgut, sondern eine Voraussetzung für nahezu alles andere. Eine Gesellschaft, die das vergisst, darf sich über wachsende Spannungen nicht wundern.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Das Argument ist ernst zu nehmen, greift jedoch zu kurz.',
        distractors: [
          'Das Argument ist doch lächerlich.',
          'Wer das sagt, hat keine Ahnung.',
          'Das Argument stimmt, weil es falsch ist.',
        ],
        optionsAreGerman: true,
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[ernst zu nehmen, … jedoch]].',
      ),
    ],
    message: 'Kritiker wenden ein, dass sich der Bau neuer Wohnungen nicht mehr ___. Leer stehende Büros könnten zu Wohnungen ___ werden. Ein Teil der Mieter ist bereits auf Hilfe ___.',
    gaps: [
      WritingGap(
        answer: 'lohne',
        distractors: ['lohnen', 'gelohnt'],
        explanation: 'في الكلام المنقول نستعمل [[Konjunktiv I]]: [[der Bau lohne sich nicht]].',
      ),
      WritingGap(
        answer: 'umgebaut',
        distractors: ['umbauen', 'umzubauen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[könnten … umgebaut werden]].',
      ),
      WritingGap(
        answer: 'angewiesen',
        distractors: ['angewendet', 'angewachsen'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[angewiesen auf]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-06',
    titleGerman: 'Zuckersteuer auf Getränke',
    title: 'ضريبة السكّر على المشروبات',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Soll der Staat stark gezuckerte Getränke durch eine Steuer verteuern?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن ترفع الدولة سعر المشروبات الكثيرة السكّر بضريبة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum der hohe Zuckerkonsum problematisch ist.',
        'بيّن لماذا يُعدّ استهلاك السكّر الكثير مشكلة.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Ein halber Liter Limonade enthält nicht selten so viel Zucker, wie ein Erwachsener am ganzen Tag zu sich nehmen sollte. Ob der Staat hier lenkend eingreifen darf, ist jedoch umstritten.',
      'Unbestritten ist hingegen, dass übermäßiger Zuckerkonsum krank machen kann. Neben Karies und Übergewicht zählen auch Diabetes und Herzleiden zu den möglichen Folgen. Die Behandlungskosten trägt letztlich die Allgemeinheit. Besonders bedenklich erscheint mir, dass sich Gewohnheiten schon in der Kindheit verfestigen.',
      'Einen Hinweis darauf, dass Preise wirken, liefert Großbritannien. Dort wurde die Abgabe nach dem Zuckergehalt gestaffelt, woraufhin viele Hersteller ihre Rezepte veränderten. Die Kunden mussten also gar nicht verzichten, sie bekamen schlicht weniger Zucker in derselben Flasche.',
      'Gegner einer solchen Steuer sprechen von Bevormundung. Außerdem weisen sie darauf hin, dass Familien mit geringem Einkommen stärker belastet würden als wohlhabende. Dieser Einwand hat durchaus Gewicht. Man könnte ihm begegnen, indem die Einnahmen vollständig in kostenloses Schulessen und Sportangebote fließen, von denen gerade diese Familien profitieren.',
      'Unter dieser Bedingung befürworte ich die Steuer. Sie nimmt niemandem die Freiheit, weiterhin Limonade zu trinken, setzt aber dort an, wo die größte Wirkung zu erwarten ist, nämlich bei der Industrie. Ergänzend bräuchte es verständliche Angaben auf der Verpackung.',
      'Ein Allheilmittel ist die Abgabe gewiss nicht. Sie wäre jedoch ein Signal, dass uns die Gesundheit von Kindern mehr wert ist als ein paar Cent pro Flasche.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تعرض مثالاً؟',
        answer: 'Einen Hinweis darauf liefert das Beispiel Großbritannien.',
        distractors: [
          'Zusammenfassend bin ich für die Steuer.',
          'Dem ist entgegenzuhalten, dass Preise steigen.',
          'Im Folgenden geht es um Zucker.',
        ],
        optionsAreGerman: true,
        explanation: 'المثال يوضّح الفكرة بحالة محدّدة: [[das Beispiel Großbritannien]].',
      ),
    ],
    message: 'Die Steuer sollte nach dem Zuckergehalt ___ sein. Manche Bürger empfinden sie als ___. Die Einnahmen könnten in das Schulessen ___.',
    gaps: [
      WritingGap(
        answer: 'gestaffelt',
        distractors: ['staffeln', 'staffelnd'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[gestaffelt sein]].',
      ),
      WritingGap(
        answer: 'Bevormundung',
        distractors: ['bevormundet zu', 'Vormund sein'],
        explanation:
            'الفاعل في [[Nominativ]]: [[bevormunden ← die Bevormundung]].',
      ),
      WritingGap(
        answer: 'fließen',
        distractors: ['geflossen', 'zu fließen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnten … fließen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-07',
    titleGerman: 'Lehrmaterial nur noch digital',
    title: 'مواد التعليم رقمية فقط',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten gedruckte Schulbücher vollständig durch digitale Medien ersetzt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تُستبدل الكتب المدرسية المطبوعة كلّياً بوسائل رقمية؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eigener Lernerfahrungen.',
        'دافع عن رأيك من خلال تجاربك في التعلّم.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Der Schulranzen der Zukunft wiegt womöglich nur noch achthundert Gramm und enthält ein einziges Gerät. Ob damit auch das Lernen leichter wird, ist weniger eindeutig, als es auf den ersten Blick scheint.',
      'Für digitale Materialien spricht einiges. Sie lassen sich laufend aktualisieren, während gedruckte Atlanten mitunter Staaten zeigen, die längst nicht mehr existieren. Videos veranschaulichen Vorgänge, die ein Foto nicht erklären kann, und Programme passen den Schwierigkeitsgrad automatisch an. Auch Kindern mit Sehschwäche kommen vergrößerbare Texte zugute.',
      'Dem stehen beträchtliche Risiken gegenüber. Wer am Bildschirm liest, neigt zum Überfliegen und behält längere Texte Untersuchungen zufolge schlechter. Zudem lauert die Ablenkung stets nur einen Klick entfernt. Nicht zuletzt hängt der Unterricht dann von Strom, Netz und dem Geldbeutel der Eltern ab.',
      'Meine eigenen Erfahrungen bestätigen dieses gemischte Bild. Beim Deutschlernen hat mir eine App geholfen, die Aussprache zu verbessern. Schwierige Grammatik habe ich dagegen erst begriffen, als ich mit dem Bleistift in ein Buch schreiben, Pfeile zeichnen und Seiten knicken konnte.',
      'Ein vollständiger Ersatz erscheint mir daher unklug. Sinnvoller wäre eine bewusste Arbeitsteilung: gedruckte Bücher für das vertiefte Lesen, digitale Medien für Übungen, Hörtexte und Recherche. Voraussetzung ist freilich, dass die Lehrkräfte entsprechend geschult werden und jedes Kind ein Gerät gestellt bekommt.',
      'Die Frage lautet also nicht, ob Papier oder Bildschirm gewinnt, sondern welches Mittel welchem Zweck dient. Darin besteht seit jeher gute Pädagogik.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer:
            'Schwierige Grammatik habe ich erst begriffen, als ich mitschrieb.',
        distractors: [
          'Schwierige Grammatik habe ich erst begriffen, als schrieb ich mit.',
          'Schwierige Grammatik ich habe erst begriffen, als ich mitschrieb.',
          'Schwierige Grammatik habe ich erst begriffen, wenn ich mitschrieb.',
        ],
        optionsAreGerman: true,
        explanation: '[[als]] لحدث واحد في الماضي، و[[wenn]] لما يتكرّر أو للمستقبل: [[erst, als ich …]].',
      ),
    ],
    message: 'Digitale Bücher lassen sich jederzeit ___. Untersuchungen ___ liest man am Bildschirm oberflächlicher. Jedes Kind müsste ein Gerät gestellt ___.',
    gaps: [
      WritingGap(
        answer: 'aktualisieren',
        distractors: ['aktualisiert', 'zu aktualisieren'],
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[lassen sich … aktualisieren]].',
      ),
      WritingGap(
        answer: 'zufolge',
        distractors: ['wegen', 'trotz'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[Untersuchungen zufolge]].',
      ),
      WritingGap(
        answer: 'bekommen',
        distractors: ['werden', 'haben'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[gestellt bekommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-08',
    titleGerman: 'Reisen mit gutem Gewissen',
    title: 'السفر بضمير مرتاح',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Ist es noch vertretbar, für einen kurzen Urlaub zu fliegen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ما زال مقبولاً أن نسافر بالطائرة من أجل عطلة قصيرة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum Kurzreisen mit dem Flugzeug so beliebt sind.',
        'بيّن لماذا الرحلات القصيرة بالطائرة محبوبة إلى هذا الحدّ.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Freitagabend nach Lissabon, Sonntagnacht zurück, und das für weniger Geld als eine Bahnfahrt nach Hamburg: Solche Angebote sind verlockend. Vertretbar sind sie meiner Überzeugung nach nur noch in Ausnahmefällen.',
      'Die Beliebtheit dieser Reisen ist leicht zu erklären. Der Alltag wird als eng und hektisch empfunden, sodass bereits zwei Tage in einer fremden Stadt wie eine Befreiung wirken. Hinzu kommen die niedrigen Preise, die unter anderem dadurch zustande kommen, dass Flugbenzin kaum besteuert wird.',
      'Welches Missverhältnis dabei entsteht, verdeutlicht ein einfacher Vergleich. Mein Kollege fährt das ganze Jahr über mit dem Rad ins Büro, um das Klima zu schonen. Mit zwei Wochenendflügen macht er die gesamte Ersparnis zunichte. Er selbst war darüber am meisten erschrocken.',
      'Häufig wird entgegnet, das Flugzeug starte ohnehin, ob man nun mitfliege oder nicht. Kurzfristig mag das zutreffen. Langfristig richtet sich das Angebot jedoch nach der Nachfrage, und leere Maschinen werden irgendwann gestrichen. Berechtigter ist der Einwand, dass Reisen Vorurteile abbaut. Allerdings braucht eine echte Begegnung mehr als vierzig Stunden.',
      'Sinnvoll wären daher klare Regeln: eine Steuer, die mit jedem Flug steigt, das Ende von Strecken unter sechshundert Kilometern und im Gegenzug bequeme Nachtzüge. Wer seine Familie im Ausland besucht, sollte von höheren Abgaben ausgenommen bleiben.',
      'Verzicht muss übrigens nicht Verlust bedeuten. Seit ich seltener und dafür länger verreise, erinnere ich mich wenigstens an die Namen der Orte.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Langfristig richtet sich das Angebot nach der Nachfrage.',
        distractors: [
          'Langfristig richtet sich das Angebot an der Nachfrage nach.',
          'Langfristig das Angebot richtet sich nach der Nachfrage.',
          'Langfristig richtet das Angebot nach der Nachfrage.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich richten nach]].',
      ),
    ],
    message: 'Die niedrigen Preise kommen ___ zustande, dass Flugbenzin kaum besteuert wird. Wer oft fliegt, macht seine Mühe im Alltag ___. Kurze Strecken sollten möglichst bald ___ werden.',
    gaps: [
      WritingGap(
        answer: 'dadurch',
        distractors: ['damit', 'darum'],
        explanation: '[[dadurch, dass]] تذكر الوسيلة، والفعل في آخر الجملة: [[dadurch, dass]].',
      ),
      WritingGap(
        answer: 'zunichte',
        distractors: ['nichts', 'nichtig zu'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[zunichtemachen]].',
      ),
      WritingGap(
        answer: 'gestrichen',
        distractors: ['streichen', 'strichen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … gestrichen werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-09',
    titleGerman: 'Prominente als Vorbilder',
    title: 'المشاهير قدوة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Tragen bekannte Persönlichkeiten eine besondere Verantwortung für ihr Verhalten?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل على الشخصيات المعروفة مسؤولية خاصّة عن سلوكها؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, welchen Einfluss Prominente auf junge Menschen haben.',
        'بيّن تأثير المشاهير في الشباب.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Als ein bekannter Fußballspieler vor laufender Kamera eine Colaflasche beiseiteschob und nach Wasser griff, sprach tagelang die ganze Welt darüber. Schon diese kleine Geste zeigt, welche Macht Prominente besitzen.',
      'Besonders auf Jugendliche üben sie erheblichen Einfluss aus. Wer auf der Suche nach der eigenen Identität ist, orientiert sich an Menschen, die scheinbar alles erreicht haben. Kleidung, Sprache, politische Ansichten und sogar Berufswünsche werden übernommen. Im besten Fall ermutigt ein Star Tausende, über seelische Krankheiten offen zu sprechen.',
      'Im schlechtesten Fall geschieht das Gegenteil. Problematisch wird es, wenn Prominente für fragwürdige Geldanlagen werben oder medizinische Ratschläge erteilen, ohne über Fachwissen zu verfügen. Auch das ständig zur Schau gestellte perfekte Leben kann bei Jugendlichen das Gefühl auslösen, selbst nicht zu genügen.',
      'Nun ließe sich einwenden, dass eine Sängerin zum Singen da sei und nicht zur Erziehung fremder Kinder. Daran ist richtig, dass auch berühmte Menschen Fehler machen dürfen und ein Recht auf Privatsphäre haben. Wer seine Bekanntheit jedoch zu Geld macht, kann sich der Verantwortung für die Folgen nicht einfach entziehen.',
      'Meiner Ansicht nach sollten Prominente nicht perfekt sein müssen, wohl aber ehrlich. Eine Entschuldigung nach einem Fehltritt ist oft lehrreicher als ein makelloser Auftritt. Gleichzeitig dürfen Eltern und Schulen ihre Aufgabe nicht an Berühmtheiten abtreten.',
      'Das wichtigste Vorbild meiner Jugend war übrigens weder reich noch bekannt. Es war mein Chemielehrer, der zugeben konnte, etwas nicht zu wissen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Zwar darf jeder Fehler machen, doch wer wirbt, trägt Verantwortung.',
        distractors: [
          'Jeder macht Fehler, also ist alles egal.',
          'Stars sind sowieso alle verlogen.',
          'Zwar trägt jeder Verantwortung, zwar macht er Fehler.',
        ],
        optionsAreGerman: true,
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[zwar …, doch]].',
      ),
    ],
    message: 'Prominente üben großen Einfluss ___ Jugendliche aus. Manche geben Ratschläge, ohne über Fachwissen zu ___. Wer damit Geld verdient, kann sich der Verantwortung nicht ___.',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'über'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[Einfluss ausüben auf]].',
      ),
      WritingGap(
        answer: 'verfügen',
        distractors: ['verfügt', 'Verfügung'],
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne … zu verfügen]].',
      ),
      WritingGap(
        answer: 'entziehen',
        distractors: ['entzogen', 'zu entziehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann sich … entziehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-10',
    titleGerman: 'Überwachung öffentlicher Plätze',
    title: 'مراقبة الأماكن العامّة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten mehr Kameras an öffentlichen Orten installiert werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي تركيب كاميرات أكثر في الأماكن العامّة؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Zwischen Sicherheit und Freiheit besteht seit jeher ein Spannungsverhältnis. Besonders deutlich tritt es zutage, sobald über Kameras auf Plätzen und in Bahnhöfen gestritten wird.',
      'Die Befürworter verweisen darauf, dass Aufnahmen die Aufklärung von Straftaten erleichtern. Zudem fühlen sich viele Menschen nachts wohler, wenn sie wissen, dass jemand hinsieht. In unübersichtlichen Unterführungen kann eine Kamera außerdem dazu beitragen, dass nach einem Unfall schneller Hilfe eintrifft.',
      'Allerdings werden dabei zwangsläufig auch Tausende Unbeteiligte gefilmt. Wer sich beobachtet weiß, verhält sich anders: Er nimmt womöglich nicht mehr an einer Demonstration teil oder setzt sich nicht mehr zu bestimmten Menschen auf die Bank. Kommt eine automatische Gesichtserkennung hinzu, lassen sich ganze Tagesabläufe nachvollziehen. Solche Daten wecken Begehrlichkeiten.',
      'Wie begrenzt der Nutzen mitunter ist, habe ich in meinem Stadtteil erlebt. Nachdem am Marktplatz vier Kameras angebracht worden waren, verlagerte sich der Drogenhandel zwei Straßen weiter, unmittelbar vor eine Grundschule. Erst helle Laternen, ein beleuchteter Kiosk und zwei Sozialarbeiter brachten eine spürbare Besserung.',
      'Kameras sollten deshalb nur dort erlaubt sein, wo nachweislich häufig Straftaten begangen werden, und nur für eine befristete Zeit. Die Aufnahmen müssten nach wenigen Tagen gelöscht und die Zugriffe von einer unabhängigen Stelle überprüft werden. Eine Erkennung von Gesichtern lehne ich ab.',
      'Sicherheit entsteht in erster Linie dadurch, dass Menschen einander wahrnehmen und im Notfall helfen. Dazu ist keine Kamera imstande.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Aufnahmen müssten nach wenigen Tagen gelöscht werden.',
        distractors: [
          'Die Aufnahmen müssten nach wenigen Tagen löschen werden.',
          'Die Aufnahmen müssten nach wenigen Tagen gelöscht worden.',
          'Die Aufnahmen müssten gelöscht werden nach wenige Tage.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müssten … gelöscht werden]].',
      ),
    ],
    message: 'Kameras können zur Aufklärung von Straftaten ___. Allerdings werden auch viele ___ gefilmt. Die Aufnahmen sollten nur für kurze Zeit gespeichert ___.',
    gaps: [
      WritingGap(
        answer: 'beitragen',
        distractors: ['beigetragen', 'beizutragen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[können … beitragen]].',
      ),
      WritingGap(
        answer: 'Unbeteiligte',
        distractors: ['unbeteiligt', 'Unbeteiligter'],
        explanation: 'بعد الأداة أو أداة الملكية في الجمع تنتهي الصفة بـ[[-en]]: [[viele Unbeteiligte]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wurden'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … gespeichert werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-11',
    titleGerman: 'Mehr Geld für die Kultur',
    title: 'مال أكثر للثقافة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Theater und Museen weiterhin mit öffentlichen Mitteln unterstützt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يستمرّ دعم المسارح والمتاحف بالمال العامّ؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, welche Aufgaben kulturelle Einrichtungen haben.',
        'بيّن مهامّ المؤسّسات الثقافية.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Sobald in den Kassen der Städte Geld fehlt, richtet sich der Blick auf das Theater. Schließlich lasse sich auf eine Opernaufführung leichter verzichten als auf eine Kläranlage, heißt es dann.',
      'Diese Rechnung übersieht, welche Aufgaben kulturelle Einrichtungen erfüllen. Museen bewahren das Gedächtnis einer Gesellschaft, Theater stellen Fragen, für die im Alltag kein Raum bleibt, und in Musikschulen lernen Kinder, aufeinander zu hören. Nicht zuletzt ziehen Kulturangebote Besucher und Fachkräfte an, wovon auch Hotels und Geschäfte profitieren.',
      'In meiner Heimatstadt wurde vor einigen Jahren das kleine Puppentheater geschlossen. Eingespart wurden jährlich neunzigtausend Euro. Was danach fehlte, stand in keiner Tabelle: Die Schulen fanden kein Ziel mehr für ihre Ausflüge, das Café gegenüber gab auf, und das Viertel war abends dunkel. Inzwischen versucht eine Initiative mühsam, das Haus wiederzubeleben.',
      'Kritiker bemängeln nicht ohne Grund, dass vor allem gebildete und wohlhabende Bürger ins Opernhaus gehen, während alle dafür bezahlen. Daraus folgt für mich jedoch nicht, dass die Mittel gestrichen werden müssen. Vielmehr sollten sie an Bedingungen geknüpft werden, etwa an günstige Karten, Auftritte in Randbezirken und Angebote in mehreren Sprachen.',
      'Unter dieser Voraussetzung halte ich die öffentliche Förderung für unverzichtbar. Würde man die Kultur allein dem Markt überlassen, bliebe übrig, was sich gut verkauft, und das Unbequeme verschwände zuerst.',
      'Eine Stadt ohne Kläranlage wird krank. Eine Stadt ohne Kultur wird es ebenfalls, nur bemerkt man es später.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Würde man sparen, bliebe wenig übrig.',
        distractors: [
          'Würde man sparen, wenig bliebe übrig.',
          'Man würde sparen, bliebe wenig übrig.',
          'Wenn würde man sparen, bliebe wenig übrig.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[würde man …, bliebe …]].',
      ),
    ],
    message: 'Die Förderung sollte an klare Bedingungen ___ werden. Viele Häuser bieten inzwischen Karten ___ ermäßigten Preis an. Kritiker ___, dass nur wenige davon profitieren.',
    gaps: [
      WritingGap(
        answer: 'geknüpft',
        distractors: ['knüpfen', 'knüpfend'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollte … geknüpft werden]].',
      ),
      WritingGap(
        answer: 'zum',
        distractors: ['zur', 'beim'],
        explanation:
            '[[zu + dem = zum]] مع المذكّر والمحايد: [[zum ermäßigten Preis]].',
      ),
      WritingGap(
        answer: 'bemängeln',
        distractors: ['bemängelt', 'zu bemängeln'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Kritiker bemängeln]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-12',
    titleGerman: 'Verpflichtendes soziales Jahr',
    title: 'سنة خدمة اجتماعية إلزامية',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten alle jungen Menschen ein Jahr lang für die Gesellschaft arbeiten müssen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يعمل كل الشباب سنة كاملة لخدمة المجتمع إلزامياً؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Erläutern Sie, welche Schwierigkeiten bei der Umsetzung entstehen.',
        'بيّن الصعوبات التي تظهر عند التنفيذ.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'In regelmäßigen Abständen fordern Politiker, alle Schulabgänger zu einem sozialen Jahr zu verpflichten. Auffällig ist dabei, dass diejenigen, die es betrifft, selten zu Wort kommen.',
      'Der Gedanke hat zweifellos seinen Reiz. Junge Menschen kämen mit Lebenswelten in Berührung, die ihnen sonst verschlossen blieben. Wer einmal einen Hundertjährigen gefüttert hat, sieht das Alter mit anderen Augen. Überdies würden sich Jugendliche verschiedener Herkunft begegnen, und manche entdeckten vielleicht einen Beruf, an den sie nie gedacht hätten.',
      'Bei der Umsetzung zeigen sich jedoch erhebliche Schwierigkeiten. Jedes Jahr müssten mehrere Hunderttausend Plätze geschaffen, Unterkünfte bezahlt und die Jugendlichen angeleitet werden. Letzteres fiele ausgerechnet dem Personal zu, das bereits heute überlastet ist.',
      'Oft wird das Argument vorgebracht, ein Jahr Dienst habe noch niemandem geschadet. Das mag sein, rechtfertigt aber keinen derart tiefen Eingriff in die Freiheit des Einzelnen. Ein unmotivierter Helfer nützt einem kranken Menschen wenig. Zudem wäre es fragwürdig, ausgerechnet jene Generation in die Pflicht zu nehmen, die ohnehin die Kosten der Klimakrise und der Renten tragen wird.',
      'Ich plädiere daher für ein freiwilliges Jahr, das wirklich attraktiv ist: mit einer Bezahlung, von der man leben kann, freier Fahrt mit der Bahn und einer Anrechnung auf Studium oder Ausbildung. Schon heute gibt es mehr Bewerber als Plätze.',
      'Solange das so ist, brauchen wir keinen Zwang, sondern schlicht ein besseres Angebot. Gemeinsinn lässt sich wecken, verordnen lässt er sich nicht.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Gemeinsinn lässt sich wecken, aber nicht verordnen.',
        distractors: [
          'Gemeinsinn lässt wecken, aber nicht verordnen.',
          'Gemeinsinn lässt sich geweckt, aber nicht verordnet.',
          'Gemeinsinn lassen sich wecken, aber nicht verordnen.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[lässt sich wecken]].',
      ),
    ],
    message: 'Junge Menschen kämen dabei mit anderen Lebenswelten in ___. Ein Zwang ___ jedoch einen tiefen Eingriff in die Freiheit dar. Das Jahr sollte auf das Studium ___ werden.',
    gaps: [
      WritingGap(
        answer: 'Berührung',
        distractors: ['berührt', 'berühren'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[in Berührung kommen]].',
      ),
      WritingGap(
        answer: 'stellt',
        distractors: ['stellen', 'gestellt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[der Zwang stellt … dar]].',
      ),
      WritingGap(
        answer: 'angerechnet',
        distractors: ['anrechnen', 'anzurechnen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollte … angerechnet werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-13',
    titleGerman: 'Organspende',
    title: 'التبرّع بالأعضاء',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte jeder Mensch automatisch als Organspender gelten, solange er nicht widerspricht?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يُعدّ كل إنسان متبرّعاً بأعضائه ما لم يعترض؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum es zu wenige Spenderorgane gibt.',
        'بيّن لماذا عدد الأعضاء المتبرَّع بها قليل.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Tausende Menschen warten in Deutschland auf ein neues Herz, eine Leber oder eine Niere. Viele von ihnen warten vergeblich. Umso drängender ist die Frage, wie sich die Zahl der Spenden erhöhen lässt.',
      'Der Mangel erklärt sich nur zum Teil aus grundsätzlicher Ablehnung. In Umfragen äußert sich die Mehrheit positiv, doch nur ein Bruchteil füllt tatsächlich einen Ausweis aus. Über den eigenen Tod denkt niemand gern nach, also verschiebt man die Entscheidung. Hinzu kommt, dass Kliniken mögliche Spender nicht immer erkennen oder melden.',
      'Wie schwer die Last für die Angehörigen wiegt, habe ich im Bekanntenkreis erfahren. Nach einem Unfall sollte ein Vater binnen weniger Stunden entscheiden, was sein Sohn gewollt hätte. Er wusste es nicht und lehnte ab. Bis heute fragt er sich, ob das richtig war.',
      'Gegen eine automatische Zustimmung wird eingewandt, dass Schweigen kein Einverständnis bedeute. Dieser Einwand ist gewichtig, denn über den eigenen Körper sollte jeder frei bestimmen können. Wer die Sprache nicht versteht oder nie informiert wurde, darf nicht unwissentlich zum Spender werden.',
      'Trotzdem befürworte ich die Widerspruchslösung, sofern bestimmte Voraussetzungen erfüllt sind: Alle Bürger werden mehrfach und in ihrer Sprache angeschrieben, der Widerspruch ist mit einem Klick möglich, und im Zweifel werden die Angehörigen befragt.',
      'Eine Pflicht zur Spende gibt es dadurch nicht, wohl aber eine Pflicht zum Nachdenken. Diese halte ich angesichts der vielen Wartenden für zumutbar.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Das ist sinnvoll, sofern alle gut informiert werden.',
        distractors: [
          'Das ist sinnvoll, sofern werden alle gut informiert.',
          'Das ist sinnvoll, sofern alle gut informieren werden.',
          'Sofern alle gut informiert werden, das ist sinnvoll.',
        ],
        optionsAreGerman: true,
        explanation: '[[sofern]] و[[falls]] للشرط، والفعل في آخر الجملة: [[sofern alle … informiert werden]].',
      ),
    ],
    message: 'Viele Menschen verschieben die Entscheidung, weil sie ungern über den Tod ___. Schweigen darf nicht als ___ gelten. Ein Widerspruch müsste jederzeit möglich ___.',
    gaps: [
      WritingGap(
        answer: 'nachdenken',
        distractors: ['denken nach', 'nachgedacht'],
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil sie … nachdenken]].',
      ),
      WritingGap(
        answer: 'Einverständnis',
        distractors: ['einverstanden sein', 'Verständigung'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[einverstanden ← das Einverständnis]].',
      ),
      WritingGap(
        answer: 'sein',
        distractors: ['haben', 'werden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[müsste möglich sein]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-14',
    titleGerman: 'Sprache im Wandel',
    title: 'لغة تتغيّر',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Schaden englische Wörter der deutschen Sprache?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل تضرّ الكلمات الإنجليزية باللغة الألمانية؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Im „Meeting“ wird das „Feedback“ zum „Update“ besprochen, anschließend gibt es „Lunch“. Angesichts solcher Sätze sehen manche das Ende der deutschen Sprache gekommen. Ich halte diese Sorge für übertrieben, wenn auch nicht für grundlos.',
      'Dass so viele englische Ausdrücke übernommen werden, hängt mit der weltweiten Vernetzung von Wirtschaft, Forschung und Unterhaltung zusammen. Neue Techniken bringen ihre Namen gleich mit. Überdies gilt Englisch als modern, weshalb die Werbung gern darauf zurückgreift.',
      'Ein Blick in die Geschichte beruhigt. Im 18. Jahrhundert klagte man in ähnlicher Weise über das Französische. Vieles verschwand wieder, anderes blieb und fällt niemandem mehr auf: Wer denkt bei „Balkon“, „Möbel“ oder „Onkel“ noch an eine Bedrohung? Zudem macht sich das Deutsche fremde Wörter zu eigen. „Ich habe das Dokument gedownloadet“ mag nicht schön klingen, folgt aber brav den Regeln der deutschen Grammatik.',
      'Ein Gegenargument lässt sich dennoch nicht von der Hand weisen. Wo Behörden, Ärzte oder die Bahn englische Begriffe benutzen, werden Menschen ausgeschlossen, die diese nicht verstehen, darunter viele Ältere und auch manche Zugewanderte. Mir selbst wurde beigebracht, „Auskunft“ zu sagen; am Bahnhof suchte ich dann vergeblich danach.',
      'Entscheidend ist deshalb für mich nicht die Herkunft eines Wortes, sondern seine Verständlichkeit. Im Gespräch unter Fachleuten schadet Englisch niemandem, in einem amtlichen Schreiben hat es nichts zu suchen.',
      'Eine Sprache stirbt nicht daran, dass sie Gäste aufnimmt. Gefährlich wird es erst, wenn man aufhört, in ihr zu denken, zu streiten und zu scherzen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Entscheidend ist nicht die Herkunft, sondern die Verständlichkeit.',
        distractors: [
          'Entscheidend ist nicht die Herkunft, aber die Verständlichkeit doch.',
          'Entscheidend nicht ist die Herkunft, sondern die Verständlichkeit.',
          'Entscheidend ist nicht die Herkunft, sondern ist verständlich die.',
        ],
        optionsAreGerman: true,
        explanation:
            '[[nicht … sondern]] تصحّح المعلومة: [[nicht …, sondern]].',
      ),
    ],
    message: 'Die Entwicklung hängt mit der weltweiten Vernetzung ___. Die Werbung greift gern ___ englische Ausdrücke zurück. Das Argument ist nicht von der Hand zu ___.',
    gaps: [
      WritingGap(
        answer: 'zusammen',
        distractors: ['ab', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[hängt … zusammen]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[zurückgreifen auf]].',
      ),
      WritingGap(
        answer: 'weisen',
        distractors: ['wiesen', 'gewiesen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[nicht von der Hand zu weisen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-15',
    titleGerman: 'Lebenslanges Lernen',
    title: 'التعلّم مدى الحياة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Beschäftigte gesetzlich verpflichtet sein, sich regelmäßig weiterzubilden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي إلزام الموظّفين قانونياً بالتكوين المستمرّ؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Früher lernte man einen Beruf, übte ihn vierzig Jahre lang aus und ging in Rente. Von dieser Vorstellung müssen wir uns wohl verabschieden.',
      'Verantwortlich dafür ist vor allem das Tempo des technischen Wandels. Tätigkeiten, die gestern noch von Hand erledigt wurden, übernehmen heute Programme. Zugleich verlängert sich das Arbeitsleben, sodass Kenntnisse, die mit zwanzig erworben wurden, unmöglich bis siebzig ausreichen können.',
      'Wer sich weiterbildet, sichert sich folglich nicht nur seinen Arbeitsplatz. Er gewinnt Selbstvertrauen, lernt Menschen aus anderen Bereichen kennen und bleibt geistig beweglich. Auch die Betriebe, die häufig über fehlende Fachkräfte klagen, profitieren davon, denn eigene Leute zu schulen ist in der Regel günstiger, als neue zu suchen.',
      'Eine gesetzliche Pflicht sehe ich gleichwohl skeptisch. Gegner führen zu Recht an, dass erzwungenes Lernen selten Früchte trägt. Ich erinnere mich an ein Pflichtseminar, bei dem die Hälfte der Teilnehmer heimlich Kreuzworträtsel löste. Bei Ärzten oder Piloten hingegen, von deren Wissen Menschenleben abhängen, ist eine Verpflichtung selbstverständlich gerechtfertigt.',
      'Zweckmäßiger wäre ein Recht auf Weiterbildung: zehn bezahlte Tage im Jahr, frei wählbare Kurse und eine Beratung, die nicht vom Arbeitgeber abhängt. Besonders berücksichtigt werden müssten Schichtarbeiter und Eltern kleiner Kinder, denen es weniger an Interesse als an Zeit mangelt.',
      'Neugier ist jedem Menschen angeboren. Die Aufgabe der Politik besteht nicht darin, sie zu befehlen, sondern die Hindernisse zu beseitigen, die ihr im Weg stehen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Eine Pflicht ist gerechtfertigt, wenn Menschenleben davon abhängen.',
        distractors: [
          'Eine Pflicht ist gerechtfertigt, wenn Menschenleben hängen davon ab.',
          'Eine Pflicht ist gerechtfertigt, wenn davon abhängen Menschenleben.',
          'Eine Pflicht gerechtfertigt ist, wenn Menschenleben davon abhängen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn … davon abhängen]].',
      ),
    ],
    message: 'Von alten Vorstellungen müssen wir uns ___. Vielen Eltern mangelt es nicht an Interesse, sondern ___ Zeit. Die Politik sollte Hindernisse aus dem Weg ___.',
    gaps: [
      WritingGap(
        answer: 'verabschieden',
        distractors: ['verabschiedet', 'abschieden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[müssen uns … verabschieden]].',
      ),
      WritingGap(
        answer: 'an',
        distractors: ['um', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[es mangelt an]].',
      ),
      WritingGap(
        answer: 'räumen',
        distractors: ['geräumt', 'zu räumen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … aus dem Weg räumen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-16',
    titleGerman: 'Tourismus und seine Grenzen',
    title: 'السياحة وحدودها',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten beliebte Reiseziele die Zahl der Besucher begrenzen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تحدّد الوجهات المحبوبة عدد الزوّار؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wie Einheimische unter dem Massentourismus leiden.',
        'بيّن كيف يعاني السكّان المحليون من السياحة الكثيفة.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Es gehört zu den Widersprüchen des Reisens, dass wir unberührte Orte suchen und sie gerade dadurch berühren. An manchen Zielen ist die Belastung inzwischen so groß, dass über Obergrenzen nachgedacht wird.',
      'Leidtragende sind in erster Linie die Einheimischen. Wohnungen werden an Feriengäste vermietet, woraufhin die Mieten steigen und Familien an den Stadtrand ziehen. Wo früher ein Bäcker war, werden nun Kühlschrankmagnete verkauft. Dazu kommen Müll, Lärm und überfüllte Busse.',
      'Beobachten lässt sich das in einem kleinen Bergdorf, das ich seit meiner Kindheit kenne. Nachdem ein Foto des Sees im Internet verbreitet worden war, kamen an manchen Tagen mehr als dreitausend Besucher zu zweihundert Bewohnern. Viele blieben nur für ein Selbstporträt. Eine alte Bäuerin stellte schließlich ein Schild auf: „Ich bin keine Kulisse.“',
      'Gegen Beschränkungen wird vorgebracht, dass ganze Regionen vom Tourismus leben. Tatsächlich wäre es verantwortungslos, Tausende Arbeitsplätze aufs Spiel zu setzen. Allerdings geben Tagesgäste vergleichsweise wenig aus, während jene, die länger bleiben, auch im Gasthof essen und beim Handwerker kaufen. Weniger Besucher bedeuten also nicht zwangsläufig geringere Einnahmen.',
      'Als sinnvoll erachte ich Eintrittskarten mit festen Uhrzeiten für besonders empfindliche Orte, eine Obergrenze für Ferienwohnungen sowie eine Abgabe, deren Ertrag unmittelbar den Bewohnern zugutekommt. Preise allein dürfen nicht entscheiden, sonst wird Schönheit zum Vorrecht der Reichen.',
      'Schützen lässt sich ein Ort letztlich nur gemeinsam mit denen, die dort leben. Man sollte sie fragen, bevor man ihnen Regeln auferlegt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man sollte die Bewohner fragen, bevor man Regeln beschließt.',
        distractors: [
          'Man sollte die Bewohner fragen, bevor beschließt man Regeln.',
          'Man sollte die Bewohner fragen, vorher man Regeln beschließt.',
          'Man sollte fragen die Bewohner, bevor man Regeln beschließt.',
        ],
        optionsAreGerman: true,
        explanation: '[[bevor]] للحدث الذي يأتي بعده، والفعل في آخر الجملة: [[bevor man … beschließt]].',
      ),
    ],
    message: 'Viele Regionen ___ vom Tourismus. Die Einnahmen sollten den Bewohnern ___. Niemand möchte Arbeitsplätze aufs Spiel ___.',
    gaps: [
      WritingGap(
        answer: 'leben',
        distractors: ['lebt', 'beleben'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[viele Regionen leben]].',
      ),
      WritingGap(
        answer: 'zugutekommen',
        distractors: ['zugutekommt', 'zugutegekommen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollten … zugutekommen]].',
      ),
      WritingGap(
        answer: 'setzen',
        distractors: ['gesetzt', 'zu setzen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[aufs Spiel setzen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-17',
    titleGerman: 'Wissenschaft und Vertrauen',
    title: 'العلم والثقة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Forscherinnen und Forscher sich stärker an öffentlichen Debatten beteiligen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يشارك الباحثون أكثر في النقاشات العامّة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum manche Menschen der Wissenschaft misstrauen.',
        'بيّن لماذا لا يثق بعض الناس بالعلم.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Nie zuvor stand so viel gesichertes Wissen so vielen Menschen zur Verfügung. Dennoch hat man bisweilen den Eindruck, dass eine lautstarke Behauptung mehr zählt als eine sorgfältige Untersuchung.',
      'Das Misstrauen hat unterschiedliche Wurzeln. Fachsprache schreckt ab, und wer sich ausgeschlossen fühlt, wendet sich einfacheren Erklärungen zu. Außerdem korrigiert sich die Forschung ständig selbst. Was innerhalb der Wissenschaft als Stärke gilt, wirkt von außen wie Unsicherheit: „Gestern war Kaffee ungesund, heute ist er gesund, was denn nun?“',
      'Würden sich Forschende häufiger zu Wort melden, ließe sich manches Missverständnis vermeiden. Sie könnten erklären, wie Ergebnisse überhaupt entstehen und wie sicher sie sind. An unserer Volkshochschule beantwortet eine Physikerin einmal im Monat sämtliche Fragen des Publikums, auch die absurden. Der Saal ist jedes Mal bis auf den letzten Platz besetzt.',
      'Verschweigen darf man die Risiken allerdings nicht. Wer öffentlich auftritt, wird im Netz nicht selten beleidigt oder bedroht. Überdies verlangen Talkshows nach zugespitzten Sätzen, während Erkenntnis von Einschränkungen lebt. Es besteht die Gefahr, dass am Ende nicht die Klügsten, sondern die Unterhaltsamsten eingeladen werden.',
      'Dennoch überwiegen in meinen Augen die Vorteile. Universitäten sollten verständliches Erklären bereits im Studium vermitteln und als Leistung anerkennen, anstatt allein Fachartikel zu zählen. Ebenso wichtig ist, dass sie angefeindete Mitarbeiter schützen.',
      'Vertrauen entsteht nicht dadurch, dass man Zweifel verbietet. Es wächst, wo jemand sagt: „Das wissen wir, das vermuten wir, und das wissen wir noch nicht.“',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man sollte erklären, anstatt nur Fachartikel zu zählen.',
        distractors: [
          'Man sollte erklären, anstatt nur Fachartikel zählen.',
          'Man sollte erklären, anstatt zu nur Fachartikel zählen.',
          'Man sollte zu erklären, anstatt nur Fachartikel zu zählen.',
        ],
        optionsAreGerman: true,
        explanation: '[[anstatt]] و[[statt]] مع [[zu]] والمصدر عندما يكون الفاعل نفسه: [[anstatt … zu zählen]].',
      ),
    ],
    message: 'Forschende sollten sich häufiger zu Wort ___. Wer sich ausgeschlossen fühlt, wendet sich einfachen Erklärungen ___. Es besteht die Gefahr, dass Aussagen verkürzt ___.',
    gaps: [
      WritingGap(
        answer: 'melden',
        distractors: ['gemeldet', 'zu melden'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[sich zu Wort melden]].',
      ),
      WritingGap(
        answer: 'zu',
        distractors: ['an', 'ab'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[wendet sich … zu]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[dass Aussagen verkürzt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-18',
    titleGerman: 'Freiwilligenarbeit',
    title: 'العمل التطوّعي',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Darf der Staat wichtige Aufgaben den Freiwilligen überlassen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجوز للدولة أن تترك مهامّ مهمّة للمتطوّعين؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, was Menschen dazu bewegt, sich freiwillig zu engagieren.',
        'بيّن ما يدفع الناس إلى التطوّع.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Ohne Ehrenamtliche stünde in Deutschland vieles still: Kein Sportverein, keine Tafel und auf dem Land auch kaum eine Feuerwehr käme ohne sie aus. Gerade deshalb muss man fragen, wo Engagement endet und Ausnutzung beginnt.',
      'Die Beweggründe der Helfenden sind so vielfältig wie sie selbst. Manche möchten etwas zurückgeben, andere suchen nach dem Berufsleben eine sinnvolle Aufgabe oder schlicht Gesellschaft. Für Zugewanderte kann ein Ehrenamt überdies der schnellste Weg sein, Sprache und Menschen kennenzulernen.',
      'Riskant wird es, sobald der Staat sich auf diese Bereitschaft verlässt, um Geld zu sparen. Freiwillige sind nicht immer entsprechend ausgebildet, können jederzeit aufhören und tragen mitunter eine Verantwortung, der sie nicht gewachsen sind. Zugleich werden bezahlte Stellen überflüssig gemacht.',
      'Ich selbst habe zwei Jahre lang Geflüchtete zu Behörden begleitet. Anfangs ging es um einen Nachmittag pro Woche. Am Ende übersetzte ich bei Arztgesprächen, füllte Asylunterlagen aus und wurde nachts angerufen. Als ich um Unterstützung bat, hieß es freundlich, man sei mir außerordentlich dankbar. Kurz darauf habe ich erschöpft aufgegeben.',
      'Daraus ziehe ich folgende Schlüsse: Was ein Mensch zum Leben braucht, also Pflege, Sicherheit und rechtliche Beratung, muss der Staat gewährleisten. Freiwillige dürfen ergänzen, aber nicht ersetzen. Sie benötigen Schulungen, eine Versicherung und feste Ansprechpartner sowie das Recht, Nein zu sagen.',
      'Dankbarkeit ist schön, und eine Urkunde schmückt jede Wand. Die größte Anerkennung besteht jedoch darin, Hilfsbereitschaft nicht als billigen Rohstoff zu betrachten.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Freiwillige dürfen ergänzen, aber nicht ersetzen.',
        distractors: [
          'Freiwillige dürfen zu ergänzen, aber nicht zu ersetzen.',
          'Freiwillige dürfen ergänzen, sondern nicht ersetzen.',
          'Freiwillige ergänzen dürfen, aber nicht ersetzen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[dürfen ergänzen]].',
      ),
    ],
    message: 'Manche Aufgaben sind so schwer, dass Freiwillige ihnen nicht ___ sind. Der Staat muss die Grundversorgung ___. Wer hilft, braucht eine Schulung ___ eine Versicherung.',
    gaps: [
      WritingGap(
        answer: 'gewachsen',
        distractors: ['wachsen', 'erwachsen'],
        explanation: 'مع هذا الفعل أو الصفة يأتي الشخص في [[Dativ]]: [[ihnen gewachsen sein]].',
      ),
      WritingGap(
        answer: 'gewährleisten',
        distractors: ['gewährleistet', 'zu gewährleisten'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[muss … gewährleisten]].',
      ),
      WritingGap(
        answer: 'sowie',
        distractors: ['sowohl', 'als'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[eine Schulung sowie eine Versicherung]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-19',
    titleGerman: 'Autonome Fahrzeuge',
    title: 'المركبات ذاتية القيادة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten selbstfahrende Autos den Menschen am Steuer eines Tages ganz ersetzen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تحلّ السيّارات الذاتية القيادة يوماً محلّ الإنسان خلف المقود تماماً؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Erläutern Sie, welche rechtlichen und moralischen Fragen offen sind.',
        'بيّن الأسئلة القانونية والأخلاقية المفتوحة.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Geben Sie einen Ausblick auf die Zukunft.',
        'اذكر توقّعاتك للمستقبل.',
      ),
    ],
    model: [
      'Ein Auto, das nie müde wird, nie telefoniert und niemals beleidigt hupt, klingt nach einer vernünftigen Erfindung. Bevor wir ihm jedoch das Steuer überlassen, sollten einige Fragen geklärt sein.',
      'Der größte Gewinn läge in der Sicherheit, denn die weitaus meisten Unfälle sind auf menschliches Versagen zurückzuführen. Darüber hinaus erhielten Menschen, die aus Alters- oder Krankheitsgründen nicht fahren dürfen, ein Stück Selbstständigkeit zurück. Würden Fahrzeuge geteilt, ließe sich zudem ein Großteil der Parkplätze in Grünflächen verwandeln.',
      'Ungeklärt ist hingegen, wer im Schadensfall haftet: der Besitzer, der Hersteller oder derjenige, der das Programm geschrieben hat? Noch heikler sind moralische Fragen. Soll ein Wagen, der nicht mehr bremsen kann, eher seine Insassen oder die Fußgänger schützen? Menschen entscheiden so etwas im Schreck. Eine Maschine führt aus, was jemand zuvor in aller Ruhe festgelegt hat.',
      'Skeptiker befürchten außerdem den Verlust Hunderttausender Arbeitsplätze bei Taxi- und Lieferdiensten. Diese Sorge ist berechtigt. Andererseits fehlen schon heute Tausende Busfahrer, sodass fahrerlose Kleinbusse gerade auf dem Land eine Lücke schließen könnten, ohne jemanden zu verdrängen.',
      'Wahrscheinlich werden sich autonome Fahrzeuge schrittweise durchsetzen, zuerst auf Autobahnen und festen Strecken, später in den Städten. Entscheidend wird sein, dass unabhängige Prüfer Zugang zu den Daten bekommen und Unfälle öffentlich untersucht werden, wie es in der Luftfahrt üblich ist.',
      'Mein Großvater, der mit 88 Jahren widerwillig seinen Führerschein abgegeben hat, würde morgen einsteigen. Er stellt nur eine Bedingung: Das Auto dürfe seinen Fahrstil nicht kommentieren.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Viele Unfälle sind auf menschliche Fehler zurückzuführen.',
        distractors: [
          'Viele Unfälle sind auf menschliche Fehler zurückführen.',
          'Viele Unfälle haben auf menschliche Fehler zurückzuführen.',
          'Viele Unfälle sind auf menschlichen Fehlern zurückzuführen.',
        ],
        optionsAreGerman: true,
        explanation: '[[sein + zu + Infinitiv]] بمعنى يجب أو يمكن: [[sind … zurückzuführen]].',
      ),
    ],
    message: 'Unklar ist, wer im Schadensfall ___. Fahrerlose Busse könnten auf dem Land eine Lücke ___. Die neue Technik wird sich nur schrittweise ___.',
    gaps: [
      WritingGap(
        answer: 'haftet',
        distractors: ['haften', 'gehaftet'],
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wer im Schadensfall haftet]].',
      ),
      WritingGap(
        answer: 'schließen',
        distractors: ['geschlossen', 'zu schließen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnten … schließen]].',
      ),
      WritingGap(
        answer: 'durchsetzen',
        distractors: ['durchgesetzt', 'durchzusetzen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[wird sich … durchsetzen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-20',
    titleGerman: 'Lob und Tadel in der Erziehung',
    title: 'المدح واللوم في التربية',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Werden Kinder heute zu viel gelobt?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يُمدح الأطفال اليوم أكثر من اللازم؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      '„Toll gerutscht!“, ruft ein Vater auf dem Spielplatz, obwohl die Schwerkraft den wesentlichen Teil der Arbeit übernommen hat. Gelobt wird heute viel, vielleicht sogar unablässig. Doch tut das den Kindern gut?',
      'Verständlich ist diese Entwicklung allemal. Viele Eltern wurden selbst streng erzogen und möchten es besser machen. Zudem haben Familien heutzutage weniger Kinder, auf die sich folglich mehr Aufmerksamkeit richtet. Ratgeber und soziale Medien verstärken den Eindruck, jedes unbedachte Wort könne bleibenden Schaden anrichten.',
      'Ständige Begeisterung birgt indes Gefahren. Wer für jede Kleinigkeit gefeiert wird, handelt irgendwann um des Beifalls willen. Bleibt dieser aus, etwa in der Schule, bricht die Motivation zusammen. Überdies durchschauen Kinder leeres Lob erstaunlich schnell und trauen dann auch dem ernst gemeinten nicht mehr.',
      'Aufschlussreich war für mich ein Nachmittag mit meiner sechsjährigen Nichte. Auf ihr Bild reagierte ich mit dem üblichen „Wunderschön!“. Sie sah mich streng an und sagte: „Du hast gar nicht richtig geguckt.“ Also setzte ich mich zu ihr und fragte, weshalb das Pferd fünf Beine habe. Es sei eben ein schnelles Pferd, erklärte sie strahlend, und zeichnete eine Stunde lang weiter.',
      'Meiner Auffassung nach brauchen Kinder daher weniger Urteile, gleichgültig ob gut oder schlecht, und mehr echtes Interesse. Rückmeldungen sollten sich auf die Mühe beziehen und nicht auf die Person. Auch Kritik gehört dazu, sofern sie sachlich bleibt und einen Weg aufzeigt.',
      'Das fünfbeinige Pferd hängt inzwischen an meinem Kühlschrank. Gelobt habe ich es nicht. Ich habe mich dafür bedankt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Rückmeldungen sollten sich auf die Mühe beziehen.',
        distractors: [
          'Rückmeldungen sollten auf die Mühe beziehen.',
          'Rückmeldungen sollten sich an die Mühe beziehen.',
          'Rückmeldungen sollten sich auf der Mühe beziehen.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[sich beziehen auf]].',
      ),
    ],
    message: 'Ständiges Lob ___ Gefahren. Manche Kinder strengen sich nur noch ___ des Beifalls willen an. Bleibt der Beifall ___, verlieren sie die Lust.',
    gaps: [
      WritingGap(
        answer: 'birgt',
        distractors: ['bergen', 'geborgen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ständiges Lob birgt]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['wegen', 'für'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[um des Beifalls willen]].',
      ),
      WritingGap(
        answer: 'aus',
        distractors: ['ab', 'auf'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[bleibt … aus]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-21',
    titleGerman: 'Anonyme Bewerbungen',
    title: 'طلبات عمل بلا اسم',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Bewerbungen künftig ohne Namen, Foto und Alter eingereicht werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تُقدَّم طلبات العمل مستقبلاً دون اسم أو صورة أو عمر؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wie Vorurteile die Auswahl beeinflussen.',
        'بيّن كيف تؤثّر الأحكام المسبقة في الاختيار.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Zwei Lebensläufe mit gleicher Ausbildung und gleichen Noten, lediglich der Name unterscheidet sich. Trotzdem wird die eine Person häufiger eingeladen als die andere. Zu diesem Ergebnis gelangen Untersuchungen seit Jahren.',
      'Dahinter steckt nicht zwangsläufig böse Absicht. Wer täglich hundert Mappen sichtet, urteilt innerhalb von Sekunden und bevorzugt unbewusst, was ihm vertraut erscheint. Ein ausländisch klingender Name, ein Kopftuch auf dem Foto oder ein Geburtsjahr vor 1970 genügen, um im falschen Stapel zu landen.',
      'Anonyme Verfahren setzen genau hier an. Sie lenken den Blick auf Fähigkeiten und Erfahrungen und verschaffen Menschen eine Gelegenheit, die sonst nie zum Gespräch erschienen wären. Auch für die Unternehmen ist das vorteilhaft, entgehen ihnen doch bislang geeignete Fachkräfte. Eine Freundin namens Fatma erhielt nach vierzig Absagen ihre erste Einladung, als eine Stadtverwaltung das anonyme Verfahren erprobte. Heute leitet sie dort ein Team.',
      'Eingewandt wird, dass die Benachteiligung dadurch bloß auf das Vorstellungsgespräch verschoben werde. Völlig ausschließen lässt sich das nicht. Erfahrungsgemäß fällt es jedoch schwerer, einen Menschen abzulehnen, der einem gegenübersitzt und überzeugt, als ein Blatt Papier beiseitezulegen.',
      'Ich befürworte das Verfahren daher als ersten Schritt, zumindest in Behörden und großen Betrieben. Hinzukommen müssten gemischte Auswahlgruppen, einheitliche Fragen und die Pflicht, Absagen zu begründen.',
      'Das eigentliche Ziel bleibt freilich eine Gesellschaft, in der niemand seinen Namen verbergen muss, um fair beurteilt zu werden. Bis dahin halte ich ein leeres Feld für besser als ein voreiliges Urteil.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Niemand sollte seinen Namen verbergen müssen.',
        distractors: [
          'Niemand sollte seinen Namen müssen verbergen.',
          'Niemand sollte seinen Namen zu verbergen müssen.',
          'Niemand sollte sein Name verbergen müssen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … verbergen müssen]].',
      ),
    ],
    message: 'Viele Entscheidungen werden ___ weniger Sekunden getroffen. Unternehmen ___ dadurch geeignete Fachkräfte. Absagen müssten künftig ___ werden.',
    gaps: [
      WritingGap(
        answer: 'innerhalb',
        distractors: ['während dem', 'zwischen'],
        explanation:
            'حرف الجرّ هذا يأخذ [[Genitiv]]: [[innerhalb weniger Sekunden]].',
      ),
      WritingGap(
        answer: 'entgehen',
        distractors: ['entgeht', 'entgangen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[den Unternehmen entgehen Fachkräfte]].',
      ),
      WritingGap(
        answer: 'begründet',
        distractors: ['begründen', 'Begründung'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müssten … begründet werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-22',
    titleGerman: 'Stille im Alltag',
    title: 'الهدوء في الحياة اليومية',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Haben wir verlernt, Stille auszuhalten?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل نسينا كيف نتحمّل الصمت؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Erläutern Sie, welche Wirkung Stille auf den Menschen haben kann.',
        'بيّن تأثير الهدوء في الإنسان.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Im Fahrstuhl läuft Musik, im Wartezimmer ein Fernseher und beim Joggen ein Podcast. Wirklich still ist es beinahe nirgends mehr, und oft sind wir es selbst, die dafür sorgen.',
      'Dass wir die Stille meiden, hat zunächst technische Gründe: Unterhaltung passt in jede Hosentasche. Tiefer reicht wohl die Vorstellung, jede Minute müsse genutzt werden. Wer nur aus dem Fenster schaut, gerät in den Verdacht, nichts zu tun zu haben. Und schließlich hört man in der Stille auch Gedanken, denen man lieber aus dem Weg ginge.',
      'Dabei ist ihre Wirkung gut belegt. Bei Ruhe sinkt der Blutdruck, die Konzentration nimmt zu, und nicht selten stellen sich Einfälle gerade dann ein, wenn man nicht nach ihnen sucht. Allerdings empfindet nicht jeder sie als wohltuend. Für einsame Menschen kann Stille bedrückend sein, weshalb man sie niemandem verordnen sollte.',
      'Im vergangenen Herbst verbrachte ich fünf Tage in einem Kloster, in dem beim Essen geschwiegen wird. Am ersten Abend erschien mir das Klappern der Löffel unerträglich laut. Am dritten Tag bemerkte ich, dass ich zum ersten Mal seit Jahren eine Suppe wirklich geschmeckt hatte.',
      'Verlernt haben wir die Stille also nicht, wir sind nur aus der Übung. Hilfreich wären kleine Gewohnheiten: eine Bahnfahrt ohne Kopfhörer, ein Raum der Ruhe in jeder Schule, ein Abend ohne Bildschirm. Auch Cafés könnten auf Musik verzichten, ohne Gäste zu verlieren.',
      'Es geht mir nicht darum, die Welt zum Schweigen zu bringen. Mir würde es genügen, wenn man sie gelegentlich wieder hören könnte.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es würde mir genügen, wenn es ruhiger wäre.',
        distractors: [
          'Es würde mir genügen, wenn es wäre ruhiger.',
          'Es genügt mich, wenn es ruhiger würde sein.',
          'Es würde mich genügen, wenn es ruhiger wäre.',
        ],
        optionsAreGerman: true,
        explanation: '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[würde genügen, wenn … wäre]].',
      ),
    ],
    message: 'Wer nichts tut, gerät schnell in ___, faul zu sein. Bei Ruhe ___ die Konzentration zu. Manchen Gedanken geht man lieber aus dem ___.',
    gaps: [
      WritingGap(
        answer: 'Verdacht',
        distractors: ['verdächtig', 'Verdachten'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[in Verdacht geraten]].',
      ),
      WritingGap(
        answer: 'nimmt',
        distractors: ['nehmen', 'genommen'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[die Konzentration nimmt zu]].',
      ),
      WritingGap(
        answer: 'Weg',
        distractors: ['weg', 'Wege'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[aus dem Weg gehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-23',
    titleGerman: 'Eine Prüfung für Hundehalter',
    title: 'اختبار لأصحاب الكلاب',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte man vor dem Kauf eines Hundes eine Prüfung ablegen müssen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي اجتياز اختبار قبل شراء كلب؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, welche Probleme durch unüberlegte Käufe entstehen.',
        'بيّن المشكلات الناتجة عن الشراء دون تفكير.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Für das Angeln braucht man in Deutschland einen Schein, für das Halten eines vierzig Kilo schweren Hundes vielerorts nicht. Dieser Gegensatz verdient eine genauere Betrachtung.',
      'Immer wieder werden Hunde spontan angeschafft, weil sie auf Bildern niedlich wirken. Dass sie täglich drei Stunden Zeit beanspruchen, fünfzehn Jahre alt werden können und beim Tierarzt beträchtliche Summen kosten, zeigt sich erst später. Die Folgen sind überfüllte Tierheime, gestresste Tiere und verärgerte Nachbarn. Mitunter kommt es auch zu gefährlichen Bissen.',
      'Eine Prüfung vor dem Kauf könnte dem vorbeugen. Wer lernen muss, wie ein Hund droht und was er frisst, entscheidet überlegter. Zudem gewinnt man Zeit, denn mancher Wunsch erledigt sich binnen weniger Wochen von selbst. Unseriöse Händler, die Welpen aus dem Kofferraum verkaufen, verlören einen Teil ihrer Kundschaft.',
      'Dagegen wird angeführt, Tierliebe lasse sich nicht abfragen, und zusätzliche Gebühren träfen vor allem ältere Menschen mit kleiner Rente, für die ein Hund oft der wichtigste Gefährte sei. Dieser Hinweis ist berechtigt. Ein Kurs müsste folglich günstig sein und dürfte nicht zur bürokratischen Hürde werden.',
      'Vorstellen könnte ich mir zwei kostenlose Abende mit einer Tierärztin, einen praktischen Teil im Tierheim und eine kurze Prüfung, die beliebig oft wiederholt werden darf. Wer ein Tier aus dem Heim aufnimmt, zahlt im ersten Jahr keine Hundesteuer.',
      'Ich selbst habe an einem solchen Kurs freiwillig teilgenommen und anschließend auf einen Hund verzichtet. Es war vermutlich die tierfreundlichste Entscheidung meines Lebens.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Prüfung darf beliebig oft wiederholt werden.',
        distractors: [
          'Die Prüfung darf beliebig oft wiederholen werden.',
          'Die Prüfung darf beliebig oft zu wiederholt werden.',
          'Die Prüfung dürfen beliebig oft wiederholt werden.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[darf … wiederholt werden]].',
      ),
    ],
    message: 'Ein Kurs könnte vielen Problemen ___. Manche Wünsche ___ sich nach kurzer Zeit von selbst. Der Kurs darf nicht zu einer Hürde ___.',
    gaps: [
      WritingGap(
        answer: 'vorbeugen',
        distractors: ['vorgebeugt', 'vorzubeugen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte … vorbeugen]].',
      ),
      WritingGap(
        answer: 'erledigen',
        distractors: ['erledigt', 'zu erledigen'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[manche Wünsche erledigen sich]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'geworden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf … werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-24',
    titleGerman: 'Kunst aus dem Computer',
    title: 'فنّ من الحاسوب',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann ein von künstlicher Intelligenz erzeugtes Bild Kunst sein?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يمكن أن تكون صورة أنتجها الذكاء الاصطناعي فنّاً؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, was ein Kunstwerk Ihrer Meinung nach ausmacht.',
        'بيّن ما الذي يجعل العمل فنّاً في رأيك.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Ein paar Wörter eintippen, zehn Sekunden warten, und schon erscheint ein Gemälde, für das Rembrandt Monate gebraucht hätte. Die Frage, ob es sich dabei um Kunst handelt, berührt unser Verständnis vom schöpferischen Menschen.',
      'Für mich entsteht Kunst dort, wo jemand etwas mitteilen möchte, das sich anders nicht sagen lässt. Technisches Können gehört häufig dazu, ist aber nicht ausschlaggebend. Wesentlicher sind die Entscheidungen, die ein Mensch trifft, die Zweifel, die ihn begleiten, und die Erfahrung, aus der er schöpft. Ein Programm hat weder Liebeskummer noch Angst vor dem Tod.',
      'Beunruhigend finde ich vor allem die wirtschaftlichen Folgen. Die Systeme wurden mit Millionen von Werken trainiert, deren Urheber weder gefragt noch bezahlt wurden. Eine befreundete Illustratorin hat binnen eines Jahres die Hälfte ihrer Aufträge verloren, teilweise an Bilder, die ihrem eigenen Stil verblüffend ähnlich sehen.',
      'Andererseits wird zu Recht daran erinnert, dass auch die Fotografie einst als seelenlose Technik verspottet wurde. Heute hängt sie in jedem bedeutenden Museum. Benutzt eine Künstlerin den Computer als Werkzeug, verwirft, verändert und kombiniert sie, so spricht nichts dagegen, das Ergebnis als Kunst zu bezeichnen.',
      'Ausschlaggebend ist demnach nicht das Werkzeug, sondern der menschliche Anteil. Ich halte es für geboten, maschinell erzeugte Bilder deutlich zu kennzeichnen und Künstler zu entschädigen, deren Arbeiten verwendet wurden.',
      'Übrigens hat meine Tochter kürzlich ein Porträt von mir gezeichnet. Die Ohren sitzen am Hals. Kein Programm der Welt hätte mich so getroffen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es handelt sich um ein Werkzeug, nicht um einen Künstler.',
        distractors: [
          'Es handelt um ein Werkzeug, nicht um einen Künstler.',
          'Es handelt sich um einem Werkzeug, nicht um einem Künstler.',
          'Es handelt sich über ein Werkzeug, nicht über einen Künstler.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[es handelt sich um]].',
      ),
    ],
    message: 'Viele Künstler wurden weder gefragt ___ bezahlt. Maschinell erzeugte Bilder sollten deutlich ___ werden. Die Urheber müsste man angemessen ___.',
    gaps: [
      WritingGap(
        answer: 'noch',
        distractors: ['oder', 'und'],
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[weder … noch]].',
      ),
      WritingGap(
        answer: 'gekennzeichnet',
        distractors: ['kennzeichnen', 'bekannt'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … gekennzeichnet werden]].',
      ),
      WritingGap(
        answer: 'entschädigen',
        distractors: ['entschädigt', 'zu entschädigen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[müsste man … entschädigen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-25',
    titleGerman: 'Tierversuche in der Forschung',
    title: 'التجارب على الحيوانات',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind Versuche an Tieren für die medizinische Forschung noch zu rechtfertigen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ما زالت التجارب على الحيوانات من أجل البحث الطبّي مبرَّرة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wozu solche Versuche durchgeführt werden.',
        'بيّن الغرض من هذه التجارب.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Kaum jemand möchte, dass Tiere leiden, und kaum jemand möchte auf wirksame Medikamente verzichten. In diesem Zwiespalt bewegt sich die Debatte über Tierversuche seit Jahrzehnten.',
      'Bevor ein neuer Wirkstoff erstmals einem Menschen verabreicht wird, muss feststehen, dass er nicht giftig ist. Zu diesem Zweck wird er an Mäusen, Ratten und seltener an größeren Tieren getestet. Auch bei der Erforschung von Krankheiten wie Krebs oder Parkinson haben derartige Versuche zu Fortschritten geführt, denen viele ihr Leben verdanken.',
      'Tierschützer halten dem entgegen, dass sich die Ergebnisse häufig gar nicht übertragen lassen. Zahlreiche Mittel, die bei Mäusen erfolgreich waren, blieben beim Menschen wirkungslos. Noch grundsätzlicher ist der Einwand, dass wir kein Recht hätten, fühlende Wesen als Material zu behandeln. Beides sollte man nicht leichtfertig abtun.',
      'Glücklicherweise nehmen die Alternativen zu. Im Labor gezüchtete Zellverbände ahmen menschliche Organe nach, und Computermodelle sagen Wirkungen immer zuverlässiger voraus. Für Kosmetika sind Tierversuche in der Europäischen Union bereits verboten, ohne dass deshalb jemand auf Seife verzichten müsste.',
      'Einen sofortigen Ausstieg kann ich dennoch nicht unterstützen, da ich als Mutter eines chronisch kranken Kindes weiß, was Hoffnung bedeutet. Ich fordere jedoch einen verbindlichen Zeitplan, deutlich mehr Geld für Ersatzmethoden und die Pflicht, auch gescheiterte Versuche zu veröffentlichen, damit niemand sie sinnlos wiederholt.',
      'Rechtfertigen lässt sich allenfalls, was wirklich unvermeidbar ist. Wer das ernst nimmt, muss alles daransetzen, dass diese Kategorie Jahr für Jahr kleiner wird.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Der Einwand ist berechtigt, ändert aber nichts am Bedarf.',
        distractors: [
          'Der Einwand kommt von Träumern.',
          'Tierschützer übertreiben eben gern.',
          'Der Einwand ist berechtigt, weil er unberechtigt ist.',
        ],
        optionsAreGerman: true,
        explanation: 'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[der Einwand ist berechtigt, … aber]].',
      ),
    ],
    message: 'Die Ergebnisse lassen sich nicht immer auf den Menschen ___. Computermodelle sagen Wirkungen immer genauer ___. Auch gescheiterte Versuche sollten ___ werden.',
    gaps: [
      WritingGap(
        answer: 'übertragen',
        distractors: ['überträgt', 'zu übertragen'],
        explanation: '[[sich lassen]] مع المصدر بمعنى يمكن: [[lassen sich … übertragen]].',
      ),
      WritingGap(
        answer: 'voraus',
        distractors: ['vorher', 'vor'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sagen … voraus]].',
      ),
      WritingGap(
        answer: 'veröffentlicht',
        distractors: ['veröffentlichen', 'öffentlich'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … veröffentlicht werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-26',
    titleGerman: 'Frauen in Führungspositionen',
    title: 'نساء في مناصب قيادية',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind feste Quoten der richtige Weg zu mehr Gleichberechtigung?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل الحصص الثابتة هي الطريق الصحيح نحو مساواة أكثر؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche weiteren Veränderungen notwendig sind.',
        'بيّن التغييرات الأخرى اللازمة.',
      ),
    ],
    model: [
      'Frauen schließen ihr Studium im Durchschnitt mit besseren Noten ab als Männer. Je höher man in den Unternehmen jedoch aufsteigt, desto seltener begegnet man ihnen. Von selbst scheint sich das Problem nicht zu lösen.',
      'Die Ursachen liegen zum Teil in der ungleichen Verteilung der Familienarbeit. Nach der Geburt eines Kindes reduzieren überwiegend Mütter ihre Stunden, und zwar ausgerechnet in jenen Jahren, in denen über Karrieren entschieden wird. Hinzu kommt, dass Vorgesetzte gern Menschen befördern, in denen sie sich selbst wiedererkennen.',
      'Verbindliche Quoten durchbrechen diesen Kreislauf. Sie zwingen Firmen dazu, gezielt nach geeigneten Kandidatinnen zu suchen, und schaffen Vorbilder. Als bei uns erstmals eine Frau die Werksleitung übernahm, bewarben sich im folgenden Jahr doppelt so viele Mädchen um eine Ausbildung in der Technik.',
      'Häufig heißt es, eine Quote ersetze Leistung durch Geschlecht. Dahinter steht allerdings die Annahme, bislang sei ausschließlich nach Leistung ausgewählt worden, und das darf bezweifelt werden. Berechtigt erscheint mir hingegen die Sorge, dass Frauen als bloße „Quotenfrauen“ abgestempelt werden. Dagegen helfen klare, öffentlich einsehbare Kriterien.',
      'Mit Zahlen allein ist es freilich nicht getan. Nötig sind verlässliche Kinderbetreuung, Führungsstellen in Teilzeit und Väter, die ebenso selbstverständlich zu Hause bleiben, wenn das Kind Fieber hat. Auch Gehälter sollten offengelegt werden.',
      'Eine Quote ist in meinen Augen wie ein Gerüst an einem Haus: nicht schön, aber eine Zeit lang unentbehrlich. Abbauen kann man sie, sobald das Gebäude von allein steht.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Je höher man steigt, desto seltener trifft man Frauen.',
        distractors: [
          'Je höher man steigt, desto man trifft seltener Frauen.',
          'Je höher steigt man, desto seltener trifft man Frauen.',
          'Je hoch man steigt, desto selten trifft man Frauen.',
        ],
        optionsAreGerman: true,
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je höher …, desto seltener]].',
      ),
    ],
    message: 'Quoten zwingen Firmen ___, gezielt zu suchen. Bisher wurde nicht immer nach Leistung ___. Mit Zahlen allein ist es nicht ___.',
    gaps: [
      WritingGap(
        answer: 'dazu',
        distractors: ['damit', 'daran'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[zwingen zu: dazu]].',
      ),
      WritingGap(
        answer: 'ausgewählt',
        distractors: ['auswählen', 'auszuwählen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurde … ausgewählt]].',
      ),
      WritingGap(
        answer: 'getan',
        distractors: ['tun', 'gemacht sein'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[damit ist es nicht getan]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-27',
    titleGerman: 'Einsamkeit im Alter',
    title: 'الوحدة في الشيخوخة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Was kann eine Gesellschaft gegen die Einsamkeit älterer Menschen unternehmen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: ماذا يمكن للمجتمع أن يفعل ضدّ وحدة كبار السنّ؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Erläutern Sie, welche Folgen Einsamkeit haben kann.',
        'بيّن نتائج الوحدة الممكنة.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Schlagen Sie konkrete Maßnahmen vor.', 'اقترح إجراءات محدّدة.'),
    ],
    model: [
      'In dem Haus, in dem ich wohne, kannte jeder den alten Herrn Wendt vom Sehen. Dass er seit Wochen mit niemandem gesprochen hatte, erfuhren wir erst, als er im Treppenhaus stürzte. Leider ist er kein Einzelfall.',
      'Die Gründe für diese Entwicklung sind bekannt. Familien leben heute über das ganze Land verstreut, der Partner stirbt, und mit dem Ruhestand fallen die täglichen Begegnungen weg. Zugleich verschwinden Orte wie Postfilialen oder kleine Läden, in denen man ohne besonderen Anlass ins Gespräch kam.',
      'Wie ernst die Folgen sind, wird oft unterschätzt. Anhaltende Einsamkeit erhöht das Risiko für Herzkrankheiten, Depressionen und Demenz. Zudem ziehen sich Betroffene immer weiter zurück, weil sie das Gefühl haben, anderen zur Last zu fallen. So verstärkt sich das Problem selbst.',
      'Dass bereits kleine Schritte wirken, hat unsere Hausgemeinschaft erlebt. Nach dem Sturz richteten wir im ehemaligen Fahrradkeller eine Kaffeestube ein, die mittwochs geöffnet ist. Herr Wendt repariert dort inzwischen Spielzeug und beschwert sich, er komme kaum noch zum Fernsehen.',
      'Auf gesellschaftlicher Ebene schlage ich dreierlei vor: Erstens sollten Hausärzte einsame Patienten an Vereine und Gruppen vermitteln dürfen. Zweitens müssten Kommunen Räume bereitstellen, die nichts kosten und ohne Auto erreichbar sind. Drittens könnten Schulen Partnerschaften mit Seniorenheimen eingehen, von denen beide Seiten lernen.',
      'Kein Gesetz kann Freundschaft verordnen. Eine Stadt lässt sich aber so gestalten, dass Menschen sich begegnen. Der Rest beginnt meist mit einer sehr einfachen Frage: „Möchten Sie einen Kaffee?“',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Er hat das Gefühl, anderen zur Last zu fallen.',
        distractors: [
          'Er hat das Gefühl, anderen zur Last fallen.',
          'Er hat das Gefühl, andere zur Last zu fallen.',
          'Er hat das Gefühl, zu fallen anderen zur Last.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[das Gefühl haben, … zu fallen]].',
      ),
    ],
    message: 'Mit dem Ruhestand ___ viele Begegnungen weg. Betroffene ziehen sich immer weiter ___. Städte sollten kostenlose Räume ___.',
    gaps: [
      WritingGap(
        answer: 'fallen',
        distractors: ['fällt', 'gefallen'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[die Begegnungen fallen weg]].',
      ),
      WritingGap(
        answer: 'zurück',
        distractors: ['ab', 'aus'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[sie ziehen sich … zurück]].',
      ),
      WritingGap(
        answer: 'bereitstellen',
        distractors: ['bereitgestellt', 'bereitzustellen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollten … bereitstellen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-28',
    titleGerman: 'Dialekt oder Hochdeutsch',
    title: 'اللهجة أم الفصحى',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Dialekte in Schule und Beruf mehr Platz bekommen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تأخذ اللهجات مكاناً أكبر في المدرسة والعمل؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Argumentieren Sie anhand eigener Erlebnisse mit Dialekten.',
        'دافع عن رأيك من خلال مواقف عشتها مع اللهجات.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Als ich nach fünf Jahren Deutschunterricht in Freiburg aus dem Zug stieg, verstand ich zunächst kein einziges Wort. Mein erster Gedanke war, ich hätte versehentlich die falsche Sprache gelernt.',
      'Tatsächlich gehen die Dialekte im deutschsprachigen Raum seit Jahrzehnten zurück. Wer häufig umzieht, passt sich an. Fernsehen und Internet verbreiten überall dieselbe Sprache, und manche Eltern befürchten, ihr Kind könnte wegen seiner Mundart für ungebildet gehalten werden.',
      'Dabei haben Dialekte viel zu bieten. Sie vermitteln Zugehörigkeit und bewahren Ausdrücke, für die das Hochdeutsche keine Entsprechung kennt. Sprachwissenschaftler weisen überdies darauf hin, dass Kinder, die Mundart und Standardsprache beherrschen, ähnliche Vorteile haben wie zweisprachig aufgewachsene.',
      'Mir hat der Dialekt schließlich Türen geöffnet. Solange ich sorgfältiges Hochdeutsch sprach, blieb ich im Fußballverein der höfliche Gast. An dem Tag, an dem mir versehentlich ein alemannisches „Ha jo!“ herausrutschte, lachte die ganze Kabine, und seither gehöre ich dazu. Als Araber kam mir die Situation im Grunde bekannt vor: Auch bei uns lernt man in der Schule eine andere Sprache, als man zu Hause spricht.',
      'Ich spreche mich deshalb dafür aus, Dialekte im Unterricht als Reichtum zu behandeln, in Liedern, Texten und Vergleichen. Die Standardsprache muss trotzdem jeder sicher beherrschen, denn sie ermöglicht Verständigung über Regionen hinweg. In Ämtern und Krankenhäusern, wo es auf jedes Wort ankommt, sollte man auf Zugewanderte Rücksicht nehmen.',
      'Hochdeutsch ist gewissermaßen der Anzug, Mundart die Lieblingsjacke. Gut angezogen ist, wer weiß, wann er was trägt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kinder werden für ungebildet gehalten.',
        distractors: [
          'Kinder werden als ungebildet gehalten.',
          'Kinder werden für ungebildet halten.',
          'Kinder für ungebildet werden gehalten.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[halten für]].',
      ),
    ],
    message: 'Dialekte ___ seit Jahrzehnten zurück. Ich spreche mich ___ aus, sie im Unterricht zu behandeln. Man sollte auf Zugewanderte ___ nehmen.',
    gaps: [
      WritingGap(
        answer: 'gehen',
        distractors: ['geht', 'gegangen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Dialekte gehen zurück]].',
      ),
      WritingGap(
        answer: 'dafür',
        distractors: ['davon', 'darüber'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[sich aussprechen für: dafür]].',
      ),
      WritingGap(
        answer: 'Rücksicht',
        distractors: ['rücksichtsvoll', 'Rückblick'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[Rücksicht nehmen auf]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-29',
    titleGerman: 'Umstrittene Straßennamen',
    title: 'أسماء شوارع مثيرة للجدل',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Straßen umbenannt werden, die nach historisch belasteten Personen heißen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي تغيير أسماء الشوارع التي تحمل أسماء شخصيات تاريخية مُدانة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum Straßennamen mehr sind als eine Adresse.',
        'بيّن لماذا أسماء الشوارع أكثر من مجرّد عنوان.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Fast täglich schreiben wir Namen auf Briefumschläge, über die wir nichts wissen. Erst wenn jemand genauer nachforscht, stellt sich mitunter heraus, dass der Namensgeber Verbrechen begangen oder gerechtfertigt hat. Was dann?',
      'Ein Straßenname dient nicht allein der Orientierung. Er ist eine Ehrung und zeigt, wen eine Stadt für erinnerungswürdig hält. Für die Nachfahren von Opfern muss es unerträglich sein, täglich an einem Schild vorbeizugehen, das einen Täter würdigt. Dass bis heute kaum Frauen auf unseren Stadtplänen vorkommen, ist ebenfalls eine Aussage.',
      'Gegner von Umbenennungen warnen davor, Geschichte auszulöschen. Außerdem verweisen sie auf den Aufwand: neue Ausweise, neue Visitenkarten, verwirrte Lieferanten. Den zweiten Punkt halte ich für lösbar, sofern die Stadt die Kosten übernimmt. Der erste wiegt schwerer. Verschwindet ein Name spurlos, verschwindet tatsächlich auch die Gelegenheit, darüber zu sprechen.',
      'Es gibt jedoch Wege zwischen Vergessen und Verherrlichen. Mancherorts wird unter dem Schild eine Tafel angebracht, die über Leben und Taten der Person aufklärt. Anderswo erhält die Straße den Namen eines Opfers, und der alte Name bleibt noch einige Jahre lesbar durchgestrichen. Dadurch wird der Wandel selbst sichtbar.',
      'Eine Umbenennung befürworte ich dann, wenn jemand nachweislich an schweren Verbrechen beteiligt war. In allen übrigen Fällen ziehe ich eine Erläuterung vor. Beschließen sollten darüber nicht allein Fachleute, sondern auch die Menschen, die dort wohnen.',
      'Städte schreiben sich fortwährend neu. Es spricht nichts dagegen, dabei gelegentlich einen Fehler zu korrigieren, solange man die Korrektur nicht verschweigt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es stellte sich heraus, dass er Verbrechen begangen hatte.',
        distractors: [
          'Es stellte sich heraus, dass er hatte Verbrechen begangen.',
          'Es herausstellte sich, dass er Verbrechen begangen hatte.',
          'Es stellte heraus, dass er Verbrechen begangen hatte.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[dass]] يأتي الفعل المصرّف في آخر الجملة: [[dass er … begangen hatte]].',
      ),
    ],
    message: 'Viele warnen ___, Geschichte auszulöschen. Eine Tafel könnte über das Leben der Person ___. Die Stadt sollte die Kosten ___.',
    gaps: [
      WritingGap(
        answer: 'davor',
        distractors: ['dafür', 'daran'],
        explanation:
            'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[warnen vor: davor]].',
      ),
      WritingGap(
        answer: 'aufklären',
        distractors: ['aufgeklärt', 'aufzuklären'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte … aufklären]].',
      ),
      WritingGap(
        answer: 'übernehmen',
        distractors: ['übernommen', 'zu übernehmen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … übernehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-30',
    titleGerman: 'Studieren vom Sofa aus',
    title: 'الدراسة الجامعية من البيت',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Kann ein reines Online-Studium die Universität vor Ort ersetzen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يمكن لدراسة عبر الإنترنت فقط أن تحلّ محلّ الجامعة الحضورية؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Geben Sie einen Ausblick auf die Zukunft.',
        'اذكر توقّعاتك للمستقبل.',
      ),
    ],
    model: [
      'Die Vorlesung um acht Uhr morgens im Schlafanzug zu verfolgen, ist zweifellos bequem. Ob man dabei auch studiert oder lediglich Informationen aufnimmt, steht auf einem anderen Blatt.',
      'Für viele Menschen eröffnet das Online-Studium überhaupt erst den Zugang zur Hochschule. Wer Kinder betreut, abseits der großen Städte lebt oder berufstätig ist, kann sich die Zeit frei einteilen. Aufgezeichnete Vorträge lassen sich anhalten und wiederholen, was besonders Studierenden zugutekommt, deren Muttersprache nicht Deutsch ist. Zudem entfallen die Mietkosten in teuren Universitätsstädten.',
      'Die Kehrseite ist nicht zu übersehen. Fernstudiengänge werden weitaus häufiger abgebrochen, weil Struktur und Gemeinschaft fehlen. Manche Fächer sind auf Labore, Werkstätten oder Patienten angewiesen. Und schließlich drohen Studierende zu vereinsamen, wenn sie ihre Kommilitonen nur als Kacheln auf dem Bildschirm kennen.',
      'Ich habe beides erlebt. Während meines ersten Jahres fanden sämtliche Seminare digital statt, und ich bestand alle Prüfungen mit guten Noten. Das Fach wirklich lieben gelernt habe ich allerdings erst später, als wir nach einem Seminar bis Mitternacht in der Mensa über einen einzigen Satz von Kant stritten. Solche Zufälle lassen sich nicht einplanen.',
      'Ich rechne damit, dass sich Mischformen durchsetzen werden: Grundlagen lernt man in eigenem Tempo zu Hause, und die gemeinsame Zeit am Campus dient der Diskussion, dem Experiment und der Begegnung. Für Berufstätige sollte daneben auch ein vollständig digitales Angebot bestehen bleiben.',
      'Die Universität der Zukunft braucht also vermutlich weniger Hörsäle. Auf eine gute Cafeteria wird sie keinesfalls verzichten können.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Manche Fächer sind auf Labore angewiesen.',
        distractors: [
          'Manche Fächer sind an Labore angewiesen.',
          'Manche Fächer sind auf Laboren angewiesen.',
          'Manche Fächer haben auf Labore angewiesen.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[angewiesen sein auf]].',
      ),
    ],
    message: 'Wer berufstätig ist, kann sich die Zeit frei ___. Viele Fernstudiengänge werden vorzeitig ___. Die gemeinsame Zeit am Campus ___ der Diskussion.',
    gaps: [
      WritingGap(
        answer: 'einteilen',
        distractors: ['eingeteilt', 'einzuteilen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[kann sich … einteilen]].',
      ),
      WritingGap(
        answer: 'abgebrochen',
        distractors: ['abbrechen', 'abzubrechen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … abgebrochen]].',
      ),
      WritingGap(
        answer: 'dient',
        distractors: ['dienen', 'gedient'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[die Zeit dient der Diskussion]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-31',
    titleGerman: 'Windräder vor der Haustür',
    title: 'توربينات الرياح قرب البيت',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Müssen Anwohner den Bau von Windkraftanlagen hinnehmen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجب على السكّان المجاورين قبول بناء توربينات الرياح؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum es Widerstand gegen Windräder gibt.',
        'بيّن لماذا توجد معارضة لتوربينات الرياح.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Erneuerbare Energien befürworten in Umfragen nahezu alle. Soll das Windrad allerdings in Sichtweite des eigenen Gartens entstehen, schlägt die Zustimmung nicht selten in Protest um.',
      'Wer diesen Widerstand als bloßen Egoismus abtut, macht es sich zu leicht. Anwohner fürchten um den Wert ihrer Häuser, um ihren Schlaf und um eine Landschaft, mit der sie Erinnerungen verbinden. Naturschützer sorgen sich um Greifvögel und Fledermäuse. Vor allem aber haben viele den Eindruck, dass über ihre Köpfe hinweg entschieden wird und die Gewinne anderswo landen.',
      'Dennoch lässt sich die Gegenfrage nicht vermeiden, woher der Strom denn sonst kommen soll. Auch Kohle hat Landschaften zerstört und ganze Dörfer verschwinden lassen, und die Folgen der Erderwärmung treffen am Ende auch den schönsten Garten. Irgendwo müssen die Anlagen also stehen.',
      'Wie es gelingen kann, führt ein Dorf in Nordfriesland vor, in dem Bekannte von mir wohnen. Dort gehören die Windräder den Bewohnern selbst. Von den Einnahmen wurden ein Kindergarten, schnelles Internet und ein Bürgerbus finanziert. Auf die Frage nach dem Lärm antwortete mir ein Landwirt lächelnd, das sei das Geräusch seiner Rente.',
      'Unerlässlich sind demnach verbindliche Regeln: ausreichender Abstand zu Wohnhäusern, Abschaltung in der Zeit des Vogelzugs, frühzeitige Beteiligung und ein gesetzlicher Anspruch der Gemeinden auf einen Teil des Gewinns. Liegt all das vor, sollte ein Projekt nicht mehr jahrelang blockiert werden können.',
      'Hinnehmen müssen Anwohner nicht alles. Mitgestalten dürfen und mitverdienen sollten sie hingegen unbedingt, denn Betroffene werden am ehesten überzeugt, wenn man sie zu Beteiligten macht.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man sollte Betroffene zu Beteiligten machen.',
        distractors: [
          'Man sollte Betroffene für Beteiligten machen.',
          'Man sollte Betroffene zu Beteiligte machen.',
          'Man sollte Betroffenen zu Beteiligten machen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الأداة أو أداة الملكية في الجمع تنتهي الصفة بـ[[-en]]: [[zu Beteiligten machen]].',
      ),
    ],
    message: 'Viele Anwohner ___ um den Wert ihrer Häuser. Gemeinden sollten einen Anspruch ___ einen Teil des Gewinns haben. Das Projekt darf nicht jahrelang blockiert ___.',
    gaps: [
      WritingGap(
        answer: 'fürchten',
        distractors: ['fürchtet', 'gefürchtet'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Anwohner fürchten]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[Anspruch auf]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[darf … blockiert werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-32',
    titleGerman: 'Wählen mit sechzehn',
    title: 'التصويت في سنّ السادسة عشرة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte das Wahlalter bei allen Wahlen auf sechzehn Jahre gesenkt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي خفض سنّ الانتخاب إلى السادسة عشرة في كل الانتخابات؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Voraussetzungen dafür erfüllt sein müssten.',
        'بيّن الشروط التي يجب توفّرها.',
      ),
    ],
    model: [
      'Mit sechzehn darf man in Deutschland eine Ausbildung beginnen, Steuern zahlen und einen Traktor lenken. Über die Regierung des Landes mitentscheiden darf man bei Bundestagswahlen bislang nicht.',
      'Für eine Absenkung spricht, dass Jugendliche am längsten mit den Folgen heutiger Beschlüsse leben müssen, sei es beim Klima, bei den Schulden oder bei der Rente. In einer alternden Gesellschaft geraten ihre Anliegen leicht aus dem Blick. Außerdem deuten Erfahrungen aus Österreich darauf hin, dass Menschen, die früh wählen, dies später regelmäßiger tun.',
      'Skeptiker halten Sechzehnjährige für zu unreif und zu leicht beeinflussbar. Zweifellos lassen sich manche von kurzen Videos verführen. Dieses Schicksal teilen sie jedoch mit etlichen Erwachsenen, denen niemand deswegen das Wahlrecht absprechen würde. Reife ist kein geeignetes Kriterium, da sie sich weder messen noch an einem Geburtstag festmachen lässt.',
      'Im Unterricht, den ich an einer Gesamtschule gebe, veranstalten wir vor jeder Wahl eine Probeabstimmung. Zu Beginn rollen viele mit den Augen. Spätestens wenn die Klasse die Programme vergleicht, entbrennen Diskussionen, die in ihrer Sachlichkeit mancher Fernsehrunde überlegen sind. Eine Schülerin sagte neulich: „Schade, dass meine Stimme nur aus Papier ist.“',
      'Damit eine Absenkung sinnvoll ist, müsste politische Bildung allerdings in allen Schulformen fest verankert werden und nicht erst in der Oberstufe beginnen. Lehrkräfte bräuchten dafür Zeit, Fortbildungen und Schutz vor Einflussnahme.',
      'Unter diesen Umständen plädiere ich für das Wahlrecht ab sechzehn. Wer Jugendlichen Verantwortung zutraut, wird vielleicht nicht immer das gewünschte Ergebnis erhalten, aber mit großer Wahrscheinlichkeit wachere Bürger.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Reife lässt sich weder messen noch vorschreiben.',
        distractors: [
          'Reife lässt sich weder messen oder vorschreiben.',
          'Reife lässt sich nicht weder messen noch vorschreiben.',
          'Reife weder lässt sich messen noch vorschreiben.',
        ],
        optionsAreGerman: true,
        explanation:
            'أداة الربط من جزأين، ولكل جزء أول جزؤه الثاني: [[weder … noch]].',
      ),
    ],
    message: 'Die Anliegen der Jugend geraten leicht aus dem ___. Erfahrungen aus Österreich deuten darauf ___, dass frühes Wählen wirkt. Politische Bildung müsste fest verankert ___.',
    gaps: [
      WritingGap(
        answer: 'Blick',
        distractors: ['blicken', 'Blicken'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[aus dem Blick geraten]].',
      ),
      WritingGap(
        answer: 'hin',
        distractors: ['her', 'an'],
        explanation: 'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[deuten darauf hin]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wurde'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müsste … verankert werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-33',
    titleGerman: 'Private Schulen',
    title: 'المدارس الخاصّة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Verschärfen private Schulen die soziale Ungleichheit?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل تزيد المدارس الخاصّة من عدم المساواة الاجتماعية؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Erläutern Sie, welche Auswirkungen das auf staatliche Schulen hat.',
        'بيّن تأثير ذلك في المدارس الحكومية.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'In manchen Großstädten melden Eltern ihr Kind bereits in der Schwangerschaft bei einer Privatschule an. Was für die einzelne Familie vernünftig erscheinen mag, wirft für die Gesellschaft unbequeme Fragen auf.',
      'Die wachsende Nachfrage erklärt sich vor allem aus der Unzufriedenheit mit dem öffentlichen Angebot. Ausfallende Stunden, überfüllte Klassen und undichte Dächer schrecken ab. Andere suchen gezielt eine bestimmte Pädagogik, kleinere Gruppen oder Unterricht in zwei Sprachen. Nicht wenige hoffen insgeheim auch auf nützliche Kontakte.',
      'Für die staatlichen Schulen hat das spürbare Konsequenzen. Es verabschieden sich nämlich gerade jene Eltern, die Druck machen, vorlesen und Feste organisieren könnten. Zurück bleiben Klassen, in denen sich die Schwierigkeiten häufen, was wiederum weitere Familien zum Wechsel bewegt. Kinder aus unterschiedlichen Milieus begegnen sich dadurch immer seltener.',
      'Zugunsten der Privatschulen lässt sich anführen, dass sie neue Methoden erproben, von denen später alle profitieren. Etliche vergeben zudem Stipendien. Das ist anzuerkennen, ändert jedoch wenig am Gesamtbild, solange ein Freiplatz die Ausnahme bleibt und der monatliche Beitrag das Einkommen einer Verkäuferin auffrisst.',
      'Verbieten würde ich Privatschulen nicht. Wer aber öffentliches Geld erhält, sollte verpflichtet werden, das Schulgeld nach dem Einkommen zu staffeln und einen festen Anteil von Kindern aus ärmeren Familien aufzunehmen. Dringender noch ist es, die staatlichen Schulen so auszustatten, dass niemand vor ihnen flüchten möchte.',
      'Bildung darf keine Ware sein, deren Qualität vom Kontostand abhängt. Die beste Antwort auf teure Schulen sind gute Schulen für alle.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Qualität darf nicht vom Einkommen abhängen.',
        distractors: [
          'Die Qualität darf nicht am Einkommen abhängen.',
          'Die Qualität darf nicht vom Einkommen abzuhängen.',
          'Die Qualität darf vom Einkommen nicht hängen ab.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[abhängen von]].',
      ),
    ],
    message: 'Die Entwicklung wirft unbequeme Fragen ___. Kinder aus verschiedenen Milieus begegnen ___ immer seltener. Das Schulgeld sollte nach dem Einkommen gestaffelt ___.',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'ab'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[wirft … auf]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['einander sich', 'ihnen'],
        explanation: 'الفعل يأتي مع الضمير المنعكس الموافق للفاعل: [[sie begegnen sich]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollte … gestaffelt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-34',
    titleGerman: 'Die Kunst des Scheiterns',
    title: 'فنّ الفشل',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Brauchen wir einen anderen Umgang mit Fehlern?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل نحتاج إلى تعامل مختلف مع الأخطاء؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, wie Betriebe und Schulen offener mit Fehlern umgehen könnten.',
        'بيّن كيف يمكن للشركات والمدارس أن تتعامل مع الأخطاء بانفتاح أكثر.',
      ),
    ],
    model: [
      '„Wer hat das verbockt?“ lautet in vielen Besprechungen die erste Frage. Die zweite, nämlich was sich daraus lernen lässt, kommt häufig gar nicht mehr zur Sprache.',
      'Unsere Angst vor Fehlern wird früh angelegt. In der Schule markiert der rote Stift, was misslungen ist, selten jedoch, was gelang. Hinzu tritt eine Arbeitswelt, in der Sicherheit und Genauigkeit einen hohen Stellenwert genießen. Das hat gute Seiten, denn niemand wünscht sich eine experimentierfreudige Brückenstatikerin. Übertragen auf alle Lebensbereiche, lähmt diese Haltung allerdings.',
      'Die Folgen sind paradox: Wo Fehler bestraft werden, verschwinden sie nicht, sie werden lediglich vertuscht. Kleine Pannen wachsen sich dann unbemerkt zu großen aus. Überdies wagt kaum noch jemand etwas Neues, und gute Einfälle bleiben in der Schublade liegen.',
      'Dass es anders geht, beweist die Luftfahrt. Piloten können Beinaheunfälle melden, ohne Nachteile befürchten zu müssen, und die gesamte Branche wertet die Berichte aus. Auf diese Weise ist das Fliegen zu einer der sichersten Fortbewegungsarten geworden. Einige Krankenhäuser haben das System inzwischen übernommen.',
      'Schulen könnten Entwürfe und Überarbeitungen ebenso würdigen wie das fertige Ergebnis. In Betrieben sollten Vorgesetzte mit gutem Beispiel vorangehen und eigene Irrtümer ansprechen. In meiner Abteilung stellen wir uns einmal im Monat den „lehrreichsten Fehler“ vor. Anfangs war es peinlich, mittlerweile wird herzlich gelacht und eifrig mitgeschrieben.',
      'Fehlerfreundlich zu sein, heißt keineswegs, nachlässig zu werden. Es bedeutet, denselben Fehler nur einmal zu machen, weil man über ihn sprechen durfte.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Wo Fehler bestraft werden, werden sie vertuscht.',
        distractors: [
          'Wo Fehler bestraft werden, sie werden vertuscht.',
          'Wo Fehler werden bestraft, werden sie vertuscht.',
          'Wo Fehler bestrafen werden, werden sie vertuscht.',
        ],
        optionsAreGerman: true,
        explanation: 'الفعل المصرّف في المكان الثاني، مهما كان ما تبدأ به الجملة: [[wo …, werden sie vertuscht]].',
      ),
    ],
    message: 'Oft kommt die wichtigste Frage gar nicht zur ___. Piloten melden Pannen, ohne Nachteile ___ zu müssen. Vorgesetzte sollten mit gutem Beispiel ___.',
    gaps: [
      WritingGap(
        answer: 'Sprache',
        distractors: ['sprechen', 'Rede'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[zur Sprache kommen]].',
      ),
      WritingGap(
        answer: 'befürchten',
        distractors: ['befürchtet', 'Befürchtung'],
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne … befürchten zu müssen]].',
      ),
      WritingGap(
        answer: 'vorangehen',
        distractors: ['vorangegangen', 'voranzugehen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollten … vorangehen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-35',
    titleGerman: 'Klarnamen im Internet',
    title: 'الأسماء الحقيقية على الإنترنت',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte man im Internet nur noch unter seinem echten Namen schreiben dürfen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي ألّا يُسمح بالكتابة على الإنترنت إلا بالاسم الحقيقي؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wie sich der Umgangston im Netz verändert hat.',
        'بيّن كيف تغيّر أسلوب التخاطب على الشبكة.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Unter einem Kuchenrezept entdeckte ich neulich hundertvierzig Kommentare. Etwa die Hälfte davon hätte man am Küchentisch niemals laut ausgesprochen.',
      'Der Ton im Netz ist in den vergangenen Jahren merklich rauer geworden. Beleidigungen, Drohungen und gezielte Lügen treffen längst nicht mehr nur Prominente, sondern auch Bürgermeisterinnen, Vereinstrainer und Schüler. Zahlreiche Betroffene ziehen sich zurück, sodass am Ende die Lautesten das Feld beherrschen.',
      'Eine Klarnamenpflicht klingt da zunächst einleuchtend. Wer mit seinem Namen für das Geschriebene einsteht, formuliert vermutlich überlegter. Zudem ließen sich Straftaten leichter verfolgen, und die zahllosen erfundenen Profile, mit denen Stimmung gemacht wird, verlören an Wirkung.',
      'Bei näherer Betrachtung überwiegen für mich gleichwohl die Bedenken. Etliche Menschen sind auf Anonymität angewiesen: Opfer häuslicher Gewalt, die Rat suchen, Angestellte, die Missstände aufdecken, oder Oppositionelle in Diktaturen. Dazu kommt, dass erschreckend viele Hassbotschaften schon heute unter vollem Namen und mit Familienfoto verschickt werden. Scham stellt sich offensichtlich nicht automatisch ein.',
      'Zielführender wäre ein Mittelweg. Die Plattformen könnten die Identität prüfen, ohne sie zu veröffentlichen, und dürften sie ausschließlich auf richterliche Anordnung herausgeben. Daneben müssten gemeldete Drohungen binnen 24 Stunden bearbeitet und Polizei wie Gerichte personell besser ausgestattet werden.',
      'Anstand lässt sich nicht technisch erzwingen. Mir hilft eine schlichte Regel: Ich schreibe nur, was ich der Person auch beim Bäcker in der Schlange sagen würde. Zum Kuchenrezept habe ich deshalb bloß bemerkt, dass etwas Salz fehlt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Die Daten dürften nur auf Anordnung herausgegeben werden.',
        distractors: [
          'Die Daten dürften nur auf Anordnung herausgeben werden.',
          'Die Daten dürften nur auf Anordnung herausgegeben worden.',
          'Die Daten nur dürften auf Anordnung herausgegeben werden.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[dürften … herausgegeben werden]].',
      ),
    ],
    message: 'Der Ton im Netz ist deutlich rauer ___. Manche Menschen sind auf Anonymität ___. Drohungen müssten schneller bearbeitet ___.',
    gaps: [
      WritingGap(
        answer: 'geworden',
        distractors: ['worden', 'werden'],
        explanation: 'أفعال الانتقال من مكان إلى آخر تأخذ [[sein]] في الماضي: [[ist rauer geworden]].',
      ),
      WritingGap(
        answer: 'angewiesen',
        distractors: ['hingewiesen', 'verwiesen'],
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[angewiesen sein auf]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'wird'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müssten … bearbeitet werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-36',
    titleGerman: 'Essen im Müll',
    title: 'طعام في القمامة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Supermärkte gesetzlich verpflichtet werden, unverkaufte Lebensmittel zu spenden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي إلزام المتاجر قانونياً بالتبرّع بالأغذية غير المباعة؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, was jeder Einzelne beitragen kann.',
        'بيّن ما يمكن أن يساهم به كل فرد.',
      ),
    ],
    model: [
      'Millionen Tonnen genießbarer Lebensmittel landen in Deutschland Jahr für Jahr in der Tonne. Gleichzeitig stehen vor den Tafeln immer längere Schlangen. Diesen Widerspruch sollte eine wohlhabende Gesellschaft nicht hinnehmen.',
      'Verantwortlich ist eine ganze Kette von Gewohnheiten. Der Handel verlangt makellose Ware, sodass krumme Gurken gar nicht erst geerntet werden. Kunden erwarten, dass kurz vor Ladenschluss sämtliche Brotsorten vorrätig sind. Und nach wie vor wird das Mindesthaltbarkeitsdatum mit einem Verfallsdatum verwechselt.',
      'In Frankreich dürfen größere Märkte unverkaufte, noch genießbare Ware nicht einfach vernichten, sondern müssen mit Hilfsorganisationen zusammenarbeiten. Dass so etwas auch im Kleinen funktioniert, erlebe ich in unserem Viertel: Der Bäcker hängt abends drei Tüten an einen Haken vor der Tür. Am Morgen sind sie stets verschwunden, und niemand muss sich schämen.',
      'Einwände kommen vor allem von den Händlern, die den Aufwand und die Haftung scheuen, falls jemand nach dem Verzehr erkrankt. Auch die Tafeln selbst geben zu bedenken, dass sie weder genügend Kühlwagen noch Freiwillige haben. Ein Gesetz müsste daher die Haftung klar regeln und die Helfer finanziell unterstützen.',
      'Unter diesen Bedingungen halte ich eine Verpflichtung für angemessen. Der größte Teil der Abfälle entsteht allerdings in privaten Küchen. Wer einen Einkaufszettel schreibt, Reste einfriert und der eigenen Nase mehr traut als dem Aufdruck, spart nebenbei auch Geld.',
      'Meine Großmutter brauchte dafür kein Gesetz. Aus altem Brot, etwas Olivenöl und Harissa zauberte sie ein Gericht, für das heute in Restaurants zwölf Euro verlangt werden.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Der Handel ist verpflichtet, Lebensmittel zu spenden.',
        distractors: [
          'Der Handel ist verpflichtet, Lebensmittel spenden.',
          'Der Handel ist verpflichtet, zu Lebensmittel spenden.',
          'Der Handel hat verpflichtet, Lebensmittel zu spenden.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد هذا التعبير يأتي المصدر مع [[zu]]: [[verpflichtet sein, … zu spenden]].',
      ),
    ],
    message: 'Das Mindesthaltbarkeitsdatum wird oft mit dem Verfallsdatum ___. Manche Händler scheuen den ___. Viele Abfälle entstehen in ___ Haushalten.',
    gaps: [
      WritingGap(
        answer: 'verwechselt',
        distractors: ['verwechseln', 'gewechselt'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wird … verwechselt]].',
      ),
      WritingGap(
        answer: 'Aufwand',
        distractors: ['aufwendig', 'Aufwands'],
        explanation: 'المفعول به المذكّر في حالة [[Akkusativ]] تنتهي أداته بـ[[-en]]: [[den Aufwand scheuen]].',
      ),
      WritingGap(
        answer: 'privaten',
        distractors: ['private', 'privater'],
        explanation:
            'بعد هذا الحرف يأتي [[Dativ]] هنا: [[in privaten Haushalten]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-37',
    titleGerman: 'Arbeiten bis siebzig',
    title: 'العمل حتى السبعين',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Muss das Rentenalter angesichts der steigenden Lebenserwartung weiter angehoben werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجب رفع سنّ التقاعد أكثر مع ارتفاع متوسّط العمر؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche flexiblen Modelle denkbar wären.',
        'بيّن النماذج المرنة الممكنة.',
      ),
    ],
    model: [
      'Mein Nachbar ist 72 und repariert leidenschaftlich gern Klaviere. Mein Onkel, ein Dachdecker, konnte mit 58 nicht mehr knien. Über ein gemeinsames Rentenalter für beide nachzudenken, erscheint mir von vornherein schwierig.',
      'Dass überhaupt darüber gestritten wird, hat einen einfachen Hintergrund. Die Menschen leben länger, es werden weniger Kinder geboren, und demnächst scheiden die geburtenstarken Jahrgänge aus dem Berufsleben aus. Immer weniger Beschäftigte müssen folglich für immer mehr Ältere aufkommen. Mathematisch ist das Problem nicht wegzudiskutieren.',
      'Gegen eine pauschale Anhebung spricht indes, dass die Lebenserwartung ungleich verteilt ist. Wer wenig verdient und körperlich schwer arbeitet, stirbt im Schnitt etliche Jahre früher. Eine Reform, die alle gleich behandelt, würde diese Menschen doppelt benachteiligen: Sie zahlen lange ein und beziehen nur kurz Rente.',
      'Mein Onkel hatte das Glück, in seinem Betrieb eine andere Aufgabe zu erhalten. Er berät heute Kunden und bildet Lehrlinge aus. „Mein Rücken ist alt, mein Kopf nicht“, sagt er. Ohne diese Umstellung hätte er mit hohen Abzügen aufhören müssen, und der Firma wäre sein gesamtes Wissen verloren gegangen.',
      'Statt einer festen Grenze bevorzuge ich deshalb gleitende Übergänge. Denkbar wäre, dass die Zahl der Beitragsjahre stärker zählt als das Geburtsdatum, dass ab sechzig die Stunden schrittweise verringert werden können und freiwillige Mehrarbeit steuerlich begünstigt wird.',
      'Würde bemisst sich nicht daran, wie lange jemand durchhält. Eine gerechte Lösung erkennt an, dass siebzig Jahre für den einen Dachdecker und den anderen Klavierbauer nicht dasselbe bedeuten.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Immer weniger Beschäftigte müssen für die Älteren aufkommen.',
        distractors: [
          'Immer weniger Beschäftigte müssen die Älteren aufkommen.',
          'Immer wenig Beschäftigte müssen für die Älteren aufkommen.',
          'Immer weniger Beschäftigte müssen für die Älteren aufzukommen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع [[je … desto]] و[[immer]] نستعمل الصيغة المقارنة: [[immer weniger Beschäftigte]].',
      ),
    ],
    message: 'Viele ältere Beschäftigte ___ bald aus dem Berufsleben aus. Über das Rentenalter wird heftig ___. Die Stunden könnten ab sechzig schrittweise ___ werden.',
    gaps: [
      WritingGap(
        answer: 'scheiden',
        distractors: ['scheidet', 'geschieden'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Beschäftigte scheiden aus]].',
      ),
      WritingGap(
        answer: 'gestritten',
        distractors: ['streiten', 'zu streiten'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[darüber wird gestritten]].',
      ),
      WritingGap(
        answer: 'verringert',
        distractors: ['verringern', 'weniger'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[könnten … verringert werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-38',
    titleGerman: 'Bürger entscheiden mit',
    title: 'المواطنون يشاركون في القرار',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Können zufällig ausgewählte Bürgerräte die Demokratie stärken?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يمكن لمجالس مواطنين مختارين بالقرعة أن تقوّي الديمقراطية؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum sich viele Menschen von der Politik nicht vertreten fühlen.',
        'بيّن لماذا يشعر كثيرون أن السياسة لا تمثّلهم.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Eines Morgens lag ein Brief der Stadt in meinem Briefkasten: Ich sei ausgelost worden, um über die Zukunft des Bahnhofsviertels zu beraten. Zunächst hielt ich das für einen besonders einfallsreichen Betrugsversuch.',
      'Dass die Politik nach neuen Wegen sucht, ist nachvollziehbar. In den Parlamenten sitzen überdurchschnittlich viele Juristen und Lehrer, dagegen kaum Reinigungskräfte oder Alleinerziehende. Entscheidungen werden in einer Sprache mitgeteilt, die abschreckt. Wer zwischen den Wahlen etwas bewegen will, weiß häufig nicht einmal, an wen er sich wenden soll.',
      'Bürgerräte können diese Distanz verringern. Da das Los entscheidet, sitzen Menschen an einem Tisch, die einander sonst nie begegnet wären. Sie werden von Fachleuten informiert, hören sich gegenseitig zu und müssen auf keine Wiederwahl schielen. In unserer Gruppe haben eine Studentin und ein pensionierter Polizist gemeinsam einen Vorschlag verfasst, den anfangs beide abgelehnt hätten.',
      'Dagegen lässt sich einwenden, dass ausgeloste Bürger von niemandem gewählt wurden und folglich keine Beschlüsse fassen dürfen. Das trifft zu. Bedenklich finde ich allerdings eher das Gegenteil, nämlich dass ihre Empfehlungen freundlich entgegengenommen und anschließend vergessen werden. Nichts enttäuscht nachhaltiger als eine Beteiligung zum Schein.',
      'Ich halte Bürgerräte daher für sinnvoll, sofern sich die gewählten Vertreter verpflichten, zu jeder Empfehlung innerhalb einer Frist öffentlich Stellung zu nehmen. Außerdem müssten Verdienstausfall und Kinderbetreuung erstattet werden, damit wirklich jeder teilnehmen kann.',
      'Im Bahnhofsviertel stehen inzwischen Bänke, um die wir drei Abende gerungen haben. Bequemer habe ich selten gesessen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Er weiß nicht, an wen er sich wenden soll.',
        distractors: [
          'Er weiß nicht, an wem er sich wenden soll.',
          'Er weiß nicht, an wen soll er sich wenden.',
          'Er weiß nicht, an wen er wenden soll.',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[an wen er sich wenden soll]].',
      ),
    ],
    message: 'Die Mitglieder werden durch das Los ___. Der Stadtrat sollte öffentlich ___ nehmen. Teilnehmende müssten ihren Verdienstausfall erstattet ___.',
    gaps: [
      WritingGap(
        answer: 'bestimmt',
        distractors: ['bestimmen', 'zu bestimmen'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … bestimmt]].',
      ),
      WritingGap(
        answer: 'Stellung',
        distractors: ['Stelle', 'Stellen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Stellung nehmen]].',
      ),
      WritingGap(
        answer: 'bekommen',
        distractors: ['werden', 'haben'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[etwas erstattet bekommen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-39',
    titleGerman: 'Große Sportereignisse',
    title: 'الأحداث الرياضية الكبرى',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Lohnt es sich für eine Stadt, Olympische Spiele auszurichten?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يفيد المدينة أن تنظّم الألعاب الأولمبية؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, unter welchen Bedingungen Sie einer Bewerbung zustimmen würden.',
        'بيّن بأيّ شروط توافق على ترشّح المدينة.',
      ),
    ],
    model: [
      'Zwei Wochen lang blickt die ganze Welt auf eine Stadt, und die Bewohner erzählen noch ihren Enkeln davon. Bezahlt werden muss das Fest allerdings mitunter so lange, bis diese Enkel selbst Steuern entrichten.',
      'Unbestreitbar können Olympische Spiele viel in Bewegung setzen. Bahnlinien, über die jahrzehntelang nur geredet wurde, entstehen plötzlich in wenigen Jahren. Hotels und Gaststätten verzeichnen Rekordumsätze, Freiwillige aus aller Herren Länder lernen einander kennen, und zahlreiche Kinder melden sich anschließend in einem Sportverein an.',
      'Dem stehen beachtliche Gefahren gegenüber. Die Kosten übersteigen die ursprüngliche Planung beinahe regelmäßig. In manchen Austragungsorten verfallen eigens errichtete Stadien, weil sie danach niemand braucht. Hinzu kommen steigende Mieten, verdrängte Bewohner und Verträge, deren Bedingungen weitgehend von den Verbänden diktiert werden.',
      'Wie unterschiedlich die Bilanz ausfallen kann, zeigt ein Vergleich. München nutzt seine Anlagen von 1972 noch immer für Konzerte, Hochschulsport und Spaziergänge. In Athen hingegen wucherte bereits wenige Jahre nach den Spielen von 2004 auf mehreren Sportstätten das Unkraut.',
      'Zustimmen würde ich einer Bewerbung nur, wenn die Bevölkerung vorher abstimmen darf, überwiegend vorhandene oder zerlegbare Bauten verwendet werden und eine verbindliche Kostengrenze gilt. Überdies müssten die neuen Wohnungen hinterher zu günstigen Preisen vermietet werden.',
      'Vielleicht sollte man auch die Größe selbst hinterfragen. Mehrere Städte, die sich die Wettkämpfe teilen, böten womöglich weniger Glanz, dafür aber mehr Vernunft. Der Hundertmeterlauf dauert schließlich in jedem Stadion gleich lang.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Ich stimme nur zu, wenn eine Kostengrenze gilt.',
        distractors: [
          'Ich stimme nur zu, wenn gilt eine Kostengrenze.',
          'Ich zustimme nur, wenn eine Kostengrenze gilt.',
          'Ich stimme nur zu, wenn eine Kostengrenze gelten.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[wenn]] يأتي الفعل المصرّف في آخر الجملة: [[wenn eine Kostengrenze gilt]].',
      ),
    ],
    message: 'Die Spiele können in einer Stadt viel in Bewegung ___. Die Kosten ___ oft die Planung. Neue Stadien ___ später nicht selten.',
    gaps: [
      WritingGap(
        answer: 'setzen',
        distractors: ['gesetzt', 'sitzen'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[in Bewegung setzen]].',
      ),
      WritingGap(
        answer: 'übersteigen',
        distractors: ['übersteigt', 'überstiegen worden'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Kosten übersteigen]].',
      ),
      WritingGap(
        answer: 'verfallen',
        distractors: ['verfällt', 'zerfällt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Stadien verfallen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-40',
    titleGerman: 'Der gläserne Patient',
    title: 'المريض المكشوف',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Gesundheitsdaten zentral gespeichert und der Forschung zur Verfügung gestellt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي حفظ البيانات الصحّية مركزياً وإتاحتها للبحث العلمي؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Beim dritten Facharzt innerhalb eines Monats füllte ich zum dritten Mal denselben Fragebogen aus. Welche Medikamente ich als Kind bekommen hatte, wusste ich beim letzten Mal schon nicht mehr so genau.',
      'Eine zentrale digitale Akte könnte solche Situationen beenden. Ärzte sähen auf einen Blick frühere Befunde, Allergien und Wechselwirkungen. Doppelte Röntgenaufnahmen blieben den Patienten erspart. Für die Wissenschaft wären die Daten ein Schatz: Seltene Krankheiten ließen sich schneller erforschen, Nebenwirkungen früher erkennen.',
      'Allerdings gibt es kaum etwas Persönlicheres als eine Krankengeschichte. Gelangen Informationen über eine Depression oder eine Schwangerschaft in falsche Hände, kann das Betroffene die Arbeitsstelle oder den Versicherungsschutz kosten. Ein gestohlenes Passwort lässt sich ändern, eine Diagnose nicht. Auch die Versicherung, die Daten seien anonymisiert, beruhigt nur bedingt, da sich Personen durch die Verknüpfung mehrerer Quellen mitunter wieder erkennen lassen.',
      'Trotz alledem weiß ich, wie wertvoll der Zugriff sein kann. Als meine Tante im Urlaub bewusstlos zusammenbrach, kannte in der Klinik niemand ihre schwere Penizillinallergie. Dass sie überlebte, verdankt sie einem aufmerksamen Pfleger, der den Zettel in ihrem Portemonnaie entdeckte. Auf Zettel sollte man sich nicht verlassen müssen.',
      'Mein Ja knüpfe ich daher an Voraussetzungen. Jeder muss selbst festlegen können, wer welche Einträge sieht, und jeden Zugriff nachträglich einsehen dürfen. Für Werbung und Versicherungen bleibt die Akte tabu. Missbrauch wird streng bestraft, und wer nicht teilnehmen möchte, erleidet dadurch keinerlei Nachteile.',
      'Vertrauen ist in der Medizin das wichtigste Medikament. Man sollte es nicht überdosieren, aber ganz ohne geht es auch nicht.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer:
            'Der Patient muss selbst festlegen können, wer die Daten sieht.',
        distractors: [
          'Der Patient muss selbst können festlegen, wer die Daten sieht.',
          'Der Patient muss selbst festlegen können, wer sieht die Daten.',
          'Der Patient selbst muss festgelegt können, wer die Daten sieht.',
        ],
        optionsAreGerman: true,
        explanation: 'السؤال غير المباشر: كلمة السؤال أو [[ob]] في البداية والفعل في الآخر: [[wer die Daten sieht]].',
      ),
    ],
    message: 'Die Daten sollen der Forschung zur Verfügung ___ werden. Eine Diagnose lässt ___ nicht ändern wie ein Passwort. Missbrauch müsste streng ___ werden.',
    gaps: [
      WritingGap(
        answer: 'gestellt',
        distractors: ['stellen', 'gestanden'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[zur Verfügung stellen]].',
      ),
      WritingGap(
        answer: 'sich',
        distractors: ['sie', 'ihr'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[lässt sich … ändern]].',
      ),
      WritingGap(
        answer: 'bestraft',
        distractors: ['bestrafen', 'strafbar'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müsste … bestraft werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-41',
    titleGerman: 'Mehrsprachig aufwachsen',
    title: 'النشأة بعدّة لغات',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten zugewanderte Eltern mit ihren Kindern zu Hause Deutsch sprechen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يتكلّم الآباء المهاجرون الألمانية مع أطفالهم في البيت؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum diese Frage so emotional diskutiert wird.',
        'بيّن لماذا يُناقَش هذا السؤال بعاطفة كبيرة.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Kaum hatte unser Sohn sein erstes Wort gesprochen, es war „Mama“ und damit praktischerweise in beiden Sprachen gültig, erhielten wir ungefragt Ratschläge. Sprecht bloß Deutsch mit ihm, sonst kommt er in der Schule nicht mit!',
      'Hinter der Heftigkeit der Debatte verbergen sich unterschiedliche Ängste. Die einen befürchten, dass Kinder ohne ausreichende Sprachkenntnisse eingeschult werden und den Anschluss verlieren. Die anderen spüren in der Forderung den Vorwurf, ihre Herkunft sei etwas, das man an der Haustür ablegen müsse. Sprache ist eben nie bloß ein Werkzeug, sie ist auch Zugehörigkeit.',
      'Fachleute raten überwiegend dazu, mit Kindern diejenige Sprache zu sprechen, in der man sich zu Hause fühlt. Wer eine Sprache gründlich beherrscht, lernt die zweite leichter. Obendrein bleiben die Großeltern erreichbar, und auf dem Arbeitsmarkt ist Mehrsprachigkeit ein handfester Vorteil. Eltern, die mühsam und fehlerhaft Deutsch sprechen, geben hingegen vor allem ihre Unsicherheit weiter.',
      'Richtig ist freilich auch, dass Deutsch nicht von allein kommt. Wächst ein Kind ausschließlich unter Menschen seiner Muttersprache auf, wird der Schulbeginn zur Belastung. Verantwortlich sind dafür allerdings nicht nur die Eltern, sondern ebenso eine Politik, die zu wenige Kindergartenplätze schafft.',
      'Vorschriften für den Küchentisch lehne ich folglich ab. Wichtiger sind frühe Kontakte zu deutschsprachigen Kindern, Vorlesestunden in Büchereien und gut geschulte Erzieherinnen. Auch Unterricht in den Herkunftssprachen sollte angeboten werden.',
      'Unser Sohn ist mittlerweile sieben. Er träumt auf Arabisch, rechnet auf Deutsch und streitet in beiden Sprachen gleichermaßen überzeugend. Um seine Zukunft mache ich mir keine Sorgen, um meine Argumente schon eher.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Fachleute raten dazu, die eigene Sprache zu sprechen.',
        distractors: [
          'Fachleute raten daran, die eigene Sprache zu sprechen.',
          'Fachleute raten dazu, die eigene Sprache sprechen.',
          'Fachleute dazu raten, die eigene Sprache zu sprechen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[raten zu: dazu raten, … zu]].',
      ),
    ],
    message: 'Viele Kinder wachsen heute mit zwei Sprachen ___. Wer eine Sprache gut beherrscht, lernt die zweite ___. Vorschriften für zu Hause ___ ich ab.',
    gaps: [
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'aus'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[wachsen … auf]].',
      ),
      WritingGap(
        answer: 'leichter',
        distractors: ['leicht als', 'am leichten'],
        explanation: 'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[die zweite leichter lernen]].',
      ),
      WritingGap(
        answer: 'lehne',
        distractors: ['lehnt', 'lehnen'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[ich lehne … ab]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-42',
    titleGerman: 'Handwerk oder Hochschule',
    title: 'الحرفة أم الجامعة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Studieren in Deutschland zu viele junge Menschen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يدرس في الجامعات الألمانية عدد أكبر من اللازم من الشباب؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Erläutern Sie, welche Folgen der Mangel an Handwerkern hat.',
        'بيّن نتائج نقص الحرفيين.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Auf einen Termin beim Orthopäden wartet man sechs Wochen, auf einen Heizungsinstallateur mitunter sechs Monate. Schon dieser Umstand sollte uns ins Grübeln bringen.',
      'Dass es die Mehrheit eines Jahrgangs an die Hochschulen zieht, kommt nicht von ungefähr. Ein Studium gilt vielen Eltern als Garantie für Wohlstand und Ansehen. An Gymnasien wird über Ausbildungsberufe kaum gesprochen, und wer mit guten Noten eine Lehre beginnen möchte, muss sich mitunter rechtfertigen. Das Handwerk selbst hat lange zu wenig um Nachwuchs geworben und Lehrlinge nicht immer gut behandelt.',
      'Die Auswirkungen bekommt inzwischen jeder zu spüren. Bauvorhaben verzögern sich, Betriebe schließen, weil sich niemand findet, der sie übernimmt. Selbst die Energiewende gerät ins Stocken, denn Solaranlagen montieren sich nicht von allein. Parallel dazu brechen Zehntausende ihr Studium ab, ohne zu wissen, wie es weitergeht.',
      'Zu ihnen gehörte meine Cousine Miriam. Nach vier Semestern Betriebswirtschaft, in denen sie sich, wie sie sagt, ausschließlich gelangweilt hat, lernte sie Tischlerin. Heute führt sie eine Werkstatt mit fünf Angestellten und verdient mehr als manche ihrer früheren Kommilitonen. Bei Familienfeiern wird sie trotzdem gefragt, ob sie nicht doch noch „etwas Richtiges“ machen wolle.',
      'Ob zu viele studieren, lässt sich meines Erachtens gar nicht beziffern. Gewiss ist nur, dass zu viele es aus den falschen Gründen tun. Praktika in Werkstätten sollten daher auch an Gymnasien selbstverständlich sein, Meisterkurse kostenlos angeboten und Übergänge in beide Richtungen erleichtert werden.',
      'Eine Gesellschaft braucht kluge Köpfe und geschickte Hände. Am besten ergeht es ihr, wenn beides am selben Menschen sitzt.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Betriebe schließen, weil niemand sie übernimmt.',
        distractors: [
          'Betriebe schließen, weil niemand übernimmt sie.',
          'Betriebe schließen, weil sie niemand übernehmt.',
          'Betriebe schließen, denn niemand sie übernimmt.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد [[weil]] يأتي الفعل المصرّف في آخر الجملة: [[weil niemand sie übernimmt]].',
      ),
    ],
    message: 'Viele Bauprojekte ___ sich um Monate. Ein Studium gilt oft als Garantie ___ Wohlstand. Wechsel in beide Richtungen sollten ___ werden.',
    gaps: [
      WritingGap(
        answer: 'verzögern',
        distractors: ['verzögert', 'zögert'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Bauprojekte verzögern sich]].',
      ),
      WritingGap(
        answer: 'für',
        distractors: ['auf', 'an'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[Garantie für]].',
      ),
      WritingGap(
        answer: 'erleichtert',
        distractors: ['erleichtern', 'leichter'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … erleichtert werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-43',
    titleGerman: 'Wasser ist kostbar',
    title: 'الماء ثمين',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Wasserverbrauch in trockenen Sommern begrenzt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي تحديد استهلاك الماء في فصول الصيف الجافّة؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Lange galt Deutschland als ein Land, in dem man sich über zu viel Regen beklagt. Mittlerweile fahren in manchen Dörfern sommers Tankwagen vor, weil aus dem Hahn nur noch ein dünner Strahl kommt.',
      'Mehrere Entwicklungen treffen hier aufeinander. Infolge des Klimawandels fällt der Regen seltener und dafür heftiger, sodass er oberflächlich abfließt, statt zu versickern. Versiegelte Flächen verschärfen das Problem. Hinzu kommt der steigende Bedarf der Landwirtschaft sowie einzelner Industriebetriebe, die teilweise zu äußerst günstigen Konditionen Grundwasser fördern.',
      'Ich bin in einer Gegend aufgewachsen, in der man den Wert des Wassers kennt. Mit dem Wasser, in dem meine Mutter das Gemüse wusch, wurden die Kräuter gegossen. Umso befremdeter war ich, als mein Nachbar im vergangenen Juli, während die Bäume an der Straße verdorrten, nachts seinen englischen Rasen sprengte.',
      'Gegen Beschränkungen wird eingewandt, die Haushalte verbrauchten ohnehin nur einen kleinen Teil der Gesamtmenge. Rein rechnerisch stimmt das. Umso weniger leuchtet allerdings ein, weshalb man bei Gartenschläuchen aufhören und Großverbraucher unbehelligt lassen sollte. Gerechtigkeit beginnt bei denen, die am meisten entnehmen.',
      'Erforderlich ist deshalb eine klare Rangfolge: Trinkwasser hat Vorrang, danach folgen Krankenhäuser, Landwirtschaft und Industrie, zuletzt Schwimmbecken und Zierrasen. Der Grundbedarf jedes Haushalts muss günstig bleiben, darüber hinaus sollte der Preis steigen. Städte könnten zudem Regenwasser speichern, statt es in die Kanalisation zu leiten.',
      'Verzicht klingt nach Strafe, Achtsamkeit nicht. Mein Nachbar hat übrigens inzwischen eine Blumenwiese angelegt. Er behauptet, das sei von Anfang an seine Idee gewesen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man könnte Regenwasser speichern, statt es wegzuleiten.',
        distractors: [
          'Man könnte Regenwasser speichern, statt es wegleiten.',
          'Man könnte Regenwasser speichern, statt zu es wegleiten.',
          'Man könnte Regenwasser zu speichern, statt es wegzuleiten.',
        ],
        optionsAreGerman: true,
        explanation: '[[anstatt]] و[[statt]] مع [[zu]] والمصدر عندما يكون الفاعل نفسه: [[statt es wegzuleiten]].',
      ),
    ],
    message: '___ des Klimawandels regnet es seltener. Wer viel Wasser entnimmt, sollte mehr dafür ___. Trinkwasser muss immer Vorrang ___.',
    gaps: [
      WritingGap(
        answer: 'Infolge',
        distractors: ['Trotzdem', 'Damit'],
        explanation:
            'حرف الجرّ هذا يأخذ [[Genitiv]]: [[infolge des Klimawandels]].',
      ),
      WritingGap(
        answer: 'bezahlen',
        distractors: ['bezahlt', 'zu bezahlen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollte … bezahlen]].',
      ),
      WritingGap(
        answer: 'haben',
        distractors: ['sein', 'werden'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[Vorrang haben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-44',
    titleGerman: 'Kindheit ohne Bildschirm',
    title: 'طفولة بلا شاشة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten soziale Netzwerke für Kinder unter sechzehn verboten werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي منع شبكات التواصل على الأطفال دون السادسة عشرة؟',
    ),
    points: [
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Kein Vater käme auf den Gedanken, seine zwölfjährige Tochter nachts allein durch eine Großstadt laufen zu lassen. Im Internet geschieht jedoch nichts anderes, bloß dass wir dabei im Nebenzimmer sitzen und uns in Sicherheit wähnen.',
      'Die Gefahren sind hinlänglich bekannt. Netzwerke sind darauf angelegt, Aufmerksamkeit möglichst lange zu fesseln, was bei Heranwachsenden besonders gut gelingt. Schlafmangel, ständiger Vergleich mit bearbeiteten Körpern und Mobbing, das am Schultor nicht endet, belasten die seelische Gesundheit. Obendrein werden Daten gesammelt, deren Verwendung selbst Erwachsene kaum überblicken.',
      'Dennoch ist ein Verbot nicht frei von Tücken. Es ließe sich mit geringem Aufwand umgehen, und was heimlich geschieht, wird den Eltern erst recht verschwiegen. Manche Jugendliche, etwa solche mit seltenen Krankheiten oder in abgelegenen Orten, finden online überdies die einzigen Gleichgesinnten. Und wie soll jemand lernen, verantwortungsvoll mit einem Medium umzugehen, das ihm vorenthalten wird?',
      'In der Klasse meines Sohnes haben die Eltern einen anderen Weg gewählt. Gemeinsam vereinbarten wir, vor der achten Klasse kein eigenes Smartphone anzuschaffen. Da fast alle mitmachten, fühlte sich niemand ausgeschlossen. Statt Nachrichten zu tippen, klingeln die Kinder seither wieder an der Haustür, was für die Nachmittagsruhe allerdings gewisse Nachteile mit sich bringt.',
      'Der Gesetzgeber sollte in erster Linie die Anbieter in die Pflicht nehmen: verlässliche Altersprüfung, keine endlosen Videoketten für Minderjährige, keine nächtlichen Benachrichtigungen. Unter dreizehn halte ich ein striktes Verbot für richtig, danach eine begleitete Nutzung.',
      'Kinder brauchen kein Leben ohne Technik. Sie brauchen Erwachsene, die ihr eigenes Telefon gelegentlich aus der Hand legen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Kinder müssen lernen, mit Medien umzugehen.',
        distractors: [
          'Kinder müssen lernen, mit Medien umgehen.',
          'Kinder müssen lernen, mit Medien zu umgehen.',
          'Kinder müssen lernen, an Medien umzugehen.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[umzugehen]].',
      ),
    ],
    message: 'Die Programme sind darauf ___, Aufmerksamkeit zu fesseln. Ein Verbot ließe sich leicht ___. Die Anbieter sollten stärker in die Pflicht ___ werden.',
    gaps: [
      WritingGap(
        answer: 'angelegt',
        distractors: ['anlegen', 'anliegend'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[darauf angelegt sein]].',
      ),
      WritingGap(
        answer: 'umgehen',
        distractors: ['umgegangen', 'zu umgehen'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … umgehen]].',
      ),
      WritingGap(
        answer: 'genommen',
        distractors: ['nehmen', 'zu nehmen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[in die Pflicht nehmen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-45',
    titleGerman: 'Leben mit weniger',
    title: 'العيش بأقلّ',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Macht weniger Besitz glücklicher?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجعل امتلاك أشياء أقلّ الإنسانَ أسعد؟',
    ),
    points: [
      Phrase(
        'Erklären Sie die Ursachen dieser Entwicklung.',
        'اشرح أسباب هذا التطوّر.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
    ],
    model: [
      'In einem durchschnittlichen Haushalt sollen sich mehrere Tausend Gegenstände befinden. Beim letzten Umzug hatte ich den Eindruck, sie alle persönlich in den vierten Stock getragen zu haben.',
      'Dass sich seit einigen Jahren immer mehr Menschen für ein einfacheres Leben begeistern, dürfte mit einem Gefühl der Überforderung zusammenhängen. Waren sind ständig verfügbar, werden über Nacht geliefert und veralten ebenso schnell. Hinzu kommt das Bewusstsein, dass unser Verbrauch anderswo Schaden anrichtet.',
      'Wer sich beschränkt, gewinnt zunächst einmal Zeit. Was man nicht besitzt, muss weder geputzt noch versichert, gesucht oder repariert werden. Auch das Geld reicht länger. Psychologische Studien legen zudem nahe, dass gemeinsame Erlebnisse zufriedener machen als Anschaffungen, deren Reiz sich binnen weniger Wochen abnutzt.',
      'Allerdings sollte man den Trend nicht verklären. Freiwilliger Verzicht setzt voraus, dass man auch anders könnte. Einer Familie, die sich keine Waschmaschine leisten kann, von der befreienden Kraft leerer Räume vorzuschwärmen, wäre zynisch. Mitunter gerät das Ausmisten selbst zum Konsum, wenn anschließend teure Designerkisten für die verbliebenen Dinge gekauft werden.',
      'Aufschlussreich war für mich ein Experiment nach dem Umzug. Sämtliche Kartons blieben geschlossen, geöffnet wurden sie nur bei Bedarf. Nach drei Monaten standen noch elf ungeöffnet im Flur. Zehn habe ich verschenkt, ohne hineinzusehen. Im elften lagen die Briefe meiner Großmutter, und um ein Haar wären sie fort gewesen.',
      'Glück lässt sich folglich nicht durch bloßes Wegwerfen erzeugen. Es kommt vielmehr darauf an, unterscheiden zu lernen: zwischen den Dingen, die uns belasten, und jenen wenigen, die uns tragen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Was man nicht besitzt, muss man nicht putzen.',
        distractors: [
          'Was besitzt man nicht, muss man nicht putzen.',
          'Was man nicht besitzt, man muss nicht putzen.',
          'Das was besitzt man nicht, muss man nicht putzen.',
        ],
        optionsAreGerman: true,
        explanation: 'الضمير [[was]] يعود على الجملة السابقة كلها: [[was man nicht besitzt, muss man …]].',
      ),
    ],
    message: 'Der Trend hängt mit einem Gefühl der Überforderung ___. Verzicht ___ voraus, dass man auch anders könnte. Es kommt ___ an, das Richtige zu behalten.',
    gaps: [
      WritingGap(
        answer: 'zusammen',
        distractors: ['ab', 'an'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[hängt … zusammen]].',
      ),
      WritingGap(
        answer: 'setzt',
        distractors: ['setzen', 'gesetzt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Verzicht setzt voraus]].',
      ),
      WritingGap(
        answer: 'darauf',
        distractors: ['daran', 'dafür'],
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[ankommen auf: darauf]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-46',
    titleGerman: 'Bezahlen mit Daten',
    title: 'الدفع بالبيانات',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind kostenlose Internetdienste in Wahrheit zu teuer?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل الخدمات المجانية على الإنترنت غالية في الحقيقة؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wie kostenlose Dienste Geld verdienen.',
        'بيّن كيف تربح الخدمات المجانية المال.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Wenn du nichts bezahlst, bist du nicht der Kunde, sondern die Ware: Dieser Satz wird gern zitiert und selten zu Ende gedacht. Denn wer von uns hat schon einmal ausgerechnet, was er da eigentlich verkauft?',
      'Das Geschäftsmodell ist schnell erklärt. Suchanfragen, Standorte und Vorlieben werden gesammelt und zu Profilen verdichtet, mit deren Hilfe sich Werbung äußerst gezielt platzieren lässt. Je länger wir uns auf einer Seite aufhalten, desto genauer wird das Bild und desto höher der Preis, den Unternehmen dafür entrichten.',
      'Bedenklich wird es, sobald aus Beobachtung Beeinflussung wird. Wer weiß, dass jemand nachts schlecht schläft und Geldsorgen hat, kann ihm im passenden Augenblick einen überteuerten Kredit anbieten. Auch politische Botschaften lassen sich auf Ängste zuschneiden, ohne dass andere davon erfahren. Zudem entgleiten uns die Daten: Einmal weitergegeben, sind sie kaum zurückzuholen.',
      'Zugutehalten muss man den Anbietern, dass sie Milliarden Menschen Wissen und Kontakte zugänglich gemacht haben, die sich ein Abonnement niemals leisten könnten. Eine Welt, in der nur Wohlhabende eine Landkarte öffnen dürfen, wünsche ich mir nicht.',
      'Notwendig sind daher verständliche Regeln. Datenschutzhinweise sollten auf eine einzige Seite passen, Ablehnen müsste ebenso einfach sein wie Zustimmen, und die Auswertung von Gesundheitsdaten zu Werbezwecken gehört verboten. Obendrein sollten öffentliche Einrichtungen unabhängige Alternativen fördern.',
      'Neulich fragte mich eine App, ob sie auf mein Mikrofon zugreifen dürfe. Es handelte sich um eine Taschenlampe. Seither lese ich genauer, was ich da eigentlich unterschreibe.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Je länger wir bleiben, desto genauer wird das Profil.',
        distractors: [
          'Je länger bleiben wir, desto genauer wird das Profil.',
          'Je länger wir bleiben, desto das Profil wird genauer.',
          'Je lang wir bleiben, desto genau wird das Profil.',
        ],
        optionsAreGerman: true,
        explanation: '[[je]] مع المقارنة ثم [[desto]] مع المقارنة: [[je länger …, desto genauer]].',
      ),
    ],
    message: 'Suchanfragen werden zu Profilen ___. Die App möchte auf das Mikrofon ___. Ablehnen müsste ebenso einfach sein ___ Zustimmen.',
    gaps: [
      WritingGap(
        answer: 'verdichtet',
        distractors: ['verdichten', 'dicht'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[werden … verdichtet]].',
      ),
      WritingGap(
        answer: 'zugreifen',
        distractors: ['zugegriffen', 'zuzugreifen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[möchte … zugreifen]].',
      ),
      WritingGap(
        answer: 'wie',
        distractors: ['als', 'denn'],
        explanation:
            'المقارنة: الصفة مع [[-er]] ثم [[als]]: [[ebenso einfach wie]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-47',
    titleGerman: 'Klassiker im Unterricht',
    title: 'الأدب الكلاسيكي في الدرس',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Schülerinnen und Schüler noch jahrhundertealte Literatur lesen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يقرأ التلاميذ أدباً عمره قرون؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, warum viele Jugendliche ältere Texte ablehnen.',
        'بيّن لماذا يرفض كثير من الشباب النصوص القديمة.',
      ),
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Ein junger Mann verliebt sich, wird nicht erhört und zerbricht daran. Schreibt das jemand heute in ein Forum, erhält er Trost. Schreibt es Goethe, stöhnt die zehnte Klasse.',
      'Die Abneigung ist durchaus erklärbar. Zwischen Jugendlichen und den alten Texten stehen verschlungene Sätze, unbekannte Begriffe und eine Welt der Postkutschen. Verschlimmert wird das Ganze durch einen Unterricht, der aus jedem Gedicht eine Rechenaufgabe macht: Zähle die Silben, bestimme das Versmaß, nenne die Absicht des Dichters! Wer unter solchen Umständen Freude empfindet, muss sehr entschlossen sein.',
      'Gleichwohl haben diese Werke etwas zu geben, das man anderswo schwer findet. Sie zeigen, dass Eifersucht, Machtgier und Einsamkeit keine Erfindungen der Gegenwart sind. Das relativiert und tröstet. Überdies schärft die Beschäftigung mit fremd klingenden Sätzen das Gefühl für die eigene Sprache, und zahllose Anspielungen in Filmen und Reden versteht nur, wer ihre Herkunft kennt.',
      'Als Deutschlernender habe ich Schillers „Räuber“ zunächst verflucht. Dann ließ unsere Lehrerin zwei Szenen als Streit in einer Wohngemeinschaft nachspielen. Plötzlich begriff ich, worum es ging: um einen Bruder, der sich zurückgesetzt fühlt. Ich habe selbst vier Brüder.',
      'Ich trete daher für eine Mischung ein. Zwei ältere Werke pro Schuljahr genügen, sofern sie mit heutigen Texten verglichen und gespielt statt bloß zerlegt werden. Auch Autorinnen und Stimmen aus anderen Weltregionen, die in den Lehrplänen nach wie vor selten vorkommen, gehören dazu.',
      'Ein Klassiker ist nicht deshalb wertvoll, weil er alt ist. Er ist alt geworden, weil er immer wieder jemandem etwas bedeutet hat.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Verstehen kann das nur, wer die Herkunft kennt.',
        distractors: [
          'Verstehen kann das nur, wer kennt die Herkunft.',
          'Verstehen kann das nur, der wer die Herkunft kennt.',
          'Verstehen das kann nur, wer die Herkunft kennt.',
        ],
        optionsAreGerman: true,
        explanation: 'ضمير الوصل يوافق جنس الاسم قبله، وحالته من دوره في جملته: [[nur, wer … kennt]].',
      ),
    ],
    message: 'Es geht ___ einen Bruder, der sich benachteiligt fühlt. Die Lehrerin ließ eine Szene ___. Ich trete ___ eine Mischung aus alten und neuen Texten ein.',
    gaps: [
      WritingGap(
        answer: 'um',
        distractors: ['über', 'für'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[es geht um]].',
      ),
      WritingGap(
        answer: 'nachspielen',
        distractors: ['nachgespielt', 'nachzuspielen'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[sie ließ … nachspielen]].',
      ),
      WritingGap(
        answer: 'für',
        distractors: ['an', 'auf'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[eintreten für]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-48',
    titleGerman: 'Wohlstand neu messen',
    title: 'قياس الرخاء بطريقة جديدة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sagt das Wirtschaftswachstum etwas über das Wohlergehen der Menschen aus?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يدلّ النموّ الاقتصادي على حال الناس الجيّد؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, was bei der üblichen Berechnung unberücksichtigt bleibt.',
        'بيّن ما لا يُحسب في الطريقة المعتادة.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase('Nennen Sie andere Möglichkeiten.', 'اذكر إمكانات أخرى.'),
    ],
    model: [
      'Verursacht jemand einen Autounfall, wächst die Wirtschaft: Abschleppdienst, Werkstatt und Krankenhaus verzeichnen Umsätze. Pflegt jemand jahrelang seine Mutter, taucht das in keiner Statistik auf. Schon dieser Vergleich weckt Zweifel an unserem wichtigsten Maßstab.',
      'Das Bruttoinlandsprodukt erfasst lediglich, was gegen Geld produziert und geleistet wird. Unbezahlte Arbeit in Familie und Ehrenamt bleibt ebenso außen vor wie saubere Luft, Sicherheit oder das Vertrauen der Menschen zueinander. Ungleichheit wird gleichfalls verdeckt: Verdoppelt sich das Vermögen weniger, steigt der Durchschnitt, während die Mehrheit leer ausgeht.',
      'Meine Eltern haben beides erlebt. In dem Jahrzehnt, in dem unsere Küstenstadt laut Zeitung einen Boom verzeichnete, verschwanden der Fischmarkt und der öffentliche Strand hinter Hotelmauern. Verdient wurde tatsächlich mehr. Gefragt, ob es ihnen nun besser gehe, schwiegen sie lange.',
      'Dem wird entgegengehalten, Wachstum sei die Voraussetzung für Schulen, Krankenhäuser und Renten. Das bestreite ich keineswegs. Gerade ärmere Länder sind darauf angewiesen, und eine schrumpfende Wirtschaft trifft gewöhnlich die Schwächsten zuerst. Eine Voraussetzung ist jedoch noch kein Ziel.',
      'Brauchbarer wäre ein Bündel von Kennzahlen, das neben dem Einkommen auch Gesundheit, Bildung, Freizeit und den Zustand der Natur abbildet. Etliche Staaten experimentieren damit bereits. Entscheidend ist, dass solche Berichte nicht in der Schublade verschwinden, sondern bei jedem Haushalt mitberaten werden.',
      'Ein Arzt, der ausschließlich das Gewicht seiner Patienten misst, würde uns zu Recht beunruhigen. Bei der Wirtschaft begnügen wir uns seit Jahrzehnten mit genau dieser einen Waage.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer:
            'Verdoppelt sich das Vermögen weniger, steigt der Durchschnitt.',
        distractors: [
          'Verdoppelt sich das Vermögen weniger, der Durchschnitt steigt.',
          'Verdoppelt das Vermögen weniger sich, steigt der Durchschnitt.',
          'Sich verdoppelt das Vermögen weniger, steigt der Durchschnitt.',
        ],
        optionsAreGerman: true,
        explanation: 'الشرط بلا [[wenn]]: الفعل في أول الجملة: [[verdoppelt sich …, steigt …]].',
      ),
    ],
    message: 'Unbezahlte Arbeit bleibt in der Statistik außen ___. Viele Länder sind ___ Wachstum angewiesen. Solche Berichte dürfen nicht in der Schublade ___.',
    gaps: [
      WritingGap(
        answer: 'vor',
        distractors: ['für', 'von'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[außen vor bleiben]].',
      ),
      WritingGap(
        answer: 'auf',
        distractors: ['an', 'von'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[angewiesen auf]].',
      ),
      WritingGap(
        answer: 'verschwinden',
        distractors: ['verschwunden', 'zu verschwinden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[dürfen … verschwinden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-49',
    titleGerman: 'Der Blick zum Mars',
    title: 'نظرة إلى المرّيخ',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sind die hohen Ausgaben für die Raumfahrt gerechtfertigt?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل النفقات العالية على الفضاء مبرَّرة؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Nehmen Sie Stellung zu privaten Unternehmen in der Raumfahrt.',
        'بيّن موقفك من الشركات الخاصّة في الفضاء.',
      ),
      Phrase(
        'Geben Sie einen Ausblick auf die Zukunft.',
        'اذكر توقّعاتك للمستقبل.',
      ),
    ],
    model: [
      'Während auf der Erde Schulen verfallen und Menschen hungern, werden Milliarden für Raketen ausgegeben. So lautet ein verbreiteter Vorwurf, und wer ihn hört, fühlt sich zunächst ertappt.',
      'Betrachtet man die Sache nüchtern, ergibt sich ein differenzierteres Bild. Ohne Satelliten gäbe es weder zuverlässige Wettervorhersagen noch Navigation, und das Ausmaß des Klimawandels wäre weit weniger gut erforscht. Zahlreiche Neuerungen, von leistungsfähigen Solarzellen bis zu medizinischen Messgeräten, wurden durch die Raumfahrt entscheidend vorangetrieben. Darüber hinaus arbeiten auf der Raumstation Menschen aus Staaten zusammen, die auf der Erde kaum noch miteinander reden.',
      'Trotzdem bleibt die Frage nach den Prioritäten berechtigt. Bemannte Flüge zum Mars verschlingen Summen, mit denen sich sehr konkrete Not lindern ließe. Allerdings ist keineswegs ausgemacht, dass gestrichene Mittel tatsächlich in Brunnen und Krankenhäuser flössen. Erfahrungsgemäß versickern sie eher anderswo im Haushalt.',
      'Private Firmen sehe ich zwiespältig. Sie haben die Kosten eines Starts drastisch gesenkt und verkrustete Strukturen aufgebrochen. Wenn jedoch Milliardäre für ein paar schwerelose Minuten ins All reisen und Tausende Satelliten den Nachthimmel verändern, wird ein Gemeingut zum Spielplatz weniger. Verbindliche internationale Abkommen sind überfällig.',
      'Künftig dürfte sich das Geschehen weiter verlagern: mehr Roboter statt Astronauten, mehr Erdbeobachtung statt Prestigeflüge. Eine solche Schwerpunktsetzung würde ich ausdrücklich begrüßen.',
      'Das berühmteste Foto der Raumfahrt zeigt übrigens weder Mond noch Mars, sondern die kleine blaue Erde. Vielleicht mussten wir so weit reisen, um zu begreifen, worauf wir achtgeben sollten.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة تردّ على حجّة بأسلوب موضوعي؟',
        answer: 'Die Frage ist berechtigt, lässt sich aber nicht pauschal beantworten.',
        distractors: [
          'Die Frage stellen nur Ahnungslose.',
          'Raketen sind halt cool, basta.',
          'Die Frage ist berechtigt, also stellt sie sich nicht.',
        ],
        optionsAreGerman: true,
        explanation:
            'الردّ يذكر الحجّة المعاكسة ثم يحدّ منها: [[berechtigt, … aber]].',
      ),
    ],
    message: 'Ohne Satelliten ___ es keine genaue Navigation. Mit dem Geld ließe sich viel Not ___. Das Weltall gehört allen und darf nicht zum Spielplatz weniger ___.',
    gaps: [
      WritingGap(
        answer: 'gäbe',
        distractors: ['gebe es', 'gegeben'],
        explanation:
            '[[Konjunktiv II]] يعبّر عن إمكانية أو افتراض: [[ohne … gäbe es]].',
      ),
      WritingGap(
        answer: 'lindern',
        distractors: ['gelindert', 'zu lindern'],
        explanation:
            '[[sich lassen]] مع المصدر بمعنى يمكن: [[ließe sich … lindern]].',
      ),
      WritingGap(
        answer: 'werden',
        distractors: ['worden', 'geworden'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[darf nicht … werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-50',
    titleGerman: 'Bearbeitete Schönheit',
    title: 'جمال معدَّل',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Müssen nachträglich veränderte Fotos in der Werbung gekennzeichnet werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجب وضع علامة على الصور المعدّلة في الإعلانات؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, welche Wirkung solche Bilder haben.',
        'بيّن تأثير هذه الصور.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Die Frau auf dem Plakat an meiner Haltestelle hat keine Poren, keine Falten und, wenn man genau hinsieht, nur vier Finger an der linken Hand. Täglich gehen Hunderte an ihr vorbei, ohne dass es jemandem auffällt.',
      'Gerade darin liegt die Wirkung solcher Bilder: Wir nehmen sie nebenbei auf und verschieben allmählich unsere Vorstellung davon, was normal ist. Neben ihnen erscheint das eigene Spiegelbild plötzlich als Mängelliste. Betroffen sind längst nicht mehr allein junge Frauen, auch Männer trainieren sich krank, um Körpern nachzueifern, die es nicht gibt.',
      'Als freiberufliche Fotografin war ich Teil dieses Geschäfts. Bei einem Auftrag für Badekleidung sollte ich ein ohnehin schlankes Modell digital verschmälern. Als die junge Frau das Ergebnis sah, fragte sie leise: „War ich denn nicht dünn genug?“ Danach habe ich meine Verträge geändert.',
      'Gegen eine Kennzeichnung wird angeführt, sie sei wirkungslos, da jeder wisse, dass Werbung lügt. In der Tat deuten einige Studien darauf hin, dass ein bloßer Hinweis die Unzufriedenheit kaum mindert. Mancher sehe sogar noch genauer hin. Ein kleines Etikett allein wird das Problem also nicht aus der Welt schaffen.',
      'Für zweckmäßig halte ich dennoch eine Pflicht, sofern sie Körperformen betrifft und gut sichtbar ist. In der Werbung für Kinder und Jugendliche sollte eine derartige Bearbeitung ganz untersagt sein. Ergänzend gehört Bildbearbeitung in den Unterricht: Wer selbst einmal in zwei Minuten eine Nase begradigt hat, sieht Plakate mit anderen Augen.',
      'An der Haltestelle hat inzwischen jemand mit Filzstift den fehlenden Finger ergänzt. Seither lächeln die Wartenden.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Hunderte gehen vorbei, ohne dass es jemandem auffällt.',
        distractors: [
          'Hunderte gehen vorbei, ohne dass es fällt jemandem auf.',
          'Hunderte gehen vorbei, ohne dass es jemand auffällt ihm.',
          'Hunderte gehen vorbei, ohne es jemandem auffällt.',
        ],
        optionsAreGerman: true,
        explanation: '[[ohne … zu]] و[[statt … zu]] مع المصدر عندما يكون الفاعل نفسه: [[ohne dass es … auffällt]].',
      ),
    ],
    message: 'Einige Studien ___ darauf hin, dass ein Hinweis wenig bewirkt. Das Etikett sollte gut ___ sein. In Kinderwerbung müsste solche Bearbeitung ___ werden.',
    gaps: [
      WritingGap(
        answer: 'deuten',
        distractors: ['deutet', 'bedeuten'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Studien deuten darauf hin]].',
      ),
      WritingGap(
        answer: 'sichtbar',
        distractors: ['Sicht', 'sehend'],
        explanation: 'الصفة بعد [[sein]] بلا نهاية: [[gut sichtbar sein]].',
      ),
      WritingGap(
        answer: 'untersagt',
        distractors: ['untersagen', 'gesagt'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[müsste … untersagt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-51',
    titleGerman: 'Mut zur Selbstständigkeit',
    title: 'الجرأة على العمل الحرّ',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollte der Staat Menschen stärker ermutigen, ein eigenes Unternehmen zu gründen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن تشجّع الدولة الناس أكثر على تأسيس شركاتهم؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, was viele Menschen von einer Gründung abhält.',
        'بيّن ما يمنع كثيرين من تأسيس شركة.',
      ),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      'Mein erster Behördengang als Gründer endete vor einem Schild: „Formular 7b erhalten Sie in Zimmer 12. Zimmer 12 ist bis auf Weiteres geschlossen.“ Ich habe es fotografiert und eingerahmt.',
      'Ideen gäbe es hierzulande genug. Abgeschreckt werden viele jedoch von der Bürokratie, von hohen Beiträgen zur Krankenversicherung und nicht zuletzt von der Furcht, sich zu blamieren. Wer einmal scheitert, gilt schnell als Versager, wohingegen man andernorts anerkennend von Erfahrung spricht. Zugewanderte stoßen außerdem auf Banken, die ihre Abschlüsse nicht einzuordnen wissen.',
      'Schönreden sollte man die Selbstständigkeit allerdings nicht. Ein beträchtlicher Teil der Betriebe überlebt die ersten fünf Jahre nicht. Zurück bleiben mitunter Schulden, Erschöpfung und zerrüttete Beziehungen. Bedenklich ist überdies, wenn Firmen ihre Fahrer oder Reinigungskräfte in eine scheinbare Selbstständigkeit drängen, um Sozialabgaben einzusparen.',
      'Meine kleine Werkstatt für Hörgeräte hätte es ohne Hilfe nie gegeben. Eine pensionierte Unternehmerin prüfte ehrenamtlich meine Zahlen, strich gnadenlos die Hälfte meiner Träume und begleitete mich zur Bank. Heute beschäftige ich sechs Angestellte, darunter zwei, die selbst schlecht hören.',
      'Aus dieser Erfahrung leite ich folgende Forderungen ab: eine einzige Anlaufstelle für sämtliche Genehmigungen, Beiträge, die sich in den ersten Jahren am tatsächlichen Gewinn bemessen, und ein Netz erfahrener Paten. Wer ehrlich gescheitert ist, sollte binnen kurzer Frist neu beginnen dürfen.',
      'Ermutigen heißt nicht, zu verführen. Niemand muss gründen. Wer es aber möchte, sollte an seinem Markt scheitern dürfen und nicht bereits an Zimmer 12.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Beiträge sollten sich am tatsächlichen Gewinn bemessen.',
        distractors: [
          'Beiträge sollten sich am tatsächlichen Gewinn zu bemessen.',
          'Beiträge sollten am tatsächlichen Gewinn sich bemisst.',
          'Beiträge sollten sich am tatsächlicher Gewinn bemessen.',
        ],
        optionsAreGerman: true,
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[sollten sich … bemessen]].',
      ),
    ],
    message: 'Viele lassen sich von der Bürokratie ___. Ohne Unterstützung hätte es die Firma nie ___. Eine zentrale Stelle könnte alle Genehmigungen ___.',
    gaps: [
      WritingGap(
        answer: 'abschrecken',
        distractors: ['abgeschreckt', 'abzuschrecken'],
        explanation: '[[lassen]] مع المصدر بلا [[zu]]: شخص آخر يقوم بالعمل: [[sie lassen sich … abschrecken]].',
      ),
      WritingGap(
        answer: 'gegeben',
        distractors: ['geben', 'gäbe'],
        explanation: 'الشرط غير الواقعي بـ[[Konjunktiv II]] في الجملتين: [[hätte es … gegeben]].',
      ),
      WritingGap(
        answer: 'erteilen',
        distractors: ['erteilt', 'zu erteilen'],
        explanation: 'بعد الفعل المساعد يأتي الفعل الثاني في المصدر في آخر الجملة: [[könnte … erteilen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-52',
    titleGerman: 'Grün statt Beton',
    title: 'خضرة بدل الخرسانة',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten in Städten Parkplätze in Grünflächen umgewandelt werden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي تحويل مواقف السيّارات في المدن إلى مساحات خضراء؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, wie ein fairer Kompromiss aussehen könnte.',
        'بيّن كيف يمكن أن يكون الحلّ الوسط العادل.',
      ),
    ],
    model: [
      'Zwölf Quadratmeter misst ein gewöhnlicher Parkplatz. Manches Kinderzimmer ist kleiner. Dass wir diese Fläche einem Gegenstand überlassen, der dreiundzwanzig Stunden am Tag stillsteht, ist bei Licht betrachtet erstaunlich.',
      'Was Bäume an derselben Stelle leisten, wurde lange unterschätzt. Sie spenden Schatten, filtern Staub und kühlen die Umgebung an heißen Tagen um mehrere Grad, was für ältere und kranke Menschen überlebenswichtig sein kann. Unversiegelter Boden nimmt bei Starkregen zudem Wasser auf, das andernfalls in die Keller liefe. Nicht zuletzt verweilt man lieber dort, wo es blüht, wovon auch die Geschäfte profitieren.',
      'Gegner solcher Umgestaltungen sind keineswegs durchweg Autonarren. Ein Pflegedienst, der alle zwanzig Minuten woanders halten muss, eine Handwerkerin mit Werkzeug oder jemand, der schlecht zu Fuß ist, brauchen einen Platz in Türnähe. Mancher Ladenbesitzer fürchtet zudem um seine Kundschaft aus dem Umland.',
      'In meiner Straße wurden im Frühjahr versuchsweise acht Stellplätze durch Bäume in Kübeln und Bänke ersetzt. Die Empörung war gewaltig, das Unterschriftenblatt gegen das Projekt schnell gefüllt. Im August saßen dieselben Nachbarn dort beisammen und spielten Karten. Als die Stadt die Kübel im Oktober abholen wollte, gab es erneut Proteste, diesmal für die Bäume.',
      'Ein fairer Ausgleich könnte so aussehen: zunächst ein Probejahr, reservierte Plätze für Lieferungen, Pflege und Menschen mit Behinderung sowie günstige Parkhäuser am Rand des Viertels, die an Bus und Bahn angeschlossen sind.',
      'Städte wurden nicht für Autos erfunden, sie haben sich ihnen lediglich angepasst. Was einmal umgebaut wurde, lässt sich auch ein zweites Mal umbauen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Acht Parkplätze wurden durch Bäume ersetzt.',
        distractors: [
          'Acht Parkplätze wurden von Bäume ersetzt.',
          'Acht Parkplätze wurden durch Bäume ersetzen.',
          'Acht Parkplätze wurde durch Bäume ersetzt.',
        ],
        optionsAreGerman: true,
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wurden durch … ersetzt]].',
      ),
    ],
    message: 'Bäume ___ die Umgebung an heißen Tagen um mehrere Grad. Einige Händler fürchten ___ ihre Kundschaft. Für Lieferungen müssten Plätze ___ bleiben.',
    gaps: [
      WritingGap(
        answer: 'kühlen',
        distractors: ['kühlt', 'gekühlt'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[Bäume kühlen]].',
      ),
      WritingGap(
        answer: 'um',
        distractors: ['für', 'über'],
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[fürchten um]].',
      ),
      WritingGap(
        answer: 'reserviert',
        distractors: ['reservieren', 'zu reservieren'],
        explanation: 'في الـ[[Perfekt]] يأتي [[Partizip II]] في آخر الجملة: [[reserviert bleiben]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-53',
    titleGerman: 'Arme Kinder in reichen Ländern',
    title: 'أطفال فقراء في بلدان غنية',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Wie lässt sich Kinderarmut in wohlhabenden Gesellschaften wirksam bekämpfen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: كيف يمكن مكافحة فقر الأطفال بفعالية في المجتمعات الغنية؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, woran man Kinderarmut im Alltag erkennt.',
        'بيّن كيف يظهر فقر الأطفال في الحياة اليومية.',
      ),
      Phrase('Nennen Sie mögliche Folgen.', 'اذكر النتائج المحتملة.'),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase('Schlagen Sie konkrete Schritte vor.', 'اقترح خطوات محدّدة.'),
    ],
    model: [
      '„Ich mag keinen Kuchen“, behauptete der achtjährige Leon vor jedem Kindergeburtstag und blieb zu Hause. Erst Monate später begriff seine Lehrerin, dass ihm das Geld für ein Geschenk fehlte.',
      'Armut hierzulande hat selten mit Hunger zu tun und ist gerade darum leicht zu übersehen. Man erkennt sie an der Winterjacke im Mai und der Sommerjacke im Dezember, am ständig vergessenen Schwimmzeug, an der angeblichen Grippe während der Klassenfahrt. Kinder entwickeln eine bemerkenswerte Kunstfertigkeit darin, ihre Lage zu verbergen und die Eltern zu schützen.',
      'Die Auswirkungen begleiten Betroffene häufig ein Leben lang. Sie sind öfter krank, erreichen seltener einen höheren Schulabschluss und trauen sich weniger zu. Der Gesellschaft gehen auf diese Weise Talente verloren, während die späteren Kosten für Sozialleistungen steigen.',
      'Gelegentlich wird behauptet, mehr Geld nütze nichts, weil die Eltern es für sich selbst ausgäben. Untersuchungen stützen diese Annahme nicht: Die weitaus meisten sparen zuerst an sich und zuletzt an ihren Kindern. Der Verdacht sagt somit mehr über unsere Vorurteile aus als über die Familien. Zutreffend ist allerdings, dass Überweisungen allein keine Musikschule ersetzen.',
      'Vordringlich erscheinen mir folgende Schritte: ein kostenloses Mittagessen für sämtliche Schüler, sodass niemand auffällt, Klassenfahrten ohne Eigenbeitrag, Hilfen, die automatisch statt auf zwölfseitigen Antrag ausgezahlt werden, und bezahlbare Betreuung, damit Alleinerziehende arbeiten können.',
      'Leons Schule hat inzwischen eine schlichte Regel eingeführt. Geschenke bastelt die Klasse gemeinsam. Seither isst Leon Kuchen, und zwar, wie mir berichtet wurde, für zwei.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Man erkennt Armut an kleinen Dingen.',
        distractors: [
          'Man erkennt Armut auf kleinen Dingen.',
          'Man erkennt Armut an kleine Dinge.',
          'Man Armut erkennt an kleinen Dingen.',
        ],
        optionsAreGerman: true,
        explanation: 'لكل فعل حرف جرّ خاص به يُحفظ معه: [[erkennen an]].',
      ),
    ],
    message: 'Viele Kinder ___ sich weniger zu als andere. Der Gesellschaft gehen dadurch Talente ___. Hilfen sollten automatisch ___ werden.',
    gaps: [
      WritingGap(
        answer: 'trauen',
        distractors: ['traut', 'getraut'],
        explanation: 'صيغة الفعل المطابقة للفاعل: [[die Kinder trauen sich]].',
      ),
      WritingGap(
        answer: 'verloren',
        distractors: ['verlieren', 'verliert'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[verloren gehen]].',
      ),
      WritingGap(
        answer: 'ausgezahlt',
        distractors: ['auszahlen', 'auszuzahlen'],
        explanation: 'المبني للمجهول مع فعل مساعد: [[Partizip II + werden]] في الآخر: [[sollten … ausgezahlt werden]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-54',
    titleGerman: 'Medikamente für alle',
    title: 'أدوية للجميع',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Sollten Patente auf lebenswichtige Arzneimittel zeitweise aufgehoben werden können?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل ينبغي أن يمكن رفع براءات الاختراع عن الأدوية الحيوية مؤقّتاً؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, wozu Patente dienen.',
        'بيّن الغرض من براءات الاختراع.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Ein Medikament, dessen Herstellung wenige Euro kostet, kann für mehrere Tausend Euro verkauft werden. Für Menschen, die darauf angewiesen sind, bedeutet dieser Unterschied unter Umständen Leben oder Tod.',
      'Um das Problem beurteilen zu können, muss man den Sinn von Patenten kennen. Sie sichern Erfindern für einen begrenzten Zeitraum das alleinige Recht an ihrer Entwicklung zu. Da die Erforschung eines Wirkstoffs viele Jahre dauert und die meisten Versuche im Sande verlaufen, würde ohne diese Aussicht kaum jemand das Wagnis eingehen. Im Gegenzug muss das Wissen offengelegt werden.',
      'Die Hersteller warnen folgerichtig, jeder Eingriff gefährde künftige Heilmittel. Ganz unbegründet ist diese Befürchtung nicht. Unerwähnt bleibt dabei jedoch gern, dass ein erheblicher Teil der Grundlagenforschung an staatlichen Universitäten stattfindet, also bereits von der Allgemeinheit finanziert wurde, und dass manche Firma mehr für Werbung als für Labore ausgibt.',
      'Als um die Jahrtausendwende Millionen Menschen in Afrika an Aids starben, waren wirksame Mittel längst vorhanden, dort aber unerschwinglich. Erst als günstige Nachahmerpräparate zugelassen wurden, sanken die Preise auf einen Bruchteil. Der Untergang der Pharmaindustrie blieb bekanntlich aus.',
      'Meines Erachtens sollten Patente nicht abgeschafft, in Notlagen aber gegen eine angemessene Entschädigung ausgesetzt werden können. Welche Umstände dazu berechtigen, müsste im Voraus international festgelegt sein, damit nicht erst während einer Seuche verhandelt wird. Ergänzend könnten Prämien Forschung zu Krankheiten belohnen, an denen sich nichts verdienen lässt.',
      'Eigentum verdient Schutz, menschliches Leben ebenfalls. Kollidiert beides, sollte uns die Reihenfolge nicht schwerfallen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Viele Versuche verlaufen im Sande.',
        distractors: [
          'Viele Versuche verlaufen in den Sand.',
          'Viele Versuche verläuft im Sande.',
          'Viele Versuche im Sande verlaufen.',
        ],
        optionsAreGerman: true,
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[im Sande verlaufen]].',
      ),
    ],
    message: 'Patente ___ dem Schutz von Erfindungen. Für viele Kranke ist das Mittel ___ teuer. Die Regeln müssten im ___ festgelegt werden.',
    gaps: [
      WritingGap(
        answer: 'dienen',
        distractors: ['dient', 'bedienen'],
        explanation:
            'صيغة الفعل المطابقة للفاعل: [[Patente dienen dem Schutz]].',
      ),
      WritingGap(
        answer: 'unbezahlbar',
        distractors: ['zu', 'sehr viel'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[zu teuer]].',
      ),
      WritingGap(
        answer: 'Voraus',
        distractors: ['voran', 'vorher'],
        explanation: 'هذه الكلمة وحدها توافق المعنى والأداة: [[im Voraus]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-55',
    titleGerman: 'Entscheidungen vom Computer',
    title: 'قرارات يتّخذها الحاسوب',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Dürfen Programme über Kredite, Stellen oder Strafen entscheiden?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجوز أن تقرّر البرامج في القروض أو الوظائف أو العقوبات؟',
    ),
    points: [
      Phrase('Nennen Sie Vorteile.', 'اذكر مزايا.'),
      Phrase('Nennen Sie Risiken.', 'اذكر مخاطر.'),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase(
        'Erläutern Sie, welche Regeln sinnvoll wären.',
        'بيّن أيّ قواعد تكون مفيدة.',
      ),
    ],
    model: [
      '„Ihr Antrag wurde geprüft und abgelehnt. Diese Nachricht wurde automatisch erstellt.“ Auf meine Frage nach dem Grund antwortete die Bank, den kenne man leider selbst nicht.',
      'Die Vorzüge automatischer Verfahren will ich nicht in Abrede stellen. Ein Programm ist weder hungrig noch schlecht gelaunt, es bearbeitet Tausende Fälle in Minuten und legt an alle denselben Maßstab an. Dass Menschen dagegen parteiisch urteilen und sich nach dem Mittagessen großzügiger zeigen als davor, ist vielfach vermutet worden und kommt gewiss vor.',
      'Neutral sind die Systeme trotzdem nicht. Sie lernen aus der Vergangenheit und übernehmen folglich auch deren Ungerechtigkeiten. Wurden jahrelang überwiegend Männer eingestellt, hält das Programm Männer für geeigneter. Weil das Ergebnis als Zahl mit zwei Nachkommastellen erscheint, wirkt es objektiv und wird selten hinterfragt.',
      'In meinem Fall ergab eine hartnäckige Nachforschung, dass mir meine Postleitzahl zum Verhängnis geworden war: In meinem Viertel wurden Kredite überdurchschnittlich häufig nicht zurückgezahlt. Mit mir hatte das nichts zu tun. Eine Mitarbeiterin aus Fleisch und Blut sah sich meine Unterlagen an und bewilligte die Summe binnen zehn Minuten.',
      'Daraus ergeben sich für mich vier Grundsätze. Betroffene müssen erfahren, dass ein Programm beteiligt war. Sie haben Anspruch auf eine verständliche Begründung. Auf Wunsch entscheidet ein Mensch neu. Und bei Strafen, die in die Freiheit eingreifen, dürfen Maschinen allenfalls Hinweise liefern.',
      'Rechnen können Computer zweifellos besser als wir. Verantworten können sie nichts. Solange das so ist, muss am Ende jeder folgenschweren Entscheidung jemand stehen, den man anrufen kann.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Betroffene haben Anspruch auf eine Begründung.',
        distractors: [
          'Betroffene haben Anspruch an eine Begründung.',
          'Betroffene haben Anspruch auf einer Begründung.',
          'Betroffene Anspruch haben auf eine Begründung.',
        ],
        optionsAreGerman: true,
        explanation:
            'لكل فعل حرف جرّ خاص به يُحفظ معه: [[Anspruch haben auf]].',
      ),
    ],
    message: 'Das Programm legt an alle Fälle denselben Maßstab ___. Das Ergebnis wird selten kritisch ___. Bei schweren Folgen muss immer ein Mensch die Verantwortung ___.',
    gaps: [
      WritingGap(
        answer: 'an',
        distractors: ['auf', 'ab'],
        explanation:
            'الفعل منفصل: جزؤه الأول يأتي في آخر الجملة: [[legt … an]].',
      ),
      WritingGap(
        answer: 'hinterfragt',
        distractors: ['hinterfragen', 'gefragt nach'],
        explanation: 'المبني للمجهول: [[werden]] مع [[Partizip II]] في الآخر: [[wird … hinterfragt]].',
      ),
      WritingGap(
        answer: 'tragen',
        distractors: ['trägt', 'getragen'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[die Verantwortung tragen]].',
      ),
    ],
  ),
  WritingUnit(
    id: 'schreiben-c1-1-56',
    titleGerman: 'Humor und seine Grenzen',
    title: 'الفكاهة وحدودها',
    situation: Phrase(
      'Für ein Internetforum verfassen Sie einen Diskussionsbeitrag zu diesem Thema: Darf man über alles lachen?',
      'تكتب لمنتدى على الإنترنت مساهمة في النقاش عن هذا الموضوع: هل يجوز الضحك على كل شيء؟',
    ),
    points: [
      Phrase(
        'Erläutern Sie, welche Funktion Humor in einer Gesellschaft erfüllt.',
        'بيّن دور الفكاهة في المجتمع.',
      ),
      Phrase(
        'Argumentieren Sie anhand eines Beispiels.',
        'دافع عن رأيك بمثال.',
      ),
      Phrase('Gehen Sie auf ein Gegenargument ein.', 'ناقش حجّة معاكسة.'),
      Phrase(
        'Äußern Sie Ihre Meinung zu diesem Thema.',
        'قل رأيك في هذا الموضوع.',
      ),
    ],
    model: [
      'Auf der Beerdigung meines Großonkels fiel dem Redner die Lesebrille ins offene Grab. Nach einer Sekunde entsetzter Stille begann ausgerechnet die Witwe zu lachen. Seitdem bin ich vorsichtig mit dem Satz, darüber lache man nicht.',
      'Humor erfüllt vielerlei Aufgaben. Er baut Spannungen ab, stiftet Nähe und macht Unerträgliches für einen Moment erträglich. Zugleich ist er eine Waffe der Schwachen: In Diktaturen kursieren stets die besten Witze, weil sie aussprechen, was niemand sagen darf. Ein Machthaber, über den gelacht wird, hat bereits etwas von seiner Macht eingebüßt.',
      'Dieselbe Pointe kann allerdings trösten oder verletzen, je nachdem, wer sie erzählt. In einem Sprachkurs machte eine syrische Teilnehmerin einen bitteren Scherz über das Schlauchboot, mit dem sie gekommen war, und wir lachten mit Tränen in den Augen. Als ein Unbeteiligter denselben Scherz in der Pause wiederholte, wurde es eisig. Er hatte sich nichts dabei gedacht, und eben das war das Problem.',
      'Wer hier Rücksicht verlangt, muss sich oft vorwerfen lassen, er wolle Zensur ausüben. Davon kann keine Rede sein. Kritik an einem Witz ist kein Verbot, sondern ihrerseits freie Meinungsäußerung. Umgekehrt sollte nicht jede Geschmacklosigkeit vor Gericht landen, denn eine Satire, die niemandem wehtut, ist vermutlich keine.',
      'Lachen darf man in meinen Augen also grundsätzlich über alles, bloß nicht mit jedem und nicht auf Kosten jener, die ohnehin am Boden liegen. Als Faustregel dient mir die Richtung: nach oben gern, nach unten nie, über sich selbst jederzeit.',
      'Die Brille liegt übrigens noch immer dort. Mein Großonkel, meinte seine Frau, habe ja ohnehin schlecht gesehen.',
    ],
    choices: [
      MultipleChoiceExercise(
        prompt: 'أيّ جملة صحيحة؟',
        answer: 'Es kommt darauf an, wer den Witz erzählt.',
        distractors: [
          'Es kommt daran an, wer den Witz erzählt.',
          'Es kommt darauf an, wer erzählt den Witz.',
          'Es ankommt darauf, wer den Witz erzählt.',
        ],
        optionsAreGerman: true,
        explanation: 'مع الأشياء نستعمل [[da(r)-]] مع حرف الجرّ: [[es kommt darauf an, wer …]].',
      ),
    ],
    message: 'Humor hilft dabei, Spannungen ___. Von einem Verbot kann keine ___ sein. Man sollte nicht auf ___ der Schwächeren lachen.',
    gaps: [
      WritingGap(
        answer: 'abzubauen',
        distractors: ['abbauen', 'zu abbauen'],
        explanation: 'مع الفعل المنفصل تأتي [[zu]] بين الجزأين: [[abzubauen]].',
      ),
      WritingGap(
        answer: 'Rede',
        distractors: ['Reden', 'Redner'],
        explanation:
            'لهذا الاسم فعل خاص يُستعمل معه: [[davon kann keine Rede sein]].',
      ),
      WritingGap(
        answer: 'Kosten',
        distractors: ['Preis', 'Kost'],
        explanation: 'لهذا الاسم فعل خاص يُستعمل معه: [[auf Kosten von]].',
      ),
    ],
  ),
];

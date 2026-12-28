import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// مواضيع C1 متاع كل نهار (وحدة C1 برك): موضوع لكل نهار
/// من أيام المستوى (المواضيع الـ12 الأوائل من A1 لـB2 برك) (`docs/daily_content_plan.md`).
const c1DailyConversations = [
  ConversationTopic(
    id: 'conv-c1-meaning-of-work',
    titleGerman: 'Arbeiten, wozu eigentlich?',
    title: 'لماذا نعمل أصلاً؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Leonore',
            'Ich verdiene glänzend, und trotzdem frage ich mich jeden Sonntagabend, wem das alles nützt.',
            'دخلي ممتاز، ومع ذلك أتساءل مساء كل أحد من يستفيد من كل هذا.',
          ),
          DialogueLine(
            'Nabil',
            'Muss Arbeit denn zwangsläufig einen höheren Zweck erfüllen? Für viele ist sie schlicht Broterwerb.',
            'هل يجب أن يكون للعمل حتماً هدف سامٍ؟ هو عند كثيرين مجرّد كسب للرزق.',
          ),
          DialogueLine(
            'Leonore',
            'Das mag sein. Aber wer vierzig Jahre lang Präsentationen erstellt, die niemand liest, verkümmert innerlich.',
            'ربّما. لكن من يعدّ أربعين سنة عروضاً لا يقرؤها أحد يذبل من الداخل.',
          ),
          DialogueLine(
            'Nabil',
            'Ist es nicht auch ein Privileg, sich diese Frage überhaupt stellen zu können?',
            'أليس من الامتياز أيضاً أن يستطيع الإنسان أن يطرح هذا السؤال أصلاً؟',
          ),
          DialogueLine(
            'Leonore',
            'Zweifellos. Meine Großmutter hätte über mein Problem vermutlich den Kopf geschüttelt.',
            'بلا شكّ. على الأرجح كانت جدّتي ستهزّ رأسها تعجّباً من مشكلتي.',
          ),
          DialogueLine(
            'Nabil',
            'Statt zu kündigen, könntest du ja herausfinden, was dir im Einzelnen fehlt: Wirkung, Anerkennung oder Gestaltungsfreiheit.',
            'بدل الاستقالة يمكنك أن تعرفي ما ينقصك بالتحديد: الأثر أم التقدير أم حرية التصرّف.',
          ),
          DialogueLine(
            'Leonore',
            'Wahrscheinlich Ersteres. Ich möchte abends benennen können, was sich durch mich verändert hat.',
            'الأول على الأرجح. أريد أن أستطيع في المساء أن أسمّي ما تغيّر بسببي.',
          ),
          DialogueLine(
            'Nabil',
            'Dann such dir ein Ehrenamt, bevor du alles hinwirfst. Womöglich verschiebt sich dadurch dein Blick auf den Rest.',
            'إذن ابحثي عن عمل تطوّعي قبل أن تتركي كل شيء. فقد تتغيّر بذلك نظرتك إلى الباقي.',
          ),
        ],
        phrases: [
          Phrase(
            'Sinn lässt sich nicht verordnen, allenfalls ermöglichen.',
            'المعنى لا يُفرض، بل يمكن تهيئة الظروف له على الأكثر.',
          ),
          Phrase(
            'Der Beruf verleiht vielen Menschen Struktur und Zugehörigkeit.',
            'تمنح المهنة كثيراً من الناس نظاماً وشعوراً بالانتماء.',
          ),
          Phrase(
            'Systemrelevante Tätigkeiten werden erschreckend schlecht entlohnt.',
            'الأعمال الضرورية للمجتمع أجرها ضعيف على نحو مخيف.',
          ),
          Phrase(
            'Wer sich ausschließlich über seine Leistung definiert, stürzt im Ruhestand ins Leere.',
            'من يعرّف نفسه بإنجازه فقط يسقط في الفراغ عند التقاعد.',
          ),
          Phrase(
            'Mir schwebt eine Tätigkeit vor, bei der ich etwas mit den Händen schaffe.',
            'أتخيّل عملاً أصنع فيه شيئاً بيديّ.',
          ),
          Phrase(
            'Bezahlte und unbezahlte Arbeit gehören gleichermaßen gewürdigt.',
            'يستحقّ العمل بأجر والعمل بلا أجر التقدير نفسه.',
          ),
          Phrase(
            'Hinter dem Schlagwort der Selbstverwirklichung verbirgt sich oft Selbstausbeutung.',
            'خلف شعار تحقيق الذات كثيراً ما يختبئ استغلال الذات.',
          ),
          Phrase(
            'Nach dem Wechsel sank mein Gehalt, meine Zufriedenheit hingegen stieg.',
            'بعد التغيير انخفض راتبي، أمّا رضاي فارتفع.',
          ),
          Phrase(
            'Langeweile am Arbeitsplatz erschöpft nicht minder als Überlastung.',
            'الملل في العمل لا يرهق أقلّ من الضغط الزائد.',
          ),
          Phrase(
            'Die entscheidende Frage lautet, wofür wir unsere Lebenszeit eintauschen.',
            'السؤال الحاسم هو: مقابل ماذا نعطي وقت حياتنا.',
          ),
        ],
        questions: [
          Phrase(
            'Unter welchen Umständen würden Sie eine sinnvolle, aber schlecht bezahlte Stelle annehmen?',
            'في أي ظروف تقبل وظيفة مفيدة لكن أجرها ضعيف؟',
          ),
          Phrase(
            'Inwiefern prägt der Beruf Ihre Identität?',
            'إلى أي مدى تشكّل المهنة هويتك؟',
          ),
          Phrase(
            'Welche Tätigkeiten werden in der Gesellschaft zu Unrecht gering geschätzt?',
            'أي أعمال يقلّل المجتمع من قيمتها ظلماً؟',
          ),
          Phrase(
            'Würden Sie weiterarbeiten, wenn Sie finanziell ausgesorgt hätten?',
            'هل تواصل العمل لو كنت مكتفياً مالياً مدى الحياة؟',
          ),
          Phrase(
            'Woran messen Sie, ob ein Arbeitstag gelungen war?',
            'بماذا تقيس نجاح يوم عمل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-basic-income',
    titleGerman: 'Geld ohne Gegenleistung',
    title: 'مال بلا مقابل',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Prof. Hagedorn',
            'Ein Grundeinkommen für alle klingt verlockend, scheitert aber meines Erachtens an der Finanzierung.',
            'دخل أساسي للجميع يبدو مغرياً، لكنه في رأيي يفشل بسبب التمويل.',
          ),
          DialogueLine(
            'Frau Lakhal',
            'Dabei übersehen Sie, dass ein Großteil bestehender Leistungen samt Verwaltung wegfiele.',
            'لكنك تغفل أن جزءاً كبيراً من الإعانات الحالية مع إدارتها سيُلغى.',
          ),
          DialogueLine(
            'Prof. Hagedorn',
            'Selbst dann bliebe eine Lücke in dreistelliger Milliardenhöhe. Wer soll die schließen?',
            'حتى عندها يبقى نقص بمئات المليارات. من يسدّه؟',
          ),
          DialogueLine(
            'Frau Lakhal',
            'Denkbar wäre eine höhere Besteuerung von Vermögen und Finanzgeschäften.',
            'يمكن التفكير في ضريبة أعلى على الثروات والمعاملات المالية.',
          ),
          DialogueLine(
            'Prof. Hagedorn',
            'Und welchen Anreiz hätte jemand noch, nachts Büros zu putzen?',
            'وأي دافع يبقى لأحد أن ينظّف المكاتب ليلاً؟',
          ),
          DialogueLine(
            'Frau Lakhal',
            'Eben keinen, es sei denn, man bezahlt es anständig. Genau darin läge der Fortschritt.',
            'لا دافع فعلاً، إلا إذا دُفع أجر محترم. في هذا بالضبط يكمن التقدّم.',
          ),
          DialogueLine(
            'Prof. Hagedorn',
            'Ein bestechender Gedanke, der allerdings die Preise treiben würde.',
            'فكرة لافتة، لكنها سترفع الأسعار.',
          ),
          DialogueLine(
            'Frau Lakhal',
            'Dann lassen Sie uns einen befristeten Modellversuch auswerten, statt im Trüben zu fischen.',
            'إذن لنقيّم تجربة محدودة المدّة بدل أن نخمّن بلا أدلّة.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Würde des Menschen darf nicht an Bedingungen geknüpft sein.',
            'يجب ألا تُربط كرامة الإنسان بشروط.',
          ),
          Phrase(
            'Bisherige Pilotprojekte liefern ein uneinheitliches Bild.',
            'المشاريع التجريبية حتى الآن تعطي صورة غير موحّدة.',
          ),
          Phrase(
            'Das Menschenbild dahinter halte ich für reichlich optimistisch.',
            'أرى أن الصورة التي تقوم عليها الفكرة عن الإنسان متفائلة جداً.',
          ),
          Phrase(
            'Alleinerziehende gewännen dadurch erheblich an Spielraum.',
            'يكسب الأولياء الوحيدون بذلك حرية أكبر بكثير.',
          ),
          Phrase(
            'Das Gießkannenprinzip begünstigt auch jene, die nichts benötigen.',
            'التوزيع على الجميع بالتساوي يفيد أيضاً من لا يحتاج شيئاً.',
          ),
          Phrase(
            'Existenzangst lähmt jede Form von Kreativität.',
            'الخوف على لقمة العيش يشلّ كل أشكال الإبداع.',
          ),
          Phrase(
            'Gegner befürchten eine Aushöhlung des Sozialstaats.',
            'يخشى المعارضون إضعاف دولة الرعاية الاجتماعية.',
          ),
          Phrase(
            'Entscheidend ist letztlich, in welcher Höhe es ausgezahlt würde.',
            'المهمّ في النهاية هو مقدار ما سيُدفع.',
          ),
          Phrase(
            'Unternehmerische Risiken ließen sich leichter eingehen.',
            'يصبح من الأسهل خوض مخاطر تأسيس المشاريع.',
          ),
          Phrase(
            'Die Debatte krankt daran, dass jeder etwas anderes darunter versteht.',
            'مشكلة النقاش أن كل واحد يفهم منه شيئاً مختلفاً.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür würden Sie tausend Euro monatlich ohne Bedingungen verwenden?',
            'في ماذا تستعمل ألف يورو في الشهر بلا شروط؟',
          ),
          Phrase(
            'Halten Sie den Menschen von Natur aus für träge oder für tätig?',
            'هل ترى الإنسان كسولاً بطبعه أم نشيطاً؟',
          ),
          Phrase(
            'Welche staatlichen Leistungen sollten an Bedingungen geknüpft sein?',
            'أي إعانات من الدولة ينبغي أن تُربط بشروط؟',
          ),
          Phrase(
            'Wie ließe sich Armut in Ihrem Herkunftsland wirksam bekämpfen?',
            'كيف يمكن محاربة الفقر بفعالية في بلدك الأصلي؟',
          ),
          Phrase(
            'Was spräche aus Ihrer Sicht am stärksten gegen dieses Modell?',
            'ما أقوى حجّة ضدّ هذا النموذج في رأيك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-meritocracy',
    titleGerman: 'Jeder ist seines Glückes Schmied?',
    title: 'هل يصنع كل إنسان حظّه بنفسه؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Konrad',
            'Ich habe mir alles selbst erarbeitet. Wer sich anstrengt, schafft es auch.',
            'كسبت كل شيء بجهدي. ومن يجتهد ينجح هو أيضاً.',
          ),
          DialogueLine(
            'Asma',
            'Bei allem Respekt vor deiner Leistung: Wer hat dir das Studium finanziert?',
            'مع كل احترامي لما أنجزت: من موّل دراستك؟',
          ),
          DialogueLine(
            'Konrad',
            'Meine Eltern, zugegeben. Aber gelernt habe ich allein.',
            'والداي، أعترف بذلك. لكني درست وحدي.',
          ),
          DialogueLine(
            'Asma',
            'In einem ruhigen Zimmer, während andere nebenher kellnern mussten. Das ist kein Vorwurf, nur eine Beobachtung.',
            'في غرفة هادئة، بينما كان على غيرك أن يعمل نادلاً في الوقت نفسه. هذا ليس لوماً، بل ملاحظة.',
          ),
          DialogueLine(
            'Konrad',
            'Und was folgt daraus? Soll ich mich für mein Elternhaus entschuldigen?',
            'وماذا ينتج عن ذلك؟ هل عليّ أن أعتذر عن بيت أهلي؟',
          ),
          DialogueLine(
            'Asma',
            'Keineswegs. Aber wer die eigenen Startvorteile kennt, urteilt milder über jene, die scheitern.',
            'أبداً. لكن من يعرف ما كان له من مزايا في البداية يحكم بلطف أكثر على من يفشلون.',
          ),
          DialogueLine(
            'Konrad',
            'So betrachtet, hatte ich wohl auch eine gehörige Portion Glück.',
            'إذا نظرت إلى الأمر هكذا فقد كان لي أيضاً نصيب كبير من الحظّ.',
          ),
          DialogueLine(
            'Asma',
            'Glück und Fleiß schließen einander ja nicht aus. Nur redet über das eine kaum jemand.',
            'الحظّ والاجتهاد لا يستبعد أحدهما الآخر. لكن لا يكاد أحد يتكلّم عن الأول.',
          ),
        ],
        phrases: [
          Phrase(
            'Bildungsabschlüsse werden hierzulande nach wie vor quasi vererbt.',
            'الشهادات في هذا البلد ما زالت تُورَّث تقريباً.',
          ),
          Phrase(
            'Ausnahmen bestätigen allenfalls die Regel.',
            'الاستثناءات تؤكّد القاعدة لا أكثر.',
          ),
          Phrase(
            'Der Mythos vom Tellerwäscher hält sich hartnäckig.',
            'تبقى أسطورة غاسل الصحون الذي صار مليونيراً حيّة بعناد.',
          ),
          Phrase(
            'Beziehungen öffnen Türen, die Zeugnissen verschlossen bleiben.',
            'تفتح العلاقات أبواباً تبقى مغلقة أمام الشهادات.',
          ),
          Phrase(
            'Ohne Ehrgeiz verpufft jedoch auch das größte Talent.',
            'لكن بلا طموح تضيع حتى أكبر موهبة.',
          ),
          Phrase(
            'Chancengleichheit setzt nicht erst an der Universität an.',
            'تكافؤ الفرص لا يبدأ في الجامعة.',
          ),
          Phrase(
            'Erfolgreiche neigen dazu, den Zufall zu unterschlagen.',
            'يميل الناجحون إلى إخفاء دور الصدفة.',
          ),
          Phrase(
            'Mein Nachname kostete mich etliche Einladungen zum Gespräch.',
            'كلّفني اسم عائلتي عدّة دعوات إلى مقابلات.',
          ),
          Phrase(
            'Eine Quote bekämpft die Symptome, nicht die Ursachen.',
            'الحصص تعالج الأعراض لا الأسباب.',
          ),
          Phrase(
            'Mentoren können fehlende Netzwerke teilweise ersetzen.',
            'يستطيع المرشدون أن يعوّضوا جزئياً غياب العلاقات.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Anteil hatte der Zufall an Ihrem Lebensweg?',
            'ما نصيب الصدفة في مسار حياتك؟',
          ),
          Phrase(
            'Wie durchlässig ist die Gesellschaft, in der Sie aufgewachsen sind?',
            'ما مدى سهولة الصعود الاجتماعي في المجتمع الذي نشأت فيه؟',
          ),
          Phrase(
            'Wer oder was hat Ihnen Türen geöffnet?',
            'من أو ماذا فتح لك الأبواب؟',
          ),
          Phrase(
            'Lassen sich ungleiche Startbedingungen überhaupt ausgleichen?',
            'هل يمكن أصلاً تعويض ظروف البداية غير المتساوية؟',
          ),
          Phrase(
            'Wie definieren Sie Erfolg für sich selbst?',
            'كيف تعرّف النجاح بالنسبة إليك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-lobbying',
    titleGerman: 'Wer schreibt unsere Gesetze?',
    title: 'من يكتب قوانيننا؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Frau von Thaden',
            'Interessenvertretung ist ein legitimer Bestandteil der Demokratie, Herr Brahmi.',
            'تمثيل المصالح جزء مشروع من الديمقراطية يا سيد براهمي.',
          ),
          DialogueLine(
            'Herr Brahmi',
            'Im Grundsatz ja. Problematisch wird es, wenn ganze Absätze Ihres Papiers wortgleich im Gesetz auftauchen.',
            'من حيث المبدأ نعم. لكن المشكلة تبدأ عندما تظهر فقرات كاملة من ورقتكم حرفياً في القانون.',
          ),
          DialogueLine(
            'Frau von Thaden',
            'Das Ministerium hat uns um fachliche Zuarbeit gebeten. Daran ist nichts Anrüchiges.',
            'طلبت منّا الوزارة مساهمة تقنية. ولا شيء مريب في ذلك.',
          ),
          DialogueLine(
            'Herr Brahmi',
            'Warum erfährt die Öffentlichkeit davon dann erst durch ein internes Dokument?',
            'لماذا إذن لا يعرف الناس ذلك إلا من وثيقة داخلية؟',
          ),
          DialogueLine(
            'Frau von Thaden',
            'Mehr Transparenz hätte uns in der Tat gut angestanden. Das räume ich ein.',
            'كان ينبغي فعلاً أن نكون أكثر شفافية. أعترف بذلك.',
          ),
          DialogueLine(
            'Herr Brahmi',
            'Umweltverbände verfügen über einen Bruchteil Ihres Budgets. Sprechen da alle mit gleicher Lautstärke?',
            'لدى جمعيات البيئة جزء صغير من ميزانيتكم. هل يتكلّم الجميع هنا بالصوت نفسه؟',
          ),
          DialogueLine(
            'Frau von Thaden',
            'Dieses Ungleichgewicht lässt sich nicht leugnen. Ein verbindliches Register würde ich sogar begrüßen.',
            'لا يمكن إنكار هذا الاختلال. بل إني أرحّب بسجلّ إلزامي.',
          ),
          DialogueLine(
            'Herr Brahmi',
            'Darf ich Sie mit diesem Satz zitieren?',
            'هل يمكنني أن أقتبس منك هذه الجملة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Politiker wechseln nahtlos in die Vorstandsetagen.',
            'ينتقل السياسيون مباشرة إلى مجالس إدارة الشركات.',
          ),
          Phrase(
            'Eine Karenzzeit von drei Jahren wäre angebracht.',
            'تكون فترة انتظار من ثلاث سنوات مناسبة.',
          ),
          Phrase(
            'Fachwissen von außen ist für Abgeordnete unverzichtbar.',
            'لا يستغني النوّاب عن الخبرة من الخارج.',
          ),
          Phrase(
            'Wo Einfluss käuflich ist, schwindet das Vertrauen.',
            'حيث يُشترى النفوذ تتلاشى الثقة.',
          ),
          Phrase(
            'Auch Gewerkschaften und Kirchen betreiben Lobbyarbeit.',
            'تعمل النقابات والكنائس أيضاً على التأثير السياسي.',
          ),
          Phrase(
            'Sämtliche Treffen sollten offengelegt werden.',
            'ينبغي الكشف عن كل اللقاءات.',
          ),
          Phrase(
            'Der Entwurf wurde bis zur Unkenntlichkeit abgeschwächt.',
            'أُضعف مشروع القانون حتى لم يعد يُعرف.',
          ),
          Phrase(
            'Eine Petition mit neunzigtausend Unterschriften blieb folgenlos.',
            'بقيت عريضة بتسعين ألف توقيع بلا أثر.',
          ),
          Phrase(
            'Dem Verdacht der Bestechlichkeit tritt er entschieden entgegen.',
            'يرفض بشدّة تهمة قبول الرشوة.',
          ),
          Phrase(
            'Die Grenze zwischen Beratung und Beeinflussung ist fließend.',
            'الحدّ بين الاستشارة والتأثير غير واضح.',
          ),
        ],
        questions: [
          Phrase(
            'Durch welche Gruppen fühlen Sie sich politisch vertreten?',
            'أي جماعات تشعر أنها تمثّلك سياسياً؟',
          ),
          Phrase(
            'Wie ließe sich der Einfluss großer Konzerne begrenzen?',
            'كيف يمكن الحدّ من نفوذ الشركات الكبرى؟',
          ),
          Phrase(
            'Wann wird Überzeugungsarbeit zur Manipulation?',
            'متى يصبح الإقناع تلاعباً؟',
          ),
          Phrase(
            'Welche Rolle spielt die Presse bei der Kontrolle der Mächtigen?',
            'ما دور الصحافة في مراقبة أصحاب السلطة؟',
          ),
          Phrase(
            'Für welches Anliegen würden Sie sich persönlich starkmachen?',
            'لأي قضية تدافع شخصياً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-digital-nomads',
    titleGerman: 'Heute Lissabon, morgen Bali',
    title: 'اليوم لشبونة وغداً بالي',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Jasper',
            'Mein Büro ist dort, wo es WLAN und Meerblick gibt. Beneidest du mich nicht?',
            'مكتبي حيث توجد شبكة إنترنت ومنظر على البحر. ألا تحسدينني؟',
          ),
          DialogueLine(
            'Rania',
            'Stellenweise schon. Allerdings frage ich mich, was du den Orten zurückgibst, an denen du wohnst.',
            'أحياناً نعم. لكني أتساءل ماذا تعطي للأماكن التي تسكن فيها.',
          ),
          DialogueLine(
            'Jasper',
            'Ich gebe dort Geld aus, das ich anderswo verdiene. Davon profitieren die Leute.',
            'أصرف هناك مالاً أكسبه في مكان آخر. والناس يستفيدون من ذلك.',
          ),
          DialogueLine(
            'Rania',
            'Und die Mieten steigen, bis sich keine Lehrerin mehr das Viertel leisten kann.',
            'وترتفع الإيجارات حتى لا تعود معلّمة قادرة على السكن في الحيّ.',
          ),
          DialogueLine(
            'Jasper',
            'Daran habe ich, ehrlich gesagt, erst gedacht, als mich mein Nachbar darauf ansprach.',
            'بصراحة لم أفكّر في ذلك إلا عندما كلّمني جاري عنه.',
          ),
          DialogueLine(
            'Rania',
            'Zahlst du eigentlich irgendwo Steuern und Sozialabgaben?',
            'هل تدفع في مكان ما ضرائب واشتراكات اجتماعية؟',
          ),
          DialogueLine(
            'Jasper',
            'In Deutschland, ja. Viele meiner Bekannten bewegen sich allerdings in einer Grauzone.',
            'في ألمانيا نعم. لكن كثيراً من معارفي يتحرّكون في منطقة غير واضحة.',
          ),
          DialogueLine(
            'Rania',
            'Dann bist du immerhin ein Nomade mit Gewissen. Und wer gießt nun deine Pflanzen?',
            'إذن أنت على الأقل رحّالة له ضمير. ومن يسقي نباتاتك الآن؟',
          ),
        ],
        phrases: [
          Phrase(
            'Die Zeitverschiebung zwingt mich zu nächtlichen Besprechungen.',
            'يجبرني فارق التوقيت على اجتماعات ليلية.',
          ),
          Phrase(
            'Freundschaften bleiben zwangsläufig oberflächlich.',
            'تبقى الصداقات سطحية حتماً.',
          ),
          Phrase(
            'Mein ganzer Besitz passt in zwei Koffer.',
            'كل ما أملك يدخل في حقيبتين.',
          ),
          Phrase(
            'Aufenthaltsrechtlich ist die Lage oft ungeklärt.',
            'وضع الإقامة القانوني كثيراً ما يكون غير واضح.',
          ),
          Phrase(
            'Das Hochglanzbild unterschlägt die Einsamkeit.',
            'الصورة اللامعة تخفي الوحدة.',
          ),
          Phrase(
            'Spätestens mit schulpflichtigen Kindern endet diese Freiheit.',
            'تنتهي هذه الحرية على أبعد تقدير مع أطفال في سنّ المدرسة.',
          ),
          Phrase(
            'Manche Gemeinden werben gezielt um solche Zuzügler.',
            'بعض البلدات تجتذب هؤلاء الوافدين عن قصد.',
          ),
          Phrase(
            'Abgeschiedenheit erhöht meine Konzentration ungemein.',
            'العزلة تزيد تركيزي كثيراً.',
          ),
          Phrase(
            'Wer überall zu Hause ist, ist es womöglich nirgends.',
            'من كان بيته في كل مكان قد لا يكون له بيت في أي مكان.',
          ),
          Phrase(
            'Mein Arbeitgeber verlangt vier Präsenztage im Quartal.',
            'يطلب ربّ عملي أربعة أيام حضور كل ثلاثة أشهر.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange könnten Sie ohne festen Wohnort leben?',
            'كم تستطيع أن تعيش بلا سكن ثابت؟',
          ),
          Phrase(
            'Welche Verantwortung tragen Zugezogene gegenüber ihrem Wohnort?',
            'أي مسؤولية على الوافدين تجاه المكان الذي يسكنونه؟',
          ),
          Phrase(
            'Was brauchen Sie, um produktiv arbeiten zu können?',
            'إلى ماذا تحتاج لتعمل بإنتاجية؟',
          ),
          Phrase(
            'Bereichert ständiges Reisen, oder stumpft es ab?',
            'هل يُغني السفر الدائم الإنسان أم يبلّد إحساسه؟',
          ),
          Phrase(
            'Welche Orte würden sich in Ihrer Heimat für Fernarbeit eignen?',
            'أي أماكن في بلدك تصلح للعمل عن بُعد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-failure-culture',
    titleGerman: 'Scheitern als Chance?',
    title: 'هل الفشل فرصة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Moderator Fabritius',
            'Frau Zouari, vor zwei Jahren mussten Sie Insolvenz anmelden. Wie blicken Sie heute darauf zurück?',
            'سيدة زواري، قبل سنتين اضطررت إلى إعلان الإفلاس. كيف تنظرين اليوم إلى ذلك؟',
          ),
          DialogueLine(
            'Frau Zouari',
            'Nüchtern. Damals empfand ich es als persönliche Schande, inzwischen als teures Lehrstück.',
            'بهدوء. شعرت آنذاك بأنه عار شخصي، أمّا الآن فأراه درساً غالياً.',
          ),
          DialogueLine(
            'Moderator Fabritius',
            'In Vorträgen wird das Scheitern neuerdings geradezu gefeiert. Teilen Sie diese Begeisterung?',
            'في المحاضرات صار الناس يحتفون بالفشل في الفترة الأخيرة. هل تشاركينهم هذا الحماس؟',
          ),
          DialogueLine(
            'Frau Zouari',
            'Überhaupt nicht. Elf Menschen haben meinetwegen ihre Stelle verloren, das ist kein Grund zum Feiern.',
            'أبداً. فقد أحد عشر شخصاً عملهم بسببي، وهذا ليس سبباً للاحتفال.',
          ),
          DialogueLine(
            'Moderator Fabritius',
            'Worin bestand rückblickend Ihr größter Fehler?',
            'ما أكبر خطأ لك إذا نظرت إلى الوراء؟',
          ),
          DialogueLine(
            'Frau Zouari',
            'Ich habe Warnungen als Schwarzmalerei abgetan. Meine Buchhalterin hatte es längst kommen sehen.',
            'اعتبرت التحذيرات تشاؤماً. وكانت محاسبتي قد توقّعت الأمر منذ زمن.',
          ),
          DialogueLine(
            'Moderator Fabritius',
            'Und dennoch gründen Sie erneut. Woher nehmen Sie die Zuversicht?',
            'ومع ذلك تؤسّسين من جديد. من أين لك هذا التفاؤل؟',
          ),
          DialogueLine(
            'Frau Zouari',
            'Weniger aus Zuversicht als aus Vorsicht. Diesmal sitzt die Buchhalterin mit im Vorstand.',
            'ليس تفاؤلاً بقدر ما هو حذر. هذه المرّة المحاسبة عضو في الإدارة.',
          ),
        ],
        phrases: [
          Phrase(
            'Fehler einzugestehen erfordert innere Größe.',
            'الاعتراف بالأخطاء يحتاج إلى نبل.',
          ),
          Phrase(
            'Banken begegnen gescheiterten Gründern mit Misstrauen.',
            'تتعامل البنوك مع المؤسّسين الفاشلين بحذر.',
          ),
          Phrase(
            'Nicht jede Niederlage birgt eine Lehre.',
            'ليس في كل هزيمة درس.',
          ),
          Phrase(
            'Nach außen hin wahrte er bis zuletzt den Schein.',
            'حافظ حتى النهاية على المظهر أمام الناس.',
          ),
          Phrase(
            'Eine Kultur des Vertuschens macht alles nur schlimmer.',
            'ثقافة إخفاء الأخطاء تجعل كل شيء أسوأ.',
          ),
          Phrase(
            'In der Luftfahrt werden Beinaheunfälle systematisch ausgewertet.',
            'في الطيران تُحلّل الحوادث التي كادت أن تقع بشكل منهجي.',
          ),
          Phrase(
            'Wer nie scheitert, hat vermutlich zu wenig gewagt.',
            'من لا يفشل أبداً لم يجرؤ على الأرجح بما يكفي.',
          ),
          Phrase(
            'Der Rückhalt meiner Schwester bewahrte mich vor dem Absturz.',
            'دعم أختي حماني من الانهيار.',
          ),
          Phrase(
            'Schadenfreude habe ich reichlich zu spüren bekommen.',
            'شعرت كثيراً بشماتة الناس.',
          ),
          Phrase(
            'Aus der Distanz erzählt sich eine Pleite leichter.',
            'يسهل الحديث عن الإفلاس بعد مرور وقت.',
          ),
        ],
        questions: [
          Phrase(
            'Wie wird in Ihrer Kultur mit Misserfolg umgegangen?',
            'كيف تتعامل ثقافتك مع الفشل؟',
          ),
          Phrase(
            'Welcher Rückschlag hat Sie im Nachhinein weitergebracht?',
            'أي انتكاسة أفادتك فيما بعد؟',
          ),
          Phrase(
            'Neigen Sie dazu, Fehler zu verbergen oder offen anzusprechen?',
            'هل تميل إلى إخفاء الأخطاء أم إلى الكلام عنها بصراحة؟',
          ),
          Phrase(
            'Was unterscheidet Mut von Leichtsinn?',
            'ما الفرق بين الشجاعة والتهوّر؟',
          ),
          Phrase(
            'Sollten Kinder in der Schule das Scheitern lernen?',
            'هل ينبغي أن يتعلّم الأطفال الفشل في المدرسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-whistleblower',
    titleGerman: 'Schweigen oder melden?',
    title: 'السكوت أم الإبلاغ؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Ansgar',
            'Die Abgaswerte sind manipuliert. Ich habe die Originaltabellen mit eigenen Augen gesehen.',
            'قيم الانبعاثات مزوّرة. رأيت الجداول الأصلية بعينيّ.',
          ),
          DialogueLine(
            'Houda',
            'Bist du dir absolut sicher, dass kein Versehen vorliegt?',
            'هل أنت متأكّد تماماً أنه ليس خطأً غير مقصود؟',
          ),
          DialogueLine(
            'Ansgar',
            'Ich habe es dreimal geprüft. Mein Vorgesetzter riet mir, ein paar Tage Urlaub zu nehmen.',
            'راجعته ثلاث مرّات. ونصحني رئيسي بأن آخذ بضعة أيام عطلة.',
          ),
          DialogueLine(
            'Houda',
            'Das spricht Bände. Sicher zuerst deine Notizen, und zwar mit Datum.',
            'هذا يقول الكثير. احفظ أوّلاً ملاحظاتك مع التاريخ.',
          ),
          DialogueLine(
            'Ansgar',
            'Und dann? Wer auspackt, gilt schnell als Nestbeschmutzer.',
            'ثم ماذا؟ من يتكلّم يُعتبر بسرعة خائناً لمؤسّسته.',
          ),
          DialogueLine(
            'Houda',
            'Seit der neuen Rechtslage dürfen sie dir deswegen nicht kündigen. Es gibt eine unabhängige Meldestelle.',
            'منذ القانون الجديد لا يحقّ لهم أن يفصلوك بسبب ذلك. وتوجد جهة إبلاغ مستقلّة.',
          ),
          DialogueLine(
            'Ansgar',
            'Auf dem Papier bin ich geschützt. In der Teeküche nicht.',
            'أنا محميّ على الورق. لكن ليس في مطبخ المكتب.',
          ),
          DialogueLine(
            'Houda',
            'Das wird hart. Aber könntest du in zehn Jahren damit leben, geschwiegen zu haben?',
            'سيكون الأمر صعباً. لكن هل تستطيع بعد عشر سنوات أن تتعايش مع سكوتك؟',
          ),
        ],
        phrases: [
          Phrase(
            'Loyalität endet dort, wo andere zu Schaden kommen.',
            'ينتهي الولاء حيث يتضرّر الآخرون.',
          ),
          Phrase(
            'Anonyme Hinweise werden seltener ernst genommen.',
            'البلاغات المجهولة تُؤخذ بجدّية أقلّ.',
          ),
          Phrase(
            'Sie verlor ihre Stelle und gewann vor Gericht.',
            'فقدت وظيفتها وربحت في المحكمة.',
          ),
          Phrase(
            'Mitwisser machen sich unter Umständen ebenfalls strafbar.',
            'من يعلم ويسكت قد يُعاقَب هو أيضاً.',
          ),
          Phrase(
            'Interne Klärung sollte stets der erste Schritt sein.',
            'ينبغي أن يكون الحلّ الداخلي دائماً الخطوة الأولى.',
          ),
          Phrase(
            'Die Dokumente wurden einer Redaktion zugespielt.',
            'وصلت الوثائق سرّاً إلى هيئة تحرير.',
          ),
          Phrase(
            'Er wurde systematisch kaltgestellt.',
            'أُبعد وعُزل بشكل منهجي.',
          ),
          Phrase(
            'Ohne solche Leute käme manches nie ans Licht.',
            'من دون هؤلاء الناس لما ظهرت أمور كثيرة أبداً.',
          ),
          Phrase(
            'Verleumdung und Aufklärung liegen bisweilen dicht beieinander.',
            'بين التشهير وكشف الحقيقة أحياناً مسافة قصيرة.',
          ),
          Phrase('Mut braucht Verbündete.', 'الشجاعة تحتاج إلى حلفاء.'),
        ],
        questions: [
          Phrase(
            'Was würden Sie an seiner Stelle tun?',
            'ماذا تفعل لو كنت مكانه؟',
          ),
          Phrase(
            'Ab wann ist es Ihre Pflicht, Unrecht zu melden?',
            'متى يصبح الإبلاغ عن الظلم واجباً عليك؟',
          ),
          Phrase(
            'Wie wird mit Menschen umgegangen, die Missstände aufdecken?',
            'كيف يُعامَل من يكشفون التجاوزات؟',
          ),
          Phrase(
            'Darf man Geheimnisse brechen, um Schlimmeres zu verhindern?',
            'هل يجوز كشف الأسرار لمنع ما هو أسوأ؟',
          ),
          Phrase(
            'Wem gegenüber sind Sie am ehesten loyal?',
            'لمن يكون ولاؤك قبل غيره؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-wealth-gap',
    titleGerman: 'Arm und Reich',
    title: 'الأغنياء والفقراء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Baron von Aue',
            'Mein Vermögen wurde bereits mehrfach versteuert. Wieso soll ich noch einmal zahlen?',
            'فُرضت الضرائب على ثروتي عدّة مرّات. فلماذا أدفع مرّة أخرى؟',
          ),
          DialogueLine(
            'Hayet',
            'Weil die Kluft inzwischen Ausmaße annimmt, die den Zusammenhalt gefährden.',
            'لأن الفجوة بلغت حدّاً يهدّد تماسك المجتمع.',
          ),
          DialogueLine(
            'Baron von Aue',
            'Ich schaffe Arbeitsplätze und unterhalte ein denkmalgeschütztes Gut. Zählt das nichts?',
            'أوفّر فرص عمل وأعتني بضيعة تاريخية. أليس لذلك قيمة؟',
          ),
          DialogueLine(
            'Hayet',
            'Durchaus. Dennoch entscheiden Sie allein, wem Ihr Geld zugutekommt. Das ist Macht ohne Wählerauftrag.',
            'له قيمة. ومع ذلك تقرّر وحدك من يستفيد من مالك. هذه سلطة بلا تفويض من الناخبين.',
          ),
          DialogueLine(
            'Baron von Aue',
            'Würde man mich stärker belasten, verlegte ich meinen Wohnsitz schlicht ins Ausland.',
            'لو أُثقل عليّ أكثر لنقلت إقامتي ببساطة إلى الخارج.',
          ),
          DialogueLine(
            'Hayet',
            'Damit drohen viele, die wenigsten tun es. Außerdem ließe sich das international regeln.',
            'يهدّد بذلك كثيرون، ولا يفعله إلا القليل. كما يمكن تنظيم الأمر دولياً.',
          ),
          DialogueLine(
            'Baron von Aue',
            'Und wenn das Geld in einer aufgeblähten Verwaltung versickert?',
            'وإذا ضاع المال في إدارة متضخّمة؟',
          ),
          DialogueLine(
            'Hayet',
            'Dann streiten wir über die Verwendung. Das ist allemal besser, als gar nicht zu teilen.',
            'عندها نتجادل في كيفية استعماله. وهذا أفضل على كل حال من ألا نتقاسم أبداً.',
          ),
        ],
        phrases: [
          Phrase(
            'Kinderarmut in einem wohlhabenden Land ist ein Skandal.',
            'فقر الأطفال في بلد غنيّ فضيحة.',
          ),
          Phrase('Almosen ersetzen keine Rechte.', 'الصدقات لا تعوّض الحقوق.'),
          Phrase(
            'Die Schere öffnet sich seit Jahrzehnten.',
            'تتّسع الفجوة منذ عقود.',
          ),
          Phrase(
            'Neid ist ein schlechter Ratgeber in dieser Debatte.',
            'الحسد مستشار سيّئ في هذا النقاش.',
          ),
          Phrase(
            'Mittlere Einkommen tragen die Hauptlast.',
            'يتحمّل أصحاب الدخل المتوسّط العبء الأكبر.',
          ),
          Phrase(
            'Steuerschlupflöcher gehören geschlossen.',
            'يجب سدّ ثغرات التهرّب الضريبي.',
          ),
          Phrase(
            'Wohltätigkeit darf kein Ersatz für Politik sein.',
            'يجب ألا تكون الأعمال الخيرية بديلاً عن السياسة.',
          ),
          Phrase(
            'Man sieht Armut selten, denn sie versteckt sich.',
            'نادراً ما نرى الفقر لأنه يختبئ.',
          ),
          Phrase(
            'Freibeträge schützen das Häuschen der Großeltern.',
            'تحمي الإعفاءات بيت الأجداد الصغير.',
          ),
          Phrase(
            'Leistung und Reichtum klaffen auseinander.',
            'لا علاقة تُذكر بين الجهد والثروة.',
          ),
        ],
        questions: [
          Phrase(
            'Ab wann gilt jemand in Ihren Augen als reich?',
            'متى يُعتبر الإنسان غنياً في نظرك؟',
          ),
          Phrase(
            'Welche Unterschiede hält eine Gesellschaft aus?',
            'أي فوارق يتحمّلها المجتمع؟',
          ),
          Phrase(
            'Sollte ererbter Besitz anders behandelt werden als erarbeiteter?',
            'هل ينبغي أن يُعامَل المال الموروث معاملة مختلفة عن المكتسب بالعمل؟',
          ),
          Phrase(
            'Wo begegnet Ihnen soziale Ungleichheit im Alltag?',
            'أين تصادف التفاوت الاجتماعي في حياتك اليومية؟',
          ),
          Phrase(
            'Macht Geld ab einer gewissen Summe noch glücklicher?',
            'هل يزيد المال السعادة بعد مبلغ معيّن؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-growth-limits',
    titleGerman: 'Immer mehr, immer weiter?',
    title: 'أكثر دائماً وأبعد دائماً؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Dr. Ruppert',
            'Ohne Wachstum brechen Renten, Krankenkassen und Löhne zusammen. So einfach ist das.',
            'بلا نموّ تنهار المعاشات وصناديق المرض والأجور. الأمر بهذه البساطة.',
          ),
          DialogueLine(
            'Chiheb',
            'So einfach ist es eben nicht. Auf einem begrenzten Planeten kann nichts unbegrenzt wachsen.',
            'الأمر ليس بهذه البساطة. لا شيء ينمو بلا حدود على كوكب محدود.',
          ),
          DialogueLine(
            'Dr. Ruppert',
            'Wachstum heißt nicht zwingend mehr Material. Wir können auch bei Dienstleistungen und Wissen zulegen.',
            'النموّ لا يعني حتماً مواد أكثر. يمكننا أن ننمو في الخدمات والمعرفة أيضاً.',
          ),
          DialogueLine(
            'Chiheb',
            'Theoretisch. Bisher hat jeder Effizienzgewinn dazu geführt, dass insgesamt mehr verbraucht wurde.',
            'نظرياً. لكن كل تحسّن في الكفاءة أدّى حتى الآن إلى استهلاك أكبر في المجموع.',
          ),
          DialogueLine(
            'Dr. Ruppert',
            'Und den ärmeren Ländern wollen Sie erklären, dass die Party vorbei ist?',
            'وتريد أن تشرح للبلدان الأفقر أن الحفلة انتهت؟',
          ),
          DialogueLine(
            'Chiheb',
            'Im Gegenteil: Die sollen aufholen dürfen, weil wir uns einschränken.',
            'بالعكس: يحقّ لها أن تلحق بنا لأننا نحن نقتصد.',
          ),
          DialogueLine(
            'Dr. Ruppert',
            'Ein ehrenwerter Ansatz. Nur gewinnt man damit keine Wahl.',
            'فكرة نبيلة. لكنها لا تكسب الانتخابات.',
          ),
          DialogueLine(
            'Chiheb',
            'Vermutlich nicht. Aber die Physik lässt nun einmal nicht über sich abstimmen.',
            'على الأرجح لا. لكن قوانين الفيزياء لا تخضع للتصويت.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Bruttoinlandsprodukt misst auch die Kosten von Unfällen als Gewinn.',
            'يحسب الناتج المحلي الإجمالي حتى تكاليف الحوادث ربحاً.',
          ),
          Phrase(
            'Reparierbare Geräte wären ein Anfang.',
            'تكون الأجهزة القابلة للإصلاح بداية.',
          ),
          Phrase(
            'Verzicht klingt nach Strafe, Genügsamkeit nach Freiheit.',
            'الحرمان يبدو عقاباً، والقناعة تبدو حرية.',
          ),
          Phrase(
            'Der technische Fortschritt wird es nicht allein richten.',
            'التقدّم التقني لن يحلّ الأمر وحده.',
          ),
          Phrase(
            'Firmen stehen unter dem Druck, Quartal für Quartal zuzulegen.',
            'الشركات تحت ضغط أن تزيد أرباحها فصلاً بعد فصل.',
          ),
          Phrase(
            'Lebensqualität lässt sich nur unzureichend beziffern.',
            'لا يمكن قياس جودة الحياة بالأرقام إلا بشكل ناقص.',
          ),
          Phrase(
            'Billige Rohstoffe sind mit Unrecht erkauft.',
            'المواد الخام الرخيصة ثمنها الظلم.',
          ),
          Phrase(
            'Eine schrumpfende Wirtschaft trifft zuerst die Schwächsten.',
            'الاقتصاد المنكمش يصيب الأضعف أوّلاً.',
          ),
          Phrase(
            'Der ökologische Fußabdruck unserer Stadt ist dreimal so groß wie zulässig.',
            'البصمة البيئية لمدينتنا أكبر بثلاث مرّات من المسموح.',
          ),
          Phrase(
            'Kurzfristige Interessen verstellen den Blick auf das Ganze.',
            'المصالح القصيرة المدى تحجب النظر إلى الصورة الكاملة.',
          ),
        ],
        questions: [
          Phrase(
            'Worauf könnten Sie ohne Verlust an Lebensqualität verzichten?',
            'عن ماذا تستغني من دون أن تخسر من جودة حياتك؟',
          ),
          Phrase(
            'Wer sollte beim Klimaschutz vorangehen?',
            'من ينبغي أن يكون في المقدّمة في حماية المناخ؟',
          ),
          Phrase(
            'Lässt sich Wohlstand anders messen als in Geld?',
            'هل يمكن قياس الرفاه بغير المال؟',
          ),
          Phrase(
            'Wie hat sich der Konsum in Ihrem Umfeld gewandelt?',
            'كيف تغيّر الاستهلاك في محيطك؟',
          ),
          Phrase(
            'Welche Verantwortung haben wir gegenüber späteren Generationen?',
            'أي مسؤولية علينا تجاه الأجيال القادمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-office-politics',
    titleGerman: 'Hinter den Kulissen',
    title: 'خلف الكواليس',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Isolde',
            'Acht Jahre halte ich hier den Laden am Laufen, und befördert wird die Neue.',
            'منذ ثماني سنوات أجعل كل شيء يسير هنا، والتي تُرقّى هي الجديدة.',
          ),
          DialogueLine(
            'Moncef',
            'Deine Enttäuschung kann ich nachvollziehen. Wusste die Leitung denn, dass du die Stelle wolltest?',
            'أتفهّم خيبتك. لكن هل كانت الإدارة تعرف أنك تريدين المنصب؟',
          ),
          DialogueLine(
            'Isolde',
            'Das versteht sich doch von selbst! Gute Arbeit spricht für sich.',
            'هذا أمر بديهي! العمل الجيد يتكلّم عن نفسه.',
          ),
          DialogueLine(
            'Moncef',
            'Leider nein. Wer nichts sagt, gilt als zufrieden. Das habe ich selbst schmerzhaft gelernt.',
            'للأسف لا. من لا يقول شيئاً يُعتبر راضياً. تعلّمت ذلك أنا نفسي بألم.',
          ),
          DialogueLine(
            'Isolde',
            'Soll ich mich etwa aufplustern wie die anderen?',
            'هل عليّ أن أتباهى مثل الآخرين؟',
          ),
          DialogueLine(
            'Moncef',
            'Sichtbar machen ist nicht prahlen. Bitte um ein Gespräch und frage, was dir für den nächsten Schritt fehlt.',
            'إظهار العمل ليس تباهياً. اطلبي لقاءً واسألي عمّا ينقصك للخطوة القادمة.',
          ),
          DialogueLine(
            'Isolde',
            'Und die Neue? Der muss ich morgen gratulieren.',
            'والجديدة؟ عليّ أن أهنّئها غداً.',
          ),
          DialogueLine(
            'Moncef',
            'Tu es aufrichtig. Verbündete wirst du dort oben brauchen, Gegnerinnen hast du genug.',
            'افعلي ذلك بصدق. ستحتاجين إلى حلفاء في الأعلى، ولديك من الخصوم ما يكفي.',
          ),
        ],
        phrases: [
          Phrase(
            'Entscheidungen fallen häufig vor der eigentlichen Sitzung.',
            'كثيراً ما تُتّخذ القرارات قبل الاجتماع نفسه.',
          ),
          Phrase(
            'Er schmückt sich gern mit fremden Federn.',
            'يحبّ أن ينسب إلى نفسه عمل غيره.',
          ),
          Phrase(
            'Informelle Netzwerke wiegen mitunter schwerer als Titel.',
            'تكون الشبكات غير الرسمية أحياناً أثقل وزناً من الألقاب.',
          ),
          Phrase(
            'Halte dich aus Lagerkämpfen möglichst heraus.',
            'ابتعد قدر الإمكان عن صراعات المجموعات.',
          ),
          Phrase(
            'Klatsch erfüllt durchaus eine soziale Funktion.',
            'للنميمة وظيفة اجتماعية فعلاً.',
          ),
          Phrase(
            'Zwischen den Zeilen klang deutliche Kritik an.',
            'كان بين السطور نقد واضح.',
          ),
          Phrase(
            'Sie versteht es, Stimmungen im Raum zu lesen.',
            'تعرف كيف تقرأ أجواء الحاضرين.',
          ),
          Phrase(
            'Ein offenes Wort zur rechten Zeit erspart Intrigen.',
            'كلمة صريحة في وقتها توفّر علينا الدسائس.',
          ),
          Phrase(
            'Kränkungen wirken länger nach als Niederlagen.',
            'الإهانات يبقى أثرها أطول من الهزائم.',
          ),
          Phrase(
            'Macht zeigt sich darin, wer unterbrechen darf.',
            'تظهر السلطة في من يحقّ له أن يقاطع.',
          ),
        ],
        questions: [
          Phrase(
            'Wie gehen Sie mit Kollegen um, die sich ständig in den Vordergrund drängen?',
            'كيف تتعامل مع زملاء يريدون الظهور دائماً؟',
          ),
          Phrase(
            'Fällt es Ihnen schwer, eigene Erfolge zu erwähnen?',
            'هل يصعب عليك أن تذكر نجاحاتك؟',
          ),
          Phrase(
            'Was zeichnet eine faire Beförderung aus?',
            'ما الذي يجعل الترقية عادلة؟',
          ),
          Phrase(
            'Wann haben Sie zuletzt eine Enttäuschung im Beruf verarbeitet?',
            'متى تجاوزت آخر مرّة خيبة في العمل؟',
          ),
          Phrase(
            'Lassen sich Freundschaft und Konkurrenz vereinbaren?',
            'هل يمكن الجمع بين الصداقة والمنافسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-care-economy',
    titleGerman: 'Die unsichtbare Arbeit',
    title: 'العمل الذي لا يُرى',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Hartmut',
            'Ich spüle, ich staubsauge, ich bringe den Müll raus. Was fehlt denn noch?',
            'أغسل الصحون وأكنس وأخرج القمامة. ماذا ينقص بعد؟',
          ),
          DialogueLine(
            'Souad',
            'Das Mitdenken fehlt. Wer weiß, wann Lina geimpft wird und dass deine Mutter Dienstag Geburtstag hat?',
            'ينقص التفكير في الأمور. من يعرف متى تُلقَّح لينا وأن عيد ميلاد أمّك يوم الثلاثاء؟',
          ),
          DialogueLine(
            'Hartmut',
            'Du müsstest es mir doch bloß sagen, dann erledige ich es.',
            'يكفي أن تقولي لي، وأنا أنجزه.',
          ),
          DialogueLine(
            'Souad',
            'Genau darin liegt das Problem: Ich bin die Projektleiterin, und du wartest auf Aufträge.',
            'هنا تكمن المشكلة بالضبط: أنا مديرة المشروع وأنت تنتظر التعليمات.',
          ),
          DialogueLine(
            'Hartmut',
            'Autsch. So hatte ich es nie betrachtet.',
            'آه. لم أنظر إلى الأمر هكذا قطّ.',
          ),
          DialogueLine(
            'Souad',
            'Ich habe eine Woche lang alles notiert. Schau dir die Liste in Ruhe an, sie umfasst drei Seiten.',
            'سجّلت كل شيء مدّة أسبوع. انظر إلى القائمة بهدوء، إنها ثلاث صفحات.',
          ),
          DialogueLine(
            'Hartmut',
            'Schuhgrößen, Elternabende, Ersatzteile für den Kühlschrank. Das übernehme ich ab sofort komplett, einschließlich Mitdenken.',
            'مقاسات الأحذية واجتماعات الأولياء وقطع الثلاجة. أتكفّل بهذا كلّه من الآن، مع التفكير فيه.',
          ),
          DialogueLine(
            'Souad',
            'Abgemacht. Und wenn etwas schiefgeht, beiße ich mir auf die Zunge.',
            'اتّفقنا. وإذا حدث خطأ فسأمسك لساني.',
          ),
        ],
        phrases: [
          Phrase(
            'Unbezahlte Sorgearbeit taucht in keiner Statistik auf.',
            'لا يظهر عمل الرعاية المجاني في أي إحصاء.',
          ),
          Phrase(
            'Teilzeit rächt sich spätestens bei der Rente.',
            'العمل الجزئي يظهر أثره السيّئ في المعاش على أبعد تقدير.',
          ),
          Phrase(
            'Väter in Elternzeit ernten Lob, Mütter bloß Schulterzucken.',
            'الآباء في إجازة الوالدية يُمدحون، أمّا الأمّهات فلا يهتمّ بهنّ أحد.',
          ),
          Phrase(
            'Rollenbilder schleichen sich unbemerkt ein.',
            'تتسلّل الأدوار التقليدية من دون أن ننتبه.',
          ),
          Phrase(
            'Zu Hause krank zu sein kann sie sich nicht erlauben.',
            'لا تستطيع أن تسمح لنفسها بأن تمرض في البيت.',
          ),
          Phrase(
            'Ein gemeinsamer Kalender entlastet alle Beteiligten.',
            'تقويم مشترك يخفّف عن الجميع.',
          ),
          Phrase(
            'Das bisschen Haushalt macht sich eben nicht von allein.',
            'أعمال البيت البسيطة هذه لا تُنجز وحدها.',
          ),
          Phrase(
            'Perfekte Mütter gibt es ausschließlich in der Werbung.',
            'الأمّهات المثاليات لا يوجدن إلا في الإعلانات.',
          ),
          Phrase(
            'Fürsorge verdient denselben Respekt wie Führung.',
            'الرعاية تستحقّ الاحترام نفسه الذي تستحقّه القيادة.',
          ),
          Phrase(
            'Auch Männer leiden unter starren Erwartungen.',
            'يعاني الرجال أيضاً من التوقّعات الجامدة.',
          ),
        ],
        questions: [
          Phrase(
            'Wer behält in Ihrem Haushalt den Überblick?',
            'من يتابع كل شيء في بيتك؟',
          ),
          Phrase(
            'Welche Aufgaben bleiben meistens unbemerkt?',
            'أي مهامّ لا يلاحظها أحد غالباً؟',
          ),
          Phrase(
            'Sollte häusliche Pflege vom Staat vergütet werden?',
            'هل ينبغي أن تدفع الدولة أجراً عن الرعاية المنزلية؟',
          ),
          Phrase(
            'Wie war die Arbeit bei Ihren Eltern verteilt?',
            'كيف كان العمل مقسوماً بين والديك؟',
          ),
          Phrase(
            'Was müsste sich ändern, damit Familie und Karriere vereinbar werden?',
            'ماذا يجب أن يتغيّر حتى يمكن الجمع بين العائلة والمهنة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-retirement-age',
    titleGerman: 'Arbeiten bis siebzig?',
    title: 'العمل حتى السبعين؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Staatssekretär Quast',
            'Die Lebenserwartung steigt, folglich müssen wir auch länger arbeiten.',
            'يرتفع متوسّط العمر، إذن علينا أن نعمل مدّة أطول.',
          ),
          DialogueLine(
            'Frau Boussetta',
            'Bei Ihnen am Schreibtisch vielleicht. Ich hebe seit dreißig Jahren Patienten, mein Rücken ist sechzig Jahre alt und fühlt sich wie neunzig an.',
            'عندكم على المكتب ربّما. أنا أرفع المرضى منذ ثلاثين سنة، وظهري عمره ستّون ويشعر كأنه في التسعين.',
          ),
          DialogueLine(
            'Staatssekretär Quast',
            'Für besonders belastende Berufe wären Ausnahmen vorstellbar.',
            'يمكن التفكير في استثناءات للمهن المرهقة جداً.',
          ),
          DialogueLine(
            'Frau Boussetta',
            'Wer legt fest, was belastend ist? Darüber streiten Sie dann weitere zehn Jahre.',
            'ومن يحدّد ما هو مرهق؟ ستتجادلون في ذلك عشر سنوات أخرى.',
          ),
          DialogueLine(
            'Staatssekretär Quast',
            'Fakt ist: Auf einen Rentner kommen bald nur noch anderthalb Beitragszahler.',
            'الواقع أن كل متقاعد لن يقابله قريباً إلا دافع اشتراك ونصف.',
          ),
          DialogueLine(
            'Frau Boussetta',
            'Dann nehmen Sie auch Beamte und Abgeordnete in die Pflicht. Das würde die Akzeptanz schlagartig erhöhen.',
            'إذن ألزموا الموظّفين الحكوميين والنوّاب أيضاً. هذا سيزيد قبول الناس فوراً.',
          ),
          DialogueLine(
            'Staatssekretär Quast',
            'Darüber wird in meiner Partei tatsächlich gestritten, und ich persönlich neige Ihrer Auffassung zu.',
            'في حزبي نقاش حادّ في ذلك فعلاً، وأنا شخصياً أميل إلى رأيك.',
          ),
          DialogueLine(
            'Frau Boussetta',
            'Sagen Sie das bitte laut und nicht nur unter vier Augen.',
            'قل ذلك بصوت عالٍ من فضلك، لا بيننا فقط.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein gleitender Übergang käme vielen gelegen.',
            'يناسب كثيرين انتقال تدريجي إلى التقاعد.',
          ),
          Phrase(
            'Erfahrung lässt sich nicht in Kursen vermitteln.',
            'الخبرة لا تُعلَّم في دورات.',
          ),
          Phrase(
            'Ab fünfundfünfzig wird man kaum noch eingestellt.',
            'بعد الخامسة والخمسين لا يكاد أحد يوظّفك.',
          ),
          Phrase(
            'Mein Vater starb vier Monate nach seinem letzten Arbeitstag.',
            'توفّي أبي بعد أربعة أشهر من آخر يوم عمل له.',
          ),
          Phrase(
            'Private Vorsorge können sich Geringverdiener kaum leisten.',
            'لا يكاد ذوو الدخل الضعيف يقدرون على الادّخار الخاص.',
          ),
          Phrase(
            'Die Jüngeren zahlen ein und zweifeln an der Auszahlung.',
            'يدفع الأصغر سنّاً ويشكّون في أن يحصلوا على شيء.',
          ),
          Phrase(
            'Altersarmut trifft überdurchschnittlich viele Frauen.',
            'يصيب فقر الشيخوخة النساء أكثر من المتوسّط.',
          ),
          Phrase(
            'Manch einer blüht im Ruhestand erst richtig auf.',
            'بعض الناس لا يزدهرون حقاً إلا بعد التقاعد.',
          ),
          Phrase(
            'Der Generationenvertrag steht auf wackligen Füßen.',
            'العقد بين الأجيال يقف على أرض غير ثابتة.',
          ),
          Phrase(
            'Automatisierung könnte die Beitragslücke schließen.',
            'يمكن للأتمتة أن تسدّ نقص الاشتراكات.',
          ),
        ],
        questions: [
          Phrase(
            'Wie stellen Sie sich Ihren letzten Arbeitstag vor?',
            'كيف تتخيّل آخر يوم عمل لك؟',
          ),
          Phrase(
            'Welche Berufe kann man im hohen Alter noch ausüben?',
            'أي مهن يمكن ممارستها في سنّ متقدّمة؟',
          ),
          Phrase(
            'Wie ist die Altersversorgung in Ihrem Herkunftsland geregelt?',
            'كيف يُنظَّم ضمان الشيخوخة في بلدك الأصلي؟',
          ),
          Phrase(
            'Was können Betriebe tun, um ältere Beschäftigte zu halten?',
            'ماذا تستطيع الشركات أن تفعل لتحافظ على العاملين الأكبر سنّاً؟',
          ),
          Phrase(
            'Ist es gerecht, dass die Jungen für die Alten bezahlen?',
            'هل من العدل أن يدفع الشباب من أجل الكبار؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-headhunter',
    titleGerman: 'Ein verlockendes Angebot',
    title: 'عرض مغرٍ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Frau Seydlitz',
            'Ihr Profil hat meinen Auftraggeber außerordentlich beeindruckt, Herr Mahjoub.',
            'أثار ملفّك إعجاب موكّلي كثيراً يا سيد محجوب.',
          ),
          DialogueLine(
            'Herr Mahjoub',
            'Das schmeichelt mir. Dürfte ich erfahren, um welches Unternehmen es sich handelt?',
            'يسرّني هذا المديح. هل لي أن أعرف أي شركة هي؟',
          ),
          DialogueLine(
            'Frau Seydlitz',
            'Aus Gründen der Vertraulichkeit vorerst nur so viel: ein Mittelständler aus der Medizintechnik.',
            'لأسباب تتعلّق بالسرّية أقول الآن هذا فقط: شركة متوسّطة في التقنيات الطبية.',
          ),
          DialogueLine(
            'Herr Mahjoub',
            'Weshalb wird die Position denn neu besetzt?',
            'ولماذا يُشغَل المنصب من جديد؟',
          ),
          DialogueLine(
            'Frau Seydlitz',
            'Der bisherige Leiter hat das Haus im gegenseitigen Einvernehmen verlassen.',
            'غادر المدير السابق المؤسّسة باتّفاق الطرفين.',
          ),
          DialogueLine(
            'Herr Mahjoub',
            'Diese Formulierung lässt erfahrungsgemäß einiges offen. Gab es Differenzen über die Strategie?',
            'هذه العبارة تترك في العادة أشياء كثيرة غير واضحة. هل كان هناك خلاف في الاستراتيجية؟',
          ),
          DialogueLine(
            'Frau Seydlitz',
            'Sie hören genau hin, das gefällt mir. Ja, er wollte schneller wachsen als die Eigentümerfamilie.',
            'أنت تصغي بدقّة، وهذا يعجبني. نعم، أراد أن ينمو أسرع من العائلة المالكة.',
          ),
          DialogueLine(
            'Herr Mahjoub',
            'Dann würde ich gern zuerst mit der Familie sprechen, bevor wir über Zahlen reden.',
            'إذن أودّ أن أتحدّث إلى العائلة أوّلاً قبل أن نتكلّم عن الأرقام.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich bitte um strengste Diskretion gegenüber meinem jetzigen Arbeitgeber.',
            'أرجو السرّية التامّة تجاه ربّ عملي الحالي.',
          ),
          Phrase(
            'Das Gehalt wäre für mich nicht das ausschlaggebende Kriterium.',
            'لن يكون الراتب عندي المعيار الحاسم.',
          ),
          Phrase(
            'Meine Kündigungsfrist beträgt sechs Monate zum Quartalsende.',
            'مهلة الاستقالة عندي ستة أشهر حتى نهاية الفصل.',
          ),
          Phrase(
            'Referenzen reiche ich Ihnen gern nach.',
            'أرسل إليك المراجع لاحقاً بكل سرور.',
          ),
          Phrase(
            'Man umwarb sie mit einem Dienstwagen und Anteilen.',
            'أغروها بسيارة من الشركة وبأسهم.',
          ),
          Phrase(
            'Ein Gegenangebot verschiebt das Problem meist nur.',
            'العرض المضادّ يؤجّل المشكلة غالباً لا أكثر.',
          ),
          Phrase(
            'Bitte schildern Sie mir einen typischen Arbeitstag.',
            'صف لي من فضلك يوم عمل عادياً.',
          ),
          Phrase(
            'Das Bauchgefühl trügt seltener, als man annimmt.',
            'الحدس يخطئ أقلّ مما نظنّ.',
          ),
          Phrase(
            'Die Probezeit gilt schließlich für beide Seiten.',
            'فترة التجربة تصحّ على الطرفين في النهاية.',
          ),
          Phrase(
            'Ich erbitte mir eine Bedenkzeit bis Monatsmitte.',
            'أطلب مهلة للتفكير حتى منتصف الشهر.',
          ),
        ],
        questions: [
          Phrase(
            'Was müsste man Ihnen bieten, damit Sie Ihre Stelle aufgeben?',
            'ماذا يجب أن يُعرض عليك حتى تترك وظيفتك؟',
          ),
          Phrase(
            'Welche Fragen stellen Sie einem künftigen Arbeitgeber?',
            'أي أسئلة تطرحها على ربّ عمل محتمل؟',
          ),
          Phrase(
            'Wie wichtig ist Ihnen Beständigkeit im Berufsleben?',
            'ما أهمّية الاستقرار عندك في الحياة المهنية؟',
          ),
          Phrase(
            'Woran erkennt man, dass ein Angebot einen Haken hat?',
            'كيف نعرف أن في العرض مشكلة خفيّة؟',
          ),
          Phrase(
            'Gilt häufiges Wechseln in Ihrem Berufsfeld als Makel?',
            'هل يُعتبر تغيير العمل كثيراً عيباً في مجالك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-family-firm',
    titleGerman: 'Wer übernimmt den Betrieb?',
    title: 'من يتولّى الشركة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Vater Eberhard',
            'In zwei Jahren höre ich auf. Dass du den Betrieb weiterführst, steht ja wohl außer Frage.',
            'بعد سنتين أتوقّف. ومن البديهي طبعاً أنك ستواصلين إدارة الشركة.',
          ),
          DialogueLine(
            'Tochter Ilhem',
            'Für dich vielleicht. Mich hat bisher niemand gefragt, Papa.',
            'عندك ربّما. أمّا أنا فلم يسألني أحد حتى الآن يا أبي.',
          ),
          DialogueLine(
            'Vater Eberhard',
            'Dein Großvater hat ihn mit bloßen Händen aufgebaut. Willst du das wegwerfen?',
            'بناها جدّك بيديه. هل تريدين أن ترمي كل هذا؟',
          ),
          DialogueLine(
            'Tochter Ilhem',
            'Ich will nichts wegwerfen, ich will nur nicht aus Pflichtgefühl unglücklich werden.',
            'لا أريد أن أرمي شيئاً، بل لا أريد أن أتعس بسبب الشعور بالواجب.',
          ),
          DialogueLine(
            'Vater Eberhard',
            'Und was wird aus den dreiundzwanzig Leuten in der Werkstatt?',
            'وماذا يحدث لثلاثة وعشرين شخصاً في الورشة؟',
          ),
          DialogueLine(
            'Tochter Ilhem',
            'Genau deshalb schlage ich Miriam vor. Sie kennt jeden Handgriff und genießt das Vertrauen aller.',
            'لهذا السبب بالذات أقترح مريم. هي تعرف كل تفاصيل العمل ويثق بها الجميع.',
          ),
          DialogueLine(
            'Vater Eberhard',
            'Eine Fremde an der Spitze? Daran müsste ich mich erst gewöhnen.',
            'غريبة على رأس الشركة؟ عليّ أن أتعوّد على ذلك أوّلاً.',
          ),
          DialogueLine(
            'Tochter Ilhem',
            'Sie arbeitet seit neunzehn Jahren für dich. Fremd ist sie nur dem Nachnamen nach.',
            'تعمل عندك منذ تسع عشرة سنة. هي غريبة باسم العائلة فقط.',
          ),
        ],
        phrases: [
          Phrase(
            'Viele Betriebe schließen, weil sich kein Nachfolger findet.',
            'تغلق شركات كثيرة لأنها لا تجد من يخلف صاحبها.',
          ),
          Phrase(
            'Loslassen fällt den Gründern am schwersten.',
            'التخلّي أصعب شيء على المؤسّسين.',
          ),
          Phrase(
            'Geschwister geraten darüber nicht selten in Streit.',
            'كثيراً ما يختلف الإخوة بسبب ذلك.',
          ),
          Phrase(
            'Tradition ist kein Geschäftsmodell.',
            'التقاليد ليست خطّة تجارية.',
          ),
          Phrase(
            'Sie modernisierte die Fertigung gegen erbitterten Widerstand.',
            'طوّرت الإنتاج رغم مقاومة شديدة.',
          ),
          Phrase(
            'Der Notar riet zu einer schrittweisen Übergabe.',
            'نصح كاتب العدل بتسليم تدريجي.',
          ),
          Phrase(
            'Man wächst in solch eine Verantwortung hinein.',
            'يتعوّد الإنسان على هذه المسؤولية مع الوقت.',
          ),
          Phrase(
            'Am Esstisch wurde ständig über Aufträge geredet.',
            'كان الحديث على المائدة دائماً عن الطلبيات.',
          ),
          Phrase(
            'Die Belegschaft könnte den Betrieb gemeinschaftlich erwerben.',
            'يستطيع العمّال أن يشتروا الشركة معاً.',
          ),
          Phrase(
            'Eigene Wege zu gehen heißt nicht, die Herkunft zu verleugnen.',
            'أن تسلك طريقك لا يعني أن تنكر أصلك.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Erwartungen hatte Ihre Familie an Ihren Berufsweg?',
            'ماذا كانت عائلتك تنتظر من مسارك المهني؟',
          ),
          Phrase(
            'Darf man Eltern enttäuschen, um sich selbst treu zu bleiben?',
            'هل يجوز أن نخيّب أمل الوالدين كي نبقى أوفياء لأنفسنا؟',
          ),
          Phrase(
            'Welche Vorzüge haben Familienbetriebe gegenüber Konzernen?',
            'أي مزايا للشركات العائلية مقارنة بالشركات الكبرى؟',
          ),
          Phrase(
            'Was würden Sie gern von Ihren Vorfahren fortführen?',
            'ماذا تودّ أن تواصل من عمل أجدادك؟',
          ),
          Phrase(
            'Wie gelingt ein Generationswechsel ohne Verletzungen?',
            'كيف ينجح تسليم المسؤولية بين الأجيال من دون جراح؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-gene-editing',
    titleGerman: 'Eingriff ins Erbgut',
    title: 'التدخّل في المورّثات',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Prof. Weidlich',
            'Mit diesem Verfahren könnten wir eine tödliche Erbkrankheit endgültig besiegen.',
            'بهذه الطريقة يمكننا أن نقضي نهائياً على مرض وراثي قاتل.',
          ),
          DialogueLine(
            'Frau Tlili',
            'Daran habe ich keinen Zweifel. Mich beschäftigt, was geschieht, wenn das Verfahren erst einmal in der Welt ist.',
            'لا شكّ عندي في ذلك. ما يشغلني هو ما يحدث بعد أن تصبح الطريقة متاحة.',
          ),
          DialogueLine(
            'Prof. Weidlich',
            'Sie denken an Eltern, die sich Kinder nach Katalog wünschen?',
            'تفكّرين في أولياء يريدون أطفالاً من كتالوج؟',
          ),
          DialogueLine(
            'Frau Tlili',
            'Unter anderem. Heute eine Krankheit, morgen die Körpergröße. Wo zögen Sie persönlich die Grenze?',
            'من بين أمور أخرى. اليوم مرض وغداً طول القامة. أين تضع أنت شخصياً الحدّ؟',
          ),
          DialogueLine(
            'Prof. Weidlich',
            'Dort, wo kein Leiden mehr gelindert, sondern ein Ideal bedient wird.',
            'حيث لا نخفّف ألماً بل نخدم صورة مثالية.',
          ),
          DialogueLine(
            'Frau Tlili',
            'Ein tragfähiges Kriterium. Allerdings wird Leiden gesellschaftlich definiert und ist wandelbar.',
            'معيار مقبول. لكن المجتمع هو من يعرّف الألم، وهذا التعريف يتغيّر.',
          ),
          DialogueLine(
            'Prof. Weidlich',
            'Dürfen wir einem Kranken die Heilung verweigern, nur weil andere sie missbrauchen könnten?',
            'هل يحقّ لنا أن نحرم مريضاً من الشفاء لأن غيره قد يسيء استعماله؟',
          ),
          DialogueLine(
            'Frau Tlili',
            'Nein. Aber wir dürfen verlangen, dass jede Anwendung einzeln geprüft und öffentlich begründet wird.',
            'لا. لكن يحقّ لنا أن نطلب فحص كل استعمال على حدة وتبريره علناً.',
          ),
        ],
        phrases: [
          Phrase(
            'Veränderungen der Keimbahn vererben sich weiter.',
            'تنتقل تغييرات الخلايا الجنسية إلى الأجيال القادمة.',
          ),
          Phrase(
            'Der Gesetzgeber hinkt der Forschung hinterher.',
            'المشرّع متأخّر عن البحث العلمي.',
          ),
          Phrase(
            'Heilversprechen wecken mitunter falsche Hoffnungen.',
            'وعود الشفاء توقظ أحياناً آمالاً كاذبة.',
          ),
          Phrase(
            'Betroffene werden viel zu selten angehört.',
            'نادراً ما يُستمع إلى أصحاب المرض أنفسهم.',
          ),
          Phrase(
            'Eine Behinderung ist nicht gleichbedeutend mit Unglück.',
            'الإعاقة لا تعني التعاسة.',
          ),
          Phrase(
            'Unbeabsichtigte Nebenwirkungen lassen sich nicht ausschließen.',
            'لا يمكن استبعاد آثار جانبية غير مقصودة.',
          ),
          Phrase(
            'Dürreresistentes Getreide könnte Hungersnöte abwenden.',
            'قد تمنع حبوب مقاومة للجفاف المجاعات.',
          ),
          Phrase(
            'Solche Therapien kosten bislang über zwei Millionen je Patient.',
            'تكلّف مثل هذه العلاجات حتى الآن أكثر من مليونين لكل مريض.',
          ),
          Phrase(
            'Nicht alles Machbare ist auch wünschenswert.',
            'ليس كل ممكن مرغوباً فيه.',
          ),
          Phrase(
            'Ein Moratorium verschafft uns Zeit zum Nachdenken.',
            'يمنحنا التوقّف المؤقت وقتاً للتفكير.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie Ihre eigenen Erbanlagen untersuchen lassen?',
            'هل تقبل فحص مورّثاتك؟',
          ),
          Phrase(
            'Wer sollte über den Einsatz neuer Medizintechnik entscheiden?',
            'من ينبغي أن يقرّر استعمال التقنيات الطبية الجديدة؟',
          ),
          Phrase(
            'Welche Eingriffe in die Natur halten Sie für vertretbar?',
            'أي تدخّلات في الطبيعة تراها مقبولة؟',
          ),
          Phrase(
            'Kaufen Sie bedenkenlos gentechnisch veränderte Lebensmittel?',
            'هل تشتري الأطعمة المعدّلة وراثياً بلا تردّد؟',
          ),
          Phrase(
            'Wie lässt sich verhindern, dass nur Wohlhabende profitieren?',
            'كيف نمنع أن يستفيد الأثرياء وحدهم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-ai-responsibility',
    titleGerman: 'Wer haftet für den Algorithmus?',
    title: 'من يتحمّل مسؤولية الخوارزمية؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Ferdinand',
            'Das Programm liegt in vierundneunzig Prozent der Fälle richtig. Kein Kollege erreicht diese Quote.',
            'البرنامج مصيب في أربع وتسعين في المئة من الحالات. ولا يبلغ أي زميل هذه النسبة.',
          ),
          DialogueLine(
            'Amel',
            'Und in den übrigen sechs? Wer erklärt der Patientin von letzter Woche, wie es zu dem Irrtum kam?',
            'وفي الستة الباقية؟ من يشرح لمريضة الأسبوع الماضي كيف وقع الخطأ؟',
          ),
          DialogueLine(
            'Ferdinand',
            'Ärzte irren sich ebenfalls, ohne ihre Gründe immer benennen zu können.',
            'الأطباء أيضاً يخطئون من دون أن يستطيعوا دائماً ذكر أسبابهم.',
          ),
          DialogueLine(
            'Amel',
            'Aber sie stehen dafür gerade. Eine Maschine kann man weder befragen noch zur Rechenschaft ziehen.',
            'لكنهم يتحمّلون المسؤولية. أمّا الآلة فلا يمكن سؤالها ولا محاسبتها.',
          ),
          DialogueLine(
            'Ferdinand',
            'Was schlägst du vor? Zurück zu Lupe und Röntgenbild?',
            'وماذا تقترحين؟ العودة إلى العدسة وصورة الأشعة؟',
          ),
          DialogueLine(
            'Amel',
            'Nein. Die Software schlägt vor, ein Mensch entscheidet und dokumentiert, warum er zustimmt oder abweicht.',
            'لا. البرنامج يقترح، والإنسان يقرّر ويسجّل لماذا يوافق أو يخالف.',
          ),
          DialogueLine(
            'Ferdinand',
            'Das kostet Zeit, die wir auf der Station nicht haben.',
            'هذا يكلّف وقتاً لا نملكه في القسم.',
          ),
          DialogueLine(
            'Amel',
            'Ein Prozess kostet uns erheblich mehr. Und Vertrauen lässt sich hinterher nicht nachkaufen.',
            'الدعوى القضائية تكلّفنا أكثر بكثير. والثقة لا تُشترى بعد فوات الأوان.',
          ),
        ],
        phrases: [
          Phrase(
            'Trainingsdaten spiegeln bestehende Vorurteile wider.',
            'تعكس بيانات التدريب أحكاماً مسبقة موجودة.',
          ),
          Phrase(
            'Man verlässt sich allzu bereitwillig auf den Vorschlag am Bildschirm.',
            'يعتمد الإنسان بسهولة زائدة على اقتراح الشاشة.',
          ),
          Phrase(
            'Der Quellcode bleibt ein Geschäftsgeheimnis.',
            'يبقى الكود المصدري سرّاً تجارياً.',
          ),
          Phrase(
            'Eine Zulassungspflicht wie bei Arzneimitteln drängt sich auf.',
            'يفرض نفسه نظام ترخيص مثل الأدوية.',
          ),
          Phrase(
            'Bewerbungen wurden automatisch aussortiert, ohne dass es jemand merkte.',
            'استُبعدت طلبات عمل آلياً من دون أن ينتبه أحد.',
          ),
          Phrase(
            'Betroffene haben ein Recht darauf, die Entscheidung anzufechten.',
            'من حقّ المتضرّرين أن يعترضوا على القرار.',
          ),
          Phrase(
            'Transparenz allein schafft noch keine Gerechtigkeit.',
            'الشفافية وحدها لا تحقّق العدالة بعد.',
          ),
          Phrase(
            'Am Ende muss stets ein Mensch unterschreiben.',
            'في النهاية يجب أن يوقّع إنسان دائماً.',
          ),
          Phrase(
            'Fähigkeiten, die man auslagert, verlernt man.',
            'المهارات التي نتركها لغيرنا ننساها.',
          ),
          Phrase(
            'Der Hersteller verweist auf das Kleingedruckte.',
            'يحيل المنتج إلى الشروط المكتوبة بخطّ صغير.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Entscheidungen dürften niemals automatisiert werden?',
            'أي قرارات لا يجوز أبداً أن تُترك للآلة؟',
          ),
          Phrase(
            'Verzeihen Sie Maschinen weniger als Menschen?',
            'هل تسامح الآلات أقلّ من البشر؟',
          ),
          Phrase(
            'Wo vertrauen Sie heute schon auf automatische Systeme?',
            'أين تثق اليوم بأنظمة آلية؟',
          ),
          Phrase(
            'Wer sollte haften: Hersteller, Betreiber oder Anwender?',
            'من ينبغي أن يتحمّل المسؤولية: المنتج أم المشغّل أم المستعمل؟',
          ),
          Phrase(
            'Wie bleibt der Mensch Herr der Lage?',
            'كيف يبقى الإنسان متحكّماً في الوضع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-self-driving-dilemma',
    titleGerman: 'Das Auto in der Zwickmühle',
    title: 'السيارة أمام خيار صعب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Ingenieur Pohl',
            'Autonome Fahrzeuge werden Tausende Leben retten. Neun von zehn Unfällen verursacht schließlich der Mensch.',
            'ستنقذ السيارات الذاتية القيادة آلاف الأرواح. فالإنسان يسبّب تسعة حوادث من عشرة.',
          ),
          DialogueLine(
            'Frau Cherni',
            'Und der zehnte? Angenommen, ein Zusammenstoß ist unvermeidlich: Wen schützt Ihr Wagen zuerst?',
            'والعاشر؟ لنفترض أن الاصطدام لا مفرّ منه: من تحمي سيارتك أوّلاً؟',
          ),
          DialogueLine(
            'Ingenieur Pohl',
            'Solche Szenarien sind in der Praxis verschwindend selten.',
            'مثل هذه الحالات نادرة جداً في الواقع.',
          ),
          DialogueLine(
            'Frau Cherni',
            'Selten heißt nicht nie. Und irgendjemand schreibt die Zeile, die in diesem Fall ausgeführt wird.',
            'نادر لا يعني أبداً. وهناك من يكتب السطر الذي يُنفَّذ في هذه الحالة.',
          ),
          DialogueLine(
            'Ingenieur Pohl',
            'Wir programmieren keine Abwägung zwischen Personen. Das System bremst und weicht auf freie Flächen aus.',
            'نحن لا نبرمج مفاضلة بين الأشخاص. النظام يفرمل ويتّجه إلى مساحة خالية.',
          ),
          DialogueLine(
            'Frau Cherni',
            'Damit haben Sie sich bereits entschieden, nämlich nicht zu unterscheiden. Das halte ich übrigens für richtig.',
            'وبهذا تكون قد قرّرت مسبقاً، أي ألا تميّز بين الناس. وأرى ذلك صحيحاً بالمناسبة.',
          ),
          DialogueLine(
            'Ingenieur Pohl',
            'Dann verstehe ich nicht, worauf Ihre Kritik zielt.',
            'إذن لا أفهم إلى ماذا يرمي نقدك.',
          ),
          DialogueLine(
            'Frau Cherni',
            'Darauf, dass diese Festlegung öffentlich diskutiert gehört und nicht in einer Entwicklungsabteilung verschwindet.',
            'إلى أن هذا القرار ينبغي أن يُناقَش علناً لا أن يختفي في قسم التطوير.',
          ),
        ],
        phrases: [
          Phrase(
            'Versicherer müssten ihre Modelle von Grund auf überdenken.',
            'يجب أن يعيد التأمين التفكير في نماذجه من الأساس.',
          ),
          Phrase(
            'Berufskraftfahrer bangen um ihre Existenz.',
            'يخاف السائقون المحترفون على رزقهم.',
          ),
          Phrase(
            'Sehbehinderte gewännen eine ungeahnte Selbstständigkeit.',
            'يكسب ضعاف البصر استقلالاً لم يتخيّلوه.',
          ),
          Phrase(
            'Schneefall überfordert die Sensoren nach wie vor.',
            'ما زال تساقط الثلج فوق طاقة أجهزة الاستشعار.',
          ),
          Phrase(
            'Hacker könnten sich Zugriff auf die Steuerung verschaffen.',
            'قد يصل المخترقون إلى نظام القيادة.',
          ),
          Phrase(
            'Im Mischverkehr entstehen die heikelsten Situationen.',
            'أخطر المواقف تنشأ عندما تختلط السيارات الذاتية بغيرها.',
          ),
          Phrase(
            'Eine Maschine wird weder müde noch wütend.',
            'الآلة لا تتعب ولا تغضب.',
          ),
          Phrase(
            'Philosophische Gedankenspiele erhellen reale Probleme.',
            'الألعاب الفكرية الفلسفية توضّح مشاكل حقيقية.',
          ),
          Phrase(
            'Am Steuer zu dösen bleibt vorerst verboten.',
            'يبقى النعاس خلف المقود ممنوعاً في الوقت الحالي.',
          ),
          Phrase(
            'Wir messen Technik strenger als uns selbst.',
            'نحكم على التقنية بصرامة أكثر من أنفسنا.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie in ein Fahrzeug ohne Lenkrad einsteigen?',
            'هل تركب سيارة بلا مقود؟',
          ),
          Phrase(
            'Dürfen Menschenleben gegeneinander aufgerechnet werden?',
            'هل يجوز أن نقارن حياة إنسان بحياة آخر؟',
          ),
          Phrase(
            'Was ginge verloren, wenn niemand mehr selbst fahren müsste?',
            'ماذا نخسر لو لم يعد أحد مضطرّاً إلى القيادة بنفسه؟',
          ),
          Phrase(
            'Wie sähe der Verkehr der Zukunft in Ihrer Idealvorstellung aus?',
            'كيف تكون حركة المرور المستقبلية المثالية في نظرك؟',
          ),
          Phrase(
            'Welche Technik haben Sie anfangs abgelehnt und nutzen sie heute?',
            'أي تقنية رفضتها في البداية وتستعملها اليوم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-space-travel',
    titleGerman: 'Milliarden für den Mars?',
    title: 'مليارات من أجل المرّيخ؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Astrophysikerin Dorn',
            'In fünfzehn Jahren könnten Menschen den Mars betreten. Bekommen Sie da keine Gänsehaut?',
            'بعد خمس عشرة سنة قد يطأ البشر المرّيخ. ألا يقشعرّ جلدك من ذلك؟',
          ),
          DialogueLine(
            'Khalil',
            'Eher Bauchschmerzen, wenn ich an den Preis denke. Hier unten fehlt es an sauberem Wasser.',
            'بل ألماً في المعدة عندما أفكّر في الثمن. هنا على الأرض ينقص الماء النظيف.',
          ),
          DialogueLine(
            'Astrophysikerin Dorn',
            'Das eine schließt das andere nicht aus. Satelliten spüren heute Wasservorkommen unter der Wüste auf.',
            'لا يستبعد هذا ذاك. فالأقمار الصناعية تكتشف اليوم المياه تحت الصحراء.',
          ),
          DialogueLine(
            'Khalil',
            'Satelliten in allen Ehren, aber wozu brauchen wir Fußabdrücke im roten Staub?',
            'مع احترامي للأقمار الصناعية، لكن ما حاجتنا إلى آثار أقدام في الغبار الأحمر؟',
          ),
          DialogueLine(
            'Astrophysikerin Dorn',
            'Weil Neugier den Menschen ausmacht. Niemand hat Kolumbus gefragt, was der Nutzen sei.',
            'لأن الفضول هو ما يميّز الإنسان. لم يسأل أحد كولومبوس عن الفائدة.',
          ),
          DialogueLine(
            'Khalil',
            'Ausgerechnet Kolumbus! Für die Bewohner Amerikas war seine Neugier eine Katastrophe.',
            'كولومبوس بالذات! كان فضوله كارثة على سكّان أمريكا.',
          ),
          DialogueLine(
            'Astrophysikerin Dorn',
            'Ein unglückliches Beispiel, zugegeben. Immerhin ist der Mars unbewohnt.',
            'مثال غير موفّق، أعترف بذلك. على الأقل المرّيخ غير مأهول.',
          ),
          DialogueLine(
            'Khalil',
            'Bis jetzt. Schicken Sie Roboter, die brauchen keinen Rückflug.',
            'حتى الآن. أرسلوا روبوتات، فهي لا تحتاج إلى رحلة عودة.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Blick auf die zerbrechliche Erde verändert Astronauten nachhaltig.',
            'رؤية الأرض الهشّة تغيّر روّاد الفضاء تغييراً دائماً.',
          ),
          Phrase(
            'Weltraumschrott gefährdet inzwischen sogar Wettersatelliten.',
            'تهدّد مخلّفات الفضاء حتى أقمار الطقس.',
          ),
          Phrase(
            'Private Milliardäre dürfen dort oben nicht die Regeln diktieren.',
            'يجب ألا يفرض أصحاب المليارات قواعدهم في الفضاء.',
          ),
          Phrase(
            'Zahlreiche Alltagserfindungen verdanken wir der Forschung im All.',
            'ندين لأبحاث الفضاء باختراعات يومية كثيرة.',
          ),
          Phrase(
            'Es gibt keinen zweiten Planeten, auf den wir ausweichen könnten.',
            'لا يوجد كوكب ثانٍ نلجأ إليه.',
          ),
          Phrase(
            'Die Schwerelosigkeit lässt Muskeln und Knochen schwinden.',
            'انعدام الجاذبية يضعف العضلات والعظام.',
          ),
          Phrase(
            'Internationale Missionen überbrücken politische Gräben.',
            'البعثات الدولية تتجاوز الخلافات السياسية.',
          ),
          Phrase(
            'Meine Tochter verschlingt alles über schwarze Löcher.',
            'تلتهم ابنتي كل ما يُكتب عن الثقوب السوداء.',
          ),
          Phrase(
            'Der Start wurde wegen Gewitters abermals verschoben.',
            'أُجّل الإطلاق مرّة أخرى بسبب العاصفة.',
          ),
          Phrase(
            'Eine Kolonie im All wäre auf Jahrzehnte von der Erde abhängig.',
            'تبقى أي مستعمرة في الفضاء معتمدة على الأرض عقوداً.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie eine Reise ins All antreten, wenn sie nichts kostete?',
            'هل تسافر إلى الفضاء لو كان ذلك مجاناً؟',
          ),
          Phrase(
            'Wofür sollte die Menschheit am meisten Geld ausgeben?',
            'في ماذا ينبغي أن تنفق البشرية أكثر المال؟',
          ),
          Phrase(
            'Glauben Sie an Leben außerhalb der Erde?',
            'هل تؤمن بوجود حياة خارج الأرض؟',
          ),
          Phrase('Wem gehören Mond und Planeten?', 'لمن القمر والكواكب؟'),
          Phrase(
            'Welche Entdeckung würden Sie gern noch miterleben?',
            'أي اكتشاف تودّ أن تعيشه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-animal-testing',
    titleGerman: 'Tierversuche in der Medizin',
    title: 'التجارب على الحيوانات في الطب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Dr. Ahlers',
            'Ohne diese Mäuse gäbe es das Präparat nicht, das meiner Schwester das Leben gerettet hat.',
            'لولا هذه الفئران لما وُجد الدواء الذي أنقذ حياة أختي.',
          ),
          DialogueLine(
            'Frau Gafsi',
            'Das wiegt schwer, und ich will es nicht kleinreden. Dennoch scheitern die meisten Wirkstoffe später am Menschen.',
            'هذه حجّة ثقيلة، ولا أريد أن أقلّل منها. ومع ذلك تفشل معظم المواد لاحقاً عند الإنسان.',
          ),
          DialogueLine(
            'Dr. Ahlers',
            'Weil der Körper komplexer ist als jede Zellkultur. Eben darum brauchen wir den ganzen Organismus.',
            'لأن الجسم أعقد من أي مزرعة خلايا. ولهذا بالضبط نحتاج إلى الكائن كاملاً.',
          ),
          DialogueLine(
            'Frau Gafsi',
            'Inzwischen züchtet man Miniorgane aus menschlichen Zellen. Weshalb nutzen Sie die nicht?',
            'تُزرع الآن أعضاء مصغّرة من خلايا بشرية. فلماذا لا تستعملونها؟',
          ),
          DialogueLine(
            'Dr. Ahlers',
            'Wir nutzen sie, wo es geht. Die Behörden verlangen für die Zulassung aber weiterhin Tierdaten.',
            'نستعملها حيث يمكن ذلك. لكن السلطات ما زالت تطلب بيانات من الحيوانات للترخيص.',
          ),
          DialogueLine(
            'Frau Gafsi',
            'Dann liegt der Hebel offenbar beim Gesetzgeber und nicht allein bei Ihnen.',
            'إذن الحلّ على ما يبدو عند المشرّع لا عندكم وحدكم.',
          ),
          DialogueLine(
            'Dr. Ahlers',
            'So ist es. Eine gemeinsame Stellungnahme von Forschern und Tierschützern hätte Gewicht.',
            'هو كذلك. يكون لبيان مشترك من الباحثين وحماة الحيوان وزن.',
          ),
          DialogueLine(
            'Frau Gafsi',
            'Dass ich das einmal unterschreiben würde, hätte ich heute Morgen nicht geglaubt.',
            'لم أكن أصدّق هذا الصباح أني سأوقّع يوماً على شيء كهذا.',
          ),
        ],
        phrases: [
          Phrase(
            'Jeder Versuch bedarf einer behördlichen Genehmigung.',
            'تحتاج كل تجربة إلى ترخيص رسمي.',
          ),
          Phrase(
            'Für Kosmetika sind sie in der Europäischen Union untersagt.',
            'هي ممنوعة لمستحضرات التجميل في الاتحاد الأوروبي.',
          ),
          Phrase(
            'Leid lässt sich nicht gegen Nutzen verrechnen.',
            'لا يمكن مقايضة الألم بالفائدة.',
          ),
          Phrase(
            'Computermodelle sagen Wechselwirkungen erstaunlich genau voraus.',
            'تتنبّأ النماذج الحاسوبية بالتفاعلات بدقّة مدهشة.',
          ),
          Phrase(
            'Unsere Tierpfleger leiden selbst darunter.',
            'يعاني منه مربّو الحيوانات عندنا أنفسهم.',
          ),
          Phrase(
            'Wiederholungsversuche ließen sich durch offene Daten vermeiden.',
            'يمكن تجنّب تكرار التجارب بفضل بيانات مفتوحة.',
          ),
          Phrase(
            'Wer Medikamente schluckt, profitiert indirekt mit.',
            'من يتناول الأدوية يستفيد بشكل غير مباشر.',
          ),
          Phrase(
            'Die Zahl der Labortiere ist zuletzt spürbar gesunken.',
            'انخفض عدد حيوانات المختبرات بوضوح في الفترة الأخيرة.',
          ),
          Phrase(
            'Empathie endet nicht an der Artgrenze.',
            'التعاطف لا يتوقّف عند حدود النوع.',
          ),
          Phrase(
            'Militante Aktionen schaden der Sache eher.',
            'الأعمال المتطرّفة تضرّ بالقضية أكثر مما تنفعها.',
          ),
        ],
        questions: [
          Phrase(
            'Halten Sie Tierversuche unter bestimmten Bedingungen für gerechtfertigt?',
            'هل ترى التجارب على الحيوانات مبرّرة بشروط معيّنة؟',
          ),
          Phrase(
            'Worin unterscheidet sich für Sie der Mensch vom Tier?',
            'بماذا يختلف الإنسان عن الحيوان في نظرك؟',
          ),
          Phrase(
            'Würden Sie an einer Medikamentenstudie teilnehmen?',
            'هل تشارك في دراسة على دواء؟',
          ),
          Phrase(
            'Wie beeinflusst Tierschutz Ihre Kaufentscheidungen?',
            'كيف تؤثّر حماية الحيوان في مشترياتك؟',
          ),
          Phrase(
            'Wann ist ein Kompromiss in ethischen Fragen faul?',
            'متى يكون الحلّ الوسط في الأمور الأخلاقية غير مقبول؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-research-funding',
    titleGerman: 'Wer bezahlt die Wissenschaft?',
    title: 'من يموّل العلم؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Dekanin Prell',
            'Vier Millionen über fünf Jahre. Damit wären unsere Stellen auf einen Schlag gesichert.',
            'أربعة ملايين على خمس سنوات. بذلك تكون وظائفنا مضمونة دفعة واحدة.',
          ),
          DialogueLine(
            'Dr. Mansouri',
            'Von einem Limonadenhersteller, der eine Studie über Zucker finanzieren möchte. Finden Sie das nicht pikant?',
            'من منتج مشروبات غازية يريد أن يموّل دراسة عن السكّر. ألا تجدين ذلك مثيراً للشكّ؟',
          ),
          DialogueLine(
            'Dekanin Prell',
            'Vertraglich ist festgehalten, dass er auf die Ergebnisse keinen Einfluss nimmt.',
            'نصّ العقد على أنه لا يتدخّل في النتائج.',
          ),
          DialogueLine(
            'Dr. Mansouri',
            'Auf die Ergebnisse nicht. Aber auf die Fragestellung, und die lenkt bereits den Blick.',
            'في النتائج لا. لكن في صياغة السؤال نعم، وهذا وحده يوجّه النظر.',
          ),
          DialogueLine(
            'Dekanin Prell',
            'Staatliche Mittel wurden dreimal in Folge gekürzt. Was wäre denn Ihre Alternative?',
            'قُلّصت أموال الدولة ثلاث مرّات متتالية. فما البديل عندك؟',
          ),
          DialogueLine(
            'Dr. Mansouri',
            'Ein Fonds, in den mehrere Firmen einzahlen, ohne zu bestimmen, wer das Geld erhält.',
            'صندوق تدفع فيه عدّة شركات من دون أن تقرّر من يأخذ المال.',
          ),
          DialogueLine(
            'Dekanin Prell',
            'Das aufzubauen dauert Jahre. Unsere Doktoranden brauchen im Oktober Verträge.',
            'بناء ذلك يحتاج إلى سنوات. وطلبة الدكتوراه عندنا يحتاجون إلى عقود في أكتوبر.',
          ),
          DialogueLine(
            'Dr. Mansouri',
            'Dann nehmen wir es unter drei Bedingungen an, und jede davon steht auf unserer Internetseite.',
            'إذن نقبله بثلاثة شروط، وكل واحد منها منشور على موقعنا.',
          ),
        ],
        phrases: [
          Phrase(
            'Unliebsame Resultate verschwinden gern in der Schublade.',
            'النتائج غير المرغوبة تختفي غالباً في الدرج.',
          ),
          Phrase(
            'Grundlagenforschung zahlt sich oft erst Jahrzehnte später aus.',
            'لا تظهر ثمار البحث الأساسي غالباً إلا بعد عقود.',
          ),
          Phrase(
            'Befristete Verträge vertreiben die Klügsten ins Ausland.',
            'العقود المؤقتة تدفع الأذكى إلى الخارج.',
          ),
          Phrase(
            'Ich verbringe mehr Zeit mit Anträgen als im Labor.',
            'أقضي في كتابة الطلبات وقتاً أطول من المختبر.',
          ),
          Phrase(
            'Interessenkonflikte müssen im Aufsatz offengelegt werden.',
            'يجب ذكر تضارب المصالح في المقال.',
          ),
          Phrase(
            'Drittmittel verschieben schleichend die Schwerpunkte.',
            'تغيّر الأموال الخارجية الأولويات ببطء.',
          ),
          Phrase(
            'Stiftungen verfolgen gleichfalls eigene Ziele.',
            'للمؤسّسات الخيرية أيضاً أهدافها الخاصة.',
          ),
          Phrase(
            'Ein vergessener Pilz führte zur bahnbrechenden Entdeckung.',
            'قاد فطر منسيّ إلى الاكتشاف الكبير.',
          ),
          Phrase(
            'Der Steuerzahler hat Anspruch auf frei zugängliche Ergebnisse.',
            'من حقّ دافع الضرائب أن يطّلع على النتائج مجاناً.',
          ),
          Phrase(
            'Exzellenz lässt sich nicht am Fließband produzieren.',
            'لا يمكن إنتاج التميّز على خطّ تجميع.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Quelle misstrauen Sie grundsätzlich?',
            'أي مصدر لا تثق به من حيث المبدأ؟',
          ),
          Phrase(
            'Welches Forschungsgebiet verdiente mehr Unterstützung?',
            'أي مجال بحث يستحقّ دعماً أكبر؟',
          ),
          Phrase(
            'Kann Wissenschaft jemals völlig neutral sein?',
            'هل يمكن أن يكون العلم محايداً تماماً يوماً؟',
          ),
          Phrase(
            'Woran erkennen Laien eine seriöse Studie?',
            'كيف يعرف غير المختصّ دراسة جدّية؟',
          ),
          Phrase(
            'Würden Sie Geld aus einer fragwürdigen Quelle für einen guten Zweck annehmen?',
            'هل تقبل مالاً من مصدر مشبوه لهدف نبيل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-citizen-science',
    titleGerman: 'Forschen ohne Doktortitel',
    title: 'البحث بلا شهادة دكتوراه',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Vogelkundler Hinrich',
            'Elftausend Freiwillige haben am Sonntag Spatzen gezählt. Das schafft kein Institut der Welt.',
            'عدّ أحد عشر ألف متطوّع العصافير يوم الأحد. لا يستطيع ذلك أي معهد في العالم.',
          ),
          DialogueLine(
            'Sirine',
            'Beeindruckend. Bloß, wie viele davon können einen Haussperling von einem Feldsperling unterscheiden?',
            'مدهش. لكن كم منهم يستطيع أن يميّز عصفور البيوت من عصفور الحقول؟',
          ),
          DialogueLine(
            'Vogelkundler Hinrich',
            'Vermutlich die Hälfte. Bei solchen Mengen gleichen sich Fehler jedoch weitgehend aus.',
            'نصفهم على الأرجح. لكن الأخطاء تتوازن إلى حدّ كبير مع هذه الأعداد.',
          ),
          DialogueLine(
            'Sirine',
            'Zufällige schon, systematische nicht. Wer meldet schon einen Garten, in dem gar nichts fliegt?',
            'الأخطاء العشوائية نعم، أمّا المنهجية فلا. فمن يبلّغ عن حديقة لا يطير فيها شيء؟',
          ),
          DialogueLine(
            'Vogelkundler Hinrich',
            'Ein kluger Einwand. Wir könnten ausdrücklich um Nullmeldungen bitten.',
            'اعتراض ذكي. يمكننا أن نطلب صراحة الإبلاغ حتى عن العدد صفر.',
          ),
          DialogueLine(
            'Sirine',
            'Und eine Stichprobe durch Fachleute gegenprüfen lassen. Dann ließe sich damit sogar publizieren.',
            'وأن يراجع مختصّون عيّنة منها. عندها يمكن حتى نشر النتائج.',
          ),
          DialogueLine(
            'Vogelkundler Hinrich',
            'Dafür fehlte mir bislang jemand mit Ihrer Ausbildung.',
            'كان ينقصني حتى الآن شخص له تكوينك.',
          ),
          DialogueLine(
            'Sirine',
            'Das war jetzt eine Einladung, nehme ich an. Nächsten Sonntag bringe ich mein Fernglas mit.',
            'أفترض أن هذه كانت دعوة. سأحضر منظاري الأحد القادم.',
          ),
        ],
        phrases: [
          Phrase(
            'Begeisterung ersetzt keine Methode, befeuert sie aber.',
            'الحماس لا يعوّض المنهج، لكنه يقوّيه.',
          ),
          Phrase(
            'Eine Rentnerin entdeckte einen unbekannten Kometen.',
            'اكتشفت متقاعدة مذنّباً غير معروف.',
          ),
          Phrase(
            'Alte Tagebücher liefern wertvolle Klimadaten.',
            'تقدّم اليوميات القديمة بيانات ثمينة عن المناخ.',
          ),
          Phrase(
            'Laien stellen Fragen, auf die Experten nicht mehr kommen.',
            'يطرح غير المختصّين أسئلة لم تعد تخطر على بال الخبراء.',
          ),
          Phrase(
            'Die Auswertung verschlingt mehr Zeit als das Sammeln.',
            'يأخذ التحليل وقتاً أطول من الجمع.',
          ),
          Phrase(
            'Ehrenamtliche dürfen nicht als billige Hilfskräfte herhalten.',
            'يجب ألا يُستعمل المتطوّعون كعمّال رخيصين.',
          ),
          Phrase(
            'Am Abendhimmel über dem Teich jagten Fledermäuse.',
            'كانت الخفافيش تصطاد فوق البركة في سماء المساء.',
          ),
          Phrase(
            'Wissenschaft gewinnt so an gesellschaftlichem Rückhalt.',
            'هكذا يكسب العلم تأييداً أكبر في المجتمع.',
          ),
          Phrase(
            'Jede Beobachtung wird mit Ort und Uhrzeit erfasst.',
            'تُسجَّل كل ملاحظة مع المكان والوقت.',
          ),
          Phrase(
            'Der Bestand der Schwalben hat sich halbiert.',
            'انخفض عدد السنونو إلى النصف.',
          ),
        ],
        questions: [
          Phrase(
            'An welchem Forschungsprojekt würden Sie sich gern beteiligen?',
            'في أي مشروع بحث تودّ أن تشارك؟',
          ),
          Phrase(
            'Wo stößt das Wissen von Laien an Grenzen?',
            'أين تنتهي معرفة غير المختصّين؟',
          ),
          Phrase(
            'Was beobachten Sie mit besonderer Geduld?',
            'ماذا تراقب بصبر خاص؟',
          ),
          Phrase(
            'Wie könnte man Kinder früh für Forschung gewinnen?',
            'كيف نجعل الأطفال يحبّون البحث مبكراً؟',
          ),
          Phrase(
            'Wem trauen Sie mehr: Erfahrung oder Statistik?',
            'بمن تثق أكثر: التجربة أم الإحصاء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-nuclear-energy',
    titleGerman: 'Zurück zur Kernkraft?',
    title: 'العودة إلى الطاقة النووية؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Reaktorphysiker Stahl',
            'Wer den Kohlendioxidausstoß ernsthaft senken will, kommt an der Kernenergie nicht vorbei.',
            'من يريد فعلاً خفض انبعاثات ثاني أكسيد الكربون لا يستطيع أن يتجاهل الطاقة النووية.',
          ),
          DialogueLine(
            'Olfa',
            'Bis ein neues Werk ans Netz geht, vergehen fünfzehn Jahre. So viel Zeit haben wir nicht.',
            'تمرّ خمس عشرة سنة حتى تبدأ محطة جديدة بالإنتاج. ولا نملك كل هذا الوقت.',
          ),
          DialogueLine(
            'Reaktorphysiker Stahl',
            'Die Nachbarländer bauen trotzdem. Und wir kaufen deren Strom, sobald Flaute herrscht.',
            'البلدان المجاورة تبني رغم ذلك. ونحن نشتري كهرباءها حين تهدأ الريح.',
          ),
          DialogueLine(
            'Olfa',
            'Der Austausch funktioniert in beide Richtungen. Im Sommer beliefern wir sie.',
            'التبادل يعمل في الاتجاهين. ففي الصيف نحن من يزوّدها.',
          ),
          DialogueLine(
            'Reaktorphysiker Stahl',
            'Und was tun Sie in einer dunklen, windstillen Januarwoche?',
            'وماذا تفعلين في أسبوع مظلم بلا ريح من يناير؟',
          ),
          DialogueLine(
            'Olfa',
            'Speicher, Netzausbau, verschiebbarer Verbrauch. Unbequem, aber lösbar. Der Müll hingegen strahlt noch, wenn unsere Sprache längst vergessen ist.',
            'التخزين وتوسيع الشبكة وتأجيل الاستهلاك. أمر مزعج لكنه ممكن. أمّا النفايات فتبقى مشعّة حتى بعد أن تُنسى لغتنا.',
          ),
          DialogueLine(
            'Reaktorphysiker Stahl',
            'In dem Punkt habe ich keine Antwort, die mich selbst zufriedenstellt.',
            'في هذه النقطة ليس عندي جواب يرضيني أنا نفسي.',
          ),
          DialogueLine(
            'Olfa',
            'Diese Ehrlichkeit würde ich mir auch in den Talkshows wünschen.',
            'أتمنّى أن أرى هذه الصراحة في البرامج الحوارية أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Kein Versicherer deckt das Risiko vollständig ab.',
            'لا يغطّي أي تأمين الخطر كلّه.',
          ),
          Phrase(
            'Kleinere Reaktortypen existieren vorwiegend auf dem Papier.',
            'أنواع المفاعلات الصغيرة موجودة غالباً على الورق.',
          ),
          Phrase(
            'Meine Eltern durften damals keine Pilze sammeln.',
            'لم يكن يُسمح لوالديّ آنذاك بجمع الفطر.',
          ),
          Phrase(
            'Der Rückbau beschäftigt noch unsere Enkel.',
            'سيشغل تفكيك المحطات أحفادنا أيضاً.',
          ),
          Phrase(
            'Jede Energiequelle fordert ihren Tribut.',
            'لكل مصدر طاقة ثمنه.',
          ),
          Phrase(
            'Flüsse führen im Hochsommer zu wenig Kühlwasser.',
            'لا تحمل الأنهار في ذروة الصيف ماء كافياً للتبريد.',
          ),
          Phrase(
            'Auf Erdgas zu setzen erwies sich als folgenschwerer Irrtum.',
            'تبيّن أن الاعتماد على الغاز كان خطأً كبير العواقب.',
          ),
          Phrase(
            'Keine Region will das Endlager bei sich haben.',
            'لا تريد أي منطقة أن يكون مخزن النفايات النهائي عندها.',
          ),
          Phrase(
            'Energiesparen gilt zu Unrecht als rückständig.',
            'يُعتبر توفير الطاقة تخلّفاً بغير حقّ.',
          ),
          Phrase(
            'Ideologie hat in technischen Fragen nichts verloren.',
            'لا مكان للأيديولوجيا في المسائل التقنية.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Energiequelle hat Ihrer Einschätzung nach die größte Zukunft?',
            'أي مصدر طاقة له أكبر مستقبل في تقديرك؟',
          ),
          Phrase(
            'Wie weit dürfen wir künftige Generationen belasten?',
            'إلى أي حدّ يجوز لنا أن نثقل على الأجيال القادمة؟',
          ),
          Phrase(
            'Welche Risiken nimmt die Gesellschaft stillschweigend hin?',
            'أي مخاطر يقبلها المجتمع في صمت؟',
          ),
          Phrase(
            'Sollte ein Land seine Energie vollständig selbst erzeugen?',
            'هل ينبغي أن ينتج البلد طاقته كلّها بنفسه؟',
          ),
          Phrase(
            'Wovon hängt es ab, ob Sie einer Technik vertrauen?',
            'على ماذا تتوقّف ثقتك بتقنية ما؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-deepfakes',
    titleGerman: 'Wenn Bilder lügen',
    title: 'عندما تكذب الصور',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Chefredakteurin Lang',
            'Der Minister nimmt auf diesem Video Bargeld entgegen. In einer Stunde haben es alle.',
            'يظهر الوزير في هذا الفيديو وهو يأخذ مالاً نقداً. بعد ساعة سيكون عند الجميع.',
          ),
          DialogueLine(
            'Anis',
            'Eben darum sollten wir uns diese Stunde nehmen. Die Schatten an der Wand passen nicht zur Lampe.',
            'لهذا بالضبط ينبغي أن نأخذ هذه الساعة. الظلال على الحائط لا تناسب المصباح.',
          ),
          DialogueLine(
            'Chefredakteurin Lang',
            'Bist du sicher? Die Konkurrenz tickert es bereits als Eilmeldung.',
            'هل أنت متأكّد؟ المنافسون ينشرونه منذ الآن كخبر عاجل.',
          ),
          DialogueLine(
            'Anis',
            'Sicher bin ich mir erst, wenn ich die Quelle kenne. Bisher habe ich ein Konto, das seit Dienstag existiert.',
            'لن أتأكّد إلا عندما أعرف المصدر. حتى الآن لديّ حساب أُنشئ يوم الثلاثاء.',
          ),
          DialogueLine(
            'Chefredakteurin Lang',
            'Und wenn es echt ist und wir zu spät kommen?',
            'وإذا كان حقيقياً وتأخّرنا؟',
          ),
          DialogueLine(
            'Anis',
            'Dann verlieren wir einen Vormittag. Andernfalls verlieren wir unsere Glaubwürdigkeit.',
            'عندها نخسر صباحاً واحداً. وفي الحالة الأخرى نخسر مصداقيتنا.',
          ),
          DialogueLine(
            'Chefredakteurin Lang',
            'Gut. Wir melden, dass ein ungeprüftes Video kursiert, und zeigen es nicht.',
            'حسناً. نذكر أن فيديو غير موثّق ينتشر، ولا نعرضه.',
          ),
          DialogueLine(
            'Anis',
            'Einverstanden, und mit dem Hinweis, was uns daran stutzig macht. Das ist die eigentliche Nachricht.',
            'موافق، مع توضيح ما يثير شكّنا فيه. هذا هو الخبر الحقيقي.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine Berichtigung liest hinterher kaum jemand.',
            'لا يكاد أحد يقرأ التصحيح فيما بعد.',
          ),
          Phrase(
            'Auch echte Aufnahmen werden nun als Fälschung abgetan.',
            'حتى التسجيلات الحقيقية تُعتبر الآن مزيّفة.',
          ),
          Phrase(
            'Betrüger ahmten täuschend echt die Stimme seines Enkels nach.',
            'قلّد محتالون صوت حفيده تقليداً يكاد يكون حقيقياً.',
          ),
          Phrase(
            'Vereinbaren Sie innerhalb der Familie ein geheimes Codewort.',
            'اتّفقوا داخل العائلة على كلمة سرّ.',
          ),
          Phrase(
            'Wasserzeichen könnten künstliche Inhalte kennzeichnen.',
            'يمكن لعلامات خفيّة أن تميّز المحتوى الاصطناعي.',
          ),
          Phrase(
            'Empörung verbreitet sich schneller als Nüchternheit.',
            'الغضب ينتشر أسرع من الهدوء.',
          ),
          Phrase(
            'Sehen heißt längst nicht mehr glauben.',
            'لم تعد الرؤية تعني التصديق منذ زمن.',
          ),
          Phrase(
            'Die Rückwärtssuche entlarvte das Foto als zehn Jahre alt.',
            'كشف البحث العكسي أن عمر الصورة عشر سنوات.',
          ),
          Phrase(
            'Zweifel zu säen ist billiger, als zu überzeugen.',
            'زرع الشكّ أرخص من الإقناع.',
          ),
          Phrase(
            'Medienkompetenz gehört auf jeden Stundenplan.',
            'يجب أن يكون الوعي الإعلامي في كل جدول دراسي.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie schon einmal auf eine Fälschung hereingefallen?',
            'هل خُدعت مرّة بشيء مزيّف؟',
          ),
          Phrase(
            'Wie überprüfen Sie, ob eine Nachricht stimmt?',
            'كيف تتحقّق من صحّة خبر؟',
          ),
          Phrase(
            'Sollten solche Techniken gesetzlich verboten werden?',
            'هل ينبغي منع مثل هذه التقنيات قانوناً؟',
          ),
          Phrase(
            'Welche Folgen hat es, wenn niemand mehr irgendetwas glaubt?',
            'ما العواقب عندما لا يعود أحد يصدّق شيئاً؟',
          ),
          Phrase(
            'Was zählt im Journalismus mehr: Tempo oder Sorgfalt?',
            'ما الأهمّ في الصحافة: السرعة أم الدقّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-surveillance',
    titleGerman: 'Kameras an jeder Ecke',
    title: 'كاميرات في كل زاوية',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Innensenator Brück',
            'Am Bahnhofsplatz ist die Zahl der Überfälle nach der Installation um ein Drittel gesunken.',
            'انخفض عدد الاعتداءات في ساحة المحطة بالثلث بعد تركيب الكاميرات.',
          ),
          DialogueLine(
            'Frau Jlassi',
            'Und in den beiden Seitenstraßen um ebenso viel gestiegen. Sie haben das Problem verlagert, nicht gelöst.',
            'وارتفع بالقدر نفسه في الشارعين الجانبيين. لقد نقلتم المشكلة ولم تحلّوها.',
          ),
          DialogueLine(
            'Innensenator Brück',
            'Dann stellen wir dort eben auch welche auf.',
            'إذن نضع هناك كاميرات أيضاً.',
          ),
          DialogueLine(
            'Frau Jlassi',
            'Und danach in den Parks, in den Treppenhäusern, vor den Schulen? Wo endet das?',
            'وبعدها في الحدائق ومداخل البيوت وأمام المدارس؟ أين ينتهي ذلك؟',
          ),
          DialogueLine(
            'Innensenator Brück',
            'Wer sich nichts zuschulden kommen lässt, hat nichts zu befürchten.',
            'من لا يرتكب ذنباً ليس عليه أن يخاف.',
          ),
          DialogueLine(
            'Frau Jlassi',
            'Dieser Satz macht mir am meisten Angst. Unter Beobachtung verhält man sich anders, auch wenn man unschuldig ist.',
            'هذه الجملة هي أكثر ما يخيفني. تحت المراقبة يتصرّف الإنسان بشكل مختلف حتى لو كان بريئاً.',
          ),
          DialogueLine(
            'Innensenator Brück',
            'Was sagen Sie der Frau, die abends mit Herzklopfen nach Hause geht?',
            'وماذا تقولين للمرأة التي تعود إلى البيت مساءً وقلبها يخفق خوفاً؟',
          ),
          DialogueLine(
            'Frau Jlassi',
            'Dass ihr helle Laternen und ansprechbare Polizisten mehr helfen als eine Linse, die hinterher alles gefilmt hat.',
            'أقول إن المصابيح القوية ورجال شرطة تستطيع أن تكلّمهم أنفع لها من عدسة صوّرت كل شيء بعد وقوعه.',
          ),
        ],
        phrases: [
          Phrase(
            'Aufnahmen werden nach zweiundsiebzig Stunden gelöscht.',
            'تُحذف التسجيلات بعد اثنتين وسبعين ساعة.',
          ),
          Phrase(
            'Gesichtserkennung verwechselt Menschen mit dunkler Haut häufiger.',
            'تخلط تقنية التعرّف على الوجوه بين ذوي البشرة الداكنة أكثر.',
          ),
          Phrase(
            'Einmal geschaffene Befugnisse werden selten zurückgenommen.',
            'الصلاحيات التي تُمنح نادراً ما تُسحب.',
          ),
          Phrase(
            'Das Sicherheitsgefühl deckt sich nicht mit der Statistik.',
            'الشعور بالأمان لا يطابق الإحصاءات.',
          ),
          Phrase(
            'Der Nachbar filmt widerrechtlich den gesamten Gehweg.',
            'يصوّر الجار الرصيف كلّه بشكل غير قانوني.',
          ),
          Phrase(
            'Durch die Bilder konnte der Täter überführt werden.',
            'بفضل الصور أمكن إثبات التهمة على الجاني.',
          ),
          Phrase(
            'Wer trägt die Kontrolle über die Kontrolleure?',
            'من يراقب المراقبين؟',
          ),
          Phrase(
            'Freiheit stirbt meist scheibchenweise.',
            'تموت الحرية غالباً قطعة قطعة.',
          ),
          Phrase(
            'Meine Großeltern lebten in einem Überwachungsstaat.',
            'عاش جدّاي في دولة تراقب مواطنيها.',
          ),
          Phrase(
            'Verhältnismäßigkeit muss der oberste Maßstab bleiben.',
            'يجب أن يبقى التناسب المعيار الأعلى.',
          ),
        ],
        questions: [
          Phrase(
            'Wie sicher fühlen Sie sich nachts in Ihrer Stadt?',
            'ما مدى شعورك بالأمان ليلاً في مدينتك؟',
          ),
          Phrase(
            'Was wiegt für Sie schwerer: Sicherheit oder Freiheit?',
            'ما الأثقل عندك: الأمان أم الحرية؟',
          ),
          Phrase(
            'Verhalten Sie sich anders, wenn Sie beobachtet werden?',
            'هل تتصرّف بشكل مختلف عندما يراقبك أحد؟',
          ),
          Phrase(
            'Welche Daten dürfte der Staat unter keinen Umständen sammeln?',
            'أي بيانات لا يجوز للدولة أن تجمعها مهما كانت الظروف؟',
          ),
          Phrase(
            'Wie lässt sich Kriminalität an der Wurzel bekämpfen?',
            'كيف نحارب الجريمة من جذورها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-right-to-be-forgotten',
    titleGerman: 'Das Recht auf Vergessen',
    title: 'الحقّ في النسيان',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Archivar Wedekind',
            'Unser Archiv dokumentiert seit hundertvierzig Jahren, was geschehen ist. Löschen widerspricht seinem Zweck.',
            'يوثّق أرشيفنا منذ مئة وأربعين سنة ما حدث. والحذف يناقض هدفه.',
          ),
          DialogueLine(
            'Frau Karoui',
            'Das verstehe ich. Aber wer meinen Namen eingibt, stößt als Erstes auf einen Ladendiebstahl, den ich mit achtzehn begangen habe.',
            'أفهم ذلك. لكن من يكتب اسمي يجد أوّلاً سرقة من متجر ارتكبتها في الثامنة عشرة.',
          ),
          DialogueLine(
            'Archivar Wedekind',
            'Der Bericht entspricht der Wahrheit, oder nicht?',
            'التقرير مطابق للحقيقة، أليس كذلك؟',
          ),
          DialogueLine(
            'Frau Karoui',
            'Durchaus. Er verschweigt allerdings, dass das Verfahren eingestellt wurde und ich heute Jugendliche berate.',
            'نعم. لكنه يسكت عن أن القضية أُغلقت وأني اليوم أقدّم المشورة للشباب.',
          ),
          DialogueLine(
            'Archivar Wedekind',
            'Einen Nachtrag könnten wir problemlos ergänzen.',
            'يمكننا أن نضيف ملحقاً بلا مشكلة.',
          ),
          DialogueLine(
            'Frau Karoui',
            'Der hilft mir bei der Wohnungssuche wenig. Niemand liest bis zum Nachtrag.',
            'هذا لا يساعدني كثيراً في البحث عن شقّة. لا أحد يقرأ حتى الملحق.',
          ),
          DialogueLine(
            'Archivar Wedekind',
            'Denkbar wäre, den Artikel im Bestand zu belassen, ihn aber für Suchmaschinen zu sperren.',
            'يمكن أن يبقى المقال في الأرشيف مع حجبه عن محرّكات البحث.',
          ),
          DialogueLine(
            'Frau Karoui',
            'Damit wäre beiden gedient: Ihrer Chronik und meiner Zukunft.',
            'بذلك نخدم الاثنين: سجلّكم ومستقبلي.',
          ),
        ],
        phrases: [
          Phrase(
            'Jugendsünden sollten irgendwann verjähren.',
            'ينبغي أن تسقط أخطاء الشباب يوماً مع الزمن.',
          ),
          Phrase(
            'Für Politiker gelten strengere Maßstäbe als für Privatleute.',
            'تُطبَّق على السياسيين معايير أشدّ من الأفراد.',
          ),
          Phrase(
            'Ein Anwalt setzte die Entfernung der Treffer durch.',
            'نجح محامٍ في فرض إزالة النتائج.',
          ),
          Phrase(
            'Historiker warnen vor lückenhaften Quellen.',
            'يحذّر المؤرّخون من مصادر ناقصة.',
          ),
          Phrase(
            'Kopien geistern weiter durch entlegene Foren.',
            'تبقى نسخ تدور في منتديات بعيدة.',
          ),
          Phrase(
            'Vergeben setzt Vergessen nicht voraus.',
            'المسامحة لا تشترط النسيان.',
          ),
          Phrase(
            'Eltern hinterlassen Spuren im Namen ihrer Kinder.',
            'يترك الأولياء آثاراً باسم أطفالهم.',
          ),
          Phrase(
            'Mein früheres Ich ist mir selbst fremd geworden.',
            'صار الشخص الذي كنته غريباً عنّي.',
          ),
          Phrase(
            'Personaler durchforsten routinemäßig alte Einträge.',
            'يفتّش مسؤولو التوظيف روتينياً في المنشورات القديمة.',
          ),
          Phrase(
            'Gnade ist in Algorithmen nicht vorgesehen.',
            'الرحمة غير موجودة في الخوارزميات.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Spuren im Netz würden Sie gern tilgen?',
            'أي آثار على الإنترنت تودّ أن تمحوها؟',
          ),
          Phrase(
            'Wie lange darf man jemandem einen Fehler vorhalten?',
            'كم يجوز أن نلوم إنساناً على خطأ؟',
          ),
          Phrase(
            'Wer entscheidet, was von öffentlichem Interesse ist?',
            'من يقرّر ما يهمّ الجمهور؟',
          ),
          Phrase(
            'Was sollte einmal von Ihnen in Erinnerung bleiben?',
            'ماذا تريد أن يبقى منك في الذاكرة؟',
          ),
          Phrase(
            'Ist Vergessen eine Schwäche oder ein Segen?',
            'هل النسيان ضعف أم نعمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-science-trust',
    titleGerman: 'Warum Experten nicht mehr geglaubt wird',
    title: 'لماذا لم يعد الناس يصدّقون الخبراء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Radiomoderatorin Senta',
            'Heute heißt es hü, morgen hott. Verstehen Sie, dass die Leute der Wissenschaft misstrauen?',
            'اليوم تقولون شيئاً وغداً عكسه. هل تفهم أن الناس لا يثقون بالعلم؟',
          ),
          DialogueLine(
            'Dr. Hamdi',
            'Ich verstehe es, halte es aber für ein Missverständnis. Wer seine Meinung nach neuen Belegen ändert, arbeitet sauber.',
            'أفهمه، لكني أراه سوء فهم. من يغيّر رأيه بعد أدلّة جديدة يعمل بأمانة.',
          ),
          DialogueLine(
            'Radiomoderatorin Senta',
            'Warum treten Forscher dann so auf, als hätten sie die Wahrheit gepachtet?',
            'لماذا يظهر الباحثون إذن كأنهم يملكون الحقيقة وحدهم؟',
          ),
          DialogueLine(
            'Dr. Hamdi',
            'Manche tun das leider. Und in Ihrer Sendung bleiben mir neunzig Sekunden, da fallen Einschränkungen unter den Tisch.',
            'بعضهم يفعل ذلك للأسف. وفي برنامجك تبقى لي تسعون ثانية، فتضيع التحفّظات.',
          ),
          DialogueLine(
            'Radiomoderatorin Senta',
            'Touché. Hätten Sie etwas anders machen müssen?',
            'أصبت. هل كان عليكم أن تفعلوا شيئاً بطريقة أخرى؟',
          ),
          DialogueLine(
            'Dr. Hamdi',
            'Wir hätten häufiger sagen sollen, was wir nicht wissen. Unsicherheit zuzugeben schafft auf Dauer Vertrauen.',
            'كان ينبغي أن نقول أكثر ما لا نعرفه. الاعتراف بعدم اليقين يخلق الثقة على المدى الطويل.',
          ),
          DialogueLine(
            'Radiomoderatorin Senta',
            'Letzte Frage: Lesen Sie die Drohbriefe, die Sie bekommen?',
            'سؤال أخير: هل تقرأ رسائل التهديد التي تصلك؟',
          ),
          DialogueLine(
            'Dr. Hamdi',
            'Eine Zeit lang schon. Inzwischen lese ich lieber die Fragen von Schulklassen, die sind schwieriger.',
            'قرأتها مدّة. الآن أفضّل قراءة أسئلة التلاميذ، فهي أصعب.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Einzelbefund ist noch kein gesichertes Wissen.',
            'نتيجة واحدة ليست بعد معرفة مؤكّدة.',
          ),
          Phrase(
            'Zusammenhang ist nicht gleich Ursache.',
            'الارتباط ليس سبباً.',
          ),
          Phrase(
            'Scharlatane haben auf alles eine einfache Antwort.',
            'للدجّالين جواب سهل عن كل شيء.',
          ),
          Phrase(
            'Verschwörungserzählungen stiften ein trügerisches Gemeinschaftsgefühl.',
            'تعطي قصص المؤامرات شعوراً كاذباً بالانتماء.',
          ),
          Phrase(
            'Der Konsens beruht auf Hunderten unabhängiger Arbeiten.',
            'يقوم الإجماع على مئات الدراسات المستقلّة.',
          ),
          Phrase(
            'Fachjargon errichtet unnötige Mauern.',
            'لغة المختصّين تبني جدراناً لا حاجة إليها.',
          ),
          Phrase(
            'Politische Entscheidungen kann uns niemand abnehmen.',
            'لا أحد يستطيع أن يتّخذ القرارات السياسية عنّا.',
          ),
          Phrase(
            'Skepsis ist gesund, pauschales Misstrauen nicht.',
            'الشكّ صحّي، أمّا عدم الثقة بكل شيء فلا.',
          ),
          Phrase(
            'Hinter der Schlagzeile verbarg sich eine winzige Fallzahl.',
            'كان خلف العنوان الكبير عدد صغير جداً من الحالات.',
          ),
          Phrase(
            'Der Zweifel ist der Motor der Erkenntnis.',
            'الشكّ محرّك المعرفة.',
          ),
        ],
        questions: [
          Phrase(
            'Auf wessen Rat verlassen Sie sich in Krisenzeiten?',
            'على نصيحة من تعتمد في الأزمات؟',
          ),
          Phrase(
            'Wie sollte Wissenschaft mit der Öffentlichkeit sprechen?',
            'كيف ينبغي أن يخاطب العلم الجمهور؟',
          ),
          Phrase(
            'Wann haben Sie zuletzt eine Überzeugung revidiert?',
            'متى غيّرت آخر مرّة قناعة عندك؟',
          ),
          Phrase(
            'Warum üben einfache Erklärungen einen solchen Reiz aus?',
            'لماذا تجذبنا التفسيرات البسيطة إلى هذا الحدّ؟',
          ),
          Phrase(
            'Dürfen Forscher sich politisch äußern?',
            'هل يحقّ للباحثين أن يعبّروا عن آراء سياسية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-attention-economy',
    titleGerman: 'Das Geschäft mit unserer Aufmerksamkeit',
    title: 'تجارة الانتباه',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Produktdesigner Milo',
            'Meine Aufgabe war simpel: Die Leute sollten zehn Minuten länger bleiben. Womit, war gleichgültig.',
            'كانت مهمّتي بسيطة: أن يبقى الناس عشر دقائق أكثر. بأي وسيلة، لم يكن ذلك مهمّاً.',
          ),
          DialogueLine(
            'Dalila',
            'Und Sie haben sich nie gefragt, was sie in diesen zehn Minuten versäumen?',
            'ولم تتساءل أبداً ماذا يفوتهم في هذه الدقائق العشر؟',
          ),
          DialogueLine(
            'Produktdesigner Milo',
            'Erst als meine eigene Tochter beim Abendbrot nicht mehr aufblickte. Da kannte ich jeden Trick beim Namen.',
            'فقط عندما لم تعد ابنتي ترفع رأسها على مائدة العشاء. عندها كنت أعرف كل حيلة باسمها.',
          ),
          DialogueLine(
            'Dalila',
            'Welcher davon ist der wirksamste?',
            'أيها الأكثر فعالية؟',
          ),
          DialogueLine(
            'Produktdesigner Milo',
            'Das endlose Scrollen. Früher gab es unten eine Seite Schluss, ein natürliches Innehalten. Das haben wir abgeschafft.',
            'التمرير بلا نهاية. في الماضي كانت للصفحة نهاية، أي توقّف طبيعي. ألغينا ذلك.',
          ),
          DialogueLine(
            'Dalila',
            'Genügt es dann, an die Selbstdisziplin zu appellieren? Mir kommt das wie ein ungleicher Kampf vor.',
            'هل يكفي إذن أن ندعو الناس إلى ضبط النفس؟ يبدو لي ذلك صراعاً غير متكافئ.',
          ),
          DialogueLine(
            'Produktdesigner Milo',
            'Ist es auch. Auf der einen Seite ein müder Mensch, auf der anderen tausend Ingenieure.',
            'وهو كذلك. في طرف إنسان متعب، وفي الطرف الآخر ألف مهندس.',
          ),
          DialogueLine(
            'Dalila',
            'Dann brauchen wir Regeln für die tausend und nicht bloß Ratgeber für den einen.',
            'إذن نحتاج إلى قواعد للألف، لا إلى كتب نصائح للواحد فقط.',
          ),
        ],
        phrases: [
          Phrase(
            'Konzentriertes Lesen muss ich mühsam zurückerobern.',
            'عليّ أن أستعيد القراءة بتركيز بعد جهد.',
          ),
          Phrase(
            'Jede Unterbrechung kostet zwanzig Minuten Vertiefung.',
            'كل مقاطعة تكلّف عشرين دقيقة من التركيز العميق.',
          ),
          Phrase(
            'Das Produkt sind in Wahrheit wir selbst.',
            'المنتج في الحقيقة هو نحن.',
          ),
          Phrase(
            'Grauer Bildschirm, halber Reiz: Der Kniff wirkt verblüffend.',
            'شاشة رمادية تقلّل الإغراء إلى النصف: الحيلة فعّالة بشكل مدهش.',
          ),
          Phrase(
            'Autoplay sollte standardmäßig deaktiviert sein.',
            'ينبغي أن يكون التشغيل التلقائي متوقّفاً من البداية.',
          ),
          Phrase(
            'Langeweile auszuhalten will gelernt sein.',
            'تحمّل الملل يحتاج إلى تعلّم.',
          ),
          Phrase(
            'Entwickler schicken ihre Kinder auf bildschirmfreie Schulen.',
            'يرسل المطوّرون أطفالهم إلى مدارس بلا شاشات.',
          ),
          Phrase(
            'Rote Punkte erzeugen künstliche Dringlichkeit.',
            'النقاط الحمراء تخلق استعجالاً مصطنعاً.',
          ),
          Phrase(
            'Muße lässt sich nicht in Klicks umrechnen.',
            'لا يمكن تحويل وقت الراحة إلى نقرات.',
          ),
          Phrase(
            'Nach einer Woche Funkstille kehrte meine Geduld zurück.',
            'بعد أسبوع من الصمت الرقمي عاد إليّ صبري.',
          ),
        ],
        questions: [
          Phrase(
            'Wovon lassen Sie sich am leichtesten ablenken?',
            'ما الذي يلهيك بسهولة؟',
          ),
          Phrase(
            'Wann waren Sie zuletzt völlig in etwas versunken?',
            'متى كنت آخر مرّة غارقاً تماماً في شيء؟',
          ),
          Phrase(
            'Trägt ein Entwickler moralische Schuld an der Sucht anderer?',
            'هل يتحمّل المطوّر ذنباً أخلاقياً في إدمان الآخرين؟',
          ),
          Phrase(
            'Welche Gewohnheit schützt Ihre Konzentration?',
            'أي عادة تحمي تركيزك؟',
          ),
          Phrase(
            'Wie viel ist Ihnen eine ungestörte Stunde wert?',
            'كم تساوي عندك ساعة بلا إزعاج؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-night-shift-science',
    titleGerman: 'Zur falschen Zeit wach',
    title: 'مستيقظ في الوقت الخطأ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schlafforscher Thiel',
            'Jugendliche um acht Uhr Vokabeln abzufragen ist, als weckte man Sie um vier.',
            'أن تسأل المراهقين عن الكلمات في الثامنة كأنك توقظ نفسك في الرابعة.',
          ),
          DialogueLine(
            'Frau Ben Amor',
            'Ich sehe die müden Gesichter täglich. Ihre Daten bestreite ich gar nicht.',
            'أرى الوجوه المتعبة كل يوم. ولا أنكر بياناتك أبداً.',
          ),
          DialogueLine(
            'Schlafforscher Thiel',
            'Weshalb beginnt der Unterricht dann nicht um neun?',
            'لماذا لا تبدأ الدروس إذن في التاسعة؟',
          ),
          DialogueLine(
            'Frau Ben Amor',
            'Weil der Schulbus danach die Grundschüler fährt, und weil Eltern um halb acht zur Arbeit müssen.',
            'لأن حافلة المدرسة تنقل بعدها تلاميذ الابتدائي، ولأن على الأولياء أن يذهبوا إلى العمل في السابعة والنصف.',
          ),
          DialogueLine(
            'Schlafforscher Thiel',
            'Immer scheitert die Vernunft am Fahrplan.',
            'دائماً يفشل المنطق أمام جدول المواصلات.',
          ),
          DialogueLine(
            'Frau Ben Amor',
            'Lachen Sie nicht, so ist es. Aber für die Oberstufe ließe sich eine Gleitzeit einrichten.',
            'لا تضحك، هذا هو الواقع. لكن يمكن للصفوف العليا اعتماد وقت بداية مرن.',
          ),
          DialogueLine(
            'Schlafforscher Thiel',
            'Das wäre ein Anfang. Dürfte ich die Umstellung wissenschaftlich begleiten?',
            'تكون هذه بداية. هل يمكنني أن أتابع التغيير علمياً؟',
          ),
          DialogueLine(
            'Frau Ben Amor',
            'Unter der Voraussetzung, dass Sie meinem Kollegium die erste Stunde am Montag übernehmen.',
            'بشرط أن تأخذ أنت الحصّة الأولى يوم الاثنين مكان أساتذتي.',
          ),
        ],
        phrases: [
          Phrase(
            'Eulen und Lerchen lassen sich nicht umerziehen.',
            'لا يمكن تغيير طبع من يسهر ومن يستيقظ مبكراً.',
          ),
          Phrase(
            'Schichtarbeit erhöht nachweislich das Herzrisiko.',
            'ثبت أن العمل بالمناوبة يزيد خطر أمراض القلب.',
          ),
          Phrase(
            'Wer früh aufsteht, gilt zu Unrecht als fleißiger.',
            'يُعتبر من ينهض باكراً أكثر اجتهاداً من غير حقّ.',
          ),
          Phrase(
            'Ein kurzer Mittagsschlaf steigert die Merkfähigkeit.',
            'قيلولة قصيرة تقوّي الذاكرة.',
          ),
          Phrase(
            'Das blaue Licht der Bildschirme überlistet die innere Uhr.',
            'يخدع الضوء الأزرق للشاشات الساعة الداخلية.',
          ),
          Phrase(
            'Die Zeitumstellung bringt mich tagelang aus dem Takt.',
            'يربكني تغيير الساعة أياماً.',
          ),
          Phrase(
            'Übermüdete Chirurgen machen folgenschwere Fehler.',
            'يرتكب الجرّاحون المرهقون أخطاء خطيرة.',
          ),
          Phrase(
            'In den Stunden vor Mitternacht schreibe ich am besten.',
            'أكتب أفضل ما أكتب في الساعات التي قبل منتصف الليل.',
          ),
          Phrase(
            'Schlafmangel wird vielerorts als Ausweis von Wichtigkeit getragen.',
            'قلّة النوم يعتبرها كثيرون دليلاً على الأهمّية.',
          ),
          Phrase(
            'Der Körper verzeiht vieles, vergisst aber wenig.',
            'يسامح الجسم في أشياء كثيرة لكنه لا ينسى إلا القليل.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie eher ein Morgen- oder ein Nachtmensch?',
            'هل أنت من أهل الصباح أم من أهل الليل؟',
          ),
          Phrase(
            'Wann sollte die Schule Ihrer Meinung nach anfangen?',
            'متى ينبغي أن تبدأ المدرسة في رأيك؟',
          ),
          Phrase(
            'Wie ließen sich Arbeitszeiten dem Biorhythmus anpassen?',
            'كيف يمكن أن تتلاءم أوقات العمل مع الساعة البيولوجية؟',
          ),
          Phrase(
            'Was opfern Sie, wenn Ihnen die Zeit fehlt?',
            'بماذا تضحّي عندما ينقصك الوقت؟',
          ),
          Phrase(
            'Welche Schlafgewohnheiten kennen Sie aus anderen Ländern?',
            'أي عادات نوم تعرفها من بلدان أخرى؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-compulsory-voting',
    titleGerman: 'Wählen als Pflicht?',
    title: 'التصويت واجباً؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Politologe Garbe',
            'Bei der letzten Kommunalwahl blieben sechs von zehn Bürgern zu Hause. Das höhlt die Demokratie aus.',
            'في آخر انتخابات بلدية بقي ستة من كل عشرة مواطنين في البيت. هذا يفرّغ الديمقراطية من محتواها.',
          ),
          DialogueLine(
            'Frau Mokni',
            'Nichtwählen kann auch eine Aussage sein. Wollen Sie die verbieten?',
            'عدم التصويت قد يكون موقفاً أيضاً. هل تريد أن تمنعه؟',
          ),
          DialogueLine(
            'Politologe Garbe',
            'Man dürfte ja weiterhin einen leeren Zettel abgeben. Verlangt würde lediglich der Gang ins Wahllokal.',
            'يبقى مسموحاً تقديم ورقة فارغة. المطلوب هو الذهاب إلى مركز الاقتراع فقط.',
          ),
          DialogueLine(
            'Frau Mokni',
            'Und wer nicht erscheint, zahlt eine Strafe? Das träfe vor allem Menschen in prekären Verhältnissen.',
            'ومن لا يحضر يدفع غرامة؟ هذا يصيب خاصة من يعيشون في ظروف صعبة.',
          ),
          DialogueLine(
            'Politologe Garbe',
            'Gerade deren Interessen werden heute übergangen, weil Parteien auf ihre Stimmen nicht angewiesen sind.',
            'مصالح هؤلاء بالذات تُتجاهل اليوم لأن الأحزاب لا تحتاج إلى أصواتهم.',
          ),
          DialogueLine(
            'Frau Mokni',
            'Das leuchtet mir ein. Nur bekämpfen Sie damit das Fernbleiben und nicht die Enttäuschung, aus der es entsteht.',
            'هذا منطقي. لكنك تحارب بذلك الغياب لا الخيبة التي ينشأ منها.',
          ),
          DialogueLine(
            'Politologe Garbe',
            'Woran ließe sich denn bei der Enttäuschung ansetzen?',
            'وكيف يمكن أن نعالج الخيبة إذن؟',
          ),
          DialogueLine(
            'Frau Mokni',
            'An Orten, an denen Leute erleben, dass ihr Wort etwas ändert. Bürgerräte etwa, per Los besetzt.',
            'بأماكن يرى فيها الناس أن كلمتهم تغيّر شيئاً. مجالس مواطنين مثلاً يُختار أعضاؤها بالقرعة.',
          ),
        ],
        phrases: [
          Phrase(
            'Briefwahl erleichtert die Teilnahme erheblich.',
            'يسهّل التصويت بالبريد المشاركة كثيراً.',
          ),
          Phrase(
            'Eine hohe Beteiligung sagt wenig über die Qualität der Debatte.',
            'المشاركة العالية لا تقول الكثير عن مستوى النقاش.',
          ),
          Phrase(
            'Meine Großmutter durfte erst mit vierundvierzig zum ersten Mal wählen.',
            'لم يُسمح لجدّتي بالتصويت لأول مرّة إلا في الرابعة والأربعين.',
          ),
          Phrase(
            'In Belgien besteht die Pflicht seit dem neunzehnten Jahrhundert.',
            'هذا الواجب موجود في بلجيكا منذ القرن التاسع عشر.',
          ),
          Phrase(
            'Aus Protest Extreme zu wählen halte ich für verantwortungslos.',
            'أرى أن اختيار المتطرّفين احتجاجاً أمر غير مسؤول.',
          ),
          Phrase(
            'Wahlprogramme liest kaum jemand von Anfang bis Ende.',
            'لا يكاد أحد يقرأ البرامج الانتخابية من أولها إلى آخرها.',
          ),
          Phrase(
            'Eine Stimme mehr hätte damals den Ausschlag gegeben.',
            'كان صوت واحد آخر سيحسم الأمر آنذاك.',
          ),
          Phrase(
            'Bürgerpflichten geraten zunehmend in Vergessenheit.',
            'واجبات المواطن تُنسى أكثر فأكثر.',
          ),
          Phrase(
            'Ich fühle mich von keiner Partei mehr angesprochen.',
            'لم يعد أي حزب يخاطبني.',
          ),
          Phrase(
            'Politische Bildung müsste lange vor der Volljährigkeit beginnen.',
            'يجب أن يبدأ التثقيف السياسي قبل سنّ الرشد بكثير.',
          ),
        ],
        questions: [
          Phrase(
            'Was hält Menschen Ihrer Beobachtung nach vom Wählen ab?',
            'ما الذي يمنع الناس من التصويت حسب ملاحظتك؟',
          ),
          Phrase(
            'Welche Pflichten hat ein Bürger gegenüber dem Gemeinwesen?',
            'أي واجبات على المواطن تجاه المجتمع؟',
          ),
          Phrase(
            'Sollten dauerhaft hier lebende Ausländer wählen dürfen?',
            'هل ينبغي أن يُسمح بالتصويت للأجانب المقيمين هنا دائماً؟',
          ),
          Phrase(
            'Können Losverfahren gerechter sein als Wahlen?',
            'هل يمكن أن تكون القرعة أعدل من الانتخابات؟',
          ),
          Phrase(
            'Wie bilden Sie sich eine politische Meinung?',
            'كيف تكوّن رأياً سياسياً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-lay-judge',
    titleGerman: 'Als Schöffin vor Gericht',
    title: 'قاضية شعبية في المحكمة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Richter Amelung',
            'Sie wirken nachdenklich. Lässt Sie der Fall von heute Vormittag nicht los?',
            'تبدين مستغرقة في التفكير. هل ما زالت قضية هذا الصباح تشغلك؟',
          ),
          DialogueLine(
            'Frau Hammami',
            'Der Angeklagte hat gestanden, und trotzdem kommt mir die Strafe unverhältnismäßig vor.',
            'اعترف المتّهم، ومع ذلك تبدو لي العقوبة غير متناسبة.',
          ),
          DialogueLine(
            'Richter Amelung',
            'Das Gesetz lässt uns einen Rahmen, keinen beliebigen Spielraum. Was hätten Sie berücksichtigt?',
            'يعطينا القانون إطاراً لا حرية مطلقة. ماذا كنت ستأخذين في الاعتبار؟',
          ),
          DialogueLine(
            'Frau Hammami',
            'Dass er seit einem Jahr trocken ist und den Schaden abstottert. Davon war kaum die Rede.',
            'أنه توقّف عن الشرب منذ سنة ويدفع ثمن الضرر بالتقسيط. لم يكد أحد يذكر ذلك.',
          ),
          DialogueLine(
            'Richter Amelung',
            'Dann bringen Sie es in der Beratung vor. Ihre Stimme zählt genauso viel wie meine.',
            'إذن اذكري ذلك في المداولة. صوتك يساوي صوتي تماماً.',
          ),
          DialogueLine(
            'Frau Hammami',
            'Mit Verlaub, wer widerspricht schon einem Richter mit dreißig Dienstjahren?',
            'مع احترامي، من يجرؤ على مخالفة قاضٍ له ثلاثون سنة في العمل؟',
          ),
          DialogueLine(
            'Richter Amelung',
            'Deshalb äußere ich mich stets als Letzter. Laien sehen bisweilen, wofür wir betriebsblind geworden sind.',
            'لهذا أتكلّم دائماً في الأخير. يرى غير المختصّين أحياناً ما لم نعد نراه من كثرة العادة.',
          ),
          DialogueLine(
            'Frau Hammami',
            'Dann sage ich es nach der Mittagspause, bevor mich der Mut verlässt.',
            'إذن أقول ذلك بعد استراحة الغداء، قبل أن تذهب شجاعتي.',
          ),
        ],
        phrases: [
          Phrase(
            'Im Zweifel ist zugunsten des Angeklagten zu entscheiden.',
            'عند الشكّ يجب الحكم لصالح المتّهم.',
          ),
          Phrase(
            'Recht haben und recht bekommen sind zweierlei.',
            'أن تكون على حقّ وأن تحصل على حقّك أمران مختلفان.',
          ),
          Phrase(
            'Die Zeugin verstrickte sich zusehends in Widersprüche.',
            'وقعت الشاهدة أكثر فأكثر في التناقض.',
          ),
          Phrase(
            'Zur Verschwiegenheit bin ich auch gegenüber meinem Mann verpflichtet.',
            'أنا ملزمة بالكتمان حتى أمام زوجي.',
          ),
          Phrase(
            'Milde ist kein Zeichen von Naivität.',
            'الرحمة ليست علامة سذاجة.',
          ),
          Phrase(
            'Das Opfer wünschte sich vor allem eine Entschuldigung.',
            'كانت الضحية تتمنّى قبل كل شيء اعتذاراً.',
          ),
          Phrase(
            'Das Verfahren zog sich über neun Verhandlungstage hin.',
            'امتدّت القضية على تسعة أيام من الجلسات.',
          ),
          Phrase(
            'Eine Geldstrafe trifft Vermögende kaum.',
            'لا تكاد الغرامة تؤثّر في الأغنياء.',
          ),
          Phrase(
            'Gegen das Urteil wurde Berufung eingelegt.',
            'استُؤنف الحكم.',
          ),
          Phrase(
            'Robe und Ritual verleihen der Entscheidung Gewicht.',
            'الرداء والمراسم تعطي القرار وزناً.',
          ),
        ],
        questions: [
          Phrase(
            'Trauen Sie sich zu, über andere Menschen zu urteilen?',
            'هل ترى نفسك قادراً على الحكم على الآخرين؟',
          ),
          Phrase(
            'Was wiegt vor Gericht mehr: die Tat oder ihre Vorgeschichte?',
            'ما الأثقل في المحكمة: الفعل أم ما سبقه؟',
          ),
          Phrase(
            'Wie wird in Ihrem Herkunftsland Recht gesprochen?',
            'كيف يعمل القضاء في بلدك الأصلي؟',
          ),
          Phrase(
            'Kann ein Urteil rechtmäßig und dennoch ungerecht sein?',
            'هل يمكن أن يكون الحكم قانونياً وظالماً في الوقت نفسه؟',
          ),
          Phrase(
            'Welche Strafe hält Menschen wirklich von Taten ab?',
            'أي عقوبة تمنع الناس فعلاً من الجرائم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-integration-debate',
    titleGerman: 'Wann gehört man dazu?',
    title: 'متى يصبح الإنسان واحداً منهم؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Talkgast Ruprecht',
            'Wer hier leben möchte, muss sich anpassen. Das wird man doch noch sagen dürfen.',
            'من يريد أن يعيش هنا عليه أن يتأقلم. لا يزال مسموحاً أن نقول ذلك.',
          ),
          DialogueLine(
            'Frau Dr. Ayadi',
            'Sie dürfen es, sonst säßen Sie nicht hier. Mich interessiert, woran genau ich mich anzupassen habe.',
            'مسموح لك، وإلا لما جلست هنا. يهمّني أن أعرف مع ماذا عليّ أن أتأقلم بالضبط.',
          ),
          DialogueLine(
            'Talkgast Ruprecht',
            'An unsere Werte, unsere Sprache, unsere Umgangsformen.',
            'مع قيمنا ولغتنا وأسلوب تعاملنا.',
          ),
          DialogueLine(
            'Frau Dr. Ayadi',
            'Die Sprache spreche ich, wie Sie hören. Bei den Werten nennen Sie das Grundgesetz, und das gilt für uns beide.',
            'اللغة أتكلّمها كما تسمع. أمّا القيم فأنت تقصد الدستور، وهو يسري علينا نحن الاثنين.',
          ),
          DialogueLine(
            'Talkgast Ruprecht',
            'Bei Ihnen gelingt es offensichtlich. Es gibt aber auch andere Fälle.',
            'عندك نجح الأمر على ما يبدو. لكن هناك حالات أخرى.',
          ),
          DialogueLine(
            'Frau Dr. Ayadi',
            'Seit fünfunddreißig Jahren werde ich gefragt, woher ich wirklich komme. Auch Zugehörigkeit braucht zwei Seiten.',
            'منذ خمس وثلاثين سنة يسألني الناس من أين أنا حقاً. الانتماء أيضاً يحتاج إلى طرفين.',
          ),
          DialogueLine(
            'Talkgast Ruprecht',
            'Und die Frage empfinden Sie als verletzend? Sie ist doch meistens freundlich gemeint.',
            'وهل ترين السؤال جارحاً؟ نيّته حسنة في الغالب.',
          ),
          DialogueLine(
            'Frau Dr. Ayadi',
            'Einmal gestellt, ist sie Interesse. Zum tausendsten Mal gestellt, ist sie ein Zaun.',
            'إذا طُرح مرّة فهو اهتمام. وإذا طُرح للمرّة الألف فهو سياج.',
          ),
        ],
        phrases: [
          Phrase(
            'Ohne Arbeitserlaubnis bleibt Teilhabe ein leeres Wort.',
            'بلا رخصة عمل تبقى المشاركة كلمة فارغة.',
          ),
          Phrase(
            'Parallelwelten existieren auch in Villenvierteln.',
            'العوالم المنعزلة موجودة حتى في أحياء الأثرياء.',
          ),
          Phrase(
            'Ein Akzent verrät Herkunft, nicht Kompetenz.',
            'اللهجة تكشف الأصل لا الكفاءة.',
          ),
          Phrase(
            'Zwei Heimaten zu haben ist kein Verrat an einer von beiden.',
            'أن يكون لك وطنان ليس خيانة لأحدهما.',
          ),
          Phrase(
            'Einbürgerung setzt inzwischen einen Test voraus.',
            'صار الحصول على الجنسية يشترط اختباراً.',
          ),
          Phrase(
            'Patenschaften haben mehr bewirkt als jedes Programm.',
            'كان للمرافقة الشخصية أثر أكبر من أي برنامج.',
          ),
          Phrase(
            'Verallgemeinerungen vergiften jede Diskussion.',
            'التعميم يسمّم كل نقاش.',
          ),
          Phrase(
            'In der Kleingartenkolonie waren wir die ersten Ausländer.',
            'كنّا أول أجانب في مستعمرة الحدائق الصغيرة.',
          ),
          Phrase(
            'Man wird erst im Rückblick gewahr, wie sehr man sich verändert hat.',
            'لا يدرك الإنسان كم تغيّر إلا عندما ينظر إلى الوراء.',
          ),
          Phrase(
            'Erfolgsgeschichten schaffen es selten in die Schlagzeilen.',
            'نادراً ما تصل قصص النجاح إلى العناوين.',
          ),
        ],
        questions: [
          Phrase(
            'In welchen Momenten fühlen Sie sich zugehörig?',
            'في أي لحظات تشعر بالانتماء؟',
          ),
          Phrase(
            'Was hat Ihnen beim Ankommen in einem neuen Land geholfen?',
            'ماذا ساعدك على الاستقرار في بلد جديد؟',
          ),
          Phrase(
            'Welchen Anteil trägt die Mehrheitsgesellschaft am Gelingen?',
            'ما دور مجتمع الأغلبية في النجاح؟',
          ),
          Phrase(
            'Welche Bräuche würden Sie niemals aufgeben?',
            'أي عادات لا تتخلّى عنها أبداً؟',
          ),
          Phrase(
            'Wie reagieren Sie auf gut gemeinte, aber unpassende Fragen?',
            'كيف تردّ على أسئلة نيّتها حسنة لكنها غير مناسبة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-dual-citizenship',
    titleGerman: 'Zwei Pässe, zwei Loyalitäten?',
    title: 'جوازان وولاءان؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Onkel Reinhold',
            'Herzlichen Glückwunsch zum neuen Pass! Und den alten gibst du nun ab?',
            'مبروك جوازك الجديد! والآن تسلّم القديم؟',
          ),
          DialogueLine(
            'Iskander',
            'Nein, seit der Reform darf ich beide behalten.',
            'لا، منذ الإصلاح يحقّ لي أن أحتفظ بالاثنين.',
          ),
          DialogueLine(
            'Onkel Reinhold',
            'Man kann nicht auf zwei Hochzeiten tanzen, hat mein Vater immer gesagt.',
            'كان أبي يقول دائماً: لا يمكن أن ترقص في عرسين.',
          ),
          DialogueLine(
            'Iskander',
            'Dein Vater liebte aber seine Mutter und seine Frau, ohne sich entscheiden zu müssen.',
            'لكن أباك أحبّ أمّه وزوجته من دون أن يضطرّ إلى الاختيار.',
          ),
          DialogueLine(
            'Onkel Reinhold',
            'Gut pariert! Und wenn eure Fußballmannschaften gegeneinander antreten?',
            'ردّ ذكي! وإذا لعب المنتخبان أحدهما ضدّ الآخر؟',
          ),
          DialogueLine(
            'Iskander',
            'Dann gewinne ich in jedem Fall. Ernsthaft: Mit dem alten Pass kann ich meine Eltern pflegen, ohne ein Visum zu beantragen.',
            'عندها أربح في كل الأحوال. وبجدّ: بالجواز القديم أستطيع أن أعتني بوالديّ بلا تأشيرة.',
          ),
          DialogueLine(
            'Onkel Reinhold',
            'Daran habe ich nicht gedacht. Und was ändert der neue für dich?',
            'لم أفكّر في ذلك. وماذا يغيّر الجديد لك؟',
          ),
          DialogueLine(
            'Iskander',
            'Ich darf mitbestimmen. Nach neunzehn Jahren Steuern fühlt sich das überfällig an.',
            'يحقّ لي أن أشارك في القرار. بعد تسع عشرة سنة من الضرائب أشعر أن الأمر تأخّر كثيراً.',
          ),
        ],
        phrases: [
          Phrase(
            'Beim Schwur auf die Verfassung zitterte meine Stimme.',
            'ارتعش صوتي عند أداء القسم على الدستور.',
          ),
          Phrase(
            'Identität ist kein Kuchen, den man aufteilen muss.',
            'الهوية ليست كعكة يجب أن نقسمها.',
          ),
          Phrase(
            'Manche Staaten erkennen den Verzicht gar nicht an.',
            'بعض الدول لا تعترف أصلاً بالتخلّي عن الجنسية.',
          ),
          Phrase(
            'Kinder binationaler Paare mussten sich früher entscheiden.',
            'كان على أبناء الأزواج من جنسيتين أن يختاروا في الماضي.',
          ),
          Phrase(
            'Papiere allein machen niemanden zum Nachbarn.',
            'الأوراق وحدها لا تجعل من أحد جاراً.',
          ),
          Phrase(
            'Im Konfliktfall können beide Länder den Wehrdienst verlangen.',
            'عند النزاع يستطيع البلدان طلب الخدمة العسكرية.',
          ),
          Phrase(
            'Die Urkunde hängt gerahmt über dem Klavier.',
            'الشهادة معلّقة في إطار فوق البيانو.',
          ),
          Phrase(
            'Heimatverbundenheit bemisst sich nicht nach Stempeln.',
            'لا يُقاس حبّ الوطن بالأختام.',
          ),
          Phrase(
            'Bürokratisch war der Weg eine Zumutung.',
            'كان الطريق إدارياً مرهقاً جداً.',
          ),
          Phrase(
            'Sein Fernweh und sein Heimweh halten sich die Waage.',
            'شوقه إلى السفر وحنينه إلى الوطن متساويان.',
          ),
        ],
        questions: [
          Phrase(
            'Was bedeutet Ihnen Ihre Staatsangehörigkeit?',
            'ماذا تعني لك جنسيتك؟',
          ),
          Phrase(
            'Lässt sich Loyalität gegenüber mehreren Ländern vereinbaren?',
            'هل يمكن الجمع بين الولاء لعدّة بلدان؟',
          ),
          Phrase(
            'Welche Rechte sollte jeder unabhängig vom Pass haben?',
            'أي حقوق ينبغي أن تكون للجميع بغضّ النظر عن الجواز؟',
          ),
          Phrase(
            'Wann sollte jemand die Staatsangehörigkeit erhalten können?',
            'متى ينبغي أن يستطيع الإنسان الحصول على الجنسية؟',
          ),
          Phrase(
            'Wie stark prägt ein Pass die Chancen im Leben?',
            'إلى أي حدّ يحدّد الجواز فرص الإنسان في الحياة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-civil-disobedience',
    titleGerman: 'Darf man Gesetze brechen?',
    title: 'هل يجوز خرق القانون؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Staatsanwältin Korn',
            'Eine Autobahn zu blockieren ist kein Kavaliersdelikt. Dahinter stand ein Rettungswagen.',
            'إغلاق طريق سريع ليس مخالفة بسيطة. كانت خلفكم سيارة إسعاف.',
          ),
          DialogueLine(
            'Ghassen',
            'Für den haben wir sofort eine Gasse gebildet. Verharmlosen will ich trotzdem nichts, ich nehme die Strafe auf mich.',
            'فتحنا له ممرّاً فوراً. لكني لا أريد أن أهوّن الأمر، وأقبل العقوبة.',
          ),
          DialogueLine(
            'Staatsanwältin Korn',
            'Das unterscheidet dich von manch anderem. Aber wozu gibt es Wahlen, Petitionen, Gerichte?',
            'هذا يميّزك عن غيرك. لكن لماذا توجد انتخابات وعرائض ومحاكم؟',
          ),
          DialogueLine(
            'Ghassen',
            'All das haben wir jahrelang ausgeschöpft. Auch das Frauenwahlrecht wurde nicht durch höfliche Briefe errungen.',
            'استعملنا كل ذلك سنوات. وحقّ المرأة في التصويت لم يُنتزع أيضاً برسائل مهذّبة.',
          ),
          DialogueLine(
            'Staatsanwältin Korn',
            'Und wenn morgen Leute mit völlig anderen Zielen dieselben Mittel wählen? Billigst du es denen auch zu?',
            'وإذا اختار غداً ناس لهم أهداف أخرى تماماً الوسائل نفسها؟ هل تعطيهم هذا الحقّ أيضاً؟',
          ),
          DialogueLine(
            'Ghassen',
            'Das ist die schwierigste Frage. Entscheidend wäre für mich, ob sie gewaltfrei bleiben und für die Rechte aller eintreten.',
            'هذا أصعب سؤال. المهمّ عندي أن يبقوا سلميين وأن يدافعوا عن حقوق الجميع.',
          ),
          DialogueLine(
            'Staatsanwältin Korn',
            'Wer legt fest, was die Rechte aller sind?',
            'ومن يحدّد ما حقوق الجميع؟',
          ),
          DialogueLine(
            'Ghassen',
            'Eben darüber muss öffentlich gestritten werden. Manchmal braucht es einen Störenfried, damit der Streit beginnt.',
            'في هذا بالضبط يجب أن نتجادل علناً. وأحياناً نحتاج إلى من يزعج حتى يبدأ النقاش.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Zweck heiligt eben nicht jedes Mittel.',
            'الغاية لا تبرّر كل وسيلة.',
          ),
          Phrase(
            'Unrecht kann durchaus die Form eines Gesetzes haben.',
            'يمكن أن يكون الظلم في شكل قانون.',
          ),
          Phrase(
            'Pendler verloren bald jedes Verständnis für den Protest.',
            'فقد المتنقّلون إلى العمل بسرعة كل تفهّم للاحتجاج.',
          ),
          Phrase(
            'Der Richter sprach von achtenswerten Motiven.',
            'تحدّث القاضي عن دوافع تستحقّ الاحترام.',
          ),
          Phrase(
            'Aufmerksamkeit ist noch lange keine Zustimmung.',
            'الانتباه ليس موافقة أبداً.',
          ),
          Phrase(
            'Rosa Parks blieb einfach sitzen.',
            'روزا باركس بقيت جالسة في مكانها لا أكثر.',
          ),
          Phrase(
            'Eine Demokratie muss Störungen aushalten.',
            'على الديمقراطية أن تتحمّل الإزعاج.',
          ),
          Phrase(
            'Das Gewaltmonopol des Staates steht nicht zur Disposition.',
            'احتكار الدولة لاستعمال القوّة ليس موضوع نقاش.',
          ),
          Phrase(
            'Seine Tochter schämt sich nicht für ihn, sie bewundert ihn.',
            'ابنته لا تخجل منه، بل تعجب به.',
          ),
          Phrase(
            'Vor laufender Kamera wurde er unsanft abgeführt.',
            'أُخذ بخشونة أمام الكاميرات.',
          ),
        ],
        questions: [
          Phrase(
            'Für welche Überzeugung würden Sie eine Strafe riskieren?',
            'من أجل أي قناعة تخاطر بعقوبة؟',
          ),
          Phrase(
            'Welche Protestformen halten Sie für wirkungsvoll?',
            'أي أشكال احتجاج تراها فعّالة؟',
          ),
          Phrase(
            'Wo verläuft die Grenze zwischen Protest und Nötigung?',
            'أين الحدّ بين الاحتجاج والإكراه؟',
          ),
          Phrase(
            'Gibt es eine Pflicht, sich Unrecht zu widersetzen?',
            'هل هناك واجب مقاومة الظلم؟',
          ),
          Phrase(
            'Welche Bewegung hat in Ihrem Land etwas verändert?',
            'أي حركة غيّرت شيئاً في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-colonial-loot',
    titleGerman: 'Wem gehört die Maske?',
    title: 'لمن هذا القناع؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Museumsdirektor Elsner',
            'Wir haben diese Maske über hundert Jahre lang sorgfältig bewahrt und erforscht.',
            'حافظنا على هذا القناع ودرسناه بعناية أكثر من مئة سنة.',
          ),
          DialogueLine(
            'Frau Dr. Diallo',
            'Dafür danke ich Ihnen. In den Unterlagen steht allerdings auch, wie sie hierhergelangt ist.',
            'أشكركم على ذلك. لكن الوثائق تقول أيضاً كيف وصل إلى هنا.',
          ),
          DialogueLine(
            'Museumsdirektor Elsner',
            'Laut Inventar war es ein Geschenk des Dorfältesten.',
            'حسب السجلّ كان هدية من شيخ القرية.',
          ),
          DialogueLine(
            'Frau Dr. Diallo',
            'Eine Woche, nachdem Soldaten das Nachbardorf niedergebrannt hatten. Unter solchen Umständen verschenkt man vieles.',
            'بعد أسبوع من إحراق الجنود القرية المجاورة. في مثل هذه الظروف يهدي الإنسان أشياء كثيرة.',
          ),
          DialogueLine(
            'Museumsdirektor Elsner',
            'Dieser Zusammenhang war mir in seiner Deutlichkeit nicht bewusst.',
            'لم أكن أعي هذه الصلة بهذا الوضوح.',
          ),
          DialogueLine(
            'Frau Dr. Diallo',
            'Für Sie ist sie ein Exponat. Für uns fehlt seit vier Generationen etwas bei jeder Zeremonie.',
            'هو عندكم قطعة معروضة. أمّا نحن فينقصنا شيء في كل احتفال منذ أربعة أجيال.',
          ),
          DialogueLine(
            'Museumsdirektor Elsner',
            'Und wenn wir sie zurückgeben und eine Nachbildung zeigen, mit der ganzen Geschichte dazu?',
            'وماذا لو أعدناه وعرضنا نسخة منه مع القصّة كلّها؟',
          ),
          DialogueLine(
            'Frau Dr. Diallo',
            'Dann lernten Ihre Besucher vermutlich mehr als bisher. Und ich lüde Sie zur nächsten Zeremonie ein.',
            'عندها يتعلّم زوّاركم على الأرجح أكثر مما مضى. وأدعوكم أنا إلى الاحتفال القادم.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Herkunft vieler Stücke ist bis heute ungeklärt.',
            'أصل كثير من القطع غير معروف حتى اليوم.',
          ),
          Phrase(
            'Dauerleihgaben sind bestenfalls eine Zwischenlösung.',
            'الإعارة الدائمة حلّ مؤقت في أفضل الأحوال.',
          ),
          Phrase(
            'Unwissenheit schützt nicht vor Verantwortung.',
            'الجهل لا يعفي من المسؤولية.',
          ),
          Phrase(
            'In den Depots lagern Zehntausende ungezeigter Objekte.',
            'تنام في المخازن عشرات الآلاف من القطع غير المعروضة.',
          ),
          Phrase(
            'Das Argument der besseren Lagerung klingt gönnerhaft.',
            'حجّة التخزين الأفضل تبدو متعالية.',
          ),
          Phrase(
            'Ein Unrecht verjährt moralisch nie.',
            'الظلم لا يسقط أخلاقياً مع الزمن أبداً.',
          ),
          Phrase(
            'Schulklassen reagieren betroffen auf die neue Ausstellung.',
            'يتأثّر التلاميذ بالمعرض الجديد.',
          ),
          Phrase(
            'Gebeine von Menschen gehören nicht in Vitrinen.',
            'عظام البشر ليس مكانها في واجهات العرض.',
          ),
          Phrase(
            'Gemeinsame Forschungsteams schlagen Brücken.',
            'فرق البحث المشتركة تبني جسوراً.',
          ),
          Phrase(
            'Der Vertrag zur Rückführung wurde feierlich unterzeichnet.',
            'وُقّعت اتفاقية الإعادة في احتفال.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Gegenstände gehören Ihrer Meinung nach zurück in ihre Herkunftsländer?',
            'أي أشياء ينبغي أن تعود إلى بلدانها الأصلية في رأيك؟',
          ),
          Phrase(
            'Wie geht Ihr Land mit seiner Vergangenheit um?',
            'كيف يتعامل بلدك مع ماضيه؟',
          ),
          Phrase(
            'Kann ein Museum neutral erzählen?',
            'هل يستطيع المتحف أن يروي بحياد؟',
          ),
          Phrase(
            'Tragen Nachgeborene Verantwortung für früheres Unrecht?',
            'هل يتحمّل من وُلدوا لاحقاً مسؤولية ظلم الماضي؟',
          ),
          Phrase(
            'Welches Kulturgut Ihres Landes bedeutet Ihnen besonders viel?',
            'أي شيء من تراث بلدك له معنى خاص عندك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-memory-culture',
    titleGerman: 'Stolpersteine vor der Haustür',
    title: 'حجارة الذكرى أمام الباب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Hausverwalter Grote',
            'Gedenksteine schön und gut, aber muss das ausgerechnet vor unserem Eingang sein?',
            'أحجار التذكار شيء جيد، لكن هل يجب أن تكون أمام مدخلنا بالذات؟',
          ),
          DialogueLine(
            'Mariem',
            'Ja, denn genau hier hat Familie Rosenthal gewohnt. Im zweiten Stock, in Ihrer jetzigen Wohnung.',
            'نعم، لأن عائلة روزنتال سكنت هنا بالضبط. في الطابق الثاني، في شقّتك الحالية.',
          ),
          DialogueLine(
            'Hausverwalter Grote',
            'In meiner Wohnung? Davon hat mir nie jemand etwas erzählt.',
            'في شقّتي؟ لم يخبرني أحد بذلك أبداً.',
          ),
          DialogueLine(
            'Mariem',
            'Der jüngste Sohn hieß Emil und war neun. Im Schularchiv habe ich seine Zeichnungen gefunden.',
            'كان أصغر الأبناء اسمه إميل وعمره تسع سنوات. وجدت رسومه في أرشيف المدرسة.',
          ),
          DialogueLine(
            'Hausverwalter Grote',
            'So alt wie mein Enkel. Ich hatte gedacht, irgendwann müsse man einen Schlussstrich ziehen.',
            'في عمر حفيدي. كنت أظنّ أن علينا يوماً أن نغلق هذا الملفّ.',
          ),
          DialogueLine(
            'Mariem',
            'Diesen Satz höre ich oft. Aber einen Strich zieht nur, wer selbst keine Lücke in der Familie hat.',
            'أسمع هذه الجملة كثيراً. لكن لا يغلق الملفّ إلا من ليس في عائلته فراغ.',
          ),
          DialogueLine(
            'Hausverwalter Grote',
            'Wann findet die Verlegung statt?',
            'متى توضع الأحجار؟',
          ),
          DialogueLine(
            'Mariem',
            'Am neunten Oktober. Seine Nichte reist aus Haifa an. Vielleicht möchten Sie ihr die Wohnung zeigen?',
            'في التاسع من أكتوبر. تأتي ابنة أخيه من حيفا. ربّما تودّ أن تريها الشقّة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Namen berühren stärker als Zahlen.',
            'الأسماء تؤثّر أكثر من الأرقام.',
          ),
          Phrase(
            'Zeitzeugen gibt es bald keine mehr.',
            'قريباً لن يبقى شهود من ذلك الزمن.',
          ),
          Phrase(
            'Man muss sich hinabbeugen, um die Inschrift zu lesen.',
            'على الإنسان أن ينحني ليقرأ النقش.',
          ),
          Phrase(
            'Rituale können zur leeren Geste verkommen.',
            'قد تتحوّل الطقوس إلى حركات فارغة.',
          ),
          Phrase(
            'Schüler polieren die Messingplatten einmal im Jahr.',
            'يلمّع التلاميذ لوحات النحاس مرّة في السنة.',
          ),
          Phrase(
            'Schuld vererbt sich nicht, Verantwortung hingegen schon.',
            'الذنب لا يُورَّث، أمّا المسؤولية فنعم.',
          ),
          Phrase(
            'Im eigenen Familienalbum klafften auffällige Lücken.',
            'كانت في ألبوم العائلة فراغات لافتة.',
          ),
          Phrase(
            'Straßennamen erzählen, wen eine Gesellschaft ehrt.',
            'أسماء الشوارع تحكي من يكرّمه المجتمع.',
          ),
          Phrase(
            'Erinnern heißt, wachsam zu bleiben.',
            'التذكّر يعني أن نبقى يقظين.',
          ),
          Phrase(
            'Das Schweigen meines Großvaters sprach Bände.',
            'كان صمت جدّي يقول الكثير.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Ereignisse prägen das Gedächtnis Ihres Landes?',
            'أي أحداث شكّلت ذاكرة بلدك؟',
          ),
          Phrase(
            'Wie spricht man mit Kindern über dunkle Kapitel?',
            'كيف نتحدّث مع الأطفال عن الفصول المظلمة؟',
          ),
          Phrase(
            'Welches Denkmal hat Sie beeindruckt?',
            'أي نصب تذكاري أثّر فيك؟',
          ),
          Phrase(
            'Kann eine Gesellschaft zu viel zurückblicken?',
            'هل يمكن أن يكثر المجتمع من النظر إلى الوراء؟',
          ),
          Phrase(
            'Was wissen Sie über das Haus, in dem Sie wohnen?',
            'ماذا تعرف عن البيت الذي تسكن فيه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-social-year',
    titleGerman: 'Ein Pflichtjahr für alle?',
    title: 'سنة إلزامية للجميع؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Landrat Hübner',
            'Ein Jahr für die Gemeinschaft hat noch niemandem geschadet. Mich hat der Zivildienst geprägt.',
            'سنة من أجل المجتمع لم تضرّ أحداً قطّ. أنا شكّلتني الخدمة المدنية.',
          ),
          DialogueLine(
            'Eya',
            'Freiwillig ist das wunderbar. Aber nach zwei Pandemiejahren schulden ausgerechnet wir niemandem ein weiteres.',
            'تطوّعاً يكون ذلك رائعاً. لكن بعد سنتين من الجائحة لسنا نحن من يدين لأحد بسنة أخرى.',
          ),
          DialogueLine(
            'Landrat Hübner',
            'Gemeinsinn entsteht nicht von allein. In den Pflegeheimen fehlt es an jeder helfenden Hand.',
            'روح الجماعة لا تنشأ وحدها. ودور الرعاية تنقصها كل يد مساعدة.',
          ),
          DialogueLine(
            'Eya',
            'Dann bezahlen Sie die Fachkräfte besser, statt die Lücke mit Neunzehnjährigen zu stopfen.',
            'إذن ادفعوا للمختصّين أجراً أفضل بدل أن تسدّوا النقص بمن هم في التاسعة عشرة.',
          ),
          DialogueLine(
            'Landrat Hübner',
            'Das eine tun, ohne das andere zu lassen. Wo sonst begegnet ein Abiturient einem Obdachlosen?',
            'نفعل هذا ولا نترك ذاك. فأين يلتقي حامل البكالوريا بمشرّد؟',
          ),
          DialogueLine(
            'Eya',
            'Dieser Gedanke gefällt mir tatsächlich. Warum gilt er dann nicht auch für Fünfzigjährige?',
            'هذه الفكرة تعجبني فعلاً. لكن لماذا لا تسري على من هم في الخمسين أيضاً؟',
          ),
          DialogueLine(
            'Landrat Hübner',
            'Ein Pflichtjahr in der Lebensmitte? Das wäre revolutionär.',
            'سنة إلزامية في منتصف العمر؟ يكون ذلك ثورياً.',
          ),
          DialogueLine(
            'Eya',
            'Und gerecht. Machen Sie den Anfang, dann mache ich mit.',
            'وعادلاً. ابدأ أنت، وأنا أشارك.',
          ),
        ],
        phrases: [
          Phrase(
            'Zwang ist ein miserabler Lehrmeister der Hilfsbereitschaft.',
            'الإكراه معلّم سيّئ لحبّ المساعدة.',
          ),
          Phrase(
            'Im Hospiz habe ich gelernt zuzuhören.',
            'تعلّمت في دار رعاية المحتضرين أن أصغي.',
          ),
          Phrase(
            'Das Taschengeld reicht nicht einmal für die Miete.',
            'المصروف لا يكفي حتى للإيجار.',
          ),
          Phrase(
            'Rechtlich stehen dem hohe Hürden entgegen.',
            'هناك عوائق قانونية كبيرة أمام ذلك.',
          ),
          Phrase(
            'Ungelernte brauchen Anleitung, und die kostet Personal.',
            'غير المدرّبين يحتاجون إلى توجيه، والتوجيه يحتاج إلى موظّفين.',
          ),
          Phrase(
            'Orientierung nach der Schule täte vielen gut.',
            'يفيد كثيرين أن يجدوا توجيهاً بعد المدرسة.',
          ),
          Phrase(
            'Aus dem Lückenbüßer wurde ein leidenschaftlicher Erzieher.',
            'من كان يسدّ فراغاً صار مربّياً شغوفاً.',
          ),
          Phrase(
            'Anerkennung bei der Studienplatzvergabe wäre ein echter Anreiz.',
            'يكون احتساب ذلك عند توزيع مقاعد الجامعة حافزاً حقيقياً.',
          ),
          Phrase(
            'Der Alltag im Rettungswagen entzaubert jede Fernsehserie.',
            'الحياة اليومية في سيارة الإسعاف تزيل سحر كل مسلسل.',
          ),
          Phrase(
            'Generationen reden übereinander statt miteinander.',
            'تتحدّث الأجيال بعضها عن بعض بدل أن يتحدّث بعضها إلى بعض.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Erfahrung nach der Schule hat Sie geprägt?',
            'أي تجربة بعد المدرسة شكّلت شخصيتك؟',
          ),
          Phrase(
            'Darf der Staat Lebenszeit seiner Bürger beanspruchen?',
            'هل يحقّ للدولة أن تأخذ من عمر مواطنيها؟',
          ),
          Phrase(
            'Was hält eine Gesellschaft im Innersten zusammen?',
            'ما الذي يجمع المجتمع في أعماقه؟',
          ),
          Phrase(
            'In welcher Einrichtung würden Sie mitarbeiten wollen?',
            'في أي مؤسّسة تودّ أن تعمل؟',
          ),
          Phrase(
            'Wodurch unterscheidet sich Hilfe von Bevormundung?',
            'بماذا تختلف المساعدة عن فرض الوصاية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-first-generation',
    titleGerman: 'Als Erste in der Familie an der Uni',
    title: 'أول من يدخل الجامعة في العائلة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Kommilitonin Theres',
            'Du hast in der ganzen Sitzung kein Wort gesagt, dabei war dein Referat das klügste.',
            'لم تقل كلمة في الحصّة كلّها، مع أن عرضك كان الأذكى.',
          ),
          DialogueLine(
            'Yassine',
            'Ich warte immer darauf, dass jemand merkt, dass ich hier nicht hingehöre.',
            'أنتظر دائماً أن ينتبه أحد إلى أن مكاني ليس هنا.',
          ),
          DialogueLine(
            'Kommilitonin Theres',
            'Wieso solltest du nicht hierhergehören?',
            'ولماذا لا يكون مكانك هنا؟',
          ),
          DialogueLine(
            'Yassine',
            'Bei euch zu Hause standen Bücherwände, bei uns der Werkzeugkasten. Ich musste nachschlagen, was eine Sprechstunde ist.',
            'في بيتكم جدران من الكتب، وفي بيتنا صندوق أدوات. اضطررت أن أبحث عن معنى ساعة الاستقبال عند الأستاذ.',
          ),
          DialogueLine(
            'Kommilitonin Theres',
            'Mir ist nie aufgefallen, wie viel hier stillschweigend vorausgesetzt wird.',
            'لم ألاحظ قطّ كم من الأشياء يُفترض هنا أن الجميع يعرفها.',
          ),
          DialogueLine(
            'Yassine',
            'Zu Hause ist es nicht einfacher. Mein Vater fragt, wann ich endlich etwas Richtiges mache.',
            'وفي البيت ليس الأمر أسهل. يسألني أبي متى أفعل أخيراً شيئاً حقيقياً.',
          ),
          DialogueLine(
            'Kommilitonin Theres',
            'Hast du ihm jemals gezeigt, woran du arbeitest?',
            'هل أريته يوماً ما الذي تعمل عليه؟',
          ),
          DialogueLine(
            'Yassine',
            'Nein. Vielleicht traue ich ihm genauso wenig zu wie er meinem Studium. Das werde ich ändern.',
            'لا. ربّما أنا أيضاً لا أثق بفهمه كما لا يثق هو بدراستي. سأغيّر ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Der richtige Tonfall steht in keinem Lehrbuch.',
            'أسلوب الكلام المناسب لا يوجد في أي كتاب مدرسي.',
          ),
          Phrase(
            'Neben dem Studium arbeite ich nachts im Lager.',
            'أعمل ليلاً في المخزن إلى جانب الدراسة.',
          ),
          Phrase(
            'Aufstieg bedeutet auch, etwas zurückzulassen.',
            'الصعود يعني أيضاً أن نترك شيئاً وراءنا.',
          ),
          Phrase(
            'Unbezahlte Praktika sind ein Luxus für Wohlhabende.',
            'التدريب بلا أجر رفاهية للأغنياء.',
          ),
          Phrase(
            'Sie wechselt mühelos zwischen beiden Welten.',
            'تنتقل بسهولة بين العالمين.',
          ),
          Phrase(
            'Eine Dozentin mit ähnlichem Werdegang machte mir Mut.',
            'شجّعتني أستاذة لها مسار مشابه.',
          ),
          Phrase(
            'Beim Festessen wusste ich nicht, welche Gabel die richtige war.',
            'في العشاء الرسمي لم أعرف أي شوكة هي الصحيحة.',
          ),
          Phrase(
            'Intelligenz wird gern mit Eloquenz verwechselt.',
            'كثيراً ما يخلط الناس بين الذكاء وفصاحة اللسان.',
          ),
          Phrase(
            'Beim Abschluss weinte meine Mutter vor Stolz.',
            'بكت أمّي من الفخر يوم التخرّج.',
          ),
          Phrase(
            'Fragen zu stellen ist keine Schwäche, sondern Handwerk.',
            'طرح الأسئلة ليس ضعفاً بل هو من صميم العمل.',
          ),
        ],
        questions: [
          Phrase(
            'Wann haben Sie sich zuletzt fehl am Platz gefühlt?',
            'متى شعرت آخر مرّة أنك في غير مكانك؟',
          ),
          Phrase(
            'Welche ungeschriebenen Regeln mussten Sie erst lernen?',
            'أي قواعد غير مكتوبة كان عليك أن تتعلّمها؟',
          ),
          Phrase(
            'Wie stark beeinflusst das Elternhaus die Berufswahl?',
            'إلى أي حدّ يؤثّر بيت الأهل في اختيار المهنة؟',
          ),
          Phrase(
            'Was könnten Hochschulen tun, um Hemmschwellen abzubauen?',
            'ماذا تستطيع الجامعات أن تفعل لتزيل العوائق؟',
          ),
          Phrase(
            'Erklären Sie Ihren Eltern, was Sie beruflich machen?',
            'هل تشرح لوالديك ما تعمله؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-gender-language',
    titleGerman: 'Studierende oder Studenten?',
    title: 'لغة شاملة للجنسين؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Lektor Brinkmann',
            'Sternchen mitten im Wort! Einem Text so etwas anzutun widerstrebt mir zutiefst.',
            'نجمة في وسط الكلمة! يؤلمني كثيراً أن أفعل ذلك بنصّ.',
          ),
          DialogueLine(
            'Frau Labidi',
            'Schön finde ich es auch nicht immer. Aber wenn von „Ärzten“ die Rede ist, sieht kaum jemand eine Frau vor sich.',
            'أنا أيضاً لا أجده جميلاً دائماً. لكن عندما نتكلّم عن الأطباء بصيغة المذكّر لا يكاد أحد يتخيّل امرأة.',
          ),
          DialogueLine(
            'Lektor Brinkmann',
            'Grammatisches und biologisches Geschlecht sind doch zwei Paar Schuhe.',
            'الجنس النحوي والجنس البيولوجي أمران مختلفان.',
          ),
          DialogueLine(
            'Frau Labidi',
            'Theoretisch ja. In Experimenten zeigt sich allerdings, dass Formulierungen unsere Vorstellung lenken.',
            'نظرياً نعم. لكن التجارب تبيّن أن الصياغة توجّه تصوّرنا.',
          ),
          DialogueLine(
            'Lektor Brinkmann',
            'Und Leser mit geringen Deutschkenntnissen? Für die wird jeder Satz zum Hindernislauf.',
            'والقرّاء الذين يعرفون القليل من الألمانية؟ تصبح كل جملة عندهم سباق حواجز.',
          ),
          DialogueLine(
            'Frau Labidi',
            'Ein berechtigter Einwand, der mich selbst betrifft. Oft genügt schon eine neutrale Wendung wie „das Team“.',
            'اعتراض صحيح يخصّني أنا أيضاً. تكفي غالباً عبارة محايدة مثل «الفريق».',
          ),
          DialogueLine(
            'Lektor Brinkmann',
            'Damit könnte ich leben: neutral, wo möglich, beide Formen, wo nötig, und Sonderzeichen nur auf Wunsch des Autors.',
            'هذا أستطيع أن أقبله: صيغة محايدة إن أمكن، والصيغتان عند الحاجة، والعلامات الخاصة فقط إذا طلبها المؤلّف.',
          ),
          DialogueLine(
            'Frau Labidi',
            'Dann haben wir gerade in fünf Minuten geschafft, woran Talkshows seit Jahren scheitern.',
            'إذن أنجزنا في خمس دقائق ما تفشل فيه البرامج الحوارية منذ سنين.',
          ),
        ],
        phrases: [
          Phrase(
            'Sprache bildet Wirklichkeit ab und formt sie zugleich.',
            'اللغة تصف الواقع وتشكّله في الوقت نفسه.',
          ),
          Phrase(
            'Vorschriften beim Reden lösen reflexhaft Abwehr aus.',
            'فرض طريقة الكلام يثير الرفض تلقائياً.',
          ),
          Phrase(
            'Vorlesesoftware stolpert über die Zeichen.',
            'تتعثّر برامج القراءة الصوتية في العلامات.',
          ),
          Phrase(
            'Eine sprechbare Pause genügt manchen Moderatorinnen.',
            'تكفي بعض المذيعات وقفة قصيرة في النطق.',
          ),
          Phrase(
            'Lohnlücken schließen sich dadurch freilich nicht.',
            'لكن الفروق في الأجور لا تزول بذلك طبعاً.',
          ),
          Phrase(
            'Vor fünfzig Jahren löste die Anrede „Fräulein“ keinen Anstoß aus.',
            'قبل خمسين سنة لم يكن لقب «آنسة» يزعج أحداً.',
          ),
          Phrase(
            'Im Zweifel frage ich die Betroffenen selbst.',
            'عند الشكّ أسأل المعنيّين أنفسهم.',
          ),
          Phrase(
            'Die Debatte wird hitziger geführt, als sie es verdient.',
            'يدور النقاش بحدّة أكثر مما يستحقّ.',
          ),
          Phrase(
            'Respekt zeigt sich nicht allein in Endungen.',
            'الاحترام لا يظهر في نهايات الكلمات وحدها.',
          ),
          Phrase(
            'Amtliche Schreiben müssen vor allem verständlich sein.',
            'يجب أن تكون الرسائل الرسمية مفهومة قبل كل شيء.',
          ),
        ],
        questions: [
          Phrase(
            'Wie geht Ihre Muttersprache mit männlichen und weiblichen Formen um?',
            'كيف تتعامل لغتك الأم مع المذكّر والمؤنّث؟',
          ),
          Phrase(
            'Achten Sie auf Ihre Wortwahl, um niemanden auszuschließen?',
            'هل تنتبه إلى كلماتك حتى لا تستبعد أحداً؟',
          ),
          Phrase(
            'Welche Wörter sind zu Recht aus der Mode gekommen?',
            'أي كلمات اختفت من الاستعمال بحقّ؟',
          ),
          Phrase(
            'Wer entscheidet darüber, was als korrekt gilt?',
            'من يقرّر ما هو صحيح في اللغة؟',
          ),
          Phrase(
            'Lässt sich Denken durch Sprache verändern?',
            'هل يمكن تغيير التفكير عن طريق اللغة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-aging-society',
    titleGerman: 'Eine Gesellschaft wird älter',
    title: 'مجتمع يشيخ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Bürgermeisterin Uhland',
            'Im Jahr zweitausendvierzig haben wir mehr Rollatoren als Kinderwagen. Wie plant man für so etwas?',
            'في سنة ألفين وأربعين يكون عندنا من عربات كبار السنّ أكثر من عربات الأطفال. كيف نخطّط لذلك؟',
          ),
          DialogueLine(
            'Fethi',
            'Indem man merkt, dass beide dasselbe brauchen: abgesenkte Bordsteine, Bänke, Schatten.',
            'بأن ننتبه إلى أن الاثنين يحتاجان إلى الشيء نفسه: أرصفة منخفضة ومقاعد وظلّ.',
          ),
          DialogueLine(
            'Bürgermeisterin Uhland',
            'Bestechend einfach. Und die leer stehenden Schulen?',
            'بسيط بشكل مدهش. والمدارس الفارغة؟',
          ),
          DialogueLine(
            'Fethi',
            'Unten eine Tagespflege, oben ein Kindergarten, in der Mitte die Küche. In Finnland funktioniert das vorzüglich.',
            'في الأسفل رعاية نهارية للكبار، وفي الأعلى روضة، والمطبخ في الوسط. في فنلندا ينجح ذلك بامتياز.',
          ),
          DialogueLine(
            'Bürgermeisterin Uhland',
            'Dafür finde ich niemals genügend Personal.',
            'لن أجد أبداً عدداً كافياً من العاملين لذلك.',
          ),
          DialogueLine(
            'Fethi',
            'Zugewanderte Pflegekräfte warten hier im Schnitt zwanzig Monate auf ihre Anerkennung. Beginnen Sie dort.',
            'ينتظر العاملون في الرعاية من الخارج هنا عشرين شهراً في المتوسّط للاعتراف بشهاداتهم. ابدئي من هناك.',
          ),
          DialogueLine(
            'Bürgermeisterin Uhland',
            'Zwanzig Monate? Das liegt teilweise in meiner eigenen Verwaltung, fürchte ich.',
            'عشرون شهراً؟ أخشى أن جزءاً من ذلك في إدارتي أنا.',
          ),
          DialogueLine(
            'Fethi',
            'Dann haben Sie es auch in der Hand, daraus zehn zu machen.',
            'إذن في يدك أيضاً أن تجعليها عشرة.',
          ),
        ],
        phrases: [
          Phrase(
            'Alter ist kein Defizit, sondern ein Lebensabschnitt.',
            'الشيخوخة ليست نقصاً بل مرحلة من العمر.',
          ),
          Phrase(
            'Die geburtenstarken Jahrgänge verlassen nun den Arbeitsmarkt.',
            'يخرج الآن جيل كثرة المواليد من سوق العمل.',
          ),
          Phrase(
            'Auf dem Dorf verschwindet zuerst die Hebamme, dann der Bäcker.',
            'في القرية تختفي القابلة أوّلاً ثم الخبّاز.',
          ),
          Phrase(
            'Ältere Wähler bestimmen zunehmend die Mehrheiten.',
            'يحدّد الناخبون الأكبر سنّاً الأغلبية أكثر فأكثر.',
          ),
          Phrase('Bei Einsamkeit hilft kein Medikament.', 'لا دواء للوحدة.'),
          Phrase(
            'Er begann mit einundachtzig, Arabisch zu lernen.',
            'بدأ يتعلّم العربية وهو في الحادية والثمانين.',
          ),
          Phrase(
            'Technik soll unterstützen, nicht Gesellschaft ersetzen.',
            'على التقنية أن تساعد لا أن تعوّض الرفقة.',
          ),
          Phrase(
            'Zuwanderung mildert den Wandel, hält ihn aber nicht auf.',
            'الهجرة تخفّف التغيّر لكنها لا توقفه.',
          ),
          Phrase(
            'Barrierefreie Wohnungen fehlen an allen Ecken und Enden.',
            'تنقص الشقق الملائمة لذوي الإعاقة في كل مكان.',
          ),
          Phrase(
            'Weisheit stellt sich nicht automatisch mit den Jahren ein.',
            'الحكمة لا تأتي تلقائياً مع السنين.',
          ),
        ],
        questions: [
          Phrase(
            'Wie alt fühlen Sie sich, und woran liegt das?',
            'كم تشعر أن عمرك، ولماذا؟',
          ),
          Phrase(
            'Welche Stellung haben alte Menschen in Ihrer Kultur?',
            'ما مكانة كبار السنّ في ثقافتك؟',
          ),
          Phrase(
            'Was könnten Jung und Alt voneinander lernen?',
            'ماذا يستطيع الشباب والكبار أن يتعلّموا بعضهم من بعض؟',
          ),
          Phrase(
            'Wie müsste eine Stadt aussehen, in der Sie alt werden möchten?',
            'كيف تكون المدينة التي تودّ أن تكبر فيها؟',
          ),
          Phrase(
            'Fürchten Sie sich vor dem Älterwerden?',
            'هل تخاف من التقدّم في السنّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-rural-exodus',
    titleGerman: 'Wenn der letzte Laden schließt',
    title: 'عندما يغلق آخر دكّان',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Ortsvorsteher Bertold',
            'Sie wollen freiwillig hierherziehen? Unsere eigenen Kinder laufen davon, sobald sie den Führerschein haben.',
            'تريدين أن تنتقلي إلى هنا باختيارك؟ أولادنا أنفسهم يهربون بمجرّد حصولهم على رخصة القيادة.',
          ),
          DialogueLine(
            'Lamia',
            'Der alte Gasthof steht seit acht Jahren leer. Ich möchte daraus ein Haus mit Werkstätten und Café machen.',
            'النُزل القديم فارغ منذ ثماني سنوات. أريد أن أجعل منه بيتاً فيه ورشات ومقهى.',
          ),
          DialogueLine(
            'Ortsvorsteher Bertold',
            'Das haben schon zwei aus Berlin versucht. Nach dem ersten Winter waren sie verschwunden.',
            'حاول ذلك اثنان من برلين من قبل. واختفيا بعد الشتاء الأول.',
          ),
          DialogueLine(
            'Lamia',
            'Haben die beiden vorher gefragt, was dem Dorf eigentlich fehlt?',
            'هل سألا قبل ذلك ماذا ينقص القرية فعلاً؟',
          ),
          DialogueLine(
            'Ortsvorsteher Bertold',
            'Gefragt hat uns keiner. Sie haben Yoga angeboten.',
            'لم يسألنا أحد. كانا يقدّمان اليوغا.',
          ),
          DialogueLine(
            'Lamia',
            'Dann frage ich jetzt Sie: Was wäre das Erste, wofür Sie das Haus verlassen würden?',
            'إذن أسألك أنت الآن: ما أول شيء تخرج من بيتك من أجله؟',
          ),
          DialogueLine(
            'Ortsvorsteher Bertold',
            'Frische Brötchen. Und jemand, der Pakete annimmt. Und, na ja, einen Stammtisch am Freitag.',
            'خبز طازج. وشخص يستلم الطرود. وجلسة مع الناس مساء الجمعة.',
          ),
          DialogueLine(
            'Lamia',
            'Damit beginnen wir. Das Yoga kommt frühestens im dritten Jahr.',
            'نبدأ بهذا. أمّا اليوغا فلا تأتي قبل السنة الثالثة.',
          ),
        ],
        phrases: [
          Phrase(
            'Der Bus verkehrt ausschließlich an Schultagen.',
            'لا تسير الحافلة إلا في أيام المدرسة.',
          ),
          Phrase(
            'Schnelles Internet entscheidet über Wohl und Wehe.',
            'الإنترنت السريع يقرّر مصير القرية.',
          ),
          Phrase(
            'Für einen symbolischen Euro verkauft die Gemeinde Bauland.',
            'تبيع البلدة أراضي البناء بيورو رمزي.',
          ),
          Phrase(
            'Man grüßt sich hier, auch wenn man zerstritten ist.',
            'يسلّم الناس هنا بعضهم على بعض حتى إذا كانوا متخاصمين.',
          ),
          Phrase(
            'Zugezogene bleiben es mitunter dreißig Jahre lang.',
            'قد يبقى الوافد وافداً ثلاثين سنة.',
          ),
          Phrase(
            'Ein Dorfladen auf genossenschaftlicher Basis trägt sich inzwischen selbst.',
            'صار دكّان القرية التعاوني يغطّي مصاريفه بنفسه.',
          ),
          Phrase(
            'Die Stille war mir anfangs geradezu unheimlich.',
            'كان الصمت يخيفني في البداية.',
          ),
          Phrase(
            'Ohne die Feuerwehr gäbe es kein einziges Fest mehr.',
            'لولا رجال الإطفاء المتطوّعون لما بقيت حفلة واحدة.',
          ),
          Phrase(
            'Landidylle hat mit dem echten Landleben wenig gemein.',
            'صورة الريف الجميلة لا تشبه كثيراً الحياة الريفية الحقيقية.',
          ),
          Phrase(
            'Hier zählt, wer anpackt, nicht, wer redet.',
            'هنا يُحترم من يعمل لا من يتكلّم.',
          ),
        ],
        questions: [
          Phrase(
            'Was würde Sie zu einem Umzug aufs Land bewegen?',
            'ما الذي يدفعك إلى الانتقال إلى الريف؟',
          ),
          Phrase(
            'Sollte der Staat jedes Dorf um jeden Preis erhalten?',
            'هل ينبغي أن تحافظ الدولة على كل قرية مهما كان الثمن؟',
          ),
          Phrase(
            'Wie verändert Landflucht Ihre Herkunftsregion?',
            'كيف يغيّر النزوح من الريف منطقتك؟',
          ),
          Phrase(
            'Was verliert, wer nie auf dem Land gelebt hat?',
            'ماذا يخسر من لم يعش قطّ في الريف؟',
          ),
          Phrase(
            'Wie gewinnt man das Vertrauen einer eingeschworenen Gemeinschaft?',
            'كيف نكسب ثقة جماعة متماسكة جداً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-populism',
    titleGerman: 'Die einfachen Antworten',
    title: 'الأجوبة السهلة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Cousin Detlef',
            'Endlich spricht einer aus, was alle denken. Mit den alten Parteien bin ich fertig.',
            'أخيراً يقول أحد ما يفكّر فيه الجميع. انتهيت من الأحزاب القديمة.',
          ),
          DialogueLine(
            'Rim',
            'Alle? Ich denke es zum Beispiel nicht. Was genau hat dich denn so wütend gemacht?',
            'الجميع؟ أنا مثلاً لا أفكّر هكذا. ما الذي أغضبك إلى هذا الحدّ بالضبط؟',
          ),
          DialogueLine(
            'Cousin Detlef',
            'Dass im Krankenhaus die Geburtsstation geschlossen wurde, während für alles andere Geld da ist.',
            'أن قسم الولادة في المستشفى أُغلق، بينما يوجد المال لكل شيء آخر.',
          ),
          DialogueLine(
            'Rim',
            'Darüber ärgere ich mich genauso. Und was schlägt dein Kandidat dagegen vor?',
            'هذا يغضبني أنا أيضاً. وماذا يقترح مرشّحك ضدّ ذلك؟',
          ),
          DialogueLine(
            'Cousin Detlef',
            'Er sagt, man müsse nur mit dem Filz da oben aufräumen, dann regle sich der Rest.',
            'يقول إنه يكفي أن نطهّر الأعلى من المحسوبية، ثم يُحلّ الباقي وحده.',
          ),
          DialogueLine(
            'Rim',
            'In seinem Programm kommt das Wort Krankenhaus kein einziges Mal vor. Ich habe nachgesehen.',
            'لا ترد كلمة «مستشفى» في برنامجه ولا مرّة واحدة. لقد راجعته.',
          ),
          DialogueLine(
            'Cousin Detlef',
            'Ernsthaft? Das hätte ich nicht erwartet. Trotzdem hört er wenigstens zu.',
            'حقاً؟ لم أكن أتوقّع ذلك. ومع ذلك هو على الأقل يستمع.',
          ),
          DialogueLine(
            'Rim',
            'Zuhören kann ich auch. Und nächsten Mittwoch tagt der Kreistag öffentlich. Kommst du mit?',
            'الاستماع أستطيعه أنا أيضاً. والأربعاء القادم يجتمع مجلس المنطقة علناً. هل تأتي معي؟',
          ),
        ],
        phrases: [
          Phrase(
            'Feindbilder ersparen das eigene Nachdenken.',
            'صور العدوّ توفّر على الإنسان التفكير.',
          ),
          Phrase(
            'Hinter Wut steckt häufig Ohnmacht.',
            'خلف الغضب كثيراً ما يختبئ الشعور بالعجز.',
          ),
          Phrase(
            'Er stilisiert sich zum Opfer der Medien.',
            'يقدّم نفسه ضحيةً للإعلام.',
          ),
          Phrase(
            'Beschimpfungen treiben Unentschlossene erst recht in die Arme der Schreihälse.',
            'الشتائم تدفع المتردّدين أكثر إلى أحضان الصارخين.',
          ),
          Phrase(
            'Komplizierte Wahrheiten passen auf kein Plakat.',
            'الحقائق المعقّدة لا تتّسع لها لافتة.',
          ),
          Phrase(
            'Versprochen wurde vieles, eingelöst nichts.',
            'وعدوا بالكثير ولم يفوا بشيء.',
          ),
          Phrase(
            'Früher war beileibe nicht alles besser.',
            'لم يكن كل شيء في الماضي أفضل أبداً.',
          ),
          Phrase(
            'Nuancen gehen im Getöse unter.',
            'تضيع الفروق الدقيقة في الضجيج.',
          ),
          Phrase(
            'Am Familientisch klammern wir Politik inzwischen aus.',
            'صرنا نتجنّب السياسة على مائدة العائلة.',
          ),
          Phrase(
            'Wer sich abgehängt fühlt, ist empfänglich für Heilsversprechen.',
            'من يشعر بأنه متروك يسهل أن تجذبه وعود الخلاص.',
          ),
        ],
        questions: [
          Phrase(
            'Wie reden Sie mit Menschen, deren Ansichten Sie ablehnen?',
            'كيف تتحدّث إلى ناس ترفض آراءهم؟',
          ),
          Phrase(
            'Warum gewinnen einfache Parolen so viele Anhänger?',
            'لماذا تكسب الشعارات البسيطة هذا العدد من الأنصار؟',
          ),
          Phrase(
            'Welche Sorgen nimmt die Politik in Ihrem Land zu wenig ernst?',
            'أي هموم لا تأخذها السياسة في بلدك بجدّية كافية؟',
          ),
          Phrase('Wann brechen Sie eine Diskussion ab?', 'متى تقطع النقاش؟'),
          Phrase(
            'Kann man Freundschaft und politische Gegensätze trennen?',
            'هل يمكن الفصل بين الصداقة والخلاف السياسي؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-refugee-memory',
    titleGerman: 'Ankommen dauert länger als eine Reise',
    title: 'الاستقرار أطول من السفر',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Biografin Hanne',
            'Erzählen Sie nur, was Sie erzählen möchten. Wo beginnt für Sie Ihre Geschichte?',
            'احكِ فقط ما تريد أن تحكيه. أين تبدأ قصّتك في نظرك؟',
          ),
          DialogueLine(
            'Herr Barazi',
            'Mit einem Schlüsselbund. Ich trage ihn noch immer in der Jacke, obwohl das Haus nicht mehr steht.',
            'بحلقة مفاتيح. ما زلت أحملها في سترتي مع أن البيت لم يعد موجوداً.',
          ),
          DialogueLine(
            'Biografin Hanne',
            'Was haben Sie in den ersten Monaten hier am deutlichsten gespürt?',
            'ما أوضح شعور لك في الأشهر الأولى هنا؟',
          ),
          DialogueLine(
            'Herr Barazi',
            'Dass ich plötzlich niemand war. Dort war ich Architekt, hier war ich ein Aktenzeichen.',
            'أني صرت فجأة لا أحد. هناك كنت مهندساً معمارياً، وهنا كنت رقم ملفّ.',
          ),
          DialogueLine(
            'Biografin Hanne',
            'Gab es einen Moment, in dem sich das änderte?',
            'هل كانت هناك لحظة تغيّر فيها ذلك؟',
          ),
          DialogueLine(
            'Herr Barazi',
            'Eine Nachbarin bat mich um Rat wegen eines Risses in ihrer Wand. Zum ersten Mal wurde ich wieder gebraucht.',
            'طلبت منّي جارة نصيحة في شقّ في حائطها. ولأول مرّة احتاج إليّ أحد من جديد.',
          ),
          DialogueLine(
            'Biografin Hanne',
            'Darf dieser Satz am Anfang des Kapitels stehen?',
            'هل يمكن أن تكون هذه الجملة في بداية الفصل؟',
          ),
          DialogueLine(
            'Herr Barazi',
            'Gern. Und bitte schreiben Sie auch, dass sie mir danach Pflaumenkuchen gebracht hat.',
            'بكل سرور. واكتبي أيضاً من فضلك أنها أحضرت لي بعد ذلك كعكة خوخ.',
          ),
        ],
        phrases: [
          Phrase(
            'Man flieht nicht irgendwohin, sondern vor etwas.',
            'لا يهرب الإنسان إلى مكان ما، بل من شيء ما.',
          ),
          Phrase(
            'Warten zermürbt mehr als harte Arbeit.',
            'الانتظار ينهك أكثر من العمل الشاقّ.',
          ),
          Phrase(
            'Meine Kinder übersetzen für mich bei Behörden.',
            'يترجم لي أولادي في الإدارات.',
          ),
          Phrase(
            'Dankbarkeit und Trauer wohnen Tür an Tür.',
            'الامتنان والحزن يسكنان جنباً إلى جنب.',
          ),
          Phrase(
            'Manche Fotos kann ich bis heute nicht ansehen.',
            'بعض الصور لا أستطيع أن أنظر إليها حتى اليوم.',
          ),
          Phrase(
            'Der Geruch von Jasmin wirft mich um Jahre zurück.',
            'رائحة الياسمين تعيدني سنوات إلى الوراء.',
          ),
          Phrase(
            'Mitleid brauche ich nicht, eher eine Chance.',
            'لا أحتاج إلى الشفقة، بل إلى فرصة.',
          ),
          Phrase(
            'Seine Muttersprache ist das Einzige, was er mitnehmen konnte.',
            'لغته الأم هي الشيء الوحيد الذي استطاع أن يأخذه معه.',
          ),
          Phrase(
            'Nachts plane ich Häuser, die niemand bauen wird.',
            'أصمّم ليلاً بيوتاً لن يبنيها أحد.',
          ),
          Phrase(
            'Heimisch wird man in kleinen Gesten.',
            'يشعر الإنسان بأنه في بيته من خلال لفتات صغيرة.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Gegenstand würden Sie mitnehmen, wenn Sie alles zurücklassen müssten?',
            'أي شيء تأخذه معك لو اضطررت إلى ترك كل شيء؟',
          ),
          Phrase(
            'Wodurch fühlt man sich an einem Ort gebraucht?',
            'ما الذي يجعل الإنسان يشعر بأنه مطلوب في مكان ما؟',
          ),
          Phrase(
            'Wem würden Sie Ihre Lebensgeschichte anvertrauen?',
            'لمن تسلّم قصّة حياتك؟',
          ),
          Phrase(
            'Welche Rolle spielt die Muttersprache in der Fremde?',
            'ما دور اللغة الأم في الغربة؟',
          ),
          Phrase(
            'Was können Einheimische tun, damit Ankommen gelingt?',
            'ماذا يستطيع أهل البلد أن يفعلوا حتى ينجح الاستقرار؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-literary-translation',
    titleGerman: 'Verrat am Original?',
    title: 'خيانة للأصل؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Autorin Merle',
            'Auf Seite vierzig sagt meine Heldin „Ich habe die Nase voll“. Bei Ihnen steigt ihr etwas bis zum Hals.',
            'في الصفحة الأربعين تقول بطلتي بالألمانية إن أنفها امتلأ. وعندك يصعد شيء إلى حلقها.',
          ),
          DialogueLine(
            'Herr Jaouadi',
            'Wörtlich übertragen, dächte man bei uns an einen Schnupfen. Die Wut wäre verloren.',
            'لو تُرجمت حرفياً لظنّ القارئ عندنا أنها مصابة بالزكام. ولضاع الغضب.',
          ),
          DialogueLine(
            'Autorin Merle',
            'Einleuchtend. Aber im nächsten Kapitel haben Sie einen ganzen Satz hinzugefügt.',
            'مقنع. لكنك في الفصل التالي أضفت جملة كاملة.',
          ),
          DialogueLine(
            'Herr Jaouadi',
            'Weil kein arabischer Leser weiß, was ein Schrebergarten ist. Eine Fußnote hätte die Szene zerschnitten.',
            'لأن القارئ العربي لا يعرف هذه الحدائق الألمانية الصغيرة. وكانت الحاشية ستقطع المشهد.',
          ),
          DialogueLine(
            'Autorin Merle',
            'Und der Rhythmus? An diesem Absatz habe ich drei Wochen gefeilt.',
            'والإيقاع؟ عملت على هذه الفقرة ثلاثة أسابيع.',
          ),
          DialogueLine(
            'Herr Jaouadi',
            'Ich lese Ihnen beide Fassungen laut vor. Schließen Sie die Augen, und achten Sie nur auf den Klang.',
            'سأقرأ لك النصّين بصوت عالٍ. أغمضي عينيك وانتبهي إلى الصوت فقط.',
          ),
          DialogueLine(
            'Autorin Merle',
            'Erstaunlich, ich verstehe kein Wort und erkenne trotzdem meine Heldin.',
            'مدهش، لا أفهم كلمة ومع ذلك أتعرّف على بطلتي.',
          ),
          DialogueLine(
            'Herr Jaouadi',
            'Ein schöneres Lob können Sie einem Übersetzer nicht machen.',
            'لا يمكنك أن تمدحي مترجماً بأجمل من هذا.',
          ),
        ],
        phrases: [
          Phrase(
            'Übersetzen heißt, ständig das kleinere Übel zu wählen.',
            'الترجمة اختيار دائم لأهون الشرّين.',
          ),
          Phrase(
            'Lyrik gilt vielen als unübersetzbar.',
            'يرى كثيرون أن الشعر لا يُترجم.',
          ),
          Phrase(
            'Sein Name fehlt auf dem Umschlag, was mich empört.',
            'اسمه غائب عن الغلاف، وهذا يغضبني.',
          ),
          Phrase(
            'Zwischen den Sprachen klaffen Bedeutungslücken.',
            'بين اللغات فراغات في المعاني.',
          ),
          Phrase(
            'Das Honorar steht in keinem Verhältnis zum Aufwand.',
            'الأجر لا يتناسب أبداً مع الجهد.',
          ),
          Phrase(
            'Maschinen glätten, was absichtlich sperrig war.',
            'الآلات تنعّم ما كان خشناً عن قصد.',
          ),
          Phrase(
            'Nach dreißig Jahren verlangt ein Klassiker nach einer Neuübersetzung.',
            'بعد ثلاثين سنة يحتاج العمل الكلاسيكي إلى ترجمة جديدة.',
          ),
          Phrase(
            'Ihre Dialoge sprühen auch in der Übertragung.',
            'حواراتها تبقى حيّة في الترجمة أيضاً.',
          ),
          Phrase(
            'Wortspiele rauben mir regelmäßig den Schlaf.',
            'يحرمني التلاعب بالكلمات من النوم كثيراً.',
          ),
          Phrase(
            'Lesen Sie den Text laut, dann hören Sie, wo er hakt.',
            'اقرأ النصّ بصوت عالٍ تسمع أين يتعثّر.',
          ),
        ],
        questions: [
          Phrase(
            'Welches übersetzte Buch hat Sie besonders bewegt?',
            'أي كتاب مترجم أثّر فيك كثيراً؟',
          ),
          Phrase(
            'Welche Wendung Ihrer Sprache lässt sich kaum übertragen?',
            'أي عبارة في لغتك تصعب ترجمتها؟',
          ),
          Phrase(
            'Würden Sie einen Roman lieber im Original lesen, auch wenn es mühsam ist?',
            'هل تفضّل قراءة رواية بلغتها الأصلية وإن كان ذلك متعباً؟',
          ),
          Phrase(
            'Was geht beim Dolmetschen verloren, was kommt hinzu?',
            'ماذا يضيع في الترجمة الفورية وماذا يُضاف؟',
          ),
          Phrase(
            'Dürfen Übersetzer schwache Stellen verbessern?',
            'هل يحقّ للمترجم أن يحسّن المواضع الضعيفة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-cultural-appropriation',
    titleGerman: 'Kostüm oder Respektlosigkeit?',
    title: 'زيّ تنكّري أم قلّة احترام؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Festivalleiter Joost',
            'Die Band trägt eben gern traditionellen Schmuck. Musik lebt doch vom Austausch!',
            'تحبّ الفرقة لبس الحليّ التقليدية. الموسيقى تعيش من التبادل!',
          ),
          DialogueLine(
            'Inaya',
            'Vom Austausch, ja. Nur haben die Menschen, denen dieser Schmuck heilig ist, nie davon profitiert.',
            'من التبادل نعم. لكن الناس الذين هذه الحليّ مقدّسة عندهم لم يستفيدوا قطّ.',
          ),
          DialogueLine(
            'Festivalleiter Joost',
            'Darf dann auch niemand mehr Pizza backen, der nicht aus Neapel stammt?',
            'إذن لا يجوز أيضاً أن يخبز البيتزا إلا من كان من نابولي؟',
          ),
          DialogueLine(
            'Inaya',
            'Der Vergleich hinkt. Italiener wurden für ihre Pizza nicht verfolgt.',
            'هذه المقارنة غير صحيحة. لم يُضطهد الإيطاليون بسبب البيتزا.',
          ),
          DialogueLine(
            'Festivalleiter Joost',
            'Du meinst, dieser Schmuck war seinen Trägern einmal verboten?',
            'تقصدين أن هذه الحليّ كانت ممنوعة يوماً على أصحابها؟',
          ),
          DialogueLine(
            'Inaya',
            'Noch zu Lebzeiten meiner Großmutter. Und heute verkauft ihn jemand anders als Partyzubehör.',
            'حتى في زمن جدّتي. واليوم يبيعها غيرهم كلوازم حفلات.',
          ),
          DialogueLine(
            'Festivalleiter Joost',
            'Das rückt die Sache in ein anderes Licht. Ausladen möchte ich die Band trotzdem nicht.',
            'هذا يغيّر نظرتي إلى الأمر. لكني لا أريد أن ألغي دعوة الفرقة رغم ذلك.',
          ),
          DialogueLine(
            'Inaya',
            'Das verlangt auch niemand. Setz sie mit uns an einen Tisch, und lade nächstes Jahr die Urheber ein.',
            'لا أحد يطلب ذلك. أجلسهم معنا إلى طاولة واحدة، وادعُ أصحاب التقليد في السنة القادمة.',
          ),
        ],
        phrases: [
          Phrase(
            'Bewunderung und Ausbeutung gehen fließend ineinander über.',
            'الإعجاب والاستغلال يتداخلان من دون حدّ واضح.',
          ),
          Phrase(
            'Die Quelle zu nennen wäre das Mindeste.',
            'ذكر المصدر أقلّ ما يجب.',
          ),
          Phrase(
            'Kulturen waren niemals rein oder abgeschlossen.',
            'لم تكن الثقافات يوماً نقيّة أو مغلقة.',
          ),
          Phrase(
            'Ein Shitstorm ersetzt kein Gespräch.',
            'موجة غضب على الإنترنت لا تعوّض الحوار.',
          ),
          Phrase(
            'Meine Schwester färbte sich die Hände mit Henna und freute sich einfach.',
            'خضبت أختي يديها بالحنّاء وفرحت ببساطة.',
          ),
          Phrase(
            'Entscheidend ist das Machtgefälle zwischen beiden Seiten.',
            'المهمّ هو فارق القوّة بين الطرفين.',
          ),
          Phrase(
            'Er spielt die Oud mit großer Ehrfurcht.',
            'يعزف على العود باحترام كبير.',
          ),
          Phrase(
            'Überempfindlichkeit wirft man meist denen vor, die Grund zur Klage haben.',
            'تُوجَّه تهمة الحساسية الزائدة غالباً إلى من له سبب للشكوى.',
          ),
          Phrase(
            'Verkleidungen als „Indianer“ sind in Kitas umstritten.',
            'التنكّر في زيّ الهنود الحمر محلّ خلاف في الروضات.',
          ),
          Phrase(
            'Man kann etwas lieben und dennoch daran scheitern, es zu verstehen.',
            'يمكن أن تحبّ شيئاً ومع ذلك تعجز عن فهمه.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Element Ihrer Kultur wird anderswo falsch dargestellt?',
            'أي شيء من ثقافتك يُصوَّر في مكان آخر بشكل خاطئ؟',
          ),
          Phrase(
            'Wann empfinden Sie Nachahmung als Kompliment?',
            'متى تعتبر التقليد مدحاً؟',
          ),
          Phrase('Wem gehört eine Tradition?', 'لمن التقليد؟'),
          Phrase(
            'Wie kann man sich respektvoll von anderen Kulturen inspirieren lassen?',
            'كيف نستلهم من ثقافات أخرى باحترام؟',
          ),
          Phrase(
            'Was haben Sie aus einer fremden Kultur übernommen?',
            'ماذا أخذت من ثقافة أخرى؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-rewriting-classics',
    titleGerman: 'Alte Kinderbücher neu geschrieben',
    title: 'إعادة كتابة كتب الأطفال القديمة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Verlegerin Ottmann',
            'Generationen sind mit diesem Buch aufgewachsen. Und nun soll ich daran herumstreichen?',
            'نشأت أجيال على هذا الكتاب. والآن عليّ أن أشطب منه؟',
          ),
          DialogueLine(
            'Seif',
            'Gestern Abend habe ich es meiner Tochter vorgelesen und mitten im Satz gestockt.',
            'قرأته أمس لابنتي وتوقّفت في وسط الجملة.',
          ),
          DialogueLine(
            'Verlegerin Ottmann',
            'Bei dem Wort auf Seite zwölf, nehme ich an.',
            'عند الكلمة في الصفحة الثانية عشرة على ما أظنّ.',
          ),
          DialogueLine(
            'Seif',
            'Genau. Sie fragte, ob damit ihr Vater gemeint sei. Erklären Sie das einmal einer Sechsjährigen.',
            'بالضبط. سألتني هل المقصود أبوها. حاولي أن تشرحي ذلك لطفلة في السادسة.',
          ),
          DialogueLine(
            'Verlegerin Ottmann',
            'Das trifft mich. Andererseits fälscht man Geschichte, wenn man sie nachträglich poliert.',
            'هذا يؤثّر فيّ. لكننا من جهة أخرى نزوّر التاريخ إذا لمّعناه لاحقاً.',
          ),
          DialogueLine(
            'Seif',
            'Für Germanisten ist das Original ja nicht verschwunden. Aber ein Kinderzimmer ist kein Archiv.',
            'لم يختفِ الأصل بالنسبة إلى الباحثين. لكن غرفة الأطفال ليست أرشيفاً.',
          ),
          DialogueLine(
            'Verlegerin Ottmann',
            'Was halten Sie davon: zwei Wörter ersetzen und im Nachwort offenlegen, warum?',
            'ما رأيك: نغيّر كلمتين ونوضّح السبب في الخاتمة؟',
          ),
          DialogueLine(
            'Seif',
            'Damit wäre das Buch gerettet und mein Abend ebenfalls.',
            'بذلك نكون قد أنقذنا الكتاب ومسائي أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Illustrationen transportieren oft dieselben Klischees.',
            'كثيراً ما تنقل الرسوم الأفكار الجاهزة نفسها.',
          ),
          Phrase(
            'Kinder spüren Abwertung, lange bevor sie sie benennen können.',
            'يشعر الأطفال بالاحتقار قبل أن يستطيعوا تسميته بكثير.',
          ),
          Phrase(
            'Der Autor selbst überarbeitete spätere Auflagen.',
            'الكاتب نفسه راجع الطبعات اللاحقة.',
          ),
          Phrase(
            'Wo hört Rücksicht auf, und wo beginnt Zensur?',
            'أين تنتهي المراعاة وأين تبدأ الرقابة؟',
          ),
          Phrase(
            'Erben verweigern mitunter jede Bearbeitung.',
            'يرفض الورثة أحياناً أي تعديل.',
          ),
          Phrase(
            'Meine Studierenden vergleichen beide Fassungen mit Gewinn.',
            'يقارن طلّابي بين النصّين ويستفيدون.',
          ),
          Phrase(
            'Neue Geschichten braucht das Regal ebenso dringend.',
            'يحتاج الرفّ إلى قصص جديدة بالإلحاح نفسه.',
          ),
          Phrase(
            'Vorlesen ist ein Gespräch und kein Vortrag.',
            'القراءة للأطفال حوار لا محاضرة.',
          ),
          Phrase(
            'Damals dachte sich niemand etwas dabei, heute schon.',
            'لم يفكّر أحد في ذلك آنذاك، أمّا اليوم فنعم.',
          ),
          Phrase(
            'Nostalgie macht blind für fremde Verletzungen.',
            'الحنين يعمينا عن جراح الآخرين.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Buch Ihrer Kindheit würden Sie heute anders lesen?',
            'أي كتاب من طفولتك تقرؤه اليوم بشكل مختلف؟',
          ),
          Phrase(
            'Darf man den Text eines Verstorbenen verändern?',
            'هل يجوز تغيير نصّ كاتب متوفّى؟',
          ),
          Phrase(
            'Welche Geschichten sollten Kinder unbedingt kennen?',
            'أي قصص ينبغي أن يعرفها الأطفال حتماً؟',
          ),
          Phrase(
            'Wie erklären Sie Kindern schwierige Themen?',
            'كيف تشرح للأطفال مواضيع صعبة؟',
          ),
          Phrase(
            'Prägen Kinderbücher unser Weltbild?',
            'هل تشكّل كتب الأطفال نظرتنا إلى العالم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-opera-subsidies',
    titleGerman: 'Teure Kultur für wenige?',
    title: 'ثقافة غالية لقلّة من الناس؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Intendantin Corvina',
            'Ohne Zuschüsse müsste eine Karte dreihundert Euro kosten. Dann käme wirklich nur noch die Elite.',
            'بلا دعم يجب أن تكلّف التذكرة ثلاثمئة يورو. وعندها لن يأتي فعلاً إلا النخبة.',
          ),
          DialogueLine(
            'Stadtrat Mzoughi',
            'Laut Ihrer eigenen Umfrage haben acht von zehn Gästen studiert. Zahlt da nicht die Kassiererin für den Chefarzt?',
            'حسب استطلاعكم ثمانية من عشرة زوّار جامعيون. ألا تدفع هنا البائعة ثمن تذكرة رئيس الأطباء؟',
          ),
          DialogueLine(
            'Intendantin Corvina',
            'Der Vorwurf sitzt. Allerdings finanziert sie auch das Stadion mit, in dem Sie jeden Samstag sitzen.',
            'هذا النقد في محلّه. لكنها تموّل أيضاً الملعب الذي تجلس فيه كل سبت.',
          ),
          DialogueLine(
            'Stadtrat Mzoughi',
            'Auch wieder wahr. Dennoch: Was hat das Nordviertel von Ihrem Haus?',
            'هذا صحيح أيضاً. لكن ماذا يستفيد الحيّ الشمالي من داركم؟',
          ),
          DialogueLine(
            'Intendantin Corvina',
            'Bisher zu wenig. Letzten Herbst sangen wir in einer Straßenbahnhalle, und die Leute standen bis auf die Gleise.',
            'القليل حتى الآن. في الخريف الماضي غنّينا في مرآب الترام، ووقف الناس حتى على القضبان.',
          ),
          DialogueLine(
            'Stadtrat Mzoughi',
            'Davon habe ich gehört. Warum blieb es bei einem einzigen Abend?',
            'سمعت عن ذلك. لماذا اقتصر الأمر على أمسية واحدة؟',
          ),
          DialogueLine(
            'Intendantin Corvina',
            'Weil mir die Mittel für ein zweites Ensemble fehlen.',
            'لأن المال ينقصني لفرقة ثانية.',
          ),
          DialogueLine(
            'Stadtrat Mzoughi',
            'Dann verknüpfen wir den Zuschuss damit: ein Viertel der Vorstellungen außerhalb des Hauses. Dafür bekomme ich eine Mehrheit.',
            'إذن نربط الدعم بذلك: ربع العروض خارج الدار. لهذا أستطيع أن أحصل على أغلبية.',
          ),
        ],
        phrases: [
          Phrase(
            'Kunst rechnet sich nicht, sie zahlt sich aus.',
            'الفنّ لا يُحسب بالأرباح، لكنه يعود بالنفع.',
          ),
          Phrase(
            'Beim Schlussakkord hielt der ganze Saal den Atem an.',
            'عند النغمة الأخيرة حبست القاعة كلّها أنفاسها.',
          ),
          Phrase(
            'Nachwuchssänger hangeln sich von Vertrag zu Vertrag.',
            'ينتقل المغنّون الشباب من عقد إلى عقد.',
          ),
          Phrase(
            'Schwellenangst hat weniger mit Geld als mit Milieu zu tun.',
            'الخوف من الدخول يتعلّق بالبيئة الاجتماعية أكثر من المال.',
          ),
          Phrase(
            'Mein erstes Mal erlebte ich auf dem obersten Rang, stehend.',
            'كانت أول مرّة لي في أعلى شرفة، واقفاً.',
          ),
          Phrase(
            'Eine Stadt ohne Bühne verarmt innerlich.',
            'مدينة بلا مسرح تفتقر من الداخل.',
          ),
          Phrase(
            'Die Sanierung des Dachstuhls verschlang zwölf Millionen.',
            'ابتلع ترميم السقف اثني عشر مليوناً.',
          ),
          Phrase(
            'Übertragungen auf dem Marktplatz erfreuen sich großer Beliebtheit.',
            'يحبّ الناس كثيراً نقل العروض في ساحة السوق.',
          ),
          Phrase(
            'Privates Sponsoring bevorzugt das Gefällige.',
            'الرعاية الخاصة تفضّل الأعمال السهلة.',
          ),
          Phrase(
            'In Turnschuhen fühlt man sich mittlerweile nicht mehr fehl am Platz.',
            'لم يعد من يلبس حذاء رياضياً يشعر بأنه غريب هنا.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Kultureinrichtung würden Sie um keinen Preis schließen?',
            'أي مؤسّسة ثقافية لا تغلقها مهما كان الثمن؟',
          ),
          Phrase(
            'Was hält Sie davon ab, öfter in ein Konzert zu gehen?',
            'ما الذي يمنعك من حضور الحفلات أكثر؟',
          ),
          Phrase(
            'Wie lässt sich der Wert von Kultur begründen?',
            'كيف نبرّر قيمة الثقافة؟',
          ),
          Phrase(
            'Sollte Kunst sich dem Geschmack der Mehrheit anpassen?',
            'هل ينبغي أن يتبع الفنّ ذوق الأغلبية؟',
          ),
          Phrase(
            'Welche Musik wird in Ihrer Heimat gefördert?',
            'أي موسيقى تُدعم في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-reconstruction',
    titleGerman: 'Das Schloss wieder aufbauen?',
    title: 'إعادة بناء القصر؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Kunsthistoriker Lenz',
            'Seit achtzig Jahren klafft mitten in der Stadt eine Wunde. Endlich können wir sie schließen.',
            'منذ ثمانين سنة في وسط المدينة جرح مفتوح. أخيراً نستطيع أن نغلقه.',
          ),
          DialogueLine(
            'Architektin Fourati',
            'Mit einer Kulisse aus Beton, vor die man Sandstein klebt? Das Original ist nun einmal verloren.',
            'بديكور من الإسمنت نلصق عليه حجراً رملياً؟ الأصل ضاع وانتهى الأمر.',
          ),
          DialogueLine(
            'Kunsthistoriker Lenz',
            'Warschau hat seine Altstadt Stein für Stein neu errichtet. Sind das Kulissen?',
            'أعادت وارسو بناء مدينتها القديمة حجراً حجراً. هل هذا ديكور؟',
          ),
          DialogueLine(
            'Architektin Fourati',
            'Dort war es ein Akt der Selbstbehauptung unmittelbar nach der Vernichtung. Wir reden über ein Gebäude, das niemand mehr gekannt hat.',
            'هناك كان ذلك إثباتاً للوجود بعد الدمار مباشرة. أمّا نحن فنتكلّم عن مبنى لم يعرفه أحد من الأحياء.',
          ),
          DialogueLine(
            'Kunsthistoriker Lenz',
            'Meine Mutter hat ihren ersten Kuss auf der Freitreppe bekommen. So lange ist es nicht her.',
            'عرفت أمّي حبّها الأول على درج ذلك القصر. لم يمض زمن طويل.',
          ),
          DialogueLine(
            'Architektin Fourati',
            'Dann bauen Sie diese Treppe, und zwar exakt. Und dahinter etwas, worauf unsere Enkel sich verabreden.',
            'إذن ابنوا هذا الدرج كما كان تماماً. وخلفه شيئاً يتواعد أمامه أحفادنا.',
          ),
          DialogueLine(
            'Kunsthistoriker Lenz',
            'Eine Verbindung von Fragment und Gegenwart. Darüber ließe sich mit dem Förderverein reden.',
            'جمع بين جزء من الماضي والحاضر. يمكن الحديث في ذلك مع جمعية الدعم.',
          ),
          DialogueLine(
            'Architektin Fourati',
            'Und die Bombennacht verschweigen wir nicht, sondern lassen eine Mauer so, wie sie ist.',
            'ولا نسكت عن ليلة القصف، بل نترك جداراً كما هو.',
          ),
        ],
        phrases: [
          Phrase(
            'Schönheit ist kein Verbrechen an der Moderne.',
            'الجمال ليس جريمة في حقّ الحداثة.',
          ),
          Phrase(
            'Jede Epoche hat das Recht auf ihre eigene Handschrift.',
            'لكل عصر الحقّ في أسلوبه الخاص.',
          ),
          Phrase(
            'Touristen fotografieren die Fassade und gehen weiter.',
            'يصوّر السيّاح الواجهة ويمضون.',
          ),
          Phrase(
            'Die Spenden trafen aus aller Welt ein.',
            'وصلت التبرّعات من كل العالم.',
          ),
          Phrase(
            'Der Palast der Vorgänger wurde dafür abgerissen.',
            'هُدم من أجله قصر العهد السابق.',
          ),
          Phrase(
            'Steinmetze konnten altes Handwerk neu erlernen.',
            'استطاع نحّاتو الحجر أن يتعلّموا حرفة قديمة من جديد.',
          ),
          Phrase(
            'Erinnerung braucht Orte, nicht unbedingt Kopien.',
            'تحتاج الذكرى إلى أماكن لا إلى نسخ بالضرورة.',
          ),
          Phrase(
            'Ein leerer Platz kann ebenfalls erzählen.',
            'الساحة الفارغة تستطيع أيضاً أن تحكي.',
          ),
          Phrase(
            'Die Nutzung sollte vor der Hülle feststehen.',
            'ينبغي أن نحدّد الاستعمال قبل الشكل الخارجي.',
          ),
          Phrase(
            'Über Geschmack lässt sich trefflich streiten.',
            'يمكن الجدال في الأذواق كثيراً.',
          ),
        ],
        questions: [
          Phrase(
            'Welches verschwundene Gebäude hätten Sie gern gesehen?',
            'أي مبنى اختفى كنت تودّ أن تراه؟',
          ),
          Phrase(
            'Was sagt Architektur über eine Gesellschaft aus?',
            'ماذا تقول العمارة عن المجتمع؟',
          ),
          Phrase(
            'Sollten Kriegsspuren sichtbar bleiben?',
            'هل ينبغي أن تبقى آثار الحرب ظاهرة؟',
          ),
          Phrase(
            'Welches moderne Bauwerk halten Sie für gelungen?',
            'أي بناء حديث تراه ناجحاً؟',
          ),
          Phrase(
            'Wie wird in Ihrer Heimat mit historischen Vierteln umgegangen?',
            'كيف تُعامَل الأحياء التاريخية في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-biography-truth',
    titleGerman: 'Darf man über Verstorbene alles schreiben?',
    title: 'هل يجوز أن نكتب كل شيء عن الموتى؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Enkel Rasmus',
            'Meine Großmutter war eine Ikone. Müssen diese Briefe wirklich ins Buch?',
            'كانت جدّتي رمزاً كبيراً. هل يجب فعلاً أن تدخل هذه الرسائل الكتاب؟',
          ),
          DialogueLine(
            'Biografin Selima',
            'Sie zeigen, dass sie die Bilder ihrer Schülerin als eigene verkauft hat. Verschweigen kann ich das nicht.',
            'تبيّن أنها باعت لوحات تلميذتها على أنها لها. لا أستطيع أن أسكت عن ذلك.',
          ),
          DialogueLine(
            'Enkel Rasmus',
            'Es waren harte Zeiten, sie hatte drei Kinder zu ernähren.',
            'كانت أوقاتاً صعبة، وكان عليها أن تعيل ثلاثة أطفال.',
          ),
          DialogueLine(
            'Biografin Selima',
            'Auch das steht im Kapitel. Ich will sie nicht richten, sondern begreifen.',
            'هذا أيضاً مكتوب في الفصل. لا أريد أن أحكم عليها بل أن أفهمها.',
          ),
          DialogueLine(
            'Enkel Rasmus',
            'Und wenn danach niemand mehr ihre Bilder sehen will?',
            'وإذا لم يعد أحد يريد رؤية لوحاتها بعد ذلك؟',
          ),
          DialogueLine(
            'Biografin Selima',
            'Dann hätten die Leute eine Heilige geliebt und keinen Menschen. Haben Sie an die Schülerin gedacht? Ihre Tochter lebt noch.',
            'عندها يكون الناس قد أحبّوا قدّيسة لا إنسانة. هل فكّرت في التلميذة؟ ابنتها ما زالت حيّة.',
          ),
          DialogueLine(
            'Enkel Rasmus',
            'Das wusste ich nicht. Hat sie jemals etwas davon erfahren?',
            'لم أكن أعرف. هل علمت يوماً بشيء من ذلك؟',
          ),
          DialogueLine(
            'Biografin Selima',
            'Sie hat ihr Leben lang vermutet, dass ihre Mutter nicht log. Dieses Buch könnte es ihr bestätigen.',
            'شعرت طوال حياتها أن أمّها لم تكن تكذب. ويمكن لهذا الكتاب أن يؤكّد لها ذلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Tote können sich nicht verteidigen.',
            'الموتى لا يستطيعون الدفاع عن أنفسهم.',
          ),
          Phrase(
            'Jede Lebensbeschreibung ist zugleich eine Deutung.',
            'كل سيرة هي في الوقت نفسه تفسير.',
          ),
          Phrase(
            'Tagebücher werden bisweilen für die Nachwelt geschminkt.',
            'تُجمَّل اليوميات أحياناً من أجل الأجيال القادمة.',
          ),
          Phrase(
            'Die Nachlassverwalterin sperrte den Zugang zu zwei Kisten.',
            'منعت مسؤولة التركة الاطّلاع على صندوقين.',
          ),
          Phrase(
            'Werk und Person sind nicht deckungsgleich.',
            'العمل وصاحبه ليسا شيئاً واحداً.',
          ),
          Phrase(
            'Klatsch gehört nicht in eine seriöse Darstellung.',
            'لا مكان للنميمة في عمل جدّي.',
          ),
          Phrase(
            'Sie verbrannte kurz vor ihrem Tod sämtliche Skizzen.',
            'أحرقت كل رسومها قبل وفاتها بقليل.',
          ),
          Phrase(
            'Risse im Denkmal machen es erst menschlich.',
            'الشقوق في التمثال هي ما يجعله إنسانياً.',
          ),
          Phrase(
            'Aus dem Zusammenhang gerissen, wirkt der Satz grausam.',
            'تبدو الجملة قاسية إذا أُخذت من سياقها.',
          ),
          Phrase(
            'Nach drei Jahren Archiv träume ich von ihrer Handschrift.',
            'بعد ثلاث سنوات في الأرشيف صرت أحلم بخطّها.',
          ),
        ],
        questions: [
          Phrase(
            'Über wen würden Sie gern eine Biografie schreiben?',
            'عن من تودّ أن تكتب سيرة؟',
          ),
          Phrase(
            'Was dürfte in Ihrer eigenen Lebensgeschichte nicht fehlen?',
            'ماذا لا ينبغي أن يغيب عن قصّة حياتك؟',
          ),
          Phrase(
            'Lassen sich Künstler und Kunstwerk trennen?',
            'هل يمكن الفصل بين الفنّان وعمله؟',
          ),
          Phrase(
            'Wie weit reicht der Schutz der Privatsphäre nach dem Tod?',
            'إلى أي حدّ تُحمى الخصوصية بعد الموت؟',
          ),
          Phrase(
            'Welches Familiengeheimnis würden Sie bewahren?',
            'أي نوع من أسرار العائلة تحفظه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-poetry-slam',
    titleGerman: 'Verse auf der Kneipenbühne',
    title: 'أشعار على مسرح صغير',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Kellner Bosse',
            'In zehn Minuten bist du dran. Warum ziehst du deine Jacke an?',
            'دورك بعد عشر دقائق. لماذا تلبسين سترتك؟',
          ),
          DialogueLine(
            'Ahlem',
            'Weil mir gerade klar geworden ist, dass mein Text nichts taugt. Und Deutsch ist nicht einmal meine Muttersprache.',
            'لأني أدركت الآن أن نصّي لا قيمة له. والألمانية ليست حتى لغتي الأم.',
          ),
          DialogueLine(
            'Kellner Bosse',
            'Eben! Du hörst Wörter, über die wir längst hinweglesen. „Feierabend“ zum Beispiel.',
            'بالضبط! أنت تسمعين كلمات لم نعد ننتبه إليها. كلمة «نهاية الدوام» الألمانية مثلاً.',
          ),
          DialogueLine(
            'Ahlem',
            'Darüber geht mein Text sogar: ein Abend, der gefeiert wird, obwohl man bloß erschöpft auf dem Sofa liegt.',
            'نصّي عن ذلك بالفعل: مساء اسمه احتفال، مع أن الإنسان يستلقي فيه متعباً على الأريكة.',
          ),
          DialogueLine(
            'Kellner Bosse',
            'Siehst du, ich schmunzle schon. Wovor fürchtest du dich am meisten?',
            'أرأيت، أنا أبتسم منذ الآن. مم تخافين أكثر؟',
          ),
          DialogueLine(
            'Ahlem',
            'Vor der Stille nach dem letzten Satz.',
            'من الصمت بعد الجملة الأخيرة.',
          ),
          DialogueLine(
            'Kellner Bosse',
            'Die ist das Kostbarste. Wer sofort klatscht, hat nicht zugehört.',
            'هذا أثمن شيء. من يصفّق فوراً لم يكن يستمع.',
          ),
          DialogueLine(
            'Ahlem',
            'Also gut. Halt meine Jacke, und falls ich stocke, hustest du.',
            'حسناً. أمسك سترتي، وإذا توقّفت فاسعل.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Publikum vergibt Punkte mit handgeschriebenen Tafeln.',
            'يعطي الجمهور النقاط على لوحات مكتوبة باليد.',
          ),
          Phrase(
            'Ein gelungener Reim darf sich nicht in den Vordergrund drängen.',
            'القافية الجيدة لا يجوز أن تفرض نفسها.',
          ),
          Phrase(
            'Lampenfieber gehört zum Handwerk.',
            'رهبة المسرح جزء من المهنة.',
          ),
          Phrase(
            'Nach drei Zeilen vergaß ich, dass ich Angst hatte.',
            'بعد ثلاثة أسطر نسيت أني كنت خائفة.',
          ),
          Phrase(
            'Requisiten und Gesang sind nicht erlaubt.',
            'الأدوات والغناء غير مسموح بها.',
          ),
          Phrase(
            'Er trug sein Gedicht mit geschlossenen Augen vor.',
            'ألقى قصيدته وعيناه مغمضتان.',
          ),
          Phrase(
            'Manche Texte funktionieren ausschließlich gesprochen.',
            'بعض النصوص لا تنجح إلا منطوقة.',
          ),
          Phrase(
            'Aus Alltagsbeobachtungen entstehen die stärksten Bilder.',
            'أقوى الصور تنشأ من ملاحظات الحياة اليومية.',
          ),
          Phrase(
            'Streiche jedes Wort, das nur schön klingen will.',
            'احذف كل كلمة لا تريد إلا أن تبدو جميلة.',
          ),
          Phrase(
            'Die Bühne ist kaum größer als ein Teppich.',
            'المسرح لا يكاد يكون أكبر من سجّادة.',
          ),
        ],
        questions: [
          Phrase(
            'Schreiben Sie manchmal, ohne es jemandem zu zeigen?',
            'هل تكتب أحياناً من دون أن تُري ذلك لأحد؟',
          ),
          Phrase(
            'Welches Gedicht können Sie auswendig?',
            'أي قصيدة تحفظها عن ظهر قلب؟',
          ),
          Phrase(
            'Was hilft Ihnen gegen Nervosität vor einem Auftritt?',
            'ماذا يساعدك ضدّ التوتّر قبل الظهور أمام الناس؟',
          ),
          Phrase(
            'Welche deutschen Wörter finden Sie poetisch?',
            'أي كلمات ألمانية تراها شعرية؟',
          ),
          Phrase(
            'Kann man Kunst mit Punkten bewerten?',
            'هل يمكن تقييم الفنّ بالنقاط؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-multilingual-author',
    titleGerman: 'In welcher Sprache träumt der Roman?',
    title: 'بأي لغة تحلم الرواية؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Kulturredakteurin Adele',
            'Sie sind mit Arabisch groß geworden und schreiben auf Deutsch. Weshalb dieser Umweg?',
            'نشأت على العربية وتكتب بالألمانية. لماذا هذا الالتفاف؟',
          ),
          DialogueLine(
            'Autor Karim Selmi',
            'Weil mir die Distanz guttut. Auf Arabisch schaut mir beim Schreiben die ganze Verwandtschaft über die Schulter.',
            'لأن المسافة تفيدني. بالعربية ينظر كل أقاربي من فوق كتفي وأنا أكتب.',
          ),
          DialogueLine(
            'Kulturredakteurin Adele',
            'Und auf Deutsch sind Sie unbeobachtet?',
            'وبالألمانية لا يراقبك أحد؟',
          ),
          DialogueLine(
            'Autor Karim Selmi',
            'Zumindest freier. Tabuwörter haben in der zweiten Sprache weniger Dornen.',
            'على الأقل أكثر حرية. الكلمات المحرّمة أشواكها أقلّ في اللغة الثانية.',
          ),
          DialogueLine(
            'Kulturredakteurin Adele',
            'Kritiker nennen Ihren Stil „orientalisch“. Können Sie damit etwas anfangen?',
            'يصف النقّاد أسلوبك بأنه «شرقي». ماذا يعني لك ذلك؟',
          ),
          DialogueLine(
            'Autor Karim Selmi',
            'Nichts. Mein letztes Buch spielt in einer Autowerkstatt in Bielefeld. Orientalisch ist daran allenfalls der Tee.',
            'لا شيء. تدور أحداث كتابي الأخير في ورشة سيارات في بيلفيلد. والشرقي فيه هو الشاي على الأكثر.',
          ),
          DialogueLine(
            'Kulturredakteurin Adele',
            'Gibt es etwas, das sich ausschließlich auf Arabisch sagen lässt?',
            'هل هناك شيء لا يُقال إلا بالعربية؟',
          ),
          DialogueLine(
            'Autor Karim Selmi',
            'Wie ich meine Tochter tröste. Trost habe ich auf Deutsch nie gelernt.',
            'كيف أواسي ابنتي. لم أتعلّم المواساة بالألمانية قطّ.',
          ),
        ],
        phrases: [
          Phrase(
            'Fehler im Manuskript entpuppen sich zuweilen als Erfindungen.',
            'يتبيّن أحياناً أن الأخطاء في المخطوط ابتكارات.',
          ),
          Phrase(
            'Schubladen sind bequem für den, der sie beschriftet.',
            'التصنيفات مريحة لمن يضعها.',
          ),
          Phrase(
            'Meine Mutter liest mich mit dem Wörterbuch auf den Knien.',
            'تقرأ أمّي كتبي والقاموس على ركبتيها.',
          ),
          Phrase(
            'Zwischen zwei Sprachen wohnt es sich zugig, aber hell.',
            'السكن بين لغتين فيه تيّار هواء، لكنه مضيء.',
          ),
          Phrase(
            'Preisgelder ermöglichten ihr ein Jahr ohne Nebenjob.',
            'مكّنتها الجوائز من سنة بلا عمل جانبي.',
          ),
          Phrase(
            'Den ersten Satz habe ich vierzigmal umgeschrieben.',
            'أعدت كتابة الجملة الأولى أربعين مرّة.',
          ),
          Phrase(
            'Auf Lesereisen begegne ich meinem Publikum hautnah.',
            'في جولات القراءة ألتقي بجمهوري عن قرب.',
          ),
          Phrase(
            'Exotik verkauft sich, Alltag überzeugt.',
            'الغرابة تُباع، والحياة اليومية تقنع.',
          ),
          Phrase(
            'Figuren entwickeln irgendwann ein Eigenleben.',
            'تصبح للشخصيات في وقت ما حياة خاصة بها.',
          ),
          Phrase(
            'Ich schreibe gegen das Vergessen meiner Großväter an.',
            'أكتب حتى لا يُنسى جدّاي.',
          ),
        ],
        questions: [
          Phrase(
            'In welcher Sprache drücken Sie Gefühle am besten aus?',
            'بأي لغة تعبّر عن مشاعرك أفضل؟',
          ),
          Phrase(
            'Verändert sich Ihre Persönlichkeit, wenn Sie Deutsch sprechen?',
            'هل تتغيّر شخصيتك عندما تتكلّم الألمانية؟',
          ),
          Phrase(
            'Welche Bücher haben Ihren Blick auf die Welt verändert?',
            'أي كتب غيّرت نظرتك إلى العالم؟',
          ),
          Phrase(
            'Was macht einen Text authentisch?',
            'ما الذي يجعل النصّ صادقاً؟',
          ),
          Phrase(
            'Mit welchen Etiketten werden Sie selbst versehen?',
            'أي تصنيفات يضعها الناس عليك أنت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-ghostwriting',
    titleGerman: 'Fremde Worte im eigenen Namen',
    title: 'كلمات غيرك باسمك',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Unternehmer Falkner',
            'Auf dem Umschlag steht selbstverständlich ausschließlich mein Name.',
            'على الغلاف لا يظهر طبعاً إلا اسمي.',
          ),
          DialogueLine(
            'Najla',
            'Damit habe ich kein Problem, das gehört zum Beruf. Mich beunruhigt eher, was drinstehen soll.',
            'لا مشكلة عندي في ذلك، فهذا جزء من المهنة. ما يقلقني هو ما سيُكتب في الداخل.',
          ),
          DialogueLine(
            'Unternehmer Falkner',
            'Mein Aufstieg aus kleinsten Verhältnissen. Das inspiriert die Leute.',
            'صعودي من أسرة فقيرة جداً. هذا يلهم الناس.',
          ),
          DialogueLine(
            'Najla',
            'Im Handelsregister ist Ihr Vater allerdings als Fabrikbesitzer eingetragen.',
            'لكن أباك مسجّل في السجلّ التجاري كصاحب مصنع.',
          ),
          DialogueLine(
            'Unternehmer Falkner',
            'Einer sehr kleinen Fabrik! Müssen Sie denn alles nachprüfen?',
            'مصنع صغير جداً! هل يجب أن تتحقّقي من كل شيء؟',
          ),
          DialogueLine(
            'Najla',
            'Wenn ich es nicht tue, tut es die Presse. Ehrlichkeit liest sich übrigens spannender als ein Märchen.',
            'إذا لم أفعل أنا فعلت الصحافة. والصدق بالمناسبة أمتع قراءةً من الحكايات الخيالية.',
          ),
          DialogueLine(
            'Unternehmer Falkner',
            'Und wo wäre dann der Bruch, die Krise? Jede gute Geschichte braucht eine.',
            'وأين تكون إذن الأزمة؟ كل قصّة جيدة تحتاج إلى واحدة.',
          ),
          DialogueLine(
            'Najla',
            'Erzählen Sie mir von dem Jahr, über das Sie nie sprechen. Mit dem beginnen wir.',
            'حدّثني عن السنة التي لا تتكلّم عنها أبداً. نبدأ بها.',
          ),
        ],
        phrases: [
          Phrase(
            'Reden schreiben und Reden halten sind zweierlei Talente.',
            'كتابة الخطب وإلقاؤها موهبتان مختلفتان.',
          ),
          Phrase(
            'Verschwiegenheit ist Teil meines Honorars.',
            'الكتمان جزء من أجري.',
          ),
          Phrase(
            'Für Abschlussarbeiten lehne ich Aufträge kategorisch ab.',
            'أرفض قطعاً طلبات كتابة بحوث التخرّج.',
          ),
          Phrase(
            'Man leiht jemandem die Stimme, nicht das Gewissen.',
            'يعير الإنسان غيره صوته لا ضميره.',
          ),
          Phrase(
            'Nach zwanzig Stunden Gespräch kannte ich seine Pausen.',
            'بعد عشرين ساعة من الحديث صرت أعرف وقفاته.',
          ),
          Phrase(
            'Der Kanzler hat keinen einzigen dieser Sätze selbst formuliert.',
            'لم يكتب المستشار بنفسه جملة واحدة من هذه الجمل.',
          ),
          Phrase(
            'Das Buch hielt sich elf Wochen auf der Bestsellerliste.',
            'بقي الكتاب أحد عشر أسبوعاً في قائمة الأكثر مبيعاً.',
          ),
          Phrase(
            'Eitelkeit diktiert manches Kapitel.',
            'الغرور يملي بعض الفصول.',
          ),
          Phrase(
            'Im Kleingedruckten wird mir auf Seite vier gedankt.',
            'يشكرونني بخطّ صغير في الصفحة الرابعة.',
          ),
          Phrase(
            'Wer schreibt, denkt zwangsläufig mit.',
            'من يكتب يشارك حتماً في التفكير.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie unter fremdem Namen veröffentlichen?',
            'هل تنشر باسم غيرك؟',
          ),
          Phrase(
            'Erwarten Sie, dass Politiker ihre Reden selbst schreiben?',
            'هل تنتظر من السياسيين أن يكتبوا خطبهم بأنفسهم؟',
          ),
          Phrase(
            'Wo beginnt bei fremder Hilfe die Täuschung?',
            'متى تتحوّل مساعدة الغير إلى خداع؟',
          ),
          Phrase(
            'Welches Jahr Ihres Lebens ergäbe das spannendste Kapitel?',
            'أي سنة من حياتك تكون أمتع فصل؟',
          ),
          Phrase(
            'Wie fühlt es sich an, für andere zu formulieren?',
            'ما شعورك عندما تصوغ كلاماً لغيرك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-ai-novel',
    titleGerman: 'Ein Roman aus dem Rechner',
    title: 'رواية من الحاسوب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Juror Traugott',
            'Wir waren uns einig, dass Manuskript sieben das stärkste ist. Und nun gesteht die Autorin, eine Maschine habe mitgeschrieben.',
            'اتّفقنا على أن المخطوط السابع هو الأقوى. والآن تعترف الكاتبة بأن آلة شاركت في الكتابة.',
          ),
          DialogueLine(
            'Maha',
            'In welchem Umfang? Zwischen einer Rechtschreibprüfung und einem fertigen Kapitel liegen Welten.',
            'إلى أي حدّ؟ بين التدقيق الإملائي وفصل جاهز فرق هائل.',
          ),
          DialogueLine(
            'Juror Traugott',
            'Sie habe Varianten erzeugen lassen und dann neun Zehntel verworfen, sagt sie.',
            'تقول إنها جعلت البرنامج يقترح نصوصاً ثم رمت تسعة أعشارها.',
          ),
          DialogueLine(
            'Maha',
            'Dann bestand ihre Leistung im Auswählen. Tun Fotografen etwas anderes?',
            'إذن كان عملها في الاختيار. وهل يفعل المصوّرون غير ذلك؟',
          ),
          DialogueLine(
            'Juror Traugott',
            'Trotzdem fühle ich mich hintergangen. Ich habe bei Kapitel drei geweint!',
            'ومع ذلك أشعر بأني خُدعت. لقد بكيت عند الفصل الثالث!',
          ),
          DialogueLine(
            'Maha',
            'Die Tränen waren echt. Die Frage lautet, ob wir ein Werk auszeichnen oder eine Person.',
            'كانت الدموع حقيقية. وعلينا أن نقرّر إن كنّا نكافئ العمل أم صاحبه.',
          ),
          DialogueLine(
            'Juror Traugott',
            'Unsere Satzung schweigt dazu. Sie stammt aus dem Jahr neunzehnhundertsechsundachtzig.',
            'لائحتنا لا تقول شيئاً في ذلك. فهي من سنة ألف وتسعمئة وستّ وثمانين.',
          ),
          DialogueLine(
            'Maha',
            'Dann vergeben wir dieses Jahr zwei Preise und schreiben die Satzung neu, von Hand.',
            'إذن نمنح هذه السنة جائزتين ونكتب اللائحة من جديد، باليد.',
          ),
        ],
        phrases: [
          Phrase(
            'Maschinen haben nichts erlebt und schreiben dennoch von Verlust.',
            'لم تعش الآلات شيئاً ومع ذلك تكتب عن الفقد.',
          ),
          Phrase(
            'Autoren wurden nie gefragt, ob ihre Bücher als Futter dienen dürfen.',
            'لم يُسأل الكتّاب قطّ هل يجوز استعمال كتبهم لتدريب الآلات.',
          ),
          Phrase(
            'Durchschnittliches lässt sich mühelos am Fließband erzeugen.',
            'العمل المتوسّط يُنتج بسهولة بالجملة.',
          ),
          Phrase(
            'Eine Kennzeichnungspflicht wäre für alle Seiten hilfreich.',
            'يفيد الجميع أن يكون الإعلان عن ذلك إلزامياً.',
          ),
          Phrase(
            'Der Reiz des Lesens liegt im Gegenüber.',
            'متعة القراءة في وجود إنسان أمامك.',
          ),
          Phrase(
            'Stilbrüche verraten bisweilen den Algorithmus.',
            'يكشف تغيّر الأسلوب الخوارزمية أحياناً.',
          ),
          Phrase(
            'Malern prophezeite man einst durch die Kamera das Ende.',
            'تنبّؤوا للرسّامين يوماً بالنهاية بسبب الكاميرا.',
          ),
          Phrase(
            'Unvollkommenheit ist womöglich unser Alleinstellungsmerkmal.',
            'ربّما كان النقص هو ما يميّزنا.',
          ),
          Phrase(
            'Verlage ertrinken in automatisch erzeugten Einsendungen.',
            'تغرق دور النشر في نصوص مولّدة آلياً.',
          ),
          Phrase(
            'Als Sparringspartner beim Schreiben schätze ich das Werkzeug.',
            'أقدّر هذه الأداة كشريك أتدرّب معه على الكتابة.',
          ),
        ],
        questions: [
          Phrase(
            'Würden Sie ein Buch lesen, das eine Maschine verfasst hat?',
            'هل تقرأ كتاباً ألّفته آلة؟',
          ),
          Phrase(
            'Woran erkennt man eine menschliche Handschrift im Text?',
            'كيف نعرف لمسة الإنسان في النصّ؟',
          ),
          Phrase(
            'Zählt für Sie das Ergebnis oder der Weg dorthin?',
            'هل المهمّ عندك النتيجة أم الطريق إليها؟',
          ),
          Phrase(
            'Wie verändert sich Kreativität durch neue Werkzeuge?',
            'كيف يتغيّر الإبداع بفضل الأدوات الجديدة؟',
          ),
          Phrase(
            'Wem stünde das Preisgeld in diesem Fall zu?',
            'من يستحقّ مال الجائزة في هذه الحالة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-street-art',
    titleGerman: 'Kunst oder Sachbeschädigung?',
    title: 'فنّ أم تخريب؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Hausbesitzerin Gerda',
            'Sie waren das? Drei Meter hohe Reiher auf meiner frisch gestrichenen Fassade!',
            'أنت من فعل ذلك؟ طيور بلشون بارتفاع ثلاثة أمتار على واجهتي المدهونة حديثاً!',
          ),
          DialogueLine(
            'Malek',
            'Ja, und ich bin gekommen, um dafür geradezustehen. Wenn Sie wollen, überstreiche ich sie morgen.',
            'نعم، وجئت لأتحمّل المسؤولية. إذا أردت أعيد دهنها غداً.',
          ),
          DialogueLine(
            'Hausbesitzerin Gerda',
            'Warum ausgerechnet Reiher?',
            'ولماذا طيور البلشون بالذات؟',
          ),
          DialogueLine(
            'Malek',
            'Weil hier bis neunzehnhundertsechzig ein Weiher lag. Ich habe eine alte Karte gefunden.',
            'لأنه كانت هنا بركة ماء حتى سنة ألف وتسعمئة وستّين. وجدت خريطة قديمة.',
          ),
          DialogueLine(
            'Hausbesitzerin Gerda',
            'Der Weiher! Darin habe ich schwimmen gelernt. Das weiß heute kein Mensch mehr.',
            'البركة! تعلّمت السباحة فيها. لا أحد يعرف ذلك اليوم.',
          ),
          DialogueLine(
            'Malek',
            'Seit heute früh stehen Leute davor und fragen danach. Ich hätte Sie trotzdem vorher um Erlaubnis bitten müssen.',
            'منذ الصباح يقف الناس أمامها ويسألون عنها. كان عليّ رغم ذلك أن أستأذنك قبلها.',
          ),
          DialogueLine(
            'Hausbesitzerin Gerda',
            'Allerdings. Und unten links fehlt etwas: Dort stand der Steg.',
            'طبعاً. وفي الأسفل يساراً ينقص شيء: هناك كان الرصيف الخشبي.',
          ),
          DialogueLine(
            'Malek',
            'Heißt das, die Reiher dürfen bleiben? Dann bringe ich morgen Farbe mit statt Verdünner.',
            'هل يعني ذلك أن الطيور تبقى؟ إذن أحضر غداً الدهان بدل المزيل.',
          ),
        ],
        phrases: [
          Phrase(
            'Legale Flächen gibt es viel zu wenige.',
            'الجدران المسموح بها قليلة جداً.',
          ),
          Phrase(
            'Schmierereien und Wandbilder wirft man gern in einen Topf.',
            'كثيراً ما يخلط الناس بين الخربشة والجداريات.',
          ),
          Phrase(
            'Das Entfernen kostet die Stadt jährlich ein Vermögen.',
            'تكلّف الإزالة المدينة ثروة كل سنة.',
          ),
          Phrase(
            'Ein Sammler ließ das ganze Mauerstück heraussägen.',
            'أمر أحد هواة الجمع بقصّ قطعة الجدار كاملة.',
          ),
          Phrase(
            'Vergänglichkeit ist Teil des Konzepts.',
            'الزوال جزء من الفكرة.',
          ),
          Phrase(
            'Das Viertel wurde bunter und prompt teurer.',
            'صار الحيّ أكثر ألواناً وأغلى في الحال.',
          ),
          Phrase(
            'Nachts um drei hört man nur das Zischen der Dose.',
            'في الثالثة ليلاً لا يُسمع إلا صوت علبة الرشّ.',
          ),
          Phrase(
            'Er signiert nie und bleibt lieber unerkannt.',
            'لا يوقّع أبداً ويفضّل أن يبقى مجهولاً.',
          ),
          Phrase(
            'Führungen zu den Wandmalereien sind Wochen vorher ausgebucht.',
            'جولات الجداريات محجوزة قبل أسابيع.',
          ),
          Phrase(
            'Grau ist auch eine Entscheidung.',
            'اللون الرمادي أيضاً قرار.',
          ),
        ],
        questions: [
          Phrase(
            'Was würden Sie an eine leere Wand malen?',
            'ماذا ترسم على جدار فارغ؟',
          ),
          Phrase('Muss Kunst um Erlaubnis fragen?', 'هل يجب أن يستأذن الفنّ؟'),
          Phrase(
            'Wie wirkt sich die Gestaltung einer Straße auf Ihre Stimmung aus?',
            'كيف يؤثّر شكل الشارع في مزاجك؟',
          ),
          Phrase(
            'Welcher Ort Ihrer Kindheit ist verschwunden?',
            'أي مكان من طفولتك اختفى؟',
          ),
          Phrase(
            'Wann schlägt bei Ihnen Ärger in Neugier um?',
            'متى يتحوّل غضبك إلى فضول؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-museum-phones',
    titleGerman: 'Das Selfie vor dem Meisterwerk',
    title: 'صورة شخصية أمام التحفة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Museumswärter Alwin',
            'Gestern hat ein Besucher rückwärts beinahe eine Skulptur umgerissen, bloß für ein Foto.',
            'أمس كاد زائر يمشي إلى الوراء أن يسقط تمثالاً من أجل صورة.',
          ),
          DialogueLine(
            'Kuratorin Yosra',
            'Das darf nicht passieren, da sind wir uns einig. Ein generelles Verbot träfe allerdings auch die Schulklassen.',
            'لا يجوز أن يحدث ذلك، نحن متّفقان. لكن المنع التامّ يصيب التلاميذ أيضاً.',
          ),
          DialogueLine(
            'Museumswärter Alwin',
            'Die schauen durchs Display statt auf die Leinwand. Vier Sekunden pro Bild, ich habe mitgezählt.',
            'هم ينظرون إلى الشاشة بدل اللوحة. أربع ثوانٍ لكل لوحة، لقد عددت.',
          ),
          DialogueLine(
            'Kuratorin Yosra',
            'Meinen Sie, vor den Smartphones hätten alle andächtig verweilt?',
            'هل تظنّ أن الجميع كانوا يتأمّلون بخشوع قبل الهواتف الذكية؟',
          ),
          DialogueLine(
            'Museumswärter Alwin',
            'Nein, ehrlich gesagt wurde auch früher gegähnt.',
            'لا، بصراحة كان الناس يتثاءبون في الماضي أيضاً.',
          ),
          DialogueLine(
            'Kuratorin Yosra',
            'Sie kennen die Säle wie kein anderer. Was bringt Menschen dazu, stehen zu bleiben?',
            'أنت تعرف القاعات أكثر من أي أحد. ما الذي يجعل الناس يتوقّفون؟',
          ),
          DialogueLine(
            'Museumswärter Alwin',
            'Wenn ich ihnen etwas erzähle. Dass im Hintergrund eine Katze übermalt wurde, zum Beispiel.',
            'عندما أحكي لهم شيئاً. مثلاً أن قطّة في الخلفية غُطّيت بالألوان.',
          ),
          DialogueLine(
            'Kuratorin Yosra',
            'Dann möchte ich, dass Sie sonntags führen: eine Stunde, drei Bilder, die Handys in der Garderobe.',
            'إذن أريدك أن تقود جولة يوم الأحد: ساعة واحدة وثلاث لوحات، والهواتف في غرفة المعاطف.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Original besitzt eine Aura, die kein Druck einfängt.',
            'للأصل هالة لا تنقلها أي نسخة مطبوعة.',
          ),
          Phrase(
            'Ein Bild lange zu betrachten will geübt sein.',
            'النظر الطويل إلى لوحة يحتاج إلى تمرين.',
          ),
          Phrase(
            'Geteilte Aufnahmen bescheren uns kostenlose Werbung.',
            'الصور التي ينشرها الناس تعطينا إعلاناً مجانياً.',
          ),
          Phrase(
            'Blitzlicht schadet empfindlichen Farbstoffen.',
            'ضوء الفلاش يضرّ بالألوان الحسّاسة.',
          ),
          Phrase(
            'Im stillen Saal hörte man bloß das Parkett knarren.',
            'لم يكن يُسمع في القاعة الهادئة إلا صرير الأرضية الخشبية.',
          ),
          Phrase(
            'Der Rundgang endet unweigerlich im Souvenirladen.',
            'تنتهي الجولة حتماً في متجر التذكارات.',
          ),
          Phrase(
            'Kinder entdecken Einzelheiten, an denen Erwachsene vorbeigehen.',
            'يكتشف الأطفال تفاصيل يمرّ بها الكبار من دون أن يروها.',
          ),
          Phrase(
            'Beschriftungen auf Kniehöhe richten sich an die Jüngsten.',
            'الشروح على مستوى الركبة موجّهة إلى الصغار.',
          ),
          Phrase(
            'Die Sammlung ist virtuell rund um die Uhr zugänglich.',
            'المجموعة متاحة افتراضياً على مدار الساعة.',
          ),
          Phrase(
            'Ehrfurcht lässt sich nicht anordnen.',
            'الخشوع لا يُفرض بأمر.',
          ),
        ],
        questions: [
          Phrase(
            'Fotografieren Sie viel, und sehen Sie sich die Bilder je wieder an?',
            'هل تصوّر كثيراً، وهل تعود إلى الصور يوماً؟',
          ),
          Phrase(
            'Vor welchem Bild könnten Sie eine Stunde verbringen?',
            'أمام أي لوحة تستطيع أن تقضي ساعة؟',
          ),
          Phrase(
            'Wie begeistert man junge Menschen für alte Kunst?',
            'كيف نجعل الشباب يحبّون الفنّ القديم؟',
          ),
          Phrase(
            'Stört oder verstärkt die Kamera das Erleben?',
            'هل تفسد الكاميرا التجربة أم تقوّيها؟',
          ),
          Phrase(
            'An welchen Orten sollte grundsätzlich Handyverbot gelten?',
            'في أي أماكن ينبغي منع الهاتف من حيث المبدأ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-bestseller-taste',
    titleGerman: 'Guter Geschmack, schlechter Geschmack',
    title: 'ذوق جيد وذوق سيّئ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Literaturkritiker Anselm',
            'Diese Herzschmerzstapel am Eingang beleidigen die Intelligenz Ihrer Kundschaft.',
            'هذه الأكوام من روايات الحبّ عند المدخل إهانة لذكاء زبائنك.',
          ),
          DialogueLine(
            'Wafa',
            'Sie bezahlen allerdings die Regale mit Lyrik, vor denen Sie so gern stehen.',
            'لكنها تدفع ثمن رفوف الشعر التي تحبّ أن تقف أمامها.',
          ),
          DialogueLine(
            'Literaturkritiker Anselm',
            'Quersubventionierung der Kunst durch Kitsch. Ein trauriges Geschäftsmodell.',
            'الابتذال يموّل الفنّ. خطّة تجارية حزينة.',
          ),
          DialogueLine(
            'Wafa',
            'Darf ich Ihnen von einer Kundin erzählen? Sie las am Krankenbett ihres Mannes neun solcher Romane. Kafka hätte sie nicht ertragen.',
            'هل أحكي لك عن زبونة؟ قرأت تسع روايات كهذه بجانب سرير زوجها المريض. لم تكن لتتحمّل كافكا.',
          ),
          DialogueLine(
            'Literaturkritiker Anselm',
            'Trost will ich niemandem absprechen. Aber Literatur sollte die Axt sein für das gefrorene Meer in uns.',
            'لا أريد أن أحرم أحداً من العزاء. لكن على الأدب أن يكسر الجليد في داخلنا.',
          ),
          DialogueLine(
            'Wafa',
            'Manche frieren gerade und brauchen eine Decke. Die Axt kommt später, dafür habe ich die hinteren Regale.',
            'بعض الناس يشعرون بالبرد الآن ويحتاجون إلى غطاء. الفأس تأتي لاحقاً، ولها الرفوف الخلفية.',
          ),
          DialogueLine(
            'Literaturkritiker Anselm',
            'Eine Decke. Das Bild werde ich Ihnen stehlen.',
            'غطاء. سأسرق منك هذه الصورة.',
          ),
          DialogueLine(
            'Wafa',
            'Nur zu, wenn Sie dafür einen dieser Romane bis zur letzten Seite lesen.',
            'تفضّل، بشرط أن تقرأ واحدة من هذه الروايات حتى آخر صفحة.',
          ),
        ],
        phrases: [
          Phrase(
            'Schund von gestern ist mitunter der Klassiker von heute.',
            'ما كان رخيصاً أمس قد يصبح اليوم عملاً كلاسيكياً.',
          ),
          Phrase(
            'Verkaufszahlen sagen nichts über Qualität, weder im Guten noch im Schlechten.',
            'أرقام المبيعات لا تقول شيئاً عن الجودة، لا إيجاباً ولا سلباً.',
          ),
          Phrase(
            'Er rezensiert Bücher, die er merklich nicht zu Ende gelesen hat.',
            'ينقد كتباً من الواضح أنه لم يكملها.',
          ),
          Phrase(
            'Heimlich lese ich gern Arztromane.',
            'أحبّ في السرّ قراءة روايات الأطباء العاطفية.',
          ),
          Phrase(
            'Der Kanon ist das Ergebnis von Machtkämpfen.',
            'قائمة الأعمال الكبرى نتيجة صراعات على النفوذ.',
          ),
          Phrase(
            'Ein guter Krimi verrät mehr über die Gesellschaft als manche Studie.',
            'رواية بوليسية جيدة تكشف عن المجتمع أكثر من بعض الدراسات.',
          ),
          Phrase(
            'Geschmack bildet sich durch Reibung.',
            'يتكوّن الذوق بالاحتكاك.',
          ),
          Phrase(
            'Herablassung ist die unangenehmste Form der Bildung.',
            'التعالي أسوأ أشكال الثقافة.',
          ),
          Phrase(
            'Unabhängige Buchhandlungen überleben dank treuer Kundschaft.',
            'تعيش المكتبات المستقلّة بفضل زبائن أوفياء.',
          ),
          Phrase(
            'Sie empfiehlt mit untrüglichem Gespür das richtige Buch.',
            'تنصح بالكتاب المناسب بحسّ لا يخطئ.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür schämen Sie sich, wenn es um Ihren Geschmack geht?',
            'بماذا تخجل في ذوقك؟',
          ),
          Phrase(
            'Welcher vermeintliche Klassiker hat Sie gelangweilt?',
            'أي عمل يُسمّى كلاسيكياً أصابك بالملل؟',
          ),
          Phrase(
            'Wer prägt, was als wertvoll gilt?',
            'من يحدّد ما يُعتبر ذا قيمة؟',
          ),
          Phrase(
            'Lesen Sie eher zum Trost oder zur Herausforderung?',
            'هل تقرأ طلباً للراحة أم للتحدّي؟',
          ),
          Phrase(
            'Hat sich Ihr Geschmack im Lauf der Zeit verändert?',
            'هل تغيّر ذوقك مع مرور الوقت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-satire-limits',
    titleGerman: 'Was darf Satire?',
    title: 'ماذا يحقّ للسخرية؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Karikaturist Piet',
            'Vierhundert empörte Zuschriften. Offenbar habe ich einen Nerv getroffen.',
            'أربعمئة رسالة غاضبة. يبدو أني أصبت نقطة حسّاسة.',
          ),
          DialogueLine(
            'Chefin vom Dienst Hanen',
            'Oder danebengezeichnet. Getroffen hast du die Betroffenen, nicht den Minister, um den es ging.',
            'أو أخطأت الهدف. لقد أصبت الضحايا لا الوزير الذي كان المقصود.',
          ),
          DialogueLine(
            'Karikaturist Piet',
            'Satire muss wehtun, sonst ist sie Dekoration.',
            'على السخرية أن توجع، وإلا كانت زينة.',
          ),
          DialogueLine(
            'Chefin vom Dienst Hanen',
            'Einverstanden. Aber wem? Nach oben zu treten ist Mut, nach unten zu treten ist Gewohnheit.',
            'موافقة. لكن توجع من؟ أن تهاجم الأقوى شجاعة، وأن تهاجم الأضعف عادة.',
          ),
          DialogueLine(
            'Karikaturist Piet',
            'Willst du mir vorschreiben, was ich zeichnen darf?',
            'هل تريدين أن تفرضي عليّ ما أرسمه؟',
          ),
          DialogueLine(
            'Chefin vom Dienst Hanen',
            'Nein. Ich frage dich, ob das Bild ausgedrückt hat, was du sagen wolltest.',
            'لا. أسألك هل عبّرت الصورة عمّا أردت أن تقوله.',
          ),
          DialogueLine(
            'Karikaturist Piet',
            'Wenn ich ganz ehrlich bin: nur zur Hälfte. Die Idee war besser als der Strich.',
            'إذا كنت صادقاً تماماً: نصفه فقط. كانت الفكرة أفضل من الرسم.',
          ),
          DialogueLine(
            'Chefin vom Dienst Hanen',
            'Dann schreib genau das, als Antwort auf die Briefe. Zurückziehen werden wir die Zeichnung nicht.',
            'إذن اكتب هذا بالضبط جواباً على الرسائل. لن نسحب الرسم.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Witz, den man erklären muss, ist verloren.',
            'النكتة التي تحتاج إلى شرح خاسرة.',
          ),
          Phrase(
            'Über Glauben zu spotten bleibt eine Gratwanderung.',
            'السخرية من الدين تبقى سيراً على حافة خطيرة.',
          ),
          Phrase(
            'Tucholsky wird gern halb zitiert.',
            'كثيراً ما يُقتبس نصف كلام توخولسكي فقط.',
          ),
          Phrase(
            'Diktatoren fürchten nichts so sehr wie Gelächter.',
            'لا يخاف الطغاة شيئاً كما يخافون الضحك.',
          ),
          Phrase(
            'Das Gericht wertete die Zeichnung als zulässige Meinungsäußerung.',
            'اعتبرت المحكمة الرسم تعبيراً مسموحاً عن الرأي.',
          ),
          Phrase(
            'Jemand, der nie über sich selbst lacht, ist mir verdächtig.',
            'يثير شكّي من لا يضحك من نفسه أبداً.',
          ),
          Phrase(
            'Geschmacklosigkeit ist nicht strafbar.',
            'قلّة الذوق لا يعاقب عليها القانون.',
          ),
          Phrase(
            'Selbstzensur beginnt im Kopf und bleibt unsichtbar.',
            'الرقابة الذاتية تبدأ في الرأس وتبقى خفيّة.',
          ),
          Phrase(
            'Im Kabarett blieb ihr das Lachen im Hals stecken.',
            'اختنقت ضحكتها في العرض الساخر.',
          ),
          Phrase(
            'Provokation um ihrer selbst willen ermüdet.',
            'الاستفزاز من أجل الاستفزاز يتعب.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber dürfen Ihrer Ansicht nach keine Witze gemacht werden?',
            'عن ماذا لا يجوز المزاح في رأيك؟',
          ),
          Phrase(
            'Wie reagieren Sie, wenn über Ihre Herkunft gespottet wird?',
            'كيف تتصرّف عندما يسخر أحد من أصلك؟',
          ),
          Phrase(
            'Welche Satire hat Sie zum Nachdenken gebracht?',
            'أي عمل ساخر جعلك تفكّر؟',
          ),
          Phrase(
            'Sollten Zeitungen sich für Karikaturen entschuldigen?',
            'هل ينبغي أن تعتذر الصحف عن الرسوم الساخرة؟',
          ),
          Phrase(
            'Kann Humor politische Verhältnisse verändern?',
            'هل تستطيع الفكاهة أن تغيّر الأوضاع السياسية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-white-lies',
    titleGerman: 'Die Wahrheit um jeden Preis?',
    title: 'الحقيقة مهما كان الثمن؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Freundin Isolde',
            'Du hast Konrad gesagt, sein Konzert sei großartig gewesen. Dabei hast du dir die Ohren zugehalten!',
            'قلت لكونراد إن حفلته كانت رائعة. مع أنك كنت تسدّ أذنيك!',
          ),
          DialogueLine(
            'Bilel',
            'Er stand noch auf der Bühne, schweißgebadet und glücklich. In diesem Moment wäre Ehrlichkeit bloß Grausamkeit gewesen.',
            'كان لا يزال على المسرح متعرّقاً وسعيداً. في تلك اللحظة كانت الصراحة ستكون قسوة فقط.',
          ),
          DialogueLine(
            'Freundin Isolde',
            'Und wenn er sich nun auf dein Urteil verlässt und eine Tournee plant?',
            'وإذا اعتمد الآن على حكمك وخطّط لجولة؟',
          ),
          DialogueLine(
            'Bilel',
            'Morgen rufe ich ihn an und spreche mit ihm über das Tempo. Aufgeschoben ist nicht gelogen.',
            'سأتّصل به غداً وأتحدّث معه عن السرعة. التأجيل ليس كذباً.',
          ),
          DialogueLine(
            'Freundin Isolde',
            'Mich hat einmal eine ganze Clique geschont. Als Letzte zu erfahren, was alle wussten, tat mehr weh als die Sache selbst.',
            'جنّبني أصدقائي كلّهم الحقيقة مرّة. أن أكون آخر من يعلم آلمني أكثر من الأمر نفسه.',
          ),
          DialogueLine(
            'Bilel',
            'Das verstehe ich. Darum frage ich mich vor jeder Notlüge, wen ich schütze: den anderen oder mich.',
            'أفهم ذلك. لهذا أسأل نفسي قبل كل كذبة بيضاء من أحمي: غيري أم نفسي.',
          ),
          DialogueLine(
            'Freundin Isolde',
            'Meistens wohl dich. Sei ehrlich.',
            'نفسك في الغالب. كن صريحاً.',
          ),
          DialogueLine(
            'Bilel',
            'Ertappt. Dann lass uns ihn gemeinsam anrufen, du bringst die Wahrheit mit und ich den Takt.',
            'كشفتني. إذن لنتّصل به معاً: أنت تأتين بالحقيقة وأنا باللباقة.',
          ),
        ],
        phrases: [
          Phrase(
            'Schonungslose Offenheit ist bisweilen getarnte Aggression.',
            'الصراحة القاسية قد تكون عدوانية مقنّعة.',
          ),
          Phrase(
            'Kinder lügen erstmals mit etwa drei Jahren.',
            'يكذب الأطفال لأول مرّة في نحو الثالثة.',
          ),
          Phrase(
            'Durch Schweigen kann man ebenfalls täuschen.',
            'يمكن الخداع بالصمت أيضاً.',
          ),
          Phrase(
            'Seine Ausrede war so gut, dass ich applaudieren wollte.',
            'كان عذره بارعاً حتى أردت أن أصفّق له.',
          ),
          Phrase(
            'Wer einmal beim Flunkern erwischt wurde, verliert lange an Kredit.',
            'من يُضبط كاذباً مرّة يفقد الثقة زمناً طويلاً.',
          ),
          Phrase(
            'Höflichkeit besteht zu einem guten Teil aus Auslassungen.',
            'جزء كبير من الأدب هو ما لا نقوله.',
          ),
          Phrase(
            'Kant hätte dir das nicht durchgehen lassen.',
            'ما كان كانط ليسامحك في هذا.',
          ),
          Phrase(
            'Mir selbst mache ich am häufigsten etwas vor.',
            'أكثر من أخدعه هو نفسي.',
          ),
          Phrase(
            'Lob ohne Substanz bemerkt man früher oder später.',
            'المدح الفارغ يُكتشف عاجلاً أو آجلاً.',
          ),
          Phrase(
            'Der Tonfall entscheidet, ob die Wahrheit ankommt.',
            'نبرة الصوت تحدّد هل تصل الحقيقة.',
          ),
        ],
        questions: [
          Phrase(
            'Wann haben Sie zuletzt aus Rücksicht geschwindelt?',
            'متى كذبت آخر مرّة مراعاةً لغيرك؟',
          ),
          Phrase(
            'Möchten Sie immer alles erfahren?',
            'هل تريد أن تعرف كل شيء دائماً؟',
          ),
          Phrase(
            'Wie bringen Sie jemandem eine bittere Wahrheit bei?',
            'كيف تخبر شخصاً بحقيقة مُرّة؟',
          ),
          Phrase(
            'Gilt Direktheit in Ihrer Kultur als Tugend?',
            'هل تُعدّ الصراحة المباشرة فضيلة في ثقافتك؟',
          ),
          Phrase(
            'Welche Lüge könnten Sie nicht verzeihen?',
            'أي كذبة لا تستطيع أن تسامح فيها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-forgiveness',
    titleGerman: 'Verzeihen, ohne zu vergessen',
    title: 'أن تسامح ولا تنسى',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Bruder Clemens',
            'Ich weiß nicht, wie ich anfangen soll. Damals beim Erbe habe ich dich hintergangen.',
            'لا أعرف كيف أبدأ. لقد خدعتك آنذاك في الميراث.',
          ),
          DialogueLine(
            'Samar',
            'Sieben Jahre habe ich auf diesen Satz gewartet. Jetzt, wo er fällt, spüre ich erstaunlich wenig.',
            'انتظرت هذه الجملة سبع سنوات. والآن وقد قلتها أشعر بالقليل على غير المتوقّع.',
          ),
          DialogueLine(
            'Bruder Clemens',
            'Das Geld bekommst du zurück, mit Zinsen. Der Vertrag liegt schon beim Notar.',
            'سيرجع إليك المال مع التعويض. والعقد عند كاتب العدل.',
          ),
          DialogueLine(
            'Samar',
            'Es ging mir nie ums Geld. Du bist nicht zu Mutters siebzigstem Geburtstag gekommen, weil du mir nicht in die Augen sehen konntest.',
            'لم يكن المال همّي قطّ. لم تأتِ إلى عيد ميلاد أمّي السبعين لأنك لم تستطع أن تنظر في عينيّ.',
          ),
          DialogueLine(
            'Bruder Clemens',
            'Das stimmt. Die Scham war stärker als alles andere.',
            'هذا صحيح. كان الخجل أقوى من كل شيء.',
          ),
          DialogueLine(
            'Samar',
            'Vergessen werde ich es nicht. Aber ich bin es leid, den Groll mit mir herumzuschleppen.',
            'لن أنسى ذلك. لكني تعبت من حمل هذا الحقد معي.',
          ),
          DialogueLine(
            'Bruder Clemens',
            'Heißt das, du verzeihst mir?',
            'هل يعني هذا أنك تسامحينني؟',
          ),
          DialogueLine(
            'Samar',
            'Es heißt, dass ich damit anfange. Komm am Sonntag, Mutter kocht für drei.',
            'يعني أني أبدأ في ذلك. تعال يوم الأحد، أمّي تطبخ لثلاثة.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine Entschuldigung ohne Reue ist bloß eine Formalität.',
            'الاعتذار بلا ندم مجرّد شكليات.',
          ),
          Phrase(
            'Verzeihen befreit zuallererst den, der verzeiht.',
            'المسامحة تحرّر أوّلاً من يسامح.',
          ),
          Phrase(
            'Gewisse Dinge lassen sich nicht wiedergutmachen.',
            'هناك أشياء لا يمكن إصلاحها.',
          ),
          Phrase(
            'Aus Stolz haben wir ein ganzes Jahrzehnt vergeudet.',
            'أضعنا عشر سنوات كاملة بسبب الكبرياء.',
          ),
          Phrase(
            'Er trägt ihr jede Kleinigkeit nach.',
            'يحقد عليها بسبب كل صغيرة.',
          ),
          Phrase(
            'Man kann vergeben und dennoch Abstand halten.',
            'يمكن أن تسامح ومع ذلك تبقى بعيداً.',
          ),
          Phrase(
            'Ein Händedruck beendete die jahrzehntelange Fehde.',
            'أنهت مصافحة خصومة دامت عشرات السنين.',
          ),
          Phrase(
            'Sich selbst zu vergeben fällt am schwersten.',
            'أصعب شيء أن تسامح نفسك.',
          ),
          Phrase(
            'Ihr Brief kam zu spät, er war bereits gestorben.',
            'وصلت رسالتها متأخّرة، كان قد مات.',
          ),
          Phrase(
            'Rache schmeckt nur im ersten Augenblick süß.',
            'حلاوة الانتقام لا تدوم إلا لحظة.',
          ),
        ],
        questions: [
          Phrase(
            'Fällt es Ihnen schwer, um Entschuldigung zu bitten?',
            'هل يصعب عليك أن تعتذر؟',
          ),
          Phrase(
            'Was braucht es, damit Sie jemandem vergeben können?',
            'ماذا تحتاج حتى تسامح شخصاً؟',
          ),
          Phrase('Gibt es Unverzeihliches?', 'هل هناك ما لا يُغتفر؟'),
          Phrase(
            'Wie versöhnt man sich in Ihrer Familie?',
            'كيف يتصالح الناس في عائلتك؟',
          ),
          Phrase(
            'Können sich auch Völker miteinander aussöhnen?',
            'هل تستطيع الشعوب أيضاً أن تتصالح؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-happiness-research',
    titleGerman: 'Lässt sich Glück messen?',
    title: 'هل تُقاس السعادة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Glücksforscherin Ebba',
            'Auf einer Skala von null bis zehn: Wie zufrieden sind Sie mit Ihrem Leben?',
            'على سلّم من صفر إلى عشرة: ما مدى رضاك عن حياتك؟',
          ),
          DialogueLine(
            'Zied',
            'Heute sieben, gestern im Stau wahrscheinlich drei. Und damit rechnen Sie ernsthaft?',
            'اليوم سبعة، وأمس في الزحمة ربّما ثلاثة. وبهذا تحسبين جدّياً؟',
          ),
          DialogueLine(
            'Glücksforscherin Ebba',
            'Bei hunderttausend Befragten gleichen sich Staus aus. Übrig bleiben Muster.',
            'مع مئة ألف مشارك تتعادل الزحمات. وتبقى الأنماط.',
          ),
          DialogueLine(
            'Zied',
            'Welches hat Sie persönlich am meisten überrascht?',
            'وأي نمط فاجأك أنت أكثر؟',
          ),
          DialogueLine(
            'Glücksforscherin Ebba',
            'Dass Menschen nach einem Lottogewinn rasch wieder so zufrieden sind wie zuvor.',
            'أن الناس بعد ربح كبير يعودون بسرعة إلى رضاهم السابق.',
          ),
          DialogueLine(
            'Zied',
            'Dann wäre jede Anstrengung vergeblich, wenn wir ohnehin auf denselben Wert zurückfallen.',
            'إذن كل جهد بلا فائدة ما دمنا نعود إلى القيمة نفسها.',
          ),
          DialogueLine(
            'Glücksforscherin Ebba',
            'Nicht ganz. Verlässliche Beziehungen heben den Wert dauerhaft, Einsamkeit senkt ihn.',
            'ليس تماماً. العلاقات الثابتة ترفع القيمة على الدوام، والوحدة تخفّضها.',
          ),
          DialogueLine(
            'Zied',
            'Das hätte mir meine Großmutter auch ohne Statistik verraten. Aber gut, nun ist es belegt.',
            'كانت جدّتي ستخبرني بذلك بلا إحصاء. لكن حسناً، صار الآن مثبتاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Streben nach Glück kann unglücklich machen.',
            'السعي وراء السعادة قد يجعلك تعيساً.',
          ),
          Phrase(
            'Finnland belegt seit Jahren den Spitzenplatz.',
            'تحتلّ فنلندا المركز الأول منذ سنين.',
          ),
          Phrase(
            'Ab einem gewissen Einkommen flacht die Kurve ab.',
            'بعد دخل معيّن يخفّ ارتفاع المنحنى.',
          ),
          Phrase(
            'Dankbarkeitstagebücher wirken erstaunlich gut.',
            'دفاتر الامتنان لها أثر جيد مدهش.',
          ),
          Phrase(
            'Zufriedenheit ist leiser als Euphorie.',
            'الرضا أهدأ من النشوة.',
          ),
          Phrase(
            'Ein Leben ohne Schmerz wäre auch ein Leben ohne Tiefe.',
            'حياة بلا ألم هي أيضاً حياة بلا عمق.',
          ),
          Phrase(
            'Umfragen erfassen, was Leute angeben, nicht, was sie fühlen.',
            'تسجّل الاستطلاعات ما يقوله الناس لا ما يشعرون به.',
          ),
          Phrase(
            'Im Garten vergesse ich, auf die Uhr zu schauen.',
            'أنسى في الحديقة أن أنظر إلى الساعة.',
          ),
          Phrase(
            'Seine Heiterkeit steckt die ganze Abteilung an.',
            'مرحه ينتقل إلى القسم كلّه.',
          ),
          Phrase(
            'Ratgeber versprechen in zehn Schritten das Unmögliche.',
            'تعد كتب النصائح بالمستحيل في عشر خطوات.',
          ),
        ],
        questions: [
          Phrase(
            'Wann waren Sie das letzte Mal vollkommen zufrieden?',
            'متى كنت آخر مرّة راضياً تماماً؟',
          ),
          Phrase(
            'Was wird als Glücksquelle überschätzt?',
            'أي مصدر للسعادة نبالغ في تقديره؟',
          ),
          Phrase(
            'Sollte Politik das Wohlbefinden statt des Wachstums messen?',
            'هل ينبغي أن تقيس السياسة الرفاه بدل النموّ؟',
          ),
          Phrase(
            'Gibt es in Ihrer Sprache mehrere Wörter für Glück?',
            'هل في لغتك عدّة كلمات للسعادة؟',
          ),
          Phrase(
            'Welche kleine Gewohnheit verbessert Ihren Tag?',
            'أي عادة صغيرة تحسّن يومك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-road-not-taken',
    titleGerman: 'Der andere Lebensweg',
    title: 'طريق الحياة الآخر',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Jugendfreund Till',
            'Stell dir vor, du wärst damals mit mir nach Lissabon gegangen.',
            'تخيّلي لو أنك ذهبت معي آنذاك إلى لشبونة.',
          ),
          DialogueLine(
            'Nesrine',
            'Das habe ich mir öfter vorgestellt, als du denkst. Meistens an verregneten Montagen.',
            'تخيّلته أكثر مما تظنّ. غالباً في أيام الاثنين الممطرة.',
          ),
          DialogueLine(
            'Jugendfreund Till',
            'Und? Bereust du, dass du geblieben bist?',
            'وهل أنت نادمة على بقائك؟',
          ),
          DialogueLine(
            'Nesrine',
            'In meiner Vorstellung scheint dort immer die Sonne, und niemand muss Steuern zahlen. Mit so etwas kann kein echtes Leben mithalten.',
            'في خيالي تشرق الشمس هناك دائماً ولا يدفع أحد الضرائب. لا توجد حياة حقيقية تنافس ذلك.',
          ),
          DialogueLine(
            'Jugendfreund Till',
            'Die Wahrheit ist: Das Café ging nach acht Monaten pleite, und ich hatte ständig Heimweh.',
            'الحقيقة أن المقهى أفلس بعد ثمانية أشهر، وأني كنت أحنّ إلى الوطن دائماً.',
          ),
          DialogueLine(
            'Nesrine',
            'Davon stand auf deinen Postkarten kein Wort.',
            'لم تذكر ذلك في بطاقاتك البريدية بكلمة.',
          ),
          DialogueLine(
            'Jugendfreund Till',
            'Natürlich nicht. Ich wollte ja, dass du mich beneidest.',
            'طبعاً لا. كنت أريد أن تحسديني.',
          ),
          DialogueLine(
            'Nesrine',
            'Hat funktioniert, ein Vierteljahrhundert lang. Heute würde ich trotzdem dieselbe Tür nehmen, nur fröhlicher.',
            'نجح ذلك ربع قرن. ومع ذلك أختار اليوم الباب نفسه، لكن بمرح أكثر.',
          ),
        ],
        phrases: [
          Phrase(
            'Nicht getroffene Entscheidungen verfolgen uns am hartnäckigsten.',
            'القرارات التي لم نتّخذها هي أكثر ما يلاحقنا.',
          ),
          Phrase(
            'Hätte ich gezögert, wäre die Stelle weg gewesen.',
            'لو تردّدت لضاعت الوظيفة.',
          ),
          Phrase(
            'Im Nachhinein ist man bekanntlich immer klüger.',
            'الإنسان أكثر حكمة دائماً بعد فوات الأمر.',
          ),
          Phrase(
            'Sie wog wochenlang das Für und Wider ab.',
            'وازنت أسابيع بين الإيجابيات والسلبيات.',
          ),
          Phrase('Auch Nichtstun hat Folgen.', 'حتى عدم الفعل له نتائج.'),
          Phrase(
            'Am Scheideweg stand ich öfter, als mir lieb war.',
            'وقفت عند مفترق الطرق أكثر مما أحبّ.',
          ),
          Phrase(
            'Umkehren wäre keine Schande gewesen.',
            'لم يكن الرجوع ليكون عيباً.',
          ),
          Phrase(
            'Der Zufall hat bei mir kräftig nachgeholfen.',
            'ساعدتني الصدفة كثيراً.',
          ),
          Phrase('Zu viel Auswahl lähmt.', 'كثرة الخيارات تشلّ.'),
          Phrase(
            'Meine Umwege waren im Rückblick die besten Strecken.',
            'كانت طرقي الملتوية أجمل المراحل عندما أنظر إلى الوراء.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Weggabelung war für Ihr Leben entscheidend?',
            'أي مفترق طرق كان حاسماً في حياتك؟',
          ),
          Phrase(
            'Entscheiden Sie eher mit dem Kopf oder aus dem Bauch?',
            'هل تقرّر بعقلك أم بإحساسك؟',
          ),
          Phrase(
            'Was würden Sie Ihrem achtzehnjährigen Ich raten?',
            'بماذا تنصح نفسك وأنت في الثامنة عشرة؟',
          ),
          Phrase('Ist Reue ein nützliches Gefühl?', 'هل الندم شعور مفيد؟'),
          Phrase(
            'Wen fragen Sie vor großen Entscheidungen um Rat?',
            'من تستشير قبل القرارات الكبيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-envy',
    titleGerman: 'Der Neid unter Freunden',
    title: 'الحسد بين الأصدقاء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Malerin Undine',
            'Glückwunsch noch mal zum Preis. Ich hatte leider keine Zeit, zur Feier zu kommen.',
            'مبروك مرّة أخرى على الجائزة. للأسف لم يكن لي وقت لحضور الاحتفال.',
          ),
          DialogueLine(
            'Skander',
            'Undine, wir kennen uns seit der Akademie. Du hattest Zeit, du wolltest nicht.',
            'أوندينه، نحن نعرف بعضنا منذ الأكاديمية. كان لك وقت، لكنك لم تريدي.',
          ),
          DialogueLine(
            'Malerin Undine',
            'Gut. Ich habe es dir nicht gegönnt, und dafür verabscheue ich mich seit zwei Wochen.',
            'حسناً. لم أتمنَّ لك ذلك من قلبي، وأكره نفسي بسببه منذ أسبوعين.',
          ),
          DialogueLine(
            'Skander',
            'Danke, dass du es aussprichst. Als du vor vier Jahren in Basel ausgestellt hast, lag ich drei Nächte wach.',
            'شكراً لأنك قلت ذلك. عندما عرضت لوحاتك في بازل قبل أربع سنوات لم أنم ثلاث ليالٍ.',
          ),
          DialogueLine(
            'Malerin Undine',
            'Du? Du hast mir damals Blumen gebracht!',
            'أنت؟ لقد أحضرت لي آنذاك زهوراً!',
          ),
          DialogueLine(
            'Skander',
            'Mit zusammengebissenen Zähnen. Danach habe ich allerdings gemalt wie nie zuvor.',
            'وأنا أكتم غيظي. لكني بعدها رسمت كما لم أرسم من قبل.',
          ),
          DialogueLine(
            'Malerin Undine',
            'Also ist Neid ein Kompass, der zeigt, was man eigentlich will?',
            'إذن الحسد بوصلة تدلّنا على ما نريده فعلاً؟',
          ),
          DialogueLine(
            'Skander',
            'Solange man ihm folgt und nicht dem anderen die Farben versteckt. Zeig mir, woran du sitzt.',
            'ما دمنا نتبعها ولا نخفي ألوان غيرنا. أريني ما تعملين عليه.',
          ),
        ],
        phrases: [
          Phrase(
            'Vergleiche hinken und schmerzen trotzdem.',
            'المقارنات غير دقيقة ومع ذلك تؤلم.',
          ),
          Phrase(
            'Im Netz sehen wir ausschließlich die Schaufenster der anderen.',
            'لا نرى على الإنترنت إلا واجهات الآخرين.',
          ),
          Phrase(
            'Schadenfreude hinterlässt einen schalen Nachgeschmack.',
            'الشماتة تترك طعماً سيّئاً.',
          ),
          Phrase(
            'Seine Missgunst verbarg er hinter Ironie.',
            'أخفى حسده خلف السخرية.',
          ),
          Phrase(
            'Man beneidet selten Fremde, eher den Nachbarn.',
            'نادراً ما نحسد الغرباء، بل الجار.',
          ),
          Phrase(
            'Anerkennung ist keine begrenzte Ware.',
            'التقدير ليس سلعة محدودة.',
          ),
          Phrase(
            'Hinter dem Erfolg verschwinden die Jahre des Scheiterns.',
            'تختفي سنوات الفشل خلف النجاح.',
          ),
          Phrase(
            'Sie gönnt jedem alles, und das von Herzen.',
            'تتمنّى الخير لكل الناس من قلبها.',
          ),
          Phrase(
            'Unter Geschwistern bleibt Rivalität oft lebenslang.',
            'كثيراً ما تبقى المنافسة بين الإخوة مدى الحياة.',
          ),
          Phrase(
            'Ein ehrliches Geständnis rettete die Freundschaft.',
            'أنقذ اعتراف صادق الصداقة.',
          ),
        ],
        questions: [
          Phrase('Worum beneiden Sie andere?', 'على ماذا تحسد الآخرين؟'),
          Phrase(
            'Kann Neid zu etwas Gutem führen?',
            'هل يمكن أن يؤدّي الحسد إلى شيء جيد؟',
          ),
          Phrase(
            'Freuen Sie sich leicht über Erfolge Ihrer Freunde?',
            'هل تفرح بسهولة لنجاح أصدقائك؟',
          ),
          Phrase(
            'Wie wehrt man sich gegen ständiges Vergleichen?',
            'كيف نقاوم المقارنة المستمرّة؟',
          ),
          Phrase(
            'Würden Sie einem Freund solche Gefühle gestehen?',
            'هل تعترف لصديق بمثل هذه المشاعر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-false-memory',
    titleGerman: 'Wenn das Gedächtnis erfindet',
    title: 'عندما تخترع الذاكرة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Tante Roswitha',
            'Damals am Gardasee bist du vom Steg gefallen, und ich habe dich herausgezogen. In voller Kleidung!',
            'في ذلك الصيف عند بحيرة غاردا سقطت من الرصيف وأنا أخرجتك. بكل ثيابي!',
          ),
          DialogueLine(
            'Hajer',
            'Merkwürdig. In meiner Erinnerung warst du auf dem Markt, und herausgezogen hat mich Papa.',
            'غريب. في ذاكرتي كنت أنت في السوق، وأبي هو من أخرجني.',
          ),
          DialogueLine(
            'Tante Roswitha',
            'Unsinn, ich spüre heute noch das nasse Kleid!',
            'كلام فارغ، ما زلت أحسّ اليوم بالثوب المبلّل!',
          ),
          DialogueLine(
            'Hajer',
            'Das glaube ich dir sogar. Das Gehirn speichert keine Filme, es baut die Szene jedes Mal neu zusammen.',
            'أصدّقك في ذلك حتى. الدماغ لا يحفظ أفلاماً، بل يركّب المشهد من جديد كل مرّة.',
          ),
          DialogueLine(
            'Tante Roswitha',
            'Du willst behaupten, ich hätte mir das ausgedacht?',
            'هل تقصدين أني اخترعت ذلك؟',
          ),
          DialogueLine(
            'Hajer',
            'Nicht absichtlich. Jemand erzählt eine Geschichte oft genug, und irgendwann steht man selbst darin.',
            'ليس عمداً. يروي أحد القصّة مرّات كثيرة، وفي وقت ما تجدين نفسك فيها.',
          ),
          DialogueLine(
            'Tante Roswitha',
            'Dann sehen wir ins Fotoalbum. Da müsste es ein Bild geben.',
            'إذن ننظر في ألبوم الصور. لا بدّ أن هناك صورة.',
          ),
          DialogueLine(
            'Hajer',
            'Hier! Und triefend nass ist weder Papa noch du, sondern Onkel Herbert.',
            'ها هي! والمبلّل تماماً ليس أبي ولا أنت، بل العمّ هربرت.',
          ),
        ],
        phrases: [
          Phrase(
            'Zeugenaussagen gelten als erstaunlich unzuverlässig.',
            'تُعدّ شهادات الشهود غير موثوقة بشكل مدهش.',
          ),
          Phrase(
            'Gerüche wecken Bilder, die ich verloren glaubte.',
            'الروائح توقظ صوراً ظننتها ضاعت.',
          ),
          Phrase(
            'Vor dem dritten Geburtstag bleibt kaum etwas haften.',
            'لا يكاد يبقى في الذاكرة شيء مما قبل الثالثة.',
          ),
          Phrase(
            'Suggestive Fragen verfälschen die Antwort.',
            'الأسئلة الموجِّهة تشوّه الجواب.',
          ),
          Phrase(
            'Mein Bruder schwört auf eine ganz andere Version.',
            'يقسم أخي على رواية مختلفة تماماً.',
          ),
          Phrase(
            'Vergessen ist keine Panne, sondern eine Leistung.',
            'النسيان ليس عطلاً بل إنجاز.',
          ),
          Phrase(
            'Mit jedem Erzählen verschiebt sich ein Detail.',
            'مع كل رواية يتغيّر تفصيل.',
          ),
          Phrase(
            'Sie führt seit ihrer Schulzeit lückenlos Tagebuch.',
            'تكتب يومياتها بلا انقطاع منذ المدرسة.',
          ),
          Phrase(
            'Der Schreck brannte sich unauslöschlich ein.',
            'انطبع الفزع في الذاكرة إلى الأبد.',
          ),
          Phrase(
            'Gemeinsame Legenden halten eine Familie zusammen.',
            'الحكايات المشتركة تجمع العائلة.',
          ),
        ],
        questions: [
          Phrase('Welche ist Ihre früheste Erinnerung?', 'ما أقدم ذكرى عندك؟'),
          Phrase(
            'Haben Sie sich schon einmal an etwas Falsches erinnert?',
            'هل تذكّرت يوماً شيئاً لم يحدث كذلك؟',
          ),
          Phrase(
            'Was möchten Sie auf keinen Fall vergessen?',
            'ماذا لا تريد أن تنساه أبداً؟',
          ),
          Phrase(
            'Wie merken Sie sich Neues am besten?',
            'كيف تحفظ الأشياء الجديدة أفضل؟',
          ),
          Phrase(
            'Verändern Fotos unsere Erinnerungen?',
            'هل تغيّر الصور ذكرياتنا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-silent-retreat',
    titleGerman: 'Zehn Tage ohne ein Wort',
    title: 'عشرة أيام بلا كلمة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Arbeitskollege Volker',
            'Zehn Tage lang kein Wort? Ich halte es ja kaum im Aufzug aus.',
            'عشرة أيام بلا كلمة؟ أنا لا أكاد أتحمّل الصمت في المصعد.',
          ),
          DialogueLine(
            'Dorra',
            'Die ersten zwei waren furchtbar. Mir fiel auf, wie laut es in meinem eigenen Kopf zugeht.',
            'كان اليومان الأولان فظيعين. لاحظت كم الضجيج كبير في رأسي أنا.',
          ),
          DialogueLine(
            'Arbeitskollege Volker',
            'Und worüber streitet man da mit sich selbst?',
            'وفيمَ يتجادل الإنسان هناك مع نفسه؟',
          ),
          DialogueLine(
            'Dorra',
            'Über Mails, die ich hätte schreiben sollen. Über ein Gespräch von neunzehnhundertneunundneunzig. Lauter Kleinkram.',
            'عن رسائل كان عليّ أن أكتبها. وعن حديث من سنة ألف وتسعمئة وتسع وتسعين. أشياء تافهة كلّها.',
          ),
          DialogueLine(
            'Arbeitskollege Volker',
            'Klingt nicht gerade nach Erleuchtung.',
            'لا يبدو ذلك كنور الحكمة.',
          ),
          DialogueLine(
            'Dorra',
            'War es auch nicht. Aber am sechsten Tag hörte ich beim Abspülen zum ersten Mal wirklich das Wasser.',
            'ولم يكن كذلك. لكني في اليوم السادس سمعت صوت الماء حقاً لأول مرّة وأنا أغسل الصحون.',
          ),
          DialogueLine(
            'Arbeitskollege Volker',
            'Und dafür bezahlst du? Mein Geschirr kannst du umsonst haben.',
            'وتدفعين من أجل ذلك؟ صحوني أعطيها لك مجاناً.',
          ),
          DialogueLine(
            'Dorra',
            'Spotte nur. Du bist der Erste seit Langem, dem ich zugehört habe, ohne schon an meine Antwort zu denken.',
            'اسخر كما تشاء. أنت أول شخص منذ زمن أستمع إليه من دون أن أفكّر في جوابي.',
          ),
        ],
        phrases: [
          Phrase(
            'Stille ist mehr als die Abwesenheit von Lärm.',
            'السكون أكثر من غياب الضجيج.',
          ),
          Phrase(
            'Um vier Uhr früh weckte uns ein Gong.',
            'كان جرس يوقظنا في الرابعة صباحاً.',
          ),
          Phrase(
            'Dauerberieselung stumpft die Sinne ab.',
            'الضجيج المستمرّ يضعف الحواسّ.',
          ),
          Phrase(
            'Ohne Handy tastete meine Hand ständig in die leere Tasche.',
            'بلا هاتف كانت يدي تبحث دائماً في الجيب الفارغ.',
          ),
          Phrase(
            'Nicht jeder verträgt das Alleinsein mit den eigenen Gedanken.',
            'ليس كل إنسان يتحمّل الوحدة مع أفكاره.',
          ),
          Phrase(
            'Die Mahlzeiten nahmen wir wortlos ein.',
            'كنّا نأكل من دون كلام.',
          ),
          Phrase(
            'Achtsamkeit ist zum Milliardengeschäft geworden.',
            'صار التأمّل تجارة بالمليارات.',
          ),
          Phrase(
            'Zurück im Büro kam mir alles schrill vor.',
            'عندما رجعت إلى المكتب بدا لي كل شيء صاخباً.',
          ),
          Phrase(
            'Innere Unruhe lässt sich nicht wegbefehlen.',
            'القلق الداخلي لا يزول بأمر.',
          ),
          Phrase(
            'Ein Atemzug genügt mitunter als Pause.',
            'يكفي نفَس واحد أحياناً كاستراحة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange könnten Sie schweigen?',
            'كم تستطيع أن تبقى صامتاً؟',
          ),
          Phrase(
            'Wo finden Sie im Alltag Ruhe?',
            'أين تجد الهدوء في حياتك اليومية؟',
          ),
          Phrase(
            'Ist Ihnen Stille in Gesellschaft unangenehm?',
            'هل يزعجك الصمت وأنت مع الناس؟',
          ),
          Phrase(
            'Worauf könnten Sie zehn Tage lang verzichten?',
            'عن ماذا تستطيع أن تستغني عشرة أيام؟',
          ),
          Phrase(
            'Was hören Sie, wenn alles still ist?',
            'ماذا تسمع عندما يهدأ كل شيء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-altruism',
    titleGerman: 'Gibt es selbstlose Hilfe?',
    title: 'هل توجد مساعدة بلا مصلحة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Philosophielehrer Magnus',
            'Meine These: Wir helfen, weil es sich gut anfühlt. Also handeln wir letztlich eigennützig.',
            'رأيي: نساعد لأن ذلك يشعرنا بالراحة. إذن نتصرّف في النهاية لمصلحتنا.',
          ),
          DialogueLine(
            'Ghofrane',
            'Vor zwei Jahren habe ich einem Unbekannten eine Niere gespendet. Gut angefühlt hat sich das zunächst überhaupt nicht.',
            'قبل سنتين تبرّعت بكلية لشخص لا أعرفه. ولم يكن الشعور جيداً في البداية أبداً.',
          ),
          DialogueLine(
            'Philosophielehrer Magnus',
            'Das ringt mir Respekt ab. Und danach? Kein bisschen Stolz?',
            'هذا يفرض احترامي. وبعدها؟ ألم تشعري بقليل من الفخر؟',
          ),
          DialogueLine(
            'Ghofrane',
            'Doch, durchaus. Aber dass mich etwas freut, beweist nicht, dass ich es deswegen getan habe.',
            'بلى، طبعاً. لكن فرحي بالشيء لا يثبت أني فعلته من أجل ذلك.',
          ),
          DialogueLine(
            'Philosophielehrer Magnus',
            'Sie trennen also die Folge vom Motiv. Ein starkes Argument.',
            'إذن تفصلين بين النتيجة والدافع. حجّة قوية.',
          ),
          DialogueLine(
            'Ghofrane',
            'Als meine Tochter in den Bach fiel, bin ich auch nicht hinterhergesprungen, um mich edel zu fühlen.',
            'عندما سقطت ابنتي في الجدول لم أقفز خلفها لأشعر بالنبل أيضاً.',
          ),
          DialogueLine(
            'Philosophielehrer Magnus',
            'Bei der eigenen Tochter spricht die Biologie mit. Bei einem Fremden nicht.',
            'مع ابنتك تتدخّل الطبيعة. ومع غريب لا.',
          ),
          DialogueLine(
            'Ghofrane',
            'Eben deshalb sitze ich hier als Gegenbeispiel. Setzen Sie das ruhig in Ihr Skript.',
            'لهذا بالضبط أجلس هنا كمثال معاكس. ضع ذلك في محاضرتك.',
          ),
        ],
        phrases: [
          Phrase(
            'Anonyme Spender erwarten keinen Beifall.',
            'المتبرّعون المجهولون لا ينتظرون التصفيق.',
          ),
          Phrase(
            'Das Motiv ist dem Hungernden gleichgültig.',
            'الدافع لا يهمّ الجائع.',
          ),
          Phrase(
            'Schon Kleinkinder heben Fremden heruntergefallene Dinge auf.',
            'حتى الأطفال الصغار يلتقطون للغرباء ما يسقط منهم.',
          ),
          Phrase(
            'Wer sich aufopfert, verlernt, Bitten auszuschlagen.',
            'من يضحّي بنفسه ينسى كيف يرفض الطلبات.',
          ),
          Phrase(
            'Gutes zu tun und darüber zu reden schließt sich nicht aus.',
            'فعل الخير والحديث عنه لا يتعارضان.',
          ),
          Phrase(
            'Er half, ohne nach dem Namen zu fragen.',
            'ساعد من دون أن يسأل عن الاسم.',
          ),
          Phrase(
            'Mitgefühl ermüdet angesichts der Fülle an Katastrophen.',
            'التعاطف يتعب أمام كثرة الكوارث.',
          ),
          Phrase(
            'Manche Hilfe dient hauptsächlich dem Image.',
            'بعض المساعدة هدفه تحسين الصورة أساساً.',
          ),
          Phrase(
            'Vom Empfänger habe ich nie etwas gehört, und das ist in Ordnung.',
            'لم أسمع شيئاً من المستلم، وهذا لا بأس به.',
          ),
          Phrase(
            'Großzügigkeit setzt keinen Reichtum voraus.',
            'الكرم لا يحتاج إلى غنى.',
          ),
        ],
        questions: [
          Phrase('Wann hat Ihnen ein Fremder geholfen?', 'متى ساعدك شخص غريب؟'),
          Phrase(
            'Würden Sie einem Unbekannten ein Organ spenden?',
            'هل تتبرّع بعضو لشخص لا تعرفه؟',
          ),
          Phrase(
            'Zählt bei einer guten Tat die Absicht?',
            'هل للنيّة أهمية في العمل الطيّب؟',
          ),
          Phrase(
            'Wo liegen die Grenzen Ihrer Hilfsbereitschaft?',
            'أين حدود استعدادك للمساعدة؟',
          ),
          Phrase(
            'Wie lernt ein Mensch, an andere zu denken?',
            'كيف يتعلّم الإنسان أن يفكّر في غيره؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-civil-courage',
    titleGerman: 'Wegschauen oder eingreifen?',
    title: 'نتجاهل أم نتدخّل؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Trainerin Friederike',
            'Sie sagten vorhin, eine Szene in der U-Bahn lasse Sie nicht in Ruhe.',
            'قلت قبل قليل إن مشهداً في المترو لا يتركك في سلام.',
          ),
          DialogueLine(
            'Anouar',
            'Ein Mann hat eine Frau wegen ihres Kopftuchs angebrüllt. Zwanzig Leute starrten auf den Boden, und ich war einer davon.',
            'صرخ رجل في وجه امرأة بسبب حجابها. حدّق عشرون شخصاً في الأرض، وكنت واحداً منهم.',
          ),
          DialogueLine(
            'Trainerin Friederike',
            'Je mehr Menschen zusehen, desto weniger fühlt sich der Einzelne zuständig. Das ist gut erforscht.',
            'كلما زاد عدد المتفرّجين قلّ شعور الفرد بالمسؤولية. وهذا مدروس جيداً.',
          ),
          DialogueLine(
            'Anouar',
            'Eine Erklärung, aber keine Entschuldigung. Ich hatte schlicht Angst.',
            'هذا تفسير وليس عذراً. كنت خائفاً ببساطة.',
          ),
          DialogueLine(
            'Trainerin Friederike',
            'Angst ist vernünftig. Niemand verlangt, dass Sie sich dazwischenwerfen. Sprechen Sie die Frau an, nicht den Mann.',
            'الخوف معقول. لا أحد يطلب أن ترمي نفسك بينهما. تحدّث إلى المرأة لا إلى الرجل.',
          ),
          DialogueLine(
            'Anouar',
            'Einfach so? Was sage ich denn zu ihr?',
            'هكذا ببساطة؟ وماذا أقول لها؟',
          ),
          DialogueLine(
            'Trainerin Friederike',
            '„Hier ist noch ein Platz frei, kommen Sie zu uns.“ Das nimmt dem Angreifer die Bühne.',
            '«هنا مكان فارغ، تعالي إلينا». هذا يأخذ من المعتدي مسرحه.',
          ),
          DialogueLine(
            'Anouar',
            'So einfach, und mir ist es nicht eingefallen. Können wir das jetzt gleich üben?',
            'بهذه السهولة، ولم يخطر على بالي. هل نتدرّب على ذلك الآن؟',
          ),
        ],
        phrases: [
          Phrase(
            'Umstehende direkt anzusprechen durchbricht die Starre.',
            'مخاطبة الواقفين مباشرة تكسر الجمود.',
          ),
          Phrase(
            'Bringen Sie sich niemals selbst in Gefahr.',
            'لا تعرّض نفسك للخطر أبداً.',
          ),
          Phrase(
            'Merken Sie sich Kleidung, Größe und Fluchtrichtung.',
            'احفظ الملابس والطول واتجاه الهرب.',
          ),
          Phrase(
            'Unterlassene Hilfeleistung kann bestraft werden.',
            'عدم تقديم المساعدة قد يعاقَب عليه.',
          ),
          Phrase(
            'Den Täter siezt man, damit niemand an einen Privatstreit glaubt.',
            'نخاطب المعتدي بصيغة الاحترام حتى لا يظنّ أحد أنه خلاف شخصي.',
          ),
          Phrase('Mut wächst mit der Übung.', 'الشجاعة تكبر بالتدريب.'),
          Phrase(
            'Hinterher fragte sie jemand, ob sie begleitet werden wolle.',
            'بعد ذلك سألها أحد إن كانت تريد من يرافقها.',
          ),
          Phrase(
            'Auch am Stammtisch lohnt sich Widerspruch.',
            'الاعتراض مفيد حتى في جلسات الأصدقاء.',
          ),
          Phrase(
            'Wer verstummt, überlässt dem Lautesten das Feld.',
            'من يسكت يترك الساحة لصاحب الصوت الأعلى.',
          ),
          Phrase(
            'Eine Schülerin stellte sich schützend vor den Jungen.',
            'وقفت تلميذة أمام الولد لتحميه.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal für jemanden Partei ergriffen?',
            'هل دافعت يوماً عن شخص؟',
          ),
          Phrase(
            'Weshalb greifen so wenige ein?',
            'لماذا يتدخّل القليلون فقط؟',
          ),
          Phrase(
            'Was hätten Sie in dieser Situation getan?',
            'ماذا كنت ستفعل في هذا الموقف؟',
          ),
          Phrase('Wer ist für Sie ein Vorbild an Mut?', 'من قدوتك في الشجاعة؟'),
          Phrase(
            'Sollte Zivilcourage Schulfach sein?',
            'هل ينبغي أن تُدرَّس الشجاعة المدنية في المدرسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-perfectionism',
    titleGerman: 'Gut genug ist gut genug',
    title: 'الجيد يكفي',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Coach Henrike',
            'Wie viele Fassungen Ihres Berichts existieren inzwischen?',
            'كم نسخة من تقريرك صارت موجودة؟',
          ),
          DialogueLine(
            'Aziz',
            'Einunddreißig. Die elfte war vermutlich die beste, aber das merke ich immer erst hinterher.',
            'إحدى وثلاثون. الحادية عشرة كانت الأفضل على الأرجح، لكني لا ألاحظ ذلك إلا متأخّراً.',
          ),
          DialogueLine(
            'Coach Henrike',
            'Was befürchten Sie, wenn Sie Nummer elf abgeschickt hätten?',
            'ممّ كنت تخاف لو أرسلت النسخة الحادية عشرة؟',
          ),
          DialogueLine(
            'Aziz',
            'Dass jemand einen Fehler findet und daraus schließt, ich sei unfähig.',
            'أن يجد أحد خطأ ويستنتج منه أني عاجز.',
          ),
          DialogueLine(
            'Coach Henrike',
            'Schließen Sie bei Kollegen ebenfalls von einem Tippfehler auf den ganzen Menschen?',
            'هل تحكم أنت أيضاً على زملائك كلّهم من خطأ مطبعي؟',
          ),
          DialogueLine(
            'Aziz',
            'Natürlich nicht. Das wäre absurd.',
            'طبعاً لا. يكون ذلك سخيفاً.',
          ),
          DialogueLine(
            'Coach Henrike',
            'Dann vereinbaren wir ein Experiment: Der nächste Bericht geht raus, sobald drei Viertel stehen.',
            'إذن نتّفق على تجربة: يُرسل التقرير القادم حين يجهز ثلاثة أرباعه.',
          ),
          DialogueLine(
            'Aziz',
            'Mir wird schon beim Gedanken schwindlig. Aber einunddreißig Fassungen sind auch keine Lösung.',
            'يدور رأسي لمجرّد التفكير في ذلك. لكن إحدى وثلاثين نسخة ليست حلاً أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Hohe Ansprüche spornen an, überhöhte lähmen.',
            'المعايير العالية تحفّز، والمبالغ فيها تشلّ.',
          ),
          Phrase(
            'Aufschieben ist oft verkleidete Versagensangst.',
            'التأجيل كثيراً ما يكون خوفاً مقنّعاً من الفشل.',
          ),
          Phrase(
            'Unter Zeitdruck war ich seltsamerweise befreiter.',
            'كنت تحت ضغط الوقت أكثر حرية على نحو غريب.',
          ),
          Phrase(
            'Lob prallt an ihr ab, Kritik bleibt haften.',
            'المدح لا يؤثّر فيها والنقد يبقى.',
          ),
          Phrase(
            'Delegieren gelingt mir kaum.',
            'لا أكاد أستطيع أن أوزّع العمل على غيري.',
          ),
          Phrase(
            'In der Chirurgie wünsche ich mir allerdings Perfektionisten.',
            'لكني أتمنّى الكمال في الجراحة طبعاً.',
          ),
          Phrase(
            'Die letzten fünf Prozent verschlingen die halbe Zeit.',
            'تأخذ آخر خمسة في المئة نصف الوقت.',
          ),
          Phrase(
            'Bei einer Zwei erkundigten sich meine Eltern, was zur Eins gefehlt habe.',
            'عندما أحصل على درجة جيدة كان والداي يسألان عمّا نقصني لأكون الأول.',
          ),
          Phrase(
            'Japanische Keramiker vergolden die Bruchstellen.',
            'يطلي صانعو الخزف اليابانيون مواضع الكسر بالذهب.',
          ),
          Phrase(
            'Sie setzt sich inzwischen bewusst Abgabetermine.',
            'صارت تحدّد لنفسها مواعيد تسليم عن قصد.',
          ),
        ],
        questions: [
          Phrase(
            'In welchen Bereichen sind Sie zu streng mit sich?',
            'في أي مجالات أنت قاسٍ على نفسك؟',
          ),
          Phrase(
            'Wie erkennen Sie, dass etwas fertig ist?',
            'كيف تعرف أن الشيء اكتمل؟',
          ),
          Phrase(
            'Ist Perfektionismus eine Stärke oder eine Schwäche?',
            'هل حبّ الكمال قوّة أم ضعف؟',
          ),
          Phrase('Welcher Fehler hat Ihnen genützt?', 'أي خطأ أفادك؟'),
          Phrase('Wer hat Ihre Ansprüche geprägt?', 'من شكّل معاييرك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-grief-colleague',
    titleGerman: 'Worte für das Unsagbare',
    title: 'كلمات لما لا يُقال',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Kollegin Mechthild',
            'Morgen kommt Arnold zurück. Ich weiß überhaupt nicht, was man in so einem Fall sagt.',
            'غداً يعود أرنولد. لا أعرف أبداً ماذا يقول الإنسان في مثل هذه الحالة.',
          ),
          DialogueLine(
            'Nader',
            'Nach dem Tod meiner Frau wechselten Bekannte die Straßenseite. Das war schlimmer als jeder ungeschickte Satz.',
            'بعد وفاة زوجتي كان المعارف يغيّرون الرصيف. وكان ذلك أسوأ من أي جملة غير موفّقة.',
          ),
          DialogueLine(
            'Kollegin Mechthild',
            'Aus Verlegenheit, nehme ich an. Mir ginge es wahrscheinlich genauso.',
            'من الحرج على ما أظنّ. ربّما كنت سأفعل مثلهم.',
          ),
          DialogueLine(
            'Nader',
            'Sag ihm genau das: dass dir die Worte fehlen. Das ist wahr, und es genügt.',
            'قولي له هذا بالضبط: إن الكلمات تنقصك. هذا صحيح ويكفي.',
          ),
          DialogueLine(
            'Kollegin Mechthild',
            'Und wenn er im Gespräch zu weinen beginnt?',
            'وإذا بدأ يبكي أثناء الحديث؟',
          ),
          DialogueLine(
            'Nader',
            'Dann bleibst du sitzen. Trösten heißt nicht, die Tränen abzustellen.',
            'عندها تبقين جالسة. المواساة لا تعني إيقاف الدموع.',
          ),
          DialogueLine(
            'Kollegin Mechthild',
            'Soll ich den Namen des Jungen überhaupt erwähnen?',
            'وهل أذكر اسم الولد أصلاً؟',
          ),
          DialogueLine(
            'Nader',
            'Unbedingt. Er fürchtet nichts mehr, als dass alle so tun, als hätte es Jonas nie gegeben.',
            'نعم، بالتأكيد. أكثر ما يخافه أن يتصرّف الجميع كأن يوناس لم يكن موجوداً.',
          ),
        ],
        phrases: [
          Phrase(
            'Trauer verläuft in Wellen, nicht in Etappen.',
            'الحزن يأتي في موجات لا في مراحل.',
          ),
          Phrase(
            '„Das wird schon wieder“ ist gut gemeint und falsch.',
            'جملة «سيمرّ كل شيء» نيّتها حسنة لكنها خاطئة.',
          ),
          Phrase(
            'Wir übernahmen stillschweigend seine Nachmittagstermine.',
            'تولّينا مواعيده بعد الظهر من دون كلام.',
          ),
          Phrase(
            'Ein Topf Suppe vor der Tür sagte mehr als jede Karte.',
            'قدر حساء أمام الباب قال أكثر من كل بطاقة.',
          ),
          Phrase(
            'Den ersten Jahrestag vermerke ich mir im Kalender.',
            'أسجّل الذكرى الأولى في تقويمي.',
          ),
          Phrase(
            'Beileidsbekundungen dürfen schlicht sein.',
            'يمكن أن تكون التعزية بسيطة.',
          ),
          Phrase(
            'Zeit heilt nicht, sie macht den Schmerz bewohnbar.',
            'الوقت لا يشفي، بل يجعل العيش مع الألم ممكناً.',
          ),
          Phrase('Trauernde dürfen auch lachen.', 'يحقّ للحزين أن يضحك أيضاً.'),
          Phrase(
            'Sein Platz am Tisch blieb ein Jahr lang leer.',
            'بقي مكانه على الطاولة فارغاً سنة كاملة.',
          ),
          Phrase(
            'Biete etwas Konkretes an statt eines vagen „Melde dich“.',
            'اعرض شيئاً محدّداً بدل عبارة غامضة مثل «اتّصل بي».',
          ),
        ],
        questions: [
          Phrase(
            'Was hat Ihnen in einer schweren Zeit geholfen?',
            'ماذا ساعدك في وقت صعب؟',
          ),
          Phrase(
            'Wie wird in Ihrer Kultur getrauert?',
            'كيف يكون الحداد في ثقافتك؟',
          ),
          Phrase(
            'Welche gut gemeinten Sätze sollte man vermeiden?',
            'أي جمل حسنة النيّة ينبغي تجنّبها؟',
          ),
          Phrase(
            'Wie viel Raum darf Trauer am Arbeitsplatz einnehmen?',
            'كم من المكان يمكن أن يأخذه الحزن في العمل؟',
          ),
          Phrase(
            'Warum reden wir so ungern über den Tod?',
            'لماذا لا نحبّ الحديث عن الموت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-nostalgia',
    titleGerman: 'Früher war alles besser?',
    title: 'هل كان كل شيء أفضل في الماضي؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Opa Lorenz',
            'Damals ließen wir die Haustür offen, und jeder half jedem.',
            'آنذاك كنّا نترك الباب مفتوحاً، وكان كل واحد يساعد الآخر.',
          ),
          DialogueLine(
            'Yesmine',
            'Oma erzählt, sie habe dich um Erlaubnis bitten müssen, bevor sie arbeiten ging.',
            'تقول جدّتي إنها كانت تحتاج إلى إذنك قبل أن تعمل.',
          ),
          DialogueLine(
            'Opa Lorenz',
            'Das stand so im Gesetz! Ich habe nie nein gesagt.',
            'هكذا كان القانون! أنا لم أرفض قطّ.',
          ),
          DialogueLine(
            'Yesmine',
            'Dass du es überhaupt hättest sagen können, genügt mir schon.',
            'يكفيني أنك كنت تستطيع أن ترفض.',
          ),
          DialogueLine(
            'Opa Lorenz',
            'Na gut, da hast du einen Punkt. Aber die Tomaten schmeckten noch nach Tomaten.',
            'حسناً، معك حقّ في هذا. لكن الطماطم كان لها طعم الطماطم.',
          ),
          DialogueLine(
            'Yesmine',
            'Oder du warst sieben und hattest den ganzen Tag draußen gespielt.',
            'أو كنت في السابعة ولعبت خارج البيت طوال اليوم.',
          ),
          DialogueLine(
            'Opa Lorenz',
            'Du meinst, ich vermisse gar nicht die Zeit, sondern den Jungen, der ich war?',
            'تقصدين أني لا أشتاق إلى ذلك الزمن بل إلى الولد الذي كنته؟',
          ),
          DialogueLine(
            'Yesmine',
            'Vielleicht beides. Erzähl mir von ihm, ich schreibe mit.',
            'ربّما الاثنان. حدّثني عنه وأنا أكتب.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Erinnerung zeichnet mit weichem Stift.',
            'الذاكرة ترسم بقلم ناعم.',
          ),
          Phrase(
            'Schallplatten erleben eine unerwartete Renaissance.',
            'تعود أسطوانات الموسيقى إلى الحياة على غير توقّع.',
          ),
          Phrase(
            'Werbung verkauft uns die Kindheit zurück.',
            'تبيعنا الإعلانات طفولتنا من جديد.',
          ),
          Phrase(
            'Vom Kohlenschleppen schwärmt seltsamerweise keiner.',
            'الغريب أن لا أحد يتغنّى بحمل الفحم.',
          ),
          Phrase(
            'Heimweh nach einer Zeit lässt sich mit keiner Reise stillen.',
            'الحنين إلى زمن لا تشفيه أي رحلة.',
          ),
          Phrase(
            'In Krisen blicken Menschen lieber zurück als nach vorn.',
            'في الأزمات يفضّل الناس النظر إلى الوراء لا إلى الأمام.',
          ),
          Phrase(
            'Der Duft von Bohnerwachs, und ich bin wieder acht.',
            'رائحة شمع الأرضية، فإذا أنا في الثامنة من جديد.',
          ),
          Phrase(
            'Sie hebt sogar abgelaufene Fahrkarten auf.',
            'تحتفظ حتى بالتذاكر القديمة.',
          ),
          Phrase(
            'Jede Generation hält die nächste für verdorben.',
            'كل جيل يرى الجيل التالي فاسداً.',
          ),
          Phrase(
            'Damals starben Kinder an Krankheiten, die wir kaum noch kennen.',
            'كان الأطفال آنذاك يموتون من أمراض لا نكاد نعرفها اليوم.',
          ),
        ],
        questions: [
          Phrase(
            'Was vermissen Sie aus Ihrer Kindheit?',
            'ماذا تفتقد من طفولتك؟',
          ),
          Phrase(
            'In welcher Epoche hätten Sie gern gelebt?',
            'في أي عصر كنت تودّ أن تعيش؟',
          ),
          Phrase(
            'Was ist heute eindeutig besser als vor fünfzig Jahren?',
            'ما الذي صار اليوم أفضل بوضوح مما كان قبل خمسين سنة؟',
          ),
          Phrase('Wann wird Nostalgie gefährlich?', 'متى يصبح الحنين خطراً؟'),
          Phrase(
            'Welches Lied versetzt Sie in die Vergangenheit?',
            'أي أغنية تعيدك إلى الماضي؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-introverts',
    titleGerman: 'Leise in einer lauten Welt',
    title: 'هادئ في عالم صاخب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Teamleiterin Kordula',
            'In den Sitzungen höre ich Sie kaum. Fehlt es Ihnen an Selbstvertrauen?',
            'لا أكاد أسمعك في الاجتماعات. هل تنقصك الثقة بالنفس؟',
          ),
          DialogueLine(
            'Rami',
            'Nein, an Pausen. Bis ich meinen Gedanken geordnet habe, sind die anderen beim übernächsten Punkt.',
            'لا، بل تنقصني الوقفات. حين أرتّب فكرتي يكون الآخرون قد تجاوزوها بنقطتين.',
          ),
          DialogueLine(
            'Teamleiterin Kordula',
            'Schnelligkeit gehört in unserer Branche nun einmal dazu.',
            'السرعة جزء من مجالنا.',
          ),
          DialogueLine(
            'Rami',
            'Mag sein. Den Rechenfehler im Angebot habe aber ich gefunden, allein, um halb acht, als es still war.',
            'ربّما. لكني أنا من وجد الخطأ الحسابي في العرض، وحدي، في السابعة والنصف حين كان المكان هادئاً.',
          ),
          DialogueLine(
            'Teamleiterin Kordula',
            'Der hätte uns vierzigtausend Euro gekostet. Warum haben Sie das nicht in der Runde gesagt?',
            'كان سيكلّفنا أربعين ألف يورو. لماذا لم تقل ذلك أمام الجميع؟',
          ),
          DialogueLine(
            'Rami',
            'Ich habe es Ihnen geschrieben. Die Mail begann mit den Worten „Dringend“.',
            'كتبت لك ذلك. وكانت الرسالة تبدأ بكلمة «عاجل».',
          ),
          DialogueLine(
            'Teamleiterin Kordula',
            'Und ich habe sie zwischen zwei Meetings überflogen. Was würde Ihnen helfen?',
            'وأنا مررت عليها بسرعة بين اجتماعين. ما الذي يساعدك؟',
          ),
          DialogueLine(
            'Rami',
            'Die Fragen einen Tag vorher und fünf Minuten schriftliches Nachdenken zu Beginn. Davon profitieren auch die Lauten.',
            'أن تصلني الأسئلة قبل يوم، وخمس دقائق للتفكير كتابةً في البداية. وهذا يفيد أصحاب الصوت العالي أيضاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Zurückhaltung wird vorschnell als Desinteresse gedeutet.',
            'يُفسَّر التحفّظ بسرعة على أنه عدم اهتمام.',
          ),
          Phrase(
            'Großraumbüros zehren an meinen Kräften.',
            'المكاتب المفتوحة تستنزف طاقتي.',
          ),
          Phrase(
            'Nach einer Party brauche ich einen Tag für mich.',
            'بعد الحفلة أحتاج إلى يوم لنفسي.',
          ),
          Phrase(
            'Schüchtern ist nicht dasselbe wie introvertiert.',
            'الخجول ليس كالانطوائي.',
          ),
          Phrase(
            'Die lauteste Idee ist nicht zwangsläufig die klügste.',
            'الفكرة الأعلى صوتاً ليست بالضرورة الأذكى.',
          ),
          Phrase(
            'Er blüht erst im Gespräch unter vier Augen auf.',
            'لا يتفتّح إلا في حديث بين اثنين.',
          ),
          Phrase(
            'Oberflächliches Geplauder strengt mich ungemein an.',
            'الحديث السطحي يتعبني جداً.',
          ),
          Phrase(
            'Am Telefon verhaspele ich mich regelmäßig.',
            'أتلعثم على الهاتف كثيراً.',
          ),
          Phrase(
            'Stille Menschen beobachten genauer.',
            'الهادئون يلاحظون بدقّة أكبر.',
          ),
          Phrase(
            'Man muss sich nicht verbiegen, um voranzukommen.',
            'لا يحتاج الإنسان إلى تغيير طبعه حتى يتقدّم.',
          ),
        ],
        questions: [
          Phrase(
            'Woraus schöpfen Sie Energie: aus Gesellschaft oder aus dem Alleinsein?',
            'من أين تأخذ طاقتك: من صحبة الناس أم من الوحدة؟',
          ),
          Phrase(
            'Wie verschaffen Sie sich in einer Gruppe Gehör?',
            'كيف تجعل المجموعة تستمع إليك؟',
          ),
          Phrase(
            'Wird Extrovertiertheit in der Arbeitswelt bevorzugt?',
            'هل يُفضَّل المنفتحون في عالم العمل؟',
          ),
          Phrase(
            'Verhalten Sie sich in der Fremdsprache zurückhaltender?',
            'هل تكون أكثر تحفّظاً عندما تتكلّم لغة أجنبية؟',
          ),
          Phrase(
            'Wie sähe für Sie eine ideale Besprechung aus?',
            'كيف يكون الاجتماع المثالي في نظرك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-late-diagnosis',
    titleGerman: 'Spät erkannt',
    title: 'اكتشاف متأخّر',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schwester Ortrun',
            'Mit zweiundvierzig? Hat das heute nicht jeder, der mal seinen Schlüssel verlegt?',
            'في الثانية والأربعين؟ أليس هذا اليوم عند كل من يضيّع مفتاحه؟',
          ),
          DialogueLine(
            'Mehdi',
            'Den Schlüssel verlegt jeder. Ich habe drei Stellen verloren, weil ich Fristen schlicht nicht gespürt habe.',
            'المفتاح يضيّعه كل إنسان. أنا فقدت ثلاث وظائف لأني لم أكن أشعر بالمواعيد أصلاً.',
          ),
          DialogueLine(
            'Schwester Ortrun',
            'Du warst immer ein Träumer. Mutter nannte dich ihren Professor.',
            'كنت دائماً حالماً. كانت أمّي تسمّيك أستاذها.',
          ),
          DialogueLine(
            'Mehdi',
            'Und Vater nannte mich faul. Dreißig Jahre lang habe ich ihm geglaubt.',
            'وكان أبي يسمّيني كسولاً. وصدّقته ثلاثين سنة.',
          ),
          DialogueLine(
            'Schwester Ortrun',
            'Das wusste ich nicht. Was ändert sich denn jetzt durch dieses Wort?',
            'لم أكن أعلم ذلك. وماذا يتغيّر الآن بهذه الكلمة؟',
          ),
          DialogueLine(
            'Mehdi',
            'Dass ich aufhöre, mich zu beschimpfen, und anfange, mir Wecker zu stellen.',
            'أني أتوقّف عن لوم نفسي وأبدأ في ضبط المنبّهات.',
          ),
          DialogueLine(
            'Schwester Ortrun',
            'Mein Kleiner zappelt genauso wie du früher. Sollte ich ihn untersuchen lassen?',
            'صغيري كثير الحركة كما كنت أنت. هل يجب أن أعرضه على طبيب؟',
          ),
          DialogueLine(
            'Mehdi',
            'Frag ihn zuerst, wie es ihm in der Schule geht. Das hat mich nämlich nie jemand gefragt.',
            'اسأليه أوّلاً كيف حاله في المدرسة. فهذا لم يسألني عنه أحد قطّ.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine Diagnose ist eine Erklärung, kein Stempel.',
            'التشخيص تفسير لا وصمة.',
          ),
          Phrase(
            'Bei Mädchen bleibt es häufig unentdeckt.',
            'كثيراً ما يبقى ذلك غير مكتشف عند البنات.',
          ),
          Phrase(
            'Auf den Termin beim Spezialisten habe ich elf Monate gewartet.',
            'انتظرت الموعد عند المختصّ أحد عشر شهراً.',
          ),
          Phrase(
            'Selbsttests im Netz ersetzen keine Fachperson.',
            'الاختبارات على الإنترنت لا تعوّض المختصّ.',
          ),
          Phrase(
            'Wenn mich etwas fesselt, vergesse ich Essen und Schlaf.',
            'عندما يشدّني شيء أنسى الأكل والنوم.',
          ),
          Phrase(
            'Plötzlich ergaben meine Schulzeugnisse einen Sinn.',
            'فجأة صار لشهاداتي المدرسية معنى.',
          ),
          Phrase(
            'Nicht jedes Anderssein ist behandlungsbedürftig.',
            'ليس كل اختلاف يحتاج إلى علاج.',
          ),
          Phrase(
            'Listen an der Wohnungstür haben mein Leben erleichtert.',
            'القوائم على باب الشقّة سهّلت حياتي.',
          ),
          Phrase(
            'Trauer um die verlorenen Jahre gehört dazu.',
            'الحزن على السنوات الضائعة جزء من ذلك.',
          ),
          Phrase(
            'Von Bekannten erntete er ungläubige Blicke.',
            'قابله المعارف بنظرات عدم التصديق.',
          ),
        ],
        questions: [
          Phrase(
            'Hilft es Menschen, wenn ihr Problem einen Namen bekommt?',
            'هل يفيد الناس أن يكون لمشكلتهم اسم؟',
          ),
          Phrase(
            'Welche Sätze aus der Kindheit wirken bei Ihnen nach?',
            'أي جمل من طفولتك ما زالت تؤثّر فيك؟',
          ),
          Phrase(
            'Werden heute zu viele Diagnosen gestellt?',
            'هل يكثر التشخيص اليوم أكثر من اللازم؟',
          ),
          Phrase(
            'Wie könnten Schulen auf unterschiedliche Kinder eingehen?',
            'كيف تستطيع المدارس أن تراعي اختلاف الأطفال؟',
          ),
          Phrase(
            'Welche Tricks helfen Ihnen beim Organisieren?',
            'أي حيل تساعدك على التنظيم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-living-will',
    titleGerman: 'Entscheiden für den Ernstfall',
    title: 'قرار ليوم صعب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Hausärztin Dr. Sievers',
            'Sie sind kerngesund. Weshalb möchten Sie ausgerechnet jetzt eine Patientenverfügung aufsetzen?',
            'أنت في صحّة ممتازة. لماذا تريد الآن بالذات أن تكتب وصيّة طبّية؟',
          ),
          DialogueLine(
            'Herr Trabelsi',
            'Weil mein Onkel vier Jahre an Maschinen hing und niemand wusste, was er gewollt hätte.',
            'لأن عمّي بقي أربع سنوات على الأجهزة ولم يكن أحد يعرف ماذا كان يريد.',
          ),
          DialogueLine(
            'Hausärztin Dr. Sievers',
            'Dann beginnen wir nicht mit den Geräten, sondern mit Ihnen: Was macht für Sie ein Leben lebenswert?',
            'إذن لا نبدأ بالأجهزة بل بك أنت: ما الذي يجعل الحياة جديرة بأن تُعاش عندك؟',
          ),
          DialogueLine(
            'Herr Trabelsi',
            'Meine Kinder zu erkennen. Alles Übrige könnte ich vermutlich verschmerzen.',
            'أن أعرف أولادي. وكل ما عدا ذلك أستطيع على الأرجح أن أتحمّل فقده.',
          ),
          DialogueLine(
            'Hausärztin Dr. Sievers',
            'Das ist ein klarer Satz. Schreiben Sie ihn wörtlich hinein, er hilft uns mehr als jedes Formular.',
            'هذه جملة واضحة. اكتبها حرفياً، فهي تساعدنا أكثر من أي استمارة.',
          ),
          DialogueLine(
            'Herr Trabelsi',
            'Und wenn ich später anders denke als heute?',
            'وإذا فكّرت لاحقاً بشكل مختلف؟',
          ),
          DialogueLine(
            'Hausärztin Dr. Sievers',
            'Sie können jederzeit widerrufen, sogar mit einem Kopfschütteln. Wer soll denn für Sie sprechen?',
            'تستطيع أن تتراجع في أي وقت، حتى بهزّة رأس. ومن يتكلّم باسمك؟',
          ),
          DialogueLine(
            'Herr Trabelsi',
            'Meine Tochter. Allerdings muss ich ihr das erst sagen, und davor habe ich mehr Respekt als vor dem Papier.',
            'ابنتي. لكن عليّ أن أخبرها أوّلاً، وهذا يخيفني أكثر من الورقة.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine Vorsorgevollmacht regelt, wer entscheiden darf.',
            'يحدّد التوكيل من يحقّ له أن يقرّر.',
          ),
          Phrase(
            'Künstliche Ernährung lehnt er ausdrücklich ab.',
            'يرفض التغذية الصناعية صراحةً.',
          ),
          Phrase(
            'Vage Formulierungen lassen Angehörige ratlos zurück.',
            'العبارات الغامضة تترك الأهل في حيرة.',
          ),
          Phrase(
            'Das Dokument liegt im obersten Schubfach.',
            'الوثيقة في الدرج الأعلى.',
          ),
          Phrase(
            'Schmerzfreiheit ist mir wichtiger als Lebensverlängerung.',
            'غياب الألم أهمّ عندي من إطالة العمر.',
          ),
          Phrase(
            'Alle zwei Jahre überprüfe ich, ob es noch stimmt.',
            'أراجع كل سنتين هل ما زال ذلك صحيحاً.',
          ),
          Phrase(
            'Ärzte sind daran rechtlich gebunden.',
            'الأطباء ملزمون به قانونياً.',
          ),
          Phrase(
            'Über das Ende zu sprechen verkürzt das Leben nicht.',
            'الحديث عن النهاية لا يقصّر العمر.',
          ),
          Phrase(
            'Meine Mutter wechselte abrupt das Thema.',
            'غيّرت أمّي الموضوع فجأة.',
          ),
          Phrase(
            'Nun schlafe ich, offen gestanden, ruhiger.',
            'بصراحة صرت أنام الآن بهدوء أكبر.',
          ),
        ],
        questions: [
          Phrase(
            'Wer sollte im Ernstfall für Sie entscheiden?',
            'من ينبغي أن يقرّر عنك عند الضرورة؟',
          ),
          Phrase(
            'Was gehört für Sie zu einem würdigen Leben?',
            'ما الذي يجعل الحياة كريمة في رأيك؟',
          ),
          Phrase(
            'Sprechen Sie in der Familie über solche Fragen?',
            'هل تتحدّثون في العائلة عن مثل هذه المسائل؟',
          ),
          Phrase(
            'Soll die Medizin alles tun, was sie kann?',
            'هل يجب أن يفعل الطبّ كل ما يستطيع؟',
          ),
          Phrase(
            'Wie geht man in Ihrem Land mit Schwerkranken um?',
            'كيف يُعامَل المرضى في حالات خطيرة في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-private-hospital',
    titleGerman: 'Gesundheit als Geschäft',
    title: 'الصحّة تجارةً',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Klinikmanager Quandt',
            'Vor der Übernahme schrieben wir elf Millionen Verlust. Heute haben wir neue Geräte und ein dichtes Dach.',
            'قبل البيع كنّا نخسر أحد عشر مليوناً. واليوم عندنا أجهزة جديدة وسقف سليم.',
          ),
          DialogueLine(
            'Pflegerin Salma',
            'Und nachts eine Pflegekraft für achtundzwanzig Patienten. Letzte Woche habe ich einen Sterbenden allein lassen müssen.',
            'وفي الليل ممرّضة واحدة لثمانية وعشرين مريضاً. الأسبوع الماضي اضطررت أن أترك محتضراً وحده.',
          ),
          DialogueLine(
            'Klinikmanager Quandt',
            'Das bedaure ich zutiefst. Der Personalschlüssel entspricht allerdings den gesetzlichen Vorgaben.',
            'يؤسفني ذلك كثيراً. لكن عدد العاملين يوافق ما يفرضه القانون.',
          ),
          DialogueLine(
            'Pflegerin Salma',
            'Die Vorgabe beschreibt das Minimum, nicht das Ziel. Warum operieren wir so auffällig viele Knie?',
            'القانون يحدّد الحدّ الأدنى لا الهدف. ولماذا نجري هذا العدد اللافت من عمليات الركبة؟',
          ),
          DialogueLine(
            'Klinikmanager Quandt',
            'Weil sie gut vergütet werden, das bestreite ich nicht. Damit finanziere ich die Kinderstation.',
            'لأن أجرها جيد، ولا أنكر ذلك. وبها أموّل قسم الأطفال.',
          ),
          DialogueLine(
            'Pflegerin Salma',
            'Dann steckt der Fehler im System, und wir beide baden ihn aus.',
            'إذن الخطأ في النظام، ونحن الاثنان ندفع ثمنه.',
          ),
          DialogueLine(
            'Klinikmanager Quandt',
            'Was verlangen Sie konkret, ohne dass ich die Station schließen muss?',
            'ماذا تطلبين بالتحديد من دون أن أضطرّ إلى إغلاق القسم؟',
          ),
          DialogueLine(
            'Pflegerin Salma',
            'Eine zweite Kraft ab zweiundzwanzig Uhr. Und dass Sie eine Nacht mitlaufen, bevor Sie nein sagen.',
            'شخصاً ثانياً من العاشرة ليلاً. وأن ترافقنا ليلة واحدة قبل أن ترفض.',
          ),
        ],
        phrases: [
          Phrase(
            'Gewinne fließen an Aktionäre, die keine Station je betreten.',
            'تذهب الأرباح إلى مساهمين لا يدخلون قسماً أبداً.',
          ),
          Phrase(
            'Auch kommunale Häuser verschwendeten früher Geld.',
            'كانت المستشفيات العمومية أيضاً تبذّر المال في الماضي.',
          ),
          Phrase(
            'Kleine Kliniken fehlen im Notfall, große haben mehr Erfahrung.',
            'المستشفيات الصغيرة نحتاجها عند الطوارئ، والكبيرة خبرتها أوسع.',
          ),
          Phrase(
            'Man behandelt Patienten und nicht Fallpauschalen.',
            'نحن نعالج مرضى لا أرقاماً مالية.',
          ),
          Phrase(
            'Die Dokumentation verschlingt ein Drittel der Schicht.',
            'يأخذ التوثيق ثلث وقت العمل.',
          ),
          Phrase(
            'Kolleginnen kündigen reihenweise.',
            'تستقيل الزميلات الواحدة بعد الأخرى.',
          ),
          Phrase(
            'Hygiene leidet als Erstes, wenn die Zeit fehlt.',
            'النظافة أول ما يتضرّر عند ضيق الوقت.',
          ),
          Phrase(
            'Effizienz ist im Operationssaal ein Segen, am Krankenbett ein Fluch.',
            'الكفاءة نعمة في غرفة العمليات ونقمة عند سرير المريض.',
          ),
          Phrase(
            'Eine Reform der Vergütung ist überfällig.',
            'تأخّر إصلاح نظام الدفع كثيراً.',
          ),
          Phrase(
            'Er entschuldigte sich persönlich bei der Familie.',
            'اعتذر شخصياً للعائلة.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Bereiche sollten nie gewinnorientiert sein?',
            'أي مجالات لا ينبغي أن تهدف إلى الربح أبداً؟',
          ),
          Phrase(
            'Welche Erfahrungen haben Sie in einem Krankenhaus gemacht?',
            'ما تجاربك في المستشفى؟',
          ),
          Phrase(
            'Wie ließe sich der Pflegeberuf aufwerten?',
            'كيف نرفع من قيمة مهنة التمريض؟',
          ),
          Phrase(
            'Wer trägt in Ihrem Land die Behandlungskosten?',
            'من يدفع تكاليف العلاج في بلدك؟',
          ),
          Phrase(
            'Sollte jede Region ihre eigene Klinik behalten?',
            'هل ينبغي أن تحتفظ كل منطقة بمستشفاها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-two-tier-medicine',
    titleGerman: 'Der schnelle Termin',
    title: 'الموعد السريع',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schwiegervater Hartwig',
            'Ich habe morgen früh meinen Termin beim Hautarzt. Angerufen habe ich gestern.',
            'موعدي عند طبيب الجلد غداً صباحاً. واتّصلت أمس فقط.',
          ),
          DialogueLine(
            'Karima',
            'Bei derselben Praxis stehe ich seit Februar auf der Warteliste.',
            'أنا في قائمة الانتظار عند العيادة نفسها منذ فبراير.',
          ),
          DialogueLine(
            'Schwiegervater Hartwig',
            'Dafür zahle ich auch neunhundert Euro im Monat.',
            'لكني أدفع مقابل ذلك تسعمئة يورو في الشهر.',
          ),
          DialogueLine(
            'Karima',
            'Mein Muttermal weiß leider nicht, wie viel ich einzahle.',
            'للأسف شامتي لا تعرف كم أدفع.',
          ),
          DialogueLine(
            'Schwiegervater Hartwig',
            'So habe ich das noch nicht betrachtet. Ist es denn etwas Ernstes?',
            'لم أنظر إلى الأمر هكذا من قبل. هل هو شيء خطير؟',
          ),
          DialogueLine(
            'Karima',
            'Genau das wüsste ich gern, bevor der Sommer vorbei ist.',
            'هذا بالضبط ما أودّ أن أعرفه قبل نهاية الصيف.',
          ),
          DialogueLine(
            'Schwiegervater Hartwig',
            'Nimm meinen Termin. Ich sage dem Doktor, dass du an meiner Stelle kommst.',
            'خذي موعدي. سأقول للطبيب إنك تأتين بدلاً مني.',
          ),
          DialogueLine(
            'Karima',
            'Das ist lieb, aber so lösen wir es für mich und nicht für die übrigen Wartenden.',
            'هذا لطف منك، لكننا هكذا نحلّ مشكلتي لا مشكلة بقية المنتظرين.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine Bürgerversicherung nähme alle in die Pflicht.',
            'يشمل التأمين الموحّد الجميع.',
          ),
          Phrase(
            'Ohne Privatpatienten könnten manche Praxen nicht überleben.',
            'لولا المرضى أصحاب التأمين الخاص لما استطاعت بعض العيادات أن تستمرّ.',
          ),
          Phrase(
            'Im Wartezimmer sieht man den Unterschied nicht, im Kalender schon.',
            'لا يظهر الفرق في غرفة الانتظار، بل في التقويم.',
          ),
          Phrase(
            'Im Alter steigen die Beiträge ins Unermessliche.',
            'ترتفع الاشتراكات في الشيخوخة بلا حدود.',
          ),
          Phrase(
            'Überbehandlung ist die Kehrseite der Privilegien.',
            'العلاج الزائد هو الوجه الآخر للامتياز.',
          ),
          Phrase(
            'Eine Überweisung mit Dringlichkeitscode beschleunigt vieles.',
            'إحالة عليها رمز الاستعجال تسرّع الكثير.',
          ),
          Phrase(
            'Er wechselte nie zurück, weil er es nicht mehr durfte.',
            'لم يرجع إلى النظام العام لأنه لم يعد يحقّ له ذلك.',
          ),
          Phrase(
            'Solidarität bedeutet, für andere mitzuzahlen.',
            'التضامن يعني أن ندفع عن غيرنا أيضاً.',
          ),
          Phrase(
            'Sprechstunden am Samstag entlasten die Notaufnahme.',
            'تخفّف العيادات المفتوحة يوم السبت عن قسم الطوارئ.',
          ),
          Phrase(
            'Zum Glück war der Befund harmlos.',
            'لحسن الحظّ كانت النتيجة سليمة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange warten Sie gewöhnlich auf einen Facharzt?',
            'كم تنتظر عادةً موعداً عند طبيب مختصّ؟',
          ),
          Phrase(
            'Darf Geld über die Reihenfolge entscheiden?',
            'هل يجوز أن يحدّد المال الترتيب؟',
          ),
          Phrase(
            'Was halten Sie von einer einheitlichen Versicherung?',
            'ما رأيك في تأمين واحد للجميع؟',
          ),
          Phrase(
            'Hätten Sie den angebotenen Termin angenommen?',
            'هل كنت ستقبل الموعد المعروض؟',
          ),
          Phrase(
            'Worauf achten Sie bei der Arztwahl?',
            'بماذا تهتمّ عند اختيار الطبيب؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-placebo',
    titleGerman: 'Die Heilkraft der Erwartung',
    title: 'قوّة التوقّع في الشفاء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Pharmakologe Dr. Wieland',
            'In unserer Studie wussten die Probanden, dass sie Zuckerpillen schluckten. Den meisten ging es trotzdem besser.',
            'كان المشاركون في دراستنا يعرفون أنهم يبلعون حبوب سكّر. ومع ذلك تحسّن أكثرهم.',
          ),
          DialogueLine(
            'Asma',
            'Vielleicht wären sie ohnehin gesund geworden. Eine Erkältung vergeht auch vom Fernsehen.',
            'ربّما كانوا سيشفون في كل الأحوال. الزكام يزول أيضاً بمشاهدة التلفاز.',
          ),
          DialogueLine(
            'Pharmakologe Dr. Wieland',
            'Deshalb gab es eine Vergleichsgruppe ohne jede Pille. Der Unterschied war beträchtlich.',
            'لهذا كانت هناك مجموعة مقارنة بلا أي حبّة. وكان الفرق كبيراً.',
          ),
          DialogueLine(
            'Asma',
            'Also bilden sich die Leute die Besserung ein.',
            'إذن يتخيّل الناس التحسّن.',
          ),
          DialogueLine(
            'Pharmakologe Dr. Wieland',
            'Der Körper schüttet nachweislich eigene Schmerzmittel aus. Einbildung ist auch Biologie.',
            'ثبت أن الجسم يفرز مسكّنات خاصة به. والخيال أيضاً من عمل الجسم.',
          ),
          DialogueLine(
            'Asma',
            'Dürfte ein Arzt demnach guten Gewissens ein Scheinmedikament verschreiben?',
            'هل يستطيع الطبيب إذن أن يصف دواءً وهمياً بضمير مرتاح؟',
          ),
          DialogueLine(
            'Pharmakologe Dr. Wieland',
            'Heimlich niemals, das zerstört Vertrauen. Aber er kann sich zehn Minuten mehr Zeit nehmen, das wirkt genauso.',
            'في السرّ أبداً، فذلك يهدم الثقة. لكنه يستطيع أن يعطي المريض عشر دقائق أكثر، ولهذا الأثر نفسه.',
          ),
          DialogueLine(
            'Asma',
            'Dann wäre Zuwendung das unterschätzteste Medikament überhaupt.',
            'إذن يكون الاهتمام أكثر دواء لا نقدّر قيمته.',
          ),
        ],
        phrases: [
          Phrase(
            'Teure Pillen lindern stärker als billige.',
            'الحبوب الغالية تخفّف الألم أكثر من الرخيصة.',
          ),
          Phrase(
            'Beipackzettel können Beschwerden regelrecht hervorrufen.',
            'يمكن لورقة الدواء أن تسبّب الأعراض فعلاً.',
          ),
          Phrase(
            'Homöopathie spaltet Familien und Fakultäten.',
            'العلاج التجانسي يقسم العائلات والكلّيات.',
          ),
          Phrase(
            'Der weiße Kittel verstärkt den Effekt.',
            'المعطف الأبيض يقوّي الأثر.',
          ),
          Phrase(
            'Bei einem Knochenbruch hilft kein positives Denken.',
            'التفكير الإيجابي لا ينفع في كسر العظم.',
          ),
          Phrase(
            'Anekdoten beweisen gar nichts.',
            'الحكايات الشخصية لا تثبت شيئاً.',
          ),
          Phrase(
            'Mein Großvater schwor auf Zwiebelsaft.',
            'كان جدّي يؤمن بعصير البصل.',
          ),
          Phrase(
            'Doppelblind heißt, dass auch die Prüfer nichts wissen.',
            'يعني التعمية المزدوجة أن الباحثين أيضاً لا يعرفون.',
          ),
          Phrase(
            'Beruhigende Worte senken messbar den Blutdruck.',
            'الكلمات المهدّئة تخفّض ضغط الدم بشكل يُقاس.',
          ),
          Phrase(
            'Hoffnung darf man wecken, aber nicht verkaufen.',
            'يجوز أن نبعث الأمل لا أن نبيعه.',
          ),
        ],
        questions: [
          Phrase('Welchem Hausmittel vertrauen Sie?', 'بأي وصفة منزلية تثق؟'),
          Phrase(
            'Wie stark beeinflusst die Psyche den Körper?',
            'إلى أي حدّ تؤثّر النفس في الجسم؟',
          ),
          Phrase(
            'Dürfen Ärzte Patienten zu ihrem Wohl täuschen?',
            'هل يحقّ للأطباء أن يخدعوا المرضى لمصلحتهم؟',
          ),
          Phrase('Lesen Sie Beipackzettel?', 'هل تقرأ ورقة الدواء؟'),
          Phrase(
            'Was macht für Sie eine gute Ärztin aus?',
            'ما الذي يميّز الطبيبة الجيدة في رأيك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-pandemic-lessons',
    titleGerman: 'Was haben wir gelernt?',
    title: 'ماذا تعلّمنا؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Virologin Prof. Thalmann',
            'Im Nachhinein lässt sich leicht sagen, was falsch war. Damals entschieden wir im Nebel.',
            'من السهل أن نقول لاحقاً ما كان خطأ. آنذاك كنّا نقرّر في الضباب.',
          ),
          DialogueLine(
            'Herr Bouzid',
            'Das gestehe ich Ihnen zu. Die Schulen blieben allerdings geschlossen, als der Nebel sich längst gelichtet hatte.',
            'أعطيك الحقّ في ذلك. لكن المدارس بقيت مغلقة بعد أن انقشع الضباب بزمن.',
          ),
          DialogueLine(
            'Virologin Prof. Thalmann',
            'Wir haben Risiken benannt, entschieden hat die Politik.',
            'نحن حدّدنا المخاطر، أمّا القرار فكان للسياسة.',
          ),
          DialogueLine(
            'Herr Bouzid',
            'In meiner Klasse gibt es Zwölfjährige, die seither kaum noch sprechen. Wer hat dieses Risiko benannt?',
            'في صفّي أطفال في الثانية عشرة لا يكادون يتكلّمون منذ ذلك الحين. من حدّد هذا الخطر؟',
          ),
          DialogueLine(
            'Virologin Prof. Thalmann',
            'Zu wenige von uns. In den Gremien saßen Virologen, aber kaum Pädagoginnen.',
            'قليلون منّا. كان في اللجان علماء فيروسات ولا يكاد يكون فيها مربّون.',
          ),
          DialogueLine(
            'Herr Bouzid',
            'Dann sollte das der erste Satz unseres Berichts sein.',
            'إذن ينبغي أن تكون هذه أول جملة في تقريرنا.',
          ),
          DialogueLine(
            'Virologin Prof. Thalmann',
            'Einverstanden. Und der zweite: dass wir Unsicherheit offen eingestehen müssen, statt Gewissheit vorzutäuschen.',
            'موافقة. والثانية: أن علينا أن نعترف بالشكّ صراحةً بدل أن نتظاهر باليقين.',
          ),
          DialogueLine(
            'Herr Bouzid',
            'Mit diesen zwei Sätzen wären wir weiter gekommen als mit tausend Verordnungen.',
            'بهاتين الجملتين كنّا سنصل إلى أبعد مما وصلنا بألف لائحة.',
          ),
        ],
        phrases: [
          Phrase(
            'Vorräte an Schutzkleidung waren jahrelang abgelaufen.',
            'كانت ملابس الوقاية المخزّنة قد انتهت صلاحيتها منذ سنين.',
          ),
          Phrase(
            'Der Applaus vom Balkon bezahlte keine Überstunden.',
            'التصفيق من الشرفات لم يدفع أجر الساعات الإضافية.',
          ),
          Phrase(
            'Impfstoffe entstanden in Rekordzeit.',
            'ظهرت اللقاحات في وقت قياسي.',
          ),
          Phrase(
            'Man nahm Abschied durch eine Fensterscheibe.',
            'كان الناس يودّعون أحبابهم من خلف الزجاج.',
          ),
          Phrase(
            'Grundrechte standen monatelang unter Vorbehalt.',
            'كانت الحقوق الأساسية مقيّدة أشهراً.',
          ),
          Phrase(
            'Homeoffice galt vorher als undenkbar.',
            'كان العمل من البيت يُعدّ قبلها غير ممكن.',
          ),
          Phrase(
            'Schuldzuweisungen verhindern jede Aufarbeitung.',
            'تبادل الاتهامات يمنع كل مراجعة.',
          ),
          Phrase(
            'Manche Freundschaft ist daran zerbrochen.',
            'انكسرت صداقات بسبب ذلك.',
          ),
          Phrase(
            'Die nächste Welle kommt nicht mit Ankündigung.',
            'الموجة القادمة لا تُعلن عن نفسها.',
          ),
          Phrase(
            'Nachbarn kauften für Fremde ein.',
            'كان الجيران يشترون الحاجيات لغرباء.',
          ),
        ],
        questions: [
          Phrase(
            'Was hat die Pandemie in Ihrem Alltag dauerhaft verändert?',
            'ماذا غيّرت الجائحة في حياتك اليومية على الدوام؟',
          ),
          Phrase(
            'Welche Maßnahme hielten Sie für übertrieben?',
            'أي إجراء رأيته مبالغاً فيه؟',
          ),
          Phrase(
            'Wie viel Freiheit würden Sie für Sicherheit aufgeben?',
            'كم من الحرية تتنازل عنه من أجل الأمان؟',
          ),
          Phrase(
            'Wessen Leistung wurde zu wenig gewürdigt?',
            'جهد من لم يُقدَّر كما يجب؟',
          ),
          Phrase(
            'Sind wir auf eine neue Krise vorbereitet?',
            'هل نحن مستعدّون لأزمة جديدة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-wolves-return',
    titleGerman: 'Die Rückkehr der Wölfe',
    title: 'عودة الذئاب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schäfer Korbinian',
            'Neunzehn Tiere in einer Nacht. Kommen Sie mir jetzt nicht mit dem Gleichgewicht der Natur.',
            'تسعة عشر حيواناً في ليلة واحدة. لا تحدّثيني الآن عن توازن الطبيعة.',
          ),
          DialogueLine(
            'Biologin Ameni',
            'Das hatte ich nicht vor. Ich habe die Bilder gesehen, und es tut mir aufrichtig leid.',
            'لم أكن أنوي ذلك. رأيت الصور، وأنا آسفة حقاً.',
          ),
          DialogueLine(
            'Schäfer Korbinian',
            'In der Stadt findet man Wölfe romantisch. Hier stehe ich morgens zwischen Kadavern.',
            'يرى أهل المدينة الذئاب رومانسية. أمّا أنا فأقف هنا صباحاً بين الجثث.',
          ),
          DialogueLine(
            'Biologin Ameni',
            'Wie hoch war der Zaun in jener Nacht? Ich frage nicht, um Ihnen die Schuld zu geben.',
            'كم كان ارتفاع السياج في تلك الليلة؟ لا أسأل لأحمّلك الذنب.',
          ),
          DialogueLine(
            'Schäfer Korbinian',
            'Neunzig Zentimeter. Höhere müsste ich allein bezahlen und allein umsetzen, jeden dritten Tag.',
            'تسعون سنتيمتراً. والأعلى عليّ أن أدفع ثمنه وأنقله وحدي كل ثلاثة أيام.',
          ),
          DialogueLine(
            'Biologin Ameni',
            'In der Lausitz bezahlt das Land den Zaun und die Hunde dazu. Dort sind die Risse um zwei Drittel zurückgegangen.',
            'في منطقة لاوزيتس تدفع الولاية ثمن السياج والكلاب معه. وهناك تراجعت الهجمات بمقدار الثلثين.',
          ),
          DialogueLine(
            'Schäfer Korbinian',
            'Und ein Wolf, der trotzdem springt?',
            'وذئب يقفز رغم ذلك؟',
          ),
          DialogueLine(
            'Biologin Ameni',
            'Den würde auch ich zum Abschuss freigeben. Artenschutz heißt nicht, jedes einzelne Tier zu retten.',
            'هذا أوافق أنا أيضاً على قتله. حماية الأنواع لا تعني إنقاذ كل حيوان.',
          ),
        ],
        phrases: [
          Phrase(
            'Einhundertfünfzig Jahre lang galten sie hier als ausgerottet.',
            'كانت تُعدّ هنا منقرضة مئة وخمسين سنة.',
          ),
          Phrase(
            'Märchen haben den Ruf des Tieres gründlich ruiniert.',
            'أفسدت الحكايات سمعة هذا الحيوان تماماً.',
          ),
          Phrase(
            'Entschädigungen treffen oft erst nach Monaten ein.',
            'كثيراً ما تصل التعويضات بعد أشهر.',
          ),
          Phrase(
            'Übergriffe auf Menschen sind äußerst selten.',
            'الهجوم على البشر نادر جداً.',
          ),
          Phrase(
            'Ohne Schafe verbuschen die Bergwiesen.',
            'بلا أغنام تغطّي الشجيرات المروج الجبلية.',
          ),
          Phrase(
            'Rehe meiden seither den Waldrand.',
            'تتجنّب الظباء منذ ذلك الحين طرف الغابة.',
          ),
          Phrase(
            'Der Hirtenhund schlägt lange vor mir an.',
            'كلب الراعي ينبح قبل أن أنتبه أنا بكثير.',
          ),
          Phrase(
            'Emotionen kochen in jeder Versammlung hoch.',
            'تشتعل المشاعر في كل اجتماع.',
          ),
          Phrase(
            'Eine Kamera filmte das Rudel mit fünf Welpen.',
            'صوّرت كاميرا القطيع مع خمسة جراء.',
          ),
          Phrase(
            'Koexistenz ist anstrengend, aber erlernbar.',
            'التعايش متعب لكن يمكن تعلّمه.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Wildtiere gibt es in Ihrer Heimat?',
            'أي حيوانات برّية توجد في بلدك؟',
          ),
          Phrase(
            'Wer sollte für Schäden durch geschützte Tiere aufkommen?',
            'من ينبغي أن يدفع ثمن أضرار الحيوانات المحميّة؟',
          ),
          Phrase(
            'Hat die Natur einen Wert unabhängig vom Menschen?',
            'هل للطبيعة قيمة مستقلّة عن الإنسان؟',
          ),
          Phrase(
            'Wie verlaufen Konflikte zwischen Stadt und Land?',
            'كيف تدور الخلافات بين المدينة والريف؟',
          ),
          Phrase(
            'Sind Sie einem wilden Tier schon einmal nahegekommen?',
            'هل اقتربت يوماً من حيوان برّي؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-climate-lawsuit',
    titleGerman: 'Klima vor Gericht',
    title: 'المناخ أمام القضاء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Konzernjurist Dr. Albers',
            'Bei allem Respekt vor Ihrem Mandanten: Sein Gletscher schmilzt nicht allein wegen unserer Kraftwerke.',
            'مع كل احترامي لموكّلك: جليده لا يذوب بسبب محطّاتنا وحدها.',
          ),
          DialogueLine(
            'Anwältin Rahma Jlassi',
            'Allein nicht. Aber zu knapp einem halben Prozent, das haben Sie selbst berechnen lassen.',
            'ليس وحدها. لكن بنحو نصف في المئة، وأنتم من طلب هذا الحساب.',
          ),
          DialogueLine(
            'Konzernjurist Dr. Albers',
            'Mit dieser Logik könnte man jeden Autofahrer verklagen.',
            'بهذا المنطق يمكن رفع قضية على كل سائق.',
          ),
          DialogueLine(
            'Anwältin Rahma Jlassi',
            'Ein Autofahrer hatte keine Forschungsabteilung, die ihn neunzehnhundertachtundsiebzig gewarnt hat.',
            'لم يكن عند السائق قسم أبحاث حذّره سنة ألف وتسعمئة وثمان وسبعين.',
          ),
          DialogueLine(
            'Konzernjurist Dr. Albers',
            'Alles geschah mit behördlicher Genehmigung.',
            'حدث كل شيء برخصة رسمية.',
          ),
          DialogueLine(
            'Anwältin Rahma Jlassi',
            'Eine Genehmigung erlaubt den Betrieb, nicht den Schaden. Mein Mandant verlangt siebzehntausend Euro für einen Damm.',
            'الرخصة تسمح بالعمل لا بالضرر. وموكّلي يطلب سبعة عشر ألف يورو لبناء سدّ.',
          ),
          DialogueLine(
            'Konzernjurist Dr. Albers',
            'Die Summe zahlen wir aus der Portokasse. Es geht um den Präzedenzfall, das wissen Sie.',
            'هذا المبلغ لا شيء عندنا. المسألة في السابقة القضائية وأنت تعرفين ذلك.',
          ),
          DialogueLine(
            'Anwältin Rahma Jlassi',
            'Eben. Deshalb ist mein Mandant dreißig Stunden gereist, statt Ihnen eine Rechnung zu schicken.',
            'بالضبط. لهذا سافر موكّلي ثلاثين ساعة بدل أن يرسل إليكم فاتورة.',
          ),
        ],
        phrases: [
          Phrase(
            'Gerichte können fehlende Gesetze nicht ersetzen.',
            'المحاكم لا تستطيع أن تعوّض قوانين غير موجودة.',
          ),
          Phrase(
            'Künftige Generationen haben keinen eigenen Anwalt.',
            'ليس للأجيال القادمة محامٍ خاص بها.',
          ),
          Phrase(
            'Der Richter reiste eigens in die Anden.',
            'سافر القاضي بنفسه إلى جبال الأنديز.',
          ),
          Phrase(
            'Gutachten widersprechen einander in entscheidenden Punkten.',
            'تتعارض تقارير الخبراء في نقاط حاسمة.',
          ),
          Phrase(
            'Eine verlorene Klage kann trotzdem viel bewirken.',
            'القضية الخاسرة قد يكون لها أثر كبير مع ذلك.',
          ),
          Phrase(
            'Aktionäre stellen inzwischen unbequeme Fragen.',
            'صار المساهمون يطرحون أسئلة محرجة.',
          ),
          Phrase(
            'Der Bach, der sein Feld bewässerte, ist versiegt.',
            'جفّ الجدول الذي كان يسقي حقله.',
          ),
          Phrase(
            'Haftung setzt einen nachweisbaren Zusammenhang voraus.',
            'المسؤولية القانونية تفترض علاقة يمكن إثباتها.',
          ),
          Phrase(
            'Umweltverbände finanzieren das Verfahren durch Spenden.',
            'تموّل جمعيات البيئة القضية من التبرّعات.',
          ),
          Phrase(
            'Recht hinkt der Wirklichkeit gewöhnlich hinterher.',
            'القانون يتأخّر عادةً عن الواقع.',
          ),
        ],
        questions: [
          Phrase(
            'Wer trägt Ihrer Meinung nach die Hauptverantwortung für den Klimawandel?',
            'من يتحمّل المسؤولية الكبرى عن تغيّر المناخ في رأيك؟',
          ),
          Phrase(
            'Können Gerichte die Politik zum Handeln zwingen?',
            'هل تستطيع المحاكم أن تجبر السياسة على التحرّك؟',
          ),
          Phrase(
            'Welche Folgen des Klimawandels beobachten Sie selbst?',
            'أي نتائج لتغيّر المناخ تلاحظها بنفسك؟',
          ),
          Phrase(
            'Sollten Unternehmen für frühere Schäden zahlen?',
            'هل ينبغي أن تدفع الشركات عن أضرار الماضي؟',
          ),
          Phrase(
            'Was kann ein Einzelner gegen einen Konzern ausrichten?',
            'ماذا يستطيع فرد أن يفعل أمام شركة كبرى؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-carbon-offset',
    titleGerman: 'Fliegen mit gutem Gewissen?',
    title: 'السفر بالطائرة بضمير مرتاح؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Reisekauffrau Dagny',
            'Für dreiundzwanzig Euro mehr fliegen Sie klimaneutral nach Nairobi.',
            'بثلاثة وعشرين يورو إضافية تسافر إلى نيروبي بلا أثر على المناخ.',
          ),
          DialogueLine(
            'Hichem',
            'Das klingt nach einem Schnäppchen für das Gewissen. Was geschieht mit dem Geld?',
            'يبدو ذلك صفقة رخيصة للضمير. ماذا يحدث بالمال؟',
          ),
          DialogueLine(
            'Reisekauffrau Dagny',
            'Damit werden in Uganda Bäume gepflanzt, die das Kohlendioxid wieder aufnehmen.',
            'تُزرع به أشجار في أوغندا تمتصّ ثاني أكسيد الكربون من جديد.',
          ),
          DialogueLine(
            'Hichem',
            'In dreißig Jahren, sofern sie niemand fällt. Der Flug findet am Dienstag statt.',
            'بعد ثلاثين سنة، إذا لم يقطعها أحد. أمّا الرحلة فيوم الثلاثاء.',
          ),
          DialogueLine(
            'Reisekauffrau Dagny',
            'Ehrlich gesagt haben Sie mehr nachgedacht als unsere Broschüre.',
            'بصراحة فكّرت أكثر من كتيّبنا.',
          ),
          DialogueLine(
            'Hichem',
            'Meine Mutter lebt dort, auf den Flug kann ich nicht verzichten. Gibt es etwas Wirksameres?',
            'أمّي تعيش هناك ولا أستطيع أن أستغني عن الرحلة. هل هناك شيء أنفع؟',
          ),
          DialogueLine(
            'Reisekauffrau Dagny',
            'Seltener fliegen und dafür länger bleiben. Und ein Fonds, der Kochherde statt Bäume bezahlt, das wirkt sofort.',
            'أن تسافر أقلّ وتبقى مدّة أطول. وصندوق يدفع ثمن مواقد طبخ بدل الأشجار، فأثره فوري.',
          ),
          DialogueLine(
            'Hichem',
            'Dann buchen Sie mir sieben Wochen statt zwei, und schreiben Sie mir den Namen des Fonds auf.',
            'إذن احجزي لي سبعة أسابيع بدل أسبوعين، واكتبي لي اسم الصندوق.',
          ),
        ],
        phrases: [
          Phrase(
            'Vermeiden kommt vor Verringern und erst zuletzt Ausgleichen.',
            'التجنّب قبل التقليل، والتعويض يأتي في الأخير.',
          ),
          Phrase(
            'Manche Projekte existieren lediglich auf dem Papier.',
            'بعض المشاريع لا توجد إلا على الورق.',
          ),
          Phrase(
            'Ein Ablass erspart keine Umkehr.',
            'دفع ثمن الذنب لا يغني عن تغيير السلوك.',
          ),
          Phrase(
            'Prüfsiegel erleichtern die Auswahl nur bedingt.',
            'شهادات الجودة تسهّل الاختيار إلى حدّ ما فقط.',
          ),
          Phrase(
            'Kurzstrecken ließen sich problemlos auf die Schiene verlagern.',
            'يمكن نقل المسافات القصيرة إلى القطار بلا مشكلة.',
          ),
          Phrase(
            'Kerosin ist erstaunlicherweise bis heute steuerfrei.',
            'وقود الطائرات معفى من الضريبة حتى اليوم، وهذا عجيب.',
          ),
          Phrase(
            'Familie auf drei Kontinenten macht Verzicht kompliziert.',
            'عائلة في ثلاث قارّات تجعل الاستغناء معقّداً.',
          ),
          Phrase(
            'Der Begriff „klimaneutral“ darf künftig nicht mehr so leichtfertig verwendet werden.',
            'لن يُسمح في المستقبل باستعمال عبارة «محايد مناخياً» بهذه الخفّة.',
          ),
          Phrase(
            'Ihr Unternehmen legt die Bilanz lückenlos offen.',
            'تعلن شركتها أرقامها كاملة.',
          ),
          Phrase(
            'Schlechtes Gewissen allein senkt keine Emissionen.',
            'تأنيب الضمير وحده لا يخفّض الانبعاثات.',
          ),
        ],
        questions: [
          Phrase(
            'Auf welche Reise würden Sie dem Klima zuliebe verzichten?',
            'عن أي رحلة تستغني من أجل المناخ؟',
          ),
          Phrase(
            'Beruhigt ein Ausgleich zu Unrecht das Gewissen?',
            'هل يريح التعويض الضمير بغير حقّ؟',
          ),
          Phrase(
            'Wie besuchen Sie Verwandte, die weit entfernt wohnen?',
            'كيف تزور أقارب يسكنون بعيداً؟',
          ),
          Phrase(
            'Sollte Fliegen teurer werden?',
            'هل ينبغي أن يصبح الطيران أغلى؟',
          ),
          Phrase(
            'Welche Umweltversprechen von Firmen glauben Sie?',
            'أي وعود بيئية من الشركات تصدّقها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-sponge-city',
    titleGerman: 'Die Stadt als Schwamm',
    title: 'المدينة إسفنجةً',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Feuerwehrchef Thilo',
            'Vierzig Liter in einer halben Stunde. Wir brauchen dickere Rohre, und zwar gestern.',
            'أربعون لتراً في نصف ساعة. نحتاج إلى أنابيب أكبر، وكان يجب أن تكون هنا أمس.',
          ),
          DialogueLine(
            'Planerin Oumayma',
            'Die Rohre würden das Problem bloß schneller zum Fluss tragen. Der stand am Freitag schon bis zur Brücke.',
            'الأنابيب تنقل المشكلة إلى النهر بسرعة أكبر فقط. والنهر كان يوم الجمعة قد وصل إلى الجسر.',
          ),
          DialogueLine(
            'Feuerwehrchef Thilo',
            'Und Ihre Blumenbeete halten eine Flutwelle auf?',
            'وأحواض زهورك توقف الفيضان؟',
          ),
          DialogueLine(
            'Planerin Oumayma',
            'Ein Quadratmeter Wiese schluckt mehr, als Sie glauben, ein Quadratmeter Asphalt gar nichts.',
            'المتر المربّع من العشب يمتصّ أكثر مما تظنّ، أمّا متر الإسفلت فلا شيء.',
          ),
          DialogueLine(
            'Feuerwehrchef Thilo',
            'Der Supermarktparkplatz. Von dort kam die ganze Brühe in den Kindergarten.',
            'موقف سيارات السوبرماركت. من هناك جاء كل الماء الوسخ إلى الروضة.',
          ),
          DialogueLine(
            'Planerin Oumayma',
            'Genau den würde ich aufreißen: Rasengitter, Bäume, darunter ein Becken. Im August gießen wir damit den Park.',
            'هذا بالضبط ما أريد أن أكسره: حجر يتخلّله العشب وأشجار وتحتها حوض. وفي أغسطس نسقي به الحديقة.',
          ),
          DialogueLine(
            'Feuerwehrchef Thilo',
            'Zwei Fliegen mit einer Klappe. Wie lange dauert so etwas?',
            'عصفوران بحجر واحد. كم يستغرق ذلك؟',
          ),
          DialogueLine(
            'Planerin Oumayma',
            'Anderthalb Jahre. Bis dahin brauche ich Ihre Pumpen und Sie meine Karte der tiefsten Punkte.',
            'سنة ونصف. وإلى ذلك الحين أحتاج إلى مضخّاتكم وتحتاجون إلى خريطتي لأخفض المواضع.',
          ),
        ],
        phrases: [
          Phrase(
            'Begrünte Dächer kühlen und speichern zugleich.',
            'الأسطح المزروعة تبرّد وتخزّن في الوقت نفسه.',
          ),
          Phrase(
            'Der verrohrte Bach wurde wieder ans Tageslicht geholt.',
            'أُخرج الجدول المدفون في الأنابيب إلى النور من جديد.',
          ),
          Phrase(
            'Im Keller standen die Fotoalben unter Wasser.',
            'غمر الماء ألبومات الصور في القبو.',
          ),
          Phrase(
            'Vorgärten aus Schotter sind mancherorts verboten.',
            'حدائق الحصى أمام البيوت ممنوعة في بعض الأماكن.',
          ),
          Phrase(
            'Gegen Elementarschäden war kaum jemand versichert.',
            'لم يكد أحد يكون مؤمّناً ضدّ أضرار الطبيعة.',
          ),
          Phrase(
            'Warnungen erreichten viele erst, als es zu spät war.',
            'لم تصل التحذيرات إلى كثيرين إلا بعد فوات الأوان.',
          ),
          Phrase(
            'Kopenhagen baute nach der Flut ganze Straßen um.',
            'غيّرت كوبنهاغن شوارع كاملة بعد الفيضان.',
          ),
          Phrase(
            'Helfer aus drei Bundesländern schaufelten Schlamm.',
            'جرف متطوّعون من ثلاث ولايات الوحل.',
          ),
          Phrase(
            'Wasser sucht sich unerbittlich seinen Weg.',
            'الماء يجد طريقه بلا رحمة.',
          ),
          Phrase(
            'Bäume in Betonkübeln verdursten im Hochsommer.',
            'تعطش الأشجار في الأحواض الإسمنتية في عزّ الصيف.',
          ),
        ],
        questions: [
          Phrase(
            'Wie bereitet sich Ihre Stadt auf Extremwetter vor?',
            'كيف تستعدّ مدينتك للطقس القاسي؟',
          ),
          Phrase(
            'Haben Sie schon eine Naturkatastrophe erlebt?',
            'هل عشت كارثة طبيعية؟',
          ),
          Phrase(
            'Welche Fläche in Ihrer Umgebung könnte man begrünen?',
            'أي مساحة قريبة منك يمكن زراعتها؟',
          ),
          Phrase(
            'Zahlt sich Vorsorge politisch aus?',
            'هل تفيد الوقاية السياسيين؟',
          ),
          Phrase(
            'Wer hilft bei Ihnen, wenn ein Unglück geschieht?',
            'من يساعد عندكم عندما تقع مصيبة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-coal-region',
    titleGerman: 'Nach der Kohle',
    title: 'ما بعد الفحم',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Bergmann Siggi',
            'Mein Großvater, mein Vater, ich: drei Generationen in derselben Grube. Und nun soll ich Fahrräder vermieten?',
            'جدّي وأبي وأنا: ثلاثة أجيال في المنجم نفسه. والآن عليّ أن أؤجّر الدرّاجات؟',
          ),
          DialogueLine(
            'Regionalplanerin Ines',
            'Das verlangt niemand von Ihnen. Was konnten Sie unter Tage, das sonst keiner konnte?',
            'لا أحد يطلب منك ذلك. ماذا كنت تتقن تحت الأرض ولا يتقنه غيرك؟',
          ),
          DialogueLine(
            'Bergmann Siggi',
            'Pumpen. Wenn das Wasser kam, holte man mich, auch am Heiligen Abend.',
            'المضخّات. عندما يأتي الماء كانوا يستدعونني، حتى في ليلة العيد.',
          ),
          DialogueLine(
            'Regionalplanerin Ines',
            'Das Grubenwasser hat achtundzwanzig Grad. Damit ließe sich die halbe Stadt heizen, bloß fehlt mir jemand, der es heraufholt.',
            'حرارة ماء المنجم ثمان وعشرون درجة. يمكن أن ندفّئ به نصف المدينة، لكن ينقصني من يُصعده.',
          ),
          DialogueLine(
            'Bergmann Siggi',
            'Sie meinen, ich soll wieder pumpen, aber diesmal für Heizungen?',
            'تقصدين أن أعود إلى الضخّ، لكن هذه المرّة من أجل التدفئة؟',
          ),
          DialogueLine(
            'Regionalplanerin Ines',
            'Für das Schwimmbad, die Schule und vierhundert Wohnungen. Bezahlt wird nach Bergbautarif, das habe ich durchgesetzt.',
            'للمسبح والمدرسة وأربعمئة شقّة. والأجر كأجر المناجم، وقد انتزعت ذلك.',
          ),
          DialogueLine(
            'Bergmann Siggi',
            'So hat mit mir seit der Ankündigung keiner geredet. Alle sprachen bloß von Umschulung.',
            'لم يكلّمني أحد هكذا منذ إعلان الإغلاق. كان الجميع يتحدّث فقط عن تغيير المهنة.',
          ),
          DialogueLine(
            'Regionalplanerin Ines',
            'Sie müssen nichts Neues werden. Wir müssen lernen, was Sie bereits wissen.',
            'لا تحتاج إلى أن تصبح شيئاً جديداً. نحن من يجب أن يتعلّم ما تعرفه أنت.',
          ),
        ],
        phrases: [
          Phrase(
            'Aus dem Tagebau wird Europas größte künstliche Seenlandschaft.',
            'يتحوّل المنجم المفتوح إلى أكبر منطقة بحيرات صناعية في أوروبا.',
          ),
          Phrase(
            'Versprochene Arbeitsplätze ließen Jahrzehnte auf sich warten.',
            'تأخّرت الوظائف الموعودة عشرات السنين.',
          ),
          Phrase(
            'Ganze Dörfer mussten den Baggern weichen.',
            'اضطرّت قرى كاملة أن تترك مكانها للحفّارات.',
          ),
          Phrase(
            'Beim letzten Schichtwechsel standen Tausende am Tor.',
            'وقف الآلاف عند البوابة في آخر تبديل للعمّال.',
          ),
          Phrase(
            'Mit der Zeche verschwand auch der Gesangverein.',
            'مع المنجم اختفت جمعية الغناء أيضاً.',
          ),
          Phrase(
            'Kumpel zu sein hieß, sich blind aufeinander zu verlassen.',
            'أن تكون عامل منجم كان يعني الثقة العمياء بالزملاء.',
          ),
          Phrase(
            'Staublunge war der Preis, über den man schwieg.',
            'كان مرض الرئة هو الثمن الذي يسكت عنه الجميع.',
          ),
          Phrase(
            'Im Förderturm finden heute Konzerte statt.',
            'تُقام اليوم حفلات في برج المنجم.',
          ),
          Phrase(
            'Strukturhilfen versickern leicht in Prestigeprojekten.',
            'كثيراً ما تضيع أموال الدعم في مشاريع للمظاهر.',
          ),
          Phrase(
            'Der Himmel über dem Revier ist wieder blau.',
            'عادت السماء زرقاء فوق منطقة المناجم.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Beruf prägt Ihre Familie seit Generationen?',
            'أي مهنة تميّز عائلتك منذ أجيال؟',
          ),
          Phrase(
            'Was geschieht mit einer Region, wenn ein großer Arbeitgeber schließt?',
            'ماذا يحدث لمنطقة عندما تُغلق شركة كبيرة؟',
          ),
          Phrase(
            'Wie gelingt ein gerechter Übergang?',
            'كيف ينجح انتقال عادل؟',
          ),
          Phrase(
            'Würden Sie mit fünfzig noch einmal neu beginnen?',
            'هل تبدأ من جديد وأنت في الخمسين؟',
          ),
          Phrase(
            'Welche Industrie hat Ihre Heimat verändert?',
            'أي صناعة غيّرت بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-water-rights',
    titleGerman: 'Wem gehört das Wasser?',
    title: 'لمن الماء؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Werksleiter Brunner',
            'Unsere Fördermenge ist seit dreißig Jahren genehmigt. Wir halten jeden Grenzwert ein.',
            'الكمية التي نستخرجها مرخّصة منذ ثلاثين سنة. ونحترم كل الحدود.',
          ),
          DialogueLine(
            'Landwirtin Houda',
            'Vor dreißig Jahren regnete es hier auch noch im Mai. Mein Brunnen ist seit sieben Wochen leer.',
            'قبل ثلاثين سنة كان المطر ينزل هنا في مايو أيضاً. وبئري فارغة منذ سبعة أسابيع.',
          ),
          DialogueLine(
            'Werksleiter Brunner',
            'Einen Zusammenhang hat bislang niemand nachgewiesen.',
            'لم يُثبت أحد حتى الآن أي صلة.',
          ),
          DialogueLine(
            'Landwirtin Houda',
            'Weil die Messdaten bei Ihnen in der Schublade liegen. Legen Sie sie offen, dann reden wir weiter.',
            'لأن القياسات في درجكم. أعلنوها ثم نواصل الكلام.',
          ),
          DialogueLine(
            'Werksleiter Brunner',
            'Ein Drittel der Gemeinde lebt von unserem Werk.',
            'ثلث سكّان البلدة يعيشون من مصنعنا.',
          ),
          DialogueLine(
            'Landwirtin Houda',
            'Und die anderen zwei Drittel trinken aus demselben Grund. Wovon leben alle, wenn er versiegt?',
            'والثلثان الآخران يشربون من المصدر نفسه. فمن ماذا يعيش الجميع إذا جفّ؟',
          ),
          DialogueLine(
            'Werksleiter Brunner',
            'Ich könnte im Hochsommer freiwillig drosseln. Das müsste ich allerdings der Zentrale erklären.',
            'أستطيع أن أخفّض الإنتاج طوعاً في الصيف. لكن عليّ أن أشرح ذلك للإدارة العامة.',
          ),
          DialogueLine(
            'Landwirtin Houda',
            'Erklären Sie es mit einem Foto von meinem Acker. Ich schicke Ihnen eines, es ist braun.',
            'اشرحه بصورة لحقلي. سأرسل إليك واحدة، لونها بنّي.',
          ),
        ],
        phrases: [
          Phrase(
            'Grundwasser erneuert sich über Jahrzehnte.',
            'تتجدّد المياه الجوفية خلال عشرات السنين.',
          ),
          Phrase(
            'Tropfbewässerung spart die Hälfte, kostet aber viel.',
            'الريّ بالتنقيط يوفّر النصف لكنه مكلف.',
          ),
          Phrase(
            'Schwimmbecken zu füllen ist derzeit untersagt.',
            'ملء المسابح ممنوع حالياً.',
          ),
          Phrase(
            'Leitungswasser schneidet in Tests ebenso gut ab.',
            'يحصل ماء الحنفية على نتائج جيدة مثله في الاختبارات.',
          ),
          Phrase(
            'Beide Ufer beanspruchen denselben Fluss.',
            'تطالب الضفّتان بالنهر نفسه.',
          ),
          Phrase(
            'Eine Ware wie jede andere ist es jedenfalls nicht.',
            'ليس على كل حال سلعة كغيرها.',
          ),
          Phrase(
            'Alte Leitungen verlieren jeden zehnten Liter.',
            'تضيّع الأنابيب القديمة لتراً من كل عشرة.',
          ),
          Phrase(
            'Im Dorf meiner Eltern kam der Tankwagen zweimal pro Woche.',
            'كانت شاحنة الماء تأتي إلى قرية والديّ مرّتين في الأسبوع.',
          ),
          Phrase(
            'Nutzungsrechte wurden vor hundert Jahren verschenkt.',
            'أُعطيت حقوق الاستعمال مجاناً قبل مئة سنة.',
          ),
          Phrase(
            'Ein runder Tisch tagt nun jeden Monat.',
            'تجتمع الآن طاولة حوار كل شهر.',
          ),
        ],
        questions: [
          Phrase(
            'Wie sparsam gehen Sie mit Wasser um?',
            'إلى أي حدّ تقتصد في الماء؟',
          ),
          Phrase(
            'Sollte Trinkwasser privatisiert werden dürfen?',
            'هل يجوز خصخصة ماء الشرب؟',
          ),
          Phrase(
            'Wer hat Vorrang bei Dürre: Landwirtschaft, Industrie oder Haushalte?',
            'من له الأولوية عند الجفاف: الزراعة أم الصناعة أم البيوت؟',
          ),
          Phrase(
            'Kennen Sie Konflikte um Wasser?',
            'هل تعرف نزاعات على الماء؟',
          ),
          Phrase(
            'Trinken Sie Leitungswasser, und warum oder warum nicht?',
            'هل تشرب ماء الحنفية، ولماذا؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-right-to-repair',
    titleGerman: 'Kaputt nach zwei Jahren',
    title: 'تعطّل بعد سنتين',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Produktmanagerin Cosima',
            'Unsere Kunden wünschen sich flache, wasserdichte Geräte. Deshalb verkleben wir das Gehäuse.',
            'يريد زبائننا أجهزة رقيقة لا يدخلها الماء. لهذا نلصق الغلاف.',
          ),
          DialogueLine(
            'Mechaniker Lotfi',
            'Und meine Kunden wünschen sich einen neuen Akku für zwanzig Euro statt eines neuen Telefons für neunhundert.',
            'وزبائني يريدون بطارية جديدة بعشرين يورو بدل هاتف جديد بتسعمئة.',
          ),
          DialogueLine(
            'Produktmanagerin Cosima',
            'Unsachgemäß geöffnete Akkus können brennen. Dafür haften am Ende wir.',
            'البطارية التي تُفتح بشكل خاطئ قد تشتعل. وفي النهاية نتحمّل نحن المسؤولية.',
          ),
          DialogueLine(
            'Mechaniker Lotfi',
            'Dann veröffentlichen Sie die Anleitung, damit es sachgemäß geschieht. Ich habe sie mir bisher heimlich aus Foren zusammengesucht.',
            'إذن انشروا التعليمات حتى يتمّ ذلك بشكل صحيح. كنت أجمعها سرّاً من المنتديات.',
          ),
          DialogueLine(
            'Produktmanagerin Cosima',
            'Unter uns: Für das nächste Modell habe ich Schrauben vorgeschlagen. Die Marketingabteilung hat gelacht.',
            'بيننا: اقترحت براغي للطراز القادم. فضحك قسم التسويق.',
          ),
          DialogueLine(
            'Mechaniker Lotfi',
            'Lachen die auch noch, wenn Brüssel es vorschreibt?',
            'وهل يضحكون أيضاً حين تفرض بروكسل ذلك؟',
          ),
          DialogueLine(
            'Produktmanagerin Cosima',
            'Vermutlich verkaufen sie es dann als eigene Idee.',
            'ربّما يقدّمونه عندها كفكرة منهم.',
          ),
          DialogueLine(
            'Mechaniker Lotfi',
            'Mir soll es recht sein. Kommen Sie am Samstag in die Werkstatt, ich zeige Ihnen, woran Ihre Geräte sterben.',
            'لا يهمّني ذلك. تعالي يوم السبت إلى الورشة أريك مم تموت أجهزتكم.',
          ),
        ],
        phrases: [
          Phrase(
            'Ersatzteile müssen künftig zehn Jahre lang lieferbar sein.',
            'يجب أن تتوفّر قطع الغيار في المستقبل عشر سنوات.',
          ),
          Phrase(
            'Im Reparaturcafé wird mehr geredet als geschraubt.',
            'في مقهى الإصلاح يتكلّم الناس أكثر مما يصلحون.',
          ),
          Phrase(
            'Mein Mixer stammt noch von meiner Großmutter.',
            'خلّاطي ما زال من عند جدّتي.',
          ),
          Phrase(
            'Elektroschrott landet auf Deponien in Ghana.',
            'تنتهي النفايات الإلكترونية في مزابل غانا.',
          ),
          Phrase(
            'Eingebaute Schwachstellen lassen sich schwer beweisen.',
            'العيوب المقصودة يصعب إثباتها.',
          ),
          Phrase(
            'Oft kostet die Diagnose mehr als das Bauteil.',
            'كثيراً ما يكلّف الفحص أكثر من القطعة.',
          ),
          Phrase(
            'Eine Note auf der Verpackung verrät die Reparierbarkeit.',
            'درجة على العلبة تبيّن سهولة الإصلاح.',
          ),
          Phrase(
            'Löten habe ich mir mit elf beigebracht.',
            'علّمت نفسي اللحام وأنا في الحادية عشرة.',
          ),
          Phrase(
            'Jedes gerettete Gerät erspart der Erde Rohstoffe.',
            'كل جهاز ننقذه يوفّر على الأرض موادّ خاماً.',
          ),
          Phrase(
            'Mieten statt besitzen könnte die Anreize umkehren.',
            'الإيجار بدل التملّك قد يقلب الحوافز.',
          ),
        ],
        questions: [
          Phrase(
            'Was haben Sie zuletzt repariert oder reparieren lassen?',
            'ماذا أصلحت آخر مرّة بنفسك أو عند غيرك؟',
          ),
          Phrase(
            'Wann ersetzen Sie ein Gerät, das noch funktioniert?',
            'متى تستبدل جهازاً ما زال يعمل؟',
          ),
          Phrase(
            'Welchen Gegenstand besitzen Sie am längsten?',
            'ما أقدم شيء تملكه؟',
          ),
          Phrase(
            'Sollten Hersteller zu längerer Haltbarkeit verpflichtet werden?',
            'هل ينبغي إلزام المنتجين بأجهزة تعيش أطول؟',
          ),
          Phrase(
            'Gibt es in Ihrer Heimat eine Kultur des Reparierens?',
            'هل في بلدك ثقافة إصلاح الأشياء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-biodiversity-insects',
    titleGerman: 'Die Stille auf der Wiese',
    title: 'الصمت في المرج',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Imkerin Wiltrud',
            'Im April hatte ich vierzehn Völker, jetzt sind es noch fünf. Was haben Sie auf den Raps gespritzt?',
            'في أبريل كان عندي أربع عشرة خليّة، والآن بقيت خمس. بماذا رششت حقل اللفت؟',
          ),
          DialogueLine(
            'Landwirt Slim',
            'Das, was erlaubt ist, und nachts, wie vorgeschrieben. Ohne hätte der Käfer die halbe Ernte gefressen.',
            'المسموح به، وفي الليل كما تنصّ القواعد. بدونه كانت الخنفساء ستأكل نصف المحصول.',
          ),
          DialogueLine(
            'Imkerin Wiltrud',
            'Erlaubt war schon vieles, was man später bereut hat.',
            'كثير مما كان مسموحاً ندم عليه الناس لاحقاً.',
          ),
          DialogueLine(
            'Landwirt Slim',
            'Da widerspreche ich nicht. Aber für die Tonne Weizen bekomme ich weniger als mein Vater vor dreißig Jahren.',
            'لا أعارض ذلك. لكني أحصل على طنّ القمح بأقلّ مما كان يحصل أبي قبل ثلاثين سنة.',
          ),
          DialogueLine(
            'Imkerin Wiltrud',
            'Das wusste ich nicht. Dabei brauchen Sie die Bienen mehr als ich: Wer bestäubt sonst Ihre Kirschen?',
            'لم أكن أعلم. ومع ذلك تحتاج أنت إلى النحل أكثر مني: من يلقّح كرزك إذن؟',
          ),
          DialogueLine(
            'Landwirt Slim',
            'Letztes Jahr hingen sie voll, dieses Jahr kaum. Ich dachte, es wäre der Frost gewesen.',
            'في السنة الماضية كانت الأشجار مليئة، وهذه السنة لا تكاد تحمل. ظننت أنه الصقيع.',
          ),
          DialogueLine(
            'Imkerin Wiltrud',
            'Lassen Sie am Feldrand sechs Meter stehen und blühen. Ich stelle Ihnen dafür zwei Völker in die Plantage.',
            'اترك ستة أمتار على طرف الحقل تنمو وتزهر. وأضع لك مقابل ذلك خليّتين في البستان.',
          ),
          DialogueLine(
            'Landwirt Slim',
            'Sechs Meter tun weh, aber leere Bäume tun mehr weh. Abgemacht.',
            'ستة أمتار موجعة، لكن الأشجار الفارغة أوجع. اتّفقنا.',
          ),
        ],
        phrases: [
          Phrase(
            'Früher war die Windschutzscheibe nach jeder Fahrt verklebt.',
            'كان زجاج السيارة الأمامي في الماضي مليئاً بالحشرات بعد كل رحلة.',
          ),
          Phrase(
            'Drei Viertel der Biomasse sind verschwunden.',
            'اختفى ثلاثة أرباع كتلة الحشرات.',
          ),
          Phrase(
            'Laubhaufen dienen Igeln als Winterquartier.',
            'أكوام الورق مأوى للقنافذ في الشتاء.',
          ),
          Phrase(
            'Monokulturen gleichen für Insekten einer Wüste.',
            'المحصول الواحد صحراء في نظر الحشرات.',
          ),
          Phrase(
            'Straßenlaternen locken Falter in den Tod.',
            'تجذب مصابيح الشوارع الفراشات إلى الموت.',
          ),
          Phrase(
            'Verbraucher wollen Vielfalt, kaufen aber nach Preis.',
            'يريد المستهلكون التنوّع لكنهم يشترون حسب السعر.',
          ),
          Phrase(
            'Hecken wurden für größere Maschinen gerodet.',
            'أُزيلت الأسيجة النباتية من أجل آلات أكبر.',
          ),
          Phrase(
            'Sein Honig schmeckt jedes Jahr nach etwas anderem.',
            'لعسله كل سنة طعم مختلف.',
          ),
          Phrase(
            'Ein ungemähtes Stück Rasen wirkt Wunder.',
            'قطعة عشب بلا قصّ تصنع العجائب.',
          ),
          Phrase(
            'Verschwundene Arten kehren von selbst nicht zurück.',
            'الأنواع التي اختفت لا تعود وحدها.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Tiere sehen Sie heute seltener als früher?',
            'أي حيوانات تراها اليوم أقلّ من الماضي؟',
          ),
          Phrase(
            'Was könnte man auf einem Balkon für Insekten tun?',
            'ماذا يمكن أن نفعل للحشرات على الشرفة؟',
          ),
          Phrase(
            'Wie viel mehr würden Sie für naturnah erzeugte Lebensmittel bezahlen?',
            'كم تدفع زيادة مقابل غذاء منتج بشكل قريب من الطبيعة؟',
          ),
          Phrase(
            'Wer trägt die Schuld am Artensterben?',
            'من المسؤول عن انقراض الأنواع؟',
          ),
          Phrase(
            'Kann Landwirtschaft die Natur schützen und trotzdem rentabel sein?',
            'هل تستطيع الزراعة أن تحمي الطبيعة وتبقى مربحة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-body-image',
    titleGerman: 'Der makellose Körper',
    title: 'الجسم بلا عيب',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schönheitschirurg Dr. Falk',
            'Was genau stört Sie an Ihrer Nase?',
            'ما الذي يزعجك في أنفك بالضبط؟',
          ),
          DialogueLine(
            'Patientin Rym',
            'Der Höcker. Auf Fotos drehe ich mich immer so, dass man ihn nicht sieht.',
            'العظمة البارزة. ألتفت في الصور دائماً حتى لا تظهر.',
          ),
          DialogueLine(
            'Schönheitschirurg Dr. Falk',
            'Seit wann achten Sie darauf?',
            'منذ متى تنتبهين إلى ذلك؟',
          ),
          DialogueLine(
            'Patientin Rym',
            'Seit ich Videokonferenzen habe. Stundenlang mein eigenes Gesicht, daran gewöhnt man sich nicht.',
            'منذ بدأت الاجتماعات بالفيديو. أرى وجهي ساعات، وهذا لا يعتاد عليه الإنسان.',
          ),
          DialogueLine(
            'Schönheitschirurg Dr. Falk',
            'Interessant. Hat Sie je ein anderer Mensch darauf angesprochen?',
            'هذا لافت. هل كلّمك أحد يوماً عن ذلك؟',
          ),
          DialogueLine(
            'Patientin Rym',
            'Meine Tochter. Sie sagte, sie freue sich, dass sie dieselbe habe wie Oma und ich.',
            'ابنتي. قالت إنها سعيدة لأن أنفها مثل أنف جدّتها وأنفي.',
          ),
          DialogueLine(
            'Schönheitschirurg Dr. Falk',
            'Ich könnte Sie nächste Woche operieren, technisch ist das Routine. Aber was werden Sie ihr danach sagen?',
            'أستطيع أن أجري العملية الأسبوع القادم، فهي عادية تقنياً. لكن ماذا تقولين لها بعدها؟',
          ),
          DialogueLine(
            'Patientin Rym',
            'Darauf habe ich keine Antwort. Geben Sie mir bitte drei Monate Bedenkzeit.',
            'ليس عندي جواب على ذلك. أعطني من فضلك ثلاثة أشهر للتفكير.',
          ),
        ],
        phrases: [
          Phrase(
            'Filter verschieben unmerklich unsere Vorstellung von normal.',
            'تغيّر المرشّحات فكرتنا عمّا هو طبيعي من دون أن نشعر.',
          ),
          Phrase(
            'Narben erzählen, dass man etwas überstanden hat.',
            'الندوب تحكي أن الإنسان تجاوز شيئاً.',
          ),
          Phrase(
            'Jeder Eingriff birgt ein Restrisiko.',
            'كل تدخّل جراحي فيه خطر متبقٍّ.',
          ),
          Phrase(
            'Auch Männer hungern inzwischen für ein Ideal.',
            'صار الرجال أيضاً يجوعون من أجل صورة مثالية.',
          ),
          Phrase(
            'Attraktive Bewerber werden nachweislich bevorzugt.',
            'ثبت أن المتقدّمين الجذّابين يُفضَّلون.',
          ),
          Phrase(
            'Den Spiegel im Flur habe ich abgehängt.',
            'أنزلت المرآة من الممرّ.',
          ),
          Phrase(
            'Schönheitsideale wechseln schneller, als eine Wunde verheilt.',
            'تتغيّر مقاييس الجمال أسرع من شفاء جرح.',
          ),
          Phrase(
            'Seriöse Ärzte raten bisweilen von einer Operation ab.',
            'ينصح الأطباء الجادّون أحياناً بعدم إجراء العملية.',
          ),
          Phrase(
            'Mit sechzig fühlt sie sich zum ersten Mal wohl in ihrer Haut.',
            'تشعر لأول مرّة بالراحة مع نفسها وهي في الستّين.',
          ),
          Phrase(
            'Nach dem Unfall schenkte ihm der Eingriff ein neues Leben.',
            'بعد الحادث أعطته العملية حياة جديدة.',
          ),
        ],
        questions: [
          Phrase(
            'Woher stammt Ihre Vorstellung von Schönheit?',
            'من أين جاءت فكرتك عن الجمال؟',
          ),
          Phrase(
            'Was antworten Sie einem Kind, das sich hässlich findet?',
            'بماذا تجيب طفلاً يرى نفسه قبيحاً؟',
          ),
          Phrase(
            'Sollten bearbeitete Bilder gekennzeichnet werden?',
            'هل ينبغي وضع علامة على الصور المعدّلة؟',
          ),
          Phrase(
            'Welche Rolle spielt das Aussehen im Beruf?',
            'ما دور المظهر في العمل؟',
          ),
          Phrase(
            'Welches Merkmal haben Sie von Ihrer Familie geerbt?',
            'أي صفة ورثتها عن عائلتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-seminar-silence',
    titleGerman: 'Eine Debatte im Seminar',
    title: 'نقاش في الحلقة الدراسية',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Dozentin Dr. Wrede',
            'Bleiben Sie bitte noch einen Moment. Woran liegt es, dass in meinem Seminar niemand den Mund aufmacht?',
            'ابقَ لحظة من فضلك. ما السبب في أن لا أحد يتكلّم في درسي؟',
          ),
          DialogueLine(
            'Hamdi',
            'Darf ich ehrlich sein? Sie stellen Fragen, auf die Sie die Antwort bereits kennen.',
            'هل أستطيع أن أكون صريحاً؟ أنت تطرحين أسئلة تعرفين أجوبتها مسبقاً.',
          ),
          DialogueLine(
            'Dozentin Dr. Wrede',
            'Das tun Lehrende gemeinhin. Wie sonst soll ich prüfen, ob der Text gelesen wurde?',
            'هذا ما يفعله المدرّسون عادةً. كيف أعرف غير ذلك أن النصّ قُرئ؟',
          ),
          DialogueLine(
            'Hamdi',
            'Gelesen haben ihn die meisten. Wir raten nur, welches Wort Sie hören möchten, und das ist erniedrigend.',
            'قرأه أغلبنا. لكننا نخمّن فقط أي كلمة تريدين أن تسمعيها، وهذا مهين.',
          ),
          DialogueLine(
            'Dozentin Dr. Wrede',
            'Das ist deutlich. Wie würden Sie die Sitzung denn beginnen?',
            'هذا كلام واضح. وكيف تبدأ أنت الحصّة؟',
          ),
          DialogueLine(
            'Hamdi',
            'Mit einer These, die Sie selbst für falsch halten. Vor drei Wochen ist Ihnen das versehentlich passiert, und alle redeten durcheinander.',
            'بفكرة ترينها أنت نفسك خاطئة. حدث لك ذلك بالصدفة قبل ثلاثة أسابيع فتكلّم الجميع معاً.',
          ),
          DialogueLine(
            'Dozentin Dr. Wrede',
            'Ich dachte, die Sitzung sei mir entglitten!',
            'ظننت أن الحصّة خرجت عن سيطرتي!',
          ),
          DialogueLine(
            'Hamdi',
            'Eben da haben wir am meisten gelernt. Entgleiten Sie öfter.',
            'عندها بالضبط تعلّمنا أكثر شيء. ليحدث هذا أكثر.',
          ),
        ],
        phrases: [
          Phrase(
            'Pausen auszuhalten will auch eine Lehrende erst lernen.',
            'حتى المدرّسة عليها أن تتعلّم كيف تتحمّل الصمت.',
          ),
          Phrase(
            'Zu zweit traut man sich eher als vor vierzig Leuten.',
            'يجرؤ الإنسان مع شخص واحد أكثر مما يجرؤ أمام أربعين.',
          ),
          Phrase(
            'Ihre Rückfrage brachte die ganze Theorie ins Wanken.',
            'هزّ سؤالها النظرية كلّها.',
          ),
          Phrase(
            'Manche verstecken sich hinter komplizierten Begriffen.',
            'يختبئ بعضهم خلف مصطلحات معقّدة.',
          ),
          Phrase(
            'Anwesenheit ist nicht gleichbedeutend mit Aufmerksamkeit.',
            'الحضور لا يعني الانتباه.',
          ),
          Phrase(
            'Ich formuliere meine Einwände gern vorher schriftlich.',
            'أحبّ أن أكتب اعتراضاتي مسبقاً.',
          ),
          Phrase(
            'Am runden Tisch diskutiert es sich leichter.',
            'النقاش أسهل حول طاولة مستديرة.',
          ),
          Phrase(
            'Er vereinnahmt regelmäßig die halbe Sitzung.',
            'يأخذ عادةً نصف الحصّة لنفسه.',
          ),
          Phrase(
            'Dumme Fragen stellen meist die klügsten Köpfe.',
            'الأسئلة التي تبدو غبية يطرحها غالباً أذكى الناس.',
          ),
          Phrase(
            'Aus dem Schlagabtausch entstand meine Hausarbeit.',
            'من تبادل الآراء ذاك وُلد بحثي.',
          ),
        ],
        questions: [
          Phrase(
            'Melden Sie sich in Gruppen eher früh oder spät zu Wort?',
            'هل تتكلّم في المجموعات مبكّراً أم متأخّراً؟',
          ),
          Phrase(
            'Welche Lehrerin oder welcher Lehrer hat Sie begeistert?',
            'أي معلّم أو معلّمة أثار حماسك؟',
          ),
          Phrase(
            'Was verhindert offene Diskussionen?',
            'ما الذي يمنع النقاش المفتوح؟',
          ),
          Phrase(
            'Darf man Lehrenden widersprechen, wo Sie studiert haben?',
            'هل يُسمح بمخالفة المدرّسين حيث درست؟',
          ),
          Phrase(
            'Wie sähe Ihr ideales Seminar aus?',
            'كيف تكون الحصّة المثالية في رأيك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-thesis-supervision',
    titleGerman: 'Das Thema ist zu groß',
    title: 'الموضوع كبير جداً',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Professor Achterberg',
            '„Migration in der Literatur.“ Darüber könnten Sie vierzig Jahre schreiben, nicht vier Monate.',
            '«الهجرة في الأدب». في هذا تستطيعين أن تكتبي أربعين سنة لا أربعة أشهر.',
          ),
          DialogueLine(
            'Olfa',
            'Ich hatte gehofft, der Umfang würde Sie beeindrucken.',
            'كنت آمل أن يعجبك اتّساع الموضوع.',
          ),
          DialogueLine(
            'Professor Achterberg',
            'Mich beeindruckt Tiefe. Welche Stelle in welchem Buch hat Sie überhaupt auf die Idee gebracht?',
            'ما يعجبني هو العمق. أي موضع في أي كتاب أوحى إليك بالفكرة؟',
          ),
          DialogueLine(
            'Olfa',
            'In drei Romanen packt eine Figur ihren Koffer, und jedes Mal wird genau aufgezählt, was hineinkommt.',
            'في ثلاث روايات تحزم شخصية حقيبتها، وفي كل مرّة يُذكر بدقّة ما يوضع فيها.',
          ),
          DialogueLine(
            'Professor Achterberg',
            'Na bitte, da haben wir es! Der Koffer. Drei Romane, ein Gegenstand, eine Frage.',
            'ها قد وجدناه! الحقيبة. ثلاث روايات وشيء واحد وسؤال واحد.',
          ),
          DialogueLine(
            'Olfa',
            'Ist das nicht zu banal für eine Masterarbeit?',
            'أليس هذا بسيطاً جداً لرسالة ماجستير؟',
          ),
          DialogueLine(
            'Professor Achterberg',
            'Banal wäre es, alles zu behandeln. Schicken Sie mir bis Freitag eine Seite, nicht mehr.',
            'البساطة الزائدة هي أن تتناولي كل شيء. أرسلي إليّ صفحة واحدة قبل الجمعة، لا أكثر.',
          ),
          DialogueLine(
            'Olfa',
            'Eine Seite über Koffer. Zum ersten Mal seit Wochen habe ich Lust anzufangen.',
            'صفحة عن الحقائب. لأول مرّة منذ أسابيع أشعر برغبة في البدء.',
          ),
        ],
        phrases: [
          Phrase(
            'Eine präzise Fragestellung ist die halbe Miete.',
            'السؤال الدقيق نصف العمل.',
          ),
          Phrase(
            'Den Forschungsstand fasst man auf wenigen Seiten zusammen.',
            'تُلخَّص الأبحاث السابقة في صفحات قليلة.',
          ),
          Phrase(
            'Meine Gliederung hat sich fünfmal verändert.',
            'تغيّر مخطّطي خمس مرّات.',
          ),
          Phrase(
            'Schreibblockaden löst bei mir ein Spaziergang.',
            'المشي يفكّ عندي عقدة الكتابة.',
          ),
          Phrase(
            'Fußnoten gehören von Anfang an sauber notiert.',
            'يجب تسجيل الحواشي بعناية من البداية.',
          ),
          Phrase(
            'Das Fazit darf keine neuen Gedanken einführen.',
            'لا يجوز أن تأتي الخاتمة بأفكار جديدة.',
          ),
          Phrase(
            'Betreuung heißt nicht, dass der Professor die Arbeit schreibt.',
            'الإشراف لا يعني أن يكتب الأستاذ البحث.',
          ),
          Phrase(
            'Eine Freundin las Korrektur und strich gnadenlos.',
            'راجعت صديقة النصّ وشطبت بلا رحمة.',
          ),
          Phrase(
            'Kurz vor der Abgabe streikte natürlich der Drucker.',
            'طبعاً تعطّلت الطابعة قبل التسليم بقليل.',
          ),
          Phrase(
            'Begeisterung hält länger vor als Disziplin.',
            'الحماس يدوم أطول من الانضباط.',
          ),
        ],
        questions: [
          Phrase(
            'Über welches Thema könnten Sie eine lange Arbeit schreiben?',
            'عن أي موضوع تستطيع أن تكتب بحثاً طويلاً؟',
          ),
          Phrase(
            'Wie grenzen Sie eine große Aufgabe ein?',
            'كيف تحدّد مهمّة كبيرة؟',
          ),
          Phrase(
            'Was erwarten Sie von einer guten Betreuung?',
            'ماذا تنتظر من الإشراف الجيد؟',
          ),
          Phrase(
            'Welcher Gegenstand erzählt etwas über Ihr Leben?',
            'أي شيء يحكي عن حياتك؟',
          ),
          Phrase(
            'Arbeiten Sie besser mit oder ohne Druck?',
            'هل تعمل أفضل تحت الضغط أم بدونه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-plagiarism-minister',
    titleGerman: 'Der abgeschriebene Doktortitel',
    title: 'الدكتوراه المنسوخة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Pressesprecher Wendelin',
            'Die Ministerin hat vor zweiundzwanzig Jahren promoviert. Halten Sie das ernstlich für berichtenswert?',
            'نالت الوزيرة الدكتوراه قبل اثنتين وعشرين سنة. هل ترين حقاً أن هذا يستحقّ خبراً؟',
          ),
          DialogueLine(
            'Journalistin Meriem',
            'Sie trägt den Titel auf jedem Wahlplakat, und auf sechsunddreißig Seiten stehen fremde Sätze ohne Quelle.',
            'تحمل اللقب على كل ملصق انتخابي، وفي ستّ وثلاثين صفحة جمل لغيرها بلا مصدر.',
          ),
          DialogueLine(
            'Pressesprecher Wendelin',
            'Es handelt sich um handwerkliche Versäumnisse einer jungen Mutter unter Zeitdruck.',
            'هي أخطاء شكلية لأمّ شابّة تحت ضغط الوقت.',
          ),
          DialogueLine(
            'Journalistin Meriem',
            'Ich habe selbst mit zwei Kleinkindern promoviert. Bitte benutzen Sie das nicht als Entschuldigung.',
            'أنا أيضاً أكملت الدكتوراه مع طفلين صغيرين. أرجوك لا تستعمل هذا عذراً.',
          ),
          DialogueLine(
            'Pressesprecher Wendelin',
            'Das nehme ich zurück. Was wollen Sie erreichen, ihren Rücktritt?',
            'أسحب كلامي هذا. ماذا تريدين أن تحقّقي، استقالتها؟',
          ),
          DialogueLine(
            'Journalistin Meriem',
            'Eine Antwort. Als Wissenschaftsministerin fordert sie von Studierenden Redlichkeit. Gilt das auch für sie?',
            'جواباً. هي كوزيرة للبحث العلمي تطالب الطلّاب بالأمانة. فهل يسري ذلك عليها أيضاً؟',
          ),
          DialogueLine(
            'Pressesprecher Wendelin',
            'Inoffiziell gesprochen: Ich habe ihr geraten, den Titel sofort zurückzugeben.',
            'بكلام غير رسمي: نصحتها بأن تعيد اللقب فوراً.',
          ),
          DialogueLine(
            'Journalistin Meriem',
            'Dann gehen Sie noch einmal zu ihr. Unser Artikel erscheint am Donnerstag, mit oder ohne ihre Worte.',
            'إذن اذهب إليها مرّة أخرى. مقالنا يصدر يوم الخميس بكلماتها أو بدونها.',
          ),
        ],
        phrases: [
          Phrase(
            'Anführungszeichen kosten nichts.',
            'علامات الاقتباس لا تكلّف شيئاً.',
          ),
          Phrase(
            'Freiwillige durchforsten nächtelang alte Dissertationen.',
            'يفتّش متطوّعون في رسائل دكتوراه قديمة ليالي طويلة.',
          ),
          Phrase(
            'Die Fakultät prüft den Fall seit einem Dreivierteljahr.',
            'تدرس الكلّية القضية منذ تسعة أشهر.',
          ),
          Phrase(
            'Umformulierungen ohne Hinweis zählen ebenfalls.',
            'تغيير الصياغة بلا إشارة يُحتسب أيضاً.',
          ),
          Phrase(
            'Akademische Titel öffnen hierzulande noch immer Türen.',
            'ما زالت الألقاب الجامعية تفتح الأبواب في هذا البلد.',
          ),
          Phrase(
            'Ein rasches Eingeständnis hätte ihr das Amt gerettet.',
            'كان الاعتراف السريع سينقذ منصبها.',
          ),
          Phrase(
            'Aus Schlamperei wird durch Leugnen ein Skandal.',
            'يتحوّل الإهمال بالإنكار إلى فضيحة.',
          ),
          Phrase(
            'Der eigentliche Urheber erfuhr davon aus dem Radio.',
            'علم صاحب النصّ الأصلي بالأمر من الإذاعة.',
          ),
          Phrase(
            'Betreuer hatten offenbar nicht genau hingesehen.',
            'يبدو أن المشرفين لم يدقّقوا.',
          ),
          Phrase(
            'Heute gleicht eine Software Millionen von Texten ab.',
            'يقارن برنامج اليوم ملايين النصوص.',
          ),
        ],
        questions: [
          Phrase(
            'Wie schwer wiegt ein solcher Betrug für Sie?',
            'ما مدى خطورة مثل هذا الغشّ في نظرك؟',
          ),
          Phrase(
            'Sollten Politiker strengere Maßstäbe erfüllen als andere?',
            'هل ينبغي أن تكون المعايير أشدّ على السياسيين من غيرهم؟',
          ),
          Phrase(
            'Verjähren Fehler aus der Jugend?',
            'هل تسقط أخطاء الشباب مع الزمن؟',
          ),
          Phrase(
            'Was zählt mehr: ein Titel oder Erfahrung?',
            'ما الأهمّ: اللقب أم الخبرة؟',
          ),
          Phrase(
            'Wie geht man in Ihrem Land mit Plagiaten um?',
            'كيف يُعامَل الانتحال في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-quitting-phd',
    titleGerman: 'Promotion abbrechen?',
    title: 'ترك الدكتوراه؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Mitbewohnerin Svea',
            'Der Schreibtisch ist leer. Hast du aufgeräumt, oder ist etwas passiert?',
            'مكتبك فارغ. هل رتّبته أم حدث شيء؟',
          ),
          DialogueLine(
            'Riadh',
            'Ich habe alles in Kisten gepackt. Vier Jahre Forschung passen in drei Bananenkartons.',
            'وضعت كل شيء في صناديق. أربع سنوات من البحث تتّسع لها ثلاثة صناديق موز.',
          ),
          DialogueLine(
            'Mitbewohnerin Svea',
            'Weil es nicht vorangeht oder weil du nicht mehr magst? Das sind verschiedene Dinge.',
            'هل لأن العمل لا يتقدّم أم لأنك لم تعد تحبّه؟ هذان أمران مختلفان.',
          ),
          DialogueLine(
            'Riadh',
            'Letzte Woche kam ein Ergebnis, auf das ich ein Jahr gewartet hatte. Ich habe gar nichts empfunden.',
            'في الأسبوع الماضي وصلت نتيجة كنت أنتظرها سنة كاملة. ولم أشعر بشيء.',
          ),
          DialogueLine(
            'Mitbewohnerin Svea',
            'Das klingt eher nach Erschöpfung als nach Desinteresse. Wann hattest du zuletzt frei?',
            'يبدو هذا إرهاقاً أكثر منه قلّة اهتمام. متى أخذت إجازة آخر مرّة؟',
          ),
          DialogueLine(
            'Riadh',
            'Frei? Mein Betreuer schreibt sonntags um elf Uhr nachts. Und zu Hause nennen mich alle schon Doktor.',
            'إجازة؟ مشرفي يكتب إليّ يوم الأحد في الحادية عشرة ليلاً. وفي البيت يسمّيني الجميع دكتوراً منذ الآن.',
          ),
          DialogueLine(
            'Mitbewohnerin Svea',
            'Dann entscheide jetzt nichts. Die Kisten bleiben vier Wochen zu, und wir fahren ans Meer.',
            'إذن لا تقرّر شيئاً الآن. تبقى الصناديق مغلقة أربعة أسابيع، ونذهب إلى البحر.',
          ),
          DialogueLine(
            'Riadh',
            'Und wenn ich danach immer noch aufhören will, packst du mit mir den Rest.',
            'وإذا أردت بعدها أن أتوقّف رغم ذلك، تساعدينني في جمع الباقي.',
          ),
        ],
        phrases: [
          Phrase(
            'Abzubrechen kann eine reife Entscheidung sein.',
            'قد يكون التوقّف قراراً ناضجاً.',
          ),
          Phrase(
            'Mein befristeter Vertrag endet im Dezember.',
            'ينتهي عقدي المؤقّت في ديسمبر.',
          ),
          Phrase(
            'In der Industrie fragt niemand nach dem Titel.',
            'في الشركات لا يسأل أحد عن اللقب.',
          ),
          Phrase(
            'Vier von zehn geben unterwegs auf.',
            'يتخلّى أربعة من كل عشرة في الطريق.',
          ),
          Phrase(
            'Das schon Investierte darf nicht über die Zukunft entscheiden.',
            'لا يجوز أن يقرّر ما أنفقناه من جهد مستقبلنا.',
          ),
          Phrase(
            'Die psychologische Beratungsstelle der Uni war Gold wert.',
            'كان مركز الدعم النفسي في الجامعة ثميناً جداً.',
          ),
          Phrase(
            'Aus dem halb fertigen Kapitel wurde ein Artikel.',
            'صار الفصل غير المكتمل مقالاً.',
          ),
          Phrase(
            'Er hielt meine Müdigkeit für Undankbarkeit.',
            'ظنّ تعبي جحوداً.',
          ),
          Phrase(
            'Neugier hat sich schleichend in Pflicht verwandelt.',
            'تحوّل الفضول ببطء إلى واجب.',
          ),
          Phrase(
            'Heute backe ich Brot und bin damit im Reinen.',
            'أخبز اليوم الخبز وأنا راضٍ عن ذلك.',
          ),
        ],
        questions: [
          Phrase(
            'Wann haben Sie etwas Großes abgebrochen?',
            'متى تركت مشروعاً كبيراً؟',
          ),
          Phrase(
            'Woran erkennt man den richtigen Zeitpunkt zum Aufhören?',
            'كيف نعرف الوقت المناسب للتوقّف؟',
          ),
          Phrase(
            'Wie wirken sich fremde Erwartungen auf Sie aus?',
            'كيف تؤثّر توقّعات الآخرين فيك؟',
          ),
          Phrase(
            'Was tun Sie, wenn Sie ausgebrannt sind?',
            'ماذا تفعل عندما تكون منهكاً تماماً؟',
          ),
          Phrase(
            'Gilt Aufgeben zu Unrecht als Schwäche?',
            'هل يُعدّ التخلّي ضعفاً بغير حقّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-elite-university',
    titleGerman: 'Brauchen wir Eliten?',
    title: 'هل نحتاج إلى نخبة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Rektor Leopold',
            'In den internationalen Ranglisten stehen wir auf Platz einhundertachtzig. Das kann uns nicht genügen.',
            'نحن في المرتبة مئة وثمانين في التصنيفات الدولية. هذا لا يكفينا.',
          ),
          DialogueLine(
            'Studentenvertreterin Nada',
            'Gemessen wird dort, wie oft Sie zitiert werden, und nicht, ob jemand bei Ihnen etwas lernt.',
            'يُقاس هناك كم مرّة يُستشهد بكم، لا هل يتعلّم أحد عندكم شيئاً.',
          ),
          DialogueLine(
            'Rektor Leopold',
            'Kluge Köpfe gehen dorthin, wo der Name glänzt. Dafür brauchen wir Geld, also Gebühren.',
            'يذهب الأذكياء إلى حيث يلمع الاسم. ولهذا نحتاج إلى المال، يعني إلى رسوم.',
          ),
          DialogueLine(
            'Studentenvertreterin Nada',
            'Tausendfünfhundert Euro im Semester hätten mich vor vier Jahren draußen gehalten. Und ich bin Jahrgangsbeste.',
            'ألف وخمسمئة يورو في الفصل كانت ستبقيني خارج الجامعة قبل أربع سنوات. وأنا الأولى في دفعتي.',
          ),
          DialogueLine(
            'Rektor Leopold',
            'Für Begabte sind selbstverständlich Stipendien vorgesehen.',
            'هناك طبعاً منح للموهوبين.',
          ),
          DialogueLine(
            'Studentenvertreterin Nada',
            'Wer sich nie für begabt gehalten hat, beantragt keines. Mich musste meine Lehrerin dreimal schubsen.',
            'من لم يرَ نفسه موهوباً قطّ لا يطلب منحة. أنا دفعتني معلّمتي ثلاث مرّات.',
          ),
          DialogueLine(
            'Rektor Leopold',
            'Nehmen wir an, ich verzichte auf die Gebühren. Woher soll das Geld kommen?',
            'لنفترض أني أتخلّى عن الرسوم. من أين يأتي المال؟',
          ),
          DialogueLine(
            'Studentenvertreterin Nada',
            'Fangen Sie bei den neun Millionen für das neue Eingangsgebäude an. Türen haben wir genug.',
            'ابدأ بالملايين التسعة لمبنى المدخل الجديد. عندنا أبواب كافية.',
          ),
        ],
        phrases: [
          Phrase(
            'Exzellenz auf dem Türschild ersetzt keine Bibliothek.',
            'كلمة «التميّز» على الباب لا تعوّض مكتبة.',
          ),
          Phrase(
            'Netzwerke zählen mitunter mehr als Noten.',
            'قد تكون العلاقات أهمّ من الدرجات.',
          ),
          Phrase(
            'Leistungseliten akzeptiere ich, Geburtseliten keineswegs.',
            'أقبل نخبة الجهد، لا نخبة النسب أبداً.',
          ),
          Phrase(
            'Drei Viertel der Vorstände besuchten dieselben fünf Hochschulen.',
            'درس ثلاثة أرباع المديرين الكبار في الجامعات الخمس نفسها.',
          ),
          Phrase(
            'Hörsäle mit undichten Fenstern schrecken Gastforscher ab.',
            'قاعات نوافذها غير محكمة تنفّر الباحثين الزائرين.',
          ),
          Phrase(
            'Wettbewerb unter Universitäten beflügelt die Forschung.',
            'المنافسة بين الجامعات تنشّط البحث.',
          ),
          Phrase(
            'Meine Dozenten kannten mich mit Namen, das war mein Glück.',
            'كان أساتذتي يعرفون اسمي، وكان ذلك من حظّي.',
          ),
          Phrase(
            'Breite Bildung bringt mehr hervor als wenige Leuchttürme.',
            'التعليم الواسع ينتج أكثر من منارات قليلة.',
          ),
          Phrase(
            'Schulden begleiten Absolventen dort bis zur Rente.',
            'ترافق الديون الخرّيجين هناك حتى التقاعد.',
          ),
          Phrase(
            'Im Senat stimmten beide Lager für den Kompromiss.',
            'صوّت الفريقان في المجلس لصالح الحلّ الوسط.',
          ),
        ],
        questions: [
          Phrase(
            'Wie wichtig ist der Ruf einer Universität?',
            'ما أهمية سمعة الجامعة؟',
          ),
          Phrase(
            'Sollte ein Studium überall kostenlos sein?',
            'هل ينبغي أن تكون الدراسة الجامعية مجانية في كل مكان؟',
          ),
          Phrase(
            'Was verstehen Sie unter einer Elite?',
            'ماذا تفهم من كلمة نخبة؟',
          ),
          Phrase(
            'Wer hat Sie auf Ihrem Bildungsweg ermutigt?',
            'من شجّعك في مسارك الدراسي؟',
          ),
          Phrase(
            'Wie werden Studienplätze in Ihrem Land vergeben?',
            'كيف تُوزَّع مقاعد الجامعة في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-humanities-value',
    titleGerman: 'Wozu Philosophie studieren?',
    title: 'لماذا ندرس الفلسفة؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Vater Burkhard',
            'Mit deinen Noten in Mathematik! Ingenieure werden überall gesucht. Und Philosophen?',
            'بدرجاتك هذه في الرياضيات! المهندسون مطلوبون في كل مكان. والفلاسفة؟',
          ),
          DialogueLine(
            'Sirine',
            'Logik ist Mathematik mit Wörtern. Mich reizt weniger, wie man eine Brücke baut, als wohin sie führen soll.',
            'المنطق رياضيات بالكلمات. لا يشدّني كيف نبني الجسر بقدر ما يشدّني إلى أين يؤدّي.',
          ),
          DialogueLine(
            'Vater Burkhard',
            'Hübsch gesagt. Wer bezahlt dir für solche Sätze die Miete?',
            'كلام جميل. ومن يدفع لك الإيجار مقابل جمل كهذه؟',
          ),
          DialogueLine(
            'Sirine',
            'Kliniken stellen Ethikerinnen ein, Softwarefirmen ebenfalls. Ich habe achtzehn Stellen ausgedruckt.',
            'المستشفيات توظّف مختصّات في الأخلاقيات، وشركات البرمجيات كذلك. طبعت ثمانية عشر إعلاناً.',
          ),
          DialogueLine(
            'Vater Burkhard',
            'Du hast dich vorbereitet. Trotzdem schlafe ich schlecht, wenn ich daran denke.',
            'لقد استعددت. ومع ذلك لا أنام جيداً عندما أفكّر في الأمر.',
          ),
          DialogueLine(
            'Sirine',
            'Weil du mit siebzehn arbeiten musstest und nie wählen konntest, oder?',
            'لأنك اضطررت إلى العمل في السابعة عشرة ولم تستطع أن تختار، أليس كذلك؟',
          ),
          DialogueLine(
            'Vater Burkhard',
            'Vielleicht. Ich hätte gern Geschichte studiert, weißt du das eigentlich?',
            'ربّما. كنت أودّ أن أدرس التاريخ، هل تعرفين ذلك؟',
          ),
          DialogueLine(
            'Sirine',
            'Nein! Dann komm im Oktober mit in die Vorlesung. Gasthörer zahlen fast nichts.',
            'لا! إذن تعالَ معي في أكتوبر إلى المحاضرة. المستمعون الضيوف لا يكادون يدفعون شيئاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Nützlichkeit ist ein kurzsichtiger Maßstab.',
            'المنفعة مقياس قصير النظر.',
          ),
          Phrase(
            'Absolventen landen in Verlagen, Behörden und Start-ups.',
            'يعمل الخرّيجون في دور النشر والإدارات والشركات الناشئة.',
          ),
          Phrase(
            'Alte Texte zu entziffern schult die Geduld.',
            'فكّ النصوص القديمة يعلّم الصبر.',
          ),
          Phrase(
            'Lehrstühle für seltene Sprachen werden still abgewickelt.',
            'تُلغى كراسي اللغات النادرة في صمت.',
          ),
          Phrase(
            'Wer die Vergangenheit ignoriert, stolpert zweimal.',
            'من يتجاهل الماضي يتعثّر مرّتين.',
          ),
          Phrase(
            'Naturwissenschaft erklärt das Wie, selten das Wozu.',
            'تشرح العلوم الطبيعية الكيف، ونادراً ما تشرح الغاية.',
          ),
          Phrase(
            'Taxi fahrende Doktoren sind ein zähes Klischee.',
            'صورة الدكتور الذي يسوق سيارة أجرة فكرة عنيدة.',
          ),
          Phrase(
            'Meine Firma schätzt an ihr gerade den anderen Blick.',
            'تقدّر شركتي فيها نظرتها المختلفة بالذات.',
          ),
          Phrase(
            'Den ersten Semestern fehlt oft die Orientierung.',
            'كثيراً ما ينقص الطلّاب الجدد التوجيه.',
          ),
          Phrase(
            'Eltern beraten, entscheiden müssen die Kinder.',
            'الآباء ينصحون، والقرار للأبناء.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Fach hätten Sie gern studiert?',
            'أي تخصّص كنت تودّ أن تدرسه؟',
          ),
          Phrase(
            'Sollte man nach Neigung oder nach Berufsaussichten wählen?',
            'هل نختار حسب الميول أم حسب فرص العمل؟',
          ),
          Phrase(
            'Wozu braucht eine Gesellschaft Geisteswissenschaften?',
            'لماذا يحتاج المجتمع إلى العلوم الإنسانية؟',
          ),
          Phrase(
            'Wie sehr haben Ihre Eltern Ihren Weg beeinflusst?',
            'كم أثّر والداك في طريقك؟',
          ),
          Phrase(
            'Welche philosophische Frage beschäftigt Sie?',
            'أي سؤال فلسفي يشغلك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-inclusion-school',
    titleGerman: 'Alle in einer Klasse?',
    title: 'الجميع في صفّ واحد؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schulleiterin Frau Osterloh',
            'Ich will offen sein: Im dritten Stock liegt unser Werkraum, und einen Aufzug haben wir nicht.',
            'أريد أن أكون صريحة: غرفة الأشغال في الطابق الثالث وليس عندنا مصعد.',
          ),
          DialogueLine(
            'Vater Adel',
            'Elias kommt mit dem Rollstuhl überallhin, wo eine Rampe ist. Ist Werken an ein Stockwerk gebunden?',
            'يصل إلياس بكرسيّه إلى كل مكان فيه منحدر. هل الأشغال مرتبطة بطابق؟',
          ),
          DialogueLine(
            'Schulleiterin Frau Osterloh',
            'Eine berechtigte Frage. Wir könnten den Raum mit der Bibliothek tauschen.',
            'سؤال في محلّه. يمكن أن نبدّل الغرفة مع المكتبة.',
          ),
          DialogueLine(
            'Vater Adel',
            'Sehen Sie, wir sind keine drei Minuten im Gespräch. Man hat uns an vier Schulen weggeschickt.',
            'أرأيت، لم تمرّ على حديثنا ثلاث دقائق. وأربع مدارس ردّتنا.',
          ),
          DialogueLine(
            'Schulleiterin Frau Osterloh',
            'Das beschämt mich. Allerdings bekomme ich eine Begleitkraft nur für zwölf Stunden in der Woche genehmigt.',
            'هذا يخجلني. لكنهم لا يوافقون لي على مرافق إلا لاثنتي عشرة ساعة في الأسبوع.',
          ),
          DialogueLine(
            'Vater Adel',
            'In seiner Kindergartengruppe wussten die anderen nach einer Woche selbst, wann er Hilfe braucht und wann nicht.',
            'في الروضة عرف الأطفال وحدهم بعد أسبوع متى يحتاج إلى المساعدة ومتى لا.',
          ),
          DialogueLine(
            'Schulleiterin Frau Osterloh',
            'Kinder sind uns darin voraus. Bringen Sie ihn am Mittwoch mit, er soll sich seinen Platz aussuchen.',
            'الأطفال يسبقوننا في ذلك. أحضره يوم الأربعاء ليختار مكانه.',
          ),
          DialogueLine(
            'Vater Adel',
            'Am Fenster, das kann ich Ihnen jetzt schon verraten.',
            'عند النافذة، أستطيع أن أقول لك ذلك منذ الآن.',
          ),
        ],
        phrases: [
          Phrase(
            'Ausgrenzung beginnt häufig mit Fürsorge.',
            'كثيراً ما يبدأ الإقصاء بالرعاية.',
          ),
          Phrase(
            'Lehrkräfte fühlen sich ohne Zusatzausbildung alleingelassen.',
            'يشعر المدرّسون بأنهم متروكون وحدهم بلا تكوين إضافي.',
          ),
          Phrase(
            'Von kleinen Lerngruppen profitiert ausnahmslos jeder.',
            'تفيد المجموعات الصغيرة الجميع بلا استثناء.',
          ),
          Phrase(
            'Gehörlose Eltern wünschen sich teils bewusst eine Förderschule.',
            'يريد بعض الآباء الصمّ عن قصد مدرسة خاصة.',
          ),
          Phrase(
            'Normal ist lediglich ein Durchschnitt.',
            'العادي ليس إلا متوسّطاً.',
          ),
          Phrase(
            'Den Klassenrat leitete sie mit einem Sprachcomputer.',
            'كانت تدير مجلس الصفّ بحاسوب ناطق.',
          ),
          Phrase(
            'Italien schaffte Sonderschulen schon in den Siebzigern ab.',
            'ألغت إيطاليا المدارس الخاصة منذ السبعينيات.',
          ),
          Phrase(
            'Mitleidige Blicke verletzen mehr als Stufen.',
            'نظرات الشفقة تجرح أكثر من الدرج.',
          ),
          Phrase(
            'Recht auf Teilhabe steht seit Jahren im Gesetz.',
            'حقّ المشاركة مكتوب في القانون منذ سنين.',
          ),
          Phrase(
            'Zwei Lehrerinnen im Raum verändern alles.',
            'مدرّستان في الغرفة تغيّران كل شيء.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Hürden im Alltag übersehen Gesunde?',
            'أي عوائق يومية لا يراها الأصحّاء؟',
          ),
          Phrase(
            'Gingen in Ihre Klasse Kinder mit Behinderung?',
            'هل كان في صفّك أطفال ذوو إعاقة؟',
          ),
          Phrase(
            'Unter welchen Bedingungen gelingt gemeinsames Lernen?',
            'بأي شروط ينجح التعلّم المشترك؟',
          ),
          Phrase(
            'Wie bietet man Hilfe an, ohne zu bevormunden?',
            'كيف نعرض المساعدة من دون أن نفرض أنفسنا؟',
          ),
          Phrase(
            'Was sollte Schule außer Wissen vermitteln?',
            'ماذا ينبغي أن تعطي المدرسة غير المعرفة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-homeschooling',
    titleGerman: 'Schule am Küchentisch',
    title: 'المدرسة على طاولة المطبخ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Schulrätin Dr. Helmbrecht',
            'In Deutschland besteht Schulpflicht, nicht bloß Bildungspflicht. Ausnahmen gibt es praktisch keine.',
            'في ألمانيا الذهاب إلى المدرسة إلزامي، لا التعليم فقط. ولا توجد استثناءات تقريباً.',
          ),
          DialogueLine(
            'Chaima',
            'In Frankreich habe ich meine Töchter zwei Jahre lang selbst unterrichtet. Beide lasen mit fünf.',
            'في فرنسا علّمت بنتيّ بنفسي سنتين. وكانتا تقرآن في الخامسة.',
          ),
          DialogueLine(
            'Schulrätin Dr. Helmbrecht',
            'An Ihrer Fähigkeit zweifle ich nicht. Aber Schule ist auch der Ort, an dem man Andersdenkenden begegnet.',
            'لا أشكّ في قدرتك. لكن المدرسة أيضاً مكان يلتقي فيه الطفل بمن يفكّرون بشكل مختلف.',
          ),
          DialogueLine(
            'Chaima',
            'Begegnet ist die Ältere dort vor allem drei Mädchen, die ihr die Mütze in die Toilette warfen.',
            'الكبرى التقت هناك خاصة بثلاث بنات رمين قبّعتها في المرحاض.',
          ),
          DialogueLine(
            'Schulrätin Dr. Helmbrecht',
            'Davon steht in der Akte kein Wort. Hat die Schule reagiert?',
            'لا كلمة عن ذلك في الملفّ. هل تصرّفت المدرسة؟',
          ),
          DialogueLine(
            'Chaima',
            'Man riet uns, die Mütze künftig zu Hause zu lassen.',
            'نصحونا بأن نترك القبّعة في البيت مستقبلاً.',
          ),
          DialogueLine(
            'Schulrätin Dr. Helmbrecht',
            'Das ist inakzeptabel. Ich kann Ihnen den Hausunterricht nicht erlauben, aber einen Schulwechsel noch in dieser Woche.',
            'هذا غير مقبول. لا أستطيع أن أسمح بالتعليم في البيت، لكني أستطيع تغيير المدرسة في هذا الأسبوع.',
          ),
          DialogueLine(
            'Chaima',
            'Dann sehen wir sie uns gemeinsam an. Meine Tochter stellt die Fragen, nicht ich.',
            'إذن نزورها معاً. وابنتي هي من تطرح الأسئلة لا أنا.',
          ),
        ],
        phrases: [
          Phrase(
            'Eltern sind keine neutralen Prüfer.',
            'الآباء ليسوا مصحّحين محايدين.',
          ),
          Phrase(
            'Beim Backen lernt man Bruchrechnen nebenbei.',
            'يتعلّم الأطفال الكسور أثناء الخَبز من دون أن ينتبهوا.',
          ),
          Phrase(
            'Nach den Lockdowns wollte keiner je wieder zu Hause lernen.',
            'بعد الإغلاق لم يرد أحد أن يتعلّم في البيت مرّة أخرى.',
          ),
          Phrase(
            'Isolation bleibt Behörden leicht verborgen.',
            'يصعب على الإدارات أن ترى العزلة.',
          ),
          Phrase(
            'Lerntempo und Pausen bestimmen wir selbst.',
            'نحدّد السرعة والاستراحات بأنفسنا.',
          ),
          Phrase(
            'Freundschaften lassen sich nicht im Stundenplan verordnen.',
            'لا تُفرض الصداقات في جدول الدروس.',
          ),
          Phrase(
            'Reisende Zirkusfamilien nutzen digitalen Fernunterricht.',
            'تستعمل عائلات السيرك المتنقّلة التعليم عن بعد.',
          ),
          Phrase(
            'Ein Bußgeld schreckt überzeugte Eltern nicht ab.',
            'الغرامة لا تردع الآباء المقتنعين.',
          ),
          Phrase(
            'Meine Schwester blühte erst außerhalb der Schule auf.',
            'لم تتفتّح أختي إلا خارج المدرسة.',
          ),
          Phrase(
            'Gemeinsame Regeln lernt man nicht allein.',
            'القواعد المشتركة لا يتعلّمها الإنسان وحده.',
          ),
        ],
        questions: [
          Phrase(
            'Was haben Sie außerhalb der Schule gelernt?',
            'ماذا تعلّمت خارج المدرسة؟',
          ),
          Phrase(
            'Sollte Hausunterricht erlaubt sein?',
            'هل ينبغي السماح بالتعليم في البيت؟',
          ),
          Phrase(
            'Wie sollten Schulen auf Mobbing reagieren?',
            'كيف ينبغي أن تتصرّف المدارس مع التنمّر؟',
          ),
          Phrase(
            'Was lernt man nur in der Gemeinschaft?',
            'ماذا لا نتعلّمه إلا مع الجماعة؟',
          ),
          Phrase(
            'Wer weiß am besten, was ein Kind braucht?',
            'من يعرف أفضل ماذا يحتاج الطفل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-critical-thinking',
    titleGerman: 'Quellen prüfen lernen',
    title: 'تعلّم التحقّق من المصادر',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Bibliothekar Severin',
            'Neulich wollte ein Schüler wissen, welches Regal die Wahrheit enthält. Ich habe drei Tage darüber nachgedacht.',
            'سألني تلميذ مؤخّراً أي رفّ فيه الحقيقة. فكّرت في ذلك ثلاثة أيام.',
          ),
          DialogueLine(
            'Lehrerin Emna',
            'Bei mir legte ein Mädchen ein Video vor, das alles bewies, einschließlich des Gegenteils.',
            'عندي عرضت بنت فيديو يثبت كل شيء، حتى العكس.',
          ),
          DialogueLine(
            'Bibliothekar Severin',
            'Warum lassen wir sie nicht selbst eine Falschmeldung erfinden? Wer den Trick kennt, fällt seltener darauf herein.',
            'لماذا لا نجعلهم يخترعون خبراً كاذباً بأنفسهم؟ من يعرف الحيلة قلّما يقع فيها.',
          ),
          DialogueLine(
            'Lehrerin Emna',
            'Reizvoll, aber heikel. Und wenn sie ihre Erfindung ins Netz stellen?',
            'فكرة جذّابة لكنها حسّاسة. وإذا نشروا ما اخترعوه على الإنترنت؟',
          ),
          DialogueLine(
            'Bibliothekar Severin',
            'Dann arbeiten wir auf Papier, mit Schreibmaschinen. Im Keller stehen noch elf.',
            'إذن نعمل على الورق بالآلات الكاتبة. ما زالت في القبو إحدى عشرة.',
          ),
          DialogueLine(
            'Lehrerin Emna',
            'Großartig. Und die andere Hälfte der Klasse muss die Fälschung mit Ihren Beständen widerlegen.',
            'رائع. وعلى النصف الآخر من الصفّ أن يكشف الكذبة بكتب مكتبتك.',
          ),
          DialogueLine(
            'Bibliothekar Severin',
            'Was, wenn sie dabei merken, dass sich auch Lexika irren?',
            'وماذا لو لاحظوا أن الموسوعات أيضاً تخطئ؟',
          ),
          DialogueLine(
            'Lehrerin Emna',
            'Dann haben sie mehr verstanden, als in meinem Lehrplan steht.',
            'عندها يكونون قد فهموا أكثر مما في برنامجي.',
          ),
        ],
        phrases: [
          Phrase(
            'Zweifeln ist etwas anderes, als alles abzulehnen.',
            'الشكّ شيء ورفض كل شيء شيء آخر.',
          ),
          Phrase(
            'Eine Rückwärtssuche entlarvte das angebliche Foto.',
            'كشف البحث العكسي الصورة المزعومة.',
          ),
          Phrase(
            'Emotionale Überschriften sollten misstrauisch machen.',
            'العناوين المثيرة للمشاعر ينبغي أن تجعلنا حذرين.',
          ),
          Phrase(
            'Man glaubt gern, was ohnehin ins Weltbild passt.',
            'نحبّ أن نصدّق ما يناسب رأينا أصلاً.',
          ),
          Phrase(
            'Zwei unabhängige Quellen sind das Minimum.',
            'مصدران مستقلّان هما الحدّ الأدنى.',
          ),
          Phrase(
            'Impressum und Datum verraten bereits einiges.',
            'بيانات الناشر والتاريخ يكشفان الكثير.',
          ),
          Phrase(
            'Ihr Onkel verschickt täglich Kettenbriefe.',
            'يرسل عمّها كل يوم رسائل متسلسلة.',
          ),
          Phrase(
            'Statistiken lügen nicht, aber sie verschweigen manches.',
            'الإحصاءات لا تكذب، لكنها تسكت عن أشياء.',
          ),
          Phrase(
            'Experten widersprechen sich, das gehört zur Forschung.',
            'يختلف الخبراء، وهذا جزء من البحث.',
          ),
          Phrase(
            'Nachzufragen gilt in manchen Familien als frech.',
            'يُعدّ السؤال المتكرّر وقاحة في بعض العائلات.',
          ),
        ],
        questions: [
          Phrase(
            'Woran prüfen Sie, ob eine Nachricht stimmt?',
            'كيف تتأكّد من صحّة خبر؟',
          ),
          Phrase(
            'Welche erfundene Geschichte haben Sie einmal für wahr gehalten?',
            'أي قصّة مختلقة ظننتها يوماً صحيحة؟',
          ),
          Phrase(
            'Wie überzeugt man jemanden, der an Verschwörungen glaubt?',
            'كيف نقنع شخصاً يؤمن بالمؤامرات؟',
          ),
          Phrase(
            'Ab welchem Alter sollte Medienkunde unterrichtet werden?',
            'من أي عمر ينبغي تعليم التعامل مع الإعلام؟',
          ),
          Phrase(
            'Welcher Quelle vertrauen Sie am meisten?',
            'بأي مصدر تثق أكثر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-academic-english',
    titleGerman: 'Verdrängt Englisch das Deutsche?',
    title: 'هل تطرد الإنجليزية الألمانية؟',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Linguistin Prof. Hollerbach',
            'Ab Herbst wird hier selbst über Goethe auf Englisch gesprochen. Das ist absurd.',
            'من الخريف يصبح الحديث هنا حتى عن غوته بالإنجليزية. هذا سخيف.',
          ),
          DialogueLine(
            'Physiker Dr. Khelifi',
            'Bei Goethe gebe ich Ihnen recht. In meinem Labor arbeiten allerdings elf Nationen, wir hätten sonst keine gemeinsame Sprache.',
            'في غوته معك حقّ. لكن في مختبري إحدى عشرة جنسية، ولولا الإنجليزية لما كانت لنا لغة مشتركة.',
          ),
          DialogueLine(
            'Linguistin Prof. Hollerbach',
            'Und die verlassen das Land nach fünf Jahren, ohne je beim Bäcker mehr als „Danke“ gesagt zu haben.',
            'وهم يتركون البلد بعد خمس سنوات من دون أن يقولوا للخبّاز أكثر من «شكراً».',
          ),
          DialogueLine(
            'Physiker Dr. Khelifi',
            'Das ging mir im ersten Jahr genauso. Deutsch gelernt habe ich in der Kantine, nicht im Hörsaal.',
            'هكذا كنت أنا أيضاً في السنة الأولى. تعلّمت الألمانية في المطعم الجامعي لا في قاعة المحاضرات.',
          ),
          DialogueLine(
            'Linguistin Prof. Hollerbach',
            'Sprachen, in denen nicht mehr geforscht wird, verarmen. Irgendwann fehlt uns das Wort für das Neue.',
            'اللغات التي لا يُبحث بها تفتقر. ويوماً ما تنقصنا الكلمة لما هو جديد.',
          ),
          DialogueLine(
            'Physiker Dr. Khelifi',
            'Das ist mir aus dem Arabischen schmerzlich vertraut. Meine eigene Dissertation könnte ich meiner Mutter nicht übersetzen.',
            'أعرف هذا الألم من العربية. لا أستطيع أن أترجم رسالتي لأمّي.',
          ),
          DialogueLine(
            'Linguistin Prof. Hollerbach',
            'Dann sind wir uns näher, als ich dachte. Was halten Sie von zweisprachigen Kursen?',
            'إذن نحن أقرب مما ظننت. ما رأيك في دروس بلغتين؟',
          ),
          DialogueLine(
            'Physiker Dr. Khelifi',
            'Englisch im Labor, Deutsch im Seminar, und jede Arbeit erhält eine verständliche Zusammenfassung in der Landessprache.',
            'الإنجليزية في المختبر والألمانية في الحلقة الدراسية، ولكل بحث ملخّص مفهوم بلغة البلد.',
          ),
        ],
        phrases: [
          Phrase(
            'Fachbegriffe wandern ungehindert über Grenzen.',
            'تنتقل المصطلحات بلا حواجز عبر الحدود.',
          ),
          Phrase(
            'In der Fremdsprache argumentiert man vorsichtiger.',
            'يناقش الإنسان بحذر أكبر في لغة أجنبية.',
          ),
          Phrase(
            'Einsprachige Muttersprachler verstehen internationales Englisch oft am schlechtesten.',
            'كثيراً ما يكون من لا يتكلّم إلا الإنجليزية أقلّ الناس فهماً للإنجليزية الدولية.',
          ),
          Phrase(
            'Zeitschriften ohne englische Ausgabe werden kaum zitiert.',
            'المجلّات التي ليست لها نسخة إنجليزية قلّما يُستشهد بها.',
          ),
          Phrase(
            'Latein war auch einmal alternativlos.',
            'اللاتينية أيضاً كانت يوماً بلا بديل.',
          ),
          Phrase(
            'Steuerzahler sollten verstehen, was sie finanzieren.',
            'ينبغي أن يفهم دافعو الضرائب ما يموّلونه.',
          ),
          Phrase(
            'Manche Gedanken fallen mir ausschließlich auf Deutsch ein.',
            'بعض الأفكار لا تخطر لي إلا بالألمانية.',
          ),
          Phrase(
            'Skandinavier wechseln mitten im Satz die Sprache.',
            'يغيّر الإسكندنافيون اللغة في وسط الجملة.',
          ),
          Phrase(
            'Übersetzungsprogramme könnten die Debatte überflüssig machen.',
            'قد تجعل برامج الترجمة هذا النقاش بلا حاجة.',
          ),
          Phrase(
            'Seine Vorlesung hielt er im Dialekt, und keiner beschwerte sich.',
            'ألقى محاضرته باللهجة ولم يشتكِ أحد.',
          ),
        ],
        questions: [
          Phrase(
            'In welcher Sprache haben Sie Ihr Fachwissen erworben?',
            'بأي لغة اكتسبت معارفك المهنية؟',
          ),
          Phrase(
            'Was verliert eine Sprache, die in der Wissenschaft verschwindet?',
            'ماذا تخسر لغة تختفي من العلم؟',
          ),
          Phrase(
            'Reicht Englisch, um in Deutschland zu leben?',
            'هل تكفي الإنجليزية للعيش في ألمانيا؟',
          ),
          Phrase(
            'Welche englischen Wörter stören Sie im Deutschen?',
            'أي كلمات إنجليزية تزعجك في الألمانية؟',
          ),
          Phrase(
            'Sollten internationale Studierende die Landessprache lernen müssen?',
            'هل ينبغي إلزام الطلّاب الأجانب بتعلّم لغة البلد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-grade-inflation',
    titleGerman: 'Lauter Einsen',
    title: 'الجميع ممتازون',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Gymnasiallehrer Hr. Pohlmann',
            'Meine Schüler arbeiten hart. Warum sollten sie keine guten Noten bekommen?',
            'تلاميذي يعملون بجدّ. لماذا لا يحصلون على درجات جيدة؟',
          ),
          DialogueLine(
            'Personalerin Lina',
            'Gönnen würde ich sie ihnen. Aber von fünfzig Bewerbern hatten einundvierzig eine Eins, und neun konnten keinen Dreisatz.',
            'أتمنّاها لهم. لكن من خمسين متقدّماً كان لواحد وأربعين أعلى درجة، وتسعة لا يعرفون حساب النسبة.',
          ),
          DialogueLine(
            'Gymnasiallehrer Hr. Pohlmann',
            'Vergebe ich eine Vier, sitzen am nächsten Tag die Eltern mit einem Anwalt bei mir.',
            'إذا أعطيت درجة ضعيفة جاءني الآباء في اليوم التالي مع محامٍ.',
          ),
          DialogueLine(
            'Personalerin Lina',
            'Und wenn ich danach gehe, stelle ich die Falschen ein. Das Zeugnis sagt mir schlicht nichts mehr.',
            'وإذا اعتمدت عليها وظّفت الأشخاص الخطأ. الشهادة لم تعد تقول لي شيئاً.',
          ),
          DialogueLine(
            'Gymnasiallehrer Hr. Pohlmann',
            'Was müsste denn darin stehen, damit es Ihnen nützt?',
            'ماذا يجب أن يكون فيها حتى تفيدك؟',
          ),
          DialogueLine(
            'Personalerin Lina',
            'Ein ehrlicher Satz. „Gibt nicht auf, kommt aber zu spät“ wäre mir lieber als jede Zahl.',
            'جملة صادقة. «لا يستسلم لكنه يتأخّر» أفضل عندي من كل رقم.',
          ),
          DialogueLine(
            'Gymnasiallehrer Hr. Pohlmann',
            'So etwas darf ich amtlich nicht schreiben. Anrufen dürften Sie mich allerdings.',
            'لا يحقّ لي أن أكتب ذلك رسمياً. لكنك تستطيعين أن تتّصلي بي.',
          ),
          DialogueLine(
            'Personalerin Lina',
            'Noch besser: Schicken Sie mir Ihre Klasse für eine Woche. Dann sehen beide Seiten mehr als eine Ziffer.',
            'والأفضل: أرسل إليّ صفّك أسبوعاً. عندها يرى الطرفان أكثر من رقم.',
          ),
        ],
        phrases: [
          Phrase(
            'Noten vergleichen Unvergleichbares.',
            'الدرجات تقارن ما لا يُقارَن.',
          ),
          Phrase(
            'Zwischen den Bundesländern liegen Welten.',
            'الفرق بين الولايات هائل.',
          ),
          Phrase(
            'Ohne Druck würden manche gar nichts tun.',
            'بلا ضغط لا يفعل بعضهم شيئاً.',
          ),
          Phrase(
            'Eine Rückmeldung in Worten braucht dreimal so viel Zeit.',
            'التقييم بالكلمات يحتاج إلى ثلاثة أضعاف الوقت.',
          ),
          Phrase(
            'Er feilscht um jeden halben Punkt.',
            'يساوم على كل نصف نقطة.',
          ),
          Phrase(
            'Mein bestes Zeugnis bekam ich im unglücklichsten Jahr.',
            'حصلت على أفضل شهادة في أتعس سنة لي.',
          ),
          Phrase(
            'Kreativität entzieht sich der Benotung.',
            'الإبداع لا يُقاس بالدرجات.',
          ),
          Phrase(
            'Der Numerus clausus verschärft den Wettlauf.',
            'معدّل القبول يزيد السباق حدّة.',
          ),
          Phrase(
            'Die Achtklässler bewerten sich neuerdings selbst, erstaunlich streng.',
            'صار تلاميذ الصفّ الثامن يقيّمون أنفسهم، وبصرامة مدهشة.',
          ),
          Phrase(
            'Früher war eine Drei ein ordentliches Ergebnis.',
            'كانت الدرجة المتوسّطة في الماضي نتيجة محترمة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie wichtig waren Ihnen Noten in der Schule?',
            'كم كانت الدرجات مهمّة عندك في المدرسة؟',
          ),
          Phrase(
            'Sollte man Noten ganz abschaffen?',
            'هل ينبغي إلغاء الدرجات تماماً؟',
          ),
          Phrase(
            'Worauf achten Sie, wenn Sie jemanden einstellen würden?',
            'بماذا تهتمّ إذا أردت أن توظّف شخصاً؟',
          ),
          Phrase(
            'Welche Rückmeldung hat Sie wirklich weitergebracht?',
            'أي ملاحظة ساعدتك فعلاً على التقدّم؟',
          ),
          Phrase(
            'Wie wird in Ihrem Land benotet?',
            'كيف تُعطى الدرجات في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-science-slam',
    titleGerman: 'Forschung in zehn Minuten',
    title: 'البحث في عشر دقائق',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Moderator Jannis',
            'Ihre erste Folie trägt den Titel „Zur Viskosität heterogener Suspensionen“. Danach schlafen die Ersten.',
            'شريحتك الأولى عنوانها كلّه مصطلحات معقّدة. بعدها ينام أول الحاضرين.',
          ),
          DialogueLine(
            'Dr. Maroua Khemiri',
            'So heißt nun einmal meine Forschung. Es geht darum, warum Ketchup erst gar nicht und dann auf einmal kommt.',
            'هكذا يُسمّى بحثي. الموضوع هو لماذا لا ينزل الكاتشب أوّلاً ثم ينزل كلّه مرّة واحدة.',
          ),
          DialogueLine(
            'Moderator Jannis',
            'Und das sagen Sie mir erst jetzt? Bringen Sie eine Flasche mit!',
            'ولا تقولين لي ذلك إلا الآن؟ أحضري زجاجة!',
          ),
          DialogueLine(
            'Dr. Maroua Khemiri',
            'Meine Kollegen würden behaupten, ich ziehe unser Fach ins Lächerliche.',
            'سيقول زملائي إني أجعل من تخصّصنا أضحوكة.',
          ),
          DialogueLine(
            'Moderator Jannis',
            'Ihre Kollegen sitzen nicht im Saal. Dort sitzt eine Friseurin, die Ihre Stelle mitbezahlt.',
            'زملاؤك ليسوا في القاعة. هناك حلّاقة تدفع من ضرائبها جزءاً من راتبك.',
          ),
          DialogueLine(
            'Dr. Maroua Khemiri',
            'Einverstanden, Ketchup. Aber die Gleichung bleibt drin, eine einzige, darauf bestehe ich.',
            'موافقة، الكاتشب. لكن المعادلة تبقى، واحدة فقط، وأنا مصرّة على ذلك.',
          ),
          DialogueLine(
            'Moderator Jannis',
            'Abgemacht. Und was sollen die Leute am nächsten Morgen noch wissen?',
            'اتّفقنا. وماذا ينبغي أن يبقى في ذهن الناس صباح الغد؟',
          ),
          DialogueLine(
            'Dr. Maroua Khemiri',
            'Dass dasselbe Gesetz für Lawinen gilt. Wenn der Saal lacht und danach still wird, habe ich gewonnen.',
            'أن القانون نفسه يسري على الانهيارات الثلجية. إذا ضحكت القاعة ثم سكتت فقد ربحت.',
          ),
        ],
        phrases: [
          Phrase(
            'Vereinfachen ist nicht dasselbe wie verfälschen.',
            'التبسيط ليس تشويهاً.',
          ),
          Phrase(
            'Ein Vergleich aus der Küche versteht jeder.',
            'التشبيه من المطبخ يفهمه الجميع.',
          ),
          Phrase(
            'Nach zehn Minuten wird gnadenlos das Licht gelöscht.',
            'بعد عشر دقائق يُطفأ الضوء بلا رحمة.',
          ),
          Phrase(
            'Selbstironie öffnet jedes Publikum.',
            'السخرية من النفس تكسب كل جمهور.',
          ),
          Phrase(
            'Lampenfieber verschwindet beim ersten Lacher.',
            'تزول رهبة المسرح مع أول ضحكة.',
          ),
          Phrase(
            'Auf Folien gehören Bilder, keine Romane.',
            'مكان الصور على الشرائح لا الروايات.',
          ),
          Phrase(
            'Den besten Auftritt lieferte ein Statistiker mit Gummibärchen.',
            'أفضل عرض قدّمه إحصائي بقطع الحلوى.',
          ),
          Phrase(
            'Hinterher fragte mich ein Kind etwas, das ich nicht beantworten konnte.',
            'سألني طفل بعدها سؤالاً لم أستطع أن أجيب عنه.',
          ),
          Phrase(
            'Popularität und Qualität schließen einander nicht aus.',
            'الشهرة والجودة لا تتعارضان.',
          ),
          Phrase(
            'Fördergelder hängen zunehmend von der Verständlichkeit ab.',
            'صار الدعم يعتمد أكثر على وضوح الشرح.',
          ),
        ],
        questions: [
          Phrase(
            'Können Sie Ihre Arbeit in einem Satz erklären?',
            'هل تستطيع أن تشرح عملك في جملة واحدة؟',
          ),
          Phrase(
            'Welches Alltagsphänomen möchten Sie verstehen?',
            'أي ظاهرة من الحياة اليومية تودّ أن تفهمها؟',
          ),
          Phrase(
            'Was macht einen Vortrag unvergesslich?',
            'ما الذي يجعل المحاضرة لا تُنسى؟',
          ),
          Phrase(
            'Darf Wissenschaft unterhaltsam sein?',
            'هل يجوز أن يكون العلم مسلّياً؟',
          ),
          Phrase(
            'Wie gehen Sie mit Fragen um, auf die Sie keine Antwort wissen?',
            'كيف تتعامل مع أسئلة لا تعرف جوابها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-lifelong-learning',
    titleGerman: 'Mit siebzig in die Vorlesung',
    title: 'في السبعين إلى المحاضرة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Seniorstudentin Hannelore',
            'Setzen Sie sich ruhig, meine Tasche kann auf den Boden.',
            'اجلس، يمكن أن أضع حقيبتي على الأرض.',
          ),
          DialogueLine(
            'Mortadha',
            'Danke. Offen gesagt ärgert es mich, dass die ersten drei Reihen ständig von Gasthörern belegt sind.',
            'شكراً. بصراحة يزعجني أن الصفوف الثلاثة الأولى يحتلّها دائماً مستمعون ضيوف.',
          ),
          DialogueLine(
            'Seniorstudentin Hannelore',
            'Ich höre hinten nichts mehr. Aber ich verstehe Ihren Unmut. Müssen Sie heute mitschreiben?',
            'لم أعد أسمع من الخلف. لكني أفهم ضيقك. هل عليك أن تكتب اليوم؟',
          ),
          DialogueLine(
            'Mortadha',
            'In zwei Wochen ist die Klausur. Für Sie steht ja nichts auf dem Spiel.',
            'الامتحان بعد أسبوعين. أمّا أنت فلا تخسرين شيئاً.',
          ),
          DialogueLine(
            'Seniorstudentin Hannelore',
            'Keine Note, das stimmt. Mit zwanzig wollte ich Archäologin werden, dann kamen vier Kinder und eine Metzgerei.',
            'لا درجة، هذا صحيح. في العشرين أردت أن أصبح عالمة آثار، ثم جاء أربعة أطفال ومتجر لحوم.',
          ),
          DialogueLine(
            'Mortadha',
            'Eine Metzgerei? Dann kennen Sie sich mit Knochen besser aus als wir alle hier.',
            'متجر لحوم؟ إذن تعرفين العظام أكثر منّا جميعاً هنا.',
          ),
          DialogueLine(
            'Seniorstudentin Hannelore',
            'Letzte Woche habe ich dem Dozenten zugeflüstert, dass es sich um eine Ziege handelt. Er hat es nachgeprüft.',
            'في الأسبوع الماضي همست للأستاذ أن العظم لعنزة. فتحقّق من ذلك.',
          ),
          DialogueLine(
            'Mortadha',
            'Lernen Sie mit mir für die Klausur? Ich bringe die Fachbegriffe mit und Sie die Ziege.',
            'هل تذاكرين معي للامتحان؟ أنا أحضر المصطلحات وأنت العنزة.',
          ),
        ],
        phrases: [
          Phrase(
            'Neugier kennt kein Verfallsdatum.',
            'الفضول ليس له تاريخ انتهاء.',
          ),
          Phrase(
            'Das Gehirn bildet bis ins hohe Alter neue Verbindungen.',
            'يكوّن الدماغ روابط جديدة حتى سنّ متقدّمة.',
          ),
          Phrase(
            'Vokabeln brauchen bei mir inzwischen zehn Wiederholungen.',
            'صارت الكلمات تحتاج عندي إلى عشر مراجعات.',
          ),
          Phrase(
            'In der Mensa gibt es für Senioren keinen Rabatt.',
            'لا تخفيض لكبار السنّ في المطعم الجامعي.',
          ),
          Phrase(
            'Berufstätige besuchen Kurse am Abend und am Wochenende.',
            'يحضر العاملون الدروس مساءً وفي نهاية الأسبوع.',
          ),
          Phrase(
            'Wissen veraltet schneller als ein Telefon.',
            'تتقادم المعارف أسرع من الهاتف.',
          ),
          Phrase(
            'Mein Enkel erklärt mir Technik, ich ihm die Wechseljahre der Republik.',
            'يشرح لي حفيدي التقنية، وأشرح له تقلّبات تاريخ البلد.',
          ),
          Phrase(
            'Ein Zertifikat erhöht nicht zwangsläufig das Gehalt.',
            'الشهادة لا ترفع الراتب بالضرورة.',
          ),
          Phrase(
            'Zu spät ist es höchstens für Ausreden.',
            'تأخّر الوقت على الأعذار فقط.',
          ),
          Phrase(
            'Sie machte ihren Abschluss am selben Tag wie ihre Enkelin.',
            'تخرّجت في اليوم نفسه مع حفيدتها.',
          ),
        ],
        questions: [
          Phrase(
            'Was möchten Sie im Alter noch lernen?',
            'ماذا تودّ أن تتعلّم عندما تكبر؟',
          ),
          Phrase(
            'Lernen Sie heute anders als mit zwanzig?',
            'هل تتعلّم اليوم بشكل مختلف عمّا كنت في العشرين؟',
          ),
          Phrase('Welchen Traum haben Sie aufgeschoben?', 'أي حلم أجّلته؟'),
          Phrase(
            'Wer sollte Weiterbildung bezahlen?',
            'من ينبغي أن يدفع ثمن التكوين المستمرّ؟',
          ),
          Phrase(
            'Was können Studierende von älteren Menschen lernen?',
            'ماذا يتعلّم الطلّاب من كبار السنّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-student-hierarchy',
    titleGerman: 'Das Du im Professorenzimmer',
    title: 'رفع الكلفة مع الأستاذ',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Professor Lindqvist',
            'Bitte, nenn mich einfach Anders. In Uppsala sagt sogar der Hausmeister du zu mir.',
            'من فضلك نادني أندرس فقط. في أوبسالا يخاطبني حتى الحارس بلا كلفة.',
          ),
          DialogueLine(
            'Doktorandin Farah',
            'Das ist sehr freundlich, Herr Professor, aber ich würde gern beim Sie bleiben.',
            'هذا لطف كبير يا أستاذ، لكني أفضّل أن نبقى على الصيغة الرسمية.',
          ),
          DialogueLine(
            'Professor Lindqvist',
            'Mache ich dir etwa Angst? Das wäre das Letzte, was ich beabsichtige.',
            'هل أخيفك؟ هذا آخر ما أريده.',
          ),
          DialogueLine(
            'Doktorandin Farah',
            'Im Gegenteil. Sie entscheiden über meinen Vertrag, und das Sie erinnert uns beide daran. Ein Du würde es bloß verstecken.',
            'بالعكس. أنت تقرّر في عقدي، والصيغة الرسمية تذكّرنا نحن الاثنين بذلك. أمّا رفع الكلفة فيخفيه فقط.',
          ),
          DialogueLine(
            'Professor Lindqvist',
            'Darüber habe ich ehrlich nie nachgedacht. Ich hielt das Du immer für demokratisch.',
            'لم أفكّر في ذلك قطّ بصراحة. كنت أرى رفع الكلفة دائماً ديمقراطياً.',
          ),
          DialogueLine(
            'Doktorandin Farah',
            'Von oben betrachtet bestimmt. Von unten weiß man manchmal nicht, wie weit man noch widersprechen darf.',
            'من الأعلى نعم بالتأكيد. أمّا من الأسفل فلا يعرف الإنسان أحياناً إلى أي حدّ يستطيع أن يعترض.',
          ),
          DialogueLine(
            'Professor Lindqvist',
            'Gut, dann siezen wir uns, und Sie widersprechen mir dafür, so oft es nötig ist.',
            'حسناً، إذن نبقى رسميين، ومقابل ذلك تخالفينني كلما لزم الأمر.',
          ),
          DialogueLine(
            'Doktorandin Farah',
            'Sehr gern. Ich beginne gleich mit Ihrer Tabelle auf Seite neun, die stimmt nämlich nicht.',
            'بكل سرور. وأبدأ فوراً بجدولك في الصفحة التاسعة، فهو غير صحيح.',
          ),
        ],
        phrases: [
          Phrase(
            'Das Duzen wird meist vom Älteren angeboten.',
            'يعرض رفع الكلفة عادةً الأكبر سنّاً.',
          ),
          Phrase(
            'Zurücknehmen lässt sich das kaum mehr.',
            'لا يكاد يمكن التراجع عنه بعد ذلك.',
          ),
          Phrase(
            'Vorname plus Sie klingt hanseatisch.',
            'الاسم الأول مع الصيغة الرسمية أسلوب أهل هامبورغ.',
          ),
          Phrase(
            'In Start-ups wirkt Förmlichkeit wie eine Verkleidung.',
            'تبدو الرسمية في الشركات الناشئة كالتنكّر.',
          ),
          Phrase(
            'Meine Schwiegermutter siezte ich elf Jahre lang.',
            'خاطبت حماتي بصيغة الاحترام إحدى عشرة سنة.',
          ),
          Phrase(
            'Abstand kann auch Wertschätzung ausdrücken.',
            'يمكن للمسافة أن تعبّر عن التقدير أيضاً.',
          ),
          Phrase(
            'Bei Kündigungsgesprächen rächt sich allzu große Vertraulichkeit.',
            'تظهر عيوب القرب الزائد عند الحديث عن إنهاء العمل.',
          ),
          Phrase(
            'Ich verwechsle die Formen, sobald ich aufgeregt bin.',
            'أخلط بين الصيغتين كلما توتّرت.',
          ),
          Phrase(
            'Polizisten zu duzen kann eine Geldbuße nach sich ziehen.',
            'مخاطبة الشرطة بلا كلفة قد تؤدّي إلى غرامة.',
          ),
          Phrase(
            'Auf dem Berg duzen sich plötzlich alle.',
            'فجأة يرفع الجميع الكلفة على الجبل.',
          ),
        ],
        questions: [
          Phrase('Wie sprechen Sie Ihre Vorgesetzten an?', 'كيف تخاطب رؤساءك؟'),
          Phrase(
            'Kennt Ihre Muttersprache eine höfliche Anrede?',
            'هل في لغتك الأم صيغة للاحترام؟',
          ),
          Phrase(
            'Verdeckt Lockerheit manchmal Machtverhältnisse?',
            'هل تخفي البساطة أحياناً علاقات القوّة؟',
          ),
          Phrase(
            'Wann ist Ihnen das falsche Wort herausgerutscht?',
            'متى خرجت منك الصيغة الخاطئة؟',
          ),
          Phrase(
            'Wie viel Nähe wünschen Sie sich bei der Arbeit?',
            'كم من القرب تتمنّى في العمل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-neighbour-mediation',
    titleGerman: 'Der Streit um die Kastanie',
    title: 'خلاف على شجرة الكستناء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Nachbar Egbert',
            'Der Baum nimmt mir das Licht, das Laub verstopft meine Rinne, und sie grüßt nicht einmal.',
            'الشجرة تأخذ عنّي الضوء، وأوراقها تسدّ مزرابي، وجارتي لا تسلّم عليّ حتى.',
          ),
          DialogueLine(
            'Mediatorin Thouraya',
            'Drei Dinge haben Sie genannt. Welches davon ärgert Sie abends im Bett noch?',
            'ذكرت ثلاثة أشياء. أيها ما زال يزعجك ليلاً في فراشك؟',
          ),
          DialogueLine(
            'Nachbar Egbert',
            'Dass sie nicht grüßt. Vor dem Baum haben wir zusammen Silvester gefeiert.',
            'أنها لا تسلّم. قبل الخلاف كنّا نحتفل معاً برأس السنة.',
          ),
          DialogueLine(
            'Mediatorin Thouraya',
            'Wissen Sie, wer die Kastanie gepflanzt hat?',
            'هل تعرف من غرس الشجرة؟',
          ),
          DialogueLine(
            'Nachbar Egbert',
            'Ihr Mann, nehme ich an. Der ist ja vor sechs Jahren gestorben.',
            'زوجها على ما أظنّ. لقد توفّي قبل ستّ سنوات.',
          ),
          DialogueLine(
            'Mediatorin Thouraya',
            'Und Ihr erster Brief mit der Forderung, sie zu fällen, kam im Monat darauf. Das hat sie mir erlaubt, Ihnen zu sagen.',
            'ورسالتك الأولى التي تطلب قطعها وصلت في الشهر التالي. وقد سمحت لي أن أقول لك ذلك.',
          ),
          DialogueLine(
            'Nachbar Egbert',
            'Um Himmels willen. Daran habe ich nie gedacht. Ich wollte doch nur Licht für die Tomaten!',
            'يا إلهي. لم أفكّر في ذلك قطّ. كنت أريد فقط ضوءاً للطماطم!',
          ),
          DialogueLine(
            'Mediatorin Thouraya',
            'Dann beginnen wir morgen nicht mit den Ästen, sondern mit diesem Satz.',
            'إذن لا نبدأ غداً بالأغصان بل بهذه الجملة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Schiedsamt ist billiger als jeder Prozess.',
            'الصلح أرخص من كل محاكمة.',
          ),
          Phrase(
            'Ich verurteile niemanden, ich übersetze zwischen beiden.',
            'لا أحكم على أحد، بل أترجم بين الاثنين.',
          ),
          Phrase(
            'Der Zaun steht auf dem Zentimeter genau.',
            'السياج في مكانه بدقّة السنتيمتر.',
          ),
          Phrase(
            'Hinter Kleinigkeiten verbirgt sich meist eine Kränkung.',
            'خلف الأمور الصغيرة يختبئ جرح في الغالب.',
          ),
          Phrase(
            'Lassen Sie einander bitte ausreden.',
            'ليترك كل منكما الآخر يكمل كلامه من فضلكما.',
          ),
          Phrase(
            'Das Protokoll unterschreiben am Schluss beide Parteien.',
            'يوقّع الطرفان على المحضر في النهاية.',
          ),
          Phrase(
            'Seit dem Kompromiss teilen sie sich die Kastanien.',
            'منذ الحلّ الوسط يتقاسمان ثمار الكستناء.',
          ),
          Phrase(
            'Wer recht behalten will, bleibt am Ende allein.',
            'من يريد أن يكون دائماً على حقّ يبقى وحيداً.',
          ),
          Phrase(
            'Auch Lärm lässt sich nicht in Dezibel allein messen.',
            'الضجيج أيضاً لا يُقاس بالديسيبل وحده.',
          ),
          Phrase(
            'Unparteiisch zu bleiben kostet Kraft.',
            'البقاء محايداً يحتاج إلى جهد.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber streiten Nachbarn bei Ihnen am häufigsten?',
            'على ماذا يتشاجر الجيران عندكم غالباً؟',
          ),
          Phrase(
            'Haben Sie schon einmal einen Streit geschlichtet?',
            'هل أصلحت يوماً بين متخاصمين؟',
          ),
          Phrase(
            'Was braucht eine gute Vermittlerin?',
            'ماذا تحتاج الوسيطة الجيدة؟',
          ),
          Phrase(
            'Wann ist ein Rechtsstreit unvermeidlich?',
            'متى لا مفرّ من المحكمة؟',
          ),
          Phrase(
            'Wie bricht man nach langem Schweigen das Eis?',
            'كيف نكسر الجليد بعد صمت طويل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-eulogy',
    titleGerman: 'Eine Rede für Großmutter',
    title: 'كلمة من أجل الجدّة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Cousine Ottilie',
            'Lies mir vor, was du bisher hast.',
            'اقرأ لي ما كتبته حتى الآن.',
          ),
          DialogueLine(
            'Walid',
            '„Sie war eine herzensgute Frau, die stets für alle da war.“ Danach fällt mir nichts mehr ein.',
            '«كانت امرأة طيّبة القلب، حاضرة دائماً من أجل الجميع». بعدها لا يخطر لي شيء.',
          ),
          DialogueLine(
            'Cousine Ottilie',
            'Weil das auf jede passt. Was hat Oma gesagt, wenn man zu spät zum Essen kam?',
            'لأن هذا ينطبق على كل واحدة. ماذا كانت جدّتنا تقول لمن يتأخّر عن الأكل؟',
          ),
          DialogueLine(
            'Walid',
            '„Die Suppe hat eine Uhr, und die ist genauer als deine.“',
            '«للحساء ساعة أدقّ من ساعتك».',
          ),
          DialogueLine(
            'Cousine Ottilie',
            'Damit fängst du an. In der ersten Reihe werden alle gleichzeitig lachen und weinen.',
            'بهذا تبدأ. سيضحك الجميع في الصفّ الأول ويبكون في الوقت نفسه.',
          ),
          DialogueLine(
            'Walid',
            'Und dass sie mit Vater zehn Jahre nicht gesprochen hat? Soll ich das weglassen?',
            'وأنها لم تكلّم أبي عشر سنوات؟ هل أترك ذلك؟',
          ),
          DialogueLine(
            'Cousine Ottilie',
            'Sag, sie sei ebenso stur gewesen wie großzügig. Er wird es verstehen, und die anderen auch.',
            'قل إنها كانت عنيدة بقدر ما كانت كريمة. سيفهم هو، والآخرون أيضاً.',
          ),
          DialogueLine(
            'Walid',
            'Dann ende ich mit der Uhr: Ihre ist stehen geblieben, aber die Suppe kochen wir weiter.',
            'إذن أختم بالساعة: ساعتها توقّفت، لكننا نواصل طبخ الحساء.',
          ),
        ],
        phrases: [
          Phrase('Drei Minuten genügen vollkommen.', 'ثلاث دقائق تكفي تماماً.'),
          Phrase(
            'Ein konkretes Bild sagt mehr als zehn Adjektive.',
            'صورة محدّدة تقول أكثر من عشر صفات.',
          ),
          Phrase(
            'Druck den Text groß aus, falls dir die Augen feucht werden.',
            'اطبع النصّ بحروف كبيرة، فقد تدمع عيناك.',
          ),
          Phrase(
            'Über Verstorbene spricht man nicht nur Gutes, sondern Wahres.',
            'لا نذكر عن الموتى الخير فقط بل الصدق.',
          ),
          Phrase(
            'Pausen beim Vortragen wirken stärker als Pathos.',
            'الوقفات أثناء الكلام أقوى أثراً من المبالغة.',
          ),
          Phrase(
            'Ihr Lieblingslied spielten sie zum Auszug.',
            'عزفوا أغنيتها المفضّلة عند الخروج.',
          ),
          Phrase(
            'Der Pfarrer kannte sie kaum und verwechselte zwei Jahreszahlen.',
            'لم يكد القسّ يعرفها وخلط بين سنتين.',
          ),
          Phrase(
            'Hinterher erzählten Fremde uns Unbekanntes aus ihrer Jugend.',
            'حكى لنا غرباء بعدها أشياء لا نعرفها من شبابها.',
          ),
          Phrase(
            'Festreden folgen im Grunde denselben Regeln.',
            'كلمات الاحتفال تتبع في الأصل القواعد نفسها.',
          ),
          Phrase(
            'Zitate berühmter Dichter ersetzen keine eigene Erinnerung.',
            'أقوال الشعراء المشهورين لا تعوّض ذكرى شخصية.',
          ),
        ],
        questions: [
          Phrase(
            'Welcher Satz Ihrer Großeltern ist Ihnen im Ohr geblieben?',
            'أي جملة من جدّيك بقيت في أذنك؟',
          ),
          Phrase(
            'Haben Sie schon einmal vor vielen Menschen gesprochen?',
            'هل تكلّمت يوماً أمام كثير من الناس؟',
          ),
          Phrase(
            'Was macht eine Rede persönlich?',
            'ما الذي يجعل الكلمة شخصية؟',
          ),
          Phrase(
            'Wie nimmt man in Ihrer Heimat Abschied von Toten?',
            'كيف يودّع الناس الموتى في بلدك؟',
          ),
          Phrase(
            'Welche Eigenschaft sollen andere an Ihnen in Erinnerung behalten?',
            'أي صفة تريد أن يتذكّرها الناس عنك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-press-interview',
    titleGerman: 'Heikle Fragen vom Reporter',
    title: 'أسئلة محرجة من الصحفي',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Reporterin Swantje',
            'Seit wann wusste Ihre Geschäftsführung von den Keimen im Käse?',
            'منذ متى كانت إدارتكم تعلم بالجراثيم في الجبن؟',
          ),
          DialogueLine(
            'Firmensprecher Ilyes',
            'Seit Montagabend. Am Dienstag um sechs Uhr standen die Bänder still, und der Rückruf lief.',
            'منذ مساء الاثنين. وفي السادسة من صباح الثلاثاء توقّف الإنتاج وبدأ سحب المنتج.',
          ),
          DialogueLine(
            'Reporterin Swantje',
            'Uns liegt eine interne Mail vom Freitag davor vor.',
            'عندنا رسالة داخلية من يوم الجمعة السابق.',
          ),
          DialogueLine(
            'Firmensprecher Ilyes',
            'Die kenne ich nicht. Bevor ich etwas Falsches sage, prüfe ich das und rufe Sie bis sechzehn Uhr zurück.',
            'لا أعرف هذه الرسالة. وقبل أن أقول شيئاً خاطئاً أتحقّق منها وأتّصل بك قبل الرابعة.',
          ),
          DialogueLine(
            'Reporterin Swantje',
            'Die meisten Ihrer Kollegen würden jetzt „kein Kommentar“ sagen.',
            'كان أغلب زملائك سيقولون الآن «لا تعليق».',
          ),
          DialogueLine(
            'Firmensprecher Ilyes',
            'Mit dem Ergebnis, dass Sie den Satz drucken. Sieben Menschen sind erkrankt, die haben Anspruch auf eine Antwort.',
            'والنتيجة أنكم تنشرون هذه الجملة. مرض سبعة أشخاص، ومن حقّهم أن يحصلوا على جواب.',
          ),
          DialogueLine(
            'Reporterin Swantje',
            'Darf ich Sie so zitieren?',
            'هل أستطيع أن أنقل كلامك هكذا؟',
          ),
          DialogueLine(
            'Firmensprecher Ilyes',
            'Ja. Und schreiben Sie bitte auch die Nummer der Hotline dazu, die ist heute wichtiger als mein Name.',
            'نعم. واكتبي من فضلك رقم الخطّ الساخن أيضاً، فهو اليوم أهمّ من اسمي.',
          ),
        ],
        phrases: [
          Phrase(
            'Schweigen überlässt anderen die Deutung.',
            'الصمت يترك التفسير لغيرنا.',
          ),
          Phrase(
            'Vertrauliches kennzeichnet man vor dem Gespräch, nicht danach.',
            'نوضّح ما هو سرّي قبل الحديث لا بعده.',
          ),
          Phrase(
            'Er wich dreimal derselben Frage aus.',
            'تهرّب من السؤال نفسه ثلاث مرّات.',
          ),
          Phrase(
            'Kurze Sätze lassen sich schwerer verdrehen.',
            'الجمل القصيرة يصعب تحريفها.',
          ),
          Phrase(
            'Eine Gegendarstellung liest kaum jemand.',
            'لا يكاد أحد يقرأ التصحيح المنشور لاحقاً.',
          ),
          Phrase(
            'Das Mikrofon war noch eingeschaltet, als er fluchte.',
            'كان الميكروفون ما زال مفتوحاً عندما شتم.',
          ),
          Phrase(
            'Zahlen sollte man griffbereit haben.',
            'ينبغي أن تكون الأرقام في متناول اليد.',
          ),
          Phrase(
            'Eine Entschuldigung ohne „aber“ wirkt am glaubwürdigsten.',
            'الاعتذار بلا «لكن» هو الأكثر مصداقية.',
          ),
          Phrase(
            'Journalistinnen sind weder Freundinnen noch Feindinnen.',
            'الصحفيات لسن صديقات ولا عدوّات.',
          ),
          Phrase(
            'Nach drei Wochen spricht niemand mehr davon, außer den Betroffenen.',
            'بعد ثلاثة أسابيع لا يتكلّم أحد عن ذلك إلا المتضرّرون.',
          ),
        ],
        questions: [
          Phrase(
            'Wie reagieren Sie auf eine Frage, die Ihnen peinlich ist?',
            'كيف تتصرّف أمام سؤال محرج؟',
          ),
          Phrase(
            'Welche Firma hat eine Krise gut bewältigt?',
            'أي شركة تجاوزت أزمة بنجاح؟',
          ),
          Phrase(
            'Sollten Unternehmen Fehler immer sofort zugeben?',
            'هل ينبغي أن تعترف الشركات بأخطائها فوراً دائماً؟',
          ),
          Phrase(
            'Was unterscheidet eine gute Reporterin von einer aufdringlichen?',
            'ما الفرق بين صحفية جيدة وأخرى متطفّلة؟',
          ),
          Phrase(
            'Hätten Sie Lust, vor Kameras zu sprechen?',
            'هل ترغب في الكلام أمام الكاميرات؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-panel-moderation',
    titleGerman: 'Eine Podiumsdiskussion leiten',
    title: 'إدارة ندوة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Redaktionsleiter Hagen',
            'In zwanzig Minuten geht es los. Haben Sie einen Plan für den Abgeordneten? Der redet ohne Punkt und Komma.',
            'نبدأ بعد عشرين دقيقة. هل عندك خطّة للنائب؟ فهو يتكلّم بلا توقّف.',
          ),
          DialogueLine(
            'Moderatorin Zeineb',
            'Ich setze ihn neben die Pflegerin. Wenn er abschweift, frage ich sie, ob das auf ihrer Station so stimmt.',
            'أُجلسه بجانب الممرّضة. وإذا خرج عن الموضوع سألتها هل هذا صحيح في قسمها.',
          ),
          DialogueLine(
            'Redaktionsleiter Hagen',
            'Geschickt. Und falls sich beide anschreien?',
            'ذكي. وإذا تصايحا؟',
          ),
          DialogueLine(
            'Moderatorin Zeineb',
            'Dann fasse ich zusammen, worin sie sich einig sind. Darauf ist niemand vorbereitet.',
            'عندها ألخّص ما يتّفقان فيه. وهذا لا يستعدّ له أحد.',
          ),
          DialogueLine(
            'Redaktionsleiter Hagen',
            'Das Publikum darf ab halb neun fragen. Letztes Mal hielt einer einen Vortrag von sieben Minuten.',
            'يستطيع الجمهور أن يسأل من الثامنة والنصف. في المرّة الماضية ألقى أحدهم محاضرة من سبع دقائق.',
          ),
          DialogueLine(
            'Moderatorin Zeineb',
            'Das Mikrofon behalte ich in der Hand. Wer nach zwei Sätzen kein Fragezeichen findet, bekommt eines von mir.',
            'أُبقي الميكروفون في يدي. ومن لم يجد علامة استفهام بعد جملتين أعطيته واحدة.',
          ),
          DialogueLine(
            'Redaktionsleiter Hagen',
            'Haben Sie eigentlich selbst eine Meinung zum Thema?',
            'وهل عندك أنت رأي في الموضوع؟',
          ),
          DialogueLine(
            'Moderatorin Zeineb',
            'Eine sehr deutliche. Wenn man sie heute Abend errät, habe ich schlecht gearbeitet.',
            'رأي واضح جداً. وإذا عرفه أحد الليلة فقد أسأت العمل.',
          ),
        ],
        phrases: [
          Phrase(
            'Redezeit gerecht zu verteilen ist eine Kunst.',
            'توزيع وقت الكلام بعدل فنّ.',
          ),
          Phrase(
            'Eine Einstiegsfrage sollte jeder beantworten können.',
            'السؤال الأول ينبغي أن يستطيع الجميع أن يجيب عنه.',
          ),
          Phrase(
            'Karteikarten geben mir Halt, auch wenn ich sie nie ansehe.',
            'تعطيني البطاقات أماناً حتى لو لم أنظر إليها.',
          ),
          Phrase(
            'Man unterbricht höflicher mit einem Namen als mit einem Räuspern.',
            'المقاطعة بذكر الاسم ألطف من السعال.',
          ),
          Phrase(
            'Fünf Männer auf dem Podium sind kein Zufall.',
            'خمسة رجال على المنصّة ليسوا صدفة.',
          ),
          Phrase(
            'Streit unterhält, Erkenntnis bleibt.',
            'الخلاف يسلّي والمعرفة تبقى.',
          ),
          Phrase(
            'Das Schlusswort überlasse ich der Jüngsten in der Runde.',
            'أترك الكلمة الأخيرة لأصغر المشاركات.',
          ),
          Phrase(
            'Zwischenrufe nehme ich auf, statt sie zu überhören.',
            'أردّ على المداخلات بدل أن أتجاهلها.',
          ),
          Phrase(
            'Beim Ausfall der Technik half nur noch Humor.',
            'عندما تعطّلت الأجهزة لم ينفع إلا المزاح.',
          ),
          Phrase(
            'Er bedankte sich bei seiner schärfsten Kritikerin.',
            'شكر أشدّ ناقداته.',
          ),
        ],
        questions: [
          Phrase(
            'Wie unterbrechen Sie jemanden, ohne unhöflich zu sein?',
            'كيف تقاطع شخصاً من دون وقاحة؟',
          ),
          Phrase(
            'Können Sie Ihre Meinung zurückhalten, wenn es nötig ist?',
            'هل تستطيع أن تخفي رأيك عند الضرورة؟',
          ),
          Phrase(
            'Welche Diskussion hat Ihre Ansicht verändert?',
            'أي نقاش غيّر رأيك؟',
          ),
          Phrase(
            'Warum eskalieren Debatten so schnell?',
            'لماذا تشتدّ النقاشات بهذه السرعة؟',
          ),
          Phrase(
            'Wen würden Sie gern zu einem Streitgespräch einladen?',
            'من تودّ أن تدعو إلى مناظرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-old-house',
    titleGerman: 'Ein Fachwerkhaus retten',
    title: 'إنقاذ بيت خشبي قديم',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Denkmalpfleger Rüdiger',
            'Kunststofffenster in einem Haus von sechzehnhundertachtzig? Das kann ich unmöglich genehmigen.',
            'نوافذ بلاستيك في بيت من سنة ألف وستمئة وثمانين؟ لا أستطيع أن أوافق على ذلك أبداً.',
          ),
          DialogueLine(
            'Bauherrin Najoua',
            'Und ich kann unmöglich im Januar bei elf Grad im Wohnzimmer sitzen.',
            'وأنا لا أستطيع أبداً أن أجلس في يناير في غرفة حرارتها إحدى عشرة درجة.',
          ),
          DialogueLine(
            'Denkmalpfleger Rüdiger',
            'Holzfenster mit doppelter Verglasung wären denkbar. Ein Tischler im Nachbarort baut sie nach altem Vorbild.',
            'يمكن التفكير في نوافذ خشبية بزجاج مزدوج. في البلدة المجاورة نجّار يصنعها على النمط القديم.',
          ),
          DialogueLine(
            'Bauherrin Najoua',
            'Zum vierfachen Preis, ich habe bereits angefragt. Sie schützen das Haus zu Tode.',
            'بأربعة أضعاف الثمن، سألت عن ذلك. أنتم تحمون البيت حتى يموت.',
          ),
          DialogueLine(
            'Denkmalpfleger Rüdiger',
            'Es steht seit zwölf Jahren leer, da haben Sie nicht ganz unrecht. Kennen Sie den Fördertopf des Landes?',
            'هو فارغ منذ اثنتي عشرة سنة، فلست مخطئة تماماً. هل تعرفين صندوق دعم الولاية؟',
          ),
          DialogueLine(
            'Bauherrin Najoua',
            'Einundsechzig Seiten Antrag. Auf Seite acht habe ich aufgegeben.',
            'طلب من إحدى وستين صفحة. استسلمت عند الصفحة الثامنة.',
          ),
          DialogueLine(
            'Denkmalpfleger Rüdiger',
            'Bringen Sie ihn am Donnerstag mit, wir füllen ihn zusammen aus. Ein bewohntes Denkmal ist mir lieber als ein perfektes.',
            'أحضريه يوم الخميس فنملؤه معاً. معلَم مسكون أحبّ إليّ من معلَم كامل.',
          ),
          DialogueLine(
            'Bauherrin Najoua',
            'Dann zeige ich Ihnen auch, was wir hinter der Tapete gefunden haben: einen Stundenplan von achtzehnhundertzwölf.',
            'وسأريك أيضاً ما وجدناه خلف ورق الجدار: جدول دروس من سنة ألف وثمانمئة واثنتي عشرة.',
          ),
        ],
        phrases: [
          Phrase(
            'Unter dem Linoleum kamen Eichendielen zum Vorschein.',
            'ظهرت ألواح البلّوط تحت الأرضية البلاستيكية.',
          ),
          Phrase(
            'Kein Winkel im ganzen Gebäude ist gerade.',
            'لا توجد زاوية مستقيمة في البناية كلّها.',
          ),
          Phrase(
            'Lehmputz reguliert die Feuchtigkeit auf natürliche Weise.',
            'طلاء الطين ينظّم الرطوبة طبيعياً.',
          ),
          Phrase(
            'Das Budget war nach dem Dach aufgebraucht.',
            'انتهت الميزانية بعد السقف.',
          ),
          Phrase(
            'Alte Balken verzeihen vieles, Nässe nie.',
            'العوارض القديمة تتحمّل الكثير، إلا البلل.',
          ),
          Phrase(
            'Nachbarn brachten uns Fotos vom Haus aus den Zwanzigern.',
            'أحضر لنا الجيران صوراً للبيت من العشرينيات.',
          ),
          Phrase(
            'Man wird mit den Jahren selbst zum Handwerker.',
            'يصبح الإنسان مع السنين حرفياً بنفسه.',
          ),
          Phrase(
            'Der Neubau nebenan war in neun Monaten bezugsfertig.',
            'كان البيت الجديد المجاور جاهزاً للسكن في تسعة أشهر.',
          ),
          Phrase(
            'Nach jedem Regen horche ich auf Tropfen.',
            'أصغي بعد كل مطر إلى صوت القطرات.',
          ),
          Phrase(
            'Verfall ist eine Form der Gleichgültigkeit.',
            'ترك المباني للخراب نوع من اللامبالاة.',
          ),
        ],
        questions: [
          Phrase(
            'Leben Sie lieber in einem alten oder in einem neuen Haus?',
            'هل تفضّل العيش في بيت قديم أم جديد؟',
          ),
          Phrase(
            'Welche Vorschriften beim Bauen halten Sie für unsinnig?',
            'أي قواعد في البناء تراها بلا معنى؟',
          ),
          Phrase(
            'Was würden Sie an Ihrer Wohnung verändern?',
            'ماذا تغيّر في شقّتك؟',
          ),
          Phrase(
            'Wie viel darf der Staat Eigentümern vorschreiben?',
            'إلى أي حدّ يحقّ للدولة أن تفرض على أصحاب البيوت؟',
          ),
          Phrase(
            'Welche alten Techniken sind es wert, bewahrt zu werden?',
            'أي حرف قديمة تستحقّ أن نحافظ عليها؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-genealogy',
    titleGerman: 'Was im Stammbaum fehlt',
    title: 'ما ينقص شجرة العائلة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Archivarin Lieselotte',
            'Sie suchen einen Kriegsgefangenen aus dem Jahr neunzehnhundertsechzehn. Haben Sie außer dem Namen etwas in der Hand?',
            'تبحث عن أسير حرب من سنة ألف وتسعمئة وستّ عشرة. هل عندك شيء غير الاسم؟',
          ),
          DialogueLine(
            'Amine',
            'Eine Postkarte. Meine Urgroßmutter konnte sie nicht lesen und hat sie sechzig Jahre lang aufbewahrt.',
            'بطاقة بريدية. لم تستطع جدّة أبي أن تقرأها واحتفظت بها ستين سنة.',
          ),
          DialogueLine(
            'Archivarin Lieselotte',
            'Darf ich? Das ist ein Lagerstempel aus Wünsdorf. Dort gab es sogar eine Moschee.',
            'هل تسمح لي؟ هذا ختم معسكر فونسدورف. كان هناك حتى مسجد.',
          ),
          DialogueLine(
            'Amine',
            'Eine Moschee in Brandenburg, vor über hundert Jahren? Davon hat bei uns nie jemand gesprochen.',
            'مسجد في براندنبورغ قبل أكثر من مئة سنة؟ لم يتكلّم أحد عندنا عن ذلك قطّ.',
          ),
          DialogueLine(
            'Archivarin Lieselotte',
            'Forscher haben damals die Stimmen der Gefangenen aufgenommen, auf Wachsplatten. Lieder, Gebete, Märchen.',
            'سجّل باحثون آنذاك أصوات الأسرى على أسطوانات من الشمع. أغاني وأدعية وحكايات.',
          ),
          DialogueLine(
            'Amine',
            'Sie wollen damit sagen, dass es seine Stimme geben könnte?',
            'تقصدين أن صوته قد يكون موجوداً؟',
          ),
          DialogueLine(
            'Archivarin Lieselotte',
            'Versprechen kann ich nichts. Aber im Verzeichnis steht ein Mann aus demselben Dorf, Aufnahme siebenhundertzwölf.',
            'لا أستطيع أن أعدك بشيء. لكن في السجلّ رجل من القرية نفسها، التسجيل رقم سبعمئة واثني عشر.',
          ),
          DialogueLine(
            'Amine',
            'Bitte warten Sie kurz. Das möchte ich mit meinem Großvater am Telefon hören.',
            'انتظري لحظة من فضلك. أريد أن أسمع ذلك وجدّي معي على الهاتف.',
          ),
        ],
        phrases: [
          Phrase(
            'Schreibfehler im Register führten uns jahrelang in die Irre.',
            'أخطاء الكتابة في السجلّ ضلّلتنا سنين.',
          ),
          Phrase(
            'Gentests werfen mitunter mehr Fragen auf, als sie klären.',
            'تطرح فحوص الجينات أحياناً أسئلة أكثر مما تجيب.',
          ),
          Phrase(
            'Eine Halbschwester in Marseille meldete sich aus heiterem Himmel.',
            'اتّصلت أخت من الأب في مرسيليا على غير انتظار.',
          ),
          Phrase(
            'Frauennamen verschwinden aus den Akten durch Heirat.',
            'تختفي أسماء النساء من الوثائق بسبب الزواج.',
          ),
          Phrase(
            'Nicht jeder Ahn eignet sich zum Helden.',
            'ليس كل جدّ يصلح أن يكون بطلاً.',
          ),
          Phrase(
            'Alte Handschriften entziffert man mit viel Übung.',
            'تُقرأ الخطوط القديمة بكثير من التدريب.',
          ),
          Phrase(
            'Mündliche Überlieferung reicht selten weiter als vier Generationen.',
            'الرواية الشفوية نادراً ما تتجاوز أربعة أجيال.',
          ),
          Phrase(
            'In der Bibel meiner Tante standen sämtliche Geburtstage.',
            'في إنجيل عمّتي كانت كل تواريخ الميلاد مكتوبة.',
          ),
          Phrase(
            'Kirchenbücher verbrannten im Dreißigjährigen Krieg.',
            'احترقت سجلّات الكنائس في حرب الثلاثين سنة.',
          ),
          Phrase(
            'Woher man stammt, erklärt nicht, wer man ist.',
            'الأصل لا يشرح من أنت.',
          ),
        ],
        questions: [
          Phrase(
            'Wie weit können Sie Ihre Familie zurückverfolgen?',
            'إلى أي جيل تستطيع أن تتتبّع عائلتك؟',
          ),
          Phrase(
            'Was würden Sie einen Vorfahren gern fragen?',
            'ماذا تودّ أن تسأل أحد أجدادك؟',
          ),
          Phrase(
            'Welcher Gegenstand wird in Ihrer Familie vererbt?',
            'أي شيء يتوارثه أفراد عائلتك؟',
          ),
          Phrase(
            'Würden Sie einen Gentest machen lassen?',
            'هل تجري فحصاً جينياً؟',
          ),
          Phrase(
            'Muss man alle Familiengeheimnisse aufdecken?',
            'هل يجب كشف كل أسرار العائلة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-adoption-talk',
    titleGerman: 'Meine zwei Mütter',
    title: 'أمّاي الاثنتان',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Mutter Regine',
            'Du drehst seit einer Stunde diesen Umschlag in den Händen. Was steht drin?',
            'تقلّبين هذا الظرف في يديك منذ ساعة. ماذا فيه؟',
          ),
          DialogueLine(
            'Adoptivtochter Malika',
            'Eine Adresse. Das Jugendamt hat meine leibliche Mutter gefunden, und sie ist einverstanden.',
            'عنوان. وجدت دائرة رعاية الأطفال أمّي التي ولدتني، وهي موافقة.',
          ),
          DialogueLine(
            'Mutter Regine',
            'Ich habe immer gewusst, dass dieser Tag kommt. Ich dachte bloß, ich wäre dann mutiger.',
            'كنت أعلم دائماً أن هذا اليوم سيأتي. لكني ظننت أني سأكون عندها أشجع.',
          ),
          DialogueLine(
            'Adoptivtochter Malika',
            'Du verlierst mich nicht, Mama. Ich suche keine andere Mutter, ich suche einen Anfang.',
            'لن تفقديني يا أمّي. لا أبحث عن أمّ أخرى، بل أبحث عن بداية.',
          ),
          DialogueLine(
            'Mutter Regine',
            'Was willst du sie fragen?',
            'ماذا تريدين أن تسأليها؟',
          ),
          DialogueLine(
            'Adoptivtochter Malika',
            'Ob sie auch immer kalte Füße hat. Und ob sie mir einen Namen gegeben hatte, bevor ihr mir meinen gegeben habt.',
            'هل قدماها باردتان دائماً مثلي. وهل أعطتني اسماً قبل أن تعطوني اسمي.',
          ),
          DialogueLine(
            'Mutter Regine',
            'In deiner Kiste oben liegt eine gestrickte Mütze. Die hattest du an, als wir dich abholten. Sie ist von ihr.',
            'في صندوقك فوق قبّعة محبوكة. كنت تلبسينها حين أخذناك. هي من عندها.',
          ),
          DialogueLine(
            'Adoptivtochter Malika',
            'Kommst du mit? Nicht hinein, nur bis vor die Tür.',
            'هل تأتين معي؟ لا إلى الداخل، إلى الباب فقط.',
          ),
        ],
        phrases: [
          Phrase(
            'Elternschaft beginnt nicht zwingend mit der Geburt.',
            'الأبوّة والأمومة لا تبدآن بالضرورة بالولادة.',
          ),
          Phrase(
            'Mein Bruder will von seiner Herkunft nichts wissen.',
            'لا يريد أخي أن يعرف شيئاً عن أصله.',
          ),
          Phrase(
            'Seit jeher erzählten sie mir die Geschichte am Ankunftstag.',
            'كانا يحكيان لي القصّة دائماً في يوم وصولي.',
          ),
          Phrase(
            'Vermittlungsstellen prüfen die Bewerber jahrelang.',
            'تفحص مكاتب التبنّي المتقدّمين سنين.',
          ),
          Phrase(
            'Mit dem ersten Treffen platzte manche Illusion.',
            'مع اللقاء الأول تبدّدت بعض الأوهام.',
          ),
          Phrase(
            'Sie hatte dieselbe Art, den Kopf zu neigen.',
            'كانت لها الطريقة نفسها في إمالة الرأس.',
          ),
          Phrase(
            'Pflegefamilien geben Kinder manchmal schweren Herzens zurück.',
            'تعيد الأسر الحاضنة الأطفال أحياناً وقلبها مثقل.',
          ),
          Phrase(
            'Nach der Adoption aus dem Ausland fehlten sämtliche Unterlagen.',
            'بعد التبنّي من الخارج كانت كل الأوراق ناقصة.',
          ),
          Phrase(
            'Loyalitätskonflikte plagen beide Seiten.',
            'يعاني الطرفان من صراع الولاء.',
          ),
          Phrase(
            'Familie ist, wer nachts ans Telefon geht.',
            'العائلة هي من يردّ على الهاتف ليلاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was macht jemanden zu Vater oder Mutter?',
            'ما الذي يجعل من الإنسان أباً أو أمّاً؟',
          ),
          Phrase(
            'Sollte jeder seine Herkunft erfahren dürfen?',
            'هل ينبغي أن يحقّ لكل إنسان معرفة أصله؟',
          ),
          Phrase(
            'Wann würden Sie mit einem Kind über eine Adoption sprechen?',
            'متى تتحدّث مع الطفل عن التبنّي؟',
          ),
          Phrase(
            'Welche Ähnlichkeiten haben Sie mit Ihren Eltern?',
            'بماذا تشبه والديك؟',
          ),
          Phrase(
            'Wer gehört für Sie zur Familie, ohne verwandt zu sein?',
            'من تعدّه من العائلة وهو ليس قريبك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-senior-cohousing',
    titleGerman: 'Alt werden mit Freunden',
    title: 'أن نكبر مع الأصدقاء',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Freundin Gundula',
            'Acht Zimmer, ein Garten und kein Treppenhaus. Wir vier unter einem Dach, stell dir das vor!',
            'ثماني غرف وحديقة وبلا درج. نحن الأربعة تحت سقف واحد، تخيّل!',
          ),
          DialogueLine(
            'Mokhtar',
            'Ich stelle es mir gerade vor. Lothar lässt seit neunzehnhundertvierundachtzig die Zahnpasta offen.',
            'أتخيّل ذلك الآن. لوتار يترك معجون الأسنان مفتوحاً منذ سنة ألف وتسعمئة وأربع وثمانين.',
          ),
          DialogueLine(
            'Freundin Gundula',
            'Jeder bekäme sein eigenes Bad. Willst du lieber allein in deiner Dreizimmerwohnung sitzen?',
            'يكون لكل واحد حمّامه. هل تفضّل أن تجلس وحدك في شقّتك؟',
          ),
          DialogueLine(
            'Mokhtar',
            'Nein. Aber was geschieht, wenn einer von uns pflegebedürftig wird? Freundschaft ersetzt keine Pflegerin.',
            'لا. لكن ماذا يحدث إذا احتاج أحدنا إلى الرعاية؟ الصداقة لا تعوّض الممرّضة.',
          ),
          DialogueLine(
            'Freundin Gundula',
            'Dann stellen wir gemeinsam jemanden ein. Durch vier geteilt ist das bezahlbar.',
            'عندها نوظّف معاً شخصاً. وإذا قسمنا المبلغ على أربعة صار مقبولاً.',
          ),
          DialogueLine(
            'Mokhtar',
            'Und wenn sich zwei zerstreiten? Verkauft man dann das Haus?',
            'وإذا تخاصم اثنان؟ هل يُباع البيت؟',
          ),
          DialogueLine(
            'Freundin Gundula',
            'Darüber habe ich nicht nachgedacht. Du klingst, als hättest du längst eine Liste.',
            'لم أفكّر في ذلك. تبدو كأن عندك قائمة منذ زمن.',
          ),
          DialogueLine(
            'Mokhtar',
            'Zwei Seiten. Ich schreibe solche Listen ausschließlich für Dinge, die ich wirklich möchte.',
            'من صفحتين. وأنا لا أكتب مثل هذه القوائم إلا لأشياء أريدها حقاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Probejahr schützt vor bösen Überraschungen.',
            'سنة تجريبية تحمي من المفاجآت السيّئة.',
          ),
          Phrase(
            'Den Notar bezahlt man besser vor dem ersten Streit.',
            'الأفضل أن ندفع لكاتب العدل قبل أول خلاف.',
          ),
          Phrase(
            'Im Heim wollte ihre Mutter nie leben.',
            'لم ترد أمّها قطّ أن تعيش في دار المسنّين.',
          ),
          Phrase(
            'Studierende wohnen günstig und helfen dafür im Haushalt.',
            'يسكن الطلّاب بثمن قليل ويساعدون مقابل ذلك في البيت.',
          ),
          Phrase(
            'Gemeinsames Kochen verpflichtet, tut aber gut.',
            'الطبخ المشترك التزام لكنه مفيد.',
          ),
          Phrase(
            'Rückzugsorte sind wichtiger als ein großer Salon.',
            'أماكن العزلة أهمّ من صالون كبير.',
          ),
          Phrase(
            'Unsere Kinder waren erleichtert und ein wenig beleidigt.',
            'ارتاح أولادنا وانزعجوا قليلاً في الوقت نفسه.',
          ),
          Phrase(
            'Der Jüngste von uns ist inzwischen neunundsechzig.',
            'أصغرنا الآن في التاسعة والستين.',
          ),
          Phrase(
            'Einmal pro Monat tagt der Hausrat bei Kuchen.',
            'يجتمع مجلس البيت مرّة في الشهر مع الكعك.',
          ),
          Phrase(
            'Wer geht, hinterlässt eine Lücke am Frühstückstisch.',
            'من يرحل يترك فراغاً على مائدة الفطور.',
          ),
        ],
        questions: [
          Phrase(
            'Mit wem möchten Sie im Alter zusammenwohnen?',
            'مع من تودّ أن تسكن في شيخوختك؟',
          ),
          Phrase(
            'Welche Regeln braucht eine Wohngemeinschaft?',
            'أي قواعد يحتاجها السكن المشترك؟',
          ),
          Phrase(
            'Wer pflegt in Ihrer Heimat die Älteren?',
            'من يعتني بكبار السنّ في بلدك؟',
          ),
          Phrase(
            'Was würde Sie an Mitbewohnern stören?',
            'ماذا يزعجك في من يسكن معك؟',
          ),
          Phrase(
            'Halten Freundschaften das Zusammenleben aus?',
            'هل تتحمّل الصداقة العيش المشترك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-bad-news',
    titleGerman: 'Eine Kündigung überbringen',
    title: 'إبلاغ شخص بإنهاء عمله',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Geschäftsführerin Edeltraud',
            'Morgen um neun sprechen Sie mit Herrn Wuttke. Soll die Personalabteilung einen Text vorbereiten?',
            'غداً في التاسعة تتحدّث مع السيد فوتكه. هل يحضّر قسم الموظّفين نصّاً؟',
          ),
          DialogueLine(
            'Abteilungsleiter Mounir',
            'Bitte nicht. Der Mann ist seit sechsundzwanzig Jahren hier, da lese ich nichts vom Blatt ab.',
            'لا من فضلك. الرجل هنا منذ ستّ وعشرين سنة، فلن أقرأ له من ورقة.',
          ),
          DialogueLine(
            'Geschäftsführerin Edeltraud',
            'Wie wollen Sie beginnen?',
            'كيف تريد أن تبدأ؟',
          ),
          DialogueLine(
            'Abteilungsleiter Mounir',
            'Mit der Nachricht selbst, im zweiten Satz. Zehn Minuten Wetter wären eine Demütigung.',
            'بالخبر نفسه في الجملة الثانية. عشر دقائق من الحديث عن الطقس تكون إهانة.',
          ),
          DialogueLine(
            'Geschäftsführerin Edeltraud',
            'Und wenn er fragt, warum gerade er?',
            'وإذا سأل لماذا هو بالذات؟',
          ),
          DialogueLine(
            'Abteilungsleiter Mounir',
            'Dann sage ich, dass die Halle schließt und nicht, dass er schlecht gearbeitet hat. Das stimmt, und er muss es hören.',
            'عندها أقول إن المصنع يُغلق لا إن عمله سيّئ. هذا صحيح ويجب أن يسمعه.',
          ),
          DialogueLine(
            'Geschäftsführerin Edeltraud',
            'Ich könnte ihm vier zusätzliche Monate zahlen. Und den Anruf bei der Konkurrenz übernehme ich persönlich.',
            'أستطيع أن أدفع له أربعة أشهر إضافية. وأتولّى بنفسي الاتّصال بالشركة المنافسة.',
          ),
          DialogueLine(
            'Abteilungsleiter Mounir',
            'Dann nehme ich morgen zwei Stunden statt zwanzig Minuten. Und danach lassen Sie mich bitte eine Weile allein.',
            'إذن آخذ غداً ساعتين بدل عشرين دقيقة. وبعدها اتركيني وحدي قليلاً من فضلك.',
          ),
        ],
        phrases: [
          Phrase(
            'Schlechte Nachrichten überbringt man nie per Mail.',
            'لا تُنقل الأخبار السيّئة أبداً برسالة إلكترونية.',
          ),
          Phrase(
            'Freitagnachmittags zu kündigen gilt als feige.',
            'يُعدّ إنهاء العمل يوم الجمعة بعد الظهر جُبناً.',
          ),
          Phrase(
            'Taschentücher und Wasser stehen bereit.',
            'المناديل والماء جاهزة.',
          ),
          Phrase(
            'Der Betriebsrat ist bereits angehört worden.',
            'سُمع رأي مجلس العمّال من قبل.',
          ),
          Phrase(
            'Leere Floskeln verschlimmern die Lage.',
            'العبارات الفارغة تزيد الأمر سوءاً.',
          ),
          Phrase(
            'Wut ist eine völlig verständliche Reaktion.',
            'الغضب ردّ فعل مفهوم تماماً.',
          ),
          Phrase(
            'Er gab wortlos seinen Schlüssel ab.',
            'سلّم مفتاحه بلا كلمة.',
          ),
          Phrase(
            'Auch die Verbliebenen brauchen anschließend ein Gespräch.',
            'يحتاج الباقون أيضاً إلى حديث بعدها.',
          ),
          Phrase(
            'Eine Abfindung mildert den Sturz, mehr nicht.',
            'التعويض يخفّف السقوط لا أكثر.',
          ),
          Phrase(
            'Zwei Jahre später bedankte er sich für die Offenheit.',
            'بعد سنتين شكره على صراحته.',
          ),
        ],
        questions: [
          Phrase(
            'Wie möchten Sie selbst schlechte Nachrichten erfahren?',
            'كيف تحبّ أن تتلقّى أنت الأخبار السيّئة؟',
          ),
          Phrase(
            'Welches schwierige Gespräch haben Sie lange aufgeschoben?',
            'أي حديث صعب أجّلته طويلاً؟',
          ),
          Phrase(
            'Was schulden Firmen langjährigen Beschäftigten?',
            'ماذا على الشركات تجاه العاملين منذ سنين طويلة؟',
          ),
          Phrase(
            'Hilft Vorbereitung, oder wirkt sie kalt?',
            'هل ينفع الاستعداد أم يبدو بارداً؟',
          ),
          Phrase(
            'Wie erholen Sie sich nach einem belastenden Gespräch?',
            'كيف ترتاح بعد حديث ثقيل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-board-resignation',
    titleGerman: 'Aus dem Vorstand zurücktreten',
    title: 'الاستقالة من مجلس الجمعية',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Vereinsvorsitzender Balduin',
            'Das kannst du uns nicht antun. Ohne dich bricht hier alles zusammen.',
            'لا يمكنك أن تفعلي ذلك بنا. بدونك ينهار كل شيء هنا.',
          ),
          DialogueLine(
            'Souad',
            'Eben dieser Satz ist der Grund. Ein Verein, der an einer Person hängt, ist kein Verein.',
            'هذه الجملة بالذات هي السبب. جمعية تعتمد على شخص واحد ليست جمعية.',
          ),
          DialogueLine(
            'Vereinsvorsitzender Balduin',
            'Neun Jahre, und dann von heute auf morgen?',
            'تسع سنوات ثم بين يوم وليلة؟',
          ),
          DialogueLine(
            'Souad',
            'Nicht von heute auf morgen. Bei drei Versammlungen habe ich gefragt, wer die Kasse übernimmt. Alle studierten ihre Schuhe.',
            'ليس بين يوم وليلة. سألت في ثلاثة اجتماعات من يتولّى الصندوق. فنظر الجميع إلى أحذيتهم.',
          ),
          DialogueLine(
            'Vereinsvorsitzender Balduin',
            'Ich gebe zu, wir haben uns daran gewöhnt, dass du es schon richtest.',
            'أعترف بأننا اعتدنا أن تتولّي أنت كل شيء.',
          ),
          DialogueLine(
            'Souad',
            'Meine Tochter hat neulich gefragt, ob ich eigentlich hier wohne. Da wusste ich, dass es Zeit ist.',
            'سألتني ابنتي مؤخّراً هل أسكن هنا في الجمعية. عندها عرفت أن الوقت حان.',
          ),
          DialogueLine(
            'Vereinsvorsitzender Balduin',
            'Gibst du uns wenigstens bis zum Sommer?',
            'هل تعطينا على الأقل حتى الصيف؟',
          ),
          DialogueLine(
            'Souad',
            'Bis Ende April, und nur, wenn ab nächster Woche jemand neben mir sitzt und lernt.',
            'حتى نهاية أبريل، وبشرط أن يجلس أحد بجانبي من الأسبوع القادم ويتعلّم.',
          ),
        ],
        phrases: [
          Phrase(
            'Ehrenämter enden selten mit einem klaren Schnitt.',
            'نادراً ما ينتهي العمل التطوّعي بشكل واضح.',
          ),
          Phrase(
            'Unersetzlich zu sein schmeichelt und frisst einen auf.',
            'أن تكون بلا بديل يُرضي الغرور ويستهلكك.',
          ),
          Phrase(
            'Die Kasse stimmt bis auf den letzten Cent.',
            'الصندوق مضبوط حتى آخر سنت.',
          ),
          Phrase('Man wählte ihn in Abwesenheit.', 'انتخبوه وهو غائب.'),
          Phrase(
            'Jüngere engagieren sich lieber für ein Projekt als für ein Amt.',
            'يفضّل الشباب أن يلتزموا بمشروع لا بمنصب.',
          ),
          Phrase(
            'Ihre Abschiedsrede dauerte zwei Sätze.',
            'كانت كلمة وداعها جملتين.',
          ),
          Phrase(
            'Schuldgefühle sind ein schlechter Klebstoff.',
            'الشعور بالذنب لاصق سيّئ.',
          ),
          Phrase(
            'Das Übergabeprotokoll umfasst jedes Passwort.',
            'يشمل محضر التسليم كل كلمات السرّ.',
          ),
          Phrase(
            'Am ersten freien Dienstag wusste ich nichts mit mir anzufangen.',
            'في أول ثلاثاء فارغ لم أعرف ماذا أفعل.',
          ),
          Phrase(
            'Der Posten blieb keine vier Wochen vakant.',
            'لم يبقَ المنصب خالياً أربعة أسابيع.',
          ),
        ],
        questions: [
          Phrase(
            'Fällt es Ihnen schwer, Verantwortung abzugeben?',
            'هل يصعب عليك أن تسلّم المسؤولية لغيرك؟',
          ),
          Phrase(
            'Wofür engagieren Sie sich ohne Bezahlung?',
            'في ماذا تعمل متطوّعاً؟',
          ),
          Phrase(
            'Wann ist der richtige Moment, ein Amt niederzulegen?',
            'متى يكون الوقت المناسب لترك منصب؟',
          ),
          Phrase('Wie gewinnt man Nachfolger?', 'كيف نجد من يخلفنا؟'),
          Phrase(
            'Was hat Sie schon einmal überfordert?',
            'ماذا كان يوماً فوق طاقتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-night-mayor',
    titleGerman: 'Die Stadt nach Mitternacht',
    title: 'المدينة بعد منتصف الليل',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Anwohner Winfried',
            'Um drei Uhr früh singt vor meinem Fenster jemand die Nationalhymne. Rückwärts, wie mir scheint.',
            'في الثالثة صباحاً يغنّي شخص أمام نافذتي النشيد الوطني. بالمقلوب على ما يبدو لي.',
          ),
          DialogueLine(
            'Nachtbürgermeisterin Selma',
            'Ich stand am Samstag selbst bis vier an Ihrer Ecke, mit einem Messgerät. Sie übertreiben nicht.',
            'وقفت أنا يوم السبت عند زاويتكم حتى الرابعة مع جهاز قياس. أنت لا تبالغ.',
          ),
          DialogueLine(
            'Anwohner Winfried',
            'Dann schließen Sie die Clubs, und die Sache ist erledigt.',
            'إذن أغلقي النوادي وتنتهي القصّة.',
          ),
          DialogueLine(
            'Nachtbürgermeisterin Selma',
            'In denen arbeiten vierhundert Leute. Und der Lärm entsteht nicht drinnen, sondern davor, beim Warten aufs Taxi.',
            'يعمل فيها أربعمئة شخص. والضجيج لا يأتي من الداخل بل من أمام الباب عند انتظار سيارة الأجرة.',
          ),
          DialogueLine(
            'Anwohner Winfried',
            'Das ist mir gleichgültig, solange ich wach liege. Ich fahre um sechs einen Bus voller Kinder.',
            'لا يهمّني ذلك ما دمت لا أنام. أقود في السادسة حافلة مليئة بالأطفال.',
          ),
          DialogueLine(
            'Nachtbürgermeisterin Selma',
            'Das wusste ich nicht. Mein Vorschlag: Der Taxistand zieht zum Parkhaus um, und die Clubs bezahlen Ihnen Schallschutzfenster.',
            'لم أكن أعلم ذلك. اقتراحي: ينتقل موقف سيارات الأجرة إلى مرآب السيارات، وتدفع النوادي ثمن نوافذ عازلة لك.',
          ),
          DialogueLine(
            'Anwohner Winfried',
            'Und wer garantiert mir das? Versprochen wurde mir schon einiges.',
            'ومن يضمن لي ذلك؟ وعدوني من قبل بأشياء كثيرة.',
          ),
          DialogueLine(
            'Nachtbürgermeisterin Selma',
            'Meine Telefonnummer, und zwar die private. Sie dürfen auch um drei Uhr früh anrufen.',
            'رقم هاتفي الخاص. ويمكنك أن تتّصل حتى في الثالثة صباحاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Krankenschwestern und Bäcker bewohnen dieselbe Nacht.',
            'الممرّضات والخبّازون يعيشون الليلة نفسها.',
          ),
          Phrase(
            'Amsterdam erfand das Amt vor über zwanzig Jahren.',
            'ابتكرت أمستردام هذا المنصب قبل أكثر من عشرين سنة.',
          ),
          Phrase(
            'Dunkle Haltestellen meide ich nach Möglichkeit.',
            'أتجنّب المحطّات المظلمة ما أمكن.',
          ),
          Phrase(
            'Clubkultur ist ein Wirtschaftsfaktor geworden.',
            'صارت ثقافة النوادي عاملاً اقتصادياً.',
          ),
          Phrase(
            'Nachtbusse fahren neuerdings alle zwanzig Minuten.',
            'صارت حافلات الليل تسير كل عشرين دقيقة.',
          ),
          Phrase(
            'Leuchtreklamen lassen keinen Stern mehr sehen.',
            'الإعلانات المضيئة لم تعد تترك نجمة تُرى.',
          ),
          Phrase(
            'Um halb fünf gehört die Stadt den Straßenkehrern.',
            'في الرابعة والنصف تكون المدينة لعمّال النظافة.',
          ),
          Phrase(
            'Zugezogene beschweren sich über das, was sie angelockt hat.',
            'يشتكي السكّان الجدد مما جذبهم إلى هنا.',
          ),
          Phrase(
            'Geschulte Helfer sprechen Feiernde freundlich an.',
            'يكلّم مساعدون مدرّبون المحتفلين بلطف.',
          ),
          Phrase(
            'Schlafmangel macht aus netten Menschen Furien.',
            'قلّة النوم تجعل من اللطفاء وحوشاً.',
          ),
        ],
        questions: [
          Phrase(
            'Sind Sie ein Nachtmensch oder ein Frühaufsteher?',
            'هل أنت من محبّي الليل أم من يستيقظون باكراً؟',
          ),
          Phrase(
            'Welche Geräusche rauben Ihnen den Schlaf?',
            'أي أصوات تحرمك من النوم؟',
          ),
          Phrase(
            'Wie sicher fühlen Sie sich nachts unterwegs?',
            'إلى أي حدّ تشعر بالأمان ليلاً في الشارع؟',
          ),
          Phrase(
            'Muss eine Stadt rund um die Uhr leben?',
            'هل يجب أن تعيش المدينة على مدار الساعة؟',
          ),
          Phrase(
            'Wer arbeitet in Ihrer Umgebung nachts?',
            'من يعمل ليلاً من حولك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-gift-diplomacy',
    titleGerman: 'Das falsche Geschenk',
    title: 'الهدية الخاطئة',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Protokollchefin Annegret',
            'Für den Botschafter hatten wir an eine Wanduhr gedacht. Handgefertigt, aus dem Schwarzwald.',
            'فكّرنا للسفير في ساعة حائط. مصنوعة باليد من الغابة السوداء.',
          ),
          DialogueLine(
            'Delegationsleiter Taoufik',
            'Um Gottes willen, bitte nicht. In seiner Heimat klingt das Wort für „Uhr schenken“ wie „jemanden zu Grabe tragen“.',
            'لا، أرجوكم. في بلده تشبه عبارة «إهداء ساعة» عبارة «مرافقة شخص إلى قبره».',
          ),
          DialogueLine(
            'Protokollchefin Annegret',
            'Gut, dass Sie hier sind. Und Blumen?',
            'من الجيد أنك هنا. والزهور؟',
          ),
          DialogueLine(
            'Delegationsleiter Taoufik',
            'Gern, sofern es weder weiße noch vier Stück sind.',
            'نعم، بشرط ألا تكون بيضاء ولا عددها أربع.',
          ),
          DialogueLine(
            'Protokollchefin Annegret',
            'Allmählich begreife ich, warum mein Vorgänger immer Kugelschreiber überreichte.',
            'بدأت أفهم لماذا كان من سبقني يهدي أقلاماً دائماً.',
          ),
          DialogueLine(
            'Delegationsleiter Taoufik',
            'Der Botschafter hat in Leipzig Musik studiert. Eine Bach-Partitur im Nachdruck würde ihn sprachlos machen.',
            'درس السفير الموسيقى في لايبزيغ. نسخة من نوتة لباخ تتركه بلا كلام.',
          ),
          DialogueLine(
            'Protokollchefin Annegret',
            'Woher wissen Sie das bloß? In meiner Akte steht davon nichts.',
            'من أين تعرف ذلك؟ لا شيء عن هذا في ملفّي.',
          ),
          DialogueLine(
            'Delegationsleiter Taoufik',
            'Ich habe ihn gefragt, wo er so gut Deutsch gelernt hat. Er erzählte zwanzig Minuten.',
            'سألته أين تعلّم الألمانية بهذه الجودة. فحكى لي عشرين دقيقة.',
          ),
        ],
        phrases: [
          Phrase(
            'Ein Geschenk verrät, wie gut man zugehört hat.',
            'الهدية تكشف كم أحسنّا الاستماع.',
          ),
          Phrase(
            'Zu Kostbares bringt den Empfänger in Verlegenheit.',
            'الهدية الثمينة جداً تحرج من يتسلّمها.',
          ),
          Phrase(
            'In manchen Ländern öffnet man Päckchen erst allein.',
            'في بعض البلدان لا تُفتح الهدايا إلا على انفراد.',
          ),
          Phrase(
            'Ab fünfundzwanzig Euro muss ich es melden.',
            'من خمسة وعشرين يورو عليّ أن أبلّغ عنها.',
          ),
          Phrase(
            'Mit beiden Händen überreicht, wirkt es respektvoller.',
            'يبدو أكثر احتراماً إذا قُدّم باليدين.',
          ),
          Phrase(
            'Die verschmähte Vase steht seither im Keller.',
            'المزهرية المرفوضة في القبو منذ ذلك الحين.',
          ),
          Phrase(
            'Gutscheine empfinde ich als kapituliert.',
            'أرى بطاقات الشراء استسلاماً.',
          ),
          Phrase(
            'Gegenseitiges Beschenken kann in Wettrüsten ausarten.',
            'قد يتحوّل تبادل الهدايا إلى سباق.',
          ),
          Phrase(
            'Selbst eingekochte Marmelade kam am besten an.',
            'أكثر ما أعجبهم هو المربّى المنزلي.',
          ),
          Phrase(
            'Der König lachte herzlich über den Kuckuck.',
            'ضحك الملك من قلبه على طائر الوقواق.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Geschenk hat Sie am meisten berührt?',
            'أي هدية أثّرت فيك أكثر؟',
          ),
          Phrase(
            'Was schenkt man in Ihrer Kultur besser nicht?',
            'ماذا لا يُستحسن إهداؤه في ثقافتك؟',
          ),
          Phrase(
            'Wie reagieren Sie auf ein Geschenk, das Ihnen nicht gefällt?',
            'كيف تتصرّف أمام هدية لا تعجبك؟',
          ),
          Phrase(
            'Wann wird ein Geschenk zur Bestechung?',
            'متى تصبح الهدية رشوة؟',
          ),
          Phrase(
            'Welches Missverständnis zwischen Kulturen haben Sie erlebt?',
            'أي سوء فهم بين الثقافات عشته؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-sense-of-time',
    titleGerman: 'Fünf Minuten zu früh',
    title: 'قبل الموعد بخمس دقائق',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Architekt Reinhart',
            'Vierzehn Uhr war vereinbart. Jetzt ist es vierzehn Uhr zwölf.',
            'اتّفقنا على الثانية. والساعة الآن الثانية واثنتا عشرة دقيقة.',
          ),
          DialogueLine(
            'Projektleiterin Hiba',
            'Der Bauherr wollte unten noch etwas loswerden. Hätte ich ihn stehen lassen sollen?',
            'أراد صاحب المشروع أن يقول لي شيئاً في الأسفل. هل كان عليّ أن أتركه واقفاً؟',
          ),
          DialogueLine(
            'Architekt Reinhart',
            'Sie hätten mir schreiben können. Ich habe hier zwölf Minuten lang die Decke betrachtet.',
            'كان يمكنك أن تكتبي لي. لقد تأمّلت السقف اثنتي عشرة دقيقة.',
          ),
          DialogueLine(
            'Projektleiterin Hiba',
            'Das stimmt, entschuldigen Sie. Mein Großvater hätte gesagt: Du hattest zwölf Minuten geschenkt bekommen.',
            'صحيح، أعتذر. كان جدّي سيقول: أُهديت إليك اثنتا عشرة دقيقة.',
          ),
          DialogueLine(
            'Architekt Reinhart',
            'Und meiner: Pünktlichkeit ist die Höflichkeit der Könige.',
            'وجدّي: الدقّة في المواعيد أدب الملوك.',
          ),
          DialogueLine(
            'Projektleiterin Hiba',
            'Ihrer hatte offenbar nie mit Königen zu tun, die lassen andere gern warten. Was wollte der Bauherr, möchten Sie das wissen?',
            'يبدو أن جدّك لم يتعامل قطّ مع ملوك، فهم يحبّون أن ينتظرهم الناس. هل تريد أن تعرف ماذا أراد صاحب المشروع؟',
          ),
          DialogueLine('Architekt Reinhart', 'Ich höre.', 'أنا أستمع.'),
          DialogueLine(
            'Projektleiterin Hiba',
            'Er gibt uns drei Monate mehr. Zwölf Minuten gegen drei Monate, ist das ein fairer Tausch?',
            'يعطينا ثلاثة أشهر إضافية. اثنتا عشرة دقيقة مقابل ثلاثة أشهر، أليس هذا تبادلاً عادلاً؟',
          ),
        ],
        phrases: [
          Phrase(
            'Zu früh zu kommen kann ebenso stören.',
            'الوصول المبكّر قد يزعج أيضاً.',
          ),
          Phrase(
            'Die Bahn hat das Klischee gründlich widerlegt.',
            'القطارات كذّبت هذه الفكرة الشائعة تماماً.',
          ),
          Phrase(
            'Auf dem Dorf richtet man sich nach dem Licht.',
            'في القرية يتبع الناس ضوء النهار.',
          ),
          Phrase(
            'Mein Kalender ist in Viertelstunden zerhackt.',
            'تقويمي مقطّع إلى أرباع الساعة.',
          ),
          Phrase(
            'Akademisches Viertel heißt: Es beginnt eine Viertelstunde später.',
            'في الجامعة تعني «ربع الساعة الأكاديمي» أن الدرس يبدأ متأخّراً ربع ساعة.',
          ),
          Phrase(
            'Man kann Zeit weder sparen noch verlieren, bloß verbringen.',
            'لا نستطيع أن نوفّر الوقت ولا أن نفقده، بل أن نقضيه فقط.',
          ),
          Phrase(
            'Als Kind dauerte ein Sommer ewig.',
            'كان الصيف في الطفولة لا ينتهي.',
          ),
          Phrase(
            'Seit dem Herzinfarkt trägt er keine Armbanduhr mehr.',
            'منذ الجلطة القلبية لم يعد يلبس ساعة.',
          ),
          Phrase(
            'Warteschlangen offenbaren den Charakter.',
            'طوابير الانتظار تكشف الأخلاق.',
          ),
          Phrase(
            'Verabredungen gelten bei uns als grobe Richtung.',
            'المواعيد عندنا اتجاه تقريبي.',
          ),
        ],
        questions: [
          Phrase(
            'Wie pünktlich sind Sie wirklich?',
            'إلى أي حدّ أنت دقيق في مواعيدك فعلاً؟',
          ),
          Phrase(
            'Welches Verhältnis zur Zeit herrscht in Ihrer Heimat?',
            'ما علاقة الناس بالوقت في بلدك؟',
          ),
          Phrase(
            'Wann vergeht die Zeit für Sie wie im Flug?',
            'متى يمرّ الوقت عندك بسرعة كبيرة؟',
          ),
          Phrase('Ist Unpünktlichkeit respektlos?', 'هل التأخّر قلّة احترام؟'),
          Phrase(
            'Wofür hätten Sie gern mehr Zeit?',
            'من أجل ماذا تتمنّى وقتاً أكثر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-insurance-dispute',
    titleGerman: 'Die Versicherung weigert sich',
    title: 'شركة التأمين ترفض الدفع',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Sachbearbeiter Volkmar',
            'Laut Paragraf vierzehn sind Schäden durch Rückstau nicht gedeckt. Ich bedaure.',
            'حسب البند الرابع عشر لا يغطّي العقد أضرار رجوع الماء. يؤسفني ذلك.',
          ),
          DialogueLine(
            'Familie Dridi',
            'Einen Rückstau hat Ihr Gutachter gar nicht festgestellt. Er schreibt wörtlich „geborstenes Zuleitungsrohr“.',
            'لم يذكر خبيركم رجوع الماء أصلاً. كتب حرفياً «انفجار أنبوب التغذية».',
          ),
          DialogueLine(
            'Sachbearbeiter Volkmar',
            'Moment, ich habe die Zusammenfassung vor mir, nicht das Gutachten.',
            'لحظة، أمامي الملخّص لا التقرير.',
          ),
          DialogueLine(
            'Familie Dridi',
            'Seite drei, zweiter Absatz. Ich lese es Ihnen gern vor, ich habe Zeit und leider kein Badezimmer.',
            'الصفحة الثالثة، الفقرة الثانية. أقرؤها لك بكل سرور، فعندي وقت وللأسف ليس عندي حمّام.',
          ),
          DialogueLine(
            'Sachbearbeiter Volkmar',
            'Tatsächlich. Dann liegt offenbar ein Übertragungsfehler vor. Darüber muss allerdings die Zentrale entscheiden.',
            'فعلاً. يبدو إذن أن هناك خطأ في النقل. لكن القرار في ذلك للإدارة العامة.',
          ),
          DialogueLine(
            'Familie Dridi',
            'Bis wann? Ich notiere mir Ihre Antwort mit Datum und Ihrem Namen, nehmen Sie es mir nicht übel.',
            'إلى متى؟ أسجّل جوابك مع التاريخ واسمك، فلا تؤاخذني.',
          ),
          DialogueLine(
            'Sachbearbeiter Volkmar',
            'Bis kommenden Mittwoch. Und unter uns: Schicken Sie den Widerspruch zusätzlich per Einschreiben.',
            'إلى الأربعاء القادم. وبيننا: أرسلوا الاعتراض أيضاً برسالة مسجّلة.',
          ),
          DialogueLine(
            'Familie Dridi',
            'Ist gestern hinausgegangen. Trotzdem danke, das war der erste ehrliche Satz seit fünf Wochen.',
            'أُرسل أمس. ومع ذلك شكراً، كانت هذه أول جملة صادقة منذ خمسة أسابيع.',
          ),
        ],
        phrases: [
          Phrase(
            'Kleingedrucktes liest man erst, wenn das Wasser steigt.',
            'لا نقرأ الحروف الصغيرة إلا حين يرتفع الماء.',
          ),
          Phrase(
            'Beharrlichkeit wirkt besser als Lautstärke.',
            'الإصرار أنفع من رفع الصوت.',
          ),
          Phrase(
            'Alle Belege habe ich dreifach kopiert.',
            'نسخت كل الوثائق ثلاث مرّات.',
          ),
          Phrase(
            'Der Ombudsmann prüft Beschwerden kostenlos.',
            'يفحص الوسيط الشكاوى مجاناً.',
          ),
          Phrase(
            'Man vertröstete uns von Woche zu Woche.',
            'كانوا يؤجّلوننا من أسبوع إلى أسبوع.',
          ),
          Phrase(
            'Falsche Angaben gefährden den gesamten Anspruch.',
            'المعلومات الخاطئة تهدّد الحقّ كلّه.',
          ),
          Phrase(
            'Im Parkett hat sich inzwischen Schimmel gebildet.',
            'تكوّن العفن في الأرضية الخشبية.',
          ),
          Phrase(
            'Nach dem Brief der Anwältin ging alles erstaunlich schnell.',
            'بعد رسالة المحامية سار كل شيء بسرعة مدهشة.',
          ),
          Phrase(
            'Eine Teilzahlung bedeutet kein Schuldeingeständnis.',
            'الدفع الجزئي لا يعني الاعتراف بالمسؤولية.',
          ),
          Phrase(
            'Freundlich zu bleiben war das Schwerste daran.',
            'كان أصعب شيء أن أبقى لطيفاً.',
          ),
        ],
        questions: [
          Phrase(
            'Haben Sie schon einmal schriftlich Widerspruch eingelegt?',
            'هل قدّمت يوماً اعتراضاً مكتوباً؟',
          ),
          Phrase(
            'Welche Versicherungen halten Sie für überflüssig?',
            'أي تأمينات تراها بلا فائدة؟',
          ),
          Phrase(
            'Wie bleiben Sie in einem Streitgespräch sachlich?',
            'كيف تبقى موضوعياً في الجدال؟',
          ),
          Phrase(
            'Ermutigen lange Verfahren zum Aufgeben?',
            'هل تدفع الإجراءات الطويلة إلى الاستسلام؟',
          ),
          Phrase(
            'Was würden Sie nach einem Wasserschaden zuerst retten?',
            'ماذا تنقذ أوّلاً عند تسرّب الماء؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-c1-city-stranger',
    titleGerman: 'Das Gespräch im Nachtzug',
    title: 'حديث في قطار الليل',
    units: [
      ConversationUnit(
        levelCode: 'C1',
        dialogue: [
          DialogueLine(
            'Mitreisende Elfriede',
            'Stört es Sie, wenn ich das Licht noch einen Moment brennen lasse?',
            'هل يزعجك أن أترك الضوء قليلاً؟',
          ),
          DialogueLine(
            'Habib',
            'Überhaupt nicht, ich schlafe in Zügen ohnehin nie. Fahren Sie bis Wien?',
            'أبداً، أنا لا أنام في القطارات أصلاً. هل تسافرين إلى فيينا؟',
          ),
          DialogueLine(
            'Mitreisende Elfriede',
            'Ja, zu meiner Schwester. Wir haben uns elf Jahre nicht gesehen, und ich übe gerade den ersten Satz.',
            'نعم، إلى أختي. لم نرَ بعضنا منذ إحدى عشرة سنة، وأنا أتدرّب على الجملة الأولى.',
          ),
          DialogueLine(
            'Habib',
            'Und, wie lautet er bisher?',
            'وكيف هي حتى الآن؟',
          ),
          DialogueLine(
            'Mitreisende Elfriede',
            '„Du bist alt geworden.“ Den habe ich gestrichen.',
            '«لقد كبرت». هذه حذفتها.',
          ),
          DialogueLine(
            'Habib',
            'Vernünftig. Ich fahre zu einem Vorstellungsgespräch und übe seit Hannover, meine Lücke im Lebenslauf zu erklären.',
            'تصرّف حكيم. أنا مسافر إلى مقابلة عمل، ومنذ هانوفر أتدرّب على شرح الفراغ في سيرتي.',
          ),
          DialogueLine(
            'Mitreisende Elfriede',
            'Erklären Sie sie mir. Mich kostet es nichts, und Sie sehen mich nie wieder.',
            'اشرحه لي. لن يكلّفني ذلك شيئاً، ولن تراني بعدها أبداً.',
          ),
          DialogueLine(
            'Habib',
            'Ich habe meinen Vater gepflegt, bis zum Schluss. So habe ich es noch keinem gesagt.',
            'اعتنيت بأبي حتى النهاية. لم أقل ذلك لأحد هكذا من قبل.',
          ),
        ],
        phrases: [
          Phrase(
            'Fremden vertraut man sich leichter an als Freunden.',
            'نفتح قلوبنا للغرباء أسهل من الأصدقاء.',
          ),
          Phrase(
            'Hinter Linz verstummte das ganze Abteil.',
            'بعد لينتس سكتت المقصورة كلّها.',
          ),
          Phrase(
            'Der Schaffner weckte uns mit lauwarmem Kaffee.',
            'أيقظنا عامل القطار بقهوة فاترة.',
          ),
          Phrase(
            'Unterwegs zu sein löst einem die Zunge.',
            'السفر يفكّ عقدة اللسان.',
          ),
          Phrase(
            'Sie stieg aus, ohne ihren Namen zu nennen.',
            'نزلت من دون أن تقول اسمها.',
          ),
          Phrase(
            'Kopfhörer sind das Schild „Bitte nicht ansprechen“.',
            'السمّاعات لافتة تقول «لا تكلّمني من فضلك».',
          ),
          Phrase(
            'Aus der Zufallsbekanntschaft wurde eine Brieffreundschaft.',
            'صار التعارف بالصدفة صداقة بالرسائل.',
          ),
          Phrase(
            'Draußen zogen erleuchtete Bahnhöfe vorbei.',
            'كانت محطّات مضيئة تمرّ في الخارج.',
          ),
          Phrase(
            'Ich rate ungern, aber zuhören kann ich.',
            'لا أحبّ أن أنصح، لكني أعرف كيف أستمع.',
          ),
          Phrase(
            'Manche Begegnung dauert sechs Stunden und bleibt ein Leben lang.',
            'بعض اللقاءات تدوم ستّ ساعات وتبقى مدى الحياة.',
          ),
        ],
        questions: [
          Phrase(
            'Sprechen Sie auf Reisen mit Unbekannten?',
            'هل تتحدّث مع الغرباء في السفر؟',
          ),
          Phrase(
            'Welche zufällige Begegnung haben Sie nie vergessen?',
            'أي لقاء بالصدفة لم تنسه قطّ؟',
          ),
          Phrase(
            'Warum erzählen wir Fremden manchmal mehr?',
            'لماذا نحكي للغرباء أحياناً أكثر؟',
          ),
          Phrase(
            'Wie erklären Sie Brüche in Ihrem Lebenslauf?',
            'كيف تشرح الانقطاعات في سيرتك المهنية؟',
          ),
          Phrase(
            'Wen möchten Sie nach langer Zeit wiedersehen?',
            'من تودّ أن تراه من جديد بعد زمن طويل؟',
          ),
        ],
      ),
    ],
  ),
];

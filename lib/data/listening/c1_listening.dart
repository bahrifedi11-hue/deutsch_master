import '../../models/conversation.dart';
import '../../models/listening.dart';

/// تمارين الاستماع في C1: واحد لكل نهار في هدف المستوى.
const c1Listening = <ListeningUnit>[
  ListeningUnit(
    id: 'hoeren-c1-01',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Bücher über das Schweigen',
    title: 'بودكاست: ثلاثة كتب عن الصمت',
    lines: [
      DialogueLine(
        'Gastgeberin',
        'Willkommen bei „Seitenweise“, dem Podcast für alle, die lieber lesen als scrollen. Heute geht es um drei Neuerscheinungen, die auf ganz unterschiedliche Weise vom Schweigen handeln.',
        'أهلاً بكم في «صفحة بعد صفحة»، البودكاست لكل من يفضّل القراءة على التصفّح. نتحدّث اليوم عن ثلاثة إصدارات جديدة تتناول الصمت بطرق مختلفة تماماً.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Beginnen wir mit „Die Stumme von Kolberg“. Der Roman spielt 1947 und erzählt von einer Magd, die seit der Flucht kein Wort mehr spricht. Weil alle sie für zurückgeblieben halten, reden sie in ihrer Gegenwart ungehemmt, und so erfährt sie, wer im Dorf wen verraten hat.',
        'لنبدأ برواية «خرساء كولبرغ». تدور أحداثها سنة 1947 وتحكي عن خادمة لم تنطق بكلمة منذ الفرار. ولأن الجميع يظنّها متخلّفة يتحدّثون أمامها بلا تحفّظ، فتعرف من خان من في القرية.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Sprachlich ist das meisterhaft, allerdings verlangt die Autorin Geduld: Auf den ersten hundert Seiten geschieht so gut wie nichts. Wer durchhält, wird mit einem Schluss belohnt, der mir noch tagelang nachging.',
        'لغوياً هذا عمل بارع، لكن المؤلّفة تطلب الصبر: لا يحدث شيء تقريباً في الصفحات المئة الأولى. ومن يصمد يُكافأ بنهاية ظلّت تلاحقني أياماً.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Ganz anders „Halt mal die Klappe!“, ein Sachbuch des Psychologen Ruben Tal. Er hat dreihundert Paare beobachtet und behauptet, das ständige Reden über Probleme mache viele Beziehungen erst kaputt. Das ist pointiert, stellenweise zum Lachen, und seine Belege wirken solide.',
        'ومختلف تماماً كتاب «أغلق فمك قليلاً!»، وهو كتاب علمي مبسّط لعالم النفس روبن تال. راقب ثلاثمئة زوج ويزعم أن الحديث المستمرّ عن المشاكل هو ما يفسد علاقات كثيرة. أسلوبه حادّ ومضحك أحياناً، وأدلّته تبدو متينة.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Zum Schluss „Funkstille“, das Tagebuch einer Funkerin, die ein Jahr allein auf einer Wetterstation verbrachte. Hier wird nichts beschönigt: Sie gesteht, dass sie am Ende mit dem Ofen stritt. Beigelegt sind ihre eigenen Zeichnungen, und allein die sind den Kaufpreis wert.',
        'وأخيراً «صمت اللاسلكي»، وهو يوميات عاملة لاسلكي قضت سنة وحدها في محطّة طقس. لا شيء مجمَّل هنا: تعترف بأنها صارت في النهاية تتشاجر مع المدفأة. وأُرفقت به رسوماتها، وهي وحدها تستحقّ ثمن الكتاب.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Das Buch enthält Bilder der Verfasserin.',
        options: [
          'Die Stumme von Kolberg',
          'Halt mal die Klappe!',
          'Funkstille',
        ],
        answer: 2,
        explanation: '[[Beigelegt sind ihre eigenen Zeichnungen]]: رسومات عاملة اللاسلكي نفسها.',
      ),
      ListeningQuestion(
        'Der Anfang ist recht ereignisarm.',
        options: [
          'Die Stumme von Kolberg',
          'Halt mal die Klappe!',
          'Funkstille',
        ],
        answer: 0,
        explanation: '[[Auf den ersten hundert Seiten geschieht so gut wie nichts]]: [[ereignisarm]] يعني قليل الأحداث.',
      ),
      ListeningQuestion(
        'Das Buch stützt sich auf eine Untersuchung.',
        options: [
          'Die Stumme von Kolberg',
          'Halt mal die Klappe!',
          'Funkstille',
        ],
        answer: 1,
        explanation:
            '[[Er hat dreihundert Paare beobachtet]]: وأدلّته تبدو متينة.',
      ),
      ListeningQuestion(
        'Jemand erfährt Geheimnisse, weil er unterschätzt wird.',
        options: [
          'Die Stumme von Kolberg',
          'Halt mal die Klappe!',
          'Funkstille',
        ],
        answer: 0,
        explanation: '[[reden sie in ihrer Gegenwart ungehemmt]]: لأنهم يظنّونها متخلّفة.',
      ),
      ListeningQuestion(
        'Das Werk vertritt eine provokante These.',
        options: [
          'Die Stumme von Kolberg',
          'Halt mal die Klappe!',
          'Funkstille',
        ],
        answer: 1,
        explanation: '[[das ständige Reden über Probleme mache viele Beziehungen erst kaputt]]: هذا رأي يخالف الشائع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-02',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Pandemieforscherin des Mittelalters',
    title: 'مقابلة مع مؤرّخة للأوبئة',
    lines: [
      DialogueLine(
        'Moderator',
        'Professorin Reinhold, Sie erforschen die Pest des vierzehnten Jahrhunderts. Was hat Sie an den Quellen am meisten überrascht?',
        'أستاذة راينهولد، تدرسين طاعون القرن الرابع عشر. ما أكثر ما فاجأك في المصادر؟',
      ),
      DialogueLine(
        'Prof. Reinhold',
        'Die Buchhaltung. In Florenz starb jeder Zweite, und trotzdem hat ein Tuchhändler Woche für Woche penibel notiert, wer ihm noch Geld schuldete. Man klammert sich in der Katastrophe offenbar an das Gewohnte.',
        'دفاتر الحسابات. مات في فلورنسا نصف الناس، ومع ذلك ظلّ تاجر أقمشة يدوّن بدقّة أسبوعاً بعد أسبوع من ما زال مديناً له. يبدو أن الناس يتشبّثون بالمألوف في الكارثة.',
      ),
      DialogueLine(
        'Moderator',
        'Es heißt immer, die Pest habe den Menschen am Ende sogar genützt.',
        'يقال دائماً إن الطاعون نفع الناس في النهاية.',
      ),
      DialogueLine(
        'Prof. Reinhold',
        'Mit solchen Sätzen bin ich vorsichtig. Richtig ist, dass Arbeitskräfte knapp wurden und die Löhne vielerorts stiegen. In England hat das Parlament allerdings sofort versucht, sie per Gesetz wieder zu senken, mit mäßigem Erfolg.',
        'أنا حذرة من هذه الجمل. الصحيح أن الأيدي العاملة صارت نادرة وارتفعت الأجور في أماكن كثيرة. لكن البرلمان في إنجلترا حاول فوراً أن يخفضها بالقانون، بنجاح متواضع.',
      ),
      DialogueLine(
        'Moderator',
        'Wusste man, wie sich die Krankheit verbreitet?',
        'هل كانوا يعرفون كيف ينتشر المرض؟',
      ),
      DialogueLine(
        'Prof. Reinhold',
        'Nein, man vermutete schlechte Luft. Bemerkenswerterweise führte die falsche Theorie manchmal zum richtigen Handeln: In Ragusa mussten Schiffe dreißig Tage vor der Insel warten. Daraus wurde später die Quarantäne.',
        'لا، ظنّوا أن السبب هواء فاسد. واللافت أن النظرية الخاطئة قادت أحياناً إلى التصرّف الصحيح: في راغوزا كان على السفن أن تنتظر ثلاثين يوماً أمام الجزيرة. ومن ذلك نشأ لاحقاً الحجر الصحي.',
      ),
      DialogueLine(
        'Moderator',
        'Welche Lehre ziehen Sie für heute?',
        'ما الدرس الذي تستخلصينه لليوم؟',
      ),
      DialogueLine(
        'Prof. Reinhold',
        'Dass jede Seuche Schuldige sucht. Damals traf es die jüdischen Gemeinden, obwohl dort genauso viele starben. Ich erkläre meinen Studierenden: Achtet nicht nur auf das Virus, sondern auf die Gerüchte.',
        'أن كل وباء يبحث عن مذنبين. أصاب ذلك آنذاك الجماعات اليهودية مع أن الموتى فيها كانوا بالعدد نفسه. أشرح لطلابي: لا تنتبهوا إلى الفيروس فقط، بل إلى الشائعات.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Händler in Florenz führte seine Bücher trotz der Seuche weiter.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Woche für Woche penibel notiert]]: [[penibel]] يعني بدقّة شديدة.',
      ),
      ListeningQuestion(
        'In England stiegen die Löhne mit Unterstützung des Parlaments.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[sofort versucht, sie per Gesetz wieder zu senken]]: أراد البرلمان خفضها لا رفعها.',
      ),
      ListeningQuestion(
        'Viele Ärzte flohen damals aus den Städten.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تذكر الأستاذة الأطباء في المقابلة إطلاقاً.',
      ),
      ListeningQuestion(
        'Aus einem Irrtum entstand eine wirksame Maßnahme.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[führte die falsche Theorie manchmal zum richtigen Handeln]]: من هنا جاء الحجر الصحي.',
      ),
      ListeningQuestion(
        'Frau Reinhold schreibt gerade an einem neuen Buch.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُقال شيء عن كتاب جديد، بل عن المصادر وعن طلابها فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-03',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Wem gehört die Kunst im Museum?',
    title: 'نقاش: إعادة القطع الفنّية',
    lines: [
      DialogueLine(
        'Frau Dr. Mbeki',
        'Thandi Mbeki, ich berate Museen bei der Rückgabe von Objekten aus der Kolonialzeit. Mich interessiert weniger, wem etwas juristisch gehört, als vielmehr, unter welchen Umständen es hierhergekommen ist.',
        'ثاندي مبيكي، أقدّم المشورة للمتاحف في إعادة قطع من الحقبة الاستعمارية. يهمّني كيف وصلت القطعة إلى هنا أكثر من ملكيتها القانونية.',
      ),
      DialogueLine(
        'Herr von Hagen',
        'Joachim von Hagen, ich habe zwanzig Jahre eine ethnologische Sammlung geleitet. Früher hätte ich Ihnen widersprochen. Heute sage ich: Wo Gewalt im Spiel war, gibt es nichts zu diskutieren. Schwierig sind die tausend Fälle, in denen niemand etwas aufgeschrieben hat.',
        'يواخيم فون هاغن، أدرت عشرين سنة مجموعة إثنولوجية. كنت سأعارضك قديماً. أما اليوم فأقول: حيث كان عنف فلا مجال للنقاش. الصعب هو آلاف الحالات التي لم يدوّن فيها أحد شيئاً.',
      ),
      DialogueLine(
        'Frau Dr. Mbeki',
        'Gerade dann sollte die Beweislast beim Museum liegen. Es kann nicht sein, dass ein Dorf in Tansania Dokumente vorlegen muss, die unsere Beamten nie angefertigt haben.',
        'في هذه الحالات بالذات يجب أن يقع عبء الإثبات على المتحف. لا يُعقل أن تقدّم قرية في تنزانيا وثائق لم يكتبها موظّفونا قطّ.',
      ),
      DialogueLine(
        'Herr von Hagen',
        'Einverstanden. Mich stört nur, dass manche Politiker Rückgaben wie Staatsgeschenke inszenieren. Ein Foto, ein Händedruck, und danach fehlt das Geld für die Fachleute, die die Herkunft klären.',
        'موافق. ما يزعجني فقط أن بعض السياسيين يعرضون الإعادة كأنها هدايا دولة. صورة ومصافحة، ثم لا مال للمختصّين الذين يوضّحون المصدر.',
      ),
      DialogueLine(
        'Frau Dr. Mbeki',
        'Das habe ich leider oft erlebt. Übrigens wollen viele Gemeinschaften gar nicht alles zurück. Eine Gruppe bat uns lediglich, eine Maske nicht mehr öffentlich zu zeigen, weil sie nur Eingeweihte sehen dürfen.',
        'عشت ذلك للأسف كثيراً. وبالمناسبة لا تريد جماعات كثيرة استرجاع كل شيء. طلبت منّا إحداها فقط ألّا نعرض قناعاً للعموم، لأن رؤيته مسموحة للمطّلعين على أسراره وحدهم.',
      ),
      DialogueLine(
        'Herr von Hagen',
        'Solche Gespräche haben meine Arbeit mehr verändert als jedes Gesetz. Eine Vitrine leer zu lassen und zu erklären, warum, das hat unsere Besucher stärker beschäftigt als die Maske selbst.',
        'غيّرت هذه الأحاديث عملي أكثر من أيّ قانون. أن نترك خزانة العرض فارغة ونشرح السبب شغل زوّارنا أكثر من القناع نفسه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worauf kommt es Frau Mbeki vor allem an?',
        options: [
          'Auf den Wert der Objekte.',
          'Auf die Geschichte ihres Erwerbs.',
          'Auf die Rechtslage.',
        ],
        answer: 1,
        explanation: '[[unter welchen Umständen es hierhergekommen ist]]: الملكية القانونية أقلّ أهمّية عندها.',
      ),
      ListeningQuestion(
        'Herr von Hagen ...',
        options: [
          'lehnt Rückgaben grundsätzlich ab.',
          'hat seine Meinung nie geändert.',
          'sieht das Problem in fehlenden Unterlagen.',
        ],
        answer: 2,
        explanation: '[[in denen niemand etwas aufgeschrieben hat]]: كان رأيه مختلفاً في الماضي.',
      ),
      ListeningQuestion(
        'Wer sollte die Herkunft beweisen müssen?',
        options: ['Das Museum.', 'Das Herkunftsland.', 'Ein Gericht.'],
        answer: 0,
        explanation: '[[sollte die Beweislast beim Museum liegen]]: [[Beweislast]] هو عبء الإثبات.',
      ),
      ListeningQuestion(
        'Was kritisiert Herr von Hagen an der Politik?',
        options: [
          'Sie entscheidet zu langsam.',
          'Sie nutzt Rückgaben für ihr Ansehen.',
          'Sie verkauft Objekte.',
        ],
        answer: 1,
        explanation:
            '[[wie Staatsgeschenke inszenieren]]: ثم ينقص المال للبحث.',
      ),
      ListeningQuestion(
        'Worum bat eine der Gemeinschaften?',
        options: [
          'Um die Rückgabe der Maske.',
          'Um Geld.',
          'Darum, die Maske nicht auszustellen.',
        ],
        answer: 2,
        explanation: '[[eine Maske nicht mehr öffentlich zu zeigen]]: رؤيتها مسموحة لأشخاص معيّنين فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-04',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum Städte im Sommer glühen',
    title: 'محاضرة: لماذا تلتهب المدن صيفاً',
    lines: [
      DialogueLine(
        'Klimatologe',
        'Meine Damen und Herren, in einer Augustnacht misst man am Berliner Alexanderplatz bisweilen zehn Grad mehr als im Grunewald. Zwischen beiden Orten liegen zwölf Kilometer. Diesem Phänomen, der städtischen Wärmeinsel, widmen wir uns heute.',
        'سيداتي سادتي، في ليلة من أغسطس تُقاس في ساحة ألكسندر ببرلين أحياناً عشر درجات أكثر ممّا في غابة غرونفالد. والمسافة بينهما اثنا عشر كيلومتراً. نتناول اليوم هذه الظاهرة: الجزيرة الحرارية في المدن.',
      ),
      DialogueLine(
        'Klimatologe',
        'Die naheliegende Erklärung wären Autos und Klimaanlagen. Deren Anteil ist jedoch geringer, als man annimmt. Entscheidend sind Stein und Asphalt, die tagsüber Wärme speichern und sie nachts, wenn wir schlafen möchten, wieder abgeben.',
        'التفسير الأقرب إلى الذهن هو السيارات والمكيّفات. لكن حصّتها أصغر ممّا نظنّ. الحاسم هو الحجر والأسفلت اللذان يخزّنان الحرارة نهاراً ويطلقانها ليلاً حين نريد النوم.',
      ),
      DialogueLine(
        'Klimatologe',
        'Hinzu kommt, was fehlt, nämlich Verdunstung. Ein ausgewachsener Baum gibt an einem heißen Tag bis zu vierhundert Liter Wasser ab und ersetzt damit rund zehn Klimageräte. Versiegelter Boden kann nichts abgeben.',
        'ويضاف إلى ذلك ما ينقص، أي التبخّر. الشجرة البالغة تطلق في يوم حارّ حتى أربعمئة لتر من الماء فتعوّض بذلك حوالي عشرة أجهزة تكييف. أما الأرض المغطّاة فلا تستطيع أن تطلق شيئاً.',
      ),
      DialogueLine(
        'Klimatologe',
        'Nun pflanzen viele Städte junge Bäume und stellen das stolz in Broschüren vor. Bedenken Sie aber: Bis eine Linde nennenswert kühlt, vergehen dreißig Jahre. Wichtiger wäre es, die alten zu schützen, die gerade für Tiefgaragen gefällt werden.',
        'تزرع مدن كثيرة الآن أشجاراً صغيرة وتعرض ذلك بفخر في كتيّبات. لكن فكّروا: تمرّ ثلاثون سنة حتى تبرّد شجرة زيزفون بقدر يُذكر. الأهمّ حماية الأشجار القديمة التي تُقطع الآن من أجل مواقف تحت الأرض.',
      ),
      DialogueLine(
        'Klimatologe',
        'Ein oft übersehener Aspekt ist die soziale Verteilung. Die heißesten Viertel sind fast immer die ärmsten, denn dort wohnt man dichter und hat keinen Garten. Hitze trifft uns also keineswegs alle gleich.',
        'جانب كثيراً ما يُغفل هو التوزيع الاجتماعي. أكثر الأحياء حرّاً هي دائماً تقريباً الأفقر، فالسكن هناك أكثف ولا حدائق. فالحرّ إذن لا يصيبنا كلّنا بالتساوي أبداً.',
      ),
      DialogueLine(
        'Klimatologe',
        'Gibt es rasche Lösungen? In Sevilla spannt man seit Jahrhunderten Tücher über die Gassen, in Los Angeles streicht man Straßen hell. Beides wirkt sofort und kostet erstaunlich wenig. Bis zur nächsten Woche messen Sie bitte die Temperatur in Ihrer eigenen Straße.',
        'هل هناك حلول سريعة؟ في إشبيلية تُمدّ أقمشة فوق الأزقّة منذ قرون، وفي لوس أنجلوس تُطلى الشوارع بلون فاتح. كلاهما يفعل فعله فوراً ويكلّف قليلاً بشكل مدهش. وحتى الأسبوع القادم قيسوا من فضلكم الحرارة في شارعكم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist die Hauptursache der Wärmeinsel?',
        options: [
          'Der Autoverkehr.',
          'Die Baumaterialien.',
          'Die Klimaanlagen.',
        ],
        answer: 1,
        explanation: '[[Entscheidend sind Stein und Asphalt]]: يخزّنان الحرارة نهاراً ويطلقانها ليلاً.',
      ),
      ListeningQuestion(
        'Was sagt er über neu gepflanzte Bäume?',
        options: [
          'Ihre Wirkung zeigt sich erst nach Jahrzehnten.',
          'Sie sind zu teuer.',
          'Sie brauchen zu viel Wasser.',
        ],
        answer: 0,
        explanation: '[[vergehen dreißig Jahre]]: حماية الأشجار القديمة أهمّ.',
      ),
      ListeningQuestion(
        'Wen trifft die Hitze besonders?',
        options: [
          'Menschen mit Garten.',
          'Bewohner der Außenbezirke.',
          'Menschen in ärmeren Vierteln.',
        ],
        answer: 2,
        explanation: '[[Die heißesten Viertel sind fast immer die ärmsten]]: السكن أكثف ولا حدائق.',
      ),
      ListeningQuestion(
        'Was verbindet die Beispiele aus Sevilla und Los Angeles?',
        options: [
          'Sie sind neu.',
          'Sie helfen schnell und sind günstig.',
          'Sie brauchen viel Technik.',
        ],
        answer: 1,
        explanation: '[[Beides wirkt sofort und kostet erstaunlich wenig]]: أقمشة فوق الأزقّة وطلاء فاتح.',
      ),
      ListeningQuestion(
        'Welche Aufgabe bekommen die Zuhörer?',
        options: [
          'Bäume zu zählen.',
          'Eine Broschüre zu lesen.',
          'Selbst Messungen vorzunehmen.',
        ],
        answer: 2,
        explanation: '[[messen Sie bitte die Temperatur in Ihrer eigenen Straße]]: حتى الأسبوع القادم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-05',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Wege, eine Sprache zu lernen',
    title: 'بودكاست: ثلاث طرق لتعلّم لغة',
    lines: [
      DialogueLine(
        'Gastgeber',
        'Hallo und herzlich willkommen bei „Kopfsache“! Ich habe im letzten halben Jahr drei Methoden an mir selbst ausprobiert, um Finnisch zu lernen. Das Ergebnis vorweg: Ich kann Kaffee bestellen und mich entschuldigen.',
        'مرحباً وأهلاً بكم في «مسألة رأس»! جرّبت في نصف السنة الأخير ثلاث طرق على نفسي لأتعلّم الفنلندية. والنتيجة مسبقاً: أستطيع أن أطلب القهوة وأن أعتذر.',
      ),
      DialogueLine(
        'Gastgeber',
        'Methode eins, das Eintauchen. Sechs Wochen bei einer Familie in Tampere, in der niemand Englisch sprach. Die ersten Tage waren die Hölle, ich fühlte mich wie ein Kleinkind. Nach drei Wochen träumte ich allerdings zum ersten Mal auf Finnisch, freilich voller Fehler.',
        'الطريقة الأولى: الانغماس. ستّة أسابيع عند عائلة في تامبيري لا يتكلّم فيها أحد الإنجليزية. كانت الأيام الأولى جحيماً، شعرت كأني طفل صغير. لكن بعد ثلاثة أسابيع حلمت لأول مرّة بالفنلندية، مليئة بالأخطاء طبعاً.',
      ),
      DialogueLine(
        'Gastgeber',
        'Methode zwei, der klassische Unterricht. Frau Virtanen, Lehrerin alten Schlages, ließ mich fünfzehn Fälle deklinieren. Das war trocken, zugegeben. Aber seither höre ich in jedem Satz die Bauart, so wie ein Mechaniker einen Motor hört.',
        'الطريقة الثانية: الدرس التقليدي. جعلتني السيدة فيرتانين، معلّمة من الطراز القديم، أصرّف خمس عشرة حالة إعرابية. كان ذلك جافّاً، أعترف. لكني منذ ذلك الحين أسمع في كل جملة بنيتها كما يسمع الميكانيكي محرّكاً.',
      ),
      DialogueLine(
        'Gastgeber',
        'Methode drei, die App auf dem Telefon. Bunt, freundlich, jederzeit verfügbar. Ich war hundertzwanzig Tage hintereinander aktiv und mächtig stolz. Dann traf ich einen Finnen, und mir fiel genau ein Satz ein: Der Bär trinkt Milch.',
        'الطريقة الثالثة: التطبيق على الهاتف. ملوّن ولطيف ومتاح في كل وقت. كنت نشطاً مئة وعشرين يوماً متتالية وفخوراً جداً. ثم قابلت فنلندياً ولم تخطر لي إلا جملة واحدة: الدبّ يشرب الحليب.',
      ),
      DialogueLine(
        'Gastgeber',
        'Mein Fazit? Das Eintauchen nimmt die Angst, der Unterricht gibt Halt, und die App hält einen bei der Stange, wenn der Alltag zuschlägt. Einzeln taugt keine davon, zusammen sind sie unschlagbar. Schreibt mir, wie ihr es macht!',
        'خلاصتي؟ الانغماس يزيل الخوف، والدرس يعطي السند، والتطبيق يبقيك مواظباً عندما تهجم مشاغل الحياة. لا تنفع واحدة منها وحدها، ومعاً لا تُغلب. اكتبوا لي كيف تفعلون أنتم!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Mit dieser Methode versteht man den Aufbau der Sprache.',
        options: ['Eintauchen', 'Unterricht', 'App'],
        answer: 1,
        explanation: '[[höre ich in jedem Satz die Bauart]]: [[Bauart]] هنا بنية الجملة.',
      ),
      ListeningQuestion(
        'Diese Methode war am Anfang besonders unangenehm.',
        options: ['Eintauchen', 'Unterricht', 'App'],
        answer: 0,
        explanation: '[[Die ersten Tage waren die Hölle]]: شعر كأنه طفل صغير.',
      ),
      ListeningQuestion(
        'Hier zeigte sich im Gespräch, wie wenig man konnte.',
        options: ['Eintauchen', 'Unterricht', 'App'],
        answer: 2,
        explanation:
            '[[mir fiel genau ein Satz ein]]: جملة لا فائدة منها عن الدبّ.',
      ),
      ListeningQuestion(
        'Diese Methode half, Hemmungen zu verlieren.',
        options: ['Eintauchen', 'Unterricht', 'App'],
        answer: 0,
        explanation: '[[Das Eintauchen nimmt die Angst]]: [[Hemmungen]] يعني التردّد والخجل.',
      ),
      ListeningQuestion(
        'Diese Methode hilft, regelmäßig weiterzulernen.',
        options: ['Eintauchen', 'Unterricht', 'App'],
        answer: 2,
        explanation: '[[hält einen bei der Stange]]: هذا التعبير يعني: يجعلك تواظب ولا تترك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-06',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Fälschungsexperten',
    title: 'مقابلة مع خبير تزوير',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Delacroix, Sie entlarven gefälschte Gemälde. Wie viele Bilder in unseren Museen sind denn nicht echt?',
        'سيد دولاكروا، تكشف اللوحات المزوّرة. كم لوحة في متاحفنا غير أصلية إذن؟',
      ),
      DialogueLine(
        'Herr Delacroix',
        'Wer Ihnen eine Zahl nennt, ist entweder ein Hellseher oder ein Aufschneider. Seriös lässt sich nur sagen: Unter den Bildern, die man mir zur Prüfung schickt, ist es knapp die Hälfte. Aber mir schickt man eben die verdächtigen.',
        'من يذكر لك رقماً إما عرّاف أو متبجّح. ما يمكن قوله بجدّ هو أن النصف تقريباً من اللوحات التي تُرسل إليّ للفحص مزوّر. لكن ما يُرسل إليّ هو المشبوه أصلاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Woran scheitern Fälscher am häufigsten?',
        'بماذا يفشل المزوّرون غالباً؟',
      ),
      DialogueLine(
        'Herr Delacroix',
        'An ihrer Eitelkeit. Die Farben bekommen sie hin, die Leinwand kaufen sie auf dem Trödelmarkt. Aber irgendwann verbessern sie den Meister. Ein Original hat Schwächen, eine Fälschung ist oft eine Spur zu gelungen.',
        'بغرورهم. الألوان ينجحون فيها، والقماش يشترونه من سوق الأشياء القديمة. لكنهم في لحظة ما يحسّنون عمل الأستاذ. للأصل نقاط ضعف، أما التزوير فيكون غالباً متقناً أكثر من اللازم بقليل.',
      ),
      DialogueLine(
        'Moderatorin',
        'Haben Sie sich auch einmal geirrt?',
        'هل أخطأت أنت أيضاً مرّة؟',
      ),
      DialogueLine(
        'Herr Delacroix',
        '1998, und zwar teuer. Ich hielt ein Stillleben für echt, eine Bank gab daraufhin einen Kredit. Sechs Jahre später fand man in der Farbe ein Pigment, das erst seit 1957 hergestellt wird. Ich habe die Akte gerahmt.',
        'سنة 1998، وكان الثمن غالياً. حسبت لوحة طبيعة صامتة أصلية، فمنح بنك قرضاً بناءً على ذلك. وبعد ستّ سنوات وُجد في اللون صباغ لا يُصنع إلا منذ 1957. وضعت الملفّ في إطار.',
      ),
      DialogueLine(
        'Moderatorin',
        'Bewundern Sie die Täter insgeheim?',
        'هل تُعجب بالجناة سرّاً؟',
      ),
      DialogueLine(
        'Herr Delacroix',
        'Ihr Handwerk, ja. Die romantische Vorstellung vom Künstler, der die Reichen narrt, teile ich nicht. Die meisten Geschädigten, die ich kenne, waren Witwen, die ihr einziges wertvolles Bild verkaufen mussten.',
        'صنعتهم نعم. أما الصورة الرومانسية للفنّان الذي يخدع الأغنياء فلا أشاركها. أغلب المتضرّرين الذين أعرفهم كنّ أرامل اضطررن إلى بيع لوحتهنّ الثمينة الوحيدة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Etwa die Hälfte aller Museumsbilder ist gefälscht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[mir schickt man eben die verdächtigen]]: النصف يخصّ اللوحات المشبوهة فقط.',
      ),
      ListeningQuestion(
        'Fälschungen verraten sich oft durch zu große Perfektion.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[oft eine Spur zu gelungen]]: للأصل نقاط ضعف.',
      ),
      ListeningQuestion(
        'Herr Delacroix hat früher selbst gemalt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يقول شيئاً عن الرسم في حياته هو، بل عن الفحص فقط.',
      ),
      ListeningQuestion(
        'Ein chemischer Stoff bewies seinen Irrtum.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[ein Pigment, das erst seit 1957 hergestellt wird]]: فاللوحة لا يمكن أن تكون أقدم.',
      ),
      ListeningQuestion(
        'Er findet, dass Fälscher nur reichen Leuten schaden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[waren Witwen, die ihr einziges wertvolles Bild verkaufen mussten]]: يرفض هذه الصورة الرومانسية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-07',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Noten für Lehrende',
    title: 'نقاش: تقييم الأساتذة عبر الإنترنت',
    lines: [
      DialogueLine(
        'Prof. Lindqvist',
        'Ich bin Astrid Lindqvist und lehre Geschichte. Auf einem Bewertungsportal bekam ich 1,8 Sterne mit der Begründung, ich verlange zu viel. Ich habe mir das ausgedruckt, als Auszeichnung.',
        'أنا أستريد ليندكفيست وأدرّس التاريخ. حصلت على موقع تقييم على 1.8 نجمة بحجّة أني أطلب الكثير. طبعت ذلك وعددته تكريماً.',
      ),
      DialogueLine(
        'Herr Karaca',
        'Deniz Karaca, Studierendenvertretung. Darüber lache ich mit. Aber es gibt Dozenten, die seit zwölf Jahren dieselben Folien vorlesen, und bis vor Kurzem konnte man sich nirgends darüber beklagen, ohne die eigene Note zu gefährden.',
        'دنيز قراجا، ممثّل الطلاب. أضحك معك على ذلك. لكن هناك أساتذة يقرؤون الشرائح نفسها منذ اثنتي عشرة سنة، ولم يكن ممكناً حتى وقت قريب أن نشتكي من ذلك دون أن نعرّض علاماتنا للخطر.',
      ),
      DialogueLine(
        'Prof. Lindqvist',
        'Kritik muss möglich sein, geschützt und ernst genommen. Mich stört die Form. Wer über meine Frisur schreibt statt über meine Vorlesung, hilft niemandem. Übrigens trifft das Frauen nachweislich häufiger als Männer.',
        'يجب أن يكون النقد ممكناً ومحميّاً ومأخوذاً بجدّ. ما يزعجني هو الشكل. من يكتب عن تسريحتي لا عن محاضرتي لا يفيد أحداً. وبالمناسبة يصيب ذلك النساء أكثر من الرجال، وهذا مثبت.',
      ),
      DialogueLine(
        'Herr Karaca',
        'Das ist beschämend, da gibt es nichts zu verteidigen. Deshalb haben wir an unserer Fakultät ein eigenes Verfahren entwickelt: fünf offene Fragen, ausgewertet zur Mitte des Semesters, wenn sich noch etwas ändern lässt.',
        'هذا مخجل ولا دفاع عنه. لذلك طوّرنا في كلّيتنا إجراءً خاصّاً: خمسة أسئلة مفتوحة تُحلَّل في منتصف الفصل، حين ما زال التغيير ممكناً.',
      ),
      DialogueLine(
        'Prof. Lindqvist',
        'Genau der Zeitpunkt ist klug gewählt. Am Semesterende ausgefüllte Bögen lese ich wie einen Nachruf. Trotzdem bleibt die Frage, ob Studierende sofort beurteilen können, was ihnen erst in zehn Jahren nützt.',
        'التوقيت بالذات اختيار ذكي. أقرأ الاستمارات المعبّأة في آخر الفصل كأنها نعي. ومع ذلك يبقى السؤال هل يستطيع الطلاب أن يحكموا فوراً على ما لن يفيدهم إلا بعد عشر سنوات.',
      ),
      DialogueLine(
        'Herr Karaca',
        'Vermutlich nicht. Ob ich heute aber etwas verstanden habe, das weiß ich sehr wohl. Und dafür brauche ich weder Sterne noch zehn Jahre.',
        'على الأرجح لا. لكني أعرف جيداً هل فهمت اليوم شيئاً. ولا أحتاج لذلك إلى نجوم ولا إلى عشر سنوات.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie reagierte Frau Lindqvist auf ihre schlechte Bewertung?',
        options: [
          'Sie beschwerte sich beim Portal.',
          'Sie nahm sie mit Humor.',
          'Sie verlangte danach weniger.',
        ],
        answer: 1,
        explanation: '[[Ich habe mir das ausgedruckt, als Auszeichnung]]: عدّتها تكريماً.',
      ),
      ListeningQuestion(
        'Was war laut Herrn Karaca früher das Problem?',
        options: [
          'Kritik konnte für Studierende Folgen haben.',
          'Es gab zu viele Prüfungen.',
          'Dozenten wechselten zu oft.',
        ],
        answer: 0,
        explanation: '[[ohne die eigene Note zu gefährden]]: لم يكن هناك مكان آمن للشكوى.',
      ),
      ListeningQuestion(
        'Was stört die Professorin an vielen Kommentaren?',
        options: [
          'Sie sind anonym.',
          'Sie sind zu lang.',
          'Sie betreffen ihr Äußeres.',
        ],
        answer: 2,
        explanation: '[[Wer über meine Frisur schreibt statt über meine Vorlesung]]: وذلك يصيب النساء أكثر.',
      ),
      ListeningQuestion(
        'Was ist am Verfahren der Fakultät besonders?',
        options: [
          'Es verwendet Sterne.',
          'Es findet mitten im Semester statt.',
          'Es wird von Professoren ausgefüllt.',
        ],
        answer: 1,
        explanation: '[[ausgewertet zur Mitte des Semesters]]: ما زال التغيير ممكناً وقتها.',
      ),
      ListeningQuestion(
        'Welche Zweifel hat Frau Lindqvist noch?',
        options: [
          'Der Nutzen einer Vorlesung zeigt sich oft erst später.',
          'Niemand liest die Antworten.',
          'Die Fragen sind zu schwer.',
        ],
        answer: 0,
        explanation: '[[was ihnen erst in zehn Jahren nützt]]: لا يمكن الحكم على ذلك فوراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-08',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Erfindung der Kindheit',
    title: 'محاضرة: اختراع الطفولة',
    lines: [
      DialogueLine(
        'Historikerin',
        'Guten Morgen. Betrachten Sie bitte das Gemälde an der Wand, entstanden um 1520. Sie sehen eine Familie und davor zwei kleine Erwachsene. Erst auf den zweiten Blick erkennt man: Das sind Kinder.',
        'صباح الخير. انظروا من فضلكم إلى اللوحة على الحائط، رُسمت حوالي سنة 1520. ترون عائلة وأمامها راشدين صغيرين. وفي النظرة الثانية فقط ندرك أنهما طفلان.',
      ),
      DialogueLine(
        'Historikerin',
        'In den sechziger Jahren hat ein französischer Historiker daraus eine berühmte These abgeleitet: Das Mittelalter habe gar keine Kindheit gekannt. Mit sieben sei man ein kleiner Arbeiter gewesen und fertig.',
        'في الستينيات استنتج مؤرّخ فرنسي من ذلك أطروحة مشهورة: لم تعرف العصور الوسطى الطفولة أصلاً. كان المرء في السابعة عاملاً صغيراً وانتهى الأمر.',
      ),
      DialogueLine(
        'Historikerin',
        'So griffig das klingt, so wenig hält es stand. Archäologen haben Rasseln, Puppen und winzige Geschirre gefunden. In Gerichtsakten lesen wir von Eltern, die nach dem Tod eines Säuglings monatelang nicht arbeiten konnten.',
        'بقدر ما يبدو هذا جذّاباً لا يصمد أمام النقد. وجد علماء الآثار خشخيشات ودمى وأواني صغيرة جداً. ونقرأ في ملفّات المحاكم عن آباء لم يستطيعوا العمل شهوراً بعد موت رضيع.',
      ),
      DialogueLine(
        'Historikerin',
        'Gewandelt hat sich also nicht die Liebe, sondern die Vorstellung davon, was ein Kind ist. Im achtzehnten Jahrhundert beginnt man, es für unschuldig zu halten. Zuvor galt es eher als unfertig, manchmal gar als sündig.',
        'ما تغيّر إذن ليس الحبّ بل التصوّر عن معنى الطفل. في القرن الثامن عشر بدأ الناس يعدّونه بريئاً. وكان قبلها يُعدّ غير مكتمل، بل آثماً أحياناً.',
      ),
      DialogueLine(
        'Historikerin',
        'Diese Idee war zunächst ein Luxus des Bürgertums. Während in der Villa das Kinderzimmer eingerichtet wurde, standen Gleichaltrige zwölf Stunden in der Spinnerei, deren Besitzer nicht selten in ebendieser Villa wohnte.',
        'كانت هذه الفكرة في البداية ترفاً للطبقة البرجوازية. فبينما كانت غرفة الأطفال تُجهّز في الفيلا كان أقرانهم يقفون اثنتي عشرة ساعة في معمل الغزل، وكان صاحبه كثيراً ما يسكن في تلك الفيلا نفسها.',
      ),
      DialogueLine(
        'Historikerin',
        'Behalten Sie diesen Widerspruch im Kopf, wenn wir nächste Woche über die Schulpflicht sprechen. Auch sie wurde nicht allein aus Menschenfreundlichkeit eingeführt: Das Militär klagte über zu schwache Rekruten.',
        'احتفظوا بهذا التناقض في أذهانكم عندما نتحدّث الأسبوع القادم عن التعليم الإلزامي. هو أيضاً لم يُفرض حبّاً للبشر وحده: كان الجيش يشتكي من مجنّدين ضعفاء جداً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wozu dient das Gemälde am Anfang?',
        options: [
          'Es zeigt, wie Kinder damals dargestellt wurden.',
          'Es zeigt den Alltag von Arbeitern.',
          'Es beweist die Armut der Zeit.',
        ],
        answer: 0,
        explanation:
            '[[davor zwei kleine Erwachsene]]: يبدو الأطفال فيها كالكبار.',
      ),
      ListeningQuestion(
        'Wie beurteilt die Referentin die These des Historikers?',
        options: [
          'Sie hält sie für bewiesen.',
          'Sie hält sie für eingängig, aber falsch.',
          'Sie äußert sich nicht dazu.',
        ],
        answer: 1,
        explanation: '[[So griffig das klingt, so wenig hält es stand]]: [[griffig]] يعني جذّاباً سهل الحفظ.',
      ),
      ListeningQuestion(
        'Was belegen die Gerichtsakten?',
        options: [
          'Kinder wurden oft bestraft.',
          'Kinder mussten vor Gericht aussagen.',
          'Eltern trauerten tief um ihre Kinder.',
        ],
        answer: 2,
        explanation: '[[monatelang nicht arbeiten konnten]]: بعد موت رضيعهم.',
      ),
      ListeningQuestion(
        'Was änderte sich im achtzehnten Jahrhundert?',
        options: [
          'Das Bild vom Kind.',
          'Die Zahl der Kinder.',
          'Die Liebe der Eltern.',
        ],
        answer: 0,
        explanation:
            '[[die Vorstellung davon, was ein Kind ist]]: صار يُعدّ بريئاً.',
      ),
      ListeningQuestion(
        'Was sagt sie über die Schulpflicht?',
        options: [
          'Sie war ein Geschenk des Bürgertums.',
          'Sie wurde von Eltern gefordert.',
          'Auch militärische Interessen spielten eine Rolle.',
        ],
        answer: 2,
        explanation: '[[Das Militär klagte über zu schwache Rekruten]]: لم يكن الدافع إنسانياً فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-09',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Ausstellungen im Herbst',
    title: 'بودكاست: ثلاثة معارض في الخريف',
    lines: [
      DialogueLine(
        'Kulturredakteurin',
        'Schön, dass Sie wieder eingeschaltet haben! Der Herbst ist Ausstellungszeit, und ich habe mir für Sie drei Häuser angesehen, die man unterschiedlicher kaum denken könnte.',
        'يسعدنا أنكم معنا من جديد! الخريف موسم المعارض، وقد زرت لكم ثلاثة أماكن لا يمكن تخيّل اختلاف أكبر بينها.',
      ),
      DialogueLine(
        'Kulturredakteurin',
        'In der Kunsthalle Nord läuft „Licht und Ruß“, eine Schau über Industriemalerei. Die Werke sind großartig, die Beschriftung dagegen ist eine Zumutung: winzige graue Buchstaben auf grauem Grund. Nehmen Sie eine Lupe mit, oder leihen Sie sich an der Kasse den Audioguide, der ist hervorragend.',
        'في قاعة الفنون الشمالية معرض «ضوء وسخام» عن الرسم الصناعي. الأعمال رائعة، أما اللوحات التعريفية فلا تُحتمل: حروف رمادية صغيرة جداً على خلفية رمادية. خذوا معكم عدسة مكبّرة، أو استعيروا من الصندوق الدليل الصوتي فهو ممتاز.',
      ),
      DialogueLine(
        'Kulturredakteurin',
        'Im Schloss Ebersfeld geht es um Betrug bei Tisch. „Falscher Hase“ zeigt, womit man in Notzeiten Lebensmittel nachahmte: Kaffee aus Eicheln, Wurst aus Birkenrinde. Samstags darf gekostet werden. Ich gestehe, ich habe das Birkenbrot unauffällig in meiner Handtasche verschwinden lassen.',
        'وفي قصر إبرسفيلد الموضوع هو الخداع على المائدة. يعرض «الأرنب المزيّف» بماذا قلّد الناس الأطعمة في أوقات الشدّة: قهوة من البلّوط ونقانق من لحاء البتولا. ويُسمح بالتذوّق أيام السبت. أعترف أني أخفيت خبز البتولا في حقيبتي دون أن يلاحظ أحد.',
      ),
      DialogueLine(
        'Kulturredakteurin',
        'Und dann das Depot 7, eine frühere Straßenbahnhalle. Dort stellen vierzig Bewohner des Viertels je einen Gegenstand aus, den sie nie wegwerfen würden. Kein Kurator hat ausgewählt, nichts davon ist wertvoll, und trotzdem stand ich vor einem Schlüsselbund und hatte Tränen in den Augen.',
        'ثم «المستودع 7»، وهو قاعة ترام سابقة. هناك يعرض أربعون من سكّان الحيّ كل واحد شيئاً لن يرميه أبداً. لم يختر أيّ قيّم فنّي، ولا شيء منها ثمين، ومع ذلك وقفت أمام حلقة مفاتيح ودمعت عيناي.',
      ),
      DialogueLine(
        'Kulturredakteurin',
        'Der Eintritt ist dort frei, Schloss und Kunsthalle kosten je zwölf Euro. Alle drei Häuser schließen Ende November, warten Sie also nicht auf den ersten Schnee.',
        'الدخول هناك مجّاني، أما القصر وقاعة الفنون فبإثني عشر يورو لكل منهما. تغلق المعارض الثلاثة في نهاية نوفمبر، فلا تنتظروا أول ثلج.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier haben Privatleute die Objekte ausgesucht.',
        options: ['Kunsthalle', 'Schloss', 'Depot 7'],
        answer: 2,
        explanation: '[[stellen vierzig Bewohner des Viertels je einen Gegenstand aus]]: بلا أيّ قيّم فنّي.',
      ),
      ListeningQuestion(
        'Hier sind die Erklärungen schlecht zu lesen.',
        options: ['Kunsthalle', 'Schloss', 'Depot 7'],
        answer: 0,
        explanation: '[[winzige graue Buchstaben auf grauem Grund]]: لذلك تنصح بالدليل الصوتي.',
      ),
      ListeningQuestion(
        'Hier kann man etwas probieren.',
        options: ['Kunsthalle', 'Schloss', 'Depot 7'],
        answer: 1,
        explanation:
            '[[Samstags darf gekostet werden]]: [[kosten]] هنا يعني يتذوّق.',
      ),
      ListeningQuestion(
        'Dieser Besuch hat die Sprecherin besonders berührt.',
        options: ['Kunsthalle', 'Schloss', 'Depot 7'],
        answer: 2,
        explanation: '[[hatte Tränen in den Augen]]: أمام حلقة مفاتيح عادية.',
      ),
      ListeningQuestion(
        'Hier geht es um Zeiten des Mangels.',
        options: ['Kunsthalle', 'Schloss', 'Depot 7'],
        answer: 1,
        explanation: '[[womit man in Notzeiten Lebensmittel nachahmte]]: مثل القهوة من البلّوط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-10',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Gefängnisarchitektin',
    title: 'مقابلة مع مهندسة سجون',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Solberg, Sie entwerfen Gefängnisse mit Holzmöbeln und Blick auf den Wald. Kritiker sprechen von Hotels für Verbrecher.',
        'سيدة سولبرغ، تصمّمين سجوناً بأثاث خشبي وإطلالة على الغابة. يتحدّث المنتقدون عن فنادق للمجرمين.',
      ),
      DialogueLine(
        'Frau Solberg',
        'Wer das sagt, möge bitte eine Woche bei uns buchen. Die Strafe besteht im Entzug der Freiheit, nicht im Neonlicht. Fast alle Insassen kommen eines Tages wieder heraus, und dann sind sie Ihre Nachbarn.',
        'من يقول ذلك فليتفضّل ويحجز عندنا أسبوعاً. العقوبة هي سلب الحرّية، لا أضواء النيون. كل السجناء تقريباً يخرجون يوماً ما، وعندها يصيرون جيرانكم.',
      ),
      DialogueLine(
        'Moderator',
        'Lässt sich denn nachweisen, dass Architektur Menschen verändert?',
        'وهل يمكن إثبات أن العمارة تغيّر الناس؟',
      ),
      DialogueLine(
        'Frau Solberg',
        'Direkt kaum, das gebe ich offen zu. Zu viele Faktoren wirken gleichzeitig. Gut belegt ist hingegen, dass Lärm Aggression fördert. Deshalb habe ich als Erstes die Stahltüren abgeschafft, die bei jedem Schließen durchs ganze Haus dröhnten.',
        'مباشرة لا يكاد، أعترف بذلك صراحة. عوامل كثيرة تؤثّر في الوقت نفسه. لكن الثابت جيداً أن الضجيج يزيد العدوانية. لذلك ألغيت أولاً الأبواب الفولاذية التي كانت تدوّي في المبنى كلّه عند كل إغلاق.',
      ),
      DialogueLine(
        'Moderator',
        'Wie haben Sie sich auf den ersten Auftrag vorbereitet?',
        'كيف استعددت للمشروع الأول؟',
      ),
      DialogueLine(
        'Frau Solberg',
        'Ich habe mit Häftlingen gesprochen, vor allem aber mit dem Personal. Die Beamten verbringen dort oft mehr Lebenszeit als mancher Verurteilte. Ihr wichtigster Wunsch war ein Pausenraum, in dem man keinen Schlüssel klirren hört.',
        'تحدّثت مع السجناء، وقبل كل شيء مع الموظّفين. كثيراً ما يقضي الحرّاس هناك من عمرهم أكثر من بعض المحكومين. كانت أمنيتهم الأهمّ غرفة استراحة لا يُسمع فيها رنين المفاتيح.',
      ),
      DialogueLine(
        'Moderator',
        'Gibt es etwas, das Sie niemals bauen würden?',
        'هل هناك شيء لن تبنيه أبداً؟',
      ),
      DialogueLine(
        'Frau Solberg',
        'Zellen ohne Tageslicht. Ein Auftraggeber verlangte das einmal, aus Kostengründen. Ich bin aufgestanden und gegangen. Das Projekt hat übrigens ein anderer übernommen.',
        'زنازين بلا ضوء نهار. طلب منّي أحد العملاء ذلك مرّة لأسباب مالية. نهضت وغادرت. وبالمناسبة تولّى المشروع شخص آخر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Frau Solberg meint, dass Haftbedingungen auch die Gesellschaft betreffen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[dann sind sie Ihre Nachbarn]]: السجناء يخرجون يوماً ما.',
      ),
      ListeningQuestion(
        'Die Wirkung der Architektur ist wissenschaftlich eindeutig bewiesen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Direkt kaum, das gebe ich offen zu]]: الثابت هو تأثير الضجيج فقط.',
      ),
      ListeningQuestion(
        'Moderne Gefängnisse sind im Unterhalt teurer als alte.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تتحدّث عن تكاليف التشغيل، بل عن عميل أراد التوفير في البناء فقط.',
      ),
      ListeningQuestion(
        'Den Angestellten war Ruhe in den Pausen wichtig.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[in dem man keinen Schlüssel klirren hört]]: كانت هذه أمنيتهم الأهمّ.',
      ),
      ListeningQuestion(
        'Das Projekt ohne Tageslicht wurde nie verwirklicht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Das Projekt hat übrigens ein anderer übernommen]]: هي وحدها من رفضت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-11',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Darf Satire alles?',
    title: 'نقاش: هل كل شيء مسموح للسخرية؟',
    lines: [
      DialogueLine(
        'Frau Zeller',
        'Mein Name ist Mona Zeller, ich zeichne seit zwanzig Jahren Karikaturen für eine Tageszeitung. Verklagt wurde ich viermal, verurteilt nie. Verboten ist mir also wenig. Die Frage, was ich lasse, beantworte ich jeden Morgen selbst.',
        'اسمي مونا تسيلر، أرسم الكاريكاتير لصحيفة يومية منذ عشرين سنة. رُفعت عليّ أربع دعاوى ولم أُدَن قطّ. فالممنوع عليّ قليل إذن. أما ما أمتنع عنه فأجيب عنه بنفسي كل صباح.',
      ),
      DialogueLine(
        'Herr Pfarrer Lohse',
        'Matthias Lohse, Gemeindepfarrer. Sie erwarten nun vermutlich, dass ich beleidigt bin. Das Gegenteil trifft zu: Eine Ihrer Zeichnungen über meine Kirche hängt in unserem Gemeindebüro, weil sie leider stimmt.',
        'ماتياس لوزه، قسّ في كنيسة محلّية. تتوقّعين الآن على الأرجح أن أكون مستاءً. العكس صحيح: أحد رسومك عن كنيستي معلّق في مكتب جماعتنا لأنه للأسف صادق.',
      ),
      DialogueLine(
        'Frau Zeller',
        'Das ehrt mich! Meine Faustregel lautet, nach oben zu treten, nie nach unten. Einen Minister darf ich lächerlich machen, eine Putzfrau nicht. Mit Geschmack hat das nichts zu tun, sondern mit Macht.',
        'هذا شرف لي! قاعدتي أن أسدّد الركلات إلى فوق لا إلى تحت أبداً. يحقّ لي أن أسخر من وزير لا من عاملة تنظيف. ولا علاقة لهذا بالذوق، بل بالسلطة.',
      ),
      DialogueLine(
        'Herr Pfarrer Lohse',
        'Dem kann ich folgen, nur ist die Richtung nicht immer klar. Sie zeichnen für eine Leserschaft, die Sie versteht. Im Netz sieht das Bild jemand am anderen Ende der Welt, ohne jeden Zusammenhang.',
        'أستطيع أن أتابعك في ذلك، لكن الاتجاه ليس واضحاً دائماً. أنت ترسمين لقرّاء يفهمونك. أما على الشبكة فيرى الرسم شخص في الطرف الآخر من العالم بلا أيّ سياق.',
      ),
      DialogueLine(
        'Frau Zeller',
        'Das bereitet mir tatsächlich Kopfzerbrechen. Früher war eine Zeitung nach einem Tag Altpapier, heute holt man mir Bilder von 2009 hervor. Manche davon würde ich nicht noch einmal zeichnen, gelöscht habe ich trotzdem keines.',
        'هذا يشغل بالي فعلاً. كانت الصحيفة قديماً ورقاً مهملاً بعد يوم، واليوم يُخرجون لي رسوماً من 2009. بعضها لن أرسمه مرّة أخرى، ومع ذلك لم أحذف أيّاً منها.',
      ),
      DialogueLine(
        'Herr Pfarrer Lohse',
        'Dafür haben Sie meinen Respekt. Wer nie über sich lachen lässt, hat meist etwas zu verbergen. Ich wünschte nur, man würde nach dem Lachen öfter miteinander reden, so wie wir gerade.',
        'لك احترامي على ذلك. من لا يسمح أبداً بالضحك عليه لديه غالباً ما يخفيه. أتمنّى فقط أن نتحدّث بعضنا مع بعض أكثر بعد الضحك، كما نفعل الآن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie steht der Pfarrer zu den Karikaturen von Frau Zeller?',
        options: [
          'Er fühlt sich beleidigt.',
          'Er findet eine davon treffend.',
          'Er kennt sie nicht.',
        ],
        answer: 1,
        explanation: '[[weil sie leider stimmt]]: علّق الرسم في المكتب.',
      ),
      ListeningQuestion(
        'Wen verspottet Frau Zeller grundsätzlich nicht?',
        options: ['Menschen ohne Einfluss.', 'Politiker.', 'Geistliche.'],
        answer: 0,
        explanation:
            '[[nach oben zu treten, nie nach unten]]: المعيار عندها هو السلطة.',
      ),
      ListeningQuestion(
        'Welches Problem sieht Herr Lohse im Internet?',
        options: [
          'Bilder werden dort gestohlen.',
          'Dort wird zu viel gestritten.',
          'Dort fehlt der Hintergrund zum Bild.',
        ],
        answer: 2,
        explanation:
            '[[ohne jeden Zusammenhang]]: يراها أناس لا يعرفون السياق.',
      ),
      ListeningQuestion(
        'Was sagt Frau Zeller über ihre alten Zeichnungen?',
        options: [
          'Sie ist auf alle stolz.',
          'Sie bereut manche, steht aber dazu.',
          'Sie hat die schlimmsten entfernt.',
        ],
        answer: 1,
        explanation:
            '[[gelöscht habe ich trotzdem keines]]: بعضها لن ترسمه مرّة أخرى.',
      ),
      ListeningQuestion(
        'Was wünscht sich der Pfarrer?',
        options: [
          'Mehr Gespräche nach der Satire.',
          'Strengere Gesetze.',
          'Weniger Witze über die Kirche.',
        ],
        answer: 0,
        explanation: '[[man würde nach dem Lachen öfter miteinander reden]]: كما يفعلان في هذا النقاش.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-12',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie Preise unser Denken lenken',
    title: 'محاضرة: كيف توجّه الأسعار تفكيرنا',
    lines: [
      DialogueLine(
        'Verhaltensökonomin',
        'Guten Tag. Ein Restaurant setzte auf seine Karte einen Hummer für hundertvierzig Euro. Bestellt hat ihn in drei Monaten kein einziger Gast. Der Wirt war dennoch zufrieden, und ich möchte Ihnen erklären, weshalb.',
        'طاب يومكم. وضع مطعم في قائمته كركنداً بمئة وأربعين يورو. لم يطلبه أيّ زبون خلال ثلاثة أشهر. ومع ذلك كان صاحب المطعم راضياً، وأودّ أن أشرح لكم السبب.',
      ),
      DialogueLine(
        'Verhaltensökonomin',
        'Unser Gehirn kann Werte schlecht einschätzen, es kann nur vergleichen. Neben dem Hummer erscheint ein Steak für achtunddreißig Euro geradezu vernünftig. Man nennt das den Ankereffekt: Die erste Zahl zieht alle folgenden zu sich heran.',
        'دماغنا لا يحسن تقدير القيم، بل يستطيع المقارنة فقط. فإلى جانب الكركند تبدو شريحة لحم بثمانية وثلاثين يورو معقولة تماماً. يُسمّى ذلك أثر المرساة: الرقم الأول يجذب إليه كل ما بعده.',
      ),
      DialogueLine(
        'Verhaltensökonomin',
        'Erschreckend ist, dass der Anker nicht einmal etwas mit der Sache zu tun haben muss. In einem Versuch drehten erfahrene Richter vor dem Urteil an einem Glücksrad. Bei einer hohen Zahl fiel die Strafe im Schnitt deutlich härter aus.',
        'والمخيف أن المرساة لا يلزم حتى أن تكون لها علاقة بالموضوع. في تجربة أدار قضاة ذوو خبرة عجلة حظّ قبل الحكم. وعند رقم عالٍ جاءت العقوبة في المتوسّط أقسى بوضوح.',
      ),
      DialogueLine(
        'Verhaltensökonomin',
        'Schützt es, wenn man davon weiß? Nur bedingt. Ich halte diese Vorlesung seit elf Jahren und habe vorige Woche einen Mantel gekauft, weil er „von neunhundert auf vierhundert“ herabgesetzt war.',
        'هل تحمينا المعرفة بذلك؟ جزئياً فقط. ألقي هذه المحاضرة منذ إحدى عشرة سنة، وفي الأسبوع الماضي اشتريت معطفاً لأنه كان مخفّضاً «من تسعمئة إلى أربعمئة».',
      ),
      DialogueLine(
        'Verhaltensökonomin',
        'Wirksamer ist ein Trick: Überlegen Sie sich Ihre Zahl, bevor Sie das Preisschild ansehen. Schreiben Sie sie am besten auf. Wer in eine Gehaltsverhandlung geht, sollte übrigens als Erster eine nennen, möglichst eine krumme.',
        'هناك حيلة أنجع: فكّروا في رقمكم قبل أن تنظروا إلى بطاقة السعر. ومن الأفضل أن تكتبوه. ومن يدخل في تفاوض على الراتب فليذكر هو رقماً أولاً، ويُستحسن أن يكون غير مدوّر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum stand der Hummer auf der Karte?',
        options: [
          'Er war besonders beliebt.',
          'Er ließ andere Gerichte günstig wirken.',
          'Er sollte reiche Gäste anlocken.',
        ],
        answer: 1,
        explanation: '[[Neben dem Hummer erscheint ein Steak für achtunddreißig Euro geradezu vernünftig]]: لم يطلبه أحد أصلاً.',
      ),
      ListeningQuestion(
        'Was zeigt der Versuch mit den Richtern?',
        options: [
          'Richter urteilen zu mild.',
          'Erfahrung schützt vor Fehlern.',
          'Auch zufällige Zahlen beeinflussen uns.',
        ],
        answer: 2,
        explanation: '[[nicht einmal etwas mit der Sache zu tun haben muss]]: رقم من عجلة حظّ أثّر في الحكم.',
      ),
      ListeningQuestion(
        'Wozu erzählt sie vom Mantel?',
        options: [
          'Um zu zeigen, dass Wissen allein nicht genügt.',
          'Um ein Geschäft zu empfehlen.',
          'Um über Mode zu sprechen.',
        ],
        answer: 0,
        explanation: '[[Nur bedingt]]: هي نفسها وقعت في الفخّ.',
      ),
      ListeningQuestion(
        'Welchen Rat gibt sie für den Einkauf?',
        options: [
          'Nur im Angebot zu kaufen.',
          'Sich vorher selbst einen Preis zu überlegen.',
          'Mehrere Läden zu besuchen.',
        ],
        answer: 1,
        explanation:
            '[[bevor Sie das Preisschild ansehen]]: ومن الأفضل كتابة الرقم.',
      ),
      ListeningQuestion(
        'Was gilt für Gehaltsgespräche?',
        options: [
          'Man soll abwarten.',
          'Man soll eine runde Summe nennen.',
          'Man soll den ersten Vorschlag machen.',
        ],
        answer: 2,
        explanation: '[[sollte übrigens als Erster eine nennen]]: فيصير رقمك هو المرساة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-13',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Menschen, die den Beruf wechselten',
    title: 'بودكاست: ثلاثة أشخاص غيّروا مهنتهم',
    lines: [
      DialogueLine(
        'Gastgeber',
        'Willkommen bei „Neustart“. Ich habe drei Menschen getroffen, die mit über vierzig noch einmal von vorn angefangen haben. Beneiden Sie sie nicht zu früh, einfach war es bei keinem.',
        'أهلاً بكم في «بداية جديدة». التقيت ثلاثة أشخاص بدؤوا من جديد بعد الأربعين. لا تحسدوهم قبل الأوان، فلم يكن الأمر سهلاً على أيّ منهم.',
      ),
      DialogueLine(
        'Gastgeber',
        'Da ist zunächst Rosa, vormals Steuerberaterin, inzwischen Bestatterin. Ihre Mutter spricht das Wort bis heute nicht aus. Rosa sagt, früher habe man sie gefürchtet, heute nehme man ihre Hand. Finanziell hat sich übrigens nichts geändert, gestorben und versteuert wird immer.',
        'أولاً روزا، مستشارة ضرائب سابقاً ومتعهّدة دفن الآن. ما زالت أمّها لا تنطق بهذه الكلمة. تقول روزا إن الناس كانوا يخافونها، واليوم يمسكون بيدها. ومالياً لم يتغيّر شيء، فالموت والضرائب لا ينقطعان.',
      ),
      DialogueLine(
        'Gastgeber',
        'Dann Hendrik. Er war Pilot, bis bei einer Routineuntersuchung ein Herzfehler entdeckt wurde. Von einem Tag auf den anderen durfte er nicht mehr fliegen. Nach zwei düsteren Jahren unterrichtet er nun Physik und lässt seine Klasse Papierflieger berechnen.',
        'ثم هندريك. كان طيّاراً حتى اكتُشف في فحص روتيني خلل في قلبه. ومن يوم إلى آخر لم يعد مسموحاً له أن يطير. وبعد سنتين قاتمتين صار يدرّس الفيزياء ويجعل صفّه يحسب طائرات ورقية.',
      ),
      DialogueLine(
        'Gastgeber',
        'Und schließlich Yusuf, der sein gut gehendes Restaurant verkaufte, um Schreiner zu werden. Sein Ausbilder ist zweiundzwanzig, er selbst neunundvierzig. Er verdient ein Drittel von früher, fährt nun Rad und behauptet, noch nie so gut geschlafen zu haben.',
        'وأخيراً يوسف الذي باع مطعمه الناجح ليصير نجّاراً. عمر مدرّبه اثنتان وعشرون سنة وعمره هو تسع وأربعون. يكسب ثلث ما كان يكسبه، ويركب الدرّاجة الآن، ويؤكّد أنه لم ينم قطّ بهذا القدر من الراحة.',
      ),
      DialogueLine(
        'Gastgeber',
        'Was die drei gemeinsam haben? Keiner hat das getan, was in den Ratgebern steht, also einen Fünfjahresplan geschrieben. Alle haben jemanden angerufen, der den Beruf schon machte, und einen Tag lang zugesehen.',
        'ما المشترك بين الثلاثة؟ لم يفعل أحد منهم ما تنصح به كتب الإرشاد، أي كتابة خطّة لخمس سنوات. كلّهم اتّصلوا بشخص يمارس المهنة وتفرّجوا يوماً كاملاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Person musste ihren alten Beruf aufgeben.',
        options: ['Rosa', 'Hendrik', 'Yusuf'],
        answer: 1,
        explanation: '[[durfte er nicht mehr fliegen]]: بسبب خلل في القلب.',
      ),
      ListeningQuestion(
        'Diese Person hat heute deutlich weniger Geld.',
        options: ['Rosa', 'Hendrik', 'Yusuf'],
        answer: 2,
        explanation:
            '[[Er verdient ein Drittel von früher]]: باع مطعمه الناجح.',
      ),
      ListeningQuestion(
        'Die Familie tut sich mit dem neuen Beruf schwer.',
        options: ['Rosa', 'Hendrik', 'Yusuf'],
        answer: 0,
        explanation: '[[Ihre Mutter spricht das Wort bis heute nicht aus]]: كلمة [[Bestatterin]].',
      ),
      ListeningQuestion(
        'Diese Person lernt von jemandem, der viel jünger ist.',
        options: ['Rosa', 'Hendrik', 'Yusuf'],
        answer: 2,
        explanation: '[[Sein Ausbilder ist zweiundzwanzig, er selbst neunundvierzig]]: الفرق سبع وعشرون سنة.',
      ),
      ListeningQuestion(
        'Die Menschen begegnen dieser Person jetzt mit mehr Nähe.',
        options: ['Rosa', 'Hendrik', 'Yusuf'],
        answer: 0,
        explanation: '[[heute nehme man ihre Hand]]: كانوا يخافونها من قبل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-14',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview über das Sterben der Dialekte',
    title: 'مقابلة عن اندثار اللهجات',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Doktor Hinrichs, Sie nehmen alte Menschen auf, die noch Plattdeutsch sprechen. Rennen Sie gegen die Zeit an?',
        'دكتور هينريكس، تسجّل أصوات كبار السنّ الذين ما زالوا يتكلّمون الألمانية السفلى. هل تسابق الزمن؟',
      ),
      DialogueLine(
        'Dr. Hinrichs',
        'Buchstäblich. Drei meiner Sprecher sind allein in diesem Winter gestorben. Eine Dame kannte elf verschiedene Wörter für Schlamm, je nachdem, ob man darin stecken blieb oder bloß ausrutschte. Sieben davon stehen in keinem Wörterbuch.',
        'حرفياً. توفّي ثلاثة من المتحدّثين معي في هذا الشتاء وحده. كانت سيدة تعرف إحدى عشرة كلمة مختلفة للوحل، بحسب ما إذا كان المرء يعلق فيه أو ينزلق فقط. سبع منها لا توجد في أيّ قاموس.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wer trägt die Schuld daran, dass der Dialekt verschwindet?',
        'من المسؤول عن اندثار اللهجة؟',
      ),
      DialogueLine(
        'Dr. Hinrichs',
        'Gern nennt man das Fernsehen. Schwerer wog, was in den Schulen geschah. Bis in die siebziger Jahre galt Platt als Zeichen von Dummheit. Eltern haben ihren Kindern die eigene Sprache aus Liebe verschwiegen.',
        'يُذكر التلفزيون عادة. لكن ما حدث في المدارس كان أثقل. حتى السبعينيات كانت اللهجة تُعدّ علامة غباء. فكتم الآباء لغتهم عن أولادهم بدافع الحبّ.',
      ),
      DialogueLine(
        'Moderatorin',
        'In Kindergärten wird es mittlerweile wieder angeboten. Macht Ihnen das Hoffnung?',
        'تُقدَّم الآن مرّة أخرى في رياض الأطفال. هل يمنحك ذلك أملاً؟',
      ),
      DialogueLine(
        'Dr. Hinrichs',
        'Ein bisschen. Zwei Lieder und die Wochentage retten freilich keine Sprache. Lebendig ist sie, solange man in ihr streiten, lügen und um Geld bitten kann.',
        'قليلاً. لكن أغنيتين وأيام الأسبوع لا تنقذ لغة بالطبع. اللغة حيّة ما دام المرء يستطيع أن يتشاجر ويكذب ويطلب المال بها.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und was geschieht mit Ihren Aufnahmen?',
        'وماذا يحدث لتسجيلاتك؟',
      ),
      DialogueLine(
        'Dr. Hinrichs',
        'Achthundert Stunden liegen im Archiv, frei zugänglich. Neulich schrieb mir ein junger Rapper, er habe darin die Stimme seiner Urgroßmutter entdeckt. Nun kommt sie in einem Lied vor. Schöner hätte ich es mir nicht ausdenken können.',
        'ثمانمئة ساعة في الأرشيف متاحة للجميع. كتب لي مؤخّراً مغنّي راب شابّ أنه اكتشف فيها صوت جدّته الكبرى. وهي الآن حاضرة في أغنية. ما كنت لأتخيّل شيئاً أجمل.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Alle Wörter, die er sammelt, waren bereits verzeichnet.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Sieben davon stehen in keinem Wörterbuch]]: من كلمات تلك السيدة عن الوحل.',
      ),
      ListeningQuestion(
        'Das Ansehen des Dialekts war lange schlecht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[galt Platt als Zeichen von Dummheit]]: خاصّة في المدارس.',
      ),
      ListeningQuestion(
        'Dr. Hinrichs ist selbst mit Plattdeutsch aufgewachsen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يقول شيئاً عن طفولته أو لغته الأولى.',
      ),
      ListeningQuestion(
        'Angebote im Kindergarten reichen seiner Ansicht nach aus.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Zwei Lieder und die Wochentage retten freilich keine Sprache]]: أمله قليل فقط.',
      ),
      ListeningQuestion(
        'Jeder kann die Aufnahmen anhören.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[liegen im Archiv, frei zugänglich]]: ثمانمئة ساعة من التسجيلات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-15',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Soll man Tiere klonen?',
    title: 'نقاش: هل نعيد الحيوانات المنقرضة؟',
    lines: [
      DialogueLine(
        'Frau Dr. Ivers',
        'Karla Ivers, Genetikerin. Technisch werden wir in absehbarer Zeit ein Tier erzeugen können, das dem Mammut ähnelt. Ich betone: ähnelt. Es wäre ein Elefant mit dichtem Fell, kein Rückkehrer aus der Eiszeit.',
        'كارلا إيفرز، عالمة وراثة. سنستطيع تقنياً في المستقبل القريب أن ننتج حيواناً يشبه الماموث. أؤكّد: يشبهه. سيكون فيلاً ذا فراء كثيف، لا عائداً من العصر الجليدي.',
      ),
      DialogueLine(
        'Herr Tamm',
        'Henning Tamm, ich schütze seit dreißig Jahren Feuchtgebiete. Wenn ich höre, was ein einziges solches Tier kosten soll, wird mir schwindlig. Davon könnte ich vierhundert Arten bewahren, die es noch gibt.',
        'هينينغ تام، أحمي الأراضي الرطبة منذ ثلاثين سنة. عندما أسمع كم سيكلّف حيوان واحد كهذا أصاب بالدوار. بهذا المال أستطيع أن أحفظ أربعمئة نوع ما زال موجوداً.',
      ),
      DialogueLine(
        'Frau Dr. Ivers',
        'Das Geld stammt allerdings von privaten Investoren, die für Ihre Sümpfe keinen Cent geben würden. Außerdem fallen Verfahren ab, mit denen wir bedrohte Bestände genetisch auffrischen können, etwa beim Nashorn.',
        'لكن المال يأتي من مستثمرين خواصّ لن يعطوا سنتاً واحداً لمستنقعاتك. ثم تنتج عن ذلك طرق نستطيع بها أن ننعش جينياً مجموعات مهدّدة، كوحيد القرن مثلاً.',
      ),
      DialogueLine(
        'Herr Tamm',
        'Beim Nashorn bin ich ganz bei Ihnen, das wäre ein Segen. Meine Sorge ist eine andere: Wenn die Leute glauben, man könne Ausgestorbenes zurückholen, warum sollten sie dann noch etwas retten?',
        'في موضوع وحيد القرن أنا معك تماماً، سيكون ذلك نعمة. لكن قلقي شيء آخر: إذا ظنّ الناس أن المنقرض يمكن استرجاعه فلماذا ينقذون شيئاً بعد ذلك؟',
      ),
      DialogueLine(
        'Frau Dr. Ivers',
        'Ein berechtigter Einwand. Darum ärgern mich auch die Schlagzeilen mancher Firmen. Hinzu kommt eine Frage, auf die ich selbst keine Antwort habe: Von wem soll ein Mammutkalb lernen, ein Mammut zu sein?',
        'اعتراض في محلّه. لذلك تغضبني أيضاً عناوين بعض الشركات. ويضاف سؤال لا جواب لديّ أنا نفسي عنه: ممّن يتعلّم صغير الماموث أن يكون ماموثاً؟',
      ),
      DialogueLine(
        'Herr Tamm',
        'Schöner kann man es nicht sagen. Ein Tier ist mehr als sein Erbgut, es braucht eine Herde und einen Ort. Den Ort immerhin könnten wir schon heute schützen.',
        'لا يمكن التعبير عن ذلك بأجمل من هذا. الحيوان أكثر من مادّته الوراثية، فهو يحتاج إلى قطيع ومكان. والمكان على الأقلّ يمكننا أن نحميه منذ اليوم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was stellt Frau Ivers klar?',
        options: [
          'Mammuts lebten nie in Europa.',
          'Es entstünde kein echtes Mammut.',
          'Das Klonen ist unmöglich.',
        ],
        answer: 1,
        explanation:
            '[[Es wäre ein Elefant mit dichtem Fell]]: حيوان يشبهه فقط.',
      ),
      ListeningQuestion(
        'Was kritisiert Herr Tamm zuerst?',
        options: [
          'Die hohen Kosten.',
          'Die Gefahr für Menschen.',
          'Das Leiden der Elefanten.',
        ],
        answer: 0,
        explanation: '[[vierhundert Arten bewahren, die es noch gibt]]: يفضّل إنفاق المال على الأنواع الموجودة.',
      ),
      ListeningQuestion(
        'Worin sieht Frau Ivers einen Nutzen der Forschung?',
        options: [
          'In neuen Medikamenten.',
          'In Einnahmen aus Zoos.',
          'In der Hilfe für gefährdete Tiere.',
        ],
        answer: 2,
        explanation:
            '[[bedrohte Bestände genetisch auffrischen]]: مثل وحيد القرن.',
      ),
      ListeningQuestion(
        'Wovor hat Herr Tamm Angst?',
        options: [
          'Dass die Tiere gefährlich werden.',
          'Dass Menschen den Artenschutz vernachlässigen.',
          'Dass die Technik versagt.',
        ],
        answer: 1,
        explanation: '[[warum sollten sie dann noch etwas retten]]: إذا ظنّوا أن كل شيء يُسترجع.',
      ),
      ListeningQuestion(
        'Worin stimmen beide am Ende überein?',
        options: [
          'Ein Tier lässt sich ersetzen.',
          'Man soll sofort beginnen.',
          'Gene allein machen kein Tier aus.',
        ],
        answer: 2,
        explanation: '[[Ein Tier ist mehr als sein Erbgut]]: وهي تسأل ممّن يتعلّم الصغير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-16',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Das Geheimnis des Placebos',
    title: 'محاضرة: سرّ الدواء الوهمي',
    lines: [
      DialogueLine(
        'Medizinethiker',
        'Verehrte Zuhörer, im Zweiten Weltkrieg ging einem Feldarzt das Morphium aus. In seiner Not spritzte er Salzwasser und sagte dem Verwundeten, es sei ein starkes Schmerzmittel. Der Mann beruhigte sich und überstand die Operation.',
        'أيها المستمعون الكرام، في الحرب العالمية الثانية نفد المورفين عند طبيب ميداني. ومن شدّة حاجته حقن ماءً مالحاً وقال للجريح إنه مسكّن قوي. فهدأ الرجل واجتاز العملية.',
      ),
      DialogueLine(
        'Medizinethiker',
        'Lange hat man solche Berichte als Einbildung abgetan. Heute lässt sich im Scanner beobachten, dass das Gehirn dabei eigene schmerzstillende Stoffe ausschüttet. Eingebildet ist also höchstens das Medikament, keinesfalls die Wirkung.',
        'ظلّ الناس طويلاً يستخفّون بهذه التقارير ويعدّونها وهماً. ويمكن اليوم أن نشاهد في جهاز التصوير أن الدماغ يفرز عندها موادّه المسكّنة الخاصّة. فالوهمي إذن هو الدواء على الأكثر، لا المفعول أبداً.',
      ),
      DialogueLine(
        'Medizinethiker',
        'Erstaunlich sind die Einzelheiten. Zwei Tabletten wirken besser als eine, teure besser als billige, und eine Spritze übertrifft beides. Das Ritual heilt offenbar mit. Freilich hat es Grenzen: Ein Tumor lässt sich davon nicht beeindrucken.',
        'والتفاصيل مدهشة. قرصان أفضل من واحد، والغالي أفضل من الرخيص، والحقنة تتفوّق عليهما. يبدو أن الطقس يشارك في الشفاء. لكن له حدوداً: الورم لا يتأثّر بذلك.',
      ),
      DialogueLine(
        'Medizinethiker',
        'Damit stehen wir vor einem Dilemma. Darf ein Arzt lügen, wenn die Lüge hilft? Die meisten von uns zögern. Vertrauen, das auf Täuschung beruht, zerbricht irgendwann, und dann wirkt auch das echte Mittel schlechter.',
        'وهكذا نقف أمام معضلة. هل يجوز للطبيب أن يكذب إذا كان الكذب ينفع؟ أغلبنا يتردّد. فالثقة القائمة على الخداع تنكسر يوماً ما، وعندها يضعف مفعول الدواء الحقيقي أيضاً.',
      ),
      DialogueLine(
        'Medizinethiker',
        'Einen überraschenden Ausweg zeigte eine Studie aus Boston. Man gab Patienten mit Reizdarm Zuckerpillen und sagte es ihnen ganz offen. Trotzdem ging es ihnen besser als der Gruppe ohne Behandlung.',
        'وأظهرت دراسة من بوسطن مخرجاً مفاجئاً. أُعطي مرضى القولون العصبي أقراص سكّر وقيل لهم ذلك بصراحة تامّة. ومع ذلك تحسّنوا أكثر من المجموعة التي لم تُعالج.',
      ),
      DialogueLine(
        'Medizinethiker',
        'Was folgt daraus für die Praxis? Zuwendung ist kein freundliches Beiwerk, sondern Teil der Therapie. Ein Arzt, der sich hinsetzt und zuhört, verordnet bereits etwas. Bezahlt wird ihm das leider bis heute kaum.',
        'ماذا ينتج عن ذلك للممارسة؟ العناية ليست زيادة لطيفة بل جزء من العلاج. الطبيب الذي يجلس ويصغي قد وصف شيئاً بالفعل. لكنه للأسف لا يكاد يُدفع له مقابل ذلك حتى اليوم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was tat der Arzt im Krieg?',
        options: [
          'Er brach die Operation ab.',
          'Er täuschte den Patienten.',
          'Er lieh sich Medikamente.',
        ],
        answer: 1,
        explanation: '[[spritzte er Salzwasser]]: وقال إنه مسكّن قوي.',
      ),
      ListeningQuestion(
        'Was weiß man heute über die Wirkung?',
        options: [
          'Sie ist im Körper messbar.',
          'Sie beruht auf reiner Fantasie.',
          'Sie tritt nur im Krieg auf.',
        ],
        answer: 0,
        explanation: '[[eigene schmerzstillende Stoffe ausschüttet]]: يظهر ذلك في جهاز التصوير.',
      ),
      ListeningQuestion(
        'Welche Behandlung wirkt am stärksten?',
        options: ['Eine teure Tablette.', 'Zwei Tabletten.', 'Eine Spritze.'],
        answer: 2,
        explanation: '[[eine Spritze übertrifft beides]]: [[übertreffen]] يعني يتفوّق على.',
      ),
      ListeningQuestion(
        'Warum ist Lügen für Ärzte problematisch?',
        options: [
          'Es ist zu aufwendig.',
          'Es schadet langfristig dem Vertrauen.',
          'Es wirkt nur bei Kindern.',
        ],
        answer: 1,
        explanation: '[[Vertrauen, das auf Täuschung beruht, zerbricht irgendwann]]: فيضعف مفعول الدواء الحقيقي أيضاً.',
      ),
      ListeningQuestion(
        'Was war an der Studie aus Boston überraschend?',
        options: [
          'Die Patienten kannten die Wahrheit.',
          'Die Pillen enthielten doch einen Wirkstoff.',
          'Niemand fühlte sich besser.',
        ],
        answer: 0,
        explanation: '[[sagte es ihnen ganz offen]]: ومع ذلك تحسّنوا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-17',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Städte ohne Autos',
    title: 'بودكاست: ثلاث مدن تقلّل السيارات',
    lines: [
      DialogueLine(
        'Reisereporterin',
        'Hier ist „Fernweh“, und heute wird es leise. Ich war in drei Orten unterwegs, die das Auto weitgehend verbannt haben, aus völlig verschiedenen Gründen und mit unterschiedlichem Erfolg.',
        'هنا «شوق إلى البعيد»، واليوم سيكون الجوّ هادئاً. زرت ثلاثة أماكن أبعدت السيارة إلى حدّ كبير، لأسباب مختلفة تماماً وبنجاح متفاوت.',
      ),
      DialogueLine(
        'Reisereporterin',
        'Auf der Insel Lüttfoog gab es nie welche. Der Arzt kommt mit der Kutsche, das Gepäck auf dem Handwagen. Idyllisch, gewiss. Nur wandern die Jungen ab, denn wer dort leben will, zahlt für einen Liter Milch das Doppelte und wartet auf den Klempner bis zum nächsten Schiff.',
        'في جزيرة لوتفوغ لم توجد سيارات قطّ. يأتي الطبيب بعربة الخيل والأمتعة على عربة يد. منظر شاعري بلا شكّ. لكن الشباب يهاجرون، فمن يريد العيش هناك يدفع ضعف ثمن لتر الحليب وينتظر السبّاك حتى السفينة القادمة.',
      ),
      DialogueLine(
        'Reisereporterin',
        'Anders Valdarena in den Bergen. Dort hat ein Erdrutsch die Zufahrt verschüttet, und das Dorf beschloss, sie nicht wieder aufzubauen. Eine Seilbahn bringt nun Bewohner und Einkäufe hinauf. Seither hat sich die Zahl der Übernachtungen verdreifacht, was nicht jedem Einheimischen behagt.',
        'أما فالدارينا في الجبال فمختلفة. هناك طمر انهيار أرضي الطريق، فقرّرت القرية ألّا تعيد بناءه. وصار تلفريك ينقل السكّان والمشتريات إلى أعلى. ومنذ ذلك الحين تضاعف عدد ليالي المبيت ثلاث مرّات، وهذا لا يروق لكل أهل القرية.',
      ),
      DialogueLine(
        'Reisereporterin',
        'Und schließlich Brukholm, eine Stadt mit achtzigtausend Einwohnern. Sie hat das Zentrum per Bürgerentscheid gesperrt, mit hauchdünner Mehrheit. Die Händler liefen Sturm, der Bürgermeister erhielt Drohbriefe. Zwei Jahre später verlangten dieselben Händler, die Zone zu erweitern.',
        'وأخيراً بروكهولم، مدينة فيها ثمانون ألف نسمة. أغلقت وسط المدينة باستفتاء شعبي وبأغلبية ضئيلة جداً. ثار التجّار وتلقّى العمدة رسائل تهديد. وبعد سنتين طالب التجّار أنفسهم بتوسيع المنطقة.',
      ),
      DialogueLine(
        'Reisereporterin',
        'Am meisten vermisst habe ich übrigens nirgends mein Auto, sondern abends, zurück in Hannover, die Stille.',
        'وبالمناسبة لم أشتق إلى سيارتي في أيّ مكان، بل اشتقت مساءً بعد عودتي إلى هانوفر إلى السكون.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier gab eine Naturkatastrophe den Anstoß.',
        options: ['Lüttfoog', 'Valdarena', 'Brukholm'],
        answer: 1,
        explanation: '[[hat ein Erdrutsch die Zufahrt verschüttet]]: ثم قرّرت القرية ألّا تعيد بناء الطريق.',
      ),
      ListeningQuestion(
        'Hier haben Gegner ihre Meinung geändert.',
        options: ['Lüttfoog', 'Valdarena', 'Brukholm'],
        answer: 2,
        explanation: '[[verlangten dieselben Händler, die Zone zu erweitern]]: بعد سنتين من احتجاجهم.',
      ),
      ListeningQuestion(
        'Hier ist der Alltag kostspielig.',
        options: ['Lüttfoog', 'Valdarena', 'Brukholm'],
        answer: 0,
        explanation:
            '[[zahlt für einen Liter Milch das Doppelte]]: لذلك يهاجر الشباب.',
      ),
      ListeningQuestion(
        'Hier kommen seither viel mehr Touristen.',
        options: ['Lüttfoog', 'Valdarena', 'Brukholm'],
        answer: 1,
        explanation: '[[hat sich die Zahl der Übernachtungen verdreifacht]]: وهذا لا يروق للجميع.',
      ),
      ListeningQuestion(
        'Hier hat die Bevölkerung knapp abgestimmt.',
        options: ['Lüttfoog', 'Valdarena', 'Brukholm'],
        answer: 2,
        explanation: '[[per Bürgerentscheid gesperrt, mit hauchdünner Mehrheit]]: [[hauchdünn]] يعني رقيقاً جداً، أي بفارق صغير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-18',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Geräuschemacher',
    title: 'مقابلة مع صانع مؤثّرات صوتية',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Kubik, wenn im Kino jemand durch Schnee stapft, dann hören wir in Wahrheit Sie. Wie entsteht so ein Schritt?',
        'سيد كوبيك، عندما يمشي أحد في الثلج في السينما فنحن نسمعك أنت في الحقيقة. كيف تُصنع خطوة كهذه؟',
      ),
      DialogueLine(
        'Herr Kubik',
        'Mit Kartoffelstärke in einem Lederbeutel, den ich knete. Echter Schnee klingt im Mikrofon enttäuschend, wie nasses Zeitungspapier. Das Publikum will nicht die Wirklichkeit hören, sondern seine Vorstellung davon.',
        'بنشا البطاطا في كيس جلدي أعجنه. الثلج الحقيقي صوته في الميكروفون مخيّب، كورق جرائد مبلّل. الجمهور لا يريد أن يسمع الواقع بل تصوّره عنه.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum nimmt man nicht einfach alles beim Dreh auf?',
        'لماذا لا يُسجَّل كل شيء أثناء التصوير ببساطة؟',
      ),
      DialogueLine(
        'Herr Kubik',
        'Weil dort alles auf die Stimmen ausgerichtet ist. Der Rest geht unter oder stört. Spätestens wenn der Film in andere Sprachen übertragen wird, verschwindet mit dem Dialog auch jedes Rascheln. Dann schlägt meine Stunde.',
        'لأن كل شيء هناك موجّه إلى الأصوات البشرية. والباقي يضيع أو يزعج. وعندما يُدبلج الفيلم إلى لغات أخرى على أبعد تقدير يختفي مع الحوار كل حفيف أيضاً. وعندها تأتي ساعتي.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was war Ihr schwierigster Auftrag?',
        'ما كان أصعب عمل لك؟',
      ),
      DialogueLine(
        'Herr Kubik',
        'Kein Drache, wie Sie vielleicht denken, sondern ein Kuss. Nimmt man ihn zu laut auf, wird es lächerlich, zu leise, und die Szene ist tot. Ich habe zwei Tage lang meinen eigenen Handrücken geküsst, während die Kollegin die Regler bediente.',
        'ليس تنّيناً كما قد تظنّين بل قبلة. إذا سُجّلت عالية جداً صارت مضحكة، وإذا كانت خافتة جداً مات المشهد. قبّلت ظهر يدي يومين كاملين والزميلة تشغّل جهاز التحكّم.',
      ),
      DialogueLine(
        'Moderatorin',
        'Bedrohen digitale Archive Ihren Beruf?',
        'هل تهدّد المكتبات الرقمية مهنتك؟',
      ),
      DialogueLine(
        'Herr Kubik',
        'Für Fernsehserien greift man längst auf fertige Töne zurück, da mache ich mir nichts vor. Eine Figur, die trauert, setzt ihre Tasse allerdings anders ab als eine, die wütend ist. Diese Tasse findet man in keinem Archiv.',
        'في المسلسلات يلجأ الناس منذ زمن إلى أصوات جاهزة، لا أخدع نفسي في ذلك. لكن الشخصية الحزينة تضع فنجانها بطريقة غير التي تضعه بها الغاضبة. وهذا الفنجان لا يوجد في أيّ أرشيف.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Herr Kubik benutzt für Schneegeräusche echten Schnee.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Echter Schnee klingt im Mikrofon enttäuschend]]: يستعمل نشا البطاطا.',
      ),
      ListeningQuestion(
        'Seine Arbeit ist besonders bei synchronisierten Filmen nötig.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[wenn der Film in andere Sprachen übertragen wird]]: لأن الأصوات تختفي مع الحوار.',
      ),
      ListeningQuestion(
        'Eine Liebesszene machte ihm mehr Mühe als ein Ungeheuer.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Kein Drache, wie Sie vielleicht denken, sondern ein Kuss]]: عمل عليها يومين.',
      ),
      ListeningQuestion(
        'Er hat für seine Arbeit mehrere Preise bekommen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر أيّ شيء عن جوائز.',
      ),
      ListeningQuestion(
        'Er glaubt, dass Archive ihn vollständig ersetzen können.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Diese Tasse findet man in keinem Archiv]]: المشاعر تغيّر الصوت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-19',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Kleine Krankenhäuser',
    title: 'نقاش: مستقبل المستشفيات الصغيرة',
    lines: [
      DialogueLine(
        'Frau Dr. Thoma',
        'Beate Thoma, Chirurgin an einer Universitätsklinik. Ich sage es ungern, aber manche kleine Häuser gefährden Patienten. Wer eine Operation nur sechsmal im Jahr macht, sollte sie gar nicht machen.',
        'بياته توما، جرّاحة في مستشفى جامعي. أقولها على مضض، لكن بعض المستشفيات الصغيرة يعرّض المرضى للخطر. من لا يجري عملية إلا ستّ مرّات في السنة فالأجدر ألّا يجريها أصلاً.',
      ),
      DialogueLine(
        'Herr Landrat Egger',
        'Alois Egger, ich bin Landrat eines Kreises, in dem im Winter manchmal zwei Pässe gesperrt sind. Bei uns lautet die Frage nicht, welche Klinik die beste ist, sondern ob man überhaupt rechtzeitig eine erreicht.',
        'ألويس إيغر، رئيس دائرة يُغلق فيها أحياناً ممرّان جبليان في الشتاء. السؤال عندنا ليس أيّ مستشفى هو الأفضل، بل هل نصل إلى مستشفى في الوقت المناسب أصلاً.',
      ),
      DialogueLine(
        'Frau Dr. Thoma',
        'Bei Schlaganfall und Geburt zählt jede Minute, völlig richtig. Dafür braucht man eine Notaufnahme vor Ort. Eine künstliche Hüfte hingegen kann warten, bis der Pass geräumt ist.',
        'في السكتة الدماغية والولادة كل دقيقة مهمّة، صحيح تماماً. ولذلك يلزم قسم طوارئ في المكان نفسه. أما مفصل الورك الاصطناعي فيمكن أن ينتظر حتى يُفتح الممرّ.',
      ),
      DialogueLine(
        'Herr Landrat Egger',
        'Nur finanziert sich unsere Notaufnahme bisher gerade durch die Hüften! Nimmt man uns die planbaren Eingriffe, stirbt das ganze Haus. Das System belohnt Operationen, nicht Bereitschaft.',
        'لكن قسم الطوارئ عندنا يُموَّل حتى الآن من عمليات الورك بالذات! إذا أُخذت منّا العمليات المبرمجة مات المستشفى كلّه. النظام يكافئ العمليات لا الجاهزية.',
      ),
      DialogueLine(
        'Frau Dr. Thoma',
        'Da rennen Sie bei mir offene Türen ein. Die Feuerwehr bezahlt man schließlich auch nicht pro Brand. Solange sich das nicht ändert, führen wir eine Scheindebatte.',
        'أنت تقول هنا ما أؤمن به تماماً. فرجال الإطفاء لا يُدفع لهم عن كل حريق. وما دام ذلك لم يتغيّر فنحن نخوض نقاشاً وهمياً.',
      ),
      DialogueLine(
        'Herr Landrat Egger',
        'Dann lassen Sie uns das gemeinsam der Ministerin schreiben. Eine Chirurgin und ein Landrat, das liest sie vielleicht sogar selbst. Den ersten Entwurf übernehme ich.',
        'فلنكتب ذلك معاً إلى الوزيرة إذن. جرّاحة ورئيس دائرة، ربما تقرؤه بنفسها حتى. سأتولّى أنا المسوّدة الأولى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was bemängelt Frau Thoma an kleinen Kliniken?',
        options: [
          'Sie sind schlecht erreichbar.',
          'Ihnen fehlt bei manchen Eingriffen die Übung.',
          'Sie behandeln nur Reiche.',
        ],
        answer: 1,
        explanation: '[[Wer eine Operation nur sechsmal im Jahr macht]]: لذلك ترى في ذلك خطراً.',
      ),
      ListeningQuestion(
        'Worum sorgt sich Herr Egger zuerst?',
        options: [
          'Um die Entfernung im Notfall.',
          'Um die Zahl der Ärzte.',
          'Um den Ruf der Klinik.',
        ],
        answer: 0,
        explanation: '[[ob man überhaupt rechtzeitig eine erreicht]]: الممرّات تُغلق أحياناً في الشتاء.',
      ),
      ListeningQuestion(
        'Was kann laut Frau Thoma warten?',
        options: ['Eine Geburt.', 'Ein Schlaganfall.', 'Eine Hüftoperation.'],
        answer: 2,
        explanation: '[[Eine künstliche Hüfte hingegen kann warten]]: لأنها ليست حالة طوارئ.',
      ),
      ListeningQuestion(
        'Woran liegt laut Herrn Egger das eigentliche Problem?',
        options: [
          'An faulen Mitarbeitern.',
          'An der Art der Finanzierung.',
          'An alten Gebäuden.',
        ],
        answer: 1,
        explanation: '[[Das System belohnt Operationen, nicht Bereitschaft]]: قسم الطوارئ يعيش من العمليات المبرمجة.',
      ),
      ListeningQuestion(
        'Wozu dient der Vergleich mit der Feuerwehr?',
        options: [
          'Auch Bereitschaft muss bezahlt werden.',
          'Ärzte sollen Brände löschen.',
          'Die Feuerwehr ist zu teuer.',
        ],
        answer: 0,
        explanation: '[[bezahlt man schließlich auch nicht pro Brand]]: هي توافقه تماماً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-20',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Farbe Blau in der Geschichte',
    title: 'محاضرة: اللون الأزرق في التاريخ',
    lines: [
      DialogueLine(
        'Kunsthistoriker',
        'Guten Abend. Bei Homer ist das Meer weinfarben, der Himmel bronzen, und Blau kommt nicht vor. Ein britischer Politiker schloss daraus im neunzehnten Jahrhundert allen Ernstes, die Griechen seien farbenblind gewesen.',
        'مساء الخير. البحر عند هوميروس بلون النبيذ والسماء برونزية، والأزرق لا يُذكر. فاستنتج سياسي بريطاني في القرن التاسع عشر بكل جدّية أن اليونانيين كانوا مصابين بعمى الألوان.',
      ),
      DialogueLine(
        'Kunsthistoriker',
        'Die Wahrheit ist nüchterner. Völker benennen Farben meist erst dann, wenn sie sie herstellen können. Rote Erde liegt überall herum, ein blaues Pigment dagegen kaum. Wofür man kein Mittel hat, dafür fehlt oft auch das Wort.',
        'الحقيقة أبسط. الشعوب تسمّي الألوان غالباً حين تستطيع صنعها فقط. التراب الأحمر موجود في كل مكان، أما الصباغ الأزرق فنادر. وما لا نملك وسيلة له كثيراً ما تنقصه الكلمة أيضاً.',
      ),
      DialogueLine(
        'Kunsthistoriker',
        'Im Mittelalter gewann man das edelste Blau aus einem Stein, der nur in Afghanistan abgebaut wurde. Es war teurer als Gold. Auftraggeber legten vertraglich fest, wie viel davon auf den Mantel der Maria kam, und sparten beim Hintergrund.',
        'في العصور الوسطى استُخرج أفخم أزرق من حجر لا يُستخرج إلا في أفغانستان. كان أغلى من الذهب. وكان أصحاب الطلب يحدّدون في العقد كم منه يوضع على معطف مريم، ويوفّرون في الخلفية.',
      ),
      DialogueLine(
        'Kunsthistoriker',
        'Dann half der Zufall. Um 1706 wollte ein Berliner Färber Rot anrühren, benutzte verunreinigte Zutaten und erhielt ein tiefes, billiges Blau. Preußen kleidete bald seine ganze Armee darin ein, und Maler wie Hokusai bestellten es bis nach Japan.',
        'ثم ساعدت الصدفة. حوالي 1706 أراد صبّاغ في برلين أن يخلط الأحمر، فاستعمل موادّ ملوّثة وحصل على أزرق عميق ورخيص. وسرعان ما ألبسته بروسيا جيشها كلّه، وطلبه رسّامون مثل هوكوساي حتى إلى اليابان.',
      ),
      DialogueLine(
        'Kunsthistoriker',
        'Heute nennen die meisten Menschen in Europa Blau, wenn man sie nach ihrer Lieblingsfarbe fragt. Was einst unsichtbar und danach unbezahlbar war, tragen wir als Arbeitshose. Achten Sie auf dem Heimweg einmal darauf, wie viele es sind.',
        'واليوم يذكر أغلب الناس في أوروبا الأزرق حين يُسألون عن لونهم المفضّل. ما كان يوماً غير مرئي ثم لا يُقدَّر بثمن نلبسه سراويل عمل. انتبهوا في طريق عودتكم إلى البيت كم عددها.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Annahme des Politikers war falsch?',
        options: [
          'Homer sei blind gewesen.',
          'Die Griechen hätten Blau nicht sehen können.',
          'Die Griechen hätten Blau verboten.',
        ],
        answer: 1,
        explanation: '[[die Griechen seien farbenblind gewesen]]: استنتج ذلك من نصوص هوميروس.',
      ),
      ListeningQuestion(
        'Wann bekommt eine Farbe meist einen Namen?',
        options: [
          'Wenn man sie erzeugen kann.',
          'Wenn Dichter sie benutzen.',
          'Wenn sie in der Natur häufig ist.',
        ],
        answer: 0,
        explanation: '[[erst dann, wenn sie sie herstellen können]]: والصباغ الأزرق كان نادراً.',
      ),
      ListeningQuestion(
        'Was stand in den Verträgen der Maler?',
        options: [
          'Der Name des Malers.',
          'Die Farbe des Hintergrunds.',
          'Die Menge des kostbaren Blaus.',
        ],
        answer: 2,
        explanation: '[[wie viel davon auf den Mantel der Maria kam]]: لأنه كان أغلى من الذهب.',
      ),
      ListeningQuestion(
        'Wie entstand das billige Blau in Berlin?',
        options: [
          'Durch jahrelange Forschung.',
          'Durch ein Versehen.',
          'Durch einen Auftrag der Armee.',
        ],
        answer: 1,
        explanation:
            '[[wollte ein Berliner Färber Rot anrühren]]: كانت الموادّ ملوّثة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-21',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Irrtümer über den Schlaf',
    title: 'بودكاست: ثلاثة خبراء عن النوم',
    lines: [
      DialogueLine(
        'Wissenschaftsredakteur',
        'Sie hören „Nachgefragt“. Letzte Woche habe ich drei Fachleute gebeten, mir in einer Minute zu sagen, was wir beim Schlafen falsch machen. Herausgekommen sind drei Antworten, die sich gründlich widersprechen.',
        'تستمعون إلى «سألنا». طلبت الأسبوع الماضي من ثلاثة مختصّين أن يقولوا لي في دقيقة ما الذي نخطئ فيه عند النوم. والنتيجة ثلاثة أجوبة يناقض بعضها بعضاً تماماً.',
      ),
      DialogueLine(
        'Wissenschaftsredakteur',
        'Die Neurologin Dr. Amsel hält unsere Betten für das Problem, genauer: das, was wir mit hineinnehmen. Bildschirme seien weniger wegen des Lichts schädlich als wegen des Inhalts. Wer um elf noch eine Mail vom Chef lese, dürfe sich über Wachheit nicht wundern.',
        'طبيبة الأعصاب د. أمزل ترى أن المشكلة في أسرّتنا، وبالأدقّ في ما نأخذه معنا إليها. الشاشات ضارّة بسبب المحتوى أكثر من الضوء. ومن يقرأ في الحادية عشرة ليلاً رسالة من رئيسه فلا يتعجّب من بقائه يقظاً.',
      ),
      DialogueLine(
        'Wissenschaftsredakteur',
        'Der Historiker Professor Quandt winkt ab. Durchzuschlafen sei eine Erfindung der Industriezeit. Früher habe man in zwei Etappen geschlafen und dazwischen gebetet, gelesen oder den Nachbarn besucht. Wer nachts um drei wach liege, sei also nicht krank, sondern altmodisch.',
        'والمؤرّخ البروفيسور كفانت يستهين بذلك. فالنوم المتواصل من اختراع العصر الصناعي. كان الناس قديماً ينامون على مرحلتين ويصلّون بينهما أو يقرؤون أو يزورون الجار. فمن يستيقظ في الثالثة ليلاً ليس مريضاً بل على الطراز القديم.',
      ),
      DialogueLine(
        'Wissenschaftsredakteur',
        'Und die Schlafmedizinerin Dr. Noor? Sie ärgert sich über Leute, die ihren Schlaf mit Uhren vermessen. Sie habe Patienten, die ausgeruht aufwachen, auf die Anzeige schauen und sich daraufhin müde fühlen. Ihr Rezept: das Ding in die Schublade legen.',
        'وطبيبة النوم د. نور؟ تغضب من الذين يقيسون نومهم بالساعات. لديها مرضى يستيقظون مرتاحين، ثم ينظرون إلى الشاشة فيشعرون بالتعب. ووصفتها: ضعوا هذا الشيء في الدرج.',
      ),
      DialogueLine(
        'Wissenschaftsredakteur',
        'Und ich? Ich habe alle drei Ratschläge befolgt, um drei Uhr nachts den Nachbarn besucht und kann nur sagen: Er war davon nicht begeistert.',
        'وأنا؟ اتّبعت النصائح الثلاث، وزرت الجار في الثالثة ليلاً، ولا يسعني إلا أن أقول: لم يكن متحمّساً لذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Person rät, auf Messgeräte zu verzichten.',
        options: ['Dr. Amsel', 'Prof. Quandt', 'Dr. Noor'],
        answer: 2,
        explanation: '[[das Ding in die Schublade legen]]: تقصد الساعات التي تقيس النوم.',
      ),
      ListeningQuestion(
        'Diese Person hält nächtliches Aufwachen für normal.',
        options: ['Dr. Amsel', 'Prof. Quandt', 'Dr. Noor'],
        answer: 1,
        explanation: '[[sei also nicht krank, sondern altmodisch]]: الناس كانوا ينامون على مرحلتين.',
      ),
      ListeningQuestion(
        'Diese Person warnt vor beruflichen Nachrichten am Abend.',
        options: ['Dr. Amsel', 'Prof. Quandt', 'Dr. Noor'],
        answer: 0,
        explanation: '[[Wer um elf noch eine Mail vom Chef lese]]: المحتوى يوقظ أكثر من الضوء.',
      ),
      ListeningQuestion(
        'Diese Person begründet ihre Ansicht mit der Vergangenheit.',
        options: ['Dr. Amsel', 'Prof. Quandt', 'Dr. Noor'],
        answer: 1,
        explanation:
            '[[eine Erfindung der Industriezeit]]: يتحدّث عن عادات قديمة.',
      ),
      ListeningQuestion(
        'Laut dieser Person kann eine Information erst müde machen.',
        options: ['Dr. Amsel', 'Prof. Quandt', 'Dr. Noor'],
        answer: 2,
        explanation: '[[auf die Anzeige schauen und sich daraufhin müde fühlen]]: مع أنهم استيقظوا مرتاحين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-22',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Krisenverhandlerin',
    title: 'مقابلة مع مفاوضة في الأزمات',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Adler, wenn sich jemand verbarrikadiert und droht, ruft die Polizei Sie. Was sagen Sie als Erstes?',
        'سيدة آدلر، عندما يتحصّن أحد ويهدّد تتّصل بك الشرطة. ماذا تقولين أولاً؟',
      ),
      DialogueLine(
        'Frau Adler',
        'Meinen Vornamen, und dann möglichst wenig. In Filmen wird ununterbrochen geredet. Tatsächlich besteht meine Arbeit zu achtzig Prozent aus Zuhören. Der Mensch am anderen Ende hat meist seit Monaten niemanden gehabt, der ihn ausreden ließ.',
        'اسمي الأول، ثم أقلّ ما يمكن. في الأفلام يتكلّمون بلا انقطاع. والحقيقة أن عملي ثمانون في المئة منه إصغاء. والشخص على الطرف الآخر لم يجد غالباً منذ شهور من يتركه يكمل كلامه.',
      ),
      DialogueLine(
        'Moderator',
        'Machen Sie Versprechen, die Sie nicht halten können?',
        'هل تعدين بما لا تستطيعين الوفاء به؟',
      ),
      DialogueLine(
        'Frau Adler',
        'Nie, und zwar nicht aus Edelmut. Eine einzige aufgedeckte Lüge, und Sie können nach Hause gehen. Wenn jemand freien Abzug fordert, sage ich: Das wird nicht geschehen. Worüber wir reden können, ist, wie Sie heil herauskommen.',
        'أبداً، وليس عن نبل. كذبة واحدة تُكشف وتستطيع أن تعود إلى بيتك. إذا طالب أحد بالخروج حرّاً أقول: هذا لن يحدث. ما يمكننا الحديث عنه هو كيف تخرج سالماً.',
      ),
      DialogueLine(
        'Moderator',
        'Wie gehen Sie mit Fällen um, die schlecht ausgehen?',
        'كيف تتعاملين مع الحالات التي تنتهي نهاية سيّئة؟',
      ),
      DialogueLine(
        'Frau Adler',
        'Es waren zwei in neunzehn Jahren. Ich kenne die Uhrzeit, das Wetter, den letzten Satz. Man darf das nicht wegschieben, man muss ihm einen Platz geben. Im Team besprechen wir jeden Einsatz, auch die gelungenen.',
        'كانتا حالتين في تسع عشرة سنة. أعرف الساعة والطقس والجملة الأخيرة. لا يجوز إبعاد ذلك، بل يجب أن نعطيه مكاناً. ونناقش في الفريق كل مهمّة، حتى الناجحة.',
      ),
      DialogueLine(
        'Moderator',
        'Hilft Ihnen das Gelernte auch privat?',
        'هل يفيدك ما تعلّمته في حياتك الخاصّة أيضاً؟',
      ),
      DialogueLine(
        'Frau Adler',
        'Fragen Sie das meine Söhne! Sie behaupten, man könne mit mir nicht streiten, weil ich ständig zusammenfasse, was sie gerade gesagt haben. Der Jüngere nennt es unfaire Methoden.',
        'اسأل ابنيّ عن ذلك! يقولان إن الشجار معي مستحيل لأني ألخّص دائماً ما قالاه للتوّ. والأصغر يسمّي ذلك أساليب غير عادلة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Frau Adler redet während eines Einsatzes die meiste Zeit selbst.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[zu achtzig Prozent aus Zuhören]]: الأفلام تعطي صورة خاطئة.',
      ),
      ListeningQuestion(
        'Sie bleibt ehrlich, weil Lügen ihre Arbeit unmöglich machen würden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Eine einzige aufgedeckte Lüge, und Sie können nach Hause gehen]]: فالثقة تضيع.',
      ),
      ListeningQuestion(
        'Für diese Tätigkeit hat sie Psychologie studiert.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تذكر شيئاً عن دراستها.',
      ),
      ListeningQuestion(
        'Nur misslungene Einsätze werden im Team nachbesprochen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[besprechen wir jeden Einsatz, auch die gelungenen]]: كل المهامّ بلا استثناء.',
      ),
      ListeningQuestion(
        'Zu Hause wendet sie ihre Gesprächstechnik ebenfalls an.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[weil ich ständig zusammenfasse, was sie gerade gesagt haben]]: ابنها الأصغر يعدّ ذلك غير عادل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-23',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Schreiben mit der Maschine',
    title: 'نقاش: كتابة الروايات بالذكاء الاصطناعي',
    lines: [
      DialogueLine(
        'Frau Marten',
        'Sina Marten, ich schreibe Kriminalromane. Meine letzten beiden sind mithilfe eines Programms entstanden, und das steht auch vorn im Buch. Es liefert mir Einfälle, Sätze übernehme ich keine.',
        'زينا مارتن، أكتب روايات بوليسية. روايتاي الأخيرتان كُتبتا بمساعدة برنامج، وهذا مكتوب في أول الكتاب أيضاً. يعطيني أفكاراً، أما الجمل فلا آخذ منها شيئاً.',
      ),
      DialogueLine(
        'Herr Okoye',
        'Chidi Okoye, Lyriker und Übersetzer. Ihre Offenheit schätze ich, die ist selten. Trotzdem: Diese Programme sind mit den Büchern von Tausenden Kollegen gefüttert worden, die niemand gefragt hat. Meine waren auch darunter.',
        'تشيدي أوكويي، شاعر ومترجم. أقدّر صراحتك فهي نادرة. ومع ذلك: غُذّيت هذه البرامج بكتب آلاف الزملاء الذين لم يسألهم أحد. وكانت كتبي بينها أيضاً.',
      ),
      DialogueLine(
        'Frau Marten',
        'Das ist unrecht, und dafür müsste gezahlt werden, ohne Wenn und Aber. Ich habe die entsprechende Klage selbst unterschrieben, auch wenn das zunächst widersprüchlich klingt.',
        'هذا ظلم، ويجب الدفع مقابله بلا أيّ تحفّظ. وقد وقّعت الدعوى المتعلّقة به بنفسي، وإن بدا ذلك متناقضاً في البداية.',
      ),
      DialogueLine(
        'Herr Okoye',
        'Das überrascht mich angenehm. In der Vergütungsfrage stehen wir also auf derselben Seite. Was mich darüber hinaus umtreibt, ist die Gleichförmigkeit: Solche Systeme schlagen stets das Wahrscheinliche vor. Literatur beginnt für mich beim Unwahrscheinlichen.',
        'هذا يفاجئني مفاجأة سارّة. فنحن إذن في صفّ واحد في مسألة الأجر. وما يشغلني فوق ذلك هو التشابه: هذه الأنظمة تقترح دائماً الأكثر احتمالاً. والأدب عندي يبدأ من غير المحتمل.',
      ),
      DialogueLine(
        'Frau Marten',
        'Genau so benutze ich es, nur umgekehrt! Ich lasse mir zehn Täter vorschlagen und streiche sie alle. Was übrig bleibt, hat noch kein Leser erwartet.',
        'هكذا أستعمله بالضبط، لكن بالعكس! أطلب منه عشرة جناة وأشطبهم كلّهم. وما يبقى لم يتوقّعه أيّ قارئ بعد.',
      ),
      DialogueLine(
        'Herr Okoye',
        'Das ist raffiniert, zugegeben. Fürs Gedicht taugt es freilich nicht. Dort entsteht der Gedanke, während man um ein Wort ringt. Nimmt man mir das Ringen ab, bleibt nichts zu sagen.',
        'هذا ذكاء، أعترف. لكنه لا يصلح للقصيدة. هناك تنشأ الفكرة ونحن نصارع من أجل كلمة. وإذا أُخذ منّي هذا الصراع لم يبقَ ما يُقال.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie geht Frau Marten mit der Hilfe des Programms um?',
        options: [
          'Sie macht sie öffentlich.',
          'Sie verschweigt sie.',
          'Sie bereut sie.',
        ],
        answer: 0,
        explanation: '[[das steht auch vorn im Buch]]: هو يقدّر هذه الصراحة.',
      ),
      ListeningQuestion(
        'Was wirft Herr Okoye den Herstellern vor?',
        options: [
          'Ihre Programme sind zu teuer.',
          'Sie haben Texte ohne Erlaubnis benutzt.',
          'Sie verkaufen Bücher.',
        ],
        answer: 1,
        explanation: '[[die niemand gefragt hat]]: وكانت كتبه بينها.',
      ),
      ListeningQuestion(
        'Warum wirkt Frau Martens Verhalten widersprüchlich?',
        options: [
          'Sie schreibt keine Krimis mehr.',
          'Sie lehnt Klagen ab.',
          'Sie nutzt das Programm und klagt trotzdem.',
        ],
        answer: 2,
        explanation: '[[Ich habe die entsprechende Klage selbst unterschrieben]]: تطالب بالدفع للمؤلّفين.',
      ),
      ListeningQuestion(
        'Wozu verwendet sie die Vorschläge?',
        options: [
          'Um Naheliegendes auszuschließen.',
          'Um schneller fertig zu werden.',
          'Um ihren Stil zu verbessern.',
        ],
        answer: 0,
        explanation: '[[Ich lasse mir zehn Täter vorschlagen und streiche sie alle]]: تبقى الفكرة غير المتوقّعة.',
      ),
      ListeningQuestion(
        'Was ist für Herrn Okoye beim Dichten wesentlich?',
        options: [
          'Ein reicher Wortschatz.',
          'Die Mühe der Suche.',
          'Die Reaktion der Leser.',
        ],
        answer: 1,
        explanation: '[[entsteht der Gedanke, während man um ein Wort ringt]]: [[ringen um]] يعني يصارع من أجل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-24',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Was Karten verschweigen',
    title: 'محاضرة: ما تخفيه الخرائط',
    lines: [
      DialogueLine(
        'Geografin',
        'Ich begrüße Sie zur dritten Sitzung. Auf der Weltkarte, die in den meisten Klassenzimmern hängt, sieht Grönland so groß aus wie Afrika. In Wirklichkeit passt es vierzehnmal hinein. Hat da jemand geschlampt?',
        'أرحّب بكم في الجلسة الثالثة. على خريطة العالم المعلّقة في أغلب الصفوف تبدو غرينلاند بحجم أفريقيا. والحقيقة أن أفريقيا تتّسع لها أربع عشرة مرّة. هل أهمل أحد عمله؟',
      ),
      DialogueLine(
        'Geografin',
        'Keineswegs. Gerhard Mercator zeichnete 1569 für Seeleute. Sie brauchten Winkel, die stimmen, damit das Schiff ankommt, und dafür nahm er verzerrte Flächen in Kauf. Jede Karte opfert etwas, denn eine Kugel lässt sich nicht glatt bügeln.',
        'أبداً. رسم غيرهارد مركاتور سنة 1569 للبحّارة. كانوا يحتاجون إلى زوايا صحيحة حتى تصل السفينة، فقبل مقابل ذلك بمساحات مشوّهة. كل خريطة تضحّي بشيء، فالكرة لا يمكن كيّها لتصير مسطّحة.',
      ),
      DialogueLine(
        'Geografin',
        'Problematisch wurde es, als man die Seekarte zum Weltbild machte. Generationen von Schülern haben Europa in der Mitte gesehen, groß und oben. Dass Norden oben liegt, ist übrigens reine Vereinbarung. Arabische Karten des Mittelalters waren nach Süden ausgerichtet.',
        'وصار الأمر مشكلة حين حوّلوا الخريطة البحرية إلى صورة للعالم. رأت أجيال من التلاميذ أوروبا في الوسط، كبيرة وفي الأعلى. وكون الشمال في الأعلى مجرّد اتّفاق. فالخرائط العربية في العصور الوسطى كانت موجّهة نحو الجنوب.',
      ),
      DialogueLine(
        'Geografin',
        'Noch aufschlussreicher ist, was fehlt. Auf Stadtplänen aus Nairobi klaffte jahrzehntelang ein grauer Fleck, beschriftet mit „Wald“. Dort lebten zweihunderttausend Menschen in Hütten. Was nicht verzeichnet ist, bekommt weder Wasser noch Müllabfuhr.',
        'والأكثر دلالة هو ما ينقص. ظلّت على خرائط نيروبي عقوداً بقعة رمادية كُتب عليها «غابة». وكان يعيش هناك مئتا ألف إنسان في أكواخ. وما لا يُدوَّن على الخريطة لا يحصل على ماء ولا على جمع للقمامة.',
      ),
      DialogueLine(
        'Geografin',
        '2009 liefen Jugendliche mit einfachen Geräten durch die Gassen und zeichneten jede Latrine, jede Schule ein. Mit diesem Plan gingen sie zur Verwaltung. Sie sehen: Wer zeichnet, der bestimmt mit, was wirklich ist.',
        'في سنة 2009 مشى شباب بأجهزة بسيطة في الأزقّة وسجّلوا كل مرحاض وكل مدرسة. ثم ذهبوا بهذه الخريطة إلى الإدارة. ترون إذن: من يرسم يشارك في تحديد ما هو حقيقي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum sind die Flächen auf Mercators Karte falsch?',
        options: [
          'Er kannte Afrika nicht.',
          'Ihm waren richtige Winkel wichtiger.',
          'Er arbeitete ungenau.',
        ],
        answer: 1,
        explanation:
            '[[dafür nahm er verzerrte Flächen in Kauf]]: رسمها للبحّارة.',
      ),
      ListeningQuestion(
        'Was kritisiert die Referentin?',
        options: [
          'Dass Seeleute die Karte benutzten.',
          'Dass die Karte veraltet ist.',
          'Dass sie als allgemeines Bild der Welt diente.',
        ],
        answer: 2,
        explanation: '[[als man die Seekarte zum Weltbild machte]]: فبدت أوروبا كبيرة وفي الوسط.',
      ),
      ListeningQuestion(
        'Was sagt sie über die Lage des Nordens?',
        options: [
          'Sie ist willkürlich festgelegt.',
          'Sie ergibt sich aus der Natur.',
          'Sie stammt aus arabischen Karten.',
        ],
        answer: 0,
        explanation: '[[ist übrigens reine Vereinbarung]]: خرائط أخرى كانت موجّهة إلى الجنوب.',
      ),
      ListeningQuestion(
        'Was war auf den Plänen von Nairobi falsch?',
        options: [
          'Es gab zu viele Straßen.',
          'Ein bewohntes Gebiet war als unbewohnt dargestellt.',
          'Ein Wald war nicht eingezeichnet.',
        ],
        answer: 1,
        explanation: '[[Dort lebten zweihunderttausend Menschen in Hütten]]: كُتب على المكان «غابة».',
      ),
      ListeningQuestion(
        'Was erreichten die Jugendlichen?',
        options: [
          'Sie bauten eine Schule.',
          'Sie verkauften ihre Karte.',
          'Sie machten ihr Viertel sichtbar.',
        ],
        answer: 2,
        explanation: '[[zeichneten jede Latrine, jede Schule ein]]: ثم ذهبوا بالخريطة إلى الإدارة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-25',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Filme über Familien',
    title: 'بودكاست: ثلاثة أفلام عن العائلة',
    lines: [
      DialogueLine(
        'Filmkritikerin',
        'Guten Abend bei „Reihe sieben“. Kurz vor den Feiertagen empfehle ich drei Filme über Familien. Vorweg: In keinem davon wird unter dem Weihnachtsbaum gesungen.',
        'مساء الخير في «الصفّ السابع». قبيل الأعياد أوصيكم بثلاثة أفلام عن العائلة. وأقول مسبقاً: لا أحد يغنّي تحت شجرة الميلاد في أيّ منها.',
      ),
      DialogueLine(
        'Filmkritikerin',
        '„Das Erbe der Tanten“ ist eine Komödie, zumindest eine Stunde lang. Vier Geschwister räumen eine Villa und streiten um eine hässliche Vase. Als sie zerbricht, fällt ein Brief heraus, und der Ton kippt so jäh, dass im Saal niemand mehr raschelte.',
        '«ميراث العمّات» فيلم كوميدي، مدّة ساعة على الأقلّ. أربعة إخوة يفرغون فيلا ويتشاجرون على مزهرية قبيحة. وعندما تنكسر تسقط منها رسالة، وتنقلب النبرة فجأة إلى حدّ أن أحداً في القاعة لم يعد يتحرّك.',
      ),
      DialogueLine(
        'Filmkritikerin',
        '„Nachtschicht“ kommt fast ohne Worte aus. Eine Mutter arbeitet nachts, ihr Sohn tagsüber, sie begegnen sich nur über Zettel am Kühlschrank. Der Regisseur hat das bei sich zu Hause so erlebt. Gedreht wurde mit Laien, und gerade deshalb glaubt man ihnen jeden Blick.',
        '«وردية الليل» يكاد يستغني عن الكلام. أمّ تعمل ليلاً وابنها نهاراً، ولا يلتقيان إلا عبر أوراق على الثلّاجة. عاش المخرج ذلك في بيته هكذا. وصُوّر الفيلم مع ممثّلين هواة، ولهذا بالذات نصدّق كل نظرة منهم.',
      ),
      DialogueLine(
        'Filmkritikerin',
        'Schließlich „Haus auf Rädern“, ein Dokumentarfilm. Ein Paar zieht mit fünf Kindern in einen Bus. Schöne Landschaften, gewiss, doch als die älteste Tochter vor laufender Kamera um eine Zimmertür bittet, blendet die Regie weg. An dieser Stelle hätte der Film beginnen müssen.',
        'وأخيراً «بيت على عجلات»، فيلم وثائقي. زوجان ينتقلان مع خمسة أطفال إلى حافلة. مناظر جميلة طبعاً، لكن حين تطلب البنت الكبرى أمام الكاميرا باباً لغرفة تحوّل المخرج المشهد. من هنا بالذات كان يجب أن يبدأ الفيلم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier weicht der Film einem Konflikt aus.',
        options: ['Das Erbe der Tanten', 'Nachtschicht', 'Haus auf Rädern'],
        answer: 2,
        explanation: '[[blendet die Regie weg]]: حين تطلب البنت باباً لغرفتها.',
      ),
      ListeningQuestion(
        'Hier ändert sich die Stimmung plötzlich.',
        options: ['Das Erbe der Tanten', 'Nachtschicht', 'Haus auf Rädern'],
        answer: 0,
        explanation: '[[der Ton kippt so jäh]]: [[jäh]] يعني فجأة وبقوّة.',
      ),
      ListeningQuestion(
        'Hier spielen keine Berufsschauspieler.',
        options: ['Das Erbe der Tanten', 'Nachtschicht', 'Haus auf Rädern'],
        answer: 1,
        explanation: '[[Gedreht wurde mit Laien]]: [[Laie]] هو غير المحترف.',
      ),
      ListeningQuestion(
        'Der Film verarbeitet eigene Erfahrungen des Regisseurs.',
        options: ['Das Erbe der Tanten', 'Nachtschicht', 'Haus auf Rädern'],
        answer: 1,
        explanation: '[[Der Regisseur hat das bei sich zu Hause so erlebt]]: أمّ في الليل وابن في النهار.',
      ),
      ListeningQuestion(
        'Ein Gegenstand löst die Wende der Handlung aus.',
        options: ['Das Erbe der Tanten', 'Nachtschicht', 'Haus auf Rädern'],
        answer: 0,
        explanation: '[[Als sie zerbricht, fällt ein Brief heraus]]: المزهرية التي تشاجروا عليها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-26',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Saatgutbewahrer',
    title: 'مقابلة مع حارس البذور',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Brandl, in Ihrem Keller lagern dreitausend Gläser mit Samen. Was unterscheidet das von einer Briefmarkensammlung?',
        'سيد براندل، في قبوك ثلاثة آلاف مرطبان من البذور. ما الفرق بين ذلك وبين جمع الطوابع؟',
      ),
      DialogueLine(
        'Herr Brandl',
        'Briefmarken bleiben, wie sie sind. Samen verlieren ihre Keimkraft. Bohnen halten vier Jahre, Pastinaken kaum eines. Ich muss also ständig aussäen, ernten, trocknen. Es ist eher eine Kinderkrippe als ein Museum.',
        'الطوابع تبقى كما هي. أما البذور فتفقد قدرتها على الإنبات. الفاصولياء تصمد أربع سنوات، والجزر الأبيض سنة بالكاد. فعليّ إذن أن أزرع وأحصد وأجفّف باستمرار. هي أقرب إلى حضانة أطفال منها إلى متحف.',
      ),
      DialogueLine(
        'Moderatorin',
        'Im Supermarkt gibt es doch reichlich Gemüse. Wozu die Mühe?',
        'في السوبرماركت خضار وفيرة. فلماذا هذا العناء؟',
      ),
      DialogueLine(
        'Herr Brandl',
        'Reichlich, aber immer dieselben. Um 1900 kannte man hier über hundert Apfelsorten, im Handel sind heute sechs. Kommt ein neuer Pilz, trifft er alle auf einmal. Vielfalt ist keine Nostalgie, sondern eine Versicherung.',
        'وفيرة لكنها هي نفسها دائماً. حوالي سنة 1900 عرف الناس هنا أكثر من مئة صنف من التفّاح، وفي الأسواق اليوم ستّة. وإذا جاء فطر جديد أصابها كلّها دفعة واحدة. التنوّع ليس حنيناً إلى الماضي بل تأمين.',
      ),
      DialogueLine(
        'Moderatorin',
        'Dürfen Sie Ihre Samen überhaupt verkaufen?',
        'وهل يُسمح لك أصلاً ببيع بذورك؟',
      ),
      DialogueLine(
        'Herr Brandl',
        'Verkauft werden dürfen lange Zeit nur amtlich zugelassene Sorten. Die Zulassung kostet mehr, als ich in zehn Jahren einnehme. Deshalb verschenke ich, und die Leute legen etwas in die Kaffeedose. Rechtlich ist das, sagen wir, hellgrau.',
        'لا يجوز منذ زمن طويل أن تُباع إلا أصناف مرخّصة رسمياً. والترخيص يكلّف أكثر ممّا أكسبه في عشر سنوات. لذلك أهدي البذور، والناس يضعون شيئاً في علبة القهوة. وهذا قانونياً، لنقل، رمادي فاتح.',
      ),
      DialogueLine(
        'Moderatorin',
        'Welches Glas würden Sie bei einem Brand retten?',
        'أيّ مرطبان تنقذه لو شبّ حريق؟',
      ),
      DialogueLine(
        'Herr Brandl',
        'Eine schwarze Bohne. Eine Frau brachte sie 1944 eingenäht im Mantelsaum aus Ostpreußen mit. Ihre Enkelin baut sie inzwischen in Kanada an. Falls hier alles verbrennt, rufe ich dort an.',
        'فاصولياء سوداء. أحضرتها امرأة سنة 1944 مخيطة في حاشية معطفها من بروسيا الشرقية. وحفيدتها تزرعها الآن في كندا. فإذا احترق كل شيء هنا اتّصلت بها هناك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Alle Samen lassen sich gleich lange aufbewahren.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Bohnen halten vier Jahre, Pastinaken kaum eines]]: المدّة تختلف من نوع إلى آخر.',
      ),
      ListeningQuestion(
        'Viele Sorten schützen vor den Folgen neuer Krankheiten.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Vielfalt ist keine Nostalgie, sondern eine Versicherung]]: الفطر يصيب الأصناف المتشابهة كلّها.',
      ),
      ListeningQuestion(
        'Herr Brandl war früher Landwirt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر مهنته السابقة في أيّ جواب.',
      ),
      ListeningQuestion(
        'Er hat für alle Sorten eine Zulassung beantragt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Die Zulassung kostet mehr, als ich in zehn Jahren einnehme]]: لذلك يهديها.',
      ),
      ListeningQuestion(
        'Seine wichtigste Bohne wächst auch in einem anderen Land.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Ihre Enkelin baut sie inzwischen in Kanada an]]: فلن تضيع إذا احترق القبو.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-27',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Sollen Eltern Handydaten ihrer Kinder lesen?',
    title: 'نقاش: هل يراقب الأهل هواتف أولادهم؟',
    lines: [
      DialogueLine(
        'Frau Brückner',
        'Dagmar Brückner, Kriminalkommissarin. Ich ermittle gegen Erwachsene, die sich im Netz als Zwölfjährige ausgeben. Seither weiß ich bei meiner Tochter, wo sie ist und mit wem sie schreibt. Sie weiß, dass ich es weiß.',
        'داغمار بروكنر، مفتّشة في الشرطة الجنائية. أحقّق مع راشدين ينتحلون على الشبكة صفة أطفال في الثانية عشرة. ومنذ ذلك الحين أعرف أين ابنتي ومع من تتراسل. وهي تعرف أني أعرف.',
      ),
      DialogueLine(
        'Herr Salim',
        'Tarek Salim, Kinderpsychologe. Dass sie es weiß, macht einen gewaltigen Unterschied. Zu mir kommen Jugendliche, die zufällig entdeckt haben, dass ihre Eltern jahrelang heimlich mitgelesen haben. Das heilt schlecht.',
        'طارق سليم، طبيب نفس أطفال. كونها تعرف ذلك يصنع فرقاً هائلاً. يأتي إليّ مراهقون اكتشفوا صدفة أن أهلهم كانوا يقرؤون رسائلهم سرّاً سنوات. وهذا جرح يلتئم بصعوبة.',
      ),
      DialogueLine(
        'Frau Brückner',
        'Heimlichkeit lehne ich ebenso ab. Aber ohne Kontrolle hätten wir voriges Jahr einen Mann nicht gefasst. Eine aufmerksame Mutter hatte stutzig gemacht, dass der angebliche Schulfreund nie telefonieren wollte.',
        'السرّية أرفضها أنا أيضاً. لكن لولا المراقبة لما أمسكنا رجلاً في السنة الماضية. أثار شكّ أمّ منتبهة أن زميل المدرسة المزعوم لم يرد أبداً أن يتكلّم بالهاتف.',
      ),
      DialogueLine(
        'Herr Salim',
        'Bemerkt hat sie es, weil das Kind ihr davon erzählte, vermute ich. Genau das meine ich. Wer weiß, dass er zu Hause keinen Ärger bekommt, meldet sich früher als jede App.',
        'أظنّ أنها لاحظت ذلك لأن الطفل حكى لها. هذا بالضبط ما أقصده. من يعرف أنه لن يُوبَّخ في البيت ينبّه أبكر من أيّ تطبيق.',
      ),
      DialogueLine(
        'Frau Brückner',
        'In dem Fall stimmt das tatsächlich. Dennoch: Mit neun kann ein Kind die Gefahr nicht einschätzen, mit fünfzehn schon eher. Ich nehme die Kontrolle jedes Jahr ein Stück zurück.',
        'في هذه الحالة هذا صحيح فعلاً. ومع ذلك: في التاسعة لا يستطيع الطفل تقدير الخطر، وفي الخامسة عشرة يستطيع أكثر. أنا أخفّف المراقبة قليلاً كل سنة.',
      ),
      DialogueLine(
        'Herr Salim',
        'Ein solcher Fahrplan, offen besprochen, wäre auch mein Rat. Und Eltern könnten ruhig damit anfangen, ihr eigenes Telefon beim Essen wegzulegen.',
        'خطّة كهذه تُناقَش بصراحة هي نصيحتي أيضاً. ويمكن للأهل أن يبدؤوا بوضع هواتفهم هم جانباً وقت الأكل.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie kontrolliert Frau Brückner ihre Tochter?',
        options: [
          'Ohne deren Wissen.',
          'Mit deren Wissen.',
          'Nur an Wochenenden.',
        ],
        answer: 1,
        explanation:
            '[[Sie weiß, dass ich es weiß]]: هو يرى أن هذا يصنع فرقاً كبيراً.',
      ),
      ListeningQuestion(
        'Welche Erfahrung macht Herr Salim in seiner Praxis?',
        options: [
          'Heimliches Lesen verletzt Kinder nachhaltig.',
          'Kinder lügen häufig.',
          'Eltern fragen zu spät um Rat.',
        ],
        answer: 0,
        explanation: '[[Das heilt schlecht]]: يقصد القراءة السرّية سنوات.',
      ),
      ListeningQuestion(
        'Was machte die Mutter misstrauisch?',
        options: [
          'Das Alter des Freundes.',
          'Viele Anrufe in der Nacht.',
          'Der Freund vermied Telefongespräche.',
        ],
        answer: 2,
        explanation: '[[nie telefonieren wollte]]: كان راشداً في الحقيقة.',
      ),
      ListeningQuestion(
        'Was schützt Kinder laut Herrn Salim am besten?',
        options: [
          'Eine gute App.',
          'Vertrauen zu den Eltern.',
          'Ein Verbot des Telefons.',
        ],
        answer: 1,
        explanation:
            '[[meldet sich früher als jede App]]: من لا يخاف التوبيخ يحكي.',
      ),
      ListeningQuestion(
        'Welche Regel befürworten beide?',
        options: [
          'Kinder sollen erst mit fünfzehn ein Telefon haben.',
          'Die Kontrolle soll gleich bleiben.',
          'Die Kontrolle soll mit dem Alter abnehmen.',
        ],
        answer: 2,
        explanation: '[[jedes Jahr ein Stück zurück … wäre auch mein Rat]]: مع نقاش صريح.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-28',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum wir Fremden vertrauen',
    title: 'محاضرة: لماذا نثق بالغرباء',
    lines: [
      DialogueLine(
        'Soziologe',
        'Liebe Studierende, bevor Sie heute hier saßen, haben Sie Ihr Leben mehrfach Unbekannten anvertraut: dem Busfahrer, der Bäckerin, dem Statiker dieses Saals. Aufgefallen ist es Ihnen vermutlich nicht.',
        'أعزّائي الطلاب، قبل أن تجلسوا هنا اليوم ائتمنتم غرباء على حياتكم عدّة مرّات: سائق الحافلة والخبّازة والمهندس الذي حسب متانة هذه القاعة. وعلى الأرجح لم تلاحظوا ذلك.',
      ),
      DialogueLine(
        'Soziologe',
        'Der Soziologe Luhmann nannte Vertrauen ein Mittel, Komplexität zu verringern. Müssten wir jede Brücke selbst prüfen, kämen wir morgens nicht aus dem Haus. Vertrauen ist demnach weniger Tugend als Zeitersparnis.',
        'سمّى عالم الاجتماع لومان الثقة وسيلة لتقليل التعقيد. فلو كان علينا أن نفحص كل جسر بأنفسنا لما خرجنا من البيت صباحاً. فالثقة إذن ليست فضيلة بقدر ما هي توفير للوقت.',
      ),
      DialogueLine(
        'Soziologe',
        'Um sie zu messen, verloren Forscher in vierzig Ländern Geldbörsen, absichtlich natürlich. Die Erwartung war klar: Je mehr Geld darin, desto seltener kommt sie zurück. Das Gegenteil traf ein. Mit wachsender Summe stieg die Ehrlichkeit.',
        'ولقياسها أضاع باحثون في أربعين بلداً محافظ نقود، عمداً بالطبع. كان المتوقّع واضحاً: كلّما زاد المال فيها قلّت عودتها. فحدث العكس. مع ازدياد المبلغ ارتفعت الأمانة.',
      ),
      DialogueLine(
        'Soziologe',
        'Wie ist das zu deuten? Die Finder wollten sich offenbar nicht als Diebe fühlen. Bei fünf Euro lässt sich das Gewissen überreden, bei hundert nicht mehr. Unser Selbstbild bewacht uns besser als jede Kamera.',
        'كيف نفسّر ذلك؟ يبدو أن من وجدوها لم يريدوا أن يشعروا بأنهم لصوص. بخمسة يورو يمكن إقناع الضمير، أما بمئة فلا. صورتنا عن أنفسنا تحرسنا أفضل من أيّ كاميرا.',
      ),
      DialogueLine(
        'Soziologe',
        'Unangenehm ist ein weiterer Befund: Fast überall unterschätzten die Befragten ihre Mitbürger erheblich. Wir leben also in einer anständigeren Gesellschaft, als wir glauben, und benehmen uns aus Misstrauen schlechter, als nötig wäre.',
        'وهناك نتيجة أخرى مزعجة: في كل مكان تقريباً قلّل المستجوَبون كثيراً من أمانة مواطنيهم. فنحن نعيش إذن في مجتمع أنزه ممّا نظنّ، ونتصرّف بسبب الشكّ أسوأ ممّا يلزم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was veranschaulicht der Einstieg?',
        options: [
          'Vertrauen geschieht oft unbewusst.',
          'Busfahren ist gefährlich.',
          'Studierende sind unaufmerksam.',
        ],
        answer: 0,
        explanation: '[[Aufgefallen ist es Ihnen vermutlich nicht]]: ائتمنوا غرباء على حياتهم.',
      ),
      ListeningQuestion(
        'Wozu dient Vertrauen nach Luhmann?',
        options: [
          'Es macht Menschen besser.',
          'Es vereinfacht das Leben.',
          'Es ersetzt Gesetze.',
        ],
        answer: 1,
        explanation: '[[ein Mittel, Komplexität zu verringern]]: لا نحتاج إلى فحص كل شيء.',
      ),
      ListeningQuestion(
        'Was ergab der Versuch mit den Geldbörsen?',
        options: [
          'Leere Börsen kamen häufiger zurück.',
          'Die Höhe der Summe spielte keine Rolle.',
          'Volle Börsen wurden öfter zurückgegeben.',
        ],
        answer: 2,
        explanation: '[[Mit wachsender Summe stieg die Ehrlichkeit]]: عكس ما كان متوقّعاً.',
      ),
      ListeningQuestion(
        'Wie erklärt er das Ergebnis?',
        options: [
          'Mit der Angst vor Strafe.',
          'Mit dem Wunsch, sich selbst achten zu können.',
          'Mit der Hoffnung auf Finderlohn.',
        ],
        answer: 1,
        explanation: '[[Unser Selbstbild bewacht uns besser als jede Kamera]]: لم يريدوا أن يشعروا بأنهم لصوص.',
      ),
      ListeningQuestion(
        'Was ist die Folge des übertriebenen Misstrauens?',
        options: [
          'Wir verhalten uns weniger anständig.',
          'Wir verlieren mehr Geld.',
          'Wir reisen seltener.',
        ],
        answer: 0,
        explanation: '[[benehmen uns aus Misstrauen schlechter, als nötig wäre]]: المجتمع أنزه ممّا نظنّ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-29',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Erfindungen, die scheiterten',
    title: 'بودكاست: ثلاثة اختراعات فشلت',
    lines: [
      DialogueLine(
        'Technikhistoriker',
        '„Knapp daneben“ heißt dieser Podcast, und er feiert das Misslingen. Drei Erfindungen habe ich heute im Gepäck, die eigentlich gut waren. Beinahe zumindest.',
        'اسم هذا البودكاست «أخطأ بقليل»، وهو يحتفل بالفشل. معي اليوم ثلاثة اختراعات كانت جيدة في الأصل. تقريباً على الأقلّ.',
      ),
      DialogueLine(
        'Technikhistoriker',
        'Nummer eins, das Lichttelefon von 1880. Alexander Bell übertrug Stimmen auf einem Sonnenstrahl, ohne Kabel, zweihundert Meter weit. Er hielt es für seine größte Leistung. Leider zieht manchmal eine Wolke auf. Hundert Jahre später griff die Glasfaser den Gedanken wieder auf.',
        'الأول: الهاتف الضوئي من سنة 1880. نقل ألكسندر بيل الأصوات على شعاع شمس بلا سلك مسافة مئتي متر. وعدّه أعظم إنجازاته. لكن للأسف تمرّ أحياناً سحابة. وبعد مئة سنة عادت الألياف الضوئية إلى الفكرة نفسها.',
      ),
      DialogueLine(
        'Technikhistoriker',
        'Nummer zwei, die Rohrpost für Menschen. In New York fuhr 1870 tatsächlich ein Wagen, der mit Luft durch einen Tunnel geblasen wurde. Vierhunderttausend zahlten für das Vergnügen. Dann brach die Börse ein, die Geldgeber zogen sich zurück, und man mauerte den Eingang zu.',
        'الثاني: البريد الأنبوبي للبشر. في نيويورك سارت سنة 1870 فعلاً عربة تُدفع بالهواء عبر نفق. دفع أربعمئة ألف شخص مقابل هذه المتعة. ثم انهارت البورصة وانسحب المموّلون وسُدّ المدخل بجدار.',
      ),
      DialogueLine(
        'Technikhistoriker',
        'Nummer drei, die Brille mit eingebauter Kamera, vor gut zehn Jahren auf dem Markt. Technisch einwandfrei. Nur wollte niemand mit jemandem Kaffee trinken, der einen dabei womöglich filmt. Wirte hängten Verbotsschilder auf, die Träger bekamen einen wenig schmeichelhaften Spitznamen.',
        'الثالث: النظّارة ذات الكاميرا المدمجة، نزلت إلى السوق قبل أكثر من عشر سنوات. تقنياً بلا عيب. لكن لم يرد أحد أن يشرب القهوة مع شخص قد يصوّره في الأثناء. علّق أصحاب المقاهي لافتات منع، وحصل مرتدوها على لقب غير لطيف.',
      ),
      DialogueLine(
        'Technikhistoriker',
        'Drei Fehlschläge, drei Ursachen: das Wetter, das Geld, die Mitmenschen. Am schwersten zu berechnen ist, wie immer, das Letzte.',
        'ثلاثة إخفاقات وثلاثة أسباب: الطقس والمال والناس من حولنا. والأصعب حساباً هو الأخير كالعادة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Erfindung scheiterte an der gesellschaftlichen Ablehnung.',
        options: ['Lichttelefon', 'Rohrpost', 'Brille'],
        answer: 2,
        explanation:
            '[[Wirte hängten Verbotsschilder auf]]: تقنياً كانت بلا عيب.',
      ),
      ListeningQuestion(
        'Der Erfinder war darauf besonders stolz.',
        options: ['Lichttelefon', 'Rohrpost', 'Brille'],
        answer: 0,
        explanation: '[[Er hielt es für seine größte Leistung]]: يقصد بيل.',
      ),
      ListeningQuestion(
        'Ein Ereignis in der Wirtschaft beendete das Projekt.',
        options: ['Lichttelefon', 'Rohrpost', 'Brille'],
        answer: 1,
        explanation: '[[Dann brach die Börse ein]]: فانسحب المموّلون.',
      ),
      ListeningQuestion(
        'Das Prinzip wurde später erneut genutzt.',
        options: ['Lichttelefon', 'Rohrpost', 'Brille'],
        answer: 0,
        explanation:
            '[[griff die Glasfaser den Gedanken wieder auf]]: بعد مئة سنة.',
      ),
      ListeningQuestion(
        'Beim Publikum war diese Erfindung zunächst beliebt.',
        options: ['Lichttelefon', 'Rohrpost', 'Brille'],
        answer: 1,
        explanation: '[[Vierhunderttausend zahlten für das Vergnügen]]: قبل أن يُسدّ المدخل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-30',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Schiedsrichterin',
    title: 'مقابلة مع حكمة كرة قدم',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Petrovic, Sie pfeifen seit zwölf Jahren Fußballspiele der Männer. Woran erkennt man eine gute Schiedsrichterin?',
        'سيدة بتروفيتش، تحكّمين منذ اثنتي عشرة سنة مباريات كرة القدم للرجال. كيف تُعرف الحكمة الجيدة؟',
      ),
      DialogueLine(
        'Frau Petrovic',
        'Daran, dass am Montag niemand über sie spricht. Ein Spiel hat rund dreihundert Entscheidungen. Liege ich zweimal daneben, war das statistisch hervorragend, für die Hälfte des Stadions aber ein Skandal.',
        'بأن لا أحد يتحدّث عنها يوم الاثنين. في المباراة حوالي ثلاثمئة قرار. وإذا أخطأت مرّتين فهذا إحصائياً ممتاز، لكنه فضيحة عند نصف الملعب.',
      ),
      DialogueLine(
        'Moderator',
        'Hat der Videobeweis Ihre Arbeit erleichtert?',
        'هل سهّلت تقنية الفيديو عملك؟',
      ),
      DialogueLine(
        'Frau Petrovic',
        'Gerechter ist es geworden, leichter nicht. Früher hatte ich einen Irrtum, und er gehörte mir. Heute warten sechzigtausend Menschen, während ich vor einem Bildschirm stehe und so tue, als hätte ich kein Herzklopfen.',
        'صار الأمر أعدل لا أسهل. كنت قديماً أخطئ والخطأ ملكي. واليوم ينتظر ستّون ألف شخص وأنا أقف أمام شاشة وأتظاهر بأن قلبي لا يخفق.',
      ),
      DialogueLine(
        'Moderator',
        'Wie reagieren die Spieler darauf, dass Sie eine Frau sind?',
        'كيف يتعامل اللاعبون مع كونك امرأة؟',
      ),
      DialogueLine(
        'Frau Petrovic',
        'Die Profis gar nicht mehr, die wollen eine klare Linie. Schlimm ist es ganz unten, auf den Dorfplätzen, und zwar nicht wegen der Spieler, sondern wegen der Väter am Rand. Dort verlieren wir jedes Jahr Hunderte junger Schiedsrichter.',
        'المحترفون لم يعودوا يتأثّرون بذلك إطلاقاً، فهم يريدون خطّاً واضحاً. السيّئ في الأسفل، في ملاعب القرى، وليس بسبب اللاعبين بل بسبب الآباء على الخطّ. هناك نخسر كل سنة مئات الحكّام الشباب.',
      ),
      DialogueLine('Moderator', 'Was wünschen Sie sich?', 'ماذا تتمنّين؟'),
      DialogueLine(
        'Frau Petrovic',
        'Dass jeder Fan einmal im Leben neunzig Minuten pfeifen muss. Danach wäre es in den Stadien bedeutend stiller.',
        'أن يحكّم كل مشجّع مرّة في حياته تسعين دقيقة. عندها ستصير الملاعب أهدأ بكثير.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Nach einem gut geleiteten Spiel wird über die Leitung kaum geredet.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[dass am Montag niemand über sie spricht]]: هذه علامة الجودة عندها.',
      ),
      ListeningQuestion(
        'Durch den Videobeweis ist sie entspannter geworden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Gerechter ist es geworden, leichter nicht]]: قلبها يخفق أمام الشاشة.',
      ),
      ListeningQuestion(
        'Sie hat früher selbst in einer Mannschaft gespielt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر هل لعبت كرة القدم من قبل.',
      ),
      ListeningQuestion(
        'Am schwierigsten ist die Lage im Amateurbereich.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Schlimm ist es ganz unten, auf den Dorfplätzen]]: بسبب الآباء على الخطّ.',
      ),
      ListeningQuestion(
        'Die Profispieler nehmen sie bis heute nicht ernst.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Die Profis gar nicht mehr, die wollen eine klare Linie]]: لم يعد ذلك يشغلهم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-31',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Muss man alles wissen wollen?',
    title: 'نقاش: الفحوص الجينية والحقّ في عدم المعرفة',
    lines: [
      DialogueLine(
        'Frau Lorenz',
        'Ich heiße Julia Lorenz. Meine Mutter starb an einer Erbkrankheit, mein Risiko beträgt fünfzig Prozent. Ein Test gäbe mir binnen zwei Wochen Gewissheit. Ich habe ihn nicht gemacht und werde ihn nicht machen.',
        'اسمي يوليا لورنتس. ماتت أمّي بمرض وراثي، واحتمال إصابتي خمسون في المئة. ويمكن لفحص أن يعطيني اليقين خلال أسبوعين. لم أجرِه ولن أجريه.',
      ),
      DialogueLine(
        'Herr Prof. Amari',
        'Nabil Amari, ich leite eine humangenetische Ambulanz. Frau Lorenz, Sie nehmen ein Recht in Anspruch, das ausdrücklich im Gesetz steht: das Recht auf Nichtwissen. Niemand darf Sie drängen, auch ich nicht.',
        'نبيل عمّاري، أدير عيادة للوراثة البشرية. سيدة لورنتس، أنت تمارسين حقّاً منصوصاً عليه صراحة في القانون: الحقّ في عدم المعرفة. ولا يجوز لأحد أن يضغط عليك، ولا حتى أنا.',
      ),
      DialogueLine(
        'Frau Lorenz',
        'Ein Freund meinte, das sei feige. Dabei gibt es keine Therapie. Was nützte mir das Ergebnis, außer dass ich beim Stolpern jedes Mal erschrecke? Das tue ich übrigens ohnehin schon.',
        'قال صديق إن ذلك جبن. مع أنه لا يوجد علاج. فبماذا تفيدني النتيجة إلا أن أفزع كلّما تعثّرت؟ وهذا يحدث لي أصلاً.',
      ),
      DialogueLine(
        'Herr Prof. Amari',
        'Feige ist das keineswegs. Bei manchen Erkrankungen, etwa erblichem Brustkrebs, rate ich allerdings eindringlich dazu, weil man vorbeugen kann. Es kommt darauf an, ob aus dem Wissen eine Handlung folgt.',
        'ليس ذلك جبناً أبداً. لكني في بعض الأمراض، كسرطان الثدي الوراثي، أنصح به بإلحاح لأن الوقاية ممكنة. المهمّ هو هل ينتج عن المعرفة فعل.',
      ),
      DialogueLine(
        'Frau Lorenz',
        'Da würde ich auch keine Sekunde zögern. Schwierig wird es mit meinem Bruder. Er will sich testen lassen, und wenn er strahlt oder schweigt, weiß ich womöglich mehr, als ich wollte.',
        'في تلك الحالة لن أتردّد أنا أيضاً ثانية واحدة. الصعب هو مع أخي. يريد أن يجري الفحص، وإذا أشرق وجهه أو صمت فقد أعرف أكثر ممّا أردت.',
      ),
      DialogueLine(
        'Herr Prof. Amari',
        'Das ist der wunde Punkt: Gene gehören nie nur einem allein. Wir laden deshalb Geschwister gemeinsam ein, bevor Blut abgenommen wird, und vereinbaren, worüber geredet und worüber geschwiegen wird.',
        'هذه هي النقطة المؤلمة: الجينات لا تخصّ شخصاً وحده أبداً. لذلك ندعو الإخوة معاً قبل أخذ الدم، ونتّفق على ما نتحدّث عنه وما نسكت عنه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum lässt sich Frau Lorenz nicht testen?',
        options: [
          'Der Test ist zu unsicher.',
          'Das Ergebnis würde ihr nichts nützen.',
          'Ihr Bruder ist dagegen.',
        ],
        answer: 1,
        explanation:
            '[[Dabei gibt es keine Therapie]]: لا علاج، فلا فائدة من النتيجة.',
      ),
      ListeningQuestion(
        'Was sagt der Professor zu ihrer Entscheidung?',
        options: [
          'Sie ist rechtlich geschützt.',
          'Sie ist unvernünftig.',
          'Sie ist selten.',
        ],
        answer: 0,
        explanation: '[[ein Recht in Anspruch, das ausdrücklich im Gesetz steht]]: هي تستعمل حقّها فقط.',
      ),
      ListeningQuestion(
        'Wann empfiehlt er einen Test?',
        options: [
          'Immer in der Schwangerschaft.',
          'Bei jeder Erbkrankheit.',
          'Wenn man danach etwas tun kann.',
        ],
        answer: 2,
        explanation: '[[ob aus dem Wissen eine Handlung folgt]]: مثل سرطان الثدي الوراثي.',
      ),
      ListeningQuestion(
        'Was befürchtet Frau Lorenz bei ihrem Bruder?',
        options: [
          'Sein Verhalten könnte ihr etwas verraten.',
          'Er könnte den Test ablehnen.',
          'Er könnte sie um Geld bitten.',
        ],
        answer: 0,
        explanation:
            '[[wenn er strahlt oder schweigt]]: قد تفهم النتيجة من وجهه.',
      ),
      ListeningQuestion(
        'Wie geht die Ambulanz mit Geschwistern um?',
        options: [
          'Sie testet beide gleichzeitig.',
          'Sie bespricht vorab Regeln mit ihnen.',
          'Sie trennt sie voneinander.',
        ],
        answer: 1,
        explanation:
            '[[worüber geredet und worüber geschwiegen wird]]: قبل أخذ الدم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-32',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Macht der Warteschlange',
    title: 'محاضرة: علم الطوابير',
    lines: [
      DialogueLine(
        'Mathematikerin',
        'Willkommen. Statistisch verbringen Sie etwa zwei Jahre Ihres Lebens damit, anzustehen. Es lohnt sich also, sich fünfzehn Minuten lang mit der Wissenschaft davon zu beschäftigen.',
        'أهلاً بكم. إحصائياً تقضون حوالي سنتين من حياتكم في الوقوف في الطوابير. فمن المفيد إذن أن ننشغل خمس عشرة دقيقة بعلمها.',
      ),
      DialogueLine(
        'Mathematikerin',
        'Begründet hat sie 1909 der Däne Erlang. Er sollte berechnen, wie viele Telefonleitungen Kopenhagen braucht. Seine Formeln stecken heute in jedem Krankenhausplan und in jedem Server.',
        'أسّسه الدنماركي إيرلانغ سنة 1909. كان عليه أن يحسب كم خطّ هاتف تحتاج إليه كوبنهاغن. وصيغه موجودة اليوم في كل خطّة مستشفى وفي كل خادم.',
      ),
      DialogueLine(
        'Mathematikerin',
        'Die wichtigste Erkenntnis widerspricht der Intuition. Ist ein Schalter zu achtzig Prozent ausgelastet, wartet man kurz. Bei fünfundneunzig Prozent wird die Schlange nicht etwas länger, sondern explodiert. Wer jede Leerlaufminute streicht, erzeugt Stau.',
        'وأهمّ نتيجة تخالف الحدس. إذا كان الشبّاك مشغولاً بنسبة ثمانين في المئة ننتظر قليلاً. وعند خمسة وتسعين في المئة لا يطول الطابور قليلاً بل ينفجر. من يلغي كل دقيقة فراغ يصنع الازدحام.',
      ),
      DialogueLine(
        'Mathematikerin',
        'Ebenso bemerkenswert ist die Psychologie. An einem Flughafen klagten Reisende über das Warten am Gepäckband. Man verlegte daraufhin die Ankunft ans andere Ende des Gebäudes. Nun liefen alle sechs Minuten länger, und die Beschwerden hörten auf.',
        'ولا يقلّ علم النفس إثارة. في أحد المطارات اشتكى المسافرون من الانتظار عند سير الأمتعة. فنُقل الوصول إلى الطرف الآخر من المبنى. فصار الجميع يمشون ستّ دقائق أكثر، وتوقّفت الشكاوى.',
      ),
      DialogueLine(
        'Mathematikerin',
        'Was uns zermürbt, ist demnach nicht die Dauer, sondern die Untätigkeit, und mehr noch die Ungerechtigkeit. Eine einzige Schlange für alle Kassen gilt als fair, auch wenn sie abschreckend lang aussieht. Niemand kann dort überholt werden.',
        'ما ينهكنا إذن ليس المدّة بل عدم الفعل، والأكثر منه الظلم. الطابور الواحد لكل الصناديق يُعدّ عادلاً وإن بدا طوله مخيفاً. فلا أحد يمكن أن يُتجاوَز فيه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Aufgabe hatte Erlang ursprünglich?',
        options: [
          'Kassen im Supermarkt zu planen.',
          'Den Bedarf an Telefonleitungen zu ermitteln.',
          'Krankenhäuser zu bauen.',
        ],
        answer: 1,
        explanation: '[[wie viele Telefonleitungen Kopenhagen braucht]]: وصيغه تُستعمل اليوم في كل مكان.',
      ),
      ListeningQuestion(
        'Was passiert bei sehr hoher Auslastung?',
        options: [
          'Die Wartezeit steigt sprunghaft.',
          'Die Schlange bleibt gleich.',
          'Die Arbeit wird effizienter.',
        ],
        answer: 0,
        explanation:
            '[[nicht etwas länger, sondern explodiert]]: لذلك يلزم وقت فراغ.',
      ),
      ListeningQuestion(
        'Wie löste der Flughafen sein Problem?',
        options: [
          'Er stellte mehr Personal ein.',
          'Die Koffer kamen schneller.',
          'Die Reisenden bekamen einen längeren Weg.',
        ],
        answer: 2,
        explanation: '[[Nun liefen alle sechs Minuten länger]]: المشي لا يُحسّ كأنه انتظار.',
      ),
      ListeningQuestion(
        'Was stört Wartende am meisten?',
        options: [
          'Die Länge der Schlange.',
          'Wenn es nicht gerecht zugeht.',
          'Der Lärm.',
        ],
        answer: 1,
        explanation:
            '[[mehr noch die Ungerechtigkeit]]: أكثر من المدّة وعدم الفعل.',
      ),
      ListeningQuestion(
        'Welchen Vorteil hat eine gemeinsame Schlange?',
        options: [
          'Sie wirkt kürzer.',
          'Sie braucht weniger Platz.',
          'Die Reihenfolge bleibt gewahrt.',
        ],
        answer: 2,
        explanation: '[[Niemand kann dort überholt werden]]: لذلك تُعدّ عادلة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-33',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Bibliotheken der Welt',
    title: 'بودكاست: ثلاث مكتبات في العالم',
    lines: [
      DialogueLine(
        'Gastgeberin',
        'Willkommen bei „Zwischen den Zeilen“! Eine Hörerin wollte wissen, welche Bibliotheken eine Reise lohnen. Ich habe drei ausgesucht, und keine davon steht im Reiseführer ganz vorn.',
        'أهلاً بكم في «بين السطور»! أرادت مستمعة أن تعرف أيّ المكتبات تستحقّ السفر. اخترت ثلاثاً، ولا واحدة منها في مقدّمة أدلّة السفر.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Die erste reist selbst. In den kolumbianischen Bergen lädt ein Lehrer zwei Esel mit Romanen voll und zieht samstags in Dörfer ohne Straße. Einmal wurde er überfallen. Da er kein Geld hatte, nahmen die Räuber einen Kochband mit. Er hofft bis heute, dass sie ihn benutzen.',
        'الأولى تسافر بنفسها. في جبال كولومبيا يحمّل معلّم حمارين بالروايات ويمضي أيام السبت إلى قرى بلا طريق. تعرّض مرّة للسطو. ولأنه لم يكن معه مال أخذ اللصوص كتاب طبخ. وما زال يأمل أنهم يستعملونه.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Die zweite steht genau auf einer Staatsgrenze, zwischen Kanada und den USA. Der Eingang liegt im einen Land, die meisten Regale befinden sich im anderen. Quer durch den Lesesaal verläuft ein schwarzer Klebestreifen. Familien, denen ein Visum fehlte, haben sich dort jahrelang zwischen den Büchern umarmt.',
        'الثانية تقوم تماماً على حدود دولتين، بين كندا والولايات المتحدة. المدخل في بلد وأغلب الرفوف في الآخر. ويمرّ عبر قاعة المطالعة شريط لاصق أسود. عائلات تنقصها التأشيرة تعانقت هناك سنوات بين الكتب.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Die dritte werden Sie nie von innen sehen, so leid es mir tut. In Norwegen pflanzt man seit 2014 einen Wald. Jedes Jahr gibt ein Autor ein Manuskript ab, das niemand kennt. Gedruckt werden alle erst 2114, auf dem Papier ebendieser Bäume.',
        'أما الثالثة فلن ترَوها من الداخل أبداً، ويؤسفني ذلك. في النرويج تُزرع غابة منذ 2014. وكل سنة يسلّم كاتب مخطوطة لا يعرفها أحد. ولن تُطبع كلّها إلا سنة 2114، على ورق هذه الأشجار نفسها.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Bibliothek ist für künftige Generationen gedacht.',
        options: ['Kolumbien', 'Grenzbibliothek', 'Norwegen'],
        answer: 2,
        explanation:
            '[[Gedruckt werden alle erst 2114]]: لا أحد يعرف المخطوطات اليوم.',
      ),
      ListeningQuestion(
        'Hier konnten sich getrennte Verwandte treffen.',
        options: ['Kolumbien', 'Grenzbibliothek', 'Norwegen'],
        answer: 1,
        explanation: '[[haben sich dort jahrelang zwischen den Büchern umarmt]]: عائلات بلا تأشيرة.',
      ),
      ListeningQuestion(
        'Hier wurde etwas gestohlen.',
        options: ['Kolumbien', 'Grenzbibliothek', 'Norwegen'],
        answer: 0,
        explanation: '[[nahmen die Räuber einen Kochband mit]]: لأن المعلّم لم يكن معه مال.',
      ),
      ListeningQuestion(
        'Diese Bibliothek kommt zu den Lesern.',
        options: ['Kolumbien', 'Grenzbibliothek', 'Norwegen'],
        answer: 0,
        explanation:
            '[[zieht samstags in Dörfer ohne Straße]]: على ظهر حمارين.',
      ),
      ListeningQuestion(
        'Hier ist das Gebäude auf zwei Staaten verteilt.',
        options: ['Kolumbien', 'Grenzbibliothek', 'Norwegen'],
        answer: 1,
        explanation:
            '[[Der Eingang liegt im einen Land]]: والرفوف في البلد الآخر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-34',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Uhrwerksrestaurator am Dom',
    title: 'مقابلة مع حارس ساعة الكاتدرائية',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Winkler, Sie betreuen eine Domuhr von 1574, die auch Finsternisse anzeigt. Geht sie richtig?',
        'سيد فينكلر، تعتني بساعة كاتدرائية من سنة 1574 تبيّن الكسوف والخسوف أيضاً. هل توقيتها صحيح؟',
      ),
      DialogueLine(
        'Herr Winkler',
        'Auf zwei Minuten die Woche, je nach Wetter. Wichtiger ist, dass ihr Kalender bis 2047 reicht. Was danach kommt, müssen meine Nachfolger rechnen. Damals glaubte man wohl, bis dahin sei die Welt ohnehin untergegangen.',
        'بفارق دقيقتين في الأسبوع بحسب الطقس. والأهمّ أن تقويمها يصل إلى 2047. وما بعد ذلك على خلفائي أن يحسبوه. كانوا يظنّون آنذاك على الأرجح أن العالم سينتهي قبل ذلك على كل حال.',
      ),
      DialogueLine(
        'Moderatorin',
        'Dürfen Sie defekte Teile einfach austauschen?',
        'هل يُسمح لك باستبدال القطع التالفة ببساطة؟',
      ),
      DialogueLine(
        'Herr Winkler',
        'Um Himmels willen! Jeder Eingriff wird fotografiert und beschrieben. Neues Metall kennzeichne ich, damit in dreihundert Jahren keiner meine Schraube für ein Original hält. Es gilt die Regel: so viel wie nötig, so wenig wie möglich.',
        'معاذ الله! كل تدخّل يُصوَّر ويُوصف. وأضع علامة على المعدن الجديد حتى لا يظنّ أحد بعد ثلاثمئة سنة أن برغيّي أصلي. القاعدة هي: بقدر الحاجة وبأقلّ ما يمكن.',
      ),
      DialogueLine(
        'Moderatorin',
        'Ihr Vorgänger soll einen Streich hinterlassen haben.',
        'يقال إن سلفك ترك مزحة.',
      ),
      DialogueLine(
        'Herr Winkler',
        'Einen Zettel im Gehäuse: „Wenn du das liest, hast du zu fest geschraubt.“ Er hatte recht. Ich habe inzwischen meinerseits etwas versteckt, verrate aber nicht, wo.',
        'ورقة داخل الهيكل: «إذا كنت تقرأ هذا فقد شددت البرغي أكثر من اللازم». وكان على حقّ. وقد أخفيت أنا أيضاً شيئاً منذ ذلك الحين، لكني لا أقول أين.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was bedeutet Ihnen Zeit, wenn Sie täglich in ihrem Inneren arbeiten?',
        'ماذا يعني لك الوقت وأنت تعمل كل يوم في داخله؟',
      ),
      DialogueLine(
        'Herr Winkler',
        'Dass sie Lärm macht. In der Turmkammer hört man jede Sekunde fallen. Besucher werden dort nach kurzer Zeit still, und die meisten holen ihr Telefon hervor, um nachzusehen, ob es stimmt.',
        'أن له ضجيجاً. في غرفة البرج تُسمع كل ثانية وهي تسقط. يصمت الزوّار هناك بعد وقت قصير، ويخرج أغلبهم هواتفهم ليتأكّدوا من صحّة الوقت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Kalender der Uhr endet in absehbarer Zeit.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[dass ihr Kalender bis 2047 reicht]]: بعدها يجب أن يحسب خلفاؤه.',
      ),
      ListeningQuestion(
        'Er macht neue Teile möglichst unauffällig.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Neues Metall kennzeichne ich]]: حتى لا يظنّه أحد أصلياً.',
      ),
      ListeningQuestion(
        'Der Dom verlangt Eintritt für die Besichtigung der Uhr.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'يتحدّث عن الزوّار، لكن لا يذكر أيّ ثمن للدخول.',
      ),
      ListeningQuestion(
        'Der Vorgänger ahnte, welchen Fehler er machen würde.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[hast du zu fest geschraubt]]: يعترف بأن سلفه كان على حقّ.',
      ),
      ListeningQuestion(
        'Er hat die Botschaft des Vorgängers wieder entfernt und nichts Eigenes hinzugefügt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Ich habe inzwischen meinerseits etwas versteckt]]: لكنه لا يقول أين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-35',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Brauchen wir Zoos?',
    title: 'نقاش: هل نحتاج إلى حدائق الحيوان؟',
    lines: [
      DialogueLine(
        'Frau Dr. Falk',
        'Guten Tag, Ulrike Falk, Tierärztin in einem großen Zoo. Ich weiß, was man mir gleich vorwerfen wird, und in manchem Punkt sogar zu Recht. Elefanten etwa halten wir seit letztem Jahr nicht mehr, der Platz reichte nie.',
        'مرحباً، أولريكه فالك، طبيبة بيطرية في حديقة حيوان كبيرة. أعرف بماذا سأُلام بعد لحظات، وفي بعض النقاط بحقّ أيضاً. الفيلة مثلاً لم نعد نربّيها منذ السنة الماضية، فالمكان لم يكن كافياً أبداً.',
      ),
      DialogueLine(
        'Herr Nemec',
        'Pavel Nemec, Biologe und Autor. Respekt für diese Entscheidung! Ich halte Zoos nicht für Gefängnisse, aber für Theater: Man führt uns eine Natur vor, die es so längst nicht mehr gibt.',
        'بافل نيميتس، عالم أحياء وكاتب. احترامي لهذا القرار! لا أعدّ حدائق الحيوان سجوناً بل مسارح: يعرضون علينا طبيعة لم تعد موجودة بهذا الشكل منذ زمن.',
      ),
      DialogueLine(
        'Frau Dr. Falk',
        'Ohne dieses Theater wäre das Przewalski-Pferd ausgestorben. Zwölf Tiere waren übrig, alle in Zoos. Heute galoppieren wieder Hunderte durch die Mongolei. Das lässt sich nicht wegdiskutieren.',
        'لولا هذا المسرح لانقرض حصان برزوالسكي. بقي اثنا عشر حيواناً، كلّها في حدائق الحيوان. واليوم تعدو المئات منها من جديد في منغوليا. وهذا لا يمكن إنكاره.',
      ),
      DialogueLine(
        'Herr Nemec',
        'Will ich auch nicht, das war eine Sternstunde. Nur stehen auf den Schildern Ihrer Gehege überwiegend Arten, die gar nicht bedroht sind. Giraffen und Erdmännchen kommen eben besser an als seltene Schnecken.',
        'ولا أريد ذلك، كانت تلك لحظة عظيمة. لكن على لافتات أقفاصكم في الأغلب أنواع غير مهدّدة أصلاً. فالزرافات والسراقيط تعجب الناس أكثر من الحلزونات النادرة.',
      ),
      DialogueLine(
        'Frau Dr. Falk',
        'Die Giraffe bezahlt die Schnecke, so ehrlich muss man sein. Wir züchten nämlich eine, hinter den Kulissen, in einem Raum ohne Publikum. Danach fragt nie jemand.',
        'الزرافة تدفع ثمن الحلزون، يجب أن نكون صريحين. فنحن نربّي نوعاً منه وراء الكواليس في غرفة بلا جمهور. ولا يسأل أحد عن ذلك أبداً.',
      ),
      DialogueLine(
        'Herr Nemec',
        'Dann öffnen Sie diesen Raum! Ich käme sofort. Zeigen Sie den Leuten, wie mühsam Rettung ist, das wäre mir lieber als jede Seelöwenshow.',
        'افتحوا هذه الغرفة إذن! سآتي فوراً. أروا الناس كم هو شاقّ إنقاذ الأنواع، فهذا أحبّ إليّ من أيّ عرض لأسود البحر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was räumt Frau Falk gleich zu Beginn ein?',
        options: [
          'Der Zoo hat finanzielle Probleme.',
          'Nicht alle Tiere konnten angemessen gehalten werden.',
          'Sie besucht selbst keine Zoos.',
        ],
        answer: 1,
        explanation: '[[der Platz reichte nie]]: لذلك لم تعد هناك فيلة.',
      ),
      ListeningQuestion(
        'Warum nennt Herr Nemec den Zoo ein Theater?',
        options: [
          'Weil Tiere dort Kunststücke zeigen.',
          'Weil der Eintritt teuer ist.',
          'Weil er ein unwirkliches Bild der Natur vermittelt.',
        ],
        answer: 2,
        explanation: '[[eine Natur vor, die es so längst nicht mehr gibt]]: لا يعدّها سجوناً.',
      ),
      ListeningQuestion(
        'Wofür steht das Beispiel des Pferdes?',
        options: [
          'Für einen Erfolg der Zucht im Zoo.',
          'Für eine misslungene Rettung.',
          'Für die Beliebtheit großer Tiere.',
        ],
        answer: 0,
        explanation: '[[Heute galoppieren wieder Hunderte durch die Mongolei]]: بقي منها اثنا عشر فقط يوماً.',
      ),
      ListeningQuestion(
        'Wie rechtfertigt sie die beliebten Tiere?',
        options: [
          'Kinder lernen von ihnen.',
          'Sie finanzieren den Schutz unscheinbarer Arten.',
          'Sie sind leicht zu pflegen.',
        ],
        answer: 1,
        explanation: '[[Die Giraffe bezahlt die Schnecke]]: الجمهور يدفع من أجل الزرافة.',
      ),
      ListeningQuestion(
        'Was schlägt Herr Nemec vor?',
        options: [
          'Mehr Vorführungen.',
          'Einblick in die Zuchtarbeit.',
          'Die Schließung des Zoos.',
        ],
        answer: 1,
        explanation: '[[Zeigen Sie den Leuten, wie mühsam Rettung ist]]: يريد أن تُفتح الغرفة للجمهور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-36',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie Sprachen sterben und auferstehen',
    title: 'محاضرة: كيف تموت اللغات وتعود',
    lines: [
      DialogueLine(
        'Linguistin',
        'Guten Morgen! Alle zwei Wochen, so schätzt man, verstummt eine Sprache. Der Letzte, der sie beherrscht, hat dann meist seit Jahren niemanden mehr, mit dem er sie sprechen könnte. Manche unterhalten sich mit einem Papagei, das ist kein Scherz.',
        'صباح الخير! يُقدَّر أن لغة تصمت كل أسبوعين. وآخر من يتقنها لا يجد غالباً منذ سنوات من يتكلّمها معه. وبعضهم يتحدّث مع ببغاء، وليست هذه مزحة.',
      ),
      DialogueLine(
        'Linguistin',
        'Oft hört man, das sei bloß natürliche Auslese. Diese Sicht halte ich für bequem. Sprachen verschwinden selten von allein, meist werden sie verboten, verspottet oder schlicht wirtschaftlich wertlos gemacht.',
        'كثيراً ما نسمع أن هذا مجرّد انتقاء طبيعي. أعدّ هذه النظرة مريحة لأصحابها. فاللغات نادراً ما تختفي وحدها، بل تُمنع غالباً أو يُسخر منها أو تُجعل ببساطة بلا قيمة اقتصادية.',
      ),
      DialogueLine(
        'Linguistin',
        'Was geht dabei verloren? Nicht nur Wörter. Eine australische Sprache kennt weder links noch rechts, man sagt dort: „Eine Ameise sitzt auf deinem nördlichen Bein.“ Ihre Sprecher wissen folglich immer, auch in geschlossenen Räumen, wo Norden ist.',
        'ماذا يضيع بذلك؟ ليس الكلمات فقط. لغة أسترالية لا تعرف اليمين ولا اليسار، فيقولون هناك: «على ساقك الشمالية نملة». لذلك يعرف متحدّثوها دائماً أين الشمال، حتى في الأماكن المغلقة.',
      ),
      DialogueLine(
        'Linguistin',
        'Dass eine Sprache zurückkehren kann, beweist das Kornische. Es galt seit dem späten achtzehnten Jahrhundert als tot. Begeisterte lernten es aus alten Theaterstücken, stritten zwanzig Jahre über die Rechtschreibung und ziehen inzwischen Kinder darin groß.',
        'أما أن اللغة يمكن أن تعود فتثبته الكورنية. عُدّت ميّتة منذ أواخر القرن الثامن عشر. تعلّمها متحمّسون من مسرحيات قديمة، وتخاصموا عشرين سنة على إملائها، وصاروا يربّون بها أطفالاً.',
      ),
      DialogueLine(
        'Linguistin',
        'Entscheidend ist dabei nicht die Grammatik, sondern der Stolz. Eine Sprache lebt dort weiter, wo Jugendliche sie cool finden. Das klingt unwissenschaftlich, doch es ist der zuverlässigste Wert, den wir haben.',
        'والحاسم هنا ليس القواعد بل الاعتزاز. تواصل اللغة الحياة حيث يراها الشباب رائعة. يبدو هذا غير علمي، لكنه أوثق مقياس لدينا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie beurteilt sie die These der natürlichen Auslese?',
        options: [
          'Sie verschleiert die wahren Ursachen.',
          'Sie ist gut belegt.',
          'Sie gilt nur für Australien.',
        ],
        answer: 0,
        explanation: '[[Diese Sicht halte ich für bequem]]: اللغات تُمنع غالباً أو يُسخر منها.',
      ),
      ListeningQuestion(
        'Was zeigt die Sprache aus Australien?',
        options: [
          'Kleine Sprachen haben wenig Grammatik.',
          'Sprache schult bestimmte Fähigkeiten.',
          'Tiere spielen dort eine große Rolle.',
        ],
        answer: 1,
        explanation: '[[immer, auch in geschlossenen Räumen, wo Norden ist]]: لأنهم لا يقولون يميناً ولا يساراً.',
      ),
      ListeningQuestion(
        'Woraus wurde das Kornische neu gelernt?',
        options: [
          'Aus Tonaufnahmen.',
          'Von den letzten Sprechern.',
          'Aus Texten für die Bühne.',
        ],
        answer: 2,
        explanation:
            '[[lernten es aus alten Theaterstücken]]: لم يبقَ متحدّثون.',
      ),
      ListeningQuestion(
        'Worüber wurde lange gestritten?',
        options: [
          'Über die Schreibweise.',
          'Über die Aussprache.',
          'Über den Namen der Sprache.',
        ],
        answer: 0,
        explanation: '[[stritten zwanzig Jahre über die Rechtschreibung]]: [[Rechtschreibung]] هي الإملاء.',
      ),
      ListeningQuestion(
        'Wovon hängt das Überleben einer Sprache vor allem ab?',
        options: [
          'Von einfachen Regeln.',
          'Vom Ansehen bei der Jugend.',
          'Von staatlichem Geld.',
        ],
        answer: 1,
        explanation:
            '[[wo Jugendliche sie cool finden]]: هذا أوثق مقياس عندها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-37',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Ratgeber für das Arbeitsleben',
    title: 'بودكاست: ثلاثة كتب نصائح للعمل',
    lines: [
      DialogueLine(
        'Gastgeber',
        'Hallo bei „Feierabend“! Mein Schreibtisch biegt sich unter Büchern, die versprechen, dass ich weniger arbeiten und mehr schaffen werde. Drei habe ich gelesen, in meiner Arbeitszeit, versteht sich.',
        'مرحباً في «نهاية الدوام»! ينحني مكتبي تحت كتب تعدني بأن أعمل أقلّ وأنجز أكثر. قرأت ثلاثة منها، في وقت عملي طبعاً.',
      ),
      DialogueLine(
        'Gastgeber',
        '„Der Fünf-Uhr-Club“ verlangt, vor Sonnenaufgang aufzustehen, zu joggen und Ziele aufzuschreiben. Der Verfasser verschweigt dabei ein Detail, das erst im Nachwort steht: Er hat weder Kinder noch einen Chef. Ich habe es elf Tage durchgehalten und bin am zwölften in der Straßenbahn eingeschlafen.',
        'يطلب كتاب «نادي الخامسة» أن ننهض قبل الشروق ونركض وندوّن أهدافنا. ويخفي المؤلّف تفصيلاً لا يظهر إلا في الخاتمة: ليس لديه أطفال ولا رئيس. صمدت أحد عشر يوماً، ونمت في اليوم الثاني عشر في الترام.',
      ),
      DialogueLine(
        'Gastgeber',
        '„Nein ist ein ganzer Satz“ stammt von einer ehemaligen Krankenschwester. Sie erklärt an wörtlich wiedergegebenen Gesprächen, wie man ablehnt, ohne sich zu rechtfertigen. Das ist unmittelbar brauchbar. Meine Schwiegermutter war über die erste Anwendung freilich verblüfft.',
        'كتاب «لا جملة كاملة» لممرّضة سابقة. تشرح بمحادثات منقولة حرفياً كيف نرفض دون أن نبرّر أنفسنا. وهذا نافع مباشرة. لكن حماتي دُهشت من أول تطبيق له.',
      ),
      DialogueLine(
        'Gastgeber',
        'Bleibt „Die Müdigkeitslüge“, verfasst von einer Soziologin, und das ist streng genommen gar kein Ratgeber. Ihre Behauptung: Nicht wir sind schlecht organisiert, es ist zu viel Arbeit für zu wenig Leute. Tipps bekommt man keine, nur Zahlen und eine Mordswut.',
        'يبقى كتاب «كذبة التعب» لعالمة اجتماع، وهو بالمعنى الدقيق ليس كتاب نصائح أصلاً. دعواها: لسنا نحن سيّئي التنظيم، بل العمل كثير والناس قليلون. لا تحصل منه على نصائح، بل على أرقام وغضب شديد فقط.',
      ),
      DialogueLine(
        'Gastgeber',
        'Welches ich weiterempfehle? Das zweite meinen Freunden, das dritte meinem Vorgesetzten. Das erste schenke ich jemandem, den ich nicht mag.',
        'بأيّها أوصي؟ بالثاني لأصدقائي، وبالثالث لرئيسي. أما الأول فأهديه إلى شخص لا أحبّه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Dieses Buch sucht die Ursache nicht beim Einzelnen.',
        options: [
          'Der Fünf-Uhr-Club',
          'Nein ist ein ganzer Satz',
          'Die Müdigkeitslüge',
        ],
        answer: 2,
        explanation: '[[es ist zu viel Arbeit für zu wenig Leute]]: السبب في ظروف العمل.',
      ),
      ListeningQuestion(
        'Die Lebensumstände des Autors sind nicht typisch.',
        options: [
          'Der Fünf-Uhr-Club',
          'Nein ist ein ganzer Satz',
          'Die Müdigkeitslüge',
        ],
        answer: 0,
        explanation: '[[Er hat weder Kinder noch einen Chef]]: لا يذكر ذلك إلا في الخاتمة.',
      ),
      ListeningQuestion(
        'Dieses Buch arbeitet mit Beispieldialogen.',
        options: [
          'Der Fünf-Uhr-Club',
          'Nein ist ein ganzer Satz',
          'Die Müdigkeitslüge',
        ],
        answer: 1,
        explanation: '[[an wörtlich wiedergegebenen Gesprächen]]: تعلّم القارئ كيف يرفض.',
      ),
      ListeningQuestion(
        'Praktische Empfehlungen fehlen in diesem Buch.',
        options: [
          'Der Fünf-Uhr-Club',
          'Nein ist ein ganzer Satz',
          'Die Müdigkeitslüge',
        ],
        answer: 2,
        explanation: '[[Tipps bekommt man keine]]: أرقام وغضب فقط.',
      ),
      ListeningQuestion(
        'Der Sprecher hat die Methode nicht lange durchgehalten.',
        options: [
          'Der Fünf-Uhr-Club',
          'Nein ist ein ganzer Satz',
          'Die Müdigkeitslüge',
        ],
        answer: 0,
        explanation: '[[am zwölften in der Straßenbahn eingeschlafen]]: بعد أحد عشر يوماً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-38',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Tiefseetaucherin',
    title: 'مقابلة مع باحثة في أعماق البحر',
    lines: [
      DialogueLine(
        'Moderator',
        'Doktor Kessler, Sie waren im Tauchboot viertausend Meter unter dem Meeresspiegel. Was sieht man dort zuerst?',
        'دكتورة كيسلر، كنت في غوّاصة على عمق أربعة آلاف متر تحت سطح البحر. ماذا يرى المرء هناك أولاً؟',
      ),
      DialogueLine(
        'Dr. Kessler',
        'Schnee. So nennen wir die Reste toter Lebewesen, die unaufhörlich von oben herabrieseln. Es gibt dort unten kein Sonnenlicht, folglich keine Pflanzen, und alles lebt von diesen Krümeln.',
        'ثلجاً. هكذا نسمّي بقايا الكائنات الميّتة التي تتساقط بلا انقطاع من فوق. لا ضوء شمس هناك في الأسفل، فلا نباتات إذن، وكل شيء يعيش من هذا الفتات.',
      ),
      DialogueLine('Moderator', 'Hatten Sie Angst?', 'هل خفت؟'),
      DialogueLine(
        'Dr. Kessler',
        'Beim ersten Mal beschäftigte mich etwas viel Banaleres: Acht Stunden, drei Personen, keine Toilette. Angst kam erst danach, als mir an Deck jemand zeigte, wie dick die Scheibe war. Oder vielmehr, wie dünn.',
        'في المرّة الأولى شغلني شيء أبسط بكثير: ثماني ساعات وثلاثة أشخاص بلا مرحاض. لم يأتِ الخوف إلا بعدها، حين أراني أحدهم على سطح السفينة سماكة الزجاج. أو بالأحرى رقّته.',
      ),
      DialogueLine(
        'Moderator',
        'Konzerne möchten am Meeresgrund Metalle abbauen. Was halten Sie davon?',
        'تريد شركات كبرى استخراج المعادن من قاع البحر. ما رأيك؟',
      ),
      DialogueLine(
        'Dr. Kessler',
        'Man bräuchte sie für Batterien, das will ich nicht kleinreden. Aber 1989 hat man versuchsweise eine Fläche umgepflügt, und als wir sechsundzwanzig Jahre später zurückkehrten, sah man jede Spur wie am ersten Tag.',
        'نحتاج إليها للبطّاريات، ولا أريد أن أقلّل من ذلك. لكن في سنة 1989 حُرثت مساحة على سبيل التجربة، وعندما عدنا بعد ستّ وعشرين سنة كان كل أثر ظاهراً كأول يوم.',
      ),
      DialogueLine(
        'Moderator',
        'Was hat Sie da unten am tiefsten bewegt?',
        'ما الذي أثّر فيك هناك أكثر من غيره؟',
      ),
      DialogueLine(
        'Dr. Kessler',
        'Ein Krake, der viereinhalb Jahre lang auf seinen Eiern saß, ohne zu fressen. Wir haben ihn achtzehnmal besucht. Beim letzten Mal lagen nur noch leere Hüllen da, und ich gestehe, im Boot war es sehr still.',
        'أخطبوط ظلّ جالساً على بيضه أربع سنوات ونصفاً دون أن يأكل. زرناه ثماني عشرة مرّة. وفي المرّة الأخيرة لم تبقَ إلا قشور فارغة، وأعترف أن السكون كان عميقاً في الغوّاصة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'In viertausend Metern Tiefe wachsen keine Pflanzen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[folglich keine Pflanzen]]: لأن ضوء الشمس لا يصل.',
      ),
      ListeningQuestion(
        'Während des ersten Tauchgangs fürchtete sie um ihr Leben.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Angst kam erst danach]]: شغلها غياب المرحاض أولاً.',
      ),
      ListeningQuestion(
        'Ein Tauchgang kostet mehrere Zehntausend Euro.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تذكر أيّ تكلفة للغوص.',
      ),
      ListeningQuestion(
        'Der Meeresboden erholt sich nach Eingriffen rasch.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[sah man jede Spur wie am ersten Tag]]: بعد ستّ وعشرين سنة.',
      ),
      ListeningQuestion(
        'Das Team beobachtete dasselbe Tier über Jahre hinweg.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Wir haben ihn achtzehnmal besucht]]: ظلّ الأخطبوط على بيضه أربع سنوات ونصفاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-39',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Erben oder erarbeiten?',
    title: 'نقاش: ضريبة الإرث',
    lines: [
      DialogueLine(
        'Frau Steinbach',
        'Corinna Steinbach. Mein Großvater hat ein Vermögen gemacht, und ich habe mit siebenundzwanzig elf Millionen bekommen, ohne einen Finger zu rühren. Zehn davon habe ich verschenkt. Seitdem werde ich zu Diskussionen eingeladen.',
        'كورينا شتاينباخ. جمع جدّي ثروة، وحصلت أنا في السابعة والعشرين على أحد عشر مليوناً دون أن أحرّك إصبعاً. أهديت عشرة منها. ومنذ ذلك الحين أُدعى إلى النقاشات.',
      ),
      DialogueLine(
        'Herr Moreau',
        'Étienne Moreau, ich führe in vierter Generation eine Druckerei mit sechzig Angestellten. Mein Erbe besteht aus Maschinen, nicht aus Bargeld. Hätte ich darauf hohe Steuern zahlen müssen, gäbe es den Betrieb nicht mehr.',
        'إتيان مورو، أدير في الجيل الرابع مطبعة فيها ستّون موظّفاً. إرثي آلات لا نقود. ولو اضطررت إلى دفع ضرائب عالية عليه لما بقي المصنع موجوداً.',
      ),
      DialogueLine(
        'Frau Steinbach',
        'Kleine Betriebe will kaum jemand treffen. Ärgerlich ist doch, dass ausgerechnet die ganz großen Vermögen prozentual am wenigsten zahlen, weil sie sich die besseren Berater leisten.',
        'الشركات الصغيرة لا يكاد أحد يريد أن يصيبها. المزعج هو أن الثروات الضخمة بالذات تدفع أقلّ نسبة لأنها تستطيع دفع أجر مستشارين أفضل.',
      ),
      DialogueLine(
        'Herr Moreau',
        'Darüber schimpft bei uns im Verband jeder, glauben Sie mir. Ich zahle den vollen Satz, und irgendein Konzernerbe rechnet sich arm. Das untergräbt auch meinen Ruf als Unternehmer.',
        'صدّقيني، كل من في اتّحادنا يتذمّر من ذلك. أنا أدفع النسبة كاملة، ووارث إحدى الشركات الكبرى يجعل نفسه فقيراً في الحسابات. وهذا يضرّ بسمعتي أنا أيضاً كصاحب شركة.',
      ),
      DialogueLine(
        'Frau Steinbach',
        'Was mich antreibt, ist etwas anderes: Meine Mitschülerin war klüger als ich. Sie putzt heute Büros, ich sitze auf Podien. Das hat nichts mit Leistung zu tun.',
        'ما يدفعني شيء آخر: زميلتي في المدرسة كانت أذكى منّي. وهي تنظّف اليوم المكاتب وأنا أجلس على المنابر. ولا علاقة لهذا بالجدارة.',
      ),
      DialogueLine(
        'Herr Moreau',
        'Dagegen lässt sich nichts sagen. Nur löst eine Steuer das nicht von selbst. Ich würde mir wünschen, dass das Geld nachweislich in Schulen fließt, dann unterschreibe ich sofort.',
        'لا يمكن الاعتراض على ذلك. لكن الضريبة وحدها لا تحلّ هذا. أتمنّى أن يذهب المال بشكل مثبت إلى المدارس، وعندها أوقّع فوراً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Frau Steinbach mit ihrem Erbe gemacht?',
        options: [
          'Sie hat eine Firma gegründet.',
          'Sie hat es ihren Kindern übertragen.',
          'Sie hat den Großteil weggegeben.',
        ],
        answer: 2,
        explanation:
            '[[Zehn davon habe ich verschenkt]]: من أصل أحد عشر مليوناً.',
      ),
      ListeningQuestion(
        'Welche Schwierigkeit beschreibt Herr Moreau?',
        options: [
          'Sein Vermögen steckt im Betrieb.',
          'Seine Angestellten verdienen zu wenig.',
          'Er findet keinen Nachfolger.',
        ],
        answer: 0,
        explanation: '[[besteht aus Maschinen, nicht aus Bargeld]]: فالضريبة العالية تهدّد الشركة.',
      ),
      ListeningQuestion(
        'Worüber ärgern sich beide?',
        options: [
          'Über zu viele Podiumsdiskussionen.',
          'Darüber, dass sehr Reiche Steuern vermeiden.',
          'Über die Berater der Regierung.',
        ],
        answer: 1,
        explanation: '[[prozentual am wenigsten zahlen … rechnet sich arm]]: هو يدفع النسبة كاملة.',
      ),
      ListeningQuestion(
        'Wozu erwähnt sie ihre Mitschülerin?',
        options: [
          'Um zu zeigen, dass Herkunft mehr zählt als Begabung.',
          'Um eine Freundin zu loben.',
          'Um vor schlechten Schulen zu warnen.',
        ],
        answer: 0,
        explanation:
            '[[Das hat nichts mit Leistung zu tun]]: زميلتها كانت أذكى منها.',
      ),
      ListeningQuestion(
        'Unter welcher Bedingung wäre Herr Moreau einverstanden?',
        options: [
          'Die Steuer bleibt niedrig.',
          'Alle Betriebe werden befreit.',
          'Das Geld kommt der Bildung zugute.',
        ],
        answer: 2,
        explanation: '[[nachweislich in Schulen fließt]]: عندها يوقّع فوراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-40',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Das Wetter und die Weltgeschichte',
    title: 'محاضرة: الطقس وتاريخ العالم',
    lines: [
      DialogueLine(
        'Umwelthistoriker',
        'Sehr geehrte Damen und Herren, im April 1815 explodierte in Indonesien ein Vulkan. In Europa nahm davon zunächst kaum jemand Notiz. Im Jahr darauf fiel in der Schweiz im Juli Schnee, und niemand verstand, warum.',
        'سيداتي سادتي، في أبريل 1815 انفجر بركان في إندونيسيا. لم يكد أحد في أوروبا ينتبه إلى ذلك في البداية. وفي السنة التالية سقط الثلج في سويسرا في يوليو، ولم يفهم أحد السبب.',
      ),
      DialogueLine(
        'Umwelthistoriker',
        'Asche und Schwefel hatten sich wie ein Schleier um die Erde gelegt. Das Getreide verfaulte, Brot kostete das Dreifache, Pferde wurden geschlachtet. Zehntausende wanderten nach Amerika aus, ganze Dörfer in Baden leerten sich.',
        'كان الرماد والكبريت قد أحاطا بالأرض كغلالة. تعفّنت الحبوب، وصار ثمن الخبز ثلاثة أضعاف، وذُبحت الخيول. هاجر عشرات الآلاف إلى أمريكا، وخلت قرى كاملة في بادن.',
      ),
      DialogueLine(
        'Umwelthistoriker',
        'Nun wird gern erzählt, aus der Not sei das Fahrrad entstanden: Karl Drais habe 1817 Ersatz für die fehlenden Pferde gesucht. Eine reizvolle Geschichte. Belege dafür haben wir allerdings nicht, er selbst erwähnt es nirgends.',
        'يُروى كثيراً أن الدرّاجة ولدت من هذه الشدّة: فقد بحث كارل درايس سنة 1817 عن بديل للخيول المفقودة. قصّة جذّابة. لكن لا أدلّة لدينا عليها، وهو نفسه لا يذكرها في أيّ مكان.',
      ),
      DialogueLine(
        'Umwelthistoriker',
        'Gesichert ist etwas anderes. Am verregneten Genfer See saßen in jenem Sommer junge Engländer fest und erzählten sich aus Langeweile Gruselgeschichten. Eine Achtzehnjährige namens Mary schrieb dort „Frankenstein“.',
        'والمؤكّد شيء آخر. ظلّ شبّان إنجليز في ذلك الصيف عالقين عند بحيرة جنيف الممطرة، وتبادلوا من الملل قصص رعب. وكتبت هناك فتاة في الثامنة عشرة اسمها ماري رواية «فرانكنشتاين».',
      ),
      DialogueLine(
        'Umwelthistoriker',
        'Was lehrt uns das? Das Klima macht keine Geschichte, aber es verteilt die Karten neu. Ob aus einer Missernte Hunger wird, entscheiden Preise, Straßen und Regierungen, damals wie heute.',
        'ماذا يعلّمنا ذلك؟ المناخ لا يصنع التاريخ، لكنه يعيد توزيع الأوراق. وهل يصير ضياع المحصول مجاعة؟ هذا تقرّره الأسعار والطرق والحكومات، قديماً واليوم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was wussten die Europäer 1816 nicht?',
        options: [
          'Dass das Brot teurer würde.',
          'Woher das ungewöhnliche Wetter kam.',
          'Dass viele auswanderten.',
        ],
        answer: 1,
        explanation: '[[niemand verstand, warum]]: السبب بركان في إندونيسيا.',
      ),
      ListeningQuestion(
        'Welche Folge nennt er für Baden?',
        options: [
          'Viele Menschen verließen ihre Heimat.',
          'Es brach ein Krieg aus.',
          'Man baute neue Straßen.',
        ],
        answer: 0,
        explanation:
            '[[ganze Dörfer in Baden leerten sich]]: هاجر الناس إلى أمريكا.',
      ),
      ListeningQuestion(
        'Was sagt er über die Erfindung des Fahrrads?',
        options: [
          'Sie geht sicher auf den Vulkan zurück.',
          'Sie geschah in der Schweiz.',
          'Der Zusammenhang ist nicht nachgewiesen.',
        ],
        answer: 2,
        explanation: '[[Belege dafür haben wir allerdings nicht]]: درايس نفسه لا يذكر ذلك.',
      ),
      ListeningQuestion(
        'Warum entstand „Frankenstein“ an diesem Ort?',
        options: [
          'Mary lebte dort seit ihrer Kindheit.',
          'Das schlechte Wetter hielt die Gruppe im Haus.',
          'Ein Verlag hatte sie eingeladen.',
        ],
        answer: 1,
        explanation: '[[erzählten sich aus Langeweile Gruselgeschichten]]: كان الصيف ممطراً.',
      ),
      ListeningQuestion(
        'Wie sieht er die Rolle des Klimas?',
        options: [
          'Es bestimmt alles.',
          'Es ist ohne Bedeutung.',
          'Es wirkt, aber Menschen entscheiden mit.',
        ],
        answer: 2,
        explanation: '[[entscheiden Preise, Straßen und Regierungen]]: المجاعة ليست قدراً طبيعياً فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-41',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Museen für seltsame Dinge',
    title: 'بودكاست: ثلاثة متاحف غريبة',
    lines: [
      DialogueLine(
        'Reporter',
        'Herzlich willkommen bei „Umweg“. Ich mag Museen, die niemand sucht und die man trotzdem nicht vergisst. In den letzten Wochen habe ich drei davon besucht.',
        'أهلاً بكم في «طريق ملتوٍ». أحبّ المتاحف التي لا يبحث عنها أحد ومع ذلك لا تُنسى. زرت ثلاثة منها في الأسابيع الأخيرة.',
      ),
      DialogueLine(
        'Reporter',
        'Das Schlossmuseum in Velberg zeigt keine Schlösser mit Türmen, sondern solche mit Schlüsseln, fünftausend an der Zahl. Geführt wird man von einem Mann, der früher Tresore geknackt hat, erst unerlaubt, später im Auftrag der Polizei. Er öffnet jedes Modell in unter einer Minute.',
        'لا يعرض متحف الأقفال في فيلبرغ قصوراً ذات أبراج، بل أقفالاً ذات مفاتيح، عددها خمسة آلاف. ويقود الجولة رجل كان يفتح الخزائن الفولاذية، بلا إذن أولاً ثم بتكليف من الشرطة. وهو يفتح أيّ طراز في أقلّ من دقيقة.',
      ),
      DialogueLine(
        'Reporter',
        'Im Museum der zerbrochenen Beziehungen hängen Dinge, die nach einer Trennung übrig blieben: ein Hochzeitskleid im Einmachglas, eine Axt, mit der jemand die Möbel des Ex-Partners zerlegte. Daneben steht jeweils ein kurzer Text. Man geht lachend hinein und kommt schweigend heraus.',
        'وفي متحف العلاقات المحطّمة أشياء بقيت بعد انفصال: ثوب زفاف في مرطبان، وفأس حطّم به شخص أثاث شريكه السابق. وإلى جانب كل شيء نصّ قصير. يدخل المرء ضاحكاً ويخرج صامتاً.',
      ),
      DialogueLine(
        'Reporter',
        'Mein Liebling aber war das Buchstabenmuseum. Dort sammelt man Leuchtreklamen, die von Kinos und Kaufhäusern abmontiert wurden. Die Räume sind eiskalt, denn die Heizung kann sich der Verein nicht leisten. Ziehen Sie sich also warm an, das orange Licht täuscht.',
        'لكن المفضّل عندي كان متحف الحروف. هناك تُجمع اللافتات المضيئة المفكوكة من دور السينما والمتاجر الكبرى. القاعات شديدة البرد، فالجمعية لا تستطيع دفع التدفئة. البسوا إذن ملابس دافئة، فالضوء البرتقالي خادع.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Museumsführer hat eine ungewöhnliche Vergangenheit.',
        options: ['Schlossmuseum', 'Beziehungen', 'Buchstaben'],
        answer: 0,
        explanation:
            '[[der früher Tresore geknackt hat]]: بلا إذن أولاً ثم للشرطة.',
      ),
      ListeningQuestion(
        'Dem Haus fehlt es an Geld.',
        options: ['Schlossmuseum', 'Beziehungen', 'Buchstaben'],
        answer: 2,
        explanation: '[[die Heizung kann sich der Verein nicht leisten]]: لذلك القاعات باردة.',
      ),
      ListeningQuestion(
        'Die Stimmung der Besucher ändert sich.',
        options: ['Schlossmuseum', 'Beziehungen', 'Buchstaben'],
        answer: 1,
        explanation: '[[geht lachend hinein und kommt schweigend heraus]]: بسبب قصص الانفصال.',
      ),
      ListeningQuestion(
        'Hier wird bei der Führung etwas vorgeführt.',
        options: ['Schlossmuseum', 'Beziehungen', 'Buchstaben'],
        answer: 0,
        explanation: '[[öffnet jedes Modell in unter einer Minute]]: يعرض مهارته أمام الزوّار.',
      ),
      ListeningQuestion(
        'Die Stücke stammen von Gebäuden.',
        options: ['Schlossmuseum', 'Beziehungen', 'Buchstaben'],
        answer: 2,
        explanation: '[[die von Kinos und Kaufhäusern abmontiert wurden]]: لافتات مضيئة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-42',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Kinderbuchillustrator',
    title: 'مقابلة مع رسّام كتب أطفال',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Tanaka, Ihr Buch vom traurigen Bagger wurde in dreißig Sprachen übersetzt. Wie kommt man auf einen traurigen Bagger?',
        'سيد تاناكا، تُرجم كتابك عن الحفّارة الحزينة إلى ثلاثين لغة. كيف تخطر على البال حفّارة حزينة؟',
      ),
      DialogueLine(
        'Herr Tanaka',
        'Man schaut an einem Sonntag aus dem Fenster auf eine Baustelle. Da stand er, den Arm gesenkt, im Regen. Meine Tochter war vier und fragte, ob ihn niemand abhole. Den Satz habe ich unverändert übernommen.',
        'ينظر المرء يوم أحد من النافذة إلى ورشة بناء. كانت واقفة هناك وذراعها منخفضة تحت المطر. كانت ابنتي في الرابعة وسألت ألا يأتي أحد ليأخذها. وأخذت الجملة كما هي بلا تغيير.',
      ),
      DialogueLine(
        'Moderatorin',
        'Der Verlag wollte das Ende ändern, hört man.',
        'يقال إن دار النشر أرادت تغيير النهاية.',
      ),
      DialogueLine(
        'Herr Tanaka',
        'Er wünschte sich, dass der Bagger am Schluss lacht. Ich habe mich geweigert. Bei mir findet er einen Kran, und sie schweigen zusammen. Kinder verstehen das sofort, den Erwachsenen muss man es erklären.',
        'تمنّت أن تضحك الحفّارة في الآخر. رفضت. عندي تجد رافعة وتصمتان معاً. يفهم الأطفال ذلك فوراً، أما الكبار فيجب أن نشرح لهم.',
      ),
      DialogueLine(
        'Moderatorin',
        'Zeichnen Sie am Computer?',
        'هل ترسم على الحاسوب؟',
      ),
      DialogueLine(
        'Herr Tanaka',
        'Mit Tusche und Kaffee. Ein Fleck, der danebengeht, zwingt mich, etwas daraus zu machen. Am Rechner gäbe es einen Knopf, der ihn verschwinden lässt, und genau diesen Knopf fürchte ich.',
        'بالحبر الصيني والقهوة. البقعة التي تقع في غير مكانها تجبرني على أن أصنع منها شيئاً. أما في الحاسوب فهناك زرّ يخفيها، وهذا الزرّ بالذات أخافه.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was war die schönste Zuschrift?',
        'ما أجمل رسالة وصلتك؟',
      ),
      DialogueLine(
        'Herr Tanaka',
        'Ein Junge aus Leipzig legte einen Regenschirm bei, für den Bagger. Er hängt in meinem Atelier, und ja, er war im Einsatz. Das Dach ist undicht.',
        'أرفق صبي من لايبزيغ مظلّة للحفّارة. وهي معلّقة في مرسمي، ونعم، استُعملت. فالسقف يسرّب الماء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ein Satz im Buch stammt von seiner Tochter.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Den Satz habe ich unverändert übernommen]]: سؤال ابنته ذات الأربع سنوات.',
      ),
      ListeningQuestion(
        'Er hat das Ende auf Wunsch des Verlags fröhlicher gemacht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Ich habe mich geweigert]]: الحفّارة والرافعة تصمتان معاً.',
      ),
      ListeningQuestion(
        'Missgeschicke beim Zeichnen sind ihm willkommen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[zwingt mich, etwas daraus zu machen]]: البقعة تعطيه فكرة.',
      ),
      ListeningQuestion(
        'Sein nächstes Buch handelt von einem Kran.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'الرافعة شخصية في هذا الكتاب، ولا يُذكر أيّ كتاب قادم.',
      ),
      ListeningQuestion(
        'Der geschenkte Regenschirm wurde nie benutzt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[er war im Einsatz]]: لأن سقف المرسم يسرّب الماء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-43',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Kunst im öffentlichen Raum',
    title: 'نقاش: الجداريات في المدينة',
    lines: [
      DialogueLine(
        'Frau Grabowski',
        'Hanna Grabowski, Hausverwalterin. Ich betreue neunhundert Wohnungen und gebe jährlich achtzigtausend Euro aus, um Schmierereien zu entfernen. Das Geld fehlt dann bei den Heizungen.',
        'هانا غرابوفسكي، مديرة عقارات. أشرف على تسعمئة شقّة وأنفق كل سنة ثمانين ألف يورو لإزالة الخربشات. وهذا المال ينقص بعدها في التدفئة.',
      ),
      DialogueLine(
        'Herr Selim',
        'Kerem Selim, ich male Wände, mittlerweile mit Vertrag. Angefangen habe ich ohne. Ich verstehe Ihren Ärger. Wer nur seinen Namen auf fremde Türen sprüht, macht keine Kunst, sondern markiert sein Revier.',
        'كريم سليم، أرسم على الجدران، وبعقد الآن. وقد بدأت بلا عقد. أفهم غضبك. من يرشّ اسمه فقط على أبواب غيره لا يصنع فنّاً، بل يعلّم منطقته كالكلب.',
      ),
      DialogueLine(
        'Frau Grabowski',
        'Das aus Ihrem Mund zu hören, tut gut. Ich gebe ja zu, dass an unserem Block in der Lindenstraße ein großer Fischreiher prangt, und seither ist dort nichts mehr beschmiert worden.',
        'يسعدني أن أسمع ذلك منك. وأعترف أن على عمارتنا في شارع ليندن مالك حزين كبيراً، ومنذ ذلك الحين لم يُلطَّخ شيء هناك.',
      ),
      DialogueLine(
        'Herr Selim',
        'Der ist von mir! Gute Bilder werden in der Szene respektiert, das ist ein ungeschriebenes Gesetz. Sie sparen also, wenn Sie Leute wie mich beauftragen.',
        'هو من رسمي! الصور الجيدة محترمة في وسطنا، هذا قانون غير مكتوب. فأنت توفّرين إذن حين تكلّفين أمثالي.',
      ),
      DialogueLine(
        'Frau Grabowski',
        'Mag sein. Aber wer entscheidet, was dort hängt? Eine Mieterin fürchtet sich vor dem Vogel, sie nennt ihn den Geier. Man kann eine Wand schließlich nicht umblättern.',
        'ربما. لكن من يقرّر ما يُرسم هناك؟ إحدى المستأجرات تخاف من الطائر وتسمّيه النسر. فالجدار لا يمكن قلبه كصفحة.',
      ),
      DialogueLine(
        'Herr Selim',
        'Da haben Sie einen Punkt. Heute lege ich vorab drei Entwürfe in den Hausflur, und die Bewohner stimmen ab. Der Reiher entstand leider, bevor ich so klug war.',
        'أنت محقّة في ذلك. اليوم أضع مسبقاً ثلاثة تصاميم في مدخل العمارة ويصوّت السكّان. وللأسف رُسم مالك الحزين قبل أن أصير بهذا الذكاء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Folge haben die Schmierereien für die Mieter?',
        options: [
          'Die Miete steigt.',
          'Anderswo fehlt Geld.',
          'Die Polizei kommt oft.',
        ],
        answer: 1,
        explanation: '[[Das Geld fehlt dann bei den Heizungen]]: ثمانون ألف يورو كل سنة.',
      ),
      ListeningQuestion(
        'Wie beurteilt Herr Selim das Sprühen von Namen?',
        options: ['Als Anfang jeder Kunst.', 'Als mutige Tat.', 'Als wertlos.'],
        answer: 2,
        explanation: '[[macht keine Kunst]]: هو يتّفق معها في ذلك.',
      ),
      ListeningQuestion(
        'Was geschah in der Lindenstraße?',
        options: [
          'Das Wandbild schützte vor weiteren Schmierereien.',
          'Das Bild wurde übermalt.',
          'Die Mieter malten selbst.',
        ],
        answer: 0,
        explanation: '[[seither ist dort nichts mehr beschmiert worden]]: بعد رسم الطائر.',
      ),
      ListeningQuestion(
        'Welches Bedenken äußert Frau Grabowski?',
        options: [
          'Bilder verblassen schnell.',
          'Anwohner können dem Bild nicht ausweichen.',
          'Künstler sind unzuverlässig.',
        ],
        answer: 1,
        explanation: '[[Man kann eine Wand schließlich nicht umblättern]]: إحدى المستأجرات تخاف من الطائر.',
      ),
      ListeningQuestion(
        'Wie reagiert Herr Selim heute darauf?',
        options: [
          'Er malt nur noch Tiere.',
          'Er arbeitet nur nachts.',
          'Er lässt die Bewohner wählen.',
        ],
        answer: 2,
        explanation: '[[die Bewohner stimmen ab]]: على ثلاثة تصاميم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-44',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Was ist eigentlich Zufall?',
    title: 'محاضرة: ما هي الصدفة؟',
    lines: [
      DialogueLine(
        'Statistikerin',
        'Guten Tag. In diesem Hörsaal sitzen etwa sechzig Personen. Ich wette hundert Euro, dass zwei von Ihnen am selben Tag Geburtstag haben. Wer hält dagegen? Seien Sie gewarnt, ich verliere diese Wette fast nie.',
        'طاب يومكم. في هذه القاعة حوالي ستّين شخصاً. أراهن بمئة يورو أن اثنين منكم ولدا في اليوم نفسه من السنة. من يراهن ضدّي؟ أحذّركم، لا أكاد أخسر هذا الرهان أبداً.',
      ),
      DialogueLine(
        'Statistikerin',
        'Schon ab dreiundzwanzig Personen stehen die Chancen besser als eins zu eins. Unser Gefühl sträubt sich dagegen, weil jeder nur an seinen eigenen Geburtstag denkt, statt an alle möglichen Paare.',
        'منذ ثلاثة وعشرين شخصاً يصير الاحتمال أكبر من النصف. إحساسنا يرفض ذلك لأن كل واحد يفكّر في عيد ميلاده فقط، لا في كل الأزواج الممكنة.',
      ),
      DialogueLine(
        'Statistikerin',
        'Zufall sieht zudem selten zufällig aus. Als ein Musikdienst seine Lieder wirklich beliebig mischte, beschwerten sich die Kunden: Zweimal derselbe Sänger hintereinander, das sei doch kein Zufall! Man baute daraufhin eine Ordnung ein, damit es unordentlicher wirkt.',
        'ثم إن الصدفة نادراً ما تبدو صدفة. عندما خلطت خدمة موسيقى أغانيها عشوائياً حقّاً اشتكى الزبائن: المغنّي نفسه مرّتين متتاليتين، ليست هذه صدفة! فأُدخل عندها ترتيب حتى يبدو الأمر أقلّ ترتيباً.',
      ),
      DialogueLine(
        'Statistikerin',
        'Gefährlich wird das in der Medizin. Häufen sich in einem Dorf Krebsfälle, sucht man sofort einen Schuldigen. Mal gibt es ihn, mal nicht. Ob ein Muster etwas bedeutet, lässt sich nur sagen, wenn man auch die Dörfer zählt, in denen nichts geschah.',
        'ويصير ذلك خطيراً في الطبّ. إذا كثرت حالات السرطان في قرية بحث الناس فوراً عن مذنب. يوجد أحياناً وأحياناً لا. وهل لنمط ما معنى؟ لا يمكن قول ذلك إلا إذا عددنا أيضاً القرى التي لم يحدث فيها شيء.',
      ),
      DialogueLine(
        'Statistikerin',
        'Darf ich nun die Januargeborenen bitten, sich zu erheben? Aha, dort hinten, der Neunzehnte, gleich zweimal. Das Geld spenden wir der Kaffeekasse.',
        'هل لي أن أطلب الآن من مواليد يناير أن يقفوا؟ آها، هناك في الخلف، التاسع عشر، مرّتين. والمال نتبرّع به لصندوق القهوة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum irren sich die meisten bei der Geburtstagswette?',
        options: [
          'Sie rechnen zu langsam.',
          'Sie gehen nur von sich selbst aus.',
          'Sie kennen die anderen nicht.',
        ],
        answer: 1,
        explanation: '[[weil jeder nur an seinen eigenen Geburtstag denkt]]: المهمّ هو عدد الأزواج الممكنة.',
      ),
      ListeningQuestion(
        'Worüber beklagten sich die Kunden des Musikdienstes?',
        options: [
          'Über zu wenige Lieder.',
          'Über alte Musik.',
          'Über Wiederholungen.',
        ],
        answer: 2,
        explanation: '[[Zweimal derselbe Sänger hintereinander]]: مع أن الخلط كان عشوائياً حقّاً.',
      ),
      ListeningQuestion(
        'Was tat der Dienst?',
        options: [
          'Er machte die Reihenfolge weniger zufällig.',
          'Er löschte Lieder.',
          'Er ignorierte die Beschwerden.',
        ],
        answer: 0,
        explanation:
            '[[Man baute daraufhin eine Ordnung ein]]: حتى تبدو عشوائية أكثر.',
      ),
      ListeningQuestion(
        'Was ist bei auffälligen Krankheitszahlen wichtig?',
        options: [
          'Schnell einen Verantwortlichen zu finden.',
          'Auch unauffällige Orte zu betrachten.',
          'Alle Bewohner umzusiedeln.',
        ],
        answer: 1,
        explanation: '[[wenn man auch die Dörfer zählt, in denen nichts geschah]]: وإلا بدا كل تجمّع ذا معنى.',
      ),
      ListeningQuestion(
        'Wie endet die Wette?',
        options: [
          'Niemand meldet sich.',
          'Sie muss zahlen.',
          'Sie behält recht.',
        ],
        answer: 2,
        explanation:
            '[[der Neunzehnte, gleich zweimal]]: شخصان ولدا في 19 يناير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-45',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Köchinnen und ihre Heimat',
    title: 'بودكاست: ثلاث طبّاخات',
    lines: [
      DialogueLine(
        'Kulinarikjournalist',
        'Sie hören „Topf und Deckel“. Drei Frauen, drei Küchen, eine Frage: Was kocht man, wenn man fort ist? Die Antworten haben mich überrascht, und satt geworden bin ich obendrein.',
        'تستمعون إلى «القدر والغطاء». ثلاث نساء وثلاثة مطابخ وسؤال واحد: ماذا يطبخ المرء حين يكون بعيداً؟ فاجأتني الأجوبة، وشبعت فوق ذلك أيضاً.',
      ),
      DialogueLine(
        'Kulinarikjournalist',
        'Leyla führt in Dortmund ein Lokal, das von außen aussieht wie eine Autowerkstatt, weil es eine war. Sie kocht streng nach den Heften ihrer Großmutter aus Aleppo, aufs Gramm genau. Änderungen lehnt sie ab. Wer nachsalzt, erntet einen Blick, den man nicht vergisst.',
        'تدير ليلى في دورتموند مطعماً يبدو من الخارج كورشة سيارات لأنه كان كذلك. تطبخ بدقّة حسب دفاتر جدّتها من حلب، بالغرام. وترفض التغييرات. ومن يزيد الملح يحصد نظرة لا تُنسى.',
      ),
      DialogueLine(
        'Kulinarikjournalist',
        'Ganz anders Marisol aus Peru. Sie hält nichts von Reinheit und füllt Teigtaschen mit Grünkohl. Ihre Landsleute waren empört, bis sie probierten. Zutaten bezieht sie ausschließlich aus einem Umkreis von vierzig Kilometern, mit einer Ausnahme, dem Chili.',
        'ومختلفة تماماً ماريسول من بيرو. لا تؤمن بالنقاء وتحشو الفطائر بالكرنب الأخضر. استاء أبناء بلدها حتى ذاقوا. وتأتي بموادّها من دائرة لا تتجاوز أربعين كيلومتراً، باستثناء واحد هو الفلفل الحارّ.',
      ),
      DialogueLine(
        'Kulinarikjournalist',
        'Und dann Oksana, die gar kein Restaurant besitzt. Sie kocht dienstags in einer Kirchengemeinde Borschtsch für alle, die kommen, und jeder schneidet mit. Rezepte hat sie nie aufgeschrieben. Es gehe ihr, sagte sie, weniger um die Suppe als um das Schälen davor.',
        'ثم أوكسانا التي لا تملك مطعماً أصلاً. تطبخ أيام الثلاثاء في كنيسة محلّية حساء البورشت لكل من يأتي، والجميع يقطّع معها. لم تكتب وصفات قطّ. وقالت إن ما يهمّها ليس الحساء بقدر ما هو التقشير قبله.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Köchin verbindet Traditionen verschiedener Länder.',
        options: ['Leyla', 'Marisol', 'Oksana'],
        answer: 1,
        explanation:
            '[[füllt Teigtaschen mit Grünkohl]]: طبق بيروفي بخضار ألمانية.',
      ),
      ListeningQuestion(
        'Dieser Köchin ist das gemeinsame Tun am wichtigsten.',
        options: ['Leyla', 'Marisol', 'Oksana'],
        answer: 2,
        explanation: '[[weniger um die Suppe als um das Schälen davor]]: الجميع يقطّع معها.',
      ),
      ListeningQuestion(
        'Diese Köchin hält sich genau an schriftliche Vorlagen.',
        options: ['Leyla', 'Marisol', 'Oksana'],
        answer: 0,
        explanation: '[[streng nach den Heften ihrer Großmutter]]: بالغرام.',
      ),
      ListeningQuestion(
        'Diese Köchin achtet auf kurze Transportwege.',
        options: ['Leyla', 'Marisol', 'Oksana'],
        answer: 1,
        explanation: '[[aus einem Umkreis von vierzig Kilometern]]: باستثناء الفلفل الحارّ.',
      ),
      ListeningQuestion(
        'Die Räume dienten früher einem anderen Zweck.',
        options: ['Leyla', 'Marisol', 'Oksana'],
        answer: 0,
        explanation: '[[wie eine Autowerkstatt, weil es eine war]]: المطعم كان ورشة سيارات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-46',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Blindenfußballer',
    title: 'مقابلة مع لاعب كرة قدم كفيف',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Aydin, Sie spielen in der Nationalmannschaft der Blinden. Ich gestehe, ich konnte mir das vor meinem ersten Spiel nicht vorstellen.',
        'سيد آيدن، تلعب في المنتخب الوطني للمكفوفين. أعترف أني لم أستطع أن أتخيّل ذلك قبل أن أشاهد أول مباراة.',
      ),
      DialogueLine(
        'Herr Aydin',
        'Das geht allen so. Im Ball rasseln Metallplättchen, und wer angreift, muss laut „Voy“ rufen, das ist Spanisch und heißt: Ich komme. Vergisst man es, gibt es einen Freistoß. Hinter dem Tor steht jemand, der ruft, wohin geschossen werden soll.',
        'هذا حال الجميع. في الكرة صفائح معدنية تصدر صوتاً، ومن يهاجم عليه أن ينادي بصوت عالٍ «فوي»، وهي كلمة إسبانية تعني: أنا قادم. ومن ينسَها تُحتسب عليه ركلة حرّة. ووراء المرمى شخص ينادي إلى أين تُسدَّد الكرة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Dann muss das Publikum still sein?',
        'إذن على الجمهور أن يصمت؟',
      ),
      DialogueLine(
        'Herr Aydin',
        'Mucksmäuschenstill, solange der Ball läuft. Sehende Fans finden das anfangs quälend. Fällt dann ein Tor, bricht es aus zweitausend Menschen auf einmal heraus. Einen schöneren Jubel gibt es in keinem Stadion.',
        'صمتاً تامّاً ما دامت الكرة تتحرّك. ويجد المشجّعون المبصرون ذلك مرهقاً في البداية. وعندما يسجَّل هدف ينفجر الهتاف من ألفي شخص دفعة واحدة. لا يوجد هتاف أجمل في أيّ ملعب.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum tragen alle Spieler Augenbinden?',
        'لماذا يضع كل اللاعبين عصابة على أعينهم؟',
      ),
      DialogueLine(
        'Herr Aydin',
        'Der Gerechtigkeit wegen. Manche erkennen noch Hell und Dunkel, andere nichts. Ich sah bis siebzehn, dann nahm mir eine Netzhauterkrankung alles binnen weniger Monate.',
        'من أجل العدل. بعضهم ما زال يميّز الضوء من الظلام وآخرون لا يرون شيئاً. كنت أبصر حتى السابعة عشرة، ثم أخذ منّي مرض في الشبكية كل شيء خلال أشهر قليلة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was sollten Sehende anders machen?',
        'ما الذي على المبصرين أن يغيّروه؟',
      ),
      DialogueLine(
        'Herr Aydin',
        'Mich nicht ungefragt am Ärmel über die Straße zerren! Fragen genügt. Und bitte das Wort „sehen“ ruhig benutzen. Ich sage selbst jeden Abend: Wir sehen uns morgen.',
        'ألّا يجرّوني من كمّي عبر الشارع دون أن يسألوني! السؤال يكفي. وليستعملوا كلمة «يرى» بلا حرج. فأنا نفسي أقول كل مساء: نرى بعضنا غداً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Angreifende Spieler müssen sich hörbar ankündigen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[muss laut „Voy“ rufen]]: وإلا احتُسبت ركلة حرّة.',
      ),
      ListeningQuestion(
        'Die Zuschauer dürfen während des gesamten Spiels jubeln.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Mucksmäuschenstill, solange der Ball läuft]]: يهتفون بعد الهدف فقط.',
      ),
      ListeningQuestion(
        'Herr Aydin ist von Geburt an blind.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Ich sah bis siebzehn]]: ثم أصابه مرض في الشبكية.',
      ),
      ListeningQuestion(
        'Die Mannschaft trainiert zweimal in der Woche.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر شيء عن أوقات التدريب.',
      ),
      ListeningQuestion(
        'Er möchte gefragt werden, bevor ihm jemand hilft.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Fragen genügt]]: لا يحبّ أن يُجرّ من كمّه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-47',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Die Rückkehr der Handschrift',
    title: 'نقاش: الكتابة باليد في المدرسة',
    lines: [
      DialogueLine(
        'Frau Wendland',
        'Grit Wendland, ich unterrichte Erstklässler. Seit Jahren kommen Kinder zu mir, die mit zwei Fingern eine Scheibe bedienen, aber keinen Stift halten können. Für mich gehört das Schreiben mit der Hand unbedingt in die Schule.',
        'غريت فيندلاند، أدرّس تلاميذ الصفّ الأول. يأتيني منذ سنوات أطفال يستعملون شاشة بإصبعين لكنهم لا يستطيعون الإمساك بقلم. الكتابة باليد عندي يجب أن تكون في المدرسة حتماً.',
      ),
      DialogueLine(
        'Herr Baptiste',
        'Louis Baptiste, ich bin Legastheniker und Softwareentwickler. Meine Schulzeit war eine einzige rote Korrektur. Hätte man mich tippen lassen, hätte ich früher gemerkt, dass ich etwas zu sagen habe.',
        'لوي باتيست، أعاني من عسر القراءة وأطوّر البرمجيات. كانت سنوات دراستي تصحيحاً أحمر واحداً. لو سمحوا لي بالطباعة لانتبهت أبكر إلى أن لديّ ما أقوله.',
      ),
      DialogueLine(
        'Frau Wendland',
        'Das berührt mich. Solchen Kindern erlaube ich die Tastatur sofort. Den anderen aber täte man keinen Gefallen: Wer von Hand mitschreibt, behält nachweislich mehr, weil er zusammenfassen muss.',
        'هذا يؤثّر فيّ. أسمح لأطفال كهؤلاء بلوحة المفاتيح فوراً. أما الآخرون فلا نخدمهم بذلك: من يدوّن بيده يحفظ أكثر، وهذا مثبت، لأن عليه أن يلخّص.',
      ),
      DialogueLine(
        'Herr Baptiste',
        'Die Studien kenne ich, sie wurden allerdings mit Studierenden gemacht, nicht mit Sechsjährigen. Mich stört weniger die Handschrift als die Schönschrift. Warum bekommt man eine Note dafür, dass ein G hübsch aussieht?',
        'أعرف هذه الدراسات، لكنها أُجريت مع طلاب جامعيين لا مع أطفال في السادسة. لا تزعجني الكتابة باليد بقدر ما يزعجني الخطّ الجميل. لماذا يحصل المرء على علامة لأن حرف G شكله حلو؟',
      ),
      DialogueLine(
        'Frau Wendland',
        'Die Note für Schönschrift habe ich voriges Jahr abgeschafft! Lesbar soll es sein, für die Oma und für einen selbst in zehn Jahren. Mehr verlange ich nicht.',
        'ألغيت علامة الخطّ الجميل في السنة الماضية! يجب أن يكون مقروءاً، للجدّة ولصاحبه نفسه بعد عشر سنوات. لا أطلب أكثر.',
      ),
      DialogueLine(
        'Herr Baptiste',
        'Dann hätte ich gern bei Ihnen das Schreiben gelernt. Meiner Tochter schreibe ich übrigens Zettel in die Brotdose. Von Hand, mit Fehlern. Sie sammelt sie.',
        'كنت أودّ إذن أن أتعلّم الكتابة عندك. وبالمناسبة أكتب لابنتي أوراقاً أضعها في علبة طعامها. باليد وبأخطاء. وهي تجمعها.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was beobachtet Frau Wendland bei Schulanfängern?',
        options: [
          'Sie können schon tippen.',
          'Ihnen fehlt Geschick mit dem Stift.',
          'Sie lesen zu wenig.',
        ],
        answer: 1,
        explanation:
            '[[keinen Stift halten können]]: مع أنهم يستعملون الشاشة بسهولة.',
      ),
      ListeningQuestion(
        'Was bedauert Herr Baptiste?',
        options: [
          'Dass er in der Schule nicht am Computer schreiben durfte.',
          'Dass er Informatiker geworden ist.',
          'Dass er keine Noten bekam.',
        ],
        answer: 0,
        explanation:
            '[[Hätte man mich tippen lassen]]: كان يعاني من عسر القراءة.',
      ),
      ListeningQuestion(
        'Was wendet er gegen die Studien ein?',
        options: [
          'Sie seien veraltet.',
          'Sie seien gefälscht.',
          'Sie betrafen eine andere Altersgruppe.',
        ],
        answer: 2,
        explanation: '[[mit Studierenden gemacht, nicht mit Sechsjährigen]]: النتيجة قد لا تنطبق على الأطفال.',
      ),
      ListeningQuestion(
        'Worin sind sich beide einig?',
        options: [
          'Alle Kinder sollen tippen.',
          'Schöne Schrift soll nicht benotet werden.',
          'Handschrift ist überflüssig.',
        ],
        answer: 1,
        explanation: '[[für Schönschrift habe ich voriges Jahr abgeschafft]]: المهمّ أن يكون الخطّ مقروءاً.',
      ),
      ListeningQuestion(
        'Was verrät Herr Baptiste am Schluss?',
        options: [
          'Er schreibt selbst gelegentlich mit der Hand.',
          'Seine Tochter hat ebenfalls Probleme.',
          'Er möchte Lehrer werden.',
        ],
        answer: 0,
        explanation: '[[Von Hand, mit Fehlern]]: رسائل صغيرة لابنته.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-48',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die verborgene Arbeit der Pilze im Wald',
    title: 'محاضرة: هل تتواصل الأشجار؟',
    lines: [
      DialogueLine(
        'Forstwissenschaftler',
        'Guten Abend. Sie haben gewiss gelesen, Bäume würden miteinander sprechen, einander helfen und ihre Kinder stillen. Diese Bücher verkaufen sich prächtig. Ich möchte heute prüfen, was davon übrig bleibt, wenn man nachmisst.',
        'مساء الخير. لا بدّ أنكم قرأتم أن الأشجار تتحدّث معاً وتتساعد وترضع صغارها. هذه الكتب تُباع بشكل رائع. أودّ اليوم أن أفحص ما يبقى من ذلك عندما نقيس.',
      ),
      DialogueLine(
        'Forstwissenschaftler',
        'Unbestritten ist die Verbindung selbst. Feine Pilzfäden umhüllen die Wurzeln, liefern Wasser und Phosphor und erhalten dafür Zucker. In einem Teelöffel Waldboden stecken davon mehrere Hundert Meter.',
        'أما الارتباط نفسه فلا خلاف عليه. خيوط فطرية دقيقة تحيط بالجذور وتمدّها بالماء والفوسفور وتأخذ مقابل ذلك السكّر. وفي ملعقة صغيرة من تربة الغابة عدّة مئات من الأمتار منها.',
      ),
      DialogueLine(
        'Forstwissenschaftler',
        'Strittig ist, ob große Bäume über dieses Netz gezielt kleine füttern. In Versuchen wanderte tatsächlich Kohlenstoff hinüber. Allerdings nur in winzigen Mengen, und oft blieb er im Pilz stecken, ohne je in den Trieben anzukommen.',
        'والمختلف فيه هو هل تغذّي الأشجار الكبيرة الصغيرة عن قصد عبر هذه الشبكة. انتقل الكربون في التجارب فعلاً. لكن بكمّيات ضئيلة جداً، وكثيراً ما ظلّ عالقاً في الفطر دون أن يصل إلى البراعم أبداً.',
      ),
      DialogueLine(
        'Forstwissenschaftler',
        'Weshalb stört mich das Bild von der liebevollen Baummutter? Weil es den eigentlichen Akteur übersieht. Der Pilz ist kein Kabel. Er verteilt nach eigenem Vorteil, wie ein Händler, der mehrere Kunden gegeneinander ausspielt.',
        'لماذا تزعجني صورة الشجرة الأمّ الحنون؟ لأنها تغفل الفاعل الحقيقي. الفطر ليس سلكاً. هو يوزّع حسب مصلحته هو، كتاجر يلعب بعدّة زبائن بعضهم ضدّ بعض.',
      ),
      DialogueLine(
        'Forstwissenschaftler',
        'Muss man den Wald deshalb weniger lieben? Im Gegenteil. Man muss ihm nur nicht unsere Gefühle leihen, um ihn zu schützen. Wer schweres Gerät über nassen Boden fahren lässt, zerreißt dieses Geflecht für Jahrzehnte, und das genügt als Argument.',
        'هل علينا أن نحبّ الغابة أقلّ لهذا السبب؟ بالعكس. لا نحتاج فقط إلى أن نعيرها مشاعرنا حتى نحميها. من يسمح لآلات ثقيلة بأن تسير على تربة مبلّلة يمزّق هذا النسيج لعقود، وهذا يكفي حجّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Ziel des Vortrags?',
        options: [
          'Ein Buch vorzustellen.',
          'Verbreitete Behauptungen zu überprüfen.',
          'Den Wald als Familie zu beschreiben.',
        ],
        answer: 1,
        explanation: '[[was davon übrig bleibt, wenn man nachmisst]]: يفحص ما تقوله الكتب الشائعة.',
      ),
      ListeningQuestion(
        'Was tauschen Pilz und Baum aus?',
        options: [
          'Wasser und Nährstoffe gegen Zucker.',
          'Licht gegen Wärme.',
          'Samen gegen Wasser.',
        ],
        answer: 0,
        explanation: '[[liefern Wasser und Phosphor und erhalten dafür Zucker]]: هذا الارتباط لا خلاف عليه.',
      ),
      ListeningQuestion(
        'Was ergaben die Versuche zur Versorgung kleiner Bäume?',
        options: [
          'Sie bekommen große Mengen.',
          'Es wurde kein Austausch gemessen.',
          'Der Nutzen ist nicht eindeutig belegt.',
        ],
        answer: 2,
        explanation:
            '[[ohne je in den Trieben anzukommen]]: والكمّيات كانت ضئيلة.',
      ),
      ListeningQuestion(
        'Warum vergleicht er den Pilz mit einem Händler?',
        options: [
          'Weil er langsam arbeitet.',
          'Weil er eigene Interessen verfolgt.',
          'Weil er Geld kostet.',
        ],
        answer: 1,
        explanation:
            '[[Er verteilt nach eigenem Vorteil]]: ليس مجرّد سلك بين الأشجار.',
      ),
      ListeningQuestion(
        'Was fordert er für den Wald?',
        options: [
          'Mehr Gefühl.',
          'Mehr neue Bäume.',
          'Rücksicht auf den Boden.',
        ],
        answer: 2,
        explanation:
            '[[schweres Gerät über nassen Boden]]: يمزّق الشبكة لعقود.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-49',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Hörspiele für lange Fahrten',
    title: 'بودكاست: ثلاث تمثيليات إذاعية للرحلات الطويلة',
    lines: [
      DialogueLine(
        'Gastgeberin',
        'Hallo und willkommen zu „Ohrenbetäubend leise“. Die Ferien stehen bevor und mit ihnen der Stau. Drei Hörspiele habe ich ausgewählt, mit denen selbst eine Vollsperrung erträglich wird.',
        'مرحباً وأهلاً بكم في «هادئ حتى الصمم». العطلة على الأبواب ومعها الزحام. اخترت ثلاث تمثيليات إذاعية يصير معها حتى إغلاق الطريق السريع محتملاً.',
      ),
      DialogueLine(
        'Gastgeberin',
        '„Leuchtturm Süd“ dauert neun Stunden und hat genau zwei Sprecher. Zwei Wärter, die sich nicht ausstehen können, warten auf die Ablösung, und sie kommt nicht. Man ahnt früh, wie es ausgeht, und hört trotzdem weiter, weil die Stimmen so fabelhaft sind. Für Kinder ist das freilich nichts.',
        '«المنارة الجنوبية» مدّتها تسع ساعات وفيها متحدّثان فقط. حارسان لا يطيق أحدهما الآخر ينتظران من يحلّ محلّهما، ولا يأتي أحد. يحدس المستمع النهاية مبكّراً ومع ذلك يواصل لأن الأصوات رائعة. لكنها طبعاً ليست للأطفال.',
      ),
      DialogueLine(
        'Gastgeberin',
        '„Omas Raumschiff“ lief ursprünglich im Kinderprogramm. Unterschätzen Sie es nicht! Zwischen den Albernheiten geht es um das Vergessen: Die Großmutter hält das Pflegeheim für ein Schiff, und nach und nach spielen alle mit. Ich musste auf den Parkplatz fahren, weil ich nichts mehr sah.',
        '«مركبة الجدّة الفضائية» كانت في الأصل في برنامج الأطفال. لا تستهينوا بها! بين الطرائف يدور الأمر حول النسيان: تظنّ الجدّة دار الرعاية مركبة، وشيئاً فشيئاً يشاركها الجميع اللعبة. اضطررت إلى التوقّف في الموقف لأني لم أعد أرى شيئاً من الدموع.',
      ),
      DialogueLine(
        'Gastgeberin',
        '„Protokoll 17“ schließlich beruht auf echten Funksprüchen eines Rettungseinsatzes von 1986. Kein Erzähler, keine Musik, nur Rauschen und knappe Sätze. Die Angehörigen haben zugestimmt, was mich beruhigt hat. Es ist das kürzeste der drei und das einzige, das ich nie wieder hören werde.',
        'وأخيراً «المحضر 17» الذي يستند إلى رسائل لاسلكية حقيقية من عملية إنقاذ سنة 1986. لا راوٍ ولا موسيقى، بل تشويش وجمل قصيرة فقط. وقد وافق الأقارب، وهذا طمأنني. هي أقصر الثلاث والوحيدة التي لن أسمعها مرّة أخرى أبداً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Dieses Hörspiel verwendet Originalmaterial.',
        options: ['Leuchtturm Süd', 'Omas Raumschiff', 'Protokoll 17'],
        answer: 2,
        explanation:
            '[[beruht auf echten Funksprüchen]]: من عملية إنقاذ حقيقية.',
      ),
      ListeningQuestion(
        'Der Schluss überrascht hier nicht.',
        options: ['Leuchtturm Süd', 'Omas Raumschiff', 'Protokoll 17'],
        answer: 0,
        explanation:
            '[[Man ahnt früh, wie es ausgeht]]: تواصل الاستماع بسبب الأصوات.',
      ),
      ListeningQuestion(
        'Es behandelt ein ernstes Thema auf heitere Weise.',
        options: ['Leuchtturm Süd', 'Omas Raumschiff', 'Protokoll 17'],
        answer: 1,
        explanation: '[[Zwischen den Albernheiten geht es um das Vergessen]]: جدّة في دار رعاية.',
      ),
      ListeningQuestion(
        'Im Mittelpunkt steht ein persönlicher Konflikt.',
        options: ['Leuchtturm Süd', 'Omas Raumschiff', 'Protokoll 17'],
        answer: 0,
        explanation: '[[Zwei Wärter, die sich nicht ausstehen können]]: [[nicht ausstehen]] يعني لا يطيق.',
      ),
      ListeningQuestion(
        'Es verzichtet auf übliche Mittel des Genres.',
        options: ['Leuchtturm Süd', 'Omas Raumschiff', 'Protokoll 17'],
        answer: 2,
        explanation: '[[Kein Erzähler, keine Musik]]: تشويش وجمل قصيرة فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-50',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Bergführerin über das schwindende Eis',
    title: 'مقابلة مع مرشدة جبلية عن الجليد',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Caduff, Sie führen in dritter Generation Gäste auf den Gletscher. Erkennt Ihr Großvater ihn noch wieder?',
        'سيدة كادوف، تقودين الضيوف إلى النهر الجليدي في الجيل الثالث. هل ما زال جدّك يتعرّف عليه؟',
      ),
      DialogueLine(
        'Frau Caduff',
        'Er ist vierundneunzig und will nicht mehr hinauf. Zu seiner Zeit trat man aus der Hütte direkt aufs Eis. Heute steigt man vierhundert Leitersprossen hinab, und jedes Jahr schrauben wir unten welche an.',
        'عمره أربع وتسعون سنة ولم يعد يريد الصعود. في زمانه كان المرء يخرج من الكوخ إلى الجليد مباشرة. واليوم ننزل أربعمئة درجة سلّم، وكل سنة نثبّت درجات أخرى في الأسفل.',
      ),
      DialogueLine(
        'Moderator',
        'Taucht aus dem Eis auch manches auf?',
        'هل يظهر من الجليد شيء أيضاً؟',
      ),
      DialogueLine(
        'Frau Caduff',
        'Skier aus Holz, ein Postsack, 2017 ein Ehepaar, das seit 1942 vermisst war. Sie lagen nebeneinander, die Uhr ging natürlich nicht mehr. Die beiden Töchter waren damals Kinder, sie konnten sie endlich begraben.',
        'زلّاجات خشبية وكيس بريد، وفي سنة 2017 زوجان مفقودان منذ 1942. كانا متجاورين، والساعة متوقّفة طبعاً. كانت ابنتاهما طفلتين آنذاك، واستطاعتا أخيراً أن تدفناهما.',
      ),
      DialogueLine(
        'Moderator',
        'Hat Ihr Beruf noch Zukunft?',
        'هل لمهنتك مستقبل بعد؟',
      ),
      DialogueLine(
        'Frau Caduff',
        'Die Berge laufen nicht weg, aber sie werden unruhiger. Der Frost hielt Felsen zusammen, die jetzt herabstürzen. Drei meiner liebsten Routen habe ich gestrichen. Dafür kommen Schulklassen, denen ich zeige, wo ich als Kind Schlitten fuhr. Da ist jetzt ein See.',
        'الجبال لن تهرب، لكنها تصير أكثر اضطراباً. كان الصقيع يمسك صخوراً تتساقط الآن. ألغيت ثلاثة من أحبّ مساراتي إليّ. وفي المقابل تأتي صفوف مدرسية أريها أين كنت أتزلّج بالمزلجة وأنا طفلة. هناك الآن بحيرة.',
      ),
      DialogueLine(
        'Moderator',
        'Werden Sie manchmal wütend?',
        'هل تغضبين أحياناً؟',
      ),
      DialogueLine(
        'Frau Caduff',
        'Wenn jemand mit dem Hubschrauber einfliegt, um das Eis „noch schnell“ zu fotografieren. Ich sage dann nichts. Ich lasse ihn die Leiter hinaufsteigen, zu Fuß.',
        'عندما يأتي أحد بالمروحية ليصوّر الجليد «بسرعة قبل فوات الأوان». لا أقول شيئاً عندها. أتركه يصعد السلّم على قدميه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Weg zum Eis wird von Jahr zu Jahr länger.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[jedes Jahr schrauben wir unten welche an]]: يقصد درجات السلّم.',
      ),
      ListeningQuestion(
        'Das Ehepaar wurde bald nach dem Unglück gefunden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[das seit 1942 vermisst war]]: لم يُعثر عليهما إلا سنة 2017.',
      ),
      ListeningQuestion(
        'Durch das Tauen sind einige Strecken gefährlich geworden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Der Frost hielt Felsen zusammen, die jetzt herabstürzen]]: لذلك ألغت ثلاثة مسارات.',
      ),
      ListeningQuestion(
        'Ihre Kinder wollen den Beruf übernehmen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تذكر أولادها في المقابلة.',
      ),
      ListeningQuestion(
        'Sie kritisiert Hubschrauberbesucher offen im Gespräch.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Ich sage dann nichts]]: تتركهم يصعدون السلّم فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-51',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Brauchen Roboter Rechte?',
    title: 'نقاش: هل تحتاج الروبوتات إلى حقوق؟',
    lines: [
      DialogueLine(
        'Frau Prof. Lenz',
        'Miriam Lenz, Rechtsphilosophin. Die Frage klingt albern, ich weiß. Vor zweihundert Jahren klang es genauso albern, dass eine Aktiengesellschaft vor Gericht klagen kann. Rechte setzen kein Herz voraus.',
        'ميريام لنتس، فيلسوفة قانون. يبدو السؤال سخيفاً، أعرف. وقبل مئتي سنة كان يبدو سخيفاً بالقدر نفسه أن ترفع شركة مساهمة دعوى أمام المحكمة. الحقوق لا تشترط قلباً.',
      ),
      DialogueLine(
        'Herr Dahlke',
        'Uwe Dahlke, ich baue Industrieroboter. Wenn meine Maschine jemanden verletzt, hafte ich, und so soll es bleiben. Sobald der Roboter selbst verantwortlich ist, reiben sich die Hersteller die Hände.',
        'أوفه دالكه، أصنع روبوتات صناعية. إذا آذت آلتي أحداً فالمسؤول أنا، وهكذا يجب أن يبقى الأمر. وحالما يصير الروبوت نفسه مسؤولاً سيفرك المصنّعون أيديهم فرحاً.',
      ),
      DialogueLine(
        'Frau Prof. Lenz',
        'Das ist in der Tat das stärkste Gegenargument. Darum rede ich auch nicht von Menschenrechten, sondern von einer Kasse, aus der Opfer entschädigt werden, wenn sich kein Schuldiger finden lässt.',
        'هذه فعلاً أقوى حجّة مضادّة. لذلك لا أتحدّث عن حقوق الإنسان، بل عن صندوق يُعوَّض منه الضحايا إذا لم يوجد مذنب.',
      ),
      DialogueLine(
        'Herr Dahlke',
        'Über eine Kasse lässt sich reden, dafür brauche ich aber keine neue Person im Gesetz. Es genügt eine Pflichtversicherung wie beim Auto.',
        'يمكن الحديث عن صندوق، لكني لا أحتاج لذلك إلى شخص جديد في القانون. يكفي تأمين إلزامي كما في السيارة.',
      ),
      DialogueLine(
        'Frau Prof. Lenz',
        'Vielleicht läuft es darauf hinaus. Mich beschäftigt noch etwas: Kinder, die einen sprechenden Roboter treten, während er „Aua“ sagt. Ihm schadet das nicht. Den Kindern schon.',
        'ربما ينتهي الأمر إلى ذلك. وهناك شيء آخر يشغلني: أطفال يركلون روبوتاً ناطقاً وهو يقول «آخ». هذا لا يضرّه. لكنه يضرّ الأطفال.',
      ),
      DialogueLine(
        'Herr Dahlke',
        'Da bin ich als Vater ganz bei Ihnen. Mein Sohn bedankt sich beim Staubsauger, und ich habe beschlossen, ihn nicht zu korrigieren.',
        'أنا كأب معك تماماً في ذلك. ابني يشكر المكنسة، وقرّرت ألّا أصحّح له.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wozu erwähnt Frau Lenz die Aktiengesellschaft?',
        options: [
          'Auch Nichtmenschen können Rechte haben.',
          'Firmen haben zu viel Macht.',
          'Gerichte arbeiten zu langsam.',
        ],
        answer: 0,
        explanation: '[[Rechte setzen kein Herz voraus]]: الشركة ليست إنساناً ومع ذلك لها حقوق.',
      ),
      ListeningQuestion(
        'Was befürchtet Herr Dahlke?',
        options: [
          'Dass Roboter klüger werden als Menschen.',
          'Dass sich Hersteller aus der Verantwortung ziehen.',
          'Dass seine Firma schließen muss.',
        ],
        answer: 1,
        explanation: '[[reiben sich die Hersteller die Hände]]: لأنهم لن يتحمّلوا المسؤولية.',
      ),
      ListeningQuestion(
        'Welchen Vorschlag macht er statt neuer Rechte?',
        options: [
          'Ein Verbot gefährlicher Maschinen.',
          'Eine Prüfung durch den Staat.',
          'Eine vorgeschriebene Versicherung.',
        ],
        answer: 2,
        explanation: '[[Es genügt eine Pflichtversicherung wie beim Auto]]: بلا شخص جديد في القانون.',
      ),
      ListeningQuestion(
        'Warum sorgt sich Frau Lenz um tretende Kinder?',
        options: [
          'Der Roboter ist teuer.',
          'Das Verhalten prägt ihren Charakter.',
          'Sie könnten sich verletzen.',
        ],
        answer: 1,
        explanation: '[[Ihm schadet das nicht. Den Kindern schon]]: المشكلة في سلوك الطفل لا في الآلة.',
      ),
      ListeningQuestion(
        'Was lässt Herr Dahlke seinen Sohn tun?',
        options: [
          'Höflich zu Geräten sein.',
          'Roboter bauen.',
          'Den Haushalt machen.',
        ],
        answer: 0,
        explanation:
            '[[Mein Sohn bedankt sich beim Staubsauger]]: وقرّر ألّا يصحّح له.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-52',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum wir lachen',
    title: 'محاضرة: لماذا نضحك',
    lines: [
      DialogueLine(
        'Psychologin',
        'Guten Morgen. Ein Forscher hat zwölfhundert Situationen notiert, in denen Menschen lachten. Nur bei jeder sechsten war etwas Lustiges gesagt worden. Häufige Auslöser waren Sätze wie: „Na, dann bis morgen.“',
        'صباح الخير. سجّل باحث ألفاً ومئتي موقف ضحك فيه الناس. في واحد فقط من كل ستّة قيل شيء مضحك. وكانت المحفّزات الشائعة جملاً مثل: «حسناً، إلى الغد إذن».',
      ),
      DialogueLine(
        'Psychologin',
        'Lachen ist also selten eine Antwort auf Komik. Es ist ein Signal: Ich gehöre dazu, von mir droht keine Gefahr. Sind wir allein, lachen wir dreißigmal seltener, selbst wenn derselbe Film läuft.',
        'فالضحك إذن نادراً ما يكون جواباً على ما هو مضحك. إنه إشارة: أنا منكم ولا خطر منّي. وعندما نكون وحدنا نضحك ثلاثين مرّة أقلّ، حتى لو عُرض الفيلم نفسه.',
      ),
      DialogueLine(
        'Psychologin',
        'Auch Ratten tun es, nebenbei bemerkt. Kitzelt man sie, stoßen sie Laute aus, die für unser Ohr zu hoch sind. Sie laufen der Hand des Forschers anschließend hinterher, weil sie mehr davon möchten.',
        'والجرذان تفعل ذلك أيضاً بالمناسبة. إذا دُغدغت أصدرت أصواتاً أعلى من أن تسمعها أذننا. ثم تجري وراء يد الباحث لأنها تريد المزيد.',
      ),
      DialogueLine(
        'Psychologin',
        'Weniger niedlich ist die Kehrseite. Dasselbe Lachen, das eine Gruppe verbindet, kann einen Einzelnen ausschließen. Ob wir jemanden an- oder auslachen, unterscheidet nur eine Vorsilbe, für den Betroffenen liegen Welten dazwischen.',
        'أما الوجه الآخر فأقلّ لطفاً. الضحك نفسه الذي يجمع مجموعة يمكن أن يقصي فرداً. وما يفرّق بين أن نبتسم لأحد وأن نسخر منه في الألمانية مقطع واحد، لكن الفرق عند المعنيّ عالم كامل.',
      ),
      DialogueLine(
        'Psychologin',
        'Kann man es vortäuschen? Durchaus, doch wir merken es. Echtes Lachen beginnt im Bauch und raubt uns für Sekunden die Kontrolle über den Atem. Probieren Sie einmal, dabei gleichzeitig einen Stift aufzuheben.',
        'هل يمكن التظاهر به؟ نعم، لكننا نلاحظ ذلك. الضحك الحقيقي يبدأ من البطن ويسلبنا لثوانٍ السيطرة على التنفّس. جرّبوا أن ترفعوا قلماً من الأرض في الوقت نفسه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ergab die Beobachtung des Forschers?',
        options: [
          'Witze wirken fast immer.',
          'Gelacht wird meist ohne komischen Anlass.',
          'Menschen lachen immer seltener.',
        ],
        answer: 1,
        explanation: '[[Nur bei jeder sechsten war etwas Lustiges gesagt worden]]: جمل عادية تماماً تكفي.',
      ),
      ListeningQuestion(
        'Welche Funktion hat Lachen vor allem?',
        options: [
          'Es fördert die Gesundheit.',
          'Es vertreibt Langeweile.',
          'Es schafft Zugehörigkeit.',
        ],
        answer: 2,
        explanation: '[[Ich gehöre dazu, von mir droht keine Gefahr]]: لذلك نضحك وحدنا أقلّ بكثير.',
      ),
      ListeningQuestion(
        'Woran erkennt man, dass Ratten das Kitzeln mögen?',
        options: [
          'Sie suchen die Hand des Forschers.',
          'Sie werden still.',
          'Sie schlafen danach ein.',
        ],
        answer: 0,
        explanation: '[[laufen der Hand des Forschers anschließend hinterher]]: تريد المزيد.',
      ),
      ListeningQuestion(
        'Welche negative Seite beschreibt sie?',
        options: [
          'Lachen macht unaufmerksam.',
          'Lachen kann jemanden ausgrenzen.',
          'Lachen wirkt unhöflich.',
        ],
        answer: 1,
        explanation: '[[kann einen Einzelnen ausschließen]]: [[auslachen]] يعني يسخر من.',
      ),
      ListeningQuestion(
        'Was ist typisch für echtes Lachen?',
        options: [
          'Es ist besonders laut.',
          'Es dauert lange.',
          'Man beherrscht kurz seinen Atem nicht.',
        ],
        answer: 2,
        explanation: '[[die Kontrolle über den Atem]]: لثوانٍ قليلة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-53',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Reisende, drei Fehler',
    title: 'بودكاست: ثلاثة مسافرين وثلاثة أخطاء',
    lines: [
      DialogueLine(
        'Gastgeber',
        'Hier ist „Falsch abgebogen“. Reiseberichte erzählen meist vom Gelingen. Mich interessiert das Gegenteil, und drei Hörer haben mir ihre schlimmsten Patzer geschickt.',
        'هنا «انعطاف خاطئ». تحكي تقارير السفر غالباً عن النجاح. ويهمّني العكس، وقد أرسل إليّ ثلاثة مستمعين أسوأ أخطائهم.',
      ),
      DialogueLine(
        'Gastgeber',
        'Jochen wollte nach Sydney und buchte das günstigste Ticket. Stutzig wurde er erst, als die Maschine immer kleiner und die Landschaft immer weißer wurde. Er landete in Sydney, Kanada, im Februar, in Sandalen. Eine Familie nahm ihn auf, inzwischen fährt er jedes Jahr hin.',
        'أراد يوخن السفر إلى سيدني وحجز أرخص تذكرة. ولم يشكّ إلا حين صارت الطائرة أصغر فأصغر والمنظر أكثر بياضاً. هبط في سيدني في كندا، في فبراير، بالصندل. استضافته عائلة، وصار يذهب إليها كل سنة.',
      ),
      DialogueLine(
        'Gastgeber',
        'Renate lobte in Japan das Essen, indem sie ihren Teller fotografierte, umrührte und die Stäbchen senkrecht in den Reis steckte. Am Tisch wurde es totenstill. So nämlich stellt man ihn dort Verstorbenen hin. Geschimpft hat niemand, und gerade das findet sie bis heute am peinlichsten.',
        'أما ريناته فمدحت الطعام في اليابان بأن صوّرت طبقها وحرّكته وغرزت العيدان عمودياً في الأرزّ. فساد صمت الموت على المائدة. فهكذا يُقدَّم هناك للموتى. لم يوبّخها أحد، وهذا بالذات ما زالت تجده الأكثر إحراجاً.',
      ),
      DialogueLine(
        'Gastgeber',
        'Und Pit verließ sich auf sein Navigationsgerät. Es leitete ihn in den Alpen über einen Wanderweg, bis der Lieferwagen zwischen zwei Felsen klemmte. Geborgen wurde er per Hubschrauber, die Rechnung zahlt er noch zwei Jahre ab. Neben dem Weg hatte ein Schild gestanden, er hielt es für Werbung.',
        'واعتمد بيت على جهاز الملاحة. قاده في جبال الألب عبر مسار للمشاة حتى علقت الشاحنة الصغيرة بين صخرتين. وأُنقذت بمروحية، وما زال يسدّد الفاتورة سنتين أخريين. وكانت إلى جانب الطريق لافتة ظنّها إعلاناً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Aus dem Missgeschick entstand etwas Dauerhaftes.',
        options: ['Jochen', 'Renate', 'Pit'],
        answer: 0,
        explanation: '[[inzwischen fährt er jedes Jahr hin]]: إلى العائلة التي استضافته.',
      ),
      ListeningQuestion(
        'Diese Person verletzte unwissentlich eine Sitte.',
        options: ['Jochen', 'Renate', 'Pit'],
        answer: 1,
        explanation: '[[So nämlich stellt man ihn dort Verstorbenen hin]]: الأرزّ بعيدان عمودية.',
      ),
      ListeningQuestion(
        'Diese Person leidet noch heute finanziell darunter.',
        options: ['Jochen', 'Renate', 'Pit'],
        answer: 2,
        explanation:
            '[[die Rechnung zahlt er noch zwei Jahre ab]]: ثمن المروحية.',
      ),
      ListeningQuestion(
        'Diese Person übersah einen Hinweis.',
        options: ['Jochen', 'Renate', 'Pit'],
        answer: 2,
        explanation: '[[er hielt es für Werbung]]: يقصد اللافتة بجانب الطريق.',
      ),
      ListeningQuestion(
        'Diese Person war falsch gekleidet.',
        options: ['Jochen', 'Renate', 'Pit'],
        answer: 0,
        explanation: '[[im Februar, in Sandalen]]: هبط في كندا لا في أستراليا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-54',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Stadtplanerin für die Nacht',
    title: 'مقابلة مع مسؤولة الحياة الليلية',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Oduya, Sie sind Nachtbürgermeisterin. Schlafen Sie überhaupt?',
        'سيدة أودويا، أنت «عمدة الليل». هل تنامين أصلاً؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Von vier bis elf, wie ein Stein. Die Stadt nach zehn Uhr abends besteht für die meisten Ämter nur aus Beschwerden. Mich hat man eingestellt, weil jemand auch mit den Leuten reden sollte, die dann arbeiten oder tanzen.',
        'من الرابعة إلى الحادية عشرة كالحجر. المدينة بعد العاشرة مساءً ليست عند أغلب الدوائر إلا شكاوى. وُظّفت لأن أحداً يجب أن يتحدّث أيضاً مع الذين يعملون أو يرقصون حينها.',
      ),
      DialogueLine(
        'Moderator',
        'Was war Ihr erster Erfolg?',
        'ما كان أول نجاح لك؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Einundzwanzig Lampen. Krankenschwestern liefen nach der Spätschicht durch einen dunklen Park, weil der letzte Bus acht Minuten zu früh fuhr. Wir haben Licht installiert und den Fahrplan verschoben. Kosten: lächerlich. Darauf gekommen war vorher niemand.',
        'واحد وعشرون مصباحاً. كانت الممرّضات يمشين بعد الوردية المتأخّرة في حديقة مظلمة لأن آخر حافلة كانت تنطلق أبكر بثماني دقائق. ركّبنا الإضاءة وغيّرنا الجدول. التكلفة تافهة. ولم يخطر ذلك لأحد من قبل.',
      ),
      DialogueLine(
        'Moderator',
        'Und wenn sich Anwohner und Clubs streiten?',
        'وعندما يتخاصم الجيران والنوادي؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Dann setze ich beide um Mitternacht auf den Balkon des Klägers. Der Clubbesitzer hört zum ersten Mal, wie laut es ist. Der Anwohner merkt, dass der Lärm von den Rauchern kommt, nicht von der Musik.',
        'عندها أجلس الاثنين في منتصف الليل على شرفة المشتكي. يسمع صاحب النادي لأول مرّة كم هو عالٍ الصوت. ويلاحظ الجار أن الضجيج من المدخّنين لا من الموسيقى.',
      ),
      DialogueLine(
        'Moderator',
        'Was fehlt der Stadt nachts noch?',
        'ماذا ينقص المدينة ليلاً بعد؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Ein Ort, an dem man um drei sitzen darf, ohne zu trinken oder zu kaufen. Eine Bibliothek zum Beispiel. Der Stadtrat hat gelacht. Das tat er bei den Lampen auch.',
        'مكان يُسمح للمرء أن يجلس فيه في الثالثة ليلاً دون أن يشرب أو يشتري. مكتبة مثلاً. ضحك مجلس المدينة. وقد ضحك من المصابيح أيضاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Frau Oduya vermittelt zwischen Verwaltung und nächtlicher Bevölkerung.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[mit den Leuten reden sollte, die dann arbeiten oder tanzen]]: لذلك وُظّفت.',
      ),
      ListeningQuestion(
        'Die Beleuchtung des Parks war sehr kostspielig.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Kosten: lächerlich]]: [[lächerlich]] هنا يعني زهيدة جداً.',
      ),
      ListeningQuestion(
        'Andere deutsche Städte haben das Amt inzwischen übernommen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تتحدّث عن مدن أخرى.',
      ),
      ListeningQuestion(
        'Bei Konflikten lässt sie beide Seiten dasselbe hören.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[setze ich beide um Mitternacht auf den Balkon des Klägers]]: فيفهم كل طرف الآخر.',
      ),
      ListeningQuestion(
        'Der Stadtrat unterstützt ihre Idee einer Nachtbibliothek.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Der Stadtrat hat gelacht]]: كما ضحك من المصابيح.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-55',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Lernen ohne Schmerz?',
    title: 'نقاش: هل على الموسيقيّ أن يتعذّب؟',
    lines: [
      DialogueLine(
        'Frau Kowalska',
        'Ewa Kowalska, ich war Tänzerin an der Staatsoper. Mit neun kam ich ins Internat, mit neunundzwanzig war meine Hüfte zerstört. Meine Schülerinnen sollen tanzen, bis sie siebzig sind. Dafür opfere ich gern ein paar Medaillen.',
        'إيفا كوفالسكا، كنت راقصة في دار الأوبرا. دخلت المدرسة الداخلية في التاسعة، وفي التاسعة والعشرين كان وركي مدمّراً. أريد لتلميذاتي أن يرقصن حتى السبعين. وأضحّي من أجل ذلك بسرور ببعض الميداليات.',
      ),
      DialogueLine(
        'Herr Brunner',
        'Stefan Brunner, Trainer im Leistungsturnen. Ihre Geschichte ist leider kein Einzelfall. Dennoch wehre ich mich gegen die Vorstellung, Höchstleistung sei ohne Entbehrung zu haben. Wer das jungen Leuten verspricht, belügt sie.',
        'شتيفان برونر، مدرّب جمباز تنافسي. قصّتك للأسف ليست حالة فريدة. ومع ذلك أعترض على فكرة أن الإنجاز الأعلى ممكن بلا حرمان. ومن يعد الشباب بذلك يكذب عليهم.',
      ),
      DialogueLine(
        'Frau Kowalska',
        'Anstrengung habe ich nie bestritten. Es ist ein Unterschied, ob jemand müde ist oder gedemütigt. Meine Lehrerin wog uns vor der ganzen Gruppe.',
        'لم أنكر الجهد قطّ. هناك فرق بين أن يكون المرء متعباً وأن يكون مهاناً. كانت معلّمتي تزننا أمام المجموعة كلّها.',
      ),
      DialogueLine(
        'Herr Brunner',
        'So etwas führt bei uns heute zur Entlassung, und zwar fristlos. Seit fünf Jahren dürfen Eltern jederzeit in die Halle, vorher waren die Türen zu. Ich gebe zu, dass ich anfangs dagegen war.',
        'شيء كهذا يؤدّي عندنا اليوم إلى الفصل، وفوراً. منذ خمس سنوات يحقّ للأهل أن يدخلوا القاعة في أيّ وقت، وكانت الأبواب قبلها مغلقة. وأعترف أني كنت ضدّ ذلك في البداية.',
      ),
      DialogueLine(
        'Frau Kowalska',
        'Was hat Sie umgestimmt?',
        'ما الذي غيّر رأيك؟',
      ),
      DialogueLine(
        'Herr Brunner',
        'Meine eigene Tochter hat mit zwölf aufgehört und mir erst zwei Jahre später gesagt, weshalb. Seither frage ich jedes Kind einmal im Monat, ob es noch will. Und ich halte die Antwort aus.',
        'ابنتي أنا توقّفت في الثانية عشرة ولم تقل لي السبب إلا بعد سنتين. ومنذ ذلك الحين أسأل كل طفل مرّة في الشهر هل ما زال يريد. وأتحمّل الجواب.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist Frau Kowalska beim Unterrichten am wichtigsten?',
        options: [
          'Viele Auszeichnungen.',
          'Die langfristige Gesundheit.',
          'Ein früher Beginn.',
        ],
        answer: 1,
        explanation: '[[sollen tanzen, bis sie siebzig sind]]: وركها هي دُمّر في التاسعة والعشرين.',
      ),
      ListeningQuestion(
        'Welche Position vertritt Herr Brunner?',
        options: [
          'Spitzenleistung verlangt Verzicht.',
          'Kinder brauchen strenge Strafen.',
          'Wettkämpfe sind überflüssig.',
        ],
        answer: 0,
        explanation: '[[Höchstleistung sei ohne Entbehrung zu haben]]: هو يعترض على هذه الفكرة.',
      ),
      ListeningQuestion(
        'Was unterscheidet Frau Kowalska voneinander?',
        options: [
          'Tanz und Turnen.',
          'Talent und Fleiß.',
          'Mühe und Erniedrigung.',
        ],
        answer: 2,
        explanation: '[[ob jemand müde ist oder gedemütigt]]: معلّمتها كانت تزن التلميذات أمام الجميع.',
      ),
      ListeningQuestion(
        'Was hat sich in Herrn Brunners Halle verändert?',
        options: [
          'Das Training ist kürzer.',
          'Eltern können zuschauen.',
          'Es gibt nur noch Trainerinnen.',
        ],
        answer: 1,
        explanation: '[[dürfen Eltern jederzeit in die Halle]]: كانت الأبواب مغلقة من قبل.',
      ),
      ListeningQuestion(
        'Wodurch änderte er seine Meinung?',
        options: [
          'Durch eine Erfahrung in der Familie.',
          'Durch ein neues Gesetz.',
          'Durch einen Zeitungsartikel.',
        ],
        answer: 0,
        explanation: '[[Meine eigene Tochter hat mit zwölf aufgehört]]: قالت له السبب بعد سنتين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-56',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Kunst des Weglassens',
    title: 'محاضرة: فنّ الحذف في التصميم',
    lines: [
      DialogueLine(
        'Designtheoretiker',
        'Guten Tag. Zeigt man Menschen eine wackelige Brücke aus Bausteinen und bittet sie, diese zu stabilisieren, dann fügen fast alle etwas hinzu. Dabei würde es genügen, einen einzigen Stein zu entfernen.',
        'طاب يومكم. إذا عرضنا على الناس جسراً مهتزّاً من المكعّبات وطلبنا أن يثبّتوه أضاف كلّهم تقريباً شيئاً. مع أنه يكفي أن يُزال مكعّب واحد.',
      ),
      DialogueLine(
        'Designtheoretiker',
        'Dieses Experiment stammt von einem Ingenieur, dessen dreijähriger Sohn ihm beim Spielen zuvorkam. Der Kleine nahm den störenden Klotz einfach weg. Der Vater hatte schon nach einem weiteren gegriffen.',
        'هذه التجربة لمهندس سبقه ابنه ذو السنوات الثلاث أثناء اللعب. أزال الصغير المكعّب المزعج ببساطة. وكان الأب قد مدّ يده ليأخذ مكعّباً آخر.',
      ),
      DialogueLine(
        'Designtheoretiker',
        'Warum fällt uns das Wegnehmen so schwer? Zum einen sieht man hinterher nicht, dass man gearbeitet hat. Zum anderen bedeutet jede Streichung Streit. In einem Amt wurden Mitarbeiter um Verbesserungsvorschläge gebeten: Elf Prozent empfahlen, etwas abzuschaffen.',
        'لماذا يصعب علينا الحذف إلى هذا الحدّ؟ أولاً لا يُرى بعدها أننا عملنا. وثانياً يعني كل حذف خلافاً. في إحدى الدوائر طُلب من الموظّفين اقتراحات للتحسين: أوصى أحد عشر في المئة فقط بإلغاء شيء.',
      ),
      DialogueLine(
        'Designtheoretiker',
        'Folglich wachsen Formulare, Gesetze und Fernbedienungen. Niemand hat je eine Taste gefordert, die überflüssig ist, und doch hat Ihre zu Hause vermutlich fünfzig, von denen Sie sechs benutzen.',
        'ونتيجة ذلك تكبر الاستمارات والقوانين وأجهزة التحكّم. لم يطالب أحد قطّ بزرّ لا لزوم له، ومع ذلك ففي جهازكم في البيت على الأرجح خمسون زرّاً تستعملون منها ستّة.',
      ),
      DialogueLine(
        'Designtheoretiker',
        'Eine Empfehlung zum Schluss: Führen Sie neben Ihrer Aufgabenliste eine zweite mit Dingen, die Sie künftig lassen. Meine ist kurz, aber wirksam. Ganz oben steht: Vorträge überziehen. In diesem Sinne, vielen Dank.',
        'ونصيحة أخيرة: اكتبوا إلى جانب قائمة مهامّكم قائمة ثانية بأشياء ستتركونها من الآن. قائمتي قصيرة لكنها نافعة. وفي أعلاها: إطالة المحاضرات. وبهذه الروح، شكراً جزيلاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was zeigt das Experiment mit der Brücke?',
        options: [
          'Menschen bauen gern gemeinsam.',
          'Menschen denken selten ans Entfernen.',
          'Kinder bauen besser als Ingenieure.',
        ],
        answer: 1,
        explanation: '[[dann fügen fast alle etwas hinzu]]: مع أن إزالة مكعّب واحد تكفي.',
      ),
      ListeningQuestion(
        'Wer brachte den Ingenieur auf die Idee?',
        options: [
          'Eine Kollegin.',
          'Seine Studierenden.',
          'Sein kleiner Sohn.',
        ],
        answer: 2,
        explanation:
            '[[nahm den störenden Klotz einfach weg]]: كان عمره ثلاث سنوات.',
      ),
      ListeningQuestion(
        'Welchen Grund nennt er für unsere Vorliebe?',
        options: [
          'Entfernte Dinge beweisen keine Leistung.',
          'Hinzufügen ist billiger.',
          'Kunden verlangen immer mehr.',
        ],
        answer: 0,
        explanation: '[[Zum einen sieht man hinterher nicht, dass man gearbeitet hat]]: وكل حذف يسبّب خلافاً.',
      ),
      ListeningQuestion(
        'Wofür dient die Fernbedienung als Beispiel?',
        options: [
          'Für gelungene Technik.',
          'Für unnötige Kompliziertheit.',
          'Für hohe Preise.',
        ],
        answer: 1,
        explanation: '[[von denen Sie sechs benutzen]]: من خمسين زرّاً.',
      ),
      ListeningQuestion(
        'Welchen Rat gibt er am Ende?',
        options: [
          'Kürzere Aufgabenlisten zu schreiben.',
          'Öfter Vorträge zu besuchen.',
          'Festzuhalten, was man nicht mehr tun will.',
        ],
        answer: 2,
        explanation: '[[mit Dingen, die Sie künftig lassen]]: قائمة ثانية إلى جانب المهامّ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-57',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Bücher über das Geld',
    title: 'بودكاست: ثلاثة كتب عن المال',
    lines: [
      DialogueLine(
        'Gastgeberin',
        'Guten Tag bei „Kleingedrucktes“. Über Geld spricht man nicht, heißt es. Drei Autoren tun es trotzdem, und ich habe mich mit ihnen drei Abende eingeschlossen.',
        'طاب يومكم في «الحروف الصغيرة». يقال إن المال لا يُتحدَّث عنه. ثلاثة مؤلّفين يفعلون ذلك مع هذا، وقد انفردت بهم ثلاث أمسيات.',
      ),
      DialogueLine(
        'Gastgeberin',
        '„Pleite“ von Jorin Maas ist die Chronik einer Insolvenz, erzählt vom Betroffenen selbst. Er beschreibt, wie er monatelang die Briefe ungeöffnet in den Backofen legte. Beschämend und komisch zugleich. Im Anhang stehen die Adressen von Beratungsstellen, was ich vorbildlich finde.',
        'كتاب «مفلس» ليورين ماس سجلّ لحالة إفلاس يرويها صاحبها نفسه. يصف كيف كان يضع الرسائل شهوراً في الفرن دون أن يفتحها. مخجل ومضحك في الوقت نفسه. وفي الملحق عناوين مراكز الاستشارة، وأراه أمراً مثالياً.',
      ),
      DialogueLine(
        'Gastgeberin',
        '„Der letzte Schein“ führt uns ins Jahr 2060. Bargeld ist abgeschafft, und eine alte Frau versteckt ein Bündel Banknoten. Der Roman hat Tempo, die Figuren bleiben allerdings blass. Nach der Hälfte wusste ich nicht mehr, wer wessen Bruder ist, und es war mir auch gleich.',
        'ويأخذنا «الورقة الأخيرة» إلى سنة 2060. أُلغيت النقود الورقية، وامرأة عجوز تخفي رزمة منها. الرواية سريعة الإيقاع، لكن الشخصيات تبقى باهتة. بعد النصف لم أعد أعرف من أخو من، ولم يعد يهمّني ذلك.',
      ),
      DialogueLine(
        'Gastgeberin',
        'Und „Was kostet Oma?“, geschrieben von einer Ökonomin, rechnet aus, was unbezahlte Pflege wert wäre. Trockene Tabellen, denkt man, und dann sitzt man da und rechnet für die eigene Mutter nach. Ein Buch, das man am besten seiner Abgeordneten schickt.',
        'أما كتاب «كم تكلّف الجدّة؟» لاقتصادية فيحسب قيمة الرعاية غير المدفوعة. نظنّه جداول جافّة، ثم نجد أنفسنا نحسب ذلك لأمّنا نحن. كتاب يُستحسن أن نرسله إلى نائبتنا في البرلمان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Dieses Buch macht unsichtbare Arbeit sichtbar.',
        options: ['Pleite', 'Der letzte Schein', 'Was kostet Oma?'],
        answer: 2,
        explanation:
            '[[was unbezahlte Pflege wert wäre]]: الرعاية داخل العائلة.',
      ),
      ListeningQuestion(
        'Der Autor berichtet aus eigener Erfahrung.',
        options: ['Pleite', 'Der letzte Schein', 'Was kostet Oma?'],
        answer: 0,
        explanation: '[[erzählt vom Betroffenen selbst]]: عن إفلاسه هو.',
      ),
      ListeningQuestion(
        'Die Handlung spielt in der Zukunft.',
        options: ['Pleite', 'Der letzte Schein', 'Was kostet Oma?'],
        answer: 1,
        explanation: '[[führt uns ins Jahr 2060]]: أُلغيت النقود الورقية فيها.',
      ),
      ListeningQuestion(
        'Leser finden hier Hinweise auf Hilfe.',
        options: ['Pleite', 'Der letzte Schein', 'Was kostet Oma?'],
        answer: 0,
        explanation: '[[Im Anhang stehen die Adressen von Beratungsstellen]]: تجدها المقدّمة مثالية.',
      ),
      ListeningQuestion(
        'Die Personen sind nicht überzeugend gestaltet.',
        options: ['Pleite', 'Der letzte Schein', 'Was kostet Oma?'],
        answer: 1,
        explanation:
            '[[die Figuren bleiben allerdings blass]]: لم تعد تعرف من هو من.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-58',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Trauerredner',
    title: 'مقابلة مع خطيب جنازات',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Lindner, Sie sprechen auf Beerdigungen über Menschen, die Sie nie getroffen haben. Wie geht das?',
        'سيد ليندنر، تتحدّث في الجنازات عن أناس لم تلتقِ بهم قطّ. كيف يكون ذلك؟',
      ),
      DialogueLine(
        'Herr Lindner',
        'Indem ich vorher zwei Stunden am Küchentisch sitze und nach Kleinigkeiten frage. Dass jemand „ein guter Vater“ war, sagt nichts. Dass er seinen Kindern die Kruste vom Brot schnitt und sie selbst aß, das sagt alles.',
        'بأن أجلس قبلها ساعتين إلى طاولة المطبخ وأسأل عن التفاصيل الصغيرة. أن يكون أحد «أباً طيباً» لا يقول شيئاً. أما أنه كان يقطع قشرة الخبز لأولاده ويأكلها هو فهذا يقول كل شيء.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und wenn über den Toten nichts Gutes zu hören ist?',
        'وإذا لم يُسمع عن الميّت شيء جيد؟',
      ),
      DialogueLine(
        'Herr Lindner',
        'Dann lüge ich nicht. Einmal sagte ich: „Er hat es den Seinen schwer gemacht, und sie sind trotzdem gekommen.“ Hinterher umarmte mich die Tochter. Falsches Lob hätte sie ein zweites Mal allein gelassen.',
        'عندها لا أكذب. قلت مرّة: «لقد صعّب الأمر على أهله، ومع ذلك جاؤوا». وعانقتني ابنته بعدها. المديح الكاذب كان سيتركها وحيدة مرّة ثانية.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wird bei Ihnen auch gelacht?',
        'هل يضحك الناس عندك أيضاً؟',
      ),
      DialogueLine(
        'Herr Lindner',
        'Bei den besten Feiern unbedingt. Erst zucken die Leute zusammen und schauen, ob es erlaubt ist. Dann löst sich etwas, und danach können viele zum ersten Mal weinen.',
        'في أفضل المراسم بالتأكيد. يجفل الناس أولاً وينظرون هل ذلك مسموح. ثم ينفكّ شيء ما، وبعدها يستطيع كثيرون أن يبكوا لأول مرّة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Nehmen Sie das alles mit nach Hause?',
        'هل تحمل كل ذلك معك إلى البيت؟',
      ),
      DialogueLine(
        'Herr Lindner',
        'Ich habe einen Gemüsegarten. Nach einer Kinderbeerdigung grabe ich um, auch im Dezember. Meine Nachbarn fragen nicht mehr.',
        'لديّ حديقة خضار. وبعد دفن طفل أقلب التربة، حتى في ديسمبر. ولم يعد جيراني يسألون.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Herr Lindner sucht im Gespräch nach konkreten Einzelheiten.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[nach Kleinigkeiten frage]]: مثل قشرة الخبز.',
      ),
      ListeningQuestion(
        'Er verschweigt der Familie zuliebe schlechte Eigenschaften.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Dann lüge ich nicht]]: المديح الكاذب يؤذي.',
      ),
      ListeningQuestion(
        'Früher hat er als Pfarrer gearbeitet.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر أيّ مهنة سابقة له.',
      ),
      ListeningQuestion(
        'Lachen kann den Trauernden helfen, Gefühle zuzulassen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[danach können viele zum ersten Mal weinen]]: ينفكّ شيء ما بعد الضحك.',
      ),
      ListeningQuestion(
        'Die Arbeit belastet ihn inzwischen nicht mehr.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Nach einer Kinderbeerdigung grabe ich um, auch im Dezember]]: العمل في الحديقة يخفّف عنه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-59',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Ämter nur noch online?',
    title: 'نقاش: الخدمات الرقمية وكبار السنّ',
    lines: [
      DialogueLine(
        'Frau Hollmann',
        'Irmgard Hollmann, einundachtzig, ich vertrete den Seniorenbeirat. Um meinen Personalausweis zu verlängern, brauchte ich voriges Jahr eine Mailadresse, eine App und meinen Enkel. Früher genügte ein Bus.',
        'إيرمغارد هولمان، عمري إحدى وثمانون سنة، أمثّل مجلس كبار السنّ. لأجدّد بطاقة هويّتي احتجت في السنة الماضية إلى بريد إلكتروني وتطبيق وحفيدي. وكانت تكفي قديماً حافلة.',
      ),
      DialogueLine(
        'Herr Desai',
        'Anand Desai, ich leite die Digitalisierung der Stadtverwaltung. Ihr Beispiel ist mir unangenehm, denn es stimmt. Andererseits sparen online erledigte Anträge Personal, das wir dringend für schwierige Fälle brauchen.',
        'أناند ديساي، أدير رقمنة إدارة المدينة. مثالك يحرجني لأنه صحيح. ومن جهة أخرى توفّر الطلبات المنجزة على الإنترنت موظّفين نحتاج إليهم بشدّة للحالات الصعبة.',
      ),
      DialogueLine(
        'Frau Hollmann',
        'Nur kommen die schwierigen Fälle gar nicht mehr bei Ihnen an! Die geben am ersten Bildschirm auf. Meine Nachbarin hat zwei Jahre lang kein Wohngeld beantragt, sie dachte, das gehe nur noch mit Computer.',
        'لكن الحالات الصعبة لم تعد تصل إليكم أصلاً! تستسلم أمام أول شاشة. لم تطلب جارتي إعانة السكن سنتين كاملتين، ظنّت أن ذلك لم يعد ممكناً إلا بالحاسوب.',
      ),
      DialogueLine(
        'Herr Desai',
        'Das erschreckt mich ehrlich. Der Schalter existiert ja weiterhin, dienstags und donnerstags. Offenbar haben wir das miserabel bekannt gemacht.',
        'هذا يفزعني بصدق. فالشبّاك ما زال موجوداً، أيام الثلاثاء والخميس. يبدو أننا أعلنّا عن ذلك بشكل سيّئ جداً.',
      ),
      DialogueLine(
        'Frau Hollmann',
        'Auf Ihrer Internetseite steht es, gewiss. Hängen Sie es lieber beim Bäcker auf und in der Apotheke. Und besetzen Sie das Telefon mit jemandem, der ausreden lässt.',
        'هو مكتوب على موقعكم بلا شكّ. علّقوه بالأحرى عند الخبّاز وفي الصيدلية. وضعوا على الهاتف شخصاً يترك الناس يكملون كلامهم.',
      ),
      DialogueLine(
        'Herr Desai',
        'Beides setze ich um, das kostet fast nichts. Hätten Sie Lust, unsere neue Startseite zu testen, bevor sie freigeschaltet wird? Gnadenlos, bitte.',
        'سأنفّذ الأمرين، فهما لا يكلّفان شيئاً تقريباً. هل تودّين أن تختبري صفحتنا الرئيسية الجديدة قبل إطلاقها؟ وبلا رحمة من فضلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was möchte Frau Hollmann mit dem Ausweis zeigen?',
        options: [
          'Dass Ausweise zu teuer sind.',
          'Dass einfache Dinge kompliziert geworden sind.',
          'Dass ihr Enkel hilfsbereit ist.',
        ],
        answer: 1,
        explanation: '[[Früher genügte ein Bus]]: والآن بريد وتطبيق وحفيد.',
      ),
      ListeningQuestion(
        'Wie begründet Herr Desai die Onlineanträge?',
        options: [
          'Es bleibt mehr Personal für komplizierte Fälle.',
          'Sie sind sicherer.',
          'Die Bürger verlangen sie.',
        ],
        answer: 0,
        explanation: '[[Personal, das wir dringend für schwierige Fälle brauchen]]: لكن هذه الحالات لم تعد تصل.',
      ),
      ListeningQuestion(
        'Warum bekam die Nachbarin kein Wohngeld?',
        options: [
          'Ihr Antrag wurde abgelehnt.',
          'Sie verdiente zu viel.',
          'Sie hielt einen Antrag ohne Computer für unmöglich.',
        ],
        answer: 2,
        explanation: '[[sie dachte, das gehe nur noch mit Computer]]: مع أن الشبّاك ما زال موجوداً.',
      ),
      ListeningQuestion(
        'Was rät Frau Hollmann der Stadt?',
        options: [
          'Kurse für Senioren anzubieten.',
          'Dort zu informieren, wo ältere Leute hingehen.',
          'Die Internetseite abzuschaffen.',
        ],
        answer: 1,
        explanation: '[[Hängen Sie es lieber beim Bäcker auf und in der Apotheke]]: لا على الموقع فقط.',
      ),
      ListeningQuestion(
        'Worum bittet Herr Desai sie zum Schluss?',
        options: [
          'Um eine ehrliche Prüfung der neuen Seite.',
          'Um Geduld.',
          'Um eine Entschuldigung.',
        ],
        answer: 0,
        explanation: '[[unsere neue Startseite zu testen]]: [[Gnadenlos]] أي بلا مجاملة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-60',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Das Paradox der Auswahl',
    title: 'محاضرة: مفارقة كثرة الاختيار',
    lines: [
      DialogueLine(
        'Konsumforscherin',
        'Liebe Gäste, in einem Feinkostladen standen einmal vierundzwanzig Marmeladen zum Probieren, an einem anderen Tag sechs. Der große Tisch zog mehr Neugierige an. Gekauft wurde am kleinen, und zwar zehnmal so oft.',
        'ضيوفنا الأعزّاء، في متجر للأطعمة الفاخرة وُضعت يوماً أربع وعشرون نوعاً من المربّى للتذوّق، وفي يوم آخر ستّة. جذبت الطاولة الكبيرة فضوليين أكثر. أما الشراء فكان عند الصغيرة، عشر مرّات أكثر.',
      ),
      DialogueLine(
        'Konsumforscherin',
        'Diese Studie wird seit zwanzig Jahren zitiert, auch von mir. Redlicherweise muss ich hinzufügen: Als man sie wiederholte, verschwand der Effekt oft. Mal schadet Auswahl, mal nicht. Woran liegt das?',
        'يُستشهد بهذه الدراسة منذ عشرين سنة، وأنا أيضاً فعلت. ومن الأمانة أن أضيف: عندما أُعيدت اختفى الأثر في أحيان كثيرة. فكثرة الاختيار تضرّ أحياناً ولا تضرّ أحياناً. فما السبب؟',
      ),
      DialogueLine(
        'Konsumforscherin',
        'Offenbar an der Vorbereitung. Wer weiß, dass er Aprikose mag, freut sich über jedes Regal. Wer es nicht weiß, verzweifelt schon bei sechs Gläsern. Die Menge ist weniger das Problem als die Unklarheit über den eigenen Wunsch.',
        'الظاهر أنه في الاستعداد. من يعرف أنه يحبّ المشمش يفرح بكل رفّ. ومن لا يعرف ييأس أمام ستّة مرطبانات. ليست الكمّية هي المشكلة بقدر ما هو عدم وضوح ما نريده.',
      ),
      DialogueLine(
        'Konsumforscherin',
        'Zwei Typen lassen sich unterscheiden. Die einen suchen das Beste und vergleichen, bis der Laden schließt. Die anderen nehmen das Erste, das gut genug ist. Letztere treffen objektiv schlechtere Entscheidungen und sind damit messbar zufriedener.',
        'يمكن التمييز بين نوعين. الأول يبحث عن الأفضل ويقارن حتى يغلق المتجر. والثاني يأخذ أول شيء جيد بما يكفي. وهؤلاء يتّخذون موضوعياً قرارات أسوأ، وهم مع ذلك أكثر رضا بشكل يمكن قياسه.',
      ),
      DialogueLine(
        'Konsumforscherin',
        'Beobachten Sie sich heute Abend, wenn Sie einen Film aussuchen. Sollten Sie nach vierzig Minuten noch blättern, dann schalten Sie aus und gehen Sie spazieren. Auch das ist eine Wahl.',
        'راقبوا أنفسكم هذا المساء حين تختارون فيلماً. وإذا كنتم ما زلتم تتصفّحون بعد أربعين دقيقة فأطفئوا الجهاز واخرجوا للمشي. وهذا أيضاً اختيار.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschah am Tisch mit wenigen Sorten?',
        options: [
          'Niemand blieb stehen.',
          'Es wurde viel mehr verkauft.',
          'Die Kunden beschwerten sich.',
        ],
        answer: 1,
        explanation: '[[zehnmal so oft]]: جذبت الطاولة الكبيرة الفضوليين فقط.',
      ),
      ListeningQuestion(
        'Was sagt sie ehrlicherweise über die Studie?',
        options: [
          'Sie wurde nie veröffentlicht.',
          'Sie stammt von ihr selbst.',
          'Das Ergebnis ließ sich nicht immer bestätigen.',
        ],
        answer: 2,
        explanation: '[[Als man sie wiederholte, verschwand der Effekt oft]]: لذلك تبحث عن السبب.',
      ),
      ListeningQuestion(
        'Wann wird Auswahl zur Last?',
        options: [
          'Wenn man nicht weiß, was man will.',
          'Wenn die Preise verschieden sind.',
          'Wenn mehr als zwanzig Dinge da sind.',
        ],
        answer: 0,
        explanation: '[[die Unklarheit über den eigenen Wunsch]]: ليست الكمّية هي المشكلة.',
      ),
      ListeningQuestion(
        'Was gilt für Menschen, die schnell zugreifen?',
        options: [
          'Sie bereuen es häufig.',
          'Sie sind glücklicher mit ihrer Wahl.',
          'Sie geben mehr Geld aus.',
        ],
        answer: 1,
        explanation:
            '[[sind damit messbar zufriedener]]: مع أن قراراتهم أسوأ موضوعياً.',
      ),
      ListeningQuestion(
        'Was empfiehlt sie bei der Filmauswahl?',
        options: [
          'Bewertungen zu lesen.',
          'Immer Klassiker zu nehmen.',
          'Notfalls ganz darauf zu verzichten.',
        ],
        answer: 2,
        explanation:
            '[[schalten Sie aus und gehen Sie spazieren]]: هذا أيضاً اختيار.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-61',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Wege durch die Prüfungsangst',
    title: 'بودكاست: ثلاث طرق مع خوف الامتحان',
    lines: [
      DialogueLine(
        'Studienberater',
        'Servus bei „Durchgekommen“. In zwei Wochen beginnen die Prüfungen, und mein Postfach quillt über. Ich habe drei ehemalige Studierende gefragt, was ihnen geholfen hat.',
        'مرحباً في «اجتزناها». تبدأ الامتحانات بعد أسبوعين وصندوق بريدي يفيض. سألت ثلاثة طلاب سابقين عمّا ساعدهم.',
      ),
      DialogueLine(
        'Studienberater',
        'Vera, heute Richterin, ist zweimal durchgefallen, obwohl sie alles wusste. Beim dritten Mal hat sie vorher den leeren Prüfungsraum besucht, sich hingesetzt und ein Brötchen gegessen. Klingt verrückt. Am Prüfungstag, sagt sie, sei es dann bloß noch der Raum mit dem Brötchen gewesen.',
        'فيرا، قاضية اليوم، رسبت مرّتين مع أنها كانت تعرف كل شيء. وفي المرّة الثالثة زارت قبلها قاعة الامتحان الفارغة وجلست وأكلت شطيرة. يبدو ذلك جنوناً. وتقول إن القاعة لم تكن يوم الامتحان إلا «قاعة الشطيرة».',
      ),
      DialogueLine(
        'Studienberater',
        'Malik studierte Maschinenbau und schrieb zehn Minuten vor jeder Klausur alle Befürchtungen auf ein Blatt, ungeordnet, auch die peinlichen. Danach zerriss er es. Dazu gibt es sogar eine Untersuchung aus Chicago, in der die Schreibenden merklich besser abschnitten.',
        'مالك درس الهندسة الميكانيكية، وكان يكتب قبل كل امتحان بعشر دقائق كل مخاوفه على ورقة، بلا ترتيب، حتى المحرجة منها. ثم يمزّقها. وهناك حتى دراسة من شيكاغو كان فيها أداء الذين كتبوا أفضل بشكل ملحوظ.',
      ),
      DialogueLine(
        'Studienberater',
        'Und Theresa? Sie hat das Studium abgebrochen. Ja, richtig gehört. In der Therapie merkte sie, dass nicht die Prüfung das Problem war, sondern das Fach, das ihr Vater ausgesucht hatte. Heute baut sie Geigen und schläft wieder.',
        'وتيريزا؟ تركت الدراسة. نعم، سمعتم جيداً. أدركت في العلاج أن المشكلة ليست الامتحان بل التخصّص الذي اختاره أبوها. واليوم تصنع الكمنجات وعاد إليها النوم.',
      ),
      DialogueLine(
        'Studienberater',
        'Suchen Sie sich aus, was passt. Und falls gar nichts hilft: Meine Tür steht offen, dienstags sogar mit Keksen.',
        'اختاروا ما يناسبكم. وإذا لم ينفع شيء: بابي مفتوح، وأيام الثلاثاء مع البسكويت حتى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Person hat sich mit dem Ort vertraut gemacht.',
        options: ['Vera', 'Malik', 'Theresa'],
        answer: 0,
        explanation: '[[vorher den leeren Prüfungsraum besucht]]: فلم يعد المكان مخيفاً.',
      ),
      ListeningQuestion(
        'Diese Methode wurde wissenschaftlich bestätigt.',
        options: ['Vera', 'Malik', 'Theresa'],
        answer: 1,
        explanation: '[[in der die Schreibenden merklich besser abschnitten]]: دراسة من شيكاغو.',
      ),
      ListeningQuestion(
        'Diese Person hat eine grundsätzliche Entscheidung getroffen.',
        options: ['Vera', 'Malik', 'Theresa'],
        answer: 2,
        explanation:
            '[[Sie hat das Studium abgebrochen]]: التخصّص اختاره أبوها.',
      ),
      ListeningQuestion(
        'Diese Person hatte zuvor Misserfolge trotz guter Kenntnisse.',
        options: ['Vera', 'Malik', 'Theresa'],
        answer: 0,
        explanation: '[[ist zweimal durchgefallen, obwohl sie alles wusste]]: نجحت في المرّة الثالثة.',
      ),
      ListeningQuestion(
        'Diese Person nahm professionelle Hilfe in Anspruch.',
        options: ['Vera', 'Malik', 'Theresa'],
        answer: 2,
        explanation: '[[In der Therapie merkte sie]]: هناك فهمت السبب الحقيقي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-62',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Wolfsberater',
    title: 'مقابلة مع مستشار شؤون الذئاب',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Thiele, seit der Wolf zurück ist, ruft man Sie an, wenn Schafe gerissen werden. Wie begrüßt man Sie auf den Höfen?',
        'سيد تيله، منذ عودة الذئب يتّصلون بك عندما تُفترس الخراف. كيف يستقبلونك في المزارع؟',
      ),
      DialogueLine(
        'Herr Thiele',
        'Beim ersten Mal mit der Mistgabel in der Hand, metaphorisch gesprochen. Man hält mich für den Anwalt des Wolfs. Dabei bin ich selbst Schäfer gewesen und weiß, wie so ein Morgen riecht.',
        'في المرّة الأولى بالمذراة في اليد، مجازاً. يظنّونني محامي الذئب. مع أني كنت أنا نفسي راعي غنم وأعرف رائحة صباح كهذا.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was tun Sie dort als Erstes?',
        'ماذا تفعل هناك أولاً؟',
      ),
      DialogueLine(
        'Herr Thiele',
        'Ich trinke Kaffee, falls man mir einen anbietet. Dann nehme ich Speichelproben. In etwa jedem fünften Fall war es übrigens ein Hund. Das Ergebnis teile ich dem Besitzer persönlich mit, nicht per Post.',
        'أشرب القهوة إذا عُرضت عليّ. ثم آخذ عيّنات من اللعاب. وفي حالة من كل خمس تقريباً كان الفاعل كلباً. وأبلغ صاحب القطيع بالنتيجة شخصياً لا بالبريد.',
      ),
      DialogueLine(
        'Moderatorin',
        'Helfen Zäune wirklich?',
        'هل تنفع الأسيجة حقّاً؟',
      ),
      DialogueLine(
        'Herr Thiele',
        'Mit Strom und lückenlos gebaut, meistens. Ein Wolf ist kein Dämon, er rechnet: Wo es zwickt, geht er weiter. Der Staat zahlt das Material. Die Arbeit, ihn jede Woche freizumähen, zahlt keiner, und genau da liegt der Hund begraben.',
        'إذا كانت مكهربة ومبنية بلا ثغرات فغالباً نعم. ليس الذئب عفريتاً، بل يحسب: حيث يُلسع يمضي في طريقه. الدولة تدفع ثمن الموادّ. أما العمل على قصّ العشب حولها كل أسبوع فلا يدفعه أحد، وهنا أصل المشكلة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wird es je Frieden geben?',
        'هل سيحلّ السلام يوماً؟',
      ),
      DialogueLine(
        'Herr Thiele',
        'Frieden vielleicht nicht, einen Waffenstillstand schon. Neulich zeigte mir ein Schäfer stolz ein Video: ein Rudel, das an seinem Zaun entlanglief und umkehrte. Er hat es elfmal abgespielt.',
        'ربما لا سلام، لكن هدنة نعم. أراني راعٍ مؤخّراً بفخر مقطعاً: قطيع ذئاب يسير على طول سياجه ثم يعود أدراجه. وأعاد تشغيله إحدى عشرة مرّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Herr Thiele kennt die Lage der Schäfer aus eigener Erfahrung.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Dabei bin ich selbst Schäfer gewesen]]: لكنهم يظنّونه محامي الذئب.',
      ),
      ListeningQuestion(
        'Hinter jedem toten Schaf steckt ein Wolf.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[In etwa jedem fünften Fall war es übrigens ein Hund]]: لذلك يأخذ عيّنات اللعاب.',
      ),
      ListeningQuestion(
        'In der Region leben derzeit zwölf Rudel.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر عدد القطعان في المنطقة.',
      ),
      ListeningQuestion(
        'Die Pflege der Zäune wird vom Staat nicht vergütet.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[zahlt keiner, und genau da liegt der Hund begraben]]: الدولة تدفع الموادّ فقط.',
      ),
      ListeningQuestion(
        'Er rechnet mit einer vollständigen Versöhnung.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Frieden vielleicht nicht, einen Waffenstillstand schon]]: [[Waffenstillstand]] هو الهدنة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-63',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Sprache der Wissenschaft',
    title: 'نقاش: لغة العلم',
    lines: [
      DialogueLine(
        'Frau Prof. Sandberg',
        'Ingrid Sandberg, Physikerin. Meine Gruppe hat Mitglieder aus elf Ländern, wir reden Englisch, schlecht, aber alle gleich schlecht. Das hat etwas Demokratisches.',
        'إنغريد زاندبرغ، فيزيائية. في مجموعتي أعضاء من أحد عشر بلداً، ونتكلّم الإنجليزية، بشكل سيّئ، لكنه سيّئ بالقدر نفسه عند الجميع. وفي هذا شيء من الديمقراطية.',
      ),
      DialogueLine(
        'Herr Dr. Wolff',
        'Henrik Wolff, Philosoph. In der Physik haben Sie Formeln, die überall gelten. Mein Werkzeug ist die Sprache selbst. Ein Begriff wie „Aufhebung“ stirbt, sobald man ihn übersetzt.',
        'هنريك فولف، فيلسوف. لديكم في الفيزياء معادلات صالحة في كل مكان. أما أداتي فهي اللغة نفسها. ومفهوم مثل «Aufhebung» يموت حالما يُترجم.',
      ),
      DialogueLine(
        'Frau Prof. Sandberg',
        'Das leuchtet mir ein. Allerdings lesen auch Ihre Kollegen in Brasilien gern, was Sie herausgefunden haben. Wer nur auf Deutsch schreibt, den gibt es dort nicht.',
        'هذا مقنع لي. لكن زملاءك في البرازيل يودّون هم أيضاً أن يقرؤوا ما توصّلت إليه. ومن يكتب بالألمانية فقط فلا وجود له هناك.',
      ),
      DialogueLine(
        'Herr Dr. Wolff',
        'Ich veröffentliche ja beides, abends, unbezahlt. Mich sorgt eher das Umgekehrte: dass uns in zehn Jahren deutsche Wörter fehlen, um einem Patienten oder einem Gemeinderat zu erklären, was wir tun.',
        'أنا أنشر باللغتين، مساءً وبلا أجر. يقلقني العكس بالأحرى: أن تنقصنا بعد عشر سنوات كلمات ألمانية نشرح بها لمريض أو لمجلس بلدي ما نفعله.',
      ),
      DialogueLine(
        'Frau Prof. Sandberg',
        'Das Problem kenne ich! Neulich sollte ich im Radio über Verschränkung sprechen und stammelte. Seither muss bei mir jede Doktorarbeit eine Seite enthalten, die der Hausmeister versteht.',
        'أعرف هذه المشكلة! كان عليّ مؤخّراً أن أتحدّث في الراديو عن التشابك الكمّي فتلعثمت. ومنذ ذلك الحين يجب أن تحتوي كل أطروحة عندي على صفحة يفهمها حارس المبنى.',
      ),
      DialogueLine('Herr Dr. Wolff', 'Und, versteht er sie?', 'وهل يفهمها؟'),
      DialogueLine(
        'Frau Prof. Sandberg',
        'Er korrigiert sie. Zwei Studierende hat er bereits zurückgeschickt.',
        'بل يصحّحها. وقد أعاد طالبين حتى الآن.',
      ),
      DialogueLine(
        'Herr Dr. Wolff',
        'Leihen Sie ihn mir aus!',
        'أعيريني إياه!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was schätzt Frau Sandberg am Englischen in ihrer Gruppe?',
        options: [
          'Alle sprechen es perfekt.',
          'Niemand ist im Vorteil.',
          'Es klingt modern.',
        ],
        answer: 1,
        explanation: '[[alle gleich schlecht]]: لذلك ترى فيه شيئاً ديمقراطياً.',
      ),
      ListeningQuestion(
        'Warum ist Deutsch für Herrn Wolff unverzichtbar?',
        options: [
          'Er kann kein Englisch.',
          'Seine Universität verlangt es.',
          'Seine Begriffe hängen an der Sprache.',
        ],
        answer: 2,
        explanation: '[[Mein Werkzeug ist die Sprache selbst]]: المفاهيم تفقد معناها في الترجمة.',
      ),
      ListeningQuestion(
        'Was wendet Frau Sandberg ein?',
        options: [
          'Deutsche Texte erreichen wenige Leser weltweit.',
          'Philosophie sei unwichtig.',
          'Übersetzungen seien teuer.',
        ],
        answer: 0,
        explanation: '[[den gibt es dort nicht]]: تقصد زملاءه في البرازيل.',
      ),
      ListeningQuestion(
        'Wovor warnt Herr Wolff?',
        options: [
          'Vor schlechten Übersetzern.',
          'Vor dem Verlust deutscher Fachsprache.',
          'Vor zu vielen Veröffentlichungen.',
        ],
        answer: 1,
        explanation: '[[dass uns in zehn Jahren deutsche Wörter fehlen]]: فلا نستطيع الشرح للناس.',
      ),
      ListeningQuestion(
        'Welche Regel gilt bei Frau Sandberg?',
        options: [
          'Doktorarbeiten müssen deutsch sein.',
          'Studierende müssen im Radio sprechen.',
          'Forschung muss auch für Laien erklärt werden.',
        ],
        answer: 2,
        explanation: '[[eine Seite enthalten, die der Hausmeister versteht]]: في كل أطروحة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-64',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie Gerüchte entstehen',
    title: 'محاضرة: كيف تنتشر الشائعات',
    lines: [
      DialogueLine(
        'Medienwissenschaftler',
        'Guten Abend. 1938 lief in den USA ein Hörspiel über die Landung von Marsmenschen. Tausende sollen in Panik geflohen sein. Diese Geschichte kennen Sie alle. Sie ist weitgehend erfunden.',
        'مساء الخير. في سنة 1938 بُثّت في الولايات المتحدة تمثيلية إذاعية عن هبوط سكّان المرّيخ. يقال إن الآلاف هربوا مذعورين. كلّكم تعرفون هذه القصّة. وهي مختلقة إلى حدّ كبير.',
      ),
      DialogueLine(
        'Medienwissenschaftler',
        'Kaum jemand hatte zugehört, Notaufnahmen blieben leer. Die Zeitungen bauschten einzelne Anrufe auf, denn das Radio nahm ihnen Werbekunden weg. Es galt, den Konkurrenten als gefährlich hinzustellen.',
        'لم يكد أحد يستمع، وظلّت أقسام الطوارئ فارغة. ضخّمت الصحف مكالمات قليلة لأن الراديو كان يأخذ منها المعلنين. كان المطلوب إظهار المنافس خطيراً.',
      ),
      DialogueLine(
        'Medienwissenschaftler',
        'Woran erkennt man Gerüchte, die sich halten? Sie sind konkret, sie bestätigen einen Verdacht, und sie werden von jemandem erzählt, den man mag. „Der Cousin meiner Kollegin war dabei“ überzeugt uns stärker als jede Statistik.',
        'بمَ تُعرف الشائعات التي تدوم؟ هي محدّدة وتؤكّد شكّاً موجوداً ويحكيها شخص نحبّه. جملة «ابن عمّ زميلتي كان حاضراً» تقنعنا أكثر من أيّ إحصاء.',
      ),
      DialogueLine(
        'Medienwissenschaftler',
        'Bloßes Widerlegen genügt deshalb selten. Wer eine falsche Behauptung laut verneint, wiederholt sie zugleich. Besser ist es, mit der Tatsache zu beginnen, den Irrtum kurz zu erwähnen und zu erklären, wer daran verdient.',
        'لذلك نادراً ما يكفي مجرّد التفنيد. من ينفي ادّعاءً خاطئاً بصوت عالٍ يكرّره في الوقت نفسه. والأفضل أن نبدأ بالحقيقة ثم نذكر الخطأ باختصار ونشرح من يستفيد منه.',
      ),
      DialogueLine(
        'Medienwissenschaftler',
        'Und fragen Sie sich, bevor Sie etwas weiterleiten, nicht: Stimmt das? Fragen Sie: Warum möchte ich so gern, dass es stimmt? Diese Sekunde Pause ist wirksamer als jeder Filter.',
        'وقبل أن تعيدوا إرسال شيء لا تسألوا أنفسكم: هل هذا صحيح؟ بل اسألوا: لماذا أودّ كثيراً أن يكون صحيحاً؟ هذه الثانية من التوقّف أنجع من أيّ مرشّح.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschah 1938 wirklich?',
        options: [
          'Es gab kaum eine Panik.',
          'Tausende wurden verletzt.',
          'Das Hörspiel wurde nie gesendet.',
        ],
        answer: 0,
        explanation: '[[Notaufnahmen blieben leer]]: القصّة المشهورة مختلقة إلى حدّ كبير.',
      ),
      ListeningQuestion(
        'Welches Interesse hatten die Zeitungen?',
        options: [
          'Sie wollten die Bürger schützen.',
          'Sie wollten einem Konkurrenten schaden.',
          'Sie wollten das Hörspiel loben.',
        ],
        answer: 1,
        explanation:
            '[[das Radio nahm ihnen Werbekunden weg]]: لذلك أظهروه خطيراً.',
      ),
      ListeningQuestion(
        'Was macht ein Gerücht besonders glaubwürdig?',
        options: [
          'Genaue Zahlen.',
          'Ein langer Text.',
          'Die Nähe zum Erzähler.',
        ],
        answer: 2,
        explanation:
            '[[von jemandem erzählt, den man mag]]: أكثر من أيّ إحصاء.',
      ),
      ListeningQuestion(
        'Wie sollte man Falsches richtigstellen?',
        options: [
          'Man nennt zuerst, was wahr ist.',
          'Man wiederholt den Irrtum oft.',
          'Man schweigt am besten.',
        ],
        answer: 0,
        explanation: '[[mit der Tatsache zu beginnen]]: ثم نذكر الخطأ باختصار.',
      ),
      ListeningQuestion(
        'Welche Frage hält er vor dem Weiterleiten für nützlich?',
        options: [
          'Wer hat es geschrieben?',
          'Warum will ich es glauben?',
          'Wie alt ist die Nachricht?',
        ],
        answer: 1,
        explanation: '[[Warum möchte ich so gern, dass es stimmt]]: ثانية توقّف واحدة تنفع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-65',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei vergessene Komponistinnen',
    title: 'بودكاست: ثلاث مؤلّفات موسيقيات منسيات',
    lines: [
      DialogueLine(
        'Musikredakteurin',
        'Sie hören „Zwischentöne“. Wer an Komponisten denkt, dem fallen zwanzig Männer ein. Ich möchte Ihnen drei Frauen vorstellen, erfunden für ein Radioprojekt, aber aus wahren Lebensläufen zusammengesetzt.',
        'تستمعون إلى «بين النغمات». من يفكّر في المؤلّفين الموسيقيين يخطر له عشرون رجلاً. أودّ أن أقدّم لكم ثلاث نساء، اختُرعن لمشروع إذاعي، لكنهنّ مركّبات من سير حقيقية.',
      ),
      DialogueLine(
        'Musikredakteurin',
        'Clara Wendt schrieb um 1840 Klavierstücke, die ein Verleger unter dem Namen ihres Bruders druckte. Die Kritik lobte dessen männliche Kraft. Sie schwieg dazu, bis er starb, und legte dann die Handschriften vor. Geglaubt hat man ihr erst, als sie sich ans Klavier setzte.',
        'كتبت كلارا فنت حوالي 1840 مقطوعات بيانو طبعها ناشر باسم أخيها. مدح النقّاد قوّته الرجولية. وسكتت حتى مات، ثم قدّمت المخطوطات. ولم يصدّقوها إلا حين جلست إلى البيانو.',
      ),
      DialogueLine(
        'Musikredakteurin',
        'Ottilie Brand war Telefonistin und komponierte nach Dienstschluss. Ihre Sinfonie besteht aus Klingeln, Rauschen und Stimmen. 1928 wurde sie ausgepfiffen, vierzig Jahre später galt sie als Vorläuferin der elektronischen Musik. Erlebt hat sie das noch, im Altersheim, mit einem Schmunzeln.',
        'كانت أوتيليه براند عاملة هاتف تؤلّف بعد انتهاء الدوام. تتكوّن سيمفونيتها من رنين وتشويش وأصوات. قوبلت بالصفير سنة 1928، وبعد أربعين سنة عُدّت رائدة الموسيقى الإلكترونية. وقد عاشت حتى رأت ذلك في دار المسنّين بابتسامة خفيفة.',
      ),
      DialogueLine(
        'Musikredakteurin',
        'Und Marta Reuss? Sie verbrannte mit dreißig fast alles, heiratete und führte eine Drogerie. Erhalten sind nur sechs Lieder, weil eine Freundin sie abgeschrieben hatte. Ich halte sie für das Schönste, was in jenen Jahren entstand, und ärgere mich jedes Mal über den Ofen.',
        'ومارتا رويس؟ أحرقت في الثلاثين كل شيء تقريباً وتزوّجت وأدارت متجراً للعطارة. لم يبقَ إلا ستّ أغنيات لأن صديقة نسختها. أعدّها أجمل ما أُلّف في تلك السنوات، وأغضب كل مرّة من المدفأة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ihr Werk wurde erst spät anerkannt.',
        options: ['Clara Wendt', 'Ottilie Brand', 'Marta Reuss'],
        answer: 1,
        explanation: '[[vierzig Jahre später galt sie als Vorläuferin]]: بعد أن قوبلت بالصفير سنة 1928.',
      ),
      ListeningQuestion(
        'Ihre Musik erschien unter einem fremden Namen.',
        options: ['Clara Wendt', 'Ottilie Brand', 'Marta Reuss'],
        answer: 0,
        explanation: '[[unter dem Namen ihres Bruders]]: فمدح النقّاد أخاها.',
      ),
      ListeningQuestion(
        'Sie hat ihre Arbeit größtenteils selbst vernichtet.',
        options: ['Clara Wendt', 'Ottilie Brand', 'Marta Reuss'],
        answer: 2,
        explanation: '[[verbrannte mit dreißig fast alles]]: بقيت ستّ أغنيات.',
      ),
      ListeningQuestion(
        'Ihr Beruf beeinflusste ihre Musik.',
        options: ['Clara Wendt', 'Ottilie Brand', 'Marta Reuss'],
        answer: 1,
        explanation:
            '[[besteht aus Klingeln, Rauschen und Stimmen]]: كانت عاملة هاتف.',
      ),
      ListeningQuestion(
        'Sie musste ihr Können öffentlich beweisen.',
        options: ['Clara Wendt', 'Ottilie Brand', 'Marta Reuss'],
        answer: 0,
        explanation:
            '[[erst, als sie sich ans Klavier setzte]]: لم تكفِ المخطوطات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-66',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Notrufdisponentin',
    title: 'مقابلة مع عاملة في مركز الطوارئ',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Hübner, Sie nehmen Notrufe entgegen. Welcher Satz ist am Telefon der wichtigste?',
        'سيدة هوبنر، تستقبلين مكالمات الطوارئ. ما أهمّ جملة في الهاتف؟',
      ),
      DialogueLine(
        'Frau Hübner',
        '„Wo genau sind Sie?“ Bricht die Verbindung ab, kann ich mit einer Adresse etwas anfangen, mit einer Diagnose nicht. Die Leute wollen mir zuerst erzählen, was passiert ist. Das verstehe ich, ich unterbreche sie trotzdem.',
        '«أين أنت بالضبط؟» إذا انقطع الاتّصال أستطيع أن أفعل شيئاً بعنوان، لا بتشخيص. يريد الناس أن يحكوا لي أولاً ماذا حدث. أتفهّم ذلك، ومع هذا أقاطعهم.',
      ),
      DialogueLine(
        'Moderator',
        'Wie viele Anrufe sind echte Notfälle?',
        'كم مكالمة منها حالات طارئة حقيقية؟',
      ),
      DialogueLine(
        'Frau Hübner',
        'Vielleicht ein Drittel. Dazwischen fragt jemand, wie lange man Eier kocht. Lachen Sie nicht, dahinter steckt gelegentlich eine verwirrte alte Dame, die seit Tagen nichts gegessen hat. Wir schicken dann jemanden vorbei.',
        'ربما الثلث. وبينها يسأل أحد كم يُسلق البيض. لا تضحك، فأحياناً تكون وراء ذلك سيدة مسنّة مشوّشة لم تأكل منذ أيام. نرسل إليها عندها أحداً.',
      ),
      DialogueLine(
        'Moderator',
        'Sie leiten Laien auch bei der Wiederbelebung an.',
        'وترشدين أيضاً أناساً غير مختصّين في الإنعاش.',
      ),
      DialogueLine(
        'Frau Hübner',
        'Ja, ich zähle laut mit, hundertmal in der Minute. Vorigen Herbst hat ein Elfjähriger so seinen Opa gerettet. Er hat mir danach eine Zeichnung geschickt. Ich habe kein Gesicht darauf, nur ein großes Ohr.',
        'نعم، أعدّ بصوت عالٍ مئة مرّة في الدقيقة. في الخريف الماضي أنقذ صبي في الحادية عشرة جدّه هكذا. وأرسل إليّ بعدها رسماً. ليس لي وجه فيه، بل أذن كبيرة فقط.',
      ),
      DialogueLine(
        'Moderator',
        'Was belastet Sie am meisten?',
        'ما الذي يثقل عليك أكثر؟',
      ),
      DialogueLine(
        'Frau Hübner',
        'Das Auflegen. Sobald der Rettungswagen da ist, endet das Gespräch, und ich erfahre in den seltensten Fällen, wie es ausging. Dann blinkt schon die nächste Leitung.',
        'إغلاق الخطّ. حالما تصل سيارة الإسعاف تنتهي المكالمة، ونادراً جداً ما أعرف كيف انتهى الأمر. وعندها يومض الخطّ التالي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Ort ist für sie wichtiger als die Art des Notfalls.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[mit einer Adresse etwas anfangen, mit einer Diagnose nicht]]: لأن الاتّصال قد ينقطع.',
      ),
      ListeningQuestion(
        'Unsinnige Fragen beendet sie sofort.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Wir schicken dann jemanden vorbei]]: فقد يكون وراء السؤال شخص محتاج.',
      ),
      ListeningQuestion(
        'Für ihren Beruf braucht man eine medizinische Ausbildung.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر أيّ تكوين مطلوب لهذه المهنة.',
      ),
      ListeningQuestion(
        'Ein Kind konnte mit ihrer Hilfe ein Leben retten.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[hat ein Elfjähriger so seinen Opa gerettet]]: كانت تعدّ له بصوت عالٍ.',
      ),
      ListeningQuestion(
        'Sie wird meist über den Ausgang informiert.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[in den seltensten Fällen, wie es ausging]]: وهذا ما يثقل عليها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-67',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Wohin mit umstrittenen Denkmälern?',
    title: 'نقاش: ماذا نفعل بالتماثيل المثيرة للجدل؟',
    lines: [
      DialogueLine(
        'Frau Achterberg',
        'Lisbeth Achterberg, Denkmalpflegerin. Ich werde dafür bezahlt, Dinge zu erhalten, auch hässliche. Ein leerer Sockel erzählt nämlich nichts mehr, weder vom Ruhm noch von der Schuld.',
        'ليزبت آختربرغ، مختصّة في حفظ الآثار. أتقاضى راتبي للحفاظ على الأشياء، حتى القبيحة. فالقاعدة الفارغة لا تحكي شيئاً، لا عن المجد ولا عن الذنب.',
      ),
      DialogueLine(
        'Herr Mwangi',
        'James Mwangi, Historiker. Der Mann auf dem Sockel, um den es in unserer Stadt geht, hat das Dorf meiner Urgroßeltern niederbrennen lassen. Meine Kinder laufen auf dem Schulweg täglich unter ihm durch.',
        'جيمس موانغي، مؤرّخ. الرجل الذي على القاعدة والذي يدور حوله الجدل في مدينتنا أمر بإحراق قرية أجداد والديّ. وأولادي يمرّون تحته كل يوم في طريقهم إلى المدرسة.',
      ),
      DialogueLine(
        'Frau Achterberg',
        'Davon steht auf der Tafel kein Wort, das ist ein Skandal. Sie müsste seit Jahrzehnten ersetzt sein. Aber eine neue Tafel ändert natürlich nichts daran, dass er oben steht und wir unten.',
        'لا كلمة عن ذلك على اللوحة، وهذه فضيحة. كان يجب أن تُستبدل منذ عقود. لكن لوحة جديدة لا تغيّر طبعاً شيئاً في أنه فوق ونحن تحت.',
      ),
      DialogueLine(
        'Herr Mwangi',
        'Sie nehmen mir das Wort aus dem Mund! Einschmelzen will ich ihn übrigens gar nicht. Mir gefiele es, wenn er neben seinem Sockel stünde, auf dem Pflaster. Ein Mann von einem Meter siebzig.',
        'أخذت الكلمة من فمي! وبالمناسبة لا أريد أن أذيبه أصلاً. يعجبني أن يقف إلى جانب قاعدته على الرصيف. رجل طوله متر وسبعون.',
      ),
      DialogueLine(
        'Frau Achterberg',
        'Das ist bestechend einfach. Fachlich spricht nichts dagegen, die Bronze bliebe unversehrt. Mein Amt wird schäumen, doch dafür schreibe ich gern ein Gutachten.',
        'هذا بسيط بشكل مدهش. ولا شيء يعارضه فنّياً، فالبرونز يبقى سليماً. ستغضب إدارتي بشدّة، لكني أكتب من أجل ذلك تقريراً بسرور.',
      ),
      DialogueLine(
        'Herr Mwangi',
        'Und auf dem leeren Sockel dürfte jedes Jahr eine Schulklasse etwas aufstellen. Dann würde endlich über ihn gesprochen und nicht nur an ihm vorbeigegangen.',
        'وعلى القاعدة الفارغة يحقّ لصفّ مدرسي أن يضع شيئاً كل سنة. عندها سيُتحدَّث عنه أخيراً ولا يُمرّ بجانبه فقط.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum ist Frau Achterberg gegen das Entfernen?',
        options: [
          'Das Material ist wertvoll.',
          'Mit dem Denkmal verschwände auch die Erinnerung.',
          'Touristen kommen seinetwegen.',
        ],
        answer: 1,
        explanation: '[[Ein leerer Sockel erzählt nämlich nichts mehr]]: لا عن المجد ولا عن الذنب.',
      ),
      ListeningQuestion(
        'Warum betrifft das Denkmal Herrn Mwangi persönlich?',
        options: [
          'Er hat es restauriert.',
          'Es steht vor seinem Haus.',
          'Seine Vorfahren waren Opfer dieses Mannes.',
        ],
        answer: 2,
        explanation: '[[das Dorf meiner Urgroßeltern niederbrennen lassen]]: وأولاده يمرّون تحته كل يوم.',
      ),
      ListeningQuestion(
        'Was bemängelt Frau Achterberg an der Tafel?',
        options: [
          'Sie verschweigt die Verbrechen.',
          'Sie ist unlesbar.',
          'Sie wurde gestohlen.',
        ],
        answer: 0,
        explanation: '[[Davon steht auf der Tafel kein Wort]]: تعدّ ذلك فضيحة.',
      ),
      ListeningQuestion(
        'Welche Lösung schlägt Herr Mwangi vor?',
        options: [
          'Die Figur einzuschmelzen.',
          'Die Figur auf den Boden zu stellen.',
          'Die Figur ins Museum zu bringen.',
        ],
        answer: 1,
        explanation: '[[neben seinem Sockel stünde, auf dem Pflaster]]: رجلاً عادياً بيننا.',
      ),
      ListeningQuestion(
        'Was soll mit dem Sockel geschehen?',
        options: [
          'Er wird abgerissen.',
          'Er bekommt eine neue Tafel.',
          'Jugendliche sollen ihn gestalten.',
        ],
        answer: 2,
        explanation: '[[dürfte jedes Jahr eine Schulklasse etwas aufstellen]]: هكذا يبدأ الحديث عنه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-68',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum Brücken schwanken',
    title: 'محاضرة: لماذا تهتزّ الجسور',
    lines: [
      DialogueLine(
        'Bauingenieurin',
        'Guten Tag. Am zehnten Juni 2000 eröffnete London eine elegante Fußgängerbrücke. Zwei Tage später war sie gesperrt. Neunzigtausend Menschen hatten sie betreten, und sie hatte zu schwanken begonnen wie ein Schiff.',
        'طاب يومكم. في العاشر من يونيو 2000 افتتحت لندن جسراً أنيقاً للمشاة. وبعد يومين أُغلق. كان تسعون ألف شخص قد مشوا عليه، فأخذ يتمايل كسفينة.',
      ),
      DialogueLine(
        'Bauingenieurin',
        'Berechnet war sie tadellos, jedenfalls nach oben und unten. Übersehen hatte man die seitliche Bewegung. Setzen wir einen Fuß auf, drücken wir ein wenig nach links oder rechts. Bei einem Einzelnen ist das bedeutungslos.',
        'كانت الحسابات سليمة تماماً، على الأقلّ إلى أعلى وأسفل. لكن أُغفلت الحركة الجانبية. عندما نضع قدماً نضغط قليلاً إلى اليسار أو اليمين. وهذا عند شخص واحد بلا أهمّية.',
      ),
      DialogueLine(
        'Bauingenieurin',
        'Nun geschah etwas Menschliches. Sobald der Boden leicht schwankte, passten die Leute ihren Schritt an, um nicht zu stolpern. Damit gingen sie plötzlich im Takt, ohne es zu wollen, und verstärkten genau das, was sie ausgleichen wollten.',
        'ثم حدث شيء إنساني. حالما اهتزّت الأرض قليلاً لاءم الناس خطواتهم حتى لا يتعثّروا. فصاروا فجأة يمشون بإيقاع واحد دون قصد، وزادوا بالضبط ما أرادوا موازنته.',
      ),
      DialogueLine(
        'Bauingenieurin',
        'Soldaten kennen das umgekehrt: Vor Brücken lautet der Befehl seit dem neunzehnten Jahrhundert „Ohne Tritt, Marsch!“. Jeder soll gehen, wie er mag. Die Unordnung schützt hier das Bauwerk.',
        'والجنود يعرفون ذلك بالعكس: الأمر قبل الجسور منذ القرن التاسع عشر هو «سيروا بلا خطوة موحّدة!». على كل واحد أن يمشي كما يشاء. فالفوضى هنا تحمي البناء.',
      ),
      DialogueLine(
        'Bauingenieurin',
        'London baute einundneunzig Dämpfer ein, das dauerte anderthalb Jahre. Seither liegt die Brücke ruhig. Die Londoner nennen sie dennoch bis heute die Wackelige. Einen Spitznamen, meine Damen und Herren, kann kein Ingenieur dämpfen.',
        'ركّبت لندن واحداً وتسعين مخمّداً واستغرق ذلك سنة ونصفاً. ومنذ ذلك الحين الجسر هادئ. ومع هذا ما زال اللندنيون يسمّونه «المهتزّ». فاللقب، سيداتي سادتي، لا يستطيع أيّ مهندس أن يخمده.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum wurde die Brücke so schnell geschlossen?',
        options: [
          'Sie war zu schmal.',
          'Sie bewegte sich stark.',
          'Es gab einen Unfall.',
        ],
        answer: 1,
        explanation:
            '[[zu schwanken begonnen wie ein Schiff]]: بعد يومين من الافتتاح.',
      ),
      ListeningQuestion(
        'Welcher Fehler lag in der Planung?',
        options: [
          'Eine Richtung wurde nicht berücksichtigt.',
          'Das Material war schlecht.',
          'Man rechnete mit zu wenig Geld.',
        ],
        answer: 0,
        explanation: '[[Übersehen hatte man die seitliche Bewegung]]: حُسبت الحركة إلى أعلى وأسفل فقط.',
      ),
      ListeningQuestion(
        'Wie verhielten sich die Fußgänger?',
        options: [
          'Sie liefen davon.',
          'Sie blieben stehen.',
          'Sie gingen unbewusst im gleichen Rhythmus.',
        ],
        answer: 2,
        explanation: '[[gingen sie plötzlich im Takt, ohne es zu wollen]]: فازداد الاهتزاز.',
      ),
      ListeningQuestion(
        'Was soll der Befehl an die Soldaten bewirken?',
        options: [
          'Sie sollen verschieden gehen.',
          'Sie sollen schneller gehen.',
          'Sie sollen leiser gehen.',
        ],
        answer: 0,
        explanation: '[[Jeder soll gehen, wie er mag]]: الفوضى تحمي الجسر.',
      ),
      ListeningQuestion(
        'Was gilt heute für die Londoner Brücke?',
        options: [
          'Sie wurde abgerissen.',
          'Sie ist sicher, behielt aber ihren Spottnamen.',
          'Sie schwankt weiterhin.',
        ],
        answer: 1,
        explanation: '[[nennen sie dennoch bis heute die Wackelige]]: مع أنها صارت ثابتة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-69',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Gärten in der Stadt',
    title: 'بودكاست: ثلاث حدائق في المدينة',
    lines: [
      DialogueLine(
        'Gartenjournalist',
        'Grüß Gott bei „Erde unter den Nägeln“! Man braucht keinen Hof, um zu ernten. Diese Woche war ich bei drei Leuten, die mitten in der Stadt gärtnern, jeder auf seine Weise.',
        'مرحباً في «تراب تحت الأظافر»! لا نحتاج إلى مزرعة لنحصد. زرت هذا الأسبوع ثلاثة أشخاص يزرعون وسط المدينة، كل واحد بطريقته.',
      ),
      DialogueLine(
        'Gartenjournalist',
        'Frau Pohl besitzt drei Quadratmeter Balkon im siebten Stock, und zwar nach Norden. Fachleute hätten ihr abgeraten. Sie zieht dort dreißig Sorten Minze, denn Minze liebt Schatten. Verkauft wird nichts, aber wer sie besucht, geht mit einem Strauß.',
        'تملك السيدة بول شرفة من ثلاثة أمتار مربّعة في الطابق السابع متّجهة إلى الشمال. كان المختصّون سينصحونها بألّا تفعل. تزرع هناك ثلاثين نوعاً من النعناع، فالنعناع يحبّ الظلّ. لا تبيع شيئاً، لكن من يزورها يخرج بباقة.',
      ),
      DialogueLine(
        'Gartenjournalist',
        'Der Student Emre bepflanzt nachts Verkehrsinseln. Erlaubt ist das nicht. Seine Sonnenblumen in der Hafenstraße wurden zweimal vom Amt gemäht, beim dritten Mal stellten sich Anwohner davor. Jetzt gießt die Straßenreinigung mit. Offiziell weiß davon niemand.',
        'الطالب إمره يزرع ليلاً الجزر وسط الطرق. وهذا غير مسموح. قصّت البلدية عبّاد الشمس في شارع الميناء مرّتين، وفي المرّة الثالثة وقف السكّان أمامه. والآن يشارك عمّال النظافة في السقي. ورسمياً لا أحد يعلم بذلك.',
      ),
      DialogueLine(
        'Gartenjournalist',
        'Und dann ist da noch der Dachgarten der Klinik. Schwester Ruth hat ihn vor zehn Jahren gegen alle Bedenken durchgesetzt. Patienten, die dort arbeiten, brauchen nachweislich weniger Schmerzmittel. Die Krankenkasse, die einst abwinkte, wirbt mittlerweile mit Fotos davon. So schnell kann es gehen.',
        'ثم حديقة السطح في المستشفى. فرضتها الممرّضة روت قبل عشر سنوات رغم كل الاعتراضات. والمرضى الذين يعملون فيها يحتاجون إلى مسكّنات أقلّ، وهذا مثبت. وصندوق التأمين الذي رفض يوماً صار يعلن بصورها. هكذا قد تتغيّر الأمور بسرعة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier wird gegen eine Vorschrift verstoßen.',
        options: ['Frau Pohl', 'Emre', 'Klinik'],
        answer: 1,
        explanation: '[[Erlaubt ist das nicht]]: يزرع ليلاً وسط الطرق.',
      ),
      ListeningQuestion(
        'Die gesundheitliche Wirkung ist belegt.',
        options: ['Frau Pohl', 'Emre', 'Klinik'],
        answer: 2,
        explanation: '[[brauchen nachweislich weniger Schmerzmittel]]: المرضى الذين يعملون في الحديقة.',
      ),
      ListeningQuestion(
        'Ein scheinbarer Nachteil wird hier genutzt.',
        options: ['Frau Pohl', 'Emre', 'Klinik'],
        answer: 0,
        explanation: '[[denn Minze liebt Schatten]]: الشرفة متّجهة إلى الشمال.',
      ),
      ListeningQuestion(
        'Nachbarn haben die Pflanzen verteidigt.',
        options: ['Frau Pohl', 'Emre', 'Klinik'],
        answer: 1,
        explanation: '[[beim dritten Mal stellten sich Anwohner davor]]: بعد أن قصّتها البلدية مرّتين.',
      ),
      ListeningQuestion(
        'Wer vorbeikommt, bekommt etwas geschenkt.',
        options: ['Frau Pohl', 'Emre', 'Klinik'],
        answer: 0,
        explanation:
            '[[wer sie besucht, geht mit einem Strauß]]: لا تبيع شيئاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-70',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem ehemaligen Spieler',
    title: 'مقابلة مع مدمن قمار سابق',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Renner, Sie haben an Automaten ein Haus verspielt. Woran merkt man, dass aus Spaß eine Sucht wird?',
        'سيد رينر، خسرت بيتاً على آلات القمار. كيف يلاحظ المرء أن المتعة صارت إدماناً؟',
      ),
      DialogueLine(
        'Herr Renner',
        'Man merkt es als Letzter. Rückblickend war es der Abend, an dem ich gewann, viertausend Euro, und keine Freude empfand, nur Erleichterung, weil ich nun länger sitzen bleiben konnte.',
        'يلاحظه هو آخر الناس. وبالنظر إلى الوراء كانت الليلة التي ربحت فيها أربعة آلاف يورو ولم أشعر بفرح، بل بارتياح فقط لأني أستطيع أن أبقى جالساً أطول.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum hören Menschen nicht auf, obwohl sie rechnen können?',
        'لماذا لا يتوقّف الناس مع أنهم يحسنون الحساب؟',
      ),
      DialogueLine(
        'Herr Renner',
        'Ich war Buchhalter! Der Kopf wusste alles. Die Geräte sind darauf ausgelegt, dass man knapp verliert. Zwei Kirschen und fast die dritte, das fühlt sich an wie ein halber Sieg. Mathematisch ist es null.',
        'كنت محاسباً! كان عقلي يعرف كل شيء. الأجهزة مصمّمة بحيث يخسر المرء بفارق ضئيل. كرزتان والثالثة تقريباً، يبدو ذلك نصف فوز. وهو رياضياً صفر.',
      ),
      DialogueLine('Moderatorin', 'Wer hat Ihnen geholfen?', 'من ساعدك؟'),
      DialogueLine(
        'Herr Renner',
        'Meine Frau, indem sie ging. Klingt hart, war aber der erste ehrliche Satz seit Jahren. Danach eine Gruppe im Keller einer Pfarrei, donnerstags, bis heute. Ich bringe den Kuchen mit.',
        'زوجتي، بأن رحلت. يبدو ذلك قاسياً، لكنه كان أول جملة صادقة منذ سنوات. وبعدها مجموعة في قبو كنيسة، أيام الخميس وحتى اليوم. أنا أحضر الكعك.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was halten Sie von einem Verbot der Automaten?',
        'ما رأيك في منع هذه الآلات؟',
      ),
      DialogueLine(
        'Herr Renner',
        'Dann spielen die Leute am Telefon, das ist schlimmer, das hat nie Ladenschluss. Eine Pause von fünf Minuten nach jeder Viertelstunde würde schon viele retten. Mir hätte sie genügt, um zu merken, dass es draußen hell geworden war.',
        'عندها يلعب الناس على الهاتف، وهذا أسوأ لأنه لا يغلق أبداً. توقّف خمس دقائق بعد كل ربع ساعة كان سينقذ كثيرين. كان سيكفيني لألاحظ أن الصباح طلع في الخارج.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ein hoher Gewinn machte ihn damals glücklich.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[keine Freude empfand, nur Erleichterung]]: كان يستطيع أن يلعب أطول فقط.',
      ),
      ListeningQuestion(
        'Fachwissen über Zahlen schützte ihn nicht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Der Kopf wusste alles]]: كان محاسباً.',
      ),
      ListeningQuestion(
        'Er hat inzwischen wieder geheiratet.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'يقول إن زوجته رحلت، ولا يذكر زواجاً جديداً.',
      ),
      ListeningQuestion(
        'Er besucht die Gruppe noch immer.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[donnerstags, bis heute]]: وهو يحضر الكعك.',
      ),
      ListeningQuestion(
        'Er fordert ein vollständiges Verbot der Geräte.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Eine Pause von fünf Minuten nach jeder Viertelstunde]]: يخشى أن يلعب الناس على الهاتف.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-71',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Braucht jede Stadt ein Opernhaus?',
    title: 'نقاش: هل تحتاج كل مدينة إلى دار أوبرا؟',
    lines: [
      DialogueLine(
        'Frau Intendantin Vogel',
        'Helene Vogel, ich leite das Stadttheater. Jede Karte wird mit hundertvierzig Euro bezuschusst, das stimmt. Ein Quadratmeter Umgehungsstraße kostet mehr, danach fragt im Stadtrat bloß nie jemand.',
        'هيلينه فوغل، أدير مسرح المدينة. تُدعم كل تذكرة بمئة وأربعين يورو، هذا صحيح. ومتر مربّع من الطريق الالتفافي يكلّف أكثر، لكن لا يسأل أحد في مجلس المدينة عن ذلك أبداً.',
      ),
      DialogueLine(
        'Herr Kämmerer Roth',
        'Clemens Roth, Stadtkämmerer, also der Mann, der nie Geld hat. Ich liebe Verdi, das nur vorweg. Aber drei von vier Besuchern kommen aus zwei Stadtteilen, und den Zuschuss zahlen alle.',
        'كليمنس روت، مسؤول مالية المدينة، أي الرجل الذي لا مال لديه أبداً. أحبّ فيردي، أقول ذلك مسبقاً. لكن ثلاثة من كل أربعة زوّار يأتون من حيّين اثنين، والدعم يدفعه الجميع.',
      ),
      DialogueLine(
        'Frau Intendantin Vogel',
        'Diese Zahl hat mich ebenfalls geärgert. Seit Herbst fahren wir deshalb mit einem Lastwagen in die Siedlungen und spielen auf dem Parkplatz. Dort war Carmen ausverkauft, falls man das ohne Eintritt sagen kann.',
        'هذا الرقم أغضبني أنا أيضاً. لذلك نذهب منذ الخريف بشاحنة إلى الأحياء السكنية ونمثّل في موقف السيارات. وهناك نفدت مقاعد كارمن، إن جاز القول ذلك بلا تذاكر.',
      ),
      DialogueLine(
        'Herr Kämmerer Roth',
        'Ich stand in der dritten Reihe, neben einer Dame mit Einkaufswagen. Ihr Lastwagen war das Beste, was ich in zwanzig Jahren finanziert habe. Nur warum dann noch das große Haus mit seinem undichten Dach?',
        'كنت واقفاً في الصفّ الثالث إلى جانب سيدة معها عربة تسوّق. شاحنتكم كانت أفضل ما موّلته في عشرين سنة. لكن لماذا إذن يبقى المبنى الكبير بسقفه المثقوب؟',
      ),
      DialogueLine(
        'Frau Intendantin Vogel',
        'Weil Kulissen, Kostüme und achtzig Musiker irgendwo zu Hause sein müssen. Der Lastwagen ist die Blüte, das Haus die Wurzel.',
        'لأن الديكور والأزياء وثمانين موسيقياً يجب أن يكون لهم بيت في مكان ما. الشاحنة هي الزهرة والمبنى هو الجذر.',
      ),
      DialogueLine(
        'Herr Kämmerer Roth',
        'Hübsch gesagt. Dann schlage ich vor: Ich finde Geld fürs Dach, und Sie öffnen das Foyer tagsüber für alle, mit Heizung und ohne Verzehrzwang.',
        'قول جميل. فأقترح إذن: أجد أنا المال للسقف، وتفتحين أنت البهو نهاراً للجميع، بتدفئة وبلا إلزام بالشراء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was will Frau Vogel mit dem Vergleich zur Straße sagen?',
        options: [
          'Straßen sind wichtiger.',
          'Andere hohe Kosten werden kaum hinterfragt.',
          'Das Theater braucht Parkplätze.',
        ],
        answer: 1,
        explanation: '[[danach fragt im Stadtrat bloß nie jemand]]: المتر المربّع من الطريق أغلى.',
      ),
      ListeningQuestion(
        'Was findet Herr Roth ungerecht?',
        options: [
          'Alle zahlen, aber nur wenige profitieren.',
          'Die Karten sind zu billig.',
          'Moderne Stücke werden kaum gespielt.',
        ],
        answer: 0,
        explanation: '[[drei von vier Besuchern kommen aus zwei Stadtteilen]]: والدعم يدفعه الجميع.',
      ),
      ListeningQuestion(
        'Was unternimmt das Theater seit Herbst?',
        options: [
          'Es spielt im Radio.',
          'Es senkt die Preise im großen Haus.',
          'Es tritt in Wohngebieten auf.',
        ],
        answer: 2,
        explanation: '[[fahren wir deshalb mit einem Lastwagen in die Siedlungen]]: بلا ثمن للدخول.',
      ),
      ListeningQuestion(
        'Wie steht Herr Roth zu diesen Auftritten?',
        options: [
          'Er ist begeistert.',
          'Er hält sie für zu teuer.',
          'Er hat sie nicht gesehen.',
        ],
        answer: 0,
        explanation: '[[das Beste, was ich in zwanzig Jahren finanziert habe]]: كان هو نفسه بين الجمهور.',
      ),
      ListeningQuestion(
        'Worauf läuft sein Angebot hinaus?',
        options: [
          'Das Theater soll umziehen.',
          'Das Gebäude soll auch als Aufenthaltsort dienen.',
          'Das Foyer soll vermietet werden.',
        ],
        answer: 1,
        explanation:
            '[[öffnen das Foyer tagsüber für alle]]: مقابل المال للسقف.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-72',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie ein Impfstoff in die Welt kam',
    title: 'محاضرة: كيف وصل اللقاح إلى العالم',
    lines: [
      DialogueLine(
        'Medizinhistoriker',
        'Meine Damen und Herren, 1803 stach in Spanien ein Schiff in See, dessen kostbarste Fracht zweiundzwanzig Waisenkinder waren. Sie trugen etwas in sich, das Hunderttausenden das Leben retten sollte: der Impfstoff gegen die Pocken.',
        'سيداتي سادتي، في سنة 1803 أبحرت من إسبانيا سفينة أثمن حمولتها اثنان وعشرون طفلاً يتيماً. كانوا يحملون في أجسامهم شيئاً سينقذ حياة مئات الآلاف: لقاح الجدري.',
      ),
      DialogueLine(
        'Medizinhistoriker',
        'Kühlschränke gab es nicht, in der Flasche verdarb der Stoff binnen Tagen. Also impfte man alle zehn Tage zwei der Jungen mit dem Sekret der beiden vorigen. So reiste die Impfung lebendig über den Atlantik, von Arm zu Arm.',
        'لم تكن هناك ثلّاجات، وكانت المادّة تفسد في الزجاجة خلال أيام. فكانوا يطعّمون كل عشرة أيام اثنين من الصبيان من إفراز السابقين. وهكذا سافر اللقاح حيّاً عبر الأطلسي من ذراع إلى ذراع.',
      ),
      DialogueLine(
        'Medizinhistoriker',
        'Medizinisch war das genial, moralisch ist es heikel. Gefragt hat die Kinder niemand. Man versprach ihnen Schulbildung und Adoption. In Mexiko landeten manche davon im Armenhaus, wie Briefe belegen.',
        'كان ذلك طبّياً عبقرياً، وهو أخلاقياً حسّاس. لم يسأل أحد الأطفال. وُعدوا بالتعليم والتبنّي. لكن بعضهم انتهى في المكسيك في ملجأ الفقراء كما تثبت رسائل.',
      ),
      DialogueLine(
        'Medizinhistoriker',
        'Bemerkenswert ist die Frau, die sie begleitete. Isabel Zendal leitete das Waisenhaus und nahm ihren eigenen Sohn mit. In den Berichten der Ärzte taucht ihr Name in neun verschiedenen Schreibweisen auf, so gleichgültig war er ihnen.',
        'واللافت هي المرأة التي رافقتهم. كانت إيزابيل ثيندال تدير دار الأيتام وأخذت معها ابنها هي. ويظهر اسمها في تقارير الأطباء بتسع كتابات مختلفة، إلى هذا الحدّ كان لا يهمّهم.',
      ),
      DialogueLine(
        'Medizinhistoriker',
        'Warum erzähle ich das? Weil Fortschritt gern als Werk einzelner Genies dargestellt wird. Hier trugen ihn zweiundzwanzig Kinder und eine Pflegerin. Ein Krankenhaus in Madrid heißt mittlerweile nach ihr, richtig geschrieben.',
        'لماذا أحكي ذلك؟ لأن التقدّم يُصوَّر كثيراً كعمل عباقرة أفراد. وهنا حمله اثنان وعشرون طفلاً وممرّضة. وهناك الآن مستشفى في مدريد يحمل اسمها، مكتوباً بشكل صحيح.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum reisten Kinder auf dem Schiff mit?',
        options: [
          'Sie sollten in Amerika arbeiten.',
          'In ihnen blieb der Impfstoff wirksam.',
          'Sie waren krank.',
        ],
        answer: 1,
        explanation: '[[in der Flasche verdarb der Stoff binnen Tagen]]: فانتقل من ذراع إلى ذراع.',
      ),
      ListeningQuestion(
        'Welches ethische Problem spricht er an?',
        options: [
          'Die Reise war zu lang.',
          'Die Ärzte verdienten daran.',
          'Die Kinder hatten kein Mitspracherecht.',
        ],
        answer: 2,
        explanation:
            '[[Gefragt hat die Kinder niemand]]: يصف ذلك بأنه حسّاس أخلاقياً.',
      ),
      ListeningQuestion(
        'Was geschah mit manchen nach der Ankunft?',
        options: [
          'Die Versprechen wurden nicht gehalten.',
          'Sie kehrten nach Spanien zurück.',
          'Sie wurden Ärzte.',
        ],
        answer: 0,
        explanation: '[[landeten manche davon im Armenhaus]]: مع أنهم وُعدوا بالتعليم والتبنّي.',
      ),
      ListeningQuestion(
        'Was zeigen die neun Schreibweisen des Namens?',
        options: [
          'Der Name war schwierig.',
          'Es waren neun Frauen.',
          'Ihre Leistung wurde kaum beachtet.',
        ],
        answer: 2,
        explanation: '[[so gleichgültig war er ihnen]]: يقصد الأطباء.',
      ),
      ListeningQuestion(
        'Was ist die Kernaussage des Vortrags?',
        options: [
          'Fortschritt beruht auch auf Unbekannten.',
          'Genies verändern die Welt allein.',
          'Impfungen sind gefährlich.',
        ],
        answer: 0,
        explanation: '[[gern als Werk einzelner Genies dargestellt]]: هنا حمله أطفال وممرّضة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-73',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Theorien über das Déjà-vu',
    title: 'بودكاست: ثلاثة تفسيرات للديجا فو',
    lines: [
      DialogueLine(
        'Wissenschaftsjournalistin',
        'Willkommen bei „Kopfkino“! Sie betreten zum ersten Mal ein Café in einer fremden Stadt und sind sicher: Hier war ich schon. Zwei Drittel aller Menschen kennen das. Erklären lässt es sich auf mindestens drei Weisen.',
        'أهلاً بكم في «سينما الرأس»! تدخلون لأول مرّة مقهى في مدينة غريبة وأنتم متأكّدون: كنت هنا من قبل. ثلثا البشر يعرفون ذلك. ويمكن تفسيره بثلاث طرق على الأقلّ.',
      ),
      DialogueLine(
        'Wissenschaftsjournalistin',
        'Die Verspätungstheorie nimmt an, dass eine Information das Gehirn auf zwei Wegen erreicht, und einer davon hinkt manchmal nach. Kommt die zweite Meldung an, ist die erste schon abgelegt, und wir halten sie für Erinnerung. Schön anschaulich, nur gemessen hat diese Verzögerung noch niemand.',
        'تفترض نظرية التأخّر أن المعلومة تصل إلى الدماغ بطريقين، وأن أحدهما يتأخّر أحياناً. وعندما تصل الرسالة الثانية تكون الأولى قد حُفظت، فنظنّها ذكرى. تفسير واضح جميل، لكن لم يقس أحد هذا التأخّر بعد.',
      ),
      DialogueLine(
        'Wissenschaftsjournalistin',
        'Die Ähnlichkeitstheorie ist nüchterner. Vielleicht standen die Stühle einst in Omas Küche genauso. Eine Forscherin ließ Versuchspersonen durch virtuelle Räume gehen, die heimlich denselben Grundriss hatten. Prompt häuften sich die Déjà-vus.',
        'ونظرية التشابه أبسط. ربما كانت الكراسي في مطبخ الجدّة يوماً مرتّبة هكذا بالضبط. جعلت باحثة المشاركين يمشون في غرف افتراضية لها سرّاً المخطّط نفسه. فكثرت الحالات على الفور.',
      ),
      DialogueLine(
        'Wissenschaftsjournalistin',
        'Die dritte, die Kontrolltheorie, dreht den Spieß um. Demnach ist das Gefühl kein Fehler, sondern der Moment, in dem das Gehirn einen Fehler bemerkt. Dafür spricht, dass junge, gesunde Leute es öfter erleben als alte. Wer es also hat, darf sich beglückwünschen.',
        'والثالثة، نظرية المراقبة، تقلب الأمر. فالشعور عندها ليس خطأ، بل اللحظة التي يلاحظ فيها الدماغ خطأ. ويؤيّد ذلك أن الشباب الأصحّاء يعيشونه أكثر من كبار السنّ. فمن يصيبه ذلك يحقّ له أن يهنّئ نفسه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Für diese Theorie fehlt bisher der Nachweis.',
        options: ['Verspätung', 'Ähnlichkeit', 'Kontrolle'],
        answer: 0,
        explanation: '[[gemessen hat diese Verzögerung noch niemand]]: مع أن التفسير واضح.',
      ),
      ListeningQuestion(
        'Diese Theorie wurde im Versuch nachgestellt.',
        options: ['Verspätung', 'Ähnlichkeit', 'Kontrolle'],
        answer: 1,
        explanation:
            '[[durch virtuelle Räume gehen]]: غرف لها المخطّط نفسه سرّاً.',
      ),
      ListeningQuestion(
        'Hier gilt das Gefühl als gutes Zeichen.',
        options: ['Verspätung', 'Ähnlichkeit', 'Kontrolle'],
        answer: 2,
        explanation: '[[in dem das Gehirn einen Fehler bemerkt]]: لذلك يهنّئ المرء نفسه.',
      ),
      ListeningQuestion(
        'Diese Theorie passt zum Alter der Betroffenen.',
        options: ['Verspätung', 'Ähnlichkeit', 'Kontrolle'],
        answer: 2,
        explanation: '[[junge, gesunde Leute es öfter erleben als alte]]: دماغهم يراقب نفسه بشكل أفضل.',
      ),
      ListeningQuestion(
        'Ein vergessener früherer Eindruck spielt hier eine Rolle.',
        options: ['Verspätung', 'Ähnlichkeit', 'Kontrolle'],
        answer: 1,
        explanation:
            '[[einst in Omas Küche genauso]]: ترتيب كراسٍ يشبه شيئاً قديماً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-74',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Restaurantkritiker',
    title: 'مقابلة مع ناقد مطاعم',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Sartori, Ihr Gesicht darf niemand kennen. Deshalb sprechen wir im Radio. Wie viele Namen haben Sie?',
        'سيد سارتوري، لا يجوز أن يعرف أحد وجهك. لذلك نتحدّث في الراديو. كم اسماً لديك؟',
      ),
      DialogueLine(
        'Herr Sartori',
        'Zurzeit neun, samt Kreditkarten. Einmal habe ich bei der Reservierung vergessen, wer ich bin. Der Kellner war sehr diskret, er dachte an eine Affäre.',
        'حالياً تسعة، مع بطاقات بنكية. نسيت مرّة عند الحجز من أكون. كان النادل كتوماً جداً، فقد ظنّ أنها علاقة سرّية.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wonach beurteilen Sie ein Lokal?',
        'على أيّ أساس تحكم على مطعم؟',
      ),
      DialogueLine(
        'Herr Sartori',
        'Ich gehe mindestens dreimal hin, an einem davon montags. Freitags kann jeder kochen. Außerdem bestelle ich immer das Unscheinbarste auf der Karte, eine Brühe oder ein Omelett. Da kann man sich hinter nichts verstecken.',
        'أذهب ثلاث مرّات على الأقلّ، إحداها يوم الاثنين. يوم الجمعة يستطيع أيّ شخص أن يطبخ. ثم أطلب دائماً أبسط شيء في القائمة، مرقاً أو عجّة. فهناك لا يمكن الاختباء وراء شيء.',
      ),
      DialogueLine(
        'Moderatorin',
        'Haben Sie schon ein Restaurant ruiniert?',
        'هل دمّرت مطعماً من قبل؟',
      ),
      DialogueLine(
        'Herr Sartori',
        'Einer Familie in Trier hat meine Kritik die Gäste genommen. Das Essen war schlecht, der Text aber war gehässig, und das eine rechtfertigt nicht das andere. Seither verreiße ich nur noch, wer viel Geld und Werbung hat. Über kleine schwache Häuser schweige ich.',
        'أخذ نقدي الزبائن من عائلة في ترير. كان الطعام سيّئاً، لكن النصّ كان لئيماً، والأول لا يبرّر الثاني. ومنذ ذلك الحين لا أهاجم بشدّة إلا من لديه مال وإعلان كثير. أما المطاعم الصغيرة الضعيفة فأسكت عنها.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und was essen Sie zu Hause?',
        'وماذا تأكل في البيت؟',
      ),
      DialogueLine(
        'Herr Sartori',
        'Butterbrot, im Stehen. Meine Frau kocht hervorragend, aber sie weigert sich, seit ich einmal „interessant“ gesagt habe.',
        'خبزاً بالزبدة وأنا واقف. زوجتي تطبخ بشكل ممتاز، لكنها ترفض منذ قلت مرّة «مثير للاهتمام».',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Herr Sartori tritt unter verschiedenen Namen auf.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Zurzeit neun, samt Kreditkarten]]: حتى لا يعرفه أحد.',
      ),
      ListeningQuestion(
        'Er bewertet ein Lokal nach einem einzigen Besuch.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Ich gehe mindestens dreimal hin]]: وإحدى المرّات يوم الاثنين.',
      ),
      ListeningQuestion(
        'Einfache Gerichte zeigen seiner Meinung nach das Können.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Da kann man sich hinter nichts verstecken]]: مثل المرق أو العجّة.',
      ),
      ListeningQuestion(
        'Die Familie aus Trier hat ihn verklagt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر أيّ شيء عن دعوى.',
      ),
      ListeningQuestion(
        'Er schreibt heute über schlechte kleine Restaurants besonders streng.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Über kleine schwache Häuser schweige ich]]: هو نادم على نقده القديم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-75',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Schlafen im Büro',
    title: 'نقاش: القيلولة في العمل',
    lines: [
      DialogueLine(
        'Frau Dr. Pauli',
        'Nora Pauli, Arbeitsmedizinerin. Zwischen dreizehn und fünfzehn Uhr sinkt unsere Aufmerksamkeit, ob wir gegessen haben oder nicht. Zwanzig Minuten Schlaf beheben das. Kaffee überdeckt es bloß.',
        'نورا باولي، طبيبة عمل. بين الواحدة والثالثة ظهراً ينخفض انتباهنا، أكلنا أم لم نأكل. وعشرون دقيقة من النوم تصلح ذلك. أما القهوة فتغطّيه فقط.',
      ),
      DialogueLine(
        'Herr Grewe',
        'Torsten Grewe, Inhaber einer Spedition. Bei Fahrern bin ich sofort dabei, da rettet das Leben. Im Büro habe ich vor zwei Jahren einen Ruheraum eingerichtet. Genutzt hat ihn genau eine Person, nämlich ich.',
        'تورستن غريفه، صاحب شركة شحن. في حالة السائقين أوافق فوراً، فذلك ينقذ الأرواح. وفي المكتب جهّزت قبل سنتين غرفة استراحة. استعملها شخص واحد بالضبط، وهو أنا.',
      ),
      DialogueLine(
        'Frau Dr. Pauli',
        'Das überrascht mich nicht. Wer sich hinlegt, während die Kollegen tippen, fühlt sich faul. Man braucht feste Zeiten und einen Chef, der es allen vormacht, gut sichtbar.',
        'هذا لا يفاجئني. من يستلقي والزملاء يطبعون يشعر بأنه كسول. نحتاج إلى أوقات ثابتة وإلى رئيس يبدأ بنفسه أمام الجميع وبشكل ظاهر.',
      ),
      DialogueLine(
        'Herr Grewe',
        'Sichtbar habe ich es gerade nicht gemacht, ich habe den Schlüssel umgedreht, aus Scham. Vielleicht lag dort der Fehler.',
        'لم أفعل ذلك بشكل ظاهر بالذات، بل أقفلت الباب بالمفتاح من الخجل. ربما كان الخطأ هناك.',
      ),
      DialogueLine(
        'Frau Dr. Pauli',
        'Bestimmt sogar! Umgekehrt warne ich davor, das Nickerchen als Ersatz für kurze Nächte zu verkaufen. Wer ständig müde ist, dem fehlt Freizeit, kein Sofa.',
        'بل بالتأكيد! ومن جهة أخرى أحذّر من تقديم القيلولة بديلاً عن ليالٍ قصيرة. من هو متعب دائماً ينقصه وقت فراغ لا أريكة.',
      ),
      DialogueLine(
        'Herr Grewe',
        'Das unterschreibe ich. Ein Sofa darf nie die Ausrede für Überstunden sein. Ab Montag bleibt die Tür also offen, und ich schnarche leider.',
        'أوافق على ذلك تماماً. لا يجوز أبداً أن تكون الأريكة ذريعة لساعات إضافية. فمن يوم الاثنين يبقى الباب مفتوحاً، وأنا للأسف أشخر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt Frau Pauli über das Mittagstief?',
        options: [
          'Es entsteht durch schweres Essen.',
          'Kaffee heilt es.',
          'Es tritt unabhängig vom Essen auf.',
        ],
        answer: 2,
        explanation: '[[ob wir gegessen haben oder nicht]]: القهوة تغطّيه فقط.',
      ),
      ListeningQuestion(
        'Was geschah mit dem Ruheraum?',
        options: [
          'Die Belegschaft mied ihn.',
          'Er wurde geschlossen.',
          'Er war ständig besetzt.',
        ],
        answer: 0,
        explanation:
            '[[Genutzt hat ihn genau eine Person]]: وهو صاحب الشركة نفسه.',
      ),
      ListeningQuestion(
        'Welchen Fehler erkennt Herr Grewe?',
        options: [
          'Er hat den Raum schlecht ausgestattet.',
          'Er hat seine Pause verheimlicht.',
          'Er hat zu lange geschlafen.',
        ],
        answer: 1,
        explanation: '[[ich habe den Schlüssel umgedreht, aus Scham]]: كان يجب أن يبدأ بنفسه أمام الجميع.',
      ),
      ListeningQuestion(
        'Wovor warnt die Ärztin?',
        options: [
          'Vor zu langen Pausen.',
          'Vor schlechten Sofas.',
          'Davor, Erholung am Abend durch Schlaf im Büro zu ersetzen.',
        ],
        answer: 2,
        explanation: '[[als Ersatz für kurze Nächte zu verkaufen]]: ما ينقص هو وقت الفراغ.',
      ),
      ListeningQuestion(
        'Worin stimmen beide überein?',
        options: [
          'Der Ruheraum darf nicht zu Mehrarbeit führen.',
          'Nur Fahrer sollen schlafen.',
          'Kaffee sollte kostenlos sein.',
        ],
        answer: 0,
        explanation:
            '[[nie die Ausrede für Überstunden sein]]: يوافقها على ذلك تماماً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-76',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Als die Zeit vereinheitlicht wurde',
    title: 'محاضرة: عندما وُحّد الوقت',
    lines: [
      DialogueLine(
        'Technikhistorikerin',
        'Guten Morgen. Wer 1870 mit dem Zug um den Bodensee fuhr, brauchte fünf Uhren. Jeder der Anliegerstaaten hatte seine eigene Zeit. War es in München zwölf, dann war es in Stuttgart etwa zehn Minuten früher.',
        'صباح الخير. من كان يسافر سنة 1870 بالقطار حول بحيرة كونستانس كان يحتاج إلى خمس ساعات يد. كان لكل دولة على البحيرة وقتها الخاصّ. فإذا كانت الساعة في ميونيخ الثانية عشرة كانت في شتوتغارت أبكر بعشر دقائق تقريباً.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Jahrtausendelang hatte das niemanden gestört. Mittag war, wenn die Sonne am höchsten stand. Erst die Eisenbahn machte aus der örtlichen Gewohnheit eine Gefahr, denn auf eingleisigen Strecken kosteten wenige Minuten Menschenleben.',
        'لم يزعج ذلك أحداً آلاف السنين. كان الظهر حين تبلغ الشمس أعلى موضع. ولم تصبح العادة المحلّية خطراً إلا بالسكّة الحديدية، فعلى الخطوط المفردة كانت دقائق قليلة تكلّف أرواحاً.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        '1893 führte Deutschland eine einheitliche Zeit ein. Man würde Jubel erwarten, doch es gab Proteste. Bauern spotteten über die „Lügenzeit“, und ein Pfarrer weigerte sich, die Glocke nach Berliner Beschlüssen zu läuten.',
        'في سنة 1893 أدخلت ألمانيا وقتاً موحّداً. قد نتوقّع الفرح، لكن حدثت احتجاجات. سخر الفلّاحون من «الوقت الكاذب»، ورفض قسّ أن يقرع الجرس حسب قرارات برلين.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Der Widerstand war nicht so töricht, wie er wirkt. Mit der neuen Zeit kam die Stechuhr, und mit ihr der Begriff der Pünktlichkeit als Tugend. Wer zuvor nach Aufgaben gearbeitet hatte, arbeitete fortan nach Stunden.',
        'لم تكن المقاومة غبية كما تبدو. فمع الوقت الجديد جاءت ساعة تسجيل الدوام، ومعها فكرة الالتزام بالمواعيد كفضيلة. ومن كان يعمل من قبل حسب المهامّ صار يعمل حسب الساعات.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Die Zeitumstellung, über die wir uns zweimal jährlich ärgern, ist demnach nur ein spätes Kapitel. Die eigentliche Frage lautet seit 1893: Wem gehört der Mittag, der Sonne oder dem Fahrplan?',
        'وتغيير الساعة الذي يغضبنا مرّتين في السنة ليس إذن إلا فصلاً متأخّراً. والسؤال الحقيقي منذ 1893 هو: لمن الظهر، للشمس أم لجدول القطارات؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum brauchte man am Bodensee mehrere Uhren?',
        options: [
          'Uhren waren ungenau.',
          'Jeder Staat hatte eine andere Uhrzeit.',
          'Die Züge fuhren unregelmäßig.',
        ],
        answer: 1,
        explanation: '[[hatte seine eigene Zeit]]: خمس دول حول البحيرة.',
      ),
      ListeningQuestion(
        'Was machte die alten Ortszeiten zum Problem?',
        options: [
          'Die Sicherheit des Bahnverkehrs.',
          'Der Handel mit Uhren.',
          'Die Arbeit der Bauern.',
        ],
        answer: 0,
        explanation: '[[auf eingleisigen Strecken kosteten wenige Minuten Menschenleben]]: قطاران على خطّ واحد.',
      ),
      ListeningQuestion(
        'Wie wurde die Reform von 1893 aufgenommen?',
        options: [
          'Mit allgemeiner Freude.',
          'Ohne jedes Interesse.',
          'Teilweise mit Ablehnung.',
        ],
        answer: 2,
        explanation: '[[Man würde Jubel erwarten, doch es gab Proteste]]: سخر الفلّاحون من «الوقت الكاذب».',
      ),
      ListeningQuestion(
        'Welche Folge hatte die neue Zeit für die Arbeit?',
        options: [
          'Man arbeitete weniger.',
          'Die Dauer wurde wichtiger als das Ergebnis.',
          'Die Löhne stiegen.',
        ],
        answer: 1,
        explanation: '[[arbeitete fortan nach Stunden]]: كانوا يعملون من قبل حسب المهامّ.',
      ),
      ListeningQuestion(
        'Wie beurteilt sie den damaligen Protest?',
        options: [
          'Er war lächerlich.',
          'Er war gefährlich.',
          'Er hatte nachvollziehbare Gründe.',
        ],
        answer: 2,
        explanation:
            '[[nicht so töricht, wie er wirkt]]: [[töricht]] يعني غبيّاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-77',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Wohnungen, drei Lebensentwürfe',
    title: 'بودكاست: ثلاثة بيوت وثلاث طرق للعيش',
    lines: [
      DialogueLine(
        'Reporterin',
        'Hier spricht „Hausbesuch“. Diesmal habe ich an drei Türen geklingelt, hinter denen anders gewohnt wird, als es im Möbelprospekt steht.',
        'هنا «زيارة منزلية». طرقت هذه المرّة ثلاثة أبواب يسكن الناس وراءها بشكل يختلف عمّا في كتالوجات الأثاث.',
      ),
      DialogueLine(
        'Reporterin',
        'Tür eins führt in ein ehemaliges Kloster. Elf Frauen über sechzig haben es gekauft, keine davon ist fromm. Jede hat zwei Zimmer, gekocht wird abwechselnd. Eingezogen sind sie, nachdem sie acht Jahre lang gestritten hatten, über Hunde, über Geld, über die Farbe der Türen. Seitdem, versichern sie, herrsche Ruhe.',
        'الباب الأول يؤدّي إلى دير سابق. اشترته إحدى عشرة امرأة فوق الستّين، ولا واحدة منهنّ متديّنة. لكل منهنّ غرفتان، ويطبخن بالتناوب. انتقلن إليه بعد أن تخاصمن ثماني سنوات على الكلاب والمال ولون الأبواب. ومنذ ذلك الحين، كما يؤكّدن، يسود الهدوء.',
      ),
      DialogueLine(
        'Reporterin',
        'Hinter Tür zwei wohnt Falk auf vierzehn Quadratmetern, die er selbst auf einen Anhänger gebaut hat. Freiwillig, wie er betont, er war Banker. Er besitzt zwei Teller. Kommt ein dritter Gast, wird nacheinander gegessen. Schwierig sei bloß das Baurecht, umziehen musste er schon viermal.',
        'ووراء الباب الثاني يسكن فالك في أربعة عشر متراً مربّعاً بناها بنفسه فوق مقطورة. باختياره كما يؤكّد، فقد كان مصرفياً. لديه صحنان. وإذا جاء ضيف ثالث يأكلون بالتتابع. والصعب عنده قانون البناء فقط، فقد اضطرّ إلى الانتقال أربع مرّات.',
      ),
      DialogueLine(
        'Reporterin',
        'Tür drei öffnet eine Familie im Hochhaus, zwölfter Stock. Fünf Personen, drei Zimmer, und trotzdem haben sie eins davon der pflegebedürftigen Nachbarin überlassen, weil deren Aufzug defekt war. Das war vor sechs Jahren. Der Aufzug fährt längst wieder.',
        'والباب الثالث تفتحه عائلة في برج سكني في الطابق الثاني عشر. خمسة أشخاص وثلاث غرف، ومع ذلك تركوا واحدة منها لجارة تحتاج إلى رعاية لأن مصعدها كان معطّلاً. كان ذلك قبل ستّ سنوات. والمصعد يعمل من جديد منذ زمن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier wurde vorab lange diskutiert.',
        options: ['Kloster', 'Anhänger', 'Hochhaus'],
        answer: 0,
        explanation: '[[nachdem sie acht Jahre lang gestritten hatten]]: على الكلاب والمال والأبواب.',
      ),
      ListeningQuestion(
        'Hier wird aus Hilfsbereitschaft auf Platz verzichtet.',
        options: ['Kloster', 'Anhänger', 'Hochhaus'],
        answer: 2,
        explanation: '[[der pflegebedürftigen Nachbarin überlassen]]: مع أنهم خمسة في ثلاث غرف.',
      ),
      ListeningQuestion(
        'Vorschriften machen hier Schwierigkeiten.',
        options: ['Kloster', 'Anhänger', 'Hochhaus'],
        answer: 1,
        explanation:
            '[[Schwierig sei bloß das Baurecht]]: لذلك انتقل أربع مرّات.',
      ),
      ListeningQuestion(
        'Hier ist aus einer Notlösung ein Dauerzustand geworden.',
        options: ['Kloster', 'Anhänger', 'Hochhaus'],
        answer: 2,
        explanation:
            '[[Der Aufzug fährt längst wieder]]: والجارة ما زالت عندهم.',
      ),
      ListeningQuestion(
        'Hier hat jemand bewusst auf Wohlstand verzichtet.',
        options: ['Kloster', 'Anhänger', 'Hochhaus'],
        answer: 1,
        explanation:
            '[[Freiwillig, wie er betont, er war Banker]]: يملك صحنين فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-78',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Trainerin für Blindenhunde',
    title: 'مقابلة مع مدرّبة كلاب إرشاد',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Jansen, Sie bilden Hunde für blinde Menschen aus. Was muss ein solcher Hund können, das andere nicht können?',
        'سيدة يانسن، تدرّبين كلاباً للمكفوفين. ماذا يجب أن يحسن كلب كهذا ولا يحسنه غيره؟',
      ),
      DialogueLine(
        'Frau Jansen',
        'Ungehorsam sein, und zwar klug. Sagt der Mensch „geradeaus“, und da ist eine Baugrube, muss der Hund stehen bleiben. Sitz und Platz lernt jeder. Einen Befehl aus gutem Grund zu verweigern, lernt etwa jeder dritte.',
        'أن يعصي، لكن بذكاء. إذا قال الإنسان «إلى الأمام» وهناك حفرة فعلى الكلب أن يتوقّف. الجلوس والاستلقاء يتعلّمه كل كلب. أما رفض أمر لسبب وجيه فيتعلّمه حوالي الثلث.',
      ),
      DialogueLine(
        'Moderator',
        'Was geschieht mit den übrigen zwei Dritteln?',
        'ماذا يحدث للثلثين الباقيين؟',
      ),
      DialogueLine(
        'Frau Jansen',
        'Die werden glückliche Familienhunde. Einer, Balu, hatte panische Angst vor Tauben. Er lebt jetzt auf einem Bauernhof und bewacht Hühner, ausgerechnet.',
        'يصيرون كلاباً عائلية سعيدة. أحدهم، بالو، كان يفزع من الحمام. وهو يعيش الآن في مزرعة ويحرس الدجاج، من بين كل الأشياء.',
      ),
      DialogueLine(
        'Moderator',
        'Wie finden Hund und Mensch zusammen?',
        'كيف يلتقي الكلب بالإنسان المناسب؟',
      ),
      DialogueLine(
        'Frau Jansen',
        'Zuerst über das Tempo. Wer schnell geht, wird mit einem gemütlichen Labrador nicht froh. Dann verbringen beide drei Wochen bei uns, und am Ende sitze ich im Café gegenüber und tue so, als läse ich Zeitung, während sie allein über die Kreuzung gehen.',
        'أولاً بالسرعة. من يمشي بسرعة لا يسعد بلابرادور هادئ. ثم يقضي الاثنان ثلاثة أسابيع عندنا، وفي الآخر أجلس في المقهى المقابل وأتظاهر بقراءة الجريدة وهما يعبران التقاطع وحدهما.',
      ),
      DialogueLine(
        'Moderator',
        'Welche Bitte haben Sie an Passanten?',
        'ماذا تطلبين من المارّة؟',
      ),
      DialogueLine(
        'Frau Jansen',
        'Streicheln Sie den Hund nicht, solange er sein Geschirr trägt. Er arbeitet. Sie kraulen ja auch keinen Busfahrer hinter dem Ohr.',
        'لا تداعبوا الكلب ما دام يلبس عدّته. إنه يعمل. وأنتم لا تحكّون لسائق الحافلة وراء أذنه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ein guter Führhund befolgt jeden Befehl.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Ungehorsam sein, und zwar klug]]: عليه أن يتوقّف أمام الخطر.',
      ),
      ListeningQuestion(
        'Nur ein Teil der Hunde besteht die Ausbildung.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[lernt etwa jeder dritte]]: والباقون يصيرون كلاباً عائلية.',
      ),
      ListeningQuestion(
        'Die Ausbildung bezahlt die Krankenkasse.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُقال من يدفع ثمن التدريب.',
      ),
      ListeningQuestion(
        'Hund und Besitzer sollten ähnlich schnell gehen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[Zuerst über das Tempo]]: من يمشي بسرعة لا يناسبه كلب بطيء.',
      ),
      ListeningQuestion(
        'Fremde dürfen den Hund jederzeit streicheln.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[solange er sein Geschirr trägt]]: لأنه في وقت العمل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-79',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Reisen an Orte des Unglücks',
    title: 'نقاش: السياحة في أماكن الكوارث',
    lines: [
      DialogueLine(
        'Frau Ziegler',
        'Svenja Ziegler, Reiseveranstalterin. Wir fahren mit Gruppen in verlassene Industriestädte und in Sperrgebiete. Man wirft uns vor, mit Leid Geld zu verdienen. Ich frage mich das vor jeder Tour selbst.',
        'زفينيا تسيغلر، منظّمة رحلات. نذهب بمجموعات إلى مدن صناعية مهجورة ومناطق مغلقة. يتّهموننا بكسب المال من المعاناة. وأنا أسأل نفسي ذلك قبل كل رحلة.',
      ),
      DialogueLine(
        'Herr Bondarenko',
        'Oleh Bondarenko, ich wurde als Kind aus der Umgebung eines zerstörten Kraftwerks umgesiedelt. In unserer alten Schule liegt heute eine Puppe mit Gasmaske auf einem Pult. Die hat dort nie gelegen. Ein Fotograf hat sie arrangiert.',
        'أوليه بوندارينكو، رُحّلت وأنا طفل من محيط محطّة طاقة مدمّرة. في مدرستنا القديمة توجد اليوم على مقعد دمية بقناع غاز. لم تكن هناك قطّ. رتّبها مصوّر.',
      ),
      DialogueLine(
        'Frau Ziegler',
        'Solche Inszenierungen finde ich abscheulich. Unsere Teilnehmer unterschreiben, dass sie nichts anfassen. Selbstporträts vor Kinderbetten sind bei uns ein Grund, jemanden nach Hause zu schicken.',
        'أجد مثل هذه المشاهد المصطنعة بغيضة. يوقّع المشاركون عندنا على ألّا يلمسوا شيئاً. والصور الذاتية أمام أسرّة الأطفال سبب عندنا لإعادة صاحبها إلى بيته.',
      ),
      DialogueLine(
        'Herr Bondarenko',
        'Das ehrt Sie. Und um gerecht zu sein: Ohne Besucher wäre meine Heimat vergessen. Meine Mutter erzählt dort Gruppen, wie unser Alltag war, der Markt, die Kirschbäume, vor jenem Tag.',
        'هذا يشرّفك. وللإنصاف: لولا الزوّار لنُسي موطني. أمّي تحكي هناك للمجموعات كيف كانت حياتنا اليومية، والسوق وأشجار الكرز، قبل ذلك اليوم.',
      ),
      DialogueLine(
        'Frau Ziegler',
        'Genau solche Stimmen suche ich. Darf ich fragen, was sie dafür bekommt?',
        'هذه الأصوات بالذات هي ما أبحث عنه. هل يمكنني أن أسأل ماذا تتقاضى على ذلك؟',
      ),
      DialogueLine(
        'Herr Bondarenko',
        'Trinkgeld. Die Firma, die sie bucht, sitzt in der Hauptstadt. Zahlen Sie den Leuten vor Ort ein Honorar, dann empfehle ich Sie weiter.',
        'إكراميات. الشركة التي تحجزها مقرّها في العاصمة. ادفعي لأهل المكان أجراً، وعندها أوصي بك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie steht Frau Ziegler zum Vorwurf an ihre Branche?',
        options: [
          'Sie weist ihn empört zurück.',
          'Er ist ihr gleichgültig.',
          'Sie nimmt ihn ernst.',
        ],
        answer: 2,
        explanation: '[[Ich frage mich das vor jeder Tour selbst]]: تهمة كسب المال من المعاناة.',
      ),
      ListeningQuestion(
        'Was stört Herrn Bondarenko an der Puppe?',
        options: [
          'Sie verfälscht die Wirklichkeit.',
          'Sie gehörte seiner Schwester.',
          'Sie wurde gestohlen.',
        ],
        answer: 0,
        explanation: '[[Die hat dort nie gelegen]]: رتّبها مصوّر.',
      ),
      ListeningQuestion(
        'Was ist bei Frau Zieglers Touren verboten?',
        options: [
          'Mit Einwohnern zu sprechen.',
          'Pietätlose Selbstporträts.',
          'Allein zu reisen.',
        ],
        answer: 1,
        explanation: '[[ein Grund, jemanden nach Hause zu schicken]]: أمام أسرّة الأطفال مثلاً.',
      ),
      ListeningQuestion(
        'Was findet Herr Bondarenko am Tourismus gut?',
        options: [
          'Er bringt der Hauptstadt Geld.',
          'Er schützt die Gebäude.',
          'Er bewahrt die Erinnerung an seine Heimat.',
        ],
        answer: 2,
        explanation: '[[Ohne Besucher wäre meine Heimat vergessen]]: أمّه تحكي عن الحياة قبل الكارثة.',
      ),
      ListeningQuestion(
        'Welche Bedingung stellt er?',
        options: [
          'Einheimische sollen fair bezahlt werden.',
          'Die Gruppen sollen kleiner sein.',
          'Seine Mutter soll Chefin werden.',
        ],
        answer: 0,
        explanation: '[[Zahlen Sie den Leuten vor Ort ein Honorar]]: أمّه تتقاضى إكراميات فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-80',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Kann man Glück messen?',
    title: 'محاضرة: هل يمكن قياس السعادة؟',
    lines: [
      DialogueLine(
        'Ökonomin',
        'Herzlich willkommen. Bitte notieren Sie auf einer Skala von null bis zehn, wie zufrieden Sie mit Ihrem Leben sind. Fertig? Dann verrate ich Ihnen: Hätte ich vorher nach Ihrem Liebesleben gefragt, stünde dort eine andere Zahl.',
        'أهلاً وسهلاً بكم. اكتبوا من فضلكم على مقياس من صفر إلى عشرة كم أنتم راضون عن حياتكم. انتهيتم؟ إذن أقول لكم سرّاً: لو سألتكم قبلها عن حياتكم العاطفية لكان هناك رقم آخر.',
      ),
      DialogueLine(
        'Ökonomin',
        'Damit sind wir mitten im Problem. Glück lässt sich erfragen, doch schon das Wetter oder eine gefundene Münze verschieben das Ergebnis. Erst bei Zehntausenden Befragten gleicht sich das aus.',
        'وهكذا نحن في قلب المشكلة. يمكن أن نسأل عن السعادة، لكن الطقس أو قطعة نقد معثور عليها يغيّران النتيجة. ولا يتوازن ذلك إلا مع عشرات الآلاف من المستجوَبين.',
      ),
      DialogueLine(
        'Ökonomin',
        'Was zeigen solche großen Erhebungen? Mehr Einkommen hilft, solange es Sorgen vertreibt. Danach zählt vor allem der Vergleich. Viele wählten im Versuch lieber fünfzigtausend, wenn die anderen fünfundzwanzig verdienen, als hunderttausend unter Reicheren.',
        'ماذا تُظهر هذه الاستطلاعات الكبيرة؟ زيادة الدخل تنفع ما دامت تطرد الهموم. وبعدها تهمّ المقارنة قبل كل شيء. في تجربة فضّل كثيرون خمسين ألفاً إذا كان الآخرون يكسبون خمسة وعشرين على مئة ألف بين من هم أغنى.',
      ),
      DialogueLine(
        'Ökonomin',
        'Bedenklich finde ich, wenn Regierungen Glück zum Ziel erklären. Wer unglücklich ist, gilt dann schnell als Versager. Unzufriedenheit hat aber das Wahlrecht erkämpft, nicht das Lächeln.',
        'أرى مقلقاً أن تعلن الحكومات السعادة هدفاً. فعندها يُعدّ التعيس بسرعة فاشلاً. لكن عدم الرضا هو الذي انتزع حقّ الانتخاب لا الابتسام.',
      ),
      DialogueLine(
        'Ökonomin',
        'Mein Vorschlag lautet daher, bescheidener zu fragen, nämlich nach vermeidbarem Unglück: Einsamkeit, Lärm, Pendelzeiten. Dagegen kann Politik etwas tun. Für den Rest, meine Damen und Herren, sind Sie und die gefundenen Münzen zuständig.',
        'لذلك أقترح أن نسأل بتواضع أكبر، أي عن التعاسة التي يمكن تجنّبها: الوحدة والضجيج وأوقات التنقّل. فالسياسة تستطيع أن تفعل شيئاً ضدّها. أما الباقي، سيداتي سادتي، فأنتم والقطع المعثور عليها المسؤولون عنه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was soll die Übung am Anfang verdeutlichen?',
        options: [
          'Die Antwort hängt von Umständen ab.',
          'Studierende sind unzufrieden.',
          'Liebe macht glücklich.',
        ],
        answer: 0,
        explanation:
            '[[stünde dort eine andere Zahl]]: ترتيب الأسئلة يغيّر الجواب.',
      ),
      ListeningQuestion(
        'Unter welcher Bedingung sind Umfragen brauchbar?',
        options: [
          'Wenn sie bei Sonne stattfinden.',
          'Wenn sehr viele teilnehmen.',
          'Wenn sie anonym sind.',
        ],
        answer: 1,
        explanation: '[[Erst bei Zehntausenden Befragten gleicht sich das aus]]: فتضيع تأثيرات الصدفة.',
      ),
      ListeningQuestion(
        'Was zeigt der Versuch mit den Gehältern?',
        options: [
          'Geld macht immer glücklich.',
          'Niemand möchte viel verdienen.',
          'Vielen ist die Stellung gegenüber anderen wichtiger.',
        ],
        answer: 2,
        explanation: '[[Danach zählt vor allem der Vergleich]]: فضّلوا أقلّ بشرط أن يكسب الآخرون أقلّ منهم.',
      ),
      ListeningQuestion(
        'Warum misstraut sie dem Ziel „Glück“ in der Politik?',
        options: [
          'Es ist zu teuer.',
          'Unzufriedene würden abgewertet.',
          'Es ist nicht messbar.',
        ],
        answer: 1,
        explanation: '[[gilt dann schnell als Versager]]: عدم الرضا هو الذي حقّق حقّ الانتخاب.',
      ),
      ListeningQuestion(
        'Worum sollte sich Politik kümmern?',
        options: [
          'Um konkrete Belastungen.',
          'Um gute Laune.',
          'Um höhere Gehälter für alle.',
        ],
        answer: 0,
        explanation: '[[nach vermeidbarem Unglück]]: مثل الوحدة والضجيج.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-81',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Romane über das Meer',
    title: 'بودكاست: ثلاث روايات عن البحر',
    lines: [
      DialogueLine(
        'Buchhändlerin',
        'Moin und willkommen bei „Steife Brise, gute Bücher“. Draußen regnet es waagerecht, also bleiben wir drin und lesen vom Wasser. Drei Neuerscheinungen liegen vor mir.',
        'مرحباً بكم في «ريح قوية وكتب جيّدة». المطر في الخارج يهطل أفقياً، فلنبقَ في الداخل ونقرأ عن الماء. أمامي ثلاثة إصدارات جديدة.',
      ),
      DialogueLine(
        'Buchhändlerin',
        '„Salz im Kaffee“ erzählt von einer Köchin auf einem Containerschiff. Neun Monate lang sieht sie kein Land, und die Autorin bringt es fertig, dass man sich keine Sekunde langweilt. Sie ist selbst jahrelang zur See gefahren, und das merkt man jedem Handgriff an.',
        'تحكي «ملح في القهوة» عن طبّاخة على سفينة حاويات. لا ترى اليابسة تسعة أشهر، وتنجح الكاتبة في ألّا نملّ ثانية واحدة. وقد عملت هي نفسها في البحر سنوات، ويظهر ذلك في كل حركة.',
      ),
      DialogueLine(
        'Buchhändlerin',
        '„Die Leuchtturmwärter“ besteht nur aus Briefen zweier Brüder, die auf benachbarten Inseln leben und seit dem Tod der Mutter nicht mehr miteinander reden. Sie schreiben sich, schicken aber nichts ab. Der Leser weiß alles, die beiden wissen nichts. Das hat mich fast wahnsinnig gemacht, im besten Sinne.',
        'وتتكوّن «حارسا المنارة» من رسائل أخوين فقط يعيشان في جزيرتين متجاورتين ولم يعودا يتكلّمان منذ وفاة الأم. يكتب كل منهما للآخر لكن لا يرسل شيئاً. القارئ يعرف كل شيء وهما لا يعرفان شيئاً. كاد ذلك يجنّنني، بأفضل معنى.',
      ),
      DialogueLine(
        'Buchhändlerin',
        'Von „Tiefenrausch“ hatte ich mir viel versprochen: eine Taucherin, ein Wrack, ein Verbrechen. Leider errät man den Täter auf Seite vierzig. Wer im Strandkorb etwas Leichtes sucht, ist damit trotzdem gut bedient, zumal es als Taschenbuch wenig kostet.',
        'كنت أنتظر الكثير من «نشوة الأعماق»: غوّاصة وحطام سفينة وجريمة. للأسف نحزر الجاني في الصفحة الأربعين. ومع ذلك فهي مناسبة لمن يبحث عن شيء خفيف على الشاطئ، خاصّة أن نسخة الجيب رخيصة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Die Form dieses Buches ist ungewöhnlich.',
        options: ['Salz im Kaffee', 'Die Leuchtturmwärter', 'Tiefenrausch'],
        answer: 1,
        explanation:
            '[[besteht nur aus Briefen zweier Brüder]]: رسائل لا تُرسل أبداً.',
      ),
      ListeningQuestion(
        'Die Lösung ist zu früh erkennbar.',
        options: ['Salz im Kaffee', 'Die Leuchtturmwärter', 'Tiefenrausch'],
        answer: 2,
        explanation: '[[errät man den Täter auf Seite vierzig]]: كانت المقدّمة تنتظر أكثر.',
      ),
      ListeningQuestion(
        'Die Autorin kennt das Milieu aus dem Beruf.',
        options: ['Salz im Kaffee', 'Die Leuchtturmwärter', 'Tiefenrausch'],
        answer: 0,
        explanation:
            '[[selbst jahrelang zur See gefahren]]: يظهر ذلك في كل حركة.',
      ),
      ListeningQuestion(
        'Dieses Buch eignet sich als anspruchslose Urlaubslektüre.',
        options: ['Salz im Kaffee', 'Die Leuchtturmwärter', 'Tiefenrausch'],
        answer: 2,
        explanation:
            '[[Wer im Strandkorb etwas Leichtes sucht]]: وهو رخيص أيضاً.',
      ),
      ListeningQuestion(
        'Der Leser ist den Figuren hier voraus.',
        options: ['Salz im Kaffee', 'Die Leuchtturmwärter', 'Tiefenrausch'],
        answer: 1,
        explanation: '[[Der Leser weiß alles, die beiden wissen nichts]]: لأن الأخوين لا يرسلان الرسائل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-82',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Synchronsprecherin',
    title: 'مقابلة مع ممثّلة دبلجة',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Castell, jeder kennt Ihre Stimme, niemand Ihr Gesicht. Kränkt Sie das?',
        'سيدة كاستل، الجميع يعرف صوتك ولا أحد يعرف وجهك. هل يجرحك ذلك؟',
      ),
      DialogueLine(
        'Frau Castell',
        'Im Gegenteil, ich kaufe in Ruhe ein. Nur wenn ich an der Kasse „Danke“ sage, drehen sich manchmal Leute um und überlegen, woher sie mich kennen. Meist halten sie mich für eine alte Lehrerin.',
        'بالعكس، أتسوّق بهدوء. لكن عندما أقول «شكراً» عند الصندوق يلتفت الناس أحياناً ويفكّرون من أين يعرفونني. غالباً يظنّونني معلّمة قديمة.',
      ),
      DialogueLine(
        'Moderator',
        'Worin besteht die eigentliche Schwierigkeit?',
        'أين تكمن الصعوبة الحقيقية؟',
      ),
      DialogueLine(
        'Frau Castell',
        'Man hat keine Zeit. Zweihundert Sätze am Tag, ohne den ganzen Film gesehen zu haben, aus Angst vor Raubkopien ist das Bild teilweise schwarz. Ich weine also mitunter, ohne zu wissen, um wen.',
        'لا وقت لدينا. مئتا جملة في اليوم دون أن أكون شاهدت الفيلم كلّه، وخوفاً من القرصنة تكون الصورة سوداء جزئياً. فأبكي أحياناً دون أن أعرف على من.',
      ),
      DialogueLine(
        'Moderator',
        'Kritiker sagen, man solle Filme lieber im Original zeigen.',
        'يقول نقّاد إن من الأفضل عرض الأفلام بلغتها الأصلية.',
      ),
      DialogueLine(
        'Frau Castell',
        'Ich schaue selbst gern Originale. Aber wer den ganzen Tag gearbeitet hat und schlecht sieht, der will keine Untertitel lesen. Meine Großmutter hätte ohne uns nie einen japanischen Film verstanden, und sie hat sie geliebt.',
        'أنا نفسي أحبّ مشاهدة النسخ الأصلية. لكن من عمل طول اليوم ونظره ضعيف لا يريد قراءة الترجمة على الشاشة. جدّتي ما كانت لتفهم فيلماً يابانياً لولانا، وقد أحبّتها.',
      ),
      DialogueLine(
        'Moderator',
        'Fürchten Sie künstliche Stimmen?',
        'هل تخافين من الأصوات الاصطناعية؟',
      ),
      DialogueLine(
        'Frau Castell',
        'Man hat meine schon nachgebaut, ohne mich zu fragen, für eine Matratzenwerbung. Technisch erstaunlich. Mein Sohn hat es trotzdem sofort gemerkt: Die Kopie atmete nicht. Wir klagen gerade dagegen.',
        'لقد قلّدوا صوتي بالفعل دون أن يسألوني، لإعلان عن فراش. مدهش تقنياً. ومع ذلك لاحظ ابني فوراً أن النسخة لا تتنفّس. ونحن نقاضيهم الآن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Frau Castell leidet darunter, unbekannt zu sein.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Im Gegenteil, ich kaufe in Ruhe ein]]: تجد في ذلك راحة.',
      ),
      ListeningQuestion(
        'Sie kennt die Handlung der Filme oft nur unvollständig.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[ohne den ganzen Film gesehen zu haben]]: الصورة تكون سوداء جزئياً.',
      ),
      ListeningQuestion(
        'Sie verdient besser als die meisten Schauspieler.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تقول شيئاً عن أجرها.',
      ),
      ListeningQuestion(
        'Sie sieht sich ausschließlich synchronisierte Filme an.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Ich schaue selbst gern Originale]]: لكنها تفهم من لا يريد قراءة الترجمة.',
      ),
      ListeningQuestion(
        'Ihre Stimme wurde ohne Erlaubnis benutzt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[ohne mich zu fragen, für eine Matratzenwerbung]]: وهي تقاضيهم الآن.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-83',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Sollen Kinder mitentscheiden?',
    title: 'نقاش: هل يشارك الأطفال في قرارات المدينة؟',
    lines: [
      DialogueLine(
        'Frau Krämer',
        'Judith Krämer, Bürgermeisterin einer Kleinstadt. Bei uns verwaltet ein Kinderrat einen eigenen Haushalt von zwanzigtausend Euro. Im ersten Jahr rechneten alle mit einer Riesenrutsche. Beschlossen wurde ein Zebrastreifen.',
        'يوديت كريمر، رئيسة بلدية مدينة صغيرة. عندنا يدير مجلس أطفال ميزانية خاصّة من عشرين ألف يورو. توقّع الجميع في السنة الأولى زحلوقة ضخمة. فكان القرار ممرّ مشاة.',
      ),
      DialogueLine(
        'Herr Obermann',
        'Volker Obermann, Entwicklungspsychologe. Der Zebrastreifen freut mich. Mir wird nur unwohl, sobald Erwachsene Kinder vorschieben, um eigene Wünsche durchzusetzen. Das geschieht öfter, als man denkt.',
        'فولكر أوبرمان، عالم نفس النموّ. ممرّ المشاة يفرحني. لكني أشعر بعدم الارتياح حين يختبئ الكبار وراء الأطفال لتحقيق رغباتهم. ويحدث ذلك أكثر ممّا نظنّ.',
      ),
      DialogueLine(
        'Frau Krämer',
        'Den Verdacht hatten wir anfangs auch. Darum müssen die Eltern bei den Sitzungen draußen warten, ich übrigens genauso. Ein Protokoll schreiben die Kinder selbst, mit Zeichnungen.',
        'كان لدينا الشكّ نفسه في البداية. لذلك على الأهل أن ينتظروا في الخارج أثناء الجلسات، وأنا كذلك. والأطفال يكتبون المحضر بأنفسهم مع رسوم.',
      ),
      DialogueLine(
        'Herr Obermann',
        'Vorbildlich! Wie gehen Sie damit um, wenn etwas Unmögliches beschlossen wird?',
        'مثالي! وكيف تتصرّفون إذا تقرّر شيء مستحيل؟',
      ),
      DialogueLine(
        'Frau Krämer',
        'Einmal wollten sie die Hauptstraße blau streichen. Ich bin hingegangen und habe erklärt, weshalb das Land das verbietet. Sie waren enttäuscht, aber sie haben nachgefragt, wer das Gesetz ändern kann. Seither schreiben sie dem Verkehrsminister.',
        'أرادوا مرّة أن يطلوا الشارع الرئيسي بالأزرق. ذهبت وشرحت لماذا تمنع الولاية ذلك. خاب أملهم، لكنهم سألوا من يستطيع تغيير القانون. ومنذ ذلك الحين يكتبون إلى وزير النقل.',
      ),
      DialogueLine(
        'Herr Obermann',
        'Dann haben sie von Politik mehr begriffen als mancher Wähler. Entscheidend ist, dass ein Nein begründet wird. Kinder ertragen Ablehnung erstaunlich gut, Gleichgültigkeit nicht.',
        'إذن فهموا من السياسة أكثر من بعض الناخبين. المهمّ أن يُعلَّل الرفض. الأطفال يتحمّلون الرفض بشكل مدهش، لا اللامبالاة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was war an der ersten Entscheidung überraschend?',
        options: [
          'Sie war sehr teuer.',
          'Sie war vernünftiger als erwartet.',
          'Sie kam zu spät.',
        ],
        answer: 1,
        explanation: '[[Beschlossen wurde ein Zebrastreifen]]: توقّع الجميع زحلوقة ضخمة.',
      ),
      ListeningQuestion(
        'Welche Gefahr nennt Herr Obermann?',
        options: [
          'Erwachsene könnten die Kinder benutzen.',
          'Kinder könnten sich langweilen.',
          'Das Geld könnte fehlen.',
        ],
        answer: 0,
        explanation: '[[Erwachsene Kinder vorschieben, um eigene Wünsche durchzusetzen]]: يقول إن ذلك يحدث كثيراً.',
      ),
      ListeningQuestion(
        'Wie verhindert die Stadt Einflussnahme?',
        options: [
          'Ein Lehrer leitet die Sitzung.',
          'Alles wird gefilmt.',
          'Die Kinder beraten unter sich.',
        ],
        answer: 2,
        explanation: '[[müssen die Eltern bei den Sitzungen draußen warten]]: ورئيسة البلدية كذلك.',
      ),
      ListeningQuestion(
        'Was taten die Kinder nach dem Verbot der blauen Straße?',
        options: [
          'Sie lösten den Rat auf.',
          'Sie wandten sich an die zuständige Stelle.',
          'Sie strichen die Straße heimlich.',
        ],
        answer: 1,
        explanation: '[[Seither schreiben sie dem Verkehrsminister]]: سألوا من يستطيع تغيير القانون.',
      ),
      ListeningQuestion(
        'Was ist für Herrn Obermann das Wichtigste?',
        options: [
          'Dass Kinder nie enttäuscht werden.',
          'Dass es genug Geld gibt.',
          'Dass Ablehnungen erklärt werden.',
        ],
        answer: 2,
        explanation:
            '[[dass ein Nein begründet wird]]: اللامبالاة أصعب من الرفض.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-84',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum wir träumen',
    title: 'محاضرة: لماذا نحلم؟',
    lines: [
      DialogueLine(
        'Neurowissenschaftlerin',
        'Meine Damen und Herren, Sie alle waren vergangene Nacht für etwa zwei Stunden vollkommen verrückt. Sie haben Dinge gesehen, die es nicht gibt, und ihnen geglaubt. Heute Morgen haben Sie es vergessen, zum Glück.',
        'سيداتي سادتي، كنتم جميعاً في الليلة الماضية مجانين تماماً لساعتين تقريباً. رأيتم أشياء لا وجود لها وصدّقتموها. ونسيتموها هذا الصباح، لحسن الحظّ.',
      ),
      DialogueLine(
        'Neurowissenschaftlerin',
        'Freud hielt Träume für verschlüsselte Wünsche. Später erklärte man sie zum bloßen Rauschen, zum Abfall des schlafenden Gehirns. Beide Ansichten gelten inzwischen als zu einfach, obwohl jede einen Kern Wahrheit enthält.',
        'كان فرويد يعدّ الأحلام رغبات مشفّرة. ثم أُعلن أنها مجرّد تشويش، نفايات دماغ نائم. وكلا الرأيين يُعدّ اليوم مبسّطاً جداً، مع أن في كل منهما شيئاً من الحقيقة.',
      ),
      DialogueLine(
        'Neurowissenschaftlerin',
        'Ratten, die tagsüber ein Labyrinth erkundet haben, laufen es nachts im Kopf noch einmal ab. Man kann ihren Nervenzellen dabei zusehen. Offenbar spielt das Gehirn Erlebtes nach und sortiert, was bleiben darf.',
        'الجرذان التي استكشفت متاهة نهاراً تمرّ بها مرّة أخرى في رأسها ليلاً. ويمكن مشاهدة خلاياها العصبية وهي تفعل ذلك. الظاهر أن الدماغ يعيد ما عاشه ويفرز ما يحقّ له أن يبقى.',
      ),
      DialogueLine(
        'Neurowissenschaftlerin',
        'Weshalb aber sind Träume dann so absurd? Eine neuere Hypothese lautet: gerade deshalb nützen sie. Wer immer nur dieselben Tage übt, wird starr. Der Unsinn der Nacht hält uns beweglich für Lagen, die nie zuvor eingetreten sind.',
        'لكن لماذا الأحلام غريبة إلى هذا الحدّ؟ تقول فرضية أحدث إنها نافعة لهذا السبب بالذات. من يتدرّب دائماً على الأيام نفسها يتصلّب. وعبث الليل يبقينا مرنين لمواقف لم تحدث من قبل.',
      ),
      DialogueLine(
        'Neurowissenschaftlerin',
        'Bewiesen ist das nicht, und ich warne vor Büchern, die Ihnen die Bedeutung von Treppen oder Zähnen verraten. Falls Sie jedoch vor einer schweren Entscheidung stehen, hat der alte Rat, eine Nacht darüber zu schlafen, die Wissenschaft auf seiner Seite.',
        'لم يثبت ذلك، وأحذّركم من كتب تكشف لكم معنى السلالم أو الأسنان. لكن إذا كنتم أمام قرار صعب فإن النصيحة القديمة بأن ننام ليلة قبل القرار يؤيّدها العلم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt sie über die beiden älteren Erklärungen?',
        options: [
          'Sie sind völlig falsch.',
          'Sie greifen zu kurz.',
          'Sie wurden bestätigt.',
        ],
        answer: 1,
        explanation:
            '[[gelten inzwischen als zu einfach]]: في كل منهما شيء من الحقيقة.',
      ),
      ListeningQuestion(
        'Was beweisen die Versuche mit Ratten?',
        options: [
          'Tiere haben Angst im Schlaf.',
          'Ratten schlafen länger.',
          'Erfahrungen werden im Schlaf wiederholt.',
        ],
        answer: 2,
        explanation:
            '[[laufen es nachts im Kopf noch einmal ab]]: المتاهة نفسها.',
      ),
      ListeningQuestion(
        'Wozu könnten sinnlose Träume gut sein?',
        options: [
          'Sie bereiten auf Neues vor.',
          'Sie verhindern Müdigkeit.',
          'Sie zeigen Krankheiten an.',
        ],
        answer: 0,
        explanation: '[[beweglich für Lagen, die nie zuvor eingetreten sind]]: التكرار وحده يجعلنا متصلّبين.',
      ),
      ListeningQuestion(
        'Wovon hält sie nichts?',
        options: [
          'Vom Mittagsschlaf.',
          'Von Tierversuchen.',
          'Von Büchern zur Traumdeutung.',
        ],
        answer: 2,
        explanation: '[[ich warne vor Büchern]]: كتب تفسّر السلالم أو الأسنان.',
      ),
      ListeningQuestion(
        'Welchen Rat stützt die Forschung?',
        options: [
          'Träume aufzuschreiben.',
          'Wichtige Entscheidungen auf den nächsten Tag zu verschieben.',
          'Früh schlafen zu gehen.',
        ],
        answer: 1,
        explanation: '[[eine Nacht darüber zu schlafen]]: العلم يؤيّد هذه النصيحة القديمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-85',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Betrüger und ihre Tricks',
    title: 'بودكاست: ثلاثة محتالين وحيلهم',
    lines: [
      DialogueLine(
        'Kriminaljournalist',
        'Sie hören „Hinters Licht geführt“. Betrogen werden nur die Dummen? Von wegen. Ich habe drei historische Gaunereien ausgesucht, bei denen gerade die Klugen hereinfielen. Namen und Orte sind verändert.',
        'تستمعون إلى «خُدعوا». هل يُخدع الأغبياء فقط؟ أبداً. اخترت ثلاث عمليات احتيال تاريخية وقع فيها الأذكياء بالذات. والأسماء والأماكن مغيّرة.',
      ),
      DialogueLine(
        'Kriminaljournalist',
        'Konrad Lamm verkaufte in den Zwanzigern einen Bahnhof, der ihm nicht gehörte, an einen Schrotthändler. Er trat als Ministerialbeamter auf und verlangte zusätzlich ein Bestechungsgeld. Genau das überzeugte den Käufer: Ein Beamter, der die Hand aufhält, wirkte echt. Aus Scham erstattete der Mann keine Anzeige.',
        'باع كونراد لام في العشرينيات محطّة قطار ليست ملكه لتاجر خردة. ظهر كموظّف في الوزارة وطلب فوق ذلك رشوة. وهذا بالذات أقنع المشتري: موظّف يمدّ يده بدا حقيقياً. ومن الخجل لم يقدّم الرجل بلاغاً.',
      ),
      DialogueLine(
        'Kriminaljournalist',
        'Elvira von Thal versprach Damen der Gesellschaft zwanzig Prozent Zinsen im Monat. Bezahlt wurden die ersten aus dem Geld der nächsten. Achthundert Frauen vertrauten ihr, weil sie selbst eine Frau war und jede andere eine Freundin. Als alles zusammenbrach, brachten ihr manche noch Kuchen ins Gefängnis.',
        'وعدت إلفيرا فون تال سيدات المجتمع بفائدة عشرين في المئة شهرياً. دُفع للأوائل من مال التاليات. وثقت بها ثمانمئة امرأة لأنها هي أيضاً امرأة ولأن كل واحدة أخرى كانت صديقة. وعندما انهار كل شيء ظلّ بعضهنّ يحملن إليها الكعك إلى السجن.',
      ),
      DialogueLine(
        'Kriminaljournalist',
        'Doktor Anselm Rühl schließlich operierte vier Jahre lang an einer Klinik, ohne je Medizin studiert zu haben. Patienten schwärmten von ihm, denn er hörte zu. Aufgeflogen ist er durch eine Kleinigkeit: Seine Handschrift war lesbar.',
        'وأخيراً الدكتور أنزلم رول الذي أجرى العمليات أربع سنوات في مستشفى دون أن يكون قد درس الطبّ. كان المرضى يمدحونه لأنه يستمع. وقد انكشف أمره بتفصيل صغير: كان خطّه مقروءاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Eine unmoralische Forderung machte ihn glaubwürdig.',
        options: ['Lamm', 'von Thal', 'Rühl'],
        answer: 0,
        explanation: '[[verlangte zusätzlich ein Bestechungsgeld]]: فبدا موظّفاً حقيقياً.',
      ),
      ListeningQuestion(
        'Diese Person fiel durch etwas Untypisches auf.',
        options: ['Lamm', 'von Thal', 'Rühl'],
        answer: 2,
        explanation: '[[Seine Handschrift war lesbar]]: وهذا نادر عند الأطباء كما يُقال مزاحاً.',
      ),
      ListeningQuestion(
        'Manche Opfer blieben dieser Person treu.',
        options: ['Lamm', 'von Thal', 'Rühl'],
        answer: 1,
        explanation: '[[brachten ihr manche noch Kuchen ins Gefängnis]]: رغم خسارة أموالهنّ.',
      ),
      ListeningQuestion(
        'Das Opfer schwieg über den Betrug.',
        options: ['Lamm', 'von Thal', 'Rühl'],
        answer: 0,
        explanation: '[[Aus Scham erstattete der Mann keine Anzeige]]: [[Anzeige]] هي البلاغ لدى الشرطة.',
      ),
      ListeningQuestion(
        'Das Geschäft brauchte ständig neue Teilnehmer.',
        options: ['Lamm', 'von Thal', 'Rühl'],
        answer: 1,
        explanation: '[[Bezahlt wurden die ersten aus dem Geld der nächsten]]: وعندما توقّف المال انهار كل شيء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-86',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Spieleerfinder',
    title: 'مقابلة مع مصمّم ألعاب لوحية',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Quandt, Sie erfinden Brettspiele. Sitzt man da den ganzen Tag und würfelt?',
        'سيد كفانت، تخترع ألعاباً لوحية. هل يجلس المرء هناك طول اليوم ويرمي النرد؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Ich streiche den ganzen Tag. Ein neues Spiel hat bei mir anfangs sechzig Regeln, am Ende zwölf. Jede gestrichene Regel tut weh, aber niemand hat je ein Spiel geliebt, weil die Anleitung so lang war.',
        'بل أشطب طول اليوم. تكون للعبة الجديدة عندي في البداية ستّون قاعدة، وفي النهاية اثنتا عشرة. كل قاعدة تُشطب تؤلم، لكن لم يحبّ أحد لعبة لأن تعليماتها طويلة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie merken Sie, dass eins funktioniert?',
        'كيف تلاحظ أن إحداها ناجحة؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Ich beobachte Testgruppen und achte nicht auf das, was sie sagen. Höfliche Menschen loben alles. Ich achte darauf, ob jemand aufs Handy schaut, während er nicht an der Reihe ist. Und ob sie nach dem Ende von selbst neu aufbauen.',
        'أراقب مجموعات التجربة ولا أهتمّ بما يقولون. الناس المؤدّبون يمدحون كل شيء. أهتمّ بمن ينظر إلى هاتفه وهو ينتظر دوره. وهل يعيدون ترتيب اللعبة بأنفسهم بعد النهاية.',
      ),
      DialogueLine(
        'Moderatorin',
        'Muss es immer Verlierer geben?',
        'هل يجب أن يكون هناك خاسر دائماً؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Nein. In meinem erfolgreichsten Spiel gewinnen alle oder keiner. Es entstand nach einem Weihnachtsabend, an dem mein Bruder das Brett aus dem Fenster geworfen hat. Er bekommt bis heute zwei Prozent.',
        'لا. في أنجح ألعابي يفوز الجميع أو لا أحد. نشأت بعد ليلة عيد الميلاد رمى فيها أخي اللوحة من النافذة. وهو يأخذ حتى اليوم اثنين في المئة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Kann man davon leben?',
        'هل يمكن العيش من ذلك؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Von einem Spiel nicht. Dreiundzwanzig habe ich veröffentlicht, vier davon ernähren die übrigen. Vormittags unterrichte ich weiterhin Mathematik, auch weil Siebtklässler die ehrlichsten Tester der Welt sind.',
        'من لعبة واحدة لا. نشرت ثلاثاً وعشرين، أربع منها تعيل البقية. وما زلت أدرّس الرياضيات صباحاً، وأيضاً لأن تلاميذ الصفّ السابع أصدق المختبرين في العالم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Während der Arbeit werden seine Spiele einfacher.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[anfangs sechzig Regeln, am Ende zwölf]]: يشطب طول اليوم.',
      ),
      ListeningQuestion(
        'Er verlässt sich auf die Meinung der Testspieler.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[achte nicht auf das, was sie sagen]]: بل يراقب تصرّفاتهم.',
      ),
      ListeningQuestion(
        'Ein Familienstreit brachte ihn auf eine Spielidee.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[mein Bruder das Brett aus dem Fenster geworfen hat]]: فصارت لعبة يفوز فيها الجميع أو لا أحد.',
      ),
      ListeningQuestion(
        'Er arbeitet an einer digitalen Fassung seiner Spiele.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر أيّ نسخة رقمية.',
      ),
      ListeningQuestion(
        'Er hat den Schuldienst aufgegeben.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Vormittags unterrichte ich weiterhin Mathematik]]: تلاميذه يختبرون ألعابه بصدق.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-87',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Flugscham und Fernweh',
    title: 'نقاش: السفر بالطائرة والضمير',
    lines: [
      DialogueLine(
        'Frau Lorenzen',
        'Merle Lorenzen, Klimaforscherin. Ich bin seit elf Jahren nicht geflogen, auch nicht zu Kongressen. Kollegen halten mich für stur. Aber wie soll man mir glauben, wenn ich morgens warne und mittags einchecke?',
        'ميرله لورنتسن، باحثة في المناخ. لم أركب طائرة منذ إحدى عشرة سنة، ولا حتى إلى المؤتمرات. يراني الزملاء عنيدة. لكن كيف يصدّقني الناس إذا حذّرت صباحاً وسافرت بالطائرة ظهراً؟',
      ),
      DialogueLine(
        'Herr Tahiri',
        'Yassin Tahiri, Dolmetscher. Meine Eltern leben in Agadir, mein Vater ist krank. Drei Flüge im Jahr, und jedes Mal liest mir im Freundeskreis jemand die Emissionen vor. Manche von ihnen fahren ein Auto wie ein Panzer.',
        'ياسين طاهري، مترجم فوري. يعيش والداي في أكادير وأبي مريض. ثلاث رحلات في السنة، وفي كل مرّة يقرأ عليّ أحد الأصدقاء كمّية الانبعاثات. وبعضهم يقود سيارة كالدبّابة.',
      ),
      DialogueLine(
        'Frau Lorenzen',
        'Um Himmels willen, Sie meine ich nicht! Die Hälfte aller Flugemissionen verursacht ein Prozent der Menschheit. Wer einen kranken Vater besucht, gehört nicht zu denen, die übers Wochenende zum Einkaufen jetten.',
        'معاذ الله، لا أقصدك أنت! نصف انبعاثات الطيران كلها يسبّبه واحد في المئة من البشر. من يزور أباً مريضاً ليس ممّن يطيرون للتسوّق في نهاية الأسبوع.',
      ),
      DialogueLine(
        'Herr Tahiri',
        'Das höre ich zum ersten Mal. Dann sollte man doch dort ansetzen. Der erste Flug im Jahr bliebe günstig, der fünfte würde teuer, der zehnte sehr teuer.',
        'هذه أول مرّة أسمع فيها ذلك. إذن ينبغي أن نبدأ من هناك. تبقى الرحلة الأولى في السنة رخيصة، والخامسة تصير غالية، والعاشرة غالية جداً.',
      ),
      DialogueLine(
        'Frau Lorenzen',
        'Eine Vielfliegerabgabe, genau das fordern wir. Umfragen zufolge ist sie sogar beliebt. Trotzdem streitet das Land lieber über Strohhalme.',
        'ضريبة على كثيري الطيران، هذا بالضبط ما نطالب به. وهي محبوبة حتى حسب الاستطلاعات. ومع هذا يفضّل البلد أن يتجادل حول قشّات الشرب.',
      ),
      DialogueLine(
        'Herr Tahiri',
        'Weil man über Strohhalme beim Abendessen reden kann, ohne reich zu sein. Nehmen Sie mich in Ihre Kampagne auf, dann glaubt man Ihnen auch in Agadir.',
        'لأن الناس يستطيعون التحدّث عن القشّات على العشاء دون أن يكونوا أغنياء. ضمّيني إلى حملتك، وعندها يصدّقونك في أكادير أيضاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Weshalb verzichtet Frau Lorenzen aufs Fliegen?',
        options: [
          'Sie hat Angst davor.',
          'Kongresse langweilen sie.',
          'Sie will glaubwürdig bleiben.',
        ],
        answer: 2,
        explanation:
            '[[wie soll man mir glauben]]: إذا حذّرت صباحاً وسافرت ظهراً.',
      ),
      ListeningQuestion(
        'Was ärgert Herrn Tahiri an seinen Freunden?',
        options: [
          'Ihre Doppelmoral.',
          'Ihr Desinteresse.',
          'Ihre vielen Reisen.',
        ],
        answer: 0,
        explanation: '[[Manche von ihnen fahren ein Auto wie ein Panzer]]: ومع ذلك يلومونه على رحلاته.',
      ),
      ListeningQuestion(
        'Wen hält Frau Lorenzen für das eigentliche Problem?',
        options: [
          'Familien im Urlaub.',
          'Eine kleine Gruppe von Vielfliegern.',
          'Die Fluggesellschaften.',
        ],
        answer: 1,
        explanation:
            '[[verursacht ein Prozent der Menschheit]]: نصف انبعاثات الطيران.',
      ),
      ListeningQuestion(
        'Wie sähe Herrn Tahiris Lösung aus?',
        options: [
          'Alle Flüge kosten gleich viel.',
          'Fliegen wird verboten.',
          'Der Preis steigt mit der Zahl der Flüge.',
        ],
        answer: 2,
        explanation: '[[der fünfte würde teuer, der zehnte sehr teuer]]: والأولى تبقى رخيصة.',
      ),
      ListeningQuestion(
        'Warum spricht man laut Herrn Tahiri lieber über Strohhalme?',
        options: [
          'Sie schaden der Umwelt mehr.',
          'Das Thema betrifft jeden.',
          'Sie sind verboten.',
        ],
        answer: 1,
        explanation: '[[beim Abendessen reden kann, ohne reich zu sein]]: فالجميع يعرفون الموضوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-88',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Macht des ersten Eindrucks',
    title: 'محاضرة: قوّة الانطباع الأول',
    lines: [
      DialogueLine(
        'Sozialpsychologe',
        'Guten Tag. Hundert Millisekunden brauchen Sie, um zu entscheiden, ob Sie mir vertrauen. Ich habe das Wort „Guten“ noch nicht beendet, da steht Ihr Urteil bereits fest. Gibt man Ihnen mehr Zeit, werden Sie nicht gerechter, nur sicherer.',
        'طاب يومكم. تحتاجون إلى مئة جزء من ألف من الثانية لتقرّروا هل تثقون بي. لم أكمل كلمة «طاب» بعد حتى يكون حكمكم قد ثبت. وإذا أُعطيتم وقتاً أكثر لا تصيرون أعدل بل أكثر يقيناً فقط.',
      ),
      DialogueLine(
        'Sozialpsychologe',
        'Nun wäre das harmlos, träfe das Urteil zu. Doch mit Ehrlichkeit hat ein ehrliches Gesicht nichts zu tun. Trotzdem erhielten Angeklagte mit rundlichen Zügen in einer Untersuchung mildere Strafen für dieselbe Tat.',
        'كان ذلك سيكون بلا ضرر لو صحّ الحكم. لكن الوجه الصادق لا علاقة له بالصدق. ومع ذلك نال متّهمون بملامح مستديرة في إحدى الدراسات عقوبات أخفّ على الفعل نفسه.',
      ),
      DialogueLine(
        'Sozialpsychologe',
        'Noch folgenreicher ist, was danach passiert. Wen wir für klug halten, dem stellen wir klügere Fragen. Er antwortet besser, und wir sehen uns bestätigt. Der erste Eindruck stimmt am Ende, weil wir ihn wahr gemacht haben.',
        'والأخطر هو ما يحدث بعد ذلك. من نظنّه ذكياً نطرح عليه أسئلة أذكى. فيجيب بشكل أفضل ونرى أننا كنّا على حقّ. يصحّ الانطباع الأول في النهاية لأننا نحن جعلناه صحيحاً.',
      ),
      DialogueLine(
        'Sozialpsychologe',
        'Was hilft? Vorsätze jedenfalls nicht. Ein Orchester stellte Bewerber hinter einen Vorhang, und plötzlich wurden deutlich mehr Frauen engagiert. Die Prüfer waren keine besseren Menschen geworden. Sie konnten bloß nichts mehr sehen.',
        'ما الذي ينفع؟ ليست النوايا الحسنة على أيّ حال. وضعت أوركسترا المتقدّمين وراء ستارة، وفجأة وُظّفت نساء أكثر بكثير. لم يصبح الممتحنون أناساً أفضل. كل ما هنالك أنهم لم يعودوا يرون شيئاً.',
      ),
      DialogueLine(
        'Sozialpsychologe',
        'Bauen Sie also Vorhänge, wo immer Sie über andere urteilen. Und falls ich Ihnen vorhin unsympathisch war, bedenken Sie bitte: Dieses Urteil hat bloß hundert Millisekunden gedauert.',
        'فضعوا إذن ستائر حيثما تحكمون على الآخرين. وإذا كنت قد بدوت لكم قبل قليل غير لطيف فتذكّروا من فضلكم أن ذلك الحكم لم يستغرق إلا مئة جزء من ألف من الثانية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was bewirkt längeres Nachdenken über ein Gesicht?',
        options: [
          'Das Urteil wird milder.',
          'Man ändert oft seine Meinung.',
          'Man vertraut dem eigenen Urteil stärker.',
        ],
        answer: 2,
        explanation: '[[werden Sie nicht gerechter, nur sicherer]]: الحكم يثبت من البداية.',
      ),
      ListeningQuestion(
        'Was zeigte die Untersuchung vor Gericht?',
        options: [
          'Das Aussehen beeinflusst die Strafe.',
          'Richter irren sich nie.',
          'Ehrliche Menschen haben runde Gesichter.',
        ],
        answer: 0,
        explanation:
            '[[mildere Strafen für dieselbe Tat]]: للمتّهمين بملامح مستديرة.',
      ),
      ListeningQuestion(
        'Warum bestätigt sich der erste Eindruck häufig?',
        options: [
          'Er ist meistens richtig.',
          'Wir verhalten uns entsprechend.',
          'Andere erzählen uns davon.',
        ],
        answer: 1,
        explanation: '[[weil wir ihn wahr gemacht haben]]: نطرح أسئلة أذكى على من نظنّه ذكياً.',
      ),
      ListeningQuestion(
        'Weshalb wirkte der Vorhang im Orchester?',
        options: [
          'Die Musiker spielten ruhiger.',
          'Die Prüfer wurden geschult.',
          'Das Äußere spielte keine Rolle mehr.',
        ],
        answer: 2,
        explanation:
            '[[Sie konnten bloß nichts mehr sehen]]: فوُظّفت نساء أكثر.',
      ),
      ListeningQuestion(
        'Was rät er den Zuhörern?',
        options: [
          'Verfahren zu ändern statt auf guten Willen zu bauen.',
          'Menschen länger anzuschauen.',
          'Immer freundlich zu lächeln.',
        ],
        answer: 0,
        explanation:
            '[[Vorsätze jedenfalls nicht]]: بل ستائر حيثما نحكم على الآخرين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-89',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Methoden gegen das Aufschieben',
    title: 'بودكاست: ثلاث طرق ضدّ التأجيل',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Diese Folge von „Morgen, morgen“ sollte im März erscheinen. Jetzt ist November. Passender geht es kaum, denn es geht ums Aufschieben, und ich habe drei Methoden an mir selbst erprobt.',
        'كان يجب أن تصدر هذه الحلقة من «غداً، غداً» في مارس. ونحن الآن في نوفمبر. لا يمكن أن يكون ذلك أنسب، فالموضوع هو التأجيل، وقد جرّبت ثلاث طرق على نفسي.',
      ),
      DialogueLine(
        'Moderatorin',
        'Die Küchenuhr: fünfundzwanzig Minuten arbeiten, fünf Minuten Pause. Klingt simpel, wirkt bei Steuererklärungen Wunder. Beim Schreiben dagegen riss mich das Klingeln jedes Mal genau aus dem Satz, auf den ich eine Stunde gewartet hatte.',
        'مؤقّت المطبخ: خمس وعشرون دقيقة عمل ثم خمس دقائق راحة. يبدو بسيطاً وينفع كالسحر مع التصريح الضريبي. أما عند الكتابة فكان الرنين يقطعني كل مرّة عن الجملة التي انتظرتها ساعة بالضبط.',
      ),
      DialogueLine(
        'Moderatorin',
        'Dann der Vertrag. Ich habe meiner Schwester zweihundert Euro gegeben. Schaffe ich das Kapitel nicht bis Sonntag, spendet sie das Geld an eine Partei, die ich verabscheue. So schnell habe ich noch nie geschrieben. Gut geschlafen habe ich allerdings auch nicht, und meine Schwester fand es etwas zu lustig.',
        'ثم العقد. أعطيت أختي مئتي يورو. إذا لم أنهِ الفصل حتى الأحد تتبرّع بالمال لحزب أمقته. لم أكتب يوماً بهذه السرعة. لكني لم أنم جيداً أيضاً، ووجدت أختي الأمر مسلّياً أكثر من اللازم.',
      ),
      DialogueLine(
        'Moderatorin',
        'Bleibt das Verzeihen. Studierende, die sich ihr letztes Aufschieben nachsahen, fingen beim nächsten Mal früher an. Schuldgefühle machen nämlich nicht fleißig, sondern müde. Es dauert, bis man darin geübt ist, aber es ist das Einzige, was ich beibehalten habe.',
        'ويبقى الصفح. الطلاب الذين سامحوا أنفسهم على تأجيلهم الأخير بدؤوا في المرّة التالية أبكر. فالشعور بالذنب لا يجعلنا مجتهدين بل متعبين. يحتاج المرء إلى وقت حتى يتقن ذلك، لكنه الشيء الوحيد الذي حافظت عليه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Diese Methode stört bei kreativer Arbeit.',
        options: ['Küchenuhr', 'Vertrag', 'Verzeihen'],
        answer: 0,
        explanation: '[[riss mich das Klingeln jedes Mal genau aus dem Satz]]: لكنها تنفع مع التصريح الضريبي.',
      ),
      ListeningQuestion(
        'Diese Methode wirkt durch die Angst vor einem Verlust.',
        options: ['Küchenuhr', 'Vertrag', 'Verzeihen'],
        answer: 1,
        explanation: '[[spendet sie das Geld an eine Partei, die ich verabscheue]]: لذلك كتبت بسرعة كبيرة.',
      ),
      ListeningQuestion(
        'Diese Methode wendet die Moderatorin weiterhin an.',
        options: ['Küchenuhr', 'Vertrag', 'Verzeihen'],
        answer: 2,
        explanation:
            '[[das Einzige, was ich beibehalten habe]]: مع أنها تحتاج إلى وقت.',
      ),
      ListeningQuestion(
        'Hier braucht man eine zweite Person.',
        options: ['Küchenuhr', 'Vertrag', 'Verzeihen'],
        answer: 1,
        explanation: '[[Ich habe meiner Schwester zweihundert Euro gegeben]]: الأخت تحتفظ بالمال.',
      ),
      ListeningQuestion(
        'Für diese Methode ist Übung nötig.',
        options: ['Küchenuhr', 'Vertrag', 'Verzeihen'],
        answer: 2,
        explanation: '[[Es dauert, bis man darin geübt ist]]: ليس سهلاً أن نسامح أنفسنا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-90',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Glockengießerin',
    title: 'مقابلة مع صانعة أجراس',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Perner, Ihre Familie gießt seit dreihundert Jahren Glocken. Wer kauft heute noch eine?',
        'سيدة بيرنر، تصبّ عائلتك الأجراس منذ ثلاثمئة سنة. من ما زال يشتري جرساً اليوم؟',
      ),
      DialogueLine(
        'Frau Perner',
        'Weniger Kirchen, dafür Städte, Schulen, voriges Jahr ein Fußballverein. Die läuten nach jedem Heimsieg. Die Nachbarn haben Glück, die Mannschaft ist schlecht.',
        'كنائس أقلّ، لكن مدن ومدارس، وفي السنة الماضية نادي كرة قدم. يقرعونه بعد كل فوز على أرضهم. والجيران محظوظون، فالفريق ضعيف.',
      ),
      DialogueLine(
        'Moderator',
        'Beschreiben Sie bitte den Moment des Gusses.',
        'صفي لنا من فضلك لحظة الصبّ.',
      ),
      DialogueLine(
        'Frau Perner',
        'Er dauert neun Minuten, die Vorbereitung neun Monate. Gegossen wird freitags um fünfzehn Uhr, und es spricht niemand außer mir. Das ist kein Aberglaube. Ich muss hören, wie die Bronze läuft, sie gluckst, sobald Luft in der Form ist.',
        'يستغرق تسع دقائق والتحضير تسعة أشهر. نصبّ أيام الجمعة في الثالثة ظهراً، ولا يتكلّم أحد غيري. ليس ذلك خرافة. عليّ أن أسمع كيف يجري البرونز، فهو يقرقر حالما يكون في القالب هواء.',
      ),
      DialogueLine(
        'Moderator',
        'Wann wissen Sie, ob der Ton stimmt?',
        'متى تعرفين هل النغمة صحيحة؟',
      ),
      DialogueLine(
        'Frau Perner',
        'Nach einer Woche, wenn wir sie ausgraben. Der erste Schlag gehört mir. Einmal war ein As statt eines A zu hören. Neun Monate umsonst. Wir haben sie zerschlagen und eingeschmolzen, der Kunde hätte es vermutlich nie gemerkt.',
        'بعد أسبوع عندما نخرجه من الأرض. الضربة الأولى لي. سُمعت مرّة نغمة أخفض بنصف درجة ممّا طُلب. تسعة أشهر بلا فائدة. حطّمناه وأذبناه، والزبون على الأرجح ما كان ليلاحظ.',
      ),
      DialogueLine(
        'Moderator',
        'Ihre Töchter führen den Betrieb weiter?',
        'هل تواصل ابنتاك العمل؟',
      ),
      DialogueLine(
        'Frau Perner',
        'Die eine studiert Informatik, die andere ist zwölf und singt falsch. Ich habe daher einen Lehrling aus Eritrea aufgenommen. Er hört besser als wir alle zusammen.',
        'إحداهما تدرس المعلوماتية، والأخرى في الثانية عشرة وتغنّي نشازاً. لذلك أخذت متدرّباً من إريتريا. وهو يسمع أفضل منّا جميعاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Die meisten Kunden sind nach wie vor Fußballvereine.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[voriges Jahr ein Fußballverein]]: واحد فقط، إلى جانب المدن والمدارس.',
      ),
      ListeningQuestion(
        'Die Stille beim Guss hat einen praktischen Grund.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[Ich muss hören, wie die Bronze läuft]]: تقول إن ذلك ليس خرافة.',
      ),
      ListeningQuestion(
        'Eine Glocke kostet mehrere Zehntausend Euro.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر أيّ ثمن.',
      ),
      ListeningQuestion(
        'Eine nicht perfekte Glocke wurde trotzdem verkauft.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Wir haben sie zerschlagen und eingeschmolzen]]: مع أن الزبون ما كان ليلاحظ.',
      ),
      ListeningQuestion(
        'Frau Perner setzt ihre Hoffnung auf jemanden außerhalb der Familie.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[einen Lehrling aus Eritrea aufgenommen]]: سمعه أفضل من الجميع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-91',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Vier Tage Schule',
    title: 'نقاش: مدرسة أربعة أيام في الأسبوع',
    lines: [
      DialogueLine(
        'Frau Yilmaz',
        'Derya Yilmaz, Schulleiterin. Aus Lehrermangel unterrichten wir seit einem Jahr nur montags bis donnerstags im Haus. Freitags lernen die Jugendlichen in Betrieben, Werkstätten oder zu Hause. Es war eine Notlösung.',
        'ديريا يلماز، مديرة مدرسة. بسبب نقص المعلّمين ندرّس في المبنى منذ سنة من الاثنين إلى الخميس فقط. ويوم الجمعة يتعلّم الشباب في الشركات أو الورشات أو البيت. كان ذلك حلّاً اضطرارياً.',
      ),
      DialogueLine(
        'Herr Brückner',
        'Uwe Brückner, Elternvertreter. Ich gestehe, ich war auf der Barrikade. Meine Tochter arbeitet freitags bei einer Geigenbauerin und blüht auf. Der Sohn des Nachbarn liegt bis mittags im Bett und verliert den Anschluss.',
        'أوفه بروكنر، ممثّل الأهل. أعترف أني كنت من أشدّ المعارضين. ابنتي تعمل يوم الجمعة عند صانعة كمنجات وتزدهر. أما ابن الجيران فيبقى في السرير حتى الظهر ويتخلّف عن زملائه.',
      ),
      DialogueLine(
        'Frau Yilmaz',
        'Das ist die wunde Stelle. Der freie Tag vergrößert Unterschiede. Kinder mit engagierten Eltern gewinnen, die übrigen verlieren. Wir haben das in den Noten schwarz auf weiß.',
        'هذه هي النقطة المؤلمة. يوم الحرّية يزيد الفروق. أبناء الأهل المهتمّين يكسبون والبقية يخسرون. نرى ذلك في الدرجات بوضوح.',
      ),
      DialogueLine(
        'Herr Brückner',
        'Wollen Sie das Modell also abschaffen?',
        'هل تريدين إذن إلغاء النموذج؟',
      ),
      DialogueLine(
        'Frau Yilmaz',
        'Nein, ich möchte es umdrehen. Ausgerechnet die Schwächeren bekommen am Freitag die besten Plätze und einen festen Paten im Betrieb. Wer es allein kann, darf allein. Das kostet uns zwei Stellen, und dafür brauche ich Ihre Stimme beim Ministerium.',
        'لا، أريد أن أقلبه. فالأضعف بالذات يحصلون يوم الجمعة على أفضل الأماكن وعلى مرافق ثابت في الشركة. ومن يستطيع وحده فليعمل وحده. يكلّفنا ذلك وظيفتين، ولهذا أحتاج إلى صوتك لدى الوزارة.',
      ),
      DialogueLine(
        'Herr Brückner',
        'Die haben Sie. Und einen Patenplatz biete ich gleich mit an, ich habe eine Tischlerei. Aufstehen müsste der Junge allerdings um sechs.',
        'لك ذلك. وأعرض أيضاً مكاناً للمرافقة، فلديّ ورشة نجارة. لكن على الفتى أن يستيقظ في السادسة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Weshalb wurde der Freitag umgestellt?',
        options: [
          'Die Eltern wünschten es.',
          'Es fehlte an Lehrkräften.',
          'Die Betriebe verlangten es.',
        ],
        answer: 1,
        explanation: '[[Aus Lehrermangel]]: كان حلّاً اضطرارياً.',
      ),
      ListeningQuestion(
        'Welche Erfahrung schildert Herr Brückner?',
        options: [
          'Der freie Tag wirkt sehr unterschiedlich.',
          'Alle Jugendlichen profitieren.',
          'Seine Tochter ist überfordert.',
        ],
        answer: 0,
        explanation: '[[liegt bis mittags im Bett und verliert den Anschluss]]: أما ابنته فتزدهر.',
      ),
      ListeningQuestion(
        'Was belegen die Noten?',
        options: [
          'Alle sind besser geworden.',
          'Freitags wird zu viel gelernt.',
          'Die Schere zwischen den Schülern geht auf.',
        ],
        answer: 2,
        explanation: '[[Der freie Tag vergrößert Unterschiede]]: يكسب أبناء الأهل المهتمّين.',
      ),
      ListeningQuestion(
        'Was plant Frau Yilmaz?',
        options: [
          'Zurück zu fünf Schultagen.',
          'Mehr Unterstützung für die, die sie brauchen.',
          'Bessere Noten für alle.',
        ],
        answer: 1,
        explanation: '[[die Schwächeren bekommen am Freitag die besten Plätze]]: مع مرافق ثابت.',
      ),
      ListeningQuestion(
        'Was sagt Herr Brückner am Ende zu?',
        options: [
          'Politische und praktische Hilfe.',
          'Eine Geldspende.',
          'Nachhilfe in Mathematik.',
        ],
        answer: 0,
        explanation: '[[einen Patenplatz biete ich gleich mit an]]: وصوته لدى الوزارة أيضاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-92',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Zucker, eine bittere Geschichte',
    title: 'محاضرة: السكّر، تاريخ مرّ',
    lines: [
      DialogueLine(
        'Wirtschaftshistoriker',
        'Guten Abend. Im Mittelalter schloss man Zucker in Schränke ein, neben Safran und Silber. Eine englische Königin besaß davon so viel, dass ihre Zähne schwarz wurden. Hofdamen färbten sich daraufhin die gesunden Zähne dunkel.',
        'مساء الخير. في العصور الوسطى كان السكّر يُقفل عليه في الخزائن إلى جانب الزعفران والفضّة. وكانت ملكة إنجليزية تملك منه ما جعل أسنانها تسودّ. فصبغت سيدات البلاط أسنانهنّ السليمة بلون داكن.',
      ),
      DialogueLine(
        'Wirtschaftshistoriker',
        'Dreihundert Jahre später streute ihn jeder Arbeiter in den Tee. Möglich machten das Plantagen in der Karibik und Millionen verschleppter Menschen aus Afrika. Der süße Luxus der einen war das kurze Leben der anderen, durchschnittlich sieben Jahre nach der Ankunft.',
        'وبعد ثلاثمئة سنة كان كل عامل يضعه في الشاي. أتاحت ذلك مزارع الكاريبي وملايين الناس الذين خُطفوا من أفريقيا. كان الترف الحلو لبعضهم هو العمر القصير للآخرين، سبع سنوات في المتوسّط بعد الوصول.',
      ),
      DialogueLine(
        'Wirtschaftshistoriker',
        'Bemerkenswerterweise entstand daran der erste Verbraucherprotest. Um 1791 verzichteten in England Hunderttausende auf Zucker, vor allem Frauen, die weder wählen noch im Parlament sprechen durften. In der Küche hatten sie jedoch das Sagen.',
        'واللافت أن أول احتجاج للمستهلكين نشأ من ذلك. حوالي 1791 امتنع مئات الآلاف في إنجلترا عن السكّر، وخاصّة نساء لم يكن يحقّ لهنّ الانتخاب ولا الكلام في البرلمان. لكن الكلمة في المطبخ كانت لهنّ.',
      ),
      DialogueLine(
        'Wirtschaftshistoriker',
        'In Preußen ging man einen anderen Weg. Ein Chemiker entdeckte Zucker in der Runkelrübe. Als Napoleon die Häfen sperrte, wurde aus der Laborspielerei eine Industrie, die bis heute die Landschaft zwischen Hannover und Magdeburg prägt.',
        'وفي بروسيا سلكوا طريقاً آخر. اكتشف كيميائي السكّر في الشمندر. وعندما أغلق نابليون الموانئ تحوّلت تسلية المختبر إلى صناعة ما زالت تطبع المنطقة بين هانوفر وماغديبورغ حتى اليوم.',
      ),
      DialogueLine(
        'Wirtschaftshistoriker',
        'Wenn wir heute über Zuckersteuern streiten, hören Sie also ein altes Lied. Immer ging es darum, wer den Preis der Süße zahlt. Früher zahlten ihn Fremde. Inzwischen zahlen wir ihn beim Zahnarzt selbst.',
        'فعندما نتجادل اليوم حول ضرائب السكّر تسمعون أغنية قديمة. كان السؤال دائماً: من يدفع ثمن الحلاوة؟ كان يدفعه قديماً الغرباء. وصرنا ندفعه نحن عند طبيب الأسنان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wofür stehen die gefärbten Zähne der Hofdamen?',
        options: [
          'Für eine Krankheit.',
          'Für schlechte Hygiene.',
          'Für den hohen Status des Zuckers.',
        ],
        answer: 2,
        explanation: '[[neben Safran und Silber]]: كان السكّر شيئاً ثميناً.',
      ),
      ListeningQuestion(
        'Wodurch wurde Zucker billig?',
        options: [
          'Durch Sklavenarbeit.',
          'Durch bessere Schiffe.',
          'Durch niedrige Steuern.',
        ],
        answer: 0,
        explanation: '[[Millionen verschleppter Menschen aus Afrika]]: عاشوا سبع سنوات في المتوسّط بعد الوصول.',
      ),
      ListeningQuestion(
        'Was war am Protest von 1791 neu?',
        options: [
          'Er fand im Parlament statt.',
          'Menschen protestierten durch ihr Kaufverhalten.',
          'Er wurde von Händlern organisiert.',
        ],
        answer: 1,
        explanation: '[[verzichteten in England Hunderttausende auf Zucker]]: وخاصّة النساء.',
      ),
      ListeningQuestion(
        'Was förderte den Rübenzucker?',
        options: [
          'Der bessere Geschmack.',
          'Das Klima.',
          'Eine Handelssperre.',
        ],
        answer: 2,
        explanation:
            '[[Als Napoleon die Häfen sperrte]]: فلم يصل السكّر من الخارج.',
      ),
      ListeningQuestion(
        'Welcher Gedanke steht am Schluss?',
        options: [
          'Zucker sollte verboten werden.',
          'Heute tragen die Konsumenten selbst die Folgen.',
          'Zahnärzte verdienen zu viel.',
        ],
        answer: 1,
        explanation: '[[Inzwischen zahlen wir ihn beim Zahnarzt selbst]]: كان يدفعه قديماً الآخرون.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-93',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Dörfer, drei Rettungen',
    title: 'بودكاست: ثلاث قرى أُنقذت',
    lines: [
      DialogueLine(
        'Reporter',
        'Tach und herzlich willkommen bei „Landgang“. Wenn der letzte Laden schließt, stirbt das Dorf, heißt es immer. Ich war in drei Orten, die den Totenschein schon in der Hand hatten und ihn zerrissen haben.',
        'طاب يومكم وأهلاً بكم في «جولة ريفية». يقال دائماً: إذا أُغلق آخر متجر ماتت القرية. زرت ثلاث قرى كانت شهادة وفاتها في يدها فمزّقتها.',
      ),
      DialogueLine(
        'Reporter',
        'In Unterwald haben hundertzwanzig Einwohner je fünfhundert Euro eingezahlt und den Laden selbst übernommen. Verkauft wird, was die Genossen wollen, darunter elf Sorten Senf. Er schreibt schwarze Zahlen, seit dort auch Pakete angenommen und Rezepte eingelöst werden.',
        'في أونترفالد دفع مئة وعشرون ساكناً خمسمئة يورو لكل واحد وتولّوا المتجر بأنفسهم. يُباع فيه ما يريده الأعضاء، ومنه أحد عشر نوعاً من الخردل. وصار رابحاً منذ أصبح يستقبل الطرود ويصرف الوصفات الطبّية.',
      ),
      DialogueLine(
        'Reporter',
        'Hohenried setzte auf Zuzug. Der Bürgermeister verschenkte leere Bauernhäuser, unter der Bedingung, dass man sie binnen drei Jahren renoviert und bleibt. Neunzig Familien bewarben sich, neun kamen. Die Grundschule, deren Schließung beschlossen war, hat wieder zwei Klassen.',
        'أما هوهنريد فراهنت على قدوم سكّان جدد. أهدى العمدة بيوتاً ريفية فارغة بشرط أن تُرمّم خلال ثلاث سنوات وأن يبقى أصحابها. تقدّمت تسعون عائلة وجاءت تسع. والمدرسة الابتدائية التي تقرّر إغلاقها عاد فيها صفّان.',
      ),
      DialogueLine(
        'Reporter',
        'Und Kleinsee? Dort erfand eine Rentnerin aus Langeweile ein Festival für Akkordeon. Im ersten Jahr kamen vierzig Leute, im zwölften achttausend. An drei Tagen im Juli verdient das Dorf, wovon es das ganze Jahr lebt. Die übrigen dreihundertzweiundsechzig, versichert sie, genieße man die Stille.',
        'وكلاينزيه؟ اخترعت هناك متقاعدة من الملل مهرجاناً للأكورديون. جاء في السنة الأولى أربعون شخصاً، وفي الثانية عشرة ثمانية آلاف. وفي ثلاثة أيام من يوليو تكسب القرية ما تعيش منه السنة كلّها. وفي الأيام الباقية، تؤكّد السيدة، يستمتعون بالهدوء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier haben Bürger gemeinsam Geld investiert.',
        options: ['Unterwald', 'Hohenried', 'Kleinsee'],
        answer: 0,
        explanation: '[[je fünfhundert Euro eingezahlt und den Laden selbst übernommen]]: مئة وعشرون ساكناً.',
      ),
      ListeningQuestion(
        'Hier war mit einem Geschenk eine Pflicht verbunden.',
        options: ['Unterwald', 'Hohenried', 'Kleinsee'],
        answer: 1,
        explanation: '[[unter der Bedingung, dass man sie binnen drei Jahren renoviert]]: وعلى العائلات أن تبقى.',
      ),
      ListeningQuestion(
        'Die Idee stammt von einer einzelnen Seniorin.',
        options: ['Unterwald', 'Hohenried', 'Kleinsee'],
        answer: 2,
        explanation: '[[erfand eine Rentnerin aus Langeweile ein Festival]]: كان جمهوره أولاً أربعين شخصاً.',
      ),
      ListeningQuestion(
        'Hier konnte eine Bildungseinrichtung erhalten werden.',
        options: ['Unterwald', 'Hohenried', 'Kleinsee'],
        answer: 1,
        explanation: '[[hat wieder zwei Klassen]]: كان إغلاقها قد تقرّر.',
      ),
      ListeningQuestion(
        'Hier entstehen die Einnahmen in sehr kurzer Zeit.',
        options: ['Unterwald', 'Hohenried', 'Kleinsee'],
        answer: 2,
        explanation:
            '[[wovon es das ganze Jahr lebt]]: في ثلاثة أيام من يوليو.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-94',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Gebärdensprachdolmetscher',
    title: 'مقابلة مع مترجم لغة الإشارة',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Falkner, Sie dolmetschen Konzerte für gehörlose Menschen. Viele fragen sich, wozu.',
        'سيد فالكنر، تترجم الحفلات الموسيقية للصمّ. ويتساءل كثيرون: لماذا؟',
      ),
      DialogueLine(
        'Herr Falkner',
        'Die Frage stellen immer Hörende. Gehörlose spüren den Bass im Brustkorb, sie sehen die Menge, sie wollen wissen, worüber alle weinen. Ich übersetze nicht nur Texte, ich übersetze auch das Gitarrensolo.',
        'هذا السؤال يطرحه السامعون دائماً. الصمّ يحسّون بالباس في صدورهم ويرون الجمهور ويريدون أن يعرفوا على ماذا يبكي الجميع. أنا لا أترجم الكلمات فقط، بل أترجم عزف الغيتار أيضاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Ist Gebärdensprache weltweit gleich?',
        'هل لغة الإشارة واحدة في العالم كلّه؟',
      ),
      DialogueLine(
        'Herr Falkner',
        'Schön wärs! In Deutschland allein haben die Wochentage je nach Region andere Zeichen. Ein Kollege aus Wien versteht mich, aber er lacht. Eigene Grammatik hat sie übrigens auch, das Verb steht am Ende, was die Deutschen freuen dürfte.',
        'ليت ذلك! في ألمانيا وحدها تختلف إشارات أيام الأسبوع حسب المنطقة. زميل من فيينا يفهمني لكنه يضحك. ولها قواعدها أيضاً، فالفعل يأتي في الآخر، وهو ما قد يُفرح الألمان.',
      ),
      DialogueLine('Moderatorin', 'Wie kamen Sie dazu?', 'كيف وصلت إلى ذلك؟'),
      DialogueLine(
        'Herr Falkner',
        'Beide Eltern sind gehörlos. Mit fünf habe ich beim Zahnarzt für meine Mutter übersetzt und Dinge erfahren, die kein Kind wissen sollte. Damals bezahlte niemand Dolmetscher. Heute besteht darauf ein Anspruch, zumindest auf dem Papier.',
        'والداي كلاهما أصمّ. في الخامسة ترجمت لأمّي عند طبيب الأسنان وعرفت أشياء لا يجب أن يعرفها طفل. لم يكن أحد يدفع للمترجمين حينها. أما اليوم فهناك حقّ في ذلك، على الورق على الأقلّ.',
      ),
      DialogueLine(
        'Moderatorin',
        'Welche Veranstaltung war die schwierigste?',
        'أيّ مناسبة كانت الأصعب؟',
      ),
      DialogueLine(
        'Herr Falkner',
        'Die Hochzeit meiner Schwester. Nach zwei Sätzen des Pfarrers habe ich geheult, und mit nassen Augen sehen die Leute zwar mein Gesicht, aber ich ihre Hände nicht mehr.',
        'زفاف أختي. بعد جملتين من القسّ بكيت، وبعيون دامعة يرى الناس وجهي، لكني لا أعود أرى أيديهم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Bei Konzerten gibt Herr Falkner nur die Liedtexte wieder.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[ich übersetze auch das Gitarrensolo]]: يحسّ الصمّ بالباس في صدورهم.',
      ),
      ListeningQuestion(
        'Innerhalb Deutschlands unterscheiden sich manche Gebärden.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[haben die Wochentage je nach Region andere Zeichen]]: أيام الأسبوع مثلاً.',
      ),
      ListeningQuestion(
        'Er unterrichtet Gebärdensprache an einer Hochschule.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر أيّ عمل في التدريس.',
      ),
      ListeningQuestion(
        'Schon als Kind musste er für seine Mutter dolmetschen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Mit fünf habe ich beim Zahnarzt für meine Mutter übersetzt]]: لم يكن أحد يدفع للمترجمين.',
      ),
      ListeningQuestion(
        'Er meint, das Recht auf Dolmetscher werde heute überall umgesetzt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[zumindest auf dem Papier]]: يعني أن الواقع يختلف أحياناً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-95',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Müssen Museen kostenlos sein?',
    title: 'نقاش: هل يكون دخول المتاحف مجانياً؟',
    lines: [
      DialogueLine(
        'Frau Halberg',
        'Cornelia Halberg, Museumsdirektorin. Bei uns kostet der Eintritt vierzehn Euro. Einmal im Monat ist er frei, dann stehen die Leute bis zur Brücke. Ich sehe also täglich, was der Preis anrichtet.',
        'كورنيليا هالبرغ، مديرة متحف. يكلّف الدخول عندنا أربعة عشر يورو. وهو مجاني مرّة في الشهر، وعندها يقف الناس حتى الجسر. فأنا أرى كل يوم ما يفعله الثمن.',
      ),
      DialogueLine(
        'Herr Sommer',
        'Matthias Sommer, Kulturökonom. Wir haben untersucht, wer in der Schlange steht. Leider dieselben Leute wie sonst, sie kommen bloß am Gratistag. Der Preis ist die sichtbare Hürde, nicht die höchste.',
        'ماتياس زومر، اقتصادي ثقافي. درسنا من يقف في الطابور. للأسف هم الناس أنفسهم، يأتون فقط يوم المجّان. الثمن هو الحاجز الظاهر لا الأعلى.',
      ),
      DialogueLine(
        'Frau Halberg',
        'Welche ist denn höher?',
        'وما هو الأعلى إذن؟',
      ),
      DialogueLine(
        'Herr Sommer',
        'Das Gefühl, nicht gemeint zu sein. Eine Busfahrerin sagte uns: „Da muss man flüstern und Bescheid wissen.“ Ihre Beschriftungen, verzeihen Sie, bestätigen das. Ich habe promoviert und dreimal nachgeschlagen.',
        'الشعور بأن المكان ليس لنا. قالت لنا سائقة حافلة: «هناك على المرء أن يهمس وأن يكون عارفاً». ولوحاتكم، اعذريني، تؤكّد ذلك. أنا حاصل على الدكتوراه وبحثت في القاموس ثلاث مرّات.',
      ),
      DialogueLine(
        'Frau Halberg',
        'Das sitzt. Unsere Aufsichten erklären oft besser als die Schilder. Herr Osman aus Saal vier hat Stammgäste, die nur seinetwegen kommen.',
        'أصبت. موظّفو الحراسة عندنا يشرحون غالباً أفضل من اللوحات. للسيد عثمان من القاعة الرابعة زوّار دائمون يأتون من أجله فقط.',
      ),
      DialogueLine(
        'Herr Sommer',
        'Dann lassen Sie ihn die Schilder schreiben! Und wenn Sie das Geld für freien Eintritt nicht haben, machen Sie wenigstens die letzte Stunde des Tages gratis, jeden Tag, ohne Schlange.',
        'فدعيه إذن يكتب اللوحات! وإذا لم يكن لديك مال للدخول المجاني فاجعلي على الأقلّ آخر ساعة من اليوم مجانية، كل يوم وبلا طابور.',
      ),
      DialogueLine(
        'Frau Halberg',
        'Feierabendkunst. Das rechne ich noch diese Woche durch, und Herrn Osman frage ich gleich morgen.',
        'فنّ ما بعد الدوام. سأحسب ذلك هذا الأسبوع، وسأسأل السيد عثمان غداً مباشرة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was zeigt die Schlange laut Frau Halberg?',
        options: [
          'Das Museum ist zu klein.',
          'Der Preis hält Menschen ab.',
          'Die Werbung wirkt gut.',
        ],
        answer: 1,
        explanation:
            '[[was der Preis anrichtet]]: يوم المجّان يصل الطابور إلى الجسر.',
      ),
      ListeningQuestion(
        'Was hat Herr Sommer herausgefunden?',
        options: [
          'Am Gratistag kommen vor allem Touristen.',
          'Niemand liest die Schilder.',
          'Freier Eintritt lockt kaum neue Besucher an.',
        ],
        answer: 2,
        explanation: '[[dieselben Leute wie sonst]]: الحاجز الأعلى شيء آخر.',
      ),
      ListeningQuestion(
        'Welches Hindernis hält er für entscheidend?',
        options: [
          'Sich dort fremd zu fühlen.',
          'Die weite Anfahrt.',
          'Die kurzen Öffnungszeiten.',
        ],
        answer: 0,
        explanation: '[[Das Gefühl, nicht gemeint zu sein]]: مثل ما قالته سائقة الحافلة.',
      ),
      ListeningQuestion(
        'Was wird an Herrn Osman gelobt?',
        options: [
          'Er ist sehr streng.',
          'Er hat promoviert.',
          'Er kann Kunst verständlich vermitteln.',
        ],
        answer: 2,
        explanation: '[[erklären oft besser als die Schilder]]: له زوّار دائمون يأتون من أجله.',
      ),
      ListeningQuestion(
        'Welchen Kompromiss schlägt Herr Sommer vor?',
        options: [
          'Einen Rabatt für Busfahrer.',
          'Täglich eine kostenlose Stunde.',
          'Zwei Gratistage im Monat.',
        ],
        answer: 1,
        explanation:
            '[[die letzte Stunde des Tages gratis, jeden Tag]]: وبلا طابور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-96',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Warum wir uns falsch erinnern',
    title: 'محاضرة: لماذا نتذكّر بشكل خاطئ',
    lines: [
      DialogueLine(
        'Gedächtnisforscherin',
        'Meine Damen und Herren, woran denken Sie, wenn ich „Einschulung“ sage? Sie sehen sich vermutlich selbst mit der Schultüte. Von vorne! Aber so haben Sie sich nie gesehen. Sie erinnern sich an ein Foto.',
        'سيداتي سادتي، بمَ تفكّرون عندما أقول «أول يوم في المدرسة»؟ على الأرجح ترون أنفسكم بهدايا المدرسة. من الأمام! لكنكم لم تروا أنفسكم هكذا قطّ. أنتم تتذكّرون صورة.',
      ),
      DialogueLine(
        'Gedächtnisforscherin',
        'Das Gedächtnis ist kein Archiv, eher ein Theater, das das Stück jeden Abend neu inszeniert. Mit jedem Abruf wird die Erinnerung kurz weich und danach wieder gespeichert, einschließlich aller Änderungen.',
        'ليست الذاكرة أرشيفاً، بل أشبه بمسرح يخرج المسرحية كل مساء من جديد. مع كل استدعاء تصير الذكرى ليّنة لوقت قصير ثم تُحفظ من جديد مع كل التغييرات.',
      ),
      DialogueLine(
        'Gedächtnisforscherin',
        'Wie leicht Fremdes eindringt, zeigt ein Versuch. Man erzählte Erwachsenen, sie seien als Kind im Einkaufszentrum verloren gegangen. Ein Viertel „erinnerte“ sich bald daran, samt dem Hemd des freundlichen alten Herrn, der sie angeblich gefunden hatte.',
        'وتُظهر تجربة كم يسهل دخول شيء غريب. حُكي لكبار أنهم ضاعوا في طفولتهم في مركز تسوّق. وسرعان ما «تذكّر» ربعهم ذلك، حتى قميص الشيخ اللطيف الذي يُزعم أنه وجدهم.',
      ),
      DialogueLine(
        'Gedächtnisforscherin',
        'Vor Gericht ist das folgenschwer. Überzeugte Zeugen gelten als glaubwürdig, dabei sagt Sicherheit über Richtigkeit wenig aus. Bei den meisten Fehlurteilen, die später durch Erbgut aufgedeckt wurden, hatte sich ein Augenzeuge geirrt, in bester Absicht.',
        'ولهذا في المحكمة عواقب خطيرة. يُعدّ الشهود الواثقون صادقين، مع أن الثقة لا تقول الكثير عن الصحّة. ففي أغلب الأحكام الخاطئة التي كُشفت لاحقاً بالحمض النووي كان شاهد عيان قد أخطأ بحسن نيّة.',
      ),
      DialogueLine(
        'Gedächtnisforscherin',
        'Muss uns das beunruhigen? Ein wenig. Doch dieselbe Beweglichkeit erlaubt uns, aus einer Kränkung nach Jahren eine Anekdote zu machen. Ein Gedächtnis, das nichts verändert, könnte auch nichts verzeihen.',
        'هل يجب أن يقلقنا ذلك؟ قليلاً. لكن هذه المرونة نفسها تتيح لنا أن نجعل من جرح قديم بعد سنوات حكاية طريفة. فذاكرة لا تغيّر شيئاً لا تستطيع أيضاً أن تسامح.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was verdeutlicht das Beispiel der Einschulung?',
        options: [
          'Fotos ersetzen eigene Erinnerungen.',
          'Kinder vergessen schnell.',
          'Der erste Schultag ist wichtig.',
        ],
        answer: 0,
        explanation:
            '[[Sie erinnern sich an ein Foto]]: لا يرى المرء نفسه من الأمام.',
      ),
      ListeningQuestion(
        'Was geschieht, sobald man sich erinnert?',
        options: [
          'Die Erinnerung wird deutlicher.',
          'Die Erinnerung kann sich verändern.',
          'Die Erinnerung geht verloren.',
        ],
        answer: 1,
        explanation: '[[wird die Erinnerung kurz weich und danach wieder gespeichert]]: مع كل التغييرات.',
      ),
      ListeningQuestion(
        'Was zeigte der Versuch mit dem Einkaufszentrum?',
        options: [
          'Kinder gehen oft verloren.',
          'Alte Leute sind hilfsbereit.',
          'Man kann sich an nie Geschehenes erinnern.',
        ],
        answer: 2,
        explanation: '[[samt dem Hemd des freundlichen alten Herrn]]: تفاصيل لحدث لم يقع.',
      ),
      ListeningQuestion(
        'Was sagt sie über Zeugen?',
        options: [
          'Ihre Überzeugung beweist nichts.',
          'Sie lügen häufig.',
          'Man sollte sie nicht mehr befragen.',
        ],
        answer: 0,
        explanation: '[[sagt Sicherheit über Richtigkeit wenig aus]]: يخطئ الشاهد بحسن نيّة.',
      ),
      ListeningQuestion(
        'Welchen Vorteil sieht sie im formbaren Gedächtnis?',
        options: [
          'Man lernt schneller.',
          'Man wird vor Gericht vorsichtiger.',
          'Verletzungen verlieren mit der Zeit an Schärfe.',
        ],
        answer: 2,
        explanation: '[[aus einer Kränkung nach Jahren eine Anekdote zu machen]]: [[Kränkung]] هي الجرح في الكرامة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-97',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Lehrerinnen, die niemand vergisst',
    title: 'بودكاست: ثلاث معلّمات لا يُنسين',
    lines: [
      DialogueLine(
        'Moderator',
        'Willkommen bei „Große Pause“. Ich habe Sie gebeten, mir von Lehrerinnen zu schreiben, die Ihr Leben verändert haben. Vierhundert Briefe kamen an. Drei lese ich Ihnen heute in Auszügen nach.',
        'أهلاً بكم في «الاستراحة الكبرى». طلبت منكم أن تكتبوا لي عن معلّمات غيّرن حياتكم. وصلت أربعمئة رسالة. أحكي لكم اليوم مقتطفات من ثلاث منها.',
      ),
      DialogueLine(
        'Moderator',
        'Frau Kessler unterrichtete Chemie und war gefürchtet. Eine Hörerin schreibt, sie habe eine Sechs bekommen und daneben den Satz gefunden: „Du denkst richtig, du rechnest schlampig. Dienstag, sechzehn Uhr.“ Ein Jahr lang übten sie, unbezahlt. Die Schülerin leitet heute ein Labor.',
        'كانت السيدة كسلر تدرّس الكيمياء وكان الجميع يخافها. تكتب مستمعة أنها نالت أسوأ علامة ووجدت إلى جانبها جملة: «تفكيرك صحيح وحسابك مهمل. الثلاثاء، الرابعة عصراً». تدرّبتا سنة كاملة بلا أجر. والتلميذة تدير اليوم مختبراً.',
      ),
      DialogueLine(
        'Moderator',
        'Bei Frau Moreau, Französisch, wurde das Lehrbuch am ersten Tag eingesammelt. Stattdessen kochte, stritt und sang man in der fremden Sprache. Die Prüfung am Jahresende fiel, so der Schreiber, mittelmäßig aus. Er wohnt trotzdem seit zwanzig Jahren in Lyon und streitet dort fließend.',
        'وعند السيدة مورو، معلّمة الفرنسية، جُمع الكتاب المدرسي في اليوم الأول. وبدلاً منه كانوا يطبخون ويتجادلون ويغنّون باللغة الأجنبية. ويقول الكاتب إن الامتحان في آخر السنة كان متوسّطاً. ومع ذلك يسكن في ليون منذ عشرين سنة ويتجادل هناك بطلاقة.',
      ),
      DialogueLine(
        'Moderator',
        'Und Frau Adeyemi, Sport, bemerkte als Einzige, dass ein Junge sich nie umzog. Sie fragte nicht vor den anderen. Eines Tages lag in seinem Spind ein Beutel mit Turnschuhen, passende Größe, ohne Zettel. Wer dahintersteckte, begriff er erst mit dreißig.',
        'والسيدة أدييمي، معلّمة الرياضة، لاحظت وحدها أن صبياً لا يبدّل ملابسه أبداً. لم تسأله أمام الآخرين. وفي أحد الأيام كان في خزانته كيس فيه حذاء رياضي بمقاسه، بلا ورقة. ولم يفهم من وراء ذلك إلا في الثلاثين.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ihre Hilfe blieb zunächst anonym.',
        options: ['Frau Kessler', 'Frau Moreau', 'Frau Adeyemi'],
        answer: 2,
        explanation: '[[Wer dahintersteckte, begriff er erst mit dreißig]]: كان الحذاء بلا ورقة.',
      ),
      ListeningQuestion(
        'Sie übte Kritik und bot zugleich Unterstützung an.',
        options: ['Frau Kessler', 'Frau Moreau', 'Frau Adeyemi'],
        answer: 0,
        explanation: '[[Du denkst richtig, du rechnest schlampig]]: ثم حدّدت موعداً للتدريب.',
      ),
      ListeningQuestion(
        'Ihr Unterricht verzichtete auf übliches Material.',
        options: ['Frau Kessler', 'Frau Moreau', 'Frau Adeyemi'],
        answer: 1,
        explanation: '[[wurde das Lehrbuch am ersten Tag eingesammelt]]: كانوا يطبخون ويغنّون.',
      ),
      ListeningQuestion(
        'Sie bemerkte eine Notlage, die andere übersahen.',
        options: ['Frau Kessler', 'Frau Moreau', 'Frau Adeyemi'],
        answer: 2,
        explanation: '[[bemerkte als Einzige, dass ein Junge sich nie umzog]]: ولم تسأله أمام الآخرين.',
      ),
      ListeningQuestion(
        'Der Erfolg zeigte sich nicht in den Noten.',
        options: ['Frau Kessler', 'Frau Moreau', 'Frau Adeyemi'],
        answer: 1,
        explanation: '[[Die Prüfung am Jahresende fiel, so der Schreiber, mittelmäßig aus]]: لكنه يعيش في ليون ويتكلّم بطلاقة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-98',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einem Tatortreiniger',
    title: 'مقابلة مع مختصّ في تنظيف بيوت المتوفّين',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Hanke, Sie räumen Wohnungen auf, in denen jemand gestorben ist und lange nicht gefunden wurde. Warum macht man das?',
        'سيد هانكه، تنظّف بيوتاً مات فيها أحد ولم يُعثر عليه وقتاً طويلاً. لماذا يفعل المرء ذلك؟',
      ),
      DialogueLine(
        'Herr Hanke',
        'Weil es sonst die Angehörigen tun müssten. Als mein Onkel starb, hat meine Tante selbst geputzt. Sie hat sich davon nie erholt. Ich dachte: Das muss doch jemand übernehmen können, dem es nicht das Herz bricht.',
        'لأن الأقارب سيضطرّون إلى فعله بأنفسهم. عندما مات عمّي نظّفت زوجته بنفسها. ولم تتعافَ من ذلك أبداً. فكّرت: لا بدّ أن يستطيع أحد لا ينكسر قلبه أن يتولّى ذلك.',
      ),
      DialogueLine(
        'Moderatorin',
        'Bricht es Ihnen wirklich nicht das Herz?',
        'ألا ينكسر قلبك حقّاً؟',
      ),
      DialogueLine(
        'Herr Hanke',
        'Der Geruch nicht, daran gewöhnt man sich. Schlimm sind Kalender. Wenn darin für nächste Woche „Zahnarzt“ steht oder bei jedem Sonntag „Niemand“. Das habe ich einmal gefunden, zweiundfünfzigmal.',
        'ليس من الرائحة، فالمرء يعتادها. الصعب هو التقويم. عندما يُكتب فيه للأسبوع القادم «طبيب الأسنان»، أو عند كل يوم أحد «لا أحد». وجدت ذلك مرّة، مكتوباً اثنتين وخمسين مرّة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Hat sich Ihre Arbeit verändert?',
        'هل تغيّر عملك؟',
      ),
      DialogueLine(
        'Herr Hanke',
        'Es werden mehr Aufträge, und die Toten werden jünger. Früher ging es um Achtzigjährige, heute sind Fünfzigjährige dabei, die im Homeoffice gearbeitet haben und nicht vermisst wurden. Der Chef dachte, das Internet sei kaputt.',
        'تزداد الطلبات ويصبح الموتى أصغر سنّاً. كان الأمر قديماً يتعلّق بمن في الثمانين، واليوم بينهم من هم في الخمسين يعملون من البيت ولم يفتقدهم أحد. وظنّ الرئيس أن الإنترنت معطّل.',
      ),
      DialogueLine('Moderatorin', 'Was raten Sie uns?', 'بمَ تنصحنا؟'),
      DialogueLine(
        'Herr Hanke',
        'Klingeln Sie. Nicht aus Sorge, das merkt man und schämt sich. Leihen Sie sich ein Ei. Seit ich das tue, kenne ich im Haus alle elf Parteien und besitze sehr viele Eier.',
        'اقرعوا الجرس. لا بدافع القلق، فالناس يلاحظون ذلك ويخجلون. استعيروا بيضة. منذ أفعل ذلك أعرف سكّان البيت كلهم، إحدى عشرة عائلة، ولديّ بيض كثير جداً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Ein Erlebnis in der Familie führte ihn zu diesem Beruf.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Als mein Onkel starb, hat meine Tante selbst geputzt]]: ولم تتعافَ من ذلك.',
      ),
      ListeningQuestion(
        'Am stärksten belastet ihn der Geruch.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Schlimm sind Kalender]]: أما الرائحة فيعتادها المرء.',
      ),
      ListeningQuestion(
        'Er wird für seine Arbeit psychologisch betreut.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يذكر أيّ متابعة نفسية.',
      ),
      ListeningQuestion(
        'Einsame Todesfälle betreffen zunehmend auch Berufstätige.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[die im Homeoffice gearbeitet haben und nicht vermisst wurden]]: في الخمسين من عمرهم.',
      ),
      ListeningQuestion(
        'Man soll dem Nachbarn offen zeigen, dass man sich Sorgen macht.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Nicht aus Sorge, das merkt man und schämt sich]]: بل نستعير بيضة مثلاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-99',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Wem gehört der Strand?',
    title: 'نقاش: لمن الشاطئ؟',
    lines: [
      DialogueLine(
        'Frau Petersen',
        'Antje Petersen, ich bin auf dieser Insel geboren. Neuerdings zahle ich, um ans Meer zu kommen, an dem mein Großvater Netze geflickt hat. Vier Euro am Tag, mit Hund fünf.',
        'أنتيه بيترسن، وُلدت في هذه الجزيرة. وصرت أدفع حتى أصل إلى البحر الذي كان جدّي يصلح شباكه عنده. أربعة يورو في اليوم، ومع كلب خمسة.',
      ),
      DialogueLine(
        'Herr Conradi',
        'Lars Conradi, Kurdirektor. Von diesen vier Euro bezahlen wir Rettungsschwimmer, Toiletten und jeden Morgen die Beseitigung von zwei Tonnen Müll. Den Müll hinterlassen selten Großväter mit Netzen, das gebe ich zu.',
        'لارس كونرادي، مدير السياحة. من هذه الأربعة ندفع للمنقذين والمراحيض وإزالة طنّين من النفايات كل صباح. وأعترف أن الأجداد أصحاب الشباك نادراً ما يتركون النفايات.',
      ),
      DialogueLine(
        'Frau Petersen',
        'Eben. Warum zahlen dann alle dasselbe? Der Tagesgast, der nichts als Pommesschalen dalässt, und die Schulklasse von nebenan?',
        'بالضبط. فلماذا يدفع الجميع المبلغ نفسه؟ زائر اليوم الواحد الذي لا يترك إلا علب البطاطا، والصفّ المدرسي المجاور؟',
      ),
      DialogueLine(
        'Herr Conradi',
        'Rechtlich darf ich Einheimische nicht bevorzugen, das hat ein Gericht entschieden. Allerdings verbietet mir niemand, vor neun und nach achtzehn Uhr auf die Kontrolle zu verzichten.',
        'قانونياً لا يجوز لي أن أفضّل أهل المكان، فقد قرّرت محكمة ذلك. لكن لا أحد يمنعني من ترك المراقبة قبل التاسعة وبعد السادسة مساءً.',
      ),
      DialogueLine(
        'Frau Petersen',
        'Da sind wir ohnehin unterwegs, die Gäste frühstücken ja noch. Das wäre elegant. Und zwei Kilometer im Osten könnten ganz frei bleiben, ohne Körbe, ohne Kiosk, ohne Kasse.',
        'في هذا الوقت نكون نحن هناك أصلاً، فالضيوف ما زالوا يفطرون. سيكون ذلك حلّاً أنيقاً. ويمكن أن يبقى كيلومتران في الشرق حرّين تماماً، بلا كراسي ولا كشك ولا صندوق.',
      ),
      DialogueLine(
        'Herr Conradi',
        'Auch ohne Rettungsschwimmer, das muss auf dem Schild stehen, groß. Unter dieser Bedingung bringe ich beides in den Gemeinderat.',
        'وبلا منقذين أيضاً، ويجب أن يُكتب ذلك على اللوحة بخطّ كبير. بهذا الشرط أعرض الأمرين على المجلس البلدي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Weshalb ist Frau Petersen verärgert?',
        options: [
          'Sie muss für etwas früher Selbstverständliches zahlen.',
          'Hunde sind verboten.',
          'Der Strand ist schmutzig.',
        ],
        answer: 0,
        explanation: '[[Neuerdings zahle ich, um ans Meer zu kommen]]: كان جدّها يصلح شباكه هناك.',
      ),
      ListeningQuestion(
        'Womit rechtfertigt Herr Conradi die Gebühr?',
        options: [
          'Mit einem neuen Gesetz.',
          'Mit konkreten Ausgaben.',
          'Mit dem Schutz der Natur.',
        ],
        answer: 1,
        explanation: '[[bezahlen wir Rettungsschwimmer, Toiletten]]: وإزالة النفايات كل صباح.',
      ),
      ListeningQuestion(
        'Warum gibt es keinen Rabatt für Insulaner?',
        options: [
          'Der Kurdirektor lehnt ihn ab.',
          'Die Gäste wären verärgert.',
          'Er wäre nicht zulässig.',
        ],
        answer: 2,
        explanation:
            '[[das hat ein Gericht entschieden]]: لا يجوز تفضيل أهل المكان.',
      ),
      ListeningQuestion(
        'Wie kommt er den Einheimischen entgegen?',
        options: [
          'Sie erhalten Freikarten.',
          'Zu bestimmten Zeiten wird nicht kontrolliert.',
          'Hunde kosten nichts mehr.',
        ],
        answer: 1,
        explanation: '[[vor neun und nach achtzehn Uhr auf die Kontrolle zu verzichten]]: الضيوف حينها ليسوا هناك.',
      ),
      ListeningQuestion(
        'Was verlangt er für den freien Abschnitt?',
        options: [
          'Mehrere Mülleimer.',
          'Eine kleine Kasse.',
          'Einen deutlichen Warnhinweis.',
        ],
        answer: 2,
        explanation: '[[das muss auf dem Schild stehen, groß]]: أي أنه لا يوجد منقذون هناك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-100',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie Städte klingen',
    title: 'محاضرة: كيف يبدو صوت المدن',
    lines: [
      DialogueLine(
        'Akustikerin',
        'Willkommen, meine Damen und Herren. Schließen Sie bitte die Augen. Was hören Sie? Lüftung, vermutlich, und eine Straßenbahn. Vor zweihundert Jahren hätten Sie hier Hufe, Ausrufer und vierzig Kirchenglocken gehört. Leiser war es damals keineswegs.',
        'أهلاً بكم سيداتي سادتي. أغمضوا أعينكم من فضلكم. ماذا تسمعون؟ التهوية على الأرجح وترام. قبل مئتي سنة كنتم ستسمعون هنا حوافر وباعة ينادون وأربعين جرس كنيسة. ولم يكن الأمر أهدأ أبداً.',
      ),
      DialogueLine(
        'Akustikerin',
        'Verändert hat sich etwas anderes. Früher hatte jedes Geräusch eine Bedeutung: Feuer, Brot, Tod. Der heutige Verkehr sagt uns nichts, er rauscht nur. Unser Gehirn muss ihn dauernd aussortieren, und das ermüdet, auch im Schlaf.',
        'ما تغيّر شيء آخر. كان لكل صوت قديماً معنى: حريق أو خبز أو موت. أما حركة السير اليوم فلا تقول لنا شيئاً، بل تهدر فقط. على دماغنا أن يستبعدها باستمرار، وهذا متعب، حتى أثناء النوم.',
      ),
      DialogueLine(
        'Akustikerin',
        'Dezibel allein helfen daher kaum weiter. Ein Springbrunnen ist lauter als eine Klimaanlage, doch nur über die letztere beschwert man sich. In einer Berliner Straße senkte ein Brunnen die Klagen um die Hälfte, obwohl der Pegel stieg.',
        'لذلك لا تنفع وحدة الديسيبل وحدها كثيراً. النافورة أعلى صوتاً من مكيّف الهواء، لكن الناس يشتكون من الأخير فقط. وفي شارع في برلين خفّضت نافورة الشكاوى إلى النصف مع أن مستوى الصوت ارتفع.',
      ),
      DialogueLine(
        'Akustikerin',
        'Gemein ist Lärm obendrein, weil er ungleich verteilt ist. An Hauptstraßen sind die Mieten niedrig. Wer dort wohnt, hat ein messbar höheres Risiko für Herzleiden und besitzt häufig selbst gar kein Auto.',
        'والضجيج فوق ذلك ظالم لأنه موزّع بلا مساواة. الإيجارات منخفضة على الشوارع الرئيسية. ومن يسكن هناك معرّض أكثر لأمراض القلب، ويمكن قياس ذلك، وكثيراً ما لا يملك هو نفسه سيارة.',
      ),
      DialogueLine(
        'Akustikerin',
        'Meine Studierenden zeichnen Karten der angenehmen Klänge: ein Innenhof mit Spatzen, eine Bäckerei um fünf. Städte schützen Gebäude unter Denkmal. Weshalb nicht auch einen Klang?',
        'يرسم طلابي خرائط للأصوات المريحة: فناء فيه عصافير، ومخبز في الخامسة صباحاً. المدن تحمي المباني كتراث. فلماذا لا تحمي صوتاً أيضاً؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie war es in Städten vor zweihundert Jahren?',
        options: [
          'Deutlich ruhiger.',
          'Genauso wie heute.',
          'Ebenfalls laut, aber mit anderen Geräuschen.',
        ],
        answer: 2,
        explanation: '[[Leiser war es damals keineswegs]]: حوافر وباعة وأجراس.',
      ),
      ListeningQuestion(
        'Warum strengt uns der Verkehrslärm an?',
        options: [
          'Er enthält keine Information.',
          'Er ist ungewohnt.',
          'Er tritt plötzlich auf.',
        ],
        answer: 0,
        explanation: '[[sagt uns nichts, er rauscht nur]]: على الدماغ أن يستبعده دائماً.',
      ),
      ListeningQuestion(
        'Was zeigt das Beispiel mit dem Brunnen?',
        options: [
          'Wasser dämpft jeden Lärm.',
          'Nicht die Lautstärke allein entscheidet.',
          'Klimaanlagen sind zu laut.',
        ],
        answer: 1,
        explanation: '[[obwohl der Pegel stieg]]: انخفضت الشكاوى إلى النصف.',
      ),
      ListeningQuestion(
        'Welche soziale Ungerechtigkeit nennt sie?',
        options: [
          'Autofahrer zahlen zu viel.',
          'Ruhige Straßen sind gefährlich.',
          'Arme leiden unter Lärm, den andere machen.',
        ],
        answer: 2,
        explanation:
            '[[besitzt häufig selbst gar kein Auto]]: الإيجارات هناك منخفضة.',
      ),
      ListeningQuestion(
        'Welche Idee äußert sie am Schluss?',
        options: [
          'Wertvolle Geräusche zu bewahren.',
          'Alle Geräusche zu messen.',
          'Mehr Brunnen zu bauen.',
        ],
        answer: 0,
        explanation: '[[Weshalb nicht auch einen Klang]]: كما تُحمى المباني.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-101',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Handwerke vor dem Aussterben',
    title: 'بودكاست: ثلاث حرف مهدّدة بالزوال',
    lines: [
      DialogueLine(
        'Reporterin',
        'Hallo und willkommen bei „Mit beiden Händen“. Was verschwindet, wenn der Letzte, der es kann, die Werkstatt zusperrt? Drei Menschen haben mir ihre Hände gezeigt und den Rest ihrer Geschichte dazu.',
        'مرحباً بكم في «بكلتا اليدين». ماذا يختفي عندما يقفل ورشته آخر من يحسن الحرفة؟ أراني ثلاثة أشخاص أيديهم وحكوا لي بقية قصّتهم.',
      ),
      DialogueLine(
        'Reporterin',
        'Herr Zeisig bindet Besen aus Birkenreisig, wie sein Vater. Kaufen wollte sie jahrzehntelang niemand, bis eine Filmproduktion sechshundert Stück bestellte, für Hexen. Seither fragen Hotels an und eine Modenschau. Er liefert, schüttelt den Kopf und kehrt seinen Hof weiterhin mit Plastik.',
        'السيد تسايزغ يصنع مكانس من أغصان البتولا مثل أبيه. لم يرغب أحد في شرائها عقوداً حتى طلب إنتاج سينمائي ستمئة منها للساحرات. ومنذ ذلك الحين تطلبها فنادق وعرض أزياء. يسلّمها ويهزّ رأسه ويواصل كنس فنائه بالبلاستيك.',
      ),
      DialogueLine(
        'Reporterin',
        'Frau Lang stellt künstliche Augen aus Glas her. Vierzig Minuten dauert eins, geblasen vor dem Patienten, denn die Farbe lässt sich nur am lebenden Nachbarauge treffen. Kunststoff wäre billiger. Aber Glas, sagt sie, glänze wie eine Träne. Ihre Warteliste reicht bis Mai.',
        'السيدة لانغ تصنع عيوناً اصطناعية من الزجاج. تستغرق الواحدة أربعين دقيقة وتُنفخ أمام المريض، فاللون لا يُضبط إلا على العين الحيّة المجاورة. البلاستيك أرخص. لكن الزجاج، كما تقول، يلمع كدمعة. وقائمة الانتظار عندها تمتدّ حتى مايو.',
      ),
      DialogueLine(
        'Reporterin',
        'Und dann der Schriftsetzer Bodo Ahrens. Seine Bleibuchstaben wiegen vier Tonnen, Aufträge gibt es kaum. Vor zwei Jahren hat er begonnen, Schulklassen einzuladen. Wer seinen Namen Buchstabe für Buchstabe setzt, spiegelverkehrt, so Ahrens, schreibe danach keine gedankenlose Mail mehr.',
        'ثم منضّد الحروف بودو آرنس. تزن حروفه الرصاصية أربعة أطنان ولا تكاد توجد طلبات. بدأ قبل سنتين يدعو صفوفاً مدرسية. ومن ينضّد اسمه حرفاً حرفاً بالمقلوب، كما يقول آرنس، لا يكتب بعدها رسالة إلكترونية بلا تفكير.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Hier muss der Kunde bei der Herstellung anwesend sein.',
        options: ['Herr Zeisig', 'Frau Lang', 'Bodo Ahrens'],
        answer: 1,
        explanation: '[[geblasen vor dem Patienten]]: حتى يُضبط اللون.',
      ),
      ListeningQuestion(
        'Eine unerwartete Bestellung brachte die Wende.',
        options: ['Herr Zeisig', 'Frau Lang', 'Bodo Ahrens'],
        answer: 0,
        explanation: '[[bis eine Filmproduktion sechshundert Stück bestellte]]: كانت للساحرات في الفيلم.',
      ),
      ListeningQuestion(
        'Hier steht heute die Bildung im Vordergrund.',
        options: ['Herr Zeisig', 'Frau Lang', 'Bodo Ahrens'],
        answer: 2,
        explanation: '[[hat er begonnen, Schulklassen einzuladen]]: فالطلبات قليلة جداً.',
      ),
      ListeningQuestion(
        'Die Nachfrage ist größer als das Angebot.',
        options: ['Herr Zeisig', 'Frau Lang', 'Bodo Ahrens'],
        answer: 1,
        explanation:
            '[[Ihre Warteliste reicht bis Mai]]: مع أن البلاستيك أرخص.',
      ),
      ListeningQuestion(
        'Diese Person benutzt das eigene Produkt nicht.',
        options: ['Herr Zeisig', 'Frau Lang', 'Bodo Ahrens'],
        answer: 0,
        explanation: '[[kehrt seinen Hof weiterhin mit Plastik]]: يتعجّب هو نفسه من الموضة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-102',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Gerichtsdolmetscherin',
    title: 'مقابلة مع مترجمة فورية في المحكمة',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Haddad, Sie dolmetschen vor Gericht zwischen Arabisch und Deutsch. Hängt an einem Wort manchmal ein Leben?',
        'سيدة حدّاد، تترجمين في المحكمة بين العربية والألمانية. هل تتوقّف حياة أحياناً على كلمة؟',
      ),
      DialogueLine(
        'Frau Haddad',
        'Zumindest Jahre. Ein Angeklagter sagte einmal einen Satz, der wörtlich „Ich bringe dich um“ heißt. In seinem Dorf sagt das jede Mutter, wenn das Kind sich schmutzig macht. Das muss der Richter wissen.',
        'سنوات على الأقلّ. قال متّهم مرّة جملة معناها الحرفي «سأقتلك». وفي قريته تقولها كل أمّ عندما يوسّخ الطفل ثيابه. على القاضي أن يعرف ذلك.',
      ),
      DialogueLine(
        'Moderator',
        'Dürfen Sie so etwas denn erklären?',
        'وهل يحقّ لك أن تشرحي ذلك؟',
      ),
      DialogueLine(
        'Frau Haddad',
        'Ich übersetze zuerst genau, was gesagt wurde, und bitte dann um das Wort für einen Hinweis. Ob er zugelassen wird, entscheidet der Richter. Eigenmächtig zu verschönern wäre Verrat, zu schweigen ebenfalls.',
        'أترجم أولاً بالضبط ما قيل، ثم أطلب الكلمة لملاحظة. والقاضي هو من يقرّر هل يسمح بها. التجميل من تلقاء نفسي خيانة، والسكوت كذلك.',
      ),
      DialogueLine(
        'Moderator',
        'Werden Sie von den Angeklagten als Verbündete gesehen?',
        'هل يراك المتّهمون حليفة لهم؟',
      ),
      DialogueLine(
        'Frau Haddad',
        'Fast immer, weil ich die Einzige im Saal bin, die sie verstehen. In den Pausen gehe ich deshalb vor die Tür. Wer mir dort seine Unschuld beteuert, bringt uns beide in Schwierigkeiten.',
        'دائماً تقريباً لأني الوحيدة في القاعة التي يفهمونها. لذلك أخرج في الاستراحات أمام الباب. من يقسم لي هناك أنه بريء يوقعنا نحن الاثنين في مشاكل.',
      ),
      DialogueLine('Moderator', 'Und die Bezahlung?', 'والأجر؟'),
      DialogueLine(
        'Frau Haddad',
        'Stundenweise, Vorbereitung inbegriffen, also nicht bezahlt. Die Akten bekomme ich oft erst am selben Morgen. Ein Chirurg, dem man das Röntgenbild erst nach dem Schnitt zeigt, so arbeite ich.',
        'بالساعة والتحضير محسوب ضمنها، أي غير مدفوع. وكثيراً ما لا أستلم الملفّات إلا في الصباح نفسه. أعمل كجرّاح لا يُريه أحد صورة الأشعّة إلا بعد الشقّ.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wörtliches Übersetzen kann vor Gericht in die Irre führen.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[sagt das jede Mutter, wenn das Kind sich schmutzig macht]]: المعنى الحرفي «سأقتلك».',
      ),
      ListeningQuestion(
        'Sie mildert harte Aussagen aus eigenem Entschluss ab.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Eigenmächtig zu verschönern wäre Verrat]]: تطلب الكلمة أولاً.',
      ),
      ListeningQuestion(
        'Sie hat selbst Rechtswissenschaft studiert.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تذكر دراستها.',
      ),
      ListeningQuestion(
        'In den Pausen vermeidet sie das Gespräch mit Angeklagten.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[In den Pausen gehe ich deshalb vor die Tür]]: حتى لا يقعا في مشاكل.',
      ),
      ListeningQuestion(
        'Die Unterlagen werden ihr rechtzeitig zugeschickt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Die Akten bekomme ich oft erst am selben Morgen]]: تشبّه نفسها بجرّاح بلا أشعّة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-103',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Dürfen Freunde Chefs sein?',
    title: 'نقاش: الصداقة في العمل',
    lines: [
      DialogueLine(
        'Frau Winkler',
        'Rebekka Winkler, ich berate Führungskräfte. Meine Erfahrung lautet: Sobald die Freundin zur Vorgesetzten wird, stirbt entweder die Freundschaft oder die Führung. Ein Drittes habe ich in zwanzig Jahren kaum gesehen.',
        'ريبيكا فينكلر، أستشار المديرين. تجربتي تقول: حالما تصير الصديقة رئيسة تموت إما الصداقة وإما القيادة. ولم أرَ في عشرين سنة احتمالاً ثالثاً إلا نادراً.',
      ),
      DialogueLine(
        'Herr Baumann',
        'Philipp Baumann, dann bin ich wohl das Dritte. Mein bester Freund ist seit neun Jahren mein Chef, in einer Autowerkstatt. Er hat mir einmal das Gehalt gekürzt. Abends haben wir trotzdem gegrillt.',
        'فيليب باومان، إذن أنا على الأرجح الاحتمال الثالث. أفضل أصدقائي رئيسي منذ تسع سنوات في ورشة سيارات. خفّض لي الراتب مرّة. ومع ذلك شوينا اللحم معاً في المساء.',
      ),
      DialogueLine(
        'Frau Winkler',
        'Das beeindruckt mich. Wie haben die Kollegen darauf reagiert? Bei denen beginnt das Problem gewöhnlich. Nicht die Freundschaft stört, sondern der Verdacht.',
        'هذا يثير إعجابي. كيف كان ردّ فعل الزملاء؟ المشكلة تبدأ عادة عندهم. ليست الصداقة هي ما يزعج بل الشكّ.',
      ),
      DialogueLine(
        'Herr Baumann',
        'Anfangs hieß es, ich bekäme die sauberen Autos. Daraufhin hat er eine Liste ausgehängt, wer was macht, für alle lesbar. Seitdem ist Ruhe. Und am Grill reden wir über alles, nur nicht über die Kollegen.',
        'قيل في البداية إني آخذ السيارات النظيفة. فعلّق قائمة بمن يفعل ماذا يستطيع الجميع قراءتها. ومنذ ذلك الحين هدأ الأمر. وعند الشواء نتكلّم في كل شيء إلا عن الزملاء.',
      ),
      DialogueLine(
        'Frau Winkler',
        'Dann haben Sie intuitiv getan, was ich teuer verkaufe: Transparenz und eine klare Grenze. Ich korrigiere mich, nicht die Freundschaft ist riskant, sondern die unausgesprochene.',
        'إذن فعلت بالفطرة ما أبيعه بثمن غالٍ: الشفافية وحدّاً واضحاً. أصحّح كلامي: ليست الصداقة هي الخطر بل الصداقة المسكوت عنها.',
      ),
      DialogueLine(
        'Herr Baumann',
        'Unsere Frauen sehen das übrigens anders. Die finden, wir seien verheiratet.',
        'زوجتانا تريان الأمر بشكل آخر بالمناسبة. فهما تريان أننا نحن المتزوّجان.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wovon ist Frau Winkler anfangs überzeugt?',
        options: [
          'Freunde arbeiten besser zusammen.',
          'Freundschaft und Führung vertragen sich kaum.',
          'Chefs haben keine Freunde.',
        ],
        answer: 1,
        explanation: '[[stirbt entweder die Freundschaft oder die Führung]]: تجربة عشرين سنة.',
      ),
      ListeningQuestion(
        'Was zeigt das Beispiel mit dem Gehalt?',
        options: [
          'Der Chef ist ungerecht.',
          'Die Freundschaft ging zu Ende.',
          'Berufliches und Privates werden getrennt.',
        ],
        answer: 2,
        explanation:
            '[[Abends haben wir trotzdem gegrillt]]: مع أن راتبه خُفّض.',
      ),
      ListeningQuestion(
        'Worin liegt nach Frau Winkler die Schwierigkeit im Team?',
        options: [
          'Andere vermuten eine Bevorzugung.',
          'Die Arbeit bleibt liegen.',
          'Alle wollen befreundet sein.',
        ],
        answer: 0,
        explanation: '[[Nicht die Freundschaft stört, sondern der Verdacht]]: أي أن له امتيازات.',
      ),
      ListeningQuestion(
        'Wie löste der Chef das Problem?',
        options: [
          'Er entließ einen Kollegen.',
          'Er machte die Verteilung der Arbeit öffentlich.',
          'Er gab Herrn Baumann schmutzige Autos.',
        ],
        answer: 1,
        explanation: '[[eine Liste ausgehängt, wer was macht, für alle lesbar]]: ومنذ ذلك الحين هدأ الأمر.',
      ),
      ListeningQuestion(
        'Wie ändert Frau Winkler ihre Meinung?',
        options: [
          'Sie bleibt bei ihrer These.',
          'Sie rät zu mehr Grillabenden.',
          'Nur verheimlichte Freundschaften hält sie noch für heikel.',
        ],
        answer: 2,
        explanation: '[[nicht die Freundschaft ist riskant, sondern die unausgesprochene]]: تقول إنها تصحّح كلامها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-104',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Wie die Katze zum Menschen kam',
    title: 'محاضرة: كيف وصلت القطّة إلى الإنسان',
    lines: [
      DialogueLine(
        'Archäozoologe',
        'Guten Tag. Der Hund wurde gezähmt, das Rind, das Schaf. Die Katze hingegen hat, wenn man die Knochen befragt, uns ausgewählt. Das dürfte Katzenbesitzer hier im Saal nicht überraschen.',
        'طاب يومكم. روّض الإنسان الكلب والبقرة والخروف. أما القطّة، إذا سألنا العظام، فهي التي اختارتنا. ولا أظنّ أن ذلك يفاجئ أصحاب القطط في هذه القاعة.',
      ),
      DialogueLine(
        'Archäozoologe',
        'Vor zehntausend Jahren begannen Menschen im Nahen Osten, Getreide zu lagern. Das Korn lockte Mäuse an, die Mäuse lockten Wildkatzen an. Niemand rief sie. Geduldet wurden jene, die weniger scheu waren, und sie bekamen mehr Junge.',
        'قبل عشرة آلاف سنة بدأ الناس في الشرق الأوسط يخزّنون الحبوب. جذبت الحبوب الفئران، وجذبت الفئران القطط البرّية. لم ينادِها أحد. وتسامح الناس مع القطط الأقلّ خوفاً، فأنجبت صغاراً أكثر.',
      ),
      DialogueLine(
        'Archäozoologe',
        'Auf Zypern fand man ein Grab, neuneinhalbtausend Jahre alt: ein Mensch und, vierzig Zentimeter daneben, eine Katze, sorgfältig bestattet. Auf der Insel gab es keine Wildkatzen. Jemand muss sie im Boot mitgenommen haben. Das tut man nicht mit einer Mausefalle.',
        'عُثر في قبرص على قبر عمره تسعة آلاف وخمسمئة سنة: إنسان وعلى بعد أربعين سنتيمتراً قطّة مدفونة بعناية. لم تكن في الجزيرة قطط برّية. فلا بدّ أن أحداً أخذها معه في القارب. ولا يفعل المرء ذلك مع مجرّد مصيدة فئران.',
      ),
      DialogueLine(
        'Archäozoologe',
        'Genetisch hat sich die Hauskatze seither kaum verändert. Sie könnte morgen wieder ausziehen. Bezeichnend ist das Miauen: Erwachsene Katzen untereinander miauen fast nie. Sie haben es für uns behalten, etwa in der Tonhöhe eines weinenden Säuglings.',
        'ومنذ ذلك الحين لم تتغيّر القطّة المنزلية جينياً إلا قليلاً. تستطيع أن ترحل غداً. واللافت هو المواء: القطط البالغة لا تموء بعضها لبعض تقريباً. احتفظت به من أجلنا، بنبرة تقارب بكاء رضيع.',
      ),
      DialogueLine(
        'Archäozoologe',
        'Wer hat also wen gezähmt? Ich formuliere vorsichtig: Es war ein Vertrag, bei dem nur eine Seite das Kleingedruckte gelesen hat.',
        'فمن روّض من إذن؟ أصوغها بحذر: كان عقداً لم يقرأ حروفه الصغيرة إلا طرف واحد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was unterscheidet die Katze von anderen Haustieren?',
        options: [
          'Sie ist jünger.',
          'Sie kam aus Europa.',
          'Sie schloss sich dem Menschen selbst an.',
        ],
        answer: 2,
        explanation: '[[wenn man die Knochen befragt, uns ausgewählt]]: أما الكلب والبقرة فروّضهما الإنسان.',
      ),
      ListeningQuestion(
        'Was führte die Tiere zu den Menschen?',
        options: [
          'Die Vorräte und die Mäuse.',
          'Das Feuer.',
          'Die Milch der Kühe.',
        ],
        answer: 0,
        explanation:
            '[[die Mäuse lockten Wildkatzen an]]: والحبوب جذبت الفئران.',
      ),
      ListeningQuestion(
        'Was beweist der Fund auf Zypern?',
        options: [
          'Katzen konnten schwimmen.',
          'Es gab eine persönliche Beziehung zur Katze.',
          'Dort lebten viele Wildkatzen.',
        ],
        answer: 1,
        explanation: '[[Das tut man nicht mit einer Mausefalle]]: دُفنت القطّة بعناية قرب الإنسان.',
      ),
      ListeningQuestion(
        'Was ist am Miauen besonders?',
        options: [
          'Alle Raubtiere tun es.',
          'Es ist angeboren und sinnlos.',
          'Es richtet sich vor allem an den Menschen.',
        ],
        answer: 2,
        explanation: '[[Sie haben es für uns behalten]]: القطط البالغة لا تموء بعضها لبعض تقريباً.',
      ),
      ListeningQuestion(
        'Wie ist der Schlusssatz gemeint?',
        options: [
          'Katzen sind undankbar.',
          'Die Katze profitiert klüger von der Beziehung.',
          'Der Mensch sollte Verträge genauer lesen.',
        ],
        answer: 1,
        explanation: '[[nur eine Seite das Kleingedruckte gelesen hat]]: يقصد القطّة مازحاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-105',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Tagebücher aus der Schublade',
    title: 'بودكاست: ثلاث يوميات من الدرج',
    lines: [
      DialogueLine(
        'Archivarin',
        'Hier ist „Fundstücke“, und ich sitze wie immer zwischen Kartons. Unser Archiv sammelt Tagebücher unbekannter Leute. Drei davon lassen mich seit Wochen nicht los.',
        'هنا «لُقى»، وأنا جالسة كالعادة بين الصناديق. يجمع أرشيفنا يوميات أناس مجهولين. ثلاث منها لا تفارقني منذ أسابيع.',
      ),
      DialogueLine(
        'Archivarin',
        'Der Postbeamte Emil notierte vierzig Jahre lang täglich das Wetter und was es zu essen gab, sonst nichts. Am zwölften März 1931 steht dort: „Regen. Linsen. Martha tot.“ Mehr erfährt man nicht, und doch habe ich noch nie einen traurigeren Satz gelesen. Am Tag darauf gab es wieder Suppe.',
        'دوّن موظّف البريد إميل أربعين سنة كل يوم الطقس وما أكل، ولا شيء غير ذلك. وفي الثاني عشر من مارس 1931 كُتب: «مطر. عدس. ماتت مارتا». لا نعرف أكثر من ذلك، ومع هذا لم أقرأ يوماً جملة أحزن. وفي اليوم التالي كان الحساء من جديد.',
      ),
      DialogueLine(
        'Archivarin',
        'Die Schülerin Lotte führte ihr Heft in einer Geheimschrift. Drei Jahre brauchte ein Informatiker, um sie zu knacken. Zum Vorschein kamen Mathehausaufgaben, abgeschrieben, samt der Namen derer, die sie ihr geliehen hatten. Es war offenbar ein sehr gefährliches Dokument.',
        'وكتبت التلميذة لوته دفترها بكتابة سرّية. احتاج مختصّ في المعلوماتية إلى ثلاث سنوات ليفكّها. فظهرت واجبات رياضيات منقولة مع أسماء من أعاروها إياها. كانت على ما يبدو وثيقة خطيرة جداً.',
      ),
      DialogueLine(
        'Archivarin',
        'Und die Bäuerin Resi schrieb nur im Winter, wenn Zeit war, dann aber seitenlang an eine Schwester in Amerika, die nie antwortete. Im letzten Heft liegt ein Umschlag aus Ohio, ungeöffnet. Wir haben im Archiv abgestimmt. Er bleibt zu.',
        'أما الفلّاحة ريزي فلم تكتب إلا في الشتاء حين يكون هناك وقت، لكنها كانت تكتب صفحات طويلة إلى أخت في أمريكا لم تجب أبداً. وفي الدفتر الأخير ظرف من أوهايو لم يُفتح. صوّتنا في الأرشيف. سيبقى مغلقاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Die Einträge sind äußerst knapp.',
        options: ['Emil', 'Lotte', 'Resi'],
        answer: 0,
        explanation: '[[täglich das Wetter und was es zu essen gab, sonst nichts]]: حتى موت مارتا في كلمتين.',
      ),
      ListeningQuestion(
        'Der Inhalt war harmloser als erwartet.',
        options: ['Emil', 'Lotte', 'Resi'],
        answer: 1,
        explanation: '[[Zum Vorschein kamen Mathehausaufgaben]]: بعد ثلاث سنوات من فكّ الكتابة.',
      ),
      ListeningQuestion(
        'Hier bleibt bewusst etwas ungeklärt.',
        options: ['Emil', 'Lotte', 'Resi'],
        answer: 2,
        explanation: '[[Er bleibt zu]]: ظرف من أوهايو.',
      ),
      ListeningQuestion(
        'Hier brauchte man technische Hilfe zum Lesen.',
        options: ['Emil', 'Lotte', 'Resi'],
        answer: 1,
        explanation:
            '[[Drei Jahre brauchte ein Informatiker]]: لفكّ الكتابة السرّية.',
      ),
      ListeningQuestion(
        'Die Texte waren an eine bestimmte Person gerichtet.',
        options: ['Emil', 'Lotte', 'Resi'],
        answer: 2,
        explanation:
            '[[seitenlang an eine Schwester in Amerika]]: لم تجب أبداً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-106',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Fluglotsin',
    title: 'مقابلة مع مراقبة جوّية',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Seidel, Sie lotsen Flugzeuge. Auf Ihrem Schirm sind manchmal zwanzig Punkte gleichzeitig. Wie behält man da die Ruhe?',
        'سيدة زايدل، توجّهين الطائرات. على شاشتك أحياناً عشرون نقطة في وقت واحد. كيف يحافظ المرء على هدوئه؟',
      ),
      DialogueLine(
        'Frau Seidel',
        'Indem man nie an Menschen denkt. Klingt kalt, ist aber Pflicht. Für mich sind das Höhen und Geschwindigkeiten. Denke ich an die Familie auf Platz zwölf, mache ich Fehler.',
        'بألّا نفكّر أبداً في الناس. يبدو ذلك بارداً، لكنه واجب. هي عندي ارتفاعات وسرعات. وإذا فكّرت في العائلة في المقعد الثاني عشر أخطأت.',
      ),
      DialogueLine(
        'Moderator',
        'Wie lange kann man das durchhalten?',
        'كم يمكن أن يصمد المرء في ذلك؟',
      ),
      DialogueLine(
        'Frau Seidel',
        'Höchstens zwei Stunden, dann ist Pause Vorschrift, egal wie munter ich mich fühle. Im Pausenraum wird gestrickt, erstaunlich viel sogar. Auch von den Herren. Unser Supervisor macht Socken.',
        'ساعتين على الأكثر، ثم تكون الاستراحة إلزامية مهما أحسست بالنشاط. وفي غرفة الاستراحة يحيكون الصوف، وكثيراً بشكل مدهش. حتى الرجال. مشرفنا يصنع الجوارب.',
      ),
      DialogueLine(
        'Moderator',
        'Hatten Sie schon einmal einen Beinahezusammenstoß?',
        'هل حدث لك أن كادت طائرتان تصطدمان؟',
      ),
      DialogueLine(
        'Frau Seidel',
        'Einmal habe ich zwei Maschinen zu nah aneinander geführt. Passiert ist nichts. Ich habe es selbst gemeldet, bevor jemand gefragt hat. Bei uns wird nicht bestraft, wer einen Fehler zugibt, sondern wer ihn verbirgt. Deswegen ist Fliegen sicher.',
        'قرّبت مرّة طائرتين أكثر من اللازم. لم يحدث شيء. أبلغت عن ذلك بنفسي قبل أن يسأل أحد. عندنا لا يُعاقب من يعترف بخطأ بل من يخفيه. ولهذا الطيران آمن.',
      ),
      DialogueLine(
        'Moderator',
        'Fliegen Sie selbst gern?',
        'هل تحبّين أنت السفر بالطائرة؟',
      ),
      DialogueLine(
        'Frau Seidel',
        'Furchtbar ungern. Man sitzt da und niemand fragt einen. Mein Mann nimmt mir in der Luft regelmäßig die Uhr ab.',
        'أكرهه كثيراً. يجلس المرء ولا يسأله أحد رأيه. وزوجي يأخذ منّي الساعة في الجوّ كل مرّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Mitgefühl mit den Passagieren hilft ihr bei der Arbeit.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation:
            '[[Indem man nie an Menschen denkt]]: لو فكّرت فيهم لأخطأت.',
      ),
      ListeningQuestion(
        'Die Pausen sind unabhängig vom eigenen Befinden festgelegt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[egal wie munter ich mich fühle]]: بعد ساعتين على الأكثر.',
      ),
      ListeningQuestion(
        'Sie hat ihren eigenen Fehler freiwillig mitgeteilt.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation: '[[Ich habe es selbst gemeldet, bevor jemand gefragt hat]]: عندهم يُعاقب من يخفي الخطأ.',
      ),
      ListeningQuestion(
        'Sie möchte demnächst den Beruf wechseln.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا تقول شيئاً عن تغيير المهنة.',
      ),
      ListeningQuestion(
        'Als Passagierin fühlt sie sich besonders sicher.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Furchtbar ungern]]: لأن لا أحد يسألها رأيها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-107',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Einfach Geld verschenken?',
    title: 'نقاش: هل نعطي المال مباشرة للفقراء؟',
    lines: [
      DialogueLine(
        'Frau Wegener',
        'Sabine Wegener, ich sammle seit dreißig Jahren Spenden für Brunnen und Schulen. Dass Sie den Menschen einfach Geld überweisen, ohne Bedingung, hielt ich anfangs für einen Scherz.',
        'زابينه فيغنر، أجمع التبرّعات منذ ثلاثين سنة للآبار والمدارس. وكنت أظنّ في البداية أن تحويلكم المال للناس ببساطة وبلا شرط مزحة.',
      ),
      DialogueLine(
        'Herr Okoro',
        'Chidi Okoro, das höre ich täglich. Wir schicken Familien einmalig tausend Dollar aufs Handy. Zwei von drei kauften als Erstes ein Blechdach. Kein Berater aus Europa hatte je nach dem Dach gefragt.',
        'تشيدي أوكورو، أسمع ذلك كل يوم. نرسل للعائلات مرّة واحدة ألف دولار على الهاتف. اشترت عائلتان من كل ثلاث سقفاً من الصفيح أولاً. ولم يسأل أيّ مستشار من أوروبا يوماً عن السقف.',
      ),
      DialogueLine(
        'Frau Wegener',
        'Und wer vertrinkt es? Verzeihung, aber meine Spender stellen diese Frage, wörtlich.',
        'ومن ينفقه على الخمر؟ عفواً، لكن المتبرّعين عندي يطرحون هذا السؤال حرفياً.',
      ),
      DialogueLine(
        'Herr Okoro',
        'Neunzehn Untersuchungen haben das geprüft. Für Alkohol wurde hinterher nicht mehr ausgegeben, eher etwas weniger. Wer Hoffnung hat, trinkt offenbar nicht mehr als zuvor. Drucken Sie das gern groß auf Ihre Broschüre.',
        'فحصت تسع عشرة دراسة ذلك. لم يُنفق بعدها على الكحول أكثر، بل أقلّ قليلاً. من لديه أمل لا يشرب على ما يبدو أكثر من قبل. اطبعي ذلك بخطّ كبير على كتيّبكم إن أردت.',
      ),
      DialogueLine(
        'Frau Wegener',
        'Das werde ich zitieren. Trotzdem: Tausend Dollar bauen kein Krankenhaus und bilden keine Hebamme aus. Manches kann keine Familie allein kaufen.',
        'سأستشهد بذلك. ومع هذا: ألف دولار لا تبني مستشفى ولا تكوّن قابلة. هناك أشياء لا تستطيع أيّ عائلة أن تشتريها وحدها.',
      ),
      DialogueLine(
        'Herr Okoro',
        'Völlig einverstanden. Straßen, Impfungen, Hebammen, das braucht Sie. Das Dach nicht. Vielleicht sollte sich jedes Projekt zuerst fragen: Ist es besser als das Geld selbst?',
        'موافق تماماً. الطرق والتطعيم والقابلات تحتاج إليكم. أما السقف فلا. ربما على كل مشروع أن يسأل أولاً: هل هو أفضل من المال نفسه؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was dachte Frau Wegener zuerst über das Modell?',
        options: [
          'Es sei zu teuer.',
          'Es sei nicht ernst gemeint.',
          'Es sei bereits bewährt.',
        ],
        answer: 1,
        explanation: '[[hielt ich anfangs für einen Scherz]]: مال بلا شرط.',
      ),
      ListeningQuestion(
        'Was will Herr Okoro mit dem Dach zeigen?',
        options: [
          'Blech ist in Europa billiger.',
          'Die Häuser sind zu klein.',
          'Die Betroffenen kennen ihren Bedarf am besten.',
        ],
        answer: 2,
        explanation: '[[Kein Berater aus Europa hatte je nach dem Dach gefragt]]: اشترته عائلتان من كل ثلاث.',
      ),
      ListeningQuestion(
        'Was ergaben die Untersuchungen zum Alkohol?',
        options: [
          'Der Verdacht ist unbegründet.',
          'Es wurde deutlich mehr getrunken.',
          'Es gibt keine Daten.',
        ],
        answer: 0,
        explanation:
            '[[nicht mehr ausgegeben, eher etwas weniger]]: تسع عشرة دراسة.',
      ),
      ListeningQuestion(
        'Welchen Einwand erhebt Frau Wegener?',
        options: [
          'Die Überweisung ist unsicher.',
          'Die Spender sind dagegen.',
          'Gemeinschaftliche Einrichtungen entstehen so nicht.',
        ],
        answer: 2,
        explanation: '[[bauen kein Krankenhaus und bilden keine Hebamme aus]]: هناك أشياء لا تشتريها عائلة وحدها.',
      ),
      ListeningQuestion(
        'Welchen Maßstab schlägt Herr Okoro vor?',
        options: [
          'Die Zahl der Spender.',
          'Hilfe muss mehr bewirken als bares Geld.',
          'Die Meinung der Berater.',
        ],
        answer: 1,
        explanation: '[[Ist es besser als das Geld selbst]]: على كل مشروع أن يسأل نفسه ذلك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-108',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Die Kunst des Streitens',
    title: 'محاضرة: فنّ الجدال',
    lines: [
      DialogueLine(
        'Rhetoriklehrerin',
        'Guten Abend. Im alten Indien durfte in einem Streitgespräch erst widersprechen, wer den Standpunkt des Gegners so wiedergegeben hatte, dass dieser nickte. Probieren Sie das beim nächsten Familienessen. Es wird sehr still.',
        'مساء الخير. في الهند القديمة لم يكن يحقّ لأحد أن يعارض في مناظرة إلا بعد أن يعرض رأي خصمه بحيث يومئ هذا موافقاً. جرّبوا ذلك في عشاء العائلة القادم. سيسود هدوء كبير.',
      ),
      DialogueLine(
        'Rhetoriklehrerin',
        'Wir pflegen das Gegenteil. Wir greifen die schwächste Fassung einer Meinung an, weil sie so schön umfällt. Fachleute nennen das den Strohmann. Man gewinnt, aber gegen niemanden.',
        'نحن نفعل العكس. نهاجم أضعف صيغة للرأي لأنها تسقط بسهولة جميلة. يسمّي المختصّون ذلك «رجل القشّ». يفوز المرء، لكن على لا أحد.',
      ),
      DialogueLine(
        'Rhetoriklehrerin',
        'Meine Studierenden müssen deshalb Seiten verteidigen, die sie ablehnen. Nach vier Wochen hat kaum jemand seine Überzeugung gewechselt. Gewandelt hat sich der Ton: Aus „die spinnen“ wird „die fürchten etwas, das ich übersehen habe“.',
        'لذلك على طلابي أن يدافعوا عن مواقف يرفضونها. بعد أربعة أسابيع لا يكاد أحد يغيّر قناعته. ما يتغيّر هو النبرة: من «هؤلاء مجانين» إلى «هؤلاء يخافون من شيء لم أنتبه إليه».',
      ),
      DialogueLine(
        'Rhetoriklehrerin',
        'Nicht jeder Streit verdient übrigens diese Mühe. Wer einem anderen das Menschsein abspricht, dem schulde ich keine freundliche Zusammenfassung. Höflichkeit ist ein Werkzeug, kein Selbstzweck.',
        'وليس كل جدال يستحقّ هذا الجهد بالمناسبة. من ينكر على غيره إنسانيته لا أدين له بتلخيص لطيف. الأدب أداة وليس غاية في ذاته.',
      ),
      DialogueLine(
        'Rhetoriklehrerin',
        'Für alles andere gilt: Fragen Sie Ihr Gegenüber, was es umstimmen würde. Lautet die Antwort „gar nichts“, dann essen Sie in Ruhe Ihren Kuchen. Fragen Sie sich dasselbe allerdings vorher selbst.',
        'وفي ما عدا ذلك: اسألوا محاوركم ما الذي قد يغيّر رأيه. وإذا كان الجواب «لا شيء» فكلوا كعكتكم بهدوء. لكن اسألوا أنفسكم السؤال نفسه أولاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Regel galt im alten Indien?',
        options: [
          'Der Ältere durfte beginnen.',
          'Widerspruch war verboten.',
          'Man musste den Gegner zuerst richtig verstehen.',
        ],
        answer: 2,
        explanation: '[[so wiedergegeben hatte, dass dieser nickte]]: بعدها فقط يحقّ له أن يعارض.',
      ),
      ListeningQuestion(
        'Was kritisiert sie am „Strohmann“?',
        options: [
          'Der Sieg ist wertlos.',
          'Er ist zu schwer zu erkennen.',
          'Er macht müde.',
        ],
        answer: 0,
        explanation:
            '[[Man gewinnt, aber gegen niemanden]]: نهاجم أضعف صيغة للرأي.',
      ),
      ListeningQuestion(
        'Was verändert die Übung bei den Studierenden?',
        options: [
          'Ihre politische Meinung.',
          'Ihre Haltung gegenüber Andersdenkenden.',
          'Ihre Aussprache.',
        ],
        answer: 1,
        explanation:
            '[[Gewandelt hat sich der Ton]]: أما القناعة فتبقى غالباً.',
      ),
      ListeningQuestion(
        'Wo endet für sie die Pflicht zur Höflichkeit?',
        options: [
          'Bei langen Gesprächen.',
          'In der Familie.',
          'Wo Menschen herabgewürdigt werden.',
        ],
        answer: 2,
        explanation: '[[Wer einem anderen das Menschsein abspricht]]: لا تدين له بتلخيص لطيف.',
      ),
      ListeningQuestion(
        'Was soll man sich vor einem Streit fragen?',
        options: [
          'Ob man selbst umzustimmen wäre.',
          'Ob es Kuchen gibt.',
          'Ob man lauter sprechen kann.',
        ],
        answer: 0,
        explanation: '[[Fragen Sie sich dasselbe allerdings vorher selbst]]: أي ما الذي قد يغيّر رأيي أنا.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-109',
    levelCode: 'C1',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Podcast: Drei Lieder, die Geschichte machten',
    title: 'بودكاست: ثلاث أغنيات لها تاريخ',
    lines: [
      DialogueLine(
        'Musikjournalist',
        'Hallo bei „Strophe drei“. Die erste Strophe können alle mitsingen, die Geschichte dahinter kennt kaum jemand. Heute drei Lieder aus einer fiktiven Hitparade, deren Schicksale es so ähnlich wirklich gab.',
        'مرحباً في «المقطع الثالث». المقطع الأول يغنّيه الجميع، أما القصّة وراءه فلا يكاد يعرفها أحد. اليوم ثلاث أغنيات من قائمة خيالية حدثت مصائر شبيهة بها في الواقع.',
      ),
      DialogueLine(
        'Musikjournalist',
        '„Komm bald heim“ entstand als Werbung für eine Eisenbahngesellschaft. Dann kam der Krieg, und Soldaten auf beiden Seiten der Front pfiffen dieselbe Melodie. Die Generäle versuchten, sie zu verbieten. Es half nichts, gegen einen Ohrwurm ist jede Armee machtlos.',
        'نشأت «عد إلى البيت قريباً» إعلاناً لشركة قطارات. ثم جاءت الحرب، وصار الجنود على جانبي الجبهة يصفّرون اللحن نفسه. حاول الجنرالات منعه. لم ينفع ذلك، فكل جيش عاجز أمام لحن عالق في الأذن.',
      ),
      DialogueLine(
        'Musikjournalist',
        '„Zwei Zimmer, Küche“ hielt der Sänger selbst für Müll, eine Rückseite, in zwanzig Minuten aufgenommen. Die Mieterbewegung machte daraus ihre Hymne. Vierzig Jahre lang musste er es jeden Abend singen. In seinem Testament untersagte er, es auf der Beerdigung zu spielen.',
        'أما «غرفتان ومطبخ» فكان المغنّي نفسه يعدّها نفاية، وجهاً ثانياً لأسطوانة سُجّل في عشرين دقيقة. جعلت منها حركة المستأجرين نشيدها. وظلّ أربعين سنة مضطرّاً إلى غنائها كل مساء. ومنع في وصيّته تشغيلها في جنازته.',
      ),
      DialogueLine(
        'Musikjournalist',
        'Bei „Marie im Regen“ stritten drei Erben dreißig Jahre lang vor Gericht, wer die Melodie erfunden habe. Schließlich fand ein Student sie in einem Kirchenbuch von 1712. Sie gehört also allen. Die Anwälte hatten bis dahin mehr verdient als sämtliche Musiker.',
        'وفي «ماري تحت المطر» تنازع ثلاثة ورثة أمام المحاكم ثلاثين سنة على من اخترع اللحن. ثم وجده طالب في كتاب كنيسة من سنة 1712. فهو إذن ملك للجميع. وكان المحامون قد كسبوا حتى ذلك الوقت أكثر من كل الموسيقيين.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Der Interpret mochte sein eigenes Lied nicht.',
        options: ['Komm bald heim', 'Zwei Zimmer, Küche', 'Marie im Regen'],
        answer: 1,
        explanation:
            '[[hielt der Sänger selbst für Müll]]: ومنع تشغيلها في جنازته.',
      ),
      ListeningQuestion(
        'Das Lied hatte ursprünglich einen geschäftlichen Zweck.',
        options: ['Komm bald heim', 'Zwei Zimmer, Küche', 'Marie im Regen'],
        answer: 0,
        explanation: '[[entstand als Werbung für eine Eisenbahngesellschaft]]: ثم غنّاه الجنود.',
      ),
      ListeningQuestion(
        'Die Frage nach dem Urheber beschäftigte die Justiz.',
        options: ['Komm bald heim', 'Zwei Zimmer, Küche', 'Marie im Regen'],
        answer: 2,
        explanation: '[[stritten drei Erben dreißig Jahre lang vor Gericht]]: كسب المحامون الكثير.',
      ),
      ListeningQuestion(
        'Das Lied verband verfeindete Menschen.',
        options: ['Komm bald heim', 'Zwei Zimmer, Küche', 'Marie im Regen'],
        answer: 0,
        explanation: '[[Soldaten auf beiden Seiten der Front pfiffen dieselbe Melodie]]: رغم محاولة منعه.',
      ),
      ListeningQuestion(
        'Die Melodie ist viel älter als angenommen.',
        options: ['Komm bald heim', 'Zwei Zimmer, Küche', 'Marie im Regen'],
        answer: 2,
        explanation: '[[in einem Kirchenbuch von 1712]]: لذلك هو ملك للجميع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-110',
    levelCode: 'C1',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Interview mit einer Parfümeurin',
    title: 'مقابلة مع صانعة عطور',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Delacroix, Sie erfinden Düfte. Kann man Gerüche lernen wie Vokabeln?',
        'سيدة دولاكروا، تبتكرين العطور. هل يمكن تعلّم الروائح كالمفردات؟',
      ),
      DialogueLine(
        'Frau Delacroix',
        'Genau so. In der Ausbildung bekommt man täglich zehn Fläschchen, am Ende kennt man dreitausend. Der Trick ist, jedem ein eigenes Bild zu geben. Vetiver ist für mich der Keller meiner Tante nach einem Gewitter.',
        'بالضبط هكذا. في التكوين يحصل المرء كل يوم على عشر قوارير صغيرة، وفي النهاية يعرف ثلاثة آلاف. الحيلة أن نعطي كل رائحة صورة خاصّة. نجيل الهند عندي هو قبو عمّتي بعد عاصفة.',
      ),
      DialogueLine(
        'Moderator',
        'Woher kommen Ihre Aufträge?',
        'من أين تأتي طلباتك؟',
      ),
      DialogueLine(
        'Frau Delacroix',
        'Parfüm macht nur ein Drittel aus. Der Rest ist Waschmittel, ein Museum, neulich ein Autohersteller. Neuwagen riechen übrigens nicht neu, weil sie neu sind. Diesen Geruch habe unter anderem ich gemischt.',
        'العطور لا تشكّل إلا الثلث. والباقي مساحيق غسيل ومتحف ومؤخّراً صانع سيارات. وبالمناسبة لا تفوح من السيارات الجديدة رائحة الجديد لأنها جديدة. أنا من بين من خلطوا هذه الرائحة.',
      ),
      DialogueLine(
        'Moderator',
        'Gab es einen Duft, an dem Sie gescheitert sind?',
        'هل هناك رائحة فشلت فيها؟',
      ),
      DialogueLine(
        'Frau Delacroix',
        'Ein Witwer bat mich um den Geruch seiner Frau, nach dem Schal, der ihm blieb. Chemisch war es fast perfekt. Er roch daran und sagte höflich: „Das ist der Schal.“ Da habe ich verstanden, wo mein Beruf aufhört.',
        'طلب منّي أرمل رائحة زوجته انطلاقاً من الوشاح الذي بقي له. كيميائياً كانت شبه كاملة. شمّها وقال بأدب: «هذا هو الوشاح». عندها فهمت أين تنتهي مهنتي.',
      ),
      DialogueLine(
        'Moderator',
        'Tragen Sie privat Parfüm?',
        'هل تضعين عطراً في حياتك الخاصّة؟',
      ),
      DialogueLine(
        'Frau Delacroix',
        'Nie, das wäre wie Musik im Büro eines Dirigenten. Ich rieche nach Seife, und zwar nach einer, die ich nicht gemacht habe.',
        'أبداً، سيكون ذلك كالموسيقى في مكتب قائد أوركسترا. رائحتي رائحة صابون، وهو صابون لم أصنعه أنا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Sie verknüpft Gerüche mit persönlichen Bildern.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[jedem ein eigenes Bild zu geben]]: مثل قبو عمّتها بعد عاصفة.',
      ),
      ListeningQuestion(
        'Ihr Hauptgeschäft ist teures Parfüm.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Parfüm macht nur ein Drittel aus]]: والباقي مساحيق غسيل وسيارات.',
      ),
      ListeningQuestion(
        'Der typische Geruch neuer Autos ist zum Teil künstlich.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 0,
        explanation:
            '[[Diesen Geruch habe unter anderem ich gemischt]]: لصانع سيارات.',
      ),
      ListeningQuestion(
        'Der Witwer verlangte sein Geld zurück.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 2,
        explanation: 'لا يُذكر المال في هذه القصّة.',
      ),
      ListeningQuestion(
        'Bei der Arbeit und zu Hause trägt sie eigene Düfte.',
        options: ['Stimmt', 'Stimmt nicht', 'Dazu wird nichts gesagt'],
        answer: 1,
        explanation: '[[Ich rieche nach Seife]]: صابون لم تصنعه هي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-111',
    levelCode: 'C1',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Lügen am Krankenbett',
    title: 'نقاش: قول الحقيقة للمريض',
    lines: [
      DialogueLine(
        'Frau Dr. Ostermann',
        'Birgit Ostermann, Krebsärztin. Als ich anfing, sagte man den Angehörigen die Wahrheit und den Kranken „Das wird schon“. Heute ist es gesetzlich umgekehrt. Ich halte das für einen großen Fortschritt.',
        'بيرغيت أوسترمان، طبيبة أورام. عندما بدأت كانوا يقولون الحقيقة للأقارب، وللمرضى «سيكون كل شيء بخير». واليوم صار الأمر قانونياً بالعكس. وأعدّ ذلك تقدّماً كبيراً.',
      ),
      DialogueLine(
        'Herr Kaya',
        'Selim Kaya, Krankenpfleger. Meistens sehe ich das genauso. Mein Großvater allerdings hat uns gebeten: „Sagt mir nichts, ich merke es schon.“ Der Arzt hat ihm trotzdem jede Zahl vorgelesen. Er hat danach kaum noch gesprochen.',
        'سليم كايا، ممرّض. أرى الأمر كذلك غالباً. لكن جدّي طلب منّا: «لا تقولوا لي شيئاً، فأنا ألاحظ ذلك». ومع هذا قرأ له الطبيب كل رقم. وبعدها لم يعد يتكلّم إلا نادراً.',
      ),
      DialogueLine(
        'Frau Dr. Ostermann',
        'Das war falsch, und zwar auch rechtlich. Jeder darf auf Aufklärung verzichten. Nur muss er es selbst äußern, nicht der Sohn auf dem Flur.',
        'كان ذلك خطأ، وقانونياً أيضاً. لكل شخص أن يتنازل عن المعلومات. لكن عليه أن يعبّر عن ذلك بنفسه، لا الابن في الممرّ.',
      ),
      DialogueLine(
        'Herr Kaya',
        'Auf dem Flur spielt sich das meiste ab. Manche Familien schützen den Kranken so sehr, dass er allein ist mit dem, was er ahnt. Er schützt nämlich seinerseits die Familie.',
        'أغلب الأمور تحدث في الممرّ. بعض العائلات تحمي المريض إلى درجة أن يبقى وحيداً مع ما يشعر به. فهو بدوره يحمي العائلة.',
      ),
      DialogueLine(
        'Frau Dr. Ostermann',
        'Ein trauriges Theater, alle kennen das Stück. Ich beginne inzwischen immer mit derselben Frage: „Was wissen Sie schon, und was möchten Sie heute wissen?“ Das wichtigste Wort ist „heute“.',
        'مسرح حزين والجميع يعرف المسرحية. صرت أبدأ دائماً بالسؤال نفسه: «ماذا تعرف، وماذا تودّ أن تعرف اليوم؟». والكلمة المهمّة هي «اليوم».',
      ),
      DialogueLine(
        'Herr Kaya',
        'Mit diesem Satz hätte mein Großvater noch geredet. Ich nehme ihn mit auf meine Station.',
        'بهذه الجملة كان جدّي سيظلّ يتكلّم. سآخذها معي إلى قسمي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Entwicklung begrüßt Frau Ostermann?',
        options: [
          'Angehörige erfahren alles zuerst.',
          'Kranke werden heute selbst informiert.',
          'Ärzte sprechen weniger.',
        ],
        answer: 1,
        explanation: '[[Heute ist es gesetzlich umgekehrt]]: كانت الحقيقة تُقال للأقارب.',
      ),
      ListeningQuestion(
        'Was ging bei Herrn Kayas Großvater schief?',
        options: [
          'Er bekam falsche Zahlen.',
          'Die Familie verschwieg ihm alles.',
          'Sein Wunsch wurde nicht beachtet.',
        ],
        answer: 2,
        explanation: '[[Der Arzt hat ihm trotzdem jede Zahl vorgelesen]]: مع أنه لم يرد أن يعرف.',
      ),
      ListeningQuestion(
        'Welche Voraussetzung gilt für den Verzicht?',
        options: [
          'Der Patient muss ihn selbst erklären.',
          'Der Sohn muss unterschreiben.',
          'Ein Gericht muss zustimmen.',
        ],
        answer: 0,
        explanation: '[[Nur muss er es selbst äußern]]: لا الابن في الممرّ.',
      ),
      ListeningQuestion(
        'Welche Folge hat das gegenseitige Schonen?',
        options: [
          'Die Behandlung dauert länger.',
          'Die Ärzte sind verärgert.',
          'Der Kranke bleibt mit seiner Angst allein.',
        ],
        answer: 2,
        explanation: '[[dass er allein ist mit dem, was er ahnt]]: وهو أيضاً يحمي العائلة.',
      ),
      ListeningQuestion(
        'Warum ist das Wort „heute“ wichtig?',
        options: [
          'Die Zeit des Arztes ist knapp.',
          'Der Patient bestimmt Tempo und Umfang.',
          'Morgen gelten andere Gesetze.',
        ],
        answer: 1,
        explanation:
            '[[was möchten Sie heute wissen]]: يمكنه أن يسأل عن الباقي لاحقاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-c1-112',
    levelCode: 'C1',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vorlesung: Was eine gute Frage ausmacht',
    title: 'محاضرة: ما الذي يجعل السؤال جيداً؟',
    lines: [
      DialogueLine(
        'Philosoph',
        'Meine Damen und Herren, ein vierjähriges Kind stellt rund dreihundert Fragen am Tag. Mit elf sind es noch ein paar, im Büro fast keine mehr. Irgendwo unterwegs haben wir gelernt, dass Fragen verrät, was man nicht weiß.',
        'سيداتي سادتي، يطرح طفل في الرابعة حوالي ثلاثمئة سؤال في اليوم. وفي الحادية عشرة يبقى منها القليل، وفي المكتب لا يكاد يبقى شيء. في مكان ما على الطريق تعلّمنا أن السؤال يكشف ما لا نعرفه.',
      ),
      DialogueLine(
        'Philosoph',
        'Dabei beginnt jede Wissenschaft mit Unwissen, das sich traut. Ein Junge fragte, wie es wäre, auf einem Lichtstrahl zu reiten. Lehrer hätten das als Träumerei abgetan. Zehn Jahre später stand die Physik Kopf.',
        'مع أن كل علم يبدأ بجهل يتجرّأ. سأل صبي كيف سيكون الأمر لو ركب شعاع ضوء. ربما كان المعلّمون سيعدّون ذلك أحلام يقظة. وبعد عشر سنوات انقلبت الفيزياء رأساً على عقب.',
      ),
      DialogueLine(
        'Philosoph',
        'Schlechte Fragen erkennt man daran, dass sie die Antwort schon enthalten. „Finden Sie nicht auch …“ ist keine Frage, sondern ein Schubs. Gute Fragen dagegen machen den Fragenden angreifbar, denn er könnte überrascht werden.',
        'تُعرف الأسئلة السيّئة بأنها تحتوي على الجواب. «ألا ترى أنت أيضاً…» ليس سؤالاً بل دفعة. أما الأسئلة الجيّدة فتجعل السائل معرّضاً، إذ قد يُفاجأ.',
      ),
      DialogueLine(
        'Philosoph',
        'Neuerdings beantworten Maschinen alles, sofort und fließend. Mancher schließt daraus, Fragen sei nun überflüssig. Ich behaupte das Gegenteil: Wo Antworten nichts mehr kosten, liegt der ganze Wert in der Frage.',
        'وصارت الآلات اليوم تجيب عن كل شيء فوراً وبطلاقة. ويستنتج بعضهم أن السؤال لم يعد ضرورياً. وأنا أقول العكس: حيث لا يعود الجواب يكلّف شيئاً تكمن القيمة كلها في السؤال.',
      ),
      DialogueLine(
        'Philosoph',
        'Zum Abschied eine Hausaufgabe, die letzte dieses Semesters. Stellen Sie heute jemandem, den Sie lange kennen, eine Frage, deren Antwort Sie wirklich nicht wissen. Und dann das Schwerste: Lassen Sie ihn ausreden.',
        'وفي الوداع واجب منزلي، هو الأخير في هذا الفصل. اطرحوا اليوم على شخص تعرفونه منذ زمن سؤالاً لا تعرفون جوابه حقّاً. ثم الأصعب: دعوه يكمل كلامه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum fragen Erwachsene so selten?',
        options: [
          'Sie wissen genug.',
          'Sie haben keine Zeit.',
          'Sie wollen Unwissen nicht zeigen.',
        ],
        answer: 2,
        explanation: '[[dass Fragen verrät, was man nicht weiß]]: تعلّمنا ذلك في الطريق.',
      ),
      ListeningQuestion(
        'Was zeigt das Beispiel mit dem Lichtstrahl?',
        options: [
          'Scheinbar naive Fragen können viel bewirken.',
          'Lehrer erkennen Talente sofort.',
          'Physik ist schwer verständlich.',
        ],
        answer: 0,
        explanation: '[[Zehn Jahre später stand die Physik Kopf]]: بدا السؤال مثل حلم يقظة.',
      ),
      ListeningQuestion(
        'Woran erkennt man eine schlechte Frage?',
        options: [
          'Sie ist zu lang.',
          'Sie gibt die Meinung bereits vor.',
          'Sie ist unhöflich.',
        ],
        answer: 1,
        explanation: '[[dass sie die Antwort schon enthalten]]: مثل «ألا ترى أنت أيضاً».',
      ),
      ListeningQuestion(
        'Was folgert er aus den antwortenden Maschinen?',
        options: [
          'Lernen lohnt sich nicht mehr.',
          'Antworten werden teurer.',
          'Gute Fragen werden wichtiger.',
        ],
        answer: 2,
        explanation: '[[liegt der ganze Wert in der Frage]]: لأن الجواب لم يعد يكلّف شيئاً.',
      ),
      ListeningQuestion(
        'Was hält er bei der Hausaufgabe für besonders schwer?',
        options: [
          'Eine Frage zu finden.',
          'Einen Freund zu besuchen.',
          'Wirklich zuzuhören.',
        ],
        answer: 2,
        explanation:
            '[[Lassen Sie ihn ausreden]]: [[ausreden]] هنا يعني أن يكمل كلامه.',
      ),
    ],
  ),
];

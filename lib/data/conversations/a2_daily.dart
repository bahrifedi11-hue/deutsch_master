import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// مواضيع A2 متاع كل نهار (وحدة A2 برك): مع الـ12 الأوائل، موضوع لكل نهار
/// من الـ70 متاع المستوى (`docs/daily_content_plan.md`).
const a2DailyConversations = [
  ConversationTopic(
    id: 'conv-a2-moving-day',
    titleGerman: 'Der Umzug',
    title: 'الانتقال إلى مسكن جديد',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Jana',
            'Sami, wann ziehst du eigentlich um?',
            'سامي، متى تنتقل بالضبط؟',
          ),
          DialogueLine(
            'Sami',
            'Am Samstag. Kannst du mir vielleicht helfen?',
            'يوم السبت. هل يمكنك أن تساعديني؟',
          ),
          DialogueLine(
            'Jana',
            'Klar! Soll ich mein Auto mitbringen?',
            'بالطبع! هل أُحضر سيارتي؟',
          ),
          DialogueLine(
            'Sami',
            'Das wäre super, weil ich viele Kartons habe.',
            'سيكون ذلك رائعاً لأن عندي كراتين كثيرة.',
          ),
          DialogueLine(
            'Jana',
            'Und wer trägt den schweren Schrank?',
            'ومن سيحمل الخزانة الثقيلة؟',
          ),
          DialogueLine(
            'Sami',
            'Mein Bruder und zwei Kollegen kommen auch. Danach gibt es Pizza!',
            'سيأتي أخي وزميلان أيضاً. وبعدها نأكل البيتزا!',
          ),
        ],
        phrases: [
          Phrase('In zwei Wochen ziehen wir um.', 'سننتقل بعد أسبوعين.'),
          Phrase(
            'Ich muss noch die Kartons packen.',
            'ما زال عليّ أن أملأ الكراتين.',
          ),
          Phrase(
            'Die neue Wohnung ist heller als die alte.',
            'الشقّة الجديدة أكثر ضوءاً من القديمة.',
          ),
          Phrase(
            'Wir haben einen Transporter gemietet.',
            'استأجرنا سيارة نقل.',
          ),
          Phrase(
            'Stell die Kiste bitte ins Wohnzimmer.',
            'ضع الصندوق في غرفة الجلوس من فضلك.',
          ),
          Phrase('Vorsicht, da sind Gläser drin!', 'انتبه، فيها أكواب!'),
          Phrase(
            'Ich habe meine neue Adresse schon gemeldet.',
            'أبلغت عن عنواني الجديد.',
          ),
          Phrase(
            'Der Umzug hat den ganzen Tag gedauert.',
            'استغرق الانتقال اليوم كله.',
          ),
          Phrase(
            'Die alte Wohnung müssen wir noch putzen.',
            'ما زال علينا أن ننظّف الشقّة القديمة.',
          ),
          Phrase(
            'Vielen Dank, ohne euch schaffe ich das nicht.',
            'شكراً جزيلاً، لا أستطيع ذلك من دونكم.',
          ),
        ],
        questions: [
          Phrase(
            'Wie oft bist du schon umgezogen?',
            'كم مرّة انتقلت من مسكن إلى آخر؟',
          ),
          Phrase(
            'Warum ziehen Menschen in eine andere Stadt?',
            'لماذا ينتقل الناس إلى مدينة أخرى؟',
          ),
          Phrase(
            'Was packst du beim Umzug zuerst ein?',
            'ما أوّل شيء تحزمه عند الانتقال؟',
          ),
          Phrase(
            'Wem hast du schon einmal beim Umzug geholfen?',
            'من ساعدت مرّة في الانتقال؟',
          ),
          Phrase(
            'Möchtest du lieber in der Stadt oder auf dem Land leben?',
            'هل تفضّل أن تعيش في المدينة أم في الريف؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-noisy-neighbour',
    titleGerman: 'Lärm im Haus',
    title: 'الضجيج في المبنى',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Frau Ott',
            'Guten Tag. Gestern Abend war es bei Ihnen sehr laut.',
            'مرحباً. كان الصوت عندكم مساء أمس مرتفعاً جداً.',
          ),
          DialogueLine(
            'Karim',
            'Oh, das tut mir leid. Wir haben Geburtstag gefeiert.',
            'أوه، أنا آسف. احتفلنا بعيد ميلاد.',
          ),
          DialogueLine(
            'Frau Ott',
            'Ich konnte bis ein Uhr nicht schlafen.',
            'لم أستطع أن أنام حتى الواحدة.',
          ),
          DialogueLine(
            'Karim',
            'Das verstehe ich. Nächstes Mal machen wir die Musik früher leiser.',
            'أتفهّم ذلك. في المرّة القادمة سنخفض الموسيقى أبكر.',
          ),
          DialogueLine(
            'Frau Ott',
            'Danke. Sagen Sie mir vorher einfach Bescheid.',
            'شكراً. أخبرني قبل ذلك فقط.',
          ),
          DialogueLine(
            'Karim',
            'Gern. Und beim nächsten Fest sind Sie auch eingeladen!',
            'بكل سرور. وأنت مدعوّة أيضاً إلى الحفل القادم!',
          ),
        ],
        phrases: [
          Phrase(
            'Ab zweiundzwanzig Uhr muss es ruhig sein.',
            'يجب أن يسود الهدوء ابتداءً من العاشرة ليلاً.',
          ),
          Phrase(
            'Können Sie bitte die Musik leiser machen?',
            'هل يمكنك أن تخفض الموسيقى من فضلك؟',
          ),
          Phrase(
            'Mein Baby kann bei dem Lärm nicht schlafen.',
            'لا يستطيع طفلي أن ينام في هذا الضجيج.',
          ),
          Phrase('Entschuldigen Sie bitte die Störung.', 'أعتذر عن الإزعاج.'),
          Phrase(
            'Der Hund von oben bellt den ganzen Tag.',
            'كلب الجيران في الأعلى ينبح طوال اليوم.',
          ),
          Phrase(
            'Haben Sie schon mit dem Hausmeister gesprochen?',
            'هل تكلّمت مع حارس المبنى؟',
          ),
          Phrase(
            'Am Sonntag darf man hier nicht bohren.',
            'لا يُسمح هنا باستعمال المثقاب يوم الأحد.',
          ),
          Phrase(
            'Ich wollte Sie wirklich nicht stören.',
            'لم أرد حقاً أن أزعجكم.',
          ),
          Phrase('Das kommt nicht wieder vor.', 'لن يتكرّر ذلك.'),
          Phrase(
            'Mit den Leuten unter mir verstehe ich mich gut.',
            'علاقتي جيّدة بمن يسكنون تحتي.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Geräusche stören dich am meisten?',
            'ما الأصوات التي تزعجك أكثر؟',
          ),
          Phrase(
            'Was machst du, wenn es nachts laut ist?',
            'ماذا تفعل عندما يكون هناك ضجيج ليلاً؟',
          ),
          Phrase(
            'Welche Regeln gibt es in deinem Haus?',
            'ما القواعد في المبنى الذي تسكنه؟',
          ),
          Phrase(
            'Hast du dich schon einmal bei jemandem beschwert?',
            'هل اشتكيت من قبل لأحد؟',
          ),
          Phrase(
            'Wie laut darf Musik in einer Wohnung sein?',
            'إلى أيّ حدّ يجوز أن ترتفع الموسيقى في الشقّة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-recycling',
    titleGerman: 'Müll trennen',
    title: 'فرز النفايات',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Hausmeister',
            'Halt! Die Flasche gehört nicht in diese Tonne.',
            'انتظري! القنّينة لا توضع في هذه الحاوية.',
          ),
          DialogueLine(
            'Lina',
            'Ach so? Ich wohne erst seit zwei Wochen hier.',
            'حقاً؟ أسكن هنا منذ أسبوعين فقط.',
          ),
          DialogueLine(
            'Hausmeister',
            'Kein Problem. Papier kommt in die blaue Tonne.',
            'لا مشكلة. الورق في الحاوية الزرقاء.',
          ),
          DialogueLine(
            'Lina',
            'Und wohin werfe ich die Bananenschalen?',
            'وأين أرمي قشور الموز؟',
          ),
          DialogueLine(
            'Hausmeister',
            'In die braune. Glas bringen Sie bitte zum Container an der Ecke.',
            'في البنّية. أمّا الزجاج فخذيه إلى الحاوية عند الزاوية.',
          ),
          DialogueLine(
            'Lina',
            'Danke, jetzt weiß ich Bescheid.',
            'شكراً، الآن أصبحت أعرف.',
          ),
        ],
        phrases: [
          Phrase(
            'Bei uns zu Hause trennen wir den Müll.',
            'نفرز النفايات في بيتنا.',
          ),
          Phrase(
            'Der Restmüll wird dienstags abgeholt.',
            'تُجمع بقية النفايات يوم الثلاثاء.',
          ),
          Phrase(
            'Für diese Flasche bekommt man Pfand zurück.',
            'يسترجع المرء ثمن الرهن على هذه القنّينة.',
          ),
          Phrase(
            'Alte Batterien darf man nicht in den Müll werfen.',
            'لا يجوز رمي البطاريات القديمة في النفايات.',
          ),
          Phrase(
            'Ich nehme immer meine eigene Tasche mit.',
            'آخذ معي دائماً كيسي الخاص.',
          ),
          Phrase(
            'Plastik kommt in den gelben Sack.',
            'البلاستيك في الكيس الأصفر.',
          ),
          Phrase(
            'Der Automat steht neben dem Eingang vom Supermarkt.',
            'الآلة بجانب مدخل السوبرماركت.',
          ),
          Phrase(
            'Wir kaufen weniger Dinge aus Plastik.',
            'نشتري أشياء بلاستيكية أقل.',
          ),
          Phrase('Das kann man noch reparieren.', 'ما زال يمكن إصلاح هذا.'),
          Phrase('Die Tonne ist schon voll.', 'الحاوية امتلأت.'),
        ],
        questions: [
          Phrase(
            'Trennt man in deiner Heimat den Müll?',
            'هل تُفرز النفايات في بلدك؟',
          ),
          Phrase('Was wirfst du zu oft weg?', 'ما الذي ترميه أكثر مما ينبغي؟'),
          Phrase(
            'Wie kann man weniger Plastik benutzen?',
            'كيف يمكن تقليل استعمال البلاستيك؟',
          ),
          Phrase(
            'Wer bringt bei euch den Müll nach unten?',
            'من ينزل النفايات عندكم؟',
          ),
          Phrase(
            'Was machst du mit alten Kleidern?',
            'ماذا تفعل بالملابس القديمة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-online-shopping',
    titleGerman: 'Online einkaufen',
    title: 'التسوّق عبر الإنترنت',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Britta',
            'Du schaust so böse. Was ist passiert?',
            'تبدو غاضباً. ماذا حدث؟',
          ),
          DialogueLine(
            'Adel',
            'Ich habe eine Hose bestellt, aber sie ist viel zu kurz.',
            'طلبت سروالاً لكنه قصير جداً.',
          ),
          DialogueLine(
            'Britta',
            'Schick sie doch einfach zurück.',
            'أعدها إذن ببساطة.',
          ),
          DialogueLine(
            'Adel',
            'Kostet das nicht extra?',
            'ألا يكلّف ذلك مبلغاً إضافياً؟',
          ),
          DialogueLine(
            'Britta',
            'Meistens nicht. Du hast vierzehn Tage Zeit.',
            'في الغالب لا. عندك أربعة عشر يوماً.',
          ),
          DialogueLine(
            'Adel',
            'Dann bringe ich das Paket morgen zur Post.',
            'سآخذ الطرد غداً إلى البريد إذن.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich kaufe Kleidung lieber im Geschäft.',
            'أفضّل شراء الملابس من المتجر.',
          ),
          Phrase(
            'Die Lieferung dauert drei bis fünf Tage.',
            'يستغرق التوصيل من ثلاثة إلى خمسة أيام.',
          ),
          Phrase(
            'Ich warte seit einer Woche auf mein Paket.',
            'أنتظر طردي منذ أسبوع.',
          ),
          Phrase(
            'Im Internet sind die Preise oft niedriger.',
            'الأسعار على الإنترنت أقل في كثير من الأحيان.',
          ),
          Phrase('Ich habe die falsche Größe gewählt.', 'اخترت المقاس الخطأ.'),
          Phrase('Wo finde ich die Bestellnummer?', 'أين أجد رقم الطلب؟'),
          Phrase(
            'Bekomme ich dann mein Geld zurück?',
            'هل أسترجع نقودي بعد ذلك؟',
          ),
          Phrase(
            'Vor dem Kauf lese ich immer die Bewertungen.',
            'أقرأ دائماً التقييمات قبل الشراء.',
          ),
          Phrase(
            'Die Farbe sieht auf dem Foto anders aus.',
            'يبدو اللون مختلفاً في الصورة.',
          ),
          Phrase(
            'Der Fahrer hat das Paket beim Nachbarn abgegeben.',
            'سلّم السائق الطرد إلى الجار.',
          ),
        ],
        questions: [
          Phrase(
            'Was hast du zuletzt im Internet bestellt?',
            'ما آخر شيء طلبته عبر الإنترنت؟',
          ),
          Phrase(
            'Welche Dinge kaufst du nie online?',
            'ما الأشياء التي لا تشتريها أبداً عبر الإنترنت؟',
          ),
          Phrase(
            'Welche Vorteile haben kleine Geschäfte?',
            'ما مزايا المتاجر الصغيرة؟',
          ),
          Phrase(
            'Hattest du schon einmal Ärger mit einer Bestellung?',
            'هل واجهت من قبل مشكلة مع طلب؟',
          ),
          Phrase(
            'Wie bezahlst du am liebsten im Internet?',
            'كيف تفضّل أن تدفع عبر الإنترنت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-complaint-restaurant',
    titleGerman: 'Eine Beschwerde im Restaurant',
    title: 'شكوى في المطعم',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine('Kellner', 'Schmeckt es Ihnen?', 'هل يعجبك الطعام؟'),
          DialogueLine(
            'Hanna',
            'Leider nicht. Die Suppe ist kalt.',
            'للأسف لا. الحساء بارد.',
          ),
          DialogueLine(
            'Kellner',
            'Oh, das tut mir leid. Ich bringe Ihnen sofort eine neue.',
            'أوه، آسف. سأحضر لك حساء آخر في الحال.',
          ),
          DialogueLine(
            'Hanna',
            'Und ich habe Wasser ohne Kohlensäure bestellt.',
            'وكنت طلبت ماءً غير غازي.',
          ),
          DialogueLine(
            'Kellner',
            'Entschuldigung, da habe ich etwas verwechselt. Der Nachtisch geht aufs Haus.',
            'عذراً، اختلط عليّ الأمر. التحلية على حسابنا.',
          ),
          DialogueLine(
            'Hanna',
            'Das ist nett von Ihnen, vielen Dank.',
            'هذا لطف منك، شكراً جزيلاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich warte schon seit einer halben Stunde.',
            'أنتظر منذ نصف ساعة.',
          ),
          Phrase('Dieses Gericht ist nicht für uns.', 'هذا الطبق ليس لنا.'),
          Phrase(
            'Das Fleisch ist innen noch roh.',
            'ما زال اللحم نيئاً من الداخل.',
          ),
          Phrase(
            'Die Nudeln sind mir zu salzig.',
            'المعكرونة مالحة جداً بالنسبة إليّ.',
          ),
          Phrase(
            'Könnte ich bitte ein sauberes Messer bekommen?',
            'هل يمكن أن أحصل على سكّين نظيف من فضلك؟',
          ),
          Phrase(
            'Ich glaube, die Rechnung stimmt nicht.',
            'أظنّ أن الحساب غير صحيح.',
          ),
          Phrase('Wir hatten nur zwei Getränke.', 'أخذنا مشروبين فقط.'),
          Phrase(
            'Der Service war heute leider langsam.',
            'كانت الخدمة اليوم بطيئة للأسف.',
          ),
          Phrase(
            'Darf ich bitte mit dem Chef sprechen?',
            'هل يمكنني أن أتكلّم مع المدير من فضلك؟',
          ),
          Phrase(
            'Sonst war alles sehr lecker.',
            'ما عدا ذلك كان كل شيء لذيذاً جداً.',
          ),
        ],
        questions: [
          Phrase(
            'Was machst du, wenn dein Essen kalt ist?',
            'ماذا تفعل إذا كان طعامك بارداً؟',
          ),
          Phrase(
            'Welches Restaurant kannst du empfehlen?',
            'أيّ مطعم تنصح به؟',
          ),
          Phrase(
            'Wie viel Trinkgeld gibt man bei euch?',
            'كم يُعطى بقشيشاً عندكم؟',
          ),
          Phrase(
            'Fällt es dir schwer, dich zu beschweren?',
            'هل يصعب عليك أن تشتكي؟',
          ),
          Phrase(
            'Was ist dir in einem Restaurant am wichtigsten?',
            'ما الأهم بالنسبة إليك في المطعم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-sick-leave',
    titleGerman: 'Sich krankmelden',
    title: 'الإبلاغ عن المرض في العمل',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Chefin',
            'Firma Kern, Schubert, guten Morgen.',
            'شركة كيرن، معك شوبرت، صباح الخير.',
          ),
          DialogueLine(
            'Omar',
            'Guten Morgen, Frau Schubert. Ich kann heute leider nicht kommen, weil ich Fieber habe.',
            'صباح الخير سيدة شوبرت. لا أستطيع أن آتي اليوم للأسف لأن عندي حمّى.',
          ),
          DialogueLine(
            'Chefin',
            'Oje! Waren Sie schon beim Arzt?',
            'يا للأسف! هل ذهبت إلى الطبيب؟',
          ),
          DialogueLine(
            'Omar',
            'Noch nicht. Ich habe um elf einen Termin.',
            'ليس بعد. عندي موعد في الحادية عشرة.',
          ),
          DialogueLine(
            'Chefin',
            'Dann sagen Sie mir danach bitte, wie lange Sie fehlen.',
            'أخبرني بعد ذلك إذن كم ستغيب.',
          ),
          DialogueLine(
            'Omar',
            'Mache ich. Der Bericht für Herrn Wolf liegt auf meinem Tisch.',
            'سأفعل. التقرير للسيد فولف على مكتبي.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich muss mich heute krankmelden.',
            'يجب أن أبلغ اليوم أنني مريض.',
          ),
          Phrase(
            'Seit gestern Abend habe ich starke Halsschmerzen.',
            'عندي منذ مساء أمس ألم شديد في الحلق.',
          ),
          Phrase(
            'Der Arzt hat mich bis Freitag krankgeschrieben.',
            'أعطاني الطبيب إجازة مرضية حتى يوم الجمعة.',
          ),
          Phrase(
            'Ich schicke Ihnen eine E-Mail mit den wichtigsten Informationen.',
            'سأرسل إليكم بريداً إلكترونياً فيه أهم المعلومات.',
          ),
          Phrase(
            'Kann mich heute jemand vertreten?',
            'هل يستطيع أحد أن ينوب عني اليوم؟',
          ),
          Phrase(
            'Ich wünsche Ihnen gute Besserung.',
            'أتمنّى لك الشفاء العاجل.',
          ),
          Phrase(
            'Mir geht es schon ein bisschen besser.',
            'أصبحت أحسن قليلاً.',
          ),
          Phrase(
            'Am Montag bin ich wieder im Büro.',
            'سأعود إلى المكتب يوم الاثنين.',
          ),
          Phrase(
            'Mein Kind ist krank und ich muss zu Hause bleiben.',
            'طفلي مريض ويجب أن أبقى في البيت.',
          ),
          Phrase(
            'Bitte sagen Sie den Termin mit dem Kunden ab.',
            'ألغوا الموعد مع الزبون من فضلكم.',
          ),
        ],
        questions: [
          Phrase('Wann warst du das letzte Mal krank?', 'متى مرضت آخر مرّة؟'),
          Phrase(
            'Was hilft dir gegen eine Erkältung?',
            'ما الذي يفيدك ضدّ الزكام؟',
          ),
          Phrase(
            'Gehst du auch mit Husten zur Arbeit?',
            'هل تذهب إلى العمل وأنت تسعل؟',
          ),
          Phrase(
            'Wen rufst du an, wenn du krank bist?',
            'بمن تتّصل عندما تكون مريضاً؟',
          ),
          Phrase(
            'Wie viele Tage im Jahr fehlst du ungefähr?',
            'كم يوماً تغيب في السنة تقريباً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-babysitting',
    titleGerman: 'Auf Kinder aufpassen',
    title: 'رعاية الأطفال',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Frau Lang',
            'Schön, dass du da bist! Wir gehen heute ins Theater.',
            'جميل أنك هنا! سنذهب اليوم إلى المسرح.',
          ),
          DialogueLine(
            'Mona',
            'Kein Problem. Wann soll Felix ins Bett gehen?',
            'لا مشكلة. متى يجب أن ينام فيليكس؟',
          ),
          DialogueLine(
            'Frau Lang',
            'Spätestens um acht. Vorher darf er noch ein Buch lesen.',
            'في الثامنة على الأكثر. ويمكنه قبلها أن يقرأ كتاباً.',
          ),
          DialogueLine('Mona', 'Hat er schon zu Abend gegessen?', 'هل تعشّى؟'),
          DialogueLine(
            'Frau Lang',
            'Ja, aber er bekommt später noch einen Apfel. Unsere Nummer hängt am Kühlschrank.',
            'نعم، لكنه يأخذ لاحقاً تفّاحة. ورقمنا معلّق على الثلاجة.',
          ),
          DialogueLine(
            'Mona',
            'Gut, ich rufe an, wenn etwas ist. Viel Spaß!',
            'حسناً، سأتّصل إذا حدث شيء. استمتعا!',
          ),
        ],
        phrases: [
          Phrase(
            'Ich passe jeden Freitag auf meine Nichte auf.',
            'أعتني بابنة أختي كل يوم جمعة.',
          ),
          Phrase(
            'Der Kleine ist drei und spricht schon viel.',
            'الصغير عمره ثلاث سنوات ويتكلّم كثيراً.',
          ),
          Phrase(
            'Darf sie vor dem Schlafen noch fernsehen?',
            'هل يُسمح لها بمشاهدة التلفاز قبل النوم؟',
          ),
          Phrase('Er weint, weil er müde ist.', 'يبكي لأنه متعب.'),
          Phrase('Wir haben zusammen einen Turm gebaut.', 'بنينا معاً برجاً.'),
          Phrase(
            'Sie isst keine Nüsse, weil sie allergisch ist.',
            'لا تأكل المكسّرات لأن عندها حساسية.',
          ),
          Phrase(
            'Ich lese ihm jeden Abend eine Geschichte vor.',
            'أقرأ له كل مساء قصّة.',
          ),
          Phrase(
            'Um neun Uhr hat sie endlich geschlafen.',
            'نامت أخيراً في التاسعة.',
          ),
          Phrase(
            'Wasch dir bitte vor dem Essen die Hände.',
            'اغسل يديك قبل الأكل من فضلك.',
          ),
          Phrase(
            'Mit Kindern wird es nie langweilig.',
            'لا ملل مع الأطفال أبداً.',
          ),
        ],
        questions: [
          Phrase(
            'Hast du schon einmal auf Kinder aufgepasst?',
            'هل اعتنيت من قبل بأطفال؟',
          ),
          Phrase(
            'Was spielst du gern mit Kindern?',
            'ماذا تحبّ أن تلعب مع الأطفال؟',
          ),
          Phrase(
            'Wer hat auf dich aufgepasst, als du klein warst?',
            'من كان يعتني بك عندما كنت صغيراً؟',
          ),
          Phrase(
            'Wie lange dürfen Kinder deiner Meinung nach fernsehen?',
            'كم يجوز في رأيك أن يشاهد الأطفال التلفاز؟',
          ),
          Phrase(
            'Welche Geschichte erzählst du Kindern gern?',
            'أيّ قصّة تحبّ أن تحكيها للأطفال؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-driving-licence',
    titleGerman: 'Den Führerschein machen',
    title: 'الحصول على رخصة القيادة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Fahrlehrer',
            'Hallo Ines! Bist du heute nervös?',
            'مرحباً إيناس! هل أنت متوتّرة اليوم؟',
          ),
          DialogueLine(
            'Ines',
            'Ein bisschen, weil ich zum ersten Mal auf der Autobahn fahre.',
            'قليلاً، لأنني أقود لأوّل مرّة على الطريق السريع.',
          ),
          DialogueLine(
            'Fahrlehrer',
            'Keine Angst, ich sitze neben dir. Schau zuerst in den Spiegel.',
            'لا تخافي، أجلس بجانبك. انظري أوّلاً في المرآة.',
          ),
          DialogueLine(
            'Ines',
            'Muss ich jetzt schneller fahren?',
            'هل يجب أن أسرع الآن؟',
          ),
          DialogueLine(
            'Fahrlehrer',
            'Ja, langsam auf hundert. Sehr gut machst du das!',
            'نعم، إلى مئة بالتدريج. أنت تقودين جيّداً جداً!',
          ),
          DialogueLine(
            'Ines',
            'Dann bin ich vielleicht bald bereit für die Prüfung.',
            'ربما أكون جاهزة للامتحان قريباً إذن.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich habe die Theorieprüfung bestanden.',
            'نجحت في الامتحان النظري.',
          ),
          Phrase(
            'Eine Fahrstunde kostet hier über fünfzig Euro.',
            'ثمن حصّة القيادة هنا أكثر من خمسين يورو.',
          ),
          Phrase(
            'Beim Einparken habe ich noch Probleme.',
            'ما زالت عندي مشاكل في ركن السيارة.',
          ),
          Phrase(
            'Hier darf man nur dreißig fahren.',
            'لا يُسمح هنا بأكثر من ثلاثين.',
          ),
          Phrase(
            'Mein alter Führerschein gilt hier nur sechs Monate.',
            'رخصتي القديمة صالحة هنا ستة أشهر فقط.',
          ),
          Phrase(
            'Beim ersten Mal bin ich durchgefallen.',
            'رسبت في المرّة الأولى.',
          ),
          Phrase(
            'Man muss auch einen Erste-Hilfe-Kurs machen.',
            'يجب أيضاً أن يأخذ المرء دورة إسعافات أوّلية.',
          ),
          Phrase(
            'Halten Sie bitte an der nächsten Kreuzung.',
            'توقّف عند التقاطع القادم من فضلك.',
          ),
          Phrase(
            'Wer von rechts kommt, darf zuerst fahren.',
            'من يأتي من اليمين يمرّ أوّلاً.',
          ),
          Phrase(
            'Mit dem Auto bin ich schneller, aber der Bus ist billiger.',
            'أنا أسرع بالسيارة لكن الحافلة أرخص.',
          ),
        ],
        questions: [
          Phrase(
            'Hast du einen Führerschein oder möchtest du einen machen?',
            'هل عندك رخصة قيادة أم تريد أن تحصل عليها؟',
          ),
          Phrase(
            'Was macht dir beim Fahren Angst?',
            'ما الذي يخيفك عند القيادة؟',
          ),
          Phrase(
            'Braucht man in deiner Stadt ein Auto?',
            'هل يحتاج المرء إلى سيارة في مدينتك؟',
          ),
          Phrase(
            'Wie fahren die Leute in deiner Heimat?',
            'كيف يقود الناس في بلدك؟',
          ),
          Phrase(
            'Mit wie viel Jahren darf man bei euch Auto fahren?',
            'في أيّ عمر تُسمح القيادة عندكم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-train-delay',
    titleGerman: 'Der Zug fällt aus',
    title: 'إلغاء القطار',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Mitarbeiterin',
            'Guten Morgen, brauchen Sie Hilfe?',
            'صباح الخير، هل تحتاج إلى مساعدة؟',
          ),
          DialogueLine(
            'Yassin',
            'Mein Zug nach Leipzig fällt aus. Was soll ich jetzt machen?',
            'قطاري إلى لايبزيغ أُلغي. ماذا أفعل الآن؟',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Der nächste fährt in einer Stunde, aber Sie müssen in Erfurt umsteigen.',
            'القادم ينطلق بعد ساعة، لكن عليك أن تبدّل في إرفورت.',
          ),
          DialogueLine(
            'Yassin',
            'Ist meine Fahrkarte dann noch gültig?',
            'هل تبقى تذكرتي صالحة حينها؟',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Ja, natürlich. Sie bekommen sogar einen Teil vom Preis zurück.',
            'نعم بالطبع. بل تسترجع جزءاً من الثمن.',
          ),
          DialogueLine(
            'Yassin',
            'Gut. Dann rufe ich schnell meine Schwester an, weil sie auf mich wartet.',
            'حسناً. سأتّصل بسرعة بأختي لأنها تنتظرني.',
          ),
        ],
        phrases: [
          Phrase('Der Zug hat eine Stunde Verspätung.', 'القطار متأخّر ساعة.'),
          Phrase('Ich habe meinen Anschluss verpasst.', 'فاتني القطار التالي.'),
          Phrase(
            'Von welchem Gleis fährt der Ersatzzug?',
            'من أيّ رصيف ينطلق القطار البديل؟',
          ),
          Phrase(
            'Wegen des Sturms fahren heute keine Züge.',
            'لا تسير القطارات اليوم بسبب العاصفة.',
          ),
          Phrase(
            'Können Sie mir die Verspätung bestätigen?',
            'هل يمكنكم أن تؤكّدوا لي التأخير كتابياً؟',
          ),
          Phrase(
            'Ich möchte einen Sitzplatz reservieren.',
            'أريد أن أحجز مقعداً.',
          ),
          Phrase(
            'Gibt es hier einen Raum zum Warten?',
            'هل توجد هنا غرفة انتظار؟',
          ),
          Phrase('Leider war der Zug total voll.', 'للأسف كان القطار مكتظّاً.'),
          Phrase(
            'Ich komme erst gegen Mitternacht an.',
            'لن أصل إلا نحو منتصف الليل.',
          ),
          Phrase(
            'Nächstes Mal nehme ich einen früheren Zug.',
            'سآخذ في المرّة القادمة قطاراً أبكر.',
          ),
        ],
        questions: [
          Phrase(
            'Was machst du, wenn du lange warten musst?',
            'ماذا تفعل عندما تضطرّ إلى الانتظار طويلاً؟',
          ),
          Phrase(
            'Wie pünktlich sind Busse und Züge bei euch?',
            'ما مدى دقّة مواعيد الحافلات والقطارات عندكم؟',
          ),
          Phrase(
            'Hast du schon einmal einen Zug oder Flug verpasst?',
            'هل فاتك من قبل قطار أو طائرة؟',
          ),
          Phrase(
            'Was liest oder hörst du unterwegs?',
            'ماذا تقرأ أو تسمع في الطريق؟',
          ),
          Phrase(
            'Welche Reise war für dich besonders lang?',
            'أيّ رحلة كانت طويلة جداً بالنسبة إليك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-wedding',
    titleGerman: 'Auf einer Hochzeit',
    title: 'في حفل زفاف',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Tante Rita',
            'Hallo! Kennen Sie die Braut oder den Bräutigam?',
            'مرحباً! هل تعرف العروس أم العريس؟',
          ),
          DialogueLine(
            'Nabil',
            'Den Bräutigam. Wir haben zusammen studiert.',
            'العريس. درسنا معاً.',
          ),
          DialogueLine(
            'Tante Rita',
            'Wie schön! Die Feier war bis jetzt wunderbar, nicht wahr?',
            'جميل! كان الحفل حتى الآن رائعاً، أليس كذلك؟',
          ),
          DialogueLine(
            'Nabil',
            'Ja, und das weiße Kleid von Julia gefällt mir sehr.',
            'نعم، وفستان يوليا الأبيض يعجبني كثيراً.',
          ),
          DialogueLine(
            'Tante Rita',
            'Wie feiert man denn bei Ihnen Hochzeit?',
            'وكيف تحتفلون بالزفاف عندكم؟',
          ),
          DialogueLine(
            'Nabil',
            'Bei uns dauert das Fest oft drei Tage und das ganze Dorf kommt.',
            'عندنا يستمرّ الحفل غالباً ثلاثة أيام وتأتي القرية كلها.',
          ),
        ],
        phrases: [
          Phrase('Herzlichen Glückwunsch zur Hochzeit!', 'مبروك الزواج!'),
          Phrase(
            'Die beiden kennen sich seit der Schulzeit.',
            'يعرف أحدهما الآخر منذ أيام المدرسة.',
          ),
          Phrase(
            'Wir haben dem Paar Geld geschenkt.',
            'أهدينا الزوجين نقوداً.',
          ),
          Phrase(
            'Die Trauung ist um elf im Standesamt.',
            'عقد الزواج في الحادية عشرة في مكتب الأحوال المدنية.',
          ),
          Phrase(
            'Ich weiß nicht, was ich anziehen soll.',
            'لا أعرف ماذا ألبس.',
          ),
          Phrase('Darf ich mit Ihnen tanzen?', 'هل ترقصين معي؟'),
          Phrase(
            'Sie haben im Mai letzten Jahres geheiratet.',
            'تزوّجا في مايو من العام الماضي.',
          ),
          Phrase('Meine Cousine hat sich verlobt.', 'خُطبت ابنة عمّي.'),
          Phrase(
            'Die Musik war toll und alle haben getanzt.',
            'كانت الموسيقى رائعة ورقص الجميع.',
          ),
          Phrase(
            'Wir wünschen euch alles Glück der Welt.',
            'نتمنّى لكما كل السعادة في الدنيا.',
          ),
        ],
        questions: [
          Phrase(
            'Auf welcher Hochzeit warst du zuletzt?',
            'في أيّ حفل زفاف كنت آخر مرّة؟',
          ),
          Phrase(
            'Was schenkt man einem Paar zur Hochzeit?',
            'ماذا يُهدى الزوجان في الزفاف؟',
          ),
          Phrase(
            'Wie groß ist eine Hochzeit in deiner Familie?',
            'كم يكون حجم حفل الزفاف في عائلتك؟',
          ),
          Phrase(
            'Was isst man bei euch auf Hochzeiten?',
            'ماذا تأكلون في الأعراس عندكم؟',
          ),
          Phrase(
            'Was findest du besser: ein großes oder ein kleines Fest?',
            'ما الأفضل برأيك: حفل كبير أم صغير؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-lost-wallet',
    titleGerman: 'Der Geldbeutel ist weg',
    title: 'ضاعت المحفظة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Polizist',
            'Guten Abend. Was ist passiert?',
            'مساء الخير. ماذا حدث؟',
          ),
          DialogueLine(
            'Leila',
            'Mein Geldbeutel ist weg. Ich glaube, jemand hat ihn in der U-Bahn gestohlen.',
            'اختفت محفظتي. أظنّ أن أحداً سرقها في المترو.',
          ),
          DialogueLine('Polizist', 'Was war alles darin?', 'ماذا كان فيها؟'),
          DialogueLine(
            'Leila',
            'Mein Ausweis, zwei Bankkarten und ungefähr sechzig Euro.',
            'بطاقة هويتي وبطاقتان مصرفيتان ونحو ستين يورو.',
          ),
          DialogueLine(
            'Polizist',
            'Rufen Sie gleich Ihre Bank an und lassen Sie die Karten sperren.',
            'اتّصلي حالاً بالمصرف واطلبي إيقاف البطاقتين.',
          ),
          DialogueLine(
            'Leila',
            'Das habe ich schon gemacht. Was muss ich hier unterschreiben?',
            'فعلت ذلك. أين أوقّع هنا؟',
          ),
        ],
        phrases: [
          Phrase('Ich möchte einen Diebstahl melden.', 'أريد أن أبلغ عن سرقة.'),
          Phrase(
            'Der Mann war groß und trug eine Mütze.',
            'كان الرجل طويلاً ويلبس قبّعة.',
          ),
          Phrase(
            'Ich habe es erst zu Hause gemerkt.',
            'لم ألاحظ ذلك إلا في البيت.',
          ),
          Phrase(
            'Zum Glück war nicht viel Geld darin.',
            'لحسن الحظ لم يكن فيها مال كثير.',
          ),
          Phrase(
            'Wie lange dauert ein neuer Ausweis?',
            'كم يستغرق إصدار بطاقة هوية جديدة؟',
          ),
          Phrase('Eine Frau hat meine Tasche gefunden.', 'وجدت امرأة حقيبتي.'),
          Phrase('Ich möchte mich bei ihr bedanken.', 'أريد أن أشكرها.'),
          Phrase(
            'Pass in vollen Bussen gut auf deine Sachen auf!',
            'انتبه جيّداً لأغراضك في الحافلات المزدحمة!',
          ),
          Phrase('Haben Sie die Nummer von der Karte?', 'هل عندك رقم البطاقة؟'),
          Phrase(
            'Wir melden uns, wenn wir etwas finden.',
            'سنتّصل بك إذا وجدنا شيئاً.',
          ),
        ],
        questions: [
          Phrase(
            'Was hast du immer in deiner Tasche?',
            'ماذا يوجد دائماً في حقيبتك؟',
          ),
          Phrase(
            'Hast du schon einmal etwas Wichtiges verloren?',
            'هل أضعت من قبل شيئاً مهمّاً؟',
          ),
          Phrase(
            'Was würdest du tun, wenn du eine Brieftasche findest?',
            'ماذا تفعل لو وجدت محفظة؟',
          ),
          Phrase(
            'Wo passt du besonders gut auf deine Sachen auf?',
            'أين تنتبه لأغراضك بشكل خاص؟',
          ),
          Phrase(
            'Wem erzählst du es, wenn dir etwas Schlimmes passiert?',
            'من تخبر عندما يحدث لك شيء سيّئ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-healthy-living',
    titleGerman: 'Gesund leben',
    title: 'الحياة الصحّية',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Doktor Seidel',
            'Herr Trabelsi, wie viel schlafen Sie pro Nacht?',
            'سيد طرابلسي، كم تنام في الليلة؟',
          ),
          DialogueLine(
            'Walid',
            'Nur fünf Stunden, weil ich abends lange am Handy bin.',
            'خمس ساعات فقط، لأنني أبقى طويلاً على الهاتف مساءً.',
          ),
          DialogueLine(
            'Doktor Seidel',
            'Das ist zu wenig. Bewegen Sie sich genug?',
            'هذا قليل جداً. هل تتحرّك بما يكفي؟',
          ),
          DialogueLine(
            'Walid',
            'Eigentlich nicht. Ich sitze den ganzen Tag im Büro.',
            'في الحقيقة لا. أجلس طوال اليوم في المكتب.',
          ),
          DialogueLine(
            'Doktor Seidel',
            'Gehen Sie jeden Tag dreißig Minuten zu Fuß. Das hilft schon.',
            'امشِ كل يوم ثلاثين دقيقة. هذا وحده يفيد.',
          ),
          DialogueLine(
            'Walid',
            'Gut, ich fange morgen damit an und lege das Handy früher weg.',
            'حسناً، سأبدأ غداً وأضع الهاتف جانباً أبكر.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich trinke jeden Tag zwei Liter Wasser.',
            'أشرب كل يوم لترين من الماء.',
          ),
          Phrase(
            'Ich möchte ein paar Kilo abnehmen.',
            'أريد أن أنقص بضعة كيلوغرامات.',
          ),
          Phrase(
            'Seit einem Jahr rauche ich nicht mehr.',
            'لم أعد أدخّن منذ سنة.',
          ),
          Phrase(
            'Statt Cola trinke ich jetzt Tee.',
            'أشرب الآن الشاي بدل الكولا.',
          ),
          Phrase(
            'Ich nehme die Treppe und nicht den Aufzug.',
            'أستعمل الدرج لا المصعد.',
          ),
          Phrase('Zu viel Zucker ist nicht gesund.', 'السكّر الكثير غير صحّي.'),
          Phrase(
            'Bei Stress gehe ich in den Wald.',
            'أذهب إلى الغابة عندما أكون متوتّراً.',
          ),
          Phrase(
            'Wer genug schläft, fühlt sich besser.',
            'من ينام بما يكفي يشعر بأنه أحسن.',
          ),
          Phrase(
            'Mein Arzt hat mir mehr Bewegung empfohlen.',
            'نصحني طبيبي بمزيد من الحركة.',
          ),
          Phrase(
            'Am Wochenende koche ich mit frischem Gemüse.',
            'أطبخ في نهاية الأسبوع بخضر طازجة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie viele Stunden schläfst du normalerweise?',
            'كم ساعة تنام عادةً؟',
          ),
          Phrase(
            'Was tust du für deine Gesundheit?',
            'ماذا تفعل من أجل صحّتك؟',
          ),
          Phrase(
            'Welche ungesunde Sache magst du trotzdem?',
            'أيّ شيء غير صحّي تحبّه مع ذلك؟',
          ),
          Phrase('Was machst du bei Stress?', 'ماذا تفعل عند التوتّر؟'),
          Phrase(
            'Möchtest du etwas in deinem Alltag ändern?',
            'هل تريد أن تغيّر شيئاً في حياتك اليومية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-parents-evening',
    titleGerman: 'Der Elternabend',
    title: 'اجتماع الأولياء',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Lehrerin',
            'Guten Abend, Herr Aziz. Schön, dass Sie gekommen sind.',
            'مساء الخير سيد عزيز. جميل أنك جئت.',
          ),
          DialogueLine(
            'Herr Aziz',
            'Guten Abend. Wie geht es meiner Tochter in der Klasse?',
            'مساء الخير. كيف حال ابنتي في الصفّ؟',
          ),
          DialogueLine(
            'Lehrerin',
            'Sie ist sehr freundlich und in Mathe ist sie die Beste.',
            'هي لطيفة جداً، وهي الأفضل في الرياضيات.',
          ),
          DialogueLine(
            'Herr Aziz',
            'Das freut mich. Und wie ist ihr Deutsch?',
            'يسرّني ذلك. وكيف لغتها الألمانية؟',
          ),
          DialogueLine(
            'Lehrerin',
            'Sie versteht alles, aber sie spricht noch wenig. Lesen Sie zu Hause zusammen?',
            'تفهم كل شيء لكنها ما زالت تتكلّم قليلاً. هل تقرأان معاً في البيت؟',
          ),
          DialogueLine(
            'Herr Aziz',
            'Manchmal. Ab jetzt machen wir das jeden Abend.',
            'أحياناً. من الآن سنفعل ذلك كل مساء.',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Sohn hat bald ein Zeugnis.',
            'سيحصل ابني قريباً على شهادته المدرسية.',
          ),
          Phrase(
            'Sie hat in Englisch eine Zwei bekommen.',
            'حصلت في الإنجليزية على علامة جيّدة.',
          ),
          Phrase(
            'Er hat Angst vor der Mathearbeit.',
            'يخاف من امتحان الرياضيات.',
          ),
          Phrase(
            'Unsere Tochter wechselt im Sommer die Schule.',
            'ستغيّر ابنتنا المدرسة في الصيف.',
          ),
          Phrase(
            'Die Klasse macht im Mai einen Ausflug.',
            'سيقوم الصفّ برحلة في مايو.',
          ),
          Phrase(
            'Können wir einen Termin für ein Gespräch machen?',
            'هل يمكننا أن نحدّد موعداً للحديث؟',
          ),
          Phrase(
            'Er vergisst oft seine Hausaufgaben.',
            'ينسى واجباته المدرسية كثيراً.',
          ),
          Phrase(
            'Sie sitzt jetzt neben ihrer besten Freundin.',
            'تجلس الآن بجانب أعزّ صديقاتها.',
          ),
          Phrase(
            'Wer möchte beim Schulfest helfen?',
            'من يريد أن يساعد في حفل المدرسة؟',
          ),
          Phrase('Ich bin mit den Noten zufrieden.', 'أنا راضٍ عن العلامات.'),
        ],
        questions: [
          Phrase(
            'Welches Fach war in der Schule dein Lieblingsfach?',
            'ما المادّة التي كنت تفضّلها في المدرسة؟',
          ),
          Phrase(
            'Wie war dein bester Lehrer oder deine beste Lehrerin?',
            'كيف كان أفضل معلّم أو معلّمة عندك؟',
          ),
          Phrase(
            'Wie können Eltern ihren Kindern beim Lernen helfen?',
            'كيف يستطيع الأولياء أن يساعدوا أولادهم على الدراسة؟',
          ),
          Phrase(
            'Sind Hausaufgaben wichtig? Was denkst du?',
            'هل الواجبات المدرسية مهمّة؟ ما رأيك؟',
          ),
          Phrase(
            'Was war in deiner Schule verboten?',
            'ما الذي كان ممنوعاً في مدرستك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-internet-contract',
    titleGerman: 'Kein Internet',
    title: 'الإنترنت مقطوع',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Kundenservice',
            'Kundenservice, guten Tag. Was kann ich für Sie tun?',
            'خدمة العملاء، مرحباً. ماذا أستطيع أن أفعل لك؟',
          ),
          DialogueLine(
            'Rim',
            'Seit gestern habe ich zu Hause kein Internet.',
            'ليس عندي إنترنت في البيت منذ أمس.',
          ),
          DialogueLine(
            'Kundenservice',
            'Haben Sie das Gerät schon neu gestartet?',
            'هل أعدت تشغيل الجهاز؟',
          ),
          DialogueLine(
            'Rim',
            'Ja, dreimal. Aber das rote Licht geht nicht aus.',
            'نعم، ثلاث مرّات. لكن الضوء الأحمر لا ينطفئ.',
          ),
          DialogueLine(
            'Kundenservice',
            'Dann schicke ich Ihnen einen Techniker. Passt Ihnen Donnerstag zwischen zehn und zwölf?',
            'سأرسل إليك تقنياً إذن. هل يناسبك الخميس بين العاشرة والثانية عشرة؟',
          ),
          DialogueLine(
            'Rim',
            'Ja, da arbeite ich von zu Hause. Hoffentlich geht es dann wieder!',
            'نعم، أعمل في ذلك اليوم من البيت. أرجو أن يعود حينها!',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Vertrag läuft noch zwei Jahre.',
            'ما زال عقدي سارياً سنتين.',
          ),
          Phrase('Ich möchte meinen Vertrag kündigen.', 'أريد أن أفسخ عقدي.'),
          Phrase(
            'Die Verbindung ist abends immer langsam.',
            'الاتصال بطيء دائماً في المساء.',
          ),
          Phrase(
            'Wie hoch sind die Kosten im Monat?',
            'كم تبلغ التكلفة في الشهر؟',
          ),
          Phrase(
            'Meine Kundennummer steht auf der Rechnung.',
            'رقم الزبون مكتوب على الفاتورة.',
          ),
          Phrase('Bitte bleiben Sie am Apparat.', 'ابقَ على الخطّ من فضلك.'),
          Phrase(
            'Ich habe das WLAN-Passwort geändert.',
            'غيّرت كلمة سرّ الشبكة اللاسلكية.',
          ),
          Phrase(
            'Das Gerät blinkt, aber nichts passiert.',
            'الجهاز يومض لكن لا يحدث شيء.',
          ),
          Phrase(
            'Der Techniker kommt nicht vor nächster Woche.',
            'لن يأتي التقني قبل الأسبوع القادم.',
          ),
          Phrase('Beim Nachbarn funktioniert alles.', 'كل شيء يعمل عند الجار.'),
        ],
        questions: [
          Phrase(
            'Wofür brauchst du das Internet jeden Tag?',
            'لماذا تحتاج إلى الإنترنت كل يوم؟',
          ),
          Phrase(
            'Was machst du an einem Tag ohne Internet?',
            'ماذا تفعل في يوم بلا إنترنت؟',
          ),
          Phrase(
            'Wer hilft dir bei Problemen mit dem Computer?',
            'من يساعدك في مشاكل الحاسوب؟',
          ),
          Phrase(
            'Rufst du lieber an oder schreibst du lieber eine E-Mail?',
            'هل تفضّل أن تتّصل أم أن تكتب بريداً إلكترونياً؟',
          ),
          Phrase(
            'Wie teuer ist das Internet in deiner Heimat?',
            'كم ثمن الإنترنت في بلدك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-job-search',
    titleGerman: 'Arbeit suchen',
    title: 'البحث عن عمل',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Berater',
            'Was haben Sie bis jetzt gearbeitet?',
            'ماذا عملت حتى الآن؟',
          ),
          DialogueLine(
            'Samira',
            'Ich war sechs Jahre Näherin in einer Fabrik.',
            'كنت خيّاطة في مصنع ستّ سنوات.',
          ),
          DialogueLine(
            'Berater',
            'Und was möchten Sie hier in Deutschland machen?',
            'وماذا تريدين أن تفعلي هنا في ألمانيا؟',
          ),
          DialogueLine(
            'Samira',
            'Am liebsten das Gleiche. Aber ich kann auch in einem Geschäft arbeiten.',
            'أفضّل العمل نفسه. لكن يمكنني أيضاً أن أعمل في متجر.',
          ),
          DialogueLine(
            'Berater',
            'Ich habe hier eine Anzeige: Eine Änderungsschneiderei sucht jemanden.',
            'عندي هنا إعلان: محلّ لتعديل الملابس يبحث عن شخص.',
          ),
          DialogueLine(
            'Samira',
            'Perfekt! Wie kann ich mich dort bewerben?',
            'ممتاز! كيف يمكنني أن أقدّم طلباً هناك؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich suche eine Stelle in Teilzeit.',
            'أبحث عن وظيفة بدوام جزئي.',
          ),
          Phrase(
            'Meine Zeugnisse sind schon übersetzt.',
            'شهاداتي مترجمة بالفعل.',
          ),
          Phrase(
            'Ich habe viel Erfahrung mit Kunden.',
            'عندي خبرة كبيرة مع الزبائن.',
          ),
          Phrase('Man verdient dort nicht schlecht.', 'الأجر هناك لا بأس به.'),
          Phrase(
            'Können Sie auch am Wochenende arbeiten?',
            'هل تستطيع أن تعمل أيضاً في نهاية الأسبوع؟',
          ),
          Phrase(
            'Ich habe gestern drei Bewerbungen geschrieben.',
            'كتبت أمس ثلاثة طلبات عمل.',
          ),
          Phrase('Die Firma hat noch nicht geantwortet.', 'لم تجب الشركة بعد.'),
          Phrase(
            'Für diese Stelle braucht man gutes Deutsch.',
            'تحتاج هذه الوظيفة إلى لغة ألمانية جيّدة.',
          ),
          Phrase('Ab wann ist die Stelle frei?', 'متى تكون الوظيفة شاغرة؟'),
          Phrase(
            'Früher habe ich nachts gearbeitet.',
            'كنت أعمل ليلاً في السابق.',
          ),
        ],
        questions: [
          Phrase(
            'Wie hast du deine erste Arbeit gefunden?',
            'كيف وجدت عملك الأوّل؟',
          ),
          Phrase(
            'Welche Arbeit möchtest du auf keinen Fall machen?',
            'أيّ عمل لا تريد أن تقوم به أبداً؟',
          ),
          Phrase(
            'Was ist dir wichtiger: viel Geld oder nette Kollegen?',
            'ما الأهمّ عندك: المال الكثير أم الزملاء اللطفاء؟',
          ),
          Phrase(
            'Wo findet man in deiner Stadt am besten Arbeit?',
            'أين يجد المرء عملاً بسهولة في مدينتك؟',
          ),
          Phrase(
            'Welchen Beruf hattest du als Kind im Kopf?',
            'أيّ مهنة كنت تحلم بها وأنت طفل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-colleagues',
    titleGerman: 'Neue Kollegen',
    title: 'زملاء جدد',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Sven',
            'Na, wie war deine erste Woche bei uns?',
            'كيف كان أسبوعك الأوّل عندنا؟',
          ),
          DialogueLine(
            'Farida',
            'Anstrengend, aber alle sind sehr hilfsbereit.',
            'متعباً، لكن الجميع مستعدّون للمساعدة.',
          ),
          DialogueLine(
            'Sven',
            'Kommst du mit in die Kantine? Heute gibt es Fisch.',
            'هل تأتين معي إلى المطعم؟ اليوم يوجد سمك.',
          ),
          DialogueLine(
            'Farida',
            'Gern. Duzen sich hier eigentlich alle?',
            'بكل سرور. هل يخاطب الجميع هنا بعضهم بصيغة «أنت»؟',
          ),
          DialogueLine(
            'Sven',
            'Ja, nur zu Frau Doktor Kramer sagen wir „Sie“.',
            'نعم، لكننا نخاطب السيدة الدكتورة كرامر بصيغة الاحترام.',
          ),
          DialogueLine(
            'Farida',
            'Gut zu wissen! Das ist in meiner alten Firma anders gewesen.',
            'من المفيد أن أعرف! كان الأمر مختلفاً في شركتي القديمة.',
          ),
        ],
        phrases: [
          Phrase(
            'Du kannst gern „du“ zu mir sagen.',
            'يمكنك أن تخاطبني بصيغة «أنت».',
          ),
          Phrase(
            'Mein Büro ist im dritten Stock, gleich links.',
            'مكتبي في الطابق الثالث، على اليسار مباشرة.',
          ),
          Phrase(
            'Mit meiner Kollegin arbeite ich sehr gern zusammen.',
            'أحبّ كثيراً العمل مع زميلتي.',
          ),
          Phrase(
            'In der Pause trinken wir zusammen Kaffee.',
            'نشرب القهوة معاً في الاستراحة.',
          ),
          Phrase('Unser Chef ist streng, aber fair.', 'مديرنا صارم لكنه عادل.'),
          Phrase(
            'Heute hat jemand aus unserem Team Geburtstag.',
            'اليوم عيد ميلاد أحد أعضاء فريقنا.',
          ),
          Phrase(
            'Kannst du mir kurz den Drucker zeigen?',
            'هل يمكنك أن تريني الطابعة بسرعة؟',
          ),
          Phrase(
            'Die Besprechung beginnt in zehn Minuten.',
            'يبدأ الاجتماع بعد عشر دقائق.',
          ),
          Phrase(
            'Nach der Arbeit gehen wir manchmal bowlen.',
            'نذهب أحياناً بعد العمل للعب البولينغ.',
          ),
          Phrase(
            'Ich habe mir noch nicht alle Namen gemerkt.',
            'لم أحفظ بعد كل الأسماء.',
          ),
        ],
        questions: [
          Phrase(
            'Worüber sprichst du mit Kollegen in der Pause?',
            'عمّ تتحدّث مع زملائك في الاستراحة؟',
          ),
          Phrase(
            'Wie muss ein guter Chef sein?',
            'كيف يجب أن يكون المدير الجيّد؟',
          ),
          Phrase(
            'Triffst du deine Kollegen auch privat?',
            'هل تلتقي زملاءك أيضاً خارج العمل؟',
          ),
          Phrase(
            'Sagst du „du“ oder „Sie“ zu deinem Chef oder Lehrer?',
            'هل تخاطب مديرك أو معلّمك بصيغة «أنت» أم بصيغة الاحترام؟',
          ),
          Phrase(
            'Wie kann man neuen Kollegen den Anfang leichter machen?',
            'كيف يمكن تسهيل البداية على الزملاء الجدد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-bike-repair',
    titleGerman: 'In der Fahrradwerkstatt',
    title: 'في ورشة الدرّاجات',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Mechaniker',
            'Hallo! Was ist mit dem Rad los?',
            'مرحباً! ما مشكلة الدرّاجة؟',
          ),
          DialogueLine(
            'Sonia',
            'Die Bremse funktioniert nicht richtig und das Licht ist kaputt.',
            'المكبح لا يعمل جيّداً والضوء معطّل.',
          ),
          DialogueLine(
            'Mechaniker',
            'Ich sehe es. Der Reifen vorne ist auch schon alt.',
            'أرى ذلك. والإطار الأمامي قديم أيضاً.',
          ),
          DialogueLine(
            'Sonia',
            'Lohnt sich die Reparatur denn noch?',
            'وهل ما زال التصليح يستحقّ ذلك؟',
          ),
          DialogueLine(
            'Mechaniker',
            'Auf jeden Fall! Das macht zusammen ungefähr siebzig Euro.',
            'بالتأكيد! المجموع نحو سبعين يورو.',
          ),
          DialogueLine(
            'Sonia',
            'Einverstanden. Ich brauche es aber bis Freitag, weil ich damit zur Arbeit fahre.',
            'موافقة. لكنني أحتاج إليها قبل الجمعة لأنني أذهب بها إلى العمل.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich fahre bei jedem Wetter Rad.',
            'أركب الدرّاجة في كل الأحوال الجوّية.',
          ),
          Phrase('Der Reifen hat ein Loch.', 'في الإطار ثقب.'),
          Phrase('Ohne Helm fahre ich nie.', 'لا أقود أبداً بلا خوذة.'),
          Phrase(
            'Hier gibt es viele Radwege.',
            'توجد هنا مسالك كثيرة للدرّاجات.',
          ),
          Phrase(
            'Ich habe das Rad gebraucht gekauft.',
            'اشتريت الدرّاجة مستعملة.',
          ),
          Phrase('Haben Sie eine Pumpe für mich?', 'هل عندكم منفاخ لي؟'),
          Phrase('Mein Fahrrad steht im Keller.', 'درّاجتي في القبو.'),
          Phrase('Wann kann ich es wieder abholen?', 'متى يمكنني أن أستلمها؟'),
          Phrase(
            'Mit dem Rad brauche ich nur zehn Minuten.',
            'لا أحتاج بالدرّاجة إلا إلى عشر دقائق.',
          ),
          Phrase(
            'Ein neues Schloss ist sicherer als dieses hier.',
            'قفل جديد أكثر أماناً من هذا.',
          ),
        ],
        questions: [
          Phrase('Wie oft fährst du Fahrrad?', 'كم مرّة تركب الدرّاجة؟'),
          Phrase(
            'Wer hat dir das Radfahren beigebracht?',
            'من علّمك ركوب الدرّاجة؟',
          ),
          Phrase(
            'Ist Radfahren in deiner Stadt gefährlich?',
            'هل ركوب الدرّاجة خطير في مدينتك؟',
          ),
          Phrase(
            'Was reparierst du zu Hause selbst?',
            'ماذا تصلّح بنفسك في البيت؟',
          ),
          Phrase(
            'Kaufst du lieber neue oder gebrauchte Dinge?',
            'هل تفضّل شراء أشياء جديدة أم مستعملة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-music',
    titleGerman: 'Musik in meinem Leben',
    title: 'الموسيقى في حياتي',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine('Paula', 'Was hörst du da gerade?', 'ماذا تسمع الآن؟'),
          DialogueLine(
            'Tarek',
            'Ein altes Lied von Oum Kalthoum. Meine Oma hat es immer gesungen.',
            'أغنية قديمة لأمّ كلثوم. كانت جدّتي تغنّيها دائماً.',
          ),
          DialogueLine(
            'Paula',
            'Klingt schön! Spielst du selbst auch ein Instrument?',
            'يبدو جميلاً! هل تعزف أنت أيضاً على آلة؟',
          ),
          DialogueLine(
            'Tarek',
            'Früher Gitarre. Aber jetzt habe ich zu wenig Zeit zum Üben.',
            'الغيتار في السابق. لكن الآن لا وقت كافياً لي للتمرين.',
          ),
          DialogueLine(
            'Paula',
            'Komm doch am Mittwoch zu unserer Band! Wir suchen jemanden mit Gitarre.',
            'تعالَ يوم الأربعاء إلى فرقتنا! نبحث عن عازف غيتار.',
          ),
          DialogueLine(
            'Tarek',
            'Meinst du das ernst? Dann übe ich heute noch!',
            'هل تقصدين ذلك حقاً؟ سأتمرّن إذن اليوم!',
          ),
        ],
        phrases: [
          Phrase(
            'Dieses Lied macht mich fröhlich.',
            'هذه الأغنية تجعلني مرحاً.',
          ),
          Phrase(
            'Ohne Musik kann ich nicht arbeiten.',
            'لا أستطيع أن أعمل بلا موسيقى.',
          ),
          Phrase(
            'Ich gehe selten auf Konzerte, weil sie teuer sind.',
            'نادراً ما أذهب إلى الحفلات الموسيقية لأنها غالية.',
          ),
          Phrase(
            'Den Text kann ich auswendig.',
            'أحفظ كلمات الأغنية عن ظهر قلب.',
          ),
          Phrase(
            'Mit deutschen Liedern lerne ich neue Wörter.',
            'أتعلّم كلمات جديدة من الأغاني الألمانية.',
          ),
          Phrase('Sie hat eine wunderbare Stimme.', 'صوتها رائع.'),
          Phrase(
            'Als Kind hatte ich Klavierunterricht.',
            'أخذت دروساً في البيانو وأنا طفل.',
          ),
          Phrase(
            'Mach das bitte lauter, das ist mein Lieblingslied!',
            'ارفع الصوت من فضلك، هذه أغنيتي المفضّلة!',
          ),
          Phrase(
            'Klassische Musik gefällt mir besser als Rock.',
            'تعجبني الموسيقى الكلاسيكية أكثر من الروك.',
          ),
          Phrase(
            'Wir singen einmal pro Woche im Chor.',
            'نغنّي مرّة في الأسبوع في الجوقة.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Musik hörst du, wenn du traurig bist?',
            'أيّ موسيقى تسمع عندما تكون حزيناً؟',
          ),
          Phrase(
            'Welches Instrument möchtest du gern lernen?',
            'أيّ آلة تريد أن تتعلّم العزف عليها؟',
          ),
          Phrase('Auf welchem Konzert warst du schon?', 'أيّ حفل موسيقي حضرت؟'),
          Phrase(
            'Welche Musik ist typisch für dein Land?',
            'أيّ موسيقى تميّز بلدك؟',
          ),
          Phrase('Singst du unter der Dusche?', 'هل تغنّي وأنت تستحمّ؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-film-evening',
    titleGerman: 'Welchen Film sehen wir?',
    title: 'أيّ فيلم نشاهد؟',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Tobias',
            'Hast du Lust auf einen Filmabend?',
            'هل ترغبين في سهرة أفلام؟',
          ),
          DialogueLine(
            'Meriem',
            'Ja! Aber bitte keinen Horrorfilm, sonst kann ich nicht schlafen.',
            'نعم! لكن ليس فيلم رعب من فضلك، وإلا لن أنام.',
          ),
          DialogueLine(
            'Tobias',
            'Was hältst du von einer Komödie?',
            'ما رأيك في فيلم كوميدي؟',
          ),
          DialogueLine(
            'Meriem',
            'Gute Idee. Können wir ihn auf Deutsch mit Untertiteln sehen?',
            'فكرة جيّدة. هل يمكننا مشاهدته بالألمانية مع ترجمة مكتوبة؟',
          ),
          DialogueLine(
            'Tobias',
            'Klar, so lernst du gleich etwas dabei. Ich mache Popcorn!',
            'طبعاً، هكذا تتعلّمين شيئاً أيضاً. سأُعدّ الفشار!',
          ),
          DialogueLine(
            'Meriem',
            'Und ich hole die warme Decke. Um acht geht es los!',
            'وأنا أُحضر الغطاء الدافئ. نبدأ في الثامنة!',
          ),
        ],
        phrases: [
          Phrase('Die Serie hat drei Staffeln.', 'المسلسل فيه ثلاثة مواسم.'),
          Phrase(
            'Der Film war spannender als das Buch.',
            'كان الفيلم أكثر تشويقاً من الكتاب.',
          ),
          Phrase('Ich habe am Ende geweint.', 'بكيت في النهاية.'),
          Phrase('Wer spielt die Hauptrolle?', 'من يؤدّي الدور الرئيسي؟'),
          Phrase(
            'Erzähl mir bitte nicht das Ende!',
            'لا تحكِ لي النهاية من فضلك!',
          ),
          Phrase(
            'Es geht um eine Familie auf einer Insel.',
            'تدور القصّة حول عائلة على جزيرة.',
          ),
          Phrase(
            'Den Film habe ich schon zweimal gesehen.',
            'شاهدت هذا الفيلم مرّتين.',
          ),
          Phrase(
            'Heute Abend kommt ein Krimi im Fernsehen.',
            'يُعرض هذا المساء فيلم بوليسي في التلفاز.',
          ),
          Phrase(
            'Die Schauspieler sprechen sehr schnell.',
            'يتكلّم الممثّلون بسرعة كبيرة.',
          ),
          Phrase(
            'Der Anfang war ein bisschen langweilig.',
            'كانت البداية مملّة قليلاً.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Film kannst du immer wieder sehen?',
            'أيّ فيلم تستطيع أن تشاهده مراراً؟',
          ),
          Phrase(
            'Siehst du lieber Filme oder Serien?',
            'هل تفضّل الأفلام أم المسلسلات؟',
          ),
          Phrase(
            'Welche Art von Film magst du gar nicht?',
            'أيّ نوع من الأفلام لا تحبّه أبداً؟',
          ),
          Phrase(
            'Mit wem siehst du am liebsten fern?',
            'مع من تفضّل أن تشاهد التلفاز؟',
          ),
          Phrase(
            'Helfen dir Filme beim Deutschlernen?',
            'هل تساعدك الأفلام على تعلّم الألمانية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-nature-trip',
    titleGerman: 'Ein Ausflug ins Grüne',
    title: 'نزهة في الطبيعة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Greta',
            'Am Sonntag wollen wir wandern. Kommst du mit?',
            'نريد يوم الأحد أن نمشي في الطبيعة. هل تأتي معنا؟',
          ),
          DialogueLine(
            'Hedi',
            'Vielleicht. Wie lang ist der Weg?',
            'ربما. كم طول الطريق؟',
          ),
          DialogueLine(
            'Greta',
            'Zwölf Kilometer, aber es geht nur wenig bergauf.',
            'اثنا عشر كيلومتراً، لكن الصعود قليل.',
          ),
          DialogueLine(
            'Hedi',
            'Das schaffe ich. Was soll ich einpacken?',
            'أستطيع ذلك. ماذا أضع في حقيبتي؟',
          ),
          DialogueLine(
            'Greta',
            'Bequeme Schuhe, eine Regenjacke und genug zu trinken.',
            'حذاء مريح وسترة للمطر وما يكفي للشرب.',
          ),
          DialogueLine(
            'Hedi',
            'Gut, dann bringe ich noch Brote für alle mit!',
            'حسناً، سأُحضر معي أيضاً شطائر للجميع!',
          ),
        ],
        phrases: [
          Phrase(
            'Im Wald ist die Luft viel besser.',
            'الهواء في الغابة أفضل بكثير.',
          ),
          Phrase(
            'Wir haben unterwegs ein Reh gesehen.',
            'رأينا في الطريق غزالاً صغيراً.',
          ),
          Phrase('Machen wir hier eine Pause?', 'هل نستريح هنا؟'),
          Phrase(
            'Von oben hat man eine tolle Aussicht.',
            'المنظر رائع من الأعلى.',
          ),
          Phrase('Mir tun die Füße weh.', 'تؤلمني قدماي.'),
          Phrase('Lass uns ans Wasser gehen!', 'هيّا نذهب إلى الماء!'),
          Phrase(
            'Auf dem Land ist es ruhiger als hier.',
            'الريف أكثر هدوءاً من هنا.',
          ),
          Phrase(
            'Nehmt euren Müll bitte wieder mit.',
            'خذوا نفاياتكم معكم من فضلكم.',
          ),
          Phrase(
            'Wir haben uns im Nebel verlaufen.',
            'ضللنا الطريق في الضباب.',
          ),
          Phrase(
            'Nach dem Ausflug war ich müde, aber glücklich.',
            'كنت متعباً بعد النزهة لكنني سعيد.',
          ),
        ],
        questions: [
          Phrase(
            'Wo kann man in deiner Nähe gut spazieren gehen?',
            'أين يمكن التنزّه جيّداً بالقرب منك؟',
          ),
          Phrase(
            'Was packst du für einen Ausflug ein?',
            'ماذا تأخذ معك إلى نزهة؟',
          ),
          Phrase(
            'Magst du lieber die Berge oder das Meer?',
            'هل تفضّل الجبال أم البحر؟',
          ),
          Phrase(
            'Welches Tier möchtest du einmal in der Natur sehen?',
            'أيّ حيوان تريد أن تراه مرّة في الطبيعة؟',
          ),
          Phrase(
            'Hast du dich schon einmal verlaufen?',
            'هل ضللت طريقك من قبل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-flat-viewing',
    titleGerman: 'Eine Wohnung besichtigen',
    title: 'معاينة شقّة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Vermieterin',
            'Kommen Sie herein! Das hier ist das Wohnzimmer.',
            'تفضّل بالدخول! هذه غرفة الجلوس.',
          ),
          DialogueLine(
            'Ramzi',
            'Oh, es ist größer als auf den Fotos. Ist die Heizung in der Miete dabei?',
            'أوه، هي أكبر مما في الصور. هل التدفئة محسوبة في الإيجار؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Ja, aber den Strom bezahlen Sie selbst.',
            'نعم، لكنك تدفع الكهرباء بنفسك.',
          ),
          DialogueLine(
            'Ramzi',
            'Und darf ich hier ein Klavier haben?',
            'وهل يُسمح لي هنا ببيانو؟',
          ),
          DialogueLine(
            'Vermieterin',
            'Tagsüber ist das in Ordnung. Wann möchten Sie denn einziehen?',
            'لا بأس بذلك نهاراً. متى تريد أن تنتقل إلى هنا؟',
          ),
          DialogueLine(
            'Ramzi',
            'Am liebsten im März. Bis wann muss ich mich entscheiden?',
            'أفضّل مارس. حتى متى يجب أن أقرّر؟',
          ),
        ],
        phrases: [
          Phrase('Die Küche ist schon eingebaut.', 'المطبخ مجهّز.'),
          Phrase('Wie hoch ist die Kaution?', 'كم مبلغ الضمان؟'),
          Phrase('Vom Balkon sieht man den Fluss.', 'يُرى النهر من الشرفة.'),
          Phrase('Im Bad fehlt ein Fenster.', 'لا توجد نافذة في الحمّام.'),
          Phrase(
            'Gibt es hier in der Nähe einen Kindergarten?',
            'هل توجد روضة أطفال قريبة من هنا؟',
          ),
          Phrase('Die Wände sind frisch gestrichen.', 'الجدران مدهونة حديثاً.'),
          Phrase(
            'Ich interessiere mich sehr für die Wohnung.',
            'أنا مهتمّ جداً بهذه الشقّة.',
          ),
          Phrase(
            'Für uns drei ist das zu klein.',
            'هذا صغير جداً لنا نحن الثلاثة.',
          ),
          Phrase(
            'Den Schlüssel bekommen Sie am Monatsanfang.',
            'تستلم المفتاح في بداية الشهر.',
          ),
          Phrase(
            'Leider waren schon zehn andere Leute da.',
            'للأسف جاء قبلي عشرة أشخاص.',
          ),
        ],
        questions: [
          Phrase(
            'Was fragst du bei einer Besichtigung immer?',
            'عمّ تسأل دائماً عند معاينة شقّة؟',
          ),
          Phrase(
            'Welches Zimmer ist für dich am wichtigsten?',
            'أيّ غرفة هي الأهمّ عندك؟',
          ),
          Phrase(
            'Wohnst du lieber oben oder unten im Haus?',
            'هل تفضّل السكن في الأعلى أم في الأسفل؟',
          ),
          Phrase(
            'Wie teuer sind Wohnungen in deiner Stadt?',
            'كم تكلّف الشقق في مدينتك؟',
          ),
          Phrase(
            'Was würdest du in deiner Wohnung gern ändern?',
            'ماذا تودّ أن تغيّر في شقّتك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-swimming-pool',
    titleGerman: 'Im Schwimmbad',
    title: 'في المسبح',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Bademeister',
            'Halt, bitte nicht rennen! Der Boden ist nass.',
            'توقّفي، لا تركضي من فضلك! الأرض مبلّلة.',
          ),
          DialogueLine(
            'Maya',
            'Entschuldigung! Wo kann ich hier meine Sachen einschließen?',
            'عفواً! أين يمكنني أن أضع أغراضي في خزانة مقفلة؟',
          ),
          DialogueLine(
            'Bademeister',
            'Da hinten sind Schränke. Sie brauchen eine Ein-Euro-Münze.',
            'توجد خزائن في الخلف. تحتاجين إلى قطعة يورو واحد.',
          ),
          DialogueLine(
            'Maya',
            'Danke. Und gibt es auch Kurse für Erwachsene?',
            'شكراً. وهل توجد أيضاً دورات للكبار؟',
          ),
          DialogueLine(
            'Bademeister',
            'Ja, jeden Montagabend. Können Sie denn schon ein bisschen schwimmen?',
            'نعم، كل مساء اثنين. هل تعرفين السباحة قليلاً؟',
          ),
          DialogueLine(
            'Maya',
            'Nur ein paar Meter. Im tiefen Wasser habe ich noch Angst.',
            'بضعة أمتار فقط. ما زلت أخاف من الماء العميق.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich gehe nur ins warme Becken.',
            'لا أدخل إلا المسبح الدافئ.',
          ),
          Phrase('Man muss vorher duschen.', 'يجب الاستحمام قبل ذلك.'),
          Phrase(
            'Ich habe mein Handtuch zu Hause gelassen.',
            'تركت منشفتي في البيت.',
          ),
          Phrase(
            'Im Sommer gehen wir ins Freibad.',
            'نذهب في الصيف إلى المسبح المكشوف.',
          ),
          Phrase(
            'Der Eintritt ist für Studenten billiger.',
            'الدخول أرخص للطلبة.',
          ),
          Phrase(
            'Kinder unter sechs dürfen nicht allein ins Becken.',
            'لا يُسمح للأطفال دون السادسة بدخول الحوض وحدهم.',
          ),
          Phrase(
            'Mein Bruder springt vom Drei-Meter-Brett.',
            'يقفز أخي من ارتفاع ثلاثة أمتار.',
          ),
          Phrase(
            'Nach dem Schwimmen habe ich immer Hunger.',
            'أجوع دائماً بعد السباحة.',
          ),
          Phrase(
            'Das Bad schließt um einundzwanzig Uhr.',
            'يغلق المسبح في التاسعة مساءً.',
          ),
          Phrase(
            'Leg dich mit nassen Haaren nicht in die Sonne!',
            'لا تستلقِ في الشمس وشعرك مبلّل!',
          ),
        ],
        questions: [
          Phrase('Wo hast du schwimmen gelernt?', 'أين تعلّمت السباحة؟'),
          Phrase(
            'Schwimmst du lieber im Meer oder im Schwimmbad?',
            'هل تفضّل السباحة في البحر أم في المسبح؟',
          ),
          Phrase(
            'Warum sollen alle Kinder schwimmen lernen?',
            'لماذا ينبغي أن يتعلّم كل الأطفال السباحة؟',
          ),
          Phrase(
            'Welchen Sport kann man gut im Winter machen?',
            'أيّ رياضة تناسب الشتاء؟',
          ),
          Phrase('Was ist im Schwimmbad verboten?', 'ما الممنوع في المسبح؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-going-out',
    titleGerman: 'Am Abend ausgehen',
    title: 'الخروج في المساء',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Niklas',
            'Was machen wir heute Abend? Ich will nicht zu Hause sitzen.',
            'ماذا نفعل هذا المساء؟ لا أريد أن أبقى في البيت.',
          ),
          DialogueLine(
            'Dalia',
            'Am Rathausplatz ist ein Straßenfest mit Musik und Essen.',
            'يوجد في ساحة البلدية مهرجان شارع فيه موسيقى وطعام.',
          ),
          DialogueLine(
            'Niklas',
            'Klingt gut! Wann treffen wir uns?',
            'فكرة جيّدة! متى نلتقي؟',
          ),
          DialogueLine(
            'Dalia',
            'Um sieben vor dem Kino? Dann ist es noch nicht so voll.',
            'في السابعة أمام السينما؟ لن يكون الزحام شديداً حينها.',
          ),
          DialogueLine(
            'Niklas',
            'Halb acht ist mir lieber, weil ich bis sieben arbeite.',
            'أفضّل السابعة والنصف لأنني أعمل حتى السابعة.',
          ),
          DialogueLine(
            'Dalia',
            'In Ordnung. Zieh dich warm an, abends wird es kühl!',
            'حسناً. البس ثياباً دافئة، فالجوّ يبرد مساءً!',
          ),
        ],
        phrases: [
          Phrase(
            'Ich gehe selten aus, weil ich früh aufstehe.',
            'نادراً ما أخرج مساءً لأنني أستيقظ باكراً.',
          ),
          Phrase(
            'Wir haben einen Tisch für vier Leute.',
            'عندنا طاولة لأربعة أشخاص.',
          ),
          Phrase(
            'Wer bringt uns später nach Hause?',
            'من سيوصلنا إلى البيت لاحقاً؟',
          ),
          Phrase(
            'Gestern waren wir bis Mitternacht unterwegs.',
            'بقينا أمس في الخارج حتى منتصف الليل.',
          ),
          Phrase(
            'Ohne Karte kommt man hier nicht hinein.',
            'لا يمكن الدخول هنا بلا تذكرة.',
          ),
          Phrase('Lass uns noch einen Tee trinken.', 'هيّا نشرب شاياً أيضاً.'),
          Phrase('Hier ist es mir zu voll.', 'المكان مزدحم جداً بالنسبة إليّ.'),
          Phrase(
            'Der letzte Bus fährt um halb eins.',
            'تنطلق آخر حافلة في الثانية عشرة والنصف ليلاً.',
          ),
          Phrase(
            'Das war ein lustiger Abend mit euch!',
            'كانت أمسية ممتعة معكم!',
          ),
          Phrase('Sag mir Bescheid, wenn du da bist.', 'أخبرني عندما تصل.'),
        ],
        questions: [
          Phrase(
            'Wohin gehst du am Abend gern?',
            'إلى أين تحبّ أن تذهب مساءً؟',
          ),
          Phrase(
            'Was ziehst du an, wenn du ausgehst?',
            'ماذا تلبس عندما تخرج؟',
          ),
          Phrase(
            'Wie lange bleibst du am Wochenende wach?',
            'حتى متى تسهر في نهاية الأسبوع؟',
          ),
          Phrase(
            'Was kann man bei euch abends ohne Geld machen?',
            'ماذا يمكن أن يفعل المرء مساءً عندكم بلا نقود؟',
          ),
          Phrase(
            'Mit wem hattest du zuletzt einen schönen Abend?',
            'مع من قضيت آخر أمسية جميلة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-travel-agency',
    titleGerman: 'Im Reisebüro',
    title: 'في وكالة السفر',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Berater',
            'Wohin möchten Sie denn gern fahren?',
            'إلى أين تودّين السفر؟',
          ),
          DialogueLine(
            'Frau Selmi',
            'Irgendwohin, wo es warm ist. Und es darf nicht zu teuer sein.',
            'إلى مكان دافئ. وينبغي ألّا يكون غالياً.',
          ),
          DialogueLine(
            'Berater',
            'Was halten Sie von Kreta? Eine Woche mit Flug für 480 Euro.',
            'ما رأيك في كريت؟ أسبوع مع الطيران بـ480 يورو.',
          ),
          DialogueLine(
            'Frau Selmi',
            'Ist das Hotel direkt am Strand?',
            'هل الفندق على الشاطئ مباشرة؟',
          ),
          DialogueLine(
            'Berater',
            'Fast. Sie gehen fünf Minuten zu Fuß, und das Frühstück ist dabei.',
            'تقريباً. خمس دقائق مشياً، والفطور محسوب.',
          ),
          DialogueLine(
            'Frau Selmi',
            'Das klingt gut. Ich spreche heute Abend mit meinem Mann darüber.',
            'يبدو ذلك جيّداً. سأتحدّث عنه هذا المساء مع زوجي.',
          ),
        ],
        phrases: [
          Phrase(
            'Wir möchten im September verreisen.',
            'نريد أن نسافر في سبتمبر.',
          ),
          Phrase(
            'Mit Kindern brauchen wir ein großes Zimmer.',
            'نحتاج مع الأطفال إلى غرفة كبيرة.',
          ),
          Phrase(
            'Kann ich die Reise noch kostenlos absagen?',
            'هل يمكنني أن ألغي الرحلة مجّاناً؟',
          ),
          Phrase(
            'Der Flug dauert ungefähr drei Stunden.',
            'تستغرق الرحلة بالطائرة نحو ثلاث ساعات.',
          ),
          Phrase(
            'Brauche ich für dieses Land ein Visum?',
            'هل أحتاج إلى تأشيرة لهذا البلد؟',
          ),
          Phrase(
            'Im Winter ist es dort am billigsten.',
            'الأسعار هناك أرخص ما تكون في الشتاء.',
          ),
          Phrase(
            'Wir haben eine Rundreise durch Marokko gemacht.',
            'قمنا بجولة في المغرب.',
          ),
          Phrase(
            'Bitte geben Sie mir einen Prospekt mit.',
            'أعطني كتيّباً من فضلك.',
          ),
          Phrase(
            'Ich möchte lieber ohne Gruppe reisen.',
            'أفضّل السفر بلا مجموعة.',
          ),
          Phrase(
            'Die Reiseversicherung kostet zwanzig Euro.',
            'تأمين السفر بعشرين يورو.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Land möchtest du als Nächstes sehen?',
            'أيّ بلد تريد أن تراه بعد ذلك؟',
          ),
          Phrase(
            'Planst du deine Reisen gern genau?',
            'هل تحبّ أن تخطّط لرحلاتك بدقّة؟',
          ),
          Phrase('Wie viel Gepäck nimmst du mit?', 'كم من الأمتعة تأخذ معك؟'),
          Phrase(
            'Was war dein schönstes Erlebnis auf einer Reise?',
            'ما أجمل ما عشته في رحلة؟',
          ),
          Phrase(
            'Fliegst du gern, oder hast du Angst davor?',
            'هل تحبّ الطيران أم تخاف منه؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-optician',
    titleGerman: 'Beim Optiker',
    title: 'عند بائع النظّارات',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Optikerin',
            'Können Sie die Zahlen dort lesen?',
            'هل تستطيع أن تقرأ الأرقام هناك؟',
          ),
          DialogueLine(
            'Slim',
            'Die großen ja, aber die kleinen sehe ich nicht richtig.',
            'الكبيرة نعم، لكنني لا أرى الصغيرة جيّداً.',
          ),
          DialogueLine(
            'Optikerin',
            'Dann brauchen Sie eine Brille, besonders zum Autofahren.',
            'تحتاج إذن إلى نظّارة، وبخاصّة للقيادة.',
          ),
          DialogueLine(
            'Slim',
            'Das habe ich mir gedacht. Welche passt denn zu meinem Gesicht?',
            'ظننت ذلك. أيّها يناسب وجهي؟',
          ),
          DialogueLine(
            'Optikerin',
            'Probieren Sie mal die runde hier. Die ist leicht und modern.',
            'جرّب هذه المستديرة. إنها خفيفة وعصرية.',
          ),
          DialogueLine(
            'Slim',
            'Die gefällt mir! Wie lange dauert es, bis sie fertig ist?',
            'تعجبني! كم يستغرق تجهيزها؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich trage seit der Schule eine Brille.',
            'ألبس نظّارة منذ المدرسة.',
          ),
          Phrase(
            'Meine Augen sind abends oft müde.',
            'تتعب عيناي كثيراً في المساء.',
          ),
          Phrase(
            'Mit Kontaktlinsen komme ich nicht zurecht.',
            'لا أرتاح للعدسات اللاصقة.',
          ),
          Phrase(
            'Ohne Brille kann ich nichts lesen.',
            'لا أستطيع أن أقرأ شيئاً بلا نظّارة.',
          ),
          Phrase('Ist der Sehtest kostenlos?', 'هل فحص النظر مجّاني؟'),
          Phrase(
            'Dieses Modell ist mir zu dunkel.',
            'هذا الطراز داكن جداً بالنسبة إليّ.',
          ),
          Phrase(
            'Mein Kind hat seine Brille kaputt gemacht.',
            'كسر طفلي نظّارته.',
          ),
          Phrase(
            'Können Sie die Schrauben fester machen?',
            'هل يمكنك أن تشدّ البراغي؟',
          ),
          Phrase(
            'Eine Sonnenbrille brauche ich auch noch.',
            'أحتاج أيضاً إلى نظّارة شمسية.',
          ),
          Phrase(
            'Zahlt die Krankenkasse einen Teil davon?',
            'هل يدفع التأمين الصحّي جزءاً منها؟',
          ),
        ],
        questions: [
          Phrase(
            'Trägst du eine Brille oder Kontaktlinsen?',
            'هل تلبس نظّارة أم عدسات لاصقة؟',
          ),
          Phrase(
            'Wie viele Stunden am Tag schaust du auf einen Bildschirm?',
            'كم ساعة في اليوم تنظر إلى شاشة؟',
          ),
          Phrase(
            'Was kann man für gesunde Augen tun?',
            'ماذا يمكن أن نفعل من أجل عيون سليمة؟',
          ),
          Phrase(
            'Wer hilft dir, wenn du dir etwas Neues zum Anziehen kaufst?',
            'من يساعدك عندما تشتري شيئاً جديداً للّبس؟',
          ),
          Phrase(
            'Kaufst du dir lieber eine teure Sache oder drei billige?',
            'هل تفضّل شراء شيء واحد غالٍ أم ثلاثة رخيصة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-party-planning',
    titleGerman: 'Eine Party planen',
    title: 'التخطيط لحفلة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Lukas',
            'Mira wird am Freitag dreißig. Wollen wir sie überraschen?',
            'ستبلغ ميرا الثلاثين يوم الجمعة. هل نفاجئها؟',
          ),
          DialogueLine(
            'Yasmin',
            'Oh ja! Bei wem feiern wir denn?',
            'أوه نعم! عند من نحتفل؟',
          ),
          DialogueLine(
            'Lukas',
            'Bei mir, meine Wohnung ist groß genug. Kannst du einen Kuchen backen?',
            'عندي، شقّتي كبيرة بما يكفي. هل يمكنك أن تخبزي كعكة؟',
          ),
          DialogueLine(
            'Yasmin',
            'Klar. Und wer sagt den anderen Bescheid?',
            'طبعاً. ومن يخبر الآخرين؟',
          ),
          DialogueLine(
            'Lukas',
            'Das mache ich heute noch. Aber Mira darf nichts merken!',
            'سأفعل ذلك اليوم. لكن يجب ألّا تلاحظ ميرا شيئاً!',
          ),
          DialogueLine(
            'Yasmin',
            'Ich sage ihr einfach, dass wir zusammen essen gehen.',
            'سأقول لها ببساطة إننا سنذهب للأكل معاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Jeder bringt etwas zu essen mit.',
            'يُحضر كل واحد شيئاً للأكل.',
          ),
          Phrase(
            'Wir brauchen noch Teller und Gläser.',
            'ما زلنا نحتاج إلى صحون وأكواب.',
          ),
          Phrase('Wie viele Leute hast du eingeladen?', 'كم شخصاً دعوت؟'),
          Phrase('Um die Musik kümmert sich Jonas.', 'يهتمّ يوناس بالموسيقى.'),
          Phrase(
            'Ich habe noch keine Idee für ein Geschenk.',
            'ليست عندي بعد فكرة لهدية.',
          ),
          Phrase(
            'Legen wir alle zusammen Geld für ein Fahrrad?',
            'هل نجمع النقود معاً لشراء درّاجة؟',
          ),
          Phrase('Die Überraschung hat geklappt!', 'نجحت المفاجأة!'),
          Phrase('Sie hat sich riesig gefreut.', 'فرحت كثيراً جداً.'),
          Phrase(
            'Bitte zieht im Flur die Schuhe aus.',
            'اخلعوا أحذيتكم في الممرّ من فضلكم.',
          ),
          Phrase('Morgen räumen wir gemeinsam auf.', 'غداً نرتّب المكان معاً.'),
        ],
        questions: [
          Phrase(
            'Magst du Überraschungen? Warum oder warum nicht?',
            'هل تحبّ المفاجآت؟ لماذا نعم أو لا؟',
          ),
          Phrase(
            'Was gehört für dich zu einer guten Party?',
            'ما الذي يجب أن يتوفّر برأيك في حفلة جيّدة؟',
          ),
          Phrase(
            'Welches Geschenk hat dich besonders gefreut?',
            'أيّ هدية أفرحتك كثيراً؟',
          ),
          Phrase(
            'Kochst du selbst, wenn du Gäste hast?',
            'هل تطبخ بنفسك عندما يأتيك ضيوف؟',
          ),
          Phrase(
            'Wen lädst du zu deinem nächsten Geburtstag ein?',
            'من تدعو إلى عيد ميلادك القادم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-volunteering',
    titleGerman: 'Ehrenamtlich helfen',
    title: 'العمل التطوّعي',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Frau Engel',
            'Schön, dass Sie helfen möchten! Was machen Sie gern?',
            'جميل أنك تريد أن تساعد! ماذا تحبّ أن تفعل؟',
          ),
          DialogueLine(
            'Bassem',
            'Ich kann gut kochen, und ich spreche drei Sprachen.',
            'أجيد الطبخ وأتكلّم ثلاث لغات.',
          ),
          DialogueLine(
            'Frau Engel',
            'Wunderbar! Jeden Donnerstag kochen wir für alte Menschen.',
            'رائع! نطبخ كل خميس للمسنّين.',
          ),
          DialogueLine(
            'Bassem',
            'Da habe ich frei. Wie viele Leute kommen denn?',
            'أكون حرّاً في ذلك اليوم. كم شخصاً يأتي؟',
          ),
          DialogueLine(
            'Frau Engel',
            'Ungefähr dreißig. Nach dem Essen spielen wir oft noch Karten.',
            'نحو ثلاثين. وبعد الأكل نلعب الورق كثيراً.',
          ),
          DialogueLine(
            'Bassem',
            'Dann lerne ich auch neue Leute kennen. Ich bin dabei!',
            'هكذا أتعرّف أيضاً إلى أناس جدد. أنا معكم!',
          ),
        ],
        phrases: [
          Phrase(
            'Ich helfe einmal pro Woche im Tierheim.',
            'أساعد مرّة في الأسبوع في ملجأ الحيوانات.',
          ),
          Phrase('Dafür bekomme ich kein Geld.', 'لا أتقاضى مالاً مقابل ذلك.'),
          Phrase(
            'Wir sammeln Spielzeug für arme Kinder.',
            'نجمع ألعاباً للأطفال الفقراء.',
          ),
          Phrase(
            'Es macht Spaß, anderen eine Freude zu machen.',
            'من الممتع أن نُدخل الفرح على الآخرين.',
          ),
          Phrase(
            'Der Verein sucht noch Helfer.',
            'ما زالت الجمعية تبحث عن متطوّعين.',
          ),
          Phrase(
            'Meine Nachbarin ist krank, deshalb kaufe ich für sie ein.',
            'جارتي مريضة، لذلك أشتري لها حاجاتها.',
          ),
          Phrase(
            'Ich lese im Altenheim Geschichten vor.',
            'أقرأ القصص في دار المسنّين.',
          ),
          Phrase(
            'Zusammen können wir viel schaffen.',
            'معاً نستطيع أن ننجز الكثير.',
          ),
          Phrase(
            'Wie viel Zeit haben Sie in der Woche?',
            'كم من الوقت عندك في الأسبوع؟',
          ),
          Phrase(
            'Dabei übe ich auch mein Deutsch.',
            'أتدرّب بذلك أيضاً على الألمانية.',
          ),
        ],
        questions: [
          Phrase('Wem hilfst du regelmäßig?', 'من تساعد بانتظام؟'),
          Phrase(
            'Welche Hilfe hast du selbst schon bekommen?',
            'أيّ مساعدة تلقّيتها أنت؟',
          ),
          Phrase(
            'Was brauchen alte Menschen in deiner Stadt?',
            'إلى ماذا يحتاج المسنّون في مدينتك؟',
          ),
          Phrase(
            'Kann man auch mit wenig Zeit helfen? Wie?',
            'هل يمكن أن نساعد حتى بوقت قليل؟ كيف؟',
          ),
          Phrase(
            'Was kannst du gut und möchtest es anderen zeigen?',
            'ما الذي تجيده وتريد أن تعلّمه للآخرين؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-bank-account',
    titleGerman: 'Ein Konto eröffnen',
    title: 'فتح حساب مصرفي',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Bankangestellte',
            'Bitte nehmen Sie Platz. Sie möchten also ein Konto bei uns eröffnen?',
            'تفضّل بالجلوس. تريد إذن أن تفتح حساباً عندنا؟',
          ),
          DialogueLine(
            'Hatem',
            'Ja, weil ich ab nächstem Monat hier arbeite.',
            'نعم، لأنني سأعمل هنا ابتداءً من الشهر القادم.',
          ),
          DialogueLine(
            'Bankangestellte',
            'Haben Sie Ihren Pass und die Meldebescheinigung dabei?',
            'هل معك جواز سفرك وشهادة السكن؟',
          ),
          DialogueLine(
            'Hatem',
            'Hier, bitte. Kostet das Konto etwas?',
            'تفضّلي. هل للحساب تكلفة؟',
          ),
          DialogueLine(
            'Bankangestellte',
            'Es ist kostenlos, wenn jeden Monat Ihr Gehalt darauf kommt.',
            'هو مجّاني إذا كان راتبك يُحوَّل إليه كل شهر.',
          ),
          DialogueLine(
            'Hatem',
            'Gut. Und wann bekomme ich die Karte?',
            'جيّد. ومتى أستلم البطاقة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte Geld in meine Heimat schicken.',
            'أريد أن أرسل مالاً إلى بلدي.',
          ),
          Phrase(
            'Die Geheimzahl kommt in einem anderen Brief.',
            'يصل الرقم السرّي في رسالة أخرى.',
          ),
          Phrase(
            'Der Automat hat meine Karte nicht zurückgegeben.',
            'لم يُعد الصرّاف الآلي بطاقتي.',
          ),
          Phrase(
            'Ich spare jeden Monat fünfzig Euro.',
            'أدّخر كل شهر خمسين يورو.',
          ),
          Phrase(
            'Bitte unterschreiben Sie hier und auf Seite drei.',
            'وقّع هنا وفي الصفحة الثالثة من فضلك.',
          ),
          Phrase(
            'Die Miete geht am Ersten vom Konto ab.',
            'يُسحب الإيجار من الحساب في أوّل الشهر.',
          ),
          Phrase(
            'Ich sehe mein Konto auch auf dem Handy.',
            'أرى حسابي أيضاً على الهاتف.',
          ),
          Phrase(
            'Haben Sie eine Filiale im Zentrum?',
            'هل عندكم فرع في وسط المدينة؟',
          ),
          Phrase(
            'Zeigen Sie Ihre Geheimzahl niemandem!',
            'لا تُطلع أحداً على رقمك السرّي!',
          ),
          Phrase(
            'Am Monatsende habe ich kaum noch Geld.',
            'لا يكاد يبقى عندي مال في آخر الشهر.',
          ),
        ],
        questions: [
          Phrase(
            'Wofür gibst du das meiste Geld aus?',
            'على ماذا تنفق أكثر مالك؟',
          ),
          Phrase(
            'Bezahlst du lieber bar oder mit Karte?',
            'هل تفضّل الدفع نقداً أم بالبطاقة؟',
          ),
          Phrase('Wofür möchtest du sparen?', 'من أجل ماذا تريد أن تدّخر؟'),
          Phrase('Leihst du Freunden Geld?', 'هل تُقرض أصدقاءك المال؟'),
          Phrase(
            'Wie lernen Kinder den Umgang mit Geld?',
            'كيف يتعلّم الأطفال التعامل مع المال؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-garden',
    titleGerman: 'Im Garten',
    title: 'في الحديقة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Herr Baum',
            'Na, was wollen Sie hier alles pflanzen?',
            'ماذا تريدين أن تزرعي هنا؟',
          ),
          DialogueLine(
            'Olfa',
            'Tomaten und Paprika. Und Blumen, weil ich Farben liebe.',
            'الطماطم والفلفل. والأزهار لأنني أحبّ الألوان.',
          ),
          DialogueLine(
            'Herr Baum',
            'Für Tomaten ist es im April noch zu kalt. Warten Sie bis Mitte Mai.',
            'ما زال الجوّ بارداً على الطماطم في أبريل. انتظري حتى منتصف مايو.',
          ),
          DialogueLine(
            'Olfa',
            'Gut, dass Sie das sagen! Wie oft muss ich gießen?',
            'جيّد أنك قلت ذلك! كم مرّة يجب أن أسقي؟',
          ),
          DialogueLine(
            'Herr Baum',
            'Im Sommer jeden Abend. Ich habe noch eine Gießkanne für Sie.',
            'كل مساء في الصيف. عندي مرشّة ماء إضافية لك.',
          ),
          DialogueLine(
            'Olfa',
            'Sie sind sehr nett. Die ersten Tomaten sind dann für Sie!',
            'أنت لطيف جداً. ستكون أوّل حبّات الطماطم لك!',
          ),
        ],
        phrases: [
          Phrase(
            'Der Apfelbaum ist älter als ich.',
            'شجرة التفّاح أكبر منّي سنّاً.',
          ),
          Phrase(
            'Bei uns wachsen Zitronen im Garten.',
            'ينمو الليمون في حديقتنا.',
          ),
          Phrase('Die Rosen riechen wunderbar.', 'رائحة الورود رائعة.'),
          Phrase(
            'Am Samstag muss ich den Rasen mähen.',
            'يجب أن أقصّ العشب يوم السبت.',
          ),
          Phrase('Auf dem Balkon habe ich Kräuter.', 'عندي أعشاب على الشرفة.'),
          Phrase('Die Pflanze ist ganz trocken.', 'النبتة يابسة تماماً.'),
          Phrase(
            'Wir haben den ganzen Nachmittag gegrillt.',
            'قضينا بعد الظهر كله في الشواء.',
          ),
          Phrase(
            'In der Erde sind viele Würmer.',
            'توجد في التربة ديدان كثيرة.',
          ),
          Phrase('Eigenes Gemüse schmeckt am besten.', 'خضر حديقتك هي الأطيب.'),
          Phrase(
            'Hinter dem Haus steht eine alte Bank.',
            'يوجد مقعد قديم خلف البيت.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Blumen magst du besonders?',
            'أيّ أزهار تحبّ بشكل خاص؟',
          ),
          Phrase(
            'Hast du Pflanzen in deiner Wohnung?',
            'هل عندك نباتات في شقّتك؟',
          ),
          Phrase(
            'Was wächst in deiner Heimat gut?',
            'ماذا ينمو جيّداً في بلدك؟',
          ),
          Phrase(
            'Wo sitzt du bei schönem Wetter am liebsten?',
            'أين تفضّل الجلوس عندما يكون الطقس جميلاً؟',
          ),
          Phrase(
            'Was würdest du in einem eigenen Garten machen?',
            'ماذا كنت ستفعل لو كانت لك حديقة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-old-friends',
    titleGerman: 'Alte Freunde treffen',
    title: 'لقاء أصدقاء قدامى',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Eva',
            'Anis? Bist du das wirklich?',
            'أنيس؟ أهذا أنت حقاً؟',
          ),
          DialogueLine(
            'Anis',
            'Eva! Wir haben uns ja ewig nicht gesehen!',
            'إيفا! لم نلتقِ منذ زمن طويل!',
          ),
          DialogueLine(
            'Eva',
            'Zehn Jahre, glaube ich. Was machst du jetzt?',
            'عشر سنوات على ما أظنّ. ماذا تفعل الآن؟',
          ),
          DialogueLine(
            'Anis',
            'Ich bin Krankenpfleger geworden und habe zwei Kinder. Und du?',
            'أصبحت ممرّضاً وعندي طفلان. وأنت؟',
          ),
          DialogueLine(
            'Eva',
            'Ich wohne seit Kurzem wieder hier. Hast du Zeit für einen Kaffee?',
            'عدت للسكن هنا منذ وقت قصير. هل عندك وقت لفنجان قهوة؟',
          ),
          DialogueLine(
            'Anis',
            'Heute leider nicht, aber gib mir deine Nummer!',
            'ليس اليوم للأسف، لكن أعطيني رقمك!',
          ),
        ],
        phrases: [
          Phrase('Du hast dich gar nicht verändert!', 'لم تتغيّر أبداً!'),
          Phrase(
            'Erinnerst du dich noch an unseren Lehrer?',
            'هل ما زلت تتذكّر معلّمنا؟',
          ),
          Phrase(
            'Wir waren damals immer zusammen.',
            'كنّا دائماً معاً في ذلك الوقت.',
          ),
          Phrase('Ich habe oft an dich gedacht.', 'فكّرت فيك كثيراً.'),
          Phrase(
            'Bist du inzwischen verheiratet?',
            'هل تزوّجت في هذه الأثناء؟',
          ),
          Phrase('Lass uns in Kontakt bleiben.', 'لنبقَ على اتصال.'),
          Phrase(
            'Meine beste Freundin wohnt heute in Kanada.',
            'تسكن أعزّ صديقاتي اليوم في كندا.',
          ),
          Phrase(
            'Wir schreiben uns zum Geburtstag.',
            'نكتب بعضنا لبعض في أعياد الميلاد.',
          ),
          Phrase(
            'Er hat früher lange Haare gehabt.',
            'كان شعره طويلاً في السابق.',
          ),
          Phrase(
            'Schön, dass wir uns wiedergefunden haben!',
            'جميل أننا التقينا من جديد!',
          ),
        ],
        questions: [
          Phrase(
            'Wen möchtest du gern wiedersehen?',
            'من تودّ أن تراه من جديد؟',
          ),
          Phrase(
            'Wie lange kennst du deinen besten Freund schon?',
            'منذ متى تعرف أعزّ أصدقائك؟',
          ),
          Phrase(
            'Was hat sich in deinem Leben in den letzten Jahren geändert?',
            'ما الذي تغيّر في حياتك في السنوات الأخيرة؟',
          ),
          Phrase(
            'Wie bleibst du mit Freunden in anderen Ländern in Kontakt?',
            'كيف تبقى على اتصال بأصدقائك في بلدان أخرى؟',
          ),
          Phrase('Was macht einen guten Freund aus?', 'ما صفات الصديق الجيّد؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-emergency',
    titleGerman: 'Ein Notfall',
    title: 'حالة طارئة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Notrufzentrale',
            'Notruf, was ist passiert?',
            'الطوارئ، ماذا حدث؟',
          ),
          DialogueLine(
            'Aida',
            'Mein Nachbar ist von der Leiter gefallen und kann nicht aufstehen.',
            'سقط جاري عن السلّم ولا يستطيع أن ينهض.',
          ),
          DialogueLine(
            'Notrufzentrale',
            'Wo sind Sie genau?',
            'أين أنت بالضبط؟',
          ),
          DialogueLine(
            'Aida',
            'In der Lindenstraße 14, hinter dem Haus im Hof.',
            'في شارع ليندن رقم 14، في الفناء خلف البيت.',
          ),
          DialogueLine(
            'Notrufzentrale',
            'Ist er wach und spricht er mit Ihnen?',
            'هل هو واعٍ ويتكلّم معك؟',
          ),
          DialogueLine(
            'Aida',
            'Ja, aber sein Bein tut sehr weh. Bitte kommen Sie schnell!',
            'نعم، لكن ساقه تؤلمه كثيراً. تعالوا بسرعة من فضلكم!',
          ),
        ],
        phrases: [
          Phrase('Der Krankenwagen ist unterwegs.', 'سيارة الإسعاف في الطريق.'),
          Phrase(
            'Bleiben Sie ruhig und legen Sie nicht auf!',
            'ابقَ هادئاً ولا تغلق الخطّ!',
          ),
          Phrase('In der Küche brennt es!', 'يوجد حريق في المطبخ!'),
          Phrase('Zwei Personen sind verletzt.', 'أُصيب شخصان.'),
          Phrase('Er hat sich in den Finger geschnitten.', 'جرح إصبعه.'),
          Phrase('Die Wunde blutet stark.', 'الجرح ينزف بشدّة.'),
          Phrase('Wo ist der nächste Notausgang?', 'أين أقرب مخرج طوارئ؟'),
          Phrase(
            'Haben Sie Verbandszeug im Auto?',
            'هل عندك ضمادات في السيارة؟',
          ),
          Phrase('Bewegen Sie den Arm bitte nicht.', 'لا تحرّك ذراعك من فضلك.'),
          Phrase(
            'Zum Glück ist nichts Schlimmes passiert.',
            'لحسن الحظ لم يحدث شيء خطير.',
          ),
        ],
        questions: [
          Phrase('Welche Notrufnummern kennst du?', 'أيّ أرقام طوارئ تعرف؟'),
          Phrase(
            'Hast du schon einmal einen Unfall gesehen?',
            'هل رأيت حادثاً من قبل؟',
          ),
          Phrase(
            'Was muss man am Telefon bei einem Notfall sagen?',
            'ماذا يجب أن يُقال في الهاتف عند الطوارئ؟',
          ),
          Phrase(
            'Hast du einen Erste-Hilfe-Kurs gemacht?',
            'هل أخذت دورة إسعافات أوّلية؟',
          ),
          Phrase(
            'Welche Medikamente hast du immer zu Hause?',
            'أيّ أدوية تكون دائماً عندك في البيت؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-learning-german',
    titleGerman: 'Deutsch lernen',
    title: 'تعلّم الألمانية',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Martin',
            'Dein Deutsch ist richtig gut geworden! Wie hast du das gemacht?',
            'أصبحت لغتك الألمانية جيّدة حقاً! كيف فعلت ذلك؟',
          ),
          DialogueLine(
            'Zeineb',
            'Ich lerne jeden Tag ein bisschen, auch wenn ich müde bin.',
            'أتعلّم قليلاً كل يوم، حتى عندما أكون متعبة.',
          ),
          DialogueLine(
            'Martin',
            'Und was findest du am schwierigsten?',
            'وما الأصعب عندك؟',
          ),
          DialogueLine(
            'Zeineb',
            'Die Artikel! Bei „der“, „die“ und „das“ mache ich noch Fehler.',
            'أدوات التعريف! ما زلت أخطئ في «دير» و«دي» و«داس».',
          ),
          DialogueLine(
            'Martin',
            'Das ist nicht schlimm. Man versteht dich trotzdem.',
            'لا بأس بذلك. يفهمك الناس مع ذلك.',
          ),
          DialogueLine(
            'Zeineb',
            'Danke! Sprich bitte immer Deutsch mit mir, das hilft mir sehr.',
            'شكراً! تكلّم معي دائماً بالألمانية من فضلك، فهذا يساعدني كثيراً.',
          ),
        ],
        phrases: [
          Phrase(
            'Ich schreibe neue Wörter auf kleine Karten.',
            'أكتب الكلمات الجديدة على بطاقات صغيرة.',
          ),
          Phrase(
            'Am Anfang habe ich fast nichts verstanden.',
            'لم أكن أفهم شيئاً تقريباً في البداية.',
          ),
          Phrase(
            'Kannst du mich bitte korrigieren?',
            'هل يمكنك أن تصحّح لي من فضلك؟',
          ),
          Phrase(
            'Ich brauche das Zertifikat für die Arbeit.',
            'أحتاج إلى الشهادة من أجل العمل.',
          ),
          Phrase(
            'Dieses Wort höre ich zum ersten Mal.',
            'أسمع هذه الكلمة لأوّل مرّة.',
          ),
          Phrase(
            'Auf Arabisch schreibt man von rechts nach links.',
            'تُكتب العربية من اليمين إلى اليسار.',
          ),
          Phrase(
            'Ich traue mich jetzt mehr zu sprechen.',
            'أصبحت أكثر جرأة على الكلام.',
          ),
          Phrase(
            'Beim Hören verstehe ich mehr als früher.',
            'أفهم عند السماع أكثر من قبل.',
          ),
          Phrase(
            'In drei Monaten mache ich die nächste Prüfung.',
            'سأجتاز الامتحان القادم بعد ثلاثة أشهر.',
          ),
          Phrase(
            'Lange Wörter kann man gut in Teile trennen.',
            'يمكن تقسيم الكلمات الطويلة إلى أجزاء.',
          ),
        ],
        questions: [
          Phrase(
            'Seit wann lernst du Deutsch, und wo hast du angefangen?',
            'منذ متى تتعلّم الألمانية، وأين بدأت؟',
          ),
          Phrase('Wie merkst du dir neue Wörter?', 'كيف تحفظ الكلمات الجديدة؟'),
          Phrase(
            'Wo sprichst du außerhalb des Kurses Deutsch?',
            'أين تتكلّم الألمانية خارج الدورة؟',
          ),
          Phrase(
            'Welche Sprache klingt für dich am schönsten?',
            'أيّ لغة هي الأجمل وقعاً عندك؟',
          ),
          Phrase(
            'Was war dein lustigster Fehler auf Deutsch?',
            'ما أطرف خطأ ارتكبته بالألمانية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-clothes-swap',
    titleGerman: 'Was soll ich anziehen?',
    title: 'ماذا ألبس؟',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Lara',
            'Warum liegen alle deine Hemden auf dem Bett?',
            'لماذا كل قمصانك على السرير؟',
          ),
          DialogueLine(
            'Moez',
            'Morgen ist mein Vorstellungsgespräch und ich finde nichts Passendes.',
            'غداً مقابلة عملي ولا أجد شيئاً مناسباً.',
          ),
          DialogueLine(
            'Lara',
            'Zieh doch das blaue Hemd mit der grauen Hose an.',
            'البس القميص الأزرق مع السروال الرمادي.',
          ),
          DialogueLine(
            'Moez',
            'Ist das nicht zu langweilig?',
            'أليس ذلك مملّاً جداً؟',
          ),
          DialogueLine(
            'Lara',
            'Nein, das sieht seriös aus. Aber die alten Turnschuhe gehen gar nicht!',
            'لا، يبدو ذلك جدّياً. لكن حذاء الرياضة القديم غير مقبول أبداً!',
          ),
          DialogueLine(
            'Moez',
            'Dann nehme ich die schwarzen Schuhe. Danke für deinen Rat!',
            'سألبس الحذاء الأسود إذن. شكراً على نصيحتك!',
          ),
        ],
        phrases: [
          Phrase(
            'Dieser Pullover ist wärmer als der andere.',
            'هذه الكنزة أدفأ من الأخرى.',
          ),
          Phrase(
            'Die Bluse muss man mit der Hand waschen.',
            'يجب غسل هذا القميص النسائي باليد.',
          ),
          Phrase(
            'Das Kleid steht dir ausgezeichnet.',
            'هذا الفستان يليق بك كثيراً.',
          ),
          Phrase('An der Jacke fehlt ein Knopf.', 'ينقص السترةَ زرّ.'),
          Phrase(
            'Meine Hose ist beim Waschen kleiner geworden.',
            'صغر سروالي عند الغسيل.',
          ),
          Phrase(
            'Das Muster gefällt mir nicht so gut.',
            'لا يعجبني هذا النقش كثيراً.',
          ),
          Phrase(
            'Im Büro tragen wir keine Krawatte.',
            'لا نلبس ربطة عنق في المكتب.',
          ),
          Phrase('Leihst du mir deinen Schal?', 'هل تعيرني وشاحك؟'),
          Phrase(
            'Die Ärmel sind ein bisschen zu lang.',
            'الأكمام طويلة قليلاً.',
          ),
          Phrase(
            'Für den Winter brauche ich gefütterte Stiefel.',
            'أحتاج للشتاء إلى حذاء عالٍ مبطّن.',
          ),
        ],
        questions: [
          Phrase(
            'Was trägst du am liebsten zu Hause?',
            'ماذا تفضّل أن تلبس في البيت؟',
          ),
          Phrase('Wie wichtig ist dir Mode?', 'ما مدى أهمّية الموضة عندك؟'),
          Phrase(
            'Was zieht man in deiner Heimat zu einem Fest an?',
            'ماذا يُلبس في الأعياد في بلدك؟',
          ),
          Phrase(
            'Welches Kleidungsstück hast du schon sehr lange?',
            'أيّ قطعة ملابس عندك منذ وقت طويل جداً؟',
          ),
          Phrase(
            'Muss man zu einem Vorstellungsgespräch besondere Kleidung tragen?',
            'هل يجب لبس ثياب خاصة في مقابلة العمل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-recipe',
    titleGerman: 'Ein Rezept erklären',
    title: 'شرح وصفة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Jule',
            'Das riecht ja toll! Was kochst du da?',
            'ما أطيب هذه الرائحة! ماذا تطبخ؟',
          ),
          DialogueLine(
            'Khaled',
            'Couscous mit Gemüse und Lamm. Das Rezept ist von meiner Mutter.',
            'كسكسي بالخضر ولحم الضأن. الوصفة من أمّي.',
          ),
          DialogueLine(
            'Jule',
            'Ist es schwer? Was muss man zuerst machen?',
            'هل هو صعب؟ ما الذي يجب فعله أوّلاً؟',
          ),
          DialogueLine(
            'Khaled',
            'Zuerst brät man das Fleisch mit Zwiebeln an. Dann kommt das Gemüse dazu.',
            'يُقلى أوّلاً اللحم مع البصل. ثم تُضاف الخضر.',
          ),
          DialogueLine(
            'Jule',
            'Und wie lange muss alles kochen?',
            'وكم يجب أن يُطبخ كل ذلك؟',
          ),
          DialogueLine(
            'Khaled',
            'Ungefähr eine Stunde. Setz dich, du isst natürlich mit!',
            'نحو ساعة. اجلسي، ستأكلين معنا طبعاً!',
          ),
        ],
        phrases: [
          Phrase(
            'Man braucht dafür vier Eier und etwas Mehl.',
            'نحتاج لذلك إلى أربع بيضات وقليل من الطحين.',
          ),
          Phrase(
            'Schneiden Sie die Zwiebeln in kleine Stücke.',
            'قطّع البصل قطعاً صغيرة.',
          ),
          Phrase(
            'Zum Schluss gibt man Petersilie darüber.',
            'يُضاف البقدونس فوقه في النهاية.',
          ),
          Phrase(
            'Der Teig muss eine Stunde ruhen.',
            'يجب أن يرتاح العجين ساعة.',
          ),
          Phrase('Das Gericht kommt aus dem Süden.', 'هذا الطبق من الجنوب.'),
          Phrase('Ist das scharf?', 'هل هذا حارّ؟'),
          Phrase(
            'Ich nehme lieber Öl statt Butter.',
            'أفضّل الزيت بدل الزبدة.',
          ),
          Phrase('Probier mal, fehlt noch Salz?', 'ذُق، هل ينقصه ملح؟'),
          Phrase(
            'Den Ofen stellt man auf 180 Grad.',
            'تُضبط حرارة الفرن على 180 درجة.',
          ),
          Phrase(
            'Das Rezept schicke ich dir morgen.',
            'سأرسل إليك الوصفة غداً.',
          ),
        ],
        questions: [
          Phrase(
            'Was ist dein Lieblingsessen und wie macht man es?',
            'ما أكلتك المفضّلة وكيف تُحضَّر؟',
          ),
          Phrase(
            'Wer kocht in deiner Familie am besten?',
            'من أفضل من يطبخ في عائلتك؟',
          ),
          Phrase(
            'Welches deutsche Gericht hast du schon probiert?',
            'أيّ طبق ألماني ذقته؟',
          ),
          Phrase(
            'Was isst du, wenn es schnell gehen muss?',
            'ماذا تأكل عندما تكون مستعجلاً؟',
          ),
          Phrase('Welches Gewürz benutzt du oft?', 'أيّ بهار تستعمله كثيراً؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-city-country',
    titleGerman: 'Stadt oder Land?',
    title: 'المدينة أم الريف؟',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Ulla',
            'Willst du nicht auch aufs Dorf ziehen? Hier ist es so schön ruhig.',
            'ألا تريد أن تنتقل أنت أيضاً إلى القرية؟ الهدوء هنا جميل جداً.',
          ),
          DialogueLine(
            'Farouk',
            'Ruhig ist gut, aber wie kommst du zur Arbeit?',
            'الهدوء جيّد، لكن كيف تذهبين إلى العمل؟',
          ),
          DialogueLine(
            'Ulla',
            'Mit dem Auto, vierzig Minuten. Einen Bus gibt es nur zweimal am Tag.',
            'بالسيارة، أربعين دقيقة. الحافلة لا تمرّ إلا مرّتين في اليوم.',
          ),
          DialogueLine(
            'Farouk',
            'Siehst du? In der Stadt brauche ich nicht einmal ein Fahrrad.',
            'أترين؟ في المدينة لا أحتاج حتى إلى درّاجة.',
          ),
          DialogueLine(
            'Ulla',
            'Dafür bezahle ich weniger Miete und meine Kinder spielen draußen.',
            'في المقابل أدفع إيجاراً أقل وأولادي يلعبون في الخارج.',
          ),
          DialogueLine(
            'Farouk',
            'Das stimmt. Vielleicht komme ich erst einmal am Wochenende zu Besuch!',
            'هذا صحيح. ربما أزوركم أوّلاً في نهاية الأسبوع!',
          ),
        ],
        phrases: [
          Phrase(
            'In der Stadt ist immer etwas los.',
            'في المدينة يوجد دائماً ما يحدث.',
          ),
          Phrase(
            'Auf dem Dorf kennt jeder jeden.',
            'في القرية يعرف الجميع بعضهم بعضاً.',
          ),
          Phrase(
            'Der nächste Arzt ist zehn Kilometer entfernt.',
            'أقرب طبيب على بعد عشرة كيلومترات.',
          ),
          Phrase(
            'Hier kann man nachts die Sterne sehen.',
            'يمكن هنا رؤية النجوم ليلاً.',
          ),
          Phrase(
            'Im Zentrum findet man keinen Parkplatz.',
            'لا يجد المرء في وسط المدينة مكاناً لركن السيارة.',
          ),
          Phrase(
            'Ich bin in einem kleinen Ort aufgewachsen.',
            'نشأت في بلدة صغيرة.',
          ),
          Phrase(
            'Junge Leute ziehen oft in die Großstadt.',
            'ينتقل الشباب كثيراً إلى المدن الكبرى.',
          ),
          Phrase(
            'Unsere Stadt hat eine schöne Altstadt.',
            'في مدينتنا حيّ قديم جميل.',
          ),
          Phrase(
            'Der Weg zur Schule ist hier sicherer.',
            'الطريق إلى المدرسة هنا أكثر أماناً.',
          ),
          Phrase(
            'Abends sind die Straßen leer.',
            'تكون الشوارع خالية في المساء.',
          ),
        ],
        questions: [
          Phrase('Wo bist du aufgewachsen?', 'أين نشأت؟'),
          Phrase(
            'Was fehlt dir an dem Ort, wo du jetzt wohnst?',
            'ماذا ينقصك في المكان الذي تسكنه الآن؟',
          ),
          Phrase(
            'Welche Stadt findest du besonders schön?',
            'أيّ مدينة تجدها جميلة جداً؟',
          ),
          Phrase(
            'Was ist auf dem Land besser für Kinder?',
            'ما الأفضل للأطفال في الريف؟',
          ),
          Phrase(
            'Wo möchtest du leben, wenn du alt bist?',
            'أين تريد أن تعيش عندما تكبر في السنّ؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-pet-sitting',
    titleGerman: 'Der Hund der Nachbarn',
    title: 'كلب الجيران',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Herr Vogel',
            'Vielen Dank, dass Sie auf Bruno aufpassen!',
            'شكراً جزيلاً لأنك ستعتنين ببرونو!',
          ),
          DialogueLine(
            'Nesrine',
            'Das mache ich gern. Wie oft bekommt er Futter?',
            'أفعل ذلك بسرور. كم مرّة يأكل؟',
          ),
          DialogueLine(
            'Herr Vogel',
            'Zweimal am Tag, morgens und abends. Und bitte keine Schokolade!',
            'مرّتين في اليوم، صباحاً ومساءً. ولا شوكولاتة من فضلك!',
          ),
          DialogueLine(
            'Nesrine',
            'Natürlich nicht. Mag er andere Hunde?',
            'بالطبع لا. هل يحبّ الكلاب الأخرى؟',
          ),
          DialogueLine(
            'Herr Vogel',
            'Kleine ja, aber vor großen hat er Angst. Nehmen Sie ihn an die Leine.',
            'الصغيرة نعم، لكنه يخاف من الكبيرة. ضعي له المقود.',
          ),
          DialogueLine(
            'Nesrine',
            'In Ordnung. Ich schicke Ihnen jeden Tag ein Foto!',
            'حسناً. سأرسل إليك صورة كل يوم!',
          ),
        ],
        phrases: [
          Phrase(
            'Er muss dreimal täglich nach draußen.',
            'يجب أن يخرج ثلاث مرّات في اليوم.',
          ),
          Phrase(
            'Unsere Katze schläft den ganzen Tag.',
            'تنام قطّتنا طوال اليوم.',
          ),
          Phrase(
            'Der Tierarzt hat ihm eine Spritze gegeben.',
            'أعطاه الطبيب البيطري حقنة.',
          ),
          Phrase('Keine Sorge, sie beißt nicht.', 'لا تقلق، إنها لا تعضّ.'),
          Phrase(
            'Das Futter steht im Schrank unter der Spüle.',
            'الطعام في الخزانة تحت المغسلة.',
          ),
          Phrase(
            'In unserem Haus sind Haustiere erlaubt.',
            'الحيوانات الأليفة مسموحة في مبنانا.',
          ),
          Phrase(
            'Ein Tier braucht viel Zeit und Liebe.',
            'يحتاج الحيوان إلى كثير من الوقت والحبّ.',
          ),
          Phrase(
            'Der Vogel kann drei Wörter sprechen.',
            'يستطيع الطائر أن ينطق ثلاث كلمات.',
          ),
          Phrase('Er hört auf seinen Namen.', 'يستجيب عندما يُنادى باسمه.'),
          Phrase(
            'Wir haben sie aus dem Tierheim geholt.',
            'أخذناها من ملجأ الحيوانات.',
          ),
        ],
        questions: [
          Phrase(
            'Hattest du als Kind ein Haustier?',
            'هل كان عندك حيوان أليف وأنت طفل؟',
          ),
          Phrase(
            'Welches Tier passt gut in eine kleine Wohnung?',
            'أيّ حيوان يناسب شقّة صغيرة؟',
          ),
          Phrase('Vor welchen Tieren hast du Angst?', 'من أيّ حيوانات تخاف؟'),
          Phrase(
            'Was kostet ein Haustier im Monat ungefähr?',
            'كم يكلّف الحيوان الأليف في الشهر تقريباً؟',
          ),
          Phrase(
            'Wer kümmert sich um deine Wohnung, wenn du verreist?',
            'من يعتني بشقّتك عندما تسافر؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-craftsman',
    titleGerman: 'Der Handwerker ist da',
    title: 'جاء عامل الصيانة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Handwerker',
            'Guten Morgen, Firma Huber. Sie haben ein Problem mit der Heizung?',
            'صباح الخير، شركة هوبر. عندك مشكلة في التدفئة؟',
          ),
          DialogueLine(
            'Frau Ben Ali',
            'Ja, kommen Sie bitte. Seit drei Tagen wird es nicht mehr warm.',
            'نعم، تفضّل. لم تعد تسخن منذ ثلاثة أيام.',
          ),
          DialogueLine(
            'Handwerker',
            'Das ist unangenehm bei dieser Kälte. Ich schaue mir das mal an.',
            'هذا مزعج في هذا البرد. سألقي نظرة.',
          ),
          DialogueLine(
            'Frau Ben Ali',
            'Möchten Sie in der Zwischenzeit einen Kaffee?',
            'هل تريد في هذه الأثناء قهوة؟',
          ),
          DialogueLine(
            'Handwerker',
            'Gern! So, ein Teil war kaputt. Ich habe es schon gewechselt.',
            'بكل سرور! حسناً، كانت قطعة معطّلة. لقد بدّلتها.',
          ),
          DialogueLine(
            'Frau Ben Ali',
            'Wunderbar, es wird schon warm! Bekomme ich eine Rechnung oder zahlt der Vermieter?',
            'رائع، بدأ المكان يدفأ! هل أحصل على فاتورة أم يدفع المالك؟',
          ),
        ],
        phrases: [
          Phrase(
            'Aus dem Hahn kommt nur kaltes Wasser.',
            'لا يخرج من الصنبور إلا ماء بارد.',
          ),
          Phrase(
            'Die Spülmaschine macht komische Geräusche.',
            'غسّالة الصحون تُصدر أصواتاً غريبة.',
          ),
          Phrase(
            'Seit gestern haben wir keinen Strom.',
            'لا كهرباء عندنا منذ أمس.',
          ),
          Phrase('Das Waschbecken ist verstopft.', 'المغسلة مسدودة.'),
          Phrase(
            'Wann haben Sie den nächsten freien Termin?',
            'متى أقرب موعد شاغر عندكم؟',
          ),
          Phrase(
            'Ich habe den Hausmeister schon angerufen.',
            'اتّصلت بحارس المبنى.',
          ),
          Phrase(
            'Er bringt sein eigenes Werkzeug mit.',
            'يُحضر معه أدواته الخاصة.',
          ),
          Phrase(
            'Ein neuer Kühlschrank ist günstiger als die Reparatur.',
            'ثلاجة جديدة أرخص من التصليح.',
          ),
          Phrase('Von der Decke tropft Wasser.', 'يقطر الماء من السقف.'),
          Phrase(
            'Mit dieser Lampe ist das Zimmer viel heller.',
            'الغرفة أكثر ضوءاً بكثير بهذا المصباح.',
          ),
        ],
        questions: [
          Phrase(
            'Was ist in deiner Wohnung zuletzt kaputtgegangen?',
            'ما آخر شيء تعطّل في شقّتك؟',
          ),
          Phrase(
            'Rufst du einen Handwerker oder versuchst du es selbst?',
            'هل تستدعي عاملاً أم تحاول بنفسك؟',
          ),
          Phrase(
            'Welche Werkzeuge hast du zu Hause?',
            'أيّ أدوات عندك في البيت؟',
          ),
          Phrase(
            'Wen ärgert es mehr: kein Wasser oder kein Internet?',
            'ما الذي يزعج أكثر: انقطاع الماء أم الإنترنت؟',
          ),
          Phrase(
            'Kann man bei euch leicht einen Handwerker finden?',
            'هل يسهل العثور على عامل صيانة عندكم؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-phone-habits',
    titleGerman: 'Das Handy im Alltag',
    title: 'الهاتف في حياتنا اليومية',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Mama',
            'Ilyes, leg bitte das Handy weg! Wir essen gerade.',
            'إلياس، ضع الهاتف جانباً من فضلك! نحن نأكل.',
          ),
          DialogueLine(
            'Ilyes',
            'Nur eine Minute, ich muss Karim noch antworten.',
            'دقيقة واحدة فقط، يجب أن أردّ على كريم.',
          ),
          DialogueLine(
            'Mama',
            'Das kannst du nach dem Essen machen. Wie lange warst du heute schon online?',
            'يمكنك أن تفعل ذلك بعد الأكل. كم بقيت اليوم على الإنترنت؟',
          ),
          DialogueLine(
            'Ilyes',
            'Vielleicht drei Stunden. Aber ich habe auch damit gelernt!',
            'ربما ثلاث ساعات. لكنني درست به أيضاً!',
          ),
          DialogueLine(
            'Mama',
            'Machen wir eine Regel: beim Essen kein Handy. Für alle!',
            'لنضع قاعدة: لا هاتف عند الأكل. للجميع!',
          ),
          DialogueLine(
            'Ilyes',
            'Für dich auch? Dann bin ich einverstanden.',
            'لك أنت أيضاً؟ أنا موافق إذن.',
          ),
        ],
        phrases: [
          Phrase('Nachts mache ich mein Handy aus.', 'أطفئ هاتفي في الليل.'),
          Phrase(
            'Mein Speicher ist schon wieder voll.',
            'امتلأت ذاكرة هاتفي من جديد.',
          ),
          Phrase(
            'Ich schaue morgens als Erstes auf das Handy.',
            'أوّل ما أفعله صباحاً هو النظر في الهاتف.',
          ),
          Phrase(
            'Diese App zeigt mir den Weg.',
            'يدلّني هذا التطبيق على الطريق.',
          ),
          Phrase(
            'Im Unterricht müssen die Handys in der Tasche bleiben.',
            'يجب أن تبقى الهواتف في الحقيبة أثناء الدرس.',
          ),
          Phrase(
            'Wir telefonieren jeden Sonntag mit Video.',
            'نتكلّم كل أحد بمكالمة فيديو.',
          ),
          Phrase(
            'Ich möchte nicht, dass du mich fotografierst.',
            'لا أريد أن تصوّرني.',
          ),
          Phrase(
            'Man bekommt den ganzen Tag Nachrichten.',
            'تصل الرسائل طوال اليوم.',
          ),
          Phrase(
            'Ohne mein Handy fühle ich mich nicht wohl.',
            'لا أشعر بالراحة بلا هاتفي.',
          ),
          Phrase(
            'Schick mir bitte die Bilder vom Wochenende.',
            'أرسل إليّ صور نهاية الأسبوع من فضلك.',
          ),
        ],
        questions: [
          Phrase(
            'Welche App benutzt du am häufigsten?',
            'أيّ تطبيق تستعمله أكثر؟',
          ),
          Phrase(
            'Ab wie viel Jahren braucht ein Kind ein Handy?',
            'من أيّ عمر يحتاج الطفل إلى هاتف؟',
          ),
          Phrase('Wo sollen Handys verboten sein?', 'أين ينبغي منع الهواتف؟'),
          Phrase(
            'Schreibst du lieber Nachrichten oder sprichst du sie ein?',
            'هل تفضّل كتابة الرسائل أم تسجيلها بصوتك؟',
          ),
          Phrase(
            'Könntest du eine Woche ohne Handy leben?',
            'هل تستطيع أن تعيش أسبوعاً بلا هاتف؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-museum-guide',
    titleGerman: 'Eine Stadtführung',
    title: 'جولة مع مرشد في المدينة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Stadtführerin',
            'Willkommen in der Altstadt! Dieses Tor ist fast siebenhundert Jahre alt.',
            'أهلاً بكم في المدينة القديمة! عمر هذه البوّابة نحو سبعمئة سنة.',
          ),
          DialogueLine(
            'Ghassan',
            'Darf man auch hinaufsteigen?',
            'هل يُسمح أيضاً بالصعود إلى أعلاها؟',
          ),
          DialogueLine(
            'Stadtführerin',
            'Ja, am Nachmittag. Es sind hundertzwanzig Stufen.',
            'نعم، بعد الظهر. فيها مئة وعشرون درجة.',
          ),
          DialogueLine(
            'Ghassan',
            'Und was ist das große Haus mit der Uhr?',
            'وما ذلك البيت الكبير الذي فيه ساعة؟',
          ),
          DialogueLine(
            'Stadtführerin',
            'Das alte Rathaus. Heute ist darin ein kleines Museum.',
            'دار البلدية القديمة. وفيها اليوم متحف صغير.',
          ),
          DialogueLine(
            'Ghassan',
            'Sehr interessant! Können Sie uns zum Schluss ein gutes Restaurant empfehlen?',
            'شيّق جداً! هل يمكنك أن تنصحينا في النهاية بمطعم جيّد؟',
          ),
        ],
        phrases: [
          Phrase(
            'Die Führung beginnt vor der Touristeninformation.',
            'تبدأ الجولة أمام مكتب الاستعلامات السياحية.',
          ),
          Phrase(
            'Gibt es die Führung auch auf Französisch?',
            'هل توجد الجولة أيضاً بالفرنسية؟',
          ),
          Phrase(
            'Hier hat früher ein Dichter gewohnt.',
            'كان يسكن هنا شاعر في الماضي.',
          ),
          Phrase(
            'Die Burg wurde im Krieg zerstört.',
            'دُمّرت القلعة في الحرب.',
          ),
          Phrase(
            'Von dieser Brücke kann man gute Fotos machen.',
            'يمكن التقاط صور جيّدة من هذا الجسر.',
          ),
          Phrase(
            'Am ersten Sonntag im Monat kostet das Museum nichts.',
            'المتحف مجّاني في أوّل أحد من الشهر.',
          ),
          Phrase(
            'Bitte bleiben Sie bei der Gruppe.',
            'ابقوا مع المجموعة من فضلكم.',
          ),
          Phrase(
            'Ich kaufe eine Postkarte für meine Eltern.',
            'أشتري بطاقة بريدية لوالديّ.',
          ),
          Phrase('Diese Kirche hat zwei Türme.', 'لهذه الكنيسة برجان.'),
          Phrase('Von hier aus fahren die Schiffe ab.', 'تنطلق السفن من هنا.'),
        ],
        questions: [
          Phrase(
            'Was zeigst du Besuchern in deiner Stadt?',
            'ماذا تُري الزوّار في مدينتك؟',
          ),
          Phrase(
            'Welches berühmte Gebäude möchtest du sehen?',
            'أيّ مبنى مشهور تريد أن تراه؟',
          ),
          Phrase(
            'Lernst du eine Stadt lieber allein oder mit einer Gruppe kennen?',
            'هل تفضّل اكتشاف مدينة وحدك أم مع مجموعة؟',
          ),
          Phrase(
            'Was bringst du von einer Reise mit?',
            'ماذا تُحضر معك من الرحلة؟',
          ),
          Phrase(
            'Wie alt ist das älteste Haus in deiner Stadt ungefähr?',
            'كم عمر أقدم بيت في مدينتك تقريباً؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-weekend-report',
    titleGerman: 'Wie war dein Wochenende?',
    title: 'كيف كانت نهاية أسبوعك؟',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Anke',
            'Guten Morgen! Du siehst müde aus. Was hast du am Wochenende gemacht?',
            'صباح الخير! تبدو متعباً. ماذا فعلت في نهاية الأسبوع؟',
          ),
          DialogueLine(
            'Riadh',
            'Wir sind nach Hamburg gefahren und haben den Hafen besichtigt.',
            'سافرنا إلى هامبورغ وزرنا الميناء.',
          ),
          DialogueLine(
            'Anke',
            'Schön! Hattet ihr gutes Wetter?',
            'جميل! هل كان الطقس جيّداً؟',
          ),
          DialogueLine(
            'Riadh',
            'Am Samstag schon, aber am Sonntag hat es nur geregnet.',
            'يوم السبت نعم، لكن يوم الأحد لم يتوقّف المطر.',
          ),
          DialogueLine(
            'Anke',
            'Bei uns war es ruhig. Ich habe gelesen und lange geschlafen.',
            'كان الأمر هادئاً عندنا. قرأت ونمت طويلاً.',
          ),
          DialogueLine(
            'Riadh',
            'Das mache ich nächstes Wochenende auch!',
            'سأفعل ذلك أنا أيضاً في نهاية الأسبوع القادمة!',
          ),
        ],
        phrases: [
          Phrase(
            'Am Freitagabend bin ich früh ins Bett gegangen.',
            'ذهبت إلى النوم باكراً مساء الجمعة.',
          ),
          Phrase(
            'Wir haben meine Schwiegereltern besucht.',
            'زرنا والدي زوجتي.',
          ),
          Phrase(
            'Ich habe endlich mein Zimmer aufgeräumt.',
            'رتّبت غرفتي أخيراً.',
          ),
          Phrase(
            'Leider musste ich am Samstag arbeiten.',
            'للأسف اضطررت إلى العمل يوم السبت.',
          ),
          Phrase(
            'Unsere Mannschaft hat drei zu eins gewonnen.',
            'فاز فريقنا بثلاثة مقابل واحد.',
          ),
          Phrase(
            'Wir sind erst um Mitternacht nach Hause gekommen.',
            'لم نرجع إلى البيت إلا في منتصف الليل.',
          ),
          Phrase(
            'Das Wochenende war viel zu kurz.',
            'كانت نهاية الأسبوع قصيرة جداً.',
          ),
          Phrase(
            'Mit den Kindern waren wir auf dem Spielplatz.',
            'كنّا مع الأطفال في الملعب.',
          ),
          Phrase(
            'Ich habe eine neue Suppe ausprobiert.',
            'جرّبت حساءً جديداً.',
          ),
          Phrase(
            'Zum Glück ist bald wieder Freitag!',
            'لحسن الحظ سيأتي يوم الجمعة قريباً!',
          ),
        ],
        questions: [
          Phrase(
            'Was hast du am letzten Samstag gemacht?',
            'ماذا فعلت يوم السبت الماضي؟',
          ),
          Phrase(
            'Wen hast du in letzter Zeit besucht?',
            'من زرت في الفترة الأخيرة؟',
          ),
          Phrase(
            'Was machst du, wenn es am Wochenende regnet?',
            'ماذا تفعل إذا نزل المطر في نهاية الأسبوع؟',
          ),
          Phrase(
            'Wie sieht für dich ein perfekter Sonntag aus?',
            'كيف يكون يوم الأحد المثالي عندك؟',
          ),
          Phrase(
            'Musst du am Wochenende manchmal arbeiten oder lernen?',
            'هل تضطرّ أحياناً إلى العمل أو الدراسة في نهاية الأسبوع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-visa-office',
    titleGerman: 'Bei der Ausländerbehörde',
    title: 'في دائرة الأجانب',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Sachbearbeiter',
            'Nummer 57, bitte! Was kann ich für Sie tun?',
            'الرقم 57 من فضلكم! بماذا أخدمك؟',
          ),
          DialogueLine(
            'Rania',
            'Meine Aufenthaltserlaubnis ist nur noch bis Juni gültig. Ich möchte sie verlängern.',
            'إقامتي صالحة حتى يونيو فقط. أريد أن أمدّدها.',
          ),
          DialogueLine(
            'Sachbearbeiter',
            'Haben Sie den Antrag schon ausgefüllt?',
            'هل ملأت الطلب؟',
          ),
          DialogueLine(
            'Rania',
            'Ja, aber eine Frage auf Seite zwei habe ich nicht verstanden.',
            'نعم، لكنني لم أفهم سؤالاً في الصفحة الثانية.',
          ),
          DialogueLine(
            'Sachbearbeiter',
            'Zeigen Sie mal. Hier schreiben Sie den Namen von Ihrem Arbeitgeber.',
            'أريني. تكتبين هنا اسم صاحب العمل.',
          ),
          DialogueLine(
            'Rania',
            'Ach so, danke. Wann ist die neue Karte fertig?',
            'فهمت، شكراً. متى تجهز البطاقة الجديدة؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich habe online einen Termin gebucht.',
            'حجزت موعداً عبر الإنترنت.',
          ),
          Phrase(
            'Welche Unterlagen muss ich mitbringen?',
            'أيّ وثائق يجب أن أُحضر؟',
          ),
          Phrase(
            'Das Foto darf nicht älter als sechs Monate sein.',
            'يجب ألّا يزيد عمر الصورة على ستة أشهر.',
          ),
          Phrase(
            'Bitte ziehen Sie eine Nummer und warten Sie.',
            'خذ رقماً وانتظر من فضلك.',
          ),
          Phrase(
            'Diese Kopie kann man schlecht lesen.',
            'هذه النسخة تصعب قراءتها.',
          ),
          Phrase('Muss ich persönlich kommen?', 'هل يجب أن أحضر شخصياً؟'),
          Phrase(
            'Die Gebühr bezahlen Sie am Automaten.',
            'تدفع الرسوم عند الآلة.',
          ),
          Phrase(
            'Mein Pass läuft im Herbst ab.',
            'تنتهي صلاحية جواز سفري في الخريف.',
          ),
          Phrase('Es fehlt noch eine Unterschrift.', 'ما زال ينقص توقيع.'),
          Phrase(
            'Wir schicken Ihnen einen Brief, wenn alles fertig ist.',
            'سنرسل إليك رسالة عندما يكون كل شيء جاهزاً.',
          ),
        ],
        questions: [
          Phrase(
            'Bei welchem Amt warst du zuletzt?',
            'إلى أيّ دائرة رسمية ذهبت آخر مرّة؟',
          ),
          Phrase(
            'Wo bewahrst du wichtige Papiere auf?',
            'أين تحفظ أوراقك المهمّة؟',
          ),
          Phrase(
            'Füllst du Formulare lieber auf Papier oder online aus?',
            'هل تفضّل ملء الاستمارات على الورق أم عبر الإنترنت؟',
          ),
          Phrase(
            'Wer hat dir am Anfang in Deutschland oder im Ausland geholfen?',
            'من ساعدك في البداية في ألمانيا أو في الخارج؟',
          ),
          Phrase(
            'Wie lange wartet man bei euch in einem Amt?',
            'كم ينتظر المرء عندكم في الدوائر الرسمية؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-family-visit',
    titleGerman: 'Besuch von der Familie',
    title: 'زيارة من العائلة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Verena',
            'Du putzt ja wie verrückt! Kommt jemand?',
            'أنت تنظّف بجنون! هل سيأتي أحد؟',
          ),
          DialogueLine(
            'Lotfi',
            'Meine Eltern! Sie besuchen mich zum ersten Mal in Deutschland.',
            'والداي! يزورانني لأوّل مرّة في ألمانيا.',
          ),
          DialogueLine(
            'Verena',
            'Wie aufregend! Was willst du ihnen zeigen?',
            'كم هذا مثير! ماذا تريد أن تُريهما؟',
          ),
          DialogueLine(
            'Lotfi',
            'Zuerst den See und die Altstadt. Mein Vater möchte unbedingt ein Schloss sehen.',
            'البحيرة أوّلاً والمدينة القديمة. وأبي يريد حتماً أن يرى قصراً.',
          ),
          DialogueLine(
            'Verena',
            'Bringt sie doch am Sonntag mit zu uns! Ich mache einen Apfelkuchen.',
            'أحضرهما إلينا يوم الأحد! سأُعدّ كعكة تفّاح.',
          ),
          DialogueLine(
            'Lotfi',
            'Das ist sehr lieb von dir. Meine Mutter bringt bestimmt Datteln mit!',
            'هذا لطف كبير منك. ستُحضر أمّي بالتأكيد تمراً!',
          ),
        ],
        phrases: [
          Phrase(
            'Sie schlafen in meinem Bett und ich auf dem Boden.',
            'سينامان في سريري وأنا على الأرض.',
          ),
          Phrase(
            'Meine Eltern sprechen kein Deutsch.',
            'والداي لا يتكلّمان الألمانية.',
          ),
          Phrase(
            'Ich hole sie um sechzehn Uhr vom Flughafen ab.',
            'سأستقبلهما في المطار في الرابعة بعد الظهر.',
          ),
          Phrase(
            'Meiner Mutter ist es hier zu kalt.',
            'الجوّ هنا بارد جداً على أمّي.',
          ),
          Phrase('Der Abschied war traurig.', 'كان الوداع حزيناً.'),
          Phrase(
            'Zum Glück bleiben sie drei Wochen.',
            'لحسن الحظ سيبقون ثلاثة أسابيع.',
          ),
          Phrase(
            'Meine Neffen sind schon so groß geworden!',
            'كبر أبناء أختي كثيراً!',
          ),
          Phrase('Wir haben bis in die Nacht geredet.', 'تحدّثنا حتى الليل.'),
          Phrase(
            'Ich vermisse das Essen von zu Hause.',
            'أشتاق إلى طعام البيت.',
          ),
          Phrase(
            'Nächstes Jahr fahre ich zu ihnen.',
            'سأذهب أنا إليهم في السنة القادمة.',
          ),
        ],
        questions: [
          Phrase('Wer hat dich zuletzt besucht?', 'من زارك آخر مرّة؟'),
          Phrase(
            'Was machst du, bevor Besuch kommt?',
            'ماذا تفعل قبل أن يأتيك زوّار؟',
          ),
          Phrase(
            'Was kochst du, wenn deine Familie kommt?',
            'ماذا تطبخ عندما تأتي عائلتك؟',
          ),
          Phrase(
            'Was vermisst du aus deiner Heimat?',
            'إلى ماذا تشتاق من بلدك؟',
          ),
          Phrase('Wo schlafen Gäste bei dir?', 'أين ينام الضيوف عندك؟'),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-business-trip',
    titleGerman: 'Eine Dienstreise',
    title: 'رحلة عمل',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Kollegin Meike',
            'Du fährst morgen nach Zürich, oder?',
            'ستسافر غداً إلى زيوريخ، أليس كذلك؟',
          ),
          DialogueLine(
            'Zied',
            'Ja, um sechs Uhr früh. Ich habe noch nicht einmal gepackt.',
            'نعم، في السادسة صباحاً. لم أحزم حقيبتي بعد.',
          ),
          DialogueLine(
            'Kollegin Meike',
            'Vergiss die Unterlagen für den Kunden nicht!',
            'لا تنسَ أوراق الزبون!',
          ),
          DialogueLine(
            'Zied',
            'Sie liegen schon in meiner Mappe. Weißt du, ob das Hotel Frühstück hat?',
            'هي في ملفّي. هل تعرفين إن كان الفندق يقدّم الفطور؟',
          ),
          DialogueLine(
            'Kollegin Meike',
            'Ja, ab halb sieben. Und heb alle Rechnungen auf, die Firma bezahlt sie.',
            'نعم، ابتداءً من السادسة والنصف. واحتفظ بكل الفواتير، فالشركة تدفعها.',
          ),
          DialogueLine(
            'Zied',
            'Gut zu wissen. Am Donnerstag erzähle ich dir alles.',
            'من الجيّد أن أعرف. سأحكي لك كل شيء يوم الخميس.',
          ),
        ],
        phrases: [
          Phrase('Ich bin beruflich oft unterwegs.', 'أسافر كثيراً بحكم عملي.'),
          Phrase(
            'Das Treffen mit dem Kunden war erfolgreich.',
            'كان اللقاء مع الزبون ناجحاً.',
          ),
          Phrase(
            'Können Sie mich am Bahnhof abholen?',
            'هل يمكنكم أن تأخذوني من محطّة القطار؟',
          ),
          Phrase(
            'Im Zug kann ich gut arbeiten.',
            'أستطيع العمل جيّداً في القطار.',
          ),
          Phrase(
            'Ich brauche ein Zimmer mit Schreibtisch.',
            'أحتاج إلى غرفة فيها مكتب.',
          ),
          Phrase(
            'Der Termin hat länger gedauert als geplant.',
            'استغرق الموعد أكثر مما خُطّط له.',
          ),
          Phrase('Hier ist meine Visitenkarte.', 'هذه بطاقة عملي.'),
          Phrase(
            'Meine Frau findet meine Reisen anstrengend.',
            'تجد زوجتي أسفاري متعبة.',
          ),
          Phrase(
            'Über Nacht bleibe ich nur, wenn es nötig ist.',
            'لا أبيت هناك إلا عند الضرورة.',
          ),
          Phrase(
            'Nach der Reise schreibe ich einen kurzen Bericht.',
            'أكتب بعد الرحلة تقريراً قصيراً.',
          ),
        ],
        questions: [
          Phrase('Reist du gern allein? Warum?', 'هل تحبّ السفر وحدك؟ لماذا؟'),
          Phrase(
            'Was darf in deinem Koffer nie fehlen?',
            'ما الذي يجب ألّا يغيب أبداً عن حقيبتك؟',
          ),
          Phrase(
            'Findest du Dienstreisen interessant oder stressig?',
            'هل تجد رحلات العمل ممتعة أم مرهقة؟',
          ),
          Phrase(
            'Wie früh bist du am Bahnhof oder am Flughafen?',
            'كم تصل باكراً إلى المحطّة أو المطار؟',
          ),
          Phrase(
            'In welcher Stadt möchtest du gern arbeiten?',
            'في أيّ مدينة تودّ أن تعمل؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-environment-transport',
    titleGerman: 'Ohne Auto zur Arbeit',
    title: 'إلى العمل بلا سيارة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Bernd',
            'Schon wieder Stau! Ich habe heute eine Stunde gebraucht.',
            'زحام من جديد! احتجت اليوم إلى ساعة.',
          ),
          DialogueLine(
            'Sihem',
            'Mit der Straßenbahn waren es bei mir nur zwanzig Minuten.',
            'بالترام لم أحتج إلا إلى عشرين دقيقة.',
          ),
          DialogueLine(
            'Bernd',
            'Aber die ist doch morgens immer so voll.',
            'لكنه مزدحم دائماً في الصباح.',
          ),
          DialogueLine(
            'Sihem',
            'Das stimmt, aber ich lese dabei und muss keinen Parkplatz suchen.',
            'صحيح، لكنني أقرأ في الطريق ولا أبحث عن موقف.',
          ),
          DialogueLine(
            'Bernd',
            'Und was kostet dich das im Monat?',
            'وكم يكلّفك ذلك في الشهر؟',
          ),
          DialogueLine(
            'Sihem',
            'Viel weniger als dein Benzin! Probier es doch eine Woche aus.',
            'أقل بكثير من بنزينك! جرّب ذلك أسبوعاً.',
          ),
        ],
        phrases: [
          Phrase(
            'Wir fahren zu dritt in einem Auto.',
            'نذهب ثلاثة في سيارة واحدة.',
          ),
          Phrase('Benzin wird immer teurer.', 'يزداد البنزين غلاءً باستمرار.'),
          Phrase('Zu Fuß ist es am gesündesten.', 'المشي هو الأفضل للصحّة.'),
          Phrase(
            'Ein Elektroauto ist leiser als ein normales Auto.',
            'السيارة الكهربائية أقل ضجيجاً من السيارة العادية.',
          ),
          Phrase(
            'Zweimal pro Woche arbeite ich zu Hause.',
            'أعمل في البيت مرّتين في الأسبوع.',
          ),
          Phrase(
            'Die Luft in der Stadt ist schlecht.',
            'الهواء في المدينة سيّئ.',
          ),
          Phrase(
            'Mit dem Monatsticket kann ich auch am Wochenende fahren.',
            'يمكنني بالبطاقة الشهرية أن أتنقّل أيضاً في نهاية الأسبوع.',
          ),
          Phrase(
            'Für kurze Strecken nehme ich nie das Auto.',
            'لا آخذ السيارة أبداً للمسافات القصيرة.',
          ),
          Phrase(
            'Heute streiken die Busfahrer.',
            'سائقو الحافلات مضربون اليوم.',
          ),
          Phrase(
            'Im Zentrum dürfen keine Autos mehr fahren.',
            'لم تعد السيارات مسموحة في وسط المدينة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie lange brauchst du zur Arbeit oder zur Schule?',
            'كم تحتاج من الوقت إلى العمل أو المدرسة؟',
          ),
          Phrase(
            'Was ärgert dich im Verkehr?',
            'ما الذي يزعجك في حركة المرور؟',
          ),
          Phrase('Was tust du für die Umwelt?', 'ماذا تفعل من أجل البيئة؟'),
          Phrase(
            'Sollen Busse und Bahnen kostenlos sein?',
            'هل ينبغي أن تكون الحافلات والقطارات مجّانية؟',
          ),
          Phrase(
            'Wie kommen die Kinder bei euch zur Schule?',
            'كيف يذهب الأطفال عندكم إلى المدرسة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-apology',
    titleGerman: 'Sich entschuldigen',
    title: 'الاعتذار',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Katja',
            'Ich habe gestern eine Stunde im Café auf dich gewartet.',
            'انتظرتك أمس ساعة في المقهى.',
          ),
          DialogueLine(
            'Sofiene',
            'Oh nein! Ich habe unsere Verabredung total vergessen. Es tut mir so leid!',
            'أوه لا! نسيت موعدنا تماماً. أنا آسف جداً!',
          ),
          DialogueLine(
            'Katja',
            'Du hast auch nicht auf meine Anrufe reagiert.',
            'ولم تردّ أيضاً على مكالماتي.',
          ),
          DialogueLine(
            'Sofiene',
            'Mein Akku war leer. Bist du mir noch böse?',
            'كانت بطارية هاتفي فارغة. هل ما زلت غاضبة منّي؟',
          ),
          DialogueLine(
            'Katja',
            'Ein bisschen. Aber du kannst es wieder gutmachen.',
            'قليلاً. لكن يمكنك أن تصلح الأمر.',
          ),
          DialogueLine(
            'Sofiene',
            'Dann lade ich dich heute zum Essen ein. Und ich bin pünktlich, versprochen!',
            'أدعوك إذن اليوم إلى الطعام. وسأكون في الموعد، أعدك!',
          ),
        ],
        phrases: [
          Phrase('Das war nicht meine Absicht.', 'لم أقصد ذلك.'),
          Phrase('Es war mein Fehler.', 'كان الخطأ خطئي.'),
          Phrase('Kannst du mir verzeihen?', 'هل يمكنك أن تسامحني؟'),
          Phrase(
            'Schon gut, das kann jedem passieren.',
            'لا عليك، هذا يحدث للجميع.',
          ),
          Phrase(
            'Ich war gestern leider unfreundlich zu dir.',
            'كنت أمس غير لطيف معك للأسف.',
          ),
          Phrase(
            'Wir haben uns gestritten, aber jetzt ist alles wieder gut.',
            'تشاجرنا، لكن كل شيء عاد الآن كما كان.',
          ),
          Phrase('Ich wollte dir nicht wehtun.', 'لم أرد أن أؤلمك.'),
          Phrase('Bitte sei nicht traurig.', 'لا تحزن من فضلك.'),
          Phrase('Danke, dass du ehrlich bist.', 'شكراً على صراحتك.'),
          Phrase(
            'Nächstes Mal sage ich dir früher Bescheid.',
            'سأخبرك أبكر في المرّة القادمة.',
          ),
        ],
        questions: [
          Phrase(
            'Wie entschuldigst du dich bei einem Freund?',
            'كيف تعتذر لصديق؟',
          ),
          Phrase('Worüber ärgerst du dich schnell?', 'ما الذي يغضبك بسرعة؟'),
          Phrase(
            'Hast du schon einmal eine Verabredung vergessen?',
            'هل نسيت موعداً من قبل؟',
          ),
          Phrase(
            'Mit wem hast du als Kind oft gestritten?',
            'مع من كنت تتشاجر كثيراً وأنت طفل؟',
          ),
          Phrase(
            'Wie lange bist du nach einem Streit böse?',
            'كم تبقى غاضباً بعد الشجار؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-plans-future',
    titleGerman: 'Pläne für nächstes Jahr',
    title: 'خطط للسنة القادمة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Simon',
            'Was hast du dir für das neue Jahr vorgenommen?',
            'على ماذا عزمت في السنة الجديدة؟',
          ),
          DialogueLine(
            'Wafa',
            'Ich will eine Ausbildung zur Köchin anfangen.',
            'أريد أن أبدأ تدريباً مهنياً لأصبح طبّاخة.',
          ),
          DialogueLine(
            'Simon',
            'Super Idee! Hast du schon einen Platz?',
            'فكرة رائعة! هل عندك مكان؟',
          ),
          DialogueLine(
            'Wafa',
            'Noch nicht, aber ein Hotel hat mich zum Probearbeiten eingeladen.',
            'ليس بعد، لكن فندقاً دعاني إلى يوم عمل تجريبي.',
          ),
          DialogueLine(
            'Simon',
            'Ich drücke dir die Daumen! Ich möchte endlich mit dem Rauchen aufhören.',
            'أتمنّى لك التوفيق! أنا أريد أخيراً أن أترك التدخين.',
          ),
          DialogueLine(
            'Wafa',
            'Das schaffst du auch. Auf ein gutes neues Jahr!',
            'ستنجح في ذلك أنت أيضاً. نخب سنة جديدة سعيدة!',
          ),
        ],
        phrases: [
          Phrase(
            'Nächstes Jahr möchte ich weniger arbeiten.',
            'أريد أن أعمل أقل في السنة القادمة.',
          ),
          Phrase(
            'Wenn ich genug Geld habe, kaufe ich ein Auto.',
            'عندما يصبح عندي مال كافٍ سأشتري سيارة.',
          ),
          Phrase(
            'Vielleicht mache ich mich selbstständig.',
            'ربما أبدأ عملاً خاصاً بي.',
          ),
          Phrase('Ich hoffe, dass alles klappt.', 'أرجو أن ينجح كل شيء.'),
          Phrase(
            'Wir wollen in zwei Jahren ein Haus bauen.',
            'نريد أن نبني بيتاً بعد سنتين.',
          ),
          Phrase(
            'Das ist schon lange mein Wunsch.',
            'هذه أمنيتي منذ زمن طويل.',
          ),
          Phrase(
            'Zuerst muss ich die Prüfung schaffen.',
            'يجب أوّلاً أن أنجح في الامتحان.',
          ),
          Phrase(
            'Ich habe noch keinen genauen Plan.',
            'ليس عندي بعد خطة دقيقة.',
          ),
          Phrase(
            'Am liebsten würde ich um die Welt reisen.',
            'أكثر ما أودّه هو أن أسافر حول العالم.',
          ),
          Phrase(
            'Warten wir ab, was das Jahr bringt!',
            'لننتظر ونرَ ما تحمله السنة!',
          ),
        ],
        questions: [
          Phrase(
            'Was möchtest du nächstes Jahr anders machen?',
            'ماذا تريد أن تغيّر في السنة القادمة؟',
          ),
          Phrase(
            'Welchen Traum hast du schon lange?',
            'أيّ حلم عندك منذ زمن طويل؟',
          ),
          Phrase(
            'Wo siehst du dich in fünf Jahren?',
            'أين ترى نفسك بعد خمس سنوات؟',
          ),
          Phrase(
            'Wer unterstützt dich bei deinen Plänen?',
            'من يدعمك في خططك؟',
          ),
          Phrase(
            'Welche Pläne haben für dich nicht funktioniert?',
            'أيّ خطط لم تنجح معك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-new-in-town',
    titleGerman: 'Neu in der Stadt',
    title: 'جديد في المدينة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Judith',
            'Hast du dich hier schon eingelebt?',
            'هل تعوّدت على العيش هنا؟',
          ),
          DialogueLine(
            'Hamid',
            'Es geht. Ich kenne noch nicht viele Leute.',
            'لا بأس. لا أعرف بعد أناساً كثيرين.',
          ),
          DialogueLine(
            'Judith',
            'Geh doch zum Sprachcafé! Dort treffen sich Leute aus der ganzen Welt.',
            'اذهب إلى مقهى اللغات! يلتقي هناك أناس من كل العالم.',
          ),
          DialogueLine(
            'Hamid',
            'Das klingt interessant. Wo ist das und wann?',
            'يبدو ذلك شيّقاً. أين هو ومتى؟',
          ),
          DialogueLine(
            'Judith',
            'Jeden Mittwoch um sieben in der Bibliothek. Ich kann beim ersten Mal mitkommen.',
            'كل أربعاء في السابعة في المكتبة. يمكنني أن أرافقك في المرّة الأولى.',
          ),
          DialogueLine(
            'Hamid',
            'Das ist super nett, weil ich allein ein bisschen schüchtern bin.',
            'هذا لطف كبير، لأنني خجول قليلاً وحدي.',
          ),
        ],
        phrases: [
          Phrase(
            'Die Leute hier sind freundlicher, als ich dachte.',
            'الناس هنا ألطف مما ظننت.',
          ),
          Phrase(
            'Am Anfang war alles fremd für mich.',
            'كان كل شيء غريباً عليّ في البداية.',
          ),
          Phrase(
            'Können Sie mir einen guten Hausarzt empfehlen?',
            'هل يمكنكم أن تنصحوني بطبيب جيّد؟',
          ),
          Phrase('Ich habe mich in einem Verein angemeldet.', 'سجّلت في نادٍ.'),
          Phrase(
            'Inzwischen kenne ich mich gut aus.',
            'أصبحت الآن أعرف المكان جيّداً.',
          ),
          Phrase(
            'Manchmal habe ich Heimweh.',
            'أشعر أحياناً بالحنين إلى بلدي.',
          ),
          Phrase(
            'Wo kauft ihr arabische Lebensmittel?',
            'أين تشترون الموادّ الغذائية العربية؟',
          ),
          Phrase(
            'Der Stadtplan hängt an der Haltestelle.',
            'خريطة المدينة معلّقة عند الموقف.',
          ),
          Phrase('Hier ist alles in der Nähe.', 'كل شيء هنا قريب.'),
          Phrase(
            'Man muss einfach die Leute ansprechen.',
            'يجب ببساطة أن يبادر المرء إلى الكلام مع الناس.',
          ),
        ],
        questions: [
          Phrase(
            'Wie hast du in deiner Stadt Freunde gefunden?',
            'كيف وجدت أصدقاء في مدينتك؟',
          ),
          Phrase(
            'Was hilft gegen Heimweh?',
            'ما الذي يفيد ضدّ الحنين إلى الوطن؟',
          ),
          Phrase(
            'Welchen Ort in deiner Stadt magst du am meisten?',
            'أيّ مكان في مدينتك تحبّه أكثر؟',
          ),
          Phrase(
            'Was war für dich am Anfang komisch in Deutschland oder in einem anderen Land?',
            'ما الذي بدا لك غريباً في البداية في ألمانيا أو في بلد آخر؟',
          ),
          Phrase(
            'Welchen Tipp gibst du jemandem, der neu ist?',
            'أيّ نصيحة تقدّمها لشخص جديد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-pharmacy-advice',
    titleGerman: 'Beratung in der Apotheke',
    title: 'نصيحة في الصيدلية',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Apotheker',
            'Guten Tag, wie kann ich helfen?',
            'مرحباً، كيف أساعد؟',
          ),
          DialogueLine(
            'Sarra',
            'Ich huste seit einer Woche und kann nachts kaum schlafen.',
            'أسعل منذ أسبوع ولا أكاد أنام ليلاً.',
          ),
          DialogueLine(
            'Apotheker',
            'Haben Sie auch Fieber?',
            'هل عندك حمّى أيضاً؟',
          ),
          DialogueLine(
            'Sarra',
            'Nein, nur ein bisschen Kopfschmerzen.',
            'لا، ألم خفيف في الرأس فقط.',
          ),
          DialogueLine(
            'Apotheker',
            'Dann empfehle ich Ihnen diesen Saft. Nehmen Sie ihn dreimal täglich nach dem Essen.',
            'أنصحك إذن بهذا الشراب. خذيه ثلاث مرّات في اليوم بعد الأكل.',
          ),
          DialogueLine(
            'Sarra',
            'Und wenn es nicht besser wird?',
            'وإذا لم أتحسّن؟',
          ),
        ],
        phrases: [
          Phrase(
            'Für dieses Medikament brauchen Sie ein Rezept.',
            'تحتاج إلى وصفة طبّية لهذا الدواء.',
          ),
          Phrase('Darf man damit Auto fahren?', 'هل تُسمح القيادة عند أخذه؟'),
          Phrase(
            'Die Creme trägt man abends auf die Haut auf.',
            'يوضع المرهم على الجلد مساءً.',
          ),
          Phrase(
            'Mein Sohn verträgt diese Tabletten nicht.',
            'ابني لا يتحمّل هذه الأقراص.',
          ),
          Phrase(
            'Wir müssen es bestellen, es ist heute Nachmittag da.',
            'علينا أن نطلبه، وسيصل بعد ظهر اليوم.',
          ),
          Phrase(
            'Welche Apotheke hat heute Nacht geöffnet?',
            'أيّ صيدلية تفتح هذه الليلة؟',
          ),
          Phrase(
            'Trinken Sie viel und bleiben Sie im Warmen.',
            'اشرب كثيراً وابقَ في مكان دافئ.',
          ),
          Phrase(
            'Haben Sie etwas gegen Sonnenbrand?',
            'هل عندكم شيء ضدّ حروق الشمس؟',
          ),
          Phrase(
            'Gibt es das auch als Tropfen?',
            'هل يوجد هذا أيضاً على شكل قطرات؟',
          ),
          Phrase(
            'Bitte lesen Sie den Zettel in der Packung.',
            'اقرأ الورقة الموجودة في العلبة من فضلك.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Hausmittel kennst du gegen Husten?',
            'أيّ علاج منزلي تعرف ضدّ السعال؟',
          ),
          Phrase(
            'Nimmst du schnell Tabletten oder wartest du lieber ab?',
            'هل تأخذ الأقراص بسرعة أم تفضّل الانتظار؟',
          ),
          Phrase(
            'Wen fragst du bei kleinen Schmerzen um Rat?',
            'من تستشير عندما يكون عندك ألم بسيط؟',
          ),
          Phrase(
            'Sind Medikamente in deinem Land teuer?',
            'هل الأدوية غالية في بلدك؟',
          ),
          Phrase(
            'Was nimmst du auf Reisen gegen Krankheiten mit?',
            'ماذا تأخذ معك في السفر ضدّ الأمراض؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-flea-market',
    titleGerman: 'Auf dem Flohmarkt',
    title: 'في سوق الأغراض المستعملة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Händlerin',
            'Schauen Sie ruhig! Die Lampe ist aus den siebziger Jahren.',
            'تفضّل بالنظر! المصباح من السبعينيات.',
          ),
          DialogueLine(
            'Fares',
            'Sie ist wirklich schön. Was soll sie denn kosten?',
            'إنه جميل حقاً. كم ثمنه؟',
          ),
          DialogueLine(
            'Händlerin',
            'Fünfunddreißig Euro.',
            'خمسة وثلاثون يورو.',
          ),
          DialogueLine(
            'Fares',
            'Oh, das ist mir zu viel. Geben Sie sie mir für zwanzig?',
            'أوه، هذا كثير عليّ. هل تعطينني إيّاه بعشرين؟',
          ),
          DialogueLine(
            'Händlerin',
            'Sagen wir fünfundzwanzig, und Sie bekommen noch eine Glühbirne dazu.',
            'لنقل خمسة وعشرين، وتأخذ معه لمبة أيضاً.',
          ),
          DialogueLine(
            'Fares',
            'Abgemacht! Können Sie sie mir bitte gut einpacken?',
            'اتّفقنا! هل يمكنك أن تغلّفيه لي جيّداً؟',
          ),
        ],
        phrases: [
          Phrase(
            'Der Stuhl ist alt, aber noch stabil.',
            'الكرسي قديم لكنه ما زال متيناً.',
          ),
          Phrase('Ist das Ihr letzter Preis?', 'هل هذا آخر سعر عندك؟'),
          Phrase(
            'Hier findet man oft alte Bücher.',
            'يجد المرء هنا كثيراً كتباً قديمة.',
          ),
          Phrase(
            'Ich sammle Münzen aus der ganzen Welt.',
            'أجمع قطعاً نقدية من كل العالم.',
          ),
          Phrase(
            'Morgens gibt es die besten Sachen.',
            'تكون أفضل الأشياء في الصباح.',
          ),
          Phrase(
            'Haben Sie auch Spielsachen für kleine Kinder?',
            'هل عندكم أيضاً ألعاب للأطفال الصغار؟',
          ),
          Phrase('Diese Uhr geht nicht mehr.', 'هذه الساعة لم تعد تعمل.'),
          Phrase(
            'Wir verkaufen am Samstag unsere alten Sachen.',
            'سنبيع يوم السبت أغراضنا القديمة.',
          ),
          Phrase('Das Bild hat einen kleinen Kratzer.', 'في اللوحة خدش صغير.'),
          Phrase('Für fünf Euro nehme ich es.', 'سآخذه بخمسة يورو.'),
        ],
        questions: [
          Phrase(
            'Handelst du gern über den Preis?',
            'هل تحبّ أن تساوم على السعر؟',
          ),
          Phrase(
            'Was sammelst du oder was hast du früher gesammelt?',
            'ماذا تجمع أو ماذا كنت تجمع في السابق؟',
          ),
          Phrase(
            'Welche alten Dinge wirfst du nie weg?',
            'أيّ أشياء قديمة لا ترميها أبداً؟',
          ),
          Phrase(
            'Kann man bei euch auf dem Markt über den Preis sprechen?',
            'هل يمكن التفاوض على السعر في السوق عندكم؟',
          ),
          Phrase(
            'Was würdest du auf einem Flohmarkt verkaufen?',
            'ماذا كنت ستبيع في سوق للأغراض المستعملة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-training',
    titleGerman: 'Eine Ausbildung machen',
    title: 'التدريب المهني',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Meister',
            'Sie interessieren sich für die Ausbildung zum Elektriker?',
            'أنت مهتمّ بالتدريب المهني لتصبح كهربائياً؟',
          ),
          DialogueLine(
            'Iheb',
            'Ja, sehr. In Tunesien habe ich schon zwei Jahre mit meinem Onkel gearbeitet.',
            'نعم، كثيراً. عملت في تونس سنتين مع خالي.',
          ),
          DialogueLine(
            'Meister',
            'Das ist ein großer Vorteil. Die Ausbildung dauert dreieinhalb Jahre.',
            'هذه ميزة كبيرة. يستغرق التدريب ثلاث سنوات ونصفاً.',
          ),
          DialogueLine(
            'Iheb',
            'Und wie oft muss ich in die Berufsschule gehen?',
            'وكم مرّة يجب أن أذهب إلى المدرسة المهنية؟',
          ),
          DialogueLine(
            'Meister',
            'Zwei Tage pro Woche. An den anderen Tagen lernen Sie hier bei uns.',
            'يومين في الأسبوع. وفي الأيام الأخرى تتعلّم هنا عندنا.',
          ),
          DialogueLine(
            'Iheb',
            'Das gefällt mir, weil ich gern mit den Händen arbeite.',
            'يعجبني ذلك لأنني أحبّ العمل بيديّ.',
          ),
        ],
        phrases: [
          Phrase(
            'Im ersten Jahr verdient man noch nicht viel.',
            'لا يكسب المرء كثيراً في السنة الأولى.',
          ),
          Phrase(
            'Welchen Abschluss brauche ich dafür?',
            'أيّ شهادة أحتاج إليها لذلك؟',
          ),
          Phrase(
            'Mein Cousin lernt Bäcker und steht um drei Uhr auf.',
            'يتعلّم ابن عمّي مهنة الخبّاز ويستيقظ في الثالثة.',
          ),
          Phrase(
            'Nach der Ausbildung kann man in der Firma bleiben.',
            'يمكن البقاء في الشركة بعد التدريب.',
          ),
          Phrase(
            'Ich habe ein Praktikum im Krankenhaus gemacht.',
            'قمت بتدريب عملي في المستشفى.',
          ),
          Phrase(
            'Für Pflegeberufe gibt es viele freie Plätze.',
            'توجد أماكن شاغرة كثيرة في مهن التمريض والرعاية.',
          ),
          Phrase(
            'Zeugnisse aus dem Ausland muss man anerkennen lassen.',
            'يجب طلب الاعتراف بالشهادات الأجنبية.',
          ),
          Phrase(
            'Der Unterricht ist auf Deutsch, deshalb lerne ich viel.',
            'الدروس بالألمانية، لذلك أدرس كثيراً.',
          ),
          Phrase(
            'Lieber lerne ich einen Beruf, als an der Uni zu sitzen.',
            'أفضّل تعلّم مهنة على الجلوس في الجامعة.',
          ),
          Phrase(
            'Die Prüfung am Ende ist nicht leicht.',
            'الامتحان في النهاية ليس سهلاً.',
          ),
        ],
        questions: [
          Phrase(
            'Welche Ausbildung oder welches Studium hast du gemacht?',
            'أيّ تدريب أو دراسة أتممت؟',
          ),
          Phrase(
            'Welche Berufe sind in deinem Land beliebt?',
            'أيّ مهن مرغوبة في بلدك؟',
          ),
          Phrase(
            'Lernst du besser in der Schule oder in der Praxis?',
            'هل تتعلّم أفضل في المدرسة أم بالممارسة؟',
          ),
          Phrase(
            'Welchen Beruf empfiehlst du jungen Leuten?',
            'أيّ مهنة تنصح بها الشباب؟',
          ),
          Phrase(
            'Was hast du von deinen Eltern gelernt?',
            'ماذا تعلّمت من والديك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-lost-luggage',
    titleGerman: 'Der Koffer ist nicht da',
    title: 'الحقيبة لم تصل',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Mitarbeiter',
            'Alle anderen haben ihre Koffer schon. Welche Farbe hat Ihrer?',
            'استلم الآخرون كلهم حقائبهم. ما لون حقيبتك؟',
          ),
          DialogueLine(
            'Chiraz',
            'Er ist dunkelgrün und hat ein rotes Band am Griff.',
            'لونها أخضر داكن وعلى مقبضها شريط أحمر.',
          ),
          DialogueLine(
            'Mitarbeiter',
            'Mit welchem Flug sind Sie gekommen?',
            'بأيّ رحلة وصلت؟',
          ),
          DialogueLine(
            'Chiraz',
            'Aus Tunis, über Rom. In Rom hatte ich nur vierzig Minuten zum Umsteigen.',
            'من تونس عبر روما. لم يكن عندي في روما إلا أربعون دقيقة للتبديل.',
          ),
          DialogueLine(
            'Mitarbeiter',
            'Dann steht er wahrscheinlich noch dort. Wir bringen ihn morgen zu Ihnen nach Hause.',
            'هي إذن على الأرجح ما زالت هناك. سنوصلها غداً إلى بيتك.',
          ),
          DialogueLine(
            'Chiraz',
            'Hoffentlich! Darin sind alle Geschenke für meine Familie.',
            'أرجو ذلك! فيها كل الهدايا لعائلتي.',
          ),
        ],
        phrases: [
          Phrase(
            'Mein Koffer ist beschädigt angekommen.',
            'وصلت حقيبتي متضرّرة.',
          ),
          Phrase('Hier ist mein Gepäckschein.', 'هذه قسيمة أمتعتي.'),
          Phrase(
            'Der Rucksack ist zu schwer für das Handgepäck.',
            'حقيبة الظهر ثقيلة جداً على أمتعة اليد.',
          ),
          Phrase('Unser Flug ist gestrichen worden.', 'أُلغيت رحلتنا.'),
          Phrase(
            'Ich habe nichts zu verzollen.',
            'ليس عندي ما أصرّح به للجمارك.',
          ),
          Phrase('Auf dem Koffer steht mein Name.', 'اسمي مكتوب على الحقيبة.'),
          Phrase(
            'Können Sie mir das Nötigste für heute Nacht geben?',
            'هل يمكنكم أن تعطوني الضروريات لهذه الليلة؟',
          ),
          Phrase(
            'Rufen Sie diese Nummer an, wenn er nicht kommt.',
            'اتّصل بهذا الرقم إذا لم تصل.',
          ),
          Phrase(
            'Beim nächsten Mal packe ich weniger ein.',
            'سأحزم أشياء أقل في المرّة القادمة.',
          ),
          Phrase('Endlich ist er wieder da!', 'ها هي قد عادت أخيراً!'),
        ],
        questions: [
          Phrase(
            'Was packst du immer ins Handgepäck?',
            'ماذا تضع دائماً في أمتعة اليد؟',
          ),
          Phrase(
            'Welche Geschenke bringst du deiner Familie mit?',
            'أيّ هدايا تأخذ لعائلتك؟',
          ),
          Phrase(
            'Ist dir auf einer Reise schon einmal etwas kaputtgegangen?',
            'هل انكسر لك شيء من قبل في رحلة؟',
          ),
          Phrase(
            'Was machst du, wenn im Urlaub etwas schiefgeht?',
            'ماذا تفعل إذا ساءت الأمور في العطلة؟',
          ),
          Phrase(
            'Wie erkennst du deinen Koffer am Flughafen?',
            'كيف تعرف حقيبتك في المطار؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-photos',
    titleGerman: 'Fotos anschauen',
    title: 'مشاهدة الصور',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Oma Helga',
            'Schau, das bin ich mit zwanzig. Damals hatte ich noch lange Haare!',
            'انظري، هذه أنا في العشرين. كان شعري طويلاً آنذاك!',
          ),
          DialogueLine(
            'Nadia',
            'Wie hübsch! Und wer ist der junge Mann neben Ihnen?',
            'ما أجملك! ومن الشابّ الذي بجانبك؟',
          ),
          DialogueLine(
            'Oma Helga',
            'Mein Mann Otto. Wir haben uns beim Tanzen kennengelernt.',
            'زوجي أوتو. تعارفنا في حفل رقص.',
          ),
          DialogueLine(
            'Nadia',
            'Wie romantisch! Wo ist das Foto entstanden?',
            'كم هذا رومانسي! أين التُقطت الصورة؟',
          ),
          DialogueLine(
            'Oma Helga',
            'An der Ostsee, in unserem ersten Urlaub. Hast du auch Bilder von deiner Familie?',
            'على بحر البلطيق، في أوّل عطلة لنا. هل عندك أيضاً صور لعائلتك؟',
          ),
          DialogueLine(
            'Nadia',
            'Ja, auf dem Handy. Das hier ist meine Schwester mit ihren Zwillingen.',
            'نعم، على الهاتف. هذه أختي مع توأميها.',
          ),
        ],
        phrases: [
          Phrase(
            'Auf diesem Bild war ich fünf Jahre alt.',
            'كان عمري خمس سنوات في هذه الصورة.',
          ),
          Phrase(
            'Links hinten steht mein Großvater.',
            'يقف جدّي في الخلف إلى اليسار.',
          ),
          Phrase(
            'Das war an meinem ersten Schultag.',
            'كان ذلك في أوّل يوم لي في المدرسة.',
          ),
          Phrase(
            'Hier sehen alle so ernst aus.',
            'يبدو الجميع هنا جادّين جداً.',
          ),
          Phrase(
            'Diese Aufnahme ist leider unscharf.',
            'هذه اللقطة غير واضحة للأسف.',
          ),
          Phrase(
            'Ich klebe die schönsten Fotos in ein Album.',
            'ألصق أجمل الصور في ألبوم.',
          ),
          Phrase(
            'Du siehst deiner Mutter sehr ähnlich.',
            'أنت تشبه أمّك كثيراً.',
          ),
          Phrase(
            'Könnten Sie ein Foto von uns machen?',
            'هل يمكنكم أن تلتقطوا لنا صورة؟',
          ),
          Phrase(
            'An diesen Tag erinnere ich mich gern.',
            'أتذكّر هذا اليوم بسرور.',
          ),
          Phrase(
            'Früher hat man nicht so viele Bilder gemacht.',
            'لم يكن الناس يلتقطون صوراً كثيرة في الماضي.',
          ),
        ],
        questions: [
          Phrase(
            'Welches Foto ist dir besonders wichtig?',
            'أيّ صورة مهمّة جداً عندك؟',
          ),
          Phrase(
            'Wem in deiner Familie siehst du ähnlich?',
            'من تشبه في عائلتك؟',
          ),
          Phrase(
            'Fotografierst du lieber Menschen oder Landschaften?',
            'هل تفضّل تصوير الناس أم المناظر الطبيعية؟',
          ),
          Phrase(
            'Zeigst du deine Bilder im Internet?',
            'هل تعرض صورك على الإنترنت؟',
          ),
          Phrase(
            'Was hast du heute auf deinem Handy fotografiert?',
            'ماذا صوّرت اليوم بهاتفك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-cooking-course',
    titleGerman: 'Ein Kurs in der Volkshochschule',
    title: 'دورة في مركز التعليم الشعبي',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Mitarbeiterin',
            'Volkshochschule, guten Morgen. Für welchen Kurs interessieren Sie sich?',
            'مركز التعليم الشعبي، صباح الخير. بأيّ دورة أنت مهتمّ؟',
          ),
          DialogueLine(
            'Nizar',
            'Für den Fotokurs. Muss man schon etwas können?',
            'بدورة التصوير. هل يجب أن أعرف شيئاً من قبل؟',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Nein, er ist für Anfänger. Eine eigene Kamera brauchen Sie aber schon.',
            'لا، هي للمبتدئين. لكنك تحتاج إلى آلة تصوير خاصة بك.',
          ),
          DialogueLine(
            'Nizar',
            'Die habe ich. Gibt es noch freie Plätze?',
            'عندي واحدة. هل بقيت أماكن؟',
          ),
          DialogueLine(
            'Mitarbeiterin',
            'Genau zwei! Sie können sich gleich hier anmelden.',
            'مكانان بالضبط! يمكنك أن تسجّل هنا حالاً.',
          ),
          DialogueLine(
            'Nizar',
            'Sehr gut. Bekommen Arbeitslose eigentlich eine Ermäßigung?',
            'جيّد جداً. هل يحصل العاطلون عن العمل على تخفيض؟',
          ),
        ],
        phrases: [
          Phrase(
            'Ich möchte in meiner Freizeit etwas Neues lernen.',
            'أريد أن أتعلّم شيئاً جديداً في وقت فراغي.',
          ),
          Phrase(
            'Der Kurs findet immer dienstags statt.',
            'تُقام الدورة دائماً يوم الثلاثاء.',
          ),
          Phrase(
            'Leider ist der Malkurs schon ausgebucht.',
            'للأسف اكتمل العدد في دورة الرسم.',
          ),
          Phrase(
            'Setzen Sie mich bitte auf die Warteliste.',
            'ضعوني من فضلكم في قائمة الانتظار.',
          ),
          Phrase(
            'Der Lehrer erklärt alles sehr langsam.',
            'يشرح المعلّم كل شيء ببطء شديد.',
          ),
          Phrase(
            'Letzte Woche konnte ich nicht zum Kurs kommen.',
            'لم أستطع أن آتي إلى الدورة في الأسبوع الماضي.',
          ),
          Phrase(
            'Am Ende bekommt man eine Bescheinigung.',
            'يحصل المرء في النهاية على شهادة حضور.',
          ),
          Phrase(
            'Ich nähe mir gerade meinen ersten Rock.',
            'أخيط الآن أوّل تنّورة لي.',
          ),
          Phrase(
            'Wir sind nur acht Leute in der Gruppe.',
            'نحن ثمانية أشخاص فقط في المجموعة.',
          ),
          Phrase(
            'Das Programm liegt kostenlos in der Bibliothek.',
            'البرنامج موجود مجّاناً في المكتبة.',
          ),
        ],
        questions: [
          Phrase(
            'Welchen Kurs würdest du gern besuchen?',
            'أيّ دورة تودّ أن تحضرها؟',
          ),
          Phrase(
            'Was hast du dir selbst beigebracht?',
            'ما الذي علّمته لنفسك؟',
          ),
          Phrase(
            'Lernst du lieber mit einem Lehrer oder mit Videos?',
            'هل تفضّل التعلّم مع معلّم أم بالفيديوهات؟',
          ),
          Phrase(
            'Was könntest du anderen in einem Kurs zeigen?',
            'ماذا يمكنك أن تعلّم الآخرين في دورة؟',
          ),
          Phrase(
            'Wie viel Zeit hast du in der Woche nur für dich?',
            'كم من الوقت لك وحدك في الأسبوع؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-football-match',
    titleGerman: 'Im Stadion',
    title: 'في الملعب',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Uwe',
            'Beeil dich, das Spiel fängt gleich an!',
            'أسرع، ستبدأ المباراة حالاً!',
          ),
          DialogueLine(
            'Seif',
            'Ich komme! Wo sind unsere Plätze?',
            'أنا قادم! أين مقاعدنا؟',
          ),
          DialogueLine(
            'Uwe',
            'Block C, Reihe zwölf. Für wen bist du heute?',
            'القسم سي، الصفّ الثاني عشر. من تشجّع اليوم؟',
          ),
          DialogueLine(
            'Seif',
            'Für die Roten natürlich, weil mein Cousin dort trainiert.',
            'الحُمر طبعاً، لأن ابن عمّي يتدرّب هناك.',
          ),
          DialogueLine(
            'Uwe',
            'Tor! Hast du das gesehen? Was für ein Schuss!',
            'هدف! هل رأيت ذلك؟ يا لها من تسديدة!',
          ),
          DialogueLine(
            'Seif',
            'Unglaublich! Jetzt brauche ich eine Bratwurst ohne Schwein, gibt es so etwas hier?',
            'لا يُصدّق! أحتاج الآن إلى نقانق بلا لحم خنزير، هل يوجد هنا شيء كهذا؟',
          ),
        ],
        phrases: [
          Phrase(
            'Der Schiedsrichter hat das nicht gesehen.',
            'لم يرَ الحكم ذلك.',
          ),
          Phrase(
            'In der zweiten Halbzeit waren sie besser.',
            'كانوا أفضل في الشوط الثاني.',
          ),
          Phrase(
            'Unser Torwart hat zwei Elfmeter gehalten.',
            'صدّ حارسنا ضربتي جزاء.',
          ),
          Phrase(
            'Am Ende stand es zwei zu zwei.',
            'انتهت المباراة بهدفين لكل فريق.',
          ),
          Phrase(
            'Ich spiele selbst in einer kleinen Mannschaft.',
            'ألعب أنا أيضاً في فريق صغير.',
          ),
          Phrase(
            'Die Fans singen das ganze Spiel lang.',
            'يغنّي المشجّعون طوال المباراة.',
          ),
          Phrase(
            'Beim Training habe ich mich am Fuß verletzt.',
            'أُصبت في قدمي أثناء التدريب.',
          ),
          Phrase(
            'Das Spiel kommt heute auch im Radio.',
            'تُبثّ المباراة اليوم أيضاً في الإذاعة.',
          ),
          Phrase(
            'Frauenfußball wird immer beliebter.',
            'تزداد شعبية كرة القدم النسائية.',
          ),
          Phrase(
            'Wir haben verloren, aber gut gespielt.',
            'خسرنا لكننا لعبنا جيّداً.',
          ),
        ],
        questions: [
          Phrase('Welche Mannschaft unterstützt du?', 'أيّ فريق تشجّع؟'),
          Phrase(
            'Siehst du Sport lieber live oder im Fernsehen?',
            'هل تفضّل مشاهدة الرياضة مباشرة أم في التلفاز؟',
          ),
          Phrase(
            'Welcher Sport ist in deiner Heimat am wichtigsten?',
            'ما أهمّ رياضة في بلدك؟',
          ),
          Phrase('Kannst du gut verlieren?', 'هل تتقبّل الخسارة بسهولة؟'),
          Phrase(
            'Welchen Sportler oder welche Sportlerin findest du toll?',
            'أيّ رياضي أو رياضية تعجبك؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-newborn',
    titleGerman: 'Ein Baby ist da!',
    title: 'وصل مولود جديد!',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Kerstin',
            'Jihed! Ich habe gehört, du bist Vater geworden!',
            'جهاد! سمعت أنك أصبحت أباً!',
          ),
          DialogueLine(
            'Jihed',
            'Ja, vor drei Tagen! Es ist ein Mädchen und sie heißt Lina.',
            'نعم، قبل ثلاثة أيام! إنها بنت واسمها لينا.',
          ),
          DialogueLine(
            'Kerstin',
            'Wie schön! Und wie geht es deiner Frau?',
            'ما أجمل ذلك! وكيف حال زوجتك؟',
          ),
          DialogueLine(
            'Jihed',
            'Gut, danke. Sie dürfen morgen aus dem Krankenhaus nach Hause.',
            'بخير، شكراً. يمكنهما أن تعودا غداً من المستشفى إلى البيت.',
          ),
          DialogueLine(
            'Kerstin',
            'Schläfst du überhaupt noch?',
            'وهل ما زلت تنام أصلاً؟',
          ),
          DialogueLine(
            'Jihed',
            'Kaum, aber wenn sie mich anschaut, ist alles vergessen.',
            'بالكاد، لكن عندما تنظر إليّ أنسى كل شيء.',
          ),
        ],
        phrases: [
          Phrase(
            'Sie wiegt dreitausendzweihundert Gramm.',
            'وزنها ثلاثة آلاف ومئتا غرام.',
          ),
          Phrase(
            'Das Baby hat die Augen von seinem Vater.',
            'للطفل عينا أبيه.',
          ),
          Phrase(
            'Wir suchen noch einen Kinderwagen.',
            'ما زلنا نبحث عن عربة أطفال.',
          ),
          Phrase(
            'Ich nehme zwei Monate Elternzeit.',
            'سآخذ إجازة أبوّة لشهرين.',
          ),
          Phrase(
            'Meine Schwiegermutter hilft uns im Haushalt.',
            'تساعدنا حماتي في أعمال البيت.',
          ),
          Phrase(
            'Der Name bedeutet auf Arabisch „Licht“.',
            'معنى الاسم بالعربية «الضوء».',
          ),
          Phrase(
            'Sie bekommt gerade ihren ersten Zahn.',
            'يطلع الآن سنّها الأوّل.',
          ),
          Phrase(
            'Der Kleine kann schon allein sitzen.',
            'يستطيع الصغير أن يجلس وحده.',
          ),
          Phrase(
            'Die Geburtsurkunde holen wir beim Standesamt.',
            'نستلم شهادة الميلاد من مكتب الأحوال المدنية.',
          ),
          Phrase(
            'Sei bitte leise, das Baby schläft!',
            'اخفض صوتك من فضلك، الطفل نائم!',
          ),
        ],
        questions: [
          Phrase('Was bedeutet dein Name?', 'ما معنى اسمك؟'),
          Phrase('Wer hat deinen Vornamen ausgesucht?', 'من اختار اسمك؟'),
          Phrase(
            'Was braucht ein Baby wirklich?',
            'إلى ماذا يحتاج الطفل الرضيع حقاً؟',
          ),
          Phrase(
            'Wie feiert man bei euch die Geburt eines Kindes?',
            'كيف تحتفلون عندكم بولادة طفل؟',
          ),
          Phrase(
            'Welche Namen gefallen dir für Mädchen und Jungen?',
            'أيّ أسماء تعجبك للبنات والأولاد؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-rainy-camping',
    titleGerman: 'Zelten im Regen',
    title: 'التخييم تحت المطر',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Rolf',
            'Guten Morgen! Ist Ihr Zelt trocken geblieben?',
            'صباح الخير! هل بقيت خيمتكم جافّة؟',
          ),
          DialogueLine(
            'Amal',
            'Leider nein. Um drei Uhr ist das Wasser hereingekommen.',
            'للأسف لا. دخل الماء في الثالثة ليلاً.',
          ),
          DialogueLine(
            'Rolf',
            'Oh weh! Kommen Sie zu uns, wir haben heißen Tee.',
            'يا للأسف! تعالوا إلينا، عندنا شاي ساخن.',
          ),
          DialogueLine(
            'Amal',
            'Das ist furchtbar nett. Haben Sie vielleicht auch eine trockene Decke für die Kinder?',
            'هذا لطف كبير منك. هل عندكم أيضاً غطاء جافّ للأطفال؟',
          ),
          DialogueLine(
            'Rolf',
            'Klar, sogar zwei. Ab mittags soll es wieder schön werden.',
            'طبعاً، بل اثنان. يُتوقّع أن يتحسّن الطقس ابتداءً من الظهر.',
          ),
          DialogueLine(
            'Amal',
            'Dann hängen wir alles in die Sonne und bleiben noch einen Tag!',
            'سننشر إذن كل شيء في الشمس ونبقى يوماً آخر!',
          ),
        ],
        phrases: [
          Phrase('Der Schlafsack ist warm genug.', 'كيس النوم دافئ بما يكفي.'),
          Phrase(
            'Hast du an die Taschenlampe gedacht?',
            'هل تذكّرت المصباح اليدوي؟',
          ),
          Phrase(
            'Offenes Feuer ist auf dem Platz verboten.',
            'إشعال النار ممنوع في المخيّم.',
          ),
          Phrase(
            'Die Duschen sind neben der Rezeption.',
            'الحمّامات بجانب الاستقبال.',
          ),
          Phrase(
            'Die Mücken haben mich die ganze Nacht gestochen.',
            'لسعني البعوض طوال الليل.',
          ),
          Phrase(
            'Wir stellen das Zelt unter den Baum.',
            'ننصب الخيمة تحت الشجرة.',
          ),
          Phrase(
            'Beim Zelten schmeckt sogar Suppe aus der Dose.',
            'عند التخييم يصبح حتى الحساء المعلّب لذيذاً.',
          ),
          Phrase(
            'Der Wind war stärker als erwartet.',
            'كانت الريح أقوى مما توقّعنا.',
          ),
          Phrase(
            'Früh am Morgen war der See ganz still.',
            'كانت البحيرة هادئة تماماً في الصباح الباكر.',
          ),
          Phrase(
            'Nächstes Mal buchen wir ein Hotel!',
            'سنحجز فندقاً في المرّة القادمة!',
          ),
        ],
        questions: [
          Phrase(
            'Hast du schon einmal in einem Zelt geschlafen?',
            'هل نمت من قبل في خيمة؟',
          ),
          Phrase(
            'Was machst du im Urlaub bei schlechtem Wetter?',
            'ماذا تفعل في العطلة عندما يكون الطقس سيّئاً؟',
          ),
          Phrase(
            'Welche drei Dinge nimmst du auf eine Insel mit?',
            'أيّ ثلاثة أشياء تأخذها معك إلى جزيرة؟',
          ),
          Phrase(
            'Urlaub im Hotel oder im Zelt: Was passt besser zu dir?',
            'العطلة في فندق أم في خيمة: ما الأنسب لك؟',
          ),
          Phrase(
            'Wie war das Wetter in deinem letzten Urlaub?',
            'كيف كان الطقس في عطلتك الأخيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-supermarket-return',
    titleGerman: 'An der Kasse',
    title: 'عند الصندوق',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Kassierer',
            'Das macht zusammen 34,80 Euro, bitte.',
            'المجموع 34,80 يورو من فضلك.',
          ),
          DialogueLine(
            'Besma',
            'Moment, der Käse war doch im Angebot, oder?',
            'لحظة، كان الجبن في العرض، أليس كذلك؟',
          ),
          DialogueLine(
            'Kassierer',
            'Das Angebot gilt leider erst ab morgen.',
            'العرض صالح ابتداءً من الغد للأسف.',
          ),
          DialogueLine(
            'Besma',
            'Ach so. Dann möchte ich ihn nicht. Kann ich ihn hierlassen?',
            'فهمت. لا أريده إذن. هل يمكنني أن أتركه هنا؟',
          ),
          DialogueLine(
            'Kassierer',
            'Kein Problem, ich ziehe es ab. Dann sind es noch 29,30 Euro.',
            'لا مشكلة، سأخصم ثمنه. يبقى إذن 29,30 يورو.',
          ),
          DialogueLine(
            'Besma',
            'Danke für Ihre Geduld. Ich zahle mit Karte.',
            'شكراً على صبرك. سأدفع بالبطاقة.',
          ),
        ],
        phrases: [
          Phrase('Stehen Sie auch an?', 'هل أنت أيضاً في الصفّ؟'),
          Phrase(
            'Gehen Sie ruhig vor, Sie haben nur zwei Sachen.',
            'تفضّل أنت أوّلاً، ليس معك إلا شيئان.',
          ),
          Phrase(
            'Der Preis am Regal war ein anderer.',
            'كان السعر المكتوب على الرفّ مختلفاً.',
          ),
          Phrase('Haben Sie eine Kundenkarte?', 'هل عندك بطاقة زبون؟'),
          Phrase(
            'Brauchen Sie den Kassenzettel?',
            'هل تحتاج إلى إيصال الشراء؟',
          ),
          Phrase('Die Milch ist schon abgelaufen.', 'انتهت صلاحية الحليب.'),
          Phrase(
            'Ich gehe nie hungrig einkaufen.',
            'لا أذهب أبداً للتسوّق وأنا جائع.',
          ),
          Phrase(
            'Vor Feiertagen ist der Laden immer voll.',
            'يزدحم المتجر دائماً قبل الأعياد.',
          ),
          Phrase('Mein Geld reicht heute nicht.', 'لا يكفي مالي اليوم.'),
          Phrase(
            'Gemüse kaufe ich lieber lose, ohne Verpackung.',
            'أفضّل شراء الخضر بلا تغليف.',
          ),
        ],
        questions: [
          Phrase(
            'Schreibst du dir vor dem Einkaufen eine Liste?',
            'هل تكتب قائمة قبل التسوّق؟',
          ),
          Phrase(
            'Was kaufst du fast jede Woche?',
            'ماذا تشتري كل أسبوع تقريباً؟',
          ),
          Phrase('Achtest du auf Angebote?', 'هل تنتبه للعروض؟'),
          Phrase(
            'Sollen Geschäfte am Sonntag öffnen? Was meinst du?',
            'هل ينبغي أن تفتح المتاجر يوم الأحد؟ ما رأيك؟',
          ),
          Phrase(
            'Welche Lebensmittel sind in letzter Zeit teurer geworden?',
            'أيّ موادّ غذائية غلت في الفترة الأخيرة؟',
          ),
        ],
      ),
    ],
  ),
  ConversationTopic(
    id: 'conv-a2-hobbies-new',
    titleGerman: 'Ein neues Hobby',
    title: 'هواية جديدة',
    units: [
      ConversationUnit(
        levelCode: 'A2',
        dialogue: [
          DialogueLine(
            'Finja',
            'Was machst du eigentlich nach der Arbeit?',
            'ماذا تفعل عادةً بعد العمل؟',
          ),
          DialogueLine(
            'Skander',
            'Meistens liege ich auf dem Sofa, weil mir nichts einfällt.',
            'أستلقي في الغالب على الأريكة لأنني لا أجد ما أفعله.',
          ),
          DialogueLine(
            'Finja',
            'Hast du schon einmal geklettert? Das macht richtig wach!',
            'هل جرّبت التسلّق من قبل؟ إنه ينشّط حقاً!',
          ),
          DialogueLine(
            'Skander',
            'Ist das nicht gefährlich?',
            'أليس ذلك خطيراً؟',
          ),
          DialogueLine(
            'Finja',
            'In der Halle nicht, man ist mit einem Seil gesichert.',
            'ليس في القاعة، فالمرء مؤمَّن بحبل.',
          ),
          DialogueLine(
            'Skander',
            'Gut, ich probiere es einmal. Aber du gehst zuerst nach oben!',
            'حسناً، سأجرّب مرّة. لكنك تصعدين أنت أوّلاً!',
          ),
        ],
        phrases: [
          Phrase(
            'Seit ich male, bin ich viel ruhiger.',
            'أنا أهدأ بكثير منذ بدأت الرسم.',
          ),
          Phrase(
            'Schach kann man in jedem Alter lernen.',
            'يمكن تعلّم الشطرنج في كل الأعمار.',
          ),
          Phrase(
            'Mein Hobby kostet leider ziemlich viel.',
            'هوايتي مكلفة إلى حدّ ما للأسف.',
          ),
          Phrase('Ich habe mit Joggen angefangen.', 'بدأت أمارس الجري.'),
          Phrase(
            'Beim Stricken höre ich gern Hörbücher.',
            'أحبّ سماع الكتب الصوتية وأنا أحبك الصوف.',
          ),
          Phrase(
            'Wir treffen uns jeden ersten Freitag zum Spielen.',
            'نلتقي في أوّل جمعة من كل شهر للّعب.',
          ),
          Phrase(
            'Für Computerspiele bin ich zu ungeduldig.',
            'صبري قليل على ألعاب الحاسوب.',
          ),
          Phrase(
            'Nach einer Stunde Tanzen bin ich völlig fertig.',
            'أكون مرهقاً تماماً بعد ساعة من الرقص.',
          ),
          Phrase(
            'Angeln finde ich langweilig, aber mein Vater liebt es.',
            'أجد صيد السمك مملّاً، لكن أبي يعشقه.',
          ),
          Phrase('Übung macht den Meister.', 'الممارسة تصنع الخبير.'),
        ],
        questions: [
          Phrase(
            'Womit hast du dich als Kind am liebsten beschäftigt?',
            'بماذا كنت تحبّ أن تشغل وقتك وأنت طفل؟',
          ),
          Phrase(
            'Was möchtest du unbedingt einmal ausprobieren?',
            'ما الذي تريد حتماً أن تجرّبه مرّة؟',
          ),
          Phrase(
            'Wobei kannst du dich am besten entspannen?',
            'ما الذي يساعدك أكثر على الاسترخاء؟',
          ),
          Phrase(
            'Hast du ein Hobby, das man allein machen kann?',
            'هل عندك هواية يمكن ممارستها وحدك؟',
          ),
          Phrase('Welche Hobbys hatten deine Großeltern?', 'ما هوايات جدّيك؟'),
        ],
      ),
    ],
  ),
];

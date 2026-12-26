import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Im Restaurant.
const restaurantConversation = ConversationTopic(
  id: 'conv-restaurant',
  titleGerman: 'Im Restaurant',
  title: 'المطعم',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Kellner',
          'Guten Abend! Haben Sie reserviert?',
          'مساء الخير! هل حجزت؟',
        ),
        DialogueLine(
          'Gast',
          'Nein. Haben Sie einen Tisch für zwei Personen?',
          'لا. هل عندك طاولة لشخصين؟',
        ),
        DialogueLine(
          'Kellner',
          'Ja, hier am Fenster. Was möchten Sie trinken?',
          'نعم، هنا قرب النافذة. ماذا تريد أن تشرب؟',
        ),
        DialogueLine(
          'Gast',
          'Ein Wasser und einen Apfelsaft, bitte.',
          'ماءً وعصير تفاح من فضلك.',
        ),
        DialogueLine(
          'Kellner',
          'Und was möchten Sie essen?',
          'وماذا تريد أن تأكل؟',
        ),
        DialogueLine(
          'Gast',
          'Zweimal die Suppe und den Fisch mit Reis.',
          'حساءين، وسمكاً مع الأرز لشخصين.',
        ),
      ],
      phrases: [
        Phrase('Die Speisekarte, bitte!', 'قائمة الطعام من فضلك!'),
        Phrase('Ich nehme den Salat.', 'سآخذ السلطة.'),
        Phrase('Ich esse kein Fleisch.', 'لا آكل اللحم.'),
        Phrase('Ich trinke keinen Alkohol.', 'لا أشرب الكحول.'),
        Phrase('Das schmeckt sehr gut!', 'هذا لذيذ جداً!'),
        Phrase('Ich habe großen Hunger.', 'أنا جائع جداً.'),
        Phrase('Noch ein Wasser, bitte.', 'ماءً آخر من فضلك.'),
        Phrase('Guten Appetit!', 'شهيّة طيّبة!'),
        Phrase('Die Rechnung, bitte.', 'الحساب من فضلك.'),
        Phrase('Wo ist die Toilette?', 'أين المرحاض؟'),
      ],
      questions: [
        Phrase('Was isst du gern?', 'ماذا تحبّ أن تأكل؟'),
        Phrase('Was trinkst du zum Essen?', 'ماذا تشرب مع الطعام؟'),
        Phrase('Was isst du nicht?', 'ما الذي لا تأكله؟'),
        Phrase('Wann isst du zu Abend?', 'متى تتناول العشاء؟'),
        Phrase('Kochst du gern?', 'هل تحبّ الطبخ؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Kellnerin',
          'Hat es Ihnen geschmeckt?',
          'هل أعجبك الطعام؟',
        ),
        DialogueLine(
          'Gast',
          'Die Suppe war sehr gut, aber das Gemüse war leider kalt.',
          'كان الحساء جيّداً جداً، لكنّ الخضار كانت باردة للأسف.',
        ),
        DialogueLine(
          'Kellnerin',
          'Oh, das tut mir leid! Möchten Sie einen Nachtisch? Den bekommen Sie kostenlos.',
          'أوه، آسفة! هل تريد حلوى؟ ستحصل عليها مجاناً.',
        ),
        DialogueLine(
          'Gast',
          'Das ist nett. Was können Sie mir empfehlen?',
          'هذا لطف منك. بماذا تنصحينني؟',
        ),
        DialogueLine(
          'Kellnerin',
          'Unser Apfelkuchen ist am beliebtesten.',
          'كعكة التفاح هي الأكثر طلباً عندنا.',
        ),
        DialogueLine(
          'Gast',
          'Dann nehme ich den. Und danach möchte ich gern zahlen.',
          'سآخذها إذن. وبعد ذلك أودّ أن أدفع.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich möchte einen Tisch für Samstagabend reservieren.',
          'أريد حجز طاولة لمساء السبت.',
        ),
        Phrase('Ist in dem Gericht Milch?', 'هل يحتوي هذا الطبق على الحليب؟'),
        Phrase('Ich bin gegen Nüsse allergisch.', 'عندي حساسية من المكسّرات.'),
        Phrase('Als Vorspeise nehme ich eine Suppe.', 'آخذ حساءً كمقبّلات.'),
        Phrase('Zusammen oder getrennt?', 'معاً أم كل واحد على حدة؟'),
        Phrase('Stimmt so.', 'احتفظ بالباقي.'),
        Phrase(
          'Wir warten schon seit einer halben Stunde.',
          'ننتظر منذ نصف ساعة.',
        ),
        Phrase('Das habe ich nicht bestellt.', 'لم أطلب هذا.'),
        Phrase(
          'Können Sie mir bitte noch eine Gabel bringen?',
          'هل يمكنك أن تحضر لي شوكة أخرى من فضلك؟',
        ),
        Phrase(
          'Das Essen ist mir zu scharf.',
          'الطعام حارّ جداً بالنسبة إليّ.',
        ),
      ],
      questions: [
        Phrase(
          'Wann warst du zuletzt in einem Restaurant?',
          'متى كنت في مطعم آخر مرّة؟',
        ),
        Phrase(
          'Was hast du dort gegessen und getrunken?',
          'ماذا أكلت وشربت هناك؟',
        ),
        Phrase('Was ist dein Lieblingsgericht?', 'ما طبقك المفضّل؟'),
        Phrase(
          'Isst du lieber zu Hause oder im Restaurant?',
          'هل تفضّل الأكل في البيت أم في المطعم؟',
        ),
        Phrase(
          'Was machst du, wenn dir das Essen nicht schmeckt?',
          'ماذا تفعل إذا لم يعجبك الطعام؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Julia',
          'Wohin gehen wir heute Abend essen?',
          'أين نذهب للأكل هذا المساء؟',
        ),
        DialogueLine(
          'Omar',
          'Wie wäre es mit dem neuen vegetarischen Restaurant am Fluss?',
          'ما رأيك في المطعم النباتي الجديد على ضفّة النهر؟',
        ),
        DialogueLine(
          'Julia',
          'Da war ich schon. Das Essen war lecker, aber die Bedienung hat uns lange warten lassen.',
          'كنت هناك من قبل. كان الأكل لذيذاً، لكنّ النادل جعلنا ننتظر طويلاً.',
        ),
        DialogueLine(
          'Omar',
          'Dann schlage ich das kleine Lokal vor, in dem wir Annas Geburtstag gefeiert haben.',
          'إذن أقترح المطعم الصغير الذي احتفلنا فيه بعيد ميلاد آنا.',
        ),
        DialogueLine(
          'Julia',
          'Gern! Allerdings sollten wir vorher anrufen, sonst bekommen wir keinen Tisch.',
          'بكل سرور! لكن ينبغي أن نتّصل مسبقاً، وإلا فلن نجد طاولة.',
        ),
        DialogueLine(
          'Omar',
          'Ich kümmere mich darum. Ist dir acht Uhr recht?',
          'سأتولّى الأمر. هل تناسبك الساعة الثامنة؟',
        ),
        DialogueLine(
          'Julia',
          'Perfekt. Und diesmal lade ich dich ein.',
          'ممتاز. وهذه المرّة على حسابي.',
        ),
        DialogueLine('Omar', 'Da sage ich nicht Nein!', 'لن أقول لا!'),
      ],
      phrases: [
        Phrase(
          'Könnten Sie uns etwas Typisches aus der Region empfehlen?',
          'هل يمكنك أن تنصحنا بشيء تشتهر به المنطقة؟',
        ),
        Phrase('Das Fleisch ist nicht durchgebraten.', 'اللحم غير ناضج.'),
        Phrase(
          'Ich ernähre mich seit einem Jahr vegetarisch.',
          'أتّبع نظاماً نباتياً منذ سنة.',
        ),
        Phrase(
          'Die Portionen sind groß genug, um satt zu werden.',
          'الكميات كافية للشبع.',
        ),
        Phrase(
          'Ich würde gern etwas probieren, das ich noch nicht kenne.',
          'أودّ أن أجرّب شيئاً لا أعرفه بعد.',
        ),
        Phrase(
          'Darf ich mich mit einem Essen bedanken?',
          'هل لي أن أشكرك بدعوة إلى الطعام؟',
        ),
        Phrase('In der Rechnung ist ein Fehler.', 'في الحساب خطأ.'),
        Phrase(
          'Das Lokal ist für seine Fischgerichte bekannt.',
          'هذا المطعم معروف بأطباق السمك.',
        ),
        Phrase(
          'Statt Pommes hätte ich lieber einen Salat.',
          'أفضّل سلطة بدل البطاطا المقلية.',
        ),
        Phrase('Hier isst man besonders günstig.', 'الأكل هنا رخيص جداً.'),
      ],
      questions: [
        Phrase(
          'Beschreibe ein Restaurant, das du empfehlen würdest.',
          'صف مطعماً تنصح به.',
        ),
        Phrase(
          'Welche Gerichte sind typisch für dein Land?',
          'ما الأطباق المعروفة في بلدك؟',
        ),
        Phrase(
          'Wie reagierst du, wenn die Bedienung unfreundlich ist?',
          'كيف تتصرّف إذا كان النادل غير لطيف؟',
        ),
        Phrase(
          'Was hältst du von vegetarischer Ernährung?',
          'ما رأيك في الغذاء النباتي؟',
        ),
        Phrase(
          'Warum essen viele Leute heute seltener gemeinsam?',
          'لماذا أصبح كثير من الناس يأكلون معاً أقلّ من قبل؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Gast',
          'Entschuldigen Sie, dürfte ich bitte die Geschäftsführung sprechen?',
          'عفواً، هل يمكنني التحدّث إلى الإدارة؟',
        ),
        DialogueLine(
          'Leiterin',
          'Guten Abend, ich leite das Restaurant. Worum geht es?',
          'مساء الخير، أنا مديرة المطعم. ما الموضوع؟',
        ),
        DialogueLine(
          'Gast',
          'Wir haben über eine Stunde gewartet, und dann wurde das falsche Gericht serviert.',
          'انتظرنا أكثر من ساعة، ثم قُدّم لنا طبق خاطئ.',
        ),
        DialogueLine(
          'Leiterin',
          'Das ist mir sehr unangenehm. Offenbar gab es ein Missverständnis in der Küche.',
          'أنا محرجة جداً. يبدو أنّ سوء تفاهم حدث في المطبخ.',
        ),
        DialogueLine(
          'Gast',
          'Fehler können passieren, doch niemand hat sich bei uns entschuldigt.',
          'الأخطاء واردة، لكنّ أحداً لم يعتذر إلينا.',
        ),
        DialogueLine(
          'Leiterin',
          'Sie haben völlig recht. Selbstverständlich müssen Sie das Hauptgericht nicht bezahlen.',
          'معك كل الحق. لن تدفع ثمن الطبق الرئيسي بطبيعة الحال.',
        ),
        DialogueLine(
          'Gast',
          'Das weiß ich zu schätzen. Es ging uns auch weniger ums Geld als um den Umgang.',
          'أقدّر ذلك. لم يكن المال ما يهمّنا بقدر طريقة التعامل.',
        ),
        DialogueLine(
          'Leiterin',
          'Danke für Ihre Offenheit. Ich werde es mit dem Team besprechen.',
          'شكراً على صراحتك. سأناقش الأمر مع الفريق.',
        ),
      ],
      phrases: [
        Phrase(
          'Die Zutaten stammen überwiegend aus der Region.',
          'تأتي أغلب المكوّنات من المنطقة.',
        ),
        Phrase(
          'Das Ambiente ist gemütlich, ohne altmodisch zu wirken.',
          'الأجواء مريحة من غير أن تبدو قديمة الطراز.',
        ),
        Phrase(
          'Der Service lässt leider zu wünschen übrig.',
          'الخدمة ليست في المستوى للأسف.',
        ),
        Phrase(
          'Auf Wunsch werden alle Gerichte auch ohne Gluten zubereitet.',
          'تُحضّر جميع الأطباق دون غلوتين عند الطلب.',
        ),
        Phrase(
          'Gemeinsames Essen stärkt den Zusammenhalt.',
          'الأكل الجماعي يقوّي الترابط.',
        ),
        Phrase(
          'In der Gastronomie herrscht ein großer Personalmangel.',
          'يعاني قطاع المطاعم من نقص كبير في العاملين.',
        ),
        Phrase(
          'Übrig gebliebenes Essen sollte nicht im Müll landen.',
          'لا ينبغي أن تنتهي بقايا الطعام في القمامة.',
        ),
        Phrase(
          'Die Bewertungen im Internet sind mit Vorsicht zu genießen.',
          'ينبغي أخذ التقييمات على الإنترنت بحذر.',
        ),
        Phrase(
          'Ich hätte mir etwas mehr Aufmerksamkeit gewünscht.',
          'كنت أتمنّى اهتماماً أكبر قليلاً.',
        ),
        Phrase(
          'Das Gericht übertraf meine Erwartungen bei Weitem.',
          'فاق الطبق توقّعاتي بكثير.',
        ),
      ],
      questions: [
        Phrase(
          'Wie beschwert man sich höflich, aber bestimmt?',
          'كيف يشتكي المرء بأدب وبحزم في الوقت نفسه؟',
        ),
        Phrase(
          'Welche Rolle spielt das gemeinsame Essen in deiner Kultur?',
          'ما دور الأكل الجماعي في ثقافتك؟',
        ),
        Phrase(
          'Sollte Trinkgeld Pflicht sein oder freiwillig bleiben?',
          'هل ينبغي أن يكون البقشيش إلزامياً أم يبقى اختيارياً؟',
        ),
        Phrase(
          'Wie könnte man die Lebensmittelverschwendung in Restaurants verringern?',
          'كيف يمكن التقليل من هدر الطعام في المطاعم؟',
        ),
        Phrase(
          'Wie sehr verlässt du dich auf Bewertungen im Internet?',
          'إلى أيّ حدّ تعتمد على التقييمات على الإنترنت؟',
        ),
      ],
    ),
  ],
);

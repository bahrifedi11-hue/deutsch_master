import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Wetter.
const weatherConversation = ConversationTopic(
  id: 'conv-weather',
  titleGerman: 'Wetter',
  title: 'الطقس',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Nina',
          'Wie ist das Wetter bei euch?',
          'كيف الطقس عندكم؟',
        ),
        DialogueLine(
          'Bilal',
          'Es regnet, und es ist kalt. Und bei dir?',
          'تمطر والجو بارد. وعندك؟',
        ),
        DialogueLine(
          'Nina',
          'Hier scheint die Sonne! Es sind zwanzig Grad.',
          'الشمس مشرقة هنا! الحرارة عشرون درجة.',
        ),
        DialogueLine(
          'Bilal',
          'Das ist schön! Was machst du heute?',
          'هذا جميل! ماذا تفعلين اليوم؟',
        ),
        DialogueLine(
          'Nina',
          'Ich gehe in den Park. Und du?',
          'سأذهب إلى الحديقة. وأنت؟',
        ),
        DialogueLine(
          'Bilal',
          'Ich bleibe zu Hause und trinke Tee.',
          'سأبقى في البيت وأشرب الشاي.',
        ),
      ],
      phrases: [
        Phrase('Heute ist es warm.', 'الجو دافئ اليوم.'),
        Phrase('Es schneit.', 'الثلج يتساقط.'),
        Phrase('Der Himmel ist blau.', 'السماء زرقاء.'),
        Phrase(
          'Im Winter ist es oft kalt.',
          'كثيراً ما يكون الجو بارداً في الشتاء.',
        ),
        Phrase('Ich mag den Sommer.', 'أحبّ الصيف.'),
        Phrase('Es ist sehr windig.', 'الرياح قوية جداً.'),
        Phrase('Nimm einen Regenschirm mit!', 'خذ معك مظلّة!'),
        Phrase('Morgen kommt die Sonne.', 'تشرق الشمس غداً.'),
        Phrase('Mir ist zu heiß.', 'أشعر بحرّ شديد.'),
        Phrase('Was für ein schöner Tag!', 'يا له من يوم جميل!'),
      ],
      questions: [
        Phrase('Wie ist das Wetter heute?', 'كيف الطقس اليوم؟'),
        Phrase('Was ist deine Lieblingsjahreszeit?', 'ما فصلك المفضّل؟'),
        Phrase('Was machst du bei Regen?', 'ماذا تفعل عندما تمطر؟'),
        Phrase('Schneit es in deiner Stadt?', 'هل يتساقط الثلج في مدينتك؟'),
        Phrase('Was trägst du im Winter?', 'ماذا تلبس في الشتاء؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Tim',
          'Hast du den Wetterbericht gesehen? Am Wochenende soll es schön werden.',
          'هل شاهدت النشرة الجوية؟ يُتوقّع أن يكون الطقس جميلاً في نهاية الأسبوع.',
        ),
        DialogueLine(
          'Salma',
          'Endlich! Letzte Woche hat es fast jeden Tag geregnet.',
          'أخيراً! أمطرت الأسبوع الماضي كل يوم تقريباً.',
        ),
        DialogueLine(
          'Tim',
          'Wollen wir an den See fahren?',
          'هل نذهب إلى البحيرة؟',
        ),
        DialogueLine(
          'Salma',
          'Gute Idee! Aber das Wasser ist sicher noch kälter als im Juli.',
          'فكرة جيّدة! لكنّ الماء ما زال بالتأكيد أبرد منه في يوليو.',
        ),
        DialogueLine(
          'Tim',
          'Dann gehen wir nur spazieren und grillen danach.',
          'إذن نتنزّه فقط ونشوي بعد ذلك.',
        ),
        DialogueLine(
          'Salma',
          'Perfekt. Ich bringe einen Salat mit, und du bringst das Brot.',
          'ممتاز. سأحضر سلطة وأنت تحضر الخبز.',
        ),
      ],
      phrases: [
        Phrase(
          'Morgen wird es kälter als heute.',
          'سيكون الجو غداً أبرد من اليوم.',
        ),
        Phrase(
          'Gestern hat es den ganzen Tag geregnet.',
          'أمطرت أمس طوال اليوم.',
        ),
        Phrase('Im Norden gibt es viel Wind.', 'الرياح كثيرة في الشمال.'),
        Phrase(
          'Bei Gewitter bleiben wir lieber drinnen.',
          'نفضّل البقاء في الداخل عند العاصفة الرعدية.',
        ),
        Phrase('Zieh dich warm an!', 'البس ملابس دافئة!'),
        Phrase(
          'Der Herbst ist die schönste Jahreszeit.',
          'الخريف أجمل الفصول.',
        ),
        Phrase(
          'Wenn die Sonne scheint, habe ich gute Laune.',
          'عندما تشرق الشمس يكون مزاجي جيّداً.',
        ),
        Phrase('Die Straßen sind heute glatt.', 'الطرق زلقة اليوم.'),
        Phrase('Es sind minus fünf Grad.', 'الحرارة خمس درجات تحت الصفر.'),
        Phrase(
          'Ich habe meinen Regenschirm im Bus vergessen.',
          'نسيت مظلّتي في الحافلة.',
        ),
      ],
      questions: [
        Phrase(
          'Wie war das Wetter letzte Woche?',
          'كيف كان الطقس الأسبوع الماضي؟',
        ),
        Phrase(
          'Welches Wetter gefällt dir am besten?',
          'ما الطقس الذي يعجبك أكثر؟',
        ),
        Phrase(
          'Was machst du, wenn es sehr heiß ist?',
          'ماذا تفعل عندما يكون الجو حارّاً جداً؟',
        ),
        Phrase(
          'Ist es in deinem Land wärmer als in Deutschland?',
          'هل الجو في بلدك أدفأ منه في ألمانيا؟',
        ),
        Phrase(
          'Was hast du am letzten schönen Tag gemacht?',
          'ماذا فعلت في آخر يوم جميل؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Marie',
          'Hast du von dem Sturm heute Nacht gehört?',
          'هل سمعت عن العاصفة التي حدثت الليلة الماضية؟',
        ),
        DialogueLine(
          'Idris',
          'Gehört? Ich konnte kein Auge zumachen, weil es so laut war!',
          'سمعت؟ لم أستطع إغماض عينيّ من شدّة الضجيج!',
        ),
        DialogueLine(
          'Marie',
          'Bei uns ist ein Baum auf ein Auto gefallen. Zum Glück saß niemand darin.',
          'سقطت عندنا شجرة على سيارة. لحسن الحظ لم يكن فيها أحد.',
        ),
        DialogueLine(
          'Idris',
          'Der Strom war bei uns zwei Stunden lang weg.',
          'انقطعت الكهرباء عندنا لمدّة ساعتين.',
        ),
        DialogueLine(
          'Marie',
          'Früher gab es solche Stürme viel seltener.',
          'كانت مثل هذه العواصف أندر بكثير في الماضي.',
        ),
        DialogueLine(
          'Idris',
          'Ja, das Klima verändert sich. Man merkt es auch an den heißen Sommern.',
          'نعم، المناخ يتغيّر. نلاحظ ذلك أيضاً في الصيف الحارّ.',
        ),
        DialogueLine(
          'Marie',
          'Heute Nachmittag soll noch mehr Regen kommen.',
          'يُتوقّع مزيد من المطر بعد ظهر اليوم.',
        ),
        DialogueLine(
          'Idris',
          'Dann lasse ich das Fahrrad lieber stehen und nehme den Bus.',
          'إذن من الأفضل أن أترك الدرّاجة وآخذ الحافلة.',
        ),
      ],
      phrases: [
        Phrase(
          'Trotz des Regens sind wir spazieren gegangen.',
          'تنزّهنا رغم المطر.',
        ),
        Phrase(
          'Laut Wetterbericht soll es morgen stürmisch werden.',
          'حسب النشرة الجوية سيكون الجو عاصفاً غداً.',
        ),
        Phrase(
          'Je heißer es wird, desto weniger kann ich mich konzentrieren.',
          'كلّما اشتدّ الحرّ قلّ تركيزي.',
        ),
        Phrase(
          'Das Spiel wurde wegen des schlechten Wetters abgesagt.',
          'أُلغيت المباراة بسبب سوء الطقس.',
        ),
        Phrase(
          'Die Temperaturen sinken nachts unter null.',
          'تنخفض الحرارة ليلاً إلى ما دون الصفر.',
        ),
        Phrase(
          'An das kalte Klima musste ich mich erst gewöhnen.',
          'كان عليّ أن أتعوّد أولاً على المناخ البارد.',
        ),
        Phrase('Es sieht nach Regen aus.', 'يبدو أنّها ستمطر.'),
        Phrase(
          'Seit Wochen hat es nicht mehr geregnet.',
          'لم تمطر منذ أسابيع.',
        ),
        Phrase(
          'Bei Nebel sollte man langsam fahren.',
          'ينبغي القيادة ببطء عند الضباب.',
        ),
        Phrase(
          'Wenn es nicht so geregnet hätte, wären wir geblieben.',
          'لو لم تمطر بهذا الشكل لبقينا.',
        ),
      ],
      questions: [
        Phrase(
          'Wie beeinflusst das Wetter deine Stimmung?',
          'كيف يؤثّر الطقس في مزاجك؟',
        ),
        Phrase(
          'Hast du schon einmal ein starkes Unwetter erlebt?',
          'هل سبق أن عشت طقساً عنيفاً؟',
        ),
        Phrase(
          'Hat sich das Klima in deiner Region verändert?',
          'هل تغيّر المناخ في منطقتك؟',
        ),
        Phrase(
          'In welchem Klima würdest du am liebsten leben?',
          'في أيّ مناخ تفضّل أن تعيش؟',
        ),
        Phrase(
          'Warum sprechen Menschen so gern über das Wetter?',
          'لماذا يحبّ الناس الحديث عن الطقس؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Reporterin',
          'Der dritte Sommer in Folge ohne ausreichend Regen: Wie schlimm ist die Lage?',
          'الصيف الثالث على التوالي دون مطر كافٍ: ما خطورة الوضع؟',
        ),
        DialogueLine(
          'Landwirt',
          'Ein Teil der Ernte ist bereits vertrocknet. Wir rechnen mit erheblichen Verlusten.',
          'جفّ جزء من المحصول. نتوقّع خسائر كبيرة.',
        ),
        DialogueLine(
          'Reporterin',
          'Was unternehmen Sie dagegen?',
          'وماذا تفعل لمواجهة ذلك؟',
        ),
        DialogueLine(
          'Landwirt',
          'Wir bauen Pflanzen an, die mit weniger Wasser auskommen, und bewässern nur noch nachts.',
          'نزرع نباتات تكتفي بماء أقلّ، ولا نسقي إلا ليلاً.',
        ),
        DialogueLine(
          'Reporterin',
          'Reicht das, um sich an den Klimawandel anzupassen?',
          'هل يكفي ذلك للتكيّف مع تغيّر المناخ؟',
        ),
        DialogueLine(
          'Landwirt',
          'Auf Dauer nicht. Ohne politische Unterstützung geben viele Betriebe auf.',
          'لا يكفي على المدى الطويل. ستتوقّف مزارع كثيرة دون دعم سياسي.',
        ),
        DialogueLine(
          'Reporterin',
          'Was wünschen Sie sich von den Verbrauchern?',
          'وماذا تتمنّى من المستهلكين؟',
        ),
        DialogueLine(
          'Landwirt',
          'Dass sie regionale Produkte schätzen, selbst wenn diese etwas teurer sind.',
          'أن يقدّروا المنتجات المحلّية حتى لو كانت أغلى قليلاً.',
        ),
      ],
      phrases: [
        Phrase(
          'Extreme Wetterlagen nehmen weltweit zu.',
          'تزداد الظواهر الجوية القصوى في العالم كله.',
        ),
        Phrase(
          'Die Hitzewelle forderte zahlreiche Todesopfer.',
          'أودت موجة الحرّ بحياة كثيرين.',
        ),
        Phrase(
          'Der Meeresspiegel steigt schneller als erwartet.',
          'يرتفع مستوى البحر أسرع من المتوقّع.',
        ),
        Phrase(
          'Wettervorhersagen sind heute deutlich zuverlässiger als früher.',
          'التنبّؤات الجوية اليوم أدقّ بكثير من الماضي.',
        ),
        Phrase(
          'Wetter und Klima werden häufig verwechselt.',
          'كثيراً ما يُخلط بين الطقس والمناخ.',
        ),
        Phrase(
          'Mehr Grünflächen könnten die Städte im Sommer abkühlen.',
          'يمكن أن تبرّد المساحات الخضراء المدن في الصيف.',
        ),
        Phrase(
          'Die Bevölkerung wurde rechtzeitig vor dem Hochwasser gewarnt.',
          'حُذّر السكان من الفيضان في الوقت المناسب.',
        ),
        Phrase(
          'Zwischen Tag und Nacht schwanken die Temperaturen erheblich.',
          'تتفاوت الحرارة كثيراً بين الليل والنهار.',
        ),
        Phrase(
          'Jeder Einzelne kann seinen Teil zum Klimaschutz beitragen.',
          'يستطيع كل فرد أن يساهم في حماية المناخ.',
        ),
        Phrase(
          'Wer das Problem leugnet, verschiebt es auf die nächste Generation.',
          'من ينكر المشكلة يؤجّلها إلى الجيل القادم.',
        ),
      ],
      questions: [
        Phrase(
          'Welche Folgen des Klimawandels sind in deiner Heimat bereits spürbar?',
          'ما عواقب تغيّر المناخ التي نشعر بها في بلدك؟',
        ),
        Phrase(
          'Wer trägt die größere Verantwortung: der Einzelne oder die Politik?',
          'من يتحمّل المسؤولية الأكبر: الفرد أم السياسة؟',
        ),
        Phrase(
          'Wie sollten sich Städte auf Hitzewellen vorbereiten?',
          'كيف ينبغي أن تستعدّ المدن لموجات الحرّ؟',
        ),
        Phrase(
          'Worauf würdest du dem Klima zuliebe verzichten?',
          'عمّ ستتخلّى من أجل المناخ؟',
        ),
        Phrase(
          'Verstehen junge Menschen das Thema Klima besser als ältere?',
          'هل يفهم الشباب موضوع المناخ أفضل من الأكبر سنّاً؟',
        ),
      ],
    ),
  ],
);

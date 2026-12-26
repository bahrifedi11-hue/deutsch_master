import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Das Vorstellungsgespräch.
const jobInterviewConversation = ConversationTopic(
  id: 'conv-job-interview',
  titleGerman: 'Das Vorstellungsgespräch',
  title: 'مقابلة العمل',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Chefin',
          'Guten Tag! Wie heißen Sie?',
          'مرحباً! ما اسمك؟',
        ),
        DialogueLine(
          'Bewerber',
          'Guten Tag! Ich heiße Walid Jaber.',
          'مرحباً! اسمي وليد جابر.',
        ),
        DialogueLine('Chefin', 'Was sind Sie von Beruf?', 'ما مهنتك؟'),
        DialogueLine(
          'Bewerber',
          'Ich bin Verkäufer. Ich arbeite gern mit Menschen.',
          'أنا بائع. أحبّ العمل مع الناس.',
        ),
        DialogueLine(
          'Chefin',
          'Können Sie auch am Samstag arbeiten?',
          'هل يمكنك العمل يوم السبت أيضاً؟',
        ),
        DialogueLine(
          'Bewerber',
          'Ja, das ist kein Problem.',
          'نعم، لا مشكلة في ذلك.',
        ),
      ],
      phrases: [
        Phrase('Ich möchte hier arbeiten.', 'أريد العمل هنا.'),
        Phrase('Ich spreche ein bisschen Deutsch.', 'أتكلّم الألمانية قليلاً.'),
        Phrase('Ich lerne schnell.', 'أتعلّم بسرعة.'),
        Phrase('Ich habe einen Führerschein.', 'عندي رخصة قيادة.'),
        Phrase('Hier sind meine Papiere.', 'هذه أوراقي.'),
        Phrase(
          'Ich kann gut mit dem Computer arbeiten.',
          'أجيد العمل على الحاسوب.',
        ),
        Phrase('Wann kann ich anfangen?', 'متى يمكنني أن أبدأ؟'),
        Phrase(
          'Wie viele Stunden arbeite ich pro Woche?',
          'كم ساعة أعمل في الأسبوع؟',
        ),
        Phrase('Ich bin immer pünktlich.', 'أنا دقيق في مواعيدي دائماً.'),
        Phrase('Vielen Dank für das Gespräch.', 'شكراً جزيلاً على المقابلة.'),
      ],
      questions: [
        Phrase('Wie heißen Sie und woher kommen Sie?', 'ما اسمك ومن أين أنت؟'),
        Phrase('Welche Sprachen sprechen Sie?', 'ما اللغات التي تتكلّمها؟'),
        Phrase('Was können Sie gut?', 'ما الذي تجيده؟'),
        Phrase('Wo arbeiten Sie jetzt?', 'أين تعمل الآن؟'),
        Phrase('Wann können Sie anfangen?', 'متى يمكنك أن تبدأ؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Herr Brandt',
          'Erzählen Sie bitte etwas über sich.',
          'حدّثيني من فضلك قليلاً عن نفسك.',
        ),
        DialogueLine(
          'Bewerberin',
          'Ich bin 28 Jahre alt und habe in Sousse als Krankenpflegerin gearbeitet.',
          'عمري 28 سنة، وعملت ممرّضة في سوسة.',
        ),
        DialogueLine(
          'Herr Brandt',
          'Warum möchten Sie bei uns arbeiten?',
          'لماذا تريدين العمل عندنا؟',
        ),
        DialogueLine(
          'Bewerberin',
          'Weil Ihre Klinik modern ist und ich hier viel lernen kann.',
          'لأنّ مستشفاكم حديث ويمكنني أن أتعلّم الكثير هنا.',
        ),
        DialogueLine(
          'Herr Brandt',
          'Haben Sie schon einmal nachts gearbeitet?',
          'هل سبق أن عملت ليلاً؟',
        ),
        DialogueLine(
          'Bewerberin',
          'Ja, zwei Jahre lang. Das war manchmal anstrengend, aber ich konnte es gut machen.',
          'نعم، لمدّة سنتين. كان ذلك متعباً أحياناً، لكنّني نجحت فيه.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich habe Ihre Anzeige im Internet gelesen.',
          'قرأت إعلانكم على الإنترنت.',
        ),
        Phrase(
          'Ich habe drei Jahre als Koch gearbeitet.',
          'عملت طبّاخاً ثلاث سنوات.',
        ),
        Phrase('Ich arbeite gern im Team.', 'أحبّ العمل ضمن فريق.'),
        Phrase(
          'Meine Ausbildung hat drei Jahre gedauert.',
          'دام تكويني ثلاث سنوات.',
        ),
        Phrase(
          'Meine Stärke ist, dass ich ruhig bleibe.',
          'نقطة قوّتي أنّني أبقى هادئاً.',
        ),
        Phrase(
          'Ich möchte mein Deutsch weiter verbessern.',
          'أريد أن أواصل تحسين لغتي الألمانية.',
        ),
        Phrase('Wie hoch ist das Gehalt?', 'كم يبلغ الراتب؟'),
        Phrase('Gibt es eine Probezeit?', 'هل توجد فترة تجربة؟'),
        Phrase(
          'Ich kann ab dem ersten April anfangen.',
          'يمكنني أن أبدأ من أول أبريل.',
        ),
        Phrase('Wann bekomme ich eine Antwort?', 'متى أحصل على جواب؟'),
      ],
      questions: [
        Phrase('Erzählen Sie etwas über sich.', 'حدّثنا قليلاً عن نفسك.'),
        Phrase(
          'Warum möchten Sie diese Arbeit machen?',
          'لماذا تريد القيام بهذا العمل؟',
        ),
        Phrase('Wo haben Sie früher gearbeitet?', 'أين عملت سابقاً؟'),
        Phrase('Was sind Ihre Stärken?', 'ما نقاط قوّتك؟'),
        Phrase(
          'Arbeiten Sie lieber am Tag oder in der Nacht?',
          'هل تفضّل العمل نهاراً أم ليلاً؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Frau Seidel',
          'Schön, dass Sie da sind. Was hat Sie an unserer Anzeige angesprochen?',
          'يسعدنا حضورك. ما الذي لفت انتباهك في إعلاننا؟',
        ),
        DialogueLine(
          'Herr Mejri',
          'Vor allem, dass Sie jemanden suchen, der selbstständig arbeitet und Verantwortung übernimmt.',
          'خاصةً أنّكم تبحثون عن شخص يعمل باستقلالية ويتحمّل المسؤولية.',
        ),
        DialogueLine(
          'Frau Seidel',
          'In Ihrem Lebenslauf fehlt ein Jahr. Was haben Sie in dieser Zeit gemacht?',
          'في سيرتك الذاتية سنة ناقصة. ماذا فعلت في تلك الفترة؟',
        ),
        DialogueLine(
          'Herr Mejri',
          'Ich habe meinen kranken Vater gepflegt und nebenbei einen Onlinekurs abgeschlossen.',
          'اعتنيت بأبي المريض، وأنهيت في الوقت نفسه دورة عبر الإنترنت.',
        ),
        DialogueLine(
          'Frau Seidel',
          'Das verstehe ich gut. Und was würden Sie als Ihre größte Schwäche bezeichnen?',
          'أتفهّم ذلك جيّداً. وما أكبر نقطة ضعف لديك في رأيك؟',
        ),
        DialogueLine(
          'Herr Mejri',
          'Ich bin manchmal zu genau. Deshalb setze ich mir inzwischen feste Zeiten.',
          'أدقّق أحياناً أكثر من اللازم. لذلك أحدّد لنفسي الآن أوقاتاً ثابتة.',
        ),
        DialogueLine(
          'Frau Seidel',
          'Haben Sie noch Fragen an uns?',
          'هل لديك أسئلة لنا؟',
        ),
        DialogueLine(
          'Herr Mejri',
          'Ja, wie sieht die Einarbeitung in den ersten Wochen aus?',
          'نعم، كيف تكون فترة التأهيل في الأسابيع الأولى؟',
        ),
      ],
      phrases: [
        Phrase(
          'Ich habe mich über Ihre Firma informiert.',
          'جمعت معلومات عن شركتكم.',
        ),
        Phrase(
          'In meiner letzten Stelle war ich für die Bestellungen verantwortlich.',
          'كنت مسؤولاً عن الطلبيات في وظيفتي الأخيرة.',
        ),
        Phrase('Ich suche eine neue Herausforderung.', 'أبحث عن تحدٍّ جديد.'),
        Phrase(
          'Ich bin zuverlässig und lerne gern dazu.',
          'أنا شخص يُعتمد عليه وأحبّ تعلّم المزيد.',
        ),
        Phrase(
          'Mit schwierigen Kunden kann ich gut umgehen.',
          'أحسن التعامل مع الزبائن الصعبين.',
        ),
        Phrase(
          'Mein Abschluss wurde in Deutschland anerkannt.',
          'اعتُرف بشهادتي في ألمانيا.',
        ),
        Phrase(
          'Ich könnte mir gut vorstellen, langfristig bei Ihnen zu bleiben.',
          'أتصوّر جيّداً أن أبقى عندكم على المدى الطويل.',
        ),
        Phrase(
          'Welche Möglichkeiten zur Weiterbildung bieten Sie an?',
          'ما فرص التطوير المهني التي تقدّمونها؟',
        ),
        Phrase(
          'Meine Gehaltsvorstellung liegt bei 2800 Euro.',
          'الراتب الذي أتوقّعه هو 2800 يورو.',
        ),
        Phrase('Ich freue mich auf Ihre Rückmeldung.', 'أتطلّع إلى ردّكم.'),
      ],
      questions: [
        Phrase(
          'Warum sollten wir uns für Sie entscheiden?',
          'لماذا ينبغي أن نختارك؟',
        ),
        Phrase(
          'Was war Ihr größter beruflicher Erfolg?',
          'ما أكبر نجاح مهني حقّقته؟',
        ),
        Phrase('Wie gehen Sie mit Stress um?', 'كيف تتعامل مع التوتّر؟'),
        Phrase(
          'Warum haben Sie Ihre letzte Stelle aufgegeben?',
          'لماذا تركت وظيفتك الأخيرة؟',
        ),
        Phrase(
          'Wo sehen Sie sich in fünf Jahren?',
          'أين ترى نفسك بعد خمس سنوات؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Herr Falk',
          'Sie bewerben sich um eine leitende Position. Was qualifiziert Sie dafür?',
          'تترشّحين لمنصب قيادي. ما الذي يؤهّلك له؟',
        ),
        DialogueLine(
          'Frau Zahra',
          'Neben meiner fachlichen Erfahrung habe ich zwei Jahre lang ein internationales Team koordiniert.',
          'إلى جانب خبرتي المهنية، نسّقت عمل فريق دولي لمدّة سنتين.',
        ),
        DialogueLine(
          'Herr Falk',
          'Schildern Sie bitte eine Situation, in der es zu einem Konflikt kam.',
          'صفي لنا من فضلك موقفاً حدث فيه خلاف.',
        ),
        DialogueLine(
          'Frau Zahra',
          'Zwei Kollegen warfen sich gegenseitig vor, Informationen zurückzuhalten. Ich habe zunächst mit beiden einzeln gesprochen.',
          'اتّهم زميلان أحدهما الآخر بحجب المعلومات. تحدّثت أولاً مع كل واحد منهما على حدة.',
        ),
        DialogueLine(
          'Herr Falk',
          'Und wie ging die Sache aus?',
          'وكيف انتهى الأمر؟',
        ),
        DialogueLine(
          'Frau Zahra',
          'Es stellte sich heraus, dass die Zuständigkeiten unklar waren. Nachdem wir sie festgelegt hatten, entspannte sich die Lage.',
          'تبيّن أنّ المسؤوليات لم تكن واضحة. وبعد أن حدّدناها هدأ الوضع.',
        ),
        DialogueLine(
          'Herr Falk',
          'Das überzeugt mich. Wie stehen Sie zu Dienstreisen?',
          'هذا مقنع. ما رأيك في السفر من أجل العمل؟',
        ),
        DialogueLine(
          'Frau Zahra',
          'Dazu bin ich gern bereit, solange sie sich mit der Familie vereinbaren lassen.',
          'أنا مستعدّة لذلك ما دام يتوافق مع حياتي العائلية.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich verfüge über mehrjährige Berufserfahrung.',
          'لديّ خبرة مهنية لعدّة سنوات.',
        ),
        Phrase(
          'Ich zeichne mich durch analytisches Denken aus.',
          'أتميّز بالتفكير التحليلي.',
        ),
        Phrase(
          'Aus Rückschlägen habe ich gelernt, flexibel zu reagieren.',
          'تعلّمت من الإخفاقات أن أتصرّف بمرونة.',
        ),
        Phrase(
          'An Ihrem Unternehmen schätze ich besonders die flachen Hierarchien.',
          'أقدّر في شركتكم خاصةً بساطة التسلسل الإداري.',
        ),
        Phrase(
          'Darf ich fragen, warum die Stelle neu besetzt wird?',
          'هل لي أن أسأل لماذا أصبح المنصب شاغراً؟',
        ),
        Phrase(
          'Ich möchte meine Kenntnisse gezielt einbringen.',
          'أودّ توظيف معارفي بشكل هادف.',
        ),
        Phrase(
          'Über das Gehalt lässt sich sicher verhandeln.',
          'يمكن بالتأكيد التفاوض على الراتب.',
        ),
        Phrase(
          'Entscheidungen treffe ich erst, wenn alle Fakten vorliegen.',
          'لا أتّخذ القرارات إلا بعد توفّر كل المعطيات.',
        ),
        Phrase(
          'Meine bisherige Tätigkeit bietet mir kaum noch Entwicklungsmöglichkeiten.',
          'لم يعد عملي الحالي يتيح لي فرصاً تُذكر للتطوّر.',
        ),
        Phrase(
          'Bis wann darf ich mit einer Entscheidung rechnen?',
          'متى يمكنني أن أتوقّع القرار؟',
        ),
      ],
      questions: [
        Phrase(
          'Beschreiben Sie einen Konflikt im Team und wie Sie ihn gelöst haben.',
          'صف خلافاً في الفريق وكيف حللته.',
        ),
        Phrase(
          'Welche Entscheidung würden Sie rückblickend anders treffen?',
          'ما القرار الذي كنت ستتّخذه بشكل مختلف لو عاد بك الزمن؟',
        ),
        Phrase(
          'Wie motivieren Sie Mitarbeiter in schwierigen Zeiten?',
          'كيف تحفّز الموظّفين في الأوقات الصعبة؟',
        ),
        Phrase(
          'Was erwarten Sie von Ihrem zukünftigen Arbeitgeber?',
          'ماذا تتوقّع من ربّ عملك القادم؟',
        ),
        Phrase(
          'Inwiefern passt diese Stelle zu Ihren langfristigen Zielen?',
          'إلى أيّ مدى تناسب هذه الوظيفة أهدافك البعيدة؟',
        ),
      ],
    ),
  ],
);

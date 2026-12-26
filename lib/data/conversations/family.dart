import '../../models/conversation.dart';
import '../../models/lesson.dart';

/// Familie.
const familyConversation = ConversationTopic(
  id: 'conv-family',
  titleGerman: 'Familie',
  title: 'العائلة',
  units: [
    ConversationUnit(
      levelCode: 'A1',
      dialogue: [
        DialogueLine(
          'Mia',
          'Ist das ein Foto von deiner Familie?',
          'هل هذه صورة لعائلتك؟',
        ),
        DialogueLine(
          'Adam',
          'Ja. Das sind meine Eltern und meine Geschwister.',
          'نعم. هؤلاء والداي وإخوتي.',
        ),
        DialogueLine(
          'Mia',
          'Wie viele Geschwister hast du?',
          'كم أخاً وأختاً لديك؟',
        ),
        DialogueLine(
          'Adam',
          'Ich habe einen Bruder und zwei Schwestern.',
          'لديّ أخ وأختان.',
        ),
        DialogueLine('Mia', 'Und wer ist die Frau hier?', 'ومن هذه المرأة؟'),
        DialogueLine(
          'Adam',
          'Das ist meine Oma. Sie ist schon achtzig!',
          'هذه جدّتي. عمرها ثمانون سنة!',
        ),
      ],
      phrases: [
        Phrase('Das ist meine Mutter.', 'هذه أمي.'),
        Phrase('Mein Vater heißt Nabil.', 'اسم أبي نبيل.'),
        Phrase('Ich habe zwei Brüder.', 'لديّ أخوان.'),
        Phrase('Ich habe keine Geschwister.', 'ليس لديّ إخوة.'),
        Phrase('Meine Schwester ist verheiratet.', 'أختي متزوّجة.'),
        Phrase('Er hat einen Sohn und eine Tochter.', 'لديه ابن وبنت.'),
        Phrase(
          'Meine Großeltern wohnen auf dem Land.',
          'يسكن أجدادي في الريف.',
        ),
        Phrase('Unsere Familie ist groß.', 'عائلتنا كبيرة.'),
        Phrase('Am Sonntag essen wir zusammen.', 'نأكل معاً يوم الأحد.'),
        Phrase('Mein Bruder ist älter als ich.', 'أخي أكبر منّي.'),
      ],
      questions: [
        Phrase('Hast du Geschwister?', 'هل لديك إخوة؟'),
        Phrase('Wie heißen deine Eltern?', 'ما اسم والديك؟'),
        Phrase('Wo wohnt deine Familie?', 'أين تسكن عائلتك؟'),
        Phrase(
          'Wie alt ist dein Vater oder deine Mutter?',
          'كم عمر أبيك أو أمك؟',
        ),
        Phrase(
          'Was macht ihr am Sonntag zusammen?',
          'ماذا تفعلون معاً يوم الأحد؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'A2',
      dialogue: [
        DialogueLine(
          'Nora',
          'Wie war das Familienfest am Samstag?',
          'كيف كان الحفل العائلي يوم السبت؟',
        ),
        DialogueLine(
          'Jan',
          'Sehr schön! Meine Oma ist siebzig geworden, und alle sind gekommen.',
          'جميل جداً! بلغت جدّتي السبعين، وحضر الجميع.',
        ),
        DialogueLine('Nora', 'Was habt ihr ihr geschenkt?', 'ماذا أهديتموها؟'),
        DialogueLine(
          'Jan',
          'Wir haben ihr ein Album mit alten Fotos gemacht. Sie hat sich sehr gefreut.',
          'صنعنا لها ألبوماً فيه صور قديمة. فرحت كثيراً.',
        ),
        DialogueLine(
          'Nora',
          'Verstehst du dich gut mit deinen Cousins?',
          'هل أنت على وفاق مع أبناء عمومتك؟',
        ),
        DialogueLine(
          'Jan',
          'Ja, besonders mit Paul. Als Kinder waren wir immer zusammen.',
          'نعم، خاصة مع باول. كنّا دائماً معاً ونحن أطفال.',
        ),
      ],
      phrases: [
        Phrase(
          'Ich verstehe mich gut mit meiner Schwester.',
          'أنا على وفاق مع أختي.',
        ),
        Phrase(
          'Meine Eltern sind seit dreißig Jahren verheiratet.',
          'والداي متزوّجان منذ ثلاثين سنة.',
        ),
        Phrase(
          'Meine Cousine hat letztes Jahr geheiratet.',
          'تزوّجت ابنة عمّي السنة الماضية.',
        ),
        Phrase(
          'Wir besuchen unsere Verwandten in den Ferien.',
          'نزور أقاربنا في العطلة.',
        ),
        Phrase(
          'Mein kleiner Bruder geht noch in die Schule.',
          'أخي الصغير ما زال في المدرسة.',
        ),
        Phrase('Ich sehe meinem Vater ähnlich.', 'أشبه أبي.'),
        Phrase(
          'Als Kind musste ich im Haushalt helfen.',
          'كان عليّ أن أساعد في أعمال البيت وأنا طفل.',
        ),
        Phrase(
          'Meine Tante hat drei Kinder bekommen.',
          'أنجبت خالتي ثلاثة أطفال.',
        ),
        Phrase('Wir telefonieren jede Woche.', 'نتحدّث بالهاتف كل أسبوع.'),
        Phrase('Meine Familie ist mir sehr wichtig.', 'عائلتي مهمّة جداً لي.'),
      ],
      questions: [
        Phrase(
          'Mit wem in deiner Familie verstehst du dich am besten?',
          'مع من في عائلتك تتفاهم أكثر؟',
        ),
        Phrase(
          'Wie habt ihr das letzte Familienfest gefeiert?',
          'كيف احتفلتم بآخر مناسبة عائلية؟',
        ),
        Phrase('Wem siehst du ähnlich?', 'من تشبه؟'),
        Phrase(
          'Was durftest du als Kind nicht machen?',
          'ما الذي لم يكن مسموحاً لك وأنت طفل؟',
        ),
        Phrase('Wie oft siehst du deine Verwandten?', 'كم مرّة ترى أقاربك؟'),
      ],
    ),
    ConversationUnit(
      levelCode: 'B1',
      dialogue: [
        DialogueLine(
          'Leyla',
          'Du siehst müde aus. Ist alles in Ordnung?',
          'تبدو متعباً. هل كل شيء على ما يرام؟',
        ),
        DialogueLine(
          'Felix',
          'Ehrlich gesagt streite ich mich gerade oft mit meinem Vater.',
          'بصراحة، أتشاجر كثيراً مع أبي هذه الأيام.',
        ),
        DialogueLine('Leyla', 'Worum geht es denn?', 'وما سبب ذلك؟'),
        DialogueLine(
          'Felix',
          'Er möchte, dass ich die Firma übernehme, obwohl ich andere Pläne habe.',
          'يريد أن أتولّى إدارة الشركة، مع أنّ لديّ خططاً أخرى.',
        ),
        DialogueLine(
          'Leyla',
          'Hast du ihm schon erklärt, was du willst?',
          'هل شرحت له ما تريده؟',
        ),
        DialogueLine(
          'Felix',
          'Ich habe es versucht, aber er wird sofort wütend.',
          'حاولت، لكنّه يغضب فوراً.',
        ),
        DialogueLine(
          'Leyla',
          'An deiner Stelle würde ich ihm einen Brief schreiben. Das hat mir einmal geholfen.',
          'لو كنت مكانك لكتبت له رسالة. ساعدني ذلك مرّة.',
        ),
        DialogueLine(
          'Felix',
          'Das ist eine gute Idee. Danke, dass du mir zuhörst.',
          'فكرة جيّدة. شكراً لأنّك تستمعين إليّ.',
        ),
      ],
      phrases: [
        Phrase(
          'Meine Eltern haben mich immer unterstützt.',
          'ساندني والداي دائماً.',
        ),
        Phrase(
          'Wir haben ein enges Verhältnis zueinander.',
          'تجمعنا علاقة وثيقة.',
        ),
        Phrase(
          'Meine Geschwister und ich haben uns oft gestritten.',
          'كنت أتشاجر كثيراً مع إخوتي.',
        ),
        Phrase(
          'Nach dem Streit haben wir uns wieder vertragen.',
          'تصالحنا بعد الشجار.',
        ),
        Phrase(
          'Ich bin bei meinen Großeltern aufgewachsen.',
          'تربّيت عند أجدادي.',
        ),
        Phrase(
          'Meine Schwester erzieht ihre Kinder allein.',
          'تربّي أختي أطفالها وحدها.',
        ),
        Phrase(
          'Bei uns teilen sich alle die Hausarbeit.',
          'نتقاسم جميعاً أعمال البيت.',
        ),
        Phrase(
          'Ich kann mich auf meinen Bruder verlassen.',
          'يمكنني الاعتماد على أخي.',
        ),
        Phrase(
          'Es ist nicht leicht, Familie und Beruf zu verbinden.',
          'ليس من السهل التوفيق بين العائلة والعمل.',
        ),
        Phrase(
          'Je älter ich werde, desto besser verstehe ich meine Eltern.',
          'كلّما كبرت فهمت والديّ أكثر.',
        ),
      ],
      questions: [
        Phrase(
          'Worüber streitet man in deiner Familie manchmal?',
          'على ماذا تتشاجرون أحياناً في عائلتك؟',
        ),
        Phrase(
          'Wie war das Verhältnis zu deinen Eltern, als du jünger warst?',
          'كيف كانت علاقتك بوالديك عندما كنت أصغر سنّاً؟',
        ),
        Phrase(
          'Wer sollte sich um den Haushalt kümmern?',
          'من ينبغي أن يهتمّ بشؤون البيت؟',
        ),
        Phrase(
          'Was würdest du bei der Erziehung anders machen?',
          'ما الذي كنت ستغيّره في تربية الأطفال؟',
        ),
        Phrase(
          'Ist eine große Familie besser als eine kleine? Warum?',
          'هل العائلة الكبيرة أفضل من الصغيرة؟ ولماذا؟',
        ),
      ],
    ),
    ConversationUnit(
      levelCode: 'B2',
      dialogue: [
        DialogueLine(
          'Hanna',
          'Meine Mutter wird bald pflegebedürftig, und wir wissen nicht, wie es weitergehen soll.',
          'ستحتاج أمي قريباً إلى رعاية دائمة، ولا نعرف كيف سنتصرّف.',
        ),
        DialogueLine(
          'Rami',
          'Das tut mir leid. Kommt ein Pflegeheim für euch infrage?',
          'يؤسفني ذلك. هل دار الرعاية خيار مطروح لديكم؟',
        ),
        DialogueLine(
          'Hanna',
          'Nur im Notfall. Sie hat ausdrücklich gesagt, dass sie zu Hause bleiben möchte.',
          'في حالة الضرورة فقط. قالت صراحةً إنّها تريد البقاء في بيتها.',
        ),
        DialogueLine(
          'Rami',
          'In meiner Heimat gilt es als selbstverständlich, dass die Kinder die Pflege übernehmen.',
          'في بلدي يُعدّ من البديهي أن يتولّى الأبناء الرعاية.',
        ),
        DialogueLine(
          'Hanna',
          'Grundsätzlich finde ich das richtig, aber ich arbeite Vollzeit.',
          'أرى ذلك صحيحاً من حيث المبدأ، لكنّني أعمل بدوام كامل.',
        ),
        DialogueLine(
          'Rami',
          'Könntet ihr euch die Aufgaben unter den Geschwistern aufteilen?',
          'هل يمكنكم توزيع المهامّ بين الإخوة؟',
        ),
        DialogueLine(
          'Hanna',
          'Das haben wir vor. Zusätzlich soll ein Pflegedienst vorbeikommen.',
          'هذا ما ننوي فعله. وستأتي أيضاً خدمة رعاية منزلية.',
        ),
        DialogueLine(
          'Rami',
          'Das klingt nach einer vernünftigen Lösung, bei der niemand überlastet wird.',
          'يبدو حلاً معقولاً لا يرهق أحداً.',
        ),
      ],
      phrases: [
        Phrase(
          'Die Rollenverteilung in der Familie hat sich stark gewandelt.',
          'تغيّر توزيع الأدوار في العائلة كثيراً.',
        ),
        Phrase(
          'Immer mehr Väter nehmen Elternzeit.',
          'يأخذ عدد متزايد من الآباء إجازة والدية.',
        ),
        Phrase(
          'Ich habe meinen Eltern viel zu verdanken.',
          'أدين لوالديّ بالكثير.',
        ),
        Phrase(
          'Zwischen den Generationen kommt es oft zu Missverständnissen.',
          'كثيراً ما يحدث سوء تفاهم بين الأجيال.',
        ),
        Phrase(
          'Kinder brauchen klare Grenzen, aber auch Vertrauen.',
          'يحتاج الأطفال إلى حدود واضحة، وإلى الثقة أيضاً.',
        ),
        Phrase(
          'Wir haben den Kontakt zueinander nie abgebrochen.',
          'لم نقطع التواصل بيننا أبداً.',
        ),
        Phrase(
          'Die Entscheidung hat in der Familie für Diskussionen gesorgt.',
          'أثار القرار نقاشات داخل العائلة.',
        ),
        Phrase(
          'Man sollte die Erwartungen der Eltern nicht einfach ignorieren.',
          'لا ينبغي تجاهل توقّعات الوالدين ببساطة.',
        ),
        Phrase(
          'Familie bedeutet für mich mehr als Verwandtschaft.',
          'تعني العائلة لي أكثر من صلة القرابة.',
        ),
        Phrase(
          'Trotz aller Unterschiede halten wir zusammen.',
          'نحن متضامنون رغم كل الاختلافات.',
        ),
      ],
      questions: [
        Phrase(
          'Wer sollte sich um alte Menschen kümmern: die Familie oder der Staat?',
          'من ينبغي أن يعتني بكبار السنّ: العائلة أم الدولة؟',
        ),
        Phrase(
          'Wie hat sich das Familienleben im Vergleich zu früher verändert?',
          'كيف تغيّرت الحياة العائلية مقارنةً بالماضي؟',
        ),
        Phrase(
          'Inwieweit sollten Eltern die Berufswahl ihrer Kinder beeinflussen?',
          'إلى أيّ حدّ ينبغي أن يؤثّر الوالدان في اختيار أبنائهم لمهنتهم؟',
        ),
        Phrase(
          'Welche Werte hast du von deiner Familie übernommen?',
          'ما القيم التي أخذتها عن عائلتك؟',
        ),
        Phrase(
          'Kann ein Freundeskreis eine Familie ersetzen?',
          'هل يمكن لدائرة الأصدقاء أن تعوّض العائلة؟',
        ),
      ],
    ),
  ],
);

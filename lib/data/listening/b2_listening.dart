import '../../models/conversation.dart';
import '../../models/listening.dart';

/// تمارين الاستماع في B2: واحد لكل نهار في هدف المستوى.
const b2Listening = <ListeningUnit>[
  ListeningUnit(
    id: 'hoeren-b2-01',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Das Praktikum im Tonstudio',
    title: 'التدريب في استوديو الصوت',
    lines: [
      DialogueLine(
        'Lena',
        'Na, Karim, wie war dein Praktikum im Tonstudio? Du wolltest doch unbedingt mit berühmten Musikern arbeiten.',
        'حسناً يا كريم، كيف كان تدريبك في استوديو الصوت؟ كنت تريد بشدّة أن تعمل مع موسيقيين مشهورين.',
      ),
      DialogueLine(
        'Karim',
        'Berühmt war dort niemand. Die meiste Zeit haben wir Hörbücher für Kinder aufgenommen. Zuerst war ich enttäuscht, aber nach zwei Wochen hat es mir richtig gefallen.',
        'لم يكن هناك أيّ مشهور. معظم الوقت سجّلنا كتباً صوتية للأطفال. خاب أملي أولاً، لكن بعد أسبوعين أعجبني الأمر فعلاً.',
      ),
      DialogueLine(
        'Lena',
        'Durftest du denn auch selbst etwas machen, oder hast du nur zugeschaut und Kaffee gekocht?',
        'وهل سُمح لك أن تفعل شيئاً بنفسك، أم كنت تتفرّج وتعدّ القهوة فقط؟',
      ),
      DialogueLine(
        'Karim',
        'Am Anfang nur zugeschaut. Später war ich für die Geräusche zuständig. Weißt du, wie man Schritte im Schnee macht? Man drückt einfach eine Tüte Kartoffelmehl.',
        'في البداية تفرّجت فقط. ثم صرت مسؤولاً عن الأصوات. هل تعرفين كيف نصنع صوت الخطوات في الثلج؟ نضغط ببساطة كيساً من نشاء البطاطا.',
      ),
      DialogueLine(
        'Lena',
        'Das ist ja genial! Und haben sie dir danach eine Stelle angeboten?',
        'هذا رائع! وهل عرضوا عليك بعدها وظيفة؟',
      ),
      DialogueLine(
        'Karim',
        'Keine feste, dafür fehlt ihnen das Geld. Aber in den Semesterferien soll ich wiederkommen, und dann werde ich sogar bezahlt. Mein Studium breche ich deshalb natürlich nicht ab.',
        'ليست وظيفة دائمة، فليس لديهم مال لذلك. لكن سأعود في العطلة الجامعية، وسيدفعون لي حينها. وطبعاً لن أترك دراستي بسبب ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Karim war von Anfang an von dem Praktikum begeistert.',
        correct: false,
        explanation: '[[Zuerst war ich enttäuscht]]: خاب أمله أولاً، ثم أعجبه بعد أسبوعين.',
      ),
      ListeningQuestion(
        'Was wurde in dem Studio hauptsächlich aufgenommen?',
        options: [
          'Geschichten für Kinder.',
          'Lieder bekannter Sänger.',
          'Geräusche für Filme.',
        ],
        answer: 0,
        explanation: '[[haben wir Hörbücher für Kinder aufgenommen]]: كتب صوتية للأطفال.',
      ),
      ListeningQuestion(
        'Welche Aufgabe hatte Karim später?',
        options: [
          'Er las Texte vor.',
          'Er machte Geräusche.',
          'Er betreute die Gäste.',
        ],
        answer: 1,
        explanation: '[[war ich für die Geräusche zuständig]]: [[zuständig für]] يعني مسؤول عن.',
      ),
      ListeningQuestion(
        'Wie geht es weiter?',
        options: [
          'Er bekommt eine feste Stelle.',
          'Er wechselt das Studienfach.',
          'Er arbeitet dort in den Ferien gegen Geld.',
        ],
        answer: 2,
        explanation: '[[dann werde ich sogar bezahlt]]: يعود في العطلة، ويأخذ هذه المرّة أجراً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-02',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Frau, die Düfte sammelt',
    title: 'المرأة التي تجمع الروائح',
    lines: [
      DialogueLine(
        'Moderator',
        'Bei uns im Studio ist heute die Chemikerin Doktor Paula Winkler. Frau Winkler, Sie sammeln Gerüche. Wie kommt man auf so eine Idee?',
        'معنا اليوم في الاستوديو الكيميائية الدكتورة باولا فينكلر. سيدة فينكلر، أنت تجمعين الروائح. كيف تأتي فكرة كهذه؟',
      ),
      DialogueLine(
        'Dr. Winkler',
        'Durch einen alten Koffer. Ich habe ihn auf dem Dachboden geöffnet, und plötzlich roch es nach meinem Großvater, der seit zwanzig Jahren tot ist. In dem Moment habe ich begriffen, wie eng Geruch und Erinnerung zusammenhängen.',
        'بسبب حقيبة قديمة. فتحتها في العلّية، وفجأة شممت رائحة جدّي الذي مات منذ عشرين سنة. في تلك اللحظة فهمت كم ترتبط الرائحة بالذاكرة.',
      ),
      DialogueLine(
        'Moderator',
        'Und was machen Sie genau? Man kann einen Geruch ja schlecht in ein Regal stellen.',
        'وماذا تفعلين بالضبط؟ لا يمكن وضع رائحة على رفّ.',
      ),
      DialogueLine(
        'Dr. Winkler',
        'Doch, in gewisser Weise schon. Mit einem Gerät sauge ich die Luft ein und untersuche im Labor, aus welchen Stoffen sie besteht. Danach kann ich den Geruch künstlich herstellen, etwa den einer alten Druckerei.',
        'بلى، بشكل ما. أسحب الهواء بجهاز وأفحص في المختبر من أيّ موادّ يتكوّن. ثم أستطيع أن أصنع الرائحة صناعياً، مثل رائحة مطبعة قديمة.',
      ),
      DialogueLine(
        'Moderator',
        'Wer interessiert sich denn für so etwas? Die Parfümindustrie?',
        'ومن يهتمّ بمثل هذا؟ صناعة العطور؟',
      ),
      DialogueLine(
        'Dr. Winkler',
        'Die hat angefragt, aber ich habe abgelehnt. Ich arbeite lieber mit Museen und vor allem mit Pflegeheimen. Menschen mit Demenz, die kaum noch sprechen, erzählen auf einmal von ihrer Schulzeit, wenn sie Kreide riechen.',
        'سألتني، لكني رفضت. أفضّل العمل مع المتاحف وخاصة مع دور الرعاية. أشخاص مصابون بالخرف لا يكادون يتكلّمون يحكون فجأة عن أيام المدرسة عندما يشمّون الطباشير.',
      ),
      DialogueLine(
        'Moderator',
        'Gibt es einen Geruch, den Sie noch suchen?',
        'هل هناك رائحة ما زلت تبحثين عنها؟',
      ),
      DialogueLine(
        'Dr. Winkler',
        'Schnee, kurz bevor er fällt. Jeder kennt ihn, aber im Labor bleibt von der Probe leider nichts übrig.',
        'الثلج قبل أن يسقط بقليل. الجميع يعرف رائحته، لكن للأسف لا يبقى من العيّنة شيء في المختبر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie kam Frau Winkler auf ihre Idee?',
        options: [
          'Durch ihr Studium.',
          'Durch einen Fund auf dem Dachboden.',
          'Durch ein Gespräch mit dem Großvater.',
        ],
        answer: 1,
        explanation: '[[Ich habe ihn auf dem Dachboden geöffnet]]: فتحت حقيبة قديمة فذكّرتها الرائحة بجدّها.',
      ),
      ListeningQuestion(
        'Was macht sie im Labor?',
        options: [
          'Sie reinigt die Luft.',
          'Sie entwickelt neue Parfüms.',
          'Sie findet heraus, woraus ein Geruch besteht.',
        ],
        answer: 2,
        explanation: '[[aus welchen Stoffen sie besteht]]: تفحص موادّ الهواء، ثم تصنع الرائحة.',
      ),
      ListeningQuestion(
        'Warum arbeitet sie gern mit Pflegeheimen?',
        options: [
          'Weil Gerüche dort Erinnerungen wecken.',
          'Weil dort gut bezahlt wird.',
          'Weil dort neue Gerüche entstehen.',
        ],
        answer: 0,
        explanation: '[[erzählen auf einmal von ihrer Schulzeit]]: الرائحة توقظ ذكريات مرضى الخرف.',
      ),
      ListeningQuestion(
        'Was sagt sie über die Parfümindustrie?',
        options: [
          'Sie sucht dort Partner.',
          'Sie wollte nicht für sie arbeiten.',
          'Sie hat von ihr nie etwas gehört.',
        ],
        answer: 1,
        explanation: '[[Die hat angefragt, aber ich habe abgelehnt]]: طلبت منها الشركات ذلك فرفضت.',
      ),
      ListeningQuestion(
        'Welcher Geruch fehlt ihr noch?',
        options: ['Der einer Druckerei.', 'Der von Kreide.', 'Der von Schnee.'],
        answer: 2,
        explanation:
            '[[Schnee, kurz bevor er fällt]]: لا تبقى العيّنة في المختبر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-03',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Kein Internet im Café',
    title: 'نقاش: مقهى بلا إنترنت',
    lines: [
      DialogueLine(
        'Frau Sauer',
        'Mein Name ist Ines Sauer, und in meinem Café gibt es seit einem Jahr kein Internet mehr. Seitdem reden die Gäste wieder miteinander, statt auf ihre Laptops zu starren.',
        'اسمي إينيس زاور، ولم يعد في مقهاي إنترنت منذ سنة. ومنذ ذلك الوقت عاد الزبائن يتحدّثون معاً بدل التحديق في حواسيبهم.',
      ),
      DialogueLine(
        'Herr Demir',
        'Murat Demir, ich bin selbstständiger Grafiker. Für Leute wie mich ist ein Café das Büro. Ich bestelle vier Kaffee am Tag und sitze ruhig in der Ecke. Was stört daran?',
        'مراد دمير، أنا مصمّم مستقلّ. المقهى بالنسبة إلى أمثالي هو المكتب. أطلب أربع قهوات في اليوم وأجلس بهدوء في الزاوية. ما المزعج في ذلك؟',
      ),
      DialogueLine(
        'Frau Sauer',
        'Vier Kaffee sind die Ausnahme. Viele saßen fünf Stunden vor einem einzigen Tee und belegten einen Tisch für vier Personen. Davon kann ich keine Miete bezahlen.',
        'أربع قهوات استثناء. كثيرون كانوا يجلسون خمس ساعات أمام كوب شاي واحد ويشغلون طاولة لأربعة أشخاص. بهذا لا أستطيع أن أدفع الإيجار.',
      ),
      DialogueLine(
        'Herr Demir',
        'Das verstehe ich, so etwas ist rücksichtslos. Aber dann sollte man lieber einen Mindestpreis pro Stunde verlangen, als alle gleich zu bestrafen.',
        'أفهم ذلك، هذا تصرّف بلا مراعاة. لكن الأفضل عندها أن يُطلب حدّ أدنى للسعر في الساعة بدل معاقبة الجميع بالتساوي.',
      ),
      DialogueLine(
        'Frau Sauer',
        'Ich sehe das nicht als Strafe. Nachmittags kommen jetzt Familien und ältere Leute, die sich früher gar nicht hereingetraut haben. Der Umsatz ist sogar gestiegen.',
        'لا أرى ذلك عقاباً. يأتي الآن بعد الظهر عائلات وكبار في السنّ لم يكونوا يجرؤون على الدخول. بل إن المبيعات ارتفعت.',
      ),
      DialogueLine(
        'Herr Demir',
        'Das freut mich für Sie. Trotzdem brauchen wir Orte, an denen man arbeiten kann, ohne allein zu sein. Zu Hause fällt mir nach drei Tagen die Decke auf den Kopf.',
        'يسعدني ذلك من أجلك. ومع ذلك نحتاج إلى أماكن نعمل فيها دون أن نكون وحدنا. في البيت أختنق من الوحدة بعد ثلاثة أيام.',
      ),
      DialogueLine(
        'Frau Sauer',
        'Einsamkeit ist wirklich ein Problem, da haben Sie recht. Vielleicht wäre ein eigener Raum für Arbeitende eine Lösung, getrennt vom Café.',
        'الوحدة مشكلة حقيقية، أنت محقّ. ربما تكون قاعة خاصة بمن يعملون حلاً، منفصلة عن المقهى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Ohne Internet unterhalten sich die Gäste mehr.“',
        options: ['Frau Sauer', 'Herr Demir', 'Beide'],
        answer: 0,
        explanation: '[[Seitdem reden die Gäste wieder miteinander]]: تقول ذلك صاحبة المقهى.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Stundenlang für ein Getränk zu bleiben, ist nicht in Ordnung.“',
        options: ['Frau Sauer', 'Herr Demir', 'Beide'],
        answer: 2,
        explanation: '[[Davon kann ich keine Miete bezahlen … so etwas ist rücksichtslos]]: هي تشتكي من ذلك، وهو يوافقها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man könnte Geld für die Zeit im Café verlangen.“',
        options: ['Frau Sauer', 'Herr Demir', 'Beide'],
        answer: 1,
        explanation: '[[einen Mindestpreis pro Stunde verlangen]]: هذا اقتراح السيد دمير بدل المنع.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Seit der Änderung wird mehr verdient.“',
        options: ['Frau Sauer', 'Herr Demir', 'Beide'],
        answer: 0,
        explanation:
            '[[Der Umsatz ist sogar gestiegen]]: [[Umsatz]] هو مجموع المبيعات.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Allein zu Hause zu arbeiten, ist schwierig.“',
        options: ['Frau Sauer', 'Herr Demir', 'Beide'],
        answer: 1,
        explanation: '[[fällt mir nach drei Tagen die Decke auf den Kopf]]: يعني: لا أتحمّل البقاء في البيت وحدي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-04',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Warum wir Dinge aufschieben',
    title: 'محاضرة: لماذا نؤجّل الأشياء',
    lines: [
      DialogueLine(
        'Referent',
        'Guten Abend! Hand aufs Herz: Wer von Ihnen hat diese Woche die Küche geputzt, obwohl eigentlich die Steuererklärung auf dem Tisch lag?',
        'مساء الخير! بصراحة: من منكم نظّف المطبخ هذا الأسبوع مع أن الإقرار الضريبي كان ينتظر على الطاولة؟',
      ),
      DialogueLine(
        'Referent',
        'Lange dachte man, solche Menschen seien einfach faul. Das stimmt nicht. Wer aufschiebt, ist oft sehr fleißig, nur eben mit den falschen Dingen.',
        'ظنّ الناس طويلاً أن هؤلاء كسالى ببساطة. هذا غير صحيح. من يؤجّل يكون غالباً مجتهداً جداً، لكن في الأشياء الخاطئة.',
      ),
      DialogueLine(
        'Referent',
        'Dahinter steckt meistens ein unangenehmes Gefühl: die Angst, nicht gut genug zu sein, oder schlicht Langeweile. Indem wir die Aufgabe vermeiden, fühlen wir uns für einen Moment besser.',
        'وراء ذلك غالباً شعور مزعج: الخوف من ألّا نكون جيدين بما يكفي، أو الملل فقط. عندما نتجنّب المهمّة نشعر بتحسّن للحظة.',
      ),
      DialogueLine(
        'Referent',
        'Leider hält diese Erleichterung nicht lange an. Am Abend kommt das schlechte Gewissen, und am nächsten Morgen erscheint die Aufgabe noch größer als vorher.',
        'للأسف لا تدوم هذه الراحة طويلاً. في المساء يأتي تأنيب الضمير، وفي الصباح التالي تبدو المهمّة أكبر من قبل.',
      ),
      DialogueLine(
        'Referent',
        'Was hilft? Am besten funktioniert ein lächerlich kleiner Anfang. Nehmen Sie sich nicht vor, den ganzen Bericht zu schreiben, sondern nur die Überschrift. Fünf Minuten genügen, denn das Schwierigste ist der Start.',
        'ما الذي يساعد؟ أفضل شيء بداية صغيرة إلى حدّ مضحك. لا تنووا كتابة التقرير كلّه بل العنوان فقط. خمس دقائق تكفي، فالأصعب هو البداية.',
      ),
      DialogueLine(
        'Referent',
        'Wenig bringt es dagegen, sich zu beschimpfen. In einer Untersuchung mit Studierenden lernten diejenigen früher für die nächste Prüfung, die sich ihr Aufschieben verziehen hatten.',
        'أما لوم النفس بقسوة فلا يفيد كثيراً. في دراسة على طلاب بدأ الذين سامحوا أنفسهم على التأجيل بالمذاكرة أبكر للامتحان التالي.',
      ),
      DialogueLine(
        'Referent',
        'Falls Sie jetzt nach Hause gehen und die Küche putzen, ist das übrigens auch in Ordnung. Aber stellen Sie sich vorher einen Wecker!',
        'وإذا عدتم الآن إلى البيت ونظّفتم المطبخ فلا بأس أيضاً. لكن اضبطوا المنبّه قبل ذلك!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt der Referent über Menschen, die Dinge aufschieben?',
        options: [
          'Sie arbeiten zu wenig.',
          'Sie sind oft durchaus fleißig.',
          'Sie putzen besonders gern.',
        ],
        answer: 1,
        explanation: '[[ist oft sehr fleißig]]: لكن في الأشياء الخاطئة.',
      ),
      ListeningQuestion(
        'Warum vermeidet man eine Aufgabe?',
        options: [
          'Um ein schlechtes Gefühl loszuwerden.',
          'Um mehr Zeit für andere zu haben.',
          'Um sie später besser zu machen.',
        ],
        answer: 0,
        explanation: '[[fühlen wir uns für einen Moment besser]]: تجنّب المهمّة يخفّف الخوف أو الملل مؤقّتاً.',
      ),
      ListeningQuestion(
        'Was passiert am nächsten Tag?',
        options: [
          'Man hat neue Ideen.',
          'Man vergisst die Aufgabe.',
          'Die Aufgabe wirkt schwerer.',
        ],
        answer: 2,
        explanation: '[[erscheint die Aufgabe noch größer als vorher]]: لأن الراحة لا تدوم.',
      ),
      ListeningQuestion(
        'Was empfiehlt der Referent?',
        options: [
          'Alles an einem Tag zu erledigen.',
          'Mit einem winzigen Schritt anzufangen.',
          'Sich für jede Aufgabe zu belohnen.',
        ],
        answer: 1,
        explanation:
            '[[ein lächerlich kleiner Anfang]]: مثلاً كتابة العنوان فقط.',
      ),
      ListeningQuestion(
        'Was zeigte die Untersuchung?',
        options: [
          'Wer sich verzeiht, beginnt früher.',
          'Strenge führt zu besseren Noten.',
          'Studierende schieben selten etwas auf.',
        ],
        answer: 0,
        explanation: '[[die sich ihr Aufschieben verziehen hatten]]: هؤلاء بدؤوا المذاكرة أبكر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-05',
    levelCode: 'B2',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Kurz berichtet: Der Dieb mit dem Schlüssel',
    title: 'خبر قصير: لصّ معه مفتاح',
    lines: [
      DialogueLine(
        'Sprecherin',
        'Und nun zu einer Meldung, die unsere Redaktion heute Morgen erheitert hat. In Göttingen ist gestern ein Einbrecher an seiner eigenen Gründlichkeit gescheitert.',
        'والآن إلى خبر أضحك فريق التحرير هذا الصباح. في غوتنغن فشل أمس لصّ بسبب دقّته الزائدة.',
      ),
      DialogueLine(
        'Sprecherin',
        'Der Mann war am Nachmittag mit einem gefundenen Schlüssel in eine Wohnung gelangt, deren Besitzer verreist war. Er packte Schmuck und einen Computer ein und wollte gerade gehen.',
        'كان الرجل قد دخل بعد الظهر بمفتاح وجده إلى شقّة صاحبها مسافر. وضع المجوهرات وحاسوباً في حقيبة وأراد أن يغادر.',
      ),
      DialogueLine(
        'Sprecherin',
        'Da er offenbar keine Spuren hinterlassen wollte, begann er, Türgriffe und Schränke sorgfältig abzuwischen. Dabei löste er versehentlich den Rauchmelder von der Decke, der sofort laut piepte.',
        'ولأنه كان يريد على ما يبدو ألّا يترك أثراً، أخذ يمسح مقابض الأبواب والخزائن بعناية. وأثناء ذلك أسقط دون قصد جهاز إنذار الدخان من السقف فأخذ يصفّر بصوت عالٍ.',
      ),
      DialogueLine(
        'Sprecherin',
        'Eine Nachbarin hörte das Geräusch und rief nicht die Polizei, sondern die Feuerwehr. Als diese die Tür öffnete, stand der Mann mit einem Lappen in der Hand im Flur und behauptete, er sei die Putzhilfe.',
        'سمعت جارة الصوت فلم تتّصل بالشرطة بل بالإطفاء. وعندما فتح رجال الإطفاء الباب كان الرجل في الممرّ وفي يده خرقة، وادّعى أنه عامل التنظيف.',
      ),
      DialogueLine(
        'Sprecherin',
        'Beinahe hätte man ihm geglaubt. Allerdings ragte aus seinem Rucksack eine silberne Teekanne. Verletzt wurde niemand, und die Wohnung soll laut Feuerwehr außergewöhnlich sauber gewesen sein.',
        'كادوا يصدّقونه. لكن إبريق شاي فضّياً كان يظهر من حقيبته. لم يُصب أحد، وتقول فرقة الإطفاء إن الشقّة كانت نظيفة بشكل غير عادي.',
      ),
    ],
    questions: [
      ListeningQuestion.trueFalse(
        'Der Mann hat die Wohnungstür aufgebrochen.',
        correct: false,
        explanation: '[[mit einem gefundenen Schlüssel in eine Wohnung gelangt]]: دخل بمفتاح، فلم يكسر الباب.',
      ),
      ListeningQuestion(
        'Warum wurde er entdeckt?',
        options: [
          'Der Besitzer kam zurück.',
          'Ein Alarm ging los.',
          'Er machte Licht an.',
        ],
        answer: 1,
        explanation: '[[der sofort laut piepte]]: صوت جهاز إنذار الدخان.',
      ),
      ListeningQuestion.trueFalse(
        'Die Nachbarin hat zuerst die Polizei angerufen.',
        correct: false,
        explanation:
            '[[nicht die Polizei, sondern die Feuerwehr]]: اتّصلت بالإطفاء.',
      ),
      ListeningQuestion(
        'Was hat ihn verraten?',
        options: [
          'Sein Ausweis.',
          'Ein nasser Boden.',
          'Ein Gegenstand in seinem Rucksack.',
        ],
        answer: 2,
        explanation: '[[ragte aus seinem Rucksack eine silberne Teekanne]]: إبريق مسروق ظهر من الحقيبة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-06',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Ein Jahr auf einer Forschungsstation',
    title: 'سنة في محطّة أبحاث',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Voigt, Sie waren vierzehn Monate als Koch auf einer Station in der Antarktis. Mit wie vielen Menschen haben Sie dort gelebt?',
        'سيد فويغت، عملت أربعة عشر شهراً طبّاخاً في محطّة في القطب الجنوبي. مع كم شخصاً عشت هناك؟',
      ),
      DialogueLine(
        'Herr Voigt',
        'Im Sommer waren wir ungefähr fünfzig, im Winter nur noch neun. Neun Personen, die sich neun Monate lang nicht aus dem Weg gehen können, weil draußen minus vierzig Grad sind.',
        'في الصيف كنّا حوالي خمسين، وفي الشتاء تسعة فقط. تسعة أشخاص لا يستطيعون تجنّب بعضهم تسعة أشهر لأن الحرارة في الخارج أربعون تحت الصفر.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was war schwieriger, die Kälte oder die Kollegen?',
        'ما الذي كان أصعب، البرد أم الزملاء؟',
      ),
      DialogueLine(
        'Herr Voigt',
        'Weder noch. Am schlimmsten war die Dunkelheit. Über zwei Monate geht die Sonne überhaupt nicht auf. Man schläft schlecht, wird vergesslich und streitet über Kleinigkeiten, zum Beispiel darüber, wer den Löffel nicht abgewaschen hat.',
        'لا هذا ولا ذاك. الأسوأ كان الظلام. أكثر من شهرين لا تشرق الشمس إطلاقاً. ننام نوماً سيّئاً وننسى كثيراً ونتشاجر على أشياء تافهة، مثل من لم يغسل الملعقة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Welche Rolle spielt da das Essen?',
        'وما دور الطعام في ذلك؟',
      ),
      DialogueLine(
        'Herr Voigt',
        'Eine riesige! Frisches Gemüse kommt nur einmal im Jahr mit dem Schiff. Deshalb habe ich jeden Samstag gemeinsam mit einem Kollegen ein Gericht aus dessen Kindheit gekocht. An diesen Abenden war die Stimmung immer am besten.',
        'دور كبير جداً! الخضار الطازجة تأتي مرّة واحدة في السنة بالسفينة. لذلك كنت أطبخ كل سبت مع زميل أكلة من طفولته. في تلك الأمسيات كان المزاج دائماً في أحسن حال.',
      ),
      DialogueLine(
        'Moderatorin',
        'Würden Sie noch einmal fahren?',
        'هل تعود إلى هناك مرّة أخرى؟',
      ),
      DialogueLine(
        'Herr Voigt',
        'Sofort, wenn meine Tochter nicht wäre. Sie hat mir am Flughafen gesagt, sie habe mich fast nicht erkannt. Das hat mir gereicht.',
        'فوراً، لولا ابنتي. قالت لي في المطار إنها كادت لا تعرفني. كفاني ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie viele Personen lebten im Winter auf der Station?',
        options: ['Neun.', 'Vierzehn.', 'Fünfzig.'],
        answer: 0,
        explanation: '[[im Winter nur noch neun]]: خمسون كان العدد في الصيف.',
      ),
      ListeningQuestion(
        'Was belastete Herrn Voigt am meisten?',
        options: [
          'Die niedrigen Temperaturen.',
          'Der Streit mit Kollegen.',
          'Das fehlende Sonnenlicht.',
        ],
        answer: 2,
        explanation:
            '[[Am schlimmsten war die Dunkelheit]]: لا البرد ولا الزملاء.',
      ),
      ListeningQuestion(
        'Worüber wurde zum Beispiel gestritten?',
        options: [
          'Über schmutziges Geschirr.',
          'Über den Speiseplan.',
          'Über die Heizung.',
        ],
        answer: 0,
        explanation: '[[wer den Löffel nicht abgewaschen hat]]: أشياء تافهة.',
      ),
      ListeningQuestion(
        'Was machte er samstags?',
        options: [
          'Er holte Gemüse vom Schiff.',
          'Er kochte mit jemandem ein Essen aus dessen Kindheit.',
          'Er lud die anderen Stationen ein.',
        ],
        answer: 1,
        explanation: '[[ein Gericht aus dessen Kindheit gekocht]]: مع زميل مختلف كل مرّة.',
      ),
      ListeningQuestion(
        'Warum fährt er nicht wieder?',
        options: [
          'Er ist zu alt.',
          'Die Arbeit war schlecht bezahlt.',
          'Er möchte bei seiner Tochter sein.',
        ],
        answer: 2,
        explanation: '[[Sofort, wenn meine Tochter nicht wäre]]: كادت ابنته لا تعرفه بعد الغياب.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-07',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Die Sprache der Bäume',
    title: 'محاضرة: لغة الأشجار',
    lines: [
      DialogueLine(
        'Forstwissenschaftlerin',
        'Meine Damen und Herren, ein Wald ist ruhiger als eine Stadt, aber er ist keineswegs stumm. Bäume tauschen ständig Informationen aus, nur eben ohne Worte.',
        'سيداتي سادتي، الغابة أهدأ من المدينة، لكنها ليست صامتة أبداً. الأشجار تتبادل المعلومات باستمرار، لكن بلا كلمات.',
      ),
      DialogueLine(
        'Forstwissenschaftlerin',
        'Wird ein Baum von Insekten angegriffen, gibt er bestimmte Duftstoffe ab. Nachbarbäume nehmen sie wahr und bilden daraufhin Bitterstoffe in ihren Blättern, noch bevor das erste Insekt bei ihnen ankommt.',
        'إذا هاجمت الحشرات شجرة أطلقت موادّ عطرية معيّنة. تلتقطها الأشجار المجاورة فتكوّن موادّ مُرّة في أوراقها قبل أن تصلها أول حشرة.',
      ),
      DialogueLine(
        'Forstwissenschaftlerin',
        'Noch spannender ist, was unter der Erde geschieht. Die Wurzeln sind über feine Pilzfäden miteinander verbunden. Die Pilze erhalten Zucker und liefern den Bäumen dafür Wasser und Nährstoffe.',
        'والأكثر إثارة ما يحدث تحت الأرض. الجذور مرتبطة ببعضها عبر خيوط فطرية دقيقة. تحصل الفطريات على السكّر وتعطي الأشجار مقابل ذلك الماء والغذاء.',
      ),
      DialogueLine(
        'Forstwissenschaftlerin',
        'Manche Autoren schreiben, alte Bäume würden ihre Kinder füttern wie eine Mutter. Das klingt rührend, ist wissenschaftlich aber umstritten. Ein Austausch von Stoffen ist nachgewiesen, eine Absicht dagegen nicht.',
        'يكتب بعض المؤلّفين أن الأشجار القديمة تطعم صغارها كالأمّ. هذا مؤثّر، لكنه محلّ خلاف علمياً. تبادل الموادّ مثبت، أما القصد فلا.',
      ),
      DialogueLine(
        'Forstwissenschaftlerin',
        'Für die Praxis bedeutet das trotzdem viel. Fahren schwere Maschinen durch den Wald, wird der Boden so fest, dass dieses Netz zerreißt. Es kann Jahrzehnte dauern, bis es sich erholt.',
        'ومع ذلك يعني هذا الكثير عملياً. إذا سارت آلات ثقيلة في الغابة صارت التربة صلبة إلى حدّ أن هذه الشبكة تتمزّق. وقد يستغرق تعافيها عقوداً.',
      ),
      DialogueLine(
        'Forstwissenschaftlerin',
        'In unserem Versuchswald ziehen deshalb wieder Pferde die Stämme heraus. Das ist langsamer und teurer, doch nach fünf Jahren wachsen dort deutlich mehr junge Bäume als auf der Fläche nebenan.',
        'لذلك عادت الخيول في غابتنا التجريبية تجرّ الجذوع. هذا أبطأ وأغلى، لكن بعد خمس سنوات تنمو هناك أشجار صغيرة أكثر بوضوح ممّا في المساحة المجاورة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschieht, wenn Insekten einen Baum angreifen?',
        options: [
          'Er verliert seine Blätter.',
          'Er lockt andere Insekten an.',
          'Andere Bäume schützen sich rechtzeitig.',
        ],
        answer: 2,
        explanation: '[[noch bevor das erste Insekt bei ihnen ankommt]]: الروائح تنذر الأشجار المجاورة.',
      ),
      ListeningQuestion(
        'Was bekommen die Pilze von den Bäumen?',
        options: ['Zucker.', 'Wasser.', 'Licht.'],
        answer: 0,
        explanation:
            '[[Die Pilze erhalten Zucker]]: والماء تعطيه الفطريات للأشجار.',
      ),
      ListeningQuestion(
        'Wie beurteilt sie den Vergleich mit einer Mutter?',
        options: [
          'Er ist bewiesen.',
          'Er ist wissenschaftlich nicht gesichert.',
          'Er ist völlig frei erfunden.',
        ],
        answer: 1,
        explanation: '[[ist wissenschaftlich aber umstritten]]: التبادل مثبت، لكن ليس القصد.',
      ),
      ListeningQuestion(
        'Warum sind schwere Maschinen ein Problem?',
        options: [
          'Sie sind zu laut für die Tiere.',
          'Sie beschädigen die Rinde.',
          'Sie zerstören die Verbindung im Boden.',
        ],
        answer: 2,
        explanation:
            '[[dass dieses Netz zerreißt]]: شبكة الفطريات في التربة المضغوطة.',
      ),
      ListeningQuestion(
        'Was zeigt der Versuch mit den Pferden?',
        options: [
          'Er spart Geld.',
          'Es wachsen mehr junge Bäume nach.',
          'Er geht schneller als mit Maschinen.',
        ],
        answer: 1,
        explanation: '[[wachsen dort deutlich mehr junge Bäume]]: مع أن الطريقة أبطأ وأغلى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-08',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Die Wohnung mit dem Haken',
    title: 'الشقّة التي فيها عيب',
    lines: [
      DialogueLine(
        'Nora',
        'Emil, ich habe endlich eine Wohnung gefunden! Drei Zimmer, Balkon, mitten im Zentrum, und sie kostet weniger als meine jetzige.',
        'إميل، وجدت أخيراً شقّة! ثلاث غرف وشرفة في وسط المدينة تماماً، وهي أرخص من شقّتي الحالية.',
      ),
      DialogueLine(
        'Emil',
        'Das klingt zu schön, um wahr zu sein. Wo ist der Haken?',
        'هذا أجمل من أن يكون حقيقياً. أين العيب؟',
      ),
      DialogueLine(
        'Nora',
        'Na ja, unten im Haus ist eine Bäckerei. Um drei Uhr nachts fangen sie dort an zu arbeiten, und die Maschinen hört man bis in den dritten Stock.',
        'حسناً، في أسفل العمارة مخبز. يبدؤون العمل في الثالثة ليلاً، ويُسمع صوت الآلات حتى الطابق الثالث.',
      ),
      DialogueLine(
        'Emil',
        'Und das willst du dir antun? Du wachst doch schon auf, wenn der Nachbar seine Schlüssel fallen lässt.',
        'وتريدين أن تتحمّلي ذلك؟ أنت تستيقظين إذا أسقط الجار مفاتيحه.',
      ),
      DialogueLine(
        'Nora',
        'Ich arbeite ab Januar aber sowieso im Nachtdienst. Wenn die Bäcker anfangen, bin ich in der Klinik, und wenn ich nach Hause komme, ist unten Ruhe.',
        'لكني سأعمل من يناير في المناوبة الليلية على كل حال. عندما يبدأ الخبّازون أكون في المستشفى، وعندما أعود يكون الهدوء في الأسفل.',
      ),
      DialogueLine(
        'Emil',
        'Daran habe ich nicht gedacht. Trotzdem würde ich den Vertrag erst einmal prüfen lassen. Mein Bruder ist beim Mieterverein, der schaut ihn sich bestimmt kostenlos an.',
        'لم أفكّر في ذلك. ومع ذلك كنت سأعرض العقد على من يراجعه أولاً. أخي في جمعية المستأجرين، وسينظر فيه بالتأكيد مجاناً.',
      ),
      DialogueLine(
        'Nora',
        'Gute Idee. Ich muss mich allerdings bis Freitag entscheiden, sonst bekommt sie jemand anders.',
        'فكرة جيدة. لكن عليّ أن أقرّر حتى الجمعة، وإلا أخذها شخص آخر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welchen Nachteil hat die Wohnung?',
        options: [
          'Sie ist teurer als die alte.',
          'Nachts ist es dort laut.',
          'Sie liegt weit draußen.',
        ],
        answer: 1,
        explanation: '[[die Maschinen hört man bis in den dritten Stock]]: المخبز يعمل من الثالثة ليلاً.',
      ),
      ListeningQuestion(
        'Warum ist das für Nora kein Problem?',
        options: [
          'Sie arbeitet dann selbst.',
          'Sie schläft sehr fest.',
          'Sie zieht nur kurz dort ein.',
        ],
        answer: 0,
        explanation: '[[arbeite ab Januar aber sowieso im Nachtdienst]]: تكون في المستشفى وقت الضجيج.',
      ),
      ListeningQuestion(
        'Was rät Emil?',
        options: [
          'Weiter zu suchen.',
          'Mit den Bäckern zu reden.',
          'Den Vertrag kontrollieren zu lassen.',
        ],
        answer: 2,
        explanation: '[[den Vertrag erst einmal prüfen lassen]]: أخوه في جمعية المستأجرين.',
      ),
      ListeningQuestion.trueFalse(
        'Nora hat noch einen Monat Zeit, sich zu entscheiden.',
        correct: false,
        explanation: '[[bis Freitag entscheiden]]: لديها أيام فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-09',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Der Richter und die Jugendlichen',
    title: 'القاضي والشباب',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Unser Gast ist Jugendrichter. Herr Aydin, Sie haben einmal einen Jungen verurteilt, ein Buch zu lesen. War das ein Scherz?',
        'ضيفنا قاضي أحداث. سيد آيدن، حكمت مرّة على فتى بأن يقرأ كتاباً. هل كان ذلك مزاحاً؟',
      ),
      DialogueLine(
        'Herr Aydin',
        'Nein, das war mir ernst. Er hatte einen Mitschüler im Netz beleidigt. Also musste er einen Roman über genau dieses Thema lesen und mir danach erklären, wie sich die Hauptfigur fühlt.',
        'لا، كنت جادّاً. كان قد أهان زميلاً على الشبكة، فكان عليه أن يقرأ رواية عن هذا الموضوع بالضبط ثم يشرح لي كيف يشعر البطل.',
      ),
      DialogueLine('Moderatorin', 'Hat es gewirkt?', 'وهل نجح ذلك؟'),
      DialogueLine(
        'Herr Aydin',
        'In seinem Fall ja. Er hat sich ohne Aufforderung entschuldigt. Aber ich will nichts schönreden: Bei etwa jedem Dritten hilft so etwas leider gar nicht.',
        'في حالته نعم. اعتذر دون أن يُطلب منه. لكني لا أريد تجميل الأمر: عند ثلثهم تقريباً لا يفيد هذا للأسف إطلاقاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Kritiker sagen, Sie seien zu weich.',
        'يقول المنتقدون إنك متساهل أكثر من اللازم.',
      ),
      DialogueLine(
        'Herr Aydin',
        'Wer das sagt, sollte einen Tag in meinem Saal verbringen. Bei schwerer Gewalt spreche ich selbstverständlich Haftstrafen aus. Doch ein Fünfzehnjähriger, der ein Fahrrad gestohlen hat, lernt im Gefängnis vor allem, wie man Autos stiehlt.',
        'من يقول ذلك عليه أن يقضي يوماً في قاعتي. في حالات العنف الشديد أحكم بالسجن بالطبع. لكن ابن الخامسة عشرة الذي سرق درّاجة يتعلّم في السجن قبل كل شيء كيف تُسرق السيارات.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was wünschen Sie sich von der Politik?',
        'وماذا تتمنّى من السياسة؟',
      ),
      DialogueLine(
        'Herr Aydin',
        'Keine neuen Gesetze, sondern mehr Sozialarbeiter. Zwischen der Tat und dem Urteil vergeht oft ein halbes Jahr. Bis dahin hat der Jugendliche fast vergessen, worum es ging.',
        'لا قوانين جديدة، بل مزيداً من العاملين الاجتماعيين. بين الفعل والحكم يمرّ غالباً نصف سنة. وحتى ذلك الحين يكون الشابّ قد كاد ينسى ما الأمر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum musste der Junge ein Buch lesen?',
        options: [
          'Er war schlecht in der Schule.',
          'Er hatte ein Buch gestohlen.',
          'Er hatte jemanden im Internet verletzt.',
        ],
        answer: 2,
        explanation: '[[einen Mitschüler im Netz beleidigt]]: والرواية كانت عن هذا الموضوع.',
      ),
      ListeningQuestion(
        'Wie erfolgreich sind solche Strafen?',
        options: [
          'Sie helfen nicht allen.',
          'Sie helfen fast nie.',
          'Sie helfen immer.',
        ],
        answer: 0,
        explanation: '[[Bei etwa jedem Dritten hilft so etwas leider gar nicht]]: أي أنها لا تفيد ثلث الشباب تقريباً.',
      ),
      ListeningQuestion(
        'Wann schickt er Jugendliche ins Gefängnis?',
        options: [
          'Bei jedem Diebstahl.',
          'Bei schweren Gewalttaten.',
          'Überhaupt nicht.',
        ],
        answer: 1,
        explanation: '[[Bei schwerer Gewalt spreche ich selbstverständlich Haftstrafen aus]]: [[Haftstrafe]] هي عقوبة السجن.',
      ),
      ListeningQuestion(
        'Was befürchtet er bei Haft für kleine Diebstähle?',
        options: [
          'Hohe Kosten.',
          'Streit mit den Eltern.',
          'Dass Jugendliche dort Schlimmeres lernen.',
        ],
        answer: 2,
        explanation: '[[lernt im Gefängnis vor allem, wie man Autos stiehlt]]: يتعلّم هناك جرائم أكبر.',
      ),
      ListeningQuestion(
        'Was kritisiert er?',
        options: [
          'Die Verfahren dauern zu lange.',
          'Es gibt zu wenige Gesetze.',
          'Es gibt zu viele Sozialarbeiter.',
        ],
        answer: 0,
        explanation: '[[Zwischen der Tat und dem Urteil vergeht oft ein halbes Jahr]]: لذلك ينسى الشابّ سبب المحاكمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-10',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Noten in der Grundschule',
    title: 'نقاش: العلامات في المدرسة الابتدائية',
    lines: [
      DialogueLine(
        'Frau Reuter',
        'Ich heiße Silke Reuter und unterrichte seit zwanzig Jahren an einer Grundschule. Eine Zahl sagt einem Kind nicht, was es besser machen kann. Deshalb schreibe ich lieber kurze Texte.',
        'اسمي زيلكه رويتر وأدرّس منذ عشرين سنة في مدرسة ابتدائية. الرقم لا يقول للطفل ماذا يستطيع أن يحسّن. لذلك أفضّل كتابة نصوص قصيرة.',
      ),
      DialogueLine(
        'Herr Pohl',
        'Jens Pohl, Vater von drei Kindern. Diese Texte kenne ich. „Lina bemüht sich zunehmend“ – was soll das heißen? Bei einer Drei weiß ich wenigstens, woran ich bin.',
        'ينس بول، أب لثلاثة أطفال. أعرف هذه النصوص. «لينا تجتهد أكثر فأكثر»، ماذا يعني هذا؟ مع علامة 3 أعرف على الأقل أين نحن.',
      ),
      DialogueLine(
        'Frau Reuter',
        'Da muss ich Ihnen zustimmen, manche Formulierungen versteht kein Mensch. Ein guter Bericht muss klar sein, sonst nützt er niemandem.',
        'هنا يجب أن أوافقك، بعض العبارات لا يفهمها أحد. التقرير الجيد يجب أن يكون واضحاً، وإلا فلا يفيد أحداً.',
      ),
      DialogueLine(
        'Herr Pohl',
        'Eben. Außerdem wollen Kinder sich vergleichen. Mein Sohn rennt um die Wette, seit er laufen kann. Warum soll das beim Rechnen plötzlich schädlich sein?',
        'بالضبط. ثم إن الأطفال يريدون أن يقارنوا أنفسهم. ابني يتسابق منذ تعلّم المشي. لماذا يصير ذلك فجأة ضارّاً في الحساب؟',
      ),
      DialogueLine(
        'Frau Reuter',
        'Weil immer dieselben verlieren. Ich habe Achtjährige erlebt, die vor jedem Test Bauchschmerzen hatten. Wer so früh aufgibt, holt das später kaum auf.',
        'لأن الخاسرين هم أنفسهم دائماً. رأيت أطفالاً في الثامنة يؤلمهم بطنهم قبل كل اختبار. من يستسلم مبكراً هكذا يصعب أن يعوّض لاحقاً.',
      ),
      DialogueLine(
        'Herr Pohl',
        'Druck mit acht Jahren will ich auch nicht. Aber in der vierten Klasse wird entschieden, auf welche Schule das Kind geht. Dann kommt die Note doch, nur eben als Schock.',
        'ضغط في سنّ الثامنة لا أريده أنا أيضاً. لكن في الصفّ الرابع يتقرّر إلى أيّ مدرسة يذهب الطفل. عندها تأتي العلامة على كل حال، لكن كصدمة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Kinder erfahren durch eine Zahl nicht, wie sie sich verbessern können.“',
        options: ['Frau Reuter', 'Herr Pohl', 'Beide'],
        answer: 0,
        explanation: '[[Eine Zahl sagt einem Kind nicht, was es besser machen kann]]: لذلك تفضّل المعلّمة النصوص.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Schriftliche Beurteilungen sind oft unverständlich.“',
        options: ['Frau Reuter', 'Herr Pohl', 'Beide'],
        answer: 2,
        explanation: '[[was soll das heißen … manche Formulierungen versteht kein Mensch]]: هو يشتكي، وهي توافقه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Kinder messen sich gern mit anderen.“',
        options: ['Frau Reuter', 'Herr Pohl', 'Beide'],
        answer: 1,
        explanation:
            '[[wollen Kinder sich vergleichen]]: يعطي ابنه مثالاً على ذلك.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Frühe Misserfolge haben lange Folgen.“',
        options: ['Frau Reuter', 'Herr Pohl', 'Beide'],
        answer: 0,
        explanation: '[[Wer so früh aufgibt, holt das später kaum auf]]: [[aufholen]] يعني عوّض ما فات.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Kleine Kinder sollten nicht unter Druck stehen.“',
        options: ['Frau Reuter', 'Herr Pohl', 'Beide'],
        answer: 2,
        explanation: '[[Druck mit acht Jahren will ich auch nicht … Bauchschmerzen]]: كلمة [[auch]] تدلّ على أنه يوافقها في هذه النقطة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-11',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Lärm macht krank',
    title: 'محاضرة: الضجيج يسبّب المرض',
    lines: [
      DialogueLine(
        'Ärztin',
        'Schließen Sie bitte für einen Moment die Augen. Was hören Sie? Die Lüftung, die Straßenbahn, vielleicht das Handy Ihres Nachbarn. Unser Ohr kennt keinen Feierabend.',
        'أغمضوا أعينكم لحظة من فضلكم. ماذا تسمعون؟ التهوية، الترام، وربما هاتف جاركم. أذننا لا تعرف وقت راحة.',
      ),
      DialogueLine(
        'Ärztin',
        'Das hat einen guten Grund: Früher warnte uns ein Geräusch in der Nacht vor Gefahr. Der Körper reagiert bis heute mit Stress, auch wenn draußen nur ein Lastwagen vorbeifährt und wir gar nicht aufwachen.',
        'لذلك سبب وجيه: كان الصوت في الليل قديماً ينذرنا بالخطر. وما زال الجسم حتى اليوم يستجيب بالتوتّر، حتى لو مرّت شاحنة فقط ولم نستيقظ أصلاً.',
      ),
      DialogueLine(
        'Ärztin',
        'Viele Patienten sagen mir: „Ich habe mich daran gewöhnt.“ Der Kopf vielleicht. Das Herz dagegen gewöhnt sich nicht. Der Blutdruck steigt bei jedem Zug, Nacht für Nacht.',
        'يقول لي مرضى كثيرون: «تعوّدت على ذلك». الرأس ربما. أما القلب فلا يتعوّد. يرتفع ضغط الدم مع كل قطار، ليلة بعد ليلة.',
      ),
      DialogueLine(
        'Ärztin',
        'Interessant ist, dass nicht nur die Lautstärke zählt. Ein tropfender Wasserhahn ist leise und kann uns trotzdem verrückt machen, während ein lauter Wasserfall als angenehm empfunden wird.',
        'المثير أن شدّة الصوت ليست وحدها المهمّة. الحنفية التي تقطر خافتة، ومع ذلك قد تجعلنا نجنّ، بينما يبدو الشلّال الصاخب لطيفاً.',
      ),
      DialogueLine(
        'Ärztin',
        'Entscheidend ist, ob wir das Geräusch beeinflussen können. Wer weiß, wann die Bauarbeiten aufhören, leidet nachweislich weniger als jemand, den niemand informiert hat.',
        'الحاسم هو هل نستطيع التأثير في الصوت. من يعرف متى تنتهي أشغال البناء يعاني، كما ثبت، أقلّ ممّن لم يخبره أحد.',
      ),
      DialogueLine(
        'Ärztin',
        'Mein Rat ist deshalb einfach: Schlafen Sie, wenn möglich, im ruhigsten Zimmer, auch wenn es das kleinste ist. Und reden Sie mit Ihren Nachbarn, bevor Sie sich ärgern.',
        'لذلك نصيحتي بسيطة: ناموا، إن أمكن، في أهدأ غرفة حتى لو كانت الأصغر. وتحدّثوا مع جيرانكم قبل أن تغضبوا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum reagiert der Körper nachts auf Geräusche?',
        options: [
          'Weil das Ohr nachts besser hört.',
          'Weil sie früher Gefahr bedeuteten.',
          'Weil wir zu leicht schlafen.',
        ],
        answer: 1,
        explanation: '[[warnte uns ein Geräusch in der Nacht vor Gefahr]]: والجسم ما زال يستجيب هكذا.',
      ),
      ListeningQuestion(
        'Was sagt sie über Menschen, die an Lärm gewöhnt sind?',
        options: [
          'Ihr Körper leidet trotzdem.',
          'Sie werden seltener krank.',
          'Sie hören schlechter.',
        ],
        answer: 0,
        explanation: '[[Das Herz dagegen gewöhnt sich nicht]]: يرتفع ضغط الدم مع كل قطار.',
      ),
      ListeningQuestion(
        'Wozu nennt sie den Wasserhahn?',
        options: [
          'Als Tipp zum Sparen.',
          'Als Beispiel für laute Geräusche.',
          'Als Beispiel für leise, aber störende Geräusche.',
        ],
        answer: 2,
        explanation: '[[ist leise und kann uns trotzdem verrückt machen]]: أي أن شدّة الصوت ليست كل شيء.',
      ),
      ListeningQuestion(
        'Wer leidet weniger unter Bauarbeiten?',
        options: [
          'Wer das Ende kennt.',
          'Wer tagsüber arbeitet.',
          'Wer sich beschwert.',
        ],
        answer: 0,
        explanation: '[[Wer weiß, wann die Bauarbeiten aufhören]]: المعرفة تخفّف التوتّر.',
      ),
      ListeningQuestion(
        'Welches Zimmer soll man zum Schlafen wählen?',
        options: ['Das größte.', 'Das leiseste.', 'Das kühlste.'],
        answer: 1,
        explanation: '[[im ruhigsten Zimmer, auch wenn es das kleinste ist]]: الهدوء أهمّ من المساحة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-12',
    levelCode: 'B2',
    kind: ListeningKind.message,
    plays: 1,
    titleGerman: 'Nachricht vom Veranstalter',
    title: 'رسالة من منظّم الحفل',
    lines: [
      DialogueLine(
        'Herr Brandes',
        'Guten Tag, Frau Khalil, hier ist Brandes vom Kulturzentrum Alte Mühle. Es geht um Ihren Auftritt am zwölften, und ich habe leider eine schlechte und zum Glück auch eine gute Nachricht.',
        'مرحباً سيدة خليل، معك براندس من المركز الثقافي «الطاحونة القديمة». الأمر يخصّ حفلك يوم الثاني عشر، ولديّ للأسف خبر سيّئ ولحسن الحظّ خبر جيد أيضاً.',
      ),
      DialogueLine(
        'Herr Brandes',
        'Beim Sturm am Wochenende ist Wasser in unseren großen Saal eingedrungen. Der Holzboden muss komplett erneuert werden, und das dauert mindestens sechs Wochen.',
        'في عاصفة نهاية الأسبوع دخل الماء إلى قاعتنا الكبيرة. يجب تجديد الأرضية الخشبية بالكامل، ويستغرق ذلك ستّة أسابيع على الأقلّ.',
      ),
      DialogueLine(
        'Herr Brandes',
        'Absagen möchte ich das Konzert auf keinen Fall, denn es sind schon über zweihundert Karten verkauft. Die Johanneskirche gleich nebenan wäre bereit, uns ihren Raum zu überlassen.',
        'لا أريد إلغاء الحفل بأيّ حال، فقد بيعت أكثر من مئتي تذكرة. وكنيسة يوهانس المجاورة مستعدّة لأن تضع قاعتها تحت تصرّفنا.',
      ),
      DialogueLine(
        'Herr Brandes',
        'Die Akustik dort ist wunderbar für Ihre Stimme, allerdings kaum für ein Schlagzeug geeignet. Könnten Sie sich vorstellen, an diesem Abend ein ruhigeres Programm zu spielen, vielleicht nur mit Klavier und Cello?',
        'الصدى هناك رائع لصوتك، لكنه لا يناسب الطبول إلا قليلاً. هل يمكنك أن تتخيّلي تقديم برنامج أهدأ ذلك المساء، ربما بالبيانو والتشيلو فقط؟',
      ),
      DialogueLine(
        'Herr Brandes',
        'An der Gage ändert sich selbstverständlich nichts. Sprechen Sie das bitte mit Ihren Musikern ab und geben Sie mir bis Mittwochabend Bescheid, weil dann die neuen Plakate gedruckt werden. Vielen Dank!',
        'الأجر لا يتغيّر بالطبع. ناقشي ذلك من فضلك مع موسيقييك وأخبريني حتى مساء الأربعاء، لأن الملصقات الجديدة تُطبع حينها. شكراً جزيلاً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kann das Konzert nicht im Saal stattfinden?',
        options: [
          'Er ist schon vergeben.',
          'Er ist beschädigt.',
          'Er ist zu klein.',
        ],
        answer: 1,
        explanation: '[[Der Holzboden muss komplett erneuert werden]]: دخل الماء إلى القاعة أثناء العاصفة.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Brandes möchte den Auftritt verschieben.',
        correct: false,
        explanation: '[[wäre bereit, uns ihren Raum zu überlassen]]: يريد نقل الحفل إلى الكنيسة في اليوم نفسه.',
      ),
      ListeningQuestion(
        'Worum bittet er Frau Khalil?',
        options: [
          'Auf einen Teil des Geldes zu verzichten.',
          'Mehr Karten zu verkaufen.',
          'Leisere Musik zu spielen.',
        ],
        answer: 2,
        explanation: '[[ein ruhigeres Programm zu spielen]]: لأن المكان لا يناسب الطبول.',
      ),
      ListeningQuestion.trueFalse(
        'Bis Mittwoch soll sie antworten.',
        correct: true,
        explanation: '[[geben Sie mir bis Mittwochabend Bescheid]]: [[Bescheid geben]] يعني أخبر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-13',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Reparieren statt wegwerfen',
    title: 'إصلاح بدل الرمي',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Lindqvist, vor acht Jahren haben Sie in Ihrer Garage alte Toaster repariert. Heute beschäftigen Sie dreißig Leute. Was ist passiert?',
        'سيدة ليندكفيست، قبل ثماني سنوات كنت تصلحين محمصات قديمة في مرآبك. اليوم توظّفين ثلاثين شخصاً. ماذا حدث؟',
      ),
      DialogueLine(
        'Frau Lindqvist',
        'Eigentlich ein Zufall. Eine Nachbarin wollte ihre Kaffeemaschine wegwerfen, und es fehlte nur eine Dichtung für vierzig Cent. Sie hat es überall erzählt, und eine Woche später standen zwölf Geräte vor meiner Tür.',
        'مصادفة في الحقيقة. أرادت جارة أن ترمي آلة القهوة، ولم يكن ينقصها سوى حلقة مطّاطية بأربعين سنتاً. حكت ذلك في كل مكان، وبعد أسبوع كان أمام بابي اثنا عشر جهازاً.',
      ),
      DialogueLine(
        'Moderator',
        'Lohnt sich das denn finanziell für die Kunden?',
        'وهل يستحقّ ذلك مادّياً بالنسبة إلى الزبائن؟',
      ),
      DialogueLine(
        'Frau Lindqvist',
        'Nicht immer, und das sagen wir auch offen. Bei einem Wasserkocher für fünfzehn Euro raten wir ab. Bei einer Waschmaschine dagegen spart man oft mehrere hundert Euro.',
        'ليس دائماً، ونقول ذلك بصراحة. مع غلّاية ماء بخمسة عشر يورو ننصح بعدم الإصلاح. أما الغسّالة فتوفّر غالباً مئات اليوروهات.',
      ),
      DialogueLine(
        'Moderator',
        'Was ist Ihr größtes Problem?',
        'ما أكبر مشكلة لديكم؟',
      ),
      DialogueLine(
        'Frau Lindqvist',
        'Die Hersteller. Viele Gehäuse sind verklebt statt verschraubt, und Ersatzteile gibt es entweder gar nicht oder zu verrückten Preisen. Manche Teile drucken wir deshalb inzwischen selbst.',
        'المصنّعون. كثير من الهياكل ملصقة بدل أن تُثبّت بالبراغي، وقطع الغيار إما غير موجودة أصلاً أو بأسعار جنونية. لذلك صرنا نطبع بعض القطع بأنفسنا.',
      ),
      DialogueLine(
        'Moderator',
        'Und wer arbeitet bei Ihnen?',
        'ومن يعمل عندك؟',
      ),
      DialogueLine(
        'Frau Lindqvist',
        'Darauf bin ich besonders stolz: Fast die Hälfte war vorher lange arbeitslos. Unser bester Mechaniker ist zweiundsechzig und hatte über hundert Bewerbungen geschrieben.',
        'هذا ما أفخر به خصوصاً: نصفهم تقريباً كانوا قبلها عاطلين مدّة طويلة. أفضل فنّي لدينا في الثانية والستين، وكان قد كتب أكثر من مئة طلب عمل.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie begann die Firma?',
        options: [
          'Mit dem Gerät einer Nachbarin.',
          'Mit einem Kredit.',
          'Mit einer Anzeige.',
        ],
        answer: 0,
        explanation: '[[Eine Nachbarin wollte ihre Kaffeemaschine wegwerfen]]: أصلحتها فانتشر الخبر.',
      ),
      ListeningQuestion(
        'Wann empfiehlt sie keine Reparatur?',
        options: [
          'Bei alten Geräten.',
          'Bei Waschmaschinen.',
          'Bei sehr billigen Geräten.',
        ],
        answer: 2,
        explanation: '[[Bei einem Wasserkocher für fünfzehn Euro raten wir ab]]: [[abraten]] عكس [[raten]]: نصح بعدم الفعل.',
      ),
      ListeningQuestion(
        'Was macht die Arbeit schwierig?',
        options: [
          'Die Kunden sind ungeduldig.',
          'Geräte lassen sich schlecht öffnen.',
          'Es fehlt an Personal.',
        ],
        answer: 1,
        explanation: '[[Viele Gehäuse sind verklebt statt verschraubt]]: لذلك يصعب فتحها.',
      ),
      ListeningQuestion(
        'Wie löst die Firma das Problem mit den Ersatzteilen?',
        options: [
          'Sie kauft sie im Ausland.',
          'Sie verklagt die Hersteller.',
          'Sie stellt einige selbst her.',
        ],
        answer: 2,
        explanation:
            '[[Manche Teile drucken wir deshalb inzwischen selbst]]: بالطباعة.',
      ),
      ListeningQuestion(
        'Worauf ist sie stolz?',
        options: [
          'Dass frühere Arbeitslose bei ihr arbeiten.',
          'Dass ihre Mitarbeiter jung sind.',
          'Dass sie viele Bewerbungen bekommt.',
        ],
        answer: 0,
        explanation: '[[Fast die Hälfte war vorher lange arbeitslos]]: مثل أفضل فنّي لديها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-14',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der vergessene Geburtstag',
    title: 'عيد الميلاد المنسيّ',
    lines: [
      DialogueLine(
        'Jonas',
        'Mira, ich brauche dringend deinen Rat. Ich habe gestern den sechzigsten Geburtstag meiner Mutter vergessen. Komplett vergessen!',
        'ميرا، أحتاج إلى نصيحتك بسرعة. نسيت أمس عيد ميلاد أمي الستين. نسيته تماماً!',
      ),
      DialogueLine(
        'Mira',
        'Oje. Hat dich denn niemand aus der Familie daran erinnert? Deine Schwester schickt doch sonst wegen jeder Kleinigkeit eine Nachricht.',
        'يا للأسف. ألم يذكّرك أحد من العائلة؟ أختك ترسل عادة رسالة لأصغر الأمور.',
      ),
      DialogueLine(
        'Jonas',
        'Hat sie sogar. Aber mein Handy lag im Büro, und ich habe es erst heute Morgen gesehen. Soll ich behaupten, ich sei krank gewesen?',
        'بل أرسلت. لكن هاتفي كان في المكتب ولم أرَ الرسالة إلا هذا الصباح. هل أدّعي أني كنت مريضاً؟',
      ),
      DialogueLine(
        'Mira',
        'Auf keinen Fall! Das kommt heraus, und dann ist es doppelt peinlich. Sag ihr einfach die Wahrheit, und zwar persönlich, nicht per Nachricht.',
        'لا بأيّ حال! سينكشف ذلك، وعندها يكون الإحراج مضاعفاً. قل لها الحقيقة ببساطة، وشخصياً لا برسالة.',
      ),
      DialogueLine(
        'Jonas',
        'Mit einem riesigen Blumenstrauß?',
        'مع باقة زهور ضخمة؟',
      ),
      DialogueLine(
        'Mira',
        'Blumen wirken wie eine Entschuldigung von der Tankstelle. Schenk ihr lieber Zeit. Hat sie nicht erzählt, dass sie gern einmal die Nordsee im Winter sehen würde?',
        'الزهور تبدو كاعتذار من محطّة وقود. الأفضل أن تهديها وقتاً. ألم تحكِ أنها تودّ أن ترى بحر الشمال في الشتاء؟',
      ),
      DialogueLine(
        'Jonas',
        'Stimmt, letztes Weihnachten! Ein Wochenende, nur wir zwei. Das hatten wir seit Jahren nicht mehr. Ich fahre gleich nach der Arbeit bei ihr vorbei.',
        'صحيح، في عيد الميلاد الماضي! عطلة نهاية أسبوع، نحن الاثنان فقط. لم نفعل ذلك منذ سنوات. سأمرّ عليها بعد العمل مباشرة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hat Jonas die Nachricht seiner Schwester nicht gelesen?',
        options: [
          'Sie kam zu spät an.',
          'Er war krank.',
          'Er hatte sein Handy nicht dabei.',
        ],
        answer: 2,
        explanation:
            '[[mein Handy lag im Büro]]: رأى الرسالة في الصباح التالي.',
      ),
      ListeningQuestion(
        'Was hält Mira von einer Ausrede?',
        options: [
          'Sie macht alles schlimmer.',
          'Sie ist manchmal nötig.',
          'Sie ist lustig.',
        ],
        answer: 0,
        explanation: '[[dann ist es doppelt peinlich]]: لأن الكذبة ستنكشف.',
      ),
      ListeningQuestion.trueFalse(
        'Mira findet Blumen eine gute Idee.',
        correct: false,
        explanation: '[[Blumen wirken wie eine Entschuldigung von der Tankstelle]]: تقصد أنها هدية سريعة بلا تفكير.',
      ),
      ListeningQuestion(
        'Was will Jonas seiner Mutter schenken?',
        options: [
          'Eine große Feier.',
          'Eine gemeinsame Reise.',
          'Ein neues Telefon.',
        ],
        answer: 1,
        explanation: '[[Ein Wochenende, nur wir zwei]]: إلى بحر الشمال.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-15',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Roboter in der Pflege',
    title: 'نقاش: الروبوتات في الرعاية',
    lines: [
      DialogueLine(
        'Frau Osei',
        'Mein Name ist Grace Osei, ich bin Altenpflegerin. Seit einem halben Jahr fährt bei uns ein Roboter Getränke durch die Zimmer. Am Anfang habe ich darüber gelacht, heute möchte ich ihn nicht mehr missen.',
        'اسمي غريس أوسي، وأنا ممرّضة مسنّين. منذ نصف سنة يوزّع عندنا روبوت المشروبات على الغرف. ضحكت من ذلك أولاً، واليوم لا أريد أن أستغني عنه.',
      ),
      DialogueLine(
        'Herr Lange',
        'Wolfgang Lange, meine Frau lebt in einem Heim. Ein Gerät, das Wasser bringt, stört mich nicht. Aber neulich lag auf ihrem Schoß eine Robbe aus Plüsch, die auf Berührung reagiert. Das hat mich erschreckt.',
        'فولفغانغ لانغه، زوجتي تعيش في دار رعاية. جهاز يحضر الماء لا يزعجني. لكن وجدت مؤخّراً في حضنها فقمة من القطيفة تستجيب للّمس. أفزعني ذلك.',
      ),
      DialogueLine(
        'Frau Osei',
        'Das kann ich verstehen. Doch diese Robbe beruhigt manche Bewohner besser als jedes Medikament. Ich habe eine Dame erlebt, die danach zum ersten Mal wieder gelächelt hat.',
        'أستطيع أن أفهم ذلك. لكن هذه الفقمة تهدّئ بعض النزلاء أفضل من أيّ دواء. رأيت سيدة ابتسمت بعدها لأول مرّة من جديد.',
      ),
      DialogueLine(
        'Herr Lange',
        'Mag sein. Nur wird meiner Frau dabei etwas vorgespielt. Sie glaubt, das Tier lebe. Darf man kranke Menschen täuschen, bloß weil es praktisch ist?',
        'ربما. لكنّ زوجتي تُخدع بذلك. تظنّ أن الحيوان حيّ. هل يجوز خداع المرضى لمجرّد أن ذلك عمليّ؟',
      ),
      DialogueLine(
        'Frau Osei',
        'Eine berechtigte Frage. Ein Roboter darf nie der Grund sein, Personal einzusparen. Er soll uns die Wege abnehmen, damit wir am Bett sitzen können.',
        'سؤال محقّ. لا يجوز أبداً أن يكون الروبوت سبباً لتقليص الموظّفين. عليه أن يوفّر علينا المشي حتى نستطيع الجلوس عند السرير.',
      ),
      DialogueLine(
        'Herr Lange',
        'Genau davor habe ich Angst: dass am Ende nur noch Maschinen kommen, weil sie billiger sind. Wenn Sie mir versprechen, dass Menschen bleiben, habe ich nichts gegen Technik.',
        'هذا بالضبط ما أخافه: ألّا يأتي في النهاية إلا الآلات لأنها أرخص. إذا وعدتني بأن البشر سيبقون فليس لديّ شيء ضدّ التقنية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Früher habe ich so etwas nicht ernst genommen.“',
        options: ['Frau Osei', 'Herr Lange', 'Beide'],
        answer: 0,
        explanation:
            '[[Am Anfang habe ich darüber gelacht]]: تقصد روبوت المشروبات.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Maschinen dürfen einfache Transporte übernehmen.“',
        options: ['Frau Osei', 'Herr Lange', 'Beide'],
        answer: 2,
        explanation: '[[fährt bei uns ein Roboter Getränke … Ein Gerät, das Wasser bringt, stört mich nicht]]: هي راضية عنه، وهو لا يعترض عليه.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man sollte Patienten nichts vormachen.“',
        options: ['Frau Osei', 'Herr Lange', 'Beide'],
        answer: 1,
        explanation: '[[Darf man kranke Menschen täuschen]]: يقصد فقمة القطيفة التي تبدو حيّة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Technik kann die Stimmung von Bewohnern verbessern.“',
        options: ['Frau Osei', 'Herr Lange', 'Beide'],
        answer: 0,
        explanation: '[[beruhigt manche Bewohner besser als jedes Medikament]]: رأت سيدة تبتسم من جديد.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Maschinen dürfen Pflegekräfte nicht ersetzen.“',
        options: ['Frau Osei', 'Herr Lange', 'Beide'],
        answer: 2,
        explanation: '[[darf nie der Grund sein, Personal einzusparen … dass Menschen bleiben]]: يتّفقان في هذه النقطة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-16',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Kleine Geschichte der Pause',
    title: 'محاضرة: تاريخ قصير للاستراحة',
    lines: [
      DialogueLine(
        'Historiker',
        'Sehr geehrte Damen und Herren, erschrecken Sie nicht: Ich beginne diesen Vortrag mit einer Pause. Drei Sekunden. So. Haben Sie gemerkt, wie unruhig Sie wurden?',
        'سيداتي سادتي، لا تفزعوا: أبدأ هذه المحاضرة باستراحة. ثلاث ثوانٍ. حسناً. هل لاحظتم كيف صرتم قلقين؟',
      ),
      DialogueLine(
        'Historiker',
        'Auf dem Bauernhof des achtzehnten Jahrhunderts gab es keine festen Pausen. Gearbeitet wurde, solange es hell war, aber eben im eigenen Tempo und mit vielen Unterbrechungen.',
        'في مزارع القرن الثامن عشر لم تكن هناك استراحات ثابتة. كان الناس يعملون ما دام الضوء موجوداً، لكن بسرعتهم الخاصة وبانقطاعات كثيرة.',
      ),
      DialogueLine(
        'Historiker',
        'Erst die Fabrik machte die Pause nötig, weil die Maschine nicht müde wird. Die ersten Arbeiter mussten vierzehn Stunden durchhalten und aßen oft heimlich neben den laufenden Rädern.',
        'المصنع هو الذي جعل الاستراحة ضرورية، لأن الآلة لا تتعب. كان على العمّال الأوائل أن يصمدوا أربع عشرة ساعة، وكثيراً ما أكلوا خفية بجانب العجلات الدائرة.',
      ),
      DialogueLine(
        'Historiker',
        'Dass sich das änderte, lag übrigens nicht nur an mitfühlenden Politikern. Die Unternehmer stellten fest, dass nach zehn Stunden die Zahl der Unfälle und der fehlerhaften Produkte stark zunahm.',
        'ولم يتغيّر ذلك بفضل سياسيين رحماء فقط. لاحظ أصحاب المصانع أن عدد الحوادث والمنتجات المعيبة يرتفع كثيراً بعد عشر ساعات.',
      ),
      DialogueLine(
        'Historiker',
        'Und heute? Wir haben gesetzlich garantierte Pausen und verbringen sie mit dem Telefon in der Hand. Für das Gehirn ist das keine Erholung, sondern bloß ein Wechsel des Bildschirms.',
        'واليوم؟ لدينا استراحات يضمنها القانون ونقضيها والهاتف في أيدينا. هذه ليست راحة للدماغ بل مجرّد تغيير للشاشة.',
      ),
      DialogueLine(
        'Historiker',
        'Ich plädiere deshalb für die altmodische Langeweile. Schauen Sie aus dem Fenster! Die besten Ideen meiner Laufbahn hatte ich an Bushaltestellen, nicht am Schreibtisch.',
        'لذلك أدافع عن الملل القديم. انظروا من النافذة! أفضل أفكار مسيرتي جاءتني في محطّات الحافلات لا على المكتب.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie war die Arbeit auf den Höfen früher?',
        options: [
          'Sie begann nach einer festen Pause.',
          'Man bestimmte das Tempo selbst.',
          'Sie dauerte immer vierzehn Stunden.',
        ],
        answer: 1,
        explanation: '[[im eigenen Tempo und mit vielen Unterbrechungen]]: أما أربع عشرة ساعة فكانت في المصانع.',
      ),
      ListeningQuestion(
        'Warum brauchte man in der Fabrik Pausen?',
        options: [
          'Weil Maschinen ohne Erholung laufen.',
          'Weil es dort zu dunkel war.',
          'Weil die Arbeiter weit weg wohnten.',
        ],
        answer: 0,
        explanation: '[[weil die Maschine nicht müde wird]]: والإنسان يتعب.',
      ),
      ListeningQuestion(
        'Was überzeugte die Unternehmer?',
        options: [
          'Die Bitten der Politiker.',
          'Ein neues Gesetz.',
          'Unfälle und Fehler bei langer Arbeit.',
        ],
        answer: 2,
        explanation: '[[die Zahl der Unfälle und der fehlerhaften Produkte]]: كانت ترتفع بعد عشر ساعات.',
      ),
      ListeningQuestion(
        'Was sagt er über Pausen mit dem Telefon?',
        options: [
          'Sie sind verboten.',
          'Sie erholen das Gehirn nicht.',
          'Sie bringen gute Ideen.',
        ],
        answer: 1,
        explanation:
            '[[bloß ein Wechsel des Bildschirms]]: أي أن الدماغ لا يرتاح.',
      ),
      ListeningQuestion(
        'Was empfiehlt er?',
        options: [
          'Mehr zu lesen.',
          'Kürzer zu arbeiten.',
          'Manchmal einfach nichts zu tun.',
        ],
        answer: 2,
        explanation:
            '[[für die altmodische Langeweile]]: ينصح بالنظر من النافذة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-17',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Kollege, der alles besser weiß',
    title: 'الزميل الذي يعرف كل شيء',
    lines: [
      DialogueLine(
        'Tarek',
        'Judith, hast du kurz Zeit? Ich weiß nicht mehr, wie ich mit Bernd umgehen soll. Er hat heute meine Präsentation vor dem ganzen Team korrigiert.',
        'يوديت، هل لديك لحظة؟ لم أعد أعرف كيف أتعامل مع بيرند. صحّح اليوم عرضي أمام الفريق كلّه.',
      ),
      DialogueLine(
        'Judith',
        'Das habe ich gehört. Hatte er denn wenigstens recht?',
        'سمعت بذلك. وهل كان محقّاً على الأقل؟',
      ),
      DialogueLine(
        'Tarek',
        'Leider ja, zwei Zahlen waren tatsächlich veraltet. Aber er hätte es mir doch vorher unter vier Augen sagen können! Die Folien hatte er seit Montag.',
        'للأسف نعم، رقمان كانا قديمين فعلاً. لكن كان يستطيع أن يقول لي ذلك قبلها بيننا! كانت الشرائح عنده منذ الاثنين.',
      ),
      DialogueLine(
        'Judith',
        'Da hast du recht, das war unkollegial. Weißt du aber, dass Bernd das bei allen macht? Als ich hier anfing, hat er sogar meine Geburtstagskarte korrigiert.',
        'أنت محقّ، لم يكن ذلك تصرّف زميل. لكن هل تعلم أن بيرند يفعل ذلك مع الجميع؟ عندما بدأت هنا صحّح حتى بطاقة المعايدة التي كتبتها.',
      ),
      DialogueLine('Tarek', 'Und wie hast du reagiert?', 'وكيف كان ردّك؟'),
      DialogueLine(
        'Judith',
        'Ich habe ihn gebeten, meine Texte zu lesen, bevor ich sie abgebe. Seitdem fühlt er sich gebraucht, und ich bekomme kostenlos eine gründliche Kontrolle.',
        'طلبت منه أن يقرأ نصوصي قبل أن أسلّمها. منذ ذلك الحين يشعر بأنه مفيد، وأحصل أنا على مراجعة دقيقة مجّاناً.',
      ),
      DialogueLine(
        'Tarek',
        'Das ist fast schon genial. Allein der Gedanke, ihn um Hilfe zu bitten, fällt mir zwar schwer, aber ich versuche es beim nächsten Bericht.',
        'هذا يكاد يكون عبقرياً. مجرّد التفكير في أن أطلب مساعدته صعب عليّ، لكني سأحاول في التقرير القادم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worüber ärgert sich Tarek am meisten?',
        options: [
          'Dass seine Zahlen falsch waren.',
          'Dass Bernd ihn öffentlich korrigiert hat.',
          'Dass er die Folien nicht bekommen hat.',
        ],
        answer: 1,
        explanation: '[[vor dem ganzen Team korrigiert]]: كان يريد أن يقال له ذلك [[unter vier Augen]]، أي على انفراد.',
      ),
      ListeningQuestion.trueFalse(
        'Bernds Kritik war sachlich richtig.',
        correct: true,
        explanation: '[[zwei Zahlen waren tatsächlich veraltet]]: كان الرقمان قديمين فعلاً.',
      ),
      ListeningQuestion(
        'Was tut Judith?',
        options: [
          'Sie lässt Bernd ihre Texte vorab lesen.',
          'Sie geht Bernd aus dem Weg.',
          'Sie hat sich beim Chef beschwert.',
        ],
        answer: 0,
        explanation: '[[meine Texte zu lesen, bevor ich sie abgebe]]: هكذا يستفيد الاثنان.',
      ),
      ListeningQuestion.trueFalse(
        'Tarek will Judiths Methode ausprobieren.',
        correct: true,
        explanation:
            '[[ich versuche es beim nächsten Bericht]]: مع أن ذلك صعب عليه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-18',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Stimme aus dem Navi',
    title: 'الصوت في جهاز الملاحة',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Liebe Zuhörer, diese Stimme kennen Sie: „Bitte wenden!“ Sie gehört Annette Kessler, die heute bei uns sitzt. Frau Kessler, fahren Sie selbst mit Ihrer eigenen Stimme?',
        'أعزّاءنا المستمعين، تعرفون هذا الصوت: «يرجى الاستدارة!» إنه صوت أنيته كيسلر الجالسة معنا اليوم. سيدة كيسلر، هل تقودين أنت نفسك بصوتك؟',
      ),
      DialogueLine(
        'Frau Kessler',
        'Um Gottes willen, nein! Ich habe eine Männerstimme eingestellt. Wer will sich schon selbst sagen, dass er falsch abgebogen ist?',
        'لا سمح الله! اخترت صوت رجل. من يريد أن يقول لنفسه إنه انعطف خطأً؟',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie lange dauern solche Aufnahmen?',
        'كم تستغرق تسجيلات كهذه؟',
      ),
      DialogueLine(
        'Frau Kessler',
        'Fast drei Wochen. Man spricht nicht ganze Sätze, sondern Tausende kleiner Stücke, die der Computer später zusammensetzt. Allein das Wort „links“ musste ich in vierzig Varianten lesen.',
        'ثلاثة أسابيع تقريباً. لا ننطق جملاً كاملة بل آلاف القطع الصغيرة التي يجمعها الحاسوب لاحقاً. كلمة «يساراً» وحدها كان عليّ أن أقرأها بأربعين شكلاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Bekommen Sie jedes Mal Geld, wenn Ihre Stimme erklingt?',
        'هل تتقاضين مالاً كلّما سُمع صوتك؟',
      ),
      DialogueLine(
        'Frau Kessler',
        'Schön wär’s! Es gab eine einmalige Summe, und den Vertrag würde ich heute so nicht mehr unterschreiben. Damals ahnte niemand, dass Computer eines Tages ganze Hörbücher mit unseren Stimmen lesen.',
        'ليت ذلك! كان مبلغاً لمرّة واحدة، ولن أوقّع اليوم عقداً كهذا. لم يكن أحد يتوقّع أن الحواسيب ستقرأ يوماً كتباً كاملة بأصواتنا.',
      ),
      DialogueLine(
        'Moderatorin',
        'Haben Sie Angst um Ihren Beruf?',
        'هل تخافين على مهنتك؟',
      ),
      DialogueLine(
        'Frau Kessler',
        'Bei Ansagen und Werbung schon, das macht bald kein Mensch mehr. Im Theater dagegen nicht. Einen Atemzug, der dem Publikum Gänsehaut macht, den hat noch keine Maschine geschafft.',
        'في الإعلانات والدعاية نعم، قريباً لن يقوم بها بشر. أما في المسرح فلا. نَفَس واحد يجعل الجمهور يقشعرّ، هذا ما لم تنجح فيه أيّ آلة بعد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Stimme hört Frau Kessler beim Autofahren?',
        options: ['Ihre eigene.', 'Die eines Mannes.', 'Gar keine.'],
        answer: 1,
        explanation: '[[Ich habe eine Männerstimme eingestellt]]: لا تريد أن تصحّح نفسها بنفسها.',
      ),
      ListeningQuestion(
        'Was wurde aufgenommen?',
        options: [
          'Ganze Bücher.',
          'Vollständige Sätze.',
          'Einzelne kurze Teile.',
        ],
        answer: 2,
        explanation: '[[Tausende kleiner Stücke]]: يجمعها الحاسوب لاحقاً.',
      ),
      ListeningQuestion(
        'Wie wurde sie bezahlt?',
        options: [
          'Nur ein einziges Mal.',
          'Pro verkauftem Gerät.',
          'Jeden Monat.',
        ],
        answer: 0,
        explanation:
            '[[Es gab eine einmalige Summe]]: [[einmalig]] يعني لمرّة واحدة.',
      ),
      ListeningQuestion(
        'Wie denkt sie heute über den Vertrag?',
        options: [
          'Er war sehr günstig für sie.',
          'Sie ist damit nicht mehr zufrieden.',
          'Sie hat ihn vergessen.',
        ],
        answer: 1,
        explanation: '[[würde ich heute so nicht mehr unterschreiben]]: بسبب ما صارت الحواسيب تستطيعه.',
      ),
      ListeningQuestion(
        'Wo sieht sie ihre Zukunft gesichert?',
        options: ['In der Werbung.', 'Bei Ansagen.', 'Auf der Bühne.'],
        answer: 2,
        explanation:
            '[[Im Theater dagegen nicht]]: أي لا تخاف على عملها في المسرح.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-19',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Kostenloser Nahverkehr',
    title: 'نقاش: نقل عام مجاني',
    lines: [
      DialogueLine(
        'Frau Ebert',
        'Ich bin Karin Ebert vom Fahrgastverein. Wenn Busse und Bahnen nichts kosten würden, ließen viele ihr Auto stehen. Die Luft wäre besser, und die Straßen wären leerer.',
        'أنا كارين إيبرت من جمعية الركّاب. لو كانت الحافلات والقطارات مجّانية لترك كثيرون سياراتهم. ولكان الهواء أفضل والشوارع أفرغ.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Piotr Nowak, ich leite ein kleines Busunternehmen auf dem Land. Schön wäre das, aber bei uns fährt der letzte Bus um achtzehn Uhr. Ein kostenloser Bus, der nicht kommt, hilft niemandem.',
        'بيوتر نوفاك، أدير شركة حافلات صغيرة في الريف. سيكون ذلك جميلاً، لكن آخر حافلة عندنا في السادسة مساءً. حافلة مجّانية لا تأتي لا تفيد أحداً.',
      ),
      DialogueLine(
        'Frau Ebert',
        'Auf dem Land muss man zuerst das Angebot ausbauen, das sehe ich genauso. In den Städten könnte man aber morgen anfangen.',
        'في الريف يجب أولاً توسيع العرض، أرى ذلك مثلك. لكن في المدن يمكن أن نبدأ غداً.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Und wer bezahlt die Fahrer? In meiner Firma fehlen mir jetzt schon vier. Ohne Einnahmen kann ich die Löhne nicht erhöhen, und ohne bessere Löhne finde ich keine Leute.',
        'ومن يدفع للسائقين؟ ينقصني في شركتي أربعة منهم الآن. بلا دخل لا أستطيع رفع الأجور، وبلا أجور أفضل لا أجد أحداً.',
      ),
      DialogueLine(
        'Frau Ebert',
        'Das müsste der Staat übernehmen, so wie er auch Straßen baut. Niemand fragt, ob sich eine Autobahn rechnet.',
        'يجب أن تتحمّل الدولة ذلك كما تبني الطرق. لا أحد يسأل هل الطريق السريع مربح.',
      ),
      DialogueLine(
        'Herr Nowak',
        'Ein guter Vergleich, trotzdem bin ich für einen kleinen Preis. Was gar nichts kostet, wird nicht geschätzt. Das sehe ich an den Sitzen, wenn wir beim Stadtfest umsonst fahren.',
        'مقارنة جيدة، ومع ذلك أؤيّد سعراً صغيراً. ما لا يكلّف شيئاً لا يُقدَّر. أرى ذلك على المقاعد عندما ننقل الناس مجّاناً في مهرجان المدينة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Mit kostenlosen Bussen gäbe es weniger Verkehr.“',
        options: ['Frau Ebert', 'Herr Nowak', 'Beide'],
        answer: 0,
        explanation: '[[ließen viele ihr Auto stehen]]: والشوارع تصير أفرغ.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Außerhalb der Städte fahren zu wenige Busse.“',
        options: ['Frau Ebert', 'Herr Nowak', 'Beide'],
        answer: 2,
        explanation: '[[bei uns fährt der letzte Bus um achtzehn Uhr … muss man zuerst das Angebot ausbauen]]: يتّفقان في نقطة الريف.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Es ist schwierig, Personal zu finden.“',
        options: ['Frau Ebert', 'Herr Nowak', 'Beide'],
        answer: 1,
        explanation:
            '[[In meiner Firma fehlen mir jetzt schon vier]]: يقصد السائقين.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Straßen müssen auch keinen Gewinn bringen.“',
        options: ['Frau Ebert', 'Herr Nowak', 'Beide'],
        answer: 0,
        explanation: '[[Niemand fragt, ob sich eine Autobahn rechnet]]: [[sich rechnen]] يعني كان مربحاً.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Fahrgäste sollten wenigstens etwas bezahlen.“',
        options: ['Frau Ebert', 'Herr Nowak', 'Beide'],
        answer: 1,
        explanation: '[[trotzdem bin ich für einen kleinen Preis]]: يرى أن المجّاني لا يُحترم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-20',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Was Kinder beim Spielen lernen',
    title: 'محاضرة: ماذا يتعلّم الأطفال باللعب',
    lines: [
      DialogueLine(
        'Pädagoge',
        'Liebe Eltern, viele von Ihnen haben mich gefragt, welchen Kurs Ihr Kind noch besuchen sollte. Meine Antwort wird Sie enttäuschen: gar keinen.',
        'أعزّائي الأهل، سألني كثيرون منكم أيّ دورة أخرى يجب أن يحضر طفلكم. جوابي سيخيّب أملكم: لا شيء.',
      ),
      DialogueLine(
        'Pädagoge',
        'Beobachten Sie einmal Fünfjährige, die Kaufladen spielen. Sie verhandeln, wer die Kasse bekommt, sie rechnen, und sie halten sich an Regeln, die sie selbst erfunden haben.',
        'راقبوا مرّة أطفالاً في الخامسة يلعبون لعبة الدكّان. يتفاوضون على من يأخذ الصندوق، ويحسبون، ويلتزمون بقواعد اخترعوها بأنفسهم.',
      ),
      DialogueLine(
        'Pädagoge',
        'Kein Erwachsener könnte ihnen das so gründlich beibringen. Denn im Spiel hat ein Streit echte Folgen: Wer immer bestimmen will, steht bald allein da.',
        'لا يستطيع أيّ راشد أن يعلّمهم ذلك بهذا العمق. ففي اللعب للشجار عواقب حقيقية: من يريد أن يأمر دائماً يبقى وحده قريباً.',
      ),
      DialogueLine(
        'Pädagoge',
        'Leider hat sich die freie Spielzeit in einer Generation fast halbiert. An ihre Stelle sind Termine getreten, zu denen die Kinder mit dem Auto gebracht werden.',
        'للأسف انخفض وقت اللعب الحرّ في جيل واحد إلى النصف تقريباً. وحلّت محلّه مواعيد يُنقل إليها الأطفال بالسيارة.',
      ),
      DialogueLine(
        'Pädagoge',
        'Ich sage nicht, dass Musikschule schlecht ist. Wenn Ihre Tochter begeistert Geige spielt, wunderbar! Aber zwei Nachmittage in der Woche sollten leer bleiben, wirklich leer.',
        'لا أقول إن مدرسة الموسيقى سيّئة. إذا كانت ابنتكم تعزف الكمان بحماس فهذا رائع! لكن يجب أن يبقى عصران في الأسبوع فارغين، فارغين حقّاً.',
      ),
      DialogueLine(
        'Pädagoge',
        'Und wenn Ihr Kind dann sagt, ihm sei langweilig, widerstehen Sie bitte der Versuchung, etwas vorzuschlagen. Warten Sie zwanzig Minuten. Sie werden staunen.',
        'وإذا قال طفلكم عندها إنه يشعر بالملل فقاوموا من فضلكم إغراء أن تقترحوا شيئاً. انتظروا عشرين دقيقة. ستندهشون.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was rät er den Eltern zuerst?',
        options: [
          'Auf weitere Kurse zu verzichten.',
          'Einen Sportkurs zu suchen.',
          'Selbst Kurse zu geben.',
        ],
        answer: 0,
        explanation: '[[gar keinen]]: هذا جوابه عن سؤال الدورة الإضافية.',
      ),
      ListeningQuestion(
        'Was zeigt das Beispiel mit dem Kaufladen?',
        options: [
          'Kinder brauchen teures Spielzeug.',
          'Kinder üben dabei viele Fähigkeiten.',
          'Kinder streiten zu viel.',
        ],
        answer: 1,
        explanation: '[[Sie verhandeln, wer die Kasse bekommt, sie rechnen]]: يتعلّمون التفاوض والحساب واحترام القواعد.',
      ),
      ListeningQuestion(
        'Was passiert einem Kind, das immer bestimmen will?',
        options: [
          'Es wird bestraft.',
          'Es gewinnt oft.',
          'Es verliert seine Spielpartner.',
        ],
        answer: 2,
        explanation: '[[steht bald allein da]]: هذه هي العاقبة الحقيقية.',
      ),
      ListeningQuestion(
        'Was hat sich verändert?',
        options: [
          'Kinder spielen weniger frei.',
          'Kinder fahren mehr Fahrrad.',
          'Kinder lernen später rechnen.',
        ],
        answer: 0,
        explanation: '[[hat sich die freie Spielzeit in einer Generation fast halbiert]]: [[sich halbieren]] يعني نقص إلى النصف.',
      ),
      ListeningQuestion(
        'Was sollen Eltern bei Langeweile tun?',
        options: ['Einen Ausflug machen.', 'Abwarten.', 'Gemeinsam spielen.'],
        answer: 1,
        explanation:
            '[[Warten Sie zwanzig Minuten]]: حتى يجد الطفل فكرته بنفسه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-21',
    levelCode: 'B2',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Verbrauchertipp: Falsche Paketnachrichten',
    title: 'نصيحة للمستهلك: رسائل طرود مزيّفة',
    lines: [
      DialogueLine(
        'Sprecher',
        'Es ist elf Uhr zwanzig, Zeit für unseren Verbrauchertipp. In diesen Tagen erhalten viele Menschen eine Nachricht, ihr Paket könne nicht zugestellt werden, solange nicht eine Gebühr von einem Euro neunzig bezahlt sei.',
        'الساعة الحادية عشرة وعشرون دقيقة، وقت نصيحة المستهلك. يتلقّى كثيرون هذه الأيام رسالة تقول إن طردهم لا يمكن تسليمه ما لم يُدفع رسم قدره يورو وتسعون سنتاً.',
      ),
      DialogueLine(
        'Sprecher',
        'Der kleine Betrag ist Absicht. Wegen zwei Euro überlegt kaum jemand lange. In Wirklichkeit geht es den Betrügern aber nicht um das Geld, sondern um die Daten Ihrer Bankkarte.',
        'المبلغ الصغير مقصود. من أجل يوروين لا يفكّر أحد طويلاً تقريباً. لكن المحتالين في الحقيقة لا يريدون المال بل بيانات بطاقتكم البنكية.',
      ),
      DialogueLine(
        'Sprecher',
        'Woran erkennt man eine Fälschung? Früher genügte ein Blick auf die Rechtschreibung. Das reicht heute nicht mehr, denn die Texte sind inzwischen fast fehlerfrei.',
        'كيف نعرف الرسالة المزيّفة؟ كانت نظرة على الإملاء تكفي قديماً. اليوم لم يعد ذلك كافياً، فالنصوص صارت بلا أخطاء تقريباً.',
      ),
      DialogueLine(
        'Sprecher',
        'Achten Sie lieber auf den Druck. Seriöse Firmen setzen Ihnen keine Frist von zwei Stunden. Öffnen Sie außerdem nie den mitgeschickten Link, sondern geben Sie die Sendungsnummer selbst auf der Seite des Paketdienstes ein.',
        'انتبهوا بدلاً من ذلك إلى الضغط. الشركات الجادّة لا تحدّد لكم مهلة ساعتين. ولا تفتحوا أبداً الرابط المرسل، بل اكتبوا رقم الطرد بأنفسكم على موقع شركة التوصيل.',
      ),
      DialogueLine(
        'Sprecher',
        'Haben Sie Ihre Daten bereits eingegeben, zählt jede Minute. Lassen Sie zuerst die Karte sperren und gehen Sie erst danach zur Polizei. Bewahren Sie die Nachricht als Beweis auf, auch wenn es Ihnen peinlich ist.',
        'وإذا كنتم قد أدخلتم بياناتكم فكل دقيقة مهمّة. أوقفوا البطاقة أولاً ثم اذهبوا بعدها إلى الشرطة. واحتفظوا بالرسالة دليلاً حتى لو كان الأمر محرجاً لكم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was wollen die Betrüger eigentlich?',
        options: ['Zwei Euro.', 'Die Daten der Bankkarte.', 'Das Paket.'],
        answer: 1,
        explanation: '[[nicht um das Geld, sondern um die Daten Ihrer Bankkarte]]: المبلغ الصغير طُعم فقط.',
      ),
      ListeningQuestion.trueFalse(
        'Falsche Nachrichten erkennt man heute leicht an Schreibfehlern.',
        correct: false,
        explanation: '[[die Texte sind inzwischen fast fehlerfrei]]: كان ذلك صحيحاً قديماً فقط.',
      ),
      ListeningQuestion(
        'Was soll man statt des Links benutzen?',
        options: [
          'Eine Telefonnummer.',
          'Die Internetseite der Firma.',
          'Eine Beratungsstelle.',
        ],
        answer: 1,
        explanation: '[[geben Sie die Sendungsnummer selbst auf der Seite des Paketdienstes ein]]: هكذا نتجنّب الموقع المزيّف.',
      ),
      ListeningQuestion.trueFalse(
        'Zuerst sollte man die Karte sperren lassen, dann zur Polizei gehen.',
        correct: true,
        explanation:
            '[[Lassen Sie zuerst die Karte sperren]]: والشرطة [[erst danach]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-22',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Eine Schule ohne Stundenplan',
    title: 'مدرسة بلا جدول حصص',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Falk, an Ihrer Schule in Kassel gibt es weder Klingel noch Stundenplan. Herrscht da nicht das reine Chaos?',
        'سيد فالك، في مدرستك في كاسل لا جرس ولا جدول حصص. ألا تسود الفوضى التامّة؟',
      ),
      DialogueLine(
        'Herr Falk',
        'Im ersten Monat war es das tatsächlich. Die Schüler haben gefeiert, dass niemand ihnen Vorschriften macht. Dann wurde es ihnen langweilig, und sie fragten von selbst, was man hier lernen kann.',
        'في الشهر الأول كانت كذلك فعلاً. احتفل التلاميذ بأن لا أحد يأمرهم. ثم ملّوا وسألوا من تلقاء أنفسهم ماذا يمكن أن يتعلّموا هنا.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie sieht ein normaler Tag aus?',
        'كيف يبدو يوم عادي؟',
      ),
      DialogueLine(
        'Herr Falk',
        'Jeder schreibt am Montag auf, was er bis Freitag schaffen will, und bespricht das mit einem Lehrer. Der eine rechnet drei Tage lang, die andere baut ein Boot und braucht dafür zufällig Geometrie.',
        'يكتب كل واحد يوم الاثنين ما يريد إنجازه حتى الجمعة ويناقشه مع معلّم. أحدهم يحسب ثلاثة أيام، وأخرى تبني قارباً وتحتاج مصادفة إلى الهندسة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und die Abschlussprüfungen?',
        'وامتحانات التخرّج؟',
      ),
      DialogueLine(
        'Herr Falk',
        'Die sind dieselben wie überall. Unsere Ergebnisse liegen in Deutsch leicht über dem Durchschnitt, in Mathematik ehrlich gesagt etwas darunter. Daran arbeiten wir.',
        'هي نفسها كما في كل مكان. نتائجنا في الألمانية فوق المعدّل قليلاً، وفي الرياضيات بصراحة تحته قليلاً. نعمل على ذلك.',
      ),
      DialogueLine(
        'Moderatorin',
        'Für wen ist Ihre Schule nicht geeignet?',
        'ولمن لا تصلح مدرستكم؟',
      ),
      DialogueLine(
        'Herr Falk',
        'Für Eltern, die jeden Abend wissen wollen, welche Note es gab. Die Kinder kommen fast immer zurecht. Es sind die Erwachsenen, denen das Vertrauen schwerfällt.',
        'للأهل الذين يريدون أن يعرفوا كل مساء ما هي العلامة. الأطفال يتدبّرون أمرهم دائماً تقريباً. الكبار هم الذين تصعب عليهم الثقة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschah in der ersten Zeit?',
        options: [
          'Die Schüler beschwerten sich.',
          'Die Schüler genossen die Freiheit.',
          'Viele Lehrer kündigten.',
        ],
        answer: 1,
        explanation: '[[Die Schüler haben gefeiert, dass niemand ihnen Vorschriften macht]]: ثم ملّوا وأرادوا التعلّم.',
      ),
      ListeningQuestion(
        'Was machen die Schüler am Montag?',
        options: [
          'Sie planen ihre Woche.',
          'Sie schreiben einen Test.',
          'Sie bauen Boote.',
        ],
        answer: 0,
        explanation:
            '[[was er bis Freitag schaffen will]]: ويناقشون الخطّة مع معلّم.',
      ),
      ListeningQuestion(
        'Wie sind die Prüfungsergebnisse?',
        options: [
          'In allen Fächern besser als anderswo.',
          'Überall schlechter.',
          'In Deutsch gut, in Mathematik schwächer.',
        ],
        answer: 2,
        explanation: '[[in Mathematik ehrlich gesagt etwas darunter]]: والألمانية فوق المعدّل قليلاً.',
      ),
      ListeningQuestion(
        'Wer hat Probleme mit dem Konzept?',
        options: [
          'Vor allem jüngere Kinder.',
          'Vor allem manche Eltern.',
          'Vor allem neue Lehrer.',
        ],
        answer: 1,
        explanation: '[[Es sind die Erwachsenen, denen das Vertrauen schwerfällt]]: أما الأطفال فيتدبّرون أمرهم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-23',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Fahrrad gegen Klavierstunden',
    title: 'درّاجة مقابل دروس بيانو',
    lines: [
      DialogueLine(
        'Aylin',
        'Guten Tag, ich rufe wegen Ihrer Anzeige im Tauschring an. Sie suchen jemanden, der Ihnen Klavierunterricht gibt, und bieten dafür ein Fahrrad an?',
        'مرحباً، أتّصل بخصوص إعلانك في حلقة التبادل. تبحث عمّن يعطيك دروس بيانو وتعرض مقابلها درّاجة؟',
      ),
      DialogueLine(
        'Herr Matthes',
        'Genau. Es ist ein gutes Tourenrad, höchstens dreimal gefahren. Mein Knie spielt leider nicht mehr mit. Sind Sie Musiklehrerin?',
        'بالضبط. درّاجة رحلات جيدة لم أركبها أكثر من ثلاث مرّات. ركبتي للأسف لم تعد تساعدني. هل أنت معلّمة موسيقى؟',
      ),
      DialogueLine(
        'Aylin',
        'Noch nicht, ich studiere Klavier im siebten Semester. Unterrichtet habe ich bisher nur Kinder. Haben Sie denn schon einmal gespielt?',
        'ليس بعد، أدرس البيانو في الفصل السابع. لم أدرّس حتى الآن إلا الأطفال. هل عزفت من قبل؟',
      ),
      DialogueLine(
        'Herr Matthes',
        'Als Junge zwei Jahre, bis mein Vater das Instrument verkaufen musste. Jetzt bin ich einundsiebzig und möchte endlich das Stück zu Ende lernen, das damals liegen geblieben ist.',
        'سنتين وأنا صبيّ، حتى اضطرّ أبي إلى بيع الآلة. أنا الآن في الحادية والسبعين وأريد أخيراً أن أتعلّم إلى النهاية القطعة التي توقّفت عندها.',
      ),
      DialogueLine(
        'Aylin',
        'Das ist eine schöne Geschichte! Was halten Sie von zehn Stunden für das Fahrrad? Die erste wäre zum Kennenlernen und zählt nicht mit.',
        'قصّة جميلة! ما رأيك في عشر ساعات مقابل الدرّاجة؟ الأولى للتعارف ولا تُحسب.',
      ),
      DialogueLine(
        'Herr Matthes',
        'Das ist mehr als fair. Nehmen Sie das Rad ruhig gleich mit, ich vertraue Ihnen. Nur eins noch: Bei mir wohnt ein Papagei, der gern mitsingt.',
        'هذا أكثر من عادل. خذي الدرّاجة فوراً، فأنا أثق بك. شيء واحد بعد: يسكن عندي ببغاء يحبّ أن يغنّي معنا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt Herr Matthes das Fahrrad weg?',
        options: [
          'Es ist kaputt.',
          'Er kann wegen seiner Gesundheit nicht mehr fahren.',
          'Er hat ein besseres gekauft.',
        ],
        answer: 1,
        explanation: '[[Mein Knie spielt leider nicht mehr mit]]: [[mitspielen]] هنا يعني أن الركبة لم تعد تعمل جيداً.',
      ),
      ListeningQuestion.trueFalse(
        'Aylin hat Erfahrung mit erwachsenen Schülern.',
        correct: false,
        explanation: '[[Unterrichtet habe ich bisher nur Kinder]]: هو سيكون أول تلميذ كبير.',
      ),
      ListeningQuestion(
        'Was ist Herrn Matthes wichtig?',
        options: [
          'Möglichst schnell Konzerte zu geben.',
          'Ein altes Stück fertig zu lernen.',
          'Noten schreiben zu lernen.',
        ],
        answer: 1,
        explanation:
            '[[möchte endlich das Stück zu Ende lernen]]: توقّف عنه في طفولته.',
      ),
      ListeningQuestion.trueFalse(
        'Aylin darf das Fahrrad sofort haben.',
        correct: true,
        explanation: '[[Nehmen Sie das Rad ruhig gleich mit]]: لأنه يثق بها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-24',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Warum Preise auf neun enden',
    title: 'محاضرة: لماذا تنتهي الأسعار بالرقم تسعة',
    lines: [
      DialogueLine(
        'Wirtschaftspsychologin',
        'Guten Abend, ich möchte Ihnen heute erklären, warum Sie im Supermarkt mehr kaufen, als auf Ihrem Zettel steht. Keine Sorge, mir geht es genauso.',
        'مساء الخير، أريد أن أشرح لكم اليوم لماذا تشترون في السوبرماركت أكثر ممّا في ورقتكم. لا تقلقوا، يحدث لي الشيء نفسه.',
      ),
      DialogueLine(
        'Wirtschaftspsychologin',
        'Beginnen wir mit dem Preis. Vier Euro neunundneunzig lesen wir von links nach rechts, und die Vier bleibt hängen. Dass wir praktisch fünf Euro bezahlen, wissen wir zwar, aber wir fühlen es nicht.',
        'لنبدأ بالسعر. نقرأ أربعة يورو وتسعة وتسعين من اليسار إلى اليمين فيعلق الرقم أربعة في الذهن. نعلم أننا ندفع عملياً خمسة، لكننا لا نشعر بذلك.',
      ),
      DialogueLine(
        'Wirtschaftspsychologin',
        'Der zweite Trick ist die mittlere Größe. Bietet ein Kino nur kleines und großes Popcorn an, nehmen die meisten das kleine. Stellt man ein übertrieben teures drittes dazu, erscheint das große plötzlich vernünftig.',
        'الحيلة الثانية هي الحجم الأوسط. إذا عرضت سينما الفشار الصغير والكبير فقط أخذ أغلب الناس الصغير. وإذا أضيف ثالث مبالغ في سعره بدا الكبير فجأة معقولاً.',
      ),
      DialogueLine(
        'Wirtschaftspsychologin',
        'Drittens: der Weg. Milch steht fast immer ganz hinten, weil jeder sie braucht. So kommen Sie zwangsläufig an Keksen und Wein vorbei.',
        'ثالثاً: الطريق. الحليب دائماً تقريباً في آخر المتجر، لأن الجميع يحتاج إليه. فتمرّون حتماً بالبسكويت والنبيذ.',
      ),
      DialogueLine(
        'Wirtschaftspsychologin',
        'Was schützt uns? Überraschenderweise nicht das Wissen. In unseren Versuchen fielen Studierende der Wirtschaft genauso oft herein wie alle anderen.',
        'ما الذي يحمينا؟ المدهش أنه ليس المعرفة. في تجاربنا وقع طلاب الاقتصاد في الفخّ مثل الآخرين تماماً.',
      ),
      DialogueLine(
        'Wirtschaftspsychologin',
        'Wirksam ist etwas viel Einfacheres: Gehen Sie nie hungrig einkaufen, nehmen Sie einen Korb statt eines Wagens und bezahlen Sie ab und zu bar. Wer Scheine aus der Hand gibt, spürt den Verlust.',
        'الفعّال شيء أبسط بكثير: لا تتسوّقوا جائعين أبداً، وخذوا سلّة بدل العربة، وادفعوا أحياناً نقداً. من يعطي أوراقاً نقدية من يده يشعر بالخسارة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum wirkt der Preis von 4,99 Euro niedrig?',
        options: [
          'Man achtet vor allem auf die erste Zahl.',
          'Man bekommt einen Cent zurück.',
          'Man kann nicht gut rechnen.',
        ],
        answer: 0,
        explanation: '[[die Vier bleibt hängen]]: نقرأ من اليسار إلى اليمين.',
      ),
      ListeningQuestion(
        'Wozu dient das sehr teure Popcorn?',
        options: [
          'Es soll besser schmecken.',
          'Das große Popcorn soll günstig wirken.',
          'Es soll reiche Kunden anziehen.',
        ],
        answer: 1,
        explanation: '[[erscheint das große plötzlich vernünftig]]: بالمقارنة مع الثالث المبالغ فيه.',
      ),
      ListeningQuestion(
        'Warum steht die Milch hinten?',
        options: [
          'Weil es dort kühler ist.',
          'Weil man sie dort besser findet.',
          'Damit die Kunden durch den ganzen Laden gehen.',
        ],
        answer: 2,
        explanation: '[[kommen Sie zwangsläufig an Keksen und Wein vorbei]]: [[zwangsläufig]] يعني حتماً.',
      ),
      ListeningQuestion(
        'Was ergaben die Versuche?',
        options: [
          'Fachwissen hilft kaum.',
          'Studierende kaufen weniger.',
          'Männer lassen sich leichter täuschen.',
        ],
        answer: 0,
        explanation: '[[fielen Studierende der Wirtschaft genauso oft herein]]: [[hereinfallen]] يعني وقع في الخدعة.',
      ),
      ListeningQuestion(
        'Welchen Rat gibt sie?',
        options: [
          'Nur samstags einzukaufen.',
          'Einen großen Wagen zu nehmen.',
          'Manchmal mit Bargeld zu zahlen.',
        ],
        answer: 2,
        explanation: '[[bezahlen Sie ab und zu bar]]: من يعطي أوراقاً نقدية يشعر بالخسارة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-25',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Ein Pflichtjahr für alle?',
    title: 'نقاش: سنة خدمة إلزامية للجميع؟',
    lines: [
      DialogueLine(
        'Frau Hartung',
        'Guten Abend, Beate Hartung, ich leite einen Rettungsdienst. Ich bin für ein soziales Jahr nach der Schule, und zwar für alle, ob reich oder arm.',
        'مساء الخير، بيآته هارتونغ، أدير خدمة إسعاف. أؤيّد سنة اجتماعية بعد المدرسة، وللجميع، أغنياء وفقراء.',
      ),
      DialogueLine(
        'Herr Cho',
        'Ich heiße Daniel Cho und mache gerade Abitur. Ich helfe seit drei Jahren freiwillig im Tierheim, und genau das ist der Punkt: freiwillig. Zwang macht aus Hilfe eine Strafe.',
        'اسمي دانييل تشو وأنا أستعدّ للثانوية. أساعد متطوّعاً منذ ثلاث سنوات في ملجأ الحيوانات، وهذه هي النقطة بالضبط: متطوّعاً. الإجبار يجعل من المساعدة عقاباً.',
      ),
      DialogueLine(
        'Frau Hartung',
        'Viele wissen aber gar nicht, was sie verpassen. Bei uns hat ein junger Mann angefangen, der eigentlich zur Bank wollte. Heute ist er Notfallsanitäter und sagt, er hätte diesen Beruf sonst nie entdeckt.',
        'لكن كثيرين لا يعرفون ماذا يفوتهم. بدأ عندنا شابّ كان يريد أن يعمل في بنك. وهو اليوم مسعف ويقول إنه ما كان ليكتشف هذه المهنة لولا ذلك.',
      ),
      DialogueLine(
        'Herr Cho',
        'Solche Geschichten gibt es, das glaube ich gern. Nur sollte man meiner Generation nicht noch eine Last auflegen. Wir zahlen später schon die Renten und die Klimaschäden.',
        'هناك قصص كهذه، أصدّق ذلك. لكن لا ينبغي تحميل جيلي عبئاً آخر. سندفع لاحقاً على كل حال المعاشات وأضرار المناخ.',
      ),
      DialogueLine(
        'Frau Hartung',
        'Dass die Jungen viel tragen müssen, bestreite ich nicht. Aber ein Land hält nur zusammen, wenn sich Menschen begegnen, die sonst nie miteinander reden würden.',
        'لا أنكر أن على الشباب أن يتحمّلوا الكثير. لكن البلد لا يتماسك إلا إذا التقى أناس لا يتحدّثون معاً لولا ذلك.',
      ),
      DialogueLine(
        'Herr Cho',
        'Dann bezahlen Sie die Freiwilligen anständig! Im Moment bekommt man ein Taschengeld. Wer keine reichen Eltern hat, kann sich ein solches Jahr gar nicht leisten.',
        'إذن ادفعوا للمتطوّعين أجراً لائقاً! نحصل الآن على مصروف جيب فقط. من ليس له أهل أغنياء لا يستطيع أن يتحمّل سنة كهذه أصلاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Helfen sollte eine freie Entscheidung sein.“',
        options: ['Frau Hartung', 'Herr Cho', 'Beide'],
        answer: 1,
        explanation:
            '[[Zwang macht aus Hilfe eine Strafe]]: [[Zwang]] يعني إجبار.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Durch ein solches Jahr kann man seinen Beruf finden.“',
        options: ['Frau Hartung', 'Herr Cho', 'Beide'],
        answer: 0,
        explanation: '[[er hätte diesen Beruf sonst nie entdeckt]]: مثال الشابّ الذي صار مسعفاً.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die junge Generation wird stark belastet.“',
        options: ['Frau Hartung', 'Herr Cho', 'Beide'],
        answer: 2,
        explanation: '[[meiner Generation nicht noch eine Last auflegen … Dass die Jungen viel tragen müssen, bestreite ich nicht]]: [[bestreiten]] يعني أنكر، فهي توافقه هنا.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Verschiedene Gruppen sollten sich kennenlernen.“',
        options: ['Frau Hartung', 'Herr Cho', 'Beide'],
        answer: 0,
        explanation: '[[wenn sich Menschen begegnen, die sonst nie miteinander reden würden]]: هذا سبب آخر عندها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Freiwillige brauchen mehr Geld.“',
        options: ['Frau Hartung', 'Herr Cho', 'Beide'],
        answer: 1,
        explanation:
            '[[bezahlen Sie die Freiwilligen anständig]]: الآن مصروف جيب فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-26',
    levelCode: 'B2',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Störung im Fernverkehr',
    title: 'عطل في القطارات البعيدة',
    lines: [
      DialogueLine(
        'Bahnhofsansage',
        'Verehrte Fahrgäste, wir bitten um Ihre Aufmerksamkeit. Wegen eines umgestürzten Baumes ist die Strecke zwischen Fulda und Würzburg zurzeit in beiden Richtungen gesperrt.',
        'أعزّاءنا المسافرين، نرجو انتباهكم. بسبب شجرة سقطت أغلق الخطّ بين فولدا وفورتسبورغ حالياً في الاتجاهين.',
      ),
      DialogueLine(
        'Bahnhofsansage',
        'Der Intercity nach München, planmäßige Abfahrt vierzehn Uhr zwölf, wird deshalb über Nürnberg umgeleitet und kommt dort voraussichtlich mit neunzig Minuten Verspätung an. Der Halt in Würzburg entfällt.',
        'لذلك يُحوَّل قطار الإنترسيتي إلى ميونخ، موعد انطلاقه الثانية وثنتا عشرة دقيقة، عبر نورنبرغ، ويُتوقّع أن يصلها متأخّراً تسعين دقيقة. ويُلغى التوقّف في فورتسبورغ.',
      ),
      DialogueLine(
        'Bahnhofsansage',
        'Reisende nach Würzburg nutzen bitte die Busse, die ab fünfzehn Uhr vor dem Südausgang bereitstehen. Bitte beachten Sie, dass Fahrräder in diesen Bussen nicht befördert werden können.',
        'على المسافرين إلى فورتسبورغ استعمال الحافلات التي تنتظر من الثالثة أمام المخرج الجنوبي. ونرجو الانتباه إلى أن هذه الحافلات لا تستطيع نقل الدرّاجات.',
      ),
      DialogueLine(
        'Bahnhofsansage',
        'Ihre Fahrkarte bleibt auch auf anderen Verbindungen gültig, selbst wenn sie an einen bestimmten Zug gebunden ist. Ab einer Verspätung von sechzig Minuten steht Ihnen außerdem ein Viertel des Fahrpreises zu.',
        'تبقى تذكرتكم صالحة على رحلات أخرى حتى لو كانت مرتبطة بقطار معيّن. وابتداءً من تأخير ستين دقيقة يحقّ لكم أيضاً استرداد ربع ثمن التذكرة.',
      ),
      DialogueLine(
        'Bahnhofsansage',
        'Das Formular dafür erhalten Sie am Informationsschalter in der Haupthalle oder in unserer App. Getränke werden kostenlos auf Bahnsteig sieben ausgegeben. Wir danken für Ihr Verständnis.',
        'تحصلون على الاستمارة من مكتب الاستعلامات في القاعة الرئيسية أو من تطبيقنا. وتوزّع المشروبات مجّاناً على الرصيف سبعة. شكراً لتفهّمكم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es Probleme?',
        options: [
          'Ein Baum blockiert die Gleise.',
          'Ein Zug hat einen Defekt.',
          'Es fehlt Personal.',
        ],
        answer: 0,
        explanation:
            '[[Wegen eines umgestürzten Baumes]]: والخطّ مغلق في الاتجاهين.',
      ),
      ListeningQuestion(
        'Was gilt für den Zug nach München?',
        options: [
          'Er fällt aus.',
          'Er wartet in Würzburg.',
          'Er nimmt einen anderen Weg.',
        ],
        answer: 2,
        explanation:
            '[[über Nürnberg umgeleitet]]: [[umleiten]] يعني حوّل الطريق.',
      ),
      ListeningQuestion.trueFalse(
        'Wer mit dem Fahrrad reist, kann den Bus nehmen.',
        correct: false,
        explanation: '[[dass Fahrräder in diesen Bussen nicht befördert werden können]]: [[befördern]] هنا يعني نقل.',
      ),
      ListeningQuestion.trueFalse(
        'Bei neunzig Minuten Verspätung bekommt man einen Teil des Geldes zurück.',
        correct: true,
        explanation: '[[steht Ihnen außerdem ein Viertel des Fahrpreises zu]]: من ستين دقيقة فأكثر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-27',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Archäologin und der Parkplatz',
    title: 'عالمة الآثار وموقف السيارات',
    lines: [
      DialogueLine(
        'Moderator',
        'Doktor Sander, als hier ein Parkhaus gebaut werden sollte, fand Ihr Team ein römisches Schiff. Was dachten Sie in diesem Augenblick?',
        'دكتورة زاندر، عندما أريد بناء موقف سيارات هنا وجد فريقك سفينة رومانية. ماذا فكّرت في تلك اللحظة؟',
      ),
      DialogueLine(
        'Dr. Sander',
        'Zuerst: Bitte nicht im Februar! Holz, das achtzehnhundert Jahre im nassen Boden lag, zerfällt an der Luft innerhalb weniger Tage. Wir haben es rund um die Uhr mit Wasser besprüht, bei Frost.',
        'أولاً: لا، ليس في فبراير! الخشب الذي بقي ألفاً وثمانمئة سنة في تربة رطبة يتفتّت في الهواء خلال أيام قليلة. رششناه بالماء ليلاً نهاراً في الصقيع.',
      ),
      DialogueLine(
        'Moderator',
        'Der Bauherr war vermutlich weniger begeistert.',
        'صاحب المشروع كان على الأرجح أقلّ حماساً.',
      ),
      DialogueLine(
        'Dr. Sander',
        'Er war anfangs wütend, denn jeder Tag Verzögerung kostete ihn zwanzigtausend Euro. Inzwischen heißt sein Haus „Parkhaus Römerschiff“, und er führt Besucher selbst zu der Stelle.',
        'كان غاضباً في البداية، فكل يوم تأخير كلّفه عشرين ألف يورو. أما الآن فاسم بنايته «موقف السفينة الرومانية»، ويقود الزوّار بنفسه إلى المكان.',
      ),
      DialogueLine(
        'Moderator',
        'Was verrät das Schiff über das Leben damals?',
        'ماذا تكشف السفينة عن الحياة آنذاك؟',
      ),
      DialogueLine(
        'Dr. Sander',
        'Am spannendsten ist nicht das Schiff, sondern der Abfall darin: Kirschkerne, ein Kinderschuh und ein Würfel, der gefälscht ist. Jemand hat also schon damals beim Spiel betrogen.',
        'الأكثر إثارة ليس السفينة بل النفايات فيها: نوى كرز، وحذاء طفل، ونرد مزوّر. إذن غشّ أحدهم في اللعب منذ ذلك الزمن.',
      ),
      DialogueLine(
        'Moderator',
        'Wann kann man das Schiff besichtigen?',
        'متى يمكن مشاهدة السفينة؟',
      ),
      DialogueLine(
        'Dr. Sander',
        'Da braucht man Geduld. Das Holz liegt jetzt in einer Speziallösung und muss danach getrocknet werden. Vor sieben Jahren wird das nichts. Den Würfel dürfen Sie aber ab Mai bewundern.',
        'يحتاج ذلك إلى صبر. الخشب الآن في محلول خاصّ ويجب تجفيفه بعدها. لن يكون ذلك قبل سبع سنوات. لكن النرد يمكنكم مشاهدته ابتداءً من مايو.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum war der Fund im Februar problematisch?',
        options: [
          'Der Boden war zu hart.',
          'Das Holz musste bei Kälte nass gehalten werden.',
          'Das Team war im Urlaub.',
        ],
        answer: 1,
        explanation: '[[rund um die Uhr mit Wasser besprüht, bei Frost]]: وإلا تفتّت الخشب.',
      ),
      ListeningQuestion(
        'Wie denkt der Bauherr heute über den Fund?',
        options: [
          'Er verlangt Geld dafür.',
          'Er ärgert sich noch immer.',
          'Er ist stolz darauf.',
        ],
        answer: 2,
        explanation: '[[er führt Besucher selbst zu der Stelle]]: كان غاضباً في البداية فقط.',
      ),
      ListeningQuestion(
        'Was findet Doktor Sander besonders interessant?',
        options: [
          'Die Dinge, die weggeworfen wurden.',
          'Die Größe des Schiffes.',
          'Das Alter des Holzes.',
        ],
        answer: 0,
        explanation: '[[nicht das Schiff, sondern der Abfall darin]]: [[Abfall]] يعني نفايات.',
      ),
      ListeningQuestion(
        'Was ist an dem Würfel besonders?',
        options: [
          'Er gehörte einem Kind.',
          'Man konnte damit betrügen.',
          'Er ist aus Gold.',
        ],
        answer: 1,
        explanation:
            '[[ein Würfel, der gefälscht ist]]: دليل على الغشّ في اللعب.',
      ),
      ListeningQuestion(
        'Was kann man schon im Mai sehen?',
        options: [
          'Das trockene Holz.',
          'Das ganze Schiff.',
          'Einen kleinen Gegenstand.',
        ],
        answer: 2,
        explanation: '[[Den Würfel dürfen Sie aber ab Mai bewundern]]: أما السفينة فبعد سبع سنوات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-28',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Wasser sparen, aber richtig',
    title: 'محاضرة: توفير الماء لكن بشكل صحيح',
    lines: [
      DialogueLine(
        'Ingenieurin',
        'Meine Damen und Herren, jeder von uns verbraucht am Tag etwa hundertzwanzig Liter Wasser. Diese Zahl kennen viele. Unser wirklicher Verbrauch ist allerdings mehr als dreißigmal so hoch.',
        'سيداتي سادتي، يستهلك كل واحد منّا في اليوم حوالي مئة وعشرين لتراً من الماء. كثيرون يعرفون هذا الرقم. لكن استهلاكنا الحقيقي أعلى بأكثر من ثلاثين مرّة.',
      ),
      DialogueLine(
        'Ingenieurin',
        'Der größte Teil steckt nämlich unsichtbar in den Dingen, die wir kaufen. In einer Tasse Kaffee sind es hundertdreißig Liter, in einem einfachen Baumwollhemd über zweitausend.',
        'لأن الجزء الأكبر مخفيّ في الأشياء التي نشتريها. في فنجان قهوة مئة وثلاثون لتراً، وفي قميص قطني بسيط أكثر من ألفين.',
      ),
      DialogueLine(
        'Ingenieurin',
        'Zu Hause weniger zu duschen, ist deshalb nicht falsch, vor allem wegen der Energie. In manchen Städten schadet zu große Sparsamkeit sogar: Fließt zu wenig Wasser, setzen sich die Rohre zu.',
        'لذلك فالاستحمام أقلّ في البيت ليس خطأً، خاصة بسبب الطاقة. لكن في بعض المدن يضرّ التوفير الزائد: إذا جرى ماء قليل جداً انسدّت الأنابيب.',
      ),
      DialogueLine(
        'Ingenieurin',
        'Entscheidend ist außerdem, woher das Wasser stammt. Tomaten aus einer Region, in der es ständig regnet, sind unproblematisch. Kommen sie aus einem trockenen Gebiet, fehlt das Wasser dort den Menschen.',
        'والمهمّ أيضاً من أين يأتي الماء. الطماطم من منطقة تمطر فيها دائماً لا مشكلة فيها. أما إذا جاءت من منطقة جافّة فالناس هناك ينقصهم الماء.',
      ),
      DialogueLine(
        'Ingenieurin',
        'Was können Sie also tun? Tragen Sie Kleidung länger. Ein Hemd, das vier Jahre statt zwei hält, spart mehr Wasser, als Sie durch kurzes Duschen in zwei Monaten schaffen könnten.',
        'ماذا يمكنكم أن تفعلوا إذن؟ البسوا ثيابكم مدّة أطول. قميص يدوم أربع سنوات بدل اثنتين يوفّر ماء أكثر ممّا توفّرونه بالاستحمام القصير في شهرين.',
      ),
      DialogueLine(
        'Ingenieurin',
        'Und werfen Sie weniger Lebensmittel weg. Jedes alte Brötchen im Müll ist auch ein voller Eimer Wasser, den niemand getrunken hat.',
        'وارموا طعاماً أقلّ. كل خبزة قديمة في القمامة هي أيضاً دلو ماء مليء لم يشربه أحد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt sie über die 120 Liter?',
        options: [
          'Sie sind nur ein kleiner Teil des Verbrauchs.',
          'Sie sind falsch berechnet.',
          'Sie gelten nur für Familien.',
        ],
        answer: 0,
        explanation: '[[Unser wirklicher Verbrauch ist allerdings mehr als dreißigmal so hoch]]: الباقي مخفيّ في المنتجات.',
      ),
      ListeningQuestion(
        'Welches Problem kann zu starkes Sparen verursachen?',
        options: [
          'Höhere Preise.',
          'Verstopfte Leitungen.',
          'Schmutziges Trinkwasser.',
        ],
        answer: 1,
        explanation:
            '[[setzen sich die Rohre zu]]: [[sich zusetzen]] يعني انسدّ.',
      ),
      ListeningQuestion(
        'Wann sind Tomaten problematisch?',
        options: [
          'Wenn sie lange transportiert werden.',
          'Wenn es dort viel regnet.',
          'Wenn sie aus trockenen Gebieten stammen.',
        ],
        answer: 2,
        explanation:
            '[[fehlt das Wasser dort den Menschen]]: لأن الماء نادر هناك.',
      ),
      ListeningQuestion(
        'Was spart am meisten Wasser?',
        options: [
          'Kurz zu duschen.',
          'Weniger Kaffee zu kochen.',
          'Kleidung lange zu benutzen.',
        ],
        answer: 2,
        explanation: '[[Tragen Sie Kleidung länger]]: قميص يدوم ضعف المدّة يوفّر الكثير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-29',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Im Hörsaal eingeschlafen',
    title: 'نائم في قاعة المحاضرات',
    lines: [
      DialogueLine(
        'Samira',
        'Felix, wach auf! Die Vorlesung ist seit zehn Minuten vorbei. Was ist denn los mit dir in letzter Zeit?',
        'فيليكس، استيقظ! انتهت المحاضرة منذ عشر دقائق. ماذا بك في الفترة الأخيرة؟',
      ),
      DialogueLine(
        'Felix',
        'Entschuldige. Ich fahre nachts Essen aus, bis zwei Uhr. Meine Miete ist um hundertfünfzig Euro gestiegen, und die Förderung vom Staat reicht dafür nicht mehr.',
        'معذرة. أوصل الطعام ليلاً حتى الثانية. ارتفع إيجاري مئة وخمسين يورو، ولم يعد دعم الدولة يكفي.',
      ),
      DialogueLine(
        'Samira',
        'So kannst du doch nicht weitermachen! In drei Wochen schreiben wir Statistik. Warum suchst du dir nichts an der Uni?',
        'لا يمكنك أن تستمرّ هكذا! بعد ثلاثة أسابيع لدينا امتحان الإحصاء. لماذا لا تبحث عن عمل في الجامعة؟',
      ),
      DialogueLine(
        'Felix',
        'Das habe ich versucht. Die Stellen in der Bibliothek waren schon im Oktober vergeben, und im Labor wollen sie jemanden mit Erfahrung.',
        'حاولت. وظائف المكتبة شُغلت منذ أكتوبر، وفي المختبر يريدون شخصاً ذا خبرة.',
      ),
      DialogueLine(
        'Samira',
        'Dann hör zu: Meine Tante leitet ein Sprachinstitut. Sie braucht jemanden, der samstags die Prüfungen beaufsichtigt. Das sind sechs Stunden, tagsüber, und besser bezahlt als deine Pizza.',
        'إذن اسمع: خالتي تدير معهد لغات. تحتاج إلى من يراقب الامتحانات أيام السبت. ستّ ساعات في النهار، وبأجر أفضل من توصيل البيتزا.',
      ),
      DialogueLine(
        'Felix',
        'Ernsthaft? Muss man dafür irgendetwas können?',
        'حقّاً؟ وهل يجب أن يجيد المرء شيئاً لذلك؟',
      ),
      DialogueLine(
        'Samira',
        'Aufpassen. Und vor allem: nicht einschlafen! Ich gebe dir ihre Nummer, aber ruf erst nach siebzehn Uhr an, vorher unterrichtet sie.',
        'أن تنتبه. وقبل كل شيء: ألّا تنام! أعطيك رقمها، لكن لا تتّصل إلا بعد الخامسة، فهي تدرّس قبل ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum arbeitet Felix nachts?',
        options: [
          'Er spart für eine Reise.',
          'Seine Wohnung ist teurer geworden.',
          'Er bekommt keine Förderung mehr.',
        ],
        answer: 1,
        explanation: '[[Meine Miete ist um hundertfünfzig Euro gestiegen]]: والدعم موجود لكنه لا يكفي.',
      ),
      ListeningQuestion.trueFalse(
        'Felix hat noch nie an der Uni nach Arbeit gesucht.',
        correct: false,
        explanation: '[[Die Stellen in der Bibliothek waren schon im Oktober vergeben]]: أي أنه حاول ولم ينجح.',
      ),
      ListeningQuestion(
        'Was soll man in dem neuen Job tun?',
        options: [
          'Prüfungen überwachen.',
          'Sprachen unterrichten.',
          'Bücher sortieren.',
        ],
        answer: 0,
        explanation: '[[der samstags die Prüfungen beaufsichtigt]]: [[beaufsichtigen]] يعني راقب.',
      ),
      ListeningQuestion.trueFalse(
        'Felix soll die Tante am späten Nachmittag oder Abend anrufen.',
        correct: true,
        explanation:
            '[[ruf erst nach siebzehn Uhr an]]: قبل ذلك تكون في الدرس.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-30',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Übersetzerin der Witze',
    title: 'مترجمة النكت',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Frau Albers, Sie übersetzen Komödien für Film und Theater. Stimmt es, dass man Humor eigentlich nicht übersetzen kann?',
        'سيدة ألبرس، تترجمين الكوميديا للسينما والمسرح. هل صحيح أن الفكاهة لا يمكن أن تُترجم في الحقيقة؟',
      ),
      DialogueLine(
        'Frau Albers',
        'Wörtlich nicht, das ist richtig. Ich übersetze aber auch nicht die Wörter, sondern das Lachen. Wenn der Saal in Paris an einer Stelle lacht, dann soll er es in Hamburg an derselben Stelle tun.',
        'حرفياً لا، هذا صحيح. لكني لا أترجم الكلمات بل الضحك. إذا ضحكت القاعة في باريس في موضع ما فيجب أن تضحك في هامبورغ في الموضع نفسه.',
      ),
      DialogueLine('Moderatorin', 'Haben Sie ein Beispiel?', 'هل لديك مثال؟'),
      DialogueLine(
        'Frau Albers',
        'In einem Film verwechselt ein Kellner zwei Wörter, die im Französischen fast gleich klingen. Auf Deutsch funktioniert das nicht. Ich habe drei Nächte gesucht und ihm schließlich einen ganz anderen Fehler gegeben.',
        'في أحد الأفلام يخلط نادل بين كلمتين متشابهتين في النطق بالفرنسية. بالألمانية لا ينجح ذلك. بحثت ثلاث ليالٍ ثم أعطيته في النهاية خطأً مختلفاً تماماً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Beschweren sich die Autoren nicht?',
        'ألا يشتكي المؤلّفون؟',
      ),
      DialogueLine(
        'Frau Albers',
        'Die meisten freuen sich, wenn man sie fragt. Schwieriger sind die Produzenten. Einer verlangte einmal, ich solle eine traurige Szene lustiger machen. Da bin ich ausgestiegen.',
        'أغلبهم يفرحون إذا سألناهم. الأصعب هم المنتجون. طلب أحدهم مرّة أن أجعل مشهداً حزيناً أكثر مرحاً. فانسحبت.',
      ),
      DialogueLine(
        'Moderatorin',
        'Lachen verschiedene Länder über Verschiedenes?',
        'هل تضحك البلدان على أشياء مختلفة؟',
      ),
      DialogueLine(
        'Frau Albers',
        'Weniger, als man denkt. Über den Chef, die Schwiegermutter und den eigenen Hochmut lacht die ganze Welt. Nur bei der Länge gibt es Unterschiede: Deutsche mögen, wenn die Pointe etwas auf sich warten lässt.',
        'أقلّ ممّا نظنّ. العالم كلّه يضحك على المدير والحماة وعلى غروره هو. الفرق في الطول فقط: الألمان يحبّون أن تتأخّر الخاتمة المضحكة قليلاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist Frau Albers beim Übersetzen am wichtigsten?',
        options: [
          'Jedes Wort zu behalten.',
          'Dass das Publikum an der richtigen Stelle lacht.',
          'Dass die Sätze gleich lang sind.',
        ],
        answer: 1,
        explanation:
            '[[nicht die Wörter, sondern das Lachen]]: الأثر أهمّ من الكلمات.',
      ),
      ListeningQuestion(
        'Wie löste sie das Problem mit dem Kellner?',
        options: [
          'Sie strich die Szene.',
          'Sie erklärte den Witz.',
          'Sie erfand einen neuen Fehler.',
        ],
        answer: 2,
        explanation: '[[ihm schließlich einen ganz anderen Fehler gegeben]]: لأن تشابه الكلمتين موجود بالفرنسية فقط.',
      ),
      ListeningQuestion(
        'Warum verließ sie ein Projekt?',
        options: [
          'Ein Produzent wollte den Charakter einer Szene ändern.',
          'Ein Autor beschwerte sich.',
          'Sie wurde schlecht bezahlt.',
        ],
        answer: 0,
        explanation: '[[ich solle eine traurige Szene lustiger machen]]: [[aussteigen]] هنا يعني انسحب.',
      ),
      ListeningQuestion(
        'Was sagt sie über Humor in verschiedenen Ländern?',
        options: [
          'Er ist völlig unterschiedlich.',
          'Die Themen sind fast überall gleich.',
          'In Deutschland lacht man weniger.',
        ],
        answer: 1,
        explanation: '[[lacht die ganze Welt]]: الفرق في الطول فقط.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-31',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Feuerwerk an Silvester',
    title: 'نقاش: الألعاب النارية ليلة رأس السنة',
    lines: [
      DialogueLine(
        'Frau Dr. Heim',
        'Mein Name ist Doktor Lena Heim, ich arbeite in der Notaufnahme. In der Silvesternacht operieren wir zerfetzte Hände, oft von Jugendlichen. Privates Feuerwerk gehört verboten.',
        'اسمي الدكتورة لينا هايم وأعمل في قسم الطوارئ. ليلة رأس السنة نجري عمليات لأيدٍ ممزّقة، غالباً لمراهقين. يجب منع الألعاب النارية الخاصة.',
      ),
      DialogueLine(
        'Herr Stark',
        'Uwe Stark, ich verkaufe seit dreißig Jahren Feuerwerk. Die schlimmen Verletzungen entstehen fast immer durch illegale Ware aus dem Internet, nicht durch geprüfte Raketen aus meinem Laden.',
        'أوفه شتارك، أبيع الألعاب النارية منذ ثلاثين سنة. الإصابات الخطيرة تأتي دائماً تقريباً من بضاعة غير قانونية من الإنترنت، لا من صواريخ مفحوصة من متجري.',
      ),
      DialogueLine(
        'Frau Dr. Heim',
        'Was Sie über illegale Ware sagen, kann ich bestätigen, die ist besonders gefährlich. Aber auch eine geprüfte Rakete trifft ein Auge, wenn der Mensch betrunken ist.',
        'ما تقوله عن البضاعة غير القانونية أستطيع أن أؤكّده، فهي خطيرة بشكل خاصّ. لكن الصاروخ المفحوص أيضاً يصيب عيناً إذا كان الشخص سكران.',
      ),
      DialogueLine(
        'Herr Stark',
        'Dann müsste man auch den Sekt verbieten. Für viele Familien ist das der eine Moment im Jahr, in dem die ganze Straße zusammenkommt. So etwas ersetzt kein Fernsehprogramm.',
        'عندها يجب منع النبيذ الفوّار أيضاً. هذه بالنسبة إلى عائلات كثيرة اللحظة الوحيدة في السنة التي يجتمع فيها الشارع كلّه. لا يعوّض ذلك أيّ برنامج تلفزيوني.',
      ),
      DialogueLine(
        'Frau Dr. Heim',
        'Zusammenkommen kann man auch bei einem großen Feuerwerk, das die Stadt organisiert. Das machen Fachleute, und um halb eins ist wieder Ruhe, auch für die Tiere.',
        'يمكن أن نجتمع أيضاً عند عرض كبير تنظّمه المدينة. يقوم به مختصّون، وفي الثانية عشرة والنصف يعود الهدوء، للحيوانات أيضاً.',
      ),
      DialogueLine(
        'Herr Stark',
        'Wegen der Tiere habe ich laute Knaller schon vor Jahren aus dem Programm genommen, da gebe ich Ihnen recht. Das Leuchten am Himmel lasse ich mir aber nicht nehmen.',
        'من أجل الحيوانات أخرجت المفرقعات الصاخبة من بضاعتي منذ سنوات، في هذا أوافقك. لكن ضوء السماء لا أتنازل عنه.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Verbotene Produkte sind sehr gefährlich.“',
        options: ['Frau Dr. Heim', 'Herr Stark', 'Beide'],
        answer: 2,
        explanation: '[[durch illegale Ware aus dem Internet … die ist besonders gefährlich]]: يتّفقان على خطر البضاعة غير القانونية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Auch legale Raketen können Menschen verletzen.“',
        options: ['Frau Dr. Heim', 'Herr Stark', 'Beide'],
        answer: 0,
        explanation: '[[auch eine geprüfte Rakete trifft ein Auge]]: خصوصاً عندما يكون الشخص سكران.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Das Feuerwerk bringt Nachbarn zusammen.“',
        options: ['Frau Dr. Heim', 'Herr Stark', 'Beide'],
        answer: 1,
        explanation:
            '[[in dem die ganze Straße zusammenkommt]]: هذا سبب مهمّ عنده.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Profis sollten das Feuerwerk übernehmen.“',
        options: ['Frau Dr. Heim', 'Herr Stark', 'Beide'],
        answer: 0,
        explanation:
            '[[Das machen Fachleute]]: تقترح عرضاً واحداً تنظّمه المدينة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man sollte an die Tiere denken.“',
        options: ['Frau Dr. Heim', 'Herr Stark', 'Beide'],
        answer: 2,
        explanation: '[[auch für die Tiere … Wegen der Tiere habe ich laute Knaller]]: كلاهما يذكر الحيوانات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-32',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Die Erfindung des Bürgersteigs',
    title: 'محاضرة: اختراع الرصيف',
    lines: [
      DialogueLine(
        'Stadtforscher',
        'Willkommen zu unserem Abend über die Stadt. Wir reden heute über etwas, auf dem Sie alle hergekommen sind und das trotzdem niemand bemerkt: den Bürgersteig.',
        'أهلاً بكم في أمسيتنا عن المدينة. نتحدّث اليوم عن شيء جئتم كلّكم عليه ومع ذلك لا يلاحظه أحد: الرصيف.',
      ),
      DialogueLine(
        'Stadtforscher',
        'Schon in Pompeji gab es erhöhte Wege für Fußgänger. Danach verschwanden sie für über tausend Jahre. Im Mittelalter teilten sich Menschen, Wagen und Schweine denselben Schlamm.',
        'كانت في بومبي طرق مرتفعة للمشاة. ثم اختفت أكثر من ألف سنة. في العصور الوسطى كان الناس والعربات والخنازير يتقاسمون الوحل نفسه.',
      ),
      DialogueLine(
        'Stadtforscher',
        'Als die Kutschen im achtzehnten Jahrhundert schneller wurden, häuften sich tödliche Unfälle. Nun ließen reiche Hausbesitzer vor ihren Türen Steinplatten legen, zuerst übrigens, um ihre Schuhe zu schonen.',
        'عندما صارت العربات أسرع في القرن الثامن عشر كثرت الحوادث القاتلة. فأمر أصحاب البيوت الأغنياء بوضع ألواح حجرية أمام أبوابهم، وأولاً في الواقع لحماية أحذيتهم.',
      ),
      DialogueLine(
        'Stadtforscher',
        'Mit dem Gehweg entstand etwas Neues: der Spaziergang in der Stadt. Plötzlich konnte man stehen bleiben, Schaufenster betrachten und sich zeigen. Ohne Bürgersteig gäbe es keine Cafés im Freien.',
        'مع الرصيف نشأ شيء جديد: النزهة في المدينة. صار ممكناً فجأة أن يتوقّف المرء وينظر إلى الواجهات ويُظهر نفسه. بلا رصيف لما وُجدت مقاهٍ في الهواء الطلق.',
      ),
      DialogueLine(
        'Stadtforscher',
        'Heute wird dieser Platz wieder eng. Roller, Lieferkisten, Ladestationen und Mülltonnen drängen auf denselben Streifen. Wer einen Kinderwagen schiebt, weiß genau, wovon ich spreche.',
        'واليوم يضيق هذا المكان من جديد. السكوترات وصناديق التوصيل ومحطّات الشحن وحاويات القمامة تتزاحم على الشريط نفسه. من يدفع عربة أطفال يعرف جيداً عمّا أتكلّم.',
      ),
      DialogueLine(
        'Stadtforscher',
        'Meine Forderung ist daher schlicht: zwei Meter fünfzig, und zwar überall. So breit muss ein Gehweg sein, damit sich zwei Menschen im Rollstuhl begegnen können.',
        'لذلك مطلبي بسيط: متران ونصف، وفي كل مكان. هذا هو العرض اللازم للرصيف حتى يمكن لشخصين على كرسيّين متحرّكين أن يمرّ أحدهما بالآخر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt er über die Zeit nach Pompeji?',
        options: [
          'Die Wege wurden breiter.',
          'Fußgänger mussten bezahlen.',
          'Es gab lange keine Gehwege mehr.',
        ],
        answer: 2,
        explanation: '[[Danach verschwanden sie für über tausend Jahre]]: كان الجميع يمشون في الوحل نفسه.',
      ),
      ListeningQuestion(
        'Warum legten Hausbesitzer zuerst Steine?',
        options: [
          'Damit ihre Schuhe sauber blieben.',
          'Damit die Kutschen langsamer fuhren.',
          'Damit Cafés entstehen konnten.',
        ],
        answer: 0,
        explanation:
            '[[um ihre Schuhe zu schonen]]: [[schonen]] يعني حافظ على الشيء.',
      ),
      ListeningQuestion(
        'Was wurde durch den Gehweg möglich?',
        options: [
          'Schnellerer Verkehr.',
          'Das Bummeln in der Stadt.',
          'Der Handel mit Tieren.',
        ],
        answer: 1,
        explanation: '[[der Spaziergang in der Stadt]]: والنظر إلى الواجهات والجلوس في المقاهي.',
      ),
      ListeningQuestion(
        'Welches Problem gibt es heute?',
        options: [
          'Die Steine sind zu alt.',
          'Es gibt zu viele Spaziergänger.',
          'Zu viele Dinge stehen im Weg.',
        ],
        answer: 2,
        explanation: '[[drängen auf denselben Streifen]]: السكوترات والصناديق والحاويات.',
      ),
      ListeningQuestion(
        'Warum fordert er 2,50 Meter?',
        options: [
          'Damit zwei Rollstühle aneinander vorbeikommen.',
          'Damit Roller dort fahren können.',
          'Damit Platz für Bäume bleibt.',
        ],
        answer: 0,
        explanation: '[[damit sich zwei Menschen im Rollstuhl begegnen können]]: هذا هو العرض الذي يكفي للجميع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-33',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Die Reise ohne Flugzeug',
    title: 'رحلة بلا طائرة',
    lines: [
      DialogueLine(
        'Hannah',
        'Milan, stimmt es, dass du mit dem Zug nach Marokko fahren willst? Mit dem Flugzeug bist du in vier Stunden da!',
        'ميلان، هل صحيح أنك تريد السفر إلى المغرب بالقطار؟ بالطائرة تصل في أربع ساعات!',
      ),
      DialogueLine(
        'Milan',
        'Eben deshalb. Letztes Jahr bin ich nach Griechenland geflogen und habe drei Tage gebraucht, bis ich innerlich auch angekommen war. Diesmal soll die Fahrt schon zum Urlaub gehören.',
        'لهذا السبب بالضبط. طرت السنة الماضية إلى اليونان واحتجت إلى ثلاثة أيام حتى وصلت من الداخل أيضاً. هذه المرّة أريد أن تكون الرحلة نفسها جزءاً من العطلة.',
      ),
      DialogueLine('Hannah', 'Und wie lange dauert das?', 'وكم يستغرق ذلك؟'),
      DialogueLine(
        'Milan',
        'Zweieinhalb Tage, wenn alles klappt. Ich übernachte in Barcelona, fahre dann bis in den Süden Spaniens und nehme dort die Fähre. Die Überfahrt dauert nur eine Stunde.',
        'يومان ونصف إذا سار كل شيء جيداً. أبيت في برشلونة، ثم أسافر إلى جنوب إسبانيا وآخذ من هناك العبّارة. العبور يستغرق ساعة واحدة فقط.',
      ),
      DialogueLine(
        'Hannah',
        'Billiger ist es vermutlich auch nicht, oder?',
        'وليس أرخص على الأرجح، أليس كذلك؟',
      ),
      DialogueLine(
        'Milan',
        'Nein, leider fast doppelt so teuer. Das ist eigentlich verrückt, aber ich verzichte dafür auf das teure Hotel und wohne bei einer Familie.',
        'لا، للأسف الضعف تقريباً. هذا جنون في الحقيقة، لكني أستغني مقابل ذلك عن الفندق الغالي وأسكن عند عائلة.',
      ),
      DialogueLine(
        'Hannah',
        'Weißt du was? Ich habe im Juni noch zwei Wochen Urlaub übrig. Ist in deinem Abteil noch ein Platz frei?',
        'أتدري؟ بقي لي في يونيو أسبوعا إجازة. هل ما زال هناك مكان في مقصورتك؟',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum fährt Milan mit dem Zug?',
        options: [
          'Er hat Angst vor dem Fliegen.',
          'Der Zug ist günstiger.',
          'Er möchte die Reise selbst genießen.',
        ],
        answer: 2,
        explanation: '[[soll die Fahrt schon zum Urlaub gehören]]: الطريق جزء من العطلة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Überfahrt mit dem Schiff dauert länger als einen Tag.',
        correct: false,
        explanation: '[[Die Überfahrt dauert nur eine Stunde]]: يومان ونصف هي الرحلة كلّها.',
      ),
      ListeningQuestion(
        'Wo spart Milan Geld?',
        options: ['Beim Essen.', 'Bei der Unterkunft.', 'Bei der Fahrkarte.'],
        answer: 1,
        explanation:
            '[[ich verzichte dafür auf das teure Hotel]]: يسكن عند عائلة.',
      ),
      ListeningQuestion.trueFalse(
        'Hannah hätte Lust mitzukommen.',
        correct: true,
        explanation: '[[Ist in deinem Abteil noch ein Platz frei]]: سؤالها يعني أنها تريد السفر معه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-34',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Bäuerin und das Wetter',
    title: 'المزارعة والطقس',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Thiele, Ihre Familie betreibt seit fünf Generationen Landwirtschaft in Brandenburg. Was machen Sie heute anders als Ihr Großvater?',
        'سيدة تيله، تعمل عائلتك في الزراعة في براندنبورغ منذ خمسة أجيال. ماذا تفعلين اليوم خلافاً لجدّك؟',
      ),
      DialogueLine(
        'Frau Thiele',
        'Fast alles. Er säte Mitte April, ich beginne im März, weil es im Mai oft schon keinen Tropfen mehr regnet. Und wo er Kartoffeln hatte, wachsen bei mir Kichererbsen.',
        'كل شيء تقريباً. كان يزرع في منتصف أبريل، وأنا أبدأ في مارس لأنه غالباً لا تنزل قطرة مطر في مايو. وحيث كانت بطاطاه ينمو عندي الحمّص.',
      ),
      DialogueLine(
        'Moderator',
        'Kichererbsen in Brandenburg? Was sagten die Nachbarn?',
        'حمّص في براندنبورغ؟ وماذا قال الجيران؟',
      ),
      DialogueLine(
        'Frau Thiele',
        'Sie haben gefragt, ob ich jetzt auch Kamele kaufe. Im ersten Jahr hatten sie sogar recht, da haben die Hasen alles gefressen. Seit dem dritten Jahr verkaufe ich die gesamte Ernte im Voraus.',
        'سألوا هل سأشتري الآن جمالاً أيضاً. في السنة الأولى كانوا محقّين حتى، فقد أكلت الأرانب كل شيء. ومنذ السنة الثالثة أبيع المحصول كلّه مسبقاً.',
      ),
      DialogueLine(
        'Moderator',
        'Verlassen Sie sich auf Wetter-Apps?',
        'هل تعتمدين على تطبيقات الطقس؟',
      ),
      DialogueLine(
        'Frau Thiele',
        'Für die nächsten zwei Tage ja. Danach schaue ich lieber auf die Schwalben. Im Ernst: Wichtiger als jede Vorhersage ist der Boden. Ich pflüge kaum noch, dadurch hält die Erde das Wasser viel länger.',
        'لليومين القادمين نعم. بعدها أفضّل أن أنظر إلى السنونو. بجدّ: الأهمّ من كل توقّع هو التربة. لم أعد أحرث إلا نادراً، فتحتفظ الأرض بالماء مدّة أطول بكثير.',
      ),
      DialogueLine(
        'Moderator',
        'Wird die sechste Generation weitermachen?',
        'هل سيواصل الجيل السادس؟',
      ),
      DialogueLine(
        'Frau Thiele',
        'Mein Sohn studiert Informatik. Früher hätte mich das traurig gemacht. Neulich hat er mir aber eine Steuerung für die Pumpen programmiert, und seitdem kommt er jedes Wochenende.',
        'ابني يدرس المعلوماتية. كان ذلك سيحزنني قديماً. لكنه برمج لي مؤخّراً نظام تحكّم للمضخّات، ومنذ ذلك الحين يأتي كل نهاية أسبوع.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum sät Frau Thiele früher als ihr Großvater?',
        options: [
          'Weil der Regen später fehlt.',
          'Weil Maschinen schneller sind.',
          'Weil sie mehr Felder hat.',
        ],
        answer: 0,
        explanation: '[[weil es im Mai oft schon keinen Tropfen mehr regnet]]: الجفاف يأتي أبكر.',
      ),
      ListeningQuestion(
        'Wie war das erste Jahr mit den Kichererbsen?',
        options: ['Sehr erfolgreich.', 'Ein Misserfolg.', 'Zu nass.'],
        answer: 1,
        explanation: '[[da haben die Hasen alles gefressen]]: النجاح جاء في السنة الثالثة.',
      ),
      ListeningQuestion(
        'Worauf kommt es ihr am meisten an?',
        options: [
          'Auf genaue Vorhersagen.',
          'Auf moderne Maschinen.',
          'Auf einen Boden, der Wasser speichert.',
        ],
        answer: 2,
        explanation: '[[dadurch hält die Erde das Wasser viel länger]]: لذلك لا تحرث إلا نادراً.',
      ),
      ListeningQuestion(
        'Was tut ihr Sohn?',
        options: [
          'Er will den Hof nicht mehr sehen.',
          'Er hilft ihr mit seinem Fachwissen.',
          'Er übernimmt den Hof im nächsten Jahr.',
        ],
        answer: 1,
        explanation: '[[eine Steuerung für die Pumpen programmiert]]: يدرس المعلوماتية ويساعدها بها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-35',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Was gute Teams ausmacht',
    title: 'محاضرة: ما الذي يصنع فريقاً جيداً',
    lines: [
      DialogueLine(
        'Beraterin',
        'Guten Morgen! Stellen Sie sich zwei Krankenhausteams vor. Das eine meldet im Monat zwei Fehler, das andere zwanzig. Von welchem Team möchten Sie operiert werden?',
        'صباح الخير! تخيّلوا فريقين في مستشفى. الأول يبلّغ عن خطأين في الشهر، والثاني عن عشرين. أيّ فريق تريدون أن يجري لكم العملية؟',
      ),
      DialogueLine(
        'Beraterin',
        'Die meisten wählen das erste. Untersuchungen zeigen jedoch: Oft ist das zweite besser. Es macht nämlich nicht mehr Fehler, es spricht nur offener darüber.',
        'أغلب الناس يختارون الأول. لكن الدراسات تبيّن أن الثاني أفضل غالباً. فهو لا يخطئ أكثر، بل يتحدّث عن أخطائه بصراحة أكبر.',
      ),
      DialogueLine(
        'Beraterin',
        'Wer Angst hat, ausgelacht oder bestraft zu werden, der schweigt. Und wer schweigt, von dem kann niemand lernen. Deshalb ist das Gefühl von Sicherheit wichtiger als die Intelligenz der einzelnen Mitglieder.',
        'من يخاف أن يُضحك عليه أو يُعاقب يسكت. ومن يسكت لا يستطيع أحد أن يتعلّم منه. لذلك الشعور بالأمان أهمّ من ذكاء كل عضو وحده.',
      ),
      DialogueLine(
        'Beraterin',
        'Wie entsteht dieses Gefühl? Nicht durch einen gemeinsamen Ausflug in den Klettergarten. Es entsteht, wenn die Chefin als Erste sagt: „Das habe ich falsch eingeschätzt.“',
        'كيف ينشأ هذا الشعور؟ ليس برحلة مشتركة إلى حديقة التسلّق. ينشأ عندما تقول المديرة أولاً: «لقد أخطأت التقدير».',
      ),
      DialogueLine(
        'Beraterin',
        'Ein zweiter Punkt ist die Redezeit. In erfolgreichen Gruppen sprechen am Ende des Tages alle ungefähr gleich viel. Redet immer nur einer, sinkt die Leistung, auch wenn dieser eine sehr klug ist.',
        'والنقطة الثانية هي وقت الكلام. في المجموعات الناجحة يتكلّم الجميع في نهاية اليوم بالقدر نفسه تقريباً. وإذا تكلّم واحد فقط دائماً انخفض الأداء حتى لو كان ذكياً جداً.',
      ),
      DialogueLine(
        'Beraterin',
        'Probieren Sie in Ihrer nächsten Besprechung Folgendes: Bitten Sie zuerst die jüngste Person um ihre Meinung und den Chef zuletzt. Sie werden Dinge hören, die sonst nie jemand ausspricht.',
        'جرّبوا في اجتماعكم القادم ما يلي: اطلبوا رأي أصغر شخص أولاً ورأي المدير أخيراً. ستسمعون أشياء لا يقولها أحد عادة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum meldet das bessere Team mehr Fehler?',
        options: [
          'Es arbeitet schneller.',
          'Es hat mehr Patienten.',
          'Es redet ehrlicher darüber.',
        ],
        answer: 2,
        explanation: '[[es spricht nur offener darüber]]: وليس لأنه يخطئ أكثر.',
      ),
      ListeningQuestion(
        'Was ist laut der Referentin am wichtigsten?',
        options: [
          'Dass niemand Angst haben muss.',
          'Dass alle sehr intelligent sind.',
          'Dass die Aufgaben klar sind.',
        ],
        answer: 0,
        explanation: '[[ist das Gefühl von Sicherheit wichtiger als die Intelligenz]]: الخائف يسكت، ولا أحد يتعلّم منه.',
      ),
      ListeningQuestion(
        'Wie fördert eine Chefin dieses Gefühl?',
        options: [
          'Durch Ausflüge.',
          'Indem sie eigene Fehler zugibt.',
          'Durch höhere Gehälter.',
        ],
        answer: 1,
        explanation: '[[Das habe ich falsch eingeschätzt]]: تقول ذلك هي أولاً.',
      ),
      ListeningQuestion(
        'Was gilt für erfolgreiche Gruppen?',
        options: [
          'Der Klügste führt das Gespräch.',
          'Es wird wenig geredet.',
          'Alle kommen gleichmäßig zu Wort.',
        ],
        answer: 2,
        explanation: '[[sprechen am Ende des Tages alle ungefähr gleich viel]]: لا يسيطر واحد فقط على الكلام.',
      ),
      ListeningQuestion(
        'Wer soll in der Besprechung zuerst sprechen?',
        options: ['Das jüngste Mitglied.', 'Der Chef.', 'Wer am meisten weiß.'],
        answer: 0,
        explanation: '[[Bitten Sie zuerst die jüngste Person um ihre Meinung]]: والمدير أخيراً حتى لا يؤثّر في الآخرين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-36',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Urlaub mit den Kollegen?',
    title: 'نقاش: رحلات الشركة',
    lines: [
      DialogueLine(
        'Frau Yildirim',
        'Ich bin Selin Yildirim, Personalchefin in einem mittelgroßen Betrieb. Einmal im Jahr fahren wir zwei Tage in die Berge. Wer zusammen gewandert ist, streitet danach weniger im Büro.',
        'أنا سيلين يلدرم، مديرة الموظّفين في شركة متوسّطة. مرّة في السنة نذهب يومين إلى الجبال. من مشوا معاً يتشاجرون بعدها أقلّ في المكتب.',
      ),
      DialogueLine(
        'Herr Busch',
        'Thomas Busch, Buchhalter. Ich mag meine Kollegen, wirklich. Aber ich muss sie nicht im Schlafanzug sehen. Nach vierzig Stunden pro Woche gehört das Wochenende meiner Familie.',
        'توماس بوش، محاسب. أحبّ زملائي حقّاً. لكن ليس من الضروري أن أراهم بملابس النوم. بعد أربعين ساعة في الأسبوع تكون عطلة نهاية الأسبوع لعائلتي.',
      ),
      DialogueLine(
        'Frau Yildirim',
        'Bei uns findet das selbstverständlich in der Arbeitszeit statt, Donnerstag und Freitag. Am Wochenende hätte ich dafür auch kein Verständnis.',
        'عندنا يجري ذلك بالطبع في وقت العمل، الخميس والجمعة. ما كنت لأتفهّم ذلك في نهاية الأسبوع أنا أيضاً.',
      ),
      DialogueLine(
        'Herr Busch',
        'Das ist schon besser als in meiner alten Firma. Trotzdem bleibt ein Druck: Offiziell ist es freiwillig, aber wer absagt, gilt schnell als Außenseiter.',
        'هذا أفضل ممّا في شركتي القديمة. ومع ذلك يبقى ضغط: رسمياً المشاركة اختيارية، لكن من يعتذر يُعدّ بسرعة منعزلاً.',
      ),
      DialogueLine(
        'Frau Yildirim',
        'Diesen Druck gibt es, das will ich nicht leugnen. Deshalb frage ich nie nach dem Grund, wenn jemand zu Hause bleibt.',
        'هذا الضغط موجود، لا أريد أن أنكره. لذلك لا أسأل أبداً عن السبب إذا بقي أحد في بيته.',
      ),
      DialogueLine(
        'Herr Busch',
        'Mir würde ein gemeinsames Mittagessen im Monat reichen. Da lernt man sich auch kennen, es kostet wenig, und abends liege ich im eigenen Bett.',
        'يكفيني غداء مشترك في الشهر. نتعارف هناك أيضاً، ويكلّف قليلاً، وفي المساء أنام في سريري.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Gemeinsame Ausflüge verringern Konflikte.“',
        options: ['Frau Yildirim', 'Herr Busch', 'Beide'],
        answer: 0,
        explanation:
            '[[streitet danach weniger im Büro]]: هذا رأي مديرة الموظّفين.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die freien Tage sollten frei bleiben.“',
        options: ['Frau Yildirim', 'Herr Busch', 'Beide'],
        answer: 2,
        explanation: '[[gehört das Wochenende meiner Familie … Am Wochenende hätte ich dafür auch kein Verständnis]]: كلاهما ضدّ الرحلات في نهاية الأسبوع.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man traut sich nicht immer, Nein zu sagen.“',
        options: ['Frau Yildirim', 'Herr Busch', 'Beide'],
        answer: 2,
        explanation: '[[wer absagt, gilt schnell als Außenseiter … Diesen Druck gibt es]]: هي تعترف بوجود هذا الضغط.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Warum jemand nicht mitkommt, ist seine Sache.“',
        options: ['Frau Yildirim', 'Herr Busch', 'Beide'],
        answer: 0,
        explanation:
            '[[frage ich nie nach dem Grund]]: هكذا تحترم من لا يريد المشاركة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Zusammen zu essen genügt völlig.“',
        options: ['Frau Yildirim', 'Herr Busch', 'Beide'],
        answer: 1,
        explanation: '[[ein gemeinsames Mittagessen im Monat reichen]]: هذا بديله للرحلة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-37',
    levelCode: 'B2',
    kind: ListeningKind.message,
    plays: 1,
    titleGerman: 'Rückruf aus dem Reisebüro',
    title: 'اتصال من وكالة السفر',
    lines: [
      DialogueLine(
        'Frau Peters',
        'Guten Tag, Herr Mansour, hier Peters vom Reisebüro am Markt. Sie hatten mich gebeten zu klären, ob Sie Ihre Reise nach Island noch verschieben können.',
        'مرحباً سيد منصور، معك بيترز من وكالة السفر في ساحة السوق. طلبت منّي أن أستوضح هل ما زال ممكناً تأجيل رحلتك إلى آيسلندا.',
      ),
      DialogueLine(
        'Frau Peters',
        'Der Veranstalter ist zum Glück entgegenkommend. Eine Umbuchung auf September wäre möglich, allerdings verlangt er dafür hundertzwanzig Euro pro Person. Eine Absage käme Sie mit sechzig Prozent des Preises deutlich teurer.',
        'منظّم الرحلة متعاون لحسن الحظّ. التغيير إلى سبتمبر ممكن، لكنه يطلب مقابله مئة وعشرين يورو للشخص. أما الإلغاء فيكلّفك ستين بالمئة من الثمن، أي أكثر بكثير.',
      ),
      DialogueLine(
        'Frau Peters',
        'Nun habe ich aber in Ihren Unterlagen entdeckt, dass Sie mit Ihrer Kreditkarte automatisch versichert sind. Bei Krankheit übernimmt die Versicherung sämtliche Kosten, vorausgesetzt, ein Arzt bestätigt sie.',
        'لكني اكتشفت في أوراقك أنك مؤمَّن تلقائياً ببطاقتك الائتمانية. في حالة المرض يتحمّل التأمين كل التكاليف، بشرط أن يؤكّدها طبيب.',
      ),
      DialogueLine(
        'Frau Peters',
        'Da Sie sich ja das Bein gebrochen haben, dürfte das kein Problem sein. Lassen Sie sich also bitte ein Attest geben, bevor Sie irgendetwas unterschreiben, und schicken Sie es mir möglichst noch diese Woche.',
        'وبما أنك كسرت ساقك فلن تكون هذه مشكلة على الأرجح. اطلب إذن شهادة طبية قبل أن توقّع أيّ شيء، وأرسلها إليّ هذا الأسبوع إن أمكن.',
      ),
      DialogueLine(
        'Frau Peters',
        'Um den Rest kümmere ich mich. Ach ja, und das Hotel hat mir erzählt, dass man im September dort die Nordlichter sieht. Vielleicht war der Sturz ja doch für etwas gut. Gute Besserung!',
        'أنا أهتمّ بالباقي. وبالمناسبة أخبرني الفندق أن الشفق القطبي يُرى هناك في سبتمبر. ربما كانت للسقطة فائدة في النهاية. أتمنّى لك الشفاء!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was kostet am meisten?',
        options: [
          'Die Reise zu verschieben.',
          'Die Reise abzusagen.',
          'Die Versicherung.',
        ],
        answer: 1,
        explanation: '[[mit sechzig Prozent des Preises deutlich teurer]]: أما التغيير فمئة وعشرون يورو للشخص.',
      ),
      ListeningQuestion(
        'Was hat Frau Peters herausgefunden?',
        options: [
          'Herr Mansour ist bereits versichert.',
          'Das Hotel ist geschlossen.',
          'Der Flug wurde gestrichen.',
        ],
        answer: 0,
        explanation: '[[dass Sie mit Ihrer Kreditkarte automatisch versichert sind]]: لذلك قد لا يدفع شيئاً.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Mansour kann wegen einer Verletzung nicht reisen.',
        correct: true,
        explanation:
            '[[Da Sie sich ja das Bein gebrochen haben]]: كسر في الساق.',
      ),
      ListeningQuestion(
        'Was soll er zuerst tun?',
        options: [
          'Das Formular unterschreiben.',
          'Das Hotel anrufen.',
          'Eine Bescheinigung vom Arzt besorgen.',
        ],
        answer: 2,
        explanation: '[[Lassen Sie sich also bitte ein Attest geben]]: [[Attest]] هي الشهادة الطبية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-38',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Laufen mit einem Bein',
    title: 'الجري بساق واحدة',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Amari, vor sechs Jahren haben Sie bei einem Motorradunfall ein Bein verloren. Letzten Sonntag sind Sie einen Marathon gelaufen. Wie geht das?',
        'سيد عمّاري، قبل ستّ سنوات فقدت ساقاً في حادث درّاجة نارية. ويوم الأحد الماضي ركضت ماراثوناً. كيف ذلك؟',
      ),
      DialogueLine(
        'Herr Amari',
        'Langsam! Ich habe über sechs Stunden gebraucht, die Straßenreinigung hat mich zweimal überholt. Vor dem Unfall bin ich übrigens keine hundert Meter freiwillig gelaufen.',
        'ببطء! احتجت أكثر من ستّ ساعات، وسبقتني سيارات تنظيف الشوارع مرّتين. وبالمناسبة لم أكن قبل الحادث أركض مئة متر برغبتي.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was hat sich danach geändert?',
        'وماذا تغيّر بعدها؟',
      ),
      DialogueLine(
        'Herr Amari',
        'In der Klinik lag neben mir ein Junge von neun Jahren mit dem gleichen Problem. Er wollte wissen, ob man mit so einem Bein Fußball spielen kann. Ich hatte keine Ahnung, also musste ich es ausprobieren.',
        'في المستشفى كان بجانبي ولد في التاسعة بالمشكلة نفسها. أراد أن يعرف هل يمكن لعب كرة القدم بساق كهذه. لم أكن أعرف، فكان عليّ أن أجرّب.',
      ),
      DialogueLine(
        'Moderatorin',
        'Gab es Momente, in denen Sie aufgeben wollten?',
        'هل كانت هناك لحظات أردت فيها أن تستسلم؟',
      ),
      DialogueLine(
        'Herr Amari',
        'Beim Marathon bei Kilometer dreißig. Schlimmer war aber der Kampf mit der Krankenkasse. Zwei Jahre lang haben wir darüber gestritten, ob ein Laufbein notwendig oder Luxus sei.',
        'في الماراثون عند الكيلومتر الثلاثين. لكن الأسوأ كان الصراع مع شركة التأمين الصحي. تنازعنا سنتين هل الساق الرياضية ضرورية أم رفاهية.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und wie ist es ausgegangen?',
        'وكيف انتهى الأمر؟',
      ),
      DialogueLine(
        'Herr Amari',
        'Vor Gericht, zu meinen Gunsten. Seitdem berate ich ehrenamtlich andere Betroffene. Der Junge ist heute fünfzehn und steht bei uns im Verein im Tor.',
        'في المحكمة، لصالحي. ومنذ ذلك الحين أقدّم المشورة متطوّعاً لمن هم في حالتي. والولد عمره اليوم خمسة عشر عاماً ويحرس المرمى في نادينا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt Herr Amari über seinen Marathon?',
        options: [
          'Er war sehr schnell.',
          'Er musste aufhören.',
          'Er hat lange gebraucht.',
        ],
        answer: 2,
        explanation: '[[Ich habe über sechs Stunden gebraucht]]: يمزح بأن سيارات التنظيف سبقته.',
      ),
      ListeningQuestion(
        'Warum begann er mit Sport?',
        options: [
          'Wegen der Frage eines Kindes.',
          'Auf Rat des Arztes.',
          'Weil er schon immer gern lief.',
        ],
        answer: 0,
        explanation: '[[Er wollte wissen, ob man mit so einem Bein Fußball spielen kann]]: فجرّب ليعرف الجواب.',
      ),
      ListeningQuestion(
        'Was war für ihn das Schwierigste?',
        options: [
          'Die Kilometer nach der Dreißig.',
          'Der Streit mit der Versicherung.',
          'Die Zeit in der Klinik.',
        ],
        answer: 1,
        explanation: '[[Schlimmer war aber der Kampf mit der Krankenkasse]]: استمرّ سنتين.',
      ),
      ListeningQuestion(
        'Was macht er heute neben dem Laufen?',
        options: [
          'Er arbeitet als Anwalt.',
          'Er trainiert Kinder.',
          'Er hilft Menschen in ähnlicher Lage.',
        ],
        answer: 2,
        explanation: '[[berate ich ehrenamtlich andere Betroffene]]: [[ehrenamtlich]] يعني متطوّعاً بلا أجر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-39',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Lesen auf Papier und Bildschirm',
    title: 'محاضرة: القراءة على الورق والشاشة',
    lines: [
      DialogueLine(
        'Leseforscherin',
        'Meine Damen und Herren, wann haben Sie zuletzt einen langen Text am Bildschirm wirklich bis zum Ende gelesen? Ich meine lesen, nicht mit dem Daumen darüberwischen.',
        'سيداتي سادتي، متى قرأتم آخر مرّة نصّاً طويلاً على الشاشة حتى النهاية فعلاً؟ أقصد قراءة، لا تمريراً بالإبهام.',
      ),
      DialogueLine(
        'Leseforscherin',
        'Wir haben dreihundert Schülern denselben Text gegeben, der einen Hälfte gedruckt, der anderen auf dem Tablet. Die Gruppe mit dem Tablet war schneller fertig und überzeugt, alles verstanden zu haben.',
        'أعطينا ثلاثمئة تلميذ النصّ نفسه، نصفهم مطبوعاً والنصف الآخر على جهاز لوحي. مجموعة الجهاز انتهت أسرع وكانت مقتنعة بأنها فهمت كل شيء.',
      ),
      DialogueLine(
        'Leseforscherin',
        'Im Test schnitt sie jedoch schlechter ab, besonders bei Fragen nach Zusammenhängen. Einzelne Fakten wussten beide Gruppen gleich gut.',
        'لكنها كانت أضعف في الاختبار، خصوصاً في الأسئلة عن العلاقات بين الأفكار. أما الحقائق المفردة فعرفتها المجموعتان بالقدر نفسه.',
      ),
      DialogueLine(
        'Leseforscherin',
        'Woran liegt das? Ein Buch hat Orte. Wir erinnern uns, dass eine Stelle links unten stand, ziemlich am Anfang. Auf dem Bildschirm fließt alles, und dem Gedächtnis fehlt die Landkarte.',
        'ما سبب ذلك؟ للكتاب أماكن. نتذكّر أن موضعاً ما كان في الأسفل يساراً، قرب البداية. أما على الشاشة فكل شيء يجري، وتنقص الذاكرة خريطتها.',
      ),
      DialogueLine(
        'Leseforscherin',
        'Ich bin trotzdem keine Feindin der Technik. Für Nachrichten, zum Nachschlagen und für Menschen mit schwachen Augen sind Bildschirme ein Segen.',
        'ومع ذلك لست عدوّة للتقنية. الشاشات نعمة للأخبار وللبحث السريع ولضعاف البصر.',
      ),
      DialogueLine(
        'Leseforscherin',
        'Aber was Sie behalten möchten, das drucken Sie aus. Und nehmen Sie einen Bleistift dazu! Wer am Rand widerspricht, hat garantiert mitgedacht.',
        'لكن ما تريدون أن يبقى في ذاكرتكم اطبعوه. وخذوا معه قلم رصاص! من يعترض في الهامش يكون قد فكّر بالتأكيد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie arbeitete die Gruppe mit dem Tablet?',
        options: [
          'Langsam, aber gründlich.',
          'Schnell und zu selbstsicher.',
          'Schnell und mit besseren Ergebnissen.',
        ],
        answer: 1,
        explanation:
            '[[überzeugt, alles verstanden zu haben]]: لكن نتيجتها كانت أضعف.',
      ),
      ListeningQuestion(
        'Wobei gab es keinen Unterschied?',
        options: [
          'Bei einzelnen Tatsachen.',
          'Bei Zusammenhängen.',
          'Beim Lesetempo.',
        ],
        answer: 0,
        explanation: '[[Einzelne Fakten wussten beide Gruppen gleich gut]]: الفرق في فهم العلاقات فقط.',
      ),
      ListeningQuestion(
        'Welchen Vorteil hat das Papier?',
        options: [
          'Es ist angenehmer für die Augen.',
          'Man kann es besser verschenken.',
          'Man erinnert sich, wo etwas stand.',
        ],
        answer: 2,
        explanation:
            '[[dass eine Stelle links unten stand]]: للذاكرة خريطة في الكتاب.',
      ),
      ListeningQuestion(
        'Wofür findet sie Bildschirme gut?',
        options: [
          'Für lange Romane.',
          'Für kurze Informationen.',
          'Für Prüfungen.',
        ],
        answer: 1,
        explanation: '[[Für Nachrichten, zum Nachschlagen]]: [[nachschlagen]] يعني بحث عن معلومة.',
      ),
      ListeningQuestion(
        'Was soll man mit wichtigen Texten tun?',
        options: [
          'Sie laut vorlesen.',
          'Sie zweimal lesen.',
          'Sie drucken und mit einem Stift lesen.',
        ],
        answer: 2,
        explanation: '[[nehmen Sie einen Bleistift dazu]]: الكتابة في الهامش تساعد على التفكير.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-40',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Mitbewohner und die Katze',
    title: 'رفيق السكن والقطّة',
    lines: [
      DialogueLine(
        'Ivana',
        'Lukas, wir müssen über die Katze reden. Du hast gesagt, sie bleibt eine Woche. Das war im August.',
        'لوكاس، يجب أن نتحدّث عن القطّة. قلت إنها ستبقى أسبوعاً. كان ذلك في أغسطس.',
      ),
      DialogueLine(
        'Lukas',
        'Ich weiß. Meine Schwester wollte sie nach dem Umzug abholen, aber ihr neuer Vermieter erlaubt keine Tiere. Und ins Tierheim bringe ich sie nicht.',
        'أعرف. أرادت أختي أن تأخذها بعد الانتقال، لكن صاحب البيت الجديد لا يسمح بالحيوانات. ولن آخذها إلى الملجأ.',
      ),
      DialogueLine(
        'Ivana',
        'Das verlangt ja auch niemand. Ich habe sie sogar gern. Aber seit Wochen niese ich jeden Morgen, und gestern hat der Arzt bestätigt, dass es an den Haaren liegt.',
        'لا أحد يطلب ذلك. بل إني أحبّها. لكني أعطس كل صباح منذ أسابيع، وأمس أكّد الطبيب أن السبب هو الشعر.',
      ),
      DialogueLine(
        'Lukas',
        'Oh, das wusste ich nicht! Warum hast du denn nichts gesagt? Dann muss ich natürlich schnell eine Lösung finden.',
        'آه، لم أكن أعرف! لماذا لم تقولي شيئاً؟ إذن يجب أن أجد حلاً بسرعة بالطبع.',
      ),
      DialogueLine(
        'Ivana',
        'Ich habe vielleicht schon eine. Frau Engel im Erdgeschoss hat ihren Kater im Frühjahr verloren. Sie fragt mich jedes Mal, wie es unserer Katze geht.',
        'ربما لديّ حلّ. السيدة إنغل في الطابق الأرضي فقدت قطّها في الربيع. وتسألني كل مرّة عن حال قطّتنا.',
      ),
      DialogueLine(
        'Lukas',
        'Das wäre perfekt! Dann könnte ich sie jeden Tag besuchen, und meine Schwester auch. Ich backe einen Kuchen, und wir klingeln heute Abend bei ihr.',
        'سيكون ذلك مثالياً! عندها أستطيع أن أزورها كل يوم، وأختي أيضاً. سأخبز كعكة ونقرع بابها هذا المساء.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kann die Schwester die Katze nicht nehmen?',
        options: [
          'Sie ist allergisch.',
          'Sie ist ins Ausland gezogen.',
          'In ihrer Wohnung sind Tiere verboten.',
        ],
        answer: 2,
        explanation: '[[ihr neuer Vermieter erlaubt keine Tiere]]: أما الحساسية فعند إيفانا.',
      ),
      ListeningQuestion.trueFalse(
        'Ivana mag die Katze nicht.',
        correct: false,
        explanation: '[[Ich habe sie sogar gern]]: المشكلة صحّية فقط.',
      ),
      ListeningQuestion(
        'Wer könnte die Katze nehmen?',
        options: ['Eine Nachbarin.', 'Der Arzt.', 'Lukas’ Freundin.'],
        answer: 0,
        explanation: '[[Frau Engel im Erdgeschoss hat ihren Kater im Frühjahr verloren]]: وهي تسأل عن القطّة دائماً.',
      ),
      ListeningQuestion.trueFalse(
        'Lukas gefällt der Vorschlag.',
        correct: true,
        explanation: '[[Das wäre perfekt]]: يستطيع أن يزور القطّة كل يوم.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-41',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Tätowierungen im Beruf',
    title: 'نقاش: الوشم في العمل',
    lines: [
      DialogueLine(
        'Frau Lindner',
        'Guten Tag, Christa Lindner, ich führe ein Hotel in dritter Generation. An der Rezeption möchte ich keine Tätowierungen am Hals oder im Gesicht. Der erste Eindruck zählt.',
        'مرحباً، كريستا ليندنر، أدير فندقاً في الجيل الثالث. لا أريد في الاستقبال وشماً على الرقبة أو الوجه. الانطباع الأول مهمّ.',
      ),
      DialogueLine(
        'Herr Popescu',
        'Andrei Popescu, ich bin Krankenpfleger und habe beide Arme tätowiert. Meine Patienten interessiert, ob ich vorsichtig bin, nicht, was auf meiner Haut steht.',
        'أندريه بوبيسكو، أنا ممرّض وذراعاي موشومتان. ما يهمّ مرضاي هو هل أنا حذر، لا ما كُتب على جلدي.',
      ),
      DialogueLine(
        'Frau Lindner',
        'An den Armen habe ich auch nichts dagegen. Mein bester Koch sieht aus wie ein Bilderbuch. Es geht mir nur um die Stellen, die man nicht verdecken kann.',
        'على الذراعين ليس لديّ اعتراض أنا أيضاً. أفضل طبّاخ عندي يبدو ككتاب مصوّر. الأمر يتعلّق عندي فقط بالمواضع التي لا يمكن تغطيتها.',
      ),
      DialogueLine(
        'Herr Popescu',
        'Aber wer entscheidet, was seriös ist? Früher galten lange Haare bei Männern als Skandal. In zehn Jahren lachen wir über diese Diskussion.',
        'لكن من يقرّر ما هو محترم؟ كان الشعر الطويل عند الرجال قديماً فضيحة. بعد عشر سنوات سنضحك من هذا النقاش.',
      ),
      DialogueLine(
        'Frau Lindner',
        'Mag sein, dass sich das ändert. Heute beschweren sich jedoch Gäste, und die bezahlen unsere Gehälter. Ich sage es Bewerbern immer offen, bevor sie unterschreiben.',
        'ربما يتغيّر ذلك. لكن الضيوف يشتكون اليوم، وهم من يدفع رواتبنا. أقول ذلك دائماً بصراحة للمتقدّمين قبل أن يوقّعوا.',
      ),
      DialogueLine(
        'Herr Popescu',
        'Offenheit ist das Wichtigste, da bin ich ganz bei Ihnen. Jungen Leuten rate ich übrigens, mit dem Hals zu warten, bis sie dreißig sind. Man wird nämlich auch selbst älter.',
        'الصراحة هي الأهمّ، أنا معك تماماً. وبالمناسبة أنصح الشباب بأن ينتظروا مع الرقبة حتى الثلاثين. فالمرء نفسه يكبر أيضاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Bei der Arbeit zählt vor allem, wie sorgfältig man ist.“',
        options: ['Frau Lindner', 'Herr Popescu', 'Beide'],
        answer: 1,
        explanation: '[[Meine Patienten interessiert, ob ich vorsichtig bin]]: لا يهمّهم ما على الجلد.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Tätowierte Arme sind kein Problem.“',
        options: ['Frau Lindner', 'Herr Popescu', 'Beide'],
        answer: 2,
        explanation: '[[habe beide Arme tätowiert … An den Armen habe ich auch nichts dagegen]]: المشكلة عندها في الرقبة والوجه فقط.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Meinung darüber wird sich bald ändern.“',
        options: ['Frau Lindner', 'Herr Popescu', 'Beide'],
        answer: 1,
        explanation: '[[In zehn Jahren lachen wir über diese Diskussion]]: يقارن ذلك بالشعر الطويل قديماً.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man muss Rücksicht auf die Kunden nehmen.“',
        options: ['Frau Lindner', 'Herr Popescu', 'Beide'],
        answer: 0,
        explanation:
            '[[Heute beschweren sich jedoch Gäste]]: والضيوف يدفعون الرواتب.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Regeln sollten von Anfang an klar gesagt werden.“',
        options: ['Frau Lindner', 'Herr Popescu', 'Beide'],
        answer: 2,
        explanation: '[[bevor sie unterschreiben … Offenheit ist das Wichtigste]]: يتّفقان على الصراحة قبل العقد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-42',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Warum wir Musik brauchen',
    title: 'محاضرة: لماذا نحتاج إلى الموسيقى',
    lines: [
      DialogueLine(
        'Musikwissenschaftler',
        'Verehrtes Publikum, kein Volk auf der Erde lebt ohne Musik. Das ist erstaunlich, denn satt macht sie nicht, und vor Kälte schützt sie auch nicht. Wozu also der Aufwand?',
        'جمهورنا الكريم، لا يوجد شعب على الأرض يعيش بلا موسيقى. هذا مدهش، فهي لا تُشبع ولا تحمي من البرد. فلماذا كل هذا الجهد إذن؟',
      ),
      DialogueLine(
        'Musikwissenschaftler',
        'Eine mögliche Antwort finden wir im Kinderzimmer. Lange bevor ein Baby Wörter versteht, beruhigt es sich bei einer Melodie. Eltern singen übrigens überall auf der Welt höher und langsamer, wenn sie mit Säuglingen sprechen.',
        'نجد جواباً محتملاً في غرفة الأطفال. قبل أن يفهم الرضيع الكلمات بوقت طويل يهدأ عند سماع لحن. والأهل في كل العالم يغنّون بصوت أعلى وأبطأ عندما يكلّمون الرضّع.',
      ),
      DialogueLine(
        'Musikwissenschaftler',
        'Eine zweite Antwort liefert der Chor. Wenn Menschen gemeinsam singen, gleichen sich nach wenigen Minuten ihr Atem und sogar ihr Herzschlag an. Aus Fremden wird für die Dauer eines Liedes eine Gruppe.',
        'والجواب الثاني يعطيه الكورال. عندما يغنّي الناس معاً يتوافق تنفّسهم بعد دقائق قليلة، بل حتى دقّات قلوبهم. فيصير الغرباء مجموعة ما دامت الأغنية.',
      ),
      DialogueLine(
        'Musikwissenschaftler',
        'Das wurde immer auch missbraucht. Jede Armee hatte ihre Lieder, und jeder Verkäufer kennt die Wirkung langsamer Klaviermusik auf unseren Geldbeutel.',
        'وقد أسيء استعمال ذلك دائماً أيضاً. كان لكل جيش أغانيه، وكل بائع يعرف أثر موسيقى البيانو البطيئة في محافظنا.',
      ),
      DialogueLine(
        'Musikwissenschaftler',
        'Dass Mozart Kinder klüger mache, ist hingegen ein Märchen. Untersucht wurden damals Studenten, und der Effekt war nach einer Viertelstunde verschwunden.',
        'أما أن موتسارت يجعل الأطفال أذكى فأسطورة. دُرس وقتها طلاب جامعة، واختفى الأثر بعد ربع ساعة.',
      ),
      DialogueLine(
        'Musikwissenschaftler',
        'Musik braucht diese Rechtfertigung auch gar nicht. Sie macht uns nicht klüger, sondern weniger allein. Und deshalb singen wir jetzt alle gemeinsam. Keine Angst, das Licht geht aus!',
        'والموسيقى لا تحتاج إلى هذا التبرير أصلاً. هي لا تجعلنا أذكى بل أقلّ وحدة. ولذلك سنغنّي الآن كلّنا معاً. لا تخافوا، سنطفئ الضوء!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was findet der Redner erstaunlich?',
        options: [
          'Dass Musik überall vorkommt, obwohl sie nicht lebensnotwendig wirkt.',
          'Dass es so viele Instrumente gibt.',
          'Dass Musik vor Kälte schützt.',
        ],
        answer: 0,
        explanation: '[[satt macht sie nicht, und vor Kälte schützt sie auch nicht]]: ومع ذلك توجد عند كل الشعوب.',
      ),
      ListeningQuestion(
        'Was tun Eltern überall gleich?',
        options: [
          'Sie spielen Klavier vor.',
          'Sie sprechen mit Babys in höherer Stimme.',
          'Sie singen besonders laut.',
        ],
        answer: 1,
        explanation: '[[höher und langsamer]]: عندما يكلّمون الرضّع.',
      ),
      ListeningQuestion(
        'Was geschieht beim gemeinsamen Singen?',
        options: [
          'Die Stimmen werden tiefer.',
          'Man wird schnell müde.',
          'Der Körper passt sich den anderen an.',
        ],
        answer: 2,
        explanation: '[[ihr Atem und sogar ihr Herzschlag an]]: [[sich angleichen]] يعني توافق.',
      ),
      ListeningQuestion(
        'Wie beurteilt er die Behauptung über Mozart?',
        options: [
          'Sie stimmt nicht.',
          'Sie gilt nur für Kinder.',
          'Sie ist gut bewiesen.',
        ],
        answer: 0,
        explanation: '[[der Effekt war nach einer Viertelstunde verschwunden]]: والدراسة كانت على طلاب لا أطفال.',
      ),
      ListeningQuestion(
        'Worin sieht er den Wert der Musik?',
        options: [
          'Sie bringt Geld ein.',
          'Sie verbindet Menschen.',
          'Sie fördert die Intelligenz.',
        ],
        answer: 1,
        explanation: '[[nicht klüger, sondern weniger allein]]: لذلك يدعو الجمهور إلى الغناء معاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-43',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Ein Koffer voller Briefe',
    title: 'حقيبة مليئة بالرسائل',
    lines: [
      DialogueLine(
        'Clara',
        'Anton, du glaubst nicht, was ich auf dem Flohmarkt gekauft habe! Einen alten Koffer für acht Euro, und darin lagen über hundert Liebesbriefe.',
        'أنطون، لن تصدّق ماذا اشتريت من سوق الأغراض المستعملة! حقيبة قديمة بثمانية يورو، وفيها أكثر من مئة رسالة حبّ.',
      ),
      DialogueLine(
        'Anton',
        'Und du hast sie gelesen? Ich weiß nicht, das ist doch privat.',
        'وقرأتِها؟ لا أدري، هذا أمر خاصّ.',
      ),
      DialogueLine(
        'Clara',
        'Nur die ersten drei, dann hatte ich ein schlechtes Gewissen. Sie sind von 1956, eine gewisse Hedwig schreibt an einen Seemann namens Otto.',
        'الثلاث الأولى فقط، ثم أنّبني ضميري. هي من سنة 1956، امرأة اسمها هيدفيغ تكتب إلى بحّار اسمه أوتو.',
      ),
      DialogueLine(
        'Anton',
        'Vielleicht leben die beiden noch, oder ihre Kinder. Steht denn eine Adresse auf den Umschlägen?',
        'ربما ما زالا على قيد الحياة، أو أولادهما. هل يوجد عنوان على الأظرف؟',
      ),
      DialogueLine(
        'Clara',
        'Ja, eine Straße in Emden. Ich habe dort gestern beim Heimatverein angerufen. Der Herr kannte den Familiennamen und will sich umhören.',
        'نعم، شارع في إمدن. اتّصلت أمس هناك بجمعية تاريخ المدينة. كان السيد يعرف اسم العائلة وسيسأل الناس.',
      ),
      DialogueLine(
        'Anton',
        'Und wenn sich niemand findet? Willst du sie dann verkaufen? Sammler zahlen für so etwas viel Geld.',
        'وإذا لم يوجد أحد؟ هل تبيعينها عندها؟ جامعو التحف يدفعون مالاً كثيراً مقابل ذلك.',
      ),
      DialogueLine(
        'Clara',
        'Niemals. Dann bekommt sie ein Archiv. Aber ich hoffe ja, dass mir jemand erzählt, ob Otto zurückgekommen ist.',
        'أبداً. عندها يحصل عليها أرشيف. لكني آمل أن يحكي لي أحد هل عاد أوتو.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hat Clara nicht weitergelesen?',
        options: [
          'Die Schrift war unleserlich.',
          'Es kam ihr nicht richtig vor.',
          'Die Briefe waren langweilig.',
        ],
        answer: 1,
        explanation: '[[dann hatte ich ein schlechtes Gewissen]]: [[schlechtes Gewissen]] يعني تأنيب الضمير.',
      ),
      ListeningQuestion.trueFalse(
        'Clara hat schon versucht, die Familie zu finden.',
        correct: true,
        explanation: '[[Ich habe dort gestern beim Heimatverein angerufen]]: وسيسأل الرجل الناس في المدينة.',
      ),
      ListeningQuestion(
        'Was geschieht mit den Briefen, wenn niemand gefunden wird?',
        options: [
          'Clara verkauft sie.',
          'Clara behält sie.',
          'Ein Archiv erhält sie.',
        ],
        answer: 2,
        explanation: '[[Dann bekommt sie ein Archiv]]: ترفض أن تبيعها.',
      ),
      ListeningQuestion.trueFalse(
        'Clara weiß, wie die Geschichte von Otto ausging.',
        correct: false,
        explanation: '[[ich hoffe ja, dass mir jemand erzählt, ob Otto zurückgekommen ist]]: ما زالت لا تعرف النهاية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-44',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Lehrerin im Gefängnis',
    title: 'معلّمة في السجن',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Kranz, Sie unterrichten Deutsch und Mathematik in einem Männergefängnis. Was hat Ihre Familie dazu gesagt?',
        'سيدة كرانتس، تدرّسين الألمانية والرياضيات في سجن للرجال. ماذا قالت عائلتك؟',
      ),
      DialogueLine(
        'Frau Kranz',
        'Meine Mutter hat geweint. Dabei hatte ich an der Realschule mehr Angst! Hier will wenigstens jeder in den Unterricht, denn die Alternative ist, die Wand anzuschauen.',
        'بكت أمي. مع أني كنت أخاف أكثر في المدرسة الإعدادية! هنا يريد كل واحد على الأقل أن يحضر الدرس، فالبديل هو النظر إلى الحائط.',
      ),
      DialogueLine(
        'Moderator',
        'Was ist anders als an einer normalen Schule?',
        'ما المختلف عن مدرسة عادية؟',
      ),
      DialogueLine(
        'Frau Kranz',
        'Ich zähle nach jeder Stunde die Stifte. Und ich frage nie, warum jemand sitzt. Wenn einer es mir erzählen will, höre ich zu, aber es darf keine Rolle spielen, wenn wir Kommas üben.',
        'أعدّ الأقلام بعد كل حصّة. ولا أسأل أبداً لماذا سُجن أحد. إذا أراد أن يحكي لي أستمع، لكن يجب ألّا يكون لذلك دور عندما نتدرّب على الفواصل.',
      ),
      DialogueLine(
        'Moderator',
        'Wie erfolgreich sind Ihre Schüler?',
        'ما مدى نجاح تلاميذك؟',
      ),
      DialogueLine(
        'Frau Kranz',
        'Voriges Jahr haben elf von vierzehn den Abschluss geschafft. Einer war fünfundfünfzig und konnte zum ersten Mal selbst einen Brief an seine Enkelin schreiben. Er hat ihn uns vorgelesen, und es war sehr still.',
        'العام الماضي نال أحد عشر من أربعة عشر الشهادة. كان أحدهم في الخامسة والخمسين واستطاع لأول مرّة أن يكتب بنفسه رسالة إلى حفيدته. قرأها علينا وساد صمت شديد.',
      ),
      DialogueLine(
        'Moderator',
        'Manche finden, Straftäter hätten kostenlose Bildung nicht verdient.',
        'يرى بعض الناس أن المجرمين لا يستحقّون تعليماً مجّانياً.',
      ),
      DialogueLine(
        'Frau Kranz',
        'Das höre ich oft. Dann frage ich zurück: Neben wem möchten Sie später wohnen? Fast alle kommen irgendwann heraus, und mit einem Beruf werden deutlich weniger rückfällig.',
        'أسمع ذلك كثيراً. فأسأل بدوري: بجانب من تريد أن تسكن لاحقاً؟ يخرج الجميع تقريباً يوماً ما، ومن له مهنة يعود إلى الجريمة أقلّ بوضوح.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie beschreibt Frau Kranz ihre Schüler?',
        options: [
          'Sie kommen gern zum Unterricht.',
          'Sie stören oft.',
          'Sie haben Angst vor ihr.',
        ],
        answer: 0,
        explanation: '[[Hier will wenigstens jeder in den Unterricht]]: البديل هو الملل في الزنزانة.',
      ),
      ListeningQuestion(
        'Wie geht sie mit den Straftaten um?',
        options: [
          'Sie spricht sie im Unterricht an.',
          'Sie fragt nicht danach.',
          'Sie liest vorher die Akten.',
        ],
        answer: 1,
        explanation: '[[ich frage nie, warum jemand sitzt]]: [[sitzen]] هنا يعني كان في السجن.',
      ),
      ListeningQuestion(
        'Was konnte ein älterer Schüler am Ende?',
        options: [
          'Seine Enkelin besuchen.',
          'Bücher vorlesen.',
          'Allein einen Brief schreiben.',
        ],
        answer: 2,
        explanation: '[[konnte zum ersten Mal selbst einen Brief an seine Enkelin schreiben]]: كان عمره خمسة وخمسين عاماً.',
      ),
      ListeningQuestion(
        'Womit verteidigt sie ihre Arbeit?',
        options: [
          'Bildung ist sehr billig.',
          'Jeder verdient ein Geschenk.',
          'Mit einer Ausbildung begehen weniger Menschen neue Taten.',
        ],
        answer: 2,
        explanation: '[[mit einem Beruf werden deutlich weniger rückfällig]]: [[rückfällig werden]] يعني عاد إلى الجريمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-45',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Das Geheimnis des guten Brotes',
    title: 'محاضرة: سرّ الخبز الجيد',
    lines: [
      DialogueLine(
        'Bäckermeisterin',
        'Guten Abend zusammen. In diesem Korb liegen zwei Brote, die fast gleich aussehen. Das linke war nach neunzig Minuten fertig, das rechte nach zwei Tagen. Probieren dürfen Sie später.',
        'مساء الخير جميعاً. في هذه السلّة خبزتان متشابهتان تقريباً. اليسرى جهزت بعد تسعين دقيقة، واليمنى بعد يومين. يمكنكم التذوّق لاحقاً.',
      ),
      DialogueLine(
        'Bäckermeisterin',
        'Ein Brot braucht nur vier Zutaten: Mehl, Wasser, Salz und Zeit. Die letzte ist die teuerste, und deshalb hat man in den sechziger Jahren begonnen, sie durch Zusatzstoffe zu ersetzen.',
        'يحتاج الخبز إلى أربعة مكوّنات فقط: دقيق وماء وملح ووقت. والأخير أغلاها، لذلك بدأ الناس في الستينيات يستبدلون به موادّ مضافة.',
      ),
      DialogueLine(
        'Bäckermeisterin',
        'Was passiert in den zwei Tagen? Winzige Lebewesen zersetzen im Teig genau jene Stoffe, von denen vielen Menschen der Bauch wehtut. Nicht der Weizen ist also oft schuld, sondern die Eile.',
        'ماذا يحدث في اليومين؟ تفكّك كائنات دقيقة في العجين بالضبط تلك الموادّ التي تؤلم بطون كثير من الناس. فالذنب غالباً ليس ذنب القمح بل ذنب العجلة.',
      ),
      DialogueLine(
        'Bäckermeisterin',
        'Außerdem entwickelt sich erst in dieser Ruhe der Geschmack. Ein schnelles Brot schmeckt am ersten Tag ordentlich und am zweiten nach Pappe. Ein langsames wird bis zum vierten Tag sogar besser.',
        'ثم إن الطعم لا ينمو إلا في هذا الهدوء. الخبز السريع مقبول في اليوم الأول، وفي الثاني طعمه كالكرتون. أما البطيء فيتحسّن حتى اليوم الرابع.',
      ),
      DialogueLine(
        'Bäckermeisterin',
        'Sie müssen dafür nicht um drei Uhr aufstehen. Rühren Sie abends vier Minuten lang Mehl, Wasser, Salz und einen Löffel Sauerteig zusammen. Den Rest erledigt der Kühlschrank.',
        'لا يجب أن تستيقظوا لذلك في الثالثة. اخلطوا مساءً أربع دقائق الدقيق والماء والملح وملعقة من الخميرة الطبيعية. والباقي تقوم به الثلّاجة.',
      ),
      DialogueLine(
        'Bäckermeisterin',
        'Und bitte, schneiden Sie das Brot nicht an, solange es heiß ist. Ich weiß, der Duft! Aber innen backt es noch eine Stunde weiter.',
        'ومن فضلكم لا تقطعوا الخبز وهو ساخن. أعرف، الرائحة! لكنه يواصل النضج من الداخل ساعة أخرى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum verwendete man seit den sechziger Jahren Zusatzstoffe?',
        options: [
          'Um den Geschmack zu verbessern.',
          'Um Zeit zu sparen.',
          'Um Mehl zu sparen.',
        ],
        answer: 1,
        explanation: '[[Die letzte ist die teuerste]]: تقصد الوقت.',
      ),
      ListeningQuestion(
        'Was sagt sie über Bauchschmerzen?',
        options: [
          'Sie kommen vom Salz.',
          'Sie kommen immer vom Weizen.',
          'Oft liegt es an der zu kurzen Herstellung.',
        ],
        answer: 2,
        explanation: '[[Nicht der Weizen ist also oft schuld, sondern die Eile]]: العجين الطويل يفكّك الموادّ المزعجة.',
      ),
      ListeningQuestion(
        'Wann schmeckt das langsame Brot am besten?',
        options: [
          'Nach einigen Tagen.',
          'Direkt aus dem Ofen.',
          'Am ersten Tag.',
        ],
        answer: 0,
        explanation:
            '[[wird bis zum vierten Tag sogar besser]]: خلافاً للخبز السريع.',
      ),
      ListeningQuestion(
        'Wie viel Arbeit hat man abends?',
        options: ['Mehrere Stunden.', 'Nur einige Minuten.', 'Gar keine.'],
        answer: 1,
        explanation:
            '[[Rühren Sie abends vier Minuten lang]]: والباقي للثلّاجة.',
      ),
      ListeningQuestion(
        'Warum soll man warten, bevor man das Brot schneidet?',
        options: [
          'Es ist zu heiß zum Essen.',
          'Es verliert sonst seinen Duft.',
          'Es ist innen noch nicht fertig.',
        ],
        answer: 2,
        explanation:
            '[[innen backt es noch eine Stunde weiter]]: لذلك يجب الصبر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-46',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Das Auto muss raus aus der Stadt',
    title: 'نقاش: مركز المدينة بلا سيارات',
    lines: [
      DialogueLine(
        'Frau Wieland',
        'Mein Name ist Eva Wieland, ich bin Stadtplanerin. Dort, wo heute geparkt wird, könnten Bäume stehen und Kinder spielen. In unserer Innenstadt gehört ein Drittel der Fläche den Autos.',
        'اسمي إيفا فيلاند، وأنا مخطّطة مدن. حيث توقف السيارات اليوم يمكن أن تكون أشجار وأن يلعب أطفال. ثلث مساحة وسط مدينتنا للسيارات.',
      ),
      DialogueLine(
        'Herr Schuster',
        'Karl Schuster, ich repariere Schuhe in der dritten Generation. Meine Kunden sind oft über siebzig. Wenn die nicht vor der Tür halten dürfen, kommen sie nicht mehr.',
        'كارل شوستر، أصلح الأحذية في الجيل الثالث. زبائني غالباً فوق السبعين. إذا لم يُسمح لهم بالوقوف أمام الباب فلن يأتوا بعد ذلك.',
      ),
      DialogueLine(
        'Frau Wieland',
        'Diese Sorge haben Händler in jeder Stadt, und fast überall kamen am Ende mehr Kunden als vorher. Wer zu Fuß geht, bleibt länger und schaut in mehr Läden.',
        'هذا القلق موجود عند التجّار في كل مدينة، وفي كل مكان تقريباً جاء في النهاية زبائن أكثر من قبل. من يمشي يبقى أطول وينظر في متاجر أكثر.',
      ),
      DialogueLine(
        'Herr Schuster',
        'Bei Cafés und Mode glaube ich das sofort. Aber niemand bummelt mit drei Paar kaputten Stiefeln durch die Straßen.',
        'في المقاهي والأزياء أصدّق ذلك فوراً. لكن لا أحد يتجوّل في الشوارع حاملاً ثلاثة أزواج من الأحذية المكسورة.',
      ),
      DialogueLine(
        'Frau Wieland',
        'Deshalb braucht es Ausnahmen: für Lieferungen, für Handwerker und natürlich für Menschen, die schlecht laufen können.',
        'لذلك نحتاج إلى استثناءات: للتوصيل وللحرفيين وبالطبع لمن يصعب عليهم المشي.',
      ),
      DialogueLine(
        'Herr Schuster',
        'Damit könnte ich leben. Schön finde ich den Lärm vor meinem Fenster nämlich auch nicht. Nur redet bitte vorher mit uns, statt uns den Plan in der Zeitung zu zeigen.',
        'يمكنني أن أقبل ذلك. فالضجيج أمام نافذتي ليس جميلاً عندي أيضاً. لكن تحدّثوا معنا قبلها من فضلكم، بدل أن تعرضوا علينا الخطّة في الجريدة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Autos nehmen zu viel Platz weg.“',
        options: ['Frau Wieland', 'Herr Schuster', 'Beide'],
        answer: 0,
        explanation: '[[gehört ein Drittel der Fläche den Autos]]: تريد أشجاراً وأماكن للعب.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ältere Kunden sind auf das Auto angewiesen.“',
        options: ['Frau Wieland', 'Herr Schuster', 'Beide'],
        answer: 1,
        explanation: '[[Wenn die nicht vor der Tür halten dürfen, kommen sie nicht mehr]]: زبائنه غالباً فوق السبعين.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Cafés würden von weniger Verkehr profitieren.“',
        options: ['Frau Wieland', 'Herr Schuster', 'Beide'],
        answer: 2,
        explanation: '[[fast überall kamen am Ende mehr Kunden … Bei Cafés und Mode glaube ich das sofort]]: يوافقها في المقاهي، لا في مهنته.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Für manche Menschen muss die Zufahrt erlaubt bleiben.“',
        options: ['Frau Wieland', 'Herr Schuster', 'Beide'],
        answer: 0,
        explanation:
            '[[Deshalb braucht es Ausnahmen]]: هي من تقترح الاستثناءات.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man sollte die Geschäftsleute früher informieren.“',
        options: ['Frau Wieland', 'Herr Schuster', 'Beide'],
        answer: 1,
        explanation:
            '[[redet bitte vorher mit uns]]: لا يريد أن يعرف ذلك من الجريدة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-47',
    levelCode: 'B2',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Radiotipp: Das Museum der gescheiterten Ideen',
    title: 'من الراديو: متحف الأفكار الفاشلة',
    lines: [
      DialogueLine(
        'Reporterin',
        'Hallo aus Bremen! Ich stehe hier zwischen einem Regenschirm für Hunde und einer Gabel mit eingebautem Motor. Willkommen im Museum der gescheiterten Ideen, das am Samstag seine Türen öffnet.',
        'مرحباً من بريمن! أقف هنا بين مظلّة للكلاب وشوكة بمحرّك. أهلاً بكم في متحف الأفكار الفاشلة الذي يفتح أبوابه يوم السبت.',
      ),
      DialogueLine(
        'Reporterin',
        'Gegründet hat es die Erfinderin Ruth Sommer, die selbst sechsmal pleiteging. Sie wollte zeigen, dass hinter jedem Erfolg eine Menge Misserfolge stecken, über die nur keiner spricht.',
        'أسّسته المخترعة روت زومر التي أفلست هي نفسها ستّ مرّات. أرادت أن تُظهر أن وراء كل نجاح كثيراً من الإخفاقات التي لا يتحدّث عنها أحد.',
      ),
      DialogueLine(
        'Reporterin',
        'Über dreihundert Objekte hat sie zusammengetragen, die meisten geschenkt. Mein Liebling ist ein Wecker, der wegläuft, wenn man ihn ausschalten will. Er funktionierte so gut, dass alle Kunden ihn zurückbrachten.',
        'جمعت أكثر من ثلاثمئة قطعة، أغلبها هدايا. المفضّل عندي منبّه يهرب عندما نريد إيقافه. كان يعمل جيداً إلى حدّ أن كل الزبائن أعادوه.',
      ),
      DialogueLine(
        'Reporterin',
        'Besonders gelungen finde ich den letzten Raum. Dort darf man auf eine Karte schreiben, was einem selbst misslungen ist, und sie an die Wand hängen. Schon vor der Eröffnung hängen dort die Karten der Handwerker.',
        'أعجبتني خصوصاً القاعة الأخيرة. يمكن للمرء هناك أن يكتب على بطاقة ما فشل فيه هو نفسه ويعلّقها على الحائط. وقبل الافتتاح عُلّقت هناك بطاقات العمّال.',
      ),
      DialogueLine(
        'Reporterin',
        'Der Eintritt ist am ersten Wochenende frei, danach zahlen Erwachsene sieben Euro. Eine Bitte noch von Frau Sommer: Kommen Sie nicht mit dem Bus Nummer vier, der hält hier nämlich nicht. Auch das war einmal eine gescheiterte Idee.',
        'الدخول مجّاني في أول نهاية أسبوع، وبعدها يدفع الكبار سبعة يورو. ورجاء أخير من السيدة زومر: لا تأتوا بالحافلة رقم أربعة، فهي لا تتوقّف هنا. كانت هذه أيضاً فكرة فاشلة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was wollte Frau Sommer mit dem Museum erreichen?',
        options: [
          'Ihre Schulden bezahlen.',
          'Misserfolge sichtbar machen.',
          'Neue Erfindungen verkaufen.',
        ],
        answer: 1,
        explanation: '[[dass hinter jedem Erfolg eine Menge Misserfolge stecken]]: وهي نفسها أفلست ستّ مرّات.',
      ),
      ListeningQuestion(
        'Warum war der Wecker kein Erfolg?',
        options: [
          'Er war zu teuer.',
          'Er ging schnell kaputt.',
          'Er erfüllte seinen Zweck zu gut.',
        ],
        answer: 2,
        explanation: '[[Er funktionierte so gut, dass alle Kunden ihn zurückbrachten]]: كان يهرب، فيُزعج أصحابه.',
      ),
      ListeningQuestion.trueFalse(
        'Besucher können im Museum etwas über eigene Fehler schreiben.',
        correct: true,
        explanation: '[[was einem selbst misslungen ist]]: يكتبونه على بطاقة ويعلّقونها.',
      ),
      ListeningQuestion.trueFalse(
        'Am besten fährt man mit dem Bus Nummer vier zum Museum.',
        correct: false,
        explanation:
            '[[der hält hier nämlich nicht]]: لا تتوقّف الحافلة أربعة هناك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-48',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Die Rede zur Hochzeit',
    title: 'كلمة العرس',
    lines: [
      DialogueLine(
        'Pia',
        'Onkel Robert, du sollst doch am Samstag auf meiner Hochzeit reden. Darf ich wissen, was du ungefähr sagen wirst?',
        'عمّي روبرت، ستلقي كلمة يوم السبت في عرسي. هل يمكن أن أعرف ماذا ستقول تقريباً؟',
      ),
      DialogueLine(
        'Onkel Robert',
        'Nur das Beste! Ich beginne mit der Geschichte, wie du mit sechs den Hund rasiert hast. Danach erzähle ich vom Zelturlaub und von deinem ersten Freund.',
        'كل خير! أبدأ بقصّة حلقك شعر الكلب وأنت في السادسة. ثم أحكي عن رحلة التخييم وعن صديقك الأول.',
      ),
      DialogueLine(
        'Pia',
        'Der Hund ist in Ordnung, da lachen alle. Aber den Exfreund lässt du bitte weg! Er sitzt übrigens an Tisch vier, mit seiner Frau.',
        'الكلب لا بأس، سيضحك الجميع. لكن أرجوك احذف الصديق السابق! وبالمناسبة سيجلس إلى الطاولة الرابعة مع زوجته.',
      ),
      DialogueLine(
        'Onkel Robert',
        'Ach so! Gut, gestrichen. Wie lang darf es denn werden? Ich komme im Moment auf fünfundzwanzig Minuten.',
        'آه! حسناً، حُذف. وكم يمكن أن تطول؟ وصلت الآن إلى خمس وعشرين دقيقة.',
      ),
      DialogueLine(
        'Pia',
        'Fünfundzwanzig? Onkel Robert, die Suppe wird kalt! Sieben Minuten, höchstens. Eine Geschichte, ein Wunsch, Glas heben.',
        'خمس وعشرون؟ عمّي روبرت، سيبرد الحساء! سبع دقائق على الأكثر. قصّة واحدة، أمنية، رفع الكأس.',
      ),
      DialogueLine(
        'Onkel Robert',
        'Du bist genau wie deine Mutter. Na schön, sieben. Aber das Gedicht am Schluss behalte ich, das habe ich selbst geschrieben, und deine Großmutter hat schon geweint.',
        'أنت مثل أمّك تماماً. حسناً، سبع. لكني أحتفظ بالقصيدة في النهاية، فقد كتبتها بنفسي، وجدّتك بكت منذ الآن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welchen Teil der Rede will Pia nicht?',
        options: [
          'Die Geschichte mit dem Hund.',
          'Das Gedicht.',
          'Die Geschichte über ihren früheren Freund.',
        ],
        answer: 2,
        explanation:
            '[[den Exfreund lässt du bitte weg]]: سيكون حاضراً مع زوجته.',
      ),
      ListeningQuestion(
        'Was stört Pia noch?',
        options: [
          'Die Rede dauert zu lange.',
          'Die Rede ist zu ernst.',
          'Die Rede ist auf Papier geschrieben.',
        ],
        answer: 0,
        explanation:
            '[[Sieben Minuten, höchstens]]: كانت الكلمة خمساً وعشرين دقيقة.',
      ),
      ListeningQuestion.trueFalse(
        'Onkel Robert verzichtet auch auf sein Gedicht.',
        correct: false,
        explanation: '[[das Gedicht am Schluss behalte ich]]: كتبه بنفسه.',
      ),
      ListeningQuestion.trueFalse(
        'Die Großmutter kennt das Gedicht schon.',
        correct: true,
        explanation: '[[deine Großmutter hat schon geweint]]: أي أنها سمعته.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-49',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Der Mann, der Brücken prüft',
    title: 'الرجل الذي يفحص الجسور',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Tomic, Sie klettern seit zwanzig Jahren unter Brücken herum. Worauf achten Sie zuerst, wenn Sie privat über eine Brücke fahren?',
        'سيد توميتش، تتسلّق تحت الجسور منذ عشرين سنة. إلى ماذا تنتبه أولاً عندما تعبر جسراً في حياتك الخاصّة؟',
      ),
      DialogueLine(
        'Herr Tomic',
        'Auf das Geräusch. Meine Kinder finden es furchtbar, denn ich schalte jedes Mal das Radio aus. Eine gesunde Brücke klingt ruhig, eine kranke klappert.',
        'إلى الصوت. يجد أطفالي ذلك مزعجاً لأني أطفئ الراديو كل مرّة. الجسر السليم صوته هادئ، والمريض يقعقع.',
      ),
      DialogueLine(
        'Moderatorin',
        'Genügt das Ohr für eine Prüfung?',
        'وهل تكفي الأذن للفحص؟',
      ),
      DialogueLine(
        'Herr Tomic',
        'Man wird es nicht glauben, aber ein kleiner Hammer ist noch immer mein wichtigstes Werkzeug. Ich klopfe den Beton ab, Meter für Meter. Klingt es hohl, ist darunter Wasser eingedrungen.',
        'لن يصدّق أحد، لكن مطرقة صغيرة ما زالت أهمّ أدواتي. أنقر على الخرسانة متراً بعد متر. إذا بدا الصوت أجوف فقد دخل الماء تحتها.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum sind so viele Brücken in schlechtem Zustand?',
        'لماذا حالة كثير من الجسور سيّئة؟',
      ),
      DialogueLine(
        'Herr Tomic',
        'Die meisten stammen aus den siebziger Jahren. Damals wog ein Lastwagen dreißig Tonnen, heute sind es vierzig, und es fahren fünfmal so viele. Niemand hat damals falsch gerechnet, die Welt hat sich verändert.',
        'أغلبها من السبعينيات. كانت الشاحنة آنذاك تزن ثلاثين طنّاً، واليوم أربعين، وعددها خمسة أضعاف. لم يخطئ أحد في الحساب وقتها، بل تغيّر العالم.',
      ),
      DialogueLine(
        'Moderatorin',
        'Mussten Sie schon einmal eine Brücke sperren?',
        'هل اضطررت يوماً إلى إغلاق جسر؟',
      ),
      DialogueLine(
        'Herr Tomic',
        'Dreimal, einmal davon an einem Freitagnachmittag vor Pfingsten. Sie können sich die Anrufe vorstellen. Bedankt hat sich niemand, aber geschlafen habe ich ausgezeichnet.',
        'ثلاث مرّات، إحداها بعد ظهر جمعة قبل عيد العنصرة. يمكنك أن تتخيّلي المكالمات. لم يشكرني أحد، لكني نمت نوماً ممتازاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum macht Herr Tomic auf Brücken das Radio aus?',
        options: [
          'Er will die Brücke hören.',
          'Seine Kinder mögen keine Musik.',
          'Er muss sich auf den Verkehr konzentrieren.',
        ],
        answer: 0,
        explanation: '[[Eine gesunde Brücke klingt ruhig, eine kranke klappert]]: يعرف الحالة من الصوت.',
      ),
      ListeningQuestion(
        'Was bedeutet ein hohler Klang?',
        options: [
          'Der Beton ist neu.',
          'Unter der Oberfläche ist Wasser.',
          'Die Brücke ist zu leicht.',
        ],
        answer: 1,
        explanation:
            '[[ist darunter Wasser eingedrungen]]: يكتشف ذلك بمطرقة صغيرة.',
      ),
      ListeningQuestion(
        'Warum sind viele Brücken beschädigt?',
        options: [
          'Man hat früher schlecht gerechnet.',
          'Man hat falsches Material benutzt.',
          'Der Verkehr ist viel schwerer geworden.',
        ],
        answer: 2,
        explanation: '[[heute sind es vierzig, und es fahren fünfmal so viele]]: ليس الخطأ في الحساب القديم.',
      ),
      ListeningQuestion(
        'Wie fühlte er sich nach der Sperrung am Freitag?',
        options: [
          'Er hatte ein gutes Gewissen.',
          'Er bereute die Entscheidung.',
          'Er war stolz auf das Lob.',
        ],
        answer: 0,
        explanation: '[[geschlafen habe ich ausgezeichnet]]: لم يشكره أحد، لكنه كان مطمئنّاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-50',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Warum wir gähnen',
    title: 'محاضرة: لماذا نتثاءب',
    lines: [
      DialogueLine(
        'Biologe',
        'Meine Damen und Herren, ich warne Sie: In den nächsten Minuten werden mindestens die Hälfte von Ihnen gähnen. Nehmen Sie es bitte nicht persönlich, ich tue es auch nicht.',
        'سيداتي سادتي، أحذّركم: في الدقائق القادمة سيتثاءب نصفكم على الأقل. لا تأخذوا الأمر بشكل شخصي من فضلكم، وأنا أيضاً لن أفعل.',
      ),
      DialogueLine(
        'Biologe',
        'Früher lernte man in der Schule, der Körper hole sich so mehr Sauerstoff. Das klingt logisch, wurde aber widerlegt. Wer reinen Sauerstoff atmet, gähnt genauso häufig.',
        'كان الناس يتعلّمون في المدرسة قديماً أن الجسم يحصل بذلك على أكسجين أكثر. يبدو هذا منطقياً، لكن ثبت أنه خطأ. من يتنفّس أكسجيناً نقياً يتثاءب بالقدر نفسه.',
      ),
      DialogueLine(
        'Biologe',
        'Heute vermuten viele Forscher, dass Gähnen das Gehirn kühlt, ähnlich wie ein Ventilator einen Computer. Im Winter mit einem Schal um den Hals gähnen Versuchspersonen tatsächlich öfter.',
        'يعتقد كثير من الباحثين اليوم أن التثاؤب يبرّد الدماغ كما تبرّد المروحة الحاسوب. والمشاركون في التجارب يتثاءبون فعلاً أكثر وحول رقبتهم وشاح دافئ.',
      ),
      DialogueLine(
        'Biologe',
        'Noch rätselhafter ist die Ansteckung. Kinder unter vier Jahren gähnen kaum mit, Hunde dagegen lassen sich von ihrem Besitzer anstecken, nicht aber von einem Fremden.',
        'والأغرب هو العدوى. الأطفال دون الرابعة لا يكادون يتثاءبون مع غيرهم، أما الكلاب فتُعدى من صاحبها لا من غريب.',
      ),
      DialogueLine(
        'Biologe',
        'Offenbar hat es also mit Nähe zu tun. Je besser wir jemanden kennen, desto eher gähnen wir mit. Es ist, wenn Sie so wollen, eine sehr alte Form von Mitgefühl.',
        'يبدو إذن أن للأمر علاقة بالقرب. كلّما عرفنا شخصاً أفضل تثاءبنا معه أسرع. إنه، إن شئتم، شكل قديم جداً من التعاطف.',
      ),
      DialogueLine(
        'Biologe',
        'Wenn Ihre Partnerin heute Abend zurückgähnt, freuen Sie sich also. Und falls nicht: Vielleicht trägt sie einfach keinen Schal.',
        'فإذا ردّت شريكتكم الليلة بتثاؤب فافرحوا. وإن لم تفعل: ربما هي ببساطة لا ترتدي وشاحاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt er über den Sauerstoff?',
        options: [
          'Er macht müde.',
          'Er ist nicht der Grund für das Gähnen.',
          'Er verhindert das Gähnen.',
        ],
        answer: 1,
        explanation: '[[Wer reinen Sauerstoff atmet, gähnt genauso häufig]]: لذلك ثبت خطأ التفسير القديم.',
      ),
      ListeningQuestion(
        'Welche Wirkung vermutet man heute?',
        options: [
          'Das Gehirn wird kühler.',
          'Man schläft schneller ein.',
          'Der Hals wird entspannt.',
        ],
        answer: 0,
        explanation: '[[dass Gähnen das Gehirn kühlt]]: مثل مروحة الحاسوب.',
      ),
      ListeningQuestion(
        'Was ist bei Hunden besonders?',
        options: [
          'Sie gähnen nie.',
          'Sie gähnen bei jedem Menschen mit.',
          'Sie reagieren nur auf vertraute Menschen.',
        ],
        answer: 2,
        explanation: '[[nicht aber von einem Fremden]]: تُعدى من صاحبها فقط.',
      ),
      ListeningQuestion(
        'Womit vergleicht er das Mitgähnen?',
        options: ['Mit Mitgefühl.', 'Mit einer Krankheit.', 'Mit Langeweile.'],
        answer: 0,
        explanation:
            '[[eine sehr alte Form von Mitgefühl]]: لأن القرب يزيد العدوى.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-51',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Fehler auf der Rechnung',
    title: 'خطأ في الفاتورة',
    lines: [
      DialogueLine(
        'Herr Yilmaz',
        'Guten Tag, Yilmaz mein Name. Ich habe von Ihnen eine Stromrechnung über neunhundert Euro bekommen. Ich wohne allein und koche mit Gas!',
        'مرحباً، اسمي يلماز. وصلتني منكم فاتورة كهرباء بتسعمئة يورو. أنا أسكن وحدي وأطبخ بالغاز!',
      ),
      DialogueLine(
        'Mitarbeiterin',
        'Das klingt wirklich hoch, Herr Yilmaz. Würden Sie mir bitte die Kundennummer nennen? Dann sehe ich mir Ihren Verbrauch der letzten Jahre an.',
        'هذا مرتفع فعلاً يا سيد يلماز. هل تعطيني رقم الزبون من فضلك؟ عندها أنظر إلى استهلاكك في السنوات الأخيرة.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Sieben, null, vier, vier, eins, neun. Ich habe übrigens selbst schon nachgesehen: Auf der Rechnung steht ein Zählerstand, den mein Zähler noch gar nicht erreicht hat.',
        'سبعة، صفر، أربعة، أربعة، واحد، تسعة. وقد تحقّقت بنفسي: في الفاتورة قراءة للعدّاد لم يصل إليها عدّادي بعد أصلاً.',
      ),
      DialogueLine(
        'Mitarbeiterin',
        'Jetzt sehe ich es auch. Der Wert wurde geschätzt, weil unser Ableser im Januar niemanden angetroffen hat. Dabei wurden offenbar zwei Ziffern vertauscht.',
        'الآن أراه أنا أيضاً. القيمة مقدَّرة لأن قارئ العدّادات لم يجد أحداً في يناير. ويبدو أن رقمين تبادلا مكانيهما.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Und nun? Das Geld wird am Fünfzehnten von meinem Konto abgebucht.',
        'والآن؟ سيُسحب المال من حسابي يوم الخامس عشر.',
      ),
      DialogueLine(
        'Mitarbeiterin',
        'Keine Sorge, die Abbuchung stoppe ich sofort. Schicken Sie mir einfach ein Foto Ihres Zählers, am besten noch heute. Die korrigierte Rechnung haben Sie dann in etwa einer Woche.',
        'لا تقلق، أوقف السحب فوراً. أرسل إليّ فقط صورة لعدّادك، والأفضل اليوم. وتصلك الفاتورة المصحّحة بعد أسبوع تقريباً.',
      ),
      DialogueLine(
        'Herr Yilmaz',
        'Danke, dass Sie nicht gleich gesagt haben, ich hätte zu viel ferngesehen.',
        'شكراً لأنك لم تقولي فوراً إني شاهدت التلفاز كثيراً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Woran hat Herr Yilmaz den Fehler erkannt?',
        options: [
          'An der falschen Adresse.',
          'An der Kundennummer.',
          'An der Zahl auf seinem Zähler.',
        ],
        answer: 2,
        explanation: '[[ein Zählerstand, den mein Zähler noch gar nicht erreicht hat]]: قارن الفاتورة بالعدّاد.',
      ),
      ListeningQuestion(
        'Wie kam es zu dem Fehler?',
        options: [
          'Der Zähler war kaputt.',
          'Man hatte den Wert nur geschätzt.',
          'Jemand hatte Strom gestohlen.',
        ],
        answer: 1,
        explanation:
            '[[Der Wert wurde geschätzt]]: لأن أحداً لم يكن في البيت في يناير.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Yilmaz muss am Fünfzehnten trotzdem zahlen.',
        correct: false,
        explanation: '[[die Abbuchung stoppe ich sofort]]: [[Abbuchung]] هو سحب المال من الحساب.',
      ),
      ListeningQuestion(
        'Was soll er heute noch tun?',
        options: [
          'Ein Bild schicken.',
          'Einen Brief schreiben.',
          'Zur Bank gehen.',
        ],
        answer: 0,
        explanation: '[[Schicken Sie mir einfach ein Foto Ihres Zählers]]: وبعد أسبوع تصل الفاتورة المصحّحة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-52',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die jüngste Bürgermeisterin',
    title: 'أصغر رئيسة بلدية',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Brandt, mit sechsundzwanzig wurden Sie Bürgermeisterin von viertausend Einwohnern. Hat man Sie anfangs ernst genommen?',
        'سيدة برانت، صرت في السادسة والعشرين رئيسة بلدية لأربعة آلاف نسمة. هل أخذك الناس بجدّ في البداية؟',
      ),
      DialogueLine(
        'Frau Brandt',
        'Am ersten Tag wurde ich gebeten, dem Bürgermeister Kaffee zu bringen. Ich habe ihn gebracht, mich auf den Stuhl gesetzt und selbst getrunken. Danach war das geklärt.',
        'في اليوم الأول طُلب منّي أن أحضر القهوة لرئيس البلدية. أحضرتها وجلست على الكرسي وشربتها بنفسي. بعدها صار الأمر واضحاً.',
      ),
      DialogueLine(
        'Moderator',
        'Warum haben Sie überhaupt kandidiert?',
        'لماذا ترشّحت أصلاً؟',
      ),
      DialogueLine(
        'Frau Brandt',
        'Aus Ärger. Die Grundschule sollte schließen, und in der Versammlung sprach man zwei Stunden über die Farbe der Parkbänke. Da habe ich gedacht: Das kann ich auch nicht schlechter.',
        'من الغضب. كانت المدرسة الابتدائية ستُغلق، وتحدّثوا في الاجتماع ساعتين عن لون مقاعد الحديقة. ففكّرت: لن أكون أسوأ منهم.',
      ),
      DialogueLine(
        'Moderator',
        'Gibt es die Schule noch?',
        'وهل ما زالت المدرسة موجودة؟',
      ),
      DialogueLine(
        'Frau Brandt',
        'Ja, allerdings gemeinsam mit dem Nachbardorf. Das war ein Kompromiss, der beiden Seiten wehgetan hat, und genau deshalb war er wohl gerecht.',
        'نعم، لكن مشتركة مع القرية المجاورة. كان حلاً وسطاً آلم الطرفين، ولهذا كان على الأرجح عادلاً.',
      ),
      DialogueLine(
        'Moderator',
        'Was hätten Sie gern früher gewusst?',
        'ماذا كنت تودّين أن تعرفي أبكر؟',
      ),
      DialogueLine(
        'Frau Brandt',
        'Wie langsam alles geht. Für eine Ampel habe ich drei Jahre gebraucht. Und dass man beim Bäcker nie wieder nur Brötchen kauft, sondern jedes Mal eine Sprechstunde hält.',
        'كم يسير كل شيء ببطء. احتجت إلى ثلاث سنوات من أجل إشارة ضوئية. وأن المرء لن يشتري بعد ذلك من المخبز خبزاً فقط، بل يستقبل فيه الناس وشكاواهم كل مرّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschah an ihrem ersten Tag?',
        options: [
          'Sie wurde herzlich begrüßt.',
          'Man hielt sie für eine Assistentin.',
          'Sie kam zu spät.',
        ],
        answer: 1,
        explanation: '[[dem Bürgermeister Kaffee zu bringen]]: لم يعرفوا أنها هي رئيسة البلدية.',
      ),
      ListeningQuestion(
        'Warum trat sie zur Wahl an?',
        options: [
          'Sie ärgerte sich über die Politik im Ort.',
          'Ihre Familie wollte es.',
          'Sie suchte eine gut bezahlte Stelle.',
        ],
        answer: 0,
        explanation:
            '[[Aus Ärger]]: كانوا يناقشون لون المقاعد والمدرسة ستُغلق.',
      ),
      ListeningQuestion(
        'Was wurde aus der Schule?',
        options: [
          'Sie wurde geschlossen.',
          'Sie wurde neu gebaut.',
          'Zwei Orte teilen sie sich.',
        ],
        answer: 2,
        explanation: '[[gemeinsam mit dem Nachbardorf]]: حلّ وسط بين الطرفين.',
      ),
      ListeningQuestion(
        'Was erlebt sie beim Bäcker?',
        options: [
          'Sie bekommt alles billiger.',
          'Die Leute sprechen sie auf Probleme an.',
          'Niemand erkennt sie.',
        ],
        answer: 1,
        explanation: '[[jedes Mal eine Sprechstunde hält]]: [[Sprechstunde]] هي وقت استقبال الناس.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-53',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Hausaufgaben abschaffen?',
    title: 'نقاش: إلغاء الواجبات المنزلية؟',
    lines: [
      DialogueLine(
        'Frau Vogel',
        'Ich bin Martina Vogel, Mutter von Zwillingen. Bei uns endet jeder zweite Abend mit Tränen. Hausaufgaben machen aus Eltern schlechte Lehrer und aus Kindern schlechte Schläfer.',
        'أنا مارتينا فوغل، أمّ لتوأم. كل مساء ثانٍ ينتهي عندنا بالدموع. الواجبات تجعل الأهل معلّمين سيّئين والأطفال نائمين سيّئين.',
      ),
      DialogueLine(
        'Herr Arslan',
        'Kemal Arslan, ich unterrichte Mathematik. Ohne Üben lernt niemand rechnen, so wie niemand ohne Üben Klavier spielt. Zwanzig Minuten am Tag müssen möglich sein.',
        'كمال أرسلان، أدرّس الرياضيات. بلا تمرين لا يتعلّم أحد الحساب، كما لا يعزف أحد البيانو بلا تمرين. عشرون دقيقة في اليوم يجب أن تكون ممكنة.',
      ),
      DialogueLine(
        'Frau Vogel',
        'Zwanzig Minuten, schön wär’s! Fünf Lehrer geben zwanzig Minuten auf, und keiner weiß vom anderen. Dann sind es fast zwei Stunden.',
        'عشرون دقيقة، ليت ذلك! خمسة معلّمين يعطون عشرين دقيقة ولا يعرف أحدهم عن الآخر. فتصير ساعتين تقريباً.',
      ),
      DialogueLine(
        'Herr Arslan',
        'Dass wir uns besser absprechen müssten, stimmt, das ist unser Fehler. An meiner Schule tragen wir deshalb jetzt alles in einen gemeinsamen Plan ein.',
        'صحيح أن علينا أن ننسّق فيما بيننا أفضل، هذا خطؤنا. لذلك نسجّل الآن في مدرستي كل شيء في خطّة مشتركة.',
      ),
      DialogueLine(
        'Frau Vogel',
        'Außerdem ist es ungerecht. Manche Kinder haben ein eigenes Zimmer und einen Vater mit Doktortitel, andere sitzen am Küchentisch zwischen drei Geschwistern.',
        'ثم إنه غير عادل. لبعض الأطفال غرفة خاصّة وأب يحمل الدكتوراه، وآخرون يجلسون إلى طاولة المطبخ بين ثلاثة إخوة.',
      ),
      DialogueLine(
        'Herr Arslan',
        'Dieses Kind war ich selbst. Deswegen möchte ich, dass am Nachmittag in der Schule geübt wird, mit Hilfe, und nicht zu Hause.',
        'كنت أنا نفسي هذا الطفل. لذلك أريد أن يكون التمرين بعد الظهر في المدرسة مع مساعدة، لا في البيت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Regelmäßiges Üben ist notwendig.“',
        options: ['Frau Vogel', 'Herr Arslan', 'Beide'],
        answer: 1,
        explanation: '[[Ohne Üben lernt niemand rechnen]]: يقارن ذلك بالبيانو.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Lehrer müssten ihre Aufgaben besser abstimmen.“',
        options: ['Frau Vogel', 'Herr Arslan', 'Beide'],
        answer: 2,
        explanation: '[[keiner weiß vom anderen … Dass wir uns besser absprechen müssten, stimmt]]: يعترف المعلّم بهذا الخطأ.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Am Abend gibt es zu Hause oft Streit und Tränen.“',
        options: ['Frau Vogel', 'Herr Arslan', 'Beide'],
        answer: 0,
        explanation:
            '[[endet jeder zweite Abend mit Tränen]]: تتحدّث عن بيتها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Nicht alle Kinder haben die gleichen Bedingungen.“',
        options: ['Frau Vogel', 'Herr Arslan', 'Beide'],
        answer: 2,
        explanation: '[[andere sitzen am Küchentisch … Dieses Kind war ich selbst]]: عاش هو نفسه ذلك.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Geübt werden sollte in der Schule.“',
        options: ['Frau Vogel', 'Herr Arslan', 'Beide'],
        answer: 1,
        explanation: '[[dass am Nachmittag in der Schule geübt wird]]: مع مساعدة المعلّمين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-54',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Die Reise einer Jeans',
    title: 'محاضرة: رحلة بنطال جينز',
    lines: [
      DialogueLine(
        'Referentin',
        'Schönen guten Tag! Schauen Sie bitte einmal an sich herunter. Wer von Ihnen trägt eine Jeans? Ihre Hose ist vermutlich weiter gereist als Sie selbst.',
        'طاب يومكم! انظروا من فضلكم إلى أنفسكم. من منكم يرتدي الجينز؟ بنطالكم سافر على الأرجح أبعد منكم.',
      ),
      DialogueLine(
        'Referentin',
        'Die Baumwolle wächst zum Beispiel in Kasachstan. In der Türkei wird daraus Garn, in Taiwan entsteht der Stoff, in Tunesien wird genäht. Am Ende sind fünfzigtausend Kilometer zusammengekommen.',
        'ينمو القطن مثلاً في كازاخستان. ويصير خيطاً في تركيا، والقماش يُصنع في تايوان، والخياطة في تونس. في النهاية تجتمع خمسون ألف كيلومتر.',
      ),
      DialogueLine(
        'Referentin',
        'Warum macht man das? Weil der Transport auf dem Schiff fast nichts kostet, wenige Cent pro Hose. Jeder Arbeitsschritt wandert dorthin, wo er am billigsten ist.',
        'لماذا يفعلون ذلك؟ لأن النقل بالسفينة لا يكلّف شيئاً تقريباً، سنتات قليلة للبنطال. وكل خطوة عمل تنتقل إلى حيث هي الأرخص.',
      ),
      DialogueLine(
        'Referentin',
        'Von den neunzig Euro, die Sie im Laden zahlen, erhält die Näherin ungefähr einen. Rund die Hälfte bleibt im Handel, ein Viertel geht an die Marke und deren Werbung.',
        'من التسعين يورو التي تدفعونها في المتجر تحصل الخيّاطة على يورو واحد تقريباً. ويبقى النصف تقريباً عند التاجر، ويذهب الربع إلى الماركة ودعايتها.',
      ),
      DialogueLine(
        'Referentin',
        'Sollen wir also keine Jeans mehr kaufen? So einfach ist es nicht, denn in den Nähereien hängen ganze Familien von diesem einen Euro ab. Zwei Euro wären allerdings auch bezahlbar.',
        'هل يجب إذن ألّا نشتري الجينز؟ الأمر ليس بهذه البساطة، ففي معامل الخياطة تعيش عائلات كاملة من هذا اليورو. لكن يوروين أيضاً يمكن دفعهما.',
      ),
      DialogueLine(
        'Referentin',
        'Fragen Sie in Ihrem Geschäft nach, woher die Ware stammt. Beim ersten Mal wird man die Schultern zucken. Fragen zehn Kunden, ruft jemand in der Zentrale an.',
        'اسألوا في متجركم من أين تأتي البضاعة. في المرّة الأولى سيهزّون أكتافهم. وإذا سأل عشرة زبائن اتّصل أحدهم بالإدارة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum wird die Hose in so vielen Ländern produziert?',
        options: [
          'Weil es so am wenigsten kostet.',
          'Weil Baumwolle überall wächst.',
          'Weil die Qualität so besser ist.',
        ],
        answer: 0,
        explanation:
            '[[dorthin, wo er am billigsten ist]]: والنقل بالسفينة رخيص جداً.',
      ),
      ListeningQuestion(
        'Wer bekommt den größten Teil des Preises?',
        options: ['Die Näherin.', 'Die Marke.', 'Das Geschäft.'],
        answer: 2,
        explanation:
            '[[Rund die Hälfte bleibt im Handel]]: والماركة تأخذ الربع.',
      ),
      ListeningQuestion(
        'Was sagt sie über einen Verzicht auf Jeans?',
        options: [
          'Er ist die beste Lösung.',
          'Er würde auch Arbeiterinnen schaden.',
          'Er spart viel Geld.',
        ],
        answer: 1,
        explanation: '[[hängen ganze Familien von diesem einen Euro ab]]: [[abhängen von]] يعني اعتمد على.',
      ),
      ListeningQuestion(
        'Was rät sie den Zuhörern?',
        options: [
          'Nur im Internet zu kaufen.',
          'Weniger zu bezahlen.',
          'Nach der Herkunft zu fragen.',
        ],
        answer: 2,
        explanation:
            '[[woher die Ware stammt]]: كثرة الأسئلة تدفع المتاجر إلى التحرّك.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-55',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Das Klassentreffen',
    title: 'لقاء زملاء المدرسة',
    lines: [
      DialogueLine(
        'Birgit',
        'Volker, kommst du am Samstag zum Klassentreffen? Dreißig Jahre Abitur, das kann man doch nicht verpassen!',
        'فولكر، هل تأتي يوم السبت إلى لقاء زملاء الصفّ؟ ثلاثون سنة على الثانوية، لا يمكن أن يفوتنا ذلك!',
      ),
      DialogueLine(
        'Volker',
        'Ehrlich gesagt überlege ich noch. Beim letzten Mal hat jeder nur erzählt, wie groß sein Haus ist. Ich bin nach zwei Stunden gegangen und hatte schlechte Laune.',
        'بصراحة ما زلت أفكّر. في المرّة الأخيرة لم يحكِ كل واحد إلا عن حجم بيته. ذهبت بعد ساعتين ومزاجي سيّئ.',
      ),
      DialogueLine(
        'Birgit',
        'Das war vor zehn Jahren! Inzwischen sind einige geschieden, andere krank gewesen, und Peter hat seine Firma verloren. Man redet jetzt anders miteinander, glaub mir.',
        'كان ذلك قبل عشر سنوات! بعضهم انفصل منذ ذلك الحين، وآخرون مرضوا، وبيتر خسر شركته. صار الناس يتحدّثون الآن بشكل مختلف، صدّقني.',
      ),
      DialogueLine(
        'Volker',
        'Peter? Der hat mir früher immer die Hausaufgaben abgeschrieben. Das tut mir leid, wirklich. Weiß man, wie es ihm geht?',
        'بيتر؟ كان ينقل منّي الواجبات دائماً. يؤسفني ذلك حقّاً. هل يعرف أحد كيف حاله؟',
      ),
      DialogueLine(
        'Birgit',
        'Er kommt, und er hat ausdrücklich nach dir gefragt. Du seist der Einzige gewesen, der ihn damals nie ausgelacht hat.',
        'سيأتي، وقد سأل عنك بشكل خاصّ. قال إنك كنت الوحيد الذي لم يضحك عليه يوماً آنذاك.',
      ),
      DialogueLine(
        'Volker',
        'Das hat er gesagt? Dann kann ich ja schlecht zu Hause bleiben. Soll ich dich abholen? Aber ich fahre um elf zurück, egal, wie schön es ist.',
        'قال ذلك؟ إذن لا يمكنني أن أبقى في البيت. هل آتي لأخذك؟ لكني أعود في الحادية عشرة مهما كان اللقاء جميلاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum zögert Volker zuerst?',
        options: [
          'Er hat an dem Tag keine Zeit.',
          'Das letzte Treffen gefiel ihm nicht.',
          'Er hat mit Peter gestritten.',
        ],
        answer: 1,
        explanation: '[[hatte schlechte Laune]]: كان الجميع يتباهون ببيوتهم.',
      ),
      ListeningQuestion.trueFalse(
        'Birgit glaubt, dass die Gespräche diesmal ehrlicher werden.',
        correct: true,
        explanation: '[[Man redet jetzt anders miteinander]]: لأن كثيرين مرّوا بأوقات صعبة.',
      ),
      ListeningQuestion(
        'Warum entscheidet sich Volker für das Treffen?',
        options: [
          'Ein früherer Mitschüler möchte ihn sehen.',
          'Birgit holt ihn ab.',
          'Er will sein Haus zeigen.',
        ],
        answer: 0,
        explanation: '[[er hat ausdrücklich nach dir gefragt]]: يقصد بيتر.',
      ),
      ListeningQuestion.trueFalse(
        'Volker will bis zum Ende der Feier bleiben.',
        correct: false,
        explanation: '[[ich fahre um elf zurück]]: مهما كان اللقاء جميلاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-56',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Uhrmacherin im Turm',
    title: 'صانعة الساعات في البرج',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Wir sind heute zu Gast im Turm der Stadtkirche, zweihundertelf Stufen über dem Marktplatz. Frau Zeller, Sie steigen hier jede Woche hinauf. Warum läuft diese Uhr nicht elektrisch?',
        'نحن اليوم ضيوف في برج كنيسة المدينة، على ارتفاع مئتين وإحدى عشرة درجة فوق ساحة السوق. سيدة تسيلر، تصعدين إلى هنا كل أسبوع. لماذا لا تعمل هذه الساعة بالكهرباء؟',
      ),
      DialogueLine(
        'Frau Zeller',
        'Sie lief sogar eine Zeit lang elektrisch! In den siebziger Jahren hat man einen Motor eingebaut. Der war nach zwölf Jahren kaputt, das alte Werk von 1687 dagegen funktionierte sofort wieder.',
        'بل عملت مدّة بالكهرباء! رُكّب لها محرّك في السبعينيات. تعطّل بعد اثنتي عشرة سنة، أما الآلية القديمة من سنة 1687 فعملت من جديد فوراً.',
      ),
      DialogueLine('Moderatorin', 'Wie genau geht sie?', 'ما مدى دقّتها؟'),
      DialogueLine(
        'Frau Zeller',
        'Auf etwa eine Minute pro Woche. Wenn es sehr kalt wird, geht sie vor, weil sich das Metall zusammenzieht. Dann lege ich eine kleine Münze auf das Pendel, das genügt.',
        'بفارق دقيقة تقريباً في الأسبوع. عندما يشتدّ البرد تتقدّم لأن المعدن ينكمش. عندها أضع قطعة نقود صغيرة على البندول، وهذا يكفي.',
      ),
      DialogueLine(
        'Moderatorin',
        'Haben Sie einmal einen Fehler gemacht?',
        'هل أخطأت يوماً؟',
      ),
      DialogueLine(
        'Frau Zeller',
        'An einem Silvesterabend, ja. Die Uhr schlug vier Minuten zu früh Mitternacht. Der ganze Platz hat sich umarmt, und keiner hat sich beschwert. Ich habe es erst Jahre später gestanden.',
        'في ليلة رأس سنة، نعم. دقّت الساعة منتصف الليل قبل أوانه بأربع دقائق. تعانق كل من في الساحة ولم يشتكِ أحد. ولم أعترف بذلك إلا بعد سنوات.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wer übernimmt einmal Ihre Arbeit?',
        'من سيتولّى عملك يوماً ما؟',
      ),
      DialogueLine(
        'Frau Zeller',
        'Das macht mir Sorgen. In ganz Deutschland lernen nur wenige junge Leute diesen Beruf. Aber letzten Herbst kam eine Schülerin mit herauf, und seitdem fragt sie jede Woche, ob sie aufziehen darf.',
        'هذا يقلقني. قليل من الشباب في ألمانيا كلّها يتعلّمون هذه المهنة. لكن تلميذة صعدت معي في الخريف الماضي، ومنذ ذلك الحين تسأل كل أسبوع هل يمكنها أن تعبّئ الساعة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt Frau Zeller über den elektrischen Motor?',
        options: [
          'Er ist genauer.',
          'Er hielt nicht lange.',
          'Er ist noch in Gebrauch.',
        ],
        answer: 1,
        explanation: '[[Der war nach zwölf Jahren kaputt]]: أما الآلية القديمة فما زالت تعمل.',
      ),
      ListeningQuestion(
        'Was macht sie bei großer Kälte?',
        options: [
          'Sie stellt die Uhr ab.',
          'Sie heizt den Turm.',
          'Sie verändert das Pendel ein wenig.',
        ],
        answer: 2,
        explanation: '[[lege ich eine kleine Münze auf das Pendel]]: لأن الساعة تتقدّم في البرد.',
      ),
      ListeningQuestion(
        'Was passierte an Silvester?',
        options: [
          'Die Uhr schlug zu früh.',
          'Die Uhr blieb stehen.',
          'Viele Leute beschwerten sich.',
        ],
        answer: 0,
        explanation:
            '[[schlug vier Minuten zu früh Mitternacht]]: ولم ينتبه أحد.',
      ),
      ListeningQuestion(
        'Was gibt ihr Hoffnung?',
        options: [
          'Der Beruf wird besser bezahlt.',
          'Ein Mädchen interessiert sich dafür.',
          'Es gibt viele Auszubildende.',
        ],
        answer: 1,
        explanation: '[[seitdem fragt sie jede Woche, ob sie aufziehen darf]]: [[aufziehen]] هنا يعني تعبئة الساعة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-57',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Darf man Kinderfotos ins Netz stellen?',
    title: 'نقاش: صور الأطفال على الشبكة',
    lines: [
      DialogueLine(
        'Frau Moreno',
        'Hallo, Lucia Moreno, ich schreibe seit fünf Jahren über unseren Familienalltag im Netz. Meine Söhne sind auf manchen Bildern zu sehen, aber nie im Bad und nie weinend.',
        'مرحباً، لوثيا مورينو، أكتب منذ خمس سنوات عن يومياتنا العائلية على الشبكة. يظهر ولداي في بعض الصور، لكن ليس في الحمّام أبداً ولا وهما يبكيان.',
      ),
      DialogueLine(
        'Herr Ritter',
        'Mein Name ist Georg Ritter, ich bin Anwalt. Zu mir kam ein Siebzehnjähriger, der seine Mutter verklagen wollte. Von ihm gab es zweitausend Fotos im Netz, und seine Klasse kannte alle.',
        'اسمي غيورغ ريتر وأنا محامٍ. جاءني فتى في السابعة عشرة أراد أن يقاضي أمّه. كانت له على الشبكة ألفا صورة، وصفّه يعرفها كلّها.',
      ),
      DialogueLine(
        'Frau Moreno',
        'Zweitausend, das ist furchtbar! So etwas würde ich niemals verteidigen. Peinliche Bilder gehören ins Familienalbum.',
        'ألفان، هذا فظيع! لن أدافع أبداً عن شيء كهذا. الصور المحرجة مكانها ألبوم العائلة.',
      ),
      DialogueLine(
        'Herr Ritter',
        'Da sind wir uns einig. Nur entscheiden Sie, was peinlich ist, nicht das Kind. Ein Bild mit Schultüte finden Sie süß, ein Dreizehnjähriger vielleicht nicht.',
        'في هذا نتّفق. لكنك أنت من تقرّرين ما هو محرج لا الطفل. صورة في أول يوم مدرسة تجدينها لطيفة، وربما لا يجدها كذلك فتى في الثالثة عشرة.',
      ),
      DialogueLine(
        'Frau Moreno',
        'Meine Söhne sind acht und zehn, und ich frage sie jedes Mal. Der Jüngere sagt oft Nein, dann bleibt das Bild privat.',
        'ولداي في الثامنة والعاشرة، وأسألهما كل مرّة. الأصغر يقول لا غالباً، فتبقى الصورة خاصّة.',
      ),
      DialogueLine(
        'Herr Ritter',
        'Das ist mehr, als die meisten tun. Doch ein Achtjähriger kann nicht wissen, was eine Suchmaschine in zwanzig Jahren daraus macht. Warten Sie lieber, bis sie erwachsen sind.',
        'هذا أكثر ممّا يفعله الأغلبية. لكن طفلاً في الثامنة لا يستطيع أن يعرف ماذا سيفعل محرّك بحث بذلك بعد عشرين سنة. الأفضل أن تنتظري حتى يكبرا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Ich zeige nicht alles aus unserem Leben.“',
        options: ['Frau Moreno', 'Herr Ritter', 'Beide'],
        answer: 0,
        explanation: '[[nie im Bad und nie weinend]]: لها حدود واضحة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Peinliche Fotos sollten nicht veröffentlicht werden.“',
        options: ['Frau Moreno', 'Herr Ritter', 'Beide'],
        answer: 2,
        explanation: '[[Peinliche Bilder gehören ins Familienalbum … Da sind wir uns einig]]: يقولها المحامي صراحة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Eltern sehen das oft anders als ihre Kinder.“',
        options: ['Frau Moreno', 'Herr Ritter', 'Beide'],
        answer: 1,
        explanation: '[[finden Sie süß, ein Dreizehnjähriger vielleicht nicht]]: الطفل قد يحكم بشكل مختلف.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Kinder werden vorher gefragt.“',
        options: ['Frau Moreno', 'Herr Ritter', 'Beide'],
        answer: 0,
        explanation:
            '[[ich frage sie jedes Mal]]: وإذا قالا لا بقيت الصورة خاصّة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Kleine Kinder können die Folgen nicht einschätzen.“',
        options: ['Frau Moreno', 'Herr Ritter', 'Beide'],
        answer: 1,
        explanation:
            '[[ein Achtjähriger kann nicht wissen]]: لذلك ينصح بالانتظار.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-58',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Die Kunst des Zuhörens',
    title: 'محاضرة: فنّ الاستماع',
    lines: [
      DialogueLine(
        'Kommunikationstrainerin',
        'Herzlich willkommen. Ich leite Kurse, in denen Erwachsene etwas lernen, das sie zu können glauben: zuhören. In der ersten Übung müssen sie drei Minuten schweigen. Die meisten schaffen vierzig Sekunden.',
        'أهلاً وسهلاً. أدير دورات يتعلّم فيها الكبار شيئاً يظنّون أنهم يتقنونه: الاستماع. في التمرين الأول عليهم أن يصمتوا ثلاث دقائق. أغلبهم يصمد أربعين ثانية.',
      ),
      DialogueLine(
        'Kommunikationstrainerin',
        'Warum fällt uns das so schwer? Weil wir viermal schneller denken, als ein anderer spricht. In den Lücken planen wir schon unsere Antwort oder den Einkauf.',
        'لماذا يصعب علينا ذلك؟ لأننا نفكّر أسرع بأربع مرّات ممّا يتكلّم الآخر. وفي الفراغات نخطّط لجوابنا أو للمشتريات.',
      ),
      DialogueLine(
        'Kommunikationstrainerin',
        'Der häufigste Fehler ist gut gemeint. Eine Freundin erzählt vom Streit mit ihrem Chef, und wir sagen: „Das kenne ich, bei mir war das so.“ Schon geht es um uns.',
        'أكثر الأخطاء شيوعاً نيّته حسنة. تحكي صديقة عن شجار مع مديرها فنقول: «أعرف هذا، حدث لي الشيء نفسه». فيصير الكلام عنّا.',
      ),
      DialogueLine(
        'Kommunikationstrainerin',
        'Ebenso ungünstig ist der schnelle Ratschlag. Wer Sorgen hat, sucht selten eine Lösung, sondern zuerst jemanden, der ihn versteht.',
        'والنصيحة السريعة سيّئة كذلك. من لديه هموم نادراً ما يبحث عن حلّ، بل عمّن يفهمه أولاً.',
      ),
      DialogueLine(
        'Kommunikationstrainerin',
        'Versuchen Sie es stattdessen mit einem einzigen Satz: „Erzähl mir mehr davon.“ Und dann zählen Sie innerlich bis fünf. In dieser Stille kommt oft das, worum es eigentlich geht.',
        'جرّبوا بدلاً من ذلك جملة واحدة: «احكِ لي أكثر عن ذلك». ثم عدّوا في داخلكم حتى خمسة. في هذا الصمت يأتي غالباً ما هو جوهر الأمر.',
      ),
      DialogueLine(
        'Kommunikationstrainerin',
        'Übrigens: Ihr Telefon sollte dabei nicht auf dem Tisch liegen, auch nicht umgedreht. Allein sein Anblick macht Gespräche nachweislich oberflächlicher.',
        'وبالمناسبة: لا ينبغي أن يكون هاتفكم على الطاولة أثناء ذلك، ولا حتى مقلوباً. مجرّد رؤيته تجعل الأحاديث أكثر سطحية، وهذا مثبت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hören wir oft schlecht zu?',
        options: [
          'Wir sind zu müde.',
          'Unsere Gedanken sind schneller als die Worte.',
          'Die anderen reden zu leise.',
        ],
        answer: 1,
        explanation: '[[viermal schneller denken, als ein anderer spricht]]: لذلك نفكّر في أشياء أخرى.',
      ),
      ListeningQuestion(
        'Was ist an „Das kenne ich“ problematisch?',
        options: [
          'Man spricht dann über sich selbst.',
          'Es ist meistens gelogen.',
          'Es klingt unhöflich.',
        ],
        answer: 0,
        explanation: '[[Schon geht es um uns]]: بدل أن يكون الكلام عن الصديقة.',
      ),
      ListeningQuestion(
        'Was brauchen Menschen mit Sorgen zuerst?',
        options: ['Einen guten Rat.', 'Ein wenig Ablenkung.', 'Verständnis.'],
        answer: 2,
        explanation: '[[jemanden, der ihn versteht]]: والحلّ يأتي لاحقاً.',
      ),
      ListeningQuestion(
        'Was soll man nach dem Satz „Erzähl mir mehr davon“ tun?',
        options: ['Notizen machen.', 'Kurz warten.', 'Eine Frage stellen.'],
        answer: 1,
        explanation:
            '[[zählen Sie innerlich bis fünf]]: في الصمت يظهر جوهر الأمر.',
      ),
      ListeningQuestion(
        'Was gilt für das Telefon?',
        options: [
          'Man darf es umdrehen.',
          'Man soll es leise stellen.',
          'Man soll es wegräumen.',
        ],
        answer: 2,
        explanation: '[[nicht auf dem Tisch liegen, auch nicht umgedreht]]: حتى رؤيته تؤثّر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-59',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Nachbar mit der Trompete',
    title: 'الجار وآلة البوق',
    lines: [
      DialogueLine(
        'Frau Seidel',
        'Rafael? Haben Sie einen Moment? Ich wohne unter Ihnen, im zweiten Stock. Es geht um Ihre Trompete.',
        'رافائيل؟ هل لديك لحظة؟ أسكن تحتك في الطابق الثاني. الأمر يخصّ البوق الذي تعزف عليه.',
      ),
      DialogueLine(
        'Rafael',
        'Oh, bin ich zu laut? Ich halte mich eigentlich an die Hausordnung und spiele nie nach acht.',
        'آه، هل صوتي عالٍ؟ ألتزم في الحقيقة بنظام العمارة ولا أعزف أبداً بعد الثامنة.',
      ),
      DialogueLine(
        'Frau Seidel',
        'Darüber beschwere ich mich auch nicht. Mir ist nur aufgefallen, dass Sie seit drei Wochen dasselbe Lied üben und immer an der gleichen Stelle aufhören.',
        'لا أشتكي من ذلك. لاحظت فقط أنك تتدرّب منذ ثلاثة أسابيع على الأغنية نفسها وتتوقّف دائماً عند الموضع نفسه.',
      ),
      DialogueLine(
        'Rafael',
        'Ja, da kommt ein hoher Ton, den ich einfach nicht treffe. Am Zwanzigsten soll ich das Stück bei der Hochzeit meines Bruders spielen. Ich bin ziemlich verzweifelt.',
        'نعم، هناك نغمة عالية لا أصيبها أبداً. يجب أن أعزف القطعة يوم العشرين في عرس أخي. أنا يائس بعض الشيء.',
      ),
      DialogueLine(
        'Frau Seidel',
        'Wissen Sie, ich habe dreißig Jahre im Rundfunkorchester gespielt. Nicht Trompete, sondern Horn, aber das Problem ist dasselbe. Sie holen zu spät Luft.',
        'أتدري، عزفت ثلاثين سنة في أوركسترا الإذاعة. ليس البوق بل الهورن، لكن المشكلة واحدة. أنت تأخذ النَفَس متأخّراً.',
      ),
      DialogueLine(
        'Rafael',
        'Im Ernst? Würden Sie es mir zeigen? Ich bezahle natürlich dafür!',
        'حقّاً؟ هل ترينني كيف؟ سأدفع مقابل ذلك طبعاً!',
      ),
      DialogueLine(
        'Frau Seidel',
        'Unsinn. Tragen Sie mir samstags die Getränke hoch, dann sind wir quitt. Und jetzt holen Sie das Instrument, bevor es acht ist!',
        'كلام فارغ. احمل لي المشروبات إلى فوق أيام السبت ونكون متعادلين. والآن أحضر الآلة قبل أن تصير الثامنة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum spricht Frau Seidel mit Rafael?',
        options: [
          'Sie will sich beschweren.',
          'Sie möchte die Trompete kaufen.',
          'Sie hat sein Problem beim Üben gehört.',
        ],
        answer: 2,
        explanation: '[[immer an der gleichen Stelle aufhören]]: لا تشتكي بل تريد المساعدة.',
      ),
      ListeningQuestion.trueFalse(
        'Rafael spielt oft noch spätabends.',
        correct: false,
        explanation: '[[spiele nie nach acht]]: يلتزم بنظام العمارة.',
      ),
      ListeningQuestion(
        'Welchen Fehler macht Rafael?',
        options: [
          'Er atmet nicht rechtzeitig ein.',
          'Er spielt zu schnell.',
          'Er hält das Instrument falsch.',
        ],
        answer: 0,
        explanation:
            '[[Sie holen zu spät Luft]]: [[Luft holen]] يعني أخذ النَفَس.',
      ),
      ListeningQuestion(
        'Was möchte Frau Seidel für ihre Hilfe?',
        options: [
          'Geld.',
          'Hilfe beim Tragen.',
          'Eine Einladung zur Hochzeit.',
        ],
        answer: 1,
        explanation: '[[Tragen Sie mir samstags die Getränke hoch]]: [[quitt sein]] يعني لا يدين أحد للآخر بشيء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-60',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Der Sammler alter Handys',
    title: 'جامع الهواتف القديمة',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Quandt, in Ihrem Keller liegen elftausend alte Mobiltelefone. Weiß Ihre Frau davon?',
        'سيد كفانت، في قبو بيتك أحد عشر ألف هاتف محمول قديم. هل تعلم زوجتك بذلك؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Sie hat das erste gefunden! Es war ihr eigenes, von 1998. Sie wollte nur die Nachrichten von damals noch einmal lesen, und ich habe drei Tage gebraucht, um ein passendes Ladegerät zu bauen.',
        'هي من وجدت الأول! كان هاتفها هي، من سنة 1998. أرادت فقط أن تقرأ رسائل ذلك الوقت مرّة أخرى، واحتجت إلى ثلاثة أيام لأصنع شاحناً مناسباً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Und was machen Sie mit den Geräten?',
        'وماذا تفعل بالأجهزة؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Ich rette, was darauf ist. Zu mir kommen Leute, die die letzte Sprachnachricht ihres Vaters suchen oder die ersten Bilder eines Kindes. In acht von zehn Fällen klappt es.',
        'أنقذ ما عليها. يأتي إليّ أناس يبحثون عن آخر رسالة صوتية من أبيهم أو أول صور لطفل. وينجح الأمر في ثماني حالات من عشر.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wozu brauchen Sie dafür elftausend Telefone?',
        'ولماذا تحتاج إلى أحد عشر ألف هاتف؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Als Ersatzteillager. Von manchen Modellen gibt es weltweit vielleicht noch fünfzig Stück. Wenn ein Bildschirm kaputt ist, nützt mir das beste Werkzeug nichts, ich brauche genau diesen einen.',
        'مخزناً لقطع الغيار. من بعض الموديلات ربما لم يبقَ في العالم إلا خمسون. إذا انكسرت شاشة فلا تنفعني أفضل الأدوات، بل أحتاج إلى تلك الشاشة بالضبط.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was raten Sie unseren Hörern?',
        'بماذا تنصح مستمعينا؟',
      ),
      DialogueLine(
        'Herr Quandt',
        'Drucken Sie die zehn wichtigsten Bilder Ihres Lebens aus. Ein Foto auf Papier hält hundert Jahre, und man braucht dafür nur Augen.',
        'اطبعوا أهمّ عشر صور في حياتكم. الصورة على الورق تدوم مئة سنة، ولا تحتاج إلا إلى عينين.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie fing alles an?',
        options: [
          'Er arbeitete in einem Handyladen.',
          'Seine Frau wollte alte Nachrichten lesen.',
          'Er erbte eine Sammlung.',
        ],
        answer: 1,
        explanation: '[[die Nachrichten von damals noch einmal lesen]]: كان الهاتف من سنة 1998.',
      ),
      ListeningQuestion(
        'Was suchen seine Kunden?',
        options: [
          'Günstige Geräte.',
          'Seltene Modelle.',
          'Persönliche Erinnerungen.',
        ],
        answer: 2,
        explanation:
            '[[die letzte Sprachnachricht ihres Vaters]]: أو أول صور لطفل.',
      ),
      ListeningQuestion(
        'Wofür braucht er so viele Telefone?',
        options: [
          'Für einzelne Bauteile.',
          'Für ein Museum.',
          'Zum Verkaufen.',
        ],
        answer: 0,
        explanation: '[[Als Ersatzteillager]]: بعض الموديلات صارت نادرة جداً.',
      ),
      ListeningQuestion(
        'Was empfiehlt er?',
        options: [
          'Bilder auf mehreren Geräten zu speichern.',
          'Wichtige Bilder auf Papier zu haben.',
          'Weniger zu fotografieren.',
        ],
        answer: 1,
        explanation: '[[Ein Foto auf Papier hält hundert Jahre]]: لذلك ينصح بطباعة أهمّ الصور.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-61',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Fremd in der eigenen Sprache',
    title: 'محاضرة: غريب في لغته',
    lines: [
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Guten Abend. Kennen Sie das? Sie stehen beim Amt, lesen ein Formular in Ihrer Muttersprache und verstehen: nichts. Es liegt nicht an Ihnen.',
        'مساء الخير. هل تعرفون هذا؟ أنتم في دائرة رسمية، تقرؤون استمارة بلغتكم الأم ولا تفهمون شيئاً. الذنب ليس ذنبكم.',
      ),
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Unser Institut hat vierhundert Behördenbriefe untersucht. Der durchschnittliche Satz hatte einunddreißig Wörter. Ab etwa zwanzig verlieren die meisten Leser den Faden.',
        'درس معهدنا أربعمئة رسالة من الدوائر الرسمية. كان في الجملة المتوسّطة إحدى وثلاثون كلمة. وابتداءً من عشرين تقريباً يفقد معظم القرّاء خيط الكلام.',
      ),
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Die Folgen sind teuer. Eine Stadt im Norden hat ihre Mahnungen umgeschrieben, kürzer und freundlicher. Danach bezahlten ein Fünftel mehr Bürger pünktlich, und das Telefon klingelte nur noch halb so oft.',
        'العواقب مكلفة. أعادت مدينة في الشمال كتابة إنذارات الدفع بشكل أقصر وألطف. بعدها دفع خُمس إضافي من المواطنين في الموعد، وصار الهاتف يرنّ نصف المرّات فقط.',
      ),
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Warum schreiben Ämter trotzdem so kompliziert? Viele Beamte haben Angst, vor Gericht einen Fehler zu machen. Also übernehmen sie Sätze, die schon seit vierzig Jahren niemand mehr versteht.',
        'لماذا تكتب الدوائر مع ذلك بهذا التعقيد؟ كثير من الموظّفين يخافون أن يرتكبوا خطأً أمام المحكمة. فينقلون جملاً لا يفهمها أحد منذ أربعين سنة.',
      ),
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Dabei sagt kein Gesetz, dass ein Brief hässlich sein muss. Verständlich zu schreiben, ist nicht ungenau, sondern anstrengend, und zwar für den Schreiber statt für den Leser.',
        'مع أنه لا قانون يقول إن الرسالة يجب أن تكون قبيحة. الكتابة المفهومة ليست غير دقيقة بل متعبة، وللكاتب لا للقارئ.',
      ),
      DialogueLine(
        'Sprachwissenschaftlerin',
        'Mein Test für jeden Text ist einfach. Lesen Sie ihn einer zwölfjährigen Person vor. Wenn sie fragt: „Und was soll ich jetzt machen?“, dann fangen Sie noch einmal an.',
        'اختباري لكل نصّ بسيط. اقرؤوه لطفل في الثانية عشرة. إذا سأل: «وماذا عليّ أن أفعل الآن؟» فابدؤوا من جديد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ergab die Untersuchung der Briefe?',
        options: [
          'Die Sätze sind zu lang.',
          'Es gibt viele Rechtschreibfehler.',
          'Die Briefe kommen zu spät.',
        ],
        answer: 0,
        explanation:
            '[[einunddreißig Wörter]]: والحدّ الذي يفهمه القارئ حوالي عشرين.',
      ),
      ListeningQuestion(
        'Was geschah, nachdem die Stadt ihre Briefe geändert hatte?',
        options: [
          'Mehr Bürger riefen an.',
          'Die Gebühren wurden gesenkt.',
          'Mehr Leute zahlten rechtzeitig.',
        ],
        answer: 2,
        explanation: '[[ein Fünftel mehr Bürger pünktlich]]: والمكالمات انخفضت إلى النصف.',
      ),
      ListeningQuestion(
        'Warum schreiben Beamte oft kompliziert?',
        options: [
          'Das Gesetz verlangt es.',
          'Sie wollen rechtlich nichts falsch machen.',
          'Sie haben wenig Zeit.',
        ],
        answer: 1,
        explanation: '[[haben Angst, vor Gericht einen Fehler zu machen]]: لا يوجد قانون يفرض ذلك.',
      ),
      ListeningQuestion(
        'Was sagt sie über verständliche Texte?',
        options: [
          'Sie machen dem Verfasser Mühe.',
          'Sie sind ungenauer.',
          'Sie sind immer kurz.',
        ],
        answer: 0,
        explanation: '[[für den Schreiber statt für den Leser]]: تقصد الجهد: [[anstrengend]].',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-62',
    levelCode: 'B2',
    kind: ListeningKind.message,
    plays: 1,
    titleGerman: 'Die Praktikumsstelle',
    title: 'مكان التدريب',
    lines: [
      DialogueLine(
        'Frau Dr. Krüger',
        'Hallo, Frau Benali, hier ist Krüger vom Institut für Meeresforschung. Ihre Bewerbung hat uns sehr gefallen, vor allem das Projekt über die Algen, das Sie in Ihrem Studium gemacht haben.',
        'مرحباً سيدة بن علي، معك كروغر من معهد أبحاث البحار. أعجبنا طلبك كثيراً، وخاصة المشروع عن الطحالب الذي أنجزته في دراستك.',
      ),
      DialogueLine(
        'Frau Dr. Krüger',
        'Eine Sache muss ich allerdings vorab klären. In unserer Anzeige stand „drei Monate ab April“. Das Schiff legt jetzt aber schon am zwanzigsten März ab, weil sich der Fahrplan geändert hat.',
        'لكن عليّ أن أوضّح أمراً مسبقاً. كان في إعلاننا «ثلاثة أشهر من أبريل». إلا أن السفينة ستبحر الآن في العشرين من مارس لأن البرنامج تغيّر.',
      ),
      DialogueLine(
        'Frau Dr. Krüger',
        'Falls Sie zu diesem Zeitpunkt noch Prüfungen haben, wäre das kein Hindernis. Sie könnten eine Woche später in Bergen zusteigen. Den Flug dorthin würden wir selbstverständlich bezahlen.',
        'إذا كانت لديك امتحانات في ذلك الوقت فلن يكون ذلك عائقاً. يمكنك أن تصعدي بعد أسبوع في بيرغن. وسندفع بالطبع ثمن الطيران إلى هناك.',
      ),
      DialogueLine(
        'Frau Dr. Krüger',
        'Seekrank werden übrigens fast alle, das brauchen Sie also nicht zu verschweigen. Wichtiger ist die ärztliche Untersuchung. Ohne sie darf niemand an Bord, und die Termine sind knapp.',
        'وبالمناسبة يصاب الجميع تقريباً بدوار البحر، فلا داعي لأن تخفي ذلك. الأهمّ هو الفحص الطبي. بدونه لا يُسمح لأحد بالصعود، والمواعيد قليلة.',
      ),
      DialogueLine(
        'Frau Dr. Krüger',
        'Rufen Sie mich doch morgen zwischen neun und elf an, dann besprechen wir alles Weitere. Ich würde mich freuen, wenn es klappt. Auf Wiederhören!',
        'اتّصلي بي غداً بين التاسعة والحادية عشرة فنناقش كل الباقي. سيسعدني أن ينجح الأمر. إلى اللقاء!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat sich geändert?',
        options: [
          'Die Dauer des Praktikums.',
          'Der Beginn der Fahrt.',
          'Das Ziel der Fahrt.',
        ],
        answer: 1,
        explanation: '[[legt jetzt aber schon am zwanzigsten März ab]]: كان الموعد الأول في أبريل.',
      ),
      ListeningQuestion(
        'Was könnte Frau Benali tun, wenn sie Prüfungen hat?',
        options: [
          'Die Prüfungen verschieben.',
          'Auf das Praktikum verzichten.',
          'Später in einem anderen Hafen einsteigen.',
        ],
        answer: 2,
        explanation: '[[eine Woche später in Bergen zusteigen]]: والمعهد يدفع ثمن الطيران.',
      ),
      ListeningQuestion.trueFalse(
        'Wer seekrank wird, darf nicht mitfahren.',
        correct: false,
        explanation:
            '[[Seekrank werden übrigens fast alle]]: أي أن ذلك ليس مشكلة.',
      ),
      ListeningQuestion.trueFalse(
        'Vor der Reise muss sie zum Arzt.',
        correct: true,
        explanation: '[[Ohne sie darf niemand an Bord]]: تقصد الفحص الطبي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-63',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Kochen für fünftausend',
    title: 'الطبخ لخمسة آلاف',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Oduya, Sie leiten die Küche eines großen Musikfestivals. Wie kocht man für fünftausend Menschen auf einer Wiese?',
        'سيدة أودويا، تديرين مطبخ مهرجان موسيقي كبير. كيف يُطبخ لخمسة آلاف شخص على مرج؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Mit einer Schaufel! Das ist kein Witz, in den großen Töpfen rühren wir mit einer Schaufel. Und mit einem Plan, der im Januar beginnt, obwohl das Festival erst im Juli ist.',
        'بمجرفة! هذه ليست نكتة، نحرّك في القدور الكبيرة بمجرفة. وبخطّة تبدأ في يناير مع أن المهرجان في يوليو.',
      ),
      DialogueLine(
        'Moderator',
        'Was war Ihre größte Panne?',
        'ما أكبر حادث سيّئ وقع لك؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Vor drei Jahren fiel nachts der Strom aus, und die Kühlwagen wurden warm. Um vier Uhr morgens haben wir sechshundert Kilo Gemüse zu Suppe verarbeitet. Es war das beliebteste Gericht des Wochenendes.',
        'قبل ثلاث سنوات انقطعت الكهرباء ليلاً وسخنت سيارات التبريد. في الرابعة صباحاً حوّلنا ستّمئة كيلو من الخضار إلى حساء. وكان أحبّ طبق في نهاية الأسبوع.',
      ),
      DialogueLine(
        'Moderator',
        'Bleibt am Ende viel übrig?',
        'وهل يبقى الكثير في النهاية؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Früher ja, da haben wir ganze Container weggeworfen. Heute können die Gäste vorher in der App bestellen, was sie essen. Die Reste holt am Sonntagabend eine Organisation für Bedürftige ab.',
        'قديماً نعم، كنّا نرمي حاويات كاملة. اليوم يستطيع الضيوف أن يطلبوا مسبقاً في التطبيق ما يأكلون. وتأخذ البقايا مساء الأحد منظّمة للمحتاجين.',
      ),
      DialogueLine(
        'Moderator',
        'Hören Sie bei der Arbeit überhaupt etwas von der Musik?',
        'هل تسمعين شيئاً من الموسيقى أثناء العمل أصلاً؟',
      ),
      DialogueLine(
        'Frau Oduya',
        'Nur den Bass. Aber einmal kam eine berühmte Sängerin in die Küche und wollte Zwiebeln schneiden, um sich vor dem Auftritt zu beruhigen. Sie hat furchtbar geweint und danach wunderbar gesungen.',
        'الباص فقط. لكن مرّة جاءت مغنّية مشهورة إلى المطبخ وأرادت أن تقطّع البصل لتهدأ قبل حفلها. بكت بشدّة ثم غنّت بشكل رائع.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann beginnt die Planung?',
        options: [
          'Etwa ein halbes Jahr vorher.',
          'Im Juli.',
          'Eine Woche vorher.',
        ],
        answer: 0,
        explanation:
            '[[mit einem Plan, der im Januar beginnt]]: والمهرجان في يوليو.',
      ),
      ListeningQuestion(
        'Was geschah nach dem Stromausfall?',
        options: [
          'Das Essen musste weggeworfen werden.',
          'Man kochte aus dem Gemüse eine Suppe.',
          'Das Festival wurde abgebrochen.',
        ],
        answer: 1,
        explanation:
            '[[sechshundert Kilo Gemüse zu Suppe verarbeitet]]: وصار أحبّ طبق.',
      ),
      ListeningQuestion(
        'Wie vermeidet man heute Abfall?',
        options: [
          'Man kocht weniger Gerichte.',
          'Man friert die Reste ein.',
          'Die Gäste bestellen im Voraus.',
        ],
        answer: 2,
        explanation: '[[können die Gäste vorher in der App bestellen]]: وما يبقى يأخذه المحتاجون.',
      ),
      ListeningQuestion(
        'Warum kam eine Sängerin in die Küche?',
        options: [
          'Sie war nervös.',
          'Sie hatte Hunger.',
          'Sie suchte ihre Band.',
        ],
        answer: 0,
        explanation: '[[um sich vor dem Auftritt zu beruhigen]]: فقطّعت البصل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-64',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Umzug nach Lissabon',
    title: 'الانتقال إلى لشبونة',
    lines: [
      DialogueLine(
        'Greta',
        'Simon, meine Firma bietet mir an, für zwei Jahre nach Lissabon zu gehen. Ich habe noch niemandem davon erzählt. Du bist der Erste.',
        'سيمون، تعرض عليّ شركتي أن أنتقل سنتين إلى لشبونة. لم أخبر أحداً بعد. أنت الأول.',
      ),
      DialogueLine(
        'Simon',
        'Wow! Und warum schaust du dann, als hättest du Zahnschmerzen?',
        'رائع! ولماذا تنظرين إذن كأن أسنانك تؤلمك؟',
      ),
      DialogueLine(
        'Greta',
        'Weil mein Vater seit dem Winter kaum noch allein zurechtkommt. Mein Bruder wohnt zwar um die Ecke, aber bisher habe immer ich mich um die Arzttermine gekümmert.',
        'لأن أبي لم يعد يتدبّر أمره وحده تقريباً منذ الشتاء. أخي يسكن قريباً منه، لكني أنا من كنت أهتمّ بمواعيد الطبيب دائماً.',
      ),
      DialogueLine(
        'Simon',
        'Hast du deinen Bruder denn einmal direkt gefragt? Manche Leute helfen nur deshalb nicht, weil es niemand von ihnen verlangt.',
        'هل سألت أخاك يوماً مباشرة؟ بعض الناس لا يساعدون فقط لأن أحداً لا يطلب منهم ذلك.',
      ),
      DialogueLine(
        'Greta',
        'Nein, ehrlich gesagt nicht. Ich habe einfach angenommen, dass er keine Zeit hat.',
        'لا، بصراحة لا. افترضت ببساطة أنه لا وقت لديه.',
      ),
      DialogueLine(
        'Simon',
        'Dann würde ich damit anfangen, und zwar bevor du der Firma antwortest. Bis wann musst du dich entscheiden?',
        'إذن كنت سأبدأ بذلك، وقبل أن تردّي على الشركة. حتى متى يجب أن تقرّري؟',
      ),
      DialogueLine(
        'Greta',
        'Bis Ende des Monats. Du hast recht, ich lade die beiden am Sonntag zum Essen ein. Vielleicht freut sich mein Vater ja sogar. Er wollte immer das Meer sehen.',
        'حتى نهاية الشهر. أنت محقّ، سأدعوهما إلى الغداء يوم الأحد. وربما يفرح أبي حتى. كان يريد دائماً أن يرى البحر.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum freut sich Greta nicht richtig?',
        options: [
          'Sie spricht kein Portugiesisch.',
          'Das Gehalt ist zu niedrig.',
          'Sie macht sich Sorgen um ihren Vater.',
        ],
        answer: 2,
        explanation: '[[mein Vater seit dem Winter kaum noch allein zurechtkommt]]: هي من تهتمّ بمواعيده.',
      ),
      ListeningQuestion(
        'Was schlägt Simon vor?',
        options: [
          'Mit dem Bruder zu sprechen.',
          'Das Angebot abzulehnen.',
          'Den Vater mitzunehmen.',
        ],
        answer: 0,
        explanation: '[[Hast du deinen Bruder denn einmal direkt gefragt]]: ربما يساعد إذا طُلب منه.',
      ),
      ListeningQuestion.trueFalse(
        'Gretas Bruder hat gesagt, dass er keine Zeit hat.',
        correct: false,
        explanation:
            '[[Ich habe einfach angenommen]]: هي افترضت ذلك فقط ولم تسأله.',
      ),
      ListeningQuestion.trueFalse(
        'Die Familie trifft sich am Wochenende.',
        correct: true,
        explanation: '[[ich lade die beiden am Sonntag zum Essen ein]]: تقصد الأب والأخ.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-65',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Schulden ohne Scham',
    title: 'محاضرة: ديون بلا خجل',
    lines: [
      DialogueLine(
        'Schuldnerberaterin',
        'Guten Abend. In meiner Beratungsstelle gibt es eine Schublade für ungeöffnete Briefe. Manche Leute bringen sie in Einkaufstüten mit, zwei Jahre alte Post, aus Angst nie aufgemacht.',
        'مساء الخير. في مكتب الاستشارة عندي درج للرسائل غير المفتوحة. بعض الناس يحضرونها في أكياس التسوّق، بريد عمره سنتان لم يُفتح خوفاً.',
      ),
      DialogueLine(
        'Schuldnerberaterin',
        'Wer sind diese Menschen? Nicht, wie viele glauben, Leute, die zu viele Schuhe kaufen. Die drei häufigsten Gründe heißen Krankheit, Trennung und Verlust der Arbeit. Das kann jeden von uns treffen.',
        'من هؤلاء؟ ليسوا، كما يظنّ كثيرون، أناساً يشترون أحذية أكثر من اللازم. أكثر ثلاثة أسباب شيوعاً هي المرض والانفصال وفقدان العمل. وهذا قد يصيب أيّ واحد منّا.',
      ),
      DialogueLine(
        'Schuldnerberaterin',
        'Der erste Schritt ist deshalb immer derselbe: Wir öffnen gemeinsam die Briefe und legen sie auf zwei Stapel. Links liegt, was sofort bezahlt werden muss: Miete und Strom. Rechts liegt alles andere.',
        'لذلك الخطوة الأولى هي نفسها دائماً: نفتح الرسائل معاً ونضعها في كومتين. على اليسار ما يجب دفعه فوراً: الإيجار والكهرباء. وعلى اليمين كل ما عدا ذلك.',
      ),
      DialogueLine(
        'Schuldnerberaterin',
        'Viele machen es genau umgekehrt. Sie bezahlen den, der am lautesten droht. Eine Wohnung zu verlieren, ist aber viel schlimmer als ein böser Anruf.',
        'كثيرون يفعلون العكس تماماً. يدفعون لمن يهدّد بأعلى صوت. لكن فقدان البيت أسوأ بكثير من مكالمة غاضبة.',
      ),
      DialogueLine(
        'Schuldnerberaterin',
        'Vorsicht vor Firmen, die im Internet schnelle Hilfe versprechen und zuerst eine Gebühr verlangen! Seriöse Beratung ist kostenlos, dafür wartet man leider oft einige Wochen.',
        'احذروا الشركات التي تعد على الإنترنت بمساعدة سريعة وتطلب رسماً أولاً! الاستشارة الجادّة مجّانية، لكن الانتظار للأسف قد يطول بضعة أسابيع.',
      ),
      DialogueLine(
        'Schuldnerberaterin',
        'Nach drei Jahren kann man in Deutschland schuldenfrei sein. Eine Klientin hat mir danach eine leere Einkaufstüte geschenkt. Sie hängt in meinem Büro.',
        'بعد ثلاث سنوات يمكن للمرء في ألمانيا أن يتخلّص من ديونه. أهدتني إحدى من ساعدتهنّ بعدها كيس تسوّق فارغاً. هو معلّق في مكتبي.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sagt sie über die Ursachen von Schulden?',
        options: [
          'Viele kaufen zu gern ein.',
          'Oft sind es schwere Ereignisse im Leben.',
          'Junge Leute sind besonders betroffen.',
        ],
        answer: 1,
        explanation: '[[Krankheit, Trennung und Verlust der Arbeit]]: قد يصيب ذلك أيّ شخص.',
      ),
      ListeningQuestion(
        'Welche Rechnungen sind am wichtigsten?',
        options: [
          'Die für Wohnen und Strom.',
          'Die ältesten.',
          'Die höchsten.',
        ],
        answer: 0,
        explanation: '[[was sofort bezahlt werden muss: Miete und Strom]]: توضع على اليسار.',
      ),
      ListeningQuestion(
        'Welchen Fehler machen viele?',
        options: [
          'Sie bezahlen gar nichts.',
          'Sie leihen sich Geld von Freunden.',
          'Sie zahlen zuerst dort, wo der Druck am größten ist.',
        ],
        answer: 2,
        explanation:
            '[[Sie bezahlen den, der am lautesten droht]]: لكن الإيجار أهمّ.',
      ),
      ListeningQuestion(
        'Woran erkennt man gute Beratung?',
        options: [
          'Sie hilft sofort.',
          'Sie verlangt kein Geld.',
          'Sie findet im Internet statt.',
        ],
        answer: 1,
        explanation: '[[Seriöse Beratung ist kostenlos]]: لكن الانتظار أطول.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-66',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Muss man ein Instrument lernen?',
    title: 'نقاش: الموسيقى أم البرمجة في المدرسة؟',
    lines: [
      DialogueLine(
        'Frau Jansen',
        'Ulrike Jansen, ich dirigiere ein Schulorchester. An vielen Schulen fällt Musik seit Jahren aus, und jetzt soll dafür Programmieren kommen. Das halte ich für einen schweren Fehler.',
        'أولريكه يانسن، أقود أوركسترا مدرسية. الموسيقى تسقط في مدارس كثيرة منذ سنوات، والآن يُراد أن تحلّ البرمجة محلّها. أعدّ ذلك خطأً كبيراً.',
      ),
      DialogueLine(
        'Herr Weber',
        'Florian Weber, ich entwickle Software. Ich habe als Kind Cello gespielt und möchte es nicht missen. Aber wer heute nicht versteht, wie ein Programm denkt, der wird von Programmen gelenkt.',
        'فلوريان فيبر، أطوّر برامج. عزفت التشيلو في طفولتي ولا أريد أن أكون قد حُرمت منه. لكن من لا يفهم اليوم كيف يفكّر البرنامج تقوده البرامج.',
      ),
      DialogueLine(
        'Frau Jansen',
        'Das Argument verstehe ich. Nur ändern sich Computer alle fünf Jahre, eine Geige seit dreihundert Jahren nicht. Und im Orchester lernt man, auf andere zu hören.',
        'أفهم هذه الحجّة. لكن الحواسيب تتغيّر كل خمس سنوات، والكمان لم يتغيّر منذ ثلاثمئة سنة. وفي الأوركسترا يتعلّم المرء أن يصغي إلى الآخرين.',
      ),
      DialogueLine(
        'Herr Weber',
        'Gute Software entsteht übrigens auch nur im Team, da ist der Unterschied kleiner, als Sie denken. Und Kreativität braucht man für beides.',
        'البرامج الجيدة أيضاً لا تنشأ إلا في فريق، فالفرق أصغر ممّا تظنّين. والإبداع لازم للأمرين.',
      ),
      DialogueLine(
        'Frau Jansen',
        'Einverstanden, ohne Fantasie geht beides nicht. Aber dann streichen Sie doch bitte etwas anderes, nicht ausgerechnet das einzige Fach ohne Bildschirm.',
        'موافقة، لا ينجح أيّ منهما بلا خيال. لكن احذفوا إذن شيئاً آخر من فضلكم، لا المادّة الوحيدة بلا شاشة.',
      ),
      DialogueLine(
        'Herr Weber',
        'Am liebsten gar nichts streichen! Eine Stunde Programmieren in der Woche würde mir genügen, und die könnte im Matheunterricht stattfinden.',
        'الأفضل ألّا يُحذف شيء! تكفيني ساعة برمجة في الأسبوع، ويمكن أن تكون في حصّة الرياضيات.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Man sollte verstehen, wie Computer funktionieren.“',
        options: ['Frau Jansen', 'Herr Weber', 'Beide'],
        answer: 1,
        explanation: '[[wie ein Programm denkt]]: وإلا قادتنا البرامج.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Technik veraltet schneller als Instrumente.“',
        options: ['Frau Jansen', 'Herr Weber', 'Beide'],
        answer: 0,
        explanation: '[[ändern sich Computer alle fünf Jahre, eine Geige seit dreihundert Jahren nicht]]: هذه حجّتها لصالح الموسيقى.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Für beide Bereiche braucht man Kreativität.“',
        options: ['Frau Jansen', 'Herr Weber', 'Beide'],
        answer: 2,
        explanation: '[[Kreativität braucht man für beides … ohne Fantasie geht beides nicht]]: يتّفقان في هذه النقطة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „In der Musik achtet man auf die Mitspieler.“',
        options: ['Frau Jansen', 'Herr Weber', 'Beide'],
        answer: 0,
        explanation:
            '[[lernt man, auf andere zu hören]]: تقصد العزف في الأوركسترا.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Programmieren könnte Teil eines anderen Faches sein.“',
        options: ['Frau Jansen', 'Herr Weber', 'Beide'],
        answer: 1,
        explanation: '[[die könnte im Matheunterricht stattfinden]]: ساعة واحدة في الأسبوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-67',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Lawinenretterin',
    title: 'منقذة الانهيارات الثلجية',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Frau Gruber, wenn in Tirol eine Lawine abgeht, sind Sie mit Ihrem Hund oft als Erste dort. Wie viel Zeit bleibt Ihnen?',
        'سيدة غروبر، عندما يقع انهيار ثلجي في تيرول تكونين مع كلبك غالباً أول الواصلين. كم من الوقت يبقى لك؟',
      ),
      DialogueLine(
        'Frau Gruber',
        'Nach einer Viertelstunde sinken die Chancen dramatisch. Deshalb sage ich allen: Die wichtigsten Retter sind nicht wir, sondern die Freunde, die danebenstehen und sofort graben.',
        'بعد ربع ساعة تنخفض الفرص بشدّة. لذلك أقول للجميع: أهمّ المنقذين ليسوا نحن بل الأصدقاء الواقفون بجانب المكان الذين يحفرون فوراً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was kann der Hund, was Technik nicht kann?',
        'ماذا يستطيع الكلب ولا تستطيعه التقنية؟',
      ),
      DialogueLine(
        'Frau Gruber',
        'Technik findet nur, wer ein Gerät trägt. Meine Hündin Rauna riecht einen Menschen durch zwei Meter Schnee. Für sie ist das übrigens ein Spiel, sie bekommt danach ihre alte Socke.',
        'التقنية لا تجد إلا من يحمل جهازاً. كلبتي راونا تشمّ إنساناً تحت مترين من الثلج. وهذه لعبة بالنسبة إليها، تحصل بعدها على جوربها القديم.',
      ),
      DialogueLine(
        'Moderatorin',
        'Sind die Leute heute leichtsinniger als früher?',
        'هل الناس اليوم أكثر تهوّراً من قبل؟',
      ),
      DialogueLine(
        'Frau Gruber',
        'Nicht leichtsinniger, aber besser ausgerüstet, und das kann gefährlich sein. Wer einen teuren Rucksack mit Luftkissen trägt, fährt manchmal einen Hang hinunter, den er sonst gemieden hätte.',
        'ليسوا أكثر تهوّراً، لكنهم أفضل تجهيزاً، وهذا قد يكون خطيراً. من يحمل حقيبة غالية بوسادة هوائية ينزل أحياناً منحدراً كان سيتجنّبه لولاها.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie verarbeiten Sie traurige Einsätze?',
        'كيف تتعاملين مع المهامّ الحزينة؟',
      ),
      DialogueLine(
        'Frau Gruber',
        'Wir reden darüber, noch am selben Abend, alle zusammen. Früher hat man geschwiegen und getrunken. Heute kocht einer, und jeder sagt einen Satz. Das hilft wirklich.',
        'نتحدّث عنها في المساء نفسه، كلّنا معاً. كان الناس قديماً يسكتون ويشربون. اليوم يطبخ أحدنا ويقول كل واحد جملة. هذا يساعد حقّاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer kann nach einer Lawine am besten helfen?',
        options: ['Der Hubschrauber.', 'Die Begleiter vor Ort.', 'Der Hund.'],
        answer: 1,
        explanation: '[[die Freunde, die danebenstehen und sofort graben]]: لأن الوقت قصير جداً.',
      ),
      ListeningQuestion(
        'Welchen Vorteil hat der Hund?',
        options: [
          'Er ist schneller als ein Mensch.',
          'Er wird nie müde.',
          'Er findet auch Personen ohne Gerät.',
        ],
        answer: 2,
        explanation: '[[Technik findet nur, wer ein Gerät trägt]]: أما الكلبة فتعتمد على الشمّ.',
      ),
      ListeningQuestion(
        'Was sagt sie über moderne Ausrüstung?',
        options: [
          'Sie kann zu mehr Risiko verleiten.',
          'Sie ist zu teuer.',
          'Sie funktioniert im Schnee schlecht.',
        ],
        answer: 0,
        explanation: '[[einen Hang hinunter, den er sonst gemieden hätte]]: [[meiden]] يعني تجنّب.',
      ),
      ListeningQuestion(
        'Was macht das Team nach schweren Einsätzen?',
        options: [
          'Es macht einige Tage Pause.',
          'Es spricht gemeinsam darüber.',
          'Es schweigt darüber.',
        ],
        answer: 1,
        explanation: '[[Wir reden darüber, noch am selben Abend]]: كان الصمت عادة قديمة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-68',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Der Mond und wir',
    title: 'محاضرة: القمر ونحن',
    lines: [
      DialogueLine(
        'Astronom',
        'Liebe Gäste der Sternwarte, heute ist Vollmond, und vermutlich hat jemand von Ihnen schlecht geschlafen. Ob das wirklich am Mond liegt, klären wir in den nächsten Minuten.',
        'ضيوف المرصد الأعزّاء، الليلة بدر، وربما نام أحدكم نوماً سيّئاً. هل السبب هو القمر فعلاً؟ هذا ما سنوضّحه في الدقائق القادمة.',
      ),
      DialogueLine(
        'Astronom',
        'Beginnen wir mit dem Sicheren. Der Mond bewegt die Meere, zweimal am Tag. Er bremst dabei die Erde ganz langsam ab. Zur Zeit der Dinosaurier dauerte ein Tag nur dreiundzwanzig Stunden.',
        'لنبدأ بما هو مؤكّد. القمر يحرّك البحار مرّتين في اليوم. وهو بذلك يبطئ الأرض ببطء شديد. في زمن الديناصورات كان اليوم ثلاثاً وعشرين ساعة فقط.',
      ),
      DialogueLine(
        'Astronom',
        'Nun zum Unsicheren. In Krankenhäusern erzählt man gern, bei Vollmond kämen mehr Kinder zur Welt. Man hat vierzig Millionen Geburten ausgewertet und nichts gefunden, nicht den kleinsten Unterschied.',
        'والآن إلى غير المؤكّد. يحبّ الناس في المستشفيات أن يحكوا أن أطفالاً أكثر يولدون عند اكتمال القمر. حُلّلت أربعون مليون ولادة ولم يُعثر على شيء، ولا أصغر فرق.',
      ),
      DialogueLine(
        'Astronom',
        'Warum glauben wir es trotzdem? Weil wir uns an die eine unruhige Nacht mit Vollmond erinnern und die zwanzig ruhigen vergessen.',
        'لماذا نصدّق ذلك مع هذا؟ لأننا نتذكّر الليلة المضطربة الوحيدة التي كان فيها بدر وننسى العشرين الهادئة.',
      ),
      DialogueLine(
        'Astronom',
        'Beim Schlaf ist die Sache spannender. Einige Untersuchungen deuten darauf hin, dass wir vor Vollmond etwa zwanzig Minuten kürzer schlafen. Der Grund könnte einfach das Licht am Abend sein.',
        'في النوم الأمر أكثر إثارة. تشير بعض الدراسات إلى أننا ننام قبل اكتمال القمر أقلّ بحوالي عشرين دقيقة. وقد يكون السبب ببساطة ضوء المساء.',
      ),
      DialogueLine(
        'Astronom',
        'Sie sehen also: Der Mond ist weder Zauberer noch bedeutungslos. Kommen Sie jetzt mit nach draußen, das Teleskop ist eingestellt. Und ziehen Sie sich warm an!',
        'ترون إذن: القمر ليس ساحراً وليس بلا معنى. تعالوا الآن معي إلى الخارج، فالتلسكوب جاهز. والبسوا ثياباً دافئة!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welchen Einfluss hat der Mond auf die Erde?',
        options: [
          'Er macht die Tage sehr langsam länger.',
          'Er erwärmt die Meere.',
          'Er macht die Tage kürzer.',
        ],
        answer: 0,
        explanation: '[[bremst dabei die Erde ganz langsam ab]]: كان اليوم ثلاثاً وعشرين ساعة.',
      ),
      ListeningQuestion(
        'Was ergab die Auswertung der Geburten?',
        options: [
          'Bei Vollmond gibt es mehr Geburten.',
          'Der Mond spielt keine Rolle.',
          'Bei Neumond gibt es weniger Geburten.',
        ],
        answer: 1,
        explanation:
            '[[nicht den kleinsten Unterschied]]: من أربعين مليون ولادة.',
      ),
      ListeningQuestion(
        'Warum halten sich solche Geschichten?',
        options: [
          'Ärzte verbreiten sie absichtlich.',
          'Zeitungen schreiben oft darüber.',
          'Man merkt sich nur, was dazu passt.',
        ],
        answer: 2,
        explanation:
            '[[die zwanzig ruhigen vergessen]]: نتذكّر ما يناسب اعتقادنا.',
      ),
      ListeningQuestion(
        'Was weiß man über den Schlaf vor Vollmond?',
        options: [
          'Er ist besonders tief.',
          'Er könnte etwas kürzer sein.',
          'Er verändert sich nie.',
        ],
        answer: 1,
        explanation:
            '[[etwa zwanzig Minuten kürzer schlafen]]: وربما السبب هو الضوء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-69',
    levelCode: 'B2',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Kulturnachrichten: Ein Dorf dreht einen Film',
    title: 'أخبار ثقافية: قرية تصوّر فيلماً',
    lines: [
      DialogueLine(
        'Sprecherin',
        'Zum Schluss die Kultur. Im niedersächsischen Dorf Wenderode ist gestern Abend ein Film gezeigt worden, an dem fast alle dreihundert Einwohner mitgewirkt haben, vom Säugling bis zur ältesten Dame.',
        'أخيراً الثقافة. في قرية فيندرودة في سكسونيا السفلى عُرض مساء أمس فيلم شارك فيه سكّانها الثلاثمئة كلّهم تقريباً، من الرضيع حتى أكبر سيدة سنّاً.',
      ),
      DialogueLine(
        'Sprecherin',
        'Entstanden ist die Idee, als vor vier Jahren der letzte Gasthof schloss. Man habe einen Grund gebraucht, sich wieder zu treffen, sagte die Regisseurin, die im Hauptberuf Busfahrerin ist.',
        'نشأت الفكرة عندما أغلق آخر نُزل قبل أربع سنوات. قالت المخرجة، وهي في عملها الأساسي سائقة حافلة، إنهم كانوا يحتاجون إلى سبب ليلتقوا من جديد.',
      ),
      DialogueLine(
        'Sprecherin',
        'Erzählt wird ein Kriminalfall: Aus der Kirche verschwindet die Glocke, und jeder verdächtigt jeden. Gedreht wurde nur sonntags, zwei Winter lang, und mehrere Szenen mussten wiederholt werden, weil Kühe durchs Bild liefen.',
        'تُحكى قصّة بوليسية: يختفي جرس الكنيسة ويشكّ كل واحد في الآخر. صُوّر الفيلم أيام الأحد فقط، شتاءين، وأعيدت عدّة مشاهد لأن الأبقار مرّت أمام الكاميرا.',
      ),
      DialogueLine(
        'Sprecherin',
        'Die Kosten von neuntausend Euro wurden durch Kuchenverkauf gedeckt. Inzwischen haben zwei Festivals angefragt, eines davon in Kanada. Dorthin will allerdings niemand reisen, weil im September Ernte ist.',
        'غُطّيت التكاليف البالغة تسعة آلاف يورو ببيع الكعك. وقد طلب مهرجانان الفيلم، أحدهما في كندا. لكن لا أحد يريد السفر إلى هناك لأن الحصاد في سبتمبر.',
      ),
      DialogueLine(
        'Sprecherin',
        'Wer den Film sehen möchte, hat am kommenden Samstag um neunzehn Uhr noch einmal Gelegenheit dazu, in der Scheune der Familie Holt. Decken bitte selbst mitbringen. Wer die Glocke gestohlen hat, verraten wir natürlich nicht.',
        'من يريد مشاهدة الفيلم فلديه فرصة أخرى يوم السبت القادم في السابعة مساءً في مخزن عائلة هولت. يرجى إحضار البطّانيات معكم. ومن سرق الجرس؟ لن نكشف ذلك بالطبع.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum entstand der Film?',
        options: [
          'Das Dorf brauchte Geld.',
          'Es gab keinen Treffpunkt mehr.',
          'Ein Festival hatte darum gebeten.',
        ],
        answer: 1,
        explanation: '[[als vor vier Jahren der letzte Gasthof schloss]]: أرادوا سبباً ليلتقوا.',
      ),
      ListeningQuestion(
        'Warum wurden Szenen noch einmal gedreht?',
        options: [
          'Das Wetter war schlecht.',
          'Die Schauspieler vergaßen ihren Text.',
          'Tiere störten die Aufnahmen.',
        ],
        answer: 2,
        explanation:
            '[[weil Kühe durchs Bild liefen]]: دخلت الأبقار في الصورة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Bewohner wollen zum Festival nach Kanada reisen.',
        correct: false,
        explanation: '[[Dorthin will allerdings niemand reisen]]: بسبب الحصاد في سبتمبر.',
      ),
      ListeningQuestion.trueFalse(
        'Der Film wird noch einmal gezeigt.',
        correct: true,
        explanation: '[[am kommenden Samstag um neunzehn Uhr noch einmal Gelegenheit]]: في مخزن عائلة هولت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-70',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Zu viele Apps',
    title: 'تطبيقات أكثر من اللازم',
    lines: [
      DialogueLine(
        'Opa Heinz',
        'Luisa, kannst du mir mal helfen? Ich wollte nur einen Arzttermin machen, und jetzt verlangt das Telefon ein Passwort mit Sonderzeichen.',
        'لويزا، هل تساعدينني؟ أردت فقط أن آخذ موعداً عند الطبيب، والآن يطلب الهاتف كلمة سرّ فيها رموز خاصّة.',
      ),
      DialogueLine(
        'Luisa',
        'Zeig mal, Opa. Ach, du hast ja drei verschiedene Gesundheits-Apps installiert! Welche benutzt deine Praxis denn?',
        'أرني يا جدّي. آه، ثبّتّ ثلاثة تطبيقات صحّية مختلفة! أيّها تستعمل عيادتك؟',
      ),
      DialogueLine(
        'Opa Heinz',
        'Das ist es ja! Der Hausarzt hat die blaue, der Augenarzt die grüne, und die Apotheke will, dass ich die mit dem Herz nehme. Früher habe ich einfach angerufen.',
        'هذه هي المشكلة! طبيب العائلة لديه الأزرق، وطبيب العيون الأخضر، والصيدلية تريد أن آخذ الذي عليه قلب. قديماً كنت أتّصل ببساطة.',
      ),
      DialogueLine(
        'Luisa',
        'Anrufen darfst du immer noch. Sie müssen dir auch am Telefon einen Termin geben. Hast du es heute schon probiert?',
        'ما زال يحقّ لك أن تتّصل. يجب عليهم أن يعطوك موعداً بالهاتف أيضاً. هل جرّبت اليوم؟',
      ),
      DialogueLine(
        'Opa Heinz',
        'Vierzig Minuten Warteschleife, mit Panflöte. Danach hat eine Stimme gesagt, ich solle die App benutzen.',
        'أربعون دقيقة انتظار مع موسيقى الناي. ثم قال صوت إن عليّ أن أستعمل التطبيق.',
      ),
      DialogueLine(
        'Luisa',
        'Das ist wirklich unmöglich. Weißt du was, wir richten jetzt eine App richtig ein, ich schreibe dir das Passwort in dein Adressbuch, und die anderen löschen wir.',
        'هذا غير مقبول فعلاً. أتدري، سنضبط الآن تطبيقاً واحداً كما يجب، وأكتب لك كلمة السرّ في دفتر العناوين، ونحذف الباقي.',
      ),
      DialogueLine(
        'Opa Heinz',
        'Und morgen gehe ich persönlich in die Praxis und beschwere mich. Es gibt schließlich Leute, die keine Enkelin haben.',
        'وغداً أذهب بنفسي إلى العيادة وأشتكي. فهناك في النهاية أناس ليست لهم حفيدة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist Opas Problem?',
        options: [
          'Sein Telefon ist kaputt.',
          'Er hat seinen Termin vergessen.',
          'Jede Stelle verlangt eine andere App.',
        ],
        answer: 2,
        explanation: '[[Der Hausarzt hat die blaue, der Augenarzt die grüne]]: والصيدلية تطبيقاً ثالثاً.',
      ),
      ListeningQuestion.trueFalse(
        'Opa hat versucht, die Praxis anzurufen.',
        correct: true,
        explanation: '[[Vierzig Minuten Warteschleife]]: [[Warteschleife]] هي الانتظار على الهاتف.',
      ),
      ListeningQuestion(
        'Was tut Luisa?',
        options: [
          'Sie lässt nur ein Programm übrig.',
          'Sie kauft ein neues Telefon.',
          'Sie ruft den Arzt an.',
        ],
        answer: 0,
        explanation: '[[wir richten jetzt eine App richtig ein]]: وتحذف التطبيقات الأخرى.',
      ),
      ListeningQuestion.trueFalse(
        'Opa will sich nur für sich selbst beschweren.',
        correct: false,
        explanation: '[[Es gibt schließlich Leute, die keine Enkelin haben]]: يفكّر فيمن لا يساعدهم أحد.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-71',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Frau hinter den Untertiteln',
    title: 'المرأة التي تصف الصور',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Lorenz, Sie beschreiben Filme für Menschen, die nicht sehen können. Wie passt ein ganzes Bild in eine Dialogpause von vier Sekunden?',
        'سيدة لورنتس، تصفين الأفلام لمن لا يستطيعون الرؤية. كيف تدخل صورة كاملة في فترة صمت من أربع ثوانٍ؟',
      ),
      DialogueLine(
        'Frau Lorenz',
        'Gar nicht. Man muss auswählen, und das ist die eigentliche Arbeit. Ist wichtig, dass es regnet, oder ist wichtig, dass sie den Ring nicht mehr trägt?',
        'لا تدخل. يجب أن نختار، وهذا هو العمل الحقيقي. هل المهمّ أن المطر ينزل، أم المهمّ أنها لم تعد تلبس الخاتم؟',
      ),
      DialogueLine('Moderator', 'Arbeiten Sie allein?', 'هل تعملين وحدك؟'),
      DialogueLine(
        'Frau Lorenz',
        'Nie. Neben mir sitzt immer mein Kollege Farid, der seit seiner Geburt blind ist. Er sagt sofort: „Das habe ich längst am Geräusch gehört, streich das!“',
        'أبداً. يجلس بجانبي دائماً زميلي فريد الذي ولد كفيفاً. يقول فوراً: «سمعت ذلك منذ زمن من الصوت، احذفيه!»',
      ),
      DialogueLine(
        'Moderator',
        'Darf man Gefühle beschreiben?',
        'هل يجوز وصف المشاعر؟',
      ),
      DialogueLine(
        'Frau Lorenz',
        'Darüber streiten wir gern. Ich sage nicht „Sie ist traurig“, sondern „Ihr Kinn zittert“. Den Schluss soll das Publikum selbst ziehen, so wie alle anderen im Saal auch.',
        'نحبّ أن نتجادل في ذلك. لا أقول «هي حزينة» بل «ذقنها يرتجف». على الجمهور أن يستنتج بنفسه، مثل كل الآخرين في القاعة.',
      ),
      DialogueLine(
        'Moderator',
        'Was war Ihr schönstes Erlebnis?',
        'ما أجمل ما عشته؟',
      ),
      DialogueLine(
        'Frau Lorenz',
        'Eine ältere Dame hat mir geschrieben, sie habe nach zwölf Jahren zum ersten Mal wieder gleichzeitig mit ihrem Mann gelacht. Vorher musste er ihr immer alles zuflüstern, und da war der Witz schon vorbei.',
        'كتبت لي سيدة مسنّة أنها ضحكت لأول مرّة منذ اثنتي عشرة سنة مع زوجها في اللحظة نفسها. كان عليه قبلها أن يهمس لها بكل شيء، وعندها تكون النكتة قد فاتت.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist das Schwierigste an ihrer Arbeit?',
        options: [
          'Deutlich zu sprechen.',
          'Das Wichtige auszuwählen.',
          'Pünktlich fertig zu werden.',
        ],
        answer: 1,
        explanation: '[[Man muss auswählen, und das ist die eigentliche Arbeit]]: الوقت لا يكفي لوصف كل شيء.',
      ),
      ListeningQuestion(
        'Welche Rolle hat Farid?',
        options: [
          'Er erkennt, was überflüssig ist.',
          'Er liest die Texte vor.',
          'Er repariert die Technik.',
        ],
        answer: 0,
        explanation: '[[Das habe ich längst am Geräusch gehört, streich das]]: هو كفيف ويعرف ما يحتاج إليه المستمع.',
      ),
      ListeningQuestion(
        'Wie geht sie mit Gefühlen um?',
        options: [
          'Sie nennt sie immer.',
          'Sie lässt sie ganz weg.',
          'Sie beschreibt nur, was man sieht.',
        ],
        answer: 2,
        explanation: '[[Ihr Kinn zittert]]: والجمهور يستنتج الشعور بنفسه.',
      ),
      ListeningQuestion(
        'Worüber freute sich die ältere Dame?',
        options: [
          'Über einen neuen Film.',
          'Darüber, gemeinsam mit ihrem Mann zu lachen.',
          'Darüber, wieder sehen zu können.',
        ],
        answer: 1,
        explanation: '[[gleichzeitig mit ihrem Mann gelacht]]: لأول مرّة منذ اثنتي عشرة سنة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-72',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Trinkgeld',
    title: 'نقاش: البقشيش',
    lines: [
      DialogueLine(
        'Frau Novak',
        'Hana Novak, ich kellnere seit neun Jahren. Ohne Trinkgeld könnte ich meine Miete nicht bezahlen. An manchen Abenden ist es mehr als mein Lohn.',
        'هانا نوفاك، أعمل نادلة منذ تسع سنوات. بلا بقشيش لا أستطيع دفع إيجاري. في بعض الأمسيات يكون أكثر من أجري.',
      ),
      DialogueLine(
        'Herr Engelke',
        'Mein Name ist Bernd Engelke, mir gehören zwei Restaurants. Ich habe das Trinkgeld abgeschafft, zahle dafür vier Euro mehr pro Stunde und habe die Preise leicht erhöht.',
        'اسمي بيرند إنغلكه وأملك مطعمين. ألغيت البقشيش، وأدفع مقابله أربعة يورو أكثر في الساعة، ورفعت الأسعار قليلاً.',
      ),
      DialogueLine(
        'Frau Novak',
        'Für ruhige Tage klingt das gut. Aber an einem vollen Samstag würde ich dabei verlieren. Außerdem ist ein großzügiger Gast auch ein Lob.',
        'في الأيام الهادئة يبدو ذلك جيداً. لكني سأخسر في سبت مزدحم. ثم إن الزبون الكريم نوع من المديح أيضاً.',
      ),
      DialogueLine(
        'Herr Engelke',
        'Und wer lobt den Mann, der die Töpfe spült? Den sieht niemand, also bekommt er nichts. Bei mir verdienen Küche und Service jetzt gleich.',
        'ومن يمدح الرجل الذي يغسل القدور؟ لا يراه أحد فلا يحصل على شيء. عندي يكسب المطبخ والخدمة الآن بالتساوي.',
      ),
      DialogueLine(
        'Frau Novak',
        'Dass die Küche leer ausgeht, finde ich auch ungerecht. Wir werfen deshalb alles in eine Kasse und teilen am Ende des Abends.',
        'أن يخرج المطبخ بلا شيء ظلم في رأيي أيضاً. لذلك نضع كل شيء في صندوق واحد ونقتسمه في آخر المساء.',
      ),
      DialogueLine(
        'Herr Engelke',
        'Das ist anständig von Ihnen. Mich hat am meisten gestört, dass Kellnerinnen sich blöde Sprüche gefallen lassen, nur um die Münzen nicht zu verlieren. Das gibt es bei uns nicht mehr.',
        'هذا تصرّف نبيل منكم. أكثر ما أزعجني أن النادلات يتحمّلن التعليقات السخيفة فقط حتى لا يفقدن القطع النقدية. لم يعد هذا موجوداً عندنا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Trinkgeld ist ein wichtiger Teil des Einkommens.“',
        options: ['Frau Novak', 'Herr Engelke', 'Beide'],
        answer: 0,
        explanation: '[[Ohne Trinkgeld könnte ich meine Miete nicht bezahlen]]: تتحدّث عن حالتها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Höhere Löhne sind besser als Trinkgeld.“',
        options: ['Frau Novak', 'Herr Engelke', 'Beide'],
        answer: 1,
        explanation:
            '[[zahle dafür vier Euro mehr pro Stunde]]: لذلك ألغى البقشيش.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Auch das Küchenpersonal verdient Anerkennung.“',
        options: ['Frau Novak', 'Herr Engelke', 'Beide'],
        answer: 2,
        explanation: '[[wer lobt den Mann, der die Töpfe spült … Dass die Küche leer ausgeht, finde ich auch ungerecht]]: كلمة [[auch]] تدلّ على الاتفاق.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Durch Trinkgeld zeigen Gäste ihre Zufriedenheit.“',
        options: ['Frau Novak', 'Herr Engelke', 'Beide'],
        answer: 0,
        explanation:
            '[[ist ein großzügiger Gast auch ein Lob]]: [[Lob]] يعني مديح.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Trinkgeld macht Bedienungen abhängig.“',
        options: ['Frau Novak', 'Herr Engelke', 'Beide'],
        answer: 1,
        explanation:
            '[[nur um die Münzen nicht zu verlieren]]: لذلك يتحمّلن التعليقات.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-73',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Was im Kühlschrank passiert',
    title: 'محاضرة: اختراع الثلّاجة وأثرها',
    lines: [
      DialogueLine(
        'Technikhistorikerin',
        'Meine Damen und Herren, welches Gerät hat unser Leben stärker verändert, das Smartphone oder der Kühlschrank? Ich stimme eindeutig für den, der brummt.',
        'سيداتي سادتي، أيّ جهاز غيّر حياتنا أكثر، الهاتف الذكي أم الثلّاجة؟ أصوّت بوضوح للذي يطنّ.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Vor hundertfünfzig Jahren kam das Eis noch aus zugefrorenen Seen. Männer sägten es im Januar in Blöcke und lagerten es unter Stroh bis in den August. Reich war, wer im Sommer kalte Getränke anbot.',
        'قبل مئة وخمسين سنة كان الثلج يأتي من البحيرات المتجمّدة. كان الرجال ينشرونه في يناير ألواحاً ويخزّنونه تحت القشّ حتى أغسطس. والغنيّ من يقدّم مشروبات باردة في الصيف.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Die ersten elektrischen Geräte waren teurer als ein Auto und nicht ungefährlich, denn sie enthielten giftige Gase. Man stellte sie deshalb gern in den Hof.',
        'كانت الأجهزة الكهربائية الأولى أغلى من سيارة ولم تكن بلا خطر، لأنها تحتوي غازات سامّة. لذلك كانوا يفضّلون وضعها في الفناء.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Als der Kühlschrank in den fünfziger Jahren bezahlbar wurde, änderte sich der Alltag gründlich. Statt täglich ging man einmal in der Woche einkaufen. Viele kleine Läden in den Dörfern überlebten das nicht.',
        'عندما صارت الثلّاجة في متناول الناس في الخمسينيات تغيّرت الحياة اليومية تغيّراً عميقاً. صار الناس يتسوّقون مرّة في الأسبوع بدل كل يوم. ولم تنجُ من ذلك متاجر صغيرة كثيرة في القرى.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Auch unsere Gesundheit profitierte. Früher machte man Fleisch mit viel Salz haltbar. Seit wir kühlen, sind bestimmte Magenkrankheiten deutlich seltener geworden.',
        'واستفادت صحّتنا أيضاً. كان اللحم قديماً يُحفظ بملح كثير. ومنذ أن صرنا نبرّد صارت بعض أمراض المعدة أندر بوضوح.',
      ),
      DialogueLine(
        'Technikhistorikerin',
        'Und noch ein praktischer Rat für heute Abend: Nehmen Sie die Tomaten heraus! Unter zwölf Grad verlieren sie ihr Aroma, und zwar für immer.',
        'ونصيحة عملية لهذا المساء: أخرجوا الطماطم! تحت اثنتي عشرة درجة تفقد نكهتها، وإلى الأبد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Woher kam das Eis früher?',
        options: ['Aus Fabriken.', 'Aus den Bergen.', 'Aus Seen im Winter.'],
        answer: 2,
        explanation: '[[aus zugefrorenen Seen]]: كان يُخزّن تحت القشّ.',
      ),
      ListeningQuestion(
        'Warum standen die ersten Geräte oft draußen?',
        options: [
          'Sie konnten giftig sein.',
          'Sie waren zu laut.',
          'Sie waren zu groß.',
        ],
        answer: 0,
        explanation:
            '[[denn sie enthielten giftige Gase]]: لذلك وُضعت في الفناء.',
      ),
      ListeningQuestion(
        'Welche Folge hatte der Kühlschrank für Dörfer?',
        options: [
          'Mehr Menschen zogen dorthin.',
          'Kleine Geschäfte mussten schließen.',
          'Die Preise stiegen.',
        ],
        answer: 1,
        explanation: '[[Viele kleine Läden in den Dörfern überlebten das nicht]]: لأن الناس صاروا يتسوّقون مرّة في الأسبوع.',
      ),
      ListeningQuestion(
        'Warum werden bestimmte Krankheiten seltener?',
        options: [
          'Man isst weniger stark gesalzenes Fleisch.',
          'Man isst weniger Fleisch.',
          'Man kauft öfter ein.',
        ],
        answer: 0,
        explanation: '[[machte man Fleisch mit viel Salz haltbar]]: [[haltbar machen]] يعني حفظ الطعام.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-74',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Das verlorene Manuskript',
    title: 'المخطوطة الضائعة',
    lines: [
      DialogueLine(
        'Verena',
        'Timo, sag bitte, dass du ein Notizbuch gefunden hast! Rotes Leder, ungefähr so groß wie eine Tafel Schokolade.',
        'تيمو، قل أرجوك إنك وجدت دفتراً! جلد أحمر، بحجم لوح شوكولاتة تقريباً.',
      ),
      DialogueLine(
        'Timo',
        'Leider nein. Gestern Abend hast du noch am Fenstertisch gesessen und geschrieben, daran erinnere ich mich. Was steht denn drin?',
        'للأسف لا. مساء أمس كنت ما زلت جالسة إلى طاولة النافذة تكتبين، أتذكّر ذلك. وماذا فيه؟',
      ),
      DialogueLine(
        'Verena',
        'Die letzten vier Kapitel meines Romans. Mit der Hand geschrieben. Ich habe keine Kopie.',
        'الفصول الأربعة الأخيرة من روايتي. مكتوبة باليد. وليست لديّ نسخة.',
      ),
      DialogueLine(
        'Timo',
        'Oje! Moment, nach dir saß dort ein Paar mit einem kleinen Mädchen. Das Kind hat die ganze Zeit gemalt, und zwar mit deinem Stift, glaube ich.',
        'يا إلهي! لحظة، بعدك جلس هناك زوجان مع طفلة صغيرة. كانت الطفلة ترسم طوال الوقت، وبقلمك على ما أظنّ.',
      ),
      DialogueLine('Verena', 'Kennst du die Leute?', 'هل تعرف هؤلاء الناس؟'),
      DialogueLine(
        'Timo',
        'Den Vater, vom Sehen. Er kommt jeden Freitag und hat mit Karte bezahlt. Den Namen darf ich dir zwar nicht geben, aber ich rufe ihn selbst an.',
        'الأب، أعرفه بالوجه. يأتي كل جمعة ودفع بالبطاقة. لا يجوز لي أن أعطيك الاسم، لكني سأتّصل به بنفسي.',
      ),
      DialogueLine(
        'Verena',
        'Timo, wenn das klappt, bekommst du eine Rolle in Kapitel zwölf. Du überlebst sogar!',
        'تيمو، إذا نجح ذلك فستحصل على دور في الفصل الثاني عشر. بل ستبقى حيّاً!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hat Verena verloren?',
        options: [
          'Ihr Telefon.',
          'Einen Teil ihres Buches.',
          'Eine Tafel Schokolade.',
        ],
        answer: 1,
        explanation: '[[Die letzten vier Kapitel meines Romans]]: مكتوبة باليد وبلا نسخة.',
      ),
      ListeningQuestion(
        'Welche Spur gibt es?',
        options: [
          'Ein Gast hat das Buch abgegeben.',
          'Der Stift lag auf der Straße.',
          'Eine Familie saß später am selben Tisch.',
        ],
        answer: 2,
        explanation: '[[nach dir saß dort ein Paar mit einem kleinen Mädchen]]: والطفلة كانت ترسم.',
      ),
      ListeningQuestion.trueFalse(
        'Timo gibt Verena die Telefonnummer des Mannes.',
        correct: false,
        explanation:
            '[[Den Namen darf ich dir zwar nicht geben]]: سيتّصل هو بنفسه.',
      ),
      ListeningQuestion.trueFalse(
        'Der Mann besucht das Café regelmäßig.',
        correct: true,
        explanation: '[[Er kommt jeden Freitag]]: لذلك يعرفه تيمو بالوجه.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-75',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Ein Bus als Arztpraxis',
    title: 'حافلة هي عيادة',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Doktor Petersen, Ihre Praxis hat vier Räder. An welchem Ort erreichen wir Sie gerade?',
        'دكتور بيترسن، عيادتك لها أربع عجلات. في أيّ مكان نجدك الآن؟',
      ),
      DialogueLine(
        'Dr. Petersen',
        'In einem Dorf mit hundertachtzig Einwohnern, direkt vor dem Feuerwehrhaus. Der letzte Arzt hier ging 2009 in Rente. Seitdem war die nächste Praxis vierzig Kilometer entfernt.',
        'في قرية فيها مئة وثمانون نسمة، أمام بيت الإطفاء مباشرة. آخر طبيب هنا تقاعد سنة 2009. ومنذ ذلك الحين كانت أقرب عيادة على بعد أربعين كيلومتراً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was fehlt den Menschen, die zu Ihnen kommen?',
        'ممّ يعاني من يأتون إليك؟',
      ),
      DialogueLine(
        'Dr. Petersen',
        'Offiziell der Rücken oder der Blutdruck. Oft merke ich nach fünf Minuten, dass jemand seit Tagen mit keinem Menschen gesprochen hat. Dafür habe ich kein Medikament, aber einen zweiten Stuhl.',
        'رسمياً الظهر أو ضغط الدم. وغالباً ألاحظ بعد خمس دقائق أن الشخص لم يتكلّم مع أحد منذ أيام. ليس لديّ دواء لذلك، لكن لديّ كرسي ثانٍ.',
      ),
      DialogueLine(
        'Moderatorin',
        'Lohnt sich das finanziell?',
        'هل يربح هذا مادّياً؟',
      ),
      DialogueLine(
        'Dr. Petersen',
        'Nein, der Landkreis zahlt etwa die Hälfte dazu. Allerdings sind die Einsätze des Rettungswagens um ein Drittel gesunken, und die sind viel teurer. Wer rechnen kann, ist also zufrieden.',
        'لا، تدفع الإدارة المحلّية حوالي النصف. لكن مهمّات سيارة الإسعاف انخفضت بمقدار الثلث، وهي أغلى بكثير. فمن يعرف الحساب راضٍ إذن.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum tun Sie sich das mit neunundsechzig noch an?',
        'لماذا تتحمّل هذا وأنت في التاسعة والستين؟',
      ),
      DialogueLine(
        'Dr. Petersen',
        'Ich hatte es drei Monate mit Golf versucht. Hier bringt man mir Eier und Pflaumenkuchen. Beim Golf hat mir nie jemand Pflaumenkuchen gebracht.',
        'جرّبت الغولف ثلاثة أشهر. هنا يحضر لي الناس البيض وكعكة البرقوق. في الغولف لم يحضر لي أحد يوماً كعكة برقوق.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum gibt es den Bus?',
        options: [
          'Die Straßen sind schlecht.',
          'Es gab in der Gegend keinen Arzt mehr.',
          'Das Krankenhaus wurde geschlossen.',
        ],
        answer: 1,
        explanation: '[[Der letzte Arzt hier ging 2009 in Rente]]: وأقرب عيادة على بعد أربعين كيلومتراً.',
      ),
      ListeningQuestion(
        'Was fehlt vielen Patienten eigentlich?',
        options: ['Jemand zum Reden.', 'Bewegung.', 'Die richtige Ernährung.'],
        answer: 0,
        explanation: '[[seit Tagen mit keinem Menschen gesprochen]]: لذلك لديه كرسي ثانٍ.',
      ),
      ListeningQuestion(
        'Welchen Vorteil hat das Projekt für den Landkreis?',
        options: [
          'Es bringt Gewinn.',
          'Es zieht Touristen an.',
          'Der Rettungswagen fährt seltener.',
        ],
        answer: 2,
        explanation: '[[um ein Drittel gesunken]]: ومهمّات الإسعاف أغلى بكثير.',
      ),
      ListeningQuestion(
        'Was sagt er über den Ruhestand?',
        options: [
          'Er hat ihn genossen.',
          'Er langweilte ihn.',
          'Er freut sich darauf.',
        ],
        answer: 1,
        explanation: '[[Ich hatte es drei Monate mit Golf versucht]]: يفضّل العمل بين الناس.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-76',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Höflichkeit in verschiedenen Ländern',
    title: 'محاضرة: الأدب في بلدان مختلفة',
    lines: [
      DialogueLine(
        'Trainer',
        'Guten Morgen! In meinem ersten Jahr in Japan sagte ein Geschäftspartner zu mir: „Das wird vielleicht ein wenig schwierig.“ Ich habe fröhlich weitergeredet. Gemeint war: auf gar keinen Fall.',
        'صباح الخير! في سنتي الأولى في اليابان قال لي شريك تجاري: «ربما سيكون هذا صعباً بعض الشيء». فواصلت الكلام بمرح. وكان يقصد: مستحيل.',
      ),
      DialogueLine(
        'Trainer',
        'Höflich sein wollen Menschen überall. Nur verstehen sie darunter Gegensätzliches. Für die einen ist es höflich, die Wahrheit zu sagen, für die anderen, sie zu verschweigen.',
        'يريد الناس أن يكونوا مؤدّبين في كل مكان. لكنهم يفهمون من ذلك أشياء متعاكسة. عند بعضهم من الأدب قول الحقيقة، وعند غيرهم السكوت عنها.',
      ),
      DialogueLine(
        'Trainer',
        'Deutsche gelten als direkt. „Dieser Vorschlag funktioniert nicht“ ist hier eine sachliche Bemerkung. In vielen Ländern hört man: „Du taugst nichts.“ Dabei war nur das Papier gemeint, nicht die Person.',
        'يُعرف الألمان بالصراحة. «هذا الاقتراح لا ينجح» ملاحظة موضوعية هنا. وفي بلدان كثيرة يُفهم منها: «أنت لا تنفع». مع أن المقصود الورقة فقط لا الشخص.',
      ),
      DialogueLine(
        'Trainer',
        'Umgekehrt halten Deutsche andere manchmal für unehrlich. Wer in England hört, seine Idee sei „interessant“, sollte sie lieber noch einmal überarbeiten.',
        'وبالعكس يظنّ الألمان أحياناً أن غيرهم غير صادقين. من يسمع في إنجلترا أن فكرته «مثيرة للاهتمام» فالأفضل أن يراجعها مرّة أخرى.',
      ),
      DialogueLine(
        'Trainer',
        'Mein Rat lautet: Achten Sie weniger auf die Worte als auf die Pausen. Wenn nach Ihrem Vorschlag Stille herrscht, dann ist auch das eine Antwort.',
        'نصيحتي: انتبهوا إلى فترات الصمت أكثر من الكلمات. إذا ساد الصمت بعد اقتراحكم فهذا أيضاً جواب.',
      ),
      DialogueLine(
        'Trainer',
        'Und fragen Sie nie: „Haben Sie das verstanden?“ Darauf sagt überall auf der Welt jeder Ja. Fragen Sie besser: „Womit fangen wir morgen an?“',
        'ولا تسألوا أبداً: «هل فهمتم ذلك؟» الجميع في كل العالم يجيب بنعم. اسألوا بدلاً من ذلك: «بماذا نبدأ غداً؟»',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was bedeutete der Satz des japanischen Partners?',
        options: [
          'Er brauchte mehr Zeit.',
          'Er war begeistert.',
          'Er lehnte ab.',
        ],
        answer: 2,
        explanation: '[[auf gar keinen Fall]]: الجملة اللطيفة كانت رفضاً.',
      ),
      ListeningQuestion(
        'Wie verstehen viele die direkte Art der Deutschen?',
        options: ['Als persönlichen Angriff.', 'Als Witz.', 'Als Kompliment.'],
        answer: 0,
        explanation: '[[Dabei war nur das Papier gemeint, nicht die Person]]: يظنّون أنها عنهم هم.',
      ),
      ListeningQuestion(
        'Was heißt „interessant“ in England oft?',
        options: [
          'Die Idee ist sehr gut.',
          'Die Idee überzeugt nicht.',
          'Man möchte mehr wissen.',
        ],
        answer: 1,
        explanation: '[[sollte sie lieber noch einmal überarbeiten]]: أي أن الفكرة لم تعجبهم.',
      ),
      ListeningQuestion(
        'Worauf soll man achten?',
        options: [
          'Auf die Kleidung.',
          'Auf die Lautstärke.',
          'Auf das Schweigen.',
        ],
        answer: 2,
        explanation:
            '[[weniger auf die Worte als auf die Pausen]]: الصمت جواب أيضاً.',
      ),
      ListeningQuestion(
        'Welche Frage ist besonders nützlich?',
        options: [
          'Eine Frage nach dem nächsten Schritt.',
          'Die Frage, ob alles klar ist.',
          'Die Frage nach der Familie.',
        ],
        answer: 0,
        explanation:
            '[[Womit fangen wir morgen an]]: الجواب يكشف هل فُهم الكلام.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-77',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Vier Generationen unter einem Dach',
    title: 'نقاش: السكن مع الوالدين المسنّين',
    lines: [
      DialogueLine(
        'Frau Haas',
        'Guten Abend, Monika Haas. Mein Vater ist sechsundachtzig und lebt in einer eigenen kleinen Wohnung mit Notrufknopf. Er wollte das so, und ich besuche ihn dreimal die Woche.',
        'مساء الخير، مونيكا هاس. أبي في السادسة والثمانين ويعيش في شقّة صغيرة له فيها زرّ طوارئ. هو أراد ذلك، وأزوره ثلاث مرّات في الأسبوع.',
      ),
      DialogueLine(
        'Herr Diallo',
        'Ich heiße Amadou Diallo. Bei uns wohnen meine Mutter, wir und die drei Kinder zusammen. In Guinea wäre alles andere undenkbar, und meine Kinder lernen von ihr mehr als aus jedem Buch.',
        'اسمي أمادو ديالو. تسكن عندنا أمي ونحن والأطفال الثلاثة معاً. في غينيا لا يمكن تصوّر غير ذلك، ويتعلّم أولادي منها أكثر من أيّ كتاب.',
      ),
      DialogueLine(
        'Frau Haas',
        'Das stelle ich mir schön vor. Aber seien wir ehrlich: Meist bleibt die Arbeit an den Frauen hängen. Ich hätte meinen Beruf aufgeben müssen.',
        'أتخيّل أن ذلك جميل. لكن لنكن صريحين: يقع العمل غالباً على النساء. كان عليّ أن أترك مهنتي.',
      ),
      DialogueLine(
        'Herr Diallo',
        'Damit treffen Sie einen wunden Punkt. Bei uns war es am Anfang genauso, bis meine Frau einen Plan an den Kühlschrank gehängt hat. Seitdem koche ich montags und mittwochs.',
        'لمست موضعاً حسّاساً. كان الأمر عندنا كذلك في البداية، إلى أن علّقت زوجتي خطّة على الثلّاجة. ومنذ ذلك الحين أطبخ أيام الاثنين والأربعاء.',
      ),
      DialogueLine(
        'Frau Haas',
        'Respekt! Wichtig ist doch, dass der alte Mensch selbst entscheidet. Mein Vater möchte seine Ruhe haben, Ihre Mutter vielleicht nicht.',
        'كل الاحترام! المهمّ أن يقرّر كبير السنّ بنفسه. أبي يريد الهدوء، وأمّك ربما لا.',
      ),
      DialogueLine(
        'Herr Diallo',
        'Meine Mutter würde lachen, aber Sie haben recht. Neulich hat sie verlangt, dass wir an ihre Tür klopfen. Ein bisschen eigene Wohnung braucht jeder.',
        'أمي كانت ستضحك، لكنك محقّة. طلبت مؤخّراً أن نقرع بابها. كل إنسان يحتاج إلى قليل من البيت الخاصّ به.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Kinder profitieren von der Großmutter im Haus.“',
        options: ['Frau Haas', 'Herr Diallo', 'Beide'],
        answer: 1,
        explanation: '[[meine Kinder lernen von ihr mehr als aus jedem Buch]]: يتحدّث عن أولاده.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Pflege wird oft den Frauen überlassen.“',
        options: ['Frau Haas', 'Herr Diallo', 'Beide'],
        answer: 2,
        explanation: '[[Meist bleibt die Arbeit an den Frauen hängen … Bei uns war es am Anfang genauso]]: يعترف بأن ذلك حدث عنده.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ich konnte dadurch weiter arbeiten.“',
        options: ['Frau Haas', 'Herr Diallo', 'Beide'],
        answer: 0,
        explanation:
            '[[Ich hätte meinen Beruf aufgeben müssen]]: لو سكن أبوها معها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Ältere Menschen sollten selbst bestimmen, wie sie leben.“',
        options: ['Frau Haas', 'Herr Diallo', 'Beide'],
        answer: 2,
        explanation: '[[dass der alte Mensch selbst entscheidet … Sie haben recht]]: يوافقها السيد ديالو.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Eine feste Aufteilung der Arbeit hat geholfen.“',
        options: ['Frau Haas', 'Herr Diallo', 'Beide'],
        answer: 1,
        explanation: '[[einen Plan an den Kühlschrank gehängt]]: صار يطبخ يومين في الأسبوع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-78',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der erste Patient',
    title: 'المريض الأول',
    lines: [
      DialogueLine(
        'Dr. Alaoui',
        'Ines, war das gestern in Zimmer sieben sehr peinlich? Ich habe Herrn Lampe dreimal gefragt, ob er Schmerzen habe, und er hat nur gelacht.',
        'إينيس، هل كان ما حدث أمس في الغرفة سبعة محرجاً جداً؟ سألت السيد لامبه ثلاث مرّات هل يتألّم، ولم يفعل إلا أن ضحك.',
      ),
      DialogueLine(
        'Schwester Ines',
        'Nein, gar nicht! Der hört auf dem linken Ohr nichts und lacht immer, wenn er etwas nicht versteht. Stellen Sie sich beim nächsten Mal einfach rechts neben ihn.',
        'لا، أبداً! هو لا يسمع بأذنه اليسرى ويضحك دائماً عندما لا يفهم شيئاً. قف المرّة القادمة إلى يمينه ببساطة.',
      ),
      DialogueLine(
        'Dr. Alaoui',
        'Und ich dachte, es liegt an meiner Aussprache. In Rabat war ich Oberarzt, hier zittere ich vor jedem Telefonat.',
        'وأنا ظننت أن السبب نطقي. كنت في الرباط طبيباً أول، وهنا أرتجف قبل كل مكالمة.',
      ),
      DialogueLine(
        'Schwester Ines',
        'Das vergeht. Die Patienten mögen Sie, wissen Sie das? Frau Behrens sagt, Sie seien der Einzige, der sich zum Reden hinsetzt.',
        'هذا يزول. المرضى يحبّونك، هل تعلم؟ تقول السيدة بيرنس إنك الوحيد الذي يجلس ليتحدّث.',
      ),
      DialogueLine(
        'Dr. Alaoui',
        'Im Stehen kann man doch keine schlechte Nachricht überbringen. Aber die Arztbriefe machen mich fertig, ich brauche für jeden eine Stunde.',
        'لا يمكن نقل خبر سيّئ ونحن واقفون. لكن التقارير الطبية ترهقني، أحتاج ساعة لكل واحد.',
      ),
      DialogueLine(
        'Schwester Ines',
        'Dafür gibt es Vorlagen auf dem Server, hat Ihnen das niemand gezeigt? Kommen Sie, wir machen den ersten gemeinsam, solange es ruhig ist.',
        'توجد لذلك نماذج على الخادم، ألم يرِك أحد ذلك؟ تعال، ننجز الأول معاً ما دام الوضع هادئاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum hat Herr Lampe gelacht?',
        options: [
          'Er fand den Arzt lustig.',
          'Er hatte die Frage nicht gehört.',
          'Er hatte keine Schmerzen.',
        ],
        answer: 1,
        explanation:
            '[[Der hört auf dem linken Ohr nichts]]: يضحك عندما لا يفهم.',
      ),
      ListeningQuestion.trueFalse(
        'Dr. Alaoui hatte früher eine leitende Stelle.',
        correct: true,
        explanation: '[[In Rabat war ich Oberarzt]]: [[Oberarzt]] طبيب له مسؤولية على آخرين.',
      ),
      ListeningQuestion(
        'Was gefällt Frau Behrens an ihm?',
        options: [
          'Er nimmt sich Zeit für Gespräche.',
          'Er spricht sehr laut.',
          'Er kommt immer pünktlich.',
        ],
        answer: 0,
        explanation: '[[der Einzige, der sich zum Reden hinsetzt]]: يجلس مع المريض ليتحدّث.',
      ),
      ListeningQuestion.trueFalse(
        'Die Schwester schreibt ab jetzt alle Briefe für ihn.',
        correct: false,
        explanation: '[[wir machen den ersten gemeinsam]]: تساعده في الأول فقط وتريه النماذج.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-79',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Der Architekt der Spielplätze',
    title: 'مهندس ساحات اللعب',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Nyberg, Sie bauen Spielplätze, auf denen Kinder absichtlich herunterfallen können. Wie erklären Sie das den Eltern?',
        'سيد نيبرغ، تبني ساحات لعب يمكن للأطفال أن يسقطوا فيها عن قصد. كيف تشرح ذلك للأهل؟',
      ),
      DialogueLine(
        'Herr Nyberg',
        'Mit einem Pflaster! Ein aufgeschürftes Knie ist eine Lektion, ein gebrochener Schädel eine Katastrophe. Meine Aufgabe ist es, das Zweite zu verhindern und das Erste zu erlauben.',
        'بلاصق جروح! الركبة المخدوشة درس، والجمجمة المكسورة كارثة. مهمّتي أن أمنع الثاني وأسمح بالأول.',
      ),
      DialogueLine(
        'Moderatorin',
        'Warum sind so viele Plätze langweilig?',
        'لماذا كثير من الساحات مملّة؟',
      ),
      DialogueLine(
        'Herr Nyberg',
        'Weil sie von Versicherungen geplant werden. Eine Rutsche, eine Schaukel, Gummiboden. Nach zehn Minuten klettern die Kinder außen auf das Gerüst, und dann wird es wirklich gefährlich.',
        'لأن شركات التأمين هي من تخطّط لها. زحليقة وأرجوحة وأرضية مطّاطية. بعد عشر دقائق يتسلّق الأطفال الهيكل من الخارج، وعندها يصير الأمر خطيراً فعلاً.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie finden Sie heraus, was Kinder wollen?',
        'كيف تعرف ماذا يريد الأطفال؟',
      ),
      DialogueLine(
        'Herr Nyberg',
        'Fragen hilft wenig, dann wünschen sie sich alle einen Vulkan. Ich lege stattdessen Bretter, Seile und Erde hin und schaue zwei Tage lang zu. Fast immer bauen sie zuerst ein Versteck.',
        'السؤال لا يفيد كثيراً، فكلّهم يتمنّون عندها بركاناً. بدلاً من ذلك أضع ألواحاً وحبالاً وتراباً وأراقب يومين. ودائماً تقريباً يبنون أولاً مخبأ.',
      ),
      DialogueLine('Moderatorin', 'Und die Erwachsenen?', 'والكبار؟'),
      DialogueLine(
        'Herr Nyberg',
        'Die bekommen eine Bank, aber weit weg, und zwar mit dem Rücken zur Sonne. Dann bleiben sie sitzen und rufen nicht alle zwei Minuten „Vorsicht!“.',
        'يحصلون على مقعد، لكن بعيداً، وظهرهم إلى الشمس. فيبقون جالسين ولا ينادون كل دقيقتين «انتبه!».',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist sein Ziel?',
        options: [
          'Alle Verletzungen zu vermeiden.',
          'Möglichst billig zu bauen.',
          'Kleine Unfälle zuzulassen, schwere nicht.',
        ],
        answer: 2,
        explanation: '[[das Zweite zu verhindern und das Erste zu erlauben]]: أي الخدوش مقبولة لا الكوارث.',
      ),
      ListeningQuestion(
        'Was passiert auf langweiligen Spielplätzen?',
        options: [
          'Die Kinder gehen nach Hause.',
          'Die Kinder suchen sich gefährliche Stellen.',
          'Die Kinder streiten.',
        ],
        answer: 1,
        explanation: '[[klettern die Kinder außen auf das Gerüst]]: لأن اللعب العادي لا يكفيهم.',
      ),
      ListeningQuestion(
        'Wie plant er einen neuen Platz?',
        options: [
          'Er beobachtet Kinder beim Bauen.',
          'Er macht eine Umfrage.',
          'Er fragt die Eltern.',
        ],
        answer: 0,
        explanation: '[[schaue zwei Tage lang zu]]: السؤال لا يفيد كثيراً.',
      ),
      ListeningQuestion(
        'Warum steht die Bank weit weg?',
        options: [
          'Dort ist mehr Schatten.',
          'Damit sich Erwachsene weniger einmischen.',
          'Damit Kinder sie nicht beschädigen.',
        ],
        answer: 1,
        explanation: '[[rufen nicht alle zwei Minuten „Vorsicht!“]]: هكذا يلعب الأطفال بحرّية.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-80',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Warum Vögel ziehen',
    title: 'محاضرة: لماذا تهاجر الطيور',
    lines: [
      DialogueLine(
        'Vogelkundler',
        'Liebe Naturfreunde, ein Gartenrotschwanz wiegt so viel wie drei Zuckerstücke. Trotzdem fliegt er im Herbst allein und nachts fünftausend Kilometer nach Afrika. Ohne Karte, ohne Eltern, ohne Übung.',
        'أصدقاء الطبيعة الأعزّاء، يزن طائر الحُميراء قدر ثلاث قطع سكّر. ومع ذلك يطير في الخريف وحده وليلاً خمسة آلاف كيلومتر إلى أفريقيا. بلا خريطة ولا والدين ولا تدريب.',
      ),
      DialogueLine(
        'Vogelkundler',
        'Viele denken, die Vögel flüchten vor der Kälte. Federn sind aber ein ausgezeichneter Mantel. Was im Winter fehlt, sind die Insekten. Der Vogel folgt also seinem Magen.',
        'يظنّ كثيرون أن الطيور تهرب من البرد. لكن الريش معطف ممتاز. ما ينقص في الشتاء هو الحشرات. فالطائر يتبع معدته إذن.',
      ),
      DialogueLine(
        'Vogelkundler',
        'Wie er den Weg findet, haben Forscher erst teilweise verstanden. Er nutzt die Sterne, den Stand der Sonne und vermutlich sogar das Magnetfeld der Erde, das er mit den Augen wahrnimmt.',
        'أما كيف يجد الطريق فلم يفهمه الباحثون إلا جزئياً. يستعمل النجوم وموقع الشمس، وربما حتى المجال المغناطيسي للأرض الذي يدركه بعينيه.',
      ),
      DialogueLine(
        'Vogelkundler',
        'In den letzten Jahrzehnten hat sich etwas verändert. Manche Arten kehren zwei Wochen früher zurück, andere bleiben gleich ganz hier. Das klingt bequem, hat aber einen Haken.',
        'تغيّر شيء في العقود الأخيرة. بعض الأنواع يعود أبكر بأسبوعين، وأنواع أخرى تبقى هنا كلّياً. يبدو هذا مريحاً، لكن فيه مشكلة.',
      ),
      DialogueLine(
        'Vogelkundler',
        'Wer spät aus Afrika kommt, findet die besten Nester besetzt und die Raupen schon verschwunden. Gerade die Langstreckenflieger werden deshalb immer seltener.',
        'من يصل متأخّراً من أفريقيا يجد أفضل الأعشاش مشغولة واليرقات قد اختفت. لذلك تصير طيور المسافات الطويلة بالذات أندر فأندر.',
      ),
      DialogueLine(
        'Vogelkundler',
        'Was Sie tun können? Lassen Sie eine Ecke Ihres Gartens unordentlich. Ein Haufen alter Äste bringt mehr als jedes gekaufte Vogelhaus.',
        'ماذا يمكنكم أن تفعلوا؟ اتركوا زاوية من حديقتكم غير مرتّبة. كومة أغصان قديمة تفيد أكثر من أيّ بيت طيور يُشترى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum verlassen Vögel im Herbst das Land?',
        options: [
          'Es ist ihnen zu kalt.',
          'Es gibt zu wenig Nahrung.',
          'Die Tage werden zu kurz.',
        ],
        answer: 1,
        explanation: '[[Was im Winter fehlt, sind die Insekten]]: الريش يحميها من البرد.',
      ),
      ListeningQuestion(
        'Was weiß man über die Orientierung?',
        options: [
          'Man kennt sie nur zum Teil.',
          'Junge Vögel lernen sie von den Eltern.',
          'Sie funktioniert nur am Tag.',
        ],
        answer: 0,
        explanation: '[[haben Forscher erst teilweise verstanden]]: النجوم والشمس والمجال المغناطيسي.',
      ),
      ListeningQuestion(
        'Welches Problem haben Vögel, die spät zurückkehren?',
        options: [
          'Sie finden den Weg nicht mehr.',
          'Das Wetter ist zu heiß.',
          'Plätze und Futter sind schon weg.',
        ],
        answer: 2,
        explanation: '[[die besten Nester besetzt und die Raupen schon verschwunden]]: لذلك يقلّ عددها.',
      ),
      ListeningQuestion(
        'Was hilft den Vögeln im Garten?',
        options: [
          'Ein neues Vogelhaus.',
          'Ein wilder, unaufgeräumter Bereich.',
          'Regelmäßiges Füttern.',
        ],
        answer: 1,
        explanation: '[[Lassen Sie eine Ecke Ihres Gartens unordentlich]]: كومة أغصان قديمة مثلاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-81',
    levelCode: 'B2',
    kind: ListeningKind.announcement,
    plays: 1,
    titleGerman: 'Rundgang im Technikmuseum',
    title: 'دليل صوتي في متحف التقنية',
    lines: [
      DialogueLine(
        'Audioguide',
        'Willkommen an Station neun. Vor Ihnen steht die Druckmaschine, auf der von 1912 bis 1967 die Zeitung unserer Stadt entstand. Bitte bleiben Sie hinter der gelben Linie, sie wird gleich in Bewegung gesetzt.',
        'أهلاً بكم في المحطّة التاسعة. أمامكم آلة الطباعة التي صدرت عليها جريدة مدينتنا من 1912 إلى 1967. ابقوا من فضلكم خلف الخطّ الأصفر، فستُشغَّل بعد لحظات.',
      ),
      DialogueLine(
        'Audioguide',
        'Zwölf Männer waren nötig, um sie zu bedienen. Der Lärm war so stark, dass sie sich mit Handzeichen verständigten. Einige dieser Zeichen benutzen ihre Enkel noch heute am Esstisch.',
        'كان يلزم اثنا عشر رجلاً لتشغيلها. كان الضجيج شديداً إلى حدّ أنهم كانوا يتفاهمون بإشارات اليد. وما زال أحفادهم يستعملون بعض هذه الإشارات اليوم على مائدة الطعام.',
      ),
      DialogueLine(
        'Audioguide',
        'Beachten Sie die Delle an der linken Seite. In der Nacht des Hochwassers von 1954 drang Wasser in die Halle ein. Die Drucker stützten die Maschine mit einem Balken und brachten die Ausgabe trotzdem heraus, mit vier Seiten statt zwölf.',
        'لاحظوا الانبعاج في الجهة اليسرى. في ليلة فيضان 1954 دخل الماء إلى القاعة. دعم الطبّاعون الآلة بعارضة وأصدروا العدد مع ذلك، بأربع صفحات بدل اثنتي عشرة.',
      ),
      DialogueLine(
        'Audioguide',
        'Im Schaukasten rechts sehen Sie genau diese Zeitung. Suchen Sie einmal den Druckfehler in der Überschrift! Die Lösung finden Sie an Station zehn.',
        'في الخزانة الزجاجية على اليمين ترون هذه الجريدة بالذات. ابحثوا عن الخطأ المطبعي في العنوان! الجواب في المحطّة العاشرة.',
      ),
      DialogueLine(
        'Audioguide',
        'Wenn Sie selbst drucken möchten, können Sie das samstags in unserer Werkstatt im Untergeschoss tun. Kinder brauchen dafür eine erwachsene Begleitung, und eine Schürze bekommen Sie von uns.',
        'إذا أردتم أن تطبعوا بأنفسكم فيمكنكم ذلك أيام السبت في ورشتنا في الطابق السفلي. يحتاج الأطفال إلى مرافق بالغ، والمئزر تحصلون عليه منّا.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie sprachen die Arbeiter miteinander?',
        options: [
          'Sie schrien sehr laut.',
          'Sie schrieben Zettel.',
          'Mit den Händen.',
        ],
        answer: 2,
        explanation: '[[dass sie sich mit Handzeichen verständigten]]: بسبب الضجيج الشديد.',
      ),
      ListeningQuestion(
        'Was geschah beim Hochwasser 1954?',
        options: [
          'Die Maschine wurde ersetzt.',
          'Die Zeitung erschien, aber kürzer.',
          'Die Zeitung fiel aus.',
        ],
        answer: 1,
        explanation: '[[mit vier Seiten statt zwölf]]: لم يتوقّف الصدور.',
      ),
      ListeningQuestion.trueFalse(
        'Den Fehler in der Überschrift erklärt der Text an dieser Station.',
        correct: false,
        explanation: '[[Die Lösung finden Sie an Station zehn]]: هذه هي المحطّة التاسعة.',
      ),
      ListeningQuestion.trueFalse(
        'Kinder dürfen in der Werkstatt nur mit Erwachsenen drucken.',
        correct: true,
        explanation: '[[Kinder brauchen dafür eine erwachsene Begleitung]]: الورشة مفتوحة أيام السبت.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-82',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Forscherin und die Langeweile',
    title: 'الباحثة والملل',
    lines: [
      DialogueLine(
        'Moderator',
        'Doktor Falke, Sie erforschen die Langeweile. Bitte sagen Sie uns, dass es in Ihrem Labor nicht langweilig ist!',
        'دكتورة فالكه، تدرسين الملل. قولي لنا من فضلك إن مختبرك ليس مملّاً!',
      ),
      DialogueLine(
        'Dr. Falke',
        'Für mich nicht, für die Versuchspersonen hoffentlich schon! Sie sortieren zwanzig Minuten lang Bohnen nach der Größe. Danach messen wir, wie viele Ideen sie zu einer Aufgabe haben.',
        'ليس بالنسبة إليّ، وأرجو أنه كذلك للمشاركين! يفرزون عشرين دقيقة حبوب الفاصولياء حسب الحجم. ثم نقيس كم فكرة لديهم لحلّ مهمّة.',
      ),
      DialogueLine('Moderator', 'Und?', 'والنتيجة؟'),
      DialogueLine(
        'Dr. Falke',
        'Die Bohnengruppe hat im Durchschnitt deutlich mehr Einfälle als die Gruppe, die Videos schaut. Ein Gehirn ohne Beschäftigung beginnt offenbar, sich selbst zu unterhalten.',
        'لدى مجموعة الفاصولياء في المتوسّط أفكار أكثر بوضوح من المجموعة التي تشاهد مقاطع الفيديو. يبدو أن الدماغ بلا شغل يبدأ بتسلية نفسه.',
      ),
      DialogueLine(
        'Moderator',
        'Dann ist Langeweile also immer gut?',
        'إذن الملل جيد دائماً؟',
      ),
      DialogueLine(
        'Dr. Falke',
        'Leider nein. Wer sich dauerhaft langweilt, etwa bei einer sinnlosen Arbeit, wird davon krank. Es kommt darauf an, ob man den Zustand selbst beenden kann.',
        'للأسف لا. من يملّ باستمرار، مثلاً في عمل بلا معنى، يمرض من ذلك. المهمّ هو هل يستطيع أن ينهي هذه الحالة بنفسه.',
      ),
      DialogueLine(
        'Moderator',
        'Was machen Sie selbst an der Supermarktkasse?',
        'ماذا تفعلين أنت عند صندوق السوبرماركت؟',
      ),
      DialogueLine(
        'Dr. Falke',
        'Ich lasse das Telefon in der Tasche und überlege, was der Mensch vor mir heute Abend kochen wird. Zweimal habe ich nachgefragt. Einmal wurde ich eingeladen.',
        'أترك الهاتف في الحقيبة وأفكّر ماذا سيطبخ الشخص الذي أمامي هذا المساء. سألت مرّتين. ودُعيت مرّة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was machen die Versuchspersonen zuerst?',
        options: [
          'Sie schauen Videos und schreiben.',
          'Sie kochen Bohnen.',
          'Sie erledigen eine eintönige Aufgabe.',
        ],
        answer: 2,
        explanation:
            '[[sortieren zwanzig Minuten lang Bohnen]]: مهمّة مملّة عن قصد.',
      ),
      ListeningQuestion(
        'Welches Ergebnis brachte der Versuch?',
        options: [
          'Gelangweilte haben mehr Ideen.',
          'Videos fördern die Fantasie.',
          'Es gab keinen Unterschied.',
        ],
        answer: 0,
        explanation: '[[im Durchschnitt deutlich mehr Einfälle]]: [[Einfall]] يعني فكرة تخطر على البال.',
      ),
      ListeningQuestion(
        'Wann ist Langeweile schädlich?',
        options: [
          'Bei Kindern.',
          'Vor dem Schlafen.',
          'Wenn man ihr nicht entkommen kann.',
        ],
        answer: 2,
        explanation: '[[ob man den Zustand selbst beenden kann]]: مثل عمل بلا معنى كل يوم.',
      ),
      ListeningQuestion(
        'Was tut Doktor Falke beim Warten?',
        options: [
          'Sie liest Nachrichten.',
          'Sie stellt sich etwas über andere vor.',
          'Sie telefoniert.',
        ],
        answer: 1,
        explanation: '[[was der Mensch vor mir heute Abend kochen wird]]: تترك هاتفها في الحقيبة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-83',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Der Streit um die Hecke',
    title: 'الخلاف على السياج',
    lines: [
      DialogueLine(
        'Frau Pfeiffer',
        'Herr Osman, so geht das nicht weiter! Ihre Hecke ist inzwischen drei Meter hoch. In meinem Gemüsebeet scheint seit Juni keine Sonne mehr.',
        'سيد عثمان، لا يمكن أن يستمرّ هذا! صار ارتفاع سياجك النباتي ثلاثة أمتار. لم تعد الشمس تصل إلى حوض خضاري منذ يونيو.',
      ),
      DialogueLine(
        'Herr Osman',
        'Guten Tag erst einmal, Frau Pfeiffer. Ich würde sie ja gern schneiden, aber von März bis September ist das verboten, wegen der brütenden Vögel.',
        'طاب يومك أولاً، سيدة بفايفر. أودّ أن أقصّه، لكن ذلك ممنوع من مارس إلى سبتمبر بسبب الطيور التي تحضن بيضها.',
      ),
      DialogueLine(
        'Frau Pfeiffer',
        'Ach. Das wusste ich nicht. Mein Mann hat unsere jedes Jahr im Juli geschnitten.',
        'آه. لم أكن أعرف. كان زوجي يقصّ سياجنا كل سنة في يوليو.',
      ),
      DialogueLine(
        'Herr Osman',
        'Kleine Korrekturen sind erlaubt, nur kein starker Rückschnitt. Kommen Sie mal mit, ich zeige Ihnen etwas. Sehen Sie dort oben? Das sind Amseln.',
        'التعديلات الصغيرة مسموحة، لكن ليس القصّ الشديد. تعالي معي، أريك شيئاً. هل ترين هناك في الأعلى؟ هذه شحارير.',
      ),
      DialogueLine(
        'Frau Pfeiffer',
        'Nein, wie süß, vier Stück! Und ich habe mich gewundert, wer meine Schnecken frisst.',
        'يا لها من صغار لطيفة، أربعة! وأنا كنت أتساءل من يأكل حلزونات حديقتي.',
      ),
      DialogueLine(
        'Herr Osman',
        'Im Oktober kürze ich die Hecke auf einen Meter achtzig, das verspreche ich Ihnen. Und bis dahin dürfen Sie gern bei uns in der Sonne ein Beet benutzen.',
        'في أكتوبر أقصّر السياج إلى متر وثمانين، أعدك بذلك. وحتى ذلك الحين يمكنك أن تستعملي عندنا حوضاً في الشمس.',
      ),
      DialogueLine(
        'Frau Pfeiffer',
        'Das ist wirklich nett. Mögen Sie Zucchini? Ich habe nämlich, trotz allem, viel zu viele.',
        'هذا لطف حقيقي. هل تحبّ الكوسا؟ فلديّ مع كل شيء كوسا أكثر من اللازم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worüber beschwert sich Frau Pfeiffer?',
        options: [
          'Über laute Vögel.',
          'Über zu wenig Licht im Garten.',
          'Über Schnecken.',
        ],
        answer: 1,
        explanation:
            '[[scheint seit Juni keine Sonne mehr]]: السياج مرتفع ثلاثة أمتار.',
      ),
      ListeningQuestion(
        'Warum schneidet Herr Osman die Hecke nicht sofort?',
        options: [
          'Er hat keine Zeit.',
          'Er mag hohe Hecken.',
          'Das Gesetz schützt im Sommer die Vögel.',
        ],
        answer: 2,
        explanation: '[[von März bis September ist das verboten]]: بسبب الطيور وأعشاشها.',
      ),
      ListeningQuestion.trueFalse(
        'Frau Pfeiffer ärgert sich am Ende noch immer.',
        correct: false,
        explanation: '[[Das ist wirklich nett]]: تعرض عليه الكوسا أيضاً.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Osman bietet ihr einen Platz in seinem Garten an.',
        correct: true,
        explanation: '[[bei uns in der Sonne ein Beet benutzen]]: حتى يقصّ السياج في أكتوبر.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-84',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Eine kurze Geschichte des Geldes',
    title: 'محاضرة: تاريخ قصير للنقود',
    lines: [
      DialogueLine(
        'Ökonom',
        'Guten Abend! In meiner Hand halte ich einen Zwanzigeuroschein. Seine Herstellung kostet etwa acht Cent. Warum geben Sie mir dafür trotzdem ein Abendessen?',
        'مساء الخير! أمسك في يدي ورقة من فئة عشرين يورو. تكلفة صنعها حوالي ثمانية سنتات. لماذا تعطونني مقابلها عشاءً مع ذلك؟',
      ),
      DialogueLine(
        'Ökonom',
        'Die Antwort lautet: weil Sie glauben, dass der Nächste ihn auch annimmt. Geld ist im Grunde ein gemeinsames Versprechen. Bricht das Vertrauen, bleibt nur buntes Papier.',
        'الجواب: لأنكم تؤمنون بأن الذي بعدكم سيقبلها أيضاً. النقود في الأساس وعد مشترك. وإذا انكسرت الثقة لم يبقَ إلا ورق ملوّن.',
      ),
      DialogueLine(
        'Ökonom',
        'Früher suchte man Dinge, die selten waren. Muscheln, Salz, auf einer Insel im Pazifik sogar tonnenschwere Steine. Die wurden beim Bezahlen nicht einmal bewegt, es wusste einfach jeder, wem sie jetzt gehörten.',
        'كان الناس قديماً يبحثون عن أشياء نادرة. أصداف وملح، وفي جزيرة في المحيط الهادئ حتى حجارة تزن أطناناً. لم تكن تُحرَّك عند الدفع أصلاً، بل كان الجميع يعرف ببساطة لمن صارت.',
      ),
      DialogueLine(
        'Ökonom',
        'Das kommt Ihnen seltsam vor? Bei einer Überweisung geschieht genau dasselbe. Nichts bewegt sich, nur eine Liste wird geändert.',
        'يبدو لكم ذلك غريباً؟ في التحويل البنكي يحدث الشيء نفسه بالضبط. لا شيء يتحرّك، بل تُغيَّر قائمة فقط.',
      ),
      DialogueLine(
        'Ökonom',
        'Verschwindet das Bargeld bald ganz? In Schweden sieht es fast so aus. Die Regierung bittet die Bürger dort allerdings inzwischen, wieder ein paar Scheine zu Hause zu haben, falls der Strom ausfällt.',
        'هل ستختفي النقود الورقية قريباً كلّها؟ يبدو الأمر كذلك تقريباً في السويد. لكن الحكومة هناك تطلب الآن من المواطنين أن يحتفظوا ببعض الأوراق في البيت تحسّباً لانقطاع الكهرباء.',
      ),
      DialogueLine(
        'Ökonom',
        'Der Schein in meiner Hand gehört übrigens demjenigen, der mir als Erster sagen kann, welches Bauwerk darauf abgebildet ist. Bitte nicht nachschauen!',
        'الورقة التي في يدي ستكون لمن يقول لي أولاً ما هو البناء المرسوم عليها. لا تنظروا من فضلكم!',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Worauf beruht laut dem Redner der Wert des Geldes?',
        options: [
          'Auf dem Material.',
          'Auf gegenseitigem Vertrauen.',
          'Auf den Kosten der Herstellung.',
        ],
        answer: 1,
        explanation: '[[Geld ist im Grunde ein gemeinsames Versprechen]]: صنع الورقة يكلّف ثمانية سنتات فقط.',
      ),
      ListeningQuestion(
        'Was war an den großen Steinen besonders?',
        options: [
          'Sie blieben beim Bezahlen liegen.',
          'Sie enthielten Gold.',
          'Nur Könige besaßen sie.',
        ],
        answer: 0,
        explanation: '[[Die wurden beim Bezahlen nicht einmal bewegt]]: كان الجميع يعرف صاحبها الجديد.',
      ),
      ListeningQuestion(
        'Womit vergleicht er die Steine?',
        options: [
          'Mit einem Kredit.',
          'Mit Goldmünzen.',
          'Mit einer Banküberweisung.',
        ],
        answer: 2,
        explanation: '[[Bei einer Überweisung geschieht genau dasselbe]]: تتغيّر قائمة فقط.',
      ),
      ListeningQuestion(
        'Was empfiehlt die Regierung in Schweden?',
        options: [
          'Nur noch mit Karte zu zahlen.',
          'Etwas Bargeld aufzubewahren.',
          'Mehr zu sparen.',
        ],
        answer: 1,
        explanation: '[[wieder ein paar Scheine zu Hause zu haben]]: تحسّباً لانقطاع الكهرباء.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-85',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Brauchen wir noch Büchereien?',
    title: 'نقاش: هل ما زلنا نحتاج إلى المكتبات العامة؟',
    lines: [
      DialogueLine(
        'Frau Kirsch',
        'Renate Kirsch, ich leite die Stadtbücherei. Zu uns kommen täglich sechshundert Menschen, und nur jeder dritte leiht ein Buch aus. Die anderen lernen, wärmen sich auf oder suchen Gesellschaft.',
        'ريناته كيرش، أدير مكتبة المدينة. يأتي إلينا كل يوم ستّمئة شخص، وثلثهم فقط يستعير كتاباً. الآخرون يدرسون أو يتدفّؤون أو يبحثون عن صحبة.',
      ),
      DialogueLine(
        'Herr Winter',
        'Lars Winter, ich sitze im Finanzausschuss der Stadt. Ich lese gern, aber das Gebäude kostet uns zwei Millionen im Jahr. Für die Hälfte könnten alle Bürger kostenlos elektronische Bücher bekommen.',
        'لارس فينتر، أنا عضو في اللجنة المالية للمدينة. أحبّ القراءة، لكن المبنى يكلّفنا مليونين في السنة. بنصف ذلك يمكن أن يحصل كل المواطنين مجّاناً على كتب إلكترونية.',
      ),
      DialogueLine(
        'Frau Kirsch',
        'Und wo soll dann das Mädchen lernen, das zu Hause keinen eigenen Tisch hat? Eine Datei ist kein Ort.',
        'وأين تدرس إذن الفتاة التي ليست لها طاولة خاصّة في البيت؟ الملفّ ليس مكاناً.',
      ),
      DialogueLine(
        'Herr Winter',
        'Das ist ein starkes Argument, das gebe ich zu. Menschen brauchen Räume, in denen sie nichts kaufen müssen. Davon gibt es in unserer Stadt viel zu wenige.',
        'هذه حجّة قوية، أعترف بذلك. يحتاج الناس إلى أماكن لا يجب أن يشتروا فيها شيئاً. ومنها في مدينتنا قليل جداً.',
      ),
      DialogueLine(
        'Frau Kirsch',
        'Es freut mich, dass Sie das so sehen. Schicken Sie Ihre Kollegen einmal an einem Regentag vorbei!',
        'يسعدني أنك ترى ذلك هكذا. أرسل زملاءك إلينا مرّة في يوم ممطر!',
      ),
      DialogueLine(
        'Herr Winter',
        'Vielleicht müsste das Haus dann aber mehr bieten: Beratung, Werkstatt, abends offen. Mit den heutigen Öffnungszeiten stehen Berufstätige vor verschlossener Tür.',
        'لكن ربما على المبنى عندها أن يقدّم أكثر: استشارة وورشة وفتح في المساء. بأوقات الفتح الحالية يجد العاملون الباب مغلقاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Die meisten Besucher kommen nicht wegen der Bücher.“',
        options: ['Frau Kirsch', 'Herr Winter', 'Beide'],
        answer: 0,
        explanation: '[[nur jeder dritte leiht ein Buch aus]]: والآخرون يدرسون أو يبحثون عن صحبة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Digitale Angebote wären billiger.“',
        options: ['Frau Kirsch', 'Herr Winter', 'Beide'],
        answer: 1,
        explanation: '[[Für die Hälfte könnten alle Bürger kostenlos elektronische Bücher bekommen]]: يتحدّث عن الميزانية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Nicht jeder hat zu Hause Platz zum Lernen.“',
        options: ['Frau Kirsch', 'Herr Winter', 'Beide'],
        answer: 0,
        explanation: '[[das zu Hause keinen eigenen Tisch hat]]: مثال الفتاة.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Man braucht Orte, an denen man willkommen ist, ohne zu zahlen.“',
        options: ['Frau Kirsch', 'Herr Winter', 'Beide'],
        answer: 2,
        explanation: '[[Eine Datei ist kein Ort … in denen sie nichts kaufen müssen]]: يعترف بأن حجّتها قوية.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Das Haus sollte länger geöffnet sein.“',
        options: ['Frau Kirsch', 'Herr Winter', 'Beide'],
        answer: 1,
        explanation: '[[stehen Berufstätige vor verschlossener Tür]]: لذلك يقترح الفتح مساءً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-86',
    levelCode: 'B2',
    kind: ListeningKind.radio,
    plays: 1,
    titleGerman: 'Gesundheitstipp: Rückenschmerzen im Sitzen',
    title: 'نصيحة صحّية: آلام الظهر عند الجلوس',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Und nun zu Ihrer Gesundheit. Acht von zehn Deutschen haben irgendwann Rückenschmerzen. Die gute Nachricht der Orthopäden zuerst: In den meisten Fällen verschwinden sie innerhalb von sechs Wochen von allein.',
        'والآن إلى صحّتكم. ثمانية من كل عشرة ألمان يعانون يوماً ما من آلام الظهر. الخبر الجيد من أطباء العظام أولاً: في أغلب الحالات تزول وحدها خلال ستّة أسابيع.',
      ),
      DialogueLine(
        'Moderatorin',
        'Der größte Fehler ist, sich ins Bett zu legen. Was unsere Großeltern für richtig hielten, gilt inzwischen als schädlich, denn Muskeln, die nicht benutzt werden, bauen sich schon nach drei Tagen ab.',
        'أكبر خطأ هو أن نرقد في السرير. ما كان أجدادنا يعدّونه صحيحاً يُعدّ اليوم ضارّاً، فالعضلات التي لا تُستعمل تضعف بعد ثلاثة أيام فقط.',
      ),
      DialogueLine(
        'Moderatorin',
        'Muss es ein teurer Bürostuhl sein? Nicht unbedingt. Fachleute sagen, die beste Haltung sei immer die nächste. Wechseln Sie also ständig: anlehnen, vorrutschen, aufstehen, telefonieren Sie im Gehen.',
        'هل يجب أن يكون كرسي مكتب غالياً؟ ليس بالضرورة. يقول المختصّون إن أفضل وضعية هي دائماً الوضعية التالية. غيّروا إذن باستمرار: استندوا، تقدّموا، قفوا، وتكلّموا بالهاتف وأنتم تمشون.',
      ),
      DialogueLine(
        'Moderatorin',
        'Es gibt allerdings Warnzeichen. Wenn ein Bein taub wird oder Fieber dazukommt, warten Sie bitte nicht sechs Wochen, sondern gehen Sie noch am selben Tag zum Arzt.',
        'لكن هناك علامات إنذار. إذا صارت ساق بلا إحساس أو جاءت معها حمّى فلا تنتظروا ستّة أسابيع بل اذهبوا إلى الطبيب في اليوم نفسه.',
      ),
      DialogueLine(
        'Moderatorin',
        'Unser Übungsprogramm für die Mittagspause dauert vier Minuten und lässt sich im Anzug machen. Sie finden es auf unserer Seite. Und jetzt alle einmal aufstehen, auch Sie im Auto, natürlich erst beim nächsten Halt.',
        'برنامج التمارين لاستراحة الغداء يستغرق أربع دقائق ويمكن القيام به بالبدلة. تجدونه على موقعنا. والآن قفوا جميعاً، وأنتم في السيارة أيضاً، لكن طبعاً عند التوقّف القادم.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was sollte man bei Rückenschmerzen vermeiden?',
        options: [
          'Spazieren zu gehen.',
          'Lange im Bett zu bleiben.',
          'Im Stehen zu arbeiten.',
        ],
        answer: 1,
        explanation: '[[Der größte Fehler ist, sich ins Bett zu legen]]: العضلات تضعف بسرعة.',
      ),
      ListeningQuestion(
        'Welche Sitzhaltung ist die beste?',
        options: [
          'Eine ganz gerade.',
          'Eine auf einem teuren Stuhl.',
          'Eine, die man oft wechselt.',
        ],
        answer: 2,
        explanation: '[[die beste Haltung sei immer die nächste]]: أي أن تغيير الوضعية هو المهمّ.',
      ),
      ListeningQuestion.trueFalse(
        'Mit einem tauben Bein sollte man sofort zum Arzt.',
        correct: true,
        explanation: '[[noch am selben Tag zum Arzt]]: هذه من علامات الإنذار.',
      ),
      ListeningQuestion.trueFalse(
        'Für die Übungen braucht man Sportkleidung.',
        correct: false,
        explanation: '[[lässt sich im Anzug machen]]: [[Anzug]] هي البدلة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-87',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Die Dolmetscherin im Hintergrund',
    title: 'المترجمة الفورية في الخلفية',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Rahimi, Sie dolmetschen seit fünfzehn Jahren bei politischen Gesprächen. Wie fühlt es sich an, wenn alle Ihre Stimme hören und niemand Ihren Namen kennt?',
        'سيدة رحيمي، تترجمين فورياً في المحادثات السياسية منذ خمس عشرة سنة. ما شعورك عندما يسمع الجميع صوتك ولا يعرف أحد اسمك؟',
      ),
      DialogueLine(
        'Frau Rahimi',
        'Genau richtig. Wenn man mich bemerkt, habe ich einen Fehler gemacht. Mein schönstes Kompliment war, dass sich zwei Minister nach drei Stunden wunderten, dass sie gar nicht dieselbe Sprache sprechen.',
        'الشعور الصحيح تماماً. إذا لاحظني الناس فقد أخطأت. أجمل مديح لي كان أن وزيرين تعجّبا بعد ثلاث ساعات من أنهما لا يتكلّمان اللغة نفسها أصلاً.',
      ),
      DialogueLine(
        'Moderator',
        'Übersetzen Sie auch Beleidigungen?',
        'هل تترجمين الإهانات أيضاً؟',
      ),
      DialogueLine(
        'Frau Rahimi',
        'Selbstverständlich, und zwar im gleichen Ton. Ich bin nicht dafür da, dass man sich mag. Schwieriger sind Witze. Manchmal sage ich leise: „Er hat gerade einen Scherz gemacht, bitte lächeln Sie.“',
        'بالطبع، وبالنبرة نفسها. لست هنا حتى يحبّ الناس بعضهم. الأصعب هو النكت. أحياناً أقول بصوت خافت: «لقد مزح للتوّ، ابتسموا من فضلكم».',
      ),
      DialogueLine(
        'Moderator',
        'Wie lange kann man das am Stück machen?',
        'كم يمكن القيام بذلك بلا توقّف؟',
      ),
      DialogueLine(
        'Frau Rahimi',
        'Zwanzig, höchstens dreißig Minuten, dann übernimmt die Kollegin. Man hört, denkt und spricht gleichzeitig. Danach weiß ich übrigens oft nicht mehr, worum es ging.',
        'عشرين دقيقة، ثلاثين على الأكثر، ثم تتولّى الزميلة. نسمع ونفكّر ونتكلّم في الوقت نفسه. وبعدها لا أعرف غالباً ماذا كان الموضوع.',
      ),
      DialogueLine(
        'Moderator',
        'Werden Computer Sie ersetzen?',
        'هل ستحلّ الحواسيب محلّك؟',
      ),
      DialogueLine(
        'Frau Rahimi',
        'Bei einer Hotelbuchung schon. Aber wenn jemand vor seiner Antwort vier Sekunden schweigt, muss der andere erfahren, was für ein Schweigen das war.',
        'في حجز فندق نعم. لكن إذا صمت أحد أربع ثوانٍ قبل جوابه فيجب أن يعرف الآخر أيّ نوع من الصمت كان ذلك.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wann ist ihre Arbeit gelungen?',
        options: [
          'Wenn sie niemandem auffällt.',
          'Wenn man ihr dankt.',
          'Wenn sie berühmt wird.',
        ],
        answer: 0,
        explanation: '[[Wenn man mich bemerkt, habe ich einen Fehler gemacht]]: تريد أن تبقى غير ملحوظة.',
      ),
      ListeningQuestion(
        'Was tut sie bei Beleidigungen?',
        options: [
          'Sie lässt sie weg.',
          'Sie gibt sie genau wieder.',
          'Sie macht sie freundlicher.',
        ],
        answer: 1,
        explanation: '[[im gleichen Ton]]: ليست مهمّتها أن يحبّ الناس بعضهم.',
      ),
      ListeningQuestion(
        'Warum arbeitet sie nicht länger als dreißig Minuten?',
        options: [
          'Es ist gesetzlich verboten.',
          'Ihre Stimme wird leise.',
          'Es ist sehr anstrengend.',
        ],
        answer: 2,
        explanation: '[[Man hört, denkt und spricht gleichzeitig]]: لذلك تتولّى الزميلة بعدها.',
      ),
      ListeningQuestion(
        'Was können Computer ihrer Meinung nach nicht?',
        options: [
          'Die Bedeutung einer Pause vermitteln.',
          'Schnell übersetzen.',
          'Hotels buchen.',
        ],
        answer: 0,
        explanation:
            '[[was für ein Schweigen das war]]: الصمت له معانٍ مختلفة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-88',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Vegetarisch auf dem Grillfest',
    title: 'نباتيّ في حفلة شواء',
    lines: [
      DialogueLine(
        'Katrin',
        'Olaf, wir feiern am Samstag im Garten, und die Hälfte der Gäste isst kein Fleisch mehr. Du bist doch der Grillmeister. Was mache ich bloß?',
        'أولاف، نحتفل يوم السبت في الحديقة، ونصف الضيوف لم يعد يأكل اللحم. أنت خبير الشواء. ماذا أفعل؟',
      ),
      DialogueLine(
        'Olaf',
        'Vor allem keine dieser künstlichen Würste kaufen! Die schmecken nach Pappe und kosten doppelt so viel. Gemüse kann auf dem Grill großartig sein, man muss es nur ernst nehmen.',
        'قبل كل شيء لا تشتري تلك النقانق الصناعية! طعمها كالكرتون وثمنها الضعف. يمكن للخضار على الشواية أن تكون رائعة، يجب فقط أن نأخذها بجدّ.',
      ),
      DialogueLine(
        'Katrin',
        'Was heißt das? Letztes Mal hatte ich Zucchini, die waren außen schwarz und innen roh.',
        'ماذا يعني ذلك؟ في المرّة الأخيرة كانت لديّ كوسا، سوداء من الخارج ونيئة من الداخل.',
      ),
      DialogueLine(
        'Olaf',
        'Zu viel Hitze, zu wenig Zeit. Leg einen ganzen Blumenkohl an den Rand, Deckel drauf, vierzig Minuten. Danach Zitrone und Salz. Selbst mein Schwiegervater hat nachgenommen, und der ist Metzger.',
        'حرارة زائدة ووقت قليل. ضعي قرنبيطة كاملة على الطرف، ثم الغطاء، أربعين دقيقة. وبعدها ليمون وملح. حتى حماي أخذ منها ثانية، وهو جزّار.',
      ),
      DialogueLine(
        'Katrin',
        'Einen ganzen? Das klingt gut. Muss ich zwei Grills aufstellen, damit nichts mit dem Fleisch in Berührung kommt?',
        'كاملة؟ هذا يبدو جيداً. هل يجب أن أضع شوايتين حتى لا يلمس شيء منها اللحم؟',
      ),
      DialogueLine(
        'Olaf',
        'Das wäre höflich, ja. Ich bringe meinen kleinen mit und kümmere mich darum. Unter einer Bedingung: Du machst wieder deinen Kartoffelsalat.',
        'سيكون ذلك لطيفاً، نعم. سأحضر شوايتي الصغيرة وأهتمّ بالأمر. بشرط واحد: أن تعدّي سلطة البطاطا مرّة أخرى.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was hält Olaf von künstlichen Würsten?',
        options: [
          'Sie sind praktisch.',
          'Sie sind teuer und schmecken nicht.',
          'Sie sind gesünder als Fleisch.',
        ],
        answer: 1,
        explanation: '[[schmecken nach Pappe und kosten doppelt so viel]]: لذلك ينصح بالخضار.',
      ),
      ListeningQuestion(
        'Was war mit Katrins Zucchini nicht in Ordnung?',
        options: [
          'Sie waren nicht richtig gar.',
          'Sie waren zu alt.',
          'Es waren zu viele.',
        ],
        answer: 0,
        explanation: '[[außen schwarz und innen roh]]: حرارة زائدة ووقت قليل.',
      ),
      ListeningQuestion.trueFalse(
        'Olafs Schwiegervater mochte den Blumenkohl.',
        correct: true,
        explanation:
            '[[Selbst mein Schwiegervater hat nachgenommen]]: مع أنه جزّار.',
      ),
      ListeningQuestion.trueFalse(
        'Katrin muss sich einen zweiten Grill leihen.',
        correct: false,
        explanation: '[[Ich bringe meinen kleinen mit]]: أولاف سيحضر شوايته.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-89',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Wie Erinnerungen entstehen',
    title: 'محاضرة: كيف تتغيّر الذكريات',
    lines: [
      DialogueLine(
        'Neurologin',
        'Guten Abend! Erinnern Sie sich an Ihren ersten Schultag? Gut. Ich behaupte nun: Mindestens ein Drittel davon ist nie passiert. Seien Sie mir nicht böse, ich kann es erklären.',
        'مساء الخير! هل تتذكّرون يومكم الأول في المدرسة؟ جيد. أنا أزعم الآن أن ثلثه على الأقل لم يحدث أبداً. لا تغضبوا منّي، أستطيع أن أشرح ذلك.',
      ),
      DialogueLine(
        'Neurologin',
        'Wir stellen uns das Gedächtnis gern als Archiv vor. In Wirklichkeit gleicht es eher einem Theater: Jedes Mal, wenn wir uns erinnern, wird das Stück neu aufgeführt, mit kleinen Änderungen.',
        'نحبّ أن نتخيّل الذاكرة أرشيفاً. لكنها في الحقيقة أشبه بالمسرح: كلّما تذكّرنا عُرضت المسرحية من جديد مع تغييرات صغيرة.',
      ),
      DialogueLine(
        'Neurologin',
        'In einem berühmten Versuch redete man Erwachsenen ein, sie hätten sich als Kind in einem Kaufhaus verlaufen. Ein Viertel erinnerte sich nach zwei Wochen daran, einige sogar an die Farbe der Jacke des Retters.',
        'في تجربة مشهورة أقنعوا راشدين بأنهم ضاعوا في طفولتهم في متجر كبير. تذكّر الربع ذلك بعد أسبوعين، بل تذكّر بعضهم حتى لون سترة المنقذ.',
      ),
      DialogueLine(
        'Neurologin',
        'Für die Polizei ist das ein ernstes Problem. Zeugen lügen selten, aber sie irren sich oft, und zwar mit voller Überzeugung. Wie sicher jemand auftritt, sagt über die Wahrheit fast nichts.',
        'هذه مشكلة جدّية للشرطة. الشهود نادراً ما يكذبون، لكنهم يخطئون كثيراً وباقتناع تامّ. ثقة الشخص بنفسه لا تقول شيئاً تقريباً عن الحقيقة.',
      ),
      DialogueLine(
        'Neurologin',
        'Hat dieser Fehler auch etwas Gutes? Durchaus. Schmerzhafte Bilder verlieren mit der Zeit ihre Schärfe. Wer alles genau behielte, könnte kaum jemandem verzeihen.',
        'هل لهذا العيب جانب جيد أيضاً؟ بالتأكيد. تفقد الصور المؤلمة حدّتها مع الوقت. ومن يحتفظ بكل شيء بدقّة لا يكاد يستطيع أن يسامح أحداً.',
      ),
      DialogueLine(
        'Neurologin',
        'Schreiben Sie also auf, was Ihnen wichtig ist, noch am selben Abend. Und wenn Ihre Schwester die Geschichte anders erzählt, streiten Sie nicht. Vermutlich haben Sie beide unrecht.',
        'اكتبوا إذن ما يهمّكم في المساء نفسه. وإذا حكت أختكم القصّة بشكل مختلف فلا تتشاجروا. على الأرجح كلاكما مخطئ.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Womit vergleicht sie das Gedächtnis?',
        options: [
          'Mit einem Archiv.',
          'Mit einem Kaufhaus.',
          'Mit einer Theateraufführung.',
        ],
        answer: 2,
        explanation:
            '[[gleicht es eher einem Theater]]: الأرشيف هو التصوّر الخاطئ.',
      ),
      ListeningQuestion(
        'Was zeigte der Versuch?',
        options: [
          'Man kann sich an Erfundenes erinnern.',
          'Kinder verlaufen sich oft.',
          'Farben merkt man sich am besten.',
        ],
        answer: 0,
        explanation: '[[Ein Viertel erinnerte sich nach zwei Wochen daran]]: مع أن الحادثة لم تقع أبداً.',
      ),
      ListeningQuestion(
        'Was sagt sie über Zeugen?',
        options: [
          'Sie lügen häufig.',
          'Sie täuschen sich, ohne es zu merken.',
          'Sie sind meistens unsicher.',
        ],
        answer: 1,
        explanation: '[[sie irren sich oft, und zwar mit voller Überzeugung]]: لا يكذبون عن قصد.',
      ),
      ListeningQuestion(
        'Welchen Vorteil hat das ungenaue Gedächtnis?',
        options: [
          'Man lernt schneller.',
          'Man schläft besser.',
          'Schlimme Erlebnisse tun weniger weh.',
        ],
        answer: 2,
        explanation: '[[Schmerzhafte Bilder verlieren mit der Zeit ihre Schärfe]]: وهذا يساعد على المسامحة.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-90',
    levelCode: 'B2',
    kind: ListeningKind.message,
    plays: 1,
    titleGerman: 'Nachricht aus der Musikschule',
    title: 'رسالة من مدرسة الموسيقى',
    lines: [
      DialogueLine(
        'Herr Albrecht',
        'Guten Abend, Frau Sahin, Albrecht von der Musikschule. Bitte erschrecken Sie nicht, mit Ihrer Tochter ist alles in Ordnung. Es geht um etwas Erfreuliches.',
        'مساء الخير سيدة شاهين، معك ألبرشت من مدرسة الموسيقى. لا تفزعي من فضلك، ابنتك بخير. الأمر سارّ.',
      ),
      DialogueLine(
        'Herr Albrecht',
        'Elif hat heute beim Vorspiel alle überrascht. Die Jury möchte sie für den Landeswettbewerb im November anmelden. Dafür müsste sie bis zum Herbst ein zweites Stück lernen und zusätzlich donnerstags kommen.',
        'فاجأت إليف الجميع اليوم في العزف أمام اللجنة. تريد اللجنة أن تسجّلها في مسابقة الولاية في نوفمبر. لذلك عليها أن تتعلّم قطعة ثانية حتى الخريف وأن تأتي أيضاً أيام الخميس.',
      ),
      DialogueLine(
        'Herr Albrecht',
        'Ich weiß, dass sie donnerstags Handball spielt, und ich möchte auf keinen Fall, dass sie darauf verzichtet. Der Freitagnachmittag wäre ebenso möglich. Das zusätzliche Training kostet Sie nichts, das übernimmt der Förderverein.',
        'أعرف أنها تلعب كرة اليد أيام الخميس، ولا أريد أبداً أن تتخلّى عن ذلك. بعد ظهر الجمعة ممكن أيضاً. والدروس الإضافية لا تكلّفكم شيئاً، فالجمعية الداعمة تتحمّلها.',
      ),
      DialogueLine(
        'Herr Albrecht',
        'Eine Schwierigkeit gibt es: Ihr Leihcello ist für eine große Halle zu leise. Ich habe aber eine ehemalige Schülerin gefragt, und sie würde ihr eigenes Instrument bis Dezember zur Verfügung stellen.',
        'هناك صعوبة واحدة: التشيلو المستعار صوته خافت لقاعة كبيرة. لكني سألت تلميذة سابقة، وهي مستعدّة لأن تعير آلتها الخاصّة حتى ديسمبر.',
      ),
      DialogueLine(
        'Herr Albrecht',
        'Sprechen Sie bitte in Ruhe mit Elif. Ob sie es wirklich will, ist wichtiger als jeder Preis. Der Anmeldeschluss ist erst am Monatsende, Sie müssen also nichts überstürzen.',
        'تحدّثي من فضلك بهدوء مع إليف. رغبتها الحقيقية أهمّ من أيّ جائزة. آخر أجل للتسجيل في نهاية الشهر، فلا داعي للعجلة.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum ruft Herr Albrecht an?',
        options: [
          'Elif hat sich verletzt.',
          'Elif soll an einem Wettbewerb teilnehmen.',
          'Elif übt zu wenig.',
        ],
        answer: 1,
        explanation: '[[möchte sie für den Landeswettbewerb im November anmelden]]: لأنها عزفت بشكل ممتاز.',
      ),
      ListeningQuestion.trueFalse(
        'Elif muss für die Musik mit dem Sport aufhören.',
        correct: false,
        explanation: '[[ich möchte auf keinen Fall, dass sie darauf verzichtet]]: يقترح يوم الجمعة بدلاً من ذلك.',
      ),
      ListeningQuestion(
        'Woher bekommt Elif ein besseres Cello?',
        options: [
          'Die Musikschule kauft es.',
          'Der Verein mietet es.',
          'Jemand leiht es ihr.',
        ],
        answer: 2,
        explanation: '[[ihr eigenes Instrument bis Dezember zur Verfügung stellen]]: من تلميذة سابقة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Familie hat noch Zeit für die Entscheidung.',
        correct: true,
        explanation: '[[Der Anmeldeschluss ist erst am Monatsende]]: [[nichts überstürzen]] يعني عدم التسرّع.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-91',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Vom Banker zum Imker',
    title: 'من البنك إلى تربية النحل',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Herr Castelli, mit fünfundvierzig haben Sie bei einer großen Bank gekündigt und Bienen gekauft. War das eine Krise?',
        'سيد كاستيلي، في الخامسة والأربعين استقلت من بنك كبير واشتريت نحلاً. هل كانت تلك أزمة؟',
      ),
      DialogueLine(
        'Herr Castelli',
        'Eher eine Rechnung. Ich habe ausgerechnet, wie viele Sommer mir voraussichtlich noch bleiben, und wie viele davon ich im Besprechungsraum verbringe. Das Ergebnis hat mir nicht gefallen.',
        'كانت بالأحرى عملية حسابية. حسبت كم صيفاً بقي لي على الأرجح، وكم منها أقضيه في قاعة الاجتماعات. لم تعجبني النتيجة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Können Sie von den Bienen leben?',
        'هل تستطيع أن تعيش من النحل؟',
      ),
      DialogueLine(
        'Herr Castelli',
        'Vom Honig allein nicht, der bringt vielleicht ein Drittel. Den Rest verdiene ich, indem ich Völker an Obstbauern vermiete. Drei Wochen im April bestäuben meine Bienen Kirschbäume.',
        'من العسل وحده لا، فهو يأتي بالثلث ربما. والباقي أكسبه بتأجير خلايا النحل لمزارعي الفواكه. ثلاثة أسابيع في أبريل تلقّح نحلاتي أشجار الكرز.',
      ),
      DialogueLine(
        'Moderatorin',
        'Was vermissen Sie aus Ihrem alten Leben?',
        'ماذا تفتقد من حياتك القديمة؟',
      ),
      DialogueLine(
        'Herr Castelli',
        'Den bezahlten Urlaub! Und die Kollegen, mehr als ich dachte. Bienen sind angenehm, aber sie fragen nicht, wie das Wochenende war. Deshalb gebe ich jetzt samstags Kurse.',
        'الإجازة المدفوعة! والزملاء، أكثر ممّا توقّعت. النحل لطيف، لكنه لا يسأل كيف كانت نهاية الأسبوع. لذلك أقدّم الآن دورات أيام السبت.',
      ),
      DialogueLine(
        'Moderatorin',
        'Haben Sie der Bank etwas zu sagen?',
        'هل لديك ما تقوله للبنك؟',
      ),
      DialogueLine(
        'Herr Castelli',
        'Danke! Ohne die Ersparnisse aus zwanzig Jahren hätte ich den Mut nicht gehabt. Ich ärgere mich über Bücher, die behaupten, man müsse nur an sich glauben.',
        'شكراً! بلا مدّخرات عشرين سنة ما كنت لأملك الشجاعة. تغضبني الكتب التي تدّعي أن على المرء أن يؤمن بنفسه فقط.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Warum kündigte Herr Castelli?',
        options: [
          'Er wurde krank.',
          'Die Bank entließ Personal.',
          'Er wollte seine Zeit anders nutzen.',
        ],
        answer: 2,
        explanation: '[[wie viele davon ich im Besprechungsraum verbringe]]: حسب ما بقي له من فصول الصيف.',
      ),
      ListeningQuestion(
        'Womit verdient er das meiste Geld?',
        options: [
          'Mit dem Verkauf von Honig.',
          'Mit dem Verleih der Bienen.',
          'Mit Büchern.',
        ],
        answer: 1,
        explanation: '[[Den Rest verdiene ich, indem ich Völker an Obstbauern vermiete]]: العسل يأتي بالثلث فقط.',
      ),
      ListeningQuestion(
        'Was fehlt ihm heute?',
        options: [
          'Gespräche bei der Arbeit.',
          'Ein größeres Auto.',
          'Das Leben in der Stadt.',
        ],
        answer: 0,
        explanation:
            '[[die Kollegen, mehr als ich dachte]]: لذلك يقدّم دورات للناس.',
      ),
      ListeningQuestion(
        'Was hält er von Büchern über Mut?',
        options: [
          'Sie haben ihm sehr geholfen.',
          'Sie verschweigen, dass man auch Geld braucht.',
          'Sie sind zu teuer.',
        ],
        answer: 1,
        explanation: '[[Ohne die Ersparnisse aus zwanzig Jahren hätte ich den Mut nicht gehabt]]: الإيمان بالنفس وحده لا يكفي.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-92',
    levelCode: 'B2',
    kind: ListeningKind.discussion,
    plays: 1,
    titleGerman: 'Diskussion: Homeschooling und Schulpflicht',
    title: 'نقاش: التعليم في البيت',
    lines: [
      DialogueLine(
        'Frau Dahl',
        'Ingrid Dahl, wir haben zwei Jahre in Kanada gelebt und unsere Kinder dort selbst unterrichtet. Sie waren neugierig, ausgeschlafen und nach drei Stunden fertig. In Deutschland ist das leider verboten.',
        'إنغريد دال، عشنا سنتين في كندا ودرّسنا أولادنا هناك بأنفسنا. كانوا فضوليين ومرتاحين وينتهون بعد ثلاث ساعات. وهذا للأسف ممنوع في ألمانيا.',
      ),
      DialogueLine(
        'Herr Konrad',
        'Und das mit gutem Grund. Paul Konrad, ich arbeite beim Jugendamt. Für manche Kinder ist die Lehrerin der einzige Mensch, der bemerkt, dass zu Hause etwas nicht stimmt.',
        'ولسبب وجيه. باول كونراد، أعمل في دائرة رعاية الشباب. المعلّمة بالنسبة إلى بعض الأطفال هي الإنسان الوحيد الذي يلاحظ أن شيئاً ليس على ما يرام في البيت.',
      ),
      DialogueLine(
        'Frau Dahl',
        'Das nehme ich ernst, solche Fälle gibt es. Man könnte Familien aber regelmäßig besuchen, statt alle unter Verdacht zu stellen.',
        'آخذ ذلك بجدّ، فهذه الحالات موجودة. لكن يمكن زيارة العائلات بانتظام بدل وضع الجميع موضع الشكّ.',
      ),
      DialogueLine(
        'Herr Konrad',
        'Wer soll das machen? Wir sind jetzt schon zu wenige. Außerdem lernt man in der Schule, mit Menschen auszukommen, die man sich nicht ausgesucht hat.',
        'ومن يفعل ذلك؟ عددنا قليل أصلاً. ثم إن الإنسان يتعلّم في المدرسة أن يتعايش مع أناس لم يخترهم.',
      ),
      DialogueLine(
        'Frau Dahl',
        'Mit anderen auszukommen, ist wichtig, natürlich. Unsere Tochter spielte dreimal pro Woche Eishockey, mit Kindern aus zwölf Ländern.',
        'التعايش مع الآخرين مهمّ بالطبع. كانت ابنتنا تلعب الهوكي على الجليد ثلاث مرّات في الأسبوع مع أطفال من اثني عشر بلداً.',
      ),
      DialogueLine(
        'Herr Konrad',
        'Ihre Kinder hatten Glück mit ihren Eltern. Ein Gesetz muss aber auch an die anderen denken. Mir wäre es lieber, wir würden die Schulen so verändern, dass Kinder dort auch ausgeschlafen ankommen.',
        'أولادكم محظوظون بوالديهم. لكن القانون يجب أن يفكّر في الآخرين أيضاً. أفضّل أن نغيّر المدارس بحيث يصل الأطفال إليها مرتاحين أيضاً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wer sagt das? „Zu Hause lernt man in kürzerer Zeit.“',
        options: ['Frau Dahl', 'Herr Konrad', 'Beide'],
        answer: 0,
        explanation: '[[nach drei Stunden fertig]]: تحكي عن تجربتها في كندا.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Die Schule kann Kinder in Not schützen.“',
        options: ['Frau Dahl', 'Herr Konrad', 'Beide'],
        answer: 1,
        explanation: '[[dass zu Hause etwas nicht stimmt]]: المعلّمة تلاحظ ذلك أحياناً وحدها.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Behörden könnten die Familien kontrollieren.“',
        options: ['Frau Dahl', 'Herr Konrad', 'Beide'],
        answer: 0,
        explanation: '[[Man könnte Familien aber regelmäßig besuchen]]: هو يردّ بأن الموظّفين قليلون.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Kinder müssen den Umgang mit anderen lernen.“',
        options: ['Frau Dahl', 'Herr Konrad', 'Beide'],
        answer: 2,
        explanation: '[[mit Menschen auszukommen … ist wichtig, natürlich]]: يتّفقان على ذلك.',
      ),
      ListeningQuestion(
        'Wer sagt das? „Gesetze gelten für alle, nicht nur für gute Familien.“',
        options: ['Frau Dahl', 'Herr Konrad', 'Beide'],
        answer: 1,
        explanation: '[[Ein Gesetz muss aber auch an die anderen denken]]: ليس كل الآباء مثلها.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-93',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Das falsche Paket',
    title: 'الطرد الخطأ',
    lines: [
      DialogueLine(
        'Jasmin',
        'Guten Tag, sind Sie Herr Vogt? Ich glaube, Sie haben mein Paket. Und ich habe Ihres, leider schon geöffnet.',
        'مرحباً، هل أنت السيد فوغت؟ أظنّ أن طردي عندك. وطردك عندي، وللأسف فتحته.',
      ),
      DialogueLine(
        'Herr Vogt',
        'Ach, Sie sind das! Ich habe mich schon gewundert, warum mir jemand acht Kilo bunte Wolle schickt. Kommen Sie doch herein.',
        'آه، أنت هي! كنت أتساءل لماذا يرسل إليّ أحد ثمانية كيلوغرامات من الصوف الملوّن. تفضّلي بالدخول.',
      ),
      DialogueLine(
        'Jasmin',
        'Danke. Darf ich fragen, wofür Sie vierzig kleine Zahnräder brauchen? Mein Sohn hat sie nämlich sofort nach Größe sortiert.',
        'شكراً. هل يمكنني أن أسأل لماذا تحتاج إلى أربعين عجلة مسنّنة صغيرة؟ فابني رتّبها فوراً حسب الحجم.',
      ),
      DialogueLine(
        'Herr Vogt',
        'Ich repariere Spieluhren. Diese hier gehört einem Kindergarten in Leipzig, sie ist neunzig Jahre alt und spielt nur noch drei Töne. Ihr Sohn scheint ja Talent zu haben!',
        'أصلح علب الموسيقى. هذه لروضة أطفال في لايبزيغ، عمرها تسعون سنة ولم تعد تعزف إلا ثلاث نغمات. يبدو أن لابنك موهبة!',
      ),
      DialogueLine(
        'Jasmin',
        'Er zerlegt alles, was er findet, zuletzt unseren Toaster. In der Schule sagt man, er könne sich nicht konzentrieren.',
        'يفكّك كل ما يجده، وآخر شيء محمصتنا. وفي المدرسة يقولون إنه لا يستطيع التركيز.',
      ),
      DialogueLine(
        'Herr Vogt',
        'Vierzig Räder zu sortieren, das ist Konzentration! Bringen Sie ihn doch mittwochs mit. Ich könnte zwei ruhige Hände gebrauchen, meine zittern inzwischen etwas.',
        'ترتيب أربعين عجلة، هذا هو التركيز! أحضريه معك أيام الأربعاء. أحتاج إلى يدين ثابتتين، فيداي ترتجفان قليلاً الآن.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was ist passiert?',
        options: [
          'Ein Paket ging verloren.',
          'Zwei Pakete wurden vertauscht.',
          'Ein Paket war beschädigt.',
        ],
        answer: 1,
        explanation: '[[Sie haben mein Paket. Und ich habe Ihres]]: هو حصل على الصوف وهي على العجلات.',
      ),
      ListeningQuestion(
        'Was macht Herr Vogt?',
        options: [
          'Er strickt Kleidung.',
          'Er arbeitet in einem Kindergarten.',
          'Er repariert alte Musikgeräte.',
        ],
        answer: 2,
        explanation:
            '[[Ich repariere Spieluhren]]: واحدة منها عمرها تسعون سنة.',
      ),
      ListeningQuestion.trueFalse(
        'Die Schule lobt die Konzentration des Jungen.',
        correct: false,
        explanation: '[[er könne sich nicht konzentrieren]]: السيد فوغت هو من يرى موهبته.',
      ),
      ListeningQuestion.trueFalse(
        'Herr Vogt lädt den Jungen ein, ihm zu helfen.',
        correct: true,
        explanation:
            '[[Bringen Sie ihn doch mittwochs mit]]: يحتاج إلى يدين ثابتتين.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-94',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Plastik im Meer',
    title: 'محاضرة: البلاستيك في البحر',
    lines: [
      DialogueLine(
        'Meeresbiologin',
        'Guten Tag. Ich beginne mit einer Zahnbürste. Sie lag auf einer unbewohnten Insel im Pazifik, zweitausend Kilometer vom nächsten Badezimmer entfernt. Hergestellt wurde sie 1983.',
        'طاب يومكم. أبدأ بفرشاة أسنان. كانت على جزيرة غير مأهولة في المحيط الهادئ، على بعد ألفي كيلومتر من أقرب حمّام. وصُنعت سنة 1983.',
      ),
      DialogueLine(
        'Meeresbiologin',
        'Viele stellen sich eine schwimmende Insel aus Müll vor, die man nur einsammeln müsste. So ist es nicht. Der größte Teil ist kleiner als ein Reiskorn und schwebt wie Nebel im Wasser.',
        'يتخيّل كثيرون جزيرة عائمة من القمامة لا نحتاج إلا إلى جمعها. الأمر ليس كذلك. الجزء الأكبر أصغر من حبّة أرزّ ويسبح في الماء كالضباب.',
      ),
      DialogueLine(
        'Meeresbiologin',
        'Woher kommt es? Nur zu einem kleinen Teil von Stränden. Ein großer Anteil sind verlorene Fischernetze, und überraschend viel stammt vom Abrieb unserer Autoreifen, der bei Regen in die Flüsse gelangt.',
        'من أين يأتي؟ جزء صغير فقط من الشواطئ. ونسبة كبيرة شباك صيد مفقودة، والكثير بشكل مفاجئ من احتكاك إطارات سياراتنا الذي يصل مع المطر إلى الأنهار.',
      ),
      DialogueLine(
        'Meeresbiologin',
        'Projekte, die mit riesigen Netzen aufräumen wollen, sehe ich skeptisch. Sie fangen dabei auch Lebewesen, und währenddessen fließt jede Minute eine Lastwagenladung neuer Müll nach.',
        'أنظر بشكّ إلى المشاريع التي تريد التنظيف بشباك ضخمة. فهي تصطاد كائنات حيّة أيضاً، وفي الأثناء تصل كل دقيقة حمولة شاحنة من القمامة الجديدة.',
      ),
      DialogueLine(
        'Meeresbiologin',
        'Wer das Bad überschwemmt, holt schließlich nicht zuerst den Lappen, sondern dreht den Hahn zu. In Kenia sind Plastiktüten seit 2017 verboten, und die Strände sehen heute anders aus.',
        'من يغرق حمّامه لا يحضر الخرقة أولاً بل يغلق الحنفية. في كينيا الأكياس البلاستيكية ممنوعة منذ 2017، والشواطئ تبدو اليوم مختلفة.',
      ),
      DialogueLine(
        'Meeresbiologin',
        'Die Zahnbürste liegt übrigens auf meinem Schreibtisch. Sie funktioniert noch einwandfrei, und das ist genau das Problem.',
        'وبالمناسبة فرشاة الأسنان على مكتبي. ما زالت تعمل جيداً تماماً، وهذه هي المشكلة بالضبط.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Welche Vorstellung ist falsch?',
        options: [
          'Plastik ist sehr alt.',
          'Der Müll bildet eine feste Insel.',
          'Es gibt viele kleine Teile.',
        ],
        answer: 1,
        explanation: '[[eine schwimmende Insel aus Müll]]: الجزء الأكبر دقيق جداً كالضباب.',
      ),
      ListeningQuestion(
        'Woher kommt erstaunlich viel Plastik?',
        options: [
          'Von Badegästen.',
          'Von Schiffen mit Touristen.',
          'Von Autoreifen.',
        ],
        answer: 2,
        explanation:
            '[[vom Abrieb unserer Autoreifen]]: يصل مع المطر إلى الأنهار.',
      ),
      ListeningQuestion(
        'Warum ist sie gegen große Netze zum Aufräumen?',
        options: [
          'Sie schaden auch Tieren.',
          'Sie sind zu teuer.',
          'Sie gehen schnell kaputt.',
        ],
        answer: 0,
        explanation: '[[Sie fangen dabei auch Lebewesen]]: والقمامة الجديدة تتدفّق باستمرار.',
      ),
      ListeningQuestion(
        'Was will sie mit dem Bild vom Wasserhahn sagen?',
        options: [
          'Man soll Wasser sparen.',
          'Man muss die Ursache bekämpfen.',
          'Man soll öfter putzen.',
        ],
        answer: 1,
        explanation: '[[dreht den Hahn zu]]: أي نوقف مصدر القمامة أولاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-95',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Lampenfieber gehört dazu',
    title: 'رهبة المسرح',
    lines: [
      DialogueLine(
        'Moderator',
        'Frau Oriol, Sie stehen seit dreißig Jahren als Pianistin auf der Bühne und behaupten, Lampenfieber sei etwas Gutes. Haben Sie es denn noch?',
        'سيدة أوريول، تقفين على المسرح عازفة بيانو منذ ثلاثين سنة وتقولين إن رهبة المسرح شيء جيد. هل ما زلت تشعرين بها؟',
      ),
      DialogueLine(
        'Frau Oriol',
        'Jedes Mal. Ich habe kalte Hände und vergesse meinen eigenen Namen. Aber an dem einen Abend, an dem ich völlig ruhig war, habe ich so langweilig gespielt, dass meine Mutter eingeschlafen ist.',
        'كل مرّة. تبرد يداي وأنسى اسمي. لكن في الأمسية الوحيدة التي كنت فيها هادئة تماماً عزفت بشكل مملّ إلى حدّ أن أمي نامت.',
      ),
      DialogueLine(
        'Moderator',
        'Was hilft Ihnen kurz vor dem Auftritt?',
        'ما الذي يساعدك قبيل الحفل؟',
      ),
      DialogueLine(
        'Frau Oriol',
        'Früher habe ich versucht, mich zu beruhigen. Das ist, als würde man einem Gewitter gut zureden. Heute sage ich laut: „Ich freue mich.“ Der Körper kann Angst und Vorfreude nämlich kaum unterscheiden.',
        'كنت أحاول قديماً أن أهدّئ نفسي. هذا كأنك تحدّث عاصفة رعدية بلطف. اليوم أقول بصوت عالٍ: «أنا متحمّسة». فالجسم لا يكاد يفرّق بين الخوف والحماس.',
      ),
      DialogueLine(
        'Moderator',
        'Viele Kollegen nehmen Tabletten.',
        'كثير من الزملاء يأخذون أقراصاً.',
      ),
      DialogueLine(
        'Frau Oriol',
        'Leider wahr, und niemand redet darüber. Ich verurteile das nicht. An den Hochschulen lernt man jahrelang Tonleitern, aber keine einzige Stunde, wie man mit Angst umgeht. Das möchte ich ändern.',
        'صحيح للأسف، ولا أحد يتحدّث عن ذلك. أنا لا أدينهم. في المعاهد العليا يتعلّم المرء السلالم الموسيقية سنوات، ولا ساعة واحدة عن كيفية التعامل مع الخوف. أريد أن أغيّر ذلك.',
      ),
      DialogueLine(
        'Moderator',
        'Und wenn man sich trotz allem verspielt?',
        'وإذا أخطأ المرء في العزف مع كل ذلك؟',
      ),
      DialogueLine(
        'Frau Oriol',
        'Dann spielt man weiter. Das Publikum verzeiht jeden falschen Ton, aber kein beleidigtes Gesicht.',
        'عندها يواصل العزف. الجمهور يغفر كل نغمة خاطئة، لكنه لا يغفر وجهاً عابساً.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was geschah, als sie einmal gar nicht nervös war?',
        options: [
          'Sie spielte ihr bestes Konzert.',
          'Sie vergaß ihren Text.',
          'Das Konzert war langweilig.',
        ],
        answer: 2,
        explanation: '[[so langweilig gespielt, dass meine Mutter eingeschlafen ist]]: لذلك تعدّ التوتّر مفيداً.',
      ),
      ListeningQuestion(
        'Was macht sie heute gegen die Angst?',
        options: [
          'Sie nimmt Medikamente.',
          'Sie deutet das Gefühl positiv.',
          'Sie atmet lange aus.',
        ],
        answer: 1,
        explanation: '[[kann Angst und Vorfreude nämlich kaum unterscheiden]]: لذلك تقول إنها متحمّسة.',
      ),
      ListeningQuestion(
        'Was kritisiert sie an den Hochschulen?',
        options: [
          'Das Thema Angst fehlt im Unterricht.',
          'Man übt zu wenig.',
          'Die Prüfungen sind zu schwer.',
        ],
        answer: 0,
        explanation: '[[keine einzige Stunde, wie man mit Angst umgeht]]: سنوات من السلالم الموسيقية فقط.',
      ),
      ListeningQuestion(
        'Was stört das Publikum wirklich?',
        options: [
          'Ein falscher Ton.',
          'Eine lange Pause.',
          'Ein ärgerlicher Gesichtsausdruck.',
        ],
        answer: 2,
        explanation: '[[aber kein beleidigtes Gesicht]]: [[beleidigt]] هنا يعني عابساً متضايقاً.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-96',
    levelCode: 'B2',
    kind: ListeningKind.dialogue,
    plays: 1,
    titleGerman: 'Achtzehn Briefe an die Kita',
    title: 'ثماني عشرة رسالة إلى الروضة',
    lines: [
      DialogueLine(
        'Fatma',
        'Christoph, wie habt ihr eigentlich einen Kitaplatz bekommen? Ich habe achtzehn Kitas angeschrieben und siebzehn Absagen erhalten. Die achtzehnte hat gar nicht geantwortet.',
        'كريستوف، كيف حصلتم على مكان في الروضة؟ كتبت إلى ثماني عشرة روضة ووصلني سبعة عشر رفضاً. والثامنة عشرة لم تجب أصلاً.',
      ),
      DialogueLine(
        'Christoph',
        'Durch Zufall und Kuchen. Im Ernst, meine Frau hat beim Sommerfest geholfen, und zwei Wochen später zog eine Familie weg. Man muss gesehen werden, so ungerecht das ist.',
        'بالصدفة والكعك. بجدّ، ساعدت زوجتي في حفلة الصيف، وبعد أسبوعين رحلت عائلة. يجب أن يراك الناس، مهما كان ذلك غير عادل.',
      ),
      DialogueLine(
        'Fatma',
        'Im März endet meine Elternzeit. Wenn ich bis dahin nichts finde, verliere ich vielleicht meine Stelle.',
        'تنتهي إجازة الوالدين في مارس. إذا لم أجد شيئاً حتى ذلك الحين فقد أخسر وظيفتي.',
      ),
      DialogueLine(
        'Christoph',
        'Moment, du hast doch einen Anspruch auf einen Platz! Hast du die Absagen aufgehoben? Mit denen kannst du beim Jugendamt schriftlich einen Platz verlangen.',
        'لحظة، لديك حقّ في مكان! هل احتفظت برسائل الرفض؟ بها يمكنك أن تطالبي بمكان كتابياً لدى دائرة الشباب.',
      ),
      DialogueLine(
        'Fatma',
        'Alle siebzehn, in einem Ordner. Und das funktioniert wirklich?',
        'السبعة عشر كلّها في ملفّ. وهل ينجح ذلك فعلاً؟',
      ),
      DialogueLine(
        'Christoph',
        'Bei meiner Schwester hat es sechs Wochen gedauert. Der Platz war zwar am anderen Ende der Stadt, aber sie konnte wieder arbeiten. Ich schicke dir heute Abend ihren Musterbrief.',
        'عند أختي استغرق الأمر ستّة أسابيع. صحيح أن المكان كان في الطرف الآخر من المدينة، لكنها استطاعت أن تعود إلى العمل. أرسل إليك هذا المساء رسالتها النموذجية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Wie bekam Christophs Familie den Platz?',
        options: [
          'Durch eine Klage.',
          'Weil jemand wegzog und man sie kannte.',
          'Über eine Anzeige.',
        ],
        answer: 1,
        explanation: '[[zwei Wochen später zog eine Familie weg]]: وكانت زوجته قد ساعدت في الحفلة.',
      ),
      ListeningQuestion(
        'Warum ist die Situation für Fatma dringend?',
        options: [
          'Sie zieht im März um.',
          'Das Kind wird krank.',
          'Sie muss bald wieder arbeiten.',
        ],
        answer: 2,
        explanation: '[[Im März endet meine Elternzeit]]: وقد تخسر وظيفتها.',
      ),
      ListeningQuestion.trueFalse(
        'Fatma hat die Absagen weggeworfen.',
        correct: false,
        explanation:
            '[[Alle siebzehn, in einem Ordner]]: تحتاج إليها للمطالبة بحقّها.',
      ),
      ListeningQuestion.trueFalse(
        'Christophs Schwester bekam einen Platz, der weit entfernt war.',
        correct: true,
        explanation: '[[am anderen Ende der Stadt]]: لكنها استطاعت أن تعمل.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-97',
    levelCode: 'B2',
    kind: ListeningKind.lecture,
    plays: 2,
    titleGerman: 'Vortrag: Was wir von Pilzen lernen',
    title: 'محاضرة: ماذا نتعلّم من الفطريات',
    lines: [
      DialogueLine(
        'Materialforscher',
        'Liebe Gäste, dieser Helm ist aus Pilzen gemacht. Und diese Lampe auch. Bevor Sie fragen: Ja, ich habe hineingebissen, er schmeckt nach Karton.',
        'ضيوفنا الأعزّاء، هذه الخوذة مصنوعة من الفطر. وهذا المصباح أيضاً. وقبل أن تسألوا: نعم، عضضتها، طعمها كالكرتون.',
      ),
      DialogueLine(
        'Materialforscher',
        'Was wir im Wald sammeln, ist nur die Frucht. Der eigentliche Pilz lebt als feines Netz im Boden. Dieses Netz füllen wir in eine Form und geben ihm Stroh oder Holzreste zu fressen.',
        'ما نجمعه في الغابة هو الثمرة فقط. أما الفطر الحقيقي فيعيش شبكة دقيقة في التربة. نضع هذه الشبكة في قالب ونطعمها قشّاً أو بقايا خشب.',
      ),
      DialogueLine(
        'Materialforscher',
        'Nach einer Woche ist die Form ausgewachsen. Dann erhitzen wir alles, damit der Pilz stirbt. Das ist wichtig, denn niemand möchte, dass sein Stuhl weiterwächst.',
        'بعد أسبوع يملأ القالب بالنموّ. ثم نسخّن كل شيء حتى يموت الفطر. هذا مهمّ، فلا أحد يريد أن يواصل كرسيّه النموّ.',
      ),
      DialogueLine(
        'Materialforscher',
        'Der Stoff ist leicht, brennt schlecht und dämmt Geräusche. Vor allem aber verschwindet er im Kompost innerhalb von sechs Wochen. Verpackungen aus Kunststoff brauchen dafür mehrere Jahrhunderte.',
        'المادّة خفيفة وصعبة الاحتراق وتعزل الصوت. وقبل كل شيء تختفي في السماد خلال ستّة أسابيع. أما التغليف البلاستيكي فيحتاج إلى عدّة قرون.',
      ),
      DialogueLine(
        'Materialforscher',
        'Einen Nachteil will ich nicht verschweigen: Bei Dauerregen wird der Stoff weich. Ein Haus aus Pilzen sollten Sie also vorerst nicht bauen, höchstens im Trockenen.',
        'عيب واحد لا أريد أن أخفيه: مع المطر المستمرّ تلين المادّة. فلا تبنوا إذن بيتاً من الفطر في الوقت الحالي، إلا في مكان جافّ على الأكثر.',
      ),
      DialogueLine(
        'Materialforscher',
        'Ein Möbelhaus verschickt inzwischen seine Lampen in solchen Schalen. Die Kunden legen sie danach aufs Blumenbeet. Beschwert hat sich bisher nur ein Hund.',
        'صار متجر أثاث يرسل مصابيحه في أغلفة كهذه. ويضعها الزبائن بعدها على حوض الزهور. لم يشتكِ حتى الآن إلا كلب واحد.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Woraus besteht der Helm?',
        options: [
          'Aus dem Netz eines Pilzes.',
          'Aus getrockneten Früchten.',
          'Aus Karton.',
        ],
        answer: 0,
        explanation: '[[lebt als feines Netz im Boden]]: يتغذّى على القشّ أو بقايا الخشب.',
      ),
      ListeningQuestion(
        'Warum wird das Material erhitzt?',
        options: [
          'Damit es fester wird.',
          'Damit es nicht weiterwächst.',
          'Damit es besser riecht.',
        ],
        answer: 1,
        explanation: '[[damit der Pilz stirbt]]: وإلا واصل الكرسي النموّ.',
      ),
      ListeningQuestion(
        'Was ist der wichtigste Vorteil?',
        options: [
          'Es ist sehr billig.',
          'Es ist besonders bunt.',
          'Es zerfällt in kurzer Zeit.',
        ],
        answer: 2,
        explanation: '[[verschwindet er im Kompost innerhalb von sechs Wochen]]: البلاستيك يحتاج إلى قرون.',
      ),
      ListeningQuestion(
        'Wofür eignet sich der Stoff nicht?',
        options: [
          'Für Dinge, die ständig nass werden.',
          'Für Verpackungen.',
          'Für Lampen.',
        ],
        answer: 0,
        explanation:
            '[[Bei Dauerregen wird der Stoff weich]]: هذا هو العيب الذي يذكره.',
      ),
    ],
  ),
  ListeningUnit(
    id: 'hoeren-b2-98',
    levelCode: 'B2',
    kind: ListeningKind.interview,
    plays: 2,
    titleGerman: 'Das Mädchen, das den Fluss rettete',
    title: 'الفتاة التي أنقذت النهر',
    lines: [
      DialogueLine(
        'Moderatorin',
        'Nele Sommer, mit fünfzehn haben Sie entdeckt, dass eine Fabrik Farbe in Ihren Fluss leitet. Heute sind Sie zweiundzwanzig, und das Wasser ist sauber. Wie fing es an?',
        'نيله زومر، في الخامسة عشرة اكتشفت أن مصنعاً يصرّف الأصباغ في نهركم. عمرك اليوم اثنتان وعشرون والماء نظيف. كيف بدأ الأمر؟',
      ),
      DialogueLine(
        'Nele Sommer',
        'Mit einem Referat in Chemie, für das ich leider nur eine Drei bekommen habe. Ich hatte Wasser in Gläser gefüllt, und freitags war es immer leicht rosa. Meine Lehrerin meinte, ich hätte die Gläser nicht gespült.',
        'بعرض في الكيمياء لم أحصل عليه للأسف إلا على علامة 3. كنت قد ملأت أكواباً بالماء، وكان دائماً وردياً قليلاً أيام الجمعة. ظنّت معلّمتي أني لم أغسل الأكواب.',
      ),
      DialogueLine('Moderatorin', 'Und die Behörden?', 'والسلطات؟'),
      DialogueLine(
        'Nele Sommer',
        'Haben höflich geantwortet, nach fünf Monaten. Also habe ich ein Jahr lang jeden Tag um sieben Uhr ein Foto gemacht, immer von derselben Brücke. Dreihundert Bilder kann man schlecht als Zufall bezeichnen.',
        'ردّت بأدب بعد خمسة أشهر. فأخذت سنة كاملة كل يوم في السابعة صورة من الجسر نفسه دائماً. ثلاثمئة صورة يصعب وصفها بالصدفة.',
      ),
      DialogueLine(
        'Moderatorin',
        'Wie reagierten die Leute im Ort? Viele arbeiten doch in der Fabrik.',
        'كيف كان ردّ أهل البلدة؟ كثيرون يعملون في المصنع.',
      ),
      DialogueLine(
        'Nele Sommer',
        'Das war das Schwerste. Der Vater meiner besten Freundin hat ein halbes Jahr nicht mit mir geredet. Er hatte Angst um seine Stelle, und das verstehe ich bis heute.',
        'كان هذا أصعب شيء. أبو صديقتي المقرّبة لم يكلّمني نصف سنة. كان يخاف على وظيفته، وأنا أفهم ذلك حتى اليوم.',
      ),
      DialogueLine('Moderatorin', 'Und wie ging es aus?', 'وكيف انتهى الأمر؟'),
      DialogueLine(
        'Nele Sommer',
        'Die Firma musste einen Filter einbauen, den sie längst hätte haben müssen. Entlassen wurde niemand. Und der Vater hat mir zum Abitur ein Mikroskop geschenkt.',
        'اضطرّت الشركة إلى تركيب مرشّح كان يجب أن يكون لديها منذ زمن. لم يُفصل أحد. وأهداني الأب مجهراً بمناسبة نجاحي في الثانوية.',
      ),
    ],
    questions: [
      ListeningQuestion(
        'Was glaubte ihre Lehrerin zuerst?',
        options: [
          'Nele habe unsauber gearbeitet.',
          'Nele habe recht.',
          'Die Fabrik sei schuld.',
        ],
        answer: 0,
        explanation:
            '[[ich hätte die Gläser nicht gespült]]: لذلك أعطتها علامة 3.',
      ),
      ListeningQuestion(
        'Wie bewies Nele ihre Vermutung?',
        options: [
          'Mit Aussagen von Arbeitern.',
          'Mit vielen Fotos von derselben Stelle.',
          'Mit einem Gutachten.',
        ],
        answer: 1,
        explanation: '[[immer von derselben Brücke]]: صورة كل يوم مدّة سنة.',
      ),
      ListeningQuestion(
        'Warum sprach ein Nachbar nicht mehr mit ihr?',
        options: [
          'Sie hatte ihn fotografiert.',
          'Er mochte ihre Familie nicht.',
          'Er fürchtete, die Arbeit zu verlieren.',
        ],
        answer: 2,
        explanation: '[[Er hatte Angst um seine Stelle]]: هي تتفهّم ذلك.',
      ),
      ListeningQuestion(
        'Welche Folge hatte ihr Einsatz?',
        options: [
          'Die Fabrik wurde geschlossen.',
          'Das Wasser wird jetzt gereinigt.',
          'Viele Leute wurden entlassen.',
        ],
        answer: 1,
        explanation:
            '[[Die Firma musste einen Filter einbauen]]: ولم يفقد أحد عمله.',
      ),
    ],
  ),
];

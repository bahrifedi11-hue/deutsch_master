# سياسة الخصوصية لتطبيق Deutsch Master

آخر تحديث: 27 ديسمبر 2026

> **هذه النسخة للإصدار الذي فيه الحسابات** (branch ‏`firebase`). لا تنشرها قبل ذلك الإصدار: النسخة المنشورة في المتجر بلا حسابات.
>
> قبل النشر: أضف بريد التواصل في القسم الأخير (فارغ الآن)، وانشر هذه الصفحة على رابط عام (مثلاً GitHub Pages أو Google Sites)، ثم ضع الرابط في Play Console.
>
> **لا تشمل هذه النسخة الذكاء الاصطناعي ولا الاشتراك:** الاثنان مكتوبان في الكود ومطفيان (`lib/app_features.dart`). قبل تشغيل أيّ منهما تُحدَّث هذه الصفحة.

يحترم تطبيق Deutsch Master («التطبيق») خصوصيتك. توضّح هذه الصفحة البيانات التي يستعملها التطبيق، وأين تُحفظ، ولماذا.

## 1. الحساب (اختياري)

- الحساب اختياري. كل الدروس والامتحانات تعمل من غير حساب، ومن غير أن نعرف من أنت.
- إذا أنشأت حساباً، تحفظ خدمة Firebase Authentication من Google بريدك الإلكتروني، ومعرّفاً للحساب، وتاريخ إنشائه وآخر دخول، وعنوان IP عند الدخول للحماية من إساءة الاستعمال. كلمة السر تُحفظ مشفّرة ولا نراها.
- إذا دخلت بحساب Google، تصل إلى Firebase أيضاً بيانات ملفك الأساسية في Google (الاسم ورابط الصورة). لا يعرضها التطبيق ولا يستعملها.
- نستعمل بيانات الحساب للدخول وتأكيد بريدك واستعادة كلمة السر، والتقدّم المحفوظ لتجده على هواتفك، ونقاطك للترتيب الأسبوعي. لا نبيعها ولا نستعملها للإعلانات. قد تعالجها Google على خوادم خارج بلدك.
- إذا دخلت إلى حسابك، تُحفظ فيه نسخة من تقدّمك (البيانات المذكورة في القسم 2، ومنها نصوص الكتابة) في خدمة Cloud Firestore من Google، على خوادم في الاتحاد الأوروبي (باريس). لا يقرؤها من داخل التطبيق إلا صاحب الحساب، ما عدا ما يظهر في الترتيب (النقطة التالية).
- **الترتيب الأسبوعي:** عندما تؤكّد بريدك، تظهر نقاطك هذا الأسبوع في «ترتيب الشرف» برقم يعطيه التطبيق مثل «طالب 4821»، لا باسم. يرى الترتيب كل من يستعمل التطبيق، حتى من غير حساب. لا يظهر فيه بريدك أبداً ولا اسمك في Google.
- نحفظ للترتيب: نقاط كل يوم من الأسبوع، ومعرّف الحساب (رمز لا يدلّ على اسمك). يبدأ الترتيب من جديد كل يوم اثنين، وتُحذف نقاط الأسبوع السابق عندما تكسب أوّل نقاط في أسبوع جديد.
- يمكنك إيقاف ظهورك في أي وقت من شاشة الترتيب («إظهاري في الترتيب»)، فتُحذف نقاطك منه. وحذف الحساب يحذفها أيضاً.
- **المعارك (اختيارية):** إذا لعبت معركة ضدّ طالب آخر، نحفظ في الخادم معرّف حسابك ونقاطك وعدد إجاباتك الصحيحة ووقتك فيها. يراك خصمك برقم مثل «طالب 4821» مع نقاطك. في المعركة العشوائية يمكن أن تُعرض نقاطك على طلبة آخرين كنتيجة مسجّلة. إجاباتك نفسها لا يقرؤها غيرك، ونحفظ إجابات آخر معركة فقط. لا توجد رسائل بين الطلبة. تُحذف المعركة عندما يفتح أحد الطرفين شاشة المعارك بعد مرور 30 يوماً عليها، وحذف الحساب يزيل معرّفك من كل المعارك.
- يمكنك حذف حسابك في أي وقت من «حسابي» ← «الحساب» ← «حذف الحساب»، أو بطلب على بريد التواصل في القسم الأخير إذا لم يعد التطبيق عندك.
- لا يحتوي التطبيق على إعلانات، ولا على أدوات تحليل أو تتبّع.

## 2. تقدّمك في التعلّم

يحفظ التطبيق على هاتفك، داخل مساحة التطبيق الخاصة:

- تقدّمك في الدروس والاختبارات والامتحانات ونتائجها.
- الكلمات التي تراجعها ومواعيد مراجعتها.
- خطة الدراسة التي اخترتها (الهدف، والوقت اليومي، وأيام الدراسة ووقتها).
- نقاط XP والسلسلة والشارات ودفتر الأخطاء.
- النصوص التي تكتبها في تمارين الكتابة، ولغة الشرح التي اخترتها.

من غير حساب، لا تخرج هذه البيانات من هاتفك، وعند حذف التطبيق أو مسح بياناته من إعدادات الهاتف تُحذف كلها نهائياً. إذا دخلت إلى حسابك، تُحفظ نسخة منها فيه (القسم 1) حتى تحذف الحساب. حذف الحساب يحذف هذه النسخة، ويبقى التقدّم على هاتفك.

## 3. الميكروفون (النطق والقراءة بالصوت)

- يطلب التطبيق إذن الميكروفون فقط عندما تستعمل «تدرّب على النطق» أو تقرأ نصاً بصوتك أو تجيب بصوتك عن أسئلة المحادثة، أو تسجّل جوابك في قسم التحدّث من الامتحانات التدريبية.
- يُستعمل الصوت للتعرّف على الكلام الألماني ومقارنته بالنص المطلوب، أو كتابة جوابك على الشاشة في المحادثة (لا يُحفظ هذا الجواب). في قسم التحدّث يبقى تسجيلك في ذاكرة الهاتف المؤقّتة لتستمع إليه، ويُمحى عند الخروج من الامتحان. لا يحفظ التطبيق أي تسجيل صوتي، ولا يرسله إلينا.
- يتمّ التعرّف على الكلام عبر خدمة التعرّف على الكلام المثبّتة في هاتفك (على أغلب هواتف Android هي خدمة Google). قد تعالج هذه الخدمة الصوت على خوادمها حسب إعدادات هاتفك، وتخضع لسياسة خصوصية الجهة التي تقدّمها.
- يمكنك رفض الإذن أو سحبه في أي وقت من إعدادات الهاتف؛ يبقى التطبيق يعمل، وتُتجاوز خطوة القراءة بالصوت.

## 4. الإشعارات (التذكيرات)

- يطلب التطبيق إذن الإشعارات لتذكيرك بوقت الدراسة وبالمراجعة اليومية وبسلسلتك.
- تُجدول التذكيرات على هاتفك نفسه، حسب الأيام والوقت الذي تختاره. لا تُرسل من أي خادم.
- يمكنك إيقاف الإشعارات في أي وقت من «حسابي» في التطبيق أو من إعدادات الهاتف.

## 5. نطق الكلمات

يستعمل التطبيق محرّك تحويل النص إلى كلام الموجود في هاتفك لنطق الكلمات والنصوص الألمانية. النص المنطوق هو محتوى الدروس فقط.

## 6. الأطفال

التطبيق موجّه لمتعلّمي اللغة الألمانية من عمر 13 سنة فما فوق. لا يجمع أي بيانات شخصية من غير حساب، ولا ينبغي لمن هو أصغر من 13 سنة إنشاء حساب، ولا يظهر أحد في الترتيب من غير حساب.

## 7. التغييرات على هذه السياسة

إذا أُضيفت في المستقبل ميزات تحتاج إلى بيانات أخرى (مثل التصحيح بالذكاء الاصطناعي)، فستُحدَّث هذه الصفحة قبل ذلك، ويُذكر التغيير في وصف التحديث.

## 8. التواصل

لأي سؤال عن الخصوصية:

---

# Politique de confidentialité de Deutsch Master

Dernière mise à jour : 27 décembre 2026

> النسخة الفرنسية من السياسة نفسها. كل تعديل في العربية يُعدَّل هنا أيضاً، وفي `privacy.html` و`privacy_for_sites.txt`.

L’application Deutsch Master (« l’application ») respecte ta vie privée. Cette page explique quelles données l’application utilise, où elles sont enregistrées et pourquoi.

## 1. Le compte (facultatif)

- Le compte est facultatif. Toutes les leçons et tous les examens fonctionnent sans compte, et sans que nous sachions qui tu es.
- Si tu crées un compte, le service Firebase Authentication de Google enregistre ton adresse e-mail, un identifiant de compte, la date de création et de dernière connexion, ainsi que l’adresse IP au moment de la connexion, pour prévenir les abus. Le mot de passe est enregistré sous forme chiffrée et nous ne le voyons pas.
- Si tu te connectes avec un compte Google, Firebase reçoit aussi les données de base de ton profil Google (le nom et le lien de la photo). L’application ne les affiche pas et ne les utilise pas.
- Nous utilisons les données du compte pour la connexion, la confirmation de ton adresse e-mail et la récupération du mot de passe ; ta progression enregistrée, pour que tu la retrouves sur tes téléphones ; et tes points, pour le classement de la semaine. Nous ne les vendons pas et ne les utilisons pas pour la publicité. Google peut les traiter sur des serveurs situés hors de ton pays.
- Si tu es connecté à ton compte, une copie de ta progression (les données citées dans la partie 2, y compris tes textes écrits) y est enregistrée, dans le service Cloud Firestore de Google, sur des serveurs situés dans l’Union européenne (Paris). Dans l’application, seul le titulaire du compte peut la lire, sauf ce qui apparaît dans le classement (point suivant).
- **Le classement de la semaine :** quand tu as confirmé ton adresse e-mail, tes points de la semaine apparaissent dans le « Classement de la semaine » avec un numéro donné par l’application, par exemple « Élève 4821 », et non avec un nom. Toute personne qui utilise l’application voit le classement, même sans compte. Ton adresse e-mail et ton nom Google n’y apparaissent jamais.
- Pour le classement, nous enregistrons : les points de chaque jour de la semaine et l’identifiant du compte (un code qui ne révèle pas ton nom). Le classement recommence chaque lundi, et les points de la semaine précédente sont supprimés quand tu gagnes tes premiers points d’une nouvelle semaine.
- Tu peux cesser d’apparaître à tout moment depuis l’écran du classement (« M’afficher dans le classement ») : tes points en sont alors supprimés. La suppression du compte les supprime aussi.
- **Les duels (facultatifs) :** si tu joues un duel contre un autre élève, nous enregistrons sur le serveur l’identifiant de ton compte, tes points, le nombre de tes bonnes réponses et ton temps. Ton adversaire te voit avec un numéro, par exemple « Élève 4821 », et tes points. Dans un duel au hasard, tes points peuvent être montrés à d’autres élèves comme score enregistré. Personne d’autre ne peut lire tes réponses, et nous ne gardons que les réponses de ton dernier duel. Il n’y a pas de messages entre élèves. Un duel est supprimé quand l’un des deux joueurs ouvre l’écran des duels plus de 30 jours après, et la suppression du compte retire ton identifiant de tous les duels.
- Tu peux supprimer ton compte à tout moment depuis « Mon compte » → « Compte » → « Supprimer le compte », ou en écrivant à l’adresse de contact de la dernière partie si tu n’as plus l’application.
- L’application ne contient ni publicité, ni outils d’analyse ou de suivi.

## 2. Ta progression

L’application enregistre sur ton téléphone, dans son espace privé :

- ta progression dans les leçons, les tests et les examens, et tes résultats ;
- les mots que tu révises et les dates de révision ;
- le plan d’étude que tu as choisi (l’objectif, le temps par jour, les jours et l’heure) ;
- les points XP, la série, les badges et le cahier d’erreurs ;
- les textes que tu écris dans les exercices d’écriture, et la langue d’explication choisie.

Sans compte, ces données ne quittent pas ton téléphone ; si tu supprimes l’application ou si tu effaces ses données dans les réglages du téléphone, elles sont toutes supprimées définitivement. Si tu es connecté à ton compte, une copie y est enregistrée (partie 1) jusqu’à ce que tu supprimes le compte. La suppression du compte supprime cette copie ; ta progression reste sur ton téléphone.

## 3. Le micro (prononciation et lecture à voix haute)

- L’application demande l’accès au micro seulement quand tu utilises « S’entraîner à la prononciation », quand tu lis un texte à voix haute ou quand tu réponds à voix haute aux questions de conversation, ou quand tu enregistres ta réponse dans la partie orale des examens d’entraînement.
- Le son sert à reconnaître l’allemand parlé et à le comparer au texte demandé, ou à écrire ta réponse à l’écran dans les conversations (cette réponse n’est pas enregistrée). Dans la partie orale, ton enregistrement reste dans la mémoire temporaire du téléphone pour que tu puisses l’écouter ; il est effacé quand tu quittes l’examen. L’application ne garde aucun enregistrement audio et ne nous en envoie aucun.
- La reconnaissance vocale passe par le service installé sur ton téléphone (sur la plupart des téléphones Android, celui de Google). Selon les réglages de ton téléphone, ce service peut traiter le son sur ses serveurs ; il est soumis à la politique de confidentialité de son fournisseur.
- Tu peux refuser ou retirer cette autorisation à tout moment dans les réglages du téléphone : l’application continue de fonctionner, et l’étape de lecture à voix haute est passée.

## 4. Les notifications (rappels)

- L’application demande l’autorisation d’envoyer des notifications pour te rappeler l’heure d’étude, la révision du jour et ta série.
- Les rappels sont programmés sur ton téléphone, selon les jours et l’heure que tu choisis. Aucun serveur ne les envoie.
- Tu peux désactiver les notifications à tout moment depuis « Mon compte » dans l’application ou dans les réglages du téléphone.

## 5. La prononciation des mots

L’application utilise la synthèse vocale de ton téléphone pour prononcer les mots et les textes allemands. Le texte prononcé est uniquement celui des leçons.

## 6. Les enfants

L’application s’adresse aux personnes qui apprennent l’allemand à partir de 13 ans. Sans compte, elle ne collecte aucune donnée personnelle ; les moins de 13 ans ne doivent pas créer de compte, et personne n’apparaît dans le classement sans compte.

## 7. Modifications de cette politique

Si de nouvelles fonctions nécessitent un jour d’autres données (par exemple la correction par intelligence artificielle), cette page sera mise à jour avant leur lancement, et le changement sera mentionné dans la description de la mise à jour.

## 8. Contact

Pour toute question sur la confidentialité :

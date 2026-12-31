// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Deutsch Master';

  @override
  String get languageTitle => 'Langue des explications';

  @override
  String get languageQuestion =>
      'Dans quelle langue veux-tu les explications ?';

  @override
  String get languageNote =>
      'Tu apprends toujours l’allemand. Tu pourras changer la langue des explications plus tard dans « Mon compte ».';

  @override
  String get languageChange => 'Changer';

  @override
  String get languageInTranslation => 'Traduction en cours (mode développeur)';

  @override
  String countQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '$count question',
    );
    return '$_temp0';
  }

  @override
  String countQuestionsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '$count question',
    );
    return '$_temp0';
  }

  @override
  String countMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String countSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String countPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '$count point',
    );
    return '$_temp0';
  }

  @override
  String countWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '$count mot',
    );
    return '$_temp0';
  }

  @override
  String countWordsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '$count mot',
    );
    return '$_temp0';
  }

  @override
  String countCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      one: '$count carte',
    );
    return '$_temp0';
  }

  @override
  String countTextsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textes',
      one: '$count texte',
    );
    return '$_temp0';
  }

  @override
  String countLessonsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leçons',
      one: '$count leçon',
    );
    return '$_temp0';
  }

  @override
  String countExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '$count exercice',
    );
    return '$_temp0';
  }

  @override
  String countAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count essais',
      one: '$count essai',
    );
    return '$_temp0';
  }

  @override
  String countAttemptsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count essais',
      one: '$count essai',
    );
    return '$_temp0';
  }

  @override
  String countDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String countWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
    );
    return '$_temp0';
  }

  @override
  String countTimesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '$count fois',
    );
    return '$_temp0';
  }

  @override
  String countTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '$count tâche',
    );
    return '$_temp0';
  }

  @override
  String countWritingTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches d’écriture',
      one: '$count tâche d’écriture',
    );
    return '$_temp0';
  }

  @override
  String countReadyExamsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count examens disponibles',
      one: '$count examen disponible',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours d’affilée',
      one: '$count jour d’affilée',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours d’affilée',
      one: 'jour d’affilée',
    );
    return '$_temp0';
  }

  @override
  String countCorrectAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonnes réponses',
      one: '$count bonne réponse',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Accueil';

  @override
  String get navLearn => 'Apprendre';

  @override
  String get navExams => 'Examens';

  @override
  String get navProgress => 'Progrès';

  @override
  String get homeGreeting => 'Bonjour !';

  @override
  String homeGreetingNamed(String name) {
    return 'Bonjour $name !';
  }

  @override
  String get dailyGoalTitle => 'Objectif du jour';

  @override
  String dailyGoalPlan(String minutes) {
    return 'Ton plan : $minutes par jour';
  }

  @override
  String get dailyGoalLesson => 'Terminer une leçon';

  @override
  String get dailyGoalReview => 'Réviser les cartes de vocabulaire';

  @override
  String get dailyGoalTask =>
      'Faire une lecture, une écoute, une conversation ou un écrit';

  @override
  String get dailyGoalAllDone => 'Bravo ! Objectif du jour atteint.';

  @override
  String get dailyGoalItemDone => 'Fait';

  @override
  String get dailyGoalItemOpen => 'Pas encore fait';

  @override
  String get homeVocabularyTitle => 'Vocabulaire du jour';

  @override
  String get homeVocabularyEmpty =>
      'Tes mots apparaissent ici après ton premier test de vocabulaire réussi.';

  @override
  String get homeVocabularyStart => 'Commencer la révision';

  @override
  String get homeRecommendedTitle => 'Exercices conseillés';

  @override
  String homeRecommendedSubtitle(String level) {
    return 'Parmi les tâches du jour de ton niveau $level';
  }

  @override
  String get navProfile => 'Mon compte';

  @override
  String journeyStageOf(int number, int total) {
    return 'Étape $number sur $total';
  }

  @override
  String get journeyDream => 'Le rêve';

  @override
  String get journeyDreamBody =>
      'Ta valise et ton passeport sont prêts : le voyage commence chez toi.';

  @override
  String get journeyTravel => 'Le voyage';

  @override
  String get journeyTravelBody =>
      'De l’aéroport à l’avion, puis l’arrivée à Francfort.';

  @override
  String get journeyFirstDays => 'Les premiers jours';

  @override
  String get journeyFirstDaysBody =>
      'Un nouveau logement, le supermarché, le train : la vie quotidienne commence.';

  @override
  String get journeyWork => 'Le travail ou la formation';

  @override
  String get journeyWorkBody =>
      'L’entretien, la formation professionnelle et les nouveaux collègues.';

  @override
  String get journeyUniversity => 'L’université et les amis';

  @override
  String get journeyUniversityBody =>
      'Les cours, la bibliothèque et de longues discussions entre amis.';

  @override
  String get journeyArrival => 'L’arrivée';

  @override
  String get journeyArrivalBody =>
      'La porte de Brandebourg est devant toi, la réussite est proche.';

  @override
  String get journeyShowAll => 'Voir tout le voyage';

  @override
  String get journeyShowLess => 'Voir seulement l’étape actuelle';

  @override
  String journeyExams(String level) {
    return 'Examens $level';
  }

  @override
  String get journeyDestination => 'Berlin : la fin du voyage';

  @override
  String journeyDestinationBody(String level) {
    return 'Tu y arrives après avoir réussi le niveau $level.';
  }

  @override
  String arrivalPassed(String level) {
    return 'Tu as réussi tous les examens $level !';
  }

  @override
  String arrivalNewStage(String stage) {
    return 'Nouvelle étape atteinte : $stage';
  }

  @override
  String get arrivalEndTitle => 'Bienvenue à Berlin !';

  @override
  String get arrivalEndBody =>
      'De la première lettre au dernier niveau : tu as fait tout le voyage.';

  @override
  String cheerDreamLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un pas de plus vers l’Allemagne !',
      '1': 'Une nouvelle leçon dans ta valise.',
      '2': 'Ton rêve se rapproche, leçon après leçon.',
      '3': 'Tout grand voyage commence ainsi : par une petite leçon.',
      '4': 'Ton passeport linguistique commence à se remplir.',
      '5': 'De chez toi jusqu’en Allemagne, la route est ouverte.',
      'other': 'Quel beau départ ! Le voyage mérite cet effort.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Bravo ! Un mot de plus dans ta valise.',
      '1': 'Belle réponse, le rêve devient plus net.',
      '2': 'Excellent ! Tu prépares bien ton voyage.',
      '3': 'Bon début, continue comme ça.',
      '4': 'Ta valise se remplit de mots allemands.',
      '5': 'Super ! L’Allemagne est plus proche que tu ne crois.',
      'other': 'Exact ! Un petit pas, un grand effet.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Encore un jour d’apprentissage, et le rêve grandit.',
      '1': 'La régularité est le meilleur bagage.',
      'other': 'Chaque jour d’étude rapproche le départ.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Réussi ! Un nouveau tampon dans ton passeport.',
      '1': 'Examen réussi, le billet d’avion se rapproche.',
      '2': 'Tu as prouvé que le rêve est un vrai projet.',
      'other': 'Un résultat qui t’ouvre les portes de l’aéroport.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Ton avion décolle vers une nouvelle leçon !',
      '1': 'Francfort se rapproche à chaque leçon.',
      '2': 'Tu as passé une porte de plus à l’aéroport.',
      '3': 'Un vol tranquille et une leçon réussie.',
      '4': 'Ta place est réservée pour la prochaine leçon.',
      '5': 'Par le hublot, l’Allemagne paraît plus proche.',
      'other': 'Encore une leçon, et l’atterrissage approche.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Bonne réponse, le vol continue.',
      '1': 'Excellent ! Tu voles haut aujourd’hui.',
      '2': 'Bravo ! Bientôt tu comprendras les annonces de l’aéroport.',
      '3': 'Exact ! Aucune turbulence sur ce vol.',
      '4': 'Super ! Ta carte d’embarquement est en main.',
      '5': 'Ton allemand prend de l’altitude.',
      'other': 'Bien répondu, garde le cap.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un jour de plus à bord, sans retard.',
      '1': 'Ton vol est régulier chaque jour, bravo !',
      'other': 'C’est la régularité qui mène l’avion à destination.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Atterrissage réussi ! Tu as passé l’examen.',
      '1': 'Tampon d’entrée sur ton passeport : réussi.',
      '2': 'Réussi, et les lumières de Francfort apparaissent.',
      'other': 'Un examen derrière toi, une nouvelle ville devant toi.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Une leçon de plus, et le quartier devient familier.',
      '1': 'Un pas de plus dans ta nouvelle vie.',
      '2': 'Une nouvelle leçon accrochée au mur de ton logement.',
      '3': 'Prochain train : la leçon suivante !',
      '4': 'Tu connais maintenant le chemin.',
      '5': 'Ton nouveau logement se remplit d’allemand.',
      'other': 'Encore une gare atteinte à l’heure.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Bravo ! Mets-la dans ton panier.',
      '1': 'Exact ! C’est ainsi qu’on parle aux voisins.',
      '2': 'Excellent ! Tu ne te perdras pas à la gare.',
      '3': 'Bonne réponse, faire les courses devient plus facile.',
      '4': 'Super ! La vie quotidienne en allemand te va bien.',
      '5': 'Une réponse précise comme un horaire de train.',
      'other': 'Une nouvelle clé pour ton nouveau logement.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un jour de plus, et la ville te connaît mieux.',
      '1': 'Une belle habitude, comme le pain du matin.',
      'other': 'Chaque jour à l’heure, comme le train.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Réussi ! Tu fais partie du quartier.',
      '1': 'Cet examen réussi mérite un dîner dans ton nouveau logement.',
      '2': 'Le train de la réussite est arrivé dans ta gare.',
      'other': 'Examen réussi : tes premiers jours sont une réussite.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Une nouvelle ligne dans ton CV.',
      '1': 'Une leçon de plus, et l’entretien devient plus facile.',
      '2': 'Une compétence que tout employeur apprécie.',
      '3': 'Mission du jour accomplie avec soin.',
      '4': 'Un nouveau pas professionnel vers ton objectif.',
      '5': 'Tes nouveaux collègues remarqueront tes progrès.',
      'other': 'Une bonne formation commence par une leçon comme celle-ci.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Une réponse de pro, bravo !',
      '1': 'Exact ! Voilà comment faire bonne impression.',
      '2': 'Excellent ! Ta réponse est prête pour l’entretien.',
      '3': 'Du travail soigné, garde cette concentration.',
      '4': 'Super ! Ton expérience grandit chaque jour.',
      '5': 'Un nouvel outil dans ta mallette.',
      'other': 'Une réponse claire que tous les collègues comprennent.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Une assiduité qui plaît à tout employeur.',
      '1': 'Encore un jour de sérieux, et les résultats se voient.',
      'other': 'La discipline est ton meilleur diplôme.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Réussi ! Le contrat est prêt à être signé.',
      '1': 'Un résultat à présenter avec fierté à chaque entretien.',
      '2': 'Période d’essai réussie.',
      'other': 'Examen réussi, promotion méritée.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Encore un cours compris jusqu’au bout.',
      '1': 'Un nouveau livre dans ta bibliothèque.',
      '2': 'Une leçon de plus, et des discussions plus profondes entre amis.',
      '3': 'Tes notes sont excellentes, le semestre avance bien.',
      '4': 'Un pas de plus vers la remise des diplômes.',
      '5': 'Ta place dans l’amphithéâtre est réservée.',
      'other': 'Une nouvelle idée à débattre en allemand.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un bon argument et une bonne réponse.',
      '1': 'Excellent ! Cette réponse ferait sourire ton professeur.',
      '2': 'Exact ! Débats avec tes amis en toute confiance.',
      '3': 'Bravo ! Une remarque qui mérite d’être notée.',
      '4': 'Super ! Tu penses maintenant en allemand.',
      '5': 'Une réponse de niveau universitaire.',
      'other': 'De la précision dans la pensée et dans la langue.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Aujourd’hui encore, présence parfaite.',
      '1': 'Réviser chaque jour, le secret de la réussite.',
      'other': 'Encore un jour à la bibliothèque, et le savoir grandit.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Réussi ! Tes amis fêtent ça avec toi.',
      '1': 'Une belle note dans ton relevé universitaire.',
      '2': 'Examen réussi, la toque de diplômé se rapproche.',
      'other': 'Un résultat à la hauteur de ton travail.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un nouveau pas vers Berlin !',
      '1': 'La porte de Brandebourg se dessine à l’horizon.',
      '2': 'Encore une leçon qui te rapproche de la ligne d’arrivée.',
      '3': 'Ton allemand est digne de la capitale.',
      '4': 'Les derniers mètres sont les plus beaux du voyage.',
      '5': 'Du rêve à Berlin : tu y es presque.',
      'other': 'Une nouvelle lumière sur le chemin de la réussite.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Une réponse de haut niveau, bravo !',
      '1': 'Excellent ! Une expression précise et naturelle.',
      '2': 'Exact ! Aucun détail ne t’échappe.',
      '3': 'Super ! Tu maîtrises les nuances les plus fines.',
      '4': 'Berlin applaudit cette réponse.',
      '5': 'La touche finale d’une langue maîtrisée.',
      'other': 'À ce niveau, tu passes la porte en toute confiance.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Un jour de plus, la ligne d’arrivée est plus proche.',
      '1': 'La régularité te conduit jusqu’aux portes de Berlin.',
      'other': 'Ne t’arrête pas maintenant, la vue est magnifique d’ici.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Réussi ! Les lumières illuminent le ciel de Berlin.',
      '1': 'Un examen exigeant, une réussite méritée.',
      '2': 'Un pas assuré sous la porte de Brandebourg.',
      'other': 'La fin du voyage approche, avec un très beau résultat.',
    });
    return '$_temp0';
  }

  @override
  String get introTunisia => 'Tunisie';

  @override
  String get introGermany => 'Allemagne';

  @override
  String get introSkip => 'Passer';

  @override
  String get soundTitle => 'Sons de récompense';

  @override
  String get soundSubtitle =>
      'Un court signal quand tu gagnes des points ou un duel.';

  @override
  String get introTitle => 'Lancer l’intro à l’ouverture';

  @override
  String get introSubtitle =>
      'Une courte vidéo sans son à chaque ouverture de l’application.';

  @override
  String get homeLevelMapTitle => 'La carte du voyage';

  @override
  String get homeLevelMapSubtitle => 'Du rêve à Berlin, étape par étape';

  @override
  String get speakFailed => 'Impossible de lire le son sur ce téléphone.';

  @override
  String get speakListen => 'Écouter';

  @override
  String get locked => 'Verrouillé';

  @override
  String get levelUnlocksAfterPrevious =>
      'Se débloque après la réussite aux examens du niveau précédent';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get aboutOpen => 'Voir';

  @override
  String get aboutDescription => 'Apprends l’allemand du niveau A0 au C1.';

  @override
  String get aboutWatchIntro => 'Voir l’introduction';

  @override
  String get aboutImagesTitle => 'Images et licences';

  @override
  String get aboutFluentEmojiCredit =>
      'Images du vocabulaire : Fluent Emoji © Microsoft Corporation, sous licence MIT.';

  @override
  String get aboutLicenses => 'Textes des licences';

  @override
  String get aboutContactTitle => 'Contact';

  @override
  String get aboutContactText =>
      'Une question, un problème ou une remarque ? Écris-nous à :';

  @override
  String get aboutContactCopy => 'Copier l’adresse';

  @override
  String get aboutContactCopied => 'Adresse e-mail copiée.';

  @override
  String get continueTitle => 'Reprendre là où tu en étais';

  @override
  String get continueExamReady =>
      'Tu as terminé toutes les leçons du niveau. Le prochain examen de niveau est prêt :';

  @override
  String get continueStartExam => 'Commencer l’examen';

  @override
  String get continueAllDone =>
      'Bravo ! Tu as terminé toutes les leçons disponibles. De nouvelles leçons arrivent bientôt.';

  @override
  String get continueReview => 'Révision avant l’examen de niveau';

  @override
  String get continueReviewBreak => 'Révision après ton absence';

  @override
  String continueLesson(int number, String title) {
    return 'Leçon $number : $title';
  }

  @override
  String continueProgress(int done, String total) {
    return '$done sur $total terminées';
  }

  @override
  String get continueAction => 'Continuer';

  @override
  String get continueTomorrow =>
      'Tu as terminé deux nouvelles leçons aujourd’hui, c’est la limite quotidienne. Cette leçon se débloque demain ; d’ici là, révise tes mots dans « Apprendre ».';

  @override
  String get speechNoPermission =>
      'Tu n’as pas autorisé le micro. Ouvre les réglages du téléphone, puis Applications, puis cette application, puis Autorisations, autorise le micro et réessaie.';

  @override
  String speechNoService(String google, String play) {
    return 'Ce téléphone n’a pas de service de reconnaissance vocale. Installe ou mets à jour l’application $google depuis le $play, puis réessaie.';
  }

  @override
  String speechNoGerman(String google, String deutsch) {
    return 'L’allemand n’est pas installé dans le service de reconnaissance vocale. Ouvre les réglages de l’application $google, puis Voix, ajoute l’allemand ($deutsch) et réessaie.';
  }

  @override
  String speechServiceNoResponse(String google) {
    return 'Le service de reconnaissance vocale ne répond pas sur ce téléphone. Vérifie que l’application $google est installée et à jour, et que tu es connecté à Internet, puis réessaie.';
  }

  @override
  String speechNoSound(String wait) {
    return 'Aucun son n’est arrivé en $wait. Parle clairement, près du micro, vérifie ta connexion Internet et réessaie.';
  }

  @override
  String get speechRetry => 'Réessayer';

  @override
  String countSecondsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get back => 'Retour';

  @override
  String get save => 'Enregistrer';

  @override
  String get next => 'Suivant';

  @override
  String stepOf(int step, int total) {
    return '$step sur $total';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get goalStudy => 'Les études';

  @override
  String get goalWork => 'Le travail';

  @override
  String get goalExam => 'Un examen de langue';

  @override
  String get goalTravel => 'Les voyages';

  @override
  String get goalLearning => 'Juste pour apprendre';

  @override
  String goalStudyIn(String country) {
    return 'Étudier en $country';
  }

  @override
  String goalExamFormat(String format) {
    return 'Examen $format';
  }

  @override
  String get countryGermany => 'Allemagne';

  @override
  String get countryAustria => 'Autriche';

  @override
  String get countrySwitzerland => 'Suisse';

  @override
  String get weekdayMonday => 'lundi';

  @override
  String get weekdayTuesday => 'mardi';

  @override
  String get weekdayWednesday => 'mercredi';

  @override
  String get weekdayThursday => 'jeudi';

  @override
  String get weekdayFriday => 'vendredi';

  @override
  String get weekdaySaturday => 'samedi';

  @override
  String get weekdaySunday => 'dimanche';

  @override
  String get planTitle => 'Mes objectifs et mon temps';

  @override
  String get planEmpty => 'Tu n’as pas encore défini tes objectifs.';

  @override
  String planGoalLine(String goal) {
    return 'Objectif : $goal';
  }

  @override
  String planMinutesLine(String minutes) {
    return 'Chaque jour : $minutes';
  }

  @override
  String planDaysLine(String days) {
    return 'Jours : $days';
  }

  @override
  String planTimeLine(String time) {
    return 'Heure : $time';
  }

  @override
  String get planEdit => 'Modifier';

  @override
  String get onboardingTitle => 'Bienvenue';

  @override
  String onboardingStep(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Bienvenue sur Deutsch Master !';

  @override
  String onboardingWelcomeBody(String level) {
    return 'Ici, tu apprends l’allemand pas à pas, de zéro jusqu’au $level : des leçons courtes, du vocabulaire avec le son, des textes à lire et des examens.';
  }

  @override
  String get onboardingWelcomeNote =>
      'Réponds à quelques questions pour que nous préparions ton plan.';

  @override
  String get nameLabel => 'Ton prénom (facultatif)';

  @override
  String get nameNote => 'Seulement pour te saluer. Il reste sur ce téléphone.';

  @override
  String get nameTitle => 'Mon prénom';

  @override
  String get nameEmpty => 'Tu n’as pas écrit de prénom.';

  @override
  String get accountOr => 'ou';

  @override
  String get accountHaveProgress => 'J’ai déjà un compte';

  @override
  String get accountRestored => 'Ta progression est de retour.';

  @override
  String get accountNoProgress =>
      'Aucune progression enregistrée dans ce compte. Reviens en arrière et continue les étapes.';

  @override
  String get nameEdit => 'Modifier le prénom';

  @override
  String get onboardingGoalQuestion => 'Pourquoi apprends-tu l’allemand ?';

  @override
  String get onboardingMinutesQuestion =>
      'Combien de minutes veux-tu apprendre chaque jour ?';

  @override
  String get minutesLight => 'Léger';

  @override
  String get minutesMedium => 'Moyen';

  @override
  String get minutesSerious => 'Sérieux';

  @override
  String get minutesIntense => 'Intensif';

  @override
  String get onboardingScheduleQuestion => 'Quand apprends-tu ?';

  @override
  String get onboardingScheduleNote =>
      'Choisis tes jours et ton heure d’étude. Nous te le rappellerons ces jours-là, à cette heure-là.';

  @override
  String get onboardingPickDay => 'Choisis au moins un jour.';

  @override
  String get onboardingStudyTime => 'Heure d’étude';

  @override
  String get onboardingStartNote =>
      'Tu pourras changer tes objectifs et ton temps plus tard dans « Mon compte ».';

  @override
  String get skillGrammar => 'Grammaire';

  @override
  String get skillVocabulary => 'Vocabulaire';

  @override
  String get skillReading => 'Lecture';

  @override
  String get skillListening => 'Écoute';

  @override
  String get badgeFirstLessonTitle => 'Première leçon';

  @override
  String get badgeFirstLessonDescription => 'Tu as terminé ta première leçon.';

  @override
  String get badgeStreak7Title => 'Une semaine d’affilée';

  @override
  String get badgeStreak7Description => 'Tu as appris 7 jours d’affilée.';

  @override
  String get badgeStreak30Title => 'Un mois d’affilée';

  @override
  String get badgeStreak30Description => 'Tu as appris 30 jours d’affilée.';

  @override
  String get badgeWords100Title => '100 mots';

  @override
  String get badgeWords100Description => 'Tu as appris 100 mots.';

  @override
  String get badgeWords500Title => '500 mots';

  @override
  String get badgeWords500Description => 'Tu as appris 500 mots.';

  @override
  String get badgeFirstReadingTitle => 'Premier texte';

  @override
  String get badgeFirstReadingDescription =>
      'Tu as lu et réussi ton premier texte.';

  @override
  String badgeLevelTitle(String level) {
    return 'Niveau $level';
  }

  @override
  String badgeLevelDescription(String level) {
    return 'Tu as réussi le niveau $level.';
  }

  @override
  String get reminderStudyTitle => 'C’est l’heure de l’allemand';

  @override
  String get reminderLaterTitle => 'Tu n’as pas encore appris aujourd’hui';

  @override
  String reminderLaterBody(String waiting) {
    return 'Il est encore temps. $waiting';
  }

  @override
  String get reminderStreakTitle => 'Ta série continue';

  @override
  String reminderStreakBody(String days, String waiting) {
    return 'Tu as appris $days. $waiting Quelques minutes suffisent pour continuer.';
  }

  @override
  String get reminderStudyTitle2 => 'Ton rendez-vous avec l’allemand';

  @override
  String reminderStudyBody2(String waiting) {
    return 'Quelques minutes suffisent aujourd’hui. $waiting';
  }

  @override
  String get reminderStudyTitle3 => 'Un petit pas chaque jour';

  @override
  String reminderStudyBody3(String waiting) {
    return '$waiting Commence maintenant, même par un seul exercice.';
  }

  @override
  String get reminderStudyTitle4 => 'On s’y met ?';

  @override
  String reminderStudyBody4(String waiting) {
    return 'C’est ton heure d’étude. $waiting';
  }

  @override
  String get reminderStudyTitle5 => 'L’allemand t’attend';

  @override
  String reminderStudyBody5(String waiting) {
    return 'Reprends là où tu en étais. $waiting';
  }

  @override
  String get reminderStudyTitle6 => 'Peu de minutes, grand effet';

  @override
  String reminderStudyBody6(String waiting) {
    return '$waiting La répétition est la clé d’une langue.';
  }

  @override
  String get reminderStudyTitle7 => 'Rapproche-toi de ton but';

  @override
  String reminderStudyBody7(String waiting) {
    return 'Chaque leçon te rapproche de ton but. $waiting';
  }

  @override
  String get reminderLaterTitle2 => 'Ta journée n’est pas finie';

  @override
  String reminderLaterBody2(String waiting) {
    return '$waiting Quelques minutes suffisent.';
  }

  @override
  String get reminderLaterTitle3 => 'Et l’allemand aujourd’hui ?';

  @override
  String reminderLaterBody3(String waiting) {
    return 'Pas de souci, commence maintenant. $waiting';
  }

  @override
  String get reminderLaterTitle4 => 'Une deuxième chance aujourd’hui';

  @override
  String reminderLaterBody4(String waiting) {
    return '$waiting Un seul exercice vaut mieux que rien.';
  }

  @override
  String get reminderLaterTitle5 => 'Une pause en allemand ?';

  @override
  String reminderLaterBody5(String waiting) {
    return 'Prends un moment pour apprendre un peu. $waiting';
  }

  @override
  String get reminderStreakTitle2 => 'Une belle série, continue';

  @override
  String reminderStreakBody2(String days, String waiting) {
    return 'Tu as appris $days. Un seul exercice suffit aujourd’hui. $waiting';
  }

  @override
  String get reminderStreakTitle3 => 'Un jour de plus dans ta série';

  @override
  String reminderStreakBody3(String days, String waiting) {
    return 'Tu as appris $days, bravo ! $waiting';
  }

  @override
  String get reminderStreakTitle4 => 'Ta série t’attend';

  @override
  String reminderStreakBody4(String days, String waiting) {
    return 'Tu as appris $days. Quelques minutes et ta série continue. $waiting';
  }

  @override
  String get reminderStreakTitle5 => 'Ajoute un jour à ta série';

  @override
  String reminderStreakBody5(String waiting, String days) {
    return '$waiting Tu as appris $days, et aujourd’hui peut en être un de plus.';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEnable => 'Activer les notifications';

  @override
  String get notificationsStudy => 'Rappel à l’heure d’étude';

  @override
  String get notificationsStreak => 'Alerte de série le soir';

  @override
  String get notificationsLimits =>
      'Trois notifications par jour au maximum, et rien entre 22 h et 8 h.';

  @override
  String notificationsShifted(String chosen, String time) {
    return 'Ton heure d’étude est $chosen : le rappel arrive donc à $time.';
  }

  @override
  String get notificationsNoPlan =>
      'Choisis tes jours et ton heure d’étude pour recevoir des rappels.';

  @override
  String get notificationsBlocked =>
      'Les notifications ne sont pas autorisées sur ton téléphone.';

  @override
  String get notificationsAllow => 'Autoriser les notifications';

  @override
  String get notificationsOpenSettings => 'Ouvrir les réglages du téléphone';

  @override
  String get notificationsChangeTime => 'Changer les jours et l’heure';

  @override
  String get notificationsOfferTitle => 'On te rappelle ton heure d’étude ?';

  @override
  String get notificationsOfferBody =>
      'Tu reçois un court rappel les jours et à l’heure que tu as choisis. Tu peux l’arrêter quand tu veux dans « Mon compte ».';

  @override
  String get notificationsOfferAccept => 'Oui, rappelle-moi';

  @override
  String get notificationsOfferLater => 'Plus tard';

  @override
  String get reminderChannelName => 'Rappels d’étude';

  @override
  String get reminderChannelDescription =>
      'Un rappel à l’heure d’étude et quand ta série risque de s’arrêter';

  @override
  String waitingLesson(String lesson) {
    return 'La leçon « $lesson » t’attend.';
  }

  @override
  String waitingCards(String cards) {
    return 'Tu as $cards à réviser.';
  }

  @override
  String waitingMistakes(String questions) {
    return 'Ton carnet d’erreurs contient $questions à revoir.';
  }

  @override
  String get waitingAnything => 'Révise tes mots ou lis un texte.';

  @override
  String get streakStart => 'Commence ta série aujourd’hui';

  @override
  String get streakKeep => 'Apprends aujourd’hui pour la continuer';

  @override
  String xpToday(int cap, int total) {
    return 'Points XP aujourd’hui sur $cap\nTotal : $total';
  }

  @override
  String get weeklyTitle => 'Bilan de la semaine';

  @override
  String weeklyRange(String from, String to) {
    return 'Du $from au $to';
  }

  @override
  String get weeklyEmpty =>
      'Aucune activité cette semaine. Commence aujourd’hui !';

  @override
  String get weeklyLessons => 'Leçons terminées cette semaine';

  @override
  String get weeklyWords => 'Nouveaux mots cette semaine';

  @override
  String get weeklyXp => 'Points XP cette semaine';

  @override
  String get weeklyActiveDays => 'Jours d’apprentissage';

  @override
  String weeklyActiveDaysValue(int days, int total) {
    return '$days sur $total';
  }

  @override
  String weeklyWeakest(String skill, int percent) {
    return 'Compétence la plus faible : $skill ($percent %)';
  }

  @override
  String get suggestGrammar => 'Travaille tes erreurs de grammaire';

  @override
  String get suggestVocabulary => 'Révise les cartes de mots';

  @override
  String get suggestReading => 'Lis un texte';

  @override
  String get suggestListening => 'Entraîne ton écoute dans le carnet d’erreurs';

  @override
  String badgesTitle(int earned, int total) {
    return 'Badges ($earned sur $total)';
  }

  @override
  String badgeEarnedOn(String description, String date) {
    return '$description ($date)';
  }

  @override
  String get mistakesTitle => 'Carnet d’erreurs';

  @override
  String get mistakesNone => 'Aucune erreur pour l’instant';

  @override
  String mistakesToReview(String questions) {
    return '$questions à revoir';
  }

  @override
  String get mistakesEmpty =>
      'Aucune erreur pour l’instant. Chaque question ratée est notée ici jusqu’à ce que tu y répondes correctement deux jours différents.';

  @override
  String get mistakesRule =>
      'Une question sort du carnet après deux bonnes réponses, deux jours différents.';

  @override
  String mistakesPractice(int count) {
    return 'Travailler mes erreurs ($count)';
  }

  @override
  String get lessonFallback => 'Leçon';

  @override
  String mistakesLessonLine(String questions, int leaving) {
    return '$questions · $leaving bientôt sorties';
  }

  @override
  String get mistakesPracticeTitle => 'Exercices sur mes erreurs';

  @override
  String get finished => 'J’ai fini';

  @override
  String get mistakesBack => 'Retour au carnet';

  @override
  String mistakesSummary(int correct, int total) {
    return 'Tu as bien répondu à $correct sur $total.';
  }

  @override
  String get mistakesCleared =>
      'Les questions réussies deux jours différents sont sorties du carnet.';

  @override
  String questionOf(int number, int total) {
    return 'Question $number sur $total';
  }

  @override
  String levelCounts(int lessons, int totalLessons, int exams, int totalExams) {
    return 'Leçons $lessons/$totalLessons · Examens $exams/$totalExams';
  }

  @override
  String get lessonClose => 'Fermer la leçon';

  @override
  String lessonNumber(int number) {
    return 'Leçon $number';
  }

  @override
  String get lessonReviewBanner =>
      'Révision avant l’examen de niveau : refais l’explication, les exercices et le test de grammaire, puis les mots de la leçon et leur test.';

  @override
  String get lessonDoneBanner =>
      'Leçon terminée. Tu peux refaire n’importe quelle étape pour réviser.';

  @override
  String get lessonNext => 'Leçon suivante';

  @override
  String get lessonNextTomorrow =>
      'Tu as terminé deux nouvelles leçons aujourd’hui. La leçon suivante se débloque demain ; d’ici là, révise tes mots.';

  @override
  String get quizAfterGrammar =>
      'Se débloque après la réussite au test de grammaire';

  @override
  String get quizPassed => 'Réussi';

  @override
  String quizPassedBest(int percent) {
    return 'Réussi · meilleur score $percent %';
  }

  @override
  String attemptsLeft(int left, int total) {
    return 'Essais restants : $left sur $total';
  }

  @override
  String quizSupportFirst(int left, int total) {
    return 'Essais restants : $left sur $total · termine d’abord les exercices de soutien';
  }

  @override
  String get quizAfterGrammarStudy =>
      'Se débloque après l’explication et les exercices';

  @override
  String get quizAfterVocabularyStudy =>
      'Se débloque après les mots de la leçon et leurs exercices';

  @override
  String quizInfo(String questions, int percent, int left, int total) {
    return '$questions · réussite à $percent % · essais restants : $left sur $total';
  }

  @override
  String get lessonPartGrammar => '1. Grammaire';

  @override
  String lessonPartVocabulary(String words) {
    return '2. Vocabulaire ($words)';
  }

  @override
  String restudyGrammar(String attempts) {
    return 'Tu as utilisé tes trois essais. Refais l’explication et les exercices pour obtenir $attempts de plus.';
  }

  @override
  String restudyVocabulary(String attempts) {
    return 'Tu as utilisé tes trois essais. Refais les mots de la leçon pour obtenir $attempts de plus.';
  }

  @override
  String get stageGrammarStudy => 'Explication et exercices';

  @override
  String get stageVocabularyStudy => 'Mots de la leçon et exercices';

  @override
  String stageGrammarStudyInfo(String exercises) {
    return 'Explication et exemples, puis $exercises avec une correction après chaque réponse';
  }

  @override
  String get stageVocabularyStudyInfo =>
      'Les mots avec le son et un exemple, puis des exercices corrigés';

  @override
  String get wordMatchTitle => 'Associe les mots';

  @override
  String get wordMatchInfo => 'Exercice en plus, sans note';

  @override
  String get wordMatchPrompt => 'Associe chaque mot à son sens';

  @override
  String wordMatchRound(int round, int total) {
    return 'Tour $round sur $total';
  }

  @override
  String wordMatchDone(String words) {
    return 'Bravo ! Tu as associé $words à leur sens.';
  }

  @override
  String get wordMatchAgain => 'Rejouer';

  @override
  String get stageSupport => 'Exercices de soutien';

  @override
  String get stageSupportInfo =>
      'Sur ce que tu as raté, avant le prochain essai';

  @override
  String get grammarQuiz => 'Test de grammaire';

  @override
  String get vocabularyQuiz => 'Test de vocabulaire';

  @override
  String get close => 'Fermer';

  @override
  String quizHeader(String title, int number, int total) {
    return '$title · question $number sur $total';
  }

  @override
  String get quizStart => 'Commencer le test';

  @override
  String quizIntro(String questions, int percent, int needed, int total) {
    return '$questions, sans correction pendant le test.\nIl te faut au moins $percent % ($needed sur $total).';
  }

  @override
  String get backToLesson => 'Retour à la leçon';

  @override
  String get quizLessonDone => 'Bravo ! Leçon terminée.';

  @override
  String get quizGrammarPassed =>
      'Bravo ! Tu as réussi la grammaire. Passe maintenant au vocabulaire de la leçon.';

  @override
  String get quizVocabularyPassed => 'Bravo ! Tu as réussi le vocabulaire.';

  @override
  String quizFailedSupport(int percent, int left, String attempts) {
    return 'Il te faut au moins $percent %. Il te reste $left sur $attempts. Avant le prochain essai, fais les exercices de soutien sur ce que tu as raté.';
  }

  @override
  String quizRestudyGrammar(String attempts) {
    return 'Tu as utilisé tes trois essais. Refais l’explication et les exercices, et tu obtiendras $attempts de plus.';
  }

  @override
  String quizRestudyVocabulary(String attempts) {
    return 'Tu as utilisé tes trois essais. Refais les mots de la leçon et leurs exercices, et tu obtiendras $attempts de plus.';
  }

  @override
  String get quizRedoLesson => 'Refaire la leçon';

  @override
  String get quizRedoWords => 'Refaire les mots de la leçon';

  @override
  String get result => 'Résultat';

  @override
  String correctOf(String correct, int total) {
    return '$correct sur $total';
  }

  @override
  String get quizDailyLimit =>
      'Tu as terminé deux nouvelles leçons aujourd’hui, c’est la limite quotidienne. La leçon suivante se débloque demain.';

  @override
  String exerciseOf(int number, int total) {
    return 'Exercice · $number sur $total';
  }

  @override
  String get studyFinishGrammar => 'J’ai fini l’explication et les exercices';

  @override
  String get studyFinishVocabulary => 'J’ai fini les mots de la leçon';

  @override
  String get supportIntroGrammar =>
      'Avant le prochain essai, entraîne-toi sur les points que tu as ratés. Après chaque réponse, tu verras l’explication de la règle.';

  @override
  String get supportIntroVocabulary =>
      'Avant le prochain essai, entraîne-toi sur les mots que tu as ratés. Après chaque réponse, tu verras le sens et la règle.';

  @override
  String supportOf(int number, int total) {
    return 'Soutien · $number sur $total';
  }

  @override
  String get supportFinish => 'J’ai fini les exercices de soutien';

  @override
  String explanationOf(int number, int total) {
    return 'Explication · $number sur $total';
  }

  @override
  String get examples => 'Exemples';

  @override
  String get startExercises => 'Commencer les exercices';

  @override
  String lessonWords(String words) {
    return 'Mots de la leçon · $words';
  }

  @override
  String get start => 'Commencer';

  @override
  String get examplesIntro =>
      'Lis chaque phrase en allemand, puis regarde sa traduction.';

  @override
  String get wordsIntro =>
      'Écoute chaque mot, lis son sens et son exemple. Retiens les noms avec leur article et leur pluriel.';

  @override
  String wordPlural(String plural) {
    return 'Pluriel : $plural';
  }

  @override
  String get wordNoPlural => 'Généralement pas de pluriel';

  @override
  String get pronunciationPractice => 'S’entraîner à la prononciation';

  @override
  String pronunciationHint(String hint) {
    return 'Prononciation : $hint';
  }

  @override
  String get check => 'Vérifier';

  @override
  String get typeHere => 'Écris ici';

  @override
  String umlautHint(String letters, String replacements) {
    return 'Tu peux écrire $letters comme ceci : $replacements';
  }

  @override
  String get fillBlankPrompt => 'Complète le trou :';

  @override
  String get wordOrderPrompt =>
      'Remets les mots dans l’ordre pour former la phrase :';

  @override
  String get answerCorrect => 'Bonne réponse, bravo !';

  @override
  String get answerWrong => 'Mauvaise réponse';

  @override
  String get yourAnswer => 'Ta réponse :';

  @override
  String get correctAnswer => 'La bonne réponse :';

  @override
  String get why => 'Pourquoi ?';

  @override
  String get rule => 'La règle';

  @override
  String get proceed => 'Continuer';

  @override
  String get dailyReview => 'Révision du jour';

  @override
  String cardOf(int number, int total) {
    return 'Carte $number sur $total';
  }

  @override
  String get flipCard => 'Retourner la carte';

  @override
  String get forgot => 'J’avais oublié';

  @override
  String get remembered => 'Je m’en souvenais';

  @override
  String get reviewHint => 'Rappelle-toi le sens, puis retourne la carte.';

  @override
  String get reviewFinished => 'Révision terminée';

  @override
  String get reviewNoCards => 'Aucune carte à réviser aujourd’hui.';

  @override
  String reviewSummary(int remembered, String words) {
    return 'Tu te souvenais de $remembered sur $words.';
  }

  @override
  String reviewMastered(int mastered) {
    return 'Total des mots retenus : $mastered. Les mots oubliés reviennent demain, ceux dont tu te souvenais reviennent plus tard.';
  }

  @override
  String vocabularyTitle(String level) {
    return 'Vocabulaire $level';
  }

  @override
  String vocabularyMastered(int mastered, String words) {
    return '$mastered retenus sur $words';
  }

  @override
  String vocabularyLearned(String words) {
    return 'Tu as appris $words dans les leçons. Un mot compte comme retenu quand tu t’en souviens trois fois de suite en révision.';
  }

  @override
  String get noReviewToday => 'Pas de révision aujourd’hui';

  @override
  String dailyReviewCards(String cards) {
    return 'Révision du jour · $cards';
  }

  @override
  String get notStudiedYet => 'Pas encore étudié';

  @override
  String get mastered => 'Retenu';

  @override
  String get pronunciationListenOnly =>
      'Tu peux maintenant écouter le mot et le répéter à voix haute.';

  @override
  String get pronunciationStepWord => '1. Écoute le mot, puis prononce-le.';

  @override
  String get pronunciationStepSentence =>
      '2. Écoute la phrase d’exemple, puis prononce-la.';

  @override
  String get pronunciationNothingHeard =>
      'Je n’ai rien entendu. Approche-toi du micro et réessaie.';

  @override
  String pronunciationExcellent(int percent) {
    return 'Excellent ! Prononciation : $percent %.';
  }

  @override
  String pronunciationScore(int percent) {
    return 'Prononciation : $percent %. Les mots en rouge sont faux, les mots barrés n’ont pas été entendus.';
  }

  @override
  String pronunciationHeard(String heard) {
    return 'J’ai entendu : $heard';
  }

  @override
  String get pronunciationSpeak => 'Prononcer';

  @override
  String get pronunciationAgain => 'Recommencer';

  @override
  String get pronunciationToSentence => 'Passer à la phrase';

  @override
  String pronunciationSummary(int word, int sentence) {
    return 'Mot : $word % · Phrase : $sentence %';
  }

  @override
  String get pronunciationAllGood => 'Excellente prononciation !';

  @override
  String get pronunciationTryAgain =>
      'Écoute encore et répète clairement pour améliorer ton score.';

  @override
  String get pronunciationRestart => 'Recommencer depuis le début';

  @override
  String get devModeTitle => 'Mode développeur';

  @override
  String get devModeSubtitle =>
      'Ignore la limite de deux leçons par jour et débloque tous les examens d’entraînement.';

  @override
  String devCompleteTitle(String level) {
    return 'Terminer toutes les leçons de $level';
  }

  @override
  String get devCompleteSubtitle =>
      'Visible seulement dans la version debug ; enregistré comme une progression normale.';

  @override
  String get devComplete => 'Terminer';

  @override
  String get devPreviewTitle => 'Essayer le début comme nouvel élève';

  @override
  String get devPreviewSubtitle =>
      'Tous les écrans de départ. Ta progression et ton compte ne changent pas.';

  @override
  String get devPreviewStart => 'Essayer';

  @override
  String get devPreviewNote => 'Essai : rien n’est enregistré ni envoyé';

  @override
  String get devPreviewExit => 'Quitter';

  @override
  String get devComebackTitle => 'Essayer le test de retour';

  @override
  String get devComebackSubtitle =>
      'Comme si tu étais absent 7 ou 30 jours. Rien n’est enregistré.';

  @override
  String weekOf(int week, int total) {
    return 'Semaine $week sur $total';
  }

  @override
  String weekOver(int week, String weeks) {
    return 'Semaine $week · durée conseillée : $weeks';
  }

  @override
  String get dailyLimit => 'Deux nouvelles leçons par jour au maximum';

  @override
  String dailyLimitDone(int done) {
    return 'Deux nouvelles leçons par jour au maximum · aujourd’hui : $done';
  }

  @override
  String dailyReviewColon(String cards) {
    return 'Révision du jour : $cards';
  }

  @override
  String readingsPassed(int passed, String texts) {
    return '$passed réussis sur $texts';
  }

  @override
  String readingNext(String title) {
    return 'Texte suivant : $title';
  }

  @override
  String get readingsAfterLessons =>
      'Les textes se débloquent quand tu termines les leçons';

  @override
  String get readingNoneNew => 'Pas de nouveau texte pour l’instant';

  @override
  String levelUnlocksAfter(String level) {
    return 'Se débloque après la réussite aux examens du niveau $level';
  }

  @override
  String get levelExamsTitle => 'Examens de niveau';

  @override
  String get levelPassed => 'Niveau réussi';

  @override
  String levelExamsLocked(int done, int total) {
    return 'Verrouillés · termine d’abord toutes les leçons ($done/$total)';
  }

  @override
  String levelExamsRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
    String attempts,
  ) {
    return 'Un examen est réussi avec $examPercent % au total et $sectionPercent % dans chaque partie. Le niveau est réussi quand tous les examens sont réussis avec une moyenne d’au moins $averagePercent %. Chaque examen : $attempts.';
  }

  @override
  String get examsPassedLabel => 'Réussis';

  @override
  String get averageLabel => 'Moyenne';

  @override
  String get attemptsLeftLabel => 'Essais restants';

  @override
  String get examPassedEarlierVersion =>
      'Réussi (dans une version précédente de l’application)';

  @override
  String reviewFirst(String lessons) {
    return 'Révise d’abord : $lessons';
  }

  @override
  String examReady(int left, int total) {
    return 'Prêt · essais restants : $left sur $total';
  }

  @override
  String examLastAttempt(int percent, int left, int total) {
    return 'Dernier essai $percent % · essais restants : $left sur $total';
  }

  @override
  String get lessonReviewNeeded =>
      'Révision nécessaire pour l’examen de niveau';

  @override
  String get lessonCompleted => 'Terminée';

  @override
  String lessonCompletedScore(int percent) {
    return 'Terminée · $percent %';
  }

  @override
  String get lessonAvailable => 'Disponible';

  @override
  String get lessonTomorrow =>
      'Se débloque demain · deux nouvelles leçons par jour';

  @override
  String get lessonLocked => 'Verrouillée · termine la leçon précédente';

  @override
  String readingTitle(String level) {
    return 'Lecture $level';
  }

  @override
  String readingIntro(int quizPercent, int aloudPercent) {
    return 'Écoute et lis le texte, réponds aux questions de compréhension ($quizPercent % pour réussir), puis lis-le à voix haute ($aloudPercent % pour réussir). Un nouveau texte s’ouvre chaque jour, après la leçon qui le précède.';
  }

  @override
  String readingAfterLesson(int number) {
    return 'Se débloque après la leçon $number';
  }

  @override
  String get readAloudSkipped => 'Lecture à voix haute : passée';

  @override
  String readAloudPercent(int percent) {
    return 'Lecture à voix haute : $percent %';
  }

  @override
  String readingStatus(int quizPercent, String aloud) {
    return 'Compréhension : $quizPercent % · $aloud';
  }

  @override
  String get readingListenRead => 'Écoute et lis';

  @override
  String get readingToQuiz => 'Aux questions de compréhension';

  @override
  String get readingToAloud => 'À la lecture à voix haute';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get readingQuestions => 'Questions de compréhension';

  @override
  String get readingText => 'Le texte';

  @override
  String readingAloudHint(int percent) {
    return 'Après les questions de compréhension, tu lis le texte à voix haute. Tu arrives à cette étape avec au moins $percent %.';
  }

  @override
  String readingQuizPassed(int percent) {
    return 'Bravo ! Tu as bien répondu à $percent % des questions.';
  }

  @override
  String readingQuizFailed(int percent, int needed) {
    return 'Ton score est de $percent %, il te faut au moins $needed %. Relis le texte, puis réessaie.';
  }

  @override
  String get readingSkipAloud => 'Passer la lecture à voix haute';

  @override
  String get readingSkipNote =>
      'Si tu passes cette étape, le texte compte avec le score des questions de compréhension.';

  @override
  String get readingAloudTitle => 'Lis à voix haute';

  @override
  String get stop => 'Arrêter';

  @override
  String get readingStart => 'Commencer la lecture';

  @override
  String get finish => 'Terminer';

  @override
  String get readingAgain => 'Relire';

  @override
  String readingRetryWords(String words) {
    return 'Avant le résultat : ces mots n’ont pas été entendus au début de la phrase, car le micro redémarrait. Relis-les : $words';
  }

  @override
  String readingSentenceFailed(int number, int percent, int needed) {
    return 'Phrase $number non réussie : tu as bien lu $percent % de ses mots, il en faut $needed %. Relis-la depuis le début, ou passe-la (elle comptera comme fausse).';
  }

  @override
  String get readingSentenceWrong => 'Tu n’as pas bien lu la phrase. Réessaie.';

  @override
  String readingPaused(String word) {
    return 'L’enregistrement s’est arrêté avant la fin du texte. Reprends la lecture au mot $word.';
  }

  @override
  String get readingListening =>
      'Je t’écoute… Lis la phrase surlignée d’une voix claire. Quand elle est bien lue, on passe à la suivante.';

  @override
  String readingInstructions(String button, int percent) {
    return 'Appuie sur « $button » et lis le texte phrase par phrase, d’une voix claire. Il te faut $percent % de mots justes.';
  }

  @override
  String sentenceOf(int number, int total) {
    return 'Phrase $number sur $total';
  }

  @override
  String get readingSkipSentence => 'Passer la phrase';

  @override
  String readingAloudPassed(int percent) {
    return 'Excellent ! Tu as bien lu $percent % des mots.';
  }

  @override
  String readingAloudFailed(int percent, int needed) {
    return 'Tu as bien lu $percent % des mots, il en faut $needed %. Les mots en rouge sont faux, les mots barrés n’ont pas été entendus.';
  }

  @override
  String get mistakes => 'Erreurs';

  @override
  String get notHeard => 'Non entendu';

  @override
  String get readingBackToTexts => 'Retour aux textes';

  @override
  String get readingPassed => 'Tu as réussi ce texte !';

  @override
  String get readingNotPassed => 'Tu n’as pas encore réussi ce texte.';

  @override
  String readingQuizPercent(int percent) {
    return 'Questions de compréhension : $percent %';
  }

  @override
  String get trueOrFalse => 'Vrai ou faux ?';

  @override
  String get readingSpeakInDialog => 'Parle dans la fenêtre Google';

  @override
  String get readingNow => 'Lis maintenant';

  @override
  String get readingWait => 'Attends…';

  @override
  String get explainMistakesTitle => 'Explication des erreurs';

  @override
  String get explainMistakes => 'Explique mes erreurs';

  @override
  String get sectionGrammar => 'Grammaire et vocabulaire';

  @override
  String get sectionListening => 'Écoute';

  @override
  String get sectionReading => 'Lecture';

  @override
  String get sectionWriting => 'Écriture';

  @override
  String get sectionSpeaking => 'Expression orale';

  @override
  String levelExamTitle(int number, String level) {
    return 'Examen de niveau $number – $level';
  }

  @override
  String practiceExamTitle(String format, int number) {
    return 'Examen d’entraînement au format $format – n° $number';
  }

  @override
  String get guidanceExcellent => 'Excellent';

  @override
  String get guidancePassed => 'Réussi';

  @override
  String get guidanceAcceptable => 'Passable';

  @override
  String get guidanceFailed => 'Non réussi';

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes et $seconds';
  }

  @override
  String get trueLabel => 'Vrai';

  @override
  String get falseLabel => 'Faux';

  @override
  String get playing => 'Lecture en cours…';

  @override
  String get playedTwice => 'Écouté deux fois';

  @override
  String playsLeft(int left) {
    return 'Restant : $left';
  }

  @override
  String writingWordCount(int count, String target) {
    return 'Nombre de mots : $count (environ $target attendus)';
  }

  @override
  String get examsDisclaimer =>
      'Des entraînements originaux au format des examens de langue connus. Ce ne sont pas des examens officiels, et ils ne sont liés à aucun organisme d’examen.';

  @override
  String get devModeExamsSubtitle =>
      'Débloque tous les examens et ignore la limite de deux leçons par jour. Visible seulement dans la version debug, non enregistré.';

  @override
  String examsPassedOf(int passed, int total) {
    return '$passed réussis sur $total';
  }

  @override
  String practiceExamsLocked(String level) {
    return 'Se débloquent après la réussite à l’examen de niveau $level dans « Apprendre ».';
  }

  @override
  String get examHonestyNote =>
      'N’utilise ni traducteur ni aucun autre outil : à l’examen officiel, tu seras seul. Ici, ils te cacheraient tes points faibles et te pénaliseraient le jour de l’examen.';

  @override
  String get examLeftTitle => 'Tu as quitté l’application pendant la partie';

  @override
  String get examLeftMessage =>
      'Ne quitte pas l’application pendant l’examen. Si tu la quittes encore une fois, la partie sera remise automatiquement avec tes réponses.';

  @override
  String get examSubmittedTitle => 'Partie remise';

  @override
  String get examSubmittedMessage =>
      'Tu as quitté l’application une deuxième fois : la partie a été remise automatiquement.';

  @override
  String get ok => 'OK';

  @override
  String get examFinishSectionQuestion => 'Terminer la partie ?';

  @override
  String examUnanswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu n’as pas répondu à $count questions.',
      one: 'Tu n’as pas répondu à $count question.',
    );
    return '$_temp0 Tu ne pourras plus revenir à cette partie une fois terminée.';
  }

  @override
  String get examFinishSection => 'Terminer la partie';

  @override
  String get examTimeUp =>
      'Le temps de la partie est écoulé : elle a été remise automatiquement.';

  @override
  String get cancel => 'Annuler';

  @override
  String get examExitQuestion => 'Quitter l’entraînement ?';

  @override
  String get examExitMessage => 'Tu perdras tes réponses de cet essai.';

  @override
  String get exit => 'Quitter';

  @override
  String get examRuleTime =>
      'Chaque partie a un temps limité ; à la fin, elle est remise automatiquement.';

  @override
  String get examRuleLeave =>
      'Ne quitte pas l’application pendant une partie : la première fois, tu reçois un avertissement ; la deuxième fois, la partie est remise automatiquement.';

  @override
  String get examRuleShuffle =>
      'L’ordre des questions et des réponses change à chaque essai.';

  @override
  String get examRuleListening =>
      'En écoute, tu peux lancer chaque enregistrement deux fois seulement.';

  @override
  String examRulePassExam(int examPercent, int sectionPercent) {
    return 'Tu réussis cet examen avec au moins $examPercent % au total et au moins $sectionPercent % dans chaque partie.';
  }

  @override
  String examRulePassLevel(int percent) {
    return 'Tu réussis le niveau quand tu as réussi tous les examens de niveau avec une moyenne d’au moins $percent %. Le niveau suivant se débloque alors dans « Apprendre » et « Examens ».';
  }

  @override
  String examRuleAttempts(String attempts, String attemptsOblique) {
    return 'Chaque examen : $attempts. Après $attempts sans réussite, tu retournes aux leçons où tu as fait des erreurs, puis tu obtiens $attemptsOblique de plus.';
  }

  @override
  String examRulePassPractice(int percent) {
    return 'Tu réussis avec au moins $percent % dans chaque partie corrigée.';
  }

  @override
  String get examRuleWriting =>
      'L’expression écrite est enregistrée sur ton téléphone et n’est pas corrigée automatiquement. Après l’examen, tu vois une réponse modèle.';

  @override
  String get levelExamHeader => 'Examen de niveau';

  @override
  String get practiceHeader => 'Entraînement non officiel';

  @override
  String get practiceStart => 'Commencer l’entraînement';

  @override
  String get levelExamDescription =>
      'Cet examen vérifie ce que tu as appris dans toutes les leçons du niveau.';

  @override
  String get practiceDescription =>
      'Un entraînement original au format de l’examen et à la répartition de ses parties. Ce n’est pas un examen officiel, et il n’est lié à aucun organisme d’examen.';

  @override
  String examLastResult(int percent, String status) {
    return 'Ton dernier résultat : $percent % · $status';
  }

  @override
  String sectionOf(int number, int total) {
    return 'Partie $number sur $total';
  }

  @override
  String get showResult => 'Voir le résultat';

  @override
  String get nextSection => 'Partie suivante';

  @override
  String get startSection => 'Commencer la partie';

  @override
  String sectionInfo(String duration, String count) {
    return '$duration · $count';
  }

  @override
  String writingSectionInfo(String duration, String tasks) {
    return '$duration · $tasks · sans correction';
  }

  @override
  String listeningIntro(String button, String times) {
    return 'Appuie sur « $button » pour écouter l’enregistrement avec une voix allemande. Tu peux écouter chaque enregistrement $times seulement.';
  }

  @override
  String get noGermanVoice =>
      'Aucune voix allemande n’a été trouvée sur ton téléphone. Installe l’allemand dans les réglages « Synthèse vocale » du téléphone, puis reviens.';

  @override
  String get writingIntro =>
      'Écris en allemand. Ton texte est enregistré sur ton téléphone ; après l’examen, tu le compares à une réponse modèle.';

  @override
  String sectionHeader(String section, int number, int total) {
    return '$section · partie $number sur $total';
  }

  @override
  String get examRetry => 'Refaire l’examen';

  @override
  String get practiceRetry => 'Refaire l’entraînement';

  @override
  String get backToExams => 'Retour aux examens';

  @override
  String levelExamResultRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
  ) {
    return 'Réussite à l’examen : au moins $examPercent % au total et au moins $sectionPercent % dans chaque partie. Réussite au niveau : tous les examens de niveau réussis, avec une moyenne d’au moins $averagePercent %.';
  }

  @override
  String get practiceUnscoredNote =>
      'L’expression écrite et l’expression orale ne sont pas corrigées automatiquement ; elles ne comptent donc pas dans le total.';

  @override
  String get savedUnscored => 'Enregistrée\nsans correction';

  @override
  String get notPassedYet => 'Pas encore réussi';

  @override
  String practicePassedNote(int percent) {
    return 'Tu as obtenu au moins $percent % dans chaque partie.';
  }

  @override
  String practiceFailedNote(int percent) {
    return 'Il te faut au moins $percent % dans chaque partie pour réussir.';
  }

  @override
  String get guidanceExcellentMessage =>
      'Excellent résultat ! Tu maîtrises le contenu de cet examen.';

  @override
  String get guidancePassedMessage => 'Bravo ! Tu as réussi cet examen.';

  @override
  String guidanceAcceptableMessage(int percent) {
    return 'Tu as réussi cet examen, mais ton score est sous la moyenne demandée ($percent %). Tu peux le refaire pour monter ta moyenne.';
  }

  @override
  String guidanceReviewMessage(String attempts) {
    return 'Tu as utilisé tes trois essais. Révise ces leçons (explication, exercices et les deux tests), puis tu obtiendras $attempts de plus :';
  }

  @override
  String guidanceFailedMessage(
    int examPercent,
    int sectionPercent,
    int left,
    String attempts,
  ) {
    return 'Il te faut au moins $examPercent % au total et $sectionPercent % dans chaque partie. Il te reste $left sur $attempts.';
  }

  @override
  String nextLevelUnlocked(String level, String next) {
    return 'Tu as réussi le niveau $level ! Le niveau $next est débloqué dans « Apprendre », et ses examens d’entraînement dans « Examens ».';
  }

  @override
  String levelStanding(
    String level,
    int passed,
    String exams,
    int average,
    int required,
  ) {
    return 'Niveau $level : $passed réussis sur $exams, moyenne $average % (il faut $required %).';
  }

  @override
  String get total => 'Total';

  @override
  String placementNote(String level) {
    return 'Tu commences maintenant au niveau $level.';
  }

  @override
  String placementNoteWithReview(String level) {
    return 'Tu commences maintenant au niveau $level. Les niveaux précédents restent ouverts pour réviser quand tu veux.';
  }

  @override
  String get placementAppBar => 'Test de niveau';

  @override
  String get placementTitle => 'Test de niveau';

  @override
  String get placementStart => 'Commencer le test';

  @override
  String get placementRetake => 'Refaire le test';

  @override
  String placementIntro(String questions) {
    return 'Tu connais déjà un peu d’allemand ? Réponds à $questions de grammaire, de vocabulaire, de lecture et d’écoute (environ 20 minutes).';
  }

  @override
  String placementAdaptive(String level) {
    return 'Le test commence au niveau $level : après une bonne réponse, les questions deviennent plus difficiles ; après une erreur, plus faciles. Les bonnes réponses ne s’affichent pas pendant le test.';
  }

  @override
  String placementOutcome(String days) {
    return 'À la fin, tu connais ton niveau et tu commences là. Les niveaux précédents restent ouverts pour réviser, mais leurs leçons ne comptent pas comme terminées. Tu peux refaire le test une fois tous les $days.';
  }

  @override
  String get placementBeginner => 'Je débute complètement';

  @override
  String get placementHonesty =>
      'Réponds seul et sans aide, pour que le niveau te corresponde vraiment.';

  @override
  String get comebackTitle => 'Te revoilà !';

  @override
  String get comebackName => 'Test de retour';

  @override
  String comebackIntro(String days, String questions, String level) {
    return 'Ta dernière activité remonte à $days. Avant de continuer, réponds à $questions sur les leçons que tu as terminées au niveau $level, pour voir ce que tu as retenu.';
  }

  @override
  String comebackRule(int percent) {
    return 'Avec $percent % ou plus, tu reprends là où tu en étais. En dessous, tu révises d’abord tes dernières leçons faibles.';
  }

  @override
  String comebackRuleLower(int percent, String level) {
    return 'En dessous de $percent %, tu reviens au niveau $level.';
  }

  @override
  String get comebackSafe =>
      'Tes leçons terminées et tes points restent enregistrés, quel que soit le résultat.';

  @override
  String comebackPassed(int percent) {
    return 'Bravo ! Ton résultat : $percent %. Reprends là où tu en étais.';
  }

  @override
  String comebackReview(int percent) {
    return 'Ton résultat : $percent %. Révise d’abord ces leçons, puis continue :';
  }

  @override
  String comebackLowered(int percent, String level) {
    return 'Ton résultat : $percent %. Tu reviens maintenant au niveau $level pour consolider les bases.';
  }

  @override
  String comebackReopenReview(String level) {
    return 'Le niveau $level se rouvre quand tu as révisé ces leçons :';
  }

  @override
  String comebackReopenExams(String next, String level) {
    return 'Le niveau $next se rouvre quand tu réussis les examens du niveau $level, ou si le test de niveau t’y place.';
  }

  @override
  String get comebackPreview =>
      'Essai seulement : le résultat n’est pas enregistré.';

  @override
  String placementQuestionHeader(int number, int total, String skill) {
    return 'Question $number sur $total · $skill';
  }

  @override
  String placementPlaysLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left écoutes restantes',
      one: '$left écoute restante',
    );
    return 'Tu peux écouter deux fois ($_temp0).';
  }

  @override
  String get placementStartLearning => 'Commencer à apprendre';

  @override
  String placementYourLevel(String level) {
    return 'Ton niveau : $level';
  }

  @override
  String placementPercent(int percent) {
    return 'Tu as bien répondu à $percent % des questions.';
  }

  @override
  String get placementOfferTitle => 'Tu connais déjà un peu d’allemand ?';

  @override
  String get placementOfferBody =>
      'Le test de niveau te propose le niveau qui te convient pour commencer.';

  @override
  String placementStartFrom(String level) {
    return 'Commencer au niveau $level';
  }

  @override
  String get placementNotTaken => 'Tu n’as pas encore fait le test.';

  @override
  String placementLastResult(String level, int percent, String date) {
    return 'Dernier résultat : $level ($percent %) le $date';
  }

  @override
  String placementRetakeFrom(String date) {
    return 'Tu pourras refaire le test à partir du $date.';
  }

  @override
  String get contentNotTranslated =>
      'Cette partie n’est pas encore traduite dans ta langue d’explication. Tu peux la suivre en arabe en changeant de langue dans « Mon compte ».';

  @override
  String get inTranslation => 'Traduction en cours';

  @override
  String get articleGenderDer => 'nom masculin';

  @override
  String get articleGenderDie => 'nom féminin';

  @override
  String get articleGenderDas => 'nom neutre';

  @override
  String get vocabMeaningPrompt => 'Que signifie ce mot ?';

  @override
  String vocabTranslatePrompt(String meaning) {
    return 'Comment dit-on « $meaning » en allemand ?';
  }

  @override
  String get vocabArticlePrompt => 'Quel est l’article de ce nom ?';

  @override
  String get vocabPluralPrompt => 'Quel est le pluriel de ce nom ?';

  @override
  String vocabTypeNounPrompt(String meaning) {
    return 'Écris en allemand (sans l’article) : « $meaning »';
  }

  @override
  String vocabTypePrompt(String meaning) {
    return 'Écris en allemand : « $meaning »';
  }

  @override
  String get vocabListeningPrompt =>
      'Écoute, puis choisis ce que tu as entendu :';

  @override
  String vocabExample(String example, String translation) {
    return 'Exemple : [[$example]] — $translation';
  }

  @override
  String vocabMeans(String word, String meaning) {
    return '[[$word]] signifie « $meaning ».';
  }

  @override
  String vocabArticleExplanation(
    String word,
    String gender,
    String article,
    String display,
  ) {
    return '[[$word]] est un $gender, son article est donc [[$article]] : [[$display]]. Apprends chaque nom avec son article : en allemand, le genre ne se devine pas toujours d’après le sens.';
  }

  @override
  String vocabPluralExplanation(String display, String plural) {
    return 'Le pluriel de [[$display]] est [[$plural]]. L’article du pluriel est toujours [[die]], mais la terminaison change d’un nom à l’autre : apprends-la avec le nom.';
  }

  @override
  String vocabTypingNounExplanation(String word, String display) {
    return '[[$word]] s’écrit avec une majuscule, car en allemand tous les noms commencent par une majuscule. Avec son article : [[$display]].';
  }

  @override
  String vocabTypingExplanation(String word, String meaning) {
    return '[[$word]] s’écrit ainsi et signifie « $meaning ».';
  }

  @override
  String get placementChooseMeaning => 'Choisis le bon sens.';

  @override
  String get accountTitle => 'Compte';

  @override
  String get accountOptional =>
      'Le compte est facultatif. Ta progression est toujours enregistrée sur ce téléphone ; le compte en garde une copie pour la retrouver sur un autre téléphone.';

  @override
  String get accountSignInOrUp => 'Se connecter ou créer un compte';

  @override
  String get accountManage => 'Gérer le compte';

  @override
  String get accountSignIn => 'Se connecter';

  @override
  String get accountRegister => 'Créer un compte';

  @override
  String get accountEmail => 'Adresse e-mail';

  @override
  String get accountPassword => 'Mot de passe';

  @override
  String get accountPasswordHint => 'Au moins 8 caractères.';

  @override
  String get accountShowPassword => 'Afficher le mot de passe';

  @override
  String get accountHidePassword => 'Masquer le mot de passe';

  @override
  String get accountForgot => 'Mot de passe oublié ?';

  @override
  String get accountHaveOne => 'J’ai déjà un compte : se connecter';

  @override
  String get accountHaveNone => 'Je n’ai pas de compte : en créer un';

  @override
  String get accountGoogle => 'Continuer avec Google';

  @override
  String get accountPrivacy =>
      'Ton adresse e-mail sert à te connecter et à récupérer ton mot de passe, et ta progression est enregistrée dans ton compte. Une fois ton adresse confirmée, tes points apparaissent dans le classement de la semaine sous un numéro comme « Élève 4821 », sans ton nom ; tu peux désactiver cela. Tu peux supprimer ton compte et son contenu ici à tout moment.';

  @override
  String get accountFillBoth =>
      'Saisis ton adresse e-mail et ton mot de passe.';

  @override
  String get accountEmailFirst =>
      'Saisis d’abord ton adresse e-mail, puis appuie sur « Mot de passe oublié ? ».';

  @override
  String get accountResetSent =>
      'Si un compte existe pour cette adresse, tu recevras un message pour changer ton mot de passe. Vérifie aussi les spams.';

  @override
  String get accountSignedInAs => 'Tu es connecté avec';

  @override
  String get accountVerifyNote =>
      'Nous t’avons envoyé un e-mail. Ouvre le lien qu’il contient pour confirmer ton adresse, puis reviens ici.';

  @override
  String get accountVerifyDone => 'J’ai confirmé mon adresse';

  @override
  String get accountVerifyResend => 'Renvoyer l’e-mail';

  @override
  String get accountVerifySent => 'E-mail envoyé.';

  @override
  String get accountNotVerifiedYet =>
      'L’adresse n’est pas encore confirmée. Ouvre le lien de l’e-mail, puis réessaie.';

  @override
  String get accountSignOut => 'Se déconnecter';

  @override
  String get accountDelete => 'Supprimer le compte';

  @override
  String get accountDeleteTitle => 'Supprimer définitivement le compte ?';

  @override
  String get accountDeleteBody =>
      'Ton compte, ton adresse e-mail, la progression qui y est enregistrée, ta place dans le classement et ton numéro dans les duels seront supprimés du serveur, sans retour possible. Ta progression sur ce téléphone reste intacte.';

  @override
  String get accountDeleteGoogle =>
      'Google te demandera de choisir ton compte pour confirmer.';

  @override
  String get accountDeleted =>
      'Ton compte est supprimé. Ta progression reste sur ce téléphone.';

  @override
  String get authInvalidEmail => 'L’adresse e-mail n’est pas valide.';

  @override
  String get authWrongCredentials =>
      'L’adresse e-mail ou le mot de passe est incorrect.';

  @override
  String get authEmailInUse =>
      'Un compte existe déjà avec cette adresse. Connecte-toi ou récupère ton mot de passe.';

  @override
  String get authWeakPassword =>
      'Mot de passe trop faible : choisis au moins 8 caractères.';

  @override
  String get authTooManyRequests =>
      'Trop de tentatives. Attends un peu, puis réessaie.';

  @override
  String get authNetwork =>
      'Pas de connexion Internet. Ta progression est enregistrée sur le téléphone ; réessaie plus tard.';

  @override
  String get authDisabled => 'Ce compte est désactivé.';

  @override
  String get authGoogleUnavailable =>
      'La connexion avec Google n’est pas disponible pour le moment. Essaie avec ton e-mail et un mot de passe.';

  @override
  String get authOtherAccount =>
      'Tu as choisi un autre compte. Choisis celui avec lequel tu es connecté.';

  @override
  String get authUnknown => 'Une erreur est survenue. Réessaie.';

  @override
  String get syncTitle => 'Sauvegarde dans le compte';

  @override
  String get syncSaving => 'Sauvegarde de ta progression dans ton compte…';

  @override
  String get syncSaved => 'Ta progression est enregistrée dans ton compte.';

  @override
  String get syncWaiting =>
      'Pas de connexion. Ta progression est enregistrée sur le téléphone et sera sauvegardée dans ton compte dès le retour de la connexion.';

  @override
  String get syncFailed =>
      'La sauvegarde dans ton compte a échoué. Ta progression est enregistrée sur le téléphone et nous allons réessayer.';

  @override
  String get syncUpdateNeeded =>
      'La progression de ton compte vient d’une version plus récente. Mets l’application à jour pour continuer la sauvegarde.';

  @override
  String get syncNow => 'Sauvegarder maintenant';

  @override
  String get syncOther =>
      'La progression sur ce téléphone est liée à un autre compte. Nous ne l’avons donc pas enregistrée dans le tien. Que veux-tu faire ?';

  @override
  String get syncOtherShort =>
      'La progression sur ce téléphone est liée à un autre compte. Ouvre « Gérer le compte » pour choisir.';

  @override
  String get syncOtherAdd => 'L’ajouter à mon compte';

  @override
  String get syncOtherReplace => 'Utiliser la progression de mon compte';

  @override
  String get syncReplaceTitle => 'Remplacer la progression sur ce téléphone ?';

  @override
  String get syncReplaceBody =>
      'La progression présente sur ce téléphone sera supprimée et remplacée par celle de ton compte. Ce qui n’a pas été sauvegardé dans l’autre compte sera définitivement perdu.';

  @override
  String get syncReplaceConfirm => 'Remplacer';

  @override
  String get syncReplaceFailed =>
      'Impossible de charger la progression de ton compte. Rien n’a changé sur ce téléphone.';

  @override
  String get accountOfferTitle => 'Sauvegarde ta progression dans un compte';

  @override
  String get accountOfferBody =>
      'Si tu changes de téléphone ou supprimes l’application, tu retrouveras ta progression dans ton compte. Le compte est facultatif.';

  @override
  String get accountOfferLater => 'Plus tard';

  @override
  String get leaderboardTitle => 'Classement de la semaine';

  @override
  String get leaderboardReset => 'Il repart de zéro chaque lundi.';

  @override
  String get leaderboardTileBody =>
      'Les 50 premiers en points XP cette semaine.';

  @override
  String get leaderboardOpen => 'Voir le classement';

  @override
  String get leaderboardRefresh => 'Actualiser le classement';

  @override
  String leaderboardStudent(int number) {
    return 'Élève $number';
  }

  @override
  String get leaderboardJoin =>
      'Connecte-toi pour apparaître dans le classement';

  @override
  String get leaderboardGuest =>
      'Le classement montre les élèves qui ont un compte, sous un numéro uniquement, comme « Élève 4821 ». Ton adresse e-mail n’apparaît jamais.';

  @override
  String get leaderboardVerify =>
      'Confirme ton adresse e-mail pour apparaître dans le classement.';

  @override
  String get leaderboardMyRank => 'Ton rang';

  @override
  String get leaderboardYou => 'Toi';

  @override
  String get leaderboardNoXp =>
      'Tu n’as pas encore de points cette semaine. Fais un exercice pour entrer dans le classement.';

  @override
  String get leaderboardPending =>
      'Tes points apparaîtront dans le classement une fois ta progression enregistrée dans ton compte.';

  @override
  String get leaderboardDenied =>
      'Impossible d’enregistrer tes points dans le classement. Vérifie la date et l’heure du téléphone.';

  @override
  String get leaderboardHiddenNote =>
      'Tu n’apparais pas dans le classement pour le moment.';

  @override
  String get leaderboardShowMe => 'M’afficher dans le classement';

  @override
  String get leaderboardMyName => 'Ton nom dans le classement';

  @override
  String get leaderboardName => 'Pseudonyme';

  @override
  String get leaderboardNameEdit => 'Changer de pseudonyme';

  @override
  String leaderboardNameHint(String name) {
    return 'De 3 à 20 caractères, visible par tous les élèves : n’écris pas ton nom complet. Si tu le laisses vide, tu apparais comme « $name ».';
  }

  @override
  String get nicknameLength => 'Écris entre 3 et 20 caractères.';

  @override
  String get nicknameCharacters =>
      'Utilise seulement des lettres, des chiffres, des espaces, « - » et « _ ».';

  @override
  String get nicknameForbidden =>
      'Ce pseudonyme n’est pas accepté. Choisis-en un autre.';

  @override
  String get leaderboardSaveFailed =>
      'Enregistrement impossible. Vérifie ta connexion Internet, puis réessaie.';

  @override
  String get leaderboardEmpty =>
      'Personne dans le classement cette semaine pour l’instant. Prends la première place !';

  @override
  String get leaderboardInvite =>
      'C’est plus motivant entre amis. Invite un ami et relevez le défi ensemble cette semaine !';

  @override
  String get leaderboardOffline =>
      'Pas de connexion Internet. Le classement a besoin d’une connexion.';

  @override
  String get leaderboardFailed =>
      'Impossible de charger le classement. Réessaie plus tard.';

  @override
  String countTopicsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sujets',
      one: '$count sujet',
    );
    return '$_temp0';
  }

  @override
  String get conversationName => 'Conversation';

  @override
  String conversationTitle(String level) {
    return 'Conversation $level';
  }

  @override
  String conversationDoneOf(int done, String topics) {
    return '$done terminés sur $topics';
  }

  @override
  String conversationNext(String title) {
    return 'Sujet suivant : $title';
  }

  @override
  String get conversationAllDone =>
      'Tu as terminé tous les sujets de ce niveau';

  @override
  String get conversationIntro =>
      'Écoute le dialogue, entraîne-toi avec les phrases utiles, puis réponds aux questions à voix haute. Un nouveau sujet s’ouvre chaque jour.';

  @override
  String get conversationDone => 'Terminé';

  @override
  String get conversationStepDialogue => 'Dialogue';

  @override
  String get conversationStepPhrases => 'Phrases';

  @override
  String get conversationStepQuestions => 'Questions';

  @override
  String get conversationDialogueHint =>
      'Écoute tout le dialogue, ou touche une phrase pour l’entendre seule.';

  @override
  String get conversationPlayAll => 'Écouter le dialogue';

  @override
  String get conversationShowTranslation => 'Afficher la traduction';

  @override
  String get conversationToPhrases => 'Aux phrases utiles';

  @override
  String get conversationToQuestions => 'Aux questions';

  @override
  String get conversationPhrasesHint =>
      'Écoute chaque phrase, puis touche le micro et prononce-la.';

  @override
  String get conversationQuestionHint =>
      'Réponds à voix haute par une phrase complète. Chacun a sa réponse : l’application écrit ce qu’elle entend, sans corriger.';

  @override
  String get conversationAnswer => 'Réponds à voix haute';

  @override
  String get conversationAnswerAgain => 'Réponds encore';

  @override
  String get conversationSpeakNow => 'Parle maintenant';

  @override
  String get conversationHeard => 'Voici ce que l’application a entendu :';

  @override
  String get conversationNoMic =>
      'Tu peux répondre à voix haute et passer à la question suivante sans le micro.';

  @override
  String conversationFinished(String title) {
    return 'Bravo ! Tu as terminé le sujet « $title ».';
  }

  @override
  String conversationXp(int xp) {
    return '+$xp XP';
  }

  @override
  String get conversationBack => 'Retour aux sujets';

  @override
  String get pronunciationSentenceOnly => 'Écoute la phrase, puis prononce-la.';

  @override
  String get pronunciationListenOnlySentence =>
      'Tu peux quand même écouter la phrase et la répéter à voix haute.';

  @override
  String get challengeName => 'Défi contre la montre';

  @override
  String challengeSummary(String questions, String seconds) {
    return '$questions, $seconds par question';
  }

  @override
  String challengeLocked(String lessons) {
    return 'S’ouvre après $lessons de ce niveau';
  }

  @override
  String challengeBest(int points, int max) {
    return 'Meilleur score : $points/$max';
  }

  @override
  String challengeRuleSource(String questions) {
    return '$questions tirées des leçons que tu as terminées.';
  }

  @override
  String challengeRuleTime(String seconds) {
    return '$seconds par question. Quand le temps est écoulé, la question suivante arrive.';
  }

  @override
  String challengeRulePoints(int count) {
    return '10 points par bonne réponse, et jusqu’à 20 points de plus pour la vitesse, à partir de $count bonnes réponses.';
  }

  @override
  String challengeRuleXp(int cap, int xp) {
    return 'Les défis rapportent jusqu’à $cap XP par jour. Aujourd’hui : $xp/$cap';
  }

  @override
  String get challengeStart => 'Commencer le défi';

  @override
  String get challengeNewBest => 'Nouveau record !';

  @override
  String challengeCorrect(int correct, int total) {
    return 'Bonnes réponses : $correct/$total';
  }

  @override
  String challengeTime(String seconds) {
    return 'Temps : $seconds';
  }

  @override
  String challengeSpeed(int points) {
    return 'Points de vitesse : $points';
  }

  @override
  String challengeXpCapped(int cap) {
    return 'Tu as atteint la limite des défis pour aujourd’hui : $cap XP. Tu peux encore jouer, sans XP.';
  }

  @override
  String get challengeWrongAnswers => 'Réponses fausses';

  @override
  String get challengeAllCorrect => 'Toutes tes réponses sont justes. Bravo !';

  @override
  String get challengeNoAnswer => 'Pas de réponse : temps écoulé';

  @override
  String get challengeAgain => 'Rejouer';

  @override
  String get challengeExitQuestion => 'Quitter le défi ?';

  @override
  String get challengeExitMessage =>
      'Ton score ne sera pas compté. Le temps continue de passer.';

  @override
  String get battleName => 'Duels';

  @override
  String get battleTileBody =>
      'Joue contre un autre élève, avec les mêmes questions';

  @override
  String get battleSignIn => 'Connecte-toi pour jouer des duels';

  @override
  String get battleGuest =>
      'Il faut un compte pour les duels. Ton adversaire ne voit qu’un numéro, comme « Élève 4821 », jamais ton adresse e-mail.';

  @override
  String get battleVerify =>
      'Confirme ton adresse e-mail pour jouer des duels.';

  @override
  String get battleMyName => 'Ton nom dans les duels';

  @override
  String get battleQuarter => 'Leçons des questions';

  @override
  String battleQuarterLessons(int from, int to) {
    return '$from à $to';
  }

  @override
  String get battleRandom => 'Duel au hasard';

  @override
  String get battleFriend => 'Défier un ami';

  @override
  String get battleHaveCode => 'J’ai un code';

  @override
  String battleRuleSame(String days) {
    return 'Toi et ton adversaire avez les mêmes questions dans le même ordre. Chacun joue quand il veut, dans un délai de $days.';
  }

  @override
  String get battleRuleOnce =>
      'Un duel se joue une seule fois. Ton score ne change plus après l’envoi, et le temps continue si tu quittes l’application.';

  @override
  String get battleRuleRandom =>
      'Dans un duel au hasard, tu joues contre un élève qui attend un adversaire. S’il n’y en a pas, tu joues contre le score enregistré d’un autre élève.';

  @override
  String battleRuleXp(int play, int win, int xp, int cap) {
    return '$play XP à partir de 3 bonnes réponses, et $win XP de plus si tu gagnes, dans la limite des défis. Aujourd’hui : $xp/$cap';
  }

  @override
  String get battleMine => 'Tes duels';

  @override
  String get battleNone => 'Pas encore de duel. Lance le premier !';

  @override
  String get battleRefresh => 'Actualiser les duels';

  @override
  String battleVs(String name) {
    return 'Contre $name';
  }

  @override
  String get battleYourTurn => 'À toi de jouer';

  @override
  String get battleWaitingOpponent => 'En attente d’un adversaire';

  @override
  String get battleWaitingPlay => 'Ton adversaire n’a pas encore joué';

  @override
  String get battleWon => 'Gagné !';

  @override
  String get battleLost => 'Perdu';

  @override
  String get battleLostCheer =>
      'Bien essayé ! Chaque duel améliore ton allemand. Rejoue quand tu veux.';

  @override
  String get battleDraw => 'Égalité';

  @override
  String get battleRunning =>
      'Ce duel a commencé et le temps continue de passer.';

  @override
  String get battleForfeited => 'Ton score n’est pas arrivé à temps';

  @override
  String get battleMissed => 'Délai dépassé : tu n’as pas joué';

  @override
  String get battleNoOpponent => 'Délai dépassé : personne n’a rejoint';

  @override
  String get battleRecorded => 'Score enregistré';

  @override
  String get battleDidNotPlay => 'N’a pas terminé';

  @override
  String get battleDeletedStudent => 'Élève sans compte';

  @override
  String get battleCode => 'Code du duel';

  @override
  String get battleCodeHint =>
      'Envoie le code à ton ami. Tu peux jouer maintenant sans l’attendre.';

  @override
  String get battleCopy => 'Copier';

  @override
  String get battleCopied =>
      'Invitation copiée. Colle-la dans un message à ton ami.';

  @override
  String get battleShare => 'Envoyer';

  @override
  String battleInvite(String code) {
    return 'Je te défie sur Deutsch Master ! Ouvre « Apprendre », puis « Duels », puis « J’ai un code », et écris : $code';
  }

  @override
  String get battleStart => 'Commencer le duel';

  @override
  String get battleExitQuestion => 'Quitter le duel ?';

  @override
  String get battleExitMessage =>
      'Tes réponses seront envoyées, et les questions restantes comptées fausses. Tu ne pourras pas rejouer ce duel.';

  @override
  String get battleUnsentMessage =>
      'Ton score n’est pas encore arrivé. Si tu quittes maintenant, tu perds le duel.';

  @override
  String get battleSending => 'Envoi de ton score…';

  @override
  String get battleSendFailed =>
      'Ton score n’est pas arrivé. Vérifie la connexion et réessaie vite : le temps continue de passer.';

  @override
  String get battleAlreadyStarted =>
      'Tu as déjà commencé ce duel : il ne peut pas être rejoué.';

  @override
  String get battleNotAvailable =>
      'Les questions de ce duel ne sont pas disponibles dans cette version ou cette langue.';

  @override
  String get battleOffline =>
      'Pas de connexion Internet. Les duels en ont besoin.';

  @override
  String get battleFailed =>
      'Impossible d’accéder aux duels. Réessaie plus tard.';

  @override
  String get battleJoinTitle => 'Écris le code de ton ami';

  @override
  String get battleJoinHint =>
      '8 lettres et chiffres, ou colle tout le message.';

  @override
  String get battleJoin => 'Rejoindre';

  @override
  String get battleNotFound => 'Aucun duel avec ce code.';

  @override
  String get battleFull => 'Un autre élève a déjà rejoint ce duel.';

  @override
  String get battleExpired => 'Le délai de ce duel est dépassé.';

  @override
  String battleLocked(String level, int from, int to) {
    return 'Les questions de ce duel viennent des leçons $from à $to du niveau $level. Termine d’abord ces leçons.';
  }

  @override
  String get aiCorrectionTitle => 'Corrige ma phrase';

  @override
  String get aiCorrectionBody =>
      'Écris une phrase en allemand : tu reçois la correction et l’explication des fautes.';

  @override
  String get aiCorrectionHint => 'Écris une ou deux phrases en allemand :';

  @override
  String get aiCorrect => 'Corriger';

  @override
  String get aiWaiting => 'Un instant…';

  @override
  String get aiSentenceRight => 'Ta phrase est correcte.';

  @override
  String get aiSentenceWrong =>
      'Il y a une faute dans ta phrase. Regarde la correction.';

  @override
  String get aiYourSentence => 'Ta phrase';

  @override
  String get aiCorrected => 'La correction';

  @override
  String get aiPartnerTitle => 'Partenaire de conversation';

  @override
  String get aiPartnerBody =>
      'Discute par écrit en allemand avec une intelligence artificielle, dans une situation de ton choix.';

  @override
  String get aiPartnerChoose => 'Choisis une situation :';

  @override
  String get aiPartnerIntro =>
      'Tu parles avec une intelligence artificielle, pas avec une personne. Commence par saluer en allemand et n’écris pas d’informations personnelles. La conversation est effacée quand tu quittes.';

  @override
  String get aiYourMistake => 'Correction de ta phrase';

  @override
  String get aiSend => 'Envoyer';

  @override
  String get aiPronunciationHint =>
      'La reconnaissance vocale ne marche pas sur ton téléphone ? Enregistre ta voix, nous l’évaluons en ligne (15 secondes maximum).';

  @override
  String get aiRecord => 'Enregistrer ma voix';

  @override
  String get aiMicProblem =>
      'Le micro n’est pas disponible. Autorise-le dans les réglages du téléphone.';

  @override
  String get aiAutomatic => 'Réponse automatique, elle peut se tromper.';

  @override
  String aiRemaining(int count) {
    return 'Reste aujourd’hui : $count.';
  }

  @override
  String get aiNeedsAccount =>
      'Cette fonction demande un compte avec une adresse e-mail confirmée.';

  @override
  String get aiConsentTitle => 'Avant de commencer';

  @override
  String get aiConsentSentence =>
      'La phrase que tu écris est envoyée à notre serveur, puis à la société Anthropic (aux États-Unis) pour être corrigée. Ni ton nom ni ton e-mail ne sont envoyés.';

  @override
  String get aiConsentPronunciation =>
      'L’enregistrement de ta voix est envoyé à notre serveur, puis à la société OpenAI (aux États-Unis) pour être transcrit. Ni ton nom ni ton e-mail ne sont envoyés.';

  @override
  String get aiConsentConversation =>
      'Tes messages dans cette conversation sont envoyés à notre serveur, puis à la société Anthropic (aux États-Unis) pour écrire la réponse. Ni ton nom ni ton e-mail ne sont envoyés.';

  @override
  String get aiConsentNote =>
      'Nous ne gardons pas ce que tu envoies. N’écris et ne dis pas d’informations personnelles. Tu peux désactiver cette fonction dans « Mon compte » à tout moment.';

  @override
  String get aiAdult => 'J’ai 18 ans ou plus.';

  @override
  String get aiAgree => 'J’accepte';

  @override
  String get aiReport => 'Signaler cette réponse';

  @override
  String get aiReportQuestion =>
      'La réponse est fausse ou inappropriée ? Son texte nous est envoyé, sans ton nom.';

  @override
  String get aiReportSend => 'Envoyer';

  @override
  String get aiReportThanks => 'Merci, nous avons reçu ton signalement.';

  @override
  String get aiSettingsTitle => 'Intelligence artificielle';

  @override
  String get aiSettingsBody =>
      'Les fonctions que tu as acceptées. Désactive celles que tu ne veux plus.';

  @override
  String get aiSettingsNone =>
      'Tu n’as accepté aucune fonction : rien n’est envoyé.';

  @override
  String get aiFeatureSentence => 'Correction de phrases';

  @override
  String get aiFeaturePronunciation =>
      'Évaluation de la prononciation en ligne';

  @override
  String get aiFeatureConversation => 'Partenaire de conversation';

  @override
  String get aiProblemOff =>
      'Cette fonction est arrêtée pour le moment. Réessaie plus tard.';

  @override
  String get aiProblemMinute =>
      'Trop de demandes en peu de temps. Attends une minute et réessaie.';

  @override
  String get aiProblemDaily =>
      'Tu as atteint la limite d’aujourd’hui. Reviens demain.';

  @override
  String get aiProblemGlobal =>
      'La limite du jour pour tous les élèves est atteinte. Reviens demain ; le reste de l’application marche normalement.';

  @override
  String get aiProblemRefused =>
      'Impossible de répondre à ce texte. Essaie un autre texte.';

  @override
  String get aiProblemOffline =>
      'La réponse n’est pas arrivée. Vérifie ta connexion et réessaie.';

  @override
  String get aiProblemUnknown => 'Une erreur est survenue. Réessaie plus tard.';

  @override
  String get plusName => 'Abonnement';

  @override
  String get plusTileBody => 'Tous les niveaux, de A1 à C1.';

  @override
  String get plusActive => 'Ton abonnement est actif.';

  @override
  String get plusActiveManage =>
      'Ton abonnement est actif. Tu peux le gérer ou l’annuler dans Google Play.';

  @override
  String get plusHeadline => 'Continue de A1 à C1';

  @override
  String get plusBenefitLessons =>
      'Toutes les leçons et tous les examens, de A1 à C1';

  @override
  String get plusBenefitPractice =>
      'La lecture, la conversation, la révision des mots et les duels de ces niveaux';

  @override
  String get plusBenefitCorrection =>
      'La correction de tes phrases par l’intelligence artificielle, avec l’explication des fautes (compte gratuit nécessaire)';

  @override
  String get plusBenefitPartner =>
      'Un partenaire de conversation par intelligence artificielle, dès 18 ans (compte gratuit nécessaire)';

  @override
  String get plusBenefitPronunciation =>
      'L’évaluation de ta prononciation en ligne si la reconnaissance vocale de ton téléphone ne marche pas (compte gratuit nécessaire)';

  @override
  String get plusFreeStays =>
      'Sans abonnement, le niveau A0 reste entièrement gratuit et ta progression est conservée à tous les niveaux.';

  @override
  String plusLevelNeeded(String level) {
    return 'Le niveau $level fait partie de l’abonnement.';
  }

  @override
  String get plusAiNeeded =>
      'L’intelligence artificielle fait partie de l’abonnement.';

  @override
  String get plusSee => 'Voir l’abonnement';

  @override
  String get plusMonthly => 'Mensuel';

  @override
  String get plusYearly => 'Annuel';

  @override
  String plusPerMonth(String price) {
    return '⁨$price⁩ par mois';
  }

  @override
  String plusPerYear(String price) {
    return '⁨$price⁩ par an';
  }

  @override
  String plusSaving(int percent) {
    return 'Tu économises $percent % par rapport au mensuel';
  }

  @override
  String get plusSubscribe => 'S’abonner';

  @override
  String get plusRestore => 'Restaurer mon abonnement';

  @override
  String plusTermsMonthly(String price) {
    return 'Tu paies ⁨$price⁩ maintenant, puis l’abonnement se renouvelle automatiquement chaque mois au même prix jusqu’à ce que tu l’annules. Tu peux l’annuler à tout moment dans Google Play ; il reste actif jusqu’à la fin de la période payée.';
  }

  @override
  String plusTermsYearly(String price) {
    return 'Tu paies ⁨$price⁩ maintenant, puis l’abonnement se renouvelle automatiquement chaque année au même prix jusqu’à ce que tu l’annules. Tu peux l’annuler à tout moment dans Google Play ; il reste actif jusqu’à la fin de la période payée.';
  }

  @override
  String get plusPending =>
      'Le paiement est en attente. L’abonnement commencera dès qu’il sera confirmé.';

  @override
  String get plusFailed => 'L’abonnement n’a pas abouti. Réessaie.';

  @override
  String get plusNothingToRestore =>
      'Aucun abonnement actif trouvé sur ce compte Google Play.';

  @override
  String get plusNoStore =>
      'La boutique ne répond pas pour le moment. Vérifie ta connexion.';

  @override
  String get writingName => 'L’écriture';

  @override
  String writingTitle(String level) {
    return 'L’écriture $level';
  }

  @override
  String get writingListIntro =>
      'Entraînement au format Goethe. Chaque tâche a ses phrases utiles, des exercices et un texte modèle, puis tu écris ton texte. Une nouvelle tâche s’ouvre chaque jour.';

  @override
  String writingPart(int number) {
    return 'Partie $number';
  }

  @override
  String get writingKindForm => 'Formulaire';

  @override
  String get writingKindMessage => 'Message';

  @override
  String get writingKindPost => 'Avis sur un forum';

  @override
  String writingWordsAbout(String words) {
    return 'Environ $words';
  }

  @override
  String writingNext(String title) {
    return 'Tâche suivante : $title';
  }

  @override
  String get writingAllDone => 'Tu as terminé toutes les tâches de ce niveau';

  @override
  String get writingStepTask => 'La consigne';

  @override
  String get writingStepPhrases => 'Les phrases utiles';

  @override
  String get writingStepExercises => 'Exercices guidés';

  @override
  String get writingStepModel => 'Texte modèle';

  @override
  String get writingStepWrite => 'Écris ton texte';

  @override
  String get writingFillForm => 'Remplis le formulaire';

  @override
  String get writingPhrasesOpening => 'Pour commencer';

  @override
  String get writingPhrasesBody => 'Pour le contenu et l’avis';

  @override
  String get writingPhrasesClosing => 'Pour finir';

  @override
  String get writingPhrasesForm => 'Les mots du formulaire';

  @override
  String get writingToPhrases => 'Vers les phrases utiles';

  @override
  String get writingToExercises => 'Vers les exercices';

  @override
  String get writingToModel => 'Vers le texte modèle';

  @override
  String get writingToWrite => 'Commencer à écrire';

  @override
  String get writingGapsPrompt =>
      'Complète le message : choisis le bon mot pour chaque blanc.';

  @override
  String get writingOrderPrompt =>
      'Remets le texte en ordre : touche les parties dans le bon ordre.';

  @override
  String get writingOrderReset => 'Recommencer l’ordre';

  @override
  String get writingOrderRight => 'L’ordre est correct.';

  @override
  String get writingOrderWrong =>
      'L’ordre n’est pas correct. Voici le bon ordre :';

  @override
  String get writingModelHint =>
      'C’est un exemple parmi d’autres. Observe la salutation, les connecteurs et la fin.';

  @override
  String get writingEditorHint => 'Écris ici…';

  @override
  String writingTooShort(String words) {
    return 'Écris au moins $words. À l’examen, un texte plus court que la moitié demandée vaut zéro.';
  }

  @override
  String writingTimerStart(String minutes) {
    return 'Lancer le chrono ($minutes)';
  }

  @override
  String get writingTimerLeft => 'Temps restant';

  @override
  String get writingTimerDone =>
      'Le temps est écoulé. Tu peux finir ton texte.';

  @override
  String get writingChecklist => 'Liste de contrôle';

  @override
  String writingCheckPoint(String point) {
    return 'J’ai traité ce point : $point';
  }

  @override
  String get writingDraftSaved => 'Ton texte est enregistré automatiquement.';

  @override
  String get writingFinish => 'J’ai fini d’écrire';

  @override
  String writingFinished(String title) {
    return 'Bravo ! Tu as terminé la tâche « $title ».';
  }

  @override
  String get writingYourText => 'Ton texte';

  @override
  String get writingBackToText => 'Revenir à ton texte';

  @override
  String get writingBackToList => 'Retour aux tâches';

  @override
  String writingFormResult(int correct, int total) {
    return '$correct bonnes réponses sur $total';
  }

  @override
  String get writingFormRetry => 'Corriger les cases fausses';

  @override
  String countTasksOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '$count tâche',
    );
    return '$_temp0';
  }

  @override
  String get aiFeatureWriting => 'Correction des textes';

  @override
  String get aiConsentWriting =>
      'Le texte que tu as écrit est envoyé à notre serveur, puis à la société Anthropic (aux États-Unis) pour être corrigé et évalué. Ni ton nom ni ton e-mail ne sont envoyés : utilise des noms inventés dans le texte.';

  @override
  String get plusBenefitWriting => 'Correction et évaluation de tes textes';

  @override
  String get writingCriterionTask => 'Respect de la consigne';

  @override
  String get writingCriterionCoherence => 'Cohérence et organisation';

  @override
  String get writingCriterionVocabulary => 'Vocabulaire';

  @override
  String get writingCriterionGrammar => 'Grammaire';

  @override
  String get writingAssess => 'Corriger mon texte';

  @override
  String get writingAssessHint =>
      'Correction par l’IA selon quatre critères : consigne, organisation, vocabulaire et grammaire.';

  @override
  String get writingAssessWaiting =>
      'Lecture de ton texte… cela peut prendre une minute.';

  @override
  String writingEstimate(String points, String max) {
    return 'Résultat estimé : $points sur $max';
  }

  @override
  String get writingEstimateNote =>
      'C’est une estimation pour t’entraîner, pas un résultat d’examen.';

  @override
  String get writingNoErrors => 'Aucune erreur trouvée dans ton texte.';

  @override
  String get writingErrors => 'Les erreurs expliquées';

  @override
  String get writingCorrectedText => 'Ton texte corrigé';

  @override
  String get reminderComebackTitle => 'Tu nous manques';

  @override
  String reminderComebackBody(String waiting) {
    return 'Tout est resté là où tu l’as laissé. $waiting';
  }

  @override
  String get reminderComebackTitle2 => 'Reviens quand tu veux';

  @override
  String reminderComebackBody2(String waiting) {
    return '$waiting Cinq minutes, c’est un bon début.';
  }

  @override
  String get reminderComebackTitle3 => 'On commence par du facile ?';

  @override
  String reminderComebackBody3(String waiting) {
    return 'Révise un mot ou deux, puis continue. $waiting';
  }

  @override
  String get reminderComebackTitle4 => 'Ce que tu as appris est toujours là';

  @override
  String reminderComebackBody4(String waiting) {
    return 'Une pause n’efface pas tes progrès. $waiting';
  }

  @override
  String get reminderComebackTitle5 => 'Nouveau jour, nouveau départ';

  @override
  String reminderComebackBody5(String waiting) {
    return '$waiting On est là pour t’aider.';
  }

  @override
  String get reminderEveningTitle => 'Bonsoir';

  @override
  String reminderEveningBody(String waiting) {
    return 'Une phrase en allemand suffit pour finir la journée. $waiting';
  }

  @override
  String get reminderEveningTitle2 => 'Un moment calme pour l’allemand';

  @override
  String reminderEveningBody2(String waiting) {
    return '$waiting Prends ton temps.';
  }

  @override
  String get reminderEveningTitle3 => 'Comment s’est passée ta journée ?';

  @override
  String reminderEveningBody3(String waiting) {
    return 'S’il te reste quelques minutes, un petit exercice suffit. $waiting';
  }

  @override
  String get reminderEveningTitle4 => 'Avant la fin de la journée';

  @override
  String reminderEveningBody4(String waiting) {
    return '$waiting Et si tu es fatigué(e), demain est un autre jour.';
  }

  @override
  String get reminderEveningTitle5 => 'Écoute un peu d’allemand';

  @override
  String reminderEveningBody5(String waiting) {
    return 'Écouter, c’est aussi apprendre. $waiting';
  }

  @override
  String get reminderWeeklyTitle => 'Ta place t’attend';

  @override
  String reminderWeeklyBody(String waiting) {
    return 'Reviens quand tu te sens prêt(e). $waiting';
  }

  @override
  String get reminderWeeklyTitle2 => 'Un bonjour de l’allemand';

  @override
  String reminderWeeklyBody2(String waiting) {
    return '$waiting Pas besoin de tout recommencer.';
  }

  @override
  String get reminderWeeklyTitle3 => 'Cinq minutes cette semaine ?';

  @override
  String reminderWeeklyBody3(String waiting) {
    return 'Une fois par semaine, c’est mieux que rien. $waiting';
  }

  @override
  String get reminderWeeklyTitle4 => 'Ton but est toujours possible';

  @override
  String reminderWeeklyBody4(String waiting) {
    return 'Un petit pas suffit pour reprendre. $waiting';
  }

  @override
  String get streakShieldReady =>
      'Protection prête : elle couvre un jour d’absence';

  @override
  String get streakShieldUsed => 'La protection a sauvé ta série';

  @override
  String dailyToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tâches du jour',
      one: 'Tâche du jour',
    );
    return '$_temp0';
  }

  @override
  String dailyTodayNamed(String title) {
    return 'Tâche du jour : $title';
  }

  @override
  String get dailyTomorrow => 'Nouvelle tâche demain';

  @override
  String get dailyTomorrowBody =>
      'Tu as terminé la tâche du jour. Une nouvelle s’ouvre chaque jour, et tu peux refaire les anciennes quand tu veux.';

  @override
  String dailyRemaining(int count) {
    return 'Restant : $count';
  }

  @override
  String get dailyDone => 'Terminées';

  @override
  String get dailyUpcoming => 'À venir';

  @override
  String get dailyLocked => 'S’ouvre plus tard, une par jour';

  @override
  String get dailyOpensTomorrow => 'S’ouvre demain';

  @override
  String leaderboardClimbed(int rank) {
    return 'Tu es monté à la place $rank !';
  }

  @override
  String leaderboardOvertaken(String name) {
    return '$name t’a dépassé, reviens !';
  }

  @override
  String get playedOnce => 'Écouté une fois';

  @override
  String countExercisesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '$count exercice',
    );
    return '$_temp0';
  }

  @override
  String get listeningName => 'Écoute';

  @override
  String listeningTitle(String level) {
    return 'Écoute $level';
  }

  @override
  String get listeningListIntro =>
      'Lis d’abord les questions, puis écoute et réponds. Après la correction, tu vois le texte et tu l’écoutes phrase par phrase. Un nouvel exercice s’ouvre chaque jour.';

  @override
  String get listeningAllDone =>
      'Tu as terminé tous les exercices d’écoute de ce niveau';

  @override
  String get listeningKindDialogue => 'Conversation courte';

  @override
  String get listeningKindAnnouncement => 'Annonce dans un lieu public';

  @override
  String get listeningKindMessage => 'Message téléphonique';

  @override
  String get listeningKindRadio => 'À la radio';

  @override
  String get listeningKindWeek => 'Conversation sur la semaine';

  @override
  String get listeningKindInterview => 'Interview';

  @override
  String get listeningKindLecture => 'Exposé ou visite guidée';

  @override
  String get listeningKindDiscussion => 'Débat : qui dit quoi ?';

  @override
  String listeningInstruction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Lis d’abord les questions. Tu peux écouter l’enregistrement $count fois.',
      two: 'Lis d’abord les questions. Tu peux écouter l’enregistrement deux fois, comme à l’examen.',
      one: 'Lis d’abord les questions. Tu peux écouter l’enregistrement une seule fois, comme à l’examen.',
    );
    return '$_temp0';
  }

  @override
  String listeningPassed(int percent) {
    return 'Excellent ! $percent% de bonnes réponses. Lis les explications, puis passe au texte.';
  }

  @override
  String listeningFailed(int percent, int pass) {
    return '$percent% de bonnes réponses ; il en faut $pass%. Lis les explications et le texte, puis recommence.';
  }

  @override
  String get listeningToTranscript => 'Voir le texte';

  @override
  String get listeningTranscriptHint =>
      'Écoute le texte en entier ou appuie sur une phrase pour l’entendre seule.';

  @override
  String get listeningPlayTranscript => 'Écouter le texte';

  @override
  String listeningFinished(String title) {
    return 'Bravo ! Tu as terminé l’exercice « $title ».';
  }

  @override
  String listeningNext(String title) {
    return 'Exercice suivant : $title';
  }

  @override
  String get listeningBack => 'Retour aux exercices';

  @override
  String get examChooseTitle => 'Quel examen prépares-tu ?';

  @override
  String practiceExamNumber(int number) {
    return 'Examen d’entraînement $number';
  }

  @override
  String get examNotTaken => 'Pas encore essayé';

  @override
  String examLastPassed(int percent) {
    return 'Réussi · $percent %';
  }

  @override
  String examLastFailed(int percent) {
    return 'Pas encore réussi · $percent %';
  }

  @override
  String listeningIntroPerPart(String button) {
    return 'Appuie sur « $button » pour écouter l’enregistrement en allemand. Le nombre d’écoutes restantes est indiqué à côté de chaque enregistrement.';
  }

  @override
  String get examRuleListeningPerPart =>
      'En écoute, le nombre d’écoutes est limité ; il est indiqué à côté de chaque enregistrement.';

  @override
  String get examRuleSpeaking =>
      'En expression orale, tu enregistres ta réponse, puis tu vois une réponse modèle et une liste de vérification.';

  @override
  String get speakingIntro =>
      'Prépare ta réponse, puis enregistre-la et écoute-toi. Compare-la ensuite à la réponse modèle. L’enregistrement n’est pas conservé et ne quitte pas ton téléphone.';

  @override
  String get speakingPhrases => 'Phrases utiles';

  @override
  String get speakingRecord => 'Enregistre ta réponse';

  @override
  String get speakingRecordAgain => 'Recommence l’enregistrement';

  @override
  String get speakingStop => 'Termine l’enregistrement';

  @override
  String get speakingListenBack => 'Écoute ton enregistrement';

  @override
  String get speakingShowModel => 'Affiche la réponse modèle';

  @override
  String get speakingShowModelWithout =>
      'Affiche la réponse modèle sans enregistrer';

  @override
  String get speakingChecklist => 'Vérifie ta réponse';

  @override
  String get speakingUnscored => 'Tu l’évalues toi-même';

  @override
  String get modelAnswer => 'Réponse modèle';

  @override
  String get skillWriting => 'Écriture';

  @override
  String get skillConversation => 'Conversation';

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get statTotalXp => 'Total des points XP';

  @override
  String get statStreak => 'Jours de la série';

  @override
  String get statLessons => 'Leçons terminées';

  @override
  String get statWords => 'Mots appris';

  @override
  String weeklyChartDay(String day, int xp) {
    return '$day : $xp XP';
  }

  @override
  String get skillsTitle => 'Progression par compétence';

  @override
  String skillsSubtitle(String level) {
    return 'Ce que tu as terminé au niveau $level';
  }

  @override
  String get badgeFirstLessonHow => 'Termine ta première leçon.';

  @override
  String get badgeStreak7How => 'Apprends 7 jours d’affilée.';

  @override
  String get badgeStreak30How => 'Apprends 30 jours d’affilée.';

  @override
  String get badgeWords100How => 'Apprends 100 mots dans les leçons.';

  @override
  String get badgeWords500How => 'Apprends 500 mots dans les leçons.';

  @override
  String get badgeFirstReadingHow => 'Lis un texte et réussis ses questions.';

  @override
  String badgeLevelHow(String level, int percent) {
    return 'Réussis tous les examens de niveau $level avec une moyenne d’au moins $percent %.';
  }

  @override
  String get profilePlanTitle => 'Mon programme et mon niveau';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get motionTitle => 'Animations';

  @override
  String get motionSubtitle =>
      'Les animations de progression et de récompense. Désactive-les pour un écran plus calme.';
}

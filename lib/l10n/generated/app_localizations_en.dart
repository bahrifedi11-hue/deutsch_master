// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Deutsch Master';

  @override
  String get languageTitle => 'Explanation language';

  @override
  String get languageQuestion =>
      'Which language do you want for the explanations?';

  @override
  String get languageNote =>
      'You are always learning German. You can change the explanation language later in “Profile”.';

  @override
  String get languageChange => 'Change';

  @override
  String get languageInTranslation =>
      'Translation in progress (developer mode)';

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
      other: '$count seconds',
      one: '$count second',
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
      other: '$count words',
      one: '$count word',
    );
    return '$_temp0';
  }

  @override
  String countWordsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '$count word',
    );
    return '$_temp0';
  }

  @override
  String countCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '$count card',
    );
    return '$_temp0';
  }

  @override
  String countTextsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count texts',
      one: '$count text',
    );
    return '$_temp0';
  }

  @override
  String countLessonsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lessons',
      one: '$count lesson',
    );
    return '$_temp0';
  }

  @override
  String countExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '$count exercise',
    );
    return '$_temp0';
  }

  @override
  String countAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '$count attempt',
    );
    return '$_temp0';
  }

  @override
  String countAttemptsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '$count attempt',
    );
    return '$_temp0';
  }

  @override
  String countDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String countWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '$count week',
    );
    return '$_temp0';
  }

  @override
  String countTimesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '$count time',
    );
    return '$_temp0';
  }

  @override
  String countTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '$count task',
    );
    return '$_temp0';
  }

  @override
  String countWritingTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count writing tasks',
      one: '$count writing task',
    );
    return '$_temp0';
  }

  @override
  String countReadyExamsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exams available',
      one: '$count exam available',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '$count day in a row',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days in a row',
      one: 'day in a row',
    );
    return '$_temp0';
  }

  @override
  String countCorrectAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correct answers',
      one: '$count correct answer',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navLearn => 'Learn';

  @override
  String get navExams => 'Exams';

  @override
  String get navProgress => 'Progress';

  @override
  String get homeGreeting => 'Hello!';

  @override
  String homeGreetingNamed(String name) {
    return 'Hello $name!';
  }

  @override
  String get dailyGoalTitle => 'Today’s goal';

  @override
  String dailyGoalPlan(String minutes) {
    return 'Your plan: $minutes a day';
  }

  @override
  String get dailyGoalLesson => 'Finish a lesson';

  @override
  String get dailyGoalReview => 'Review your word cards';

  @override
  String get dailyGoalTask =>
      'Do a reading, listening, conversation or writing task';

  @override
  String get dailyGoalAllDone => 'Well done! You reached today’s goal.';

  @override
  String get dailyGoalItemDone => 'Done';

  @override
  String get dailyGoalItemOpen => 'Not done yet';

  @override
  String get homeVocabularyTitle => 'Today’s vocabulary';

  @override
  String get homeVocabularyEmpty =>
      'Your words appear here after you pass your first vocabulary quiz.';

  @override
  String get homeVocabularyStart => 'Start reviewing';

  @override
  String get homeRecommendedTitle => 'Recommended exercises';

  @override
  String homeRecommendedSubtitle(String level) {
    return 'From today’s tasks at your level $level';
  }

  @override
  String get navProfile => 'Profile';

  @override
  String journeyStageOf(int number, int total) {
    return 'Stage $number of $total';
  }

  @override
  String get journeyDream => 'The dream';

  @override
  String get journeyDreamBody =>
      'Your suitcase and passport are ready: the journey starts at home.';

  @override
  String get journeyTravel => 'The trip';

  @override
  String get journeyTravelBody =>
      'From the airport to the plane, then arrival in Frankfurt.';

  @override
  String get journeyFirstDays => 'The first days';

  @override
  String get journeyFirstDaysBody =>
      'A new home, the supermarket, the train: everyday life begins.';

  @override
  String get journeyWork => 'Work or vocational training';

  @override
  String get journeyWorkBody =>
      'The interview, vocational training and new colleagues.';

  @override
  String get journeyUniversity => 'University and friends';

  @override
  String get journeyUniversityBody =>
      'Lectures, the library and long talks with friends.';

  @override
  String get journeyArrival => 'The arrival';

  @override
  String get journeyArrivalBody =>
      'The Brandenburg Gate is ahead of you, and success is close.';

  @override
  String get journeyShowAll => 'Show the whole journey';

  @override
  String get journeyShowLess => 'Show only the current stage';

  @override
  String journeyExams(String level) {
    return '$level exams';
  }

  @override
  String get journeyDestination => 'Berlin: the end of the journey';

  @override
  String journeyDestinationBody(String level) {
    return 'You get there after passing level $level.';
  }

  @override
  String arrivalPassed(String level) {
    return 'You passed all the $level exams!';
  }

  @override
  String arrivalNewStage(String stage) {
    return 'You reached a new stage: $stage';
  }

  @override
  String get arrivalEndTitle => 'You made it to Berlin!';

  @override
  String get arrivalEndBody =>
      'From the first letter to the last level: you completed the whole journey.';

  @override
  String cheerDreamLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A new step towards Germany!',
      '1': 'One more lesson packed in your suitcase.',
      '2': 'Your dream gets closer, lesson by lesson.',
      '3': 'Every great journey starts like this: with a small lesson.',
      '4': 'Your language passport is starting to fill up.',
      '5': 'From your home to Germany, the road is open.',
      'other': 'A strong start! The journey is worth this effort.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Well done! Another word in your suitcase.',
      '1': 'Nice answer, the dream is getting clearer.',
      '2': 'Excellent! You are preparing your trip well.',
      '3': 'A good start, keep it up.',
      '4': 'Your suitcase is filling up with German words.',
      '5': 'Great! Germany is closer than you think.',
      'other': 'Correct! A small step with a big effect.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Another day of learning, and the dream grows.',
      '1': 'Consistency is the best thing you can pack.',
      'other': 'Every day you study brings departure closer.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'You passed! A new stamp in your passport.',
      '1': 'Exam passed, your plane ticket is getting closer.',
      '2': 'You proved that the dream is a real plan.',
      'other': 'A result that opens the airport doors for you.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Your plane is taking off for a new lesson!',
      '1': 'Frankfurt gets closer with every lesson.',
      '2': 'You have passed another gate at the airport.',
      '3': 'A smooth flight and a successful lesson.',
      '4': 'Your seat is booked for the next lesson.',
      '5': 'From the plane window, Germany looks closer.',
      'other': 'One more lesson, and landing is getting near.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Right answer, the flight goes on.',
      '1': 'Excellent! You are flying high today.',
      '2': 'Well done! Soon you will understand airport announcements.',
      '3': 'Correct! No turbulence on this flight.',
      '4': 'Great! Your boarding pass is in your hand.',
      '5': 'Your German is gaining altitude.',
      'other': 'Good answer, keep flying.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Another day on board, with no delay.',
      '1': 'Your flight is on schedule every day, well done!',
      'other': 'Consistency takes the plane to its destination.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A perfect landing! You passed the exam.',
      '1': 'Entry stamp in your passport: passed.',
      '2': 'You passed, and the lights of Frankfurt appear.',
      'other': 'One more exam behind you, a new city ahead.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A new lesson, and the neighbourhood feels familiar.',
      '1': 'One more step in your new life.',
      '2': 'You hung a new lesson on the wall of your home.',
      '3': 'Next train: the next lesson!',
      '4': 'Now you know the way by yourself.',
      '5': 'Your new home is filling up with German.',
      'other': 'Another station reached on time.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Well done! Put that one in your basket.',
      '1': 'Correct! That is how you talk to the neighbours.',
      '2': 'Excellent! You will not get lost at the station.',
      '3': 'Good answer, shopping is getting easier.',
      '4': 'Great! Everyday life in German suits you.',
      '5': 'An answer as precise as a train timetable.',
      'other': 'A new key for your new home.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Another day, and the city knows you better.',
      '1': 'A lovely daily habit, like fresh bread in the morning.',
      'other': 'On time every day, like the train.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'You passed! You are one of the locals now.',
      '1': 'This exam deserves a dinner in your new home.',
      '2': 'The train of success has reached your station.',
      'other': 'Exam passed: your first days are a success.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A new line in your CV.',
      '1': 'One more lesson, and the interview gets easier.',
      '2': 'A new skill that every employer values.',
      '3': 'Today’s task completed with care.',
      '4': 'A new professional step towards your goal.',
      '5': 'Your new colleagues will notice your progress.',
      'other': 'Good training starts with a lesson like this.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A professional answer, well done!',
      '1': 'Correct! That is how you make a good impression.',
      '2': 'Excellent! Your answer is ready for the interview.',
      '3': 'Careful work, keep the same focus.',
      '4': 'Great! Your experience grows every day.',
      '5': 'A new tool in your work bag.',
      'other': 'A clear answer that every colleague understands.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Daily commitment that any employer would like.',
      '1': 'Another day of hard work, and the results show.',
      'other': 'Discipline is the best certificate you have.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'You passed! The contract is ready to sign.',
      '1': 'A result to be proud of in every interview.',
      '2': 'You passed your trial period.',
      'other': 'Exam passed, promotion well deserved.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Another lecture understood right to the end.',
      '1': 'You added a new book to your library.',
      '2': 'A new lesson, and deeper talks with friends.',
      '3': 'Your notes are excellent, and the semester is going well.',
      '4': 'One more step towards graduation day.',
      '5': 'Your seat in the lecture hall is reserved.',
      'other': 'A new idea worth discussing in German.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A strong argument and a correct answer.',
      '1': 'Excellent! This answer would make your professor smile.',
      '2': 'Correct! Debate with your friends with confidence.',
      '3': 'Well done! A point worth writing down.',
      '4': 'Great! You are thinking in German now.',
      '5': 'A university-level answer.',
      'other': 'Precise thinking and precise language.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Full attendance again today.',
      '1': 'Studying every day is the secret of successful students.',
      'other': 'Another day at the library, and your knowledge grows.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'You passed! Your friends are celebrating with you.',
      '1': 'A fine mark on your university record.',
      '2': 'Exam passed, and the graduation cap gets closer.',
      'other': 'A result worthy of your hard work.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A new step towards Berlin!',
      '1': 'The Brandenburg Gate appears on the horizon.',
      '2': 'Another lesson closer to the finish line.',
      '3': 'Your German is worthy of the capital.',
      '4': 'The last metres are the best part of the journey.',
      '5': 'From the dream to Berlin: you are almost there.',
      'other': 'You lit a new lamp on the road to success.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'A first-class answer, well done!',
      '1': 'Excellent! A precise and natural expression.',
      '2': 'Correct! No detail escapes you.',
      '3': 'Great! You master the finest nuances.',
      '4': 'Berlin applauds this answer.',
      '5': 'The finishing touch of a well-mastered language.',
      'other': 'At this level, you walk through the gate with confidence.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'Another day, and the finish line is closer.',
      '1': 'Consistency has brought you to the gates of Berlin.',
      'other': 'Do not stop now, the view from here is wonderful.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'You passed! Lights fill the sky over Berlin.',
      '1': 'A demanding exam, and a well-deserved success.',
      '2': 'A confident step under the Brandenburg Gate.',
      'other':
          'You are near the end of the journey, with a result to be proud of.',
    });
    return '$_temp0';
  }

  @override
  String get introTunisia => 'Tunisia';

  @override
  String get introGermany => 'Germany';

  @override
  String get introSkip => 'Skip';

  @override
  String get soundTitle => 'Reward sounds';

  @override
  String get soundSubtitle => 'A short tone when you earn points or win.';

  @override
  String get introTitle => 'Play the intro on opening';

  @override
  String get introSubtitle =>
      'A short silent video each time you open the app.';

  @override
  String get homeLevelMapTitle => 'Journey map';

  @override
  String get homeLevelMapSubtitle => 'From the dream to Berlin, stage by stage';

  @override
  String get speakFailed => 'The audio can’t be played on this phone.';

  @override
  String get speakListen => 'Listen';

  @override
  String get locked => 'Locked';

  @override
  String get levelUnlocksAfterPrevious =>
      'Unlocks when you pass the exams of the previous level';

  @override
  String get aboutTitle => 'About the app';

  @override
  String get aboutOpen => 'View';

  @override
  String get aboutDescription => 'Learn German from level A0 to C1.';

  @override
  String get aboutWatchIntro => 'Watch the intro';

  @override
  String get aboutImagesTitle => 'Images and licences';

  @override
  String get aboutFluentEmojiCredit =>
      'Vocabulary images: Fluent Emoji © Microsoft Corporation, under the MIT License.';

  @override
  String get aboutLicenses => 'Licence texts';

  @override
  String get aboutContactTitle => 'Contact';

  @override
  String get aboutContactText =>
      'A question, a problem or feedback? Write to us at:';

  @override
  String get aboutContactCopy => 'Copy the address';

  @override
  String get aboutContactCopied => 'Email address copied.';

  @override
  String get continueTitle => 'Pick up where you left off';

  @override
  String get continueExamReady =>
      'You have finished all the lessons in this level. The next level exam is ready:';

  @override
  String get continueStartExam => 'Start the exam';

  @override
  String get continueAllDone =>
      'Well done! You have finished all the available lessons. New lessons are coming soon.';

  @override
  String get continueReview => 'Review before the level exam';

  @override
  String get continueReviewBreak => 'Review after your break';

  @override
  String continueLesson(int number, String title) {
    return 'Lesson $number: $title';
  }

  @override
  String continueProgress(int done, String total) {
    return '$done of $total completed';
  }

  @override
  String get continueAction => 'Continue';

  @override
  String get continueTomorrow =>
      'You have finished two new lessons today, which is the daily limit. This lesson unlocks tomorrow; until then, review your words in “Learn”.';

  @override
  String get speechNoPermission =>
      'You haven’t allowed the microphone. Open your phone’s settings, then Apps, then this app, then Permissions, allow the microphone and try again.';

  @override
  String speechNoService(String google, String play) {
    return 'This phone has no speech recognition service. Install or update the $google app from $play, then try again.';
  }

  @override
  String speechNoGerman(String google, String deutsch) {
    return 'German is not installed in the speech recognition service. Open the settings of the $google app, then Voice, add German ($deutsch) and try again.';
  }

  @override
  String speechServiceNoResponse(String google) {
    return 'The speech recognition service is not responding on this phone. Check that the $google app is installed and up to date and that you are connected to the internet, then try again.';
  }

  @override
  String speechNoSound(String wait) {
    return 'No sound was picked up in $wait. Speak clearly and close to the microphone, check your internet connection and try again.';
  }

  @override
  String get speechRetry => 'Try again';

  @override
  String countSecondsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '$count second',
    );
    return '$_temp0';
  }

  @override
  String get back => 'Back';

  @override
  String get save => 'Save';

  @override
  String get next => 'Next';

  @override
  String stepOf(int step, int total) {
    return '$step of $total';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get goalStudy => 'Studying';

  @override
  String get goalWork => 'Work';

  @override
  String get goalExam => 'A language exam';

  @override
  String get goalTravel => 'Travel';

  @override
  String get goalLearning => 'Just to learn';

  @override
  String goalStudyIn(String country) {
    return 'Studying in $country';
  }

  @override
  String goalExamFormat(String format) {
    return '$format exam';
  }

  @override
  String get countryGermany => 'Germany';

  @override
  String get countryAustria => 'Austria';

  @override
  String get countrySwitzerland => 'Switzerland';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get planTitle => 'My goals and my time';

  @override
  String get planEmpty => 'You haven’t set your goals yet.';

  @override
  String planGoalLine(String goal) {
    return 'Goal: $goal';
  }

  @override
  String planMinutesLine(String minutes) {
    return 'Every day: $minutes';
  }

  @override
  String planDaysLine(String days) {
    return 'Days: $days';
  }

  @override
  String planTimeLine(String time) {
    return 'Time: $time';
  }

  @override
  String get planEdit => 'Edit';

  @override
  String get onboardingTitle => 'Welcome';

  @override
  String onboardingStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to Deutsch Master!';

  @override
  String onboardingWelcomeBody(String level) {
    return 'Here you learn German step by step, from zero to $level: short lessons, vocabulary with audio, texts to read and exams.';
  }

  @override
  String get onboardingWelcomeNote =>
      'Answer a few questions so that we can prepare your plan.';

  @override
  String get nameLabel => 'Your name (optional)';

  @override
  String get nameNote => 'Only used to greet you. It stays on this phone.';

  @override
  String get nameTitle => 'My name';

  @override
  String get nameEmpty => 'You have not written a name.';

  @override
  String get accountOr => 'or';

  @override
  String get accountHaveProgress => 'I already have an account';

  @override
  String get accountRestored => 'Your progress is back.';

  @override
  String get accountNoProgress =>
      'There is no saved progress in this account. Go back and continue the steps.';

  @override
  String get nameEdit => 'Edit name';

  @override
  String get onboardingGoalQuestion => 'Why are you learning German?';

  @override
  String get onboardingMinutesQuestion =>
      'How many minutes a day do you want to learn?';

  @override
  String get minutesLight => 'Light';

  @override
  String get minutesMedium => 'Medium';

  @override
  String get minutesSerious => 'Serious';

  @override
  String get minutesIntense => 'Intensive';

  @override
  String get onboardingScheduleQuestion => 'When do you study?';

  @override
  String get onboardingScheduleNote =>
      'Choose your study days and time. We will remind you on those days, at that time.';

  @override
  String get onboardingPickDay => 'Choose at least one day.';

  @override
  String get onboardingStudyTime => 'Study time';

  @override
  String get onboardingStartNote =>
      'You can change your goals and your time later in “Profile”.';

  @override
  String get skillGrammar => 'Grammar';

  @override
  String get skillVocabulary => 'Vocabulary';

  @override
  String get skillReading => 'Reading';

  @override
  String get skillListening => 'Listening';

  @override
  String get badgeFirstLessonTitle => 'First lesson';

  @override
  String get badgeFirstLessonDescription => 'You finished your first lesson.';

  @override
  String get badgeStreak7Title => 'A week in a row';

  @override
  String get badgeStreak7Description => 'You studied 7 days in a row.';

  @override
  String get badgeStreak30Title => 'A month in a row';

  @override
  String get badgeStreak30Description => 'You studied 30 days in a row.';

  @override
  String get badgeWords100Title => '100 words';

  @override
  String get badgeWords100Description => 'You have learned 100 words.';

  @override
  String get badgeWords500Title => '500 words';

  @override
  String get badgeWords500Description => 'You have learned 500 words.';

  @override
  String get badgeFirstReadingTitle => 'First text';

  @override
  String get badgeFirstReadingDescription =>
      'You read and passed your first text.';

  @override
  String badgeLevelTitle(String level) {
    return 'Level $level';
  }

  @override
  String badgeLevelDescription(String level) {
    return 'You passed level $level.';
  }

  @override
  String get reminderStudyTitle => 'Time for German';

  @override
  String get reminderLaterTitle => 'You haven’t studied yet today';

  @override
  String reminderLaterBody(String waiting) {
    return 'There is still time. $waiting';
  }

  @override
  String get reminderStreakTitle => 'Your streak is going well';

  @override
  String reminderStreakBody(String days, String waiting) {
    return 'You have studied $days. $waiting A few minutes keep it going.';
  }

  @override
  String get reminderStudyTitle2 => 'Your date with German';

  @override
  String reminderStudyBody2(String waiting) {
    return 'A few minutes are enough today. $waiting';
  }

  @override
  String get reminderStudyTitle3 => 'One small step every day';

  @override
  String reminderStudyBody3(String waiting) {
    return '$waiting Start now, even with a single exercise.';
  }

  @override
  String get reminderStudyTitle4 => 'Are you ready?';

  @override
  String reminderStudyBody4(String waiting) {
    return 'It’s your study time. $waiting';
  }

  @override
  String get reminderStudyTitle5 => 'German is waiting for you';

  @override
  String reminderStudyBody5(String waiting) {
    return 'Carry on where you stopped. $waiting';
  }

  @override
  String get reminderStudyTitle6 => 'A few minutes, a big difference';

  @override
  String reminderStudyBody6(String waiting) {
    return '$waiting Repetition is the key to a language.';
  }

  @override
  String get reminderStudyTitle7 => 'Get closer to your goal';

  @override
  String reminderStudyBody7(String waiting) {
    return 'Every lesson brings you closer to your goal. $waiting';
  }

  @override
  String get reminderLaterTitle2 => 'Your day isn’t over yet';

  @override
  String reminderLaterBody2(String waiting) {
    return '$waiting A few minutes are enough.';
  }

  @override
  String get reminderLaterTitle3 => 'Did you forget German today?';

  @override
  String reminderLaterBody3(String waiting) {
    return 'No problem, start now. $waiting';
  }

  @override
  String get reminderLaterTitle4 => 'A second chance today';

  @override
  String reminderLaterBody4(String waiting) {
    return '$waiting One exercise is better than none.';
  }

  @override
  String get reminderLaterTitle5 => 'A German break?';

  @override
  String reminderLaterBody5(String waiting) {
    return 'Take a moment and learn a little. $waiting';
  }

  @override
  String get reminderStreakTitle2 => 'A nice streak, keep going';

  @override
  String reminderStreakBody2(String days, String waiting) {
    return 'You have studied $days. One exercise is enough today. $waiting';
  }

  @override
  String get reminderStreakTitle3 => 'One more day in your streak';

  @override
  String reminderStreakBody3(String days, String waiting) {
    return 'You have studied $days, well done! $waiting';
  }

  @override
  String get reminderStreakTitle4 => 'Your streak is waiting';

  @override
  String reminderStreakBody4(String days, String waiting) {
    return 'You have studied $days. A few minutes keep it going. $waiting';
  }

  @override
  String get reminderStreakTitle5 => 'Add a day to your streak';

  @override
  String reminderStreakBody5(String waiting, String days) {
    return '$waiting You have studied $days, and today can be one more.';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEnable => 'Turn on notifications';

  @override
  String get notificationsStudy => 'Study time reminder';

  @override
  String get notificationsStreak => 'Evening streak alert';

  @override
  String get notificationsLimits =>
      'Three notifications a day at most, and nothing between 10 pm and 8 am.';

  @override
  String notificationsShifted(String chosen, String time) {
    return 'Your study time is $chosen, so the reminder comes at $time.';
  }

  @override
  String get notificationsNoPlan =>
      'Choose your study days and time to get reminders.';

  @override
  String get notificationsBlocked =>
      'Notifications are not allowed on your phone.';

  @override
  String get notificationsAllow => 'Allow notifications';

  @override
  String get notificationsOpenSettings => 'Open phone settings';

  @override
  String get notificationsChangeTime => 'Change days and time';

  @override
  String get notificationsOfferTitle => 'Shall we remind you to study?';

  @override
  String get notificationsOfferBody =>
      'You get a short reminder on the days and at the time you chose. You can turn it off at any time in “Profile”.';

  @override
  String get notificationsOfferAccept => 'Yes, remind me';

  @override
  String get notificationsOfferLater => 'Later';

  @override
  String get reminderChannelName => 'Study reminders';

  @override
  String get reminderChannelDescription =>
      'A reminder at your study time and when your streak is about to end';

  @override
  String waitingLesson(String lesson) {
    return 'The lesson “$lesson” is waiting for you.';
  }

  @override
  String waitingCards(String cards) {
    return 'You have $cards to review.';
  }

  @override
  String waitingMistakes(String questions) {
    return 'Your mistake notebook has $questions to practise.';
  }

  @override
  String get waitingAnything => 'Review your words or read a text.';

  @override
  String get streakStart => 'Start your streak today';

  @override
  String get streakKeep => 'Study today to keep it going';

  @override
  String xpToday(int cap, int total) {
    return 'XP today out of $cap\nTotal: $total';
  }

  @override
  String get weeklyTitle => 'Weekly report';

  @override
  String weeklyRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String get weeklyEmpty => 'No activity this week. Start today!';

  @override
  String get weeklyLessons => 'Lessons completed this week';

  @override
  String get weeklyWords => 'New words this week';

  @override
  String get weeklyXp => 'XP points this week';

  @override
  String get weeklyActiveDays => 'Study days';

  @override
  String weeklyActiveDaysValue(int days, int total) {
    return '$days of $total';
  }

  @override
  String weeklyWeakest(String skill, int percent) {
    return 'Weakest skill: $skill ($percent%)';
  }

  @override
  String get suggestGrammar => 'Practise your grammar mistakes';

  @override
  String get suggestVocabulary => 'Review your word cards';

  @override
  String get suggestReading => 'Read a text';

  @override
  String get suggestListening => 'Practise listening in your mistake notebook';

  @override
  String badgesTitle(int earned, int total) {
    return 'Badges ($earned of $total)';
  }

  @override
  String badgeEarnedOn(String description, String date) {
    return '$description ($date)';
  }

  @override
  String get mistakesTitle => 'Mistake notebook';

  @override
  String get mistakesNone => 'No mistakes yet';

  @override
  String mistakesToReview(String questions) {
    return '$questions to practise';
  }

  @override
  String get mistakesEmpty =>
      'No mistakes yet. Every question you get wrong is kept here until you answer it correctly on two different days.';

  @override
  String get mistakesRule =>
      'A question leaves the notebook after two correct answers on two different days.';

  @override
  String mistakesPractice(int count) {
    return 'Practise my mistakes ($count)';
  }

  @override
  String get lessonFallback => 'Lesson';

  @override
  String mistakesLessonLine(String questions, int leaving) {
    return '$questions · $leaving about to leave';
  }

  @override
  String get mistakesPracticeTitle => 'Mistake practice';

  @override
  String get finished => 'I’m done';

  @override
  String get mistakesBack => 'Back to the notebook';

  @override
  String mistakesSummary(int correct, int total) {
    return 'You answered $correct of $total correctly.';
  }

  @override
  String get mistakesCleared =>
      'Questions you got right on two different days have left the notebook.';

  @override
  String questionOf(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String levelCounts(int lessons, int totalLessons, int exams, int totalExams) {
    return 'Lessons $lessons/$totalLessons · Exams $exams/$totalExams';
  }

  @override
  String get lessonClose => 'Close the lesson';

  @override
  String lessonNumber(int number) {
    return 'Lesson $number';
  }

  @override
  String get lessonReviewBanner =>
      'Review before the level exam: repeat the explanation, the exercises and the grammar test, then the lesson’s words and their test.';

  @override
  String get lessonDoneBanner =>
      'Lesson completed. You can repeat any step to review.';

  @override
  String get lessonNext => 'Next lesson';

  @override
  String get lessonNextTomorrow =>
      'You have finished two new lessons today. The next lesson unlocks tomorrow; until then, review your words.';

  @override
  String get quizAfterGrammar => 'Unlocks when you pass the grammar test';

  @override
  String get quizPassed => 'Passed';

  @override
  String quizPassedBest(int percent) {
    return 'Passed · best score $percent%';
  }

  @override
  String attemptsLeft(int left, int total) {
    return 'Attempts left: $left of $total';
  }

  @override
  String quizSupportFirst(int left, int total) {
    return 'Attempts left: $left of $total · finish the support exercises first';
  }

  @override
  String get quizAfterGrammarStudy =>
      'Unlocks after the explanation and the exercises';

  @override
  String get quizAfterVocabularyStudy =>
      'Unlocks after the lesson’s words and their exercises';

  @override
  String quizInfo(String questions, int percent, int left, int total) {
    return '$questions · pass mark $percent% · attempts left: $left of $total';
  }

  @override
  String get lessonPartGrammar => '1. Grammar';

  @override
  String lessonPartVocabulary(String words) {
    return '2. Vocabulary ($words)';
  }

  @override
  String restudyGrammar(String attempts) {
    return 'You have used all three attempts. Repeat the explanation and the exercises to get $attempts more.';
  }

  @override
  String restudyVocabulary(String attempts) {
    return 'You have used all three attempts. Repeat the lesson’s words to get $attempts more.';
  }

  @override
  String get stageGrammarStudy => 'Explanation and exercises';

  @override
  String get stageVocabularyStudy => 'Lesson words and exercises';

  @override
  String stageGrammarStudyInfo(String exercises) {
    return 'Explanation and examples, then $exercises with feedback after each answer';
  }

  @override
  String get stageVocabularyStudyInfo =>
      'Words with audio and an example, then exercises with feedback';

  @override
  String get wordMatchTitle => 'Match the words';

  @override
  String get wordMatchInfo => 'Extra exercise, no score';

  @override
  String get wordMatchPrompt => 'Match each word with its meaning';

  @override
  String wordMatchRound(int round, int total) {
    return 'Round $round of $total';
  }

  @override
  String wordMatchDone(String words) {
    return 'Well done! You matched $words with their meanings.';
  }

  @override
  String get wordMatchAgain => 'Play again';

  @override
  String get stageSupport => 'Support exercises';

  @override
  String get stageSupportInfo =>
      'On what you got wrong, before the next attempt';

  @override
  String get grammarQuiz => 'Grammar test';

  @override
  String get vocabularyQuiz => 'Vocabulary test';

  @override
  String get close => 'Close';

  @override
  String quizHeader(String title, int number, int total) {
    return '$title · question $number of $total';
  }

  @override
  String get quizStart => 'Start the test';

  @override
  String quizIntro(String questions, int percent, int needed, int total) {
    return '$questions, with no feedback during the test.\nYou need at least $percent% ($needed of $total).';
  }

  @override
  String get backToLesson => 'Back to the lesson';

  @override
  String get quizLessonDone => 'Well done! Lesson completed.';

  @override
  String get quizGrammarPassed =>
      'Well done! You passed the grammar. Now move on to the lesson’s vocabulary.';

  @override
  String get quizVocabularyPassed => 'Well done! You passed the vocabulary.';

  @override
  String quizFailedSupport(int percent, int left, String attempts) {
    return 'You need at least $percent%. You have $left of $attempts left. Before the next attempt, do the support exercises on what you got wrong.';
  }

  @override
  String quizRestudyGrammar(String attempts) {
    return 'You have used all three attempts. Repeat the explanation and the exercises, and you will get $attempts more.';
  }

  @override
  String quizRestudyVocabulary(String attempts) {
    return 'You have used all three attempts. Repeat the lesson’s words and their exercises, and you will get $attempts more.';
  }

  @override
  String get quizRedoLesson => 'Repeat the lesson';

  @override
  String get quizRedoWords => 'Repeat the lesson’s words';

  @override
  String get result => 'Result';

  @override
  String correctOf(String correct, int total) {
    return '$correct of $total';
  }

  @override
  String get quizDailyLimit =>
      'You have finished two new lessons today, which is the daily limit. The next lesson unlocks tomorrow.';

  @override
  String exerciseOf(int number, int total) {
    return 'Exercise · $number of $total';
  }

  @override
  String get studyFinishGrammar =>
      'I’ve finished the explanation and the exercises';

  @override
  String get studyFinishVocabulary => 'I’ve finished the lesson’s words';

  @override
  String get supportIntroGrammar =>
      'Before the next attempt, practise the points you got wrong. After each answer you will see the rule explained.';

  @override
  String get supportIntroVocabulary =>
      'Before the next attempt, practise the words you got wrong. After each answer you will see the meaning and the rule.';

  @override
  String supportOf(int number, int total) {
    return 'Support · $number of $total';
  }

  @override
  String get supportFinish => 'I’ve finished the support exercises';

  @override
  String explanationOf(int number, int total) {
    return 'Explanation · $number of $total';
  }

  @override
  String get examples => 'Examples';

  @override
  String get startExercises => 'Start the exercises';

  @override
  String lessonWords(String words) {
    return 'Lesson words · $words';
  }

  @override
  String get start => 'Start';

  @override
  String get examplesIntro =>
      'Read each sentence in German, then look at its translation.';

  @override
  String get wordsIntro =>
      'Listen to each word and read its meaning and example. Learn nouns with their article and their plural.';

  @override
  String wordPlural(String plural) {
    return 'Plural: $plural';
  }

  @override
  String get wordNoPlural => 'Usually no plural';

  @override
  String get pronunciationPractice => 'Practise your pronunciation';

  @override
  String pronunciationHint(String hint) {
    return 'Pronunciation: $hint';
  }

  @override
  String get check => 'Check';

  @override
  String get typeHere => 'Type here';

  @override
  String umlautHint(String letters, String replacements) {
    return 'You can type $letters like this: $replacements';
  }

  @override
  String get fillBlankPrompt => 'Fill in the gap:';

  @override
  String get wordOrderPrompt => 'Put the words in order to make the sentence:';

  @override
  String get answerCorrect => 'Correct, well done!';

  @override
  String get answerWrong => 'Wrong answer';

  @override
  String get yourAnswer => 'Your answer:';

  @override
  String get correctAnswer => 'The correct answer:';

  @override
  String get why => 'Why?';

  @override
  String get rule => 'The rule';

  @override
  String get proceed => 'Continue';

  @override
  String get dailyReview => 'Daily review';

  @override
  String cardOf(int number, int total) {
    return 'Card $number of $total';
  }

  @override
  String get flipCard => 'Turn the card over';

  @override
  String get forgot => 'I forgot';

  @override
  String get remembered => 'I remembered';

  @override
  String get reviewHint =>
      'Try to remember the meaning, then turn the card over.';

  @override
  String get reviewFinished => 'Review finished';

  @override
  String get reviewNoCards => 'No cards to review today.';

  @override
  String reviewSummary(int remembered, String words) {
    return 'You remembered $remembered of $words.';
  }

  @override
  String reviewMastered(int mastered) {
    return 'Words mastered in total: $mastered. The words you forgot come back tomorrow, and the ones you remembered come back later.';
  }

  @override
  String vocabularyTitle(String level) {
    return '$level vocabulary';
  }

  @override
  String vocabularyMastered(int mastered, String words) {
    return '$mastered mastered of $words';
  }

  @override
  String vocabularyLearned(String words) {
    return 'You have learned $words in the lessons. A word counts as mastered when you remember it three times in a row in the review.';
  }

  @override
  String get noReviewToday => 'No review today';

  @override
  String dailyReviewCards(String cards) {
    return 'Daily review · $cards';
  }

  @override
  String get notStudiedYet => 'Not studied yet';

  @override
  String get mastered => 'Mastered';

  @override
  String get pronunciationListenOnly =>
      'You can now listen to the word and repeat it out loud.';

  @override
  String get pronunciationStepWord => '1. Listen to the word, then say it.';

  @override
  String get pronunciationStepSentence =>
      '2. Listen to the example sentence, then say it.';

  @override
  String get pronunciationNothingHeard =>
      'I didn’t hear anything. Move closer to the microphone and try again.';

  @override
  String pronunciationExcellent(int percent) {
    return 'Excellent! Pronunciation: $percent%.';
  }

  @override
  String pronunciationScore(int percent) {
    return 'Pronunciation: $percent%. Words in red are wrong, and crossed-out words were not heard.';
  }

  @override
  String pronunciationHeard(String heard) {
    return 'I heard: $heard';
  }

  @override
  String get pronunciationSpeak => 'Speak';

  @override
  String get pronunciationAgain => 'Again';

  @override
  String get pronunciationToSentence => 'Go to the sentence';

  @override
  String pronunciationSummary(int word, int sentence) {
    return 'Word: $word% · Sentence: $sentence%';
  }

  @override
  String get pronunciationAllGood => 'Excellent pronunciation!';

  @override
  String get pronunciationTryAgain =>
      'Listen again and repeat clearly to improve your score.';

  @override
  String get pronunciationRestart => 'Start again from the beginning';

  @override
  String get devModeTitle => 'Developer mode';

  @override
  String get devModeSubtitle =>
      'Skips the limit of two lessons a day and unlocks all the practice exams.';

  @override
  String devCompleteTitle(String level) {
    return 'Complete all the $level lessons';
  }

  @override
  String get devCompleteSubtitle =>
      'Shown in the debug version only; saved as normal progress.';

  @override
  String get devComplete => 'Complete';

  @override
  String get devPreviewTitle => 'Try the start as a new student';

  @override
  String get devPreviewSubtitle =>
      'All the first screens, from the beginning. Your progress and account don’t change.';

  @override
  String get devPreviewStart => 'Try';

  @override
  String get devPreviewNote => 'Preview: nothing is saved or sent';

  @override
  String get devPreviewExit => 'Exit';

  @override
  String get devComebackTitle => 'Try the comeback test';

  @override
  String get devComebackSubtitle =>
      'As if you were away for 7 or 30 days. Nothing is saved.';

  @override
  String weekOf(int week, int total) {
    return 'Week $week of $total';
  }

  @override
  String weekOver(int week, String weeks) {
    return 'Week $week · suggested length: $weeks';
  }

  @override
  String get dailyLimit => 'Two new lessons a day at most';

  @override
  String dailyLimitDone(int done) {
    return 'Two new lessons a day at most · today: $done';
  }

  @override
  String dailyReviewColon(String cards) {
    return 'Daily review: $cards';
  }

  @override
  String readingsPassed(int passed, String texts) {
    return '$passed passed of $texts';
  }

  @override
  String readingNext(String title) {
    return 'Next text: $title';
  }

  @override
  String get readingsAfterLessons => 'Texts unlock as you finish the lessons';

  @override
  String get readingNoneNew => 'No new text for now';

  @override
  String levelUnlocksAfter(String level) {
    return 'Unlocks when you pass the exams of level $level';
  }

  @override
  String get levelExamsTitle => 'Level exams';

  @override
  String get levelPassed => 'Level passed';

  @override
  String levelExamsLocked(int done, int total) {
    return 'Locked · finish all the lessons first ($done/$total)';
  }

  @override
  String levelExamsRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
    String attempts,
  ) {
    return 'You pass an exam with $examPercent% overall and $sectionPercent% in each section. You pass the level when you have passed all the exams with an average of at least $averagePercent%. Each exam: $attempts.';
  }

  @override
  String get examsPassedLabel => 'Passed';

  @override
  String get averageLabel => 'Average';

  @override
  String get attemptsLeftLabel => 'Attempts left';

  @override
  String get examPassedEarlierVersion =>
      'Passed (in an earlier version of the app)';

  @override
  String reviewFirst(String lessons) {
    return 'Review first: $lessons';
  }

  @override
  String examReady(int left, int total) {
    return 'Ready · attempts left: $left of $total';
  }

  @override
  String examLastAttempt(int percent, int left, int total) {
    return 'Last attempt $percent% · attempts left: $left of $total';
  }

  @override
  String get lessonReviewNeeded => 'Needs review for the level exam';

  @override
  String get lessonCompleted => 'Completed';

  @override
  String lessonCompletedScore(int percent) {
    return 'Completed · $percent%';
  }

  @override
  String get lessonAvailable => 'Available';

  @override
  String get lessonTomorrow => 'Unlocks tomorrow · two new lessons a day';

  @override
  String get lessonLocked => 'Locked · finish the previous lesson';

  @override
  String readingTitle(String level) {
    return '$level reading';
  }

  @override
  String readingIntro(int quizPercent, int aloudPercent) {
    return 'Listen to the text and read it, answer the comprehension questions ($quizPercent% to pass), then read it out loud ($aloudPercent% to pass). A new text opens every day, after the lesson before it.';
  }

  @override
  String readingAfterLesson(int number) {
    return 'Unlocks after lesson $number';
  }

  @override
  String get readAloudSkipped => 'Reading out loud: skipped';

  @override
  String readAloudPercent(int percent) {
    return 'Reading out loud: $percent%';
  }

  @override
  String readingStatus(int quizPercent, String aloud) {
    return 'Comprehension: $quizPercent% · $aloud';
  }

  @override
  String get readingListenRead => 'Listen and read';

  @override
  String get readingToQuiz => 'To the comprehension questions';

  @override
  String get readingToAloud => 'To reading out loud';

  @override
  String get tryAgain => 'Try again';

  @override
  String get readingQuestions => 'Comprehension questions';

  @override
  String get readingText => 'The text';

  @override
  String readingAloudHint(int percent) {
    return 'After the comprehension questions, you read the text out loud. You get to that step with at least $percent%.';
  }

  @override
  String readingQuizPassed(int percent) {
    return 'Well done! You answered $percent% of the questions correctly.';
  }

  @override
  String readingQuizFailed(int percent, int needed) {
    return 'Your score is $percent%, and you need at least $needed%. Read the text again, then try again.';
  }

  @override
  String get readingSkipAloud => 'Skip reading out loud';

  @override
  String get readingSkipNote =>
      'If you skip this step, the text counts with your score in the comprehension questions.';

  @override
  String get readingAloudTitle => 'Read out loud';

  @override
  String get stop => 'Stop';

  @override
  String get readingStart => 'Start reading';

  @override
  String get finish => 'Finish';

  @override
  String get readingAgain => 'Read again';

  @override
  String readingRetryWords(String words) {
    return 'Before the result: these words were not heard at the beginning of the sentence, because the microphone was restarting. Read them again: $words';
  }

  @override
  String readingSentenceFailed(int number, int percent, int needed) {
    return 'Sentence $number not passed: you read $percent% of its words correctly, and you need $needed%. Read it again from the beginning, or skip it (it will count as wrong).';
  }

  @override
  String get readingSentenceWrong =>
      'You didn’t read the sentence correctly. Try again.';

  @override
  String readingPaused(String word) {
    return 'The recording stopped before the end of the text. Continue reading from the word $word.';
  }

  @override
  String get readingListening =>
      'I’m listening… Read the highlighted sentence in a clear voice. Once it is read correctly, we move on to the next one.';

  @override
  String readingInstructions(String button, int percent) {
    return 'Press “$button” and read the text sentence by sentence, in a clear voice. You need $percent% of the words to be correct.';
  }

  @override
  String sentenceOf(int number, int total) {
    return 'Sentence $number of $total';
  }

  @override
  String get readingSkipSentence => 'Skip the sentence';

  @override
  String readingAloudPassed(int percent) {
    return 'Excellent! You read $percent% of the words correctly.';
  }

  @override
  String readingAloudFailed(int percent, int needed) {
    return 'You read $percent% of the words correctly, and you need $needed%. Words in red are wrong, and crossed-out words were not heard.';
  }

  @override
  String get mistakes => 'Mistakes';

  @override
  String get notHeard => 'Not heard';

  @override
  String get readingBackToTexts => 'Back to the texts';

  @override
  String get readingPassed => 'You passed this text!';

  @override
  String get readingNotPassed => 'You haven’t passed this text yet.';

  @override
  String readingQuizPercent(int percent) {
    return 'Comprehension questions: $percent%';
  }

  @override
  String get trueOrFalse => 'True or false?';

  @override
  String get readingSpeakInDialog => 'Speak in the Google window';

  @override
  String get readingNow => 'Read now';

  @override
  String get readingWait => 'Wait…';

  @override
  String get explainMistakesTitle => 'Mistakes explained';

  @override
  String get explainMistakes => 'Explain my mistakes';

  @override
  String get sectionGrammar => 'Grammar and vocabulary';

  @override
  String get sectionListening => 'Listening';

  @override
  String get sectionReading => 'Reading';

  @override
  String get sectionWriting => 'Writing';

  @override
  String get sectionSpeaking => 'Speaking';

  @override
  String levelExamTitle(int number, String level) {
    return 'Level exam $number – $level';
  }

  @override
  String practiceExamTitle(String format, int number) {
    return '$format-style practice exam – no. $number';
  }

  @override
  String get guidanceExcellent => 'Excellent';

  @override
  String get guidancePassed => 'Passed';

  @override
  String get guidanceAcceptable => 'Fair';

  @override
  String get guidanceFailed => 'Not passed';

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes and $seconds';
  }

  @override
  String get trueLabel => 'True';

  @override
  String get falseLabel => 'False';

  @override
  String get playing => 'Playing…';

  @override
  String get playedTwice => 'Played twice';

  @override
  String playsLeft(int left) {
    return 'Left: $left';
  }

  @override
  String writingWordCount(int count, String target) {
    return 'Word count: $count (about $target expected)';
  }

  @override
  String get examsDisclaimer =>
      'Original practice tests in the style of well-known language exams. They are not official exams and are not linked to any exam provider.';

  @override
  String get devModeExamsSubtitle =>
      'Unlocks all the exams and skips the limit of two lessons a day. Shown in the debug version only, and not saved.';

  @override
  String examsPassedOf(int passed, int total) {
    return '$passed passed of $total';
  }

  @override
  String practiceExamsLocked(String level) {
    return 'They unlock when you pass level $level in “Learn”.';
  }

  @override
  String get examHonestyNote =>
      'Don’t use a translator or any other tool: in the official exam you will be on your own. Here, they would hide your weak points and cost you marks on exam day.';

  @override
  String get examLeftTitle => 'You left the app during the section';

  @override
  String get examLeftMessage =>
      'Don’t leave the app during the exam. If you leave it again, the section will be handed in automatically with your answers.';

  @override
  String get examSubmittedTitle => 'Section handed in';

  @override
  String get examSubmittedMessage =>
      'You left the app a second time, so the section was handed in automatically.';

  @override
  String get ok => 'OK';

  @override
  String get examFinishSectionQuestion => 'Finish the section?';

  @override
  String examUnanswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You haven’t answered $count questions.',
      one: 'You haven’t answered $count question.',
    );
    return '$_temp0 You can’t come back to this section once you finish it.';
  }

  @override
  String get examFinishSection => 'Finish the section';

  @override
  String get examTimeUp =>
      'The time for this section is up, so it was handed in automatically.';

  @override
  String get cancel => 'Cancel';

  @override
  String get examExitQuestion => 'Leave the test?';

  @override
  String get examExitMessage => 'You will lose your answers from this attempt.';

  @override
  String get exit => 'Leave';

  @override
  String get examRuleTime =>
      'Each section has a time limit; when it ends, the section is handed in automatically.';

  @override
  String get examRuleLeave =>
      'Don’t leave the app during a section: the first time you get a warning; the second time, the section is handed in automatically.';

  @override
  String get examRuleShuffle =>
      'The order of the questions and answers changes with every attempt.';

  @override
  String get examRuleListening =>
      'In the listening section, you can play each recording only twice.';

  @override
  String examRulePassExam(int examPercent, int sectionPercent) {
    return 'You pass this exam with at least $examPercent% overall and at least $sectionPercent% in each section.';
  }

  @override
  String examRulePassLevel(int percent) {
    return 'You pass the level when you have passed all the level exams with an average of at least $percent%. The next level then unlocks in “Learn” and “Exams”.';
  }

  @override
  String examRuleAttempts(String attempts, String attemptsOblique) {
    return 'Each exam: $attempts. After $attempts without passing, you go back to the lessons where you made mistakes, and then you get $attemptsOblique more.';
  }

  @override
  String examRulePassPractice(int percent) {
    return 'You pass with at least $percent% in each marked section.';
  }

  @override
  String get examRuleWriting =>
      'Your writing is saved on your phone and is not marked automatically. After the exam you see a model answer.';

  @override
  String get levelExamHeader => 'Level exam';

  @override
  String get practiceHeader => 'Unofficial practice';

  @override
  String get practiceStart => 'Start the practice test';

  @override
  String get levelExamDescription =>
      'This exam checks what you have learned in all the lessons of the level.';

  @override
  String get practiceDescription =>
      'An original practice test that follows the exam’s format and sections. It is not an official exam and is not linked to any exam provider.';

  @override
  String examLastResult(int percent, String status) {
    return 'Your last result: $percent% · $status';
  }

  @override
  String sectionOf(int number, int total) {
    return 'Section $number of $total';
  }

  @override
  String get showResult => 'Show the result';

  @override
  String get nextSection => 'Next section';

  @override
  String get startSection => 'Start the section';

  @override
  String sectionInfo(String duration, String count) {
    return '$duration · $count';
  }

  @override
  String writingSectionInfo(String duration, String tasks) {
    return '$duration · $tasks · not marked';
  }

  @override
  String listeningIntro(String button, String times) {
    return 'Press “$button” to hear the recording in a German voice. You can play each recording only $times.';
  }

  @override
  String get noGermanVoice =>
      'No German voice was found on your phone. Install German in your phone’s “Text-to-speech” settings, then come back.';

  @override
  String get writingIntro =>
      'Write in German. Your text is saved on your phone, and after the exam you compare it with a model answer.';

  @override
  String sectionHeader(String section, int number, int total) {
    return '$section · section $number of $total';
  }

  @override
  String get examRetry => 'Retake the exam';

  @override
  String get practiceRetry => 'Retake the practice test';

  @override
  String get backToExams => 'Back to the exams';

  @override
  String levelExamResultRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
  ) {
    return 'To pass the exam: at least $examPercent% overall and at least $sectionPercent% in each section. To pass the level: all the level exams passed, with an average of at least $averagePercent%.';
  }

  @override
  String get practiceUnscoredNote =>
      'Writing and speaking are not marked automatically, so they don’t count towards the total.';

  @override
  String get savedUnscored => 'Saved\nnot marked';

  @override
  String get notPassedYet => 'Not passed yet';

  @override
  String practicePassedNote(int percent) {
    return 'You got at least $percent% in each section.';
  }

  @override
  String practiceFailedNote(int percent) {
    return 'You need at least $percent% in each section to pass.';
  }

  @override
  String get guidanceExcellentMessage =>
      'Excellent result! You have mastered the content of this exam.';

  @override
  String get guidancePassedMessage => 'Well done! You passed this exam.';

  @override
  String guidanceAcceptableMessage(int percent) {
    return 'You passed this exam, but your score is below the required average ($percent%). You can retake it to raise your average.';
  }

  @override
  String guidanceReviewMessage(String attempts) {
    return 'You have used all three attempts. Review these lessons (explanation, exercises and both tests), and then you will get $attempts more:';
  }

  @override
  String guidanceFailedMessage(
    int examPercent,
    int sectionPercent,
    int left,
    String attempts,
  ) {
    return 'You need at least $examPercent% overall and $sectionPercent% in each section. You have $left of $attempts left.';
  }

  @override
  String nextLevelUnlocked(String level, String next) {
    return 'You passed level $level! Level $next is now open in “Learn”, and its practice exams in “Exams”.';
  }

  @override
  String levelStanding(
    String level,
    int passed,
    String exams,
    int average,
    int required,
  ) {
    return 'Level $level: $passed passed of $exams, average $average% (you need $required%).';
  }

  @override
  String get total => 'Total';

  @override
  String placementNote(String level) {
    return 'You now start at level $level.';
  }

  @override
  String placementNoteWithReview(String level) {
    return 'You now start at level $level. The levels before it stay open so you can review them whenever you like.';
  }

  @override
  String get placementAppBar => 'Placement test';

  @override
  String get placementTitle => 'Placement test';

  @override
  String get placementStart => 'Start the test';

  @override
  String get placementRetake => 'Retake the test';

  @override
  String placementIntro(String questions) {
    return 'Do you already know some German? Answer $questions on grammar, vocabulary, reading and listening (about 20 minutes).';
  }

  @override
  String placementAdaptive(String level) {
    return 'The test starts at level $level: after a correct answer the questions get harder, and after a wrong one they get easier. The correct answers are not shown during the test.';
  }

  @override
  String placementOutcome(String days) {
    return 'At the end you find out your level and start there. The levels before it stay open for review, but their lessons don’t count as completed. You can retake the test once every $days.';
  }

  @override
  String get placementBeginner => 'I’m a complete beginner';

  @override
  String get placementHonesty =>
      'Answer on your own and without help, so that the level really suits you.';

  @override
  String get comebackTitle => 'Welcome back!';

  @override
  String get comebackName => 'Comeback test';

  @override
  String comebackIntro(String days, String questions, String level) {
    return 'Your last activity was $days ago. Before you continue, answer $questions on the lessons you completed at level $level, to see what you remember.';
  }

  @override
  String comebackRule(int percent) {
    return 'With $percent% or more, you continue where you stopped. Below that, you first review your latest weak lessons.';
  }

  @override
  String comebackRuleLower(int percent, String level) {
    return 'Below $percent%, you go back to level $level.';
  }

  @override
  String get comebackSafe =>
      'Your completed lessons and your points stay saved, whatever the result.';

  @override
  String comebackPassed(int percent) {
    return 'Well done! You got $percent%. Continue where you stopped.';
  }

  @override
  String comebackReview(int percent) {
    return 'You got $percent%. Review these lessons first, then continue:';
  }

  @override
  String comebackLowered(int percent, String level) {
    return 'You got $percent%. You now go back to level $level to strengthen the basics.';
  }

  @override
  String comebackReopenReview(String level) {
    return 'Level $level opens again after you review these lessons:';
  }

  @override
  String comebackReopenExams(String next, String level) {
    return 'Level $next opens again when you pass the level $level exams, or if the placement test puts you there.';
  }

  @override
  String get comebackPreview => 'Preview only: the result is not saved.';

  @override
  String placementQuestionHeader(int number, int total, String skill) {
    return 'Question $number of $total · $skill';
  }

  @override
  String placementPlaysLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left plays left',
      one: '$left play left',
    );
    return 'You can listen twice ($_temp0).';
  }

  @override
  String get placementStartLearning => 'Start learning';

  @override
  String placementYourLevel(String level) {
    return 'Your level: $level';
  }

  @override
  String placementPercent(int percent) {
    return 'You answered $percent% of the questions correctly.';
  }

  @override
  String get placementOfferTitle => 'Do you already know some German?';

  @override
  String get placementOfferBody =>
      'The placement test suggests the right level for you to start at.';

  @override
  String placementStartFrom(String level) {
    return 'Start at level $level';
  }

  @override
  String get placementNotTaken => 'You haven’t taken the test yet.';

  @override
  String placementLastResult(String level, int percent, String date) {
    return 'Last result: $level ($percent%) on $date';
  }

  @override
  String placementRetakeFrom(String date) {
    return 'You can retake the test from $date.';
  }

  @override
  String get contentNotTranslated =>
      'This part has not been translated into your explanation language yet. You can follow it in Arabic by changing the language in “Profile”.';

  @override
  String get inTranslation => 'Being translated';

  @override
  String get articleGenderDer => 'masculine noun';

  @override
  String get articleGenderDie => 'feminine noun';

  @override
  String get articleGenderDas => 'neuter noun';

  @override
  String get vocabMeaningPrompt => 'What does this word mean?';

  @override
  String vocabTranslatePrompt(String meaning) {
    return 'How do you say “$meaning” in German?';
  }

  @override
  String get vocabArticlePrompt => 'What is the article of this noun?';

  @override
  String get vocabPluralPrompt => 'What is the plural of this noun?';

  @override
  String vocabTypeNounPrompt(String meaning) {
    return 'Write in German (without the article): “$meaning”';
  }

  @override
  String vocabTypePrompt(String meaning) {
    return 'Write in German: “$meaning”';
  }

  @override
  String get vocabListeningPrompt => 'Listen, then choose what you heard:';

  @override
  String vocabExample(String example, String translation) {
    return 'Example: [[$example]] — $translation';
  }

  @override
  String vocabMeans(String word, String meaning) {
    return '[[$word]] means “$meaning”.';
  }

  @override
  String vocabArticleExplanation(
    String word,
    String gender,
    String article,
    String display,
  ) {
    return '[[$word]] is a $gender, so its article is [[$article]]: [[$display]]. Learn every noun with its article: in German you can’t always guess the gender from the meaning.';
  }

  @override
  String vocabPluralExplanation(String display, String plural) {
    return 'The plural of [[$display]] is [[$plural]]. The plural article is always [[die]], but the ending changes from noun to noun, so learn it together with the noun.';
  }

  @override
  String vocabTypingNounExplanation(String word, String display) {
    return '[[$word]] is written with a capital letter, because all nouns in German start with one. With its article: [[$display]].';
  }

  @override
  String vocabTypingExplanation(String word, String meaning) {
    return '[[$word]] is spelled this way and means “$meaning”.';
  }

  @override
  String get placementChooseMeaning => 'Choose the correct meaning.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountOptional =>
      'An account is optional. Your progress is always saved on this phone; the account keeps a copy so you can find it on another phone.';

  @override
  String get accountSignInOrUp => 'Sign in or create an account';

  @override
  String get accountManage => 'Manage account';

  @override
  String get accountSignIn => 'Sign in';

  @override
  String get accountRegister => 'Create account';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordHint => 'At least 8 characters.';

  @override
  String get accountShowPassword => 'Show password';

  @override
  String get accountHidePassword => 'Hide password';

  @override
  String get accountForgot => 'Forgot your password?';

  @override
  String get accountHaveOne => 'I already have an account: sign in';

  @override
  String get accountHaveNone => 'I don’t have an account: create one';

  @override
  String get accountGoogle => 'Continue with Google';

  @override
  String get accountPrivacy =>
      'Your email is used to sign you in and to recover your password, and your progress is saved in your account. Once your email is confirmed, your points appear on the weekly leaderboard under a number such as “Student 4821”, without your name; you can turn this off. You can delete your account and its contents here at any time.';

  @override
  String get accountFillBoth => 'Enter your email and password.';

  @override
  String get accountEmailFirst =>
      'Enter your email first, then tap “Forgot your password?”.';

  @override
  String get accountResetSent =>
      'If this email has an account, you will receive a message to change your password. Check your spam folder too.';

  @override
  String get accountSignedInAs => 'You are signed in as';

  @override
  String get accountVerifyNote =>
      'We sent you an email. Open the link in it to confirm your address, then come back here.';

  @override
  String get accountVerifyDone => 'I confirmed my email';

  @override
  String get accountVerifyResend => 'Resend the email';

  @override
  String get accountVerifySent => 'Email sent.';

  @override
  String get accountNotVerifiedYet =>
      'Your email is not confirmed yet. Open the link in the message, then try again.';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteTitle => 'Permanently delete your account?';

  @override
  String get accountDeleteBody =>
      'Your account, your email, the progress saved in it, your leaderboard entry and your number in battles will be deleted from the server. This cannot be undone. Your progress on this phone stays as it is.';

  @override
  String get accountDeleteGoogle =>
      'Google will ask you to choose your account to confirm.';

  @override
  String get accountDeleted =>
      'Your account has been deleted. Your progress is still on this phone.';

  @override
  String get authInvalidEmail => 'This email address is not valid.';

  @override
  String get authWrongCredentials => 'The email or password is incorrect.';

  @override
  String get authEmailInUse =>
      'An account with this email already exists. Sign in or reset your password.';

  @override
  String get authWeakPassword =>
      'This password is too weak: use at least 8 characters.';

  @override
  String get authTooManyRequests =>
      'Too many attempts. Wait a little, then try again.';

  @override
  String get authNetwork =>
      'No internet connection. Your progress is saved on the phone; try again later.';

  @override
  String get authDisabled => 'This account is disabled.';

  @override
  String get authGoogleUnavailable =>
      'Google sign-in is not available right now. Try your email and password.';

  @override
  String get authOtherAccount =>
      'You chose a different account. Choose the one you are signed in with.';

  @override
  String get authUnknown => 'Something went wrong. Try again.';

  @override
  String get syncTitle => 'Saving to your account';

  @override
  String get syncSaving => 'Saving your progress to your account…';

  @override
  String get syncSaved => 'Your progress is saved in your account.';

  @override
  String get syncWaiting =>
      'No connection. Your progress is saved on the phone, and we will save it to your account when you are back online.';

  @override
  String get syncFailed =>
      'Saving to your account failed. Your progress is saved on the phone, and we will try again.';

  @override
  String get syncUpdateNeeded =>
      'The progress in your account comes from a newer version. Update the app to continue saving.';

  @override
  String get syncNow => 'Save now';

  @override
  String get syncOther =>
      'The progress on this phone is linked to another account, so we have not saved it to yours. What would you like to do?';

  @override
  String get syncOtherShort =>
      'The progress on this phone is linked to another account. Open “Manage account” to choose.';

  @override
  String get syncOtherAdd => 'Add it to my account';

  @override
  String get syncOtherReplace => 'Use my account’s progress';

  @override
  String get syncReplaceTitle => 'Replace the progress on this phone?';

  @override
  String get syncReplaceBody =>
      'The progress on this phone will be deleted and replaced by the progress in your account. Anything that was not saved to the other account will be lost for good.';

  @override
  String get syncReplaceConfirm => 'Replace';

  @override
  String get syncReplaceFailed =>
      'Your account’s progress could not be loaded. Nothing has changed on this phone.';

  @override
  String get accountOfferTitle => 'Save your progress in an account';

  @override
  String get accountOfferBody =>
      'If you change phones or delete the app, you will find your progress in your account. The account is optional.';

  @override
  String get accountOfferLater => 'Later';

  @override
  String get leaderboardTitle => 'Weekly leaderboard';

  @override
  String get leaderboardReset => 'It starts again every Monday.';

  @override
  String get leaderboardTileBody =>
      'The top 50 students in XP points this week.';

  @override
  String get leaderboardOpen => 'See the leaderboard';

  @override
  String get leaderboardRefresh => 'Refresh the leaderboard';

  @override
  String leaderboardStudent(int number) {
    return 'Student $number';
  }

  @override
  String get leaderboardJoin => 'Sign in to appear on the leaderboard';

  @override
  String get leaderboardGuest =>
      'The leaderboard shows students who have an account, under a number only, such as “Student 4821”. Your email never appears.';

  @override
  String get leaderboardVerify =>
      'Confirm your email to appear on the leaderboard.';

  @override
  String get leaderboardMyRank => 'Your rank';

  @override
  String get leaderboardYou => 'You';

  @override
  String get leaderboardNoXp =>
      'You have no points this week yet. Do an exercise to enter the leaderboard.';

  @override
  String get leaderboardPending =>
      'Your points will appear on the leaderboard once your progress is saved in your account.';

  @override
  String get leaderboardDenied =>
      'Your points could not be added to the leaderboard. Check the date and time on your phone.';

  @override
  String get leaderboardHiddenNote =>
      'You are not shown on the leaderboard right now.';

  @override
  String get leaderboardShowMe => 'Show me on the leaderboard';

  @override
  String get leaderboardMyName => 'Your name on the leaderboard';

  @override
  String get leaderboardName => 'Nickname';

  @override
  String get leaderboardNameEdit => 'Change nickname';

  @override
  String leaderboardNameHint(String name) {
    return '3 to 20 characters, visible to all students: do not write your full name. If you leave it empty, you appear as “$name”.';
  }

  @override
  String get nicknameLength => 'Write between 3 and 20 characters.';

  @override
  String get nicknameCharacters =>
      'Use only letters, numbers, spaces, “-” and “_”.';

  @override
  String get nicknameForbidden =>
      'This nickname is not allowed. Choose another one.';

  @override
  String get leaderboardSaveFailed =>
      'Could not save. Check your internet connection and try again.';

  @override
  String get leaderboardEmpty =>
      'Nobody is on the leaderboard this week yet. Be the first!';

  @override
  String get leaderboardInvite =>
      'Learning is more fun with friends. Invite a friend and compete this week!';

  @override
  String get leaderboardOffline =>
      'No internet connection. The leaderboard needs a connection.';

  @override
  String get leaderboardFailed =>
      'The leaderboard could not be loaded. Try again later.';

  @override
  String countTopicsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics',
      one: '$count topic',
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
    return '$done done of $topics';
  }

  @override
  String conversationNext(String title) {
    return 'Next topic: $title';
  }

  @override
  String get conversationAllDone => 'You finished every topic in this level';

  @override
  String get conversationIntro =>
      'Listen to the dialogue, practise the useful phrases, then answer the questions out loud. A new topic opens every day.';

  @override
  String get conversationDone => 'Done';

  @override
  String get conversationStepDialogue => 'Dialogue';

  @override
  String get conversationStepPhrases => 'Phrases';

  @override
  String get conversationStepQuestions => 'Questions';

  @override
  String get conversationDialogueHint =>
      'Listen to the whole dialogue, or tap a line to hear it on its own.';

  @override
  String get conversationPlayAll => 'Play the dialogue';

  @override
  String get conversationShowTranslation => 'Show the translation';

  @override
  String get conversationToPhrases => 'To the useful phrases';

  @override
  String get conversationToQuestions => 'To the questions';

  @override
  String get conversationPhrasesHint =>
      'Listen to each phrase, then tap the microphone and say it.';

  @override
  String get conversationQuestionHint =>
      'Answer out loud in a full sentence. Everyone’s answer is different: the app writes what it hears and does not correct it.';

  @override
  String get conversationAnswer => 'Answer out loud';

  @override
  String get conversationAnswerAgain => 'Answer again';

  @override
  String get conversationSpeakNow => 'Speak now';

  @override
  String get conversationHeard => 'This is what the app heard:';

  @override
  String get conversationNoMic =>
      'You can answer out loud and go to the next question without the microphone.';

  @override
  String conversationFinished(String title) {
    return 'Well done! You finished the topic “$title”.';
  }

  @override
  String conversationXp(int xp) {
    return '+$xp XP';
  }

  @override
  String get conversationBack => 'Back to the topics';

  @override
  String get pronunciationSentenceOnly =>
      'Listen to the sentence, then say it.';

  @override
  String get pronunciationListenOnlySentence =>
      'You can still listen to the sentence and repeat it out loud.';

  @override
  String get challengeName => 'Race against the clock';

  @override
  String challengeSummary(String questions, String seconds) {
    return '$questions, $seconds each';
  }

  @override
  String challengeLocked(String lessons) {
    return 'Opens after $lessons of this level';
  }

  @override
  String challengeBest(int points, int max) {
    return 'Best score: $points/$max';
  }

  @override
  String challengeRuleSource(String questions) {
    return '$questions from the lessons you have finished.';
  }

  @override
  String challengeRuleTime(String seconds) {
    return '$seconds per question. When the time is up, the next question comes.';
  }

  @override
  String challengeRulePoints(int count) {
    return '10 points for each correct answer, and up to 20 extra points for speed from $count correct answers.';
  }

  @override
  String challengeRuleXp(int cap, int xp) {
    return 'Challenges give up to $cap XP a day. Today: $xp/$cap';
  }

  @override
  String get challengeStart => 'Start the challenge';

  @override
  String get challengeNewBest => 'New best score!';

  @override
  String challengeCorrect(int correct, int total) {
    return 'Correct answers: $correct/$total';
  }

  @override
  String challengeTime(String seconds) {
    return 'Time: $seconds';
  }

  @override
  String challengeSpeed(int points) {
    return 'Speed points: $points';
  }

  @override
  String challengeXpCapped(int cap) {
    return 'You have reached today’s challenge limit: $cap XP. You can keep playing without XP.';
  }

  @override
  String get challengeWrongAnswers => 'Wrong answers';

  @override
  String get challengeAllCorrect => 'All your answers are correct. Well done!';

  @override
  String get challengeNoAnswer => 'No answer: time ran out';

  @override
  String get challengeAgain => 'Play again';

  @override
  String get challengeExitQuestion => 'Leave the challenge?';

  @override
  String get challengeExitMessage =>
      'Your score will not count. The clock is still running.';

  @override
  String get battleName => 'Battles';

  @override
  String get battleTileBody =>
      'Play against another student with the same questions';

  @override
  String get battleSignIn => 'Sign in to play battles';

  @override
  String get battleGuest =>
      'Battles need an account. Your opponent only sees a number such as “Student 4821”, never your email.';

  @override
  String get battleVerify => 'Confirm your email to play battles.';

  @override
  String get battleMyName => 'Your name in battles';

  @override
  String get battleQuarter => 'Lessons for the questions';

  @override
  String battleQuarterLessons(int from, int to) {
    return '$from to $to';
  }

  @override
  String get battleRandom => 'Random battle';

  @override
  String get battleFriend => 'Challenge a friend';

  @override
  String get battleHaveCode => 'I have a code';

  @override
  String battleRuleSame(String days) {
    return 'You and your opponent get the same questions in the same order. Each plays at any time within $days.';
  }

  @override
  String get battleRuleOnce =>
      'A battle is played once. Your score cannot change after it is sent, and the clock keeps running if you leave the app.';

  @override
  String get battleRuleRandom =>
      'In a random battle you play a student who is waiting for an opponent. If nobody is waiting, you play against another student’s recorded score.';

  @override
  String battleRuleXp(int play, int win, int xp, int cap) {
    return '$play XP from 3 correct answers, and $win more XP if you win, within the challenge limit. Today: $xp/$cap';
  }

  @override
  String get battleMine => 'Your battles';

  @override
  String get battleNone => 'No battles yet. Start the first one!';

  @override
  String get battleRefresh => 'Refresh battles';

  @override
  String battleVs(String name) {
    return 'Against $name';
  }

  @override
  String get battleYourTurn => 'Your turn';

  @override
  String get battleWaitingOpponent => 'Waiting for an opponent';

  @override
  String get battleWaitingPlay => 'Your opponent has not played yet';

  @override
  String get battleWon => 'You won!';

  @override
  String get battleLost => 'You lost';

  @override
  String get battleLostCheer =>
      'Good try! Every battle makes your German stronger. Play again.';

  @override
  String get battleDraw => 'Draw';

  @override
  String get battleRunning =>
      'This battle has started and its clock is still running.';

  @override
  String get battleForfeited => 'Your score did not arrive in time';

  @override
  String get battleMissed => 'Time is over and you did not play';

  @override
  String get battleNoOpponent => 'Time is over and nobody joined';

  @override
  String get battleRecorded => 'Recorded score';

  @override
  String get battleDidNotPlay => 'Did not finish';

  @override
  String get battleDeletedStudent => 'Student who left';

  @override
  String get battleCode => 'Battle code';

  @override
  String get battleCodeHint =>
      'Send the code to your friend. You can play now without waiting.';

  @override
  String get battleCopy => 'Copy';

  @override
  String get battleCopied =>
      'Invitation copied. Paste it into a message to your friend.';

  @override
  String get battleShare => 'Send';

  @override
  String battleInvite(String code) {
    return 'I challenge you on Deutsch Master! Open “Learn”, then “Battles”, then “I have a code”, and type: $code';
  }

  @override
  String get battleStart => 'Start the battle';

  @override
  String get battleExitQuestion => 'Leave the battle?';

  @override
  String get battleExitMessage =>
      'Your answers so far will be sent, and the remaining questions count as wrong. You cannot replay this battle.';

  @override
  String get battleUnsentMessage =>
      'Your score has not arrived yet. If you leave now, you lose the battle.';

  @override
  String get battleSending => 'Sending your score…';

  @override
  String get battleSendFailed =>
      'Your score did not arrive. Check your connection and try again quickly: the clock is still running.';

  @override
  String get battleAlreadyStarted =>
      'You have already started this battle, so it cannot be replayed.';

  @override
  String get battleNotAvailable =>
      'The questions for this battle are not available in this version or language.';

  @override
  String get battleOffline => 'No internet connection. Battles need one.';

  @override
  String get battleFailed => 'Battles could not be reached. Try again later.';

  @override
  String get battleJoinTitle => 'Enter your friend’s code';

  @override
  String get battleJoinHint =>
      '8 letters and digits, or paste the whole message.';

  @override
  String get battleJoin => 'Join';

  @override
  String get battleNotFound => 'There is no battle with this code.';

  @override
  String get battleFull => 'Another student has already joined this battle.';

  @override
  String get battleExpired => 'This battle is over.';

  @override
  String battleLocked(String level, int from, int to) {
    return 'The questions of this battle come from lessons $from to $to of level $level. Finish those lessons first.';
  }

  @override
  String get aiCorrectionTitle => 'Correct my sentence';

  @override
  String get aiCorrectionBody =>
      'Write a sentence in German and get it corrected, with the mistakes explained.';

  @override
  String get aiCorrectionHint => 'Write one or two sentences in German:';

  @override
  String get aiCorrect => 'Correct';

  @override
  String get aiWaiting => 'One moment…';

  @override
  String get aiSentenceRight => 'Your sentence is correct.';

  @override
  String get aiSentenceWrong =>
      'There is a mistake in your sentence. Look at the correction.';

  @override
  String get aiYourSentence => 'Your sentence';

  @override
  String get aiCorrected => 'Correction';

  @override
  String get aiPartnerTitle => 'Conversation partner';

  @override
  String get aiPartnerBody =>
      'Chat in German with an artificial intelligence, in a situation you choose.';

  @override
  String get aiPartnerChoose => 'Choose a situation:';

  @override
  String get aiPartnerIntro =>
      'You are talking to an artificial intelligence, not a person. Start with a greeting in German, and don’t write personal information. The conversation is not kept after you leave.';

  @override
  String get aiYourMistake => 'Correction of your sentence';

  @override
  String get aiSend => 'Send';

  @override
  String get aiPronunciationHint =>
      'Speech recognition doesn’t work on your phone? Record your voice and we’ll check it online (15 seconds at most).';

  @override
  String get aiRecord => 'Record my voice';

  @override
  String get aiMicProblem =>
      'The microphone isn’t available. Allow it in your phone’s settings.';

  @override
  String get aiAutomatic => 'Automatic answer, it can be wrong.';

  @override
  String aiRemaining(int count) {
    return 'Left today: $count.';
  }

  @override
  String get aiNeedsAccount =>
      'This feature needs an account with a confirmed email address.';

  @override
  String get aiConsentTitle => 'Before you start';

  @override
  String get aiConsentSentence =>
      'The sentence you write is sent to our server, then to the company Anthropic (in the United States) to be corrected. Your name and email are not sent.';

  @override
  String get aiConsentPronunciation =>
      'The recording of your voice is sent to our server, then to the company OpenAI (in the United States) to be turned into text. Your name and email are not sent.';

  @override
  String get aiConsentConversation =>
      'Your messages in this conversation are sent to our server, then to the company Anthropic (in the United States) to write the reply. Your name and email are not sent.';

  @override
  String get aiConsentNote =>
      'We don’t keep what you send. Don’t write or say personal information. You can turn this feature off in “My account” at any time.';

  @override
  String get aiAdult => 'I am 18 or older.';

  @override
  String get aiAgree => 'I agree';

  @override
  String get aiReport => 'Report this answer';

  @override
  String get aiReportQuestion =>
      'Is the answer wrong or inappropriate? Its text is sent to us, without your name.';

  @override
  String get aiReportSend => 'Send report';

  @override
  String get aiReportThanks => 'Thank you, we got your report.';

  @override
  String get aiSettingsTitle => 'Artificial intelligence';

  @override
  String get aiSettingsBody =>
      'The features you agreed to. Turn off the ones you don’t want.';

  @override
  String get aiSettingsNone =>
      'You haven’t agreed to any feature, so nothing is sent.';

  @override
  String get aiFeatureSentence => 'Sentence correction';

  @override
  String get aiFeaturePronunciation => 'Online pronunciation check';

  @override
  String get aiFeatureConversation => 'Conversation partner';

  @override
  String get aiProblemOff => 'This feature is off right now. Try again later.';

  @override
  String get aiProblemMinute =>
      'Too many requests in a short time. Wait a minute and try again.';

  @override
  String get aiProblemDaily =>
      'You’ve reached today’s limit. Come back tomorrow.';

  @override
  String get aiProblemGlobal =>
      'Today’s limit for all students has been reached. Come back tomorrow; the rest of the app works as usual.';

  @override
  String get aiProblemRefused =>
      'This text can’t be answered. Try a different one.';

  @override
  String get aiProblemOffline =>
      'The answer didn’t arrive. Check your connection and try again.';

  @override
  String get aiProblemUnknown => 'Something went wrong. Try again later.';

  @override
  String get plusName => 'Subscription';

  @override
  String get plusTileBody => 'All levels from A1 to C1.';

  @override
  String get plusActive => 'Your subscription is active.';

  @override
  String get plusActiveManage =>
      'Your subscription is active. You can manage or cancel it in Google Play.';

  @override
  String get plusHeadline => 'Keep going from A1 to C1';

  @override
  String get plusBenefitLessons => 'All lessons and exams from A1 to C1';

  @override
  String get plusBenefitPractice =>
      'Reading, conversation, word review and battles for these levels';

  @override
  String get plusBenefitCorrection =>
      'Your sentences corrected by artificial intelligence, with the mistakes explained (needs a free account)';

  @override
  String get plusBenefitPartner =>
      'A conversation partner powered by artificial intelligence, from age 18 (needs a free account)';

  @override
  String get plusBenefitPronunciation =>
      'Online pronunciation checks if speech recognition doesn’t work on your phone (needs a free account)';

  @override
  String get plusFreeStays =>
      'Without a subscription, level A0 stays completely free, and your progress is kept at every level.';

  @override
  String plusLevelNeeded(String level) {
    return 'Level $level is part of the subscription.';
  }

  @override
  String get plusAiNeeded =>
      'Artificial intelligence is part of the subscription.';

  @override
  String get plusSee => 'See the subscription';

  @override
  String get plusMonthly => 'Monthly';

  @override
  String get plusYearly => 'Yearly';

  @override
  String plusPerMonth(String price) {
    return '⁨$price⁩ per month';
  }

  @override
  String plusPerYear(String price) {
    return '⁨$price⁩ per year';
  }

  @override
  String plusSaving(int percent) {
    return 'Save $percent% compared with monthly';
  }

  @override
  String get plusSubscribe => 'Subscribe';

  @override
  String get plusRestore => 'Restore my subscription';

  @override
  String plusTermsMonthly(String price) {
    return 'You pay ⁨$price⁩ now, then the subscription renews automatically every month at the same price until you cancel. You can cancel at any time in Google Play; it stays active until the end of the paid period.';
  }

  @override
  String plusTermsYearly(String price) {
    return 'You pay ⁨$price⁩ now, then the subscription renews automatically every year at the same price until you cancel. You can cancel at any time in Google Play; it stays active until the end of the paid period.';
  }

  @override
  String get plusPending =>
      'The payment is pending. The subscription starts once it’s confirmed.';

  @override
  String get plusFailed => 'The subscription didn’t go through. Try again.';

  @override
  String get plusNothingToRestore =>
      'No active subscription was found on this Google Play account.';

  @override
  String get plusNoStore =>
      'The store isn’t responding right now. Check your connection.';

  @override
  String get writingName => 'Writing';

  @override
  String writingTitle(String level) {
    return 'Writing $level';
  }

  @override
  String get writingListIntro =>
      'Practice in the Goethe format. Each task has useful phrases, exercises and a model text, then you write your own. A new task opens every day.';

  @override
  String writingPart(int number) {
    return 'Part $number';
  }

  @override
  String get writingKindForm => 'Form';

  @override
  String get writingKindMessage => 'Message';

  @override
  String get writingKindPost => 'Forum post';

  @override
  String writingWordsAbout(String words) {
    return 'About $words';
  }

  @override
  String writingNext(String title) {
    return 'Next task: $title';
  }

  @override
  String get writingAllDone => 'You have completed all tasks at this level';

  @override
  String get writingStepTask => 'The task';

  @override
  String get writingStepPhrases => 'Useful phrases';

  @override
  String get writingStepExercises => 'Guided exercises';

  @override
  String get writingStepModel => 'Model text';

  @override
  String get writingStepWrite => 'Write your text';

  @override
  String get writingFillForm => 'Fill in the form';

  @override
  String get writingPhrasesOpening => 'To begin';

  @override
  String get writingPhrasesBody => 'For content and opinion';

  @override
  String get writingPhrasesClosing => 'To finish';

  @override
  String get writingPhrasesForm => 'Words on the form';

  @override
  String get writingToPhrases => 'To the useful phrases';

  @override
  String get writingToExercises => 'To the exercises';

  @override
  String get writingToModel => 'To the model text';

  @override
  String get writingToWrite => 'Start writing';

  @override
  String get writingGapsPrompt =>
      'Complete the message: choose the right word for each gap.';

  @override
  String get writingOrderPrompt =>
      'Put the text in order: tap the parts in the right order.';

  @override
  String get writingOrderReset => 'Start the order again';

  @override
  String get writingOrderRight => 'The order is correct.';

  @override
  String get writingOrderWrong =>
      'The order is not correct. This is the right order:';

  @override
  String get writingModelHint =>
      'This is one example of many. Notice the greeting, the linking words and the ending.';

  @override
  String get writingEditorHint => 'Write here…';

  @override
  String writingTooShort(String words) {
    return 'Write at least $words. In the exam a text shorter than half the required length scores zero.';
  }

  @override
  String writingTimerStart(String minutes) {
    return 'Start the timer ($minutes)';
  }

  @override
  String get writingTimerLeft => 'Time left';

  @override
  String get writingTimerDone => 'Time is up. You can still finish your text.';

  @override
  String get writingChecklist => 'Checklist';

  @override
  String writingCheckPoint(String point) {
    return 'I covered this point: $point';
  }

  @override
  String get writingDraftSaved => 'Your text is saved automatically.';

  @override
  String get writingFinish => 'I have finished writing';

  @override
  String writingFinished(String title) {
    return 'Well done! You have completed the task “$title”.';
  }

  @override
  String get writingYourText => 'Your text';

  @override
  String get writingBackToText => 'Back to your text';

  @override
  String get writingBackToList => 'Back to the tasks';

  @override
  String writingFormResult(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String get writingFormRetry => 'Fix the wrong fields';

  @override
  String countTasksOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '$count task',
    );
    return '$_temp0';
  }

  @override
  String get aiFeatureWriting => 'Writing correction';

  @override
  String get aiConsentWriting =>
      'The text you wrote is sent to our server, then to the company Anthropic (in the United States) to be corrected and assessed. Your name and email are not sent, so use made-up names in the text.';

  @override
  String get plusBenefitWriting => 'Correction and assessment of your texts';

  @override
  String get writingCriterionTask => 'Task fulfilment';

  @override
  String get writingCriterionCoherence => 'Coherence and order';

  @override
  String get writingCriterionVocabulary => 'Vocabulary';

  @override
  String get writingCriterionGrammar => 'Grammar';

  @override
  String get writingAssess => 'Correct my text';

  @override
  String get writingAssessHint =>
      'AI correction on four criteria: task, order, vocabulary and grammar.';

  @override
  String get writingAssessWaiting =>
      'Reading your text… this can take a minute.';

  @override
  String writingEstimate(String points, String max) {
    return 'Estimated result: $points out of $max';
  }

  @override
  String get writingEstimateNote =>
      'This is an estimate for practice, not an exam result.';

  @override
  String get writingNoErrors => 'No mistakes found in your text.';

  @override
  String get writingErrors => 'Mistakes explained';

  @override
  String get writingCorrectedText => 'Your corrected text';

  @override
  String get reminderComebackTitle => 'We miss you';

  @override
  String reminderComebackBody(String waiting) {
    return 'Everything is right where you left it. $waiting';
  }

  @override
  String get reminderComebackTitle2 => 'Come back whenever you like';

  @override
  String reminderComebackBody2(String waiting) {
    return '$waiting Five minutes is a good start.';
  }

  @override
  String get reminderComebackTitle3 => 'Shall we start with something easy?';

  @override
  String reminderComebackBody3(String waiting) {
    return 'Review a word or two, then carry on. $waiting';
  }

  @override
  String get reminderComebackTitle4 => 'What you learned is still with you';

  @override
  String reminderComebackBody4(String waiting) {
    return 'A break doesn’t erase your progress. $waiting';
  }

  @override
  String get reminderComebackTitle5 => 'New day, fresh start';

  @override
  String reminderComebackBody5(String waiting) {
    return '$waiting We are here to help.';
  }

  @override
  String get reminderEveningTitle => 'Good evening';

  @override
  String reminderEveningBody(String waiting) {
    return 'One German sentence is enough to end your day. $waiting';
  }

  @override
  String get reminderEveningTitle2 => 'A quiet moment for German';

  @override
  String reminderEveningBody2(String waiting) {
    return '$waiting Take your time.';
  }

  @override
  String get reminderEveningTitle3 => 'How was your day?';

  @override
  String reminderEveningBody3(String waiting) {
    return 'If you have a few minutes left, a short exercise is enough. $waiting';
  }

  @override
  String get reminderEveningTitle4 => 'Before the day ends';

  @override
  String reminderEveningBody4(String waiting) {
    return '$waiting And if you are tired, tomorrow is another day.';
  }

  @override
  String get reminderEveningTitle5 => 'Listen to some German';

  @override
  String reminderEveningBody5(String waiting) {
    return 'Listening is learning too. $waiting';
  }

  @override
  String get reminderWeeklyTitle => 'Your place is saved';

  @override
  String reminderWeeklyBody(String waiting) {
    return 'Come back when you are ready. $waiting';
  }

  @override
  String get reminderWeeklyTitle2 => 'A hello from German';

  @override
  String reminderWeeklyBody2(String waiting) {
    return '$waiting No need to start over.';
  }

  @override
  String get reminderWeeklyTitle3 => 'Five minutes this week?';

  @override
  String reminderWeeklyBody3(String waiting) {
    return 'Once a week is better than nothing. $waiting';
  }

  @override
  String get reminderWeeklyTitle4 => 'Your goal is still possible';

  @override
  String reminderWeeklyBody4(String waiting) {
    return 'One small step is enough to get back. $waiting';
  }

  @override
  String get streakShieldReady =>
      'Streak shield ready: it covers one missed day';

  @override
  String get streakShieldUsed => 'Your streak shield saved your streak';

  @override
  String dailyToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Today’s tasks',
      one: 'Today’s task',
    );
    return '$_temp0';
  }

  @override
  String dailyTodayNamed(String title) {
    return 'Today’s task: $title';
  }

  @override
  String get dailyTomorrow => 'New task tomorrow';

  @override
  String get dailyTomorrowBody =>
      'You have finished today’s task. A new one opens every day, and you can repeat the old ones whenever you like.';

  @override
  String dailyRemaining(int count) {
    return 'Remaining: $count';
  }

  @override
  String get dailyDone => 'Completed';

  @override
  String get dailyUpcoming => 'Coming up';

  @override
  String get dailyLocked => 'Opens later, one a day';

  @override
  String get dailyOpensTomorrow => 'Opens tomorrow';

  @override
  String leaderboardClimbed(int rank) {
    return 'You climbed to place $rank!';
  }

  @override
  String leaderboardOvertaken(String name) {
    return '$name overtook you, come back!';
  }

  @override
  String get playedOnce => 'Played once';

  @override
  String countExercisesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '$count exercise',
    );
    return '$_temp0';
  }

  @override
  String get listeningName => 'Listening';

  @override
  String listeningTitle(String level) {
    return 'Listening $level';
  }

  @override
  String get listeningListIntro =>
      'Read the questions first, then listen and answer. After the correction you see the text and can hear it sentence by sentence. A new exercise opens every day.';

  @override
  String get listeningAllDone =>
      'You finished every listening exercise in this level';

  @override
  String get listeningKindDialogue => 'Short conversation';

  @override
  String get listeningKindAnnouncement => 'Public announcement';

  @override
  String get listeningKindMessage => 'Phone message';

  @override
  String get listeningKindRadio => 'On the radio';

  @override
  String get listeningKindWeek => 'Conversation about the week';

  @override
  String get listeningKindInterview => 'Interview';

  @override
  String get listeningKindLecture => 'Talk or guided tour';

  @override
  String get listeningKindDiscussion => 'Discussion: who says what?';

  @override
  String listeningInstruction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Read the questions first. You can play the recording $count times.',
      two: 'Read the questions first. You can play the recording twice, as in the exam.',
      one: 'Read the questions first. You can play the recording only once, as in the exam.',
    );
    return '$_temp0';
  }

  @override
  String listeningPassed(int percent) {
    return 'Excellent! $percent% correct. Read the explanations, then go on to the text.';
  }

  @override
  String listeningFailed(int percent, int pass) {
    return '$percent% correct; you need $pass%. Read the explanations and the text, then try again.';
  }

  @override
  String get listeningToTranscript => 'Go to the text';

  @override
  String get listeningTranscriptHint =>
      'Listen to the whole text, or tap a sentence to hear it on its own.';

  @override
  String get listeningPlayTranscript => 'Listen to the text';

  @override
  String listeningFinished(String title) {
    return 'Well done! You finished the exercise “$title”.';
  }

  @override
  String listeningNext(String title) {
    return 'Next exercise: $title';
  }

  @override
  String get listeningBack => 'Back to the exercises';

  @override
  String get examChooseTitle => 'Which exam are you preparing for?';

  @override
  String practiceExamNumber(int number) {
    return 'Practice exam $number';
  }

  @override
  String get examNotTaken => 'Not tried yet';

  @override
  String examLastPassed(int percent) {
    return 'Passed · $percent%';
  }

  @override
  String examLastFailed(int percent) {
    return 'Not passed yet · $percent%';
  }

  @override
  String listeningIntroPerPart(String button) {
    return 'Tap “$button” to hear the recording in German. The number of plays left is shown next to each recording.';
  }

  @override
  String get examRuleListeningPerPart =>
      'In the listening section, the number of plays is limited and shown next to each recording.';

  @override
  String get examRuleSpeaking =>
      'In the speaking section you record your answer, then you see a model answer and a checklist.';

  @override
  String get speakingIntro =>
      'Prepare your answer, then record it and listen to yourself. After that, compare it with the model answer. The recording is not kept and never leaves your phone.';

  @override
  String get speakingPhrases => 'Useful phrases';

  @override
  String get speakingRecord => 'Record your answer';

  @override
  String get speakingRecordAgain => 'Record again';

  @override
  String get speakingStop => 'Stop recording';

  @override
  String get speakingListenBack => 'Listen to your recording';

  @override
  String get speakingShowModel => 'Show the model answer';

  @override
  String get speakingShowModelWithout =>
      'Show the model answer without recording';

  @override
  String get speakingChecklist => 'Check your answer';

  @override
  String get speakingUnscored => 'You check it yourself';

  @override
  String get modelAnswer => 'Model answer';

  @override
  String get skillWriting => 'Writing';

  @override
  String get skillConversation => 'Conversation';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statTotalXp => 'Total XP';

  @override
  String get statStreak => 'Streak days';

  @override
  String get statLessons => 'Lessons completed';

  @override
  String get statWords => 'Words learned';

  @override
  String weeklyChartDay(String day, int xp) {
    return '$day: $xp XP';
  }

  @override
  String get skillsTitle => 'Progress by skill';

  @override
  String skillsSubtitle(String level) {
    return 'What you have completed at level $level';
  }

  @override
  String get badgeFirstLessonHow => 'Finish your first lesson.';

  @override
  String get badgeStreak7How => 'Study 7 days in a row.';

  @override
  String get badgeStreak30How => 'Study 30 days in a row.';

  @override
  String get badgeWords100How => 'Learn 100 words from the lessons.';

  @override
  String get badgeWords500How => 'Learn 500 words from the lessons.';

  @override
  String get badgeFirstReadingHow => 'Read a text and pass its questions.';

  @override
  String badgeLevelHow(String level, int percent) {
    return 'Pass all the $level level exams with an average of at least $percent%.';
  }

  @override
  String get profilePlanTitle => 'My plan and my level';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get motionTitle => 'Animations';

  @override
  String get motionSubtitle =>
      'Progress and reward animations. Turn them off for a calmer screen.';
}

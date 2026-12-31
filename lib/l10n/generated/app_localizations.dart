import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// اسم التطبيق (ما يتترجمش).
  ///
  /// In ar, this message translates to:
  /// **'Deutsch Master'**
  String get appTitle;

  /// عنوان بطاقة اللغة في «حسابي».
  ///
  /// In ar, this message translates to:
  /// **'لغة الشرح'**
  String get languageTitle;

  /// No description provided for @languageQuestion.
  ///
  /// In ar, this message translates to:
  /// **'بأيّ لغة تريد الشرح؟'**
  String get languageQuestion;

  /// No description provided for @languageNote.
  ///
  /// In ar, this message translates to:
  /// **'الألمانية هي اللغة التي تتعلّمها دائماً. يمكنك تغيير لغة الشرح لاحقاً من «حسابي».'**
  String get languageNote;

  /// No description provided for @languageChange.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get languageChange;

  /// لغة ترجمتها ما كملتش، تتختار في وضع المطوّر برك.
  ///
  /// In ar, this message translates to:
  /// **'قيد الترجمة (وضع المطوّر)'**
  String get languageInTranslation;

  /// No description provided for @countQuestions.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} أسئلة} =1{سؤال واحد} =2{سؤالان} few{{count} أسئلة} many{{count} سؤالاً} other{{count} سؤال}}'**
  String countQuestions(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} أسئلة} =1{سؤال واحد} =2{سؤالين} few{{count} أسئلة} many{{count} سؤالاً} other{{count} سؤال}}'**
  String countQuestionsOblique(int count);

  /// No description provided for @countMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} دقائق} =1{دقيقة واحدة} =2{دقيقتان} few{{count} دقائق} many{{count} دقيقة} other{{count} دقيقة}}'**
  String countMinutes(int count);

  /// No description provided for @countSeconds.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} ثوانٍ} =1{ثانية واحدة} =2{ثانيتان} few{{count} ثوانٍ} many{{count} ثانية} other{{count} ثانية}}'**
  String countSeconds(int count);

  /// No description provided for @countPoints.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} نقاط} =1{نقطة واحدة} =2{نقطتان} few{{count} نقاط} many{{count} نقطة} other{{count} نقطة}}'**
  String countPoints(int count);

  /// No description provided for @countWords.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} كلمات} =1{كلمة واحدة} =2{كلمتان} few{{count} كلمات} many{{count} كلمة} other{{count} كلمة}}'**
  String countWords(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} كلمات} =1{كلمة واحدة} =2{كلمتين} few{{count} كلمات} many{{count} كلمة} other{{count} كلمة}}'**
  String countWordsOblique(int count);

  /// No description provided for @countCards.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} بطاقات} =1{بطاقة واحدة} =2{بطاقتان} few{{count} بطاقات} many{{count} بطاقة} other{{count} بطاقة}}'**
  String countCards(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} نصوص} =1{نص واحد} =2{نصين} few{{count} نصوص} many{{count} نصاً} other{{count} نص}}'**
  String countTextsOblique(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} دروس} =1{درس واحد} =2{درسين} few{{count} دروس} many{{count} درساً} other{{count} درس}}'**
  String countLessonsOblique(int count);

  /// No description provided for @countExercises.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} تمارين} =1{تمرين واحد} =2{تمرينان} few{{count} تمارين} many{{count} تمريناً} other{{count} تمرين}}'**
  String countExercises(int count);

  /// No description provided for @countAttempts.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} محاولات} =1{محاولة واحدة} =2{محاولتان} few{{count} محاولات} many{{count} محاولة} other{{count} محاولة}}'**
  String countAttempts(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} محاولات} =1{محاولة واحدة} =2{محاولتين} few{{count} محاولات} many{{count} محاولة} other{{count} محاولة}}'**
  String countAttemptsOblique(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} أيام} =1{يوم واحد} =2{يومين} few{{count} أيام} many{{count} يوماً} other{{count} يوم}}'**
  String countDaysOblique(int count);

  /// No description provided for @countWeeks.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} أسابيع} =1{أسبوع واحد} =2{أسبوعان} few{{count} أسابيع} many{{count} أسبوعاً} other{{count} أسبوع}}'**
  String countWeeks(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} مرات} =1{مرة واحدة} =2{مرتين} few{{count} مرات} many{{count} مرة} other{{count} مرة}}'**
  String countTimesOblique(int count);

  /// No description provided for @countTasks.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} مهام} =1{مهمة واحدة} =2{مهمتان} few{{count} مهام} many{{count} مهمة} other{{count} مهمة}}'**
  String countTasks(int count);

  /// No description provided for @countWritingTasks.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} مهام كتابة} =1{مهمة كتابة واحدة} =2{مهمتا كتابة} few{{count} مهام كتابة} many{{count} مهمة كتابة} other{{count} مهمة كتابة}}'**
  String countWritingTasks(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} امتحانات جاهزة} =1{امتحان جاهز واحد} =2{امتحانين جاهزين} few{{count} امتحانات جاهزة} many{{count} امتحاناً جاهزاً} other{{count} امتحان جاهز}}'**
  String countReadyExamsOblique(int count);

  /// بعد حرف جرّ ولا مفعول: «سؤالين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} أيام متتالية} =1{يوم متتالٍ واحد} =2{يومين متتاليين} few{{count} أيام متتالية} many{{count} يوماً متتالياً} other{{count} يوم متتالٍ}}'**
  String countConsecutiveDaysOblique(int count);

  /// الاسم برك بعد العدد (العدد مكتوب وحدو).
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{أيام متتالية} =1{يوم متتالٍ} =2{يومان متتاليان} few{أيام متتالية} many{يوماً متتالياً} other{يوم متتالٍ}}'**
  String countConsecutiveDaysWord(int count);

  /// No description provided for @countCorrectAnswers.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} إجابات صحيحة} =1{إجابة صحيحة واحدة} =2{إجابتان صحيحتان} few{{count} إجابات صحيحة} many{{count} إجابة صحيحة} other{{count} إجابة صحيحة}}'**
  String countCorrectAnswers(int count);

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navLearn.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم'**
  String get navLearn;

  /// No description provided for @navExams.
  ///
  /// In ar, this message translates to:
  /// **'امتحانات'**
  String get navExams;

  /// No description provided for @navProgress.
  ///
  /// In ar, this message translates to:
  /// **'تقدّمي'**
  String get navProgress;

  /// No description provided for @homeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً!'**
  String get homeGreeting;

  /// No description provided for @homeGreetingNamed.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً {name}!'**
  String homeGreetingNamed(String name);

  /// No description provided for @dailyGoalTitle.
  ///
  /// In ar, this message translates to:
  /// **'هدف اليوم'**
  String get dailyGoalTitle;

  /// No description provided for @dailyGoalPlan.
  ///
  /// In ar, this message translates to:
  /// **'خطّتك: {minutes} في اليوم'**
  String dailyGoalPlan(String minutes);

  /// No description provided for @dailyGoalLesson.
  ///
  /// In ar, this message translates to:
  /// **'أكمل درساً'**
  String get dailyGoalLesson;

  /// No description provided for @dailyGoalReview.
  ///
  /// In ar, this message translates to:
  /// **'راجع بطاقات الكلمات'**
  String get dailyGoalReview;

  /// No description provided for @dailyGoalTask.
  ///
  /// In ar, this message translates to:
  /// **'أنجز نصاً أو استماعاً أو محادثة أو كتابة'**
  String get dailyGoalTask;

  /// No description provided for @dailyGoalAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أكملت هدف اليوم.'**
  String get dailyGoalAllDone;

  /// No description provided for @dailyGoalItemDone.
  ///
  /// In ar, this message translates to:
  /// **'تمّ'**
  String get dailyGoalItemDone;

  /// No description provided for @dailyGoalItemOpen.
  ///
  /// In ar, this message translates to:
  /// **'لم يتمّ بعد'**
  String get dailyGoalItemOpen;

  /// No description provided for @homeVocabularyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مفردات اليوم'**
  String get homeVocabularyTitle;

  /// No description provided for @homeVocabularyEmpty.
  ///
  /// In ar, this message translates to:
  /// **'تظهر كلماتك هنا بعد النجاح في أول اختبار مفردات.'**
  String get homeVocabularyEmpty;

  /// No description provided for @homeVocabularyStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المراجعة'**
  String get homeVocabularyStart;

  /// No description provided for @homeRecommendedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تمارين مقترحة لك'**
  String get homeRecommendedTitle;

  /// No description provided for @homeRecommendedSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'من مهامّ اليوم في مستواك {level}'**
  String homeRecommendedSubtitle(String level);

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// No description provided for @journeyStageOf.
  ///
  /// In ar, this message translates to:
  /// **'المرحلة {number} من {total}'**
  String journeyStageOf(int number, int total);

  /// No description provided for @journeyDream.
  ///
  /// In ar, this message translates to:
  /// **'الحلم'**
  String get journeyDream;

  /// No description provided for @journeyDreamBody.
  ///
  /// In ar, this message translates to:
  /// **'حقيبتك وجواز سفرك جاهزان، والرحلة تبدأ من بيتك.'**
  String get journeyDreamBody;

  /// No description provided for @journeyTravel.
  ///
  /// In ar, this message translates to:
  /// **'السفر'**
  String get journeyTravel;

  /// No description provided for @journeyTravelBody.
  ///
  /// In ar, this message translates to:
  /// **'من المطار إلى الطائرة، ثم الوصول إلى فرانكفورت.'**
  String get journeyTravelBody;

  /// No description provided for @journeyFirstDays.
  ///
  /// In ar, this message translates to:
  /// **'الأيام الأولى'**
  String get journeyFirstDays;

  /// No description provided for @journeyFirstDaysBody.
  ///
  /// In ar, this message translates to:
  /// **'بيت جديد، والسوبرماركت، والقطار: الحياة اليومية تبدأ.'**
  String get journeyFirstDaysBody;

  /// No description provided for @journeyWork.
  ///
  /// In ar, this message translates to:
  /// **'العمل أو التكوين المهني'**
  String get journeyWork;

  /// No description provided for @journeyWorkBody.
  ///
  /// In ar, this message translates to:
  /// **'مقابلة العمل، والتكوين المهني، والزملاء الجدد.'**
  String get journeyWorkBody;

  /// No description provided for @journeyUniversity.
  ///
  /// In ar, this message translates to:
  /// **'الجامعة والأصدقاء'**
  String get journeyUniversity;

  /// No description provided for @journeyUniversityBody.
  ///
  /// In ar, this message translates to:
  /// **'المحاضرات، والمكتبة، ونقاشات طويلة مع الأصدقاء.'**
  String get journeyUniversityBody;

  /// No description provided for @journeyArrival.
  ///
  /// In ar, this message translates to:
  /// **'الوصول'**
  String get journeyArrival;

  /// No description provided for @journeyArrivalBody.
  ///
  /// In ar, this message translates to:
  /// **'بوابة براندنبورغ أمامك، والنجاح قريب.'**
  String get journeyArrivalBody;

  /// No description provided for @journeyShowAll.
  ///
  /// In ar, this message translates to:
  /// **'اعرض الرحلة كاملة'**
  String get journeyShowAll;

  /// No description provided for @journeyShowLess.
  ///
  /// In ar, this message translates to:
  /// **'اعرض المرحلة الحالية فقط'**
  String get journeyShowLess;

  /// No description provided for @journeyExams.
  ///
  /// In ar, this message translates to:
  /// **'امتحانات {level}'**
  String journeyExams(String level);

  /// No description provided for @journeyDestination.
  ///
  /// In ar, this message translates to:
  /// **'برلين: نهاية الرحلة'**
  String get journeyDestination;

  /// No description provided for @journeyDestinationBody.
  ///
  /// In ar, this message translates to:
  /// **'تصل إليها بعد النجاح في مستوى {level}.'**
  String journeyDestinationBody(String level);

  /// No description provided for @arrivalPassed.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في كل امتحانات {level}!'**
  String arrivalPassed(String level);

  /// No description provided for @arrivalNewStage.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إلى مرحلة جديدة: {stage}'**
  String arrivalNewStage(String stage);

  /// No description provided for @arrivalEndTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إلى برلين!'**
  String get arrivalEndTitle;

  /// No description provided for @arrivalEndBody.
  ///
  /// In ar, this message translates to:
  /// **'من أول حرف إلى المستوى الأخير: أكملت الرحلة كلها.'**
  String get arrivalEndBody;

  /// No description provided for @cheerDreamLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {خطوة جديدة نحو ألمانيا!} 1 {وضعت درساً جديداً في حقيبتك.} 2 {حلمك يقترب، درساً بعد درس.} 3 {هكذا تبدأ كل رحلة كبيرة: بدرس صغير.} 4 {جواز سفرك اللغوي بدأ يمتلئ.} 5 {من بيتك إلى ألمانيا، والطريق مفتوح.} other {بداية قوية! الرحلة تستحقّ هذا الجهد.}}'**
  String cheerDreamLesson(String n);

  /// No description provided for @cheerDreamExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {أحسنت! كلمة أخرى في حقيبتك.} 1 {إجابة جميلة، والحلم أوضح الآن.} 2 {ممتاز! أنت تجهّز رحلتك جيداً.} 3 {بداية موفّقة، واصل هكذا.} 4 {حقيبتك تمتلئ بالكلمات الألمانية.} 5 {رائع! ألمانيا أقرب ممّا تظنّ.} other {صحيح! خطوة صغيرة وأثر كبير.}}'**
  String cheerDreamExercise(String n);

  /// No description provided for @cheerDreamStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {يوم آخر من التعلّم، والحلم يكبر.} 1 {المواظبة أفضل ما تحمله في حقيبتك.} other {كل يوم تتعلّم فيه يقرّب موعد السفر.}}'**
  String cheerDreamStreak(String n);

  /// No description provided for @cheerDreamExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {نجحت! ختم جديد في جواز سفرك.} 1 {امتحان ناجح، وتذكرة السفر تقترب.} 2 {أثبتّ أن الحلم خطة حقيقية.} other {نتيجة تفتح لك باب المطار.}}'**
  String cheerDreamExam(String n);

  /// No description provided for @cheerTravelLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {أقلعت طائرتك نحو درس جديد!} 1 {فرانكفورت تقترب مع كل درس.} 2 {اجتزت بوابة أخرى في المطار.} 3 {رحلة هادئة ودرس ناجح.} 4 {مقعدك محجوز في الدرس القادم.} 5 {من نافذة الطائرة، تبدو ألمانيا أقرب.} other {درس آخر، وتصبح جاهزاً للهبوط.}}'**
  String cheerTravelLesson(String n);

  /// No description provided for @cheerTravelExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {إجابة صحيحة، والرحلة مستمرّة.} 1 {ممتاز! تحلّق عالياً اليوم.} 2 {أحسنت! ستفهم إعلانات المطار قريباً.} 3 {صحيح! لا مطبّات في هذه الرحلة.} 4 {رائع! بطاقة الصعود في يدك.} 5 {لغتك الألمانية ترتفع مع الطائرة.} other {إجابة موفّقة، واصل التحليق.}}'**
  String cheerTravelExercise(String n);

  /// No description provided for @cheerTravelStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {يوم جديد على متن الرحلة، دون تأخير.} 1 {رحلتك منتظمة كل يوم، أحسنت!} other {بالمواظبة تصل الطائرة إلى وجهتها.}}'**
  String cheerTravelStreak(String n);

  /// No description provided for @cheerTravelExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {هبوط ناجح! اجتزت الامتحان.} 1 {ختم الدخول على جوازك: ناجح.} 2 {نجحت، وأضواء فرانكفورت ظهرت.} other {امتحان آخر خلفك، ومدينة جديدة أمامك.}}'**
  String cheerTravelExam(String n);

  /// No description provided for @cheerFirstDaysLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {درس جديد، والحيّ أصبح مألوفاً.} 1 {خطوة أخرى في حياتك الجديدة.} 2 {علّقت درساً جديداً على جدار بيتك.} 3 {القطار التالي: الدرس القادم!} 4 {أصبحت تعرف الطريق وحدك.} 5 {بيتك الجديد يمتلئ بالألمانية.} other {محطة أخرى وصلت إليها في موعدها.}}'**
  String cheerFirstDaysLesson(String n);

  /// No description provided for @cheerFirstDaysExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {أحسنت! ضعها في سلّة المشتريات.} 1 {صحيح! هكذا تتحدّث مع الجيران.} 2 {ممتاز! لن تضيع في محطة القطار.} 3 {إجابة جيدة، والتسوّق صار أسهل.} 4 {رائع! الحياة اليومية بالألمانية تناسبك.} 5 {إجابة دقيقة مثل موعد القطار.} other {مفتاح جديد لبيتك الجديد.}}'**
  String cheerFirstDaysExercise(String n);

  /// No description provided for @cheerFirstDaysStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {يوم آخر، والمدينة تعرفك أكثر.} 1 {عادة يومية جميلة، مثل خبز الصباح.} other {كل يوم في موعدك، مثل القطار.}}'**
  String cheerFirstDaysStreak(String n);

  /// No description provided for @cheerFirstDaysExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {نجحت! أصبحت من أهل الحيّ.} 1 {امتحان ناجح يستحقّ عشاءً في بيتك الجديد.} 2 {وصل قطار النجاح إلى محطتك.} other {اجتزت الامتحان، وأيامك الأولى ناجحة.}}'**
  String cheerFirstDaysExam(String n);

  /// No description provided for @cheerWorkLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {سطر جديد في سيرتك الذاتية.} 1 {درس آخر، ومقابلة العمل أسهل.} 2 {مهارة جديدة يقدّرها كل مدير.} 3 {أنهيت مهمّة اليوم بإتقان.} 4 {خطوة مهنية جديدة نحو هدفك.} 5 {زملاؤك الجدد سيلاحظون تقدّمك.} other {التكوين الجيد يبدأ بدرس مثل هذا.}}'**
  String cheerWorkLesson(String n);

  /// No description provided for @cheerWorkExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {إجابة مهنية، أحسنت!} 1 {صحيح! هكذا تترك انطباعاً جيداً.} 2 {ممتاز! جوابك جاهز لمقابلة العمل.} 3 {عمل متقن، واصل بالتركيز نفسه.} 4 {رائع! خبرتك تزيد كل يوم.} 5 {أداة جديدة في حقيبة عملك.} other {إجابة واضحة يفهمها كل الزملاء.}}'**
  String cheerWorkExercise(String n);

  /// No description provided for @cheerWorkStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {التزام يومي يعجب كل صاحب عمل.} 1 {يوم آخر من الجدّ، والنتائج تظهر.} other {الانضباط أقوى شهادة تملكها.}}'**
  String cheerWorkStreak(String n);

  /// No description provided for @cheerWorkExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {نجحت! العقد جاهز للتوقيع.} 1 {نتيجة ترفع رأسك في كل مقابلة.} 2 {اجتزت فترة التجربة بنجاح.} other {امتحان ناجح، وترقية مستحقّة.}}'**
  String cheerWorkExam(String n);

  /// No description provided for @cheerUniversityLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {محاضرة أخرى فهمتها حتى النهاية.} 1 {أضفت كتاباً جديداً إلى مكتبتك.} 2 {درس جديد، ونقاش أعمق مع الأصدقاء.} 3 {ملاحظاتك ممتازة، والفصل يسير جيداً.} 4 {خطوة أخرى نحو يوم التخرّج.} 5 {مقعدك في قاعة المحاضرات محجوز.} other {فكرة جديدة تستحقّ النقاش بالألمانية.}}'**
  String cheerUniversityLesson(String n);

  /// No description provided for @cheerUniversityExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {حجّة قوية وإجابة صحيحة.} 1 {ممتاز! الأستاذ سيبتسم لهذا الجواب.} 2 {صحيح! ناقش أصدقاءك بثقة.} 3 {أحسنت! ملاحظة تستحقّ التسجيل.} 4 {رائع! تفكّر بالألمانية الآن.} 5 {إجابة من مستوى الجامعة.} other {دقّة في التفكير ودقّة في اللغة.}}'**
  String cheerUniversityExercise(String n);

  /// No description provided for @cheerUniversityStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {حضورك كامل اليوم أيضاً.} 1 {المراجعة كل يوم سرّ الطلبة الناجحين.} other {يوم آخر في المكتبة، والمعرفة تكبر.}}'**
  String cheerUniversityStreak(String n);

  /// No description provided for @cheerUniversityExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {نجحت! أصدقاؤك يحتفلون معك.} 1 {علامة جميلة في سجلّك الجامعي.} 2 {اجتزت الامتحان، والقبّعة تقترب.} other {نتيجة تليق بطالب مجتهد.}}'**
  String cheerUniversityExam(String n);

  /// No description provided for @cheerArrivalLesson.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {خطوة جديدة نحو برلين!} 1 {بوابة براندنبورغ تظهر في الأفق.} 2 {درس آخر يقرّبك من خطّ الوصول.} 3 {لغتك أصبحت تليق بالعاصمة.} 4 {الأمتار الأخيرة أجمل ما في الرحلة.} 5 {من الحلم إلى برلين: أنت على وشك الوصول.} other {أضأت مصباحاً جديداً على طريق النجاح.}}'**
  String cheerArrivalLesson(String n);

  /// No description provided for @cheerArrivalExercise.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {إجابة رفيعة، أحسنت!} 1 {ممتاز! تعبير دقيق وطبيعي.} 2 {صحيح! التفاصيل لا تفوتك.} 3 {رائع! تتقن أدقّ الفروق.} 4 {برلين تصفّق لهذه الإجابة.} 5 {لمسة أخيرة من لغة متقنة.} other {بهذا المستوى تعبر البوابة بثقة.}}'**
  String cheerArrivalExercise(String n);

  /// No description provided for @cheerArrivalStreak.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {يوم آخر، وخطّ الوصول أقرب.} 1 {المواظبة أوصلتك إلى أبواب برلين.} other {لا تتوقّف الآن، المشهد من هنا رائع.}}'**
  String cheerArrivalStreak(String n);

  /// No description provided for @cheerArrivalExam.
  ///
  /// In ar, this message translates to:
  /// **'{n, select, 0 {نجحت! الأضواء تملأ سماء برلين.} 1 {امتحان رفيع المستوى، ونجاح مستحقّ.} 2 {خطوة واثقة تحت بوابة براندنبورغ.} other {اقتربت من نهاية الرحلة بنتيجة مشرّفة.}}'**
  String cheerArrivalExam(String n);

  /// No description provided for @introTunisia.
  ///
  /// In ar, this message translates to:
  /// **'تونس'**
  String get introTunisia;

  /// No description provided for @introGermany.
  ///
  /// In ar, this message translates to:
  /// **'ألمانيا'**
  String get introGermany;

  /// No description provided for @introSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطَّ'**
  String get introSkip;

  /// No description provided for @soundTitle.
  ///
  /// In ar, this message translates to:
  /// **'أصوات المكافآت'**
  String get soundTitle;

  /// No description provided for @soundSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نغمة قصيرة عند ربح نقاط أو الفوز.'**
  String get soundSubtitle;

  /// No description provided for @introTitle.
  ///
  /// In ar, this message translates to:
  /// **'شغّل المقدّمة عند الفتح'**
  String get introTitle;

  /// No description provided for @introSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'فيديو قصير بلا صوت كلّما فتحت التطبيق.'**
  String get introSubtitle;

  /// No description provided for @homeLevelMapTitle.
  ///
  /// In ar, this message translates to:
  /// **'خريطة الرحلة'**
  String get homeLevelMapTitle;

  /// No description provided for @homeLevelMapSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'من الحلم إلى برلين، مرحلة بعد مرحلة'**
  String get homeLevelMapSubtitle;

  /// No description provided for @speakFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل الصوت على هذا الهاتف.'**
  String get speakFailed;

  /// No description provided for @speakListen.
  ///
  /// In ar, this message translates to:
  /// **'استمع'**
  String get speakListen;

  /// No description provided for @locked.
  ///
  /// In ar, this message translates to:
  /// **'مقفل'**
  String get locked;

  /// No description provided for @levelUnlocksAfterPrevious.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد النجاح في امتحانات المستوى السابق'**
  String get levelUnlocksAfterPrevious;

  /// No description provided for @aboutTitle.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get aboutTitle;

  /// No description provided for @aboutOpen.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get aboutOpen;

  /// «للناطقين بـ…» حسب لغة الشرح.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم اللغة الألمانية من المستوى A0 إلى C1، للناطقين بالعربية.'**
  String get aboutDescription;

  /// No description provided for @aboutWatchIntro.
  ///
  /// In ar, this message translates to:
  /// **'شاهد المقدّمة'**
  String get aboutWatchIntro;

  /// No description provided for @aboutImagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصور والتراخيص'**
  String get aboutImagesTitle;

  /// سطر الترخيص: الاسم و© Microsoft Corporation وMIT يقعدو كيف ما هوما.
  ///
  /// In ar, this message translates to:
  /// **'صور المفردات: Fluent Emoji © Microsoft Corporation، بترخيص MIT.'**
  String get aboutFluentEmojiCredit;

  /// No description provided for @aboutLicenses.
  ///
  /// In ar, this message translates to:
  /// **'نصوص التراخيص'**
  String get aboutLicenses;

  /// No description provided for @aboutContactTitle.
  ///
  /// In ar, this message translates to:
  /// **'التواصل'**
  String get aboutContactTitle;

  /// No description provided for @aboutContactText.
  ///
  /// In ar, this message translates to:
  /// **'لأي سؤال أو مشكلة أو ملاحظة، راسلنا على:'**
  String get aboutContactText;

  /// No description provided for @aboutContactCopy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ البريد'**
  String get aboutContactCopy;

  /// No description provided for @aboutContactCopied.
  ///
  /// In ar, this message translates to:
  /// **'نُسخ البريد الإلكتروني.'**
  String get aboutContactCopied;

  /// No description provided for @continueTitle.
  ///
  /// In ar, this message translates to:
  /// **'تابع من حيث توقّفت'**
  String get continueTitle;

  /// No description provided for @continueExamReady.
  ///
  /// In ar, this message translates to:
  /// **'أكملت كل دروس المستوى. الامتحان الشامل التالي جاهز:'**
  String get continueExamReady;

  /// No description provided for @continueStartExam.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الامتحان'**
  String get continueStartExam;

  /// No description provided for @continueAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أكملت جميع الدروس المتاحة، وستُضاف دروس جديدة قريباً.'**
  String get continueAllDone;

  /// No description provided for @continueReview.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة قبل الامتحان الشامل'**
  String get continueReview;

  /// No description provided for @continueReviewBreak.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة بعد الغياب'**
  String get continueReviewBreak;

  /// No description provided for @continueLesson.
  ///
  /// In ar, this message translates to:
  /// **'الدرس {number}: {title}'**
  String continueLesson(int number, String title);

  /// {total}: countLessonsOblique.
  ///
  /// In ar, this message translates to:
  /// **'أكملت {done} من {total}'**
  String continueProgress(int done, String total);

  /// No description provided for @continueAction.
  ///
  /// In ar, this message translates to:
  /// **'تابع'**
  String get continueAction;

  /// No description provided for @continueTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'أكملت درسين جديدين اليوم، وهو الحدّ اليومي. هذا الدرس يُفتح غداً؛ راجع كلماتك في «تعلّم» حتى ذلك الحين.'**
  String get continueTomorrow;

  /// No description provided for @speechNoPermission.
  ///
  /// In ar, this message translates to:
  /// **'لم تسمح باستعمال الميكروفون. افتح إعدادات الهاتف، ثم التطبيقات، ثم هذا التطبيق، ثم الأذونات، واسمح بالميكروفون، ثم حاول مرّة أخرى.'**
  String get speechNoPermission;

  /// No description provided for @speechNoService.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد على هذا الهاتف خدمة للتعرّف على الكلام. ثبّت تطبيق {google} أو حدّثه من متجر {play}، ثم حاول مرّة أخرى.'**
  String speechNoService(String google, String play);

  /// No description provided for @speechNoGerman.
  ///
  /// In ar, this message translates to:
  /// **'اللغة الألمانية غير مثبّتة في خدمة التعرّف على الكلام. افتح إعدادات تطبيق {google}، ثم الصوت، وأضف اللغة الألمانية ({deutsch})، ثم حاول مرّة أخرى.'**
  String speechNoGerman(String google, String deutsch);

  /// No description provided for @speechServiceNoResponse.
  ///
  /// In ar, this message translates to:
  /// **'خدمة التعرّف على الكلام لا تستجيب على هذا الهاتف. تأكّد من أنّ تطبيق {google} مثبّت ومحدّث، ومن اتصالك بالإنترنت، ثم حاول مرّة أخرى.'**
  String speechServiceNoResponse(String google);

  /// No description provided for @speechNoSound.
  ///
  /// In ar, this message translates to:
  /// **'لم يصل أي صوت خلال {wait}. تكلّم بصوت واضح قريباً من الميكروفون، وتأكّد من اتصالك بالإنترنت، ثم حاول مرّة أخرى.'**
  String speechNoSound(String wait);

  /// No description provided for @speechRetry.
  ///
  /// In ar, this message translates to:
  /// **'حاول مرّة أخرى'**
  String get speechRetry;

  /// بعد حرف جرّ ولا مفعول: «ثانيتين».
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} ثوانٍ} =1{ثانية واحدة} =2{ثانيتين} few{{count} ثوانٍ} many{{count} ثانية} other{{count} ثانية}}'**
  String countSecondsOblique(int count);

  /// No description provided for @back.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get back;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @stepOf.
  ///
  /// In ar, this message translates to:
  /// **'{step} من {total}'**
  String stepOf(int step, int total);

  /// بين عناصر قائمة («الاثنين، الأربعاء»).
  ///
  /// In ar, this message translates to:
  /// **'، '**
  String get listSeparator;

  /// No description provided for @goalStudy.
  ///
  /// In ar, this message translates to:
  /// **'الدراسة'**
  String get goalStudy;

  /// No description provided for @goalWork.
  ///
  /// In ar, this message translates to:
  /// **'العمل'**
  String get goalWork;

  /// No description provided for @goalExam.
  ///
  /// In ar, this message translates to:
  /// **'امتحان لغة'**
  String get goalExam;

  /// No description provided for @goalTravel.
  ///
  /// In ar, this message translates to:
  /// **'السفر'**
  String get goalTravel;

  /// No description provided for @goalLearning.
  ///
  /// In ar, this message translates to:
  /// **'التعلّم فقط'**
  String get goalLearning;

  /// No description provided for @goalStudyIn.
  ///
  /// In ar, this message translates to:
  /// **'الدراسة في {country}'**
  String goalStudyIn(String country);

  /// No description provided for @goalExamFormat.
  ///
  /// In ar, this message translates to:
  /// **'امتحان {format}'**
  String goalExamFormat(String format);

  /// No description provided for @countryGermany.
  ///
  /// In ar, this message translates to:
  /// **'ألمانيا'**
  String get countryGermany;

  /// No description provided for @countryAustria.
  ///
  /// In ar, this message translates to:
  /// **'النمسا'**
  String get countryAustria;

  /// No description provided for @countrySwitzerland.
  ///
  /// In ar, this message translates to:
  /// **'سويسرا'**
  String get countrySwitzerland;

  /// No description provided for @weekdayMonday.
  ///
  /// In ar, this message translates to:
  /// **'الاثنين'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get weekdaySunday;

  /// No description provided for @planTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهدافي ووقتي'**
  String get planTitle;

  /// No description provided for @planEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تحدّد أهدافك بعد.'**
  String get planEmpty;

  /// No description provided for @planGoalLine.
  ///
  /// In ar, this message translates to:
  /// **'الهدف: {goal}'**
  String planGoalLine(String goal);

  /// No description provided for @planMinutesLine.
  ///
  /// In ar, this message translates to:
  /// **'كل يوم: {minutes}'**
  String planMinutesLine(String minutes);

  /// No description provided for @planDaysLine.
  ///
  /// In ar, this message translates to:
  /// **'الأيام: {days}'**
  String planDaysLine(String days);

  /// No description provided for @planTimeLine.
  ///
  /// In ar, this message translates to:
  /// **'الوقت: {time}'**
  String planTimeLine(String time);

  /// No description provided for @planEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get planEdit;

  /// No description provided for @onboardingTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً'**
  String get onboardingTitle;

  /// No description provided for @onboardingStep.
  ///
  /// In ar, this message translates to:
  /// **'الخطوة {step} من {total}'**
  String onboardingStep(int step, int total);

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك في Deutsch Master!'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In ar, this message translates to:
  /// **'تتعلّم الألمانية هنا خطوة بخطوة، من الصفر حتى {level}: دروس قصيرة، ومفردات بالصوت، ونصوص للقراءة، وامتحانات.'**
  String onboardingWelcomeBody(String level);

  /// No description provided for @onboardingWelcomeNote.
  ///
  /// In ar, this message translates to:
  /// **'أجب عن أسئلة قليلة حتى نجهّز لك خطّتك.'**
  String get onboardingWelcomeNote;

  /// No description provided for @nameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسمك (اختياري)'**
  String get nameLabel;

  /// No description provided for @nameNote.
  ///
  /// In ar, this message translates to:
  /// **'نستعمله في التحيّة فقط، ويبقى على هذا الهاتف.'**
  String get nameNote;

  /// No description provided for @nameTitle.
  ///
  /// In ar, this message translates to:
  /// **'اسمي'**
  String get nameTitle;

  /// No description provided for @nameEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تكتب اسماً.'**
  String get nameEmpty;

  /// No description provided for @accountOr.
  ///
  /// In ar, this message translates to:
  /// **'أو'**
  String get accountOr;

  /// No description provided for @accountHaveProgress.
  ///
  /// In ar, this message translates to:
  /// **'عندي حساب'**
  String get accountHaveProgress;

  /// No description provided for @accountRestored.
  ///
  /// In ar, this message translates to:
  /// **'عاد تقدّمك من حسابك.'**
  String get accountRestored;

  /// No description provided for @accountNoProgress.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تقدّم محفوظ في هذا الحساب. ارجع وأكمل الخطوات.'**
  String get accountNoProgress;

  /// No description provided for @nameEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الاسم'**
  String get nameEdit;

  /// No description provided for @onboardingGoalQuestion.
  ///
  /// In ar, this message translates to:
  /// **'لماذا تتعلّم الألمانية؟'**
  String get onboardingGoalQuestion;

  /// No description provided for @onboardingMinutesQuestion.
  ///
  /// In ar, this message translates to:
  /// **'كم دقيقة تريد أن تتعلّم كل يوم؟'**
  String get onboardingMinutesQuestion;

  /// No description provided for @minutesLight.
  ///
  /// In ar, this message translates to:
  /// **'خفيف'**
  String get minutesLight;

  /// No description provided for @minutesMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسّط'**
  String get minutesMedium;

  /// No description provided for @minutesSerious.
  ///
  /// In ar, this message translates to:
  /// **'جادّ'**
  String get minutesSerious;

  /// No description provided for @minutesIntense.
  ///
  /// In ar, this message translates to:
  /// **'مكثّف'**
  String get minutesIntense;

  /// No description provided for @onboardingScheduleQuestion.
  ///
  /// In ar, this message translates to:
  /// **'متى تتعلّم؟'**
  String get onboardingScheduleQuestion;

  /// No description provided for @onboardingScheduleNote.
  ///
  /// In ar, this message translates to:
  /// **'اختر أيام الدراسة ووقتها. نذكّرك في هذه الأيام وهذا الوقت.'**
  String get onboardingScheduleNote;

  /// No description provided for @onboardingPickDay.
  ///
  /// In ar, this message translates to:
  /// **'اختر يوماً واحداً على الأقل.'**
  String get onboardingPickDay;

  /// No description provided for @onboardingStudyTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت الدراسة'**
  String get onboardingStudyTime;

  /// No description provided for @onboardingStartNote.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك تغيير أهدافك ووقتك لاحقاً من «حسابي».'**
  String get onboardingStartNote;

  /// No description provided for @skillGrammar.
  ///
  /// In ar, this message translates to:
  /// **'القواعد'**
  String get skillGrammar;

  /// No description provided for @skillVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'المفردات'**
  String get skillVocabulary;

  /// No description provided for @skillReading.
  ///
  /// In ar, this message translates to:
  /// **'القراءة'**
  String get skillReading;

  /// No description provided for @skillListening.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع'**
  String get skillListening;

  /// No description provided for @badgeFirstLessonTitle.
  ///
  /// In ar, this message translates to:
  /// **'أول درس'**
  String get badgeFirstLessonTitle;

  /// No description provided for @badgeFirstLessonDescription.
  ///
  /// In ar, this message translates to:
  /// **'أكملت أول درس.'**
  String get badgeFirstLessonDescription;

  /// No description provided for @badgeStreak7Title.
  ///
  /// In ar, this message translates to:
  /// **'أسبوع متواصل'**
  String get badgeStreak7Title;

  /// No description provided for @badgeStreak7Description.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت 7 أيام متتالية.'**
  String get badgeStreak7Description;

  /// No description provided for @badgeStreak30Title.
  ///
  /// In ar, this message translates to:
  /// **'شهر متواصل'**
  String get badgeStreak30Title;

  /// No description provided for @badgeStreak30Description.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت 30 يوماً متتالية.'**
  String get badgeStreak30Description;

  /// No description provided for @badgeWords100Title.
  ///
  /// In ar, this message translates to:
  /// **'100 كلمة'**
  String get badgeWords100Title;

  /// No description provided for @badgeWords100Description.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت 100 كلمة.'**
  String get badgeWords100Description;

  /// No description provided for @badgeWords500Title.
  ///
  /// In ar, this message translates to:
  /// **'500 كلمة'**
  String get badgeWords500Title;

  /// No description provided for @badgeWords500Description.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت 500 كلمة.'**
  String get badgeWords500Description;

  /// No description provided for @badgeFirstReadingTitle.
  ///
  /// In ar, this message translates to:
  /// **'أول نص'**
  String get badgeFirstReadingTitle;

  /// No description provided for @badgeFirstReadingDescription.
  ///
  /// In ar, this message translates to:
  /// **'قرأت أول نص ونجحت فيه.'**
  String get badgeFirstReadingDescription;

  /// No description provided for @badgeLevelTitle.
  ///
  /// In ar, this message translates to:
  /// **'مستوى {level}'**
  String badgeLevelTitle(String level);

  /// No description provided for @badgeLevelDescription.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في مستوى {level}.'**
  String badgeLevelDescription(String level);

  /// No description provided for @reminderStudyTitle.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت الألمانية'**
  String get reminderStudyTitle;

  /// No description provided for @reminderLaterTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تتعلّم اليوم بعد'**
  String get reminderLaterTitle;

  /// No description provided for @reminderLaterBody.
  ///
  /// In ar, this message translates to:
  /// **'ما زال هناك وقت. {waiting}'**
  String reminderLaterBody(String waiting);

  /// No description provided for @reminderStreakTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلسلتك مستمرّة'**
  String get reminderStreakTitle;

  /// No description provided for @reminderStreakBody.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت {days}. {waiting} دقائق قليلة تكفي لتستمرّ.'**
  String reminderStreakBody(String days, String waiting);

  /// No description provided for @reminderStudyTitle2.
  ///
  /// In ar, this message translates to:
  /// **'موعدك مع الألمانية'**
  String get reminderStudyTitle2;

  /// No description provided for @reminderStudyBody2.
  ///
  /// In ar, this message translates to:
  /// **'بضع دقائق تكفي اليوم. {waiting}'**
  String reminderStudyBody2(String waiting);

  /// No description provided for @reminderStudyTitle3.
  ///
  /// In ar, this message translates to:
  /// **'خطوة صغيرة كل يوم'**
  String get reminderStudyTitle3;

  /// No description provided for @reminderStudyBody3.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} ابدأ الآن ولو بتمرين واحد.'**
  String reminderStudyBody3(String waiting);

  /// No description provided for @reminderStudyTitle4.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت مستعدّ؟'**
  String get reminderStudyTitle4;

  /// No description provided for @reminderStudyBody4.
  ///
  /// In ar, this message translates to:
  /// **'بدأ وقت الدراسة. {waiting}'**
  String reminderStudyBody4(String waiting);

  /// No description provided for @reminderStudyTitle5.
  ///
  /// In ar, this message translates to:
  /// **'الألمانية تنتظرك'**
  String get reminderStudyTitle5;

  /// No description provided for @reminderStudyBody5.
  ///
  /// In ar, this message translates to:
  /// **'أكمل من حيث توقّفت. {waiting}'**
  String reminderStudyBody5(String waiting);

  /// No description provided for @reminderStudyTitle6.
  ///
  /// In ar, this message translates to:
  /// **'دقائق قليلة، فرق كبير'**
  String get reminderStudyTitle6;

  /// No description provided for @reminderStudyBody6.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} التكرار هو سرّ اللغة.'**
  String reminderStudyBody6(String waiting);

  /// No description provided for @reminderStudyTitle7.
  ///
  /// In ar, this message translates to:
  /// **'اقترب من هدفك'**
  String get reminderStudyTitle7;

  /// No description provided for @reminderStudyBody7.
  ///
  /// In ar, this message translates to:
  /// **'كل درس يقرّبك من هدفك. {waiting}'**
  String reminderStudyBody7(String waiting);

  /// No description provided for @reminderLaterTitle2.
  ///
  /// In ar, this message translates to:
  /// **'يومك لم ينتهِ بعد'**
  String get reminderLaterTitle2;

  /// No description provided for @reminderLaterBody2.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} بضع دقائق تكفي.'**
  String reminderLaterBody2(String waiting);

  /// No description provided for @reminderLaterTitle3.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت الألمانية اليوم؟'**
  String get reminderLaterTitle3;

  /// No description provided for @reminderLaterBody3.
  ///
  /// In ar, this message translates to:
  /// **'لا بأس، ابدأ الآن. {waiting}'**
  String reminderLaterBody3(String waiting);

  /// No description provided for @reminderLaterTitle4.
  ///
  /// In ar, this message translates to:
  /// **'فرصة ثانية اليوم'**
  String get reminderLaterTitle4;

  /// No description provided for @reminderLaterBody4.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} تمرين واحد أفضل من لا شيء.'**
  String reminderLaterBody4(String waiting);

  /// No description provided for @reminderLaterTitle5.
  ///
  /// In ar, this message translates to:
  /// **'استراحة مع الألمانية؟'**
  String get reminderLaterTitle5;

  /// No description provided for @reminderLaterBody5.
  ///
  /// In ar, this message translates to:
  /// **'خذ لحظة وتعلّم قليلاً. {waiting}'**
  String reminderLaterBody5(String waiting);

  /// No description provided for @reminderStreakTitle2.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة جميلة، أكملها'**
  String get reminderStreakTitle2;

  /// No description provided for @reminderStreakBody2.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت {days}. تمرين واحد يكفي اليوم. {waiting}'**
  String reminderStreakBody2(String days, String waiting);

  /// No description provided for @reminderStreakTitle3.
  ///
  /// In ar, this message translates to:
  /// **'يوم آخر في سلسلتك'**
  String get reminderStreakTitle3;

  /// No description provided for @reminderStreakBody3.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت {days}، أحسنت! {waiting}'**
  String reminderStreakBody3(String days, String waiting);

  /// No description provided for @reminderStreakTitle4.
  ///
  /// In ar, this message translates to:
  /// **'سلسلتك تنتظرك'**
  String get reminderStreakTitle4;

  /// No description provided for @reminderStreakBody4.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت {days}. دقائق قليلة وتستمرّ السلسلة. {waiting}'**
  String reminderStreakBody4(String days, String waiting);

  /// No description provided for @reminderStreakTitle5.
  ///
  /// In ar, this message translates to:
  /// **'أضف يوماً إلى سلسلتك'**
  String get reminderStreakTitle5;

  /// No description provided for @reminderStreakBody5.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} تعلّمت {days}، واليوم فرصة ليوم آخر.'**
  String reminderStreakBody5(String waiting, String days);

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @notificationsEnable.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الإشعارات'**
  String get notificationsEnable;

  /// No description provided for @notificationsStudy.
  ///
  /// In ar, this message translates to:
  /// **'تذكير بوقت الدراسة'**
  String get notificationsStudy;

  /// No description provided for @notificationsStreak.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه السلسلة في المساء'**
  String get notificationsStreak;

  /// No description provided for @notificationsLimits.
  ///
  /// In ar, this message translates to:
  /// **'ثلاثة إشعارات في اليوم على الأكثر، ولا شيء بين العاشرة ليلاً والثامنة صباحاً.'**
  String get notificationsLimits;

  /// No description provided for @notificationsShifted.
  ///
  /// In ar, this message translates to:
  /// **'وقت دراستك {chosen}، لذلك يصلك التذكير على الساعة {time}.'**
  String notificationsShifted(String chosen, String time);

  /// No description provided for @notificationsNoPlan.
  ///
  /// In ar, this message translates to:
  /// **'اختر أيام الدراسة ووقتها لتصلك التذكيرات.'**
  String get notificationsNoPlan;

  /// No description provided for @notificationsBlocked.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات غير مسموحة في هاتفك.'**
  String get notificationsBlocked;

  /// No description provided for @notificationsAllow.
  ///
  /// In ar, this message translates to:
  /// **'السماح بالإشعارات'**
  String get notificationsAllow;

  /// No description provided for @notificationsOpenSettings.
  ///
  /// In ar, this message translates to:
  /// **'فتح إعدادات الهاتف'**
  String get notificationsOpenSettings;

  /// No description provided for @notificationsChangeTime.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الأيام والوقت'**
  String get notificationsChangeTime;

  /// No description provided for @notificationsOfferTitle.
  ///
  /// In ar, this message translates to:
  /// **'هل نذكّرك بوقت الدراسة؟'**
  String get notificationsOfferTitle;

  /// No description provided for @notificationsOfferBody.
  ///
  /// In ar, this message translates to:
  /// **'يصلك تذكير قصير في الأيام والوقت الذي اخترته. يمكنك إيقافه متى شئت من «حسابي».'**
  String get notificationsOfferBody;

  /// No description provided for @notificationsOfferAccept.
  ///
  /// In ar, this message translates to:
  /// **'نعم، ذكّرني'**
  String get notificationsOfferAccept;

  /// No description provided for @notificationsOfferLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقاً'**
  String get notificationsOfferLater;

  /// No description provided for @reminderChannelName.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات الدراسة'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In ar, this message translates to:
  /// **'تذكير في وقت الدراسة وحين تقترب السلسلة من الانقطاع'**
  String get reminderChannelDescription;

  /// No description provided for @waitingLesson.
  ///
  /// In ar, this message translates to:
  /// **'ينتظرك درس «{lesson}».'**
  String waitingLesson(String lesson);

  /// No description provided for @waitingCards.
  ///
  /// In ar, this message translates to:
  /// **'لديك {cards} للمراجعة.'**
  String waitingCards(String cards);

  /// No description provided for @waitingMistakes.
  ///
  /// In ar, this message translates to:
  /// **'في دفتر الأخطاء {questions} للمراجعة.'**
  String waitingMistakes(String questions);

  /// No description provided for @waitingAnything.
  ///
  /// In ar, this message translates to:
  /// **'راجع كلماتك أو اقرأ نصاً.'**
  String get waitingAnything;

  /// No description provided for @streakStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ سلسلتك اليوم'**
  String get streakStart;

  /// No description provided for @streakKeep.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم اليوم لتستمرّ سلسلتك'**
  String get streakKeep;

  /// الجملة تبدا بكلمة من اللغة (موش XP) باش الأرقام يقعدو في بلاصتهم.
  ///
  /// In ar, this message translates to:
  /// **'نقاط XP اليوم من {cap}\nالمجموع: {total}'**
  String xpToday(int cap, int total);

  /// No description provided for @weeklyTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقرير الأسبوع'**
  String get weeklyTitle;

  /// No description provided for @weeklyRange.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to}'**
  String weeklyRange(String from, String to);

  /// No description provided for @weeklyEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد نشاط في هذا الأسبوع. ابدأ اليوم!'**
  String get weeklyEmpty;

  /// No description provided for @weeklyLessons.
  ///
  /// In ar, this message translates to:
  /// **'الدروس المكتملة هذا الأسبوع'**
  String get weeklyLessons;

  /// No description provided for @weeklyWords.
  ///
  /// In ar, this message translates to:
  /// **'الكلمات الجديدة هذا الأسبوع'**
  String get weeklyWords;

  /// No description provided for @weeklyXp.
  ///
  /// In ar, this message translates to:
  /// **'نقاط XP هذا الأسبوع'**
  String get weeklyXp;

  /// No description provided for @weeklyActiveDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام التعلّم'**
  String get weeklyActiveDays;

  /// No description provided for @weeklyActiveDaysValue.
  ///
  /// In ar, this message translates to:
  /// **'{days} من {total}'**
  String weeklyActiveDaysValue(int days, int total);

  /// No description provided for @weeklyWeakest.
  ///
  /// In ar, this message translates to:
  /// **'أضعف مهارة: {skill} ({percent}%)'**
  String weeklyWeakest(String skill, int percent);

  /// No description provided for @suggestGrammar.
  ///
  /// In ar, this message translates to:
  /// **'تدرّب على أخطاء القواعد'**
  String get suggestGrammar;

  /// No description provided for @suggestVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'راجع بطاقات الكلمات'**
  String get suggestVocabulary;

  /// No description provided for @suggestReading.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ نصاً'**
  String get suggestReading;

  /// No description provided for @suggestListening.
  ///
  /// In ar, this message translates to:
  /// **'تدرّب على الاستماع في دفتر الأخطاء'**
  String get suggestListening;

  /// No description provided for @badgesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشارات ({earned} من {total})'**
  String badgesTitle(int earned, int total);

  /// No description provided for @badgeEarnedOn.
  ///
  /// In ar, this message translates to:
  /// **'{description} ({date})'**
  String badgeEarnedOn(String description, String date);

  /// No description provided for @mistakesTitle.
  ///
  /// In ar, this message translates to:
  /// **'دفتر الأخطاء'**
  String get mistakesTitle;

  /// No description provided for @mistakesNone.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أخطاء الآن'**
  String get mistakesNone;

  /// No description provided for @mistakesToReview.
  ///
  /// In ar, this message translates to:
  /// **'{questions} للمراجعة'**
  String mistakesToReview(String questions);

  /// No description provided for @mistakesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أخطاء الآن. كل سؤال تخطئ فيه يُسجَّل هنا حتى تجيب عنه إجابة صحيحة في يومين مختلفين.'**
  String get mistakesEmpty;

  /// No description provided for @mistakesRule.
  ///
  /// In ar, this message translates to:
  /// **'كل سؤال يخرج من الدفتر بعد إجابتين صحيحتين في يومين مختلفين.'**
  String get mistakesRule;

  /// No description provided for @mistakesPractice.
  ///
  /// In ar, this message translates to:
  /// **'تدرّب على الأخطاء ({count})'**
  String mistakesPractice(int count);

  /// No description provided for @lessonFallback.
  ///
  /// In ar, this message translates to:
  /// **'درس'**
  String get lessonFallback;

  /// No description provided for @mistakesLessonLine.
  ///
  /// In ar, this message translates to:
  /// **'{questions} · {leaving} في الطريق للخروج'**
  String mistakesLessonLine(String questions, int leaving);

  /// No description provided for @mistakesPracticeTitle.
  ///
  /// In ar, this message translates to:
  /// **'تمارين الأخطاء'**
  String get mistakesPracticeTitle;

  /// No description provided for @finished.
  ///
  /// In ar, this message translates to:
  /// **'انتهيت'**
  String get finished;

  /// No description provided for @mistakesBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع إلى الدفتر'**
  String get mistakesBack;

  /// No description provided for @mistakesSummary.
  ///
  /// In ar, this message translates to:
  /// **'أجبت إجابة صحيحة عن {correct} من {total}.'**
  String mistakesSummary(int correct, int total);

  /// No description provided for @mistakesCleared.
  ///
  /// In ar, this message translates to:
  /// **'الأسئلة التي أجبت عنها صحيحاً في يومين مختلفين خرجت من الدفتر.'**
  String get mistakesCleared;

  /// No description provided for @questionOf.
  ///
  /// In ar, this message translates to:
  /// **'سؤال {number} من {total}'**
  String questionOf(int number, int total);

  /// No description provided for @levelCounts.
  ///
  /// In ar, this message translates to:
  /// **'الدروس {lessons}/{totalLessons} · الامتحانات {exams}/{totalExams}'**
  String levelCounts(int lessons, int totalLessons, int exams, int totalExams);

  /// No description provided for @lessonClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق الدرس'**
  String get lessonClose;

  /// No description provided for @lessonNumber.
  ///
  /// In ar, this message translates to:
  /// **'الدرس {number}'**
  String lessonNumber(int number);

  /// No description provided for @lessonReviewBanner.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة قبل الامتحان الشامل: أعد الشرح والتمارين واختبار القواعد، ثم كلمات الدرس واختبارها.'**
  String get lessonReviewBanner;

  /// No description provided for @lessonDoneBanner.
  ///
  /// In ar, this message translates to:
  /// **'اكتمل الدرس. يمكنك إعادة أي مرحلة للمراجعة.'**
  String get lessonDoneBanner;

  /// No description provided for @lessonNext.
  ///
  /// In ar, this message translates to:
  /// **'الدرس التالي'**
  String get lessonNext;

  /// No description provided for @lessonNextTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'أكملت درسين جديدين اليوم. الدرس التالي يُفتح غداً، وحتى ذلك الحين راجع كلماتك.'**
  String get lessonNextTomorrow;

  /// No description provided for @quizAfterGrammar.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد النجاح في اختبار القواعد'**
  String get quizAfterGrammar;

  /// No description provided for @quizPassed.
  ///
  /// In ar, this message translates to:
  /// **'ناجح'**
  String get quizPassed;

  /// No description provided for @quizPassedBest.
  ///
  /// In ar, this message translates to:
  /// **'ناجح · أحسن نتيجة {percent}%'**
  String quizPassedBest(int percent);

  /// No description provided for @attemptsLeft.
  ///
  /// In ar, this message translates to:
  /// **'المحاولات المتبقية: {left} من {total}'**
  String attemptsLeft(int left, int total);

  /// No description provided for @quizSupportFirst.
  ///
  /// In ar, this message translates to:
  /// **'المحاولات المتبقية: {left} من {total} · أكمل تمارين الدعم أولاً'**
  String quizSupportFirst(int left, int total);

  /// No description provided for @quizAfterGrammarStudy.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد الشرح والتمارين'**
  String get quizAfterGrammarStudy;

  /// No description provided for @quizAfterVocabularyStudy.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد كلمات الدرس وتمارينها'**
  String get quizAfterVocabularyStudy;

  /// No description provided for @quizInfo.
  ///
  /// In ar, this message translates to:
  /// **'{questions} · النجاح بـ {percent}% · المحاولات المتبقية: {left} من {total}'**
  String quizInfo(String questions, int percent, int left, int total);

  /// No description provided for @lessonPartGrammar.
  ///
  /// In ar, this message translates to:
  /// **'1. القواعد'**
  String get lessonPartGrammar;

  /// No description provided for @lessonPartVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'2. المفردات ({words})'**
  String lessonPartVocabulary(String words);

  /// No description provided for @restudyGrammar.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات الثلاث. أعد الشرح والتمارين لتحصل على {attempts} جديدة.'**
  String restudyGrammar(String attempts);

  /// No description provided for @restudyVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات الثلاث. أعد كلمات الدرس لتحصل على {attempts} جديدة.'**
  String restudyVocabulary(String attempts);

  /// No description provided for @stageGrammarStudy.
  ///
  /// In ar, this message translates to:
  /// **'الشرح والتمارين'**
  String get stageGrammarStudy;

  /// No description provided for @stageVocabularyStudy.
  ///
  /// In ar, this message translates to:
  /// **'كلمات الدرس وتمارينها'**
  String get stageVocabularyStudy;

  /// No description provided for @stageGrammarStudyInfo.
  ///
  /// In ar, this message translates to:
  /// **'شرح وأمثلة، ثم {exercises} مع التفسير بعد كل إجابة'**
  String stageGrammarStudyInfo(String exercises);

  /// No description provided for @stageVocabularyStudyInfo.
  ///
  /// In ar, this message translates to:
  /// **'الكلمات بالصوت والمثال، ثم تمارين مع التفسير'**
  String get stageVocabularyStudyInfo;

  /// No description provided for @wordMatchTitle.
  ///
  /// In ar, this message translates to:
  /// **'اربط الكلمات'**
  String get wordMatchTitle;

  /// No description provided for @wordMatchInfo.
  ///
  /// In ar, this message translates to:
  /// **'تمرين إضافي بلا نتيجة'**
  String get wordMatchInfo;

  /// No description provided for @wordMatchPrompt.
  ///
  /// In ar, this message translates to:
  /// **'اربط كل كلمة بمعناها'**
  String get wordMatchPrompt;

  /// No description provided for @wordMatchRound.
  ///
  /// In ar, this message translates to:
  /// **'الجولة {round} من {total}'**
  String wordMatchRound(int round, int total);

  /// No description provided for @wordMatchDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! ربطت {words} بمعانيها.'**
  String wordMatchDone(String words);

  /// No description provided for @wordMatchAgain.
  ///
  /// In ar, this message translates to:
  /// **'العب مرة أخرى'**
  String get wordMatchAgain;

  /// No description provided for @stageSupport.
  ///
  /// In ar, this message translates to:
  /// **'تمارين الدعم'**
  String get stageSupport;

  /// No description provided for @stageSupportInfo.
  ///
  /// In ar, this message translates to:
  /// **'على ما أخطأت فيه، قبل المحاولة التالية'**
  String get stageSupportInfo;

  /// No description provided for @grammarQuiz.
  ///
  /// In ar, this message translates to:
  /// **'اختبار القواعد'**
  String get grammarQuiz;

  /// No description provided for @vocabularyQuiz.
  ///
  /// In ar, this message translates to:
  /// **'اختبار المفردات'**
  String get vocabularyQuiz;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get close;

  /// No description provided for @quizHeader.
  ///
  /// In ar, this message translates to:
  /// **'{title} · سؤال {number} من {total}'**
  String quizHeader(String title, int number, int total);

  /// No description provided for @quizStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الاختبار'**
  String get quizStart;

  /// No description provided for @quizIntro.
  ///
  /// In ar, this message translates to:
  /// **'{questions} بدون تفسير أثناء الاختبار.\nتحتاج إلى {percent}% على الأقل ({needed} من {total}).'**
  String quizIntro(String questions, int percent, int needed, int total);

  /// No description provided for @backToLesson.
  ///
  /// In ar, this message translates to:
  /// **'رجوع إلى الدرس'**
  String get backToLesson;

  /// No description provided for @quizLessonDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! اكتمل الدرس.'**
  String get quizLessonDone;

  /// No description provided for @quizGrammarPassed.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! نجحت في القواعد. انتقل الآن إلى مفردات الدرس.'**
  String get quizGrammarPassed;

  /// No description provided for @quizVocabularyPassed.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! نجحت في المفردات.'**
  String get quizVocabularyPassed;

  /// No description provided for @quizFailedSupport.
  ///
  /// In ar, this message translates to:
  /// **'تحتاج إلى {percent}% على الأقل. بقيت لك {left} من {attempts}. قبل المحاولة التالية، أكمل تمارين الدعم على ما أخطأت فيه.'**
  String quizFailedSupport(int percent, int left, String attempts);

  /// No description provided for @quizRestudyGrammar.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات الثلاث. أعد الشرح والتمارين، وستحصل على {attempts} جديدة.'**
  String quizRestudyGrammar(String attempts);

  /// No description provided for @quizRestudyVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات الثلاث. أعد كلمات الدرس وتمارينها، وستحصل على {attempts} جديدة.'**
  String quizRestudyVocabulary(String attempts);

  /// No description provided for @quizRedoLesson.
  ///
  /// In ar, this message translates to:
  /// **'أعد الدرس'**
  String get quizRedoLesson;

  /// No description provided for @quizRedoWords.
  ///
  /// In ar, this message translates to:
  /// **'أعد كلمات الدرس'**
  String get quizRedoWords;

  /// No description provided for @result.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة'**
  String get result;

  /// No description provided for @correctOf.
  ///
  /// In ar, this message translates to:
  /// **'{correct} من {total}'**
  String correctOf(String correct, int total);

  /// No description provided for @quizDailyLimit.
  ///
  /// In ar, this message translates to:
  /// **'أكملت درسين جديدين اليوم، وهو الحدّ اليومي. الدرس التالي يُفتح غداً.'**
  String get quizDailyLimit;

  /// No description provided for @exerciseOf.
  ///
  /// In ar, this message translates to:
  /// **'تمرين · {number} من {total}'**
  String exerciseOf(int number, int total);

  /// No description provided for @studyFinishGrammar.
  ///
  /// In ar, this message translates to:
  /// **'انتهيت من الشرح والتمارين'**
  String get studyFinishGrammar;

  /// No description provided for @studyFinishVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'انتهيت من كلمات الدرس'**
  String get studyFinishVocabulary;

  /// No description provided for @supportIntroGrammar.
  ///
  /// In ar, this message translates to:
  /// **'قبل المحاولة التالية، تدرّب على النقاط التي أخطأت فيها. بعد كل إجابة ستجد شرح القاعدة.'**
  String get supportIntroGrammar;

  /// No description provided for @supportIntroVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'قبل المحاولة التالية، تدرّب على الكلمات التي أخطأت فيها. بعد كل إجابة ستجد المعنى والقاعدة.'**
  String get supportIntroVocabulary;

  /// No description provided for @supportOf.
  ///
  /// In ar, this message translates to:
  /// **'دعم · {number} من {total}'**
  String supportOf(int number, int total);

  /// No description provided for @supportFinish.
  ///
  /// In ar, this message translates to:
  /// **'انتهيت من تمارين الدعم'**
  String get supportFinish;

  /// No description provided for @explanationOf.
  ///
  /// In ar, this message translates to:
  /// **'الشرح · {number} من {total}'**
  String explanationOf(int number, int total);

  /// No description provided for @examples.
  ///
  /// In ar, this message translates to:
  /// **'أمثلة'**
  String get examples;

  /// No description provided for @startExercises.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التمارين'**
  String get startExercises;

  /// No description provided for @lessonWords.
  ///
  /// In ar, this message translates to:
  /// **'كلمات الدرس · {words}'**
  String lessonWords(String words);

  /// No description provided for @start.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get start;

  /// No description provided for @examplesIntro.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ كل جملة بالألمانية، ثم انظر إلى ترجمتها.'**
  String get examplesIntro;

  /// No description provided for @wordsIntro.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى كل كلمة واقرأ معناها ومثالها. احفظ الأسماء مع أداتها وجمعها.'**
  String get wordsIntro;

  /// {plural} ألماني بين [[ و]] (MixedText).
  ///
  /// In ar, this message translates to:
  /// **'الجمع: {plural}'**
  String wordPlural(String plural);

  /// No description provided for @wordNoPlural.
  ///
  /// In ar, this message translates to:
  /// **'لا يُجمع عادةً'**
  String get wordNoPlural;

  /// No description provided for @pronunciationPractice.
  ///
  /// In ar, this message translates to:
  /// **'تدرّب على النطق'**
  String get pronunciationPractice;

  /// No description provided for @pronunciationHint.
  ///
  /// In ar, this message translates to:
  /// **'النطق: {hint}'**
  String pronunciationHint(String hint);

  /// No description provided for @check.
  ///
  /// In ar, this message translates to:
  /// **'تحقّق'**
  String get check;

  /// No description provided for @typeHere.
  ///
  /// In ar, this message translates to:
  /// **'اكتب هنا'**
  String get typeHere;

  /// الحروف الألمانية بين [[ و]] (MixedText).
  ///
  /// In ar, this message translates to:
  /// **'يمكنك كتابة {letters} هكذا: {replacements}'**
  String umlautHint(String letters, String replacements);

  /// No description provided for @fillBlankPrompt.
  ///
  /// In ar, this message translates to:
  /// **'أكمل الفراغ:'**
  String get fillBlankPrompt;

  /// No description provided for @wordOrderPrompt.
  ///
  /// In ar, this message translates to:
  /// **'رتّب الكلمات لتكوين الجملة:'**
  String get wordOrderPrompt;

  /// No description provided for @answerCorrect.
  ///
  /// In ar, this message translates to:
  /// **'إجابة صحيحة، أحسنت!'**
  String get answerCorrect;

  /// No description provided for @answerWrong.
  ///
  /// In ar, this message translates to:
  /// **'إجابة خاطئة'**
  String get answerWrong;

  /// No description provided for @yourAnswer.
  ///
  /// In ar, this message translates to:
  /// **'إجابتك:'**
  String get yourAnswer;

  /// No description provided for @correctAnswer.
  ///
  /// In ar, this message translates to:
  /// **'الإجابة الصحيحة:'**
  String get correctAnswer;

  /// No description provided for @why.
  ///
  /// In ar, this message translates to:
  /// **'لماذا؟'**
  String get why;

  /// No description provided for @rule.
  ///
  /// In ar, this message translates to:
  /// **'القاعدة'**
  String get rule;

  /// No description provided for @proceed.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get proceed;

  /// No description provided for @dailyReview.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة اليومية'**
  String get dailyReview;

  /// No description provided for @cardOf.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة {number} من {total}'**
  String cardOf(int number, int total);

  /// No description provided for @flipCard.
  ///
  /// In ar, this message translates to:
  /// **'اقلب البطاقة'**
  String get flipCard;

  /// No description provided for @forgot.
  ///
  /// In ar, this message translates to:
  /// **'لم أتذكّر'**
  String get forgot;

  /// No description provided for @remembered.
  ///
  /// In ar, this message translates to:
  /// **'تذكّرت'**
  String get remembered;

  /// No description provided for @reviewHint.
  ///
  /// In ar, this message translates to:
  /// **'تذكّر المعنى، ثم اقلب البطاقة.'**
  String get reviewHint;

  /// No description provided for @reviewFinished.
  ///
  /// In ar, this message translates to:
  /// **'انتهت المراجعة'**
  String get reviewFinished;

  /// No description provided for @reviewNoCards.
  ///
  /// In ar, this message translates to:
  /// **'لا بطاقات للمراجعة اليوم.'**
  String get reviewNoCards;

  /// No description provided for @reviewSummary.
  ///
  /// In ar, this message translates to:
  /// **'تذكّرت {remembered} من {words}.'**
  String reviewSummary(int remembered, String words);

  /// No description provided for @reviewMastered.
  ///
  /// In ar, this message translates to:
  /// **'مجموع الكلمات المحفوظة: {mastered}. الكلمات التي نسيتها تعود غداً، والتي تذكّرتها تعود بعد مدة أطول.'**
  String reviewMastered(int mastered);

  /// No description provided for @vocabularyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مفردات {level}'**
  String vocabularyTitle(String level);

  /// No description provided for @vocabularyMastered.
  ///
  /// In ar, this message translates to:
  /// **'حفظت {mastered} من {words}'**
  String vocabularyMastered(int mastered, String words);

  /// No description provided for @vocabularyLearned.
  ///
  /// In ar, this message translates to:
  /// **'تعلّمت {words} في الدروس. الكلمة تُحسب محفوظة بعد أن تتذكّرها في المراجعة ثلاث مرات متتالية.'**
  String vocabularyLearned(String words);

  /// No description provided for @noReviewToday.
  ///
  /// In ar, this message translates to:
  /// **'لا مراجعة اليوم'**
  String get noReviewToday;

  /// No description provided for @dailyReviewCards.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة اليومية · {cards}'**
  String dailyReviewCards(String cards);

  /// No description provided for @notStudiedYet.
  ///
  /// In ar, this message translates to:
  /// **'لم تُدرس بعد'**
  String get notStudiedYet;

  /// No description provided for @mastered.
  ///
  /// In ar, this message translates to:
  /// **'محفوظة'**
  String get mastered;

  /// No description provided for @pronunciationListenOnly.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك الآن الاستماع إلى الكلمة وتكرارها بصوتك.'**
  String get pronunciationListenOnly;

  /// No description provided for @pronunciationStepWord.
  ///
  /// In ar, this message translates to:
  /// **'١. استمع إلى الكلمة ثم انطقها.'**
  String get pronunciationStepWord;

  /// No description provided for @pronunciationStepSentence.
  ///
  /// In ar, this message translates to:
  /// **'٢. استمع إلى جملة المثال ثم انطقها.'**
  String get pronunciationStepSentence;

  /// No description provided for @pronunciationNothingHeard.
  ///
  /// In ar, this message translates to:
  /// **'لم أسمع شيئاً. اقترب من الميكروفون وحاول مرّة أخرى.'**
  String get pronunciationNothingHeard;

  /// No description provided for @pronunciationExcellent.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز! النطق {percent}%.'**
  String pronunciationExcellent(int percent);

  /// No description provided for @pronunciationScore.
  ///
  /// In ar, this message translates to:
  /// **'النطق {percent}%. الكلمات الحمراء خاطئة، والمشطوبة لم تُسمع.'**
  String pronunciationScore(int percent);

  /// No description provided for @pronunciationHeard.
  ///
  /// In ar, this message translates to:
  /// **'سمعتُ: {heard}'**
  String pronunciationHeard(String heard);

  /// No description provided for @pronunciationSpeak.
  ///
  /// In ar, this message translates to:
  /// **'انطق'**
  String get pronunciationSpeak;

  /// No description provided for @pronunciationAgain.
  ///
  /// In ar, this message translates to:
  /// **'أعد'**
  String get pronunciationAgain;

  /// No description provided for @pronunciationToSentence.
  ///
  /// In ar, this message translates to:
  /// **'إلى الجملة'**
  String get pronunciationToSentence;

  /// No description provided for @pronunciationSummary.
  ///
  /// In ar, this message translates to:
  /// **'نطق الكلمة: {word}% · نطق الجملة: {sentence}%'**
  String pronunciationSummary(int word, int sentence);

  /// No description provided for @pronunciationAllGood.
  ///
  /// In ar, this message translates to:
  /// **'نطق ممتاز!'**
  String get pronunciationAllGood;

  /// No description provided for @pronunciationTryAgain.
  ///
  /// In ar, this message translates to:
  /// **'استمع مرّة أخرى وكرّر بصوت واضح حتى تتحسّن النتيجة.'**
  String get pronunciationTryAgain;

  /// No description provided for @pronunciationRestart.
  ///
  /// In ar, this message translates to:
  /// **'من جديد'**
  String get pronunciationRestart;

  /// No description provided for @devModeTitle.
  ///
  /// In ar, this message translates to:
  /// **'وضع المطوّر'**
  String get devModeTitle;

  /// No description provided for @devModeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يتجاوز حدّ الدرسين في اليوم ويفتح كل الامتحانات التدريبية.'**
  String get devModeSubtitle;

  /// No description provided for @devCompleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'إكمال كل دروس {level}'**
  String devCompleteTitle(String level);

  /// No description provided for @devCompleteSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يظهر في نسخة debug فقط، ويُحفظ كتقدّم عادي.'**
  String get devCompleteSubtitle;

  /// No description provided for @devComplete.
  ///
  /// In ar, this message translates to:
  /// **'إكمال'**
  String get devComplete;

  /// No description provided for @devPreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'جرّب البداية كطالب جديد'**
  String get devPreviewTitle;

  /// No description provided for @devPreviewSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل شاشات البداية من أوّلها. لا يتغيّر تقدّمك ولا حسابك.'**
  String get devPreviewSubtitle;

  /// No description provided for @devPreviewStart.
  ///
  /// In ar, this message translates to:
  /// **'جرّب'**
  String get devPreviewStart;

  /// No description provided for @devPreviewNote.
  ///
  /// In ar, this message translates to:
  /// **'تجربة: لا يُحفظ ولا يُرسل شيء'**
  String get devPreviewNote;

  /// No description provided for @devPreviewExit.
  ///
  /// In ar, this message translates to:
  /// **'خروج'**
  String get devPreviewExit;

  /// No description provided for @devComebackTitle.
  ///
  /// In ar, this message translates to:
  /// **'تجربة اختبار العودة'**
  String get devComebackTitle;

  /// No description provided for @devComebackSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كأنّك غبت 7 أيام أو 30 يوماً. لا يُحفظ شيء.'**
  String get devComebackSubtitle;

  /// No description provided for @weekOf.
  ///
  /// In ar, this message translates to:
  /// **'الأسبوع {week} من {total}'**
  String weekOf(int week, int total);

  /// No description provided for @weekOver.
  ///
  /// In ar, this message translates to:
  /// **'الأسبوع {week} · المدة المقترحة {weeks}'**
  String weekOver(int week, String weeks);

  /// No description provided for @dailyLimit.
  ///
  /// In ar, this message translates to:
  /// **'درسان جديدان في اليوم على الأكثر'**
  String get dailyLimit;

  /// No description provided for @dailyLimitDone.
  ///
  /// In ar, this message translates to:
  /// **'درسان جديدان في اليوم على الأكثر · أكملت اليوم {done}'**
  String dailyLimitDone(int done);

  /// No description provided for @dailyReviewColon.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة اليومية: {cards}'**
  String dailyReviewColon(String cards);

  /// No description provided for @readingsPassed.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في {passed} من {texts}'**
  String readingsPassed(int passed, String texts);

  /// No description provided for @readingNext.
  ///
  /// In ar, this message translates to:
  /// **'النص التالي: {title}'**
  String readingNext(String title);

  /// No description provided for @readingsAfterLessons.
  ///
  /// In ar, this message translates to:
  /// **'تُفتح النصوص بعد إكمال الدروس'**
  String get readingsAfterLessons;

  /// No description provided for @readingNoneNew.
  ///
  /// In ar, this message translates to:
  /// **'لا نص جديد الآن'**
  String get readingNoneNew;

  /// No description provided for @levelUnlocksAfter.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد النجاح في الامتحانات الشاملة لمستوى {level}'**
  String levelUnlocksAfter(String level);

  /// No description provided for @levelExamsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الامتحانات الشاملة'**
  String get levelExamsTitle;

  /// No description provided for @levelPassed.
  ///
  /// In ar, this message translates to:
  /// **'المستوى ناجح'**
  String get levelPassed;

  /// No description provided for @levelExamsLocked.
  ///
  /// In ar, this message translates to:
  /// **'مقفلة · أكمل الدروس كلها أولاً ({done}/{total})'**
  String levelExamsLocked(int done, int total);

  /// No description provided for @levelExamsRules.
  ///
  /// In ar, this message translates to:
  /// **'الامتحان ينجح بـ {examPercent}% في المجموع و{sectionPercent}% في كل قسم. المستوى ينجح بالنجاح في كل الامتحانات ومعدّل {averagePercent}% على الأقل. لكل امتحان {attempts}.'**
  String levelExamsRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
    String attempts,
  );

  /// No description provided for @examsPassedLabel.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في'**
  String get examsPassedLabel;

  /// No description provided for @averageLabel.
  ///
  /// In ar, this message translates to:
  /// **'المعدّل'**
  String get averageLabel;

  /// No description provided for @attemptsLeftLabel.
  ///
  /// In ar, this message translates to:
  /// **'المحاولات المتبقية'**
  String get attemptsLeftLabel;

  /// No description provided for @examPassedEarlierVersion.
  ///
  /// In ar, this message translates to:
  /// **'ناجح (في نسخة سابقة من التطبيق)'**
  String get examPassedEarlierVersion;

  /// No description provided for @reviewFirst.
  ///
  /// In ar, this message translates to:
  /// **'راجع أولاً: {lessons}'**
  String reviewFirst(String lessons);

  /// No description provided for @examReady.
  ///
  /// In ar, this message translates to:
  /// **'جاهز · المحاولات المتبقية {left} من {total}'**
  String examReady(int left, int total);

  /// No description provided for @examLastAttempt.
  ///
  /// In ar, this message translates to:
  /// **'آخر محاولة {percent}% · المحاولات المتبقية {left} من {total}'**
  String examLastAttempt(int percent, int left, int total);

  /// No description provided for @lessonReviewNeeded.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة مطلوبة للامتحان الشامل'**
  String get lessonReviewNeeded;

  /// No description provided for @lessonCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get lessonCompleted;

  /// No description provided for @lessonCompletedScore.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل · {percent}%'**
  String lessonCompletedScore(int percent);

  /// No description provided for @lessonAvailable.
  ///
  /// In ar, this message translates to:
  /// **'متاح'**
  String get lessonAvailable;

  /// No description provided for @lessonTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح غداً · درسان جديدان في اليوم'**
  String get lessonTomorrow;

  /// No description provided for @lessonLocked.
  ///
  /// In ar, this message translates to:
  /// **'مقفل · أكمل الدرس السابق'**
  String get lessonLocked;

  /// No description provided for @readingTitle.
  ///
  /// In ar, this message translates to:
  /// **'القراءة {level}'**
  String readingTitle(String level);

  /// No description provided for @readingIntro.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى النص واقرأه، ثم أجب عن أسئلة الفهم ({quizPercent}% للنجاح)، ثم اقرأه بصوتك ({aloudPercent}% للنجاح). يُفتح نص جديد كل يوم، بعد إكمال الدرس الذي يسبقه.'**
  String readingIntro(int quizPercent, int aloudPercent);

  /// No description provided for @readingAfterLesson.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد الدرس {number}'**
  String readingAfterLesson(int number);

  /// No description provided for @readAloudSkipped.
  ///
  /// In ar, this message translates to:
  /// **'القراءة بالصوت: تُجووزت'**
  String get readAloudSkipped;

  /// No description provided for @readAloudPercent.
  ///
  /// In ar, this message translates to:
  /// **'القراءة بالصوت: {percent}%'**
  String readAloudPercent(int percent);

  /// No description provided for @readingStatus.
  ///
  /// In ar, this message translates to:
  /// **'الفهم: {quizPercent}% · {aloud}'**
  String readingStatus(int quizPercent, String aloud);

  /// No description provided for @readingListenRead.
  ///
  /// In ar, this message translates to:
  /// **'استمع واقرأ'**
  String get readingListenRead;

  /// No description provided for @readingToQuiz.
  ///
  /// In ar, this message translates to:
  /// **'إلى أسئلة الفهم'**
  String get readingToQuiz;

  /// No description provided for @readingToAloud.
  ///
  /// In ar, this message translates to:
  /// **'إلى القراءة بصوتك'**
  String get readingToAloud;

  /// No description provided for @tryAgain.
  ///
  /// In ar, this message translates to:
  /// **'أعد المحاولة'**
  String get tryAgain;

  /// No description provided for @readingQuestions.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة الفهم'**
  String get readingQuestions;

  /// No description provided for @readingText.
  ///
  /// In ar, this message translates to:
  /// **'النص'**
  String get readingText;

  /// No description provided for @readingAloudHint.
  ///
  /// In ar, this message translates to:
  /// **'بعد أسئلة الفهم تقرأ النص بصوتك. تصل إلى هذه الخطوة عندما تحصل على {percent}% على الأقل.'**
  String readingAloudHint(int percent);

  /// No description provided for @readingQuizPassed.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أجبت عن {percent}% من الأسئلة إجابة صحيحة.'**
  String readingQuizPassed(int percent);

  /// No description provided for @readingQuizFailed.
  ///
  /// In ar, this message translates to:
  /// **'نتيجتك {percent}%، وتحتاج إلى {needed}% على الأقل. اقرأ النص مرّة أخرى ثم أعد المحاولة.'**
  String readingQuizFailed(int percent, int needed);

  /// No description provided for @readingSkipAloud.
  ///
  /// In ar, this message translates to:
  /// **'تجاوز القراءة بالصوت'**
  String get readingSkipAloud;

  /// No description provided for @readingSkipNote.
  ///
  /// In ar, this message translates to:
  /// **'إذا تجاوزت هذه الخطوة، يُحسب النص بنتيجة أسئلة الفهم.'**
  String get readingSkipNote;

  /// No description provided for @readingAloudTitle.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ بصوتك'**
  String get readingAloudTitle;

  /// No description provided for @stop.
  ///
  /// In ar, this message translates to:
  /// **'توقّف'**
  String get stop;

  /// No description provided for @readingStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get readingStart;

  /// No description provided for @finish.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء'**
  String get finish;

  /// No description provided for @readingAgain.
  ///
  /// In ar, this message translates to:
  /// **'أعد القراءة'**
  String get readingAgain;

  /// {words} بخطّ عريض.
  ///
  /// In ar, this message translates to:
  /// **'قبل النتيجة: هذه الكلمات لم تُسمع في بداية الجملة لأنّ الميكروفون كان يبدأ من جديد. أعد قراءتها: {words}'**
  String readingRetryWords(String words);

  /// No description provided for @readingSentenceFailed.
  ///
  /// In ar, this message translates to:
  /// **'لم تنجح الجملة {number}: قرأت {percent}% من كلماتها قراءة صحيحة، وتحتاج إلى {needed}%. أعد قراءتها من أوّلها، أو تخطَّها فتُحسب خاطئة.'**
  String readingSentenceFailed(int number, int percent, int needed);

  /// No description provided for @readingSentenceWrong.
  ///
  /// In ar, this message translates to:
  /// **'لم تقرأ الجملة قراءة صحيحة. حاول مرّة أخرى.'**
  String get readingSentenceWrong;

  /// {word} بخطّ عريض.
  ///
  /// In ar, this message translates to:
  /// **'توقّف التسجيل قبل نهاية النص. تابع القراءة من كلمة {word}.'**
  String readingPaused(String word);

  /// No description provided for @readingListening.
  ///
  /// In ar, this message translates to:
  /// **'أستمع إليك… اقرأ الجملة المظلّلة بصوت واضح. عندما تقرؤها قراءة صحيحة ننتقل إلى الجملة التالية.'**
  String get readingListening;

  /// No description provided for @readingInstructions.
  ///
  /// In ar, this message translates to:
  /// **'اضغط «{button}» واقرأ النص جملةً جملةً بصوت واضح. تحتاج إلى {percent}% من الكلمات صحيحة.'**
  String readingInstructions(String button, int percent);

  /// No description provided for @sentenceOf.
  ///
  /// In ar, this message translates to:
  /// **'الجملة {number} من {total}'**
  String sentenceOf(int number, int total);

  /// No description provided for @readingSkipSentence.
  ///
  /// In ar, this message translates to:
  /// **'تخطَّ الجملة'**
  String get readingSkipSentence;

  /// No description provided for @readingAloudPassed.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز! قرأت {percent}% من الكلمات قراءة صحيحة.'**
  String readingAloudPassed(int percent);

  /// No description provided for @readingAloudFailed.
  ///
  /// In ar, this message translates to:
  /// **'قرأت {percent}% من الكلمات قراءة صحيحة، وتحتاج إلى {needed}%. الكلمات الملوّنة بالأحمر خاطئة، والمشطوبة لم تُسمع.'**
  String readingAloudFailed(int percent, int needed);

  /// No description provided for @mistakes.
  ///
  /// In ar, this message translates to:
  /// **'الأخطاء'**
  String get mistakes;

  /// No description provided for @notHeard.
  ///
  /// In ar, this message translates to:
  /// **'لم تُسمع'**
  String get notHeard;

  /// No description provided for @readingBackToTexts.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى النصوص'**
  String get readingBackToTexts;

  /// No description provided for @readingPassed.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في هذا النص!'**
  String get readingPassed;

  /// No description provided for @readingNotPassed.
  ///
  /// In ar, this message translates to:
  /// **'لم تنجح في هذا النص بعد.'**
  String get readingNotPassed;

  /// No description provided for @readingQuizPercent.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة الفهم: {percent}%'**
  String readingQuizPercent(int percent);

  /// No description provided for @trueOrFalse.
  ///
  /// In ar, this message translates to:
  /// **'صحيح أم خطأ؟'**
  String get trueOrFalse;

  /// No description provided for @readingSpeakInDialog.
  ///
  /// In ar, this message translates to:
  /// **'تكلّم في نافذة Google'**
  String get readingSpeakInDialog;

  /// No description provided for @readingNow.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ الآن'**
  String get readingNow;

  /// No description provided for @readingWait.
  ///
  /// In ar, this message translates to:
  /// **'انتظر…'**
  String get readingWait;

  /// No description provided for @explainMistakesTitle.
  ///
  /// In ar, this message translates to:
  /// **'شرح الأخطاء'**
  String get explainMistakesTitle;

  /// No description provided for @explainMistakes.
  ///
  /// In ar, this message translates to:
  /// **'اشرح أخطائي'**
  String get explainMistakes;

  /// No description provided for @sectionGrammar.
  ///
  /// In ar, this message translates to:
  /// **'القواعد والمفردات'**
  String get sectionGrammar;

  /// No description provided for @sectionListening.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع'**
  String get sectionListening;

  /// No description provided for @sectionReading.
  ///
  /// In ar, this message translates to:
  /// **'القراءة'**
  String get sectionReading;

  /// No description provided for @sectionWriting.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة'**
  String get sectionWriting;

  /// No description provided for @sectionSpeaking.
  ///
  /// In ar, this message translates to:
  /// **'المحادثة'**
  String get sectionSpeaking;

  /// {level}: الرمز بين [[ و]] (MixedText).
  ///
  /// In ar, this message translates to:
  /// **'الامتحان الشامل {number} لمستوى {level}'**
  String levelExamTitle(int number, String level);

  /// «تدريب بصيغة…»، موش «امتحان رسمي». {format}: «[[Goethe A1]]».
  ///
  /// In ar, this message translates to:
  /// **'امتحان تدريبي على شكل {format} – رقم {number}'**
  String practiceExamTitle(String format, int number);

  /// No description provided for @guidanceExcellent.
  ///
  /// In ar, this message translates to:
  /// **'متفوّق'**
  String get guidanceExcellent;

  /// No description provided for @guidancePassed.
  ///
  /// In ar, this message translates to:
  /// **'ناجح'**
  String get guidancePassed;

  /// No description provided for @guidanceAcceptable.
  ///
  /// In ar, this message translates to:
  /// **'مقبول'**
  String get guidanceAcceptable;

  /// No description provided for @guidanceFailed.
  ///
  /// In ar, this message translates to:
  /// **'غير ناجح'**
  String get guidanceFailed;

  /// No description provided for @durationMinutesSeconds.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} و{seconds}'**
  String durationMinutesSeconds(String minutes, String seconds);

  /// No description provided for @trueLabel.
  ///
  /// In ar, this message translates to:
  /// **'صحيح'**
  String get trueLabel;

  /// No description provided for @falseLabel.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get falseLabel;

  /// No description provided for @playing.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التشغيل…'**
  String get playing;

  /// No description provided for @playedTwice.
  ///
  /// In ar, this message translates to:
  /// **'استمعت إليه مرتين'**
  String get playedTwice;

  /// No description provided for @playsLeft.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي: {left}'**
  String playsLeft(int left);

  /// No description provided for @writingWordCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الكلمات: {count} (المطلوب نحو {target})'**
  String writingWordCount(int count, String target);

  /// No description provided for @examsDisclaimer.
  ///
  /// In ar, this message translates to:
  /// **'تدريبات أصلية على شكل امتحانات اللغة المعروفة. ليست امتحانات رسمية، ولا ترتبط بأي جهة تنظّم الامتحانات.'**
  String get examsDisclaimer;

  /// No description provided for @devModeExamsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يفتح كل الامتحانات ويتجاوز حدّ الدرسين في اليوم. يظهر في نسخة debug فقط، ولا يُحفظ.'**
  String get devModeExamsSubtitle;

  /// No description provided for @examsPassedOf.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في {passed} من {total}'**
  String examsPassedOf(int passed, int total);

  /// No description provided for @practiceExamsLocked.
  ///
  /// In ar, this message translates to:
  /// **'تُفتح بعد النجاح في الامتحان الشامل لمستوى {level} في «تعلّم».'**
  String practiceExamsLocked(String level);

  /// No description provided for @examHonestyNote.
  ///
  /// In ar, this message translates to:
  /// **'لا تستعن بمترجم أو بأيّ أداة خارجية: في الامتحان الرسمي ستكون وحدك، والاستعانة بها هنا تخفي عنك نقاط ضعفك وتضرّك يوم الامتحان.'**
  String get examHonestyNote;

  /// No description provided for @examLeftTitle.
  ///
  /// In ar, this message translates to:
  /// **'خرجت من التطبيق أثناء القسم'**
  String get examLeftTitle;

  /// No description provided for @examLeftMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا تخرج من التطبيق أثناء الامتحان. إذا خرجت مرّة أخرى، يُسلَّم القسم تلقائياً بالإجابات التي أعطيتها.'**
  String get examLeftMessage;

  /// No description provided for @examSubmittedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسليم القسم'**
  String get examSubmittedTitle;

  /// No description provided for @examSubmittedMessage.
  ///
  /// In ar, this message translates to:
  /// **'خرجت من التطبيق مرّة ثانية، فسُلِّم القسم تلقائياً.'**
  String get examSubmittedMessage;

  /// No description provided for @ok.
  ///
  /// In ar, this message translates to:
  /// **'حسناً'**
  String get ok;

  /// No description provided for @examFinishSectionQuestion.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء القسم؟'**
  String get examFinishSectionQuestion;

  /// No description provided for @examUnanswered.
  ///
  /// In ar, this message translates to:
  /// **'لم تُجب عن {count} من الأسئلة. لن تستطيع الرجوع إلى هذا القسم بعد إنهائه.'**
  String examUnanswered(int count);

  /// No description provided for @examFinishSection.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء القسم'**
  String get examFinishSection;

  /// No description provided for @examTimeUp.
  ///
  /// In ar, this message translates to:
  /// **'انتهى وقت القسم، وتم تسليمه تلقائياً.'**
  String get examTimeUp;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @examExitQuestion.
  ///
  /// In ar, this message translates to:
  /// **'الخروج من التدريب؟'**
  String get examExitQuestion;

  /// No description provided for @examExitMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستفقد إجاباتك في هذه المحاولة.'**
  String get examExitMessage;

  /// No description provided for @exit.
  ///
  /// In ar, this message translates to:
  /// **'خروج'**
  String get exit;

  /// No description provided for @examRuleTime.
  ///
  /// In ar, this message translates to:
  /// **'لكل قسم وقت محدّد، وعند انتهائه يُسلَّم القسم تلقائياً.'**
  String get examRuleTime;

  /// No description provided for @examRuleLeave.
  ///
  /// In ar, this message translates to:
  /// **'لا تخرج من التطبيق أثناء القسم: في المرّة الأولى يظهر لك تنبيه، وفي المرّة الثانية يُسلَّم القسم تلقائياً.'**
  String get examRuleLeave;

  /// No description provided for @examRuleShuffle.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب الأسئلة والخيارات يتغيّر في كل محاولة.'**
  String get examRuleShuffle;

  /// No description provided for @examRuleListening.
  ///
  /// In ar, this message translates to:
  /// **'في الاستماع يمكنك تشغيل كل تسجيل مرتين فقط.'**
  String get examRuleListening;

  /// No description provided for @examRulePassExam.
  ///
  /// In ar, this message translates to:
  /// **'تنجح في هذا الامتحان إذا حصلت على {examPercent}% على الأقل في المجموع و{sectionPercent}% على الأقل في كل قسم.'**
  String examRulePassExam(int examPercent, int sectionPercent);

  /// No description provided for @examRulePassLevel.
  ///
  /// In ar, this message translates to:
  /// **'تنجح في المستوى إذا نجحت في كل الامتحانات الشاملة بمعدّل {percent}% على الأقل. عندها يُفتح المستوى التالي في «تعلّم» و«امتحانات».'**
  String examRulePassLevel(int percent);

  /// No description provided for @examRuleAttempts.
  ///
  /// In ar, this message translates to:
  /// **'لكل امتحان {attempts}. بعد {attempts} غير ناجحة تعود إلى الدروس التي أخطأت فيها، ثم تحصل على {attemptsOblique} جديدة.'**
  String examRuleAttempts(String attempts, String attemptsOblique);

  /// No description provided for @examRulePassPractice.
  ///
  /// In ar, this message translates to:
  /// **'تنجح إذا حصلت على {percent}% على الأقل في كل قسم يُصحَّح.'**
  String examRulePassPractice(int percent);

  /// No description provided for @examRuleWriting.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة تُحفظ على هاتفك ولا تُصحَّح آلياً. بعد الامتحان ترى إجابة نموذجية.'**
  String get examRuleWriting;

  /// No description provided for @levelExamHeader.
  ///
  /// In ar, this message translates to:
  /// **'امتحان المستوى'**
  String get levelExamHeader;

  /// No description provided for @practiceHeader.
  ///
  /// In ar, this message translates to:
  /// **'تدريب غير رسمي'**
  String get practiceHeader;

  /// No description provided for @practiceStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التدريب'**
  String get practiceStart;

  /// No description provided for @levelExamDescription.
  ///
  /// In ar, this message translates to:
  /// **'يقيس هذا الامتحان ما تعلّمته في دروس المستوى كلها.'**
  String get levelExamDescription;

  /// No description provided for @practiceDescription.
  ///
  /// In ar, this message translates to:
  /// **'تدريب أصلي على شكل الامتحان وتوزيع أقسامه. ليس امتحاناً رسمياً، ولا يرتبط بأي جهة تنظّم الامتحانات.'**
  String get practiceDescription;

  /// No description provided for @examLastResult.
  ///
  /// In ar, this message translates to:
  /// **'آخر نتيجة لك: {percent}% · {status}'**
  String examLastResult(int percent, String status);

  /// No description provided for @sectionOf.
  ///
  /// In ar, this message translates to:
  /// **'القسم {number} من {total}'**
  String sectionOf(int number, int total);

  /// No description provided for @showResult.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتيجة'**
  String get showResult;

  /// No description provided for @nextSection.
  ///
  /// In ar, this message translates to:
  /// **'القسم التالي'**
  String get nextSection;

  /// No description provided for @startSection.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القسم'**
  String get startSection;

  /// No description provided for @sectionInfo.
  ///
  /// In ar, this message translates to:
  /// **'{duration} · {count}'**
  String sectionInfo(String duration, String count);

  /// No description provided for @writingSectionInfo.
  ///
  /// In ar, this message translates to:
  /// **'{duration} · {tasks} · بدون تصحيح'**
  String writingSectionInfo(String duration, String tasks);

  /// No description provided for @listeningIntro.
  ///
  /// In ar, this message translates to:
  /// **'اضغط «{button}» لتسمع التسجيل بصوت ألماني. يمكنك سماع كل تسجيل {times} فقط.'**
  String listeningIntro(String button, String times);

  /// No description provided for @noGermanVoice.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد صوتاً ألمانياً على هاتفك. ثبّت اللغة الألمانية من إعدادات «تحويل النص إلى كلام» في الهاتف ثم ارجع.'**
  String get noGermanVoice;

  /// No description provided for @writingIntro.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بالألمانية. يُحفظ نصّك على هاتفك، وبعد الامتحان تقارنه بإجابة نموذجية.'**
  String get writingIntro;

  /// No description provided for @sectionHeader.
  ///
  /// In ar, this message translates to:
  /// **'{section} · القسم {number} من {total}'**
  String sectionHeader(String section, int number, int total);

  /// No description provided for @examRetry.
  ///
  /// In ar, this message translates to:
  /// **'أعد الامتحان'**
  String get examRetry;

  /// No description provided for @practiceRetry.
  ///
  /// In ar, this message translates to:
  /// **'أعد التدريب'**
  String get practiceRetry;

  /// No description provided for @backToExams.
  ///
  /// In ar, this message translates to:
  /// **'رجوع إلى الامتحانات'**
  String get backToExams;

  /// No description provided for @levelExamResultRules.
  ///
  /// In ar, this message translates to:
  /// **'النجاح في الامتحان: {examPercent}% على الأقل في المجموع و{sectionPercent}% على الأقل في كل قسم. النجاح في المستوى: النجاح في كل الامتحانات الشاملة، بمعدّل {averagePercent}% على الأقل.'**
  String levelExamResultRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
  );

  /// No description provided for @practiceUnscoredNote.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة والمحادثة لا تُصحَّحان آلياً، لذلك لا تدخلان في المجموع.'**
  String get practiceUnscoredNote;

  /// No description provided for @savedUnscored.
  ///
  /// In ar, this message translates to:
  /// **'محفوظة\nبدون تصحيح'**
  String get savedUnscored;

  /// No description provided for @notPassedYet.
  ///
  /// In ar, this message translates to:
  /// **'غير ناجح بعد'**
  String get notPassedYet;

  /// No description provided for @practicePassedNote.
  ///
  /// In ar, this message translates to:
  /// **'حصلت على {percent}% أو أكثر في كل قسم.'**
  String practicePassedNote(int percent);

  /// No description provided for @practiceFailedNote.
  ///
  /// In ar, this message translates to:
  /// **'تحتاج إلى {percent}% على الأقل في كل قسم للنجاح.'**
  String practiceFailedNote(int percent);

  /// No description provided for @guidanceExcellentMessage.
  ///
  /// In ar, this message translates to:
  /// **'نتيجة ممتازة! أتقنت محتوى هذا الامتحان.'**
  String get guidanceExcellentMessage;

  /// No description provided for @guidancePassedMessage.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! نجحت في هذا الامتحان.'**
  String get guidancePassedMessage;

  /// No description provided for @guidanceAcceptableMessage.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في هذا الامتحان، لكن نتيجتك تحت المعدّل المطلوب ({percent}%). يمكنك إعادته لرفع معدّلك.'**
  String guidanceAcceptableMessage(int percent);

  /// No description provided for @guidanceReviewMessage.
  ///
  /// In ar, this message translates to:
  /// **'استنفدت المحاولات الثلاث. راجع هذه الدروس (الشرح والتمارين والاختبارين)، ثم تحصل على {attempts} جديدة:'**
  String guidanceReviewMessage(String attempts);

  /// No description provided for @guidanceFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تحتاج إلى {examPercent}% على الأقل في المجموع و{sectionPercent}% في كل قسم. بقيت لك {left} من {attempts}.'**
  String guidanceFailedMessage(
    int examPercent,
    int sectionPercent,
    int left,
    String attempts,
  );

  /// No description provided for @nextLevelUnlocked.
  ///
  /// In ar, this message translates to:
  /// **'نجحت في مستوى {level}! فُتح مستوى {next} في «تعلّم»، وفُتحت امتحاناته التدريبية في «امتحانات».'**
  String nextLevelUnlocked(String level, String next);

  /// No description provided for @levelStanding.
  ///
  /// In ar, this message translates to:
  /// **'في مستوى {level}: نجحت في {passed} من {exams}، والمعدّل {average}% (المطلوب {required}%).'**
  String levelStanding(
    String level,
    int passed,
    String exams,
    int average,
    int required,
  );

  /// No description provided for @total.
  ///
  /// In ar, this message translates to:
  /// **'المجموع'**
  String get total;

  /// No description provided for @placementNote.
  ///
  /// In ar, this message translates to:
  /// **'تبدأ الآن من {level}.'**
  String placementNote(String level);

  /// No description provided for @placementNoteWithReview.
  ///
  /// In ar, this message translates to:
  /// **'تبدأ الآن من {level}. المستويات التي قبله مفتوحة للمراجعة متى شئت.'**
  String placementNoteWithReview(String level);

  /// No description provided for @placementAppBar.
  ///
  /// In ar, this message translates to:
  /// **'تحديد المستوى'**
  String get placementAppBar;

  /// No description provided for @placementTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختبار تحديد المستوى'**
  String get placementTitle;

  /// No description provided for @placementStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الاختبار'**
  String get placementStart;

  /// No description provided for @placementRetake.
  ///
  /// In ar, this message translates to:
  /// **'أعد الاختبار'**
  String get placementRetake;

  /// No description provided for @placementIntro.
  ///
  /// In ar, this message translates to:
  /// **'هل تعرف شيئاً من الألمانية؟ أجب عن {questions} في القواعد والمفردات والقراءة والاستماع (نحو 20 دقيقة).'**
  String placementIntro(String questions);

  /// No description provided for @placementAdaptive.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ الاختبار من مستوى {level}: إذا أجبت إجابة صحيحة صارت الأسئلة أصعب، وإذا أخطأت صارت أسهل. لا تظهر الإجابات الصحيحة أثناء الاختبار.'**
  String placementAdaptive(String level);

  /// No description provided for @placementOutcome.
  ///
  /// In ar, this message translates to:
  /// **'في النهاية تعرف مستواك وتبدأ منه. المستويات التي قبله تبقى مفتوحة للمراجعة، لكن دروسها لا تُحسب مكتملة. يمكنك إعادة الاختبار مرّة كل {days}.'**
  String placementOutcome(String days);

  /// No description provided for @placementBeginner.
  ///
  /// In ar, this message translates to:
  /// **'أنا مبتدئ تماماً'**
  String get placementBeginner;

  /// No description provided for @placementHonesty.
  ///
  /// In ar, this message translates to:
  /// **'أجب وحدك ومن غير مساعدة، حتى يكون المستوى مناسباً لك.'**
  String get placementHonesty;

  /// No description provided for @comebackTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك!'**
  String get comebackTitle;

  /// No description provided for @comebackName.
  ///
  /// In ar, this message translates to:
  /// **'اختبار العودة'**
  String get comebackName;

  /// No description provided for @comebackIntro.
  ///
  /// In ar, this message translates to:
  /// **'مرّ {days} على آخر نشاط لك. قبل أن تتابع، أجب عن {questions} من الدروس التي أكملتها في المستوى {level}، لنرى ما تتذكّره.'**
  String comebackIntro(String days, String questions, String level);

  /// No description provided for @comebackRule.
  ///
  /// In ar, this message translates to:
  /// **'إذا حصلت على {percent}% أو أكثر، تتابع من حيث توقّفت. وإذا كانت نتيجتك أقلّ، تراجع آخر الدروس الضعيفة أولاً.'**
  String comebackRule(int percent);

  /// No description provided for @comebackRuleLower.
  ///
  /// In ar, this message translates to:
  /// **'وإذا كانت أقلّ من {percent}%، ترجع إلى المستوى {level}.'**
  String comebackRuleLower(int percent, String level);

  /// No description provided for @comebackSafe.
  ///
  /// In ar, this message translates to:
  /// **'دروسك المكتملة ونقاطك تبقى محفوظة مهما كانت النتيجة.'**
  String get comebackSafe;

  /// No description provided for @comebackPassed.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! نتيجتك {percent}%. تابع من حيث توقّفت.'**
  String comebackPassed(int percent);

  /// No description provided for @comebackReview.
  ///
  /// In ar, this message translates to:
  /// **'نتيجتك {percent}%. راجع هذه الدروس أولاً، ثم تابع:'**
  String comebackReview(int percent);

  /// No description provided for @comebackLowered.
  ///
  /// In ar, this message translates to:
  /// **'نتيجتك {percent}%. ترجع الآن إلى المستوى {level} لتثبّت الأساس.'**
  String comebackLowered(int percent, String level);

  /// No description provided for @comebackReopenReview.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح المستوى {level} من جديد بعد مراجعة هذه الدروس:'**
  String comebackReopenReview(String level);

  /// No description provided for @comebackReopenExams.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح المستوى {next} من جديد عندما تنجح في امتحانات المستوى {level}، أو إذا وضعك فيه اختبار تحديد المستوى.'**
  String comebackReopenExams(String next, String level);

  /// No description provided for @comebackPreview.
  ///
  /// In ar, this message translates to:
  /// **'تجربة فقط: النتيجة لا تُحفظ.'**
  String get comebackPreview;

  /// No description provided for @placementQuestionHeader.
  ///
  /// In ar, this message translates to:
  /// **'السؤال {number} من {total} · {skill}'**
  String placementQuestionHeader(int number, int total, String skill);

  /// No description provided for @placementPlaysLeft.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك الاستماع مرّتين ({left} متبقية).'**
  String placementPlaysLeft(int left);

  /// No description provided for @placementStartLearning.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التعلّم'**
  String get placementStartLearning;

  /// No description provided for @placementYourLevel.
  ///
  /// In ar, this message translates to:
  /// **'مستواك {level}'**
  String placementYourLevel(String level);

  /// No description provided for @placementPercent.
  ///
  /// In ar, this message translates to:
  /// **'أجبت إجابة صحيحة عن {percent}% من الأسئلة.'**
  String placementPercent(int percent);

  /// No description provided for @placementOfferTitle.
  ///
  /// In ar, this message translates to:
  /// **'هل تعرف شيئاً من الألمانية؟'**
  String get placementOfferTitle;

  /// No description provided for @placementOfferBody.
  ///
  /// In ar, this message translates to:
  /// **'اختبار تحديد المستوى يقترح عليك المستوى المناسب لتبدأ منه.'**
  String get placementOfferBody;

  /// No description provided for @placementStartFrom.
  ///
  /// In ar, this message translates to:
  /// **'أبدأ من {level}'**
  String placementStartFrom(String level);

  /// No description provided for @placementNotTaken.
  ///
  /// In ar, this message translates to:
  /// **'لم تجرّب الاختبار بعد.'**
  String get placementNotTaken;

  /// No description provided for @placementLastResult.
  ///
  /// In ar, this message translates to:
  /// **'آخر نتيجة: {level} ({percent}%) في {date}'**
  String placementLastResult(String level, int percent, String date);

  /// No description provided for @placementRetakeFrom.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك إعادة الاختبار ابتداءً من {date}.'**
  String placementRetakeFrom(String date);

  /// No description provided for @contentNotTranslated.
  ///
  /// In ar, this message translates to:
  /// **'هذا الجزء لم يُترجم بعد إلى لغة الشرح التي اخترتها. يمكنك متابعته بالعربية من «حسابي».'**
  String get contentNotTranslated;

  /// No description provided for @inTranslation.
  ///
  /// In ar, this message translates to:
  /// **'قيد الترجمة إلى لغتك'**
  String get inTranslation;

  /// No description provided for @articleGenderDer.
  ///
  /// In ar, this message translates to:
  /// **'اسم مذكّر'**
  String get articleGenderDer;

  /// No description provided for @articleGenderDie.
  ///
  /// In ar, this message translates to:
  /// **'اسم مؤنّث'**
  String get articleGenderDie;

  /// No description provided for @articleGenderDas.
  ///
  /// In ar, this message translates to:
  /// **'اسم محايد'**
  String get articleGenderDas;

  /// No description provided for @vocabMeaningPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ما معنى هذه الكلمة؟'**
  String get vocabMeaningPrompt;

  /// No description provided for @vocabTranslatePrompt.
  ///
  /// In ar, this message translates to:
  /// **'كيف تقول «{meaning}» بالألمانية؟'**
  String vocabTranslatePrompt(String meaning);

  /// No description provided for @vocabArticlePrompt.
  ///
  /// In ar, this message translates to:
  /// **'ما أداة هذا الاسم؟'**
  String get vocabArticlePrompt;

  /// No description provided for @vocabPluralPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ما جمع هذا الاسم؟'**
  String get vocabPluralPrompt;

  /// No description provided for @vocabTypeNounPrompt.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بالألمانية (بدون الأداة): «{meaning}»'**
  String vocabTypeNounPrompt(String meaning);

  /// No description provided for @vocabTypePrompt.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بالألمانية: «{meaning}»'**
  String vocabTypePrompt(String meaning);

  /// No description provided for @vocabListeningPrompt.
  ///
  /// In ar, this message translates to:
  /// **'استمع، ثم اختر ما سمعته:'**
  String get vocabListeningPrompt;

  /// No description provided for @vocabExample.
  ///
  /// In ar, this message translates to:
  /// **'مثال: [[{example}]] — {translation}'**
  String vocabExample(String example, String translation);

  /// No description provided for @vocabMeans.
  ///
  /// In ar, this message translates to:
  /// **'[[{word}]] تعني «{meaning}».'**
  String vocabMeans(String word, String meaning);

  /// No description provided for @vocabArticleExplanation.
  ///
  /// In ar, this message translates to:
  /// **'[[{word}]] {gender}، لذلك أداته [[{article}]]: [[{display}]]. احفظ كل اسم مع أداته، لأن الجنس في الألمانية لا يُعرف دائماً من المعنى.'**
  String vocabArticleExplanation(
    String word,
    String gender,
    String article,
    String display,
  );

  /// No description provided for @vocabPluralExplanation.
  ///
  /// In ar, this message translates to:
  /// **'جمع [[{display}]] هو [[{plural}]]. أداة الجمع دائماً [[die]]، أما نهاية الجمع فتختلف من اسم لآخر، لذلك تُحفظ مع الاسم.'**
  String vocabPluralExplanation(String display, String plural);

  /// No description provided for @vocabTypingNounExplanation.
  ///
  /// In ar, this message translates to:
  /// **'تُكتب [[{word}]] بحرف كبير في أولها، لأن كل الأسماء في الألمانية تبدأ بحرف كبير. ومع أداته: [[{display}]].'**
  String vocabTypingNounExplanation(String word, String display);

  /// No description provided for @vocabTypingExplanation.
  ///
  /// In ar, this message translates to:
  /// **'تُكتب [[{word}]] وتعني «{meaning}».'**
  String vocabTypingExplanation(String word, String meaning);

  /// No description provided for @placementChooseMeaning.
  ///
  /// In ar, this message translates to:
  /// **'اختر المعنى الصحيح.'**
  String get placementChooseMeaning;

  /// No description provided for @accountTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get accountTitle;

  /// No description provided for @accountOptional.
  ///
  /// In ar, this message translates to:
  /// **'الحساب اختياري. تقدّمك محفوظ على هذا الهاتف دائماً، والحساب يحفظ نسخة منه لتجدها على هاتف آخر.'**
  String get accountOptional;

  /// No description provided for @accountSignInOrUp.
  ///
  /// In ar, this message translates to:
  /// **'الدخول أو إنشاء حساب'**
  String get accountSignInOrUp;

  /// No description provided for @accountManage.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الحساب'**
  String get accountManage;

  /// No description provided for @accountSignIn.
  ///
  /// In ar, this message translates to:
  /// **'الدخول'**
  String get accountSignIn;

  /// No description provided for @accountRegister.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get accountRegister;

  /// No description provided for @accountEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get accountEmail;

  /// No description provided for @accountPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة السر'**
  String get accountPassword;

  /// No description provided for @accountPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل.'**
  String get accountPasswordHint;

  /// No description provided for @accountShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة السر'**
  String get accountShowPassword;

  /// No description provided for @accountHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة السر'**
  String get accountHidePassword;

  /// No description provided for @accountForgot.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة السر؟'**
  String get accountForgot;

  /// No description provided for @accountHaveOne.
  ///
  /// In ar, this message translates to:
  /// **'عندي حساب: الدخول'**
  String get accountHaveOne;

  /// No description provided for @accountHaveNone.
  ///
  /// In ar, this message translates to:
  /// **'ليس عندي حساب: إنشاء حساب'**
  String get accountHaveNone;

  /// No description provided for @accountGoogle.
  ///
  /// In ar, this message translates to:
  /// **'المتابعة بحساب Google'**
  String get accountGoogle;

  /// No description provided for @accountPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'نستعمل بريدك للدخول إلى حسابك واستعادة كلمة السر، ونحفظ تقدّمك في حسابك. بعد تأكيد بريدك تظهر نقاطك في ترتيب الأسبوع برقم مثل «طالب 4821» من غير اسمك، ويمكنك إيقاف ذلك. يمكنك حذف الحساب وما فيه من هنا في أي وقت.'**
  String get accountPrivacy;

  /// No description provided for @accountFillBoth.
  ///
  /// In ar, this message translates to:
  /// **'اكتب البريد الإلكتروني وكلمة السر.'**
  String get accountFillBoth;

  /// No description provided for @accountEmailFirst.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بريدك الإلكتروني أولاً، ثم اضغط «نسيت كلمة السر؟».'**
  String get accountEmailFirst;

  /// No description provided for @accountResetSent.
  ///
  /// In ar, this message translates to:
  /// **'إذا كان لهذا البريد حساب، فستصلك رسالة لتغيير كلمة السر. ابحث أيضاً في البريد غير المرغوب فيه.'**
  String get accountResetSent;

  /// No description provided for @accountSignedInAs.
  ///
  /// In ar, this message translates to:
  /// **'أنت داخل بحساب'**
  String get accountSignedInAs;

  /// No description provided for @accountVerifyNote.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رسالة إلى بريدك. افتح الرابط الذي فيها لتأكيد البريد، ثم ارجع إلى هنا.'**
  String get accountVerifyNote;

  /// No description provided for @accountVerifyDone.
  ///
  /// In ar, this message translates to:
  /// **'أكّدت بريدي'**
  String get accountVerifyDone;

  /// No description provided for @accountVerifyResend.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرسالة'**
  String get accountVerifyResend;

  /// No description provided for @accountVerifySent.
  ///
  /// In ar, this message translates to:
  /// **'أُرسلت الرسالة.'**
  String get accountVerifySent;

  /// No description provided for @accountNotVerifiedYet.
  ///
  /// In ar, this message translates to:
  /// **'لم يُؤكَّد البريد بعد. افتح الرابط في الرسالة ثم حاول مرّة أخرى.'**
  String get accountNotVerifiedYet;

  /// No description provided for @accountSignOut.
  ///
  /// In ar, this message translates to:
  /// **'الخروج من الحساب'**
  String get accountSignOut;

  /// No description provided for @accountDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get accountDelete;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائياً؟'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteBody.
  ///
  /// In ar, this message translates to:
  /// **'يُحذف من الخادم حسابك وبريدك والتقدّم المحفوظ فيه وخانتك في الترتيب ورقمك في المعارك، ولا يمكن التراجع. تقدّمك على هذا الهاتف يبقى كما هو.'**
  String get accountDeleteBody;

  /// No description provided for @accountDeleteGoogle.
  ///
  /// In ar, this message translates to:
  /// **'سيطلب منك Google اختيار حسابك للتأكيد.'**
  String get accountDeleteGoogle;

  /// No description provided for @accountDeleted.
  ///
  /// In ar, this message translates to:
  /// **'حُذف حسابك. تقدّمك باقٍ على هذا الهاتف.'**
  String get accountDeleted;

  /// No description provided for @authInvalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني غير صحيح.'**
  String get authInvalidEmail;

  /// No description provided for @authWrongCredentials.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة السر غير صحيحة.'**
  String get authWrongCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In ar, this message translates to:
  /// **'يوجد حساب بهذا البريد. ادخل إليه أو استعد كلمة السر.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة السر ضعيفة: اختر 8 أحرف على الأقل.'**
  String get authWeakPassword;

  /// No description provided for @authTooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة. انتظر قليلاً ثم حاول مرّة أخرى.'**
  String get authTooManyRequests;

  /// No description provided for @authNetwork.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. تقدّمك محفوظ على الهاتف؛ حاول الدخول لاحقاً.'**
  String get authNetwork;

  /// No description provided for @authDisabled.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب موقوف.'**
  String get authDisabled;

  /// No description provided for @authGoogleUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الدخول بحساب Google غير متاح الآن. جرّب البريد وكلمة السر.'**
  String get authGoogleUnavailable;

  /// No description provided for @authOtherAccount.
  ///
  /// In ar, this message translates to:
  /// **'اخترت حساباً آخر. اختر الحساب نفسه الذي دخلت به.'**
  String get authOtherAccount;

  /// No description provided for @authUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ. حاول مرّة أخرى.'**
  String get authUnknown;

  /// No description provided for @syncTitle.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التقدّم في الحساب'**
  String get syncTitle;

  /// No description provided for @syncSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ حفظ تقدّمك في حسابك…'**
  String get syncSaving;

  /// No description provided for @syncSaved.
  ///
  /// In ar, this message translates to:
  /// **'تقدّمك محفوظ في حسابك.'**
  String get syncSaved;

  /// No description provided for @syncWaiting.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال. تقدّمك محفوظ على الهاتف، وسنحفظه في حسابك عندما يعود الاتصال.'**
  String get syncWaiting;

  /// No description provided for @syncFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الحفظ في حسابك. تقدّمك محفوظ على الهاتف، وسنحاول مرّة أخرى.'**
  String get syncFailed;

  /// No description provided for @syncUpdateNeeded.
  ///
  /// In ar, this message translates to:
  /// **'تقدّمك في حسابك محفوظ من نسخة أحدث. حدّث التطبيق لمتابعة الحفظ.'**
  String get syncUpdateNeeded;

  /// No description provided for @syncNow.
  ///
  /// In ar, this message translates to:
  /// **'احفظ الآن'**
  String get syncNow;

  /// No description provided for @syncOther.
  ///
  /// In ar, this message translates to:
  /// **'التقدّم على هذا الهاتف مرتبط بحساب آخر، لذلك لم نحفظه في حسابك. ماذا تريد أن تفعل؟'**
  String get syncOther;

  /// No description provided for @syncOtherShort.
  ///
  /// In ar, this message translates to:
  /// **'التقدّم على هذا الهاتف مرتبط بحساب آخر. افتح «إدارة الحساب» للاختيار.'**
  String get syncOtherShort;

  /// No description provided for @syncOtherAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافته إلى حسابي'**
  String get syncOtherAdd;

  /// No description provided for @syncOtherReplace.
  ///
  /// In ar, this message translates to:
  /// **'استعمال تقدّم حسابي'**
  String get syncOtherReplace;

  /// No description provided for @syncReplaceTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعويض التقدّم على هذا الهاتف؟'**
  String get syncReplaceTitle;

  /// No description provided for @syncReplaceBody.
  ///
  /// In ar, this message translates to:
  /// **'يُحذف التقدّم الموجود على هذا الهاتف، ويحلّ محلّه التقدّم المحفوظ في حسابك. ما لم يُحفظ في الحساب الآخر يضيع نهائياً.'**
  String get syncReplaceBody;

  /// No description provided for @syncReplaceConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تعويض'**
  String get syncReplaceConfirm;

  /// No description provided for @syncReplaceFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التقدّم من حسابك. لم يتغيّر شيء على هذا الهاتف.'**
  String get syncReplaceFailed;

  /// No description provided for @accountOfferTitle.
  ///
  /// In ar, this message translates to:
  /// **'احفظ تقدّمك في حساب'**
  String get accountOfferTitle;

  /// No description provided for @accountOfferBody.
  ///
  /// In ar, this message translates to:
  /// **'إذا غيّرت هاتفك أو حذفت التطبيق، تجد تقدّمك في حسابك. الحساب اختياري.'**
  String get accountOfferBody;

  /// No description provided for @accountOfferLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقاً'**
  String get accountOfferLater;

  /// No description provided for @leaderboardTitle.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب الشرف'**
  String get leaderboardTitle;

  /// No description provided for @leaderboardReset.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ من جديد كل يوم اثنين.'**
  String get leaderboardReset;

  /// No description provided for @leaderboardTileBody.
  ///
  /// In ar, this message translates to:
  /// **'أعلى 50 طالباً في نقاط XP هذا الأسبوع.'**
  String get leaderboardTileBody;

  /// No description provided for @leaderboardOpen.
  ///
  /// In ar, this message translates to:
  /// **'عرض الترتيب'**
  String get leaderboardOpen;

  /// No description provided for @leaderboardRefresh.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الترتيب'**
  String get leaderboardRefresh;

  /// No description provided for @leaderboardStudent.
  ///
  /// In ar, this message translates to:
  /// **'طالب {number}'**
  String leaderboardStudent(int number);

  /// No description provided for @leaderboardJoin.
  ///
  /// In ar, this message translates to:
  /// **'ادخل لتظهر في الترتيب'**
  String get leaderboardJoin;

  /// No description provided for @leaderboardGuest.
  ///
  /// In ar, this message translates to:
  /// **'يظهر في الترتيب الطلبة الذين عندهم حساب، برقم فقط مثل «طالب 4821». بريدك لا يظهر أبداً.'**
  String get leaderboardGuest;

  /// No description provided for @leaderboardVerify.
  ///
  /// In ar, this message translates to:
  /// **'أكّد بريدك الإلكتروني لتظهر في الترتيب.'**
  String get leaderboardVerify;

  /// No description provided for @leaderboardMyRank.
  ///
  /// In ar, this message translates to:
  /// **'ترتيبك'**
  String get leaderboardMyRank;

  /// No description provided for @leaderboardYou.
  ///
  /// In ar, this message translates to:
  /// **'أنت'**
  String get leaderboardYou;

  /// No description provided for @leaderboardNoXp.
  ///
  /// In ar, this message translates to:
  /// **'ليس لك نقاط هذا الأسبوع بعد. أجب عن تمرين لتدخل الترتيب.'**
  String get leaderboardNoXp;

  /// No description provided for @leaderboardPending.
  ///
  /// In ar, this message translates to:
  /// **'ستظهر نقاطك في الترتيب بعد حفظ تقدّمك في حسابك.'**
  String get leaderboardPending;

  /// No description provided for @leaderboardDenied.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تسجيل نقاطك في الترتيب. تحقّق من تاريخ الهاتف ووقته.'**
  String get leaderboardDenied;

  /// No description provided for @leaderboardHiddenNote.
  ///
  /// In ar, this message translates to:
  /// **'أنت لا تظهر في الترتيب الآن.'**
  String get leaderboardHiddenNote;

  /// No description provided for @leaderboardShowMe.
  ///
  /// In ar, this message translates to:
  /// **'إظهاري في الترتيب'**
  String get leaderboardShowMe;

  /// No description provided for @leaderboardMyName.
  ///
  /// In ar, this message translates to:
  /// **'اسمك في الترتيب'**
  String get leaderboardMyName;

  /// No description provided for @leaderboardName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم المستعار'**
  String get leaderboardName;

  /// No description provided for @leaderboardNameEdit.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الاسم'**
  String get leaderboardNameEdit;

  /// No description provided for @leaderboardNameHint.
  ///
  /// In ar, this message translates to:
  /// **'من 3 إلى 20 حرفاً، ويراه كل الطلبة: لا تكتب اسمك الكامل. إذا تركته فارغاً تظهر باسم «{name}».'**
  String leaderboardNameHint(String name);

  /// No description provided for @nicknameLength.
  ///
  /// In ar, this message translates to:
  /// **'اكتب من 3 إلى 20 حرفاً.'**
  String get nicknameLength;

  /// No description provided for @nicknameCharacters.
  ///
  /// In ar, this message translates to:
  /// **'استعمل الحروف والأرقام والمسافة و«-» و«_» فقط.'**
  String get nicknameCharacters;

  /// No description provided for @nicknameForbidden.
  ///
  /// In ar, this message translates to:
  /// **'هذا الاسم غير مقبول. اختر اسماً آخر.'**
  String get nicknameForbidden;

  /// No description provided for @leaderboardSaveFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الحفظ. تحقّق من الاتصال بالإنترنت ثم حاول مرّة أخرى.'**
  String get leaderboardSaveFailed;

  /// No description provided for @leaderboardEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا أحد في الترتيب هذا الأسبوع بعد. كن الأول!'**
  String get leaderboardEmpty;

  /// No description provided for @leaderboardInvite.
  ///
  /// In ar, this message translates to:
  /// **'المنافسة أجمل مع الأصدقاء. ادعُ صديقاً وتنافسا هذا الأسبوع!'**
  String get leaderboardInvite;

  /// No description provided for @leaderboardOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. الترتيب يحتاج إلى الاتصال.'**
  String get leaderboardOffline;

  /// No description provided for @leaderboardFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الترتيب. حاول لاحقاً.'**
  String get leaderboardFailed;

  /// No description provided for @countTopicsOblique.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} مواضيع} =1{موضوع واحد} =2{موضوعين} few{{count} مواضيع} many{{count} موضوعاً} other{{count} موضوع}}'**
  String countTopicsOblique(int count);

  /// No description provided for @conversationName.
  ///
  /// In ar, this message translates to:
  /// **'المحادثة'**
  String get conversationName;

  /// No description provided for @conversationTitle.
  ///
  /// In ar, this message translates to:
  /// **'المحادثة {level}'**
  String conversationTitle(String level);

  /// No description provided for @conversationDoneOf.
  ///
  /// In ar, this message translates to:
  /// **'أكملت {done} من {topics}'**
  String conversationDoneOf(int done, String topics);

  /// No description provided for @conversationNext.
  ///
  /// In ar, this message translates to:
  /// **'الموضوع التالي: {title}'**
  String conversationNext(String title);

  /// No description provided for @conversationAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أكملت كل المواضيع في هذا المستوى'**
  String get conversationAllDone;

  /// No description provided for @conversationIntro.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى الحوار، ثم تدرّب على الجمل المفيدة، ثم أجب عن الأسئلة بصوتك. يُفتح موضوع جديد كل يوم.'**
  String get conversationIntro;

  /// No description provided for @conversationDone.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get conversationDone;

  /// No description provided for @conversationStepDialogue.
  ///
  /// In ar, this message translates to:
  /// **'الحوار'**
  String get conversationStepDialogue;

  /// No description provided for @conversationStepPhrases.
  ///
  /// In ar, this message translates to:
  /// **'الجمل'**
  String get conversationStepPhrases;

  /// No description provided for @conversationStepQuestions.
  ///
  /// In ar, this message translates to:
  /// **'الأسئلة'**
  String get conversationStepQuestions;

  /// No description provided for @conversationDialogueHint.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى الحوار كاملاً، أو اضغط على جملة لتسمعها وحدها.'**
  String get conversationDialogueHint;

  /// No description provided for @conversationPlayAll.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى الحوار'**
  String get conversationPlayAll;

  /// No description provided for @conversationShowTranslation.
  ///
  /// In ar, this message translates to:
  /// **'إظهار الترجمة'**
  String get conversationShowTranslation;

  /// No description provided for @conversationToPhrases.
  ///
  /// In ar, this message translates to:
  /// **'إلى الجمل المفيدة'**
  String get conversationToPhrases;

  /// No description provided for @conversationToQuestions.
  ///
  /// In ar, this message translates to:
  /// **'إلى الأسئلة'**
  String get conversationToQuestions;

  /// No description provided for @conversationPhrasesHint.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى كل جملة، ثم اضغط على الميكروفون وانطقها.'**
  String get conversationPhrasesHint;

  /// No description provided for @conversationQuestionHint.
  ///
  /// In ar, this message translates to:
  /// **'أجب بصوتك بجملة كاملة. لكل طالب جوابه، والتطبيق يكتب ما سمعه ولا يصحّحه.'**
  String get conversationQuestionHint;

  /// No description provided for @conversationAnswer.
  ///
  /// In ar, this message translates to:
  /// **'أجب بصوتك'**
  String get conversationAnswer;

  /// No description provided for @conversationAnswerAgain.
  ///
  /// In ar, this message translates to:
  /// **'أجب مرّة أخرى'**
  String get conversationAnswerAgain;

  /// No description provided for @conversationSpeakNow.
  ///
  /// In ar, this message translates to:
  /// **'تكلّم الآن'**
  String get conversationSpeakNow;

  /// No description provided for @conversationHeard.
  ///
  /// In ar, this message translates to:
  /// **'هذا ما سمعه التطبيق:'**
  String get conversationHeard;

  /// No description provided for @conversationNoMic.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك أن تجيب بصوتك وتنتقل إلى السؤال التالي من دون الميكروفون.'**
  String get conversationNoMic;

  /// No description provided for @conversationFinished.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أكملت موضوع «{title}».'**
  String conversationFinished(String title);

  /// يتعرض LTR: الرقم وXP برك.
  ///
  /// In ar, this message translates to:
  /// **'+{xp} XP'**
  String conversationXp(int xp);

  /// No description provided for @conversationBack.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى المواضيع'**
  String get conversationBack;

  /// No description provided for @pronunciationSentenceOnly.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى الجملة ثم انطقها.'**
  String get pronunciationSentenceOnly;

  /// No description provided for @pronunciationListenOnlySentence.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك الآن الاستماع إلى الجملة وتكرارها بصوتك.'**
  String get pronunciationListenOnlySentence;

  /// No description provided for @challengeName.
  ///
  /// In ar, this message translates to:
  /// **'التحدّي ضدّ الوقت'**
  String get challengeName;

  /// No description provided for @challengeSummary.
  ///
  /// In ar, this message translates to:
  /// **'{questions}، {seconds} لكل سؤال'**
  String challengeSummary(String questions, String seconds);

  /// No description provided for @challengeLocked.
  ///
  /// In ar, this message translates to:
  /// **'يُفتح بعد إكمال {lessons} من هذا المستوى'**
  String challengeLocked(String lessons);

  /// No description provided for @challengeBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة: {points}/{max}'**
  String challengeBest(int points, int max);

  /// No description provided for @challengeRuleSource.
  ///
  /// In ar, this message translates to:
  /// **'{questions} من الدروس التي أكملتها.'**
  String challengeRuleSource(String questions);

  /// No description provided for @challengeRuleTime.
  ///
  /// In ar, this message translates to:
  /// **'{seconds} لكل سؤال. إذا انتهى الوقت، يأتي السؤال التالي.'**
  String challengeRuleTime(String seconds);

  /// No description provided for @challengeRulePoints.
  ///
  /// In ar, this message translates to:
  /// **'10 نقاط لكل إجابة صحيحة، وحتى 20 نقطة إضافية للسرعة إذا أصبت في {count} على الأقل.'**
  String challengeRulePoints(int count);

  /// No description provided for @challengeRuleXp.
  ///
  /// In ar, this message translates to:
  /// **'تكسب من التحدّيات حتى {cap} XP في اليوم. اليوم: {xp}/{cap}'**
  String challengeRuleXp(int cap, int xp);

  /// No description provided for @challengeStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التحدّي'**
  String get challengeStart;

  /// No description provided for @challengeNewBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة جديدة!'**
  String get challengeNewBest;

  /// No description provided for @challengeCorrect.
  ///
  /// In ar, this message translates to:
  /// **'الإجابات الصحيحة: {correct}/{total}'**
  String challengeCorrect(int correct, int total);

  /// No description provided for @challengeTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت: {seconds}'**
  String challengeTime(String seconds);

  /// No description provided for @challengeSpeed.
  ///
  /// In ar, this message translates to:
  /// **'نقاط السرعة: {points}'**
  String challengeSpeed(int points);

  /// No description provided for @challengeXpCapped.
  ///
  /// In ar, this message translates to:
  /// **'وصلت اليوم إلى حدّ التحدّيات: {cap} XP. يمكنك اللعب بلا XP.'**
  String challengeXpCapped(int cap);

  /// No description provided for @challengeWrongAnswers.
  ///
  /// In ar, this message translates to:
  /// **'الإجابات الخاطئة'**
  String get challengeWrongAnswers;

  /// No description provided for @challengeAllCorrect.
  ///
  /// In ar, this message translates to:
  /// **'كل إجاباتك صحيحة. أحسنت!'**
  String get challengeAllCorrect;

  /// No description provided for @challengeNoAnswer.
  ///
  /// In ar, this message translates to:
  /// **'لم تُجب: انتهى الوقت'**
  String get challengeNoAnswer;

  /// No description provided for @challengeAgain.
  ///
  /// In ar, this message translates to:
  /// **'العب مرّة أخرى'**
  String get challengeAgain;

  /// No description provided for @challengeExitQuestion.
  ///
  /// In ar, this message translates to:
  /// **'الخروج من التحدّي؟'**
  String get challengeExitQuestion;

  /// No description provided for @challengeExitMessage.
  ///
  /// In ar, this message translates to:
  /// **'لن تُحسب نتيجتك في هذا التحدّي. الوقت ما زال يمرّ.'**
  String get challengeExitMessage;

  /// No description provided for @battleName.
  ///
  /// In ar, this message translates to:
  /// **'المعارك'**
  String get battleName;

  /// No description provided for @battleTileBody.
  ///
  /// In ar, this message translates to:
  /// **'العب ضدّ طالب آخر على الأسئلة نفسها'**
  String get battleTileBody;

  /// No description provided for @battleSignIn.
  ///
  /// In ar, this message translates to:
  /// **'ادخل لتلعب المعارك'**
  String get battleSignIn;

  /// No description provided for @battleGuest.
  ///
  /// In ar, this message translates to:
  /// **'المعارك تحتاج إلى حساب. يراك خصمك برقم فقط مثل «طالب 4821»، ولا يظهر بريدك أبداً.'**
  String get battleGuest;

  /// No description provided for @battleVerify.
  ///
  /// In ar, this message translates to:
  /// **'أكّد بريدك الإلكتروني لتلعب المعارك.'**
  String get battleVerify;

  /// No description provided for @battleMyName.
  ///
  /// In ar, this message translates to:
  /// **'اسمك في المعارك'**
  String get battleMyName;

  /// No description provided for @battleQuarter.
  ///
  /// In ar, this message translates to:
  /// **'دروس الأسئلة'**
  String get battleQuarter;

  /// No description provided for @battleQuarterLessons.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to}'**
  String battleQuarterLessons(int from, int to);

  /// No description provided for @battleRandom.
  ///
  /// In ar, this message translates to:
  /// **'معركة عشوائية'**
  String get battleRandom;

  /// No description provided for @battleFriend.
  ///
  /// In ar, this message translates to:
  /// **'تحدَّ صديقاً'**
  String get battleFriend;

  /// No description provided for @battleHaveCode.
  ///
  /// In ar, this message translates to:
  /// **'عندي رمز'**
  String get battleHaveCode;

  /// No description provided for @battleRuleSame.
  ///
  /// In ar, this message translates to:
  /// **'أنت وخصمك تلعبان الأسئلة نفسها بالترتيب نفسه، كل واحد متى يشاء خلال {days}.'**
  String battleRuleSame(String days);

  /// No description provided for @battleRuleOnce.
  ///
  /// In ar, this message translates to:
  /// **'تُلعب المعركة مرّة واحدة. لا تتغيّر نتيجتك بعد إرسالها، ولا يتوقّف الوقت إذا تركت التطبيق.'**
  String get battleRuleOnce;

  /// No description provided for @battleRuleRandom.
  ///
  /// In ar, this message translates to:
  /// **'في المعركة العشوائية تلعب ضدّ طالب ينتظر خصماً. إذا لم يوجد أحد، تلعب ضدّ نتيجة مسجّلة لطالب آخر.'**
  String get battleRuleRandom;

  /// No description provided for @battleRuleXp.
  ///
  /// In ar, this message translates to:
  /// **'{play} XP إذا أصبت في 3 أسئلة على الأقل، و{win} XP أخرى إذا ربحت، ضمن حدّ التحدّيات. اليوم: {xp}/{cap}'**
  String battleRuleXp(int play, int win, int xp, int cap);

  /// No description provided for @battleMine.
  ///
  /// In ar, this message translates to:
  /// **'معاركك'**
  String get battleMine;

  /// No description provided for @battleNone.
  ///
  /// In ar, this message translates to:
  /// **'لا معارك بعد. ابدأ الأولى!'**
  String get battleNone;

  /// No description provided for @battleRefresh.
  ///
  /// In ar, this message translates to:
  /// **'تحديث المعارك'**
  String get battleRefresh;

  /// No description provided for @battleVs.
  ///
  /// In ar, this message translates to:
  /// **'ضدّ {name}'**
  String battleVs(String name);

  /// No description provided for @battleYourTurn.
  ///
  /// In ar, this message translates to:
  /// **'دورك'**
  String get battleYourTurn;

  /// No description provided for @battleWaitingOpponent.
  ///
  /// In ar, this message translates to:
  /// **'ننتظر خصماً'**
  String get battleWaitingOpponent;

  /// No description provided for @battleWaitingPlay.
  ///
  /// In ar, this message translates to:
  /// **'ننتظر أن يلعب خصمك'**
  String get battleWaitingPlay;

  /// No description provided for @battleWon.
  ///
  /// In ar, this message translates to:
  /// **'ربحت!'**
  String get battleWon;

  /// No description provided for @battleLost.
  ///
  /// In ar, this message translates to:
  /// **'خسرت'**
  String get battleLost;

  /// No description provided for @battleLostCheer.
  ///
  /// In ar, this message translates to:
  /// **'محاولة جيّدة! كل معركة تقوّي لغتك. العب مرّة أخرى.'**
  String get battleLostCheer;

  /// No description provided for @battleDraw.
  ///
  /// In ar, this message translates to:
  /// **'تعادل'**
  String get battleDraw;

  /// No description provided for @battleRunning.
  ///
  /// In ar, this message translates to:
  /// **'بدأت هذه المعركة، ووقتها ما زال يمرّ.'**
  String get battleRunning;

  /// No description provided for @battleForfeited.
  ///
  /// In ar, this message translates to:
  /// **'لم تصل نتيجتك في الوقت'**
  String get battleForfeited;

  /// No description provided for @battleMissed.
  ///
  /// In ar, this message translates to:
  /// **'انتهت المدّة ولم تلعب'**
  String get battleMissed;

  /// No description provided for @battleNoOpponent.
  ///
  /// In ar, this message translates to:
  /// **'انتهت المدّة ولم ينضمّ أحد'**
  String get battleNoOpponent;

  /// No description provided for @battleRecorded.
  ///
  /// In ar, this message translates to:
  /// **'نتيجة مسجّلة'**
  String get battleRecorded;

  /// No description provided for @battleDidNotPlay.
  ///
  /// In ar, this message translates to:
  /// **'لم يُكمل'**
  String get battleDidNotPlay;

  /// No description provided for @battleDeletedStudent.
  ///
  /// In ar, this message translates to:
  /// **'طالب حذف حسابه'**
  String get battleDeletedStudent;

  /// No description provided for @battleCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز المعركة'**
  String get battleCode;

  /// No description provided for @battleCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'أرسل الرمز إلى صديقك. يمكنك أن تلعب الآن من غير أن تنتظره.'**
  String get battleCodeHint;

  /// No description provided for @battleCopy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get battleCopy;

  /// No description provided for @battleCopied.
  ///
  /// In ar, this message translates to:
  /// **'نُسخت الدعوة. ألصقها في رسالة إلى صديقك.'**
  String get battleCopied;

  /// No description provided for @battleShare.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get battleShare;

  /// No description provided for @battleInvite.
  ///
  /// In ar, this message translates to:
  /// **'أتحدّاك في Deutsch Master! افتح «تعلّم»، ثم «المعارك»، ثم «عندي رمز»، واكتب: {code}'**
  String battleInvite(String code);

  /// No description provided for @battleStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المعركة'**
  String get battleStart;

  /// No description provided for @battleExitQuestion.
  ///
  /// In ar, this message translates to:
  /// **'الخروج من المعركة؟'**
  String get battleExitQuestion;

  /// No description provided for @battleExitMessage.
  ///
  /// In ar, this message translates to:
  /// **'تُرسل إجاباتك حتى الآن، وتُحسب الأسئلة الباقية خاطئة. لا يمكنك إعادة المعركة.'**
  String get battleExitMessage;

  /// No description provided for @battleUnsentMessage.
  ///
  /// In ar, this message translates to:
  /// **'لم تصل نتيجتك بعد. إذا خرجت الآن تخسر المعركة.'**
  String get battleUnsentMessage;

  /// No description provided for @battleSending.
  ///
  /// In ar, this message translates to:
  /// **'نرسل نتيجتك…'**
  String get battleSending;

  /// No description provided for @battleSendFailed.
  ///
  /// In ar, this message translates to:
  /// **'لم تصل نتيجتك. تحقّق من الاتصال وأعد المحاولة بسرعة: الوقت ما زال يمرّ.'**
  String get battleSendFailed;

  /// No description provided for @battleAlreadyStarted.
  ///
  /// In ar, this message translates to:
  /// **'بدأت هذه المعركة من قبل، ولا يمكن إعادتها.'**
  String get battleAlreadyStarted;

  /// No description provided for @battleNotAvailable.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة هذه المعركة غير متاحة في هذه النسخة أو بهذه اللغة.'**
  String get battleNotAvailable;

  /// No description provided for @battleOffline.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. المعارك تحتاج إلى الاتصال.'**
  String get battleOffline;

  /// No description provided for @battleFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الوصول إلى المعارك. حاول لاحقاً.'**
  String get battleFailed;

  /// No description provided for @battleJoinTitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رمز صديقك'**
  String get battleJoinTitle;

  /// No description provided for @battleJoinHint.
  ///
  /// In ar, this message translates to:
  /// **'8 حروف وأرقام، أو ألصق الرسالة كلها.'**
  String get battleJoinHint;

  /// No description provided for @battleJoin.
  ///
  /// In ar, this message translates to:
  /// **'انضمام'**
  String get battleJoin;

  /// No description provided for @battleNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد معركة بهذا الرمز.'**
  String get battleNotFound;

  /// No description provided for @battleFull.
  ///
  /// In ar, this message translates to:
  /// **'انضمّ طالب آخر إلى هذه المعركة قبلك.'**
  String get battleFull;

  /// No description provided for @battleExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مدّة هذه المعركة.'**
  String get battleExpired;

  /// No description provided for @battleLocked.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة هذه المعركة من دروس المستوى {level}، من {from} إلى {to}. أكمل هذه الدروس أولاً.'**
  String battleLocked(String level, int from, int to);

  /// No description provided for @aiCorrectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'صحّح جملتي'**
  String get aiCorrectionTitle;

  /// No description provided for @aiCorrectionBody.
  ///
  /// In ar, this message translates to:
  /// **'اكتب جملة بالألمانية، واحصل على تصحيحها وشرح الأخطاء.'**
  String get aiCorrectionBody;

  /// No description provided for @aiCorrectionHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب جملة أو جملتين بالألمانية:'**
  String get aiCorrectionHint;

  /// No description provided for @aiCorrect.
  ///
  /// In ar, this message translates to:
  /// **'صحّح'**
  String get aiCorrect;

  /// No description provided for @aiWaiting.
  ///
  /// In ar, this message translates to:
  /// **'لحظة…'**
  String get aiWaiting;

  /// No description provided for @aiSentenceRight.
  ///
  /// In ar, this message translates to:
  /// **'جملتك صحيحة.'**
  String get aiSentenceRight;

  /// No description provided for @aiSentenceWrong.
  ///
  /// In ar, this message translates to:
  /// **'في جملتك خطأ. انظر إلى التصحيح.'**
  String get aiSentenceWrong;

  /// No description provided for @aiYourSentence.
  ///
  /// In ar, this message translates to:
  /// **'جملتك'**
  String get aiYourSentence;

  /// No description provided for @aiCorrected.
  ///
  /// In ar, this message translates to:
  /// **'التصحيح'**
  String get aiCorrected;

  /// No description provided for @aiPartnerTitle.
  ///
  /// In ar, this message translates to:
  /// **'شريك المحادثة'**
  String get aiPartnerTitle;

  /// No description provided for @aiPartnerBody.
  ///
  /// In ar, this message translates to:
  /// **'تحدّث كتابةً مع ذكاء اصطناعي بالألمانية، في موقف تختاره.'**
  String get aiPartnerBody;

  /// No description provided for @aiPartnerChoose.
  ///
  /// In ar, this message translates to:
  /// **'اختر موقفاً:'**
  String get aiPartnerChoose;

  /// No description provided for @aiPartnerIntro.
  ///
  /// In ar, this message translates to:
  /// **'أنت تتحدّث مع ذكاء اصطناعي، لا مع إنسان. ابدأ بتحية بالألمانية، ولا تكتب معلومات شخصية. لا تُحفظ المحادثة بعد الخروج.'**
  String get aiPartnerIntro;

  /// No description provided for @aiYourMistake.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح جملتك'**
  String get aiYourMistake;

  /// No description provided for @aiSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get aiSend;

  /// No description provided for @aiPronunciationHint.
  ///
  /// In ar, this message translates to:
  /// **'التعرّف على الكلام لا يعمل على هاتفك؟ سجّل صوتك ونقيّمه عبر الإنترنت (15 ثانية على الأكثر).'**
  String get aiPronunciationHint;

  /// No description provided for @aiRecord.
  ///
  /// In ar, this message translates to:
  /// **'سجّل صوتي'**
  String get aiRecord;

  /// No description provided for @aiMicProblem.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن استعمال الميكروفون. اسمح به من إعدادات الهاتف.'**
  String get aiMicProblem;

  /// No description provided for @aiAutomatic.
  ///
  /// In ar, this message translates to:
  /// **'جواب آلي، وقد يخطئ.'**
  String get aiAutomatic;

  /// No description provided for @aiRemaining.
  ///
  /// In ar, this message translates to:
  /// **'المتبقّي اليوم: {count}.'**
  String aiRemaining(int count);

  /// No description provided for @aiNeedsAccount.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة تحتاج إلى حساب ببريد مؤكَّد.'**
  String get aiNeedsAccount;

  /// No description provided for @aiConsentTitle.
  ///
  /// In ar, this message translates to:
  /// **'قبل أن تبدأ'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentSentence.
  ///
  /// In ar, this message translates to:
  /// **'تُرسل الجملة التي تكتبها إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لتصحيحها. لا يُرسل اسمك ولا بريدك.'**
  String get aiConsentSentence;

  /// No description provided for @aiConsentPronunciation.
  ///
  /// In ar, this message translates to:
  /// **'يُرسل تسجيل صوتك إلى خادمنا، ثم إلى شركة OpenAI (في الولايات المتحدة) لتحويله إلى نصّ. لا يُرسل اسمك ولا بريدك.'**
  String get aiConsentPronunciation;

  /// No description provided for @aiConsentConversation.
  ///
  /// In ar, this message translates to:
  /// **'تُرسل رسائلك في هذه المحادثة إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لكتابة الردّ. لا يُرسل اسمك ولا بريدك.'**
  String get aiConsentConversation;

  /// No description provided for @aiConsentNote.
  ///
  /// In ar, this message translates to:
  /// **'لا نحفظ ما ترسله. لا تكتب ولا تقل معلومات شخصية. يمكنك إيقاف الميزة من «حسابي» في أيّ وقت.'**
  String get aiConsentNote;

  /// No description provided for @aiAdult.
  ///
  /// In ar, this message translates to:
  /// **'عمري 18 سنة أو أكثر.'**
  String get aiAdult;

  /// No description provided for @aiAgree.
  ///
  /// In ar, this message translates to:
  /// **'أوافق'**
  String get aiAgree;

  /// No description provided for @aiReport.
  ///
  /// In ar, this message translates to:
  /// **'أبلغ عن هذا الجواب'**
  String get aiReport;

  /// No description provided for @aiReportQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل الجواب خاطئ أو غير لائق؟ يُرسل نصّ الجواب إلينا، بلا اسمك.'**
  String get aiReportQuestion;

  /// No description provided for @aiReportSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال البلاغ'**
  String get aiReportSend;

  /// No description provided for @aiReportThanks.
  ///
  /// In ar, this message translates to:
  /// **'شكراً، وصل بلاغك.'**
  String get aiReportThanks;

  /// No description provided for @aiSettingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الذكاء الاصطناعي'**
  String get aiSettingsTitle;

  /// No description provided for @aiSettingsBody.
  ///
  /// In ar, this message translates to:
  /// **'الميزات التي وافقت عليها. أوقف ما لا تريده.'**
  String get aiSettingsBody;

  /// No description provided for @aiSettingsNone.
  ///
  /// In ar, this message translates to:
  /// **'لم توافق على أيّ ميزة، ولا يُرسل شيء.'**
  String get aiSettingsNone;

  /// No description provided for @aiFeatureSentence.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح الجمل'**
  String get aiFeatureSentence;

  /// No description provided for @aiFeaturePronunciation.
  ///
  /// In ar, this message translates to:
  /// **'تقييم النطق عبر الإنترنت'**
  String get aiFeaturePronunciation;

  /// No description provided for @aiFeatureConversation.
  ///
  /// In ar, this message translates to:
  /// **'شريك المحادثة'**
  String get aiFeatureConversation;

  /// No description provided for @aiProblemOff.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة متوقّفة الآن. حاول لاحقاً.'**
  String get aiProblemOff;

  /// No description provided for @aiProblemMinute.
  ///
  /// In ar, this message translates to:
  /// **'طلبات كثيرة في وقت قصير. انتظر دقيقة ثم أعد المحاولة.'**
  String get aiProblemMinute;

  /// No description provided for @aiProblemDaily.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إلى حدّ اليوم. عُد غداً.'**
  String get aiProblemDaily;

  /// No description provided for @aiProblemGlobal.
  ///
  /// In ar, this message translates to:
  /// **'انتهت حصّة اليوم لكل الطلبة. عُد غداً؛ باقي التطبيق يعمل كالعادة.'**
  String get aiProblemGlobal;

  /// No description provided for @aiProblemRefused.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن الردّ على هذا النصّ. جرّب نصّاً آخر.'**
  String get aiProblemRefused;

  /// No description provided for @aiProblemOffline.
  ///
  /// In ar, this message translates to:
  /// **'لم يصل الجواب. تحقّق من الاتصال وأعد المحاولة.'**
  String get aiProblemOffline;

  /// No description provided for @aiProblemUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ. حاول لاحقاً.'**
  String get aiProblemUnknown;

  /// No description provided for @plusName.
  ///
  /// In ar, this message translates to:
  /// **'الاشتراك'**
  String get plusName;

  /// No description provided for @plusTileBody.
  ///
  /// In ar, this message translates to:
  /// **'كل المستويات من ⁨A1⁩ إلى ⁨C1⁩.'**
  String get plusTileBody;

  /// No description provided for @plusActive.
  ///
  /// In ar, this message translates to:
  /// **'اشتراكك فعّال.'**
  String get plusActive;

  /// No description provided for @plusActiveManage.
  ///
  /// In ar, this message translates to:
  /// **'اشتراكك فعّال. يمكنك إدارته أو إلغاؤه من Google Play.'**
  String get plusActiveManage;

  /// No description provided for @plusHeadline.
  ///
  /// In ar, this message translates to:
  /// **'واصل من ⁨A1⁩ إلى ⁨C1⁩'**
  String get plusHeadline;

  /// No description provided for @plusBenefitLessons.
  ///
  /// In ar, this message translates to:
  /// **'كل دروس المستويات من ⁨A1⁩ إلى ⁨C1⁩ وامتحاناتها'**
  String get plusBenefitLessons;

  /// No description provided for @plusBenefitPractice.
  ///
  /// In ar, this message translates to:
  /// **'القراءة والمحادثة ومراجعة الكلمات والمعارك في هذه المستويات'**
  String get plusBenefitPractice;

  /// No description provided for @plusBenefitCorrection.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح جملك بالذكاء الاصطناعي مع شرح الأخطاء (يحتاج إلى حساب مجاني)'**
  String get plusBenefitCorrection;

  /// No description provided for @plusBenefitPartner.
  ///
  /// In ar, this message translates to:
  /// **'شريك محادثة بالذكاء الاصطناعي، من 18 سنة (يحتاج إلى حساب مجاني)'**
  String get plusBenefitPartner;

  /// No description provided for @plusBenefitPronunciation.
  ///
  /// In ar, this message translates to:
  /// **'تقييم النطق عبر الإنترنت إذا لم يعمل التعرّف على الكلام في هاتفك (يحتاج إلى حساب مجاني)'**
  String get plusBenefitPronunciation;

  /// No description provided for @plusFreeStays.
  ///
  /// In ar, this message translates to:
  /// **'بلا اشتراك يبقى المستوى ⁨A0⁩ مجانياً كاملاً، ويبقى تقدّمك محفوظاً في كل المستويات.'**
  String get plusFreeStays;

  /// No description provided for @plusLevelNeeded.
  ///
  /// In ar, this message translates to:
  /// **'المستوى {level} بالاشتراك.'**
  String plusLevelNeeded(String level);

  /// No description provided for @plusAiNeeded.
  ///
  /// In ar, this message translates to:
  /// **'الذكاء الاصطناعي بالاشتراك.'**
  String get plusAiNeeded;

  /// No description provided for @plusSee.
  ///
  /// In ar, this message translates to:
  /// **'عرض الاشتراك'**
  String get plusSee;

  /// No description provided for @plusMonthly.
  ///
  /// In ar, this message translates to:
  /// **'شهري'**
  String get plusMonthly;

  /// No description provided for @plusYearly.
  ///
  /// In ar, this message translates to:
  /// **'سنوي'**
  String get plusYearly;

  /// No description provided for @plusPerMonth.
  ///
  /// In ar, this message translates to:
  /// **'⁨{price}⁩ كل شهر'**
  String plusPerMonth(String price);

  /// No description provided for @plusPerYear.
  ///
  /// In ar, this message translates to:
  /// **'⁨{price}⁩ كل سنة'**
  String plusPerYear(String price);

  /// No description provided for @plusSaving.
  ///
  /// In ar, this message translates to:
  /// **'توفّر {percent}% مقارنةً بالشهري'**
  String plusSaving(int percent);

  /// No description provided for @plusSubscribe.
  ///
  /// In ar, this message translates to:
  /// **'اشترك'**
  String get plusSubscribe;

  /// No description provided for @plusRestore.
  ///
  /// In ar, this message translates to:
  /// **'استرجاع اشتراكي'**
  String get plusRestore;

  /// No description provided for @plusTermsMonthly.
  ///
  /// In ar, this message translates to:
  /// **'يُدفع ⁨{price}⁩ الآن، ثم يتجدّد الاشتراك تلقائياً كل شهر بالسعر نفسه حتى تلغيه. يمكنك الإلغاء في أيّ وقت من Google Play، ويبقى الاشتراك فعّالاً حتى نهاية المدّة المدفوعة.'**
  String plusTermsMonthly(String price);

  /// No description provided for @plusTermsYearly.
  ///
  /// In ar, this message translates to:
  /// **'يُدفع ⁨{price}⁩ الآن، ثم يتجدّد الاشتراك تلقائياً كل سنة بالسعر نفسه حتى تلغيه. يمكنك الإلغاء في أيّ وقت من Google Play، ويبقى الاشتراك فعّالاً حتى نهاية المدّة المدفوعة.'**
  String plusTermsYearly(String price);

  /// No description provided for @plusPending.
  ///
  /// In ar, this message translates to:
  /// **'الدفع في الانتظار. يبدأ الاشتراك حين يتأكّد.'**
  String get plusPending;

  /// No description provided for @plusFailed.
  ///
  /// In ar, this message translates to:
  /// **'لم يتمّ الاشتراك. حاول مرّة أخرى.'**
  String get plusFailed;

  /// No description provided for @plusNothingToRestore.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد اشتراكاً فعّالاً في حساب Google Play هذا.'**
  String get plusNothingToRestore;

  /// No description provided for @plusNoStore.
  ///
  /// In ar, this message translates to:
  /// **'المتجر لا يستجيب الآن. تحقّق من الاتصال.'**
  String get plusNoStore;

  /// No description provided for @writingName.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة'**
  String get writingName;

  /// No description provided for @writingTitle.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة {level}'**
  String writingTitle(String level);

  /// No description provided for @writingListIntro.
  ///
  /// In ar, this message translates to:
  /// **'تدريب بصيغة امتحان Goethe. لكل مهمّة جمل جاهزة وتمارين ونصّ نموذجي، ثم تكتب نصّك. تُفتح مهمّة جديدة كل يوم.'**
  String get writingListIntro;

  /// No description provided for @writingPart.
  ///
  /// In ar, this message translates to:
  /// **'الجزء {number}'**
  String writingPart(int number);

  /// No description provided for @writingKindForm.
  ///
  /// In ar, this message translates to:
  /// **'استمارة'**
  String get writingKindForm;

  /// No description provided for @writingKindMessage.
  ///
  /// In ar, this message translates to:
  /// **'رسالة'**
  String get writingKindMessage;

  /// No description provided for @writingKindPost.
  ///
  /// In ar, this message translates to:
  /// **'رأي في منتدى'**
  String get writingKindPost;

  /// No description provided for @writingWordsAbout.
  ///
  /// In ar, this message translates to:
  /// **'حوالي {words}'**
  String writingWordsAbout(String words);

  /// No description provided for @writingNext.
  ///
  /// In ar, this message translates to:
  /// **'المهمّة التالية: {title}'**
  String writingNext(String title);

  /// No description provided for @writingAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أكملت كل المهام في هذا المستوى'**
  String get writingAllDone;

  /// No description provided for @writingStepTask.
  ///
  /// In ar, this message translates to:
  /// **'المطلوب'**
  String get writingStepTask;

  /// No description provided for @writingStepPhrases.
  ///
  /// In ar, this message translates to:
  /// **'الجمل الجاهزة'**
  String get writingStepPhrases;

  /// No description provided for @writingStepExercises.
  ///
  /// In ar, this message translates to:
  /// **'تمارين موجّهة'**
  String get writingStepExercises;

  /// No description provided for @writingStepModel.
  ///
  /// In ar, this message translates to:
  /// **'نصّ نموذجي'**
  String get writingStepModel;

  /// No description provided for @writingStepWrite.
  ///
  /// In ar, this message translates to:
  /// **'اكتب نصّك'**
  String get writingStepWrite;

  /// No description provided for @writingFillForm.
  ///
  /// In ar, this message translates to:
  /// **'املأ الاستمارة'**
  String get writingFillForm;

  /// No description provided for @writingPhrasesOpening.
  ///
  /// In ar, this message translates to:
  /// **'للبداية'**
  String get writingPhrasesOpening;

  /// No description provided for @writingPhrasesBody.
  ///
  /// In ar, this message translates to:
  /// **'للمضمون والرأي'**
  String get writingPhrasesBody;

  /// No description provided for @writingPhrasesClosing.
  ///
  /// In ar, this message translates to:
  /// **'للنهاية'**
  String get writingPhrasesClosing;

  /// No description provided for @writingPhrasesForm.
  ///
  /// In ar, this message translates to:
  /// **'كلمات الاستمارة'**
  String get writingPhrasesForm;

  /// No description provided for @writingToPhrases.
  ///
  /// In ar, this message translates to:
  /// **'إلى الجمل الجاهزة'**
  String get writingToPhrases;

  /// No description provided for @writingToExercises.
  ///
  /// In ar, this message translates to:
  /// **'إلى التمارين'**
  String get writingToExercises;

  /// No description provided for @writingToModel.
  ///
  /// In ar, this message translates to:
  /// **'إلى النصّ النموذجي'**
  String get writingToModel;

  /// No description provided for @writingToWrite.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الكتابة'**
  String get writingToWrite;

  /// No description provided for @writingGapsPrompt.
  ///
  /// In ar, this message translates to:
  /// **'أكمل الرسالة: اختر الكلمة الصحيحة لكل فراغ.'**
  String get writingGapsPrompt;

  /// No description provided for @writingOrderPrompt.
  ///
  /// In ar, this message translates to:
  /// **'رتّب أجزاء النصّ: اضغط عليها بالترتيب الصحيح.'**
  String get writingOrderPrompt;

  /// No description provided for @writingOrderReset.
  ///
  /// In ar, this message translates to:
  /// **'أعد الترتيب من البداية'**
  String get writingOrderReset;

  /// No description provided for @writingOrderRight.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب صحيح.'**
  String get writingOrderRight;

  /// No description provided for @writingOrderWrong.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب غير صحيح. هذا هو الترتيب الصحيح:'**
  String get writingOrderWrong;

  /// No description provided for @writingModelHint.
  ///
  /// In ar, this message translates to:
  /// **'هذا مثال واحد من أمثلة كثيرة. انتبه إلى التحية والروابط والختام.'**
  String get writingModelHint;

  /// No description provided for @writingEditorHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب هنا…'**
  String get writingEditorHint;

  /// No description provided for @writingTooShort.
  ///
  /// In ar, this message translates to:
  /// **'اكتب {words} على الأقل. النصّ الأقصر من نصف المطلوب يأخذ صفراً في الامتحان.'**
  String writingTooShort(String words);

  /// No description provided for @writingTimerStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الوقت ({minutes})'**
  String writingTimerStart(String minutes);

  /// No description provided for @writingTimerLeft.
  ///
  /// In ar, this message translates to:
  /// **'الوقت المتبقّي'**
  String get writingTimerLeft;

  /// No description provided for @writingTimerDone.
  ///
  /// In ar, this message translates to:
  /// **'انتهى الوقت. يمكنك أن تكمل نصّك.'**
  String get writingTimerDone;

  /// No description provided for @writingChecklist.
  ///
  /// In ar, this message translates to:
  /// **'قائمة المراجعة'**
  String get writingChecklist;

  /// No description provided for @writingCheckPoint.
  ///
  /// In ar, this message translates to:
  /// **'كتبت عن هذه النقطة: {point}'**
  String writingCheckPoint(String point);

  /// No description provided for @writingDraftSaved.
  ///
  /// In ar, this message translates to:
  /// **'يُحفظ نصّك وحده.'**
  String get writingDraftSaved;

  /// No description provided for @writingFinish.
  ///
  /// In ar, this message translates to:
  /// **'أنهيت الكتابة'**
  String get writingFinish;

  /// No description provided for @writingFinished.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أكملت مهمّة «{title}».'**
  String writingFinished(String title);

  /// No description provided for @writingYourText.
  ///
  /// In ar, this message translates to:
  /// **'نصّك'**
  String get writingYourText;

  /// No description provided for @writingBackToText.
  ///
  /// In ar, this message translates to:
  /// **'عُد إلى نصّك'**
  String get writingBackToText;

  /// No description provided for @writingBackToList.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى المهام'**
  String get writingBackToList;

  /// No description provided for @writingFormResult.
  ///
  /// In ar, this message translates to:
  /// **'{correct} من {total} صحيحة'**
  String writingFormResult(int correct, int total);

  /// No description provided for @writingFormRetry.
  ///
  /// In ar, this message translates to:
  /// **'صحّح الخانات الخاطئة'**
  String get writingFormRetry;

  /// No description provided for @countTasksOblique.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} مهام} =1{مهمة واحدة} =2{مهمتين} few{{count} مهام} many{{count} مهمة} other{{count} مهمة}}'**
  String countTasksOblique(int count);

  /// No description provided for @aiFeatureWriting.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح نصوص الكتابة'**
  String get aiFeatureWriting;

  /// No description provided for @aiConsentWriting.
  ///
  /// In ar, this message translates to:
  /// **'يُرسل النصّ الذي كتبته إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لتصحيحه وتقييمه. لا يُرسل اسمك ولا بريدك، فاستعمل في النصّ أسماء خيالية.'**
  String get aiConsentWriting;

  /// No description provided for @plusBenefitWriting.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح نصوصك في الكتابة وتقييمها'**
  String get plusBenefitWriting;

  /// No description provided for @writingCriterionTask.
  ///
  /// In ar, this message translates to:
  /// **'إنجاز المهمّة'**
  String get writingCriterionTask;

  /// No description provided for @writingCriterionCoherence.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب والترابط'**
  String get writingCriterionCoherence;

  /// No description provided for @writingCriterionVocabulary.
  ///
  /// In ar, this message translates to:
  /// **'المفردات'**
  String get writingCriterionVocabulary;

  /// No description provided for @writingCriterionGrammar.
  ///
  /// In ar, this message translates to:
  /// **'القواعد'**
  String get writingCriterionGrammar;

  /// No description provided for @writingAssess.
  ///
  /// In ar, this message translates to:
  /// **'صحّح نصّي'**
  String get writingAssess;

  /// No description provided for @writingAssessHint.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح بالذكاء الاصطناعي بأربعة معايير: إنجاز المهمّة، والترتيب، والمفردات، والقواعد.'**
  String get writingAssessHint;

  /// No description provided for @writingAssessWaiting.
  ///
  /// In ar, this message translates to:
  /// **'نقرأ نصّك… قد يستغرق ذلك دقيقة.'**
  String get writingAssessWaiting;

  /// No description provided for @writingEstimate.
  ///
  /// In ar, this message translates to:
  /// **'نتيجة تقديرية: {points} من {max}'**
  String writingEstimate(String points, String max);

  /// No description provided for @writingEstimateNote.
  ///
  /// In ar, this message translates to:
  /// **'هذا تقدير للتدريب، وليس نتيجة امتحان.'**
  String get writingEstimateNote;

  /// No description provided for @writingNoErrors.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد أخطاء في نصّك.'**
  String get writingNoErrors;

  /// No description provided for @writingErrors.
  ///
  /// In ar, this message translates to:
  /// **'الأخطاء وشرحها'**
  String get writingErrors;

  /// No description provided for @writingCorrectedText.
  ///
  /// In ar, this message translates to:
  /// **'نصّك بعد التصحيح'**
  String get writingCorrectedText;

  /// No description provided for @reminderComebackTitle.
  ///
  /// In ar, this message translates to:
  /// **'اشتقنا إليك'**
  String get reminderComebackTitle;

  /// No description provided for @reminderComebackBody.
  ///
  /// In ar, this message translates to:
  /// **'كل شيء في مكانه كما تركته. {waiting}'**
  String reminderComebackBody(String waiting);

  /// No description provided for @reminderComebackTitle2.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك متى شئت'**
  String get reminderComebackTitle2;

  /// No description provided for @reminderComebackBody2.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} خمس دقائق بداية جيدة.'**
  String reminderComebackBody2(String waiting);

  /// No description provided for @reminderComebackTitle3.
  ///
  /// In ar, this message translates to:
  /// **'نبدأ بشيء سهل؟'**
  String get reminderComebackTitle3;

  /// No description provided for @reminderComebackBody3.
  ///
  /// In ar, this message translates to:
  /// **'راجع كلمة أو كلمتين، ثم أكمل. {waiting}'**
  String reminderComebackBody3(String waiting);

  /// No description provided for @reminderComebackTitle4.
  ///
  /// In ar, this message translates to:
  /// **'ما تعلّمته ما زال معك'**
  String get reminderComebackTitle4;

  /// No description provided for @reminderComebackBody4.
  ///
  /// In ar, this message translates to:
  /// **'الاستراحة لا تمحو تقدّمك. {waiting}'**
  String reminderComebackBody4(String waiting);

  /// No description provided for @reminderComebackTitle5.
  ///
  /// In ar, this message translates to:
  /// **'يوم جديد، بداية جديدة'**
  String get reminderComebackTitle5;

  /// No description provided for @reminderComebackBody5.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} نحن هنا لنساعدك.'**
  String reminderComebackBody5(String waiting);

  /// No description provided for @reminderEveningTitle.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير'**
  String get reminderEveningTitle;

  /// No description provided for @reminderEveningBody.
  ///
  /// In ar, this message translates to:
  /// **'جملة ألمانية واحدة تكفي لتختم يومك. {waiting}'**
  String reminderEveningBody(String waiting);

  /// No description provided for @reminderEveningTitle2.
  ///
  /// In ar, this message translates to:
  /// **'لحظة هادئة للألمانية'**
  String get reminderEveningTitle2;

  /// No description provided for @reminderEveningBody2.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} خذ وقتك.'**
  String reminderEveningBody2(String waiting);

  /// No description provided for @reminderEveningTitle3.
  ///
  /// In ar, this message translates to:
  /// **'كيف كان يومك؟'**
  String get reminderEveningTitle3;

  /// No description provided for @reminderEveningBody3.
  ///
  /// In ar, this message translates to:
  /// **'إن بقيت لك دقائق، فتمرين قصير يكفي. {waiting}'**
  String reminderEveningBody3(String waiting);

  /// No description provided for @reminderEveningTitle4.
  ///
  /// In ar, this message translates to:
  /// **'قبل أن ينتهي اليوم'**
  String get reminderEveningTitle4;

  /// No description provided for @reminderEveningBody4.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} وإن كنت متعباً، فغداً يوم آخر.'**
  String reminderEveningBody4(String waiting);

  /// No description provided for @reminderEveningTitle5.
  ///
  /// In ar, this message translates to:
  /// **'استمع قليلاً إلى الألمانية'**
  String get reminderEveningTitle5;

  /// No description provided for @reminderEveningBody5.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع أيضاً تعلّم. {waiting}'**
  String reminderEveningBody5(String waiting);

  /// No description provided for @reminderWeeklyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكانك محفوظ'**
  String get reminderWeeklyTitle;

  /// No description provided for @reminderWeeklyBody.
  ///
  /// In ar, this message translates to:
  /// **'عُد متى كنت مستعداً. {waiting}'**
  String reminderWeeklyBody(String waiting);

  /// No description provided for @reminderWeeklyTitle2.
  ///
  /// In ar, this message translates to:
  /// **'تحية من الألمانية'**
  String get reminderWeeklyTitle2;

  /// No description provided for @reminderWeeklyBody2.
  ///
  /// In ar, this message translates to:
  /// **'{waiting} لا تحتاج إلى البدء من جديد.'**
  String reminderWeeklyBody2(String waiting);

  /// No description provided for @reminderWeeklyTitle3.
  ///
  /// In ar, this message translates to:
  /// **'هل عندك خمس دقائق هذا الأسبوع؟'**
  String get reminderWeeklyTitle3;

  /// No description provided for @reminderWeeklyBody3.
  ///
  /// In ar, this message translates to:
  /// **'مرّة واحدة في الأسبوع أفضل من لا شيء. {waiting}'**
  String reminderWeeklyBody3(String waiting);

  /// No description provided for @reminderWeeklyTitle4.
  ///
  /// In ar, this message translates to:
  /// **'هدفك ما زال ممكناً'**
  String get reminderWeeklyTitle4;

  /// No description provided for @reminderWeeklyBody4.
  ///
  /// In ar, this message translates to:
  /// **'خطوة صغيرة تكفي للعودة. {waiting}'**
  String reminderWeeklyBody4(String waiting);

  /// No description provided for @streakShieldReady.
  ///
  /// In ar, this message translates to:
  /// **'حماية السلسلة جاهزة: تحمي يوم غياب واحداً'**
  String get streakShieldReady;

  /// No description provided for @streakShieldUsed.
  ///
  /// In ar, this message translates to:
  /// **'حماية السلسلة حفظت سلسلتك'**
  String get streakShieldUsed;

  /// No description provided for @dailyToday.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, one{مهمّة اليوم} two{مهمّتا اليوم} other{مهامّ اليوم}}'**
  String dailyToday(int count);

  /// No description provided for @dailyTodayNamed.
  ///
  /// In ar, this message translates to:
  /// **'مهمّة اليوم: {title}'**
  String dailyTodayNamed(String title);

  /// No description provided for @dailyTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'المهمّة الجديدة غداً'**
  String get dailyTomorrow;

  /// No description provided for @dailyTomorrowBody.
  ///
  /// In ar, this message translates to:
  /// **'أكملت مهمّة اليوم. تُفتح مهمّة جديدة كل يوم، وما أكملته تعيده متى شئت.'**
  String get dailyTomorrowBody;

  /// No description provided for @dailyRemaining.
  ///
  /// In ar, this message translates to:
  /// **'المتبقّي: {count}'**
  String dailyRemaining(int count);

  /// No description provided for @dailyDone.
  ///
  /// In ar, this message translates to:
  /// **'أكملتها'**
  String get dailyDone;

  /// No description provided for @dailyUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'القادمة'**
  String get dailyUpcoming;

  /// No description provided for @dailyLocked.
  ///
  /// In ar, this message translates to:
  /// **'تُفتح لاحقاً، واحدة كل يوم'**
  String get dailyLocked;

  /// No description provided for @dailyOpensTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'تُفتح غداً'**
  String get dailyOpensTomorrow;

  /// No description provided for @leaderboardClimbed.
  ///
  /// In ar, this message translates to:
  /// **'صعدت إلى المرتبة {rank}!'**
  String leaderboardClimbed(int rank);

  /// No description provided for @leaderboardOvertaken.
  ///
  /// In ar, this message translates to:
  /// **'{name} فاتك، ارجع!'**
  String leaderboardOvertaken(String name);

  /// No description provided for @playedOnce.
  ///
  /// In ar, this message translates to:
  /// **'استمعت إليه مرة واحدة'**
  String get playedOnce;

  /// No description provided for @countExercisesOblique.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, zero{{count} تمارين} =1{تمرين واحد} =2{تمرينين} few{{count} تمارين} many{{count} تمريناً} other{{count} تمرين}}'**
  String countExercisesOblique(int count);

  /// No description provided for @listeningName.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع'**
  String get listeningName;

  /// No description provided for @listeningTitle.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع {level}'**
  String listeningTitle(String level);

  /// No description provided for @listeningListIntro.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ الأسئلة أولاً، ثم استمع وأجب. بعد التصحيح ترى النص المكتوب وتستمع إليه جملة بجملة. يُفتح تمرين جديد كل يوم.'**
  String get listeningListIntro;

  /// No description provided for @listeningAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أكملت كل تمارين الاستماع في هذا المستوى'**
  String get listeningAllDone;

  /// No description provided for @listeningKindDialogue.
  ///
  /// In ar, this message translates to:
  /// **'محادثة قصيرة'**
  String get listeningKindDialogue;

  /// No description provided for @listeningKindAnnouncement.
  ///
  /// In ar, this message translates to:
  /// **'إعلان في مكان عام'**
  String get listeningKindAnnouncement;

  /// No description provided for @listeningKindMessage.
  ///
  /// In ar, this message translates to:
  /// **'رسالة هاتفية'**
  String get listeningKindMessage;

  /// No description provided for @listeningKindRadio.
  ///
  /// In ar, this message translates to:
  /// **'من الراديو'**
  String get listeningKindRadio;

  /// No description provided for @listeningKindWeek.
  ///
  /// In ar, this message translates to:
  /// **'محادثة عن أيام الأسبوع'**
  String get listeningKindWeek;

  /// No description provided for @listeningKindInterview.
  ///
  /// In ar, this message translates to:
  /// **'مقابلة'**
  String get listeningKindInterview;

  /// No description provided for @listeningKindLecture.
  ///
  /// In ar, this message translates to:
  /// **'محاضرة أو جولة'**
  String get listeningKindLecture;

  /// No description provided for @listeningKindDiscussion.
  ///
  /// In ar, this message translates to:
  /// **'نقاش: من قال هذا؟'**
  String get listeningKindDiscussion;

  /// No description provided for @listeningInstruction.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل مرة واحدة فقط، كما في الامتحان.} =2{اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل مرتين، كما في الامتحان.} other{اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل {count} مرات.}}'**
  String listeningInstruction(int count);

  /// No description provided for @listeningPassed.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز! أجبت عن {percent}% بشكل صحيح. اقرأ التفسير، ثم انتقل إلى النص.'**
  String listeningPassed(int percent);

  /// No description provided for @listeningFailed.
  ///
  /// In ar, this message translates to:
  /// **'أجبت عن {percent}% بشكل صحيح، والنجاح من {pass}%. اقرأ التفسير والنص، ثم أعد التمرين.'**
  String listeningFailed(int percent, int pass);

  /// No description provided for @listeningToTranscript.
  ///
  /// In ar, this message translates to:
  /// **'إلى النص المكتوب'**
  String get listeningToTranscript;

  /// No description provided for @listeningTranscriptHint.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى النص كاملاً، أو اضغط على جملة لتسمعها وحدها.'**
  String get listeningTranscriptHint;

  /// No description provided for @listeningPlayTranscript.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى النص'**
  String get listeningPlayTranscript;

  /// No description provided for @listeningFinished.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أكملت تمرين «{title}».'**
  String listeningFinished(String title);

  /// No description provided for @listeningNext.
  ///
  /// In ar, this message translates to:
  /// **'التمرين التالي: {title}'**
  String listeningNext(String title);

  /// No description provided for @listeningBack.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى التمارين'**
  String get listeningBack;

  /// No description provided for @examChooseTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما الامتحان الذي تستعدّ له؟'**
  String get examChooseTitle;

  /// No description provided for @practiceExamNumber.
  ///
  /// In ar, this message translates to:
  /// **'امتحان تدريبي {number}'**
  String practiceExamNumber(int number);

  /// No description provided for @examNotTaken.
  ///
  /// In ar, this message translates to:
  /// **'لم تجرّبه بعد'**
  String get examNotTaken;

  /// No description provided for @examLastPassed.
  ///
  /// In ar, this message translates to:
  /// **'ناجح · {percent}%'**
  String examLastPassed(int percent);

  /// No description provided for @examLastFailed.
  ///
  /// In ar, this message translates to:
  /// **'غير ناجح بعد · {percent}%'**
  String examLastFailed(int percent);

  /// No description provided for @listeningIntroPerPart.
  ///
  /// In ar, this message translates to:
  /// **'اضغط «{button}» لتسمع التسجيل بصوت ألماني. عدد المرّات المتبقية مكتوب بجانب كل تسجيل.'**
  String listeningIntroPerPart(String button);

  /// No description provided for @examRuleListeningPerPart.
  ///
  /// In ar, this message translates to:
  /// **'في الاستماع عدد المرّات محدود، ويظهر بجانب كل تسجيل.'**
  String get examRuleListeningPerPart;

  /// No description provided for @examRuleSpeaking.
  ///
  /// In ar, this message translates to:
  /// **'في المحادثة تسجّل إجابتك، ثم ترى إجابة نموذجية وقائمة مراجعة.'**
  String get examRuleSpeaking;

  /// No description provided for @speakingIntro.
  ///
  /// In ar, this message translates to:
  /// **'حضّر إجابتك، ثم سجّلها بصوتك واستمع إليها. بعد ذلك قارنها بالإجابة النموذجية. لا يُحفظ التسجيل ولا يخرج من هاتفك.'**
  String get speakingIntro;

  /// No description provided for @speakingPhrases.
  ///
  /// In ar, this message translates to:
  /// **'جمل تساعدك'**
  String get speakingPhrases;

  /// No description provided for @speakingRecord.
  ///
  /// In ar, this message translates to:
  /// **'سجّل إجابتك'**
  String get speakingRecord;

  /// No description provided for @speakingRecordAgain.
  ///
  /// In ar, this message translates to:
  /// **'سجّل من جديد'**
  String get speakingRecordAgain;

  /// No description provided for @speakingStop.
  ///
  /// In ar, this message translates to:
  /// **'أنهِ التسجيل'**
  String get speakingStop;

  /// No description provided for @speakingListenBack.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى تسجيلك'**
  String get speakingListenBack;

  /// No description provided for @speakingShowModel.
  ///
  /// In ar, this message translates to:
  /// **'أظهر الإجابة النموذجية'**
  String get speakingShowModel;

  /// No description provided for @speakingShowModelWithout.
  ///
  /// In ar, this message translates to:
  /// **'أظهر الإجابة النموذجية بلا تسجيل'**
  String get speakingShowModelWithout;

  /// No description provided for @speakingChecklist.
  ///
  /// In ar, this message translates to:
  /// **'راجع إجابتك'**
  String get speakingChecklist;

  /// No description provided for @speakingUnscored.
  ///
  /// In ar, this message translates to:
  /// **'تراجعها بنفسك'**
  String get speakingUnscored;

  /// No description provided for @modelAnswer.
  ///
  /// In ar, this message translates to:
  /// **'إجابة نموذجية'**
  String get modelAnswer;

  /// No description provided for @skillWriting.
  ///
  /// In ar, this message translates to:
  /// **'الكتابة'**
  String get skillWriting;

  /// No description provided for @skillConversation.
  ///
  /// In ar, this message translates to:
  /// **'المحادثة'**
  String get skillConversation;

  /// No description provided for @statsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإحصائيات'**
  String get statsTitle;

  /// No description provided for @statTotalXp.
  ///
  /// In ar, this message translates to:
  /// **'مجموع نقاط XP'**
  String get statTotalXp;

  /// No description provided for @statStreak.
  ///
  /// In ar, this message translates to:
  /// **'أيام السلسلة'**
  String get statStreak;

  /// No description provided for @statLessons.
  ///
  /// In ar, this message translates to:
  /// **'الدروس المكتملة'**
  String get statLessons;

  /// No description provided for @statWords.
  ///
  /// In ar, this message translates to:
  /// **'الكلمات التي تعلّمتها'**
  String get statWords;

  /// No description provided for @weeklyChartDay.
  ///
  /// In ar, this message translates to:
  /// **'{day}: {xp} XP'**
  String weeklyChartDay(String day, int xp);

  /// No description provided for @skillsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقدّم كل مهارة'**
  String get skillsTitle;

  /// No description provided for @skillsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ما أكملته في مستوى {level}'**
  String skillsSubtitle(String level);

  /// No description provided for @badgeFirstLessonHow.
  ///
  /// In ar, this message translates to:
  /// **'أكمل درسك الأول.'**
  String get badgeFirstLessonHow;

  /// No description provided for @badgeStreak7How.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم 7 أيام متتالية.'**
  String get badgeStreak7How;

  /// No description provided for @badgeStreak30How.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم 30 يوماً متتالية.'**
  String get badgeStreak30How;

  /// No description provided for @badgeWords100How.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم 100 كلمة من مفردات الدروس.'**
  String get badgeWords100How;

  /// No description provided for @badgeWords500How.
  ///
  /// In ar, this message translates to:
  /// **'تعلّم 500 كلمة من مفردات الدروس.'**
  String get badgeWords500How;

  /// No description provided for @badgeFirstReadingHow.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ نصاً وانجح في أسئلته.'**
  String get badgeFirstReadingHow;

  /// No description provided for @badgeLevelHow.
  ///
  /// In ar, this message translates to:
  /// **'انجح في كل الامتحانات الشاملة لمستوى {level} بمعدّل {percent}% على الأقل.'**
  String badgeLevelHow(String level, int percent);

  /// No description provided for @profilePlanTitle.
  ///
  /// In ar, this message translates to:
  /// **'خطتي ومستواي'**
  String get profilePlanTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @motionTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحركات'**
  String get motionTitle;

  /// No description provided for @motionSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حركات التقدّم والمكافآت. أوقفها إن أردت شاشة أهدأ.'**
  String get motionSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

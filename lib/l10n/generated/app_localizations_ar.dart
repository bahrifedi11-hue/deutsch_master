// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Deutsch Master';

  @override
  String get languageTitle => 'لغة الشرح';

  @override
  String get languageQuestion => 'بأيّ لغة تريد الشرح؟';

  @override
  String get languageNote =>
      'الألمانية هي اللغة التي تتعلّمها دائماً. يمكنك تغيير لغة الشرح لاحقاً من «حسابي».';

  @override
  String get languageChange => 'تغيير';

  @override
  String get languageInTranslation => 'قيد الترجمة (وضع المطوّر)';

  @override
  String countQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالاً',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
      zero: '$count أسئلة',
    );
    return '$_temp0';
  }

  @override
  String countQuestionsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالاً',
      few: '$count أسئلة',
      two: 'سؤالين',
      one: 'سؤال واحد',
      zero: '$count أسئلة',
    );
    return '$_temp0';
  }

  @override
  String countMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '$count دقائق',
    );
    return '$_temp0';
  }

  @override
  String countSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: '$count ثوانٍ',
    );
    return '$_temp0';
  }

  @override
  String countPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقطة',
      many: '$count نقطة',
      few: '$count نقاط',
      two: 'نقطتان',
      one: 'نقطة واحدة',
      zero: '$count نقاط',
    );
    return '$_temp0';
  }

  @override
  String countWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كلمة',
      many: '$count كلمة',
      few: '$count كلمات',
      two: 'كلمتان',
      one: 'كلمة واحدة',
      zero: '$count كلمات',
    );
    return '$_temp0';
  }

  @override
  String countWordsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كلمة',
      many: '$count كلمة',
      few: '$count كلمات',
      two: 'كلمتين',
      one: 'كلمة واحدة',
      zero: '$count كلمات',
    );
    return '$_temp0';
  }

  @override
  String countCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بطاقة',
      many: '$count بطاقة',
      few: '$count بطاقات',
      two: 'بطاقتان',
      one: 'بطاقة واحدة',
      zero: '$count بطاقات',
    );
    return '$_temp0';
  }

  @override
  String countTextsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نص',
      many: '$count نصاً',
      few: '$count نصوص',
      two: 'نصين',
      one: 'نص واحد',
      zero: '$count نصوص',
    );
    return '$_temp0';
  }

  @override
  String countLessonsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درس',
      many: '$count درساً',
      few: '$count دروس',
      two: 'درسين',
      one: 'درس واحد',
      zero: '$count دروس',
    );
    return '$_temp0';
  }

  @override
  String countExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تمرين',
      many: '$count تمريناً',
      few: '$count تمارين',
      two: 'تمرينان',
      one: 'تمرين واحد',
      zero: '$count تمارين',
    );
    return '$_temp0';
  }

  @override
  String countAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاولة',
      many: '$count محاولة',
      few: '$count محاولات',
      two: 'محاولتان',
      one: 'محاولة واحدة',
      zero: '$count محاولات',
    );
    return '$_temp0';
  }

  @override
  String countAttemptsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاولة',
      many: '$count محاولة',
      few: '$count محاولات',
      two: 'محاولتين',
      one: 'محاولة واحدة',
      zero: '$count محاولات',
    );
    return '$_temp0';
  }

  @override
  String countDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يوماً',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$count أيام',
    );
    return '$_temp0';
  }

  @override
  String countWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعاً',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
      zero: '$count أسابيع',
    );
    return '$_temp0';
  }

  @override
  String countTimesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      many: '$count مرة',
      few: '$count مرات',
      two: 'مرتين',
      one: 'مرة واحدة',
      zero: '$count مرات',
    );
    return '$_temp0';
  }

  @override
  String countTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة',
      many: '$count مهمة',
      few: '$count مهام',
      two: 'مهمتان',
      one: 'مهمة واحدة',
      zero: '$count مهام',
    );
    return '$_temp0';
  }

  @override
  String countWritingTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة كتابة',
      many: '$count مهمة كتابة',
      few: '$count مهام كتابة',
      two: 'مهمتا كتابة',
      one: 'مهمة كتابة واحدة',
      zero: '$count مهام كتابة',
    );
    return '$_temp0';
  }

  @override
  String countReadyExamsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count امتحان جاهز',
      many: '$count امتحاناً جاهزاً',
      few: '$count امتحانات جاهزة',
      two: 'امتحانين جاهزين',
      one: 'امتحان جاهز واحد',
      zero: '$count امتحانات جاهزة',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم متتالٍ',
      many: '$count يوماً متتالياً',
      few: '$count أيام متتالية',
      two: 'يومين متتاليين',
      one: 'يوم متتالٍ واحد',
      zero: '$count أيام متتالية',
    );
    return '$_temp0';
  }

  @override
  String countConsecutiveDaysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم متتالٍ',
      many: 'يوماً متتالياً',
      few: 'أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم متتالٍ',
      zero: 'أيام متتالية',
    );
    return '$_temp0';
  }

  @override
  String countCorrectAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إجابة صحيحة',
      many: '$count إجابة صحيحة',
      few: '$count إجابات صحيحة',
      two: 'إجابتان صحيحتان',
      one: 'إجابة صحيحة واحدة',
      zero: '$count إجابات صحيحة',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navLearn => 'تعلّم';

  @override
  String get navExams => 'امتحانات';

  @override
  String get navProgress => 'تقدّمي';

  @override
  String get homeGreeting => 'مرحباً!';

  @override
  String homeGreetingNamed(String name) {
    return 'مرحباً $name!';
  }

  @override
  String get dailyGoalTitle => 'هدف اليوم';

  @override
  String dailyGoalPlan(String minutes) {
    return 'خطّتك: $minutes في اليوم';
  }

  @override
  String get dailyGoalLesson => 'أكمل درساً';

  @override
  String get dailyGoalReview => 'راجع بطاقات الكلمات';

  @override
  String get dailyGoalTask => 'أنجز نصاً أو استماعاً أو محادثة أو كتابة';

  @override
  String get dailyGoalAllDone => 'أحسنت! أكملت هدف اليوم.';

  @override
  String get dailyGoalItemDone => 'تمّ';

  @override
  String get dailyGoalItemOpen => 'لم يتمّ بعد';

  @override
  String get homeVocabularyTitle => 'مفردات اليوم';

  @override
  String get homeVocabularyEmpty =>
      'تظهر كلماتك هنا بعد النجاح في أول اختبار مفردات.';

  @override
  String get homeVocabularyStart => 'ابدأ المراجعة';

  @override
  String get homeRecommendedTitle => 'تمارين مقترحة لك';

  @override
  String homeRecommendedSubtitle(String level) {
    return 'من مهامّ اليوم في مستواك $level';
  }

  @override
  String get navProfile => 'حسابي';

  @override
  String journeyStageOf(int number, int total) {
    return 'المرحلة $number من $total';
  }

  @override
  String get journeyDream => 'الحلم';

  @override
  String get journeyDreamBody =>
      'حقيبتك وجواز سفرك جاهزان، والرحلة تبدأ من بيتك.';

  @override
  String get journeyTravel => 'السفر';

  @override
  String get journeyTravelBody =>
      'من المطار إلى الطائرة، ثم الوصول إلى فرانكفورت.';

  @override
  String get journeyFirstDays => 'الأيام الأولى';

  @override
  String get journeyFirstDaysBody =>
      'بيت جديد، والسوبرماركت، والقطار: الحياة اليومية تبدأ.';

  @override
  String get journeyWork => 'العمل أو التكوين المهني';

  @override
  String get journeyWorkBody =>
      'مقابلة العمل، والتكوين المهني، والزملاء الجدد.';

  @override
  String get journeyUniversity => 'الجامعة والأصدقاء';

  @override
  String get journeyUniversityBody =>
      'المحاضرات، والمكتبة، ونقاشات طويلة مع الأصدقاء.';

  @override
  String get journeyArrival => 'الوصول';

  @override
  String get journeyArrivalBody => 'بوابة براندنبورغ أمامك، والنجاح قريب.';

  @override
  String get journeyShowAll => 'اعرض الرحلة كاملة';

  @override
  String get journeyShowLess => 'اعرض المرحلة الحالية فقط';

  @override
  String journeyExams(String level) {
    return 'امتحانات $level';
  }

  @override
  String get journeyDestination => 'برلين: نهاية الرحلة';

  @override
  String journeyDestinationBody(String level) {
    return 'تصل إليها بعد النجاح في مستوى $level.';
  }

  @override
  String arrivalPassed(String level) {
    return 'نجحت في كل امتحانات $level!';
  }

  @override
  String arrivalNewStage(String stage) {
    return 'وصلت إلى مرحلة جديدة: $stage';
  }

  @override
  String get arrivalEndTitle => 'وصلت إلى برلين!';

  @override
  String get arrivalEndBody =>
      'من أول حرف إلى المستوى الأخير: أكملت الرحلة كلها.';

  @override
  String cheerDreamLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'خطوة جديدة نحو ألمانيا!',
      '1': 'وضعت درساً جديداً في حقيبتك.',
      '2': 'حلمك يقترب، درساً بعد درس.',
      '3': 'هكذا تبدأ كل رحلة كبيرة: بدرس صغير.',
      '4': 'جواز سفرك اللغوي بدأ يمتلئ.',
      '5': 'من بيتك إلى ألمانيا، والطريق مفتوح.',
      'other': 'بداية قوية! الرحلة تستحقّ هذا الجهد.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'أحسنت! كلمة أخرى في حقيبتك.',
      '1': 'إجابة جميلة، والحلم أوضح الآن.',
      '2': 'ممتاز! أنت تجهّز رحلتك جيداً.',
      '3': 'بداية موفّقة، واصل هكذا.',
      '4': 'حقيبتك تمتلئ بالكلمات الألمانية.',
      '5': 'رائع! ألمانيا أقرب ممّا تظنّ.',
      'other': 'صحيح! خطوة صغيرة وأثر كبير.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'يوم آخر من التعلّم، والحلم يكبر.',
      '1': 'المواظبة أفضل ما تحمله في حقيبتك.',
      'other': 'كل يوم تتعلّم فيه يقرّب موعد السفر.',
    });
    return '$_temp0';
  }

  @override
  String cheerDreamExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'نجحت! ختم جديد في جواز سفرك.',
      '1': 'امتحان ناجح، وتذكرة السفر تقترب.',
      '2': 'أثبتّ أن الحلم خطة حقيقية.',
      'other': 'نتيجة تفتح لك باب المطار.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'أقلعت طائرتك نحو درس جديد!',
      '1': 'فرانكفورت تقترب مع كل درس.',
      '2': 'اجتزت بوابة أخرى في المطار.',
      '3': 'رحلة هادئة ودرس ناجح.',
      '4': 'مقعدك محجوز في الدرس القادم.',
      '5': 'من نافذة الطائرة، تبدو ألمانيا أقرب.',
      'other': 'درس آخر، وتصبح جاهزاً للهبوط.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'إجابة صحيحة، والرحلة مستمرّة.',
      '1': 'ممتاز! تحلّق عالياً اليوم.',
      '2': 'أحسنت! ستفهم إعلانات المطار قريباً.',
      '3': 'صحيح! لا مطبّات في هذه الرحلة.',
      '4': 'رائع! بطاقة الصعود في يدك.',
      '5': 'لغتك الألمانية ترتفع مع الطائرة.',
      'other': 'إجابة موفّقة، واصل التحليق.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'يوم جديد على متن الرحلة، دون تأخير.',
      '1': 'رحلتك منتظمة كل يوم، أحسنت!',
      'other': 'بالمواظبة تصل الطائرة إلى وجهتها.',
    });
    return '$_temp0';
  }

  @override
  String cheerTravelExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'هبوط ناجح! اجتزت الامتحان.',
      '1': 'ختم الدخول على جوازك: ناجح.',
      '2': 'نجحت، وأضواء فرانكفورت ظهرت.',
      'other': 'امتحان آخر خلفك، ومدينة جديدة أمامك.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'درس جديد، والحيّ أصبح مألوفاً.',
      '1': 'خطوة أخرى في حياتك الجديدة.',
      '2': 'علّقت درساً جديداً على جدار بيتك.',
      '3': 'القطار التالي: الدرس القادم!',
      '4': 'أصبحت تعرف الطريق وحدك.',
      '5': 'بيتك الجديد يمتلئ بالألمانية.',
      'other': 'محطة أخرى وصلت إليها في موعدها.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'أحسنت! ضعها في سلّة المشتريات.',
      '1': 'صحيح! هكذا تتحدّث مع الجيران.',
      '2': 'ممتاز! لن تضيع في محطة القطار.',
      '3': 'إجابة جيدة، والتسوّق صار أسهل.',
      '4': 'رائع! الحياة اليومية بالألمانية تناسبك.',
      '5': 'إجابة دقيقة مثل موعد القطار.',
      'other': 'مفتاح جديد لبيتك الجديد.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'يوم آخر، والمدينة تعرفك أكثر.',
      '1': 'عادة يومية جميلة، مثل خبز الصباح.',
      'other': 'كل يوم في موعدك، مثل القطار.',
    });
    return '$_temp0';
  }

  @override
  String cheerFirstDaysExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'نجحت! أصبحت من أهل الحيّ.',
      '1': 'امتحان ناجح يستحقّ عشاءً في بيتك الجديد.',
      '2': 'وصل قطار النجاح إلى محطتك.',
      'other': 'اجتزت الامتحان، وأيامك الأولى ناجحة.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'سطر جديد في سيرتك الذاتية.',
      '1': 'درس آخر، ومقابلة العمل أسهل.',
      '2': 'مهارة جديدة يقدّرها كل مدير.',
      '3': 'أنهيت مهمّة اليوم بإتقان.',
      '4': 'خطوة مهنية جديدة نحو هدفك.',
      '5': 'زملاؤك الجدد سيلاحظون تقدّمك.',
      'other': 'التكوين الجيد يبدأ بدرس مثل هذا.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'إجابة مهنية، أحسنت!',
      '1': 'صحيح! هكذا تترك انطباعاً جيداً.',
      '2': 'ممتاز! جوابك جاهز لمقابلة العمل.',
      '3': 'عمل متقن، واصل بالتركيز نفسه.',
      '4': 'رائع! خبرتك تزيد كل يوم.',
      '5': 'أداة جديدة في حقيبة عملك.',
      'other': 'إجابة واضحة يفهمها كل الزملاء.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'التزام يومي يعجب كل صاحب عمل.',
      '1': 'يوم آخر من الجدّ، والنتائج تظهر.',
      'other': 'الانضباط أقوى شهادة تملكها.',
    });
    return '$_temp0';
  }

  @override
  String cheerWorkExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'نجحت! العقد جاهز للتوقيع.',
      '1': 'نتيجة ترفع رأسك في كل مقابلة.',
      '2': 'اجتزت فترة التجربة بنجاح.',
      'other': 'امتحان ناجح، وترقية مستحقّة.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'محاضرة أخرى فهمتها حتى النهاية.',
      '1': 'أضفت كتاباً جديداً إلى مكتبتك.',
      '2': 'درس جديد، ونقاش أعمق مع الأصدقاء.',
      '3': 'ملاحظاتك ممتازة، والفصل يسير جيداً.',
      '4': 'خطوة أخرى نحو يوم التخرّج.',
      '5': 'مقعدك في قاعة المحاضرات محجوز.',
      'other': 'فكرة جديدة تستحقّ النقاش بالألمانية.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'حجّة قوية وإجابة صحيحة.',
      '1': 'ممتاز! الأستاذ سيبتسم لهذا الجواب.',
      '2': 'صحيح! ناقش أصدقاءك بثقة.',
      '3': 'أحسنت! ملاحظة تستحقّ التسجيل.',
      '4': 'رائع! تفكّر بالألمانية الآن.',
      '5': 'إجابة من مستوى الجامعة.',
      'other': 'دقّة في التفكير ودقّة في اللغة.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'حضورك كامل اليوم أيضاً.',
      '1': 'المراجعة كل يوم سرّ الطلبة الناجحين.',
      'other': 'يوم آخر في المكتبة، والمعرفة تكبر.',
    });
    return '$_temp0';
  }

  @override
  String cheerUniversityExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'نجحت! أصدقاؤك يحتفلون معك.',
      '1': 'علامة جميلة في سجلّك الجامعي.',
      '2': 'اجتزت الامتحان، والقبّعة تقترب.',
      'other': 'نتيجة تليق بطالب مجتهد.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalLesson(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'خطوة جديدة نحو برلين!',
      '1': 'بوابة براندنبورغ تظهر في الأفق.',
      '2': 'درس آخر يقرّبك من خطّ الوصول.',
      '3': 'لغتك أصبحت تليق بالعاصمة.',
      '4': 'الأمتار الأخيرة أجمل ما في الرحلة.',
      '5': 'من الحلم إلى برلين: أنت على وشك الوصول.',
      'other': 'أضأت مصباحاً جديداً على طريق النجاح.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExercise(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'إجابة رفيعة، أحسنت!',
      '1': 'ممتاز! تعبير دقيق وطبيعي.',
      '2': 'صحيح! التفاصيل لا تفوتك.',
      '3': 'رائع! تتقن أدقّ الفروق.',
      '4': 'برلين تصفّق لهذه الإجابة.',
      '5': 'لمسة أخيرة من لغة متقنة.',
      'other': 'بهذا المستوى تعبر البوابة بثقة.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalStreak(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'يوم آخر، وخطّ الوصول أقرب.',
      '1': 'المواظبة أوصلتك إلى أبواب برلين.',
      'other': 'لا تتوقّف الآن، المشهد من هنا رائع.',
    });
    return '$_temp0';
  }

  @override
  String cheerArrivalExam(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'نجحت! الأضواء تملأ سماء برلين.',
      '1': 'امتحان رفيع المستوى، ونجاح مستحقّ.',
      '2': 'خطوة واثقة تحت بوابة براندنبورغ.',
      'other': 'اقتربت من نهاية الرحلة بنتيجة مشرّفة.',
    });
    return '$_temp0';
  }

  @override
  String get introTunisia => 'تونس';

  @override
  String get introGermany => 'ألمانيا';

  @override
  String get introSkip => 'تخطَّ';

  @override
  String get soundTitle => 'أصوات المكافآت';

  @override
  String get soundSubtitle => 'نغمة قصيرة عند ربح نقاط أو الفوز.';

  @override
  String get introTitle => 'شغّل المقدّمة عند الفتح';

  @override
  String get introSubtitle => 'فيديو قصير بلا صوت كلّما فتحت التطبيق.';

  @override
  String get homeLevelMapTitle => 'خريطة الرحلة';

  @override
  String get homeLevelMapSubtitle => 'من الحلم إلى برلين، مرحلة بعد مرحلة';

  @override
  String get speakFailed => 'تعذّر تشغيل الصوت على هذا الهاتف.';

  @override
  String get speakListen => 'استمع';

  @override
  String get locked => 'مقفل';

  @override
  String get levelUnlocksAfterPrevious =>
      'يُفتح بعد النجاح في امتحانات المستوى السابق';

  @override
  String get aboutTitle => 'حول التطبيق';

  @override
  String get aboutOpen => 'عرض';

  @override
  String get aboutDescription =>
      'تعلّم اللغة الألمانية من المستوى A0 إلى C1، للناطقين بالعربية.';

  @override
  String get aboutWatchIntro => 'شاهد المقدّمة';

  @override
  String get aboutImagesTitle => 'الصور والتراخيص';

  @override
  String get aboutFluentEmojiCredit =>
      'صور المفردات: Fluent Emoji © Microsoft Corporation، بترخيص MIT.';

  @override
  String get aboutLicenses => 'نصوص التراخيص';

  @override
  String get aboutContactTitle => 'التواصل';

  @override
  String get aboutContactText => 'لأي سؤال أو مشكلة أو ملاحظة، راسلنا على:';

  @override
  String get aboutContactCopy => 'نسخ البريد';

  @override
  String get aboutContactCopied => 'نُسخ البريد الإلكتروني.';

  @override
  String get continueTitle => 'تابع من حيث توقّفت';

  @override
  String get continueExamReady =>
      'أكملت كل دروس المستوى. الامتحان الشامل التالي جاهز:';

  @override
  String get continueStartExam => 'ابدأ الامتحان';

  @override
  String get continueAllDone =>
      'أحسنت! أكملت جميع الدروس المتاحة، وستُضاف دروس جديدة قريباً.';

  @override
  String get continueReview => 'مراجعة قبل الامتحان الشامل';

  @override
  String get continueReviewBreak => 'مراجعة بعد الغياب';

  @override
  String continueLesson(int number, String title) {
    return 'الدرس $number: $title';
  }

  @override
  String continueProgress(int done, String total) {
    return 'أكملت $done من $total';
  }

  @override
  String get continueAction => 'تابع';

  @override
  String get continueTomorrow =>
      'أكملت درسين جديدين اليوم، وهو الحدّ اليومي. هذا الدرس يُفتح غداً؛ راجع كلماتك في «تعلّم» حتى ذلك الحين.';

  @override
  String get speechNoPermission =>
      'لم تسمح باستعمال الميكروفون. افتح إعدادات الهاتف، ثم التطبيقات، ثم هذا التطبيق، ثم الأذونات، واسمح بالميكروفون، ثم حاول مرّة أخرى.';

  @override
  String speechNoService(String google, String play) {
    return 'لا توجد على هذا الهاتف خدمة للتعرّف على الكلام. ثبّت تطبيق $google أو حدّثه من متجر $play، ثم حاول مرّة أخرى.';
  }

  @override
  String speechNoGerman(String google, String deutsch) {
    return 'اللغة الألمانية غير مثبّتة في خدمة التعرّف على الكلام. افتح إعدادات تطبيق $google، ثم الصوت، وأضف اللغة الألمانية ($deutsch)، ثم حاول مرّة أخرى.';
  }

  @override
  String speechServiceNoResponse(String google) {
    return 'خدمة التعرّف على الكلام لا تستجيب على هذا الهاتف. تأكّد من أنّ تطبيق $google مثبّت ومحدّث، ومن اتصالك بالإنترنت، ثم حاول مرّة أخرى.';
  }

  @override
  String speechNoSound(String wait) {
    return 'لم يصل أي صوت خلال $wait. تكلّم بصوت واضح قريباً من الميكروفون، وتأكّد من اتصالك بالإنترنت، ثم حاول مرّة أخرى.';
  }

  @override
  String get speechRetry => 'حاول مرّة أخرى';

  @override
  String countSecondsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: '$count ثوانٍ',
    );
    return '$_temp0';
  }

  @override
  String get back => 'رجوع';

  @override
  String get save => 'حفظ';

  @override
  String get next => 'التالي';

  @override
  String stepOf(int step, int total) {
    return '$step من $total';
  }

  @override
  String get listSeparator => '، ';

  @override
  String get goalStudy => 'الدراسة';

  @override
  String get goalWork => 'العمل';

  @override
  String get goalExam => 'امتحان لغة';

  @override
  String get goalTravel => 'السفر';

  @override
  String get goalLearning => 'التعلّم فقط';

  @override
  String goalStudyIn(String country) {
    return 'الدراسة في $country';
  }

  @override
  String goalExamFormat(String format) {
    return 'امتحان $format';
  }

  @override
  String get countryGermany => 'ألمانيا';

  @override
  String get countryAustria => 'النمسا';

  @override
  String get countrySwitzerland => 'سويسرا';

  @override
  String get weekdayMonday => 'الاثنين';

  @override
  String get weekdayTuesday => 'الثلاثاء';

  @override
  String get weekdayWednesday => 'الأربعاء';

  @override
  String get weekdayThursday => 'الخميس';

  @override
  String get weekdayFriday => 'الجمعة';

  @override
  String get weekdaySaturday => 'السبت';

  @override
  String get weekdaySunday => 'الأحد';

  @override
  String get planTitle => 'أهدافي ووقتي';

  @override
  String get planEmpty => 'لم تحدّد أهدافك بعد.';

  @override
  String planGoalLine(String goal) {
    return 'الهدف: $goal';
  }

  @override
  String planMinutesLine(String minutes) {
    return 'كل يوم: $minutes';
  }

  @override
  String planDaysLine(String days) {
    return 'الأيام: $days';
  }

  @override
  String planTimeLine(String time) {
    return 'الوقت: $time';
  }

  @override
  String get planEdit => 'تعديل';

  @override
  String get onboardingTitle => 'مرحباً';

  @override
  String onboardingStep(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onboardingWelcomeTitle => 'أهلاً بك في Deutsch Master!';

  @override
  String onboardingWelcomeBody(String level) {
    return 'تتعلّم الألمانية هنا خطوة بخطوة، من الصفر حتى $level: دروس قصيرة، ومفردات بالصوت، ونصوص للقراءة، وامتحانات.';
  }

  @override
  String get onboardingWelcomeNote => 'أجب عن أسئلة قليلة حتى نجهّز لك خطّتك.';

  @override
  String get nameLabel => 'اسمك (اختياري)';

  @override
  String get nameNote => 'نستعمله في التحيّة فقط، ويبقى على هذا الهاتف.';

  @override
  String get nameTitle => 'اسمي';

  @override
  String get nameEmpty => 'لم تكتب اسماً.';

  @override
  String get accountOr => 'أو';

  @override
  String get accountHaveProgress => 'عندي حساب';

  @override
  String get accountRestored => 'عاد تقدّمك من حسابك.';

  @override
  String get accountNoProgress =>
      'لا يوجد تقدّم محفوظ في هذا الحساب. ارجع وأكمل الخطوات.';

  @override
  String get nameEdit => 'تعديل الاسم';

  @override
  String get onboardingGoalQuestion => 'لماذا تتعلّم الألمانية؟';

  @override
  String get onboardingMinutesQuestion => 'كم دقيقة تريد أن تتعلّم كل يوم؟';

  @override
  String get minutesLight => 'خفيف';

  @override
  String get minutesMedium => 'متوسّط';

  @override
  String get minutesSerious => 'جادّ';

  @override
  String get minutesIntense => 'مكثّف';

  @override
  String get onboardingScheduleQuestion => 'متى تتعلّم؟';

  @override
  String get onboardingScheduleNote =>
      'اختر أيام الدراسة ووقتها. نذكّرك في هذه الأيام وهذا الوقت.';

  @override
  String get onboardingPickDay => 'اختر يوماً واحداً على الأقل.';

  @override
  String get onboardingStudyTime => 'وقت الدراسة';

  @override
  String get onboardingStartNote =>
      'يمكنك تغيير أهدافك ووقتك لاحقاً من «حسابي».';

  @override
  String get skillGrammar => 'القواعد';

  @override
  String get skillVocabulary => 'المفردات';

  @override
  String get skillReading => 'القراءة';

  @override
  String get skillListening => 'الاستماع';

  @override
  String get badgeFirstLessonTitle => 'أول درس';

  @override
  String get badgeFirstLessonDescription => 'أكملت أول درس.';

  @override
  String get badgeStreak7Title => 'أسبوع متواصل';

  @override
  String get badgeStreak7Description => 'تعلّمت 7 أيام متتالية.';

  @override
  String get badgeStreak30Title => 'شهر متواصل';

  @override
  String get badgeStreak30Description => 'تعلّمت 30 يوماً متتالية.';

  @override
  String get badgeWords100Title => '100 كلمة';

  @override
  String get badgeWords100Description => 'تعلّمت 100 كلمة.';

  @override
  String get badgeWords500Title => '500 كلمة';

  @override
  String get badgeWords500Description => 'تعلّمت 500 كلمة.';

  @override
  String get badgeFirstReadingTitle => 'أول نص';

  @override
  String get badgeFirstReadingDescription => 'قرأت أول نص ونجحت فيه.';

  @override
  String badgeLevelTitle(String level) {
    return 'مستوى $level';
  }

  @override
  String badgeLevelDescription(String level) {
    return 'نجحت في مستوى $level.';
  }

  @override
  String get reminderStudyTitle => 'حان وقت الألمانية';

  @override
  String get reminderLaterTitle => 'لم تتعلّم اليوم بعد';

  @override
  String reminderLaterBody(String waiting) {
    return 'ما زال هناك وقت. $waiting';
  }

  @override
  String get reminderStreakTitle => 'سلسلتك مستمرّة';

  @override
  String reminderStreakBody(String days, String waiting) {
    return 'تعلّمت $days. $waiting دقائق قليلة تكفي لتستمرّ.';
  }

  @override
  String get reminderStudyTitle2 => 'موعدك مع الألمانية';

  @override
  String reminderStudyBody2(String waiting) {
    return 'بضع دقائق تكفي اليوم. $waiting';
  }

  @override
  String get reminderStudyTitle3 => 'خطوة صغيرة كل يوم';

  @override
  String reminderStudyBody3(String waiting) {
    return '$waiting ابدأ الآن ولو بتمرين واحد.';
  }

  @override
  String get reminderStudyTitle4 => 'هل أنت مستعدّ؟';

  @override
  String reminderStudyBody4(String waiting) {
    return 'بدأ وقت الدراسة. $waiting';
  }

  @override
  String get reminderStudyTitle5 => 'الألمانية تنتظرك';

  @override
  String reminderStudyBody5(String waiting) {
    return 'أكمل من حيث توقّفت. $waiting';
  }

  @override
  String get reminderStudyTitle6 => 'دقائق قليلة، فرق كبير';

  @override
  String reminderStudyBody6(String waiting) {
    return '$waiting التكرار هو سرّ اللغة.';
  }

  @override
  String get reminderStudyTitle7 => 'اقترب من هدفك';

  @override
  String reminderStudyBody7(String waiting) {
    return 'كل درس يقرّبك من هدفك. $waiting';
  }

  @override
  String get reminderLaterTitle2 => 'يومك لم ينتهِ بعد';

  @override
  String reminderLaterBody2(String waiting) {
    return '$waiting بضع دقائق تكفي.';
  }

  @override
  String get reminderLaterTitle3 => 'هل نسيت الألمانية اليوم؟';

  @override
  String reminderLaterBody3(String waiting) {
    return 'لا بأس، ابدأ الآن. $waiting';
  }

  @override
  String get reminderLaterTitle4 => 'فرصة ثانية اليوم';

  @override
  String reminderLaterBody4(String waiting) {
    return '$waiting تمرين واحد أفضل من لا شيء.';
  }

  @override
  String get reminderLaterTitle5 => 'استراحة مع الألمانية؟';

  @override
  String reminderLaterBody5(String waiting) {
    return 'خذ لحظة وتعلّم قليلاً. $waiting';
  }

  @override
  String get reminderStreakTitle2 => 'سلسلة جميلة، أكملها';

  @override
  String reminderStreakBody2(String days, String waiting) {
    return 'تعلّمت $days. تمرين واحد يكفي اليوم. $waiting';
  }

  @override
  String get reminderStreakTitle3 => 'يوم آخر في سلسلتك';

  @override
  String reminderStreakBody3(String days, String waiting) {
    return 'تعلّمت $days، أحسنت! $waiting';
  }

  @override
  String get reminderStreakTitle4 => 'سلسلتك تنتظرك';

  @override
  String reminderStreakBody4(String days, String waiting) {
    return 'تعلّمت $days. دقائق قليلة وتستمرّ السلسلة. $waiting';
  }

  @override
  String get reminderStreakTitle5 => 'أضف يوماً إلى سلسلتك';

  @override
  String reminderStreakBody5(String waiting, String days) {
    return '$waiting تعلّمت $days، واليوم فرصة ليوم آخر.';
  }

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEnable => 'تفعيل الإشعارات';

  @override
  String get notificationsStudy => 'تذكير بوقت الدراسة';

  @override
  String get notificationsStreak => 'تنبيه السلسلة في المساء';

  @override
  String get notificationsLimits =>
      'ثلاثة إشعارات في اليوم على الأكثر، ولا شيء بين العاشرة ليلاً والثامنة صباحاً.';

  @override
  String notificationsShifted(String chosen, String time) {
    return 'وقت دراستك $chosen، لذلك يصلك التذكير على الساعة $time.';
  }

  @override
  String get notificationsNoPlan => 'اختر أيام الدراسة ووقتها لتصلك التذكيرات.';

  @override
  String get notificationsBlocked => 'الإشعارات غير مسموحة في هاتفك.';

  @override
  String get notificationsAllow => 'السماح بالإشعارات';

  @override
  String get notificationsOpenSettings => 'فتح إعدادات الهاتف';

  @override
  String get notificationsChangeTime => 'تغيير الأيام والوقت';

  @override
  String get notificationsOfferTitle => 'هل نذكّرك بوقت الدراسة؟';

  @override
  String get notificationsOfferBody =>
      'يصلك تذكير قصير في الأيام والوقت الذي اخترته. يمكنك إيقافه متى شئت من «حسابي».';

  @override
  String get notificationsOfferAccept => 'نعم، ذكّرني';

  @override
  String get notificationsOfferLater => 'لاحقاً';

  @override
  String get reminderChannelName => 'تذكيرات الدراسة';

  @override
  String get reminderChannelDescription =>
      'تذكير في وقت الدراسة وحين تقترب السلسلة من الانقطاع';

  @override
  String waitingLesson(String lesson) {
    return 'ينتظرك درس «$lesson».';
  }

  @override
  String waitingCards(String cards) {
    return 'لديك $cards للمراجعة.';
  }

  @override
  String waitingMistakes(String questions) {
    return 'في دفتر الأخطاء $questions للمراجعة.';
  }

  @override
  String get waitingAnything => 'راجع كلماتك أو اقرأ نصاً.';

  @override
  String get streakStart => 'ابدأ سلسلتك اليوم';

  @override
  String get streakKeep => 'تعلّم اليوم لتستمرّ سلسلتك';

  @override
  String xpToday(int cap, int total) {
    return 'نقاط XP اليوم من $cap\nالمجموع: $total';
  }

  @override
  String get weeklyTitle => 'تقرير الأسبوع';

  @override
  String weeklyRange(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String get weeklyEmpty => 'لا يوجد نشاط في هذا الأسبوع. ابدأ اليوم!';

  @override
  String get weeklyLessons => 'الدروس المكتملة هذا الأسبوع';

  @override
  String get weeklyWords => 'الكلمات الجديدة هذا الأسبوع';

  @override
  String get weeklyXp => 'نقاط XP هذا الأسبوع';

  @override
  String get weeklyActiveDays => 'أيام التعلّم';

  @override
  String weeklyActiveDaysValue(int days, int total) {
    return '$days من $total';
  }

  @override
  String weeklyWeakest(String skill, int percent) {
    return 'أضعف مهارة: $skill ($percent%)';
  }

  @override
  String get suggestGrammar => 'تدرّب على أخطاء القواعد';

  @override
  String get suggestVocabulary => 'راجع بطاقات الكلمات';

  @override
  String get suggestReading => 'اقرأ نصاً';

  @override
  String get suggestListening => 'تدرّب على الاستماع في دفتر الأخطاء';

  @override
  String badgesTitle(int earned, int total) {
    return 'الشارات ($earned من $total)';
  }

  @override
  String badgeEarnedOn(String description, String date) {
    return '$description ($date)';
  }

  @override
  String get mistakesTitle => 'دفتر الأخطاء';

  @override
  String get mistakesNone => 'لا توجد أخطاء الآن';

  @override
  String mistakesToReview(String questions) {
    return '$questions للمراجعة';
  }

  @override
  String get mistakesEmpty =>
      'لا توجد أخطاء الآن. كل سؤال تخطئ فيه يُسجَّل هنا حتى تجيب عنه إجابة صحيحة في يومين مختلفين.';

  @override
  String get mistakesRule =>
      'كل سؤال يخرج من الدفتر بعد إجابتين صحيحتين في يومين مختلفين.';

  @override
  String mistakesPractice(int count) {
    return 'تدرّب على الأخطاء ($count)';
  }

  @override
  String get lessonFallback => 'درس';

  @override
  String mistakesLessonLine(String questions, int leaving) {
    return '$questions · $leaving في الطريق للخروج';
  }

  @override
  String get mistakesPracticeTitle => 'تمارين الأخطاء';

  @override
  String get finished => 'انتهيت';

  @override
  String get mistakesBack => 'رجوع إلى الدفتر';

  @override
  String mistakesSummary(int correct, int total) {
    return 'أجبت إجابة صحيحة عن $correct من $total.';
  }

  @override
  String get mistakesCleared =>
      'الأسئلة التي أجبت عنها صحيحاً في يومين مختلفين خرجت من الدفتر.';

  @override
  String questionOf(int number, int total) {
    return 'سؤال $number من $total';
  }

  @override
  String levelCounts(int lessons, int totalLessons, int exams, int totalExams) {
    return 'الدروس $lessons/$totalLessons · الامتحانات $exams/$totalExams';
  }

  @override
  String get lessonClose => 'إغلاق الدرس';

  @override
  String lessonNumber(int number) {
    return 'الدرس $number';
  }

  @override
  String get lessonReviewBanner =>
      'مراجعة قبل الامتحان الشامل: أعد الشرح والتمارين واختبار القواعد، ثم كلمات الدرس واختبارها.';

  @override
  String get lessonDoneBanner => 'اكتمل الدرس. يمكنك إعادة أي مرحلة للمراجعة.';

  @override
  String get lessonNext => 'الدرس التالي';

  @override
  String get lessonNextTomorrow =>
      'أكملت درسين جديدين اليوم. الدرس التالي يُفتح غداً، وحتى ذلك الحين راجع كلماتك.';

  @override
  String get quizAfterGrammar => 'يُفتح بعد النجاح في اختبار القواعد';

  @override
  String get quizPassed => 'ناجح';

  @override
  String quizPassedBest(int percent) {
    return 'ناجح · أحسن نتيجة $percent%';
  }

  @override
  String attemptsLeft(int left, int total) {
    return 'المحاولات المتبقية: $left من $total';
  }

  @override
  String quizSupportFirst(int left, int total) {
    return 'المحاولات المتبقية: $left من $total · أكمل تمارين الدعم أولاً';
  }

  @override
  String get quizAfterGrammarStudy => 'يُفتح بعد الشرح والتمارين';

  @override
  String get quizAfterVocabularyStudy => 'يُفتح بعد كلمات الدرس وتمارينها';

  @override
  String quizInfo(String questions, int percent, int left, int total) {
    return '$questions · النجاح بـ $percent% · المحاولات المتبقية: $left من $total';
  }

  @override
  String get lessonPartGrammar => '1. القواعد';

  @override
  String lessonPartVocabulary(String words) {
    return '2. المفردات ($words)';
  }

  @override
  String restudyGrammar(String attempts) {
    return 'استنفدت المحاولات الثلاث. أعد الشرح والتمارين لتحصل على $attempts جديدة.';
  }

  @override
  String restudyVocabulary(String attempts) {
    return 'استنفدت المحاولات الثلاث. أعد كلمات الدرس لتحصل على $attempts جديدة.';
  }

  @override
  String get stageGrammarStudy => 'الشرح والتمارين';

  @override
  String get stageVocabularyStudy => 'كلمات الدرس وتمارينها';

  @override
  String stageGrammarStudyInfo(String exercises) {
    return 'شرح وأمثلة، ثم $exercises مع التفسير بعد كل إجابة';
  }

  @override
  String get stageVocabularyStudyInfo =>
      'الكلمات بالصوت والمثال، ثم تمارين مع التفسير';

  @override
  String get wordMatchTitle => 'اربط الكلمات';

  @override
  String get wordMatchInfo => 'تمرين إضافي بلا نتيجة';

  @override
  String get wordMatchPrompt => 'اربط كل كلمة بمعناها';

  @override
  String wordMatchRound(int round, int total) {
    return 'الجولة $round من $total';
  }

  @override
  String wordMatchDone(String words) {
    return 'أحسنت! ربطت $words بمعانيها.';
  }

  @override
  String get wordMatchAgain => 'العب مرة أخرى';

  @override
  String get stageSupport => 'تمارين الدعم';

  @override
  String get stageSupportInfo => 'على ما أخطأت فيه، قبل المحاولة التالية';

  @override
  String get grammarQuiz => 'اختبار القواعد';

  @override
  String get vocabularyQuiz => 'اختبار المفردات';

  @override
  String get close => 'إغلاق';

  @override
  String quizHeader(String title, int number, int total) {
    return '$title · سؤال $number من $total';
  }

  @override
  String get quizStart => 'ابدأ الاختبار';

  @override
  String quizIntro(String questions, int percent, int needed, int total) {
    return '$questions بدون تفسير أثناء الاختبار.\nتحتاج إلى $percent% على الأقل ($needed من $total).';
  }

  @override
  String get backToLesson => 'رجوع إلى الدرس';

  @override
  String get quizLessonDone => 'أحسنت! اكتمل الدرس.';

  @override
  String get quizGrammarPassed =>
      'أحسنت! نجحت في القواعد. انتقل الآن إلى مفردات الدرس.';

  @override
  String get quizVocabularyPassed => 'أحسنت! نجحت في المفردات.';

  @override
  String quizFailedSupport(int percent, int left, String attempts) {
    return 'تحتاج إلى $percent% على الأقل. بقيت لك $left من $attempts. قبل المحاولة التالية، أكمل تمارين الدعم على ما أخطأت فيه.';
  }

  @override
  String quizRestudyGrammar(String attempts) {
    return 'استنفدت المحاولات الثلاث. أعد الشرح والتمارين، وستحصل على $attempts جديدة.';
  }

  @override
  String quizRestudyVocabulary(String attempts) {
    return 'استنفدت المحاولات الثلاث. أعد كلمات الدرس وتمارينها، وستحصل على $attempts جديدة.';
  }

  @override
  String get quizRedoLesson => 'أعد الدرس';

  @override
  String get quizRedoWords => 'أعد كلمات الدرس';

  @override
  String get result => 'النتيجة';

  @override
  String correctOf(String correct, int total) {
    return '$correct من $total';
  }

  @override
  String get quizDailyLimit =>
      'أكملت درسين جديدين اليوم، وهو الحدّ اليومي. الدرس التالي يُفتح غداً.';

  @override
  String exerciseOf(int number, int total) {
    return 'تمرين · $number من $total';
  }

  @override
  String get studyFinishGrammar => 'انتهيت من الشرح والتمارين';

  @override
  String get studyFinishVocabulary => 'انتهيت من كلمات الدرس';

  @override
  String get supportIntroGrammar =>
      'قبل المحاولة التالية، تدرّب على النقاط التي أخطأت فيها. بعد كل إجابة ستجد شرح القاعدة.';

  @override
  String get supportIntroVocabulary =>
      'قبل المحاولة التالية، تدرّب على الكلمات التي أخطأت فيها. بعد كل إجابة ستجد المعنى والقاعدة.';

  @override
  String supportOf(int number, int total) {
    return 'دعم · $number من $total';
  }

  @override
  String get supportFinish => 'انتهيت من تمارين الدعم';

  @override
  String explanationOf(int number, int total) {
    return 'الشرح · $number من $total';
  }

  @override
  String get examples => 'أمثلة';

  @override
  String get startExercises => 'ابدأ التمارين';

  @override
  String lessonWords(String words) {
    return 'كلمات الدرس · $words';
  }

  @override
  String get start => 'ابدأ';

  @override
  String get examplesIntro => 'اقرأ كل جملة بالألمانية، ثم انظر إلى ترجمتها.';

  @override
  String get wordsIntro =>
      'استمع إلى كل كلمة واقرأ معناها ومثالها. احفظ الأسماء مع أداتها وجمعها.';

  @override
  String wordPlural(String plural) {
    return 'الجمع: $plural';
  }

  @override
  String get wordNoPlural => 'لا يُجمع عادةً';

  @override
  String get pronunciationPractice => 'تدرّب على النطق';

  @override
  String pronunciationHint(String hint) {
    return 'النطق: $hint';
  }

  @override
  String get check => 'تحقّق';

  @override
  String get typeHere => 'اكتب هنا';

  @override
  String umlautHint(String letters, String replacements) {
    return 'يمكنك كتابة $letters هكذا: $replacements';
  }

  @override
  String get fillBlankPrompt => 'أكمل الفراغ:';

  @override
  String get wordOrderPrompt => 'رتّب الكلمات لتكوين الجملة:';

  @override
  String get answerCorrect => 'إجابة صحيحة، أحسنت!';

  @override
  String get answerWrong => 'إجابة خاطئة';

  @override
  String get yourAnswer => 'إجابتك:';

  @override
  String get correctAnswer => 'الإجابة الصحيحة:';

  @override
  String get why => 'لماذا؟';

  @override
  String get rule => 'القاعدة';

  @override
  String get proceed => 'متابعة';

  @override
  String get dailyReview => 'المراجعة اليومية';

  @override
  String cardOf(int number, int total) {
    return 'بطاقة $number من $total';
  }

  @override
  String get flipCard => 'اقلب البطاقة';

  @override
  String get forgot => 'لم أتذكّر';

  @override
  String get remembered => 'تذكّرت';

  @override
  String get reviewHint => 'تذكّر المعنى، ثم اقلب البطاقة.';

  @override
  String get reviewFinished => 'انتهت المراجعة';

  @override
  String get reviewNoCards => 'لا بطاقات للمراجعة اليوم.';

  @override
  String reviewSummary(int remembered, String words) {
    return 'تذكّرت $remembered من $words.';
  }

  @override
  String reviewMastered(int mastered) {
    return 'مجموع الكلمات المحفوظة: $mastered. الكلمات التي نسيتها تعود غداً، والتي تذكّرتها تعود بعد مدة أطول.';
  }

  @override
  String vocabularyTitle(String level) {
    return 'مفردات $level';
  }

  @override
  String vocabularyMastered(int mastered, String words) {
    return 'حفظت $mastered من $words';
  }

  @override
  String vocabularyLearned(String words) {
    return 'تعلّمت $words في الدروس. الكلمة تُحسب محفوظة بعد أن تتذكّرها في المراجعة ثلاث مرات متتالية.';
  }

  @override
  String get noReviewToday => 'لا مراجعة اليوم';

  @override
  String dailyReviewCards(String cards) {
    return 'المراجعة اليومية · $cards';
  }

  @override
  String get notStudiedYet => 'لم تُدرس بعد';

  @override
  String get mastered => 'محفوظة';

  @override
  String get pronunciationListenOnly =>
      'يمكنك الآن الاستماع إلى الكلمة وتكرارها بصوتك.';

  @override
  String get pronunciationStepWord => '١. استمع إلى الكلمة ثم انطقها.';

  @override
  String get pronunciationStepSentence => '٢. استمع إلى جملة المثال ثم انطقها.';

  @override
  String get pronunciationNothingHeard =>
      'لم أسمع شيئاً. اقترب من الميكروفون وحاول مرّة أخرى.';

  @override
  String pronunciationExcellent(int percent) {
    return 'ممتاز! النطق $percent%.';
  }

  @override
  String pronunciationScore(int percent) {
    return 'النطق $percent%. الكلمات الحمراء خاطئة، والمشطوبة لم تُسمع.';
  }

  @override
  String pronunciationHeard(String heard) {
    return 'سمعتُ: $heard';
  }

  @override
  String get pronunciationSpeak => 'انطق';

  @override
  String get pronunciationAgain => 'أعد';

  @override
  String get pronunciationToSentence => 'إلى الجملة';

  @override
  String pronunciationSummary(int word, int sentence) {
    return 'نطق الكلمة: $word% · نطق الجملة: $sentence%';
  }

  @override
  String get pronunciationAllGood => 'نطق ممتاز!';

  @override
  String get pronunciationTryAgain =>
      'استمع مرّة أخرى وكرّر بصوت واضح حتى تتحسّن النتيجة.';

  @override
  String get pronunciationRestart => 'من جديد';

  @override
  String get devModeTitle => 'وضع المطوّر';

  @override
  String get devModeSubtitle =>
      'يتجاوز حدّ الدرسين في اليوم ويفتح كل الامتحانات التدريبية.';

  @override
  String devCompleteTitle(String level) {
    return 'إكمال كل دروس $level';
  }

  @override
  String get devCompleteSubtitle =>
      'يظهر في نسخة debug فقط، ويُحفظ كتقدّم عادي.';

  @override
  String get devComplete => 'إكمال';

  @override
  String get devPreviewTitle => 'جرّب البداية كطالب جديد';

  @override
  String get devPreviewSubtitle =>
      'كل شاشات البداية من أوّلها. لا يتغيّر تقدّمك ولا حسابك.';

  @override
  String get devPreviewStart => 'جرّب';

  @override
  String get devPreviewNote => 'تجربة: لا يُحفظ ولا يُرسل شيء';

  @override
  String get devPreviewExit => 'خروج';

  @override
  String get devComebackTitle => 'تجربة اختبار العودة';

  @override
  String get devComebackSubtitle =>
      'كأنّك غبت 7 أيام أو 30 يوماً. لا يُحفظ شيء.';

  @override
  String weekOf(int week, int total) {
    return 'الأسبوع $week من $total';
  }

  @override
  String weekOver(int week, String weeks) {
    return 'الأسبوع $week · المدة المقترحة $weeks';
  }

  @override
  String get dailyLimit => 'درسان جديدان في اليوم على الأكثر';

  @override
  String dailyLimitDone(int done) {
    return 'درسان جديدان في اليوم على الأكثر · أكملت اليوم $done';
  }

  @override
  String dailyReviewColon(String cards) {
    return 'المراجعة اليومية: $cards';
  }

  @override
  String readingsPassed(int passed, String texts) {
    return 'نجحت في $passed من $texts';
  }

  @override
  String readingNext(String title) {
    return 'النص التالي: $title';
  }

  @override
  String get readingsAfterLessons => 'تُفتح النصوص بعد إكمال الدروس';

  @override
  String get readingNoneNew => 'لا نص جديد الآن';

  @override
  String levelUnlocksAfter(String level) {
    return 'يُفتح بعد النجاح في الامتحانات الشاملة لمستوى $level';
  }

  @override
  String get levelExamsTitle => 'الامتحانات الشاملة';

  @override
  String get levelPassed => 'المستوى ناجح';

  @override
  String levelExamsLocked(int done, int total) {
    return 'مقفلة · أكمل الدروس كلها أولاً ($done/$total)';
  }

  @override
  String levelExamsRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
    String attempts,
  ) {
    return 'الامتحان ينجح بـ $examPercent% في المجموع و$sectionPercent% في كل قسم. المستوى ينجح بالنجاح في كل الامتحانات ومعدّل $averagePercent% على الأقل. لكل امتحان $attempts.';
  }

  @override
  String get examsPassedLabel => 'نجحت في';

  @override
  String get averageLabel => 'المعدّل';

  @override
  String get attemptsLeftLabel => 'المحاولات المتبقية';

  @override
  String get examPassedEarlierVersion => 'ناجح (في نسخة سابقة من التطبيق)';

  @override
  String reviewFirst(String lessons) {
    return 'راجع أولاً: $lessons';
  }

  @override
  String examReady(int left, int total) {
    return 'جاهز · المحاولات المتبقية $left من $total';
  }

  @override
  String examLastAttempt(int percent, int left, int total) {
    return 'آخر محاولة $percent% · المحاولات المتبقية $left من $total';
  }

  @override
  String get lessonReviewNeeded => 'مراجعة مطلوبة للامتحان الشامل';

  @override
  String get lessonCompleted => 'مكتمل';

  @override
  String lessonCompletedScore(int percent) {
    return 'مكتمل · $percent%';
  }

  @override
  String get lessonAvailable => 'متاح';

  @override
  String get lessonTomorrow => 'يُفتح غداً · درسان جديدان في اليوم';

  @override
  String get lessonLocked => 'مقفل · أكمل الدرس السابق';

  @override
  String readingTitle(String level) {
    return 'القراءة $level';
  }

  @override
  String readingIntro(int quizPercent, int aloudPercent) {
    return 'استمع إلى النص واقرأه، ثم أجب عن أسئلة الفهم ($quizPercent% للنجاح)، ثم اقرأه بصوتك ($aloudPercent% للنجاح). يُفتح نص جديد كل يوم، بعد إكمال الدرس الذي يسبقه.';
  }

  @override
  String readingAfterLesson(int number) {
    return 'يُفتح بعد الدرس $number';
  }

  @override
  String get readAloudSkipped => 'القراءة بالصوت: تُجووزت';

  @override
  String readAloudPercent(int percent) {
    return 'القراءة بالصوت: $percent%';
  }

  @override
  String readingStatus(int quizPercent, String aloud) {
    return 'الفهم: $quizPercent% · $aloud';
  }

  @override
  String get readingListenRead => 'استمع واقرأ';

  @override
  String get readingToQuiz => 'إلى أسئلة الفهم';

  @override
  String get readingToAloud => 'إلى القراءة بصوتك';

  @override
  String get tryAgain => 'أعد المحاولة';

  @override
  String get readingQuestions => 'أسئلة الفهم';

  @override
  String get readingText => 'النص';

  @override
  String readingAloudHint(int percent) {
    return 'بعد أسئلة الفهم تقرأ النص بصوتك. تصل إلى هذه الخطوة عندما تحصل على $percent% على الأقل.';
  }

  @override
  String readingQuizPassed(int percent) {
    return 'أحسنت! أجبت عن $percent% من الأسئلة إجابة صحيحة.';
  }

  @override
  String readingQuizFailed(int percent, int needed) {
    return 'نتيجتك $percent%، وتحتاج إلى $needed% على الأقل. اقرأ النص مرّة أخرى ثم أعد المحاولة.';
  }

  @override
  String get readingSkipAloud => 'تجاوز القراءة بالصوت';

  @override
  String get readingSkipNote =>
      'إذا تجاوزت هذه الخطوة، يُحسب النص بنتيجة أسئلة الفهم.';

  @override
  String get readingAloudTitle => 'اقرأ بصوتك';

  @override
  String get stop => 'توقّف';

  @override
  String get readingStart => 'ابدأ القراءة';

  @override
  String get finish => 'إنهاء';

  @override
  String get readingAgain => 'أعد القراءة';

  @override
  String readingRetryWords(String words) {
    return 'قبل النتيجة: هذه الكلمات لم تُسمع في بداية الجملة لأنّ الميكروفون كان يبدأ من جديد. أعد قراءتها: $words';
  }

  @override
  String readingSentenceFailed(int number, int percent, int needed) {
    return 'لم تنجح الجملة $number: قرأت $percent% من كلماتها قراءة صحيحة، وتحتاج إلى $needed%. أعد قراءتها من أوّلها، أو تخطَّها فتُحسب خاطئة.';
  }

  @override
  String get readingSentenceWrong =>
      'لم تقرأ الجملة قراءة صحيحة. حاول مرّة أخرى.';

  @override
  String readingPaused(String word) {
    return 'توقّف التسجيل قبل نهاية النص. تابع القراءة من كلمة $word.';
  }

  @override
  String get readingListening =>
      'أستمع إليك… اقرأ الجملة المظلّلة بصوت واضح. عندما تقرؤها قراءة صحيحة ننتقل إلى الجملة التالية.';

  @override
  String readingInstructions(String button, int percent) {
    return 'اضغط «$button» واقرأ النص جملةً جملةً بصوت واضح. تحتاج إلى $percent% من الكلمات صحيحة.';
  }

  @override
  String sentenceOf(int number, int total) {
    return 'الجملة $number من $total';
  }

  @override
  String get readingSkipSentence => 'تخطَّ الجملة';

  @override
  String readingAloudPassed(int percent) {
    return 'ممتاز! قرأت $percent% من الكلمات قراءة صحيحة.';
  }

  @override
  String readingAloudFailed(int percent, int needed) {
    return 'قرأت $percent% من الكلمات قراءة صحيحة، وتحتاج إلى $needed%. الكلمات الملوّنة بالأحمر خاطئة، والمشطوبة لم تُسمع.';
  }

  @override
  String get mistakes => 'الأخطاء';

  @override
  String get notHeard => 'لم تُسمع';

  @override
  String get readingBackToTexts => 'العودة إلى النصوص';

  @override
  String get readingPassed => 'نجحت في هذا النص!';

  @override
  String get readingNotPassed => 'لم تنجح في هذا النص بعد.';

  @override
  String readingQuizPercent(int percent) {
    return 'أسئلة الفهم: $percent%';
  }

  @override
  String get trueOrFalse => 'صحيح أم خطأ؟';

  @override
  String get readingSpeakInDialog => 'تكلّم في نافذة Google';

  @override
  String get readingNow => 'اقرأ الآن';

  @override
  String get readingWait => 'انتظر…';

  @override
  String get explainMistakesTitle => 'شرح الأخطاء';

  @override
  String get explainMistakes => 'اشرح أخطائي';

  @override
  String get sectionGrammar => 'القواعد والمفردات';

  @override
  String get sectionListening => 'الاستماع';

  @override
  String get sectionReading => 'القراءة';

  @override
  String get sectionWriting => 'الكتابة';

  @override
  String get sectionSpeaking => 'المحادثة';

  @override
  String levelExamTitle(int number, String level) {
    return 'الامتحان الشامل $number لمستوى $level';
  }

  @override
  String practiceExamTitle(String format, int number) {
    return 'امتحان تدريبي على شكل $format – رقم $number';
  }

  @override
  String get guidanceExcellent => 'متفوّق';

  @override
  String get guidancePassed => 'ناجح';

  @override
  String get guidanceAcceptable => 'مقبول';

  @override
  String get guidanceFailed => 'غير ناجح';

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes و$seconds';
  }

  @override
  String get trueLabel => 'صحيح';

  @override
  String get falseLabel => 'خطأ';

  @override
  String get playing => 'جارٍ التشغيل…';

  @override
  String get playedTwice => 'استمعت إليه مرتين';

  @override
  String playsLeft(int left) {
    return 'المتبقي: $left';
  }

  @override
  String writingWordCount(int count, String target) {
    return 'عدد الكلمات: $count (المطلوب نحو $target)';
  }

  @override
  String get examsDisclaimer =>
      'تدريبات أصلية على شكل امتحانات اللغة المعروفة. ليست امتحانات رسمية، ولا ترتبط بأي جهة تنظّم الامتحانات.';

  @override
  String get devModeExamsSubtitle =>
      'يفتح كل الامتحانات ويتجاوز حدّ الدرسين في اليوم. يظهر في نسخة debug فقط، ولا يُحفظ.';

  @override
  String examsPassedOf(int passed, int total) {
    return 'نجحت في $passed من $total';
  }

  @override
  String practiceExamsLocked(String level) {
    return 'تُفتح بعد النجاح في الامتحان الشامل لمستوى $level في «تعلّم».';
  }

  @override
  String get examHonestyNote =>
      'لا تستعن بمترجم أو بأيّ أداة خارجية: في الامتحان الرسمي ستكون وحدك، والاستعانة بها هنا تخفي عنك نقاط ضعفك وتضرّك يوم الامتحان.';

  @override
  String get examLeftTitle => 'خرجت من التطبيق أثناء القسم';

  @override
  String get examLeftMessage =>
      'لا تخرج من التطبيق أثناء الامتحان. إذا خرجت مرّة أخرى، يُسلَّم القسم تلقائياً بالإجابات التي أعطيتها.';

  @override
  String get examSubmittedTitle => 'تم تسليم القسم';

  @override
  String get examSubmittedMessage =>
      'خرجت من التطبيق مرّة ثانية، فسُلِّم القسم تلقائياً.';

  @override
  String get ok => 'حسناً';

  @override
  String get examFinishSectionQuestion => 'إنهاء القسم؟';

  @override
  String examUnanswered(int count) {
    return 'لم تُجب عن $count من الأسئلة. لن تستطيع الرجوع إلى هذا القسم بعد إنهائه.';
  }

  @override
  String get examFinishSection => 'إنهاء القسم';

  @override
  String get examTimeUp => 'انتهى وقت القسم، وتم تسليمه تلقائياً.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get examExitQuestion => 'الخروج من التدريب؟';

  @override
  String get examExitMessage => 'ستفقد إجاباتك في هذه المحاولة.';

  @override
  String get exit => 'خروج';

  @override
  String get examRuleTime =>
      'لكل قسم وقت محدّد، وعند انتهائه يُسلَّم القسم تلقائياً.';

  @override
  String get examRuleLeave =>
      'لا تخرج من التطبيق أثناء القسم: في المرّة الأولى يظهر لك تنبيه، وفي المرّة الثانية يُسلَّم القسم تلقائياً.';

  @override
  String get examRuleShuffle => 'ترتيب الأسئلة والخيارات يتغيّر في كل محاولة.';

  @override
  String get examRuleListening => 'في الاستماع يمكنك تشغيل كل تسجيل مرتين فقط.';

  @override
  String examRulePassExam(int examPercent, int sectionPercent) {
    return 'تنجح في هذا الامتحان إذا حصلت على $examPercent% على الأقل في المجموع و$sectionPercent% على الأقل في كل قسم.';
  }

  @override
  String examRulePassLevel(int percent) {
    return 'تنجح في المستوى إذا نجحت في كل الامتحانات الشاملة بمعدّل $percent% على الأقل. عندها يُفتح المستوى التالي في «تعلّم» و«امتحانات».';
  }

  @override
  String examRuleAttempts(String attempts, String attemptsOblique) {
    return 'لكل امتحان $attempts. بعد $attempts غير ناجحة تعود إلى الدروس التي أخطأت فيها، ثم تحصل على $attemptsOblique جديدة.';
  }

  @override
  String examRulePassPractice(int percent) {
    return 'تنجح إذا حصلت على $percent% على الأقل في كل قسم يُصحَّح.';
  }

  @override
  String get examRuleWriting =>
      'الكتابة تُحفظ على هاتفك ولا تُصحَّح آلياً. بعد الامتحان ترى إجابة نموذجية.';

  @override
  String get levelExamHeader => 'امتحان المستوى';

  @override
  String get practiceHeader => 'تدريب غير رسمي';

  @override
  String get practiceStart => 'ابدأ التدريب';

  @override
  String get levelExamDescription =>
      'يقيس هذا الامتحان ما تعلّمته في دروس المستوى كلها.';

  @override
  String get practiceDescription =>
      'تدريب أصلي على شكل الامتحان وتوزيع أقسامه. ليس امتحاناً رسمياً، ولا يرتبط بأي جهة تنظّم الامتحانات.';

  @override
  String examLastResult(int percent, String status) {
    return 'آخر نتيجة لك: $percent% · $status';
  }

  @override
  String sectionOf(int number, int total) {
    return 'القسم $number من $total';
  }

  @override
  String get showResult => 'عرض النتيجة';

  @override
  String get nextSection => 'القسم التالي';

  @override
  String get startSection => 'ابدأ القسم';

  @override
  String sectionInfo(String duration, String count) {
    return '$duration · $count';
  }

  @override
  String writingSectionInfo(String duration, String tasks) {
    return '$duration · $tasks · بدون تصحيح';
  }

  @override
  String listeningIntro(String button, String times) {
    return 'اضغط «$button» لتسمع التسجيل بصوت ألماني. يمكنك سماع كل تسجيل $times فقط.';
  }

  @override
  String get noGermanVoice =>
      'لم نجد صوتاً ألمانياً على هاتفك. ثبّت اللغة الألمانية من إعدادات «تحويل النص إلى كلام» في الهاتف ثم ارجع.';

  @override
  String get writingIntro =>
      'اكتب بالألمانية. يُحفظ نصّك على هاتفك، وبعد الامتحان تقارنه بإجابة نموذجية.';

  @override
  String sectionHeader(String section, int number, int total) {
    return '$section · القسم $number من $total';
  }

  @override
  String get examRetry => 'أعد الامتحان';

  @override
  String get practiceRetry => 'أعد التدريب';

  @override
  String get backToExams => 'رجوع إلى الامتحانات';

  @override
  String levelExamResultRules(
    int examPercent,
    int sectionPercent,
    int averagePercent,
  ) {
    return 'النجاح في الامتحان: $examPercent% على الأقل في المجموع و$sectionPercent% على الأقل في كل قسم. النجاح في المستوى: النجاح في كل الامتحانات الشاملة، بمعدّل $averagePercent% على الأقل.';
  }

  @override
  String get practiceUnscoredNote =>
      'الكتابة والمحادثة لا تُصحَّحان آلياً، لذلك لا تدخلان في المجموع.';

  @override
  String get savedUnscored => 'محفوظة\nبدون تصحيح';

  @override
  String get notPassedYet => 'غير ناجح بعد';

  @override
  String practicePassedNote(int percent) {
    return 'حصلت على $percent% أو أكثر في كل قسم.';
  }

  @override
  String practiceFailedNote(int percent) {
    return 'تحتاج إلى $percent% على الأقل في كل قسم للنجاح.';
  }

  @override
  String get guidanceExcellentMessage =>
      'نتيجة ممتازة! أتقنت محتوى هذا الامتحان.';

  @override
  String get guidancePassedMessage => 'أحسنت! نجحت في هذا الامتحان.';

  @override
  String guidanceAcceptableMessage(int percent) {
    return 'نجحت في هذا الامتحان، لكن نتيجتك تحت المعدّل المطلوب ($percent%). يمكنك إعادته لرفع معدّلك.';
  }

  @override
  String guidanceReviewMessage(String attempts) {
    return 'استنفدت المحاولات الثلاث. راجع هذه الدروس (الشرح والتمارين والاختبارين)، ثم تحصل على $attempts جديدة:';
  }

  @override
  String guidanceFailedMessage(
    int examPercent,
    int sectionPercent,
    int left,
    String attempts,
  ) {
    return 'تحتاج إلى $examPercent% على الأقل في المجموع و$sectionPercent% في كل قسم. بقيت لك $left من $attempts.';
  }

  @override
  String nextLevelUnlocked(String level, String next) {
    return 'نجحت في مستوى $level! فُتح مستوى $next في «تعلّم»، وفُتحت امتحاناته التدريبية في «امتحانات».';
  }

  @override
  String levelStanding(
    String level,
    int passed,
    String exams,
    int average,
    int required,
  ) {
    return 'في مستوى $level: نجحت في $passed من $exams، والمعدّل $average% (المطلوب $required%).';
  }

  @override
  String get total => 'المجموع';

  @override
  String placementNote(String level) {
    return 'تبدأ الآن من $level.';
  }

  @override
  String placementNoteWithReview(String level) {
    return 'تبدأ الآن من $level. المستويات التي قبله مفتوحة للمراجعة متى شئت.';
  }

  @override
  String get placementAppBar => 'تحديد المستوى';

  @override
  String get placementTitle => 'اختبار تحديد المستوى';

  @override
  String get placementStart => 'ابدأ الاختبار';

  @override
  String get placementRetake => 'أعد الاختبار';

  @override
  String placementIntro(String questions) {
    return 'هل تعرف شيئاً من الألمانية؟ أجب عن $questions في القواعد والمفردات والقراءة والاستماع (نحو 20 دقيقة).';
  }

  @override
  String placementAdaptive(String level) {
    return 'يبدأ الاختبار من مستوى $level: إذا أجبت إجابة صحيحة صارت الأسئلة أصعب، وإذا أخطأت صارت أسهل. لا تظهر الإجابات الصحيحة أثناء الاختبار.';
  }

  @override
  String placementOutcome(String days) {
    return 'في النهاية تعرف مستواك وتبدأ منه. المستويات التي قبله تبقى مفتوحة للمراجعة، لكن دروسها لا تُحسب مكتملة. يمكنك إعادة الاختبار مرّة كل $days.';
  }

  @override
  String get placementBeginner => 'أنا مبتدئ تماماً';

  @override
  String get placementHonesty =>
      'أجب وحدك ومن غير مساعدة، حتى يكون المستوى مناسباً لك.';

  @override
  String get comebackTitle => 'أهلاً بعودتك!';

  @override
  String get comebackName => 'اختبار العودة';

  @override
  String comebackIntro(String days, String questions, String level) {
    return 'مرّ $days على آخر نشاط لك. قبل أن تتابع، أجب عن $questions من الدروس التي أكملتها في المستوى $level، لنرى ما تتذكّره.';
  }

  @override
  String comebackRule(int percent) {
    return 'إذا حصلت على $percent% أو أكثر، تتابع من حيث توقّفت. وإذا كانت نتيجتك أقلّ، تراجع آخر الدروس الضعيفة أولاً.';
  }

  @override
  String comebackRuleLower(int percent, String level) {
    return 'وإذا كانت أقلّ من $percent%، ترجع إلى المستوى $level.';
  }

  @override
  String get comebackSafe =>
      'دروسك المكتملة ونقاطك تبقى محفوظة مهما كانت النتيجة.';

  @override
  String comebackPassed(int percent) {
    return 'أحسنت! نتيجتك $percent%. تابع من حيث توقّفت.';
  }

  @override
  String comebackReview(int percent) {
    return 'نتيجتك $percent%. راجع هذه الدروس أولاً، ثم تابع:';
  }

  @override
  String comebackLowered(int percent, String level) {
    return 'نتيجتك $percent%. ترجع الآن إلى المستوى $level لتثبّت الأساس.';
  }

  @override
  String comebackReopenReview(String level) {
    return 'يُفتح المستوى $level من جديد بعد مراجعة هذه الدروس:';
  }

  @override
  String comebackReopenExams(String next, String level) {
    return 'يُفتح المستوى $next من جديد عندما تنجح في امتحانات المستوى $level، أو إذا وضعك فيه اختبار تحديد المستوى.';
  }

  @override
  String get comebackPreview => 'تجربة فقط: النتيجة لا تُحفظ.';

  @override
  String placementQuestionHeader(int number, int total, String skill) {
    return 'السؤال $number من $total · $skill';
  }

  @override
  String placementPlaysLeft(int left) {
    return 'يمكنك الاستماع مرّتين ($left متبقية).';
  }

  @override
  String get placementStartLearning => 'ابدأ التعلّم';

  @override
  String placementYourLevel(String level) {
    return 'مستواك $level';
  }

  @override
  String placementPercent(int percent) {
    return 'أجبت إجابة صحيحة عن $percent% من الأسئلة.';
  }

  @override
  String get placementOfferTitle => 'هل تعرف شيئاً من الألمانية؟';

  @override
  String get placementOfferBody =>
      'اختبار تحديد المستوى يقترح عليك المستوى المناسب لتبدأ منه.';

  @override
  String placementStartFrom(String level) {
    return 'أبدأ من $level';
  }

  @override
  String get placementNotTaken => 'لم تجرّب الاختبار بعد.';

  @override
  String placementLastResult(String level, int percent, String date) {
    return 'آخر نتيجة: $level ($percent%) في $date';
  }

  @override
  String placementRetakeFrom(String date) {
    return 'يمكنك إعادة الاختبار ابتداءً من $date.';
  }

  @override
  String get contentNotTranslated =>
      'هذا الجزء لم يُترجم بعد إلى لغة الشرح التي اخترتها. يمكنك متابعته بالعربية من «حسابي».';

  @override
  String get inTranslation => 'قيد الترجمة إلى لغتك';

  @override
  String get articleGenderDer => 'اسم مذكّر';

  @override
  String get articleGenderDie => 'اسم مؤنّث';

  @override
  String get articleGenderDas => 'اسم محايد';

  @override
  String get vocabMeaningPrompt => 'ما معنى هذه الكلمة؟';

  @override
  String vocabTranslatePrompt(String meaning) {
    return 'كيف تقول «$meaning» بالألمانية؟';
  }

  @override
  String get vocabArticlePrompt => 'ما أداة هذا الاسم؟';

  @override
  String get vocabPluralPrompt => 'ما جمع هذا الاسم؟';

  @override
  String vocabTypeNounPrompt(String meaning) {
    return 'اكتب بالألمانية (بدون الأداة): «$meaning»';
  }

  @override
  String vocabTypePrompt(String meaning) {
    return 'اكتب بالألمانية: «$meaning»';
  }

  @override
  String get vocabListeningPrompt => 'استمع، ثم اختر ما سمعته:';

  @override
  String vocabExample(String example, String translation) {
    return 'مثال: [[$example]] — $translation';
  }

  @override
  String vocabMeans(String word, String meaning) {
    return '[[$word]] تعني «$meaning».';
  }

  @override
  String vocabArticleExplanation(
    String word,
    String gender,
    String article,
    String display,
  ) {
    return '[[$word]] $gender، لذلك أداته [[$article]]: [[$display]]. احفظ كل اسم مع أداته، لأن الجنس في الألمانية لا يُعرف دائماً من المعنى.';
  }

  @override
  String vocabPluralExplanation(String display, String plural) {
    return 'جمع [[$display]] هو [[$plural]]. أداة الجمع دائماً [[die]]، أما نهاية الجمع فتختلف من اسم لآخر، لذلك تُحفظ مع الاسم.';
  }

  @override
  String vocabTypingNounExplanation(String word, String display) {
    return 'تُكتب [[$word]] بحرف كبير في أولها، لأن كل الأسماء في الألمانية تبدأ بحرف كبير. ومع أداته: [[$display]].';
  }

  @override
  String vocabTypingExplanation(String word, String meaning) {
    return 'تُكتب [[$word]] وتعني «$meaning».';
  }

  @override
  String get placementChooseMeaning => 'اختر المعنى الصحيح.';

  @override
  String get accountTitle => 'الحساب';

  @override
  String get accountOptional =>
      'الحساب اختياري. تقدّمك محفوظ على هذا الهاتف دائماً، والحساب يحفظ نسخة منه لتجدها على هاتف آخر.';

  @override
  String get accountSignInOrUp => 'الدخول أو إنشاء حساب';

  @override
  String get accountManage => 'إدارة الحساب';

  @override
  String get accountSignIn => 'الدخول';

  @override
  String get accountRegister => 'إنشاء حساب';

  @override
  String get accountEmail => 'البريد الإلكتروني';

  @override
  String get accountPassword => 'كلمة السر';

  @override
  String get accountPasswordHint => '8 أحرف على الأقل.';

  @override
  String get accountShowPassword => 'إظهار كلمة السر';

  @override
  String get accountHidePassword => 'إخفاء كلمة السر';

  @override
  String get accountForgot => 'نسيت كلمة السر؟';

  @override
  String get accountHaveOne => 'عندي حساب: الدخول';

  @override
  String get accountHaveNone => 'ليس عندي حساب: إنشاء حساب';

  @override
  String get accountGoogle => 'المتابعة بحساب Google';

  @override
  String get accountPrivacy =>
      'نستعمل بريدك للدخول إلى حسابك واستعادة كلمة السر، ونحفظ تقدّمك في حسابك. بعد تأكيد بريدك تظهر نقاطك في ترتيب الأسبوع برقم مثل «طالب 4821» من غير اسمك، ويمكنك إيقاف ذلك. يمكنك حذف الحساب وما فيه من هنا في أي وقت.';

  @override
  String get accountFillBoth => 'اكتب البريد الإلكتروني وكلمة السر.';

  @override
  String get accountEmailFirst =>
      'اكتب بريدك الإلكتروني أولاً، ثم اضغط «نسيت كلمة السر؟».';

  @override
  String get accountResetSent =>
      'إذا كان لهذا البريد حساب، فستصلك رسالة لتغيير كلمة السر. ابحث أيضاً في البريد غير المرغوب فيه.';

  @override
  String get accountSignedInAs => 'أنت داخل بحساب';

  @override
  String get accountVerifyNote =>
      'أرسلنا رسالة إلى بريدك. افتح الرابط الذي فيها لتأكيد البريد، ثم ارجع إلى هنا.';

  @override
  String get accountVerifyDone => 'أكّدت بريدي';

  @override
  String get accountVerifyResend => 'إعادة إرسال الرسالة';

  @override
  String get accountVerifySent => 'أُرسلت الرسالة.';

  @override
  String get accountNotVerifiedYet =>
      'لم يُؤكَّد البريد بعد. افتح الرابط في الرسالة ثم حاول مرّة أخرى.';

  @override
  String get accountSignOut => 'الخروج من الحساب';

  @override
  String get accountDelete => 'حذف الحساب';

  @override
  String get accountDeleteTitle => 'حذف الحساب نهائياً؟';

  @override
  String get accountDeleteBody =>
      'يُحذف من الخادم حسابك وبريدك والتقدّم المحفوظ فيه وخانتك في الترتيب ورقمك في المعارك، ولا يمكن التراجع. تقدّمك على هذا الهاتف يبقى كما هو.';

  @override
  String get accountDeleteGoogle => 'سيطلب منك Google اختيار حسابك للتأكيد.';

  @override
  String get accountDeleted => 'حُذف حسابك. تقدّمك باقٍ على هذا الهاتف.';

  @override
  String get authInvalidEmail => 'البريد الإلكتروني غير صحيح.';

  @override
  String get authWrongCredentials =>
      'البريد الإلكتروني أو كلمة السر غير صحيحة.';

  @override
  String get authEmailInUse =>
      'يوجد حساب بهذا البريد. ادخل إليه أو استعد كلمة السر.';

  @override
  String get authWeakPassword => 'كلمة السر ضعيفة: اختر 8 أحرف على الأقل.';

  @override
  String get authTooManyRequests =>
      'محاولات كثيرة. انتظر قليلاً ثم حاول مرّة أخرى.';

  @override
  String get authNetwork =>
      'لا يوجد اتصال بالإنترنت. تقدّمك محفوظ على الهاتف؛ حاول الدخول لاحقاً.';

  @override
  String get authDisabled => 'هذا الحساب موقوف.';

  @override
  String get authGoogleUnavailable =>
      'الدخول بحساب Google غير متاح الآن. جرّب البريد وكلمة السر.';

  @override
  String get authOtherAccount =>
      'اخترت حساباً آخر. اختر الحساب نفسه الذي دخلت به.';

  @override
  String get authUnknown => 'حدث خطأ. حاول مرّة أخرى.';

  @override
  String get syncTitle => 'حفظ التقدّم في الحساب';

  @override
  String get syncSaving => 'جارٍ حفظ تقدّمك في حسابك…';

  @override
  String get syncSaved => 'تقدّمك محفوظ في حسابك.';

  @override
  String get syncWaiting =>
      'لا يوجد اتصال. تقدّمك محفوظ على الهاتف، وسنحفظه في حسابك عندما يعود الاتصال.';

  @override
  String get syncFailed =>
      'تعذّر الحفظ في حسابك. تقدّمك محفوظ على الهاتف، وسنحاول مرّة أخرى.';

  @override
  String get syncUpdateNeeded =>
      'تقدّمك في حسابك محفوظ من نسخة أحدث. حدّث التطبيق لمتابعة الحفظ.';

  @override
  String get syncNow => 'احفظ الآن';

  @override
  String get syncOther =>
      'التقدّم على هذا الهاتف مرتبط بحساب آخر، لذلك لم نحفظه في حسابك. ماذا تريد أن تفعل؟';

  @override
  String get syncOtherShort =>
      'التقدّم على هذا الهاتف مرتبط بحساب آخر. افتح «إدارة الحساب» للاختيار.';

  @override
  String get syncOtherAdd => 'إضافته إلى حسابي';

  @override
  String get syncOtherReplace => 'استعمال تقدّم حسابي';

  @override
  String get syncReplaceTitle => 'تعويض التقدّم على هذا الهاتف؟';

  @override
  String get syncReplaceBody =>
      'يُحذف التقدّم الموجود على هذا الهاتف، ويحلّ محلّه التقدّم المحفوظ في حسابك. ما لم يُحفظ في الحساب الآخر يضيع نهائياً.';

  @override
  String get syncReplaceConfirm => 'تعويض';

  @override
  String get syncReplaceFailed =>
      'تعذّر تحميل التقدّم من حسابك. لم يتغيّر شيء على هذا الهاتف.';

  @override
  String get accountOfferTitle => 'احفظ تقدّمك في حساب';

  @override
  String get accountOfferBody =>
      'إذا غيّرت هاتفك أو حذفت التطبيق، تجد تقدّمك في حسابك. الحساب اختياري.';

  @override
  String get accountOfferLater => 'لاحقاً';

  @override
  String get leaderboardTitle => 'ترتيب الشرف';

  @override
  String get leaderboardReset => 'يبدأ من جديد كل يوم اثنين.';

  @override
  String get leaderboardTileBody => 'أعلى 50 طالباً في نقاط XP هذا الأسبوع.';

  @override
  String get leaderboardOpen => 'عرض الترتيب';

  @override
  String get leaderboardRefresh => 'تحديث الترتيب';

  @override
  String leaderboardStudent(int number) {
    return 'طالب $number';
  }

  @override
  String get leaderboardJoin => 'ادخل لتظهر في الترتيب';

  @override
  String get leaderboardGuest =>
      'يظهر في الترتيب الطلبة الذين عندهم حساب، برقم فقط مثل «طالب 4821». بريدك لا يظهر أبداً.';

  @override
  String get leaderboardVerify => 'أكّد بريدك الإلكتروني لتظهر في الترتيب.';

  @override
  String get leaderboardMyRank => 'ترتيبك';

  @override
  String get leaderboardYou => 'أنت';

  @override
  String get leaderboardNoXp =>
      'ليس لك نقاط هذا الأسبوع بعد. أجب عن تمرين لتدخل الترتيب.';

  @override
  String get leaderboardPending =>
      'ستظهر نقاطك في الترتيب بعد حفظ تقدّمك في حسابك.';

  @override
  String get leaderboardDenied =>
      'تعذّر تسجيل نقاطك في الترتيب. تحقّق من تاريخ الهاتف ووقته.';

  @override
  String get leaderboardHiddenNote => 'أنت لا تظهر في الترتيب الآن.';

  @override
  String get leaderboardShowMe => 'إظهاري في الترتيب';

  @override
  String get leaderboardMyName => 'اسمك في الترتيب';

  @override
  String get leaderboardName => 'الاسم المستعار';

  @override
  String get leaderboardNameEdit => 'تغيير الاسم';

  @override
  String leaderboardNameHint(String name) {
    return 'من 3 إلى 20 حرفاً، ويراه كل الطلبة: لا تكتب اسمك الكامل. إذا تركته فارغاً تظهر باسم «$name».';
  }

  @override
  String get nicknameLength => 'اكتب من 3 إلى 20 حرفاً.';

  @override
  String get nicknameCharacters =>
      'استعمل الحروف والأرقام والمسافة و«-» و«_» فقط.';

  @override
  String get nicknameForbidden => 'هذا الاسم غير مقبول. اختر اسماً آخر.';

  @override
  String get leaderboardSaveFailed =>
      'تعذّر الحفظ. تحقّق من الاتصال بالإنترنت ثم حاول مرّة أخرى.';

  @override
  String get leaderboardEmpty => 'لا أحد في الترتيب هذا الأسبوع بعد. كن الأول!';

  @override
  String get leaderboardInvite =>
      'المنافسة أجمل مع الأصدقاء. ادعُ صديقاً وتنافسا هذا الأسبوع!';

  @override
  String get leaderboardOffline =>
      'لا يوجد اتصال بالإنترنت. الترتيب يحتاج إلى الاتصال.';

  @override
  String get leaderboardFailed => 'تعذّر تحميل الترتيب. حاول لاحقاً.';

  @override
  String countTopicsOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موضوع',
      many: '$count موضوعاً',
      few: '$count مواضيع',
      two: 'موضوعين',
      one: 'موضوع واحد',
      zero: '$count مواضيع',
    );
    return '$_temp0';
  }

  @override
  String get conversationName => 'المحادثة';

  @override
  String conversationTitle(String level) {
    return 'المحادثة $level';
  }

  @override
  String conversationDoneOf(int done, String topics) {
    return 'أكملت $done من $topics';
  }

  @override
  String conversationNext(String title) {
    return 'الموضوع التالي: $title';
  }

  @override
  String get conversationAllDone => 'أكملت كل المواضيع في هذا المستوى';

  @override
  String get conversationIntro =>
      'استمع إلى الحوار، ثم تدرّب على الجمل المفيدة، ثم أجب عن الأسئلة بصوتك. يُفتح موضوع جديد كل يوم.';

  @override
  String get conversationDone => 'مكتمل';

  @override
  String get conversationStepDialogue => 'الحوار';

  @override
  String get conversationStepPhrases => 'الجمل';

  @override
  String get conversationStepQuestions => 'الأسئلة';

  @override
  String get conversationDialogueHint =>
      'استمع إلى الحوار كاملاً، أو اضغط على جملة لتسمعها وحدها.';

  @override
  String get conversationPlayAll => 'استمع إلى الحوار';

  @override
  String get conversationShowTranslation => 'إظهار الترجمة';

  @override
  String get conversationToPhrases => 'إلى الجمل المفيدة';

  @override
  String get conversationToQuestions => 'إلى الأسئلة';

  @override
  String get conversationPhrasesHint =>
      'استمع إلى كل جملة، ثم اضغط على الميكروفون وانطقها.';

  @override
  String get conversationQuestionHint =>
      'أجب بصوتك بجملة كاملة. لكل طالب جوابه، والتطبيق يكتب ما سمعه ولا يصحّحه.';

  @override
  String get conversationAnswer => 'أجب بصوتك';

  @override
  String get conversationAnswerAgain => 'أجب مرّة أخرى';

  @override
  String get conversationSpeakNow => 'تكلّم الآن';

  @override
  String get conversationHeard => 'هذا ما سمعه التطبيق:';

  @override
  String get conversationNoMic =>
      'يمكنك أن تجيب بصوتك وتنتقل إلى السؤال التالي من دون الميكروفون.';

  @override
  String conversationFinished(String title) {
    return 'أحسنت! أكملت موضوع «$title».';
  }

  @override
  String conversationXp(int xp) {
    return '+$xp XP';
  }

  @override
  String get conversationBack => 'العودة إلى المواضيع';

  @override
  String get pronunciationSentenceOnly => 'استمع إلى الجملة ثم انطقها.';

  @override
  String get pronunciationListenOnlySentence =>
      'يمكنك الآن الاستماع إلى الجملة وتكرارها بصوتك.';

  @override
  String get challengeName => 'التحدّي ضدّ الوقت';

  @override
  String challengeSummary(String questions, String seconds) {
    return '$questions، $seconds لكل سؤال';
  }

  @override
  String challengeLocked(String lessons) {
    return 'يُفتح بعد إكمال $lessons من هذا المستوى';
  }

  @override
  String challengeBest(int points, int max) {
    return 'أفضل نتيجة: $points/$max';
  }

  @override
  String challengeRuleSource(String questions) {
    return '$questions من الدروس التي أكملتها.';
  }

  @override
  String challengeRuleTime(String seconds) {
    return '$seconds لكل سؤال. إذا انتهى الوقت، يأتي السؤال التالي.';
  }

  @override
  String challengeRulePoints(int count) {
    return '10 نقاط لكل إجابة صحيحة، وحتى 20 نقطة إضافية للسرعة إذا أصبت في $count على الأقل.';
  }

  @override
  String challengeRuleXp(int cap, int xp) {
    return 'تكسب من التحدّيات حتى $cap XP في اليوم. اليوم: $xp/$cap';
  }

  @override
  String get challengeStart => 'ابدأ التحدّي';

  @override
  String get challengeNewBest => 'أفضل نتيجة جديدة!';

  @override
  String challengeCorrect(int correct, int total) {
    return 'الإجابات الصحيحة: $correct/$total';
  }

  @override
  String challengeTime(String seconds) {
    return 'الوقت: $seconds';
  }

  @override
  String challengeSpeed(int points) {
    return 'نقاط السرعة: $points';
  }

  @override
  String challengeXpCapped(int cap) {
    return 'وصلت اليوم إلى حدّ التحدّيات: $cap XP. يمكنك اللعب بلا XP.';
  }

  @override
  String get challengeWrongAnswers => 'الإجابات الخاطئة';

  @override
  String get challengeAllCorrect => 'كل إجاباتك صحيحة. أحسنت!';

  @override
  String get challengeNoAnswer => 'لم تُجب: انتهى الوقت';

  @override
  String get challengeAgain => 'العب مرّة أخرى';

  @override
  String get challengeExitQuestion => 'الخروج من التحدّي؟';

  @override
  String get challengeExitMessage =>
      'لن تُحسب نتيجتك في هذا التحدّي. الوقت ما زال يمرّ.';

  @override
  String get battleName => 'المعارك';

  @override
  String get battleTileBody => 'العب ضدّ طالب آخر على الأسئلة نفسها';

  @override
  String get battleSignIn => 'ادخل لتلعب المعارك';

  @override
  String get battleGuest =>
      'المعارك تحتاج إلى حساب. يراك خصمك برقم فقط مثل «طالب 4821»، ولا يظهر بريدك أبداً.';

  @override
  String get battleVerify => 'أكّد بريدك الإلكتروني لتلعب المعارك.';

  @override
  String get battleMyName => 'اسمك في المعارك';

  @override
  String get battleQuarter => 'دروس الأسئلة';

  @override
  String battleQuarterLessons(int from, int to) {
    return 'من $from إلى $to';
  }

  @override
  String get battleRandom => 'معركة عشوائية';

  @override
  String get battleFriend => 'تحدَّ صديقاً';

  @override
  String get battleHaveCode => 'عندي رمز';

  @override
  String battleRuleSame(String days) {
    return 'أنت وخصمك تلعبان الأسئلة نفسها بالترتيب نفسه، كل واحد متى يشاء خلال $days.';
  }

  @override
  String get battleRuleOnce =>
      'تُلعب المعركة مرّة واحدة. لا تتغيّر نتيجتك بعد إرسالها، ولا يتوقّف الوقت إذا تركت التطبيق.';

  @override
  String get battleRuleRandom =>
      'في المعركة العشوائية تلعب ضدّ طالب ينتظر خصماً. إذا لم يوجد أحد، تلعب ضدّ نتيجة مسجّلة لطالب آخر.';

  @override
  String battleRuleXp(int play, int win, int xp, int cap) {
    return '$play XP إذا أصبت في 3 أسئلة على الأقل، و$win XP أخرى إذا ربحت، ضمن حدّ التحدّيات. اليوم: $xp/$cap';
  }

  @override
  String get battleMine => 'معاركك';

  @override
  String get battleNone => 'لا معارك بعد. ابدأ الأولى!';

  @override
  String get battleRefresh => 'تحديث المعارك';

  @override
  String battleVs(String name) {
    return 'ضدّ $name';
  }

  @override
  String get battleYourTurn => 'دورك';

  @override
  String get battleWaitingOpponent => 'ننتظر خصماً';

  @override
  String get battleWaitingPlay => 'ننتظر أن يلعب خصمك';

  @override
  String get battleWon => 'ربحت!';

  @override
  String get battleLost => 'خسرت';

  @override
  String get battleLostCheer =>
      'محاولة جيّدة! كل معركة تقوّي لغتك. العب مرّة أخرى.';

  @override
  String get battleDraw => 'تعادل';

  @override
  String get battleRunning => 'بدأت هذه المعركة، ووقتها ما زال يمرّ.';

  @override
  String get battleForfeited => 'لم تصل نتيجتك في الوقت';

  @override
  String get battleMissed => 'انتهت المدّة ولم تلعب';

  @override
  String get battleNoOpponent => 'انتهت المدّة ولم ينضمّ أحد';

  @override
  String get battleRecorded => 'نتيجة مسجّلة';

  @override
  String get battleDidNotPlay => 'لم يُكمل';

  @override
  String get battleDeletedStudent => 'طالب حذف حسابه';

  @override
  String get battleCode => 'رمز المعركة';

  @override
  String get battleCodeHint =>
      'أرسل الرمز إلى صديقك. يمكنك أن تلعب الآن من غير أن تنتظره.';

  @override
  String get battleCopy => 'نسخ';

  @override
  String get battleCopied => 'نُسخت الدعوة. ألصقها في رسالة إلى صديقك.';

  @override
  String get battleShare => 'إرسال';

  @override
  String battleInvite(String code) {
    return 'أتحدّاك في Deutsch Master! افتح «تعلّم»، ثم «المعارك»، ثم «عندي رمز»، واكتب: $code';
  }

  @override
  String get battleStart => 'ابدأ المعركة';

  @override
  String get battleExitQuestion => 'الخروج من المعركة؟';

  @override
  String get battleExitMessage =>
      'تُرسل إجاباتك حتى الآن، وتُحسب الأسئلة الباقية خاطئة. لا يمكنك إعادة المعركة.';

  @override
  String get battleUnsentMessage =>
      'لم تصل نتيجتك بعد. إذا خرجت الآن تخسر المعركة.';

  @override
  String get battleSending => 'نرسل نتيجتك…';

  @override
  String get battleSendFailed =>
      'لم تصل نتيجتك. تحقّق من الاتصال وأعد المحاولة بسرعة: الوقت ما زال يمرّ.';

  @override
  String get battleAlreadyStarted =>
      'بدأت هذه المعركة من قبل، ولا يمكن إعادتها.';

  @override
  String get battleNotAvailable =>
      'أسئلة هذه المعركة غير متاحة في هذه النسخة أو بهذه اللغة.';

  @override
  String get battleOffline =>
      'لا يوجد اتصال بالإنترنت. المعارك تحتاج إلى الاتصال.';

  @override
  String get battleFailed => 'تعذّر الوصول إلى المعارك. حاول لاحقاً.';

  @override
  String get battleJoinTitle => 'اكتب رمز صديقك';

  @override
  String get battleJoinHint => '8 حروف وأرقام، أو ألصق الرسالة كلها.';

  @override
  String get battleJoin => 'انضمام';

  @override
  String get battleNotFound => 'لا توجد معركة بهذا الرمز.';

  @override
  String get battleFull => 'انضمّ طالب آخر إلى هذه المعركة قبلك.';

  @override
  String get battleExpired => 'انتهت مدّة هذه المعركة.';

  @override
  String battleLocked(String level, int from, int to) {
    return 'أسئلة هذه المعركة من دروس المستوى $level، من $from إلى $to. أكمل هذه الدروس أولاً.';
  }

  @override
  String get aiCorrectionTitle => 'صحّح جملتي';

  @override
  String get aiCorrectionBody =>
      'اكتب جملة بالألمانية، واحصل على تصحيحها وشرح الأخطاء.';

  @override
  String get aiCorrectionHint => 'اكتب جملة أو جملتين بالألمانية:';

  @override
  String get aiCorrect => 'صحّح';

  @override
  String get aiWaiting => 'لحظة…';

  @override
  String get aiSentenceRight => 'جملتك صحيحة.';

  @override
  String get aiSentenceWrong => 'في جملتك خطأ. انظر إلى التصحيح.';

  @override
  String get aiYourSentence => 'جملتك';

  @override
  String get aiCorrected => 'التصحيح';

  @override
  String get aiPartnerTitle => 'شريك المحادثة';

  @override
  String get aiPartnerBody =>
      'تحدّث كتابةً مع ذكاء اصطناعي بالألمانية، في موقف تختاره.';

  @override
  String get aiPartnerChoose => 'اختر موقفاً:';

  @override
  String get aiPartnerIntro =>
      'أنت تتحدّث مع ذكاء اصطناعي، لا مع إنسان. ابدأ بتحية بالألمانية، ولا تكتب معلومات شخصية. لا تُحفظ المحادثة بعد الخروج.';

  @override
  String get aiYourMistake => 'تصحيح جملتك';

  @override
  String get aiSend => 'إرسال';

  @override
  String get aiPronunciationHint =>
      'التعرّف على الكلام لا يعمل على هاتفك؟ سجّل صوتك ونقيّمه عبر الإنترنت (15 ثانية على الأكثر).';

  @override
  String get aiRecord => 'سجّل صوتي';

  @override
  String get aiMicProblem =>
      'لا يمكن استعمال الميكروفون. اسمح به من إعدادات الهاتف.';

  @override
  String get aiAutomatic => 'جواب آلي، وقد يخطئ.';

  @override
  String aiRemaining(int count) {
    return 'المتبقّي اليوم: $count.';
  }

  @override
  String get aiNeedsAccount => 'هذه الميزة تحتاج إلى حساب ببريد مؤكَّد.';

  @override
  String get aiConsentTitle => 'قبل أن تبدأ';

  @override
  String get aiConsentSentence =>
      'تُرسل الجملة التي تكتبها إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لتصحيحها. لا يُرسل اسمك ولا بريدك.';

  @override
  String get aiConsentPronunciation =>
      'يُرسل تسجيل صوتك إلى خادمنا، ثم إلى شركة OpenAI (في الولايات المتحدة) لتحويله إلى نصّ. لا يُرسل اسمك ولا بريدك.';

  @override
  String get aiConsentConversation =>
      'تُرسل رسائلك في هذه المحادثة إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لكتابة الردّ. لا يُرسل اسمك ولا بريدك.';

  @override
  String get aiConsentNote =>
      'لا نحفظ ما ترسله. لا تكتب ولا تقل معلومات شخصية. يمكنك إيقاف الميزة من «حسابي» في أيّ وقت.';

  @override
  String get aiAdult => 'عمري 18 سنة أو أكثر.';

  @override
  String get aiAgree => 'أوافق';

  @override
  String get aiReport => 'أبلغ عن هذا الجواب';

  @override
  String get aiReportQuestion =>
      'هل الجواب خاطئ أو غير لائق؟ يُرسل نصّ الجواب إلينا، بلا اسمك.';

  @override
  String get aiReportSend => 'إرسال البلاغ';

  @override
  String get aiReportThanks => 'شكراً، وصل بلاغك.';

  @override
  String get aiSettingsTitle => 'الذكاء الاصطناعي';

  @override
  String get aiSettingsBody => 'الميزات التي وافقت عليها. أوقف ما لا تريده.';

  @override
  String get aiSettingsNone => 'لم توافق على أيّ ميزة، ولا يُرسل شيء.';

  @override
  String get aiFeatureSentence => 'تصحيح الجمل';

  @override
  String get aiFeaturePronunciation => 'تقييم النطق عبر الإنترنت';

  @override
  String get aiFeatureConversation => 'شريك المحادثة';

  @override
  String get aiProblemOff => 'هذه الميزة متوقّفة الآن. حاول لاحقاً.';

  @override
  String get aiProblemMinute =>
      'طلبات كثيرة في وقت قصير. انتظر دقيقة ثم أعد المحاولة.';

  @override
  String get aiProblemDaily => 'وصلت إلى حدّ اليوم. عُد غداً.';

  @override
  String get aiProblemGlobal =>
      'انتهت حصّة اليوم لكل الطلبة. عُد غداً؛ باقي التطبيق يعمل كالعادة.';

  @override
  String get aiProblemRefused => 'لا يمكن الردّ على هذا النصّ. جرّب نصّاً آخر.';

  @override
  String get aiProblemOffline =>
      'لم يصل الجواب. تحقّق من الاتصال وأعد المحاولة.';

  @override
  String get aiProblemUnknown => 'حدث خطأ. حاول لاحقاً.';

  @override
  String get plusName => 'الاشتراك';

  @override
  String get plusTileBody => 'كل المستويات من ⁨A1⁩ إلى ⁨C1⁩.';

  @override
  String get plusActive => 'اشتراكك فعّال.';

  @override
  String get plusActiveManage =>
      'اشتراكك فعّال. يمكنك إدارته أو إلغاؤه من Google Play.';

  @override
  String get plusHeadline => 'واصل من ⁨A1⁩ إلى ⁨C1⁩';

  @override
  String get plusBenefitLessons =>
      'كل دروس المستويات من ⁨A1⁩ إلى ⁨C1⁩ وامتحاناتها';

  @override
  String get plusBenefitPractice =>
      'القراءة والمحادثة ومراجعة الكلمات والمعارك في هذه المستويات';

  @override
  String get plusBenefitCorrection =>
      'تصحيح جملك بالذكاء الاصطناعي مع شرح الأخطاء (يحتاج إلى حساب مجاني)';

  @override
  String get plusBenefitPartner =>
      'شريك محادثة بالذكاء الاصطناعي، من 18 سنة (يحتاج إلى حساب مجاني)';

  @override
  String get plusBenefitPronunciation =>
      'تقييم النطق عبر الإنترنت إذا لم يعمل التعرّف على الكلام في هاتفك (يحتاج إلى حساب مجاني)';

  @override
  String get plusFreeStays =>
      'بلا اشتراك يبقى المستوى ⁨A0⁩ مجانياً كاملاً، ويبقى تقدّمك محفوظاً في كل المستويات.';

  @override
  String plusLevelNeeded(String level) {
    return 'المستوى $level بالاشتراك.';
  }

  @override
  String get plusAiNeeded => 'الذكاء الاصطناعي بالاشتراك.';

  @override
  String get plusSee => 'عرض الاشتراك';

  @override
  String get plusMonthly => 'شهري';

  @override
  String get plusYearly => 'سنوي';

  @override
  String plusPerMonth(String price) {
    return '⁨$price⁩ كل شهر';
  }

  @override
  String plusPerYear(String price) {
    return '⁨$price⁩ كل سنة';
  }

  @override
  String plusSaving(int percent) {
    return 'توفّر $percent% مقارنةً بالشهري';
  }

  @override
  String get plusSubscribe => 'اشترك';

  @override
  String get plusRestore => 'استرجاع اشتراكي';

  @override
  String plusTermsMonthly(String price) {
    return 'يُدفع ⁨$price⁩ الآن، ثم يتجدّد الاشتراك تلقائياً كل شهر بالسعر نفسه حتى تلغيه. يمكنك الإلغاء في أيّ وقت من Google Play، ويبقى الاشتراك فعّالاً حتى نهاية المدّة المدفوعة.';
  }

  @override
  String plusTermsYearly(String price) {
    return 'يُدفع ⁨$price⁩ الآن، ثم يتجدّد الاشتراك تلقائياً كل سنة بالسعر نفسه حتى تلغيه. يمكنك الإلغاء في أيّ وقت من Google Play، ويبقى الاشتراك فعّالاً حتى نهاية المدّة المدفوعة.';
  }

  @override
  String get plusPending => 'الدفع في الانتظار. يبدأ الاشتراك حين يتأكّد.';

  @override
  String get plusFailed => 'لم يتمّ الاشتراك. حاول مرّة أخرى.';

  @override
  String get plusNothingToRestore =>
      'لم نجد اشتراكاً فعّالاً في حساب Google Play هذا.';

  @override
  String get plusNoStore => 'المتجر لا يستجيب الآن. تحقّق من الاتصال.';

  @override
  String get writingName => 'الكتابة';

  @override
  String writingTitle(String level) {
    return 'الكتابة $level';
  }

  @override
  String get writingListIntro =>
      'تدريب بصيغة امتحان Goethe. لكل مهمّة جمل جاهزة وتمارين ونصّ نموذجي، ثم تكتب نصّك. تُفتح مهمّة جديدة كل يوم.';

  @override
  String writingPart(int number) {
    return 'الجزء $number';
  }

  @override
  String get writingKindForm => 'استمارة';

  @override
  String get writingKindMessage => 'رسالة';

  @override
  String get writingKindPost => 'رأي في منتدى';

  @override
  String writingWordsAbout(String words) {
    return 'حوالي $words';
  }

  @override
  String writingNext(String title) {
    return 'المهمّة التالية: $title';
  }

  @override
  String get writingAllDone => 'أكملت كل المهام في هذا المستوى';

  @override
  String get writingStepTask => 'المطلوب';

  @override
  String get writingStepPhrases => 'الجمل الجاهزة';

  @override
  String get writingStepExercises => 'تمارين موجّهة';

  @override
  String get writingStepModel => 'نصّ نموذجي';

  @override
  String get writingStepWrite => 'اكتب نصّك';

  @override
  String get writingFillForm => 'املأ الاستمارة';

  @override
  String get writingPhrasesOpening => 'للبداية';

  @override
  String get writingPhrasesBody => 'للمضمون والرأي';

  @override
  String get writingPhrasesClosing => 'للنهاية';

  @override
  String get writingPhrasesForm => 'كلمات الاستمارة';

  @override
  String get writingToPhrases => 'إلى الجمل الجاهزة';

  @override
  String get writingToExercises => 'إلى التمارين';

  @override
  String get writingToModel => 'إلى النصّ النموذجي';

  @override
  String get writingToWrite => 'ابدأ الكتابة';

  @override
  String get writingGapsPrompt => 'أكمل الرسالة: اختر الكلمة الصحيحة لكل فراغ.';

  @override
  String get writingOrderPrompt =>
      'رتّب أجزاء النصّ: اضغط عليها بالترتيب الصحيح.';

  @override
  String get writingOrderReset => 'أعد الترتيب من البداية';

  @override
  String get writingOrderRight => 'الترتيب صحيح.';

  @override
  String get writingOrderWrong => 'الترتيب غير صحيح. هذا هو الترتيب الصحيح:';

  @override
  String get writingModelHint =>
      'هذا مثال واحد من أمثلة كثيرة. انتبه إلى التحية والروابط والختام.';

  @override
  String get writingEditorHint => 'اكتب هنا…';

  @override
  String writingTooShort(String words) {
    return 'اكتب $words على الأقل. النصّ الأقصر من نصف المطلوب يأخذ صفراً في الامتحان.';
  }

  @override
  String writingTimerStart(String minutes) {
    return 'ابدأ الوقت ($minutes)';
  }

  @override
  String get writingTimerLeft => 'الوقت المتبقّي';

  @override
  String get writingTimerDone => 'انتهى الوقت. يمكنك أن تكمل نصّك.';

  @override
  String get writingChecklist => 'قائمة المراجعة';

  @override
  String writingCheckPoint(String point) {
    return 'كتبت عن هذه النقطة: $point';
  }

  @override
  String get writingDraftSaved => 'يُحفظ نصّك وحده.';

  @override
  String get writingFinish => 'أنهيت الكتابة';

  @override
  String writingFinished(String title) {
    return 'أحسنت! أكملت مهمّة «$title».';
  }

  @override
  String get writingYourText => 'نصّك';

  @override
  String get writingBackToText => 'عُد إلى نصّك';

  @override
  String get writingBackToList => 'العودة إلى المهام';

  @override
  String writingFormResult(int correct, int total) {
    return '$correct من $total صحيحة';
  }

  @override
  String get writingFormRetry => 'صحّح الخانات الخاطئة';

  @override
  String countTasksOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة',
      many: '$count مهمة',
      few: '$count مهام',
      two: 'مهمتين',
      one: 'مهمة واحدة',
      zero: '$count مهام',
    );
    return '$_temp0';
  }

  @override
  String get aiFeatureWriting => 'تصحيح نصوص الكتابة';

  @override
  String get aiConsentWriting =>
      'يُرسل النصّ الذي كتبته إلى خادمنا، ثم إلى شركة Anthropic (في الولايات المتحدة) لتصحيحه وتقييمه. لا يُرسل اسمك ولا بريدك، فاستعمل في النصّ أسماء خيالية.';

  @override
  String get plusBenefitWriting => 'تصحيح نصوصك في الكتابة وتقييمها';

  @override
  String get writingCriterionTask => 'إنجاز المهمّة';

  @override
  String get writingCriterionCoherence => 'الترتيب والترابط';

  @override
  String get writingCriterionVocabulary => 'المفردات';

  @override
  String get writingCriterionGrammar => 'القواعد';

  @override
  String get writingAssess => 'صحّح نصّي';

  @override
  String get writingAssessHint =>
      'تصحيح بالذكاء الاصطناعي بأربعة معايير: إنجاز المهمّة، والترتيب، والمفردات، والقواعد.';

  @override
  String get writingAssessWaiting => 'نقرأ نصّك… قد يستغرق ذلك دقيقة.';

  @override
  String writingEstimate(String points, String max) {
    return 'نتيجة تقديرية: $points من $max';
  }

  @override
  String get writingEstimateNote => 'هذا تقدير للتدريب، وليس نتيجة امتحان.';

  @override
  String get writingNoErrors => 'لم نجد أخطاء في نصّك.';

  @override
  String get writingErrors => 'الأخطاء وشرحها';

  @override
  String get writingCorrectedText => 'نصّك بعد التصحيح';

  @override
  String get reminderComebackTitle => 'اشتقنا إليك';

  @override
  String reminderComebackBody(String waiting) {
    return 'كل شيء في مكانه كما تركته. $waiting';
  }

  @override
  String get reminderComebackTitle2 => 'أهلاً بعودتك متى شئت';

  @override
  String reminderComebackBody2(String waiting) {
    return '$waiting خمس دقائق بداية جيدة.';
  }

  @override
  String get reminderComebackTitle3 => 'نبدأ بشيء سهل؟';

  @override
  String reminderComebackBody3(String waiting) {
    return 'راجع كلمة أو كلمتين، ثم أكمل. $waiting';
  }

  @override
  String get reminderComebackTitle4 => 'ما تعلّمته ما زال معك';

  @override
  String reminderComebackBody4(String waiting) {
    return 'الاستراحة لا تمحو تقدّمك. $waiting';
  }

  @override
  String get reminderComebackTitle5 => 'يوم جديد، بداية جديدة';

  @override
  String reminderComebackBody5(String waiting) {
    return '$waiting نحن هنا لنساعدك.';
  }

  @override
  String get reminderEveningTitle => 'مساء الخير';

  @override
  String reminderEveningBody(String waiting) {
    return 'جملة ألمانية واحدة تكفي لتختم يومك. $waiting';
  }

  @override
  String get reminderEveningTitle2 => 'لحظة هادئة للألمانية';

  @override
  String reminderEveningBody2(String waiting) {
    return '$waiting خذ وقتك.';
  }

  @override
  String get reminderEveningTitle3 => 'كيف كان يومك؟';

  @override
  String reminderEveningBody3(String waiting) {
    return 'إن بقيت لك دقائق، فتمرين قصير يكفي. $waiting';
  }

  @override
  String get reminderEveningTitle4 => 'قبل أن ينتهي اليوم';

  @override
  String reminderEveningBody4(String waiting) {
    return '$waiting وإن كنت متعباً، فغداً يوم آخر.';
  }

  @override
  String get reminderEveningTitle5 => 'استمع قليلاً إلى الألمانية';

  @override
  String reminderEveningBody5(String waiting) {
    return 'الاستماع أيضاً تعلّم. $waiting';
  }

  @override
  String get reminderWeeklyTitle => 'مكانك محفوظ';

  @override
  String reminderWeeklyBody(String waiting) {
    return 'عُد متى كنت مستعداً. $waiting';
  }

  @override
  String get reminderWeeklyTitle2 => 'تحية من الألمانية';

  @override
  String reminderWeeklyBody2(String waiting) {
    return '$waiting لا تحتاج إلى البدء من جديد.';
  }

  @override
  String get reminderWeeklyTitle3 => 'هل عندك خمس دقائق هذا الأسبوع؟';

  @override
  String reminderWeeklyBody3(String waiting) {
    return 'مرّة واحدة في الأسبوع أفضل من لا شيء. $waiting';
  }

  @override
  String get reminderWeeklyTitle4 => 'هدفك ما زال ممكناً';

  @override
  String reminderWeeklyBody4(String waiting) {
    return 'خطوة صغيرة تكفي للعودة. $waiting';
  }

  @override
  String get streakShieldReady => 'حماية السلسلة جاهزة: تحمي يوم غياب واحداً';

  @override
  String get streakShieldUsed => 'حماية السلسلة حفظت سلسلتك';

  @override
  String dailyToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مهامّ اليوم',
      two: 'مهمّتا اليوم',
      one: 'مهمّة اليوم',
    );
    return '$_temp0';
  }

  @override
  String dailyTodayNamed(String title) {
    return 'مهمّة اليوم: $title';
  }

  @override
  String get dailyTomorrow => 'المهمّة الجديدة غداً';

  @override
  String get dailyTomorrowBody =>
      'أكملت مهمّة اليوم. تُفتح مهمّة جديدة كل يوم، وما أكملته تعيده متى شئت.';

  @override
  String dailyRemaining(int count) {
    return 'المتبقّي: $count';
  }

  @override
  String get dailyDone => 'أكملتها';

  @override
  String get dailyUpcoming => 'القادمة';

  @override
  String get dailyLocked => 'تُفتح لاحقاً، واحدة كل يوم';

  @override
  String get dailyOpensTomorrow => 'تُفتح غداً';

  @override
  String leaderboardClimbed(int rank) {
    return 'صعدت إلى المرتبة $rank!';
  }

  @override
  String leaderboardOvertaken(String name) {
    return '$name فاتك، ارجع!';
  }

  @override
  String get playedOnce => 'استمعت إليه مرة واحدة';

  @override
  String countExercisesOblique(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تمرين',
      many: '$count تمريناً',
      few: '$count تمارين',
      two: 'تمرينين',
      one: 'تمرين واحد',
      zero: '$count تمارين',
    );
    return '$_temp0';
  }

  @override
  String get listeningName => 'الاستماع';

  @override
  String listeningTitle(String level) {
    return 'الاستماع $level';
  }

  @override
  String get listeningListIntro =>
      'اقرأ الأسئلة أولاً، ثم استمع وأجب. بعد التصحيح ترى النص المكتوب وتستمع إليه جملة بجملة. يُفتح تمرين جديد كل يوم.';

  @override
  String get listeningAllDone => 'أكملت كل تمارين الاستماع في هذا المستوى';

  @override
  String get listeningKindDialogue => 'محادثة قصيرة';

  @override
  String get listeningKindAnnouncement => 'إعلان في مكان عام';

  @override
  String get listeningKindMessage => 'رسالة هاتفية';

  @override
  String get listeningKindRadio => 'من الراديو';

  @override
  String get listeningKindWeek => 'محادثة عن أيام الأسبوع';

  @override
  String get listeningKindInterview => 'مقابلة';

  @override
  String get listeningKindLecture => 'محاضرة أو جولة';

  @override
  String get listeningKindDiscussion => 'نقاش: من قال هذا؟';

  @override
  String listeningInstruction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل $count مرات.',
      two: 'اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل مرتين، كما في الامتحان.',
      one: 'اقرأ الأسئلة أولاً. تستطيع أن تستمع إلى التسجيل مرة واحدة فقط، كما في الامتحان.',
    );
    return '$_temp0';
  }

  @override
  String listeningPassed(int percent) {
    return 'ممتاز! أجبت عن $percent% بشكل صحيح. اقرأ التفسير، ثم انتقل إلى النص.';
  }

  @override
  String listeningFailed(int percent, int pass) {
    return 'أجبت عن $percent% بشكل صحيح، والنجاح من $pass%. اقرأ التفسير والنص، ثم أعد التمرين.';
  }

  @override
  String get listeningToTranscript => 'إلى النص المكتوب';

  @override
  String get listeningTranscriptHint =>
      'استمع إلى النص كاملاً، أو اضغط على جملة لتسمعها وحدها.';

  @override
  String get listeningPlayTranscript => 'استمع إلى النص';

  @override
  String listeningFinished(String title) {
    return 'أحسنت! أكملت تمرين «$title».';
  }

  @override
  String listeningNext(String title) {
    return 'التمرين التالي: $title';
  }

  @override
  String get listeningBack => 'العودة إلى التمارين';

  @override
  String get examChooseTitle => 'ما الامتحان الذي تستعدّ له؟';

  @override
  String practiceExamNumber(int number) {
    return 'امتحان تدريبي $number';
  }

  @override
  String get examNotTaken => 'لم تجرّبه بعد';

  @override
  String examLastPassed(int percent) {
    return 'ناجح · $percent%';
  }

  @override
  String examLastFailed(int percent) {
    return 'غير ناجح بعد · $percent%';
  }

  @override
  String listeningIntroPerPart(String button) {
    return 'اضغط «$button» لتسمع التسجيل بصوت ألماني. عدد المرّات المتبقية مكتوب بجانب كل تسجيل.';
  }

  @override
  String get examRuleListeningPerPart =>
      'في الاستماع عدد المرّات محدود، ويظهر بجانب كل تسجيل.';

  @override
  String get examRuleSpeaking =>
      'في المحادثة تسجّل إجابتك، ثم ترى إجابة نموذجية وقائمة مراجعة.';

  @override
  String get speakingIntro =>
      'حضّر إجابتك، ثم سجّلها بصوتك واستمع إليها. بعد ذلك قارنها بالإجابة النموذجية. لا يُحفظ التسجيل ولا يخرج من هاتفك.';

  @override
  String get speakingPhrases => 'جمل تساعدك';

  @override
  String get speakingRecord => 'سجّل إجابتك';

  @override
  String get speakingRecordAgain => 'سجّل من جديد';

  @override
  String get speakingStop => 'أنهِ التسجيل';

  @override
  String get speakingListenBack => 'استمع إلى تسجيلك';

  @override
  String get speakingShowModel => 'أظهر الإجابة النموذجية';

  @override
  String get speakingShowModelWithout => 'أظهر الإجابة النموذجية بلا تسجيل';

  @override
  String get speakingChecklist => 'راجع إجابتك';

  @override
  String get speakingUnscored => 'تراجعها بنفسك';

  @override
  String get modelAnswer => 'إجابة نموذجية';

  @override
  String get skillWriting => 'الكتابة';

  @override
  String get skillConversation => 'المحادثة';

  @override
  String get statsTitle => 'الإحصائيات';

  @override
  String get statTotalXp => 'مجموع نقاط XP';

  @override
  String get statStreak => 'أيام السلسلة';

  @override
  String get statLessons => 'الدروس المكتملة';

  @override
  String get statWords => 'الكلمات التي تعلّمتها';

  @override
  String weeklyChartDay(String day, int xp) {
    return '$day: $xp XP';
  }

  @override
  String get skillsTitle => 'تقدّم كل مهارة';

  @override
  String skillsSubtitle(String level) {
    return 'ما أكملته في مستوى $level';
  }

  @override
  String get badgeFirstLessonHow => 'أكمل درسك الأول.';

  @override
  String get badgeStreak7How => 'تعلّم 7 أيام متتالية.';

  @override
  String get badgeStreak30How => 'تعلّم 30 يوماً متتالية.';

  @override
  String get badgeWords100How => 'تعلّم 100 كلمة من مفردات الدروس.';

  @override
  String get badgeWords500How => 'تعلّم 500 كلمة من مفردات الدروس.';

  @override
  String get badgeFirstReadingHow => 'اقرأ نصاً وانجح في أسئلته.';

  @override
  String badgeLevelHow(String level, int percent) {
    return 'انجح في كل الامتحانات الشاملة لمستوى $level بمعدّل $percent% على الأقل.';
  }

  @override
  String get profilePlanTitle => 'خطتي ومستواي';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get motionTitle => 'الحركات';

  @override
  String get motionSubtitle =>
      'حركات التقدّم والمكافآت. أوقفها إن أردت شاشة أهدأ.';
}

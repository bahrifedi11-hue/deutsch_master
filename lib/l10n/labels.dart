/// أسماء قيم الـmodels (الهدف، البلاد، الأيام…) بلغة الشرح. الـmodels ما
/// فيهمش نص يتعرض: الترجمة هنا، من ملفات ARB.
library;

import '../models/exam.dart';
import '../models/journey.dart';
import '../models/listening.dart';
import '../models/motivation.dart';
import '../models/placement.dart';
import '../models/study_plan.dart';
import '../models/word.dart';
import '../models/writing.dart';
import '../services/ai_backend.dart';
import '../services/auth_service.dart';
import 'generated/app_localizations.dart';

extension ModelLabels on AppLocalizations {
  String writingKind(WritingKind kind) => switch (kind) {
    WritingKind.form => writingKindForm,
    WritingKind.message => writingKindMessage,
    WritingKind.post => writingKindPost,
  };

  String aiFeature(AiFeature feature) => switch (feature) {
    AiFeature.sentence => aiFeatureSentence,
    AiFeature.pronunciation => aiFeaturePronunciation,
    AiFeature.conversation => aiFeatureConversation,
    AiFeature.writing => aiFeatureWriting,
  };

  String writingCriterion(WritingCriterion criterion) => switch (criterion) {
    WritingCriterion.task => writingCriterionTask,
    WritingCriterion.coherence => writingCriterionCoherence,
    WritingCriterion.vocabulary => writingCriterionVocabulary,
    WritingCriterion.grammar => writingCriterionGrammar,
  };

  /// شنوّة يخرج من الهاتف ولوين، قبل الموافقة.
  String aiConsentData(AiFeature feature) => switch (feature) {
    AiFeature.sentence => aiConsentSentence,
    AiFeature.pronunciation => aiConsentPronunciation,
    AiFeature.conversation => aiConsentConversation,
    AiFeature.writing => aiConsentWriting,
  };

  String aiProblem(AiProblem problem) => switch (problem) {
    AiProblem.off => aiProblemOff,
    AiProblem.account => aiNeedsAccount,
    AiProblem.minute => aiProblemMinute,
    AiProblem.daily => aiProblemDaily,
    AiProblem.global => aiProblemGlobal,
    AiProblem.refused => aiProblemRefused,
    AiProblem.offline => aiProblemOffline,
    AiProblem.unknown => aiProblemUnknown,
  };

  /// وصف جنس الاسم («اسم مذكّر»)، في تفسير تمرين الأداة.
  String articleGender(Article article) => switch (article) {
    Article.der => articleGenderDer,
    Article.die => articleGenderDie,
    Article.das => articleGenderDas,
  };

  String studyGoal(StudyGoal goal) => switch (goal) {
    StudyGoal.study => goalStudy,
    StudyGoal.work => goalWork,
    StudyGoal.exam => goalExam,
    StudyGoal.travel => goalTravel,
    StudyGoal.learning => goalLearning,
  };

  String studyCountry(StudyCountry country) => switch (country) {
    StudyCountry.germany => countryGermany,
    StudyCountry.austria => countryAustria,
    StudyCountry.switzerland => countrySwitzerland,
  };

  /// اسم اليوم بـ [DateTime.weekday] (1 = الاثنين).
  String weekday(int day) => switch (day) {
    DateTime.monday => weekdayMonday,
    DateTime.tuesday => weekdayTuesday,
    DateTime.wednesday => weekdayWednesday,
    DateTime.thursday => weekdayThursday,
    DateTime.friday => weekdayFriday,
    DateTime.saturday => weekdaySaturday,
    _ => weekdaySunday,
  };

  /// الهدف بالتفصيل: «الدراسة في النمسا»، «امتحان Goethe».
  String planGoal(StudyPlan plan) => switch (plan.goal) {
    StudyGoal.study when plan.country != null => goalStudyIn(
      studyCountry(plan.country!),
    ),
    StudyGoal.exam when plan.examFormat != null => goalExamFormat(
      plan.examFormat!.label,
    ),
    _ => studyGoal(plan.goal),
  };

  /// أيام الدراسة بالترتيب.
  String planDays(StudyPlan plan) =>
      [for (final d in plan.days.toList()..sort()) weekday(d)]
          .join(listSeparator);
}

extension ListeningLabels on AppLocalizations {
  String listeningKind(ListeningKind kind) => switch (kind) {
    ListeningKind.dialogue => listeningKindDialogue,
    ListeningKind.announcement => listeningKindAnnouncement,
    ListeningKind.message => listeningKindMessage,
    ListeningKind.radio => listeningKindRadio,
    ListeningKind.week => listeningKindWeek,
    ListeningKind.interview => listeningKindInterview,
    ListeningKind.lecture => listeningKindLecture,
    ListeningKind.discussion => listeningKindDiscussion,
  };
}

extension MotivationLabels on AppLocalizations {
  String skill(Skill skill) => switch (skill) {
    Skill.grammar => skillGrammar,
    Skill.vocabulary => skillVocabulary,
    Skill.reading => skillReading,
    Skill.listening => skillListening,
  };

  String badgeTitle(Achievement badge) => switch (badge.id) {
    'first-lesson' => badgeFirstLessonTitle,
    'streak-7' => badgeStreak7Title,
    'streak-30' => badgeStreak30Title,
    'words-100' => badgeWords100Title,
    'words-500' => badgeWords500Title,
    'first-reading' => badgeFirstReadingTitle,
    _ => badgeLevelTitle(_isolate(badge.levelCode ?? '')),
  };

  /// كيفاش يربح شارة مقفولة.
  String badgeHow(Achievement badge) => switch (badge.id) {
    'first-lesson' => badgeFirstLessonHow,
    'streak-7' => badgeStreak7How,
    'streak-30' => badgeStreak30How,
    'words-100' => badgeWords100How,
    'words-500' => badgeWords500How,
    'first-reading' => badgeFirstReadingHow,
    _ => badgeLevelHow(_isolate(badge.levelCode ?? ''), levelAveragePercent),
  };

  String skillArea(SkillArea area) => switch (area) {
    SkillArea.grammar => skillGrammar,
    SkillArea.vocabulary => skillVocabulary,
    SkillArea.listening => skillListening,
    SkillArea.reading => skillReading,
    SkillArea.writing => skillWriting,
    SkillArea.conversation => skillConversation,
  };

  String badgeDescription(Achievement badge) => switch (badge.id) {
    'first-lesson' => badgeFirstLessonDescription,
    'streak-7' => badgeStreak7Description,
    'streak-30' => badgeStreak30Description,
    'words-100' => badgeWords100Description,
    'words-500' => badgeWords500Description,
    'first-reading' => badgeFirstReadingDescription,
    _ => badgeLevelDescription(_isolate(badge.levelCode ?? '')),
  };
}

/// رمز لاتيني (A1) وسط نص RTL: معزول باش الترقيم يقعد في بلاصتو.
String _isolate(String latin) => '\u2066$latin\u2069';

extension AuthLabels on AppLocalizations {
  /// رسالة الخطأ في الحساب، ولا null كي الطالب لغى وحدو.
  String? authProblem(AuthProblem problem) => switch (problem) {
    AuthProblem.invalidEmail => authInvalidEmail,
    AuthProblem.wrongCredentials => authWrongCredentials,
    AuthProblem.emailInUse => authEmailInUse,
    AuthProblem.weakPassword => authWeakPassword,
    AuthProblem.tooManyRequests => authTooManyRequests,
    AuthProblem.network => authNetwork,
    AuthProblem.disabled => authDisabled,
    AuthProblem.cancelled => null,
    AuthProblem.googleUnavailable => authGoogleUnavailable,
    AuthProblem.otherAccount => authOtherAccount,
    AuthProblem.unknown => authUnknown,
  };
}

extension ExamLabels on AppLocalizations {
  String sectionKind(ExamSectionKind kind) => switch (kind) {
    ExamSectionKind.grammar => sectionGrammar,
    ExamSectionKind.listening => sectionListening,
    ExamSectionKind.reading => sectionReading,
    ExamSectionKind.writing => sectionWriting,
    ExamSectionKind.speaking => sectionSpeaking,
  };

  /// عنوان الامتحان، بعلامات [[ ]] للمقاطع اللاتينية (يتعرض بـ MixedText).
  String examTitle(Exam exam) => switch (exam) {
    LevelExam(:final levelCode, :final number) => levelExamTitle(
      number,
      '[[$levelCode]]',
    ),
    PracticeExam(:final format, :final levelCode, :final number) =>
      practiceExamTitle('[[${format.label} $levelCode]]', number),
  };

  String placementSkill(PlacementSkill skill) => switch (skill) {
    PlacementSkill.grammatik => skillGrammar,
    PlacementSkill.wortschatz => skillVocabulary,
    PlacementSkill.lesen => skillReading,
    PlacementSkill.hoeren => skillListening,
  };

  String guidance(LevelExamGuidance guidance) => switch (guidance) {
    LevelExamGuidance.excellent => guidanceExcellent,
    LevelExamGuidance.passed => guidancePassed,
    LevelExamGuidance.acceptable => guidanceAcceptable,
    LevelExamGuidance.failed => guidanceFailed,
  };

  /// اسم مرحلة الرحلة.
  String journeyStage(JourneyStage stage) => switch (stage) {
    JourneyStage.dream => journeyDream,
    JourneyStage.travel => journeyTravel,
    JourneyStage.firstDays => journeyFirstDays,
    JourneyStage.work => journeyWork,
    JourneyStage.university => journeyUniversity,
    JourneyStage.arrival => journeyArrival,
  };

  /// جملة قصيرة على المرحلة.
  String journeyStageBody(JourneyStage stage) => switch (stage) {
    JourneyStage.dream => journeyDreamBody,
    JourneyStage.travel => journeyTravelBody,
    JourneyStage.firstDays => journeyFirstDaysBody,
    JourneyStage.work => journeyWorkBody,
    JourneyStage.university => journeyUniversityBody,
    JourneyStage.arrival => journeyArrivalBody,
  };

  /// جملة تشجيع من المرحلة، حسب [seed] (أي رقم).
  String cheer(JourneyStage stage, CheerKind kind, int seed) {
    final n = '${seed % kind.count}';
    return switch ((stage, kind)) {
      (JourneyStage.dream, CheerKind.lesson) => cheerDreamLesson(n),
      (JourneyStage.dream, CheerKind.exercise) => cheerDreamExercise(n),
      (JourneyStage.dream, CheerKind.streak) => cheerDreamStreak(n),
      (JourneyStage.dream, CheerKind.exam) => cheerDreamExam(n),
      (JourneyStage.travel, CheerKind.lesson) => cheerTravelLesson(n),
      (JourneyStage.travel, CheerKind.exercise) => cheerTravelExercise(n),
      (JourneyStage.travel, CheerKind.streak) => cheerTravelStreak(n),
      (JourneyStage.travel, CheerKind.exam) => cheerTravelExam(n),
      (JourneyStage.firstDays, CheerKind.lesson) => cheerFirstDaysLesson(n),
      (JourneyStage.firstDays, CheerKind.exercise) => cheerFirstDaysExercise(n),
      (JourneyStage.firstDays, CheerKind.streak) => cheerFirstDaysStreak(n),
      (JourneyStage.firstDays, CheerKind.exam) => cheerFirstDaysExam(n),
      (JourneyStage.work, CheerKind.lesson) => cheerWorkLesson(n),
      (JourneyStage.work, CheerKind.exercise) => cheerWorkExercise(n),
      (JourneyStage.work, CheerKind.streak) => cheerWorkStreak(n),
      (JourneyStage.work, CheerKind.exam) => cheerWorkExam(n),
      (JourneyStage.university, CheerKind.lesson) => cheerUniversityLesson(n),
      (JourneyStage.university, CheerKind.exercise) => cheerUniversityExercise(
        n,
      ),
      (JourneyStage.university, CheerKind.streak) => cheerUniversityStreak(n),
      (JourneyStage.university, CheerKind.exam) => cheerUniversityExam(n),
      (JourneyStage.arrival, CheerKind.lesson) => cheerArrivalLesson(n),
      (JourneyStage.arrival, CheerKind.exercise) => cheerArrivalExercise(n),
      (JourneyStage.arrival, CheerKind.streak) => cheerArrivalStreak(n),
      (JourneyStage.arrival, CheerKind.exam) => cheerArrivalExam(n),
    };
  }

  /// تذكير وقت الدراسة (العنوان، النص)، حسب [variant].
  (String, String) studyReminder(int variant, String waiting) =>
      switch (variant % 7) {
        0 => (reminderStudyTitle, waiting),
        1 => (reminderStudyTitle2, reminderStudyBody2(waiting)),
        2 => (reminderStudyTitle3, reminderStudyBody3(waiting)),
        3 => (reminderStudyTitle4, reminderStudyBody4(waiting)),
        4 => (reminderStudyTitle5, reminderStudyBody5(waiting)),
        5 => (reminderStudyTitle6, reminderStudyBody6(waiting)),
        _ => (reminderStudyTitle7, reminderStudyBody7(waiting)),
      };

  /// التذكير الثاني (العنوان، النص)، حسب [variant].
  (String, String) laterReminder(int variant, String waiting) =>
      switch (variant % 5) {
        0 => (reminderLaterTitle, reminderLaterBody(waiting)),
        1 => (reminderLaterTitle2, reminderLaterBody2(waiting)),
        2 => (reminderLaterTitle3, reminderLaterBody3(waiting)),
        3 => (reminderLaterTitle4, reminderLaterBody4(waiting)),
        _ => (reminderLaterTitle5, reminderLaterBody5(waiting)),
      };

  /// أوّل تذكير في النهار بعد غياب نهار ولا أكثر (العنوان، النص)، حسب [variant].
  (String, String) comebackReminder(int variant, String waiting) =>
      switch (variant % 5) {
        0 => (reminderComebackTitle, reminderComebackBody(waiting)),
        1 => (reminderComebackTitle2, reminderComebackBody2(waiting)),
        2 => (reminderComebackTitle3, reminderComebackBody3(waiting)),
        3 => (reminderComebackTitle4, reminderComebackBody4(waiting)),
        _ => (reminderComebackTitle5, reminderComebackBody5(waiting)),
      };

  /// آخر تذكير في النهار، من ثالث نهار غياب (العنوان، النص)، حسب [variant].
  (String, String) eveningReminder(int variant, String waiting) =>
      switch (variant % 5) {
        0 => (reminderEveningTitle, reminderEveningBody(waiting)),
        1 => (reminderEveningTitle2, reminderEveningBody2(waiting)),
        2 => (reminderEveningTitle3, reminderEveningBody3(waiting)),
        3 => (reminderEveningTitle4, reminderEveningBody4(waiting)),
        _ => (reminderEveningTitle5, reminderEveningBody5(waiting)),
      };

  /// تذكير الأسبوع كي طال الغياب (العنوان، النص)، حسب [variant].
  (String, String) weeklyReminder(int variant, String waiting) =>
      switch (variant % 4) {
        0 => (reminderWeeklyTitle, reminderWeeklyBody(waiting)),
        1 => (reminderWeeklyTitle2, reminderWeeklyBody2(waiting)),
        2 => (reminderWeeklyTitle3, reminderWeeklyBody3(waiting)),
        _ => (reminderWeeklyTitle4, reminderWeeklyBody4(waiting)),
      };

  /// تنبيه السلسلة (العنوان، النص)، حسب [variant].
  (String, String) streakReminder(int variant, String days, String waiting) =>
      switch (variant % 5) {
        0 => (reminderStreakTitle, reminderStreakBody(days, waiting)),
        1 => (reminderStreakTitle2, reminderStreakBody2(days, waiting)),
        2 => (reminderStreakTitle3, reminderStreakBody3(days, waiting)),
        3 => (reminderStreakTitle4, reminderStreakBody4(days, waiting)),
        _ => (reminderStreakTitle5, reminderStreakBody5(days, waiting)),
      };
}

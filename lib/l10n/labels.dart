/// أسماء قيم الـmodels (الهدف، البلاد، الأيام…) بلغة الشرح. الـmodels ما
/// فيهمش نص يتعرض: الترجمة هنا، من ملفات ARB.
library;

import '../models/exam.dart';
import '../models/motivation.dart';
import '../models/placement.dart';
import '../models/study_plan.dart';
import '../models/word.dart';
import '../services/auth_service.dart';
import 'generated/app_localizations.dart';

extension ModelLabels on AppLocalizations {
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
}

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/app_language.dart';
import '../../models/exam.dart';
import '../../models/placement.dart' show placementQuestionCount;
import '../../models/study_plan.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/brand.dart';
import '../../widgets/german_text.dart';
import '../../widgets/language_options.dart';
import '../../widgets/step_layout.dart';
import '../profile/name_tile.dart';
import '../placement/placement_screen.dart';

enum _Page { language, welcome, goal, minutes, schedule, start }

/// البداية: لغة الشرح، ترحيب، الهدف، الوقت اليومي، أيام الدراسة ووقتها، ومن بعد
/// اختبار تحديد المستوى ولا البداية من A0. في التعديل (من «حسابي») تتعرض
/// الاختيارات برك.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    this.editing = false,
    this.scheduleOnly = false,
  });

  final bool editing;

  /// في التعديل: الأيام والوقت برك (الخطة موجودة).
  final bool scheduleOnly;

  /// تعديل الاختيارات من «حسابي».
  static Future<void> edit(BuildContext context, {bool scheduleOnly = false}) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              OnboardingScreen(editing: true, scheduleOnly: scheduleOnly),
        ),
      );

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final List<_Page> _pages = widget.scheduleOnly
      ? const [_Page.schedule]
      : widget.editing
      ? const [_Page.goal, _Page.minutes, _Page.schedule]
      : _Page.values;
  int _index = 0;

  StudyGoal? _goal;
  StudyCountry? _country;
  ExamFormat? _exam;
  int? _minutes;
  Set<int> _days = {1, 2, 3, 4, 5};
  TimeOfDay _time = const TimeOfDay(hour: 18, minute: 0);
  bool _loaded = false;
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final progress = ProgressScope.of(context);
    _name.text = progress.studentName ?? '';
    // الاختيار الأوّل من لغات الهاتف (كان فيهم لغة متاحة).
    if (!widget.editing && !progress.languageChosen) {
      final device = AppLanguage.fromDevice(
        View.of(context).platformDispatcher.locales,
      );
      if (device != progress.language) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => progress.setLanguage(device),
        );
      }
    }
    final plan = progress.studyPlan;
    if (plan != null) {
      _goal = plan.goal;
      _country = plan.country;
      _exam = plan.examFormat;
      _minutes = plan.dailyMinutes;
      _days = {...plan.days};
      _time = TimeOfDay(hour: plan.hour, minute: plan.minute);
    }
  }

  _Page get _page => _pages[_index];

  bool get _valid => switch (_page) {
    _Page.language || _Page.welcome || _Page.start => true,
    _Page.goal =>
      _goal != null &&
          (_goal != StudyGoal.study || _country != null) &&
          (_goal != StudyGoal.exam || _exam != null),
    _Page.minutes => _minutes != null,
    _Page.schedule => _days.isNotEmpty,
  };

  StudyPlan get _plan => StudyPlan(
    goal: _goal!,
    country: _goal == StudyGoal.study ? _country : null,
    examFormat: _goal == StudyGoal.exam ? _exam : null,
    dailyMinutes: _minutes!,
    days: _days,
    hour: _time.hour,
    minute: _time.minute,
  );

  Future<void> _next() async {
    final progress = ProgressScope.of(context);
    // اللغة المعروضة (العربية ولا لغة الهاتف) تتحفظ كاختيار.
    if (_page == _Page.language && !progress.languageChosen) {
      await progress.setLanguage(progress.language);
      if (!mounted) return;
    }
    // الاسم اختياري: خانة فارغة ما تحفظ شي.
    if (_page == _Page.welcome) await progress.setStudentName(_name.text);
    if (!mounted) return;
    if (_index < _pages.length - 1) {
      setState(() => _index++);
      return;
    }
    // آخر صفحة في التعديل: نحفظو ونرجعو.
    final navigator = Navigator.of(context);
    await ProgressScope.of(context).saveStudyPlan(_plan);
    navigator.pop();
  }

  /// آخر خطوة في البداية: الاختبار ولا A0.
  Future<void> _finish({required bool placement}) async {
    final progress = ProgressScope.of(context);
    final navigator = Navigator.of(context);
    if (!placement) await progress.skipPlacement();
    // الحفظ يبدّل الصفحة الرئيسية للتطبيق (البداية ← التبويبات).
    await progress.saveStudyPlan(_plan);
    if (placement) await navigator.push(PlacementScreen.route());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final back = _index > 0
        ? IconButton(
            tooltip: l10n.back,
            onPressed: () => setState(() => _index--),
            icon: const BackButtonIcon(),
          )
        : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editing ? l10n.planTitle : l10n.onboardingTitle),
        leading: widget.editing && _index == 0 ? null : back,
        automaticallyImplyLeading: widget.editing && _index == 0,
        bottom: _pages.length == 1
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(14),
                child: _StepBar(step: _index + 1, total: _pages.length),
              ),
      ),
      body: StepLayout(
        key: ValueKey('onboarding-${_page.name}'),
        header: widget.editing
            ? l10n.stepOf(_index + 1, _pages.length)
            : l10n.onboardingStep(_index + 1, _pages.length),
        bottom: _page == _Page.start
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StepButton(
                    key: const ValueKey('onboarding-placement'),
                    label: l10n.placementTestName,
                    onPressed: () => _finish(placement: true),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    key: const ValueKey('onboarding-a0'),
                    onPressed: () => _finish(placement: false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(
                      l10n.onboardingStartA0(GermanText.isolate('A0')),
                    ),
                  ),
                ],
              )
            : StepButton(
                key: const ValueKey('onboarding-next'),
                label: widget.editing && _index == _pages.length - 1
                    ? l10n.save
                    : l10n.next,
                onPressed: _valid ? _next : null,
              ),
        child: switch (_page) {
          _Page.language => _languagePage(context),
          _Page.welcome => _welcome(context),
          _Page.goal => _goalPage(context),
          _Page.minutes => _minutesPage(context),
          _Page.schedule => _schedulePage(context),
          _Page.start => _startPage(context),
        },
      ),
    );
  }

  Widget _languagePage(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.languageQuestion, style: textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l10n.languageNote, style: textTheme.bodyMedium),
        const SizedBox(height: 12),
        const LanguageOptions(),
      ],
    );
  }

  Widget _welcome(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _WelcomePanel(),
        const SizedBox(height: 24),
        Text(
          l10n.onboardingWelcomeTitle,
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingWelcomeBody(GermanText.isolate('C1')),
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingWelcomeNote,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),
        StudentNameField(controller: _name),
      ],
    );
  }

  static IconData _goalIcon(StudyGoal goal) => switch (goal) {
    StudyGoal.study => Icons.school_outlined,
    StudyGoal.work => Icons.work_outline,
    StudyGoal.exam => Icons.assignment_outlined,
    StudyGoal.travel => Icons.flight_outlined,
    StudyGoal.learning => Icons.favorite_border,
  };

  Widget _goalPage(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.l10n.onboardingGoalQuestion, style: textTheme.titleLarge),
        const SizedBox(height: 12),
        for (final goal in StudyGoal.values) ...[
          _ChoiceTile(
            key: ValueKey('goal-${goal.name}'),
            icon: _goalIcon(goal),
            label: context.l10n.studyGoal(goal),
            selected: _goal == goal,
            onTap: () => setState(() => _goal = goal),
          ),
          if (goal == StudyGoal.study && _goal == StudyGoal.study)
            _Chips(
              children: [
                for (final c in StudyCountry.values)
                  ChoiceChip(
                    key: ValueKey('country-${c.name}'),
                    label: Text(context.l10n.studyCountry(c)),
                    selected: _country == c,
                    onSelected: (_) => setState(() => _country = c),
                  ),
              ],
            ),
          if (goal == StudyGoal.exam && _goal == StudyGoal.exam)
            _Chips(
              children: [
                for (final f in ExamFormat.values)
                  ChoiceChip(
                    key: ValueKey('exam-${f.name}'),
                    label: GermanText(f.label),
                    selected: _exam == f,
                    onSelected: (_) => setState(() => _exam = f),
                  ),
              ],
            ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  Widget _minutesPage(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.onboardingMinutesQuestion,
          style: textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        for (final m in dailyMinuteOptions) ...[
          _ChoiceTile(
            key: ValueKey('minutes-$m'),
            icon: Icons.timer_outlined,
            label: context.l10n.countMinutes(m),
            subtitle: switch (m) {
              10 => context.l10n.minutesLight,
              20 => context.l10n.minutesMedium,
              30 => context.l10n.minutesSerious,
              _ => context.l10n.minutesIntense,
            },
            selected: _minutes == m,
            onTap: () => setState(() => _minutes = m),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  Widget _schedulePage(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.onboardingScheduleQuestion, style: textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(l10n.onboardingScheduleNote, style: textTheme.bodyMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final d in weekdays)
              FilterChip(
                key: ValueKey('day-$d'),
                label: Text(l10n.weekday(d)),
                selected: _days.contains(d),
                onSelected: (on) => setState(() {
                  _days = {..._days};
                  on ? _days.add(d) : _days.remove(d);
                }),
              ),
          ],
        ),
        if (_days.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.onboardingPickDay,
              style: textTheme.bodySmall?.copyWith(color: AppColors.wrong),
            ),
          ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            key: const ValueKey('study-time'),
            leading: const Icon(Icons.schedule),
            title: Text(l10n.onboardingStudyTime),
            trailing: Text(
              '${_time.hour.toString().padLeft(2, '0')}:'
              '${_time.minute.toString().padLeft(2, '0')}',
              textDirection: TextDirection.ltr,
              style: textTheme.titleMedium,
            ),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _time,
              );
              if (picked != null) setState(() => _time = picked);
            },
          ),
        ),
      ],
    );
  }

  Widget _startPage(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.onboardingStartQuestion, style: textTheme.titleLarge),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingStartBody(
            l10n.countQuestions(placementQuestionCount),
            l10n.countMinutes(20),
          ),
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        Text(l10n.onboardingStartNote, style: textTheme.bodySmall),
      ],
    );
  }
}

/// خطوات البداية: خانة لكل خطوة، والكاملين بالأحمر.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    // الرقم مكتوب تحت («الخطوة 2 من 6»).
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Row(
        children: [
          for (var i = 0; i < total; i++)
            Expanded(
              child: AnimatedContainer(
                duration: AppMotion.of(context, AppMotion.normal),
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: i < step ? AppColors.red : AppColors.neutralGray,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

/// بطاقة الترحيب السوداء: اللوغو والاسم و«Lerne Deutsch».
class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel();

  @override
  Widget build(BuildContext context) => BrandPanel(
    borderRadius: BorderRadius.circular(AppRadius.hero),
    waveHeight: 60,
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 52),
    child: const Column(
      children: [
        BrandMark(width: 168),
        SizedBox(height: 16),
        BrandLogo.name(size: 30),
        SizedBox(height: 6),
        BrandSlogan(size: 16),
      ],
    ),
  );
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primarySoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.divider,
          width: selected ? 2 : 1,
        ),
        borderRadius: AppRadius.tileAll,
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.primarySoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: selected ? AppColors.onPrimary : AppColors.primary,
          ),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: selected
            ? const Icon(Icons.check_circle, color: AppColors.primary)
            : null,
        onTap: onTap,
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 8, start: 12),
    child: Wrap(spacing: 8, runSpacing: 8, children: children),
  );
}

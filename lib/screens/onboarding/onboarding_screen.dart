import 'package:material_ui/material_ui.dart';

import '../../l10n/arabic_count.dart';
import '../../l10n/l10n.dart';
import '../../models/app_language.dart';
import '../../models/exam.dart';
import '../../models/study_plan.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/brand.dart';
import '../../widgets/german_text.dart';
import '../../widgets/language_options.dart';
import '../../widgets/step_layout.dart';
import '../placement/placement_screen.dart';

enum _Page { language, welcome, goal, minutes, schedule, start }

/// البداية: لغة الشرح، ترحيب، الهدف، الوقت اليومي، أيام الدراسة ووقتها، ومن بعد
/// اختبار تحديد المستوى ولا البداية من A0. في التعديل (من «حسابي») تتعرض
/// الاختيارات برك.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.editing = false});

  final bool editing;

  /// تعديل الاختيارات من «حسابي».
  static Future<void> edit(BuildContext context) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => const OnboardingScreen(editing: true),
    ),
  );

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final List<_Page> _pages = widget.editing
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final progress = ProgressScope.of(context);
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
    // إذن الإشعارات بعد ما يختار وقت الدراسة (موش قبل، باش يفهم علاش).
    if (_page == _Page.schedule) {
      await progress.reminders.requestPermission();
      if (!mounted) return;
    }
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
    final back = _index > 0
        ? IconButton(
            tooltip: 'رجوع',
            onPressed: () => setState(() => _index--),
            icon: const BackButtonIcon(),
          )
        : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editing ? 'أهدافي ووقتي' : 'مرحباً'),
        leading: widget.editing && _index == 0 ? null : back,
        automaticallyImplyLeading: widget.editing && _index == 0,
      ),
      body: StepLayout(
        key: ValueKey('onboarding-${_page.name}'),
        header: widget.editing
            ? '${_index + 1} من ${_pages.length}'
            : 'الخطوة ${_index + 1} من ${_pages.length}',
        bottom: _page == _Page.start
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StepButton(
                    key: const ValueKey('onboarding-placement'),
                    label: 'اختبار تحديد المستوى',
                    onPressed: () => _finish(placement: true),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    key: const ValueKey('onboarding-a0'),
                    onPressed: () => _finish(placement: false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text('أبدأ من الصفر (${GermanText.isolate('A0')})'),
                  ),
                ],
              )
            : StepButton(
                key: const ValueKey('onboarding-next'),
                label: widget.editing && _index == _pages.length - 1
                    ? 'حفظ'
                    : 'التالي',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        const Center(child: BrandLogo(size: 30)),
        const SizedBox(height: 24),
        Text(
          'أهلاً بك في Deutsch Master!',
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        Text(
          'تتعلّم الألمانية هنا خطوة بخطوة، من الصفر حتى ${GermanText.isolate('C1')}: '
          'دروس قصيرة، ومفردات بالصوت، ونصوص للقراءة، وامتحانات.',
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        Text(
          'أجب عن أسئلة قليلة حتى نجهّز لك خطّتك.',
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium,
        ),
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
        Text('لماذا تتعلّم الألمانية؟', style: textTheme.titleLarge),
        const SizedBox(height: 12),
        for (final goal in StudyGoal.values) ...[
          _ChoiceTile(
            key: ValueKey('goal-${goal.name}'),
            icon: _goalIcon(goal),
            label: goal.label,
            selected: _goal == goal,
            onTap: () => setState(() => _goal = goal),
          ),
          if (goal == StudyGoal.study && _goal == StudyGoal.study)
            _Chips(
              children: [
                for (final c in StudyCountry.values)
                  ChoiceChip(
                    key: ValueKey('country-${c.name}'),
                    label: Text(c.label),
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
        Text('كم دقيقة تريد أن تتعلّم كل يوم؟', style: textTheme.titleLarge),
        const SizedBox(height: 12),
        for (final m in dailyMinuteOptions) ...[
          _ChoiceTile(
            key: ValueKey('minutes-$m'),
            icon: Icons.timer_outlined,
            label: countOf(m, Nouns.minute),
            subtitle: switch (m) {
              10 => 'خفيف',
              20 => 'متوسّط',
              30 => 'جادّ',
              _ => 'مكثّف',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('متى تتعلّم؟', style: textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          'اختر أيام الدراسة ووقتها. نذكّرك في هذه الأيام وهذا الوقت.',
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final d in weekdayNames.keys)
              FilterChip(
                key: ValueKey('day-$d'),
                label: Text(weekdayNames[d]!),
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
              'اختر يوماً واحداً على الأقل.',
              style: textTheme.bodySmall?.copyWith(color: AppColors.wrong),
            ),
          ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            key: const ValueKey('study-time'),
            leading: const Icon(Icons.schedule),
            title: const Text('وقت الدراسة'),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('من أين تبدأ؟', style: textTheme.titleLarge),
        const SizedBox(height: 12),
        Text(
          'إذا كنت تعرف شيئاً من الألمانية، فاختبار تحديد المستوى '
          '(40 سؤالاً، نحو 20 دقيقة) يقترح عليك المستوى المناسب. وإذا كنت '
          'مبتدئاً، فابدأ من الصفر.',
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        Text(
          'يمكنك تغيير أهدافك ووقتك لاحقاً من «حسابي».',
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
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
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(label),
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

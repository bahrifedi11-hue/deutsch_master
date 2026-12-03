import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

/// هيكل خطوة في الدرس: عنوان صغير، محتوى يتسكرول، وزرّ تحت.
class StepLayout extends StatelessWidget {
  const StepLayout({
    super.key,
    required this.header,
    required this.child,
    required this.bottom,
  });

  final String header;
  final Widget child;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                header,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: bottom,
          ),
        ),
      ],
    );
  }
}

/// الزرّ الرئيسي تحت كل خطوة.
class StepButton extends StatelessWidget {
  const StepButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(
          fontFamily: 'Tajawal',
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      child: Text(label),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'app_card.dart';
import 'whole_words.dart';

/// سطر في بطاقة أدوات المطوّر.
class DevToolRow {
  const DevToolRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;
}

/// بطاقة أدوات المطوّر (debug برك): سوداء، أيقونات ذهبية، والأزرار حمراء
/// ولا ذهبية.
class DevToolsCard extends StatelessWidget {
  const DevToolsCard({super.key, required this.rows});

  final List<DevToolRow> rows;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: CardTone.dark,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.onDarkFaint),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.onDarkFaint),
                    ),
                    child: Icon(
                      rows[i].icon,
                      color: AppColors.rewardOnDark,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: WholeWords(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rows[i].title,
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.onDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            rows[i].subtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.onDarkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  rows[i].trailing,
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

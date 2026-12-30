import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/skill_page.dart';
import '../splash/splash_screen.dart';

/// اسم التطبيق كيف يتعرض (بمسافة، كيف على الهاتف).
const _appName = 'Deutsch Master';

/// في «حسابي»: الرابط لـ«حول التطبيق».
class AboutTile extends StatelessWidget {
  const AboutTile({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      key: const ValueKey('about-tile'),
      onTap: () => AboutScreen.open(context),
      child: CardTitle(
        icon: Icons.info_outline,
        title: context.l10n.aboutTitle,
        trailing: Icon(
          Icons.chevron_right,
          key: const ValueKey('about-open'),
          semanticLabel: context.l10n.aboutOpen,
        ),
      ),
    );
  }
}

/// «حول التطبيق»: وصف قصير، صور المفردات وترخيصها، وتراخيص البرمجيات.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const AboutScreen()));

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: SkillAppBar(title: Text(context.l10n.aboutTitle)),
      body: ListView(
        padding: EdgeInsets.only(
          bottom: 24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          BrandPanel(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
            child: Column(
              children: [
                const BrandMark(width: 120),
                const SizedBox(height: 12),
                const BrandLogo.name(size: 26),
                const SizedBox(height: 8),
                Text(
                  context.l10n.aboutDescription,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  key: const ValueKey('about-intro'),
                  onPressed: () => SplashScreen.openReplay(context),
                  icon: const Icon(Icons.play_circle_outline),
                  label: Text(context.l10n.aboutWatchIntro),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageHorizontal,
            ),
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CardTitle(
                    icon: Icons.image_outlined,
                    title: context.l10n.aboutImagesTitle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.aboutFluentEmojiCredit,
                    key: const ValueKey('about-fluent-credit'),
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: OutlinedButton.icon(
                      key: const ValueKey('about-licenses'),
                      onPressed: () => showLicensePage(
                        context: context,
                        applicationName: _appName,
                      ),
                      icon: const Icon(Icons.description_outlined),
                      label: Text(context.l10n.aboutLicenses),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

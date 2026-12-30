import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../widgets/app_card.dart';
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(icon: Icons.info_outline, title: context.l10n.aboutTitle),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('about-open'),
              onPressed: () => AboutScreen.open(context),
              icon: const Icon(Icons.chevron_left),
              label: Text(context.l10n.aboutOpen),
            ),
          ),
        ],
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
      appBar: AppBar(title: Text(context.l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _appName,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  context.l10n.aboutDescription,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  key: const ValueKey('about-intro'),
                  onPressed: () => SplashScreen.openReplay(context),
                  icon: const Icon(Icons.play_circle_outline),
                  label: Text(context.l10n.aboutWatchIntro),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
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
        ],
      ),
    );
  }
}

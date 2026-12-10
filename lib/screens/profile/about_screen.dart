import 'package:material_ui/material_ui.dart';

import '../../services/licenses.dart';
import '../../widgets/app_card.dart';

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
          const CardTitle(icon: Icons.info_outline, title: 'حول التطبيق'),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('about-open'),
              onPressed: () => AboutScreen.open(context),
              icon: const Icon(Icons.chevron_left),
              label: const Text('عرض'),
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

  static Future<void> open(BuildContext context) => Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
  );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('حول التطبيق')),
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
                  'تعلّم اللغة الألمانية من المستوى A0 إلى C1، للناطقين '
                  'بالعربية.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const CardTitle(
                  icon: Icons.image_outlined,
                  title: 'الصور والتراخيص',
                ),
                const SizedBox(height: 8),
                Text(
                  fluentEmojiCredit,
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
                    label: const Text('نصوص التراخيص'),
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

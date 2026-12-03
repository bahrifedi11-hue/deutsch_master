import 'package:material_ui/material_ui.dart';

/// صفحة مؤقتة فيها العنوان فقط، للتبويبات اللي ما تبناتش بعد.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const SizedBox.expand(),
    );
  }
}

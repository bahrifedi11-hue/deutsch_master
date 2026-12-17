import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../widgets/app_nav_bar.dart';
import 'exams/exams_screen.dart';
import 'home/home_screen.dart';
import 'learn/learn_screen.dart';
import 'profile/profile_screen.dart';

/// الهيكل الرئيسي: الشريط السفلي بأربع تبويبات.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = <Widget>[
    HomeScreen(),
    LearnScreen(),
    ExamsScreen(),
    ProfileScreen(),
  ];

  static List<AppNavItem> _items(AppLocalizations l10n) => [
    AppNavItem(
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: l10n.navHome,
    ),
    AppNavItem(
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
      label: l10n.navLearn,
    ),
    AppNavItem(
      icon: Icons.assignment_outlined,
      selectedIcon: Icons.assignment,
      label: l10n.navExams,
    ),
    AppNavItem(
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      label: l10n.navProfile,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack يحافظ على حالة كل تبويب عند التنقّل.
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: AppNavBar(
        items: _items(context.l10n),
        selectedIndex: _index,
        onSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}

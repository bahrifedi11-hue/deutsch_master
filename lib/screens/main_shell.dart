import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../widgets/app_nav_bar.dart';
import 'exams/exams_screen.dart';
import 'home/home_screen.dart';
import 'learn/learn_screen.dart';
import 'profile/profile_screen.dart';
import 'progress/progress_screen.dart';

/// الهيكل الرئيسي: الشريط السفلي بخمس تبويبات.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  /// يحلّ تبويب «حسابي» (من صورة الحساب في الرئيسية).
  static void openProfile(BuildContext context) => context
      .findAncestorStateOfType<_MainShellState>()
      ?._select(_MainShellState._pages.length - 1);

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _select(int index) => setState(() => _index = index);

  static const _pages = <Widget>[
    HomeScreen(),
    LearnScreen(),
    ExamsScreen(),
    ProgressScreen(),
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
      icon: Icons.insights_outlined,
      selectedIcon: Icons.insights,
      label: l10n.navProgress,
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
      body: IndexedStack(
        index: _index,
        children: [
          // التبويب المخبّي بلا حركة: المكافآت تستنّى حتى يشوفها الطالب.
          for (final (i, page) in _pages.indexed)
            TickerMode(enabled: i == _index, child: page),
        ],
      ),
      bottomNavigationBar: AppNavBar(
        items: _items(context.l10n),
        selectedIndex: _index,
        onSelected: _select,
      ),
    );
  }
}

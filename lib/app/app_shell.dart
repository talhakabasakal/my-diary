import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization.dart';
import '../core/status_colors.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.colors.outlineVariant)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 1),
          child: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) =>
                navigationShell.goBranch(index, initialLocation: true),
            destinations: [
              for (final (icon, selectedIcon, label) in [
                (Icons.home_outlined, Icons.home, l10n.navHome),
                (
                  Icons.calendar_month_outlined,
                  Icons.calendar_month,
                  l10n.navCalendar,
                ),
                (Icons.bar_chart, Icons.bar_chart, l10n.navStats),
                (Icons.person_outline, Icons.person, l10n.navProfile),
              ])
                NavigationDestination(
                  icon: Icon(icon),
                  selectedIcon: Icon(selectedIcon),
                  label: label,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

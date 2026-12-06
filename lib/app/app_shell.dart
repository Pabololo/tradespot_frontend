import 'package:material_ui/material_ui.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/markets/presentation/markets_screen.dart';
import '../features/portfolio/presentation/portfolio_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const _pages = [DashboardScreen(), MarketsScreen(), PortfolioScreen()];

  static const _destinations = [
    _AppDestination(label: 'Panel', icon: Icons.dashboard_outlined),
    _AppDestination(label: 'Mercados', icon: Icons.show_chart),
    _AppDestination(
      label: 'Cartera',
      icon: Icons.account_balance_wallet_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 700;

        return Scaffold(
          appBar: AppBar(title: Text(_destinations[_selectedIndex].label)),
          body: Row(
            children: [
              if (isWide) ...[
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    for (final destination in _destinations)
                      NavigationRailDestination(
                        icon: Icon(destination.icon),
                        label: Text(destination.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
              ],
              Expanded(child: _pages[_selectedIndex]),
            ],
          ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                  destinations: [
                    for (final destination in _destinations)
                      NavigationDestination(
                        icon: Icon(destination.icon),
                        label: destination.label,
                      ),
                  ],
                ),
        );
      },
    );
  }

  void _selectPage(int index) {
    setState(() => _selectedIndex = index);
  }
}

class _AppDestination {
  const _AppDestination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

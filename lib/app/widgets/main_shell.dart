import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils/responsive_helper.dart';

class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  bool _isRailExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);
    final currentPath = GoRouterState.of(context).uri.path;

    return Scaffold(
      body: SafeArea(
        child: isDesktop
            ? Row(
                children: [
                  // Compact black sidebar that expands on hover
                  MouseRegion(
                    onEnter: (_) => setState(() => _isRailExpanded = true),
                    onExit: (_) => setState(() => _isRailExpanded = false),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      width: _isRailExpanded ? 220 : 80,
                      color: Theme.of(context).colorScheme.surface,
                      child: NavigationRail(
                        extended: _isRailExpanded,
                        backgroundColor: Colors.transparent,
                        selectedIndex: _getSelectedIndex(currentPath),
                        onDestinationSelected: (index) =>
                            _onDestinationSelected(context, index),
                        leading: Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: _buildBrand(context),
                        ),
                        labelType: _isRailExpanded
                            ? NavigationRailLabelType.none
                            : NavigationRailLabelType.selected,
                        destinations: const [
                          NavigationRailDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home),
                            label: Text('Home'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.menu_book_outlined),
                            selectedIcon: Icon(Icons.menu_book),
                            label: Text('Classes'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.search_outlined),
                            selectedIcon: Icon(Icons.search),
                            label: Text('Search'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.assignment_outlined),
                            selectedIcon: Icon(Icons.assignment),
                            label: Text('Assignments'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.person_outline),
                            selectedIcon: Icon(Icons.person),
                            label: Text('Profile'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const VerticalDivider(thickness: 1, width: 1),
                  Expanded(child: widget.child),
                ],
              )
            : widget.child,
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
              selectedIndex: _getSelectedIndex(currentPath),
              onDestinationSelected: (index) =>
                  _onDestinationSelected(context, index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book),
                  label: 'Classes',
                ),
                NavigationDestination(
                  icon: Icon(Icons.search_outlined),
                  selectedIcon: Icon(Icons.search),
                  label: 'Search',
                ),
                NavigationDestination(
                  icon: Icon(Icons.assignment_outlined),
                  selectedIcon: Icon(Icons.assignment),
                  label: 'Assignments',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
    );
  }

  Widget _buildBrand(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: _isRailExpanded
          ? Row(
              key: const ValueKey('expanded_brand'),
              children: [
                const SizedBox(width: 16),
                CircleAvatar(
                  radius: 16,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    Icons.school_rounded,
                    size: 18,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Teaching',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            )
          : CircleAvatar(
              key: const ValueKey('collapsed_brand'),
              radius: 18,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(
                Icons.school_rounded,
                size: 20,
                color: colorScheme.primary,
              ),
            ),
    );
  }

  int _getSelectedIndex(String path) {
    if (path.startsWith('/home')) return 0;
    if (path.startsWith('/explore')) return 1;
    if (path.startsWith('/search')) return 2;
    if (path.startsWith('/bookmarks')) return 3;
    if (path.startsWith('/profile')) return 4;
    return 0;
  }

  void _onDestinationSelected(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/explore');
        break;
      case 2:
        context.go('/search');
        break;
      case 3:
        context.go('/bookmarks');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }
}

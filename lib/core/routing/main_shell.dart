import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../presentation/widgets/navbar/app_button_nav.dart';
import '../theme/app_colors.dart';

/// The frame shown for every authenticated screen: the selected tab on top,
/// the bottom navigation bar below.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  // Same order as the branches in the router.
  static const _items = [
    AppBottomNavItem(label: 'Home', icon: Icons.home_outlined, activeIcon: Icons.home),
    AppBottomNavItem(label: 'Permits', icon: Icons.assignment_outlined, activeIcon: Icons.assignment),
    AppBottomNavItem(label: 'Review', icon: Icons.description_outlined, activeIcon: Icons.description),
    AppBottomNavItem(label: 'Profile', icon: Icons.person_outline, activeIcon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: navigationShell,
      bottomNavigationBar: AppBottomNav(
        items: _items,
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          // Tapping the tab you are already on returns to that tab's first page.
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
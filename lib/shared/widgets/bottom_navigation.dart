import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

/// Descriptor for an item in [BottomNavigation].
class BottomNavItemData {
  const BottomNavItemData({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

/// Reusable bottom navigation bar with active/inactive states and smooth Material 3 styling.
class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = defaultItems,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItemData> items;

  static const List<BottomNavItemData> defaultItems = [
    BottomNavItemData(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    BottomNavItemData(
      label: 'Orders',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long_rounded,
    ),
    BottomNavItemData(
      label: 'About',
      icon: Icons.info_outline_rounded,
      activeIcon: Icons.info_rounded,
    ),
    BottomNavItemData(
      label: 'Contact',
      icon: Icons.support_agent_outlined,
      activeIcon: Icons.support_agent_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 14,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: onTap,
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          indicatorColor: AppColors.lightBackground,
          height: 66,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: items.map((item) {
            return NavigationDestination(
              icon: Icon(
                item.icon,
                color: AppColors.secondaryText,
              ),
              selectedIcon: Icon(
                item.activeIcon,
                color: AppColors.primary,
              ),
              label: item.label,
            );
          }).toList(),
        ),
      ),
    );
  }
}

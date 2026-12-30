import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../theme/cooksmart_theme.dart';

class CookSmartBottomNav extends StatelessWidget {
  const CookSmartBottomNav({
    super.key,
    required this.currentTab,
    required this.onSelectTab,
  });

  final CookSmartTab currentTab;
  final ValueChanged<CookSmartTab> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CookSmartColors.surfaceNav,
        border: Border(
          top: BorderSide(color: CookSmartColors.outline, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: CookSmartSpace.sm,
            vertical: CookSmartSpace.sm,
          ),
          child: Row(
            children: [
              _NavItem(
                label: 'Home',
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                isActive: currentTab == CookSmartTab.home,
                onTap: () => onSelectTab(CookSmartTab.home),
              ),
              _NavItem(
                label: 'Ingredients',
                icon: Icons.kitchen_outlined,
                activeIcon: Icons.kitchen_rounded,
                isActive: currentTab == CookSmartTab.ingredients,
                onTap: () => onSelectTab(CookSmartTab.ingredients),
              ),
              _NavItem(
                label: 'Recipe',
                icon: Icons.menu_book_outlined,
                activeIcon: Icons.menu_book_rounded,
                isActive: currentTab == CookSmartTab.recipe,
                onTap: () => onSelectTab(CookSmartTab.recipe),
              ),
              _NavItem(
                label: 'Saved',
                icon: Icons.bookmark_outline_rounded,
                activeIcon: Icons.bookmark_rounded,
                isActive: currentTab == CookSmartTab.saved,
                onTap: () => onSelectTab(CookSmartTab.saved),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        isActive ? CookSmartColors.primary : CookSmartColors.navInactive;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(CookSmartRadius.md),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: CookSmartSpace.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isActive ? activeIcon : icon,
                  size: 22,
                  color: color,
                ),
                const SizedBox(height: CookSmartSpace.xs),
                Text(
                  label,
                  style: CookSmartText.labelSm(color: color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

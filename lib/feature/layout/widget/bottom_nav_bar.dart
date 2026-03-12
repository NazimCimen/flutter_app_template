part of '../view/app_layout.dart';

class _CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onNavTap;

  const _CustomBottomNavigationBar({required this.currentIndex, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(top: BorderSide(color: colorScheme.outline.withValues(alpha: 0.1), width: 0.5)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItemWidget(
                index: 0,
                unselectedIcon: Icons.home_outlined,
                selectedIcon: Icons.home_rounded,
                label: 'Page 1',
                isSelected: currentIndex == 0,
                onTap: () => onNavTap(0),
              ),
              _NavItemWidget(
                index: 1,
                unselectedIcon: Icons.receipt_long_outlined,
                selectedIcon: Icons.receipt_long,
                label: 'Page 2',
                isSelected: currentIndex == 1,
                onTap: () => onNavTap(1),
              ),
              _NavItemWidget(
                index: 2,
                unselectedIcon: Icons.shopping_bag_outlined,
                selectedIcon: Icons.shopping_bag,
                label: 'Page 3',
                isSelected: currentIndex == 2,
                onTap: () => onNavTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItemWidget extends StatelessWidget {
  final int index;
  final IconData unselectedIcon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItemWidget({
    required this.index,
    required this.unselectedIcon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary.withValues(alpha: 0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon,
              color: isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.5),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

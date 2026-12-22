import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final items = const [
      _NavItemData(
        label: AppStrings.navJap,
        icon: Icons.self_improvement_outlined,
        activeIcon: Icons.self_improvement,
      ),
      _NavItemData(
        label: AppStrings.navMantras,
        icon: Icons.menu_book_outlined,
        activeIcon: Icons.menu_book,
      ),
      _NavItemData(
        label: AppStrings.navProgress,
        icon: Icons.bar_chart_outlined,
        activeIcon: Icons.bar_chart,
      ),
      _NavItemData(
        label: AppStrings.navSettings,
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.outlineVariant,
            width: AppSpacing.borderThin,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.mobileMaxWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterSm,
                vertical: AppSpacing.gutterXs,
              ),
              child: Row(
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final isSelected = index == currentIndex;
                  final fg = isSelected
                      ? colors.activeAccentText
                      : colors.onSurfaceVariant;
                  return Expanded(
                    child: Semantics(
                      selected: isSelected,
                      button: true,
                      label: item.label,
                      child: InkWell(
                        onTap: () => onTap(index),
                        borderRadius: AppRadius.brMd,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: AppSpacing.navItemHeight,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                isSelected ? item.activeIcon : item.icon,
                                size: AppSpacing.navIconSize,
                                color: fg,
                              ),
                              const SizedBox(height: AppSpacing.gutterXs),
                              Text(
                                item.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.labelSm.copyWith(
                                  color: fg,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

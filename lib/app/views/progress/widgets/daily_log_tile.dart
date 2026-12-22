import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../widgets/app_surface_card.dart';

/// Interactive card linking to the Daily Chanting Log screen.
class DailyLogTile extends StatelessWidget {
  const DailyLogTile({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterXl,
        vertical: AppSpacing.gutterLg,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.dailyLogTitle,
                  style: AppTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                Text(
                  AppStrings.dailyLogSubtitle,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Icon(
            Icons.chevron_right_rounded,
            size: AppSpacing.iconLg,
            color: colors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

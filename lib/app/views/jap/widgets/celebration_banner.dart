import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Marigold milestone banner shown strictly when a 108-bead mala finishes.
class CelebrationBanner extends StatelessWidget {
  const CelebrationBanner({
    super.key,
    required this.onDismiss,
  });

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterLg,
        vertical: AppSpacing.gutterMd,
      ),
      decoration: BoxDecoration(
        color: colors.marigoldSoft,
        borderRadius: AppRadius.brLg,
        border: Border.all(
          color: colors.marigold,
          width: AppSpacing.borderThin,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.celebrationBadgeSize,
            height: AppSpacing.celebrationBadgeSize,
            decoration: BoxDecoration(
              color: colors.marigold,
              borderRadius: AppRadius.brFull,
            ),
            child: Icon(
              Icons.auto_awesome,
              size: AppSpacing.iconMd,
              color: colors.onMarigold,
            ),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.malaCompleteTitle,
                  style: AppTypography.labelLg.copyWith(
                    color: colors.onMarigoldSoft,
                  ),
                ),
                Text(
                  AppStrings.malaCompleteSubtitle,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onMarigoldSoft,
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            button: true,
            label: AppStrings.a11yDismissCelebration,
            child: InkWell(
              onTap: onDismiss,
              borderRadius: AppRadius.brFull,
              child: SizedBox(
                width: AppSpacing.minTouchTarget,
                height: AppSpacing.minTouchTarget,
                child: Icon(
                  Icons.close,
                  size: AppSpacing.iconMd,
                  color: colors.onMarigoldSoft,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../widgets/app_pill_button.dart';

/// Confirmation dialog for resetting the current mala back to 0 beads.
class ResetMalaDialog extends StatelessWidget {
  const ResetMalaDialog({
    super.key,
    required this.onConfirm,
  });

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Dialog(
      backgroundColor: colors.isDark ? colors.surfaceContainer : colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.brLg),
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppSpacing.resetModalMaxWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterXl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.resetDialogTitle,
                style: AppTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text(
                AppStrings.resetDialogBody,
                style: AppTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AppSpacing.gutterSm,
                  runSpacing: AppSpacing.gutterSm,
                  children: [
                    AppPillButton(
                      label: AppStrings.keepCount,
                      variant: AppPillVariant.softSurface,
                      horizontalPadding: AppSpacing.gutterLg,
                      textStyle: AppTypography.labelLg,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    AppPillButton(
                      label: AppStrings.resetToZero,
                      variant: AppPillVariant.primary,
                      horizontalPadding: AppSpacing.gutterLg,
                      textStyle: AppTypography.labelLg,
                      onPressed: () {
                        Navigator.of(context).pop();
                        onConfirm();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

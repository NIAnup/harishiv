import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/user_settings.dart';
import '../../../widgets/app_pill_button.dart';
import '../../../widgets/app_segmented_control.dart';
import '../../../widgets/app_surface_card.dart';

/// WhatsApp-style private Google Drive backup card (never forced sign-up).
class DriveBackupCard extends StatelessWidget {
  const DriveBackupCard({
    super.key,
    required this.backupInfo,
    required this.onBackupNow,
    required this.onRestore,
    required this.onFrequencyChanged,
  });

  final BackupInfo backupInfo;
  final VoidCallback onBackupNow;
  final VoidCallback onRestore;
  final ValueChanged<AutoBackupFrequency> onFrequencyChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppSpacing.backupBadgeSize,
                height: AppSpacing.backupBadgeSize,
                decoration: BoxDecoration(
                  color: colors.saffronSoft,
                  borderRadius: AppRadius.brFull,
                ),
                child: Icon(
                  Icons.cloud_done_outlined,
                  size: AppSpacing.iconXl,
                  color: colors.onSaffronSoft,
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.backupTitle,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(
                      AppStrings.backupPrivacyNote,
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          // Status Box
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterLg,
              vertical: AppSpacing.gutterMd,
            ),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: AppRadius.brMd,
              border: Border.all(
                color: colors.outlineVariant,
                width: AppSpacing.borderThin,
              ),
            ),
            child: Column(
              children: [
                _StatusRow(
                  label: AppStrings.lastBackup,
                  value: backupInfo.lastBackupLabel,
                  style: AppTypography.labelMd.copyWith(
                    color: colors.onSurface,
                    fontFeatures: AppTypography.tabularFigures,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                _StatusRow(
                  label: AppStrings.backupSize,
                  value: backupInfo.backupSizeLabel,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurface,
                    fontFeatures: AppTypography.tabularFigures,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                _StatusRow(
                  label: AppStrings.googleAccount,
                  value: backupInfo.accountEmail,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: AppPillButton(
                  label: AppStrings.backUpNow,
                  variant: AppPillVariant.primary,
                  horizontalPadding: AppSpacing.gutterMd,
                  expand: true,
                  onPressed: onBackupNow,
                ),
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              Expanded(
                child: AppPillButton(
                  label: AppStrings.restore,
                  variant: AppPillVariant.secondary,
                  horizontalPadding: AppSpacing.gutterMd,
                  expand: true,
                  onPressed: onRestore,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Text(
            AppStrings.autoBackupLabel,
            style: AppTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          AppSegmentedControl<AutoBackupFrequency>(
            options: AutoBackupFrequency.values,
            selected: backupInfo.autoBackupFrequency,
            labelBuilder: (f) => f.label,
            onSelected: onFrequencyChanged,
            backgroundColor: colors.surface,
            pillHeight: AppSpacing.compactPillHeight,
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.label,
    required this.value,
    required this.style,
  });

  final String label;
  final String value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.labelSm.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: AppSpacing.gutterSm),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                value,
                maxLines: 1,
                style: style,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

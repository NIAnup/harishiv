import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/playback_state.dart';
import '../../../widgets/app_pill_button.dart';

/// Calm inline banner for missing audio/voice errors or audio interruptions.
class PlaybackStatusBanner extends StatelessWidget {
  const PlaybackStatusBanner({
    super.key,
    this.error,
    this.interruptionNotice,
    required this.onFallbackToSpeech,
    required this.onRetry,
  });

  final PlaybackError? error;
  final String? interruptionNotice;
  final VoidCallback onFallbackToSpeech;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (error != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.gutterLg),
        decoration: BoxDecoration(
          color: colors.terracottaSoft,
          borderRadius: AppRadius.brLg,
          border: Border.all(
            color: colors.terracotta,
            width: AppSpacing.borderThin,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: AppSpacing.iconMd,
                  color: colors.onTerracottaSoft,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: Text(
                    error!.title,
                    style: AppTypography.labelLg.copyWith(
                      color: colors.onTerracottaSoft,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              error!.message,
              style: AppTypography.bodyMd.copyWith(
                color: colors.onTerracottaSoft,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Wrap(
              spacing: AppSpacing.gutterSm,
              runSpacing: AppSpacing.gutterSm,
              children: [
                if (error!.canFallbackToSpeech)
                  AppPillButton(
                    label: AppStrings.readAloudButton,
                    icon: Icons.record_voice_over_outlined,
                    variant: AppPillVariant.primary,
                    horizontalPadding: AppSpacing.gutterLg,
                    onPressed: onFallbackToSpeech,
                  ),
                AppPillButton(
                  label: AppStrings.retryButton,
                  variant: AppPillVariant.secondary,
                  horizontalPadding: AppSpacing.gutterLg,
                  onPressed: onRetry,
                ),
              ],
            ),
          ],
        ),
      );
    }

    if (interruptionNotice != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterLg,
          vertical: AppSpacing.gutterMd,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: AppRadius.brMd,
          border: Border.all(
            color: colors.outlineVariant,
            width: AppSpacing.borderThin,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.pause_circle_outline_rounded,
              size: AppSpacing.iconMd,
              color: colors.activeAccentText,
            ),
            const SizedBox(width: AppSpacing.gutterSm),
            Expanded(
              child: Text(
                interruptionNotice!,
                style: AppTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

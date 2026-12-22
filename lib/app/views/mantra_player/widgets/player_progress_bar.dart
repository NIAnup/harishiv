import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';

/// Audio progress bar showing elapsed & total time (no percentages).
class PlayerProgressBar extends StatelessWidget {
  const PlayerProgressBar({
    super.key,
    required this.progressFraction,
    required this.elapsedSeconds,
    required this.durationSeconds,
  });

  final double progressFraction;
  final int elapsedSeconds;
  final int durationSeconds;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: [
        ClipRRect(
          borderRadius: AppRadius.brFull,
          child: SizedBox(
            height: AppSpacing.progressBarHeight,
            width: double.infinity,
            child: Stack(
              children: [
                ColoredBox(
                  color: colors.surfaceContainerHigh,
                  child: const SizedBox.expand(),
                ),
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progressFraction.clamp(0.0, 1.0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.saffron,
                      borderRadius: AppRadius.brFull,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterXs),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              NumberFormatter.durationMmSs(elapsedSeconds),
              style: AppTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
                fontFeatures: AppTypography.tabularFigures,
              ),
            ),
            Text(
              NumberFormatter.durationMmSs(durationSeconds),
              style: AppTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
                fontFeatures: AppTypography.tabularFigures,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

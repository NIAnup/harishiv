import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../models/daily_log.dart';
import '../../../widgets/app_surface_card.dart';

/// Year tab card displaying the 14×7 chanting heatmap with count-based legend.
class YearlyHeatmapCard extends StatelessWidget {
  const YearlyHeatmapCard({
    super.key,
    required this.summary,
  });

  final ProgressSummary summary;

  Color _levelColor(AppColorScheme colors, int level) {
    return switch (level) {
      0 => colors.surfaceContainerHigh,
      1 => colors.terracotta.withValues(alpha: AppColors.opacityHeatmapLow),
      2 => colors.saffron,
      _ => colors.marigold,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.yearPractice,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      NumberFormatter.chantsAndMalas(
                        summary.yearTotalChants,
                        summary.yearMalas,
                      ),
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                        fontFeatures: AppTypography.tabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${summary.yearActiveDays} active days',
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                  fontFeatures: AppTypography.tabularFigures,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterXs),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 14,
                crossAxisSpacing: AppSpacing.gutterXs,
                mainAxisSpacing: AppSpacing.gutterXs,
              ),
              itemCount: summary.heatmapLevels.length,
              itemBuilder: (context, index) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: _levelColor(colors, summary.heatmapLevels[index]),
                    borderRadius: AppRadius.brHeatmap,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.zeroChants,
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              Row(
                children: [
                  for (int lvl = 0; lvl < 4; lvl++) ...[
                    Container(
                      width: AppSpacing.heatmapLegendSize,
                      height: AppSpacing.heatmapLegendSize,
                      decoration: BoxDecoration(
                        color: _levelColor(colors, lvl),
                        borderRadius: AppRadius.brXs,
                      ),
                    ),
                    if (lvl < 3) const SizedBox(width: AppSpacing.gutterXs),
                  ],
                ],
              ),
              Text(
                AppStrings.maxBucketChants,
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                  fontFeatures: AppTypography.tabularFigures,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

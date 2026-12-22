import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../models/daily_log.dart';
import '../../../widgets/app_surface_card.dart';

/// Week tab card with a 7-day actual-count bar chart (no percentages).
class WeeklyBarChartCard extends StatelessWidget {
  const WeeklyBarChartCard({
    super.key,
    required this.summary,
  });

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final peak = summary.weekPeak <= 0 ? 1 : summary.weekPeak;

    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.thisWeek,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      NumberFormatter.chantsAndMalas(
                        summary.weekTotalChants,
                        summary.weekMalas,
                      ),
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                        fontFeatures: AppTypography.tabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterSm,
                  vertical: AppSpacing.gutterXs,
                ),
                decoration: BoxDecoration(
                  color: colors.marigoldSoft,
                  borderRadius: AppRadius.brFull,
                ),
                child: Text(
                  'Peak: ${NumberFormatter.withCommas(summary.weekPeak)}',
                  style: AppTypography.labelSm.copyWith(
                    color: colors.onMarigoldSoft,
                    fontFeatures: AppTypography.tabularFigures,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          SizedBox(
            height: AppSpacing.weeklyChartHeight,
            child: Padding(
              padding: const EdgeInsets.only(top: AppSpacing.gutterMd),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: summary.weeklyBars.map((bar) {
                  final barHeight =
                      (bar.chants / peak) * AppSpacing.weeklyBarMaxHeight;
                  final barColor = bar.isPeak
                      ? colors.marigold
                      : bar.isToday
                          ? colors.deepSaffron
                          : bar.isLow
                              ? colors.terracotta
                              : colors.saffron;
                  final emphasizeLabel = bar.isPeak || bar.isToday;
                  final labelColor = emphasizeLabel
                      ? colors.onSurface
                      : colors.onSurfaceVariant;

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterXs / 2,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${bar.chants}',
                              style: AppTypography.labelSm.copyWith(
                                color: labelColor,
                                fontFeatures: AppTypography.tabularFigures,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterXs),
                          Container(
                            width: AppSpacing.weeklyBarMaxWidth,
                            height: barHeight,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: AppRadius.brTopSm,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterXs),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              bar.dayLabel,
                              style: AppTypography.labelSm.copyWith(
                                color: labelColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

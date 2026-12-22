import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../models/daily_log.dart';
import '../../../widgets/app_surface_card.dart';

/// 2×2 grid of all-time count metrics (actual counts only, no percentages).
class MetricSummaryGrid extends StatelessWidget {
  const MetricSummaryGrid({
    super.key,
    required this.summary,
  });

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                label: AppStrings.metricTotalChants,
                value: NumberFormatter.withCommas(summary.totalAllTimeChants),
                subtitle: AppStrings.metricTotalSubtitle,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: _MetricCard(
                label: AppStrings.metricMalas,
                value: NumberFormatter.withCommas(summary.totalAllTimeMalas),
                subtitle: AppStrings.metricMalasSubtitle,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                label: AppStrings.metricBestDay,
                value: NumberFormatter.withCommas(summary.bestDayChants),
                subtitle: summary.bestDaySubtitle,
                tabularSubtitle: true,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: _MetricCard(
                label: AppStrings.metricLongestStreak,
                value: '${summary.longestStreakDays} days',
                subtitle: 'Current: ${summary.currentStreakDays} days',
                tabularSubtitle: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.subtitle,
    this.tabularSubtitle = false,
  });

  final String label;
  final String value;
  final String subtitle;
  final bool tabularSubtitle;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: AppTypography.headlineLg.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
              fontFeatures:
                  tabularSubtitle ? AppTypography.tabularFigures : null,
            ),
          ),
        ],
      ),
    );
  }
}

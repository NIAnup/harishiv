import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';

/// 3-column calm stats card: Malas, Today / Goal, Streak.
class JapStatsBar extends StatelessWidget {
  const JapStatsBar({
    super.key,
    required this.malas,
    required this.todayTotal,
    required this.dailyGoal,
    required this.streakDays,
  });

  final int malas;
  final int todayTotal;
  final int dailyGoal;
  final int streakDays;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterMd,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: AppRadius.brLg,
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _StatColumn(
                label: AppStrings.statMalas,
                valueChild: Text(
                  NumberFormatter.withCommas(malas),
                  style: AppTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
            ),
            VerticalDivider(
              width: AppSpacing.borderThin,
              thickness: AppSpacing.borderThin,
              color: colors.outlineVariant,
            ),
            Expanded(
              child: _StatColumn(
                label: AppStrings.statTodayGoal,
                valueChild: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: RichText(
                    text: TextSpan(
                      style: AppTypography.headlineMd.copyWith(
                        color: colors.onSurface,
                      ),
                      children: [
                        TextSpan(text: NumberFormatter.withCommas(todayTotal)),
                        TextSpan(
                          text: ' / ${NumberFormatter.withCommas(dailyGoal)}',
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                            fontFeatures: AppTypography.tabularFigures,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            VerticalDivider(
              width: AppSpacing.borderThin,
              thickness: AppSpacing.borderThin,
              color: colors.outlineVariant,
            ),
            Expanded(
              child: _StatColumn(
                label: AppStrings.statStreak,
                valueChild: Text(
                  '${streakDays}d',
                  style: AppTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.valueChild,
  });

  final String label;
  final Widget valueChild;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterXs / 2),
          valueChild,
        ],
      ),
    );
  }
}

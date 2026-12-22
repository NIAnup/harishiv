import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../viewmodels/progress/progress_bloc.dart';
import '../../viewmodels/progress/progress_event.dart';
import '../../viewmodels/progress/progress_state.dart';
import '../../widgets/app_segmented_control.dart';
import '../../widgets/devotional_icons.dart';
import 'widgets/daily_log_tile.dart';
import 'widgets/metric_summary_grid.dart';
import 'widgets/monthly_area_chart.dart';
import 'widgets/weekly_bar_chart.dart';
import 'widgets/yearly_heatmap.dart';

class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  String _tabLabel(ProgressTimeframe tf) => switch (tf) {
        ProgressTimeframe.week => AppStrings.tabWeek,
        ProgressTimeframe.month => AppStrings.tabMonth,
        ProgressTimeframe.year => AppStrings.tabYear,
      };

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.mobileMaxWidth,
          ),
          child: BlocBuilder<ProgressBloc, ProgressState>(
            builder: (context, state) {
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  AppSpacing.gutterXl,
                  AppSpacing.pageMargin,
                  AppSpacing.gutterXl,
                ),
                children: [
                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.progressTitle,
                              style: AppTypography.headlineLg.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              AppStrings.progressSubtitle,
                              style: AppTypography.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Container(
                        width: AppSpacing.badgeSize,
                        height: AppSpacing.badgeSize,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainer,
                          borderRadius: AppRadius.brFull,
                        ),
                        child: Center(
                          child: DiyaLineIcon(
                            color: colors.activeAccentText,
                            size: AppSpacing.iconLg,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  // Segmented Tabs
                  AppSegmentedControl<ProgressTimeframe>(
                    options: ProgressTimeframe.values,
                    selected: state.timeframe,
                    labelBuilder: _tabLabel,
                    onSelected: (tf) => context
                        .read<ProgressBloc>()
                        .add(ProgressTimeframeSelected(tf)),
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  // Active Chart Card
                  switch (state.timeframe) {
                    ProgressTimeframe.week =>
                      WeeklyBarChartCard(summary: state.summary),
                    ProgressTimeframe.month =>
                      MonthlyAreaChartCard(summary: state.summary),
                    ProgressTimeframe.year =>
                      YearlyHeatmapCard(summary: state.summary),
                  },
                  const SizedBox(height: AppSpacing.gutterLg),
                  // 2×2 Summary Metrics
                  MetricSummaryGrid(summary: state.summary),
                  const SizedBox(height: AppSpacing.gutterLg),
                  // Daily Chanting Log Link
                  DailyLogTile(
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.dailyLog,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

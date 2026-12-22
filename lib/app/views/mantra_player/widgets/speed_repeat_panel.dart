import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../viewmodels/mantra_player/mantra_player_bloc.dart';
import '../../../widgets/app_segmented_control.dart';

/// Combined Speed (0.75× / 1× / 1.25×) and Repeat (11 / 21 / 108) panel.
class SpeedRepeatPanel extends StatelessWidget {
  const SpeedRepeatPanel({
    super.key,
    required this.selectedSpeed,
    required this.selectedRepeat,
    required this.onSpeedSelected,
    required this.onRepeatSelected,
  });

  final double selectedSpeed;
  final int selectedRepeat;
  final ValueChanged<double> onSpeedSelected;
  final ValueChanged<int> onRepeatSelected;

  String _formatSpeed(double speed) {
    if (speed == 1.0) return '1×';
    return '$speed×';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterXs,
                  ),
                  child: Text(
                    AppStrings.speedLabel,
                    style: AppTypography.labelSm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                AppSegmentedControl<double>(
                  options: MantraPlayerBloc.speedOptions,
                  selected: selectedSpeed,
                  labelBuilder: _formatSpeed,
                  onSelected: onSpeedSelected,
                  showTrack: false,
                  pillHeight: AppSpacing.compactPillHeight,
                  useTabularNums: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterXs,
                  ),
                  child: Text(
                    AppStrings.repeatLabel,
                    style: AppTypography.labelSm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                AppSegmentedControl<int>(
                  options: MantraPlayerBloc.repeatOptions,
                  selected: selectedRepeat,
                  labelBuilder: (value) => '$value',
                  onSelected: onRepeatSelected,
                  showTrack: false,
                  pillHeight: AppSpacing.compactPillHeight,
                  useTabularNums: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

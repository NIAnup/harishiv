import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_motion.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Segmented pill control used on Progress, Settings, and Mantra Player.
///
/// Visual pill height matches the Stitch design while the tappable hit target
/// always enforces at least [AppSpacing.minTouchTarget] (48px).
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.options,
    required this.selected,
    required this.labelBuilder,
    required this.onSelected,
    this.backgroundColor,
    this.showTrack = true,
    this.pillHeight = AppSpacing.mediumPillHeight,
    this.useTabularNums = false,
  });

  final List<T> options;
  final T selected;
  final String Function(T option) labelBuilder;
  final ValueChanged<T> onSelected;
  final Color? backgroundColor;
  final bool showTrack;
  final double pillHeight;
  final bool useTabularNums;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final trackColor = backgroundColor ?? colors.surfaceContainer;

    final row = Row(
      children: List.generate(options.length, (index) {
        final option = options[index];
        final isActive = option == selected;
        final textColor = isActive ? colors.onSaffron : colors.onSurfaceVariant;
        final baseStyle = useTabularNums
            ? AppTypography.labelSm.copyWith(
                fontFeatures: AppTypography.tabularFigures,
              )
            : AppTypography.labelSm;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : AppSpacing.gutterXs / 2,
              right: index == options.length - 1 ? 0 : AppSpacing.gutterXs / 2,
            ),
            child: Semantics(
              button: true,
              selected: isActive,
              label: labelBuilder(option),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelected(option),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                  child: Center(
                    child: AnimatedContainer(
                      duration: AppMotion.beadTap,
                      curve: AppMotion.beadTapCurve,
                      height: pillHeight,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isActive ? colors.saffron : AppColors.transparent,
                        borderRadius: AppRadius.brFull,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterXs,
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            labelBuilder(option),
                            maxLines: 1,
                            style: baseStyle.copyWith(color: textColor),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );

    if (!showTrack) return row;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: AppRadius.brFull,
      ),
      child: row,
    );
  }
}

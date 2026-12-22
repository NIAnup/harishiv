import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/app_surface_card.dart';

/// Practice settings card with Daily Goal stepper and Morning Reminder switch.
class PracticeSettingsCard extends StatelessWidget {
  const PracticeSettingsCard({
    super.key,
    required this.dailyGoalMalas,
    required this.reminderEnabled,
    required this.onDecreaseGoal,
    required this.onIncreaseGoal,
    required this.onToggleReminder,
  });

  final int dailyGoalMalas;
  final bool reminderEnabled;
  final VoidCallback onDecreaseGoal;
  final VoidCallback onIncreaseGoal;
  final VoidCallback onToggleReminder;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final chants = dailyGoalMalas * 108;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
          child: Text(
            AppStrings.practiceSection,
            style: AppTypography.labelMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        AppSurfaceCard(
          child: Column(
            children: [
              // Daily goal stepper
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.dailyGoal,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          NumberFormatter.chantsAndMalas(
                            chants,
                            dailyGoalMalas,
                          ),
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                            fontFeatures: AppTypography.tabularFigures,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  AppIconButton(
                    icon: Icons.remove_rounded,
                    semanticLabel: AppStrings.a11yGoalMinus,
                    backgroundColor: colors.surface,
                    borderColor: colors.outlineVariant,
                    iconSize: AppSpacing.iconMd,
                    onPressed: onDecreaseGoal,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  AppIconButton(
                    icon: Icons.add_rounded,
                    semanticLabel: AppStrings.a11yGoalPlus,
                    backgroundColor: colors.surface,
                    borderColor: colors.outlineVariant,
                    iconSize: AppSpacing.iconMd,
                    onPressed: onIncreaseGoal,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Divider(color: colors.outlineVariant),
              const SizedBox(height: AppSpacing.gutterLg),
              // Morning reminder toggle
              Row(
                children: [
                  Icon(
                    Icons.notifications_active_outlined,
                    size: AppSpacing.iconLg,
                    color: colors.activeAccentText,
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.morningReminder,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          reminderEnabled
                              ? AppStrings.reminderOnLabel
                              : AppStrings.reminderOffLabel,
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                            fontFeatures: AppTypography.tabularFigures,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  _SunriseSwitch(
                    value: reminderEnabled,
                    semanticLabel: AppStrings.a11yReminderToggle,
                    onChanged: onToggleReminder,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SunriseSwitch extends StatelessWidget {
  const _SunriseSwitch({
    required this.value,
    required this.semanticLabel,
    required this.onChanged,
  });

  final bool value;
  final String semanticLabel;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Semantics(
      toggled: value,
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged,
        child: SizedBox(
          width: AppSpacing.switchTrackWidth,
          height: AppSpacing.minTouchTarget,
          child: Center(
            child: AnimatedContainer(
              duration: AppMotion.beadTap,
              curve: AppMotion.beadTapCurve,
              width: AppSpacing.switchTrackWidth,
              height: AppSpacing.switchTrackHeight,
              padding: const EdgeInsets.all(AppSpacing.switchThumbOffset),
              decoration: BoxDecoration(
                color: value ? colors.saffron : colors.surfaceContainerHigh,
                borderRadius: AppRadius.brFull,
              ),
              child: AnimatedAlign(
                duration: AppMotion.beadTap,
                curve: AppMotion.beadTapCurve,
                alignment:
                    value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: AppSpacing.switchThumbSize,
                  height: AppSpacing.switchThumbSize,
                  decoration: BoxDecoration(
                    color: colors.switchThumb,
                    borderRadius: AppRadius.brFull,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

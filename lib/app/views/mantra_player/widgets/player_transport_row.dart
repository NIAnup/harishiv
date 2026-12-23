import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../widgets/app_icon_button.dart';

/// Previous, primary deep-saffron Play/Pause toggle, and Next controls (≥ 48px).
class PlayerTransportRow extends StatelessWidget {
  const PlayerTransportRow({
    super.key,
    required this.isPlaying,
    required this.isPaused,
    required this.isLoading,
    required this.onPrevious,
    required this.onTogglePlay,
    required this.onNext,
  });

  final bool isPlaying;
  final bool isPaused;
  final bool isLoading;
  final VoidCallback onPrevious;
  final VoidCallback onTogglePlay;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final playLabel = isPlaying
        ? AppStrings.a11yPauseMantra
        : (isPaused
            ? AppStrings.a11yResumeMantra
            : AppStrings.a11yPlayMantra);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconButton(
          icon: Icons.skip_previous_outlined,
          semanticLabel: AppStrings.a11yPreviousMantra,
          iconSize: AppSpacing.iconXl,
          onPressed: onPrevious,
        ),
        const SizedBox(width: AppSpacing.gutterXl),
        Semantics(
          button: true,
          label: playLabel,
          toggled: isPlaying,
          child: Container(
            width: AppSpacing.playButtonSize,
            height: AppSpacing.playButtonSize,
            decoration: BoxDecoration(
              color: colors.deepSaffron,
              shape: BoxShape.circle,
              boxShadow: AppShadows.playPrimary(colors),
            ),
            child: Material(
              color: AppColors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onTogglePlay,
                customBorder: const CircleBorder(),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: AppSpacing.iconXl,
                          height: AppSpacing.iconXl,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: colors.onDeepSaffron,
                          ),
                        )
                      : Icon(
                          isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          size: AppSpacing.iconPlayLg,
                          color: colors.onDeepSaffron,
                        ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.gutterXl),
        AppIconButton(
          icon: Icons.skip_next_outlined,
          semanticLabel: AppStrings.a11yNextMantra,
          iconSize: AppSpacing.iconXl,
          onPressed: onNext,
        ),
      ],
    );
  }
}

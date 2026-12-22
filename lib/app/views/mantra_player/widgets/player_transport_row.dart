import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../widgets/app_icon_button.dart';

/// Previous, primary deep-saffron Play/Pause, and Next controls.
class PlayerTransportRow extends StatelessWidget {
  const PlayerTransportRow({
    super.key,
    required this.isPlaying,
    required this.onPrevious,
    required this.onTogglePlay,
    required this.onNext,
  });

  final bool isPlaying;
  final VoidCallback onPrevious;
  final VoidCallback onTogglePlay;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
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
        AppIconButton(
          icon: isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
          semanticLabel:
              isPlaying ? AppStrings.a11yPauseMantra : AppStrings.a11yPlayMantra,
          isPressed: isPlaying,
          size: AppSpacing.playButtonSize,
          iconSize: AppSpacing.iconPlayLg,
          backgroundColor: colors.deepSaffron,
          iconColor: colors.onDeepSaffron,
          boxShadow: AppShadows.playPrimary(colors),
          onPressed: onTogglePlay,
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

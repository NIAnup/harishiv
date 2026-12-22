import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../widgets/app_icon_button.dart';

/// Four circular controls: Undo, Reset, Bell Sound, Gentle Vibration.
class JapControlsRow extends StatelessWidget {
  const JapControlsRow({
    super.key,
    required this.soundEnabled,
    required this.vibrationEnabled,
    required this.onUndo,
    required this.onReset,
    required this.onToggleSound,
    required this.onToggleVibration,
  });

  final bool soundEnabled;
  final bool vibrationEnabled;
  final VoidCallback onUndo;
  final VoidCallback onReset;
  final VoidCallback onToggleSound;
  final VoidCallback onToggleVibration;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppIconButton(
            icon: Icons.undo_rounded,
            semanticLabel: AppStrings.a11yUndo,
            onPressed: onUndo,
          ),
          AppIconButton(
            icon: Icons.refresh_rounded,
            semanticLabel: AppStrings.a11yReset,
            onPressed: onReset,
          ),
          AppIconButton(
            icon: soundEnabled ? Icons.volume_up_outlined : Icons.volume_off_outlined,
            semanticLabel: AppStrings.a11ySound,
            isPressed: soundEnabled,
            backgroundColor:
                soundEnabled ? colors.saffronSoft : colors.surfaceContainer,
            iconColor:
                soundEnabled ? colors.onSaffronSoft : colors.onSurfaceVariant,
            onPressed: onToggleSound,
          ),
          AppIconButton(
            icon: vibrationEnabled
                ? Icons.vibration_outlined
                : Icons.phonelink_erase_outlined,
            semanticLabel: AppStrings.a11yVibrate,
            isPressed: vibrationEnabled,
            backgroundColor:
                vibrationEnabled ? colors.saffronSoft : colors.surfaceContainer,
            iconColor: vibrationEnabled
                ? colors.onSaffronSoft
                : colors.onSurfaceVariant,
            onPressed: onToggleVibration,
          ),
        ],
      ),
    );
  }
}

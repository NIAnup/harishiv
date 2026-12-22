import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_motion.dart';
import '../core/theme/app_spacing.dart';

/// Circular icon button guaranteeing a minimum 48px touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.iconSize = AppSpacing.iconLg,
    this.size = AppSpacing.minTouchTarget,
    this.boxShadow,
    this.isPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final double iconSize;
  final double size;
  final List<BoxShadow>? boxShadow;
  final bool? isPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final bg = backgroundColor ?? colors.surfaceContainer;
    final fg = iconColor ?? colors.onSurface;
    final visualSize = size;
    final hitSize =
        size < AppSpacing.minTouchTarget ? AppSpacing.minTouchTarget : size;

    return Semantics(
      button: true,
      label: semanticLabel,
      toggled: isPressed,
      child: SizedBox(
        width: hitSize,
        height: hitSize,
        child: Center(
          child: AnimatedContainer(
            duration: AppMotion.beadTap,
            curve: AppMotion.beadTapCurve,
            width: visualSize,
            height: visualSize,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: borderColor != null
                  ? Border.all(color: borderColor!, width: AppSpacing.borderThin)
                  : null,
              boxShadow: boxShadow,
            ),
            child: Material(
              color: AppColors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onPressed,
                customBorder: const CircleBorder(),
                child: Center(
                  child: Icon(icon, size: iconSize, color: fg),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

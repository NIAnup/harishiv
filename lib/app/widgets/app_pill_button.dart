import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_motion.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

enum AppPillVariant {
  primary,
  saffron,
  secondary,
  softSurface,
}

/// Pill-shaped button with a guaranteed 48px minimum height.
class AppPillButton extends StatelessWidget {
  const AppPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppPillVariant.primary,
    this.icon,
    this.horizontalPadding = AppSpacing.gutterXl,
    this.textStyle,
    this.expand = false,
  });

  final String label;
  final VoidCallback onPressed;
  final AppPillVariant variant;
  final IconData? icon;
  final double horizontalPadding;
  final TextStyle? textStyle;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final (Color bg, Color fg, Color? border) = switch (variant) {
      AppPillVariant.primary => (
          colors.deepSaffron,
          colors.onDeepSaffron,
          null,
        ),
      AppPillVariant.saffron => (
          colors.saffron,
          colors.onSaffron,
          null,
        ),
      AppPillVariant.secondary => (
          colors.surface,
          colors.onSurface,
          colors.outlineVariant,
        ),
      AppPillVariant.softSurface => (
          colors.surfaceContainer,
          colors.activeAccentText,
          null,
        ),
    };

    final effectiveStyle = (textStyle ?? AppTypography.labelMd).copyWith(
      color: fg,
    );

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: variant == AppPillVariant.saffron
                ? AppSpacing.iconCheck
                : AppSpacing.iconMd,
            color: fg,
          ),
          const SizedBox(width: AppSpacing.gutterXs),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: effectiveStyle,
          ),
        ),
      ],
    );

    return AnimatedContainer(
      duration: AppMotion.beadTap,
      curve: AppMotion.beadTapCurve,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.brFull,
        border: border != null
            ? Border.all(color: border, width: AppSpacing.borderThin)
            : null,
      ),
      child: Material(
        color: AppColors.transparent,
        borderRadius: AppRadius.brFull,
        child: InkWell(
          onTap: onPressed,
          borderRadius: AppRadius.brFull,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Center(widthFactor: expand ? null : 1, child: content),
            ),
          ),
        ),
      ),
    );
  }
}

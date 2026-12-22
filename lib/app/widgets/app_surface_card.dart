import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_radius.dart';
import '../core/theme/app_spacing.dart';

/// Tonal soft-sand card surface (warm charcoal in dark mode).
class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.gutterXl),
    this.borderRadius = AppRadius.brLg,
    this.color,
    this.borderColor,
    this.onTap,
    this.clipBehavior = Clip.none,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final decoration = BoxDecoration(
      color: color ?? colors.surfaceContainer,
      borderRadius: borderRadius,
      border: borderColor != null
          ? Border.all(color: borderColor!, width: AppSpacing.borderThin)
          : null,
    );

    if (onTap == null) {
      return Container(
        clipBehavior: clipBehavior,
        decoration: decoration,
        padding: padding,
        child: child,
      );
    }

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: decoration,
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

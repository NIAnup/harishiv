import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Large dashed lower pad designed for eyes-closed chanting.
class EyesClosedTapPad extends StatefulWidget {
  const EyesClosedTapPad({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  State<EyesClosedTapPad> createState() => _EyesClosedTapPadState();
}

class _EyesClosedTapPadState extends State<EyesClosedTapPad> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Semantics(
      button: true,
      label: AppStrings.a11yLowerTapPad,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? AppMotion.tapScaleActive : 1.0,
          duration: AppMotion.beadTap,
          curve: AppMotion.beadTapCurve,
          child: CustomPaint(
            painter: _DashedRoundedRectPainter(
              color: colors.outlineVariant,
              radius: AppRadius.xl,
              strokeWidth: AppSpacing.borderThin,
            ),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: AppSpacing.lowerTapPadHeight,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceContainer.withValues(
                  alpha: AppColors.opacityTapPadFill,
                ),
                borderRadius: AppRadius.brXl,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterLg,
                vertical: AppSpacing.gutterMd,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.touch_app_outlined,
                    size: AppSpacing.iconMd,
                    color: colors.terracotta,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Flexible(
                    child: Text(
                      AppStrings.tapEyesClosed,
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedRoundedRectPainter extends CustomPainter {
  const _DashedRoundedRectPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      const dash = 5.0;
      const gap = 4.0;
      while (distance < metric.length) {
        final next = (distance + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRoundedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

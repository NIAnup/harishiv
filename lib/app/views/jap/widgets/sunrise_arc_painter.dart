import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Subtle dashed sunrise temple arc & rays behind the Jap header.
class SunriseArcHeaderArt extends StatelessWidget {
  const SunriseArcHeaderArt({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return IgnorePointer(
      child: Opacity(
        opacity: AppColors.opacitySunriseHeader,
        child: CustomPaint(
          size: const Size(
            AppSpacing.sunriseArtWidth,
            AppSpacing.sunriseArtHeight,
          ),
          painter: _SunriseArcPainter(colors.terracotta),
        ),
      ),
    );
  }
}

class _SunriseArcPainter extends CustomPainter {
  const _SunriseArcPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 360.0;
    final sy = size.height / 140.0;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.borderThin
      ..strokeCap = StrokeCap.round;

    final arcPath = Path()
      ..moveTo(60 * sx, 110 * sy)
      ..cubicTo(110 * sx, 45 * sy, 250 * sx, 45 * sy, 300 * sx, 110 * sy);

    for (final metric in arcPath.computeMetrics()) {
      double distance = 0;
      const dash = 3.0;
      const gap = 5.0;
      while (distance < metric.length) {
        final next = (distance + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }

    // Sunrise rays
    canvas.drawLine(Offset(180 * sx, 18 * sy), Offset(180 * sx, 32 * sy), paint);
    canvas.drawLine(Offset(136 * sx, 28 * sy), Offset(143 * sx, 40 * sy), paint);
    canvas.drawLine(Offset(224 * sx, 28 * sy), Offset(217 * sx, 40 * sy), paint);
    canvas.drawLine(Offset(102 * sx, 52 * sy), Offset(113 * sx, 60 * sy), paint);
    canvas.drawLine(Offset(258 * sx, 52 * sy), Offset(247 * sx, 60 * sy), paint);
  }

  @override
  bool shouldRepaint(_SunriseArcPainter oldDelegate) =>
      oldDelegate.color != color;
}

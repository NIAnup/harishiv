import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Paints the subtle mandala guide rings, connecting thread, 108 beads, and
/// top Sumeru (Guru) bead matching Stitch `jap/code.html`.
class MalaRingPainter extends CustomPainter {
  const MalaRingPainter({
    required this.currentBead,
    required this.totalBeads,
    required this.colors,
  });

  final int currentBead;
  final int totalBeads;
  final AppColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 320.0;
    final center = Offset(size.width / 2, size.height / 2);

    // Subtle mandala guide circles
    final mandalaColor = colors.terracotta.withValues(
      alpha: AppColors.opacityLineArtSubtle,
    );
    _drawDashedCircle(
      canvas,
      center,
      146 * scale,
      Paint()
        ..color = mandalaColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderHairline * scale,
      dashLength: 2 * scale,
      gapLength: 6 * scale,
    );
    canvas.drawCircle(
      center,
      110 * scale,
      Paint()
        ..color = mandalaColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderHairline * scale,
    );

    final radius = 132 * scale;

    // Connecting thread
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = colors.outlineVariant.withValues(
          alpha: AppColors.opacityThreadLine,
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderThin * scale,
    );

    // 108 beads starting clockwise from just past 12 o'clock
    final fillSaffron = Paint()..color = colors.saffron;
    final fillInactive = Paint()..color = colors.beadInactive;
    final fillHalo = Paint()
      ..color = colors.marigold.withValues(
        alpha: AppColors.opacityCurrentBeadHalo,
      );
    final strokeSurface = Paint()
      ..color = colors.surface
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * scale;

    for (int i = 1; i <= totalBeads; i++) {
      final angleDeg = -90.0 + (i * (360.0 / (totalBeads + 1)));
      final angleRad = angleDeg * math.pi / 180.0;
      final beadCenter = Offset(
        center.dx + radius * math.cos(angleRad),
        center.dy + radius * math.sin(angleRad),
      );

      final isCurrent = i == currentBead;
      final isFilled = i <= currentBead;

      if (isCurrent) {
        canvas.drawCircle(beadCenter, 6.2 * scale, fillHalo);
        canvas.drawCircle(beadCenter, 4.0 * scale, fillSaffron);
        canvas.drawCircle(beadCenter, 4.0 * scale, strokeSurface);
      } else if (isFilled) {
        canvas.drawCircle(beadCenter, 3.1 * scale, fillSaffron);
      } else {
        canvas.drawCircle(beadCenter, 2.4 * scale, fillInactive);
      }
    }

    // Sumeru (Guru) bead at 12 o'clock
    final isMalaDone = currentBead >= totalBeads;
    final sumeruCenter = Offset(center.dx, center.dy - radius);
    canvas.drawCircle(
      sumeruCenter,
      7.5 * scale,
      Paint()..color = isMalaDone ? colors.marigold : colors.deepSaffron,
    );
    canvas.drawCircle(
      sumeruCenter,
      7.5 * scale,
      Paint()
        ..color = colors.surface
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderIcon * scale,
    );
    canvas.drawCircle(
      Offset(center.dx, sumeruCenter.dy - 10 * scale),
      2.2 * scale,
      Paint()..color = isMalaDone ? colors.marigold : colors.terracotta,
    );
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    required double dashLength,
    required double gapLength,
  }) {
    final circumference = 2 * math.pi * radius;
    final dashAngle = (dashLength / circumference) * 2 * math.pi;
    final stepAngle = ((dashLength + gapLength) / circumference) * 2 * math.pi;
    final rect = Rect.fromCircle(center: center, radius: radius);

    for (double angle = 0; angle < 2 * math.pi; angle += stepAngle) {
      canvas.drawArc(rect, angle, dashAngle, false, paint);
    }
  }

  @override
  bool shouldRepaint(MalaRingPainter oldDelegate) {
    return oldDelegate.currentBead != currentBead ||
        oldDelegate.totalBeads != totalBeads ||
        oldDelegate.colors != colors;
  }
}

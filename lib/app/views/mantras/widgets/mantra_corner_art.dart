import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../models/mantra.dart';

/// Subtle hand-drawn corner line-art used inside each Mantra card.
class MantraCornerArt extends StatelessWidget {
  const MantraCornerArt({
    super.key,
    required this.type,
  });

  final MantraArtType type;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isSaffron =
        type == MantraArtType.lotus || type == MantraArtType.diya;
    final artColor = isSaffron ? colors.saffron : colors.terracotta;
    final offset = (type == MantraArtType.mandalaCross ||
            type == MantraArtType.mandalaConcentric)
        ? AppSpacing.cornerArtOffsetMd
        : AppSpacing.cornerArtOffsetSm;

    return Positioned(
      top: offset,
      right: offset,
      child: IgnorePointer(
        child: Opacity(
          opacity: AppColors.opacityLineArtSubtle,
          child: CustomPaint(
            size: const Size.square(AppSpacing.cornerArtSize),
            painter: _CornerArtPainter(type: type, color: artColor),
          ),
        ),
      ),
    );
  }
}

class _CornerArtPainter extends CustomPainter {
  const _CornerArtPainter({
    required this.type,
    required this.color,
  });

  final MantraArtType type;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = (type == MantraArtType.mandalaCross ||
                  type == MantraArtType.mandalaConcentric
              ? AppSpacing.borderThin
              : AppSpacing.borderMed) *
          s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (type) {
      case MantraArtType.mandalaCross:
        _drawDashedCircle(canvas, Offset(50 * s, 50 * s), 42 * s, paint,
            3 * s, 4 * s);
        canvas.drawCircle(Offset(50 * s, 50 * s), 28 * s, paint);
        final top = Path()
          ..moveTo(50 * s, 14 * s)
          ..cubicTo(56 * s, 30 * s, 56 * s, 42 * s, 50 * s, 50 * s)
          ..cubicTo(44 * s, 42 * s, 44 * s, 30 * s, 50 * s, 14 * s);
        final bottom = Path()
          ..moveTo(50 * s, 86 * s)
          ..cubicTo(56 * s, 70 * s, 56 * s, 58 * s, 50 * s, 50 * s)
          ..cubicTo(44 * s, 58 * s, 44 * s, 70 * s, 50 * s, 86 * s);
        final left = Path()
          ..moveTo(14 * s, 50 * s)
          ..cubicTo(30 * s, 44 * s, 42 * s, 44 * s, 50 * s, 50 * s)
          ..cubicTo(42 * s, 56 * s, 30 * s, 56 * s, 14 * s, 50 * s);
        final right = Path()
          ..moveTo(86 * s, 50 * s)
          ..cubicTo(70 * s, 44 * s, 58 * s, 44 * s, 50 * s, 50 * s)
          ..cubicTo(58 * s, 56 * s, 70 * s, 56 * s, 86 * s, 50 * s);
        canvas.drawPath(top, paint);
        canvas.drawPath(bottom, paint);
        canvas.drawPath(left, paint);
        canvas.drawPath(right, paint);
      case MantraArtType.lotus:
        final center = Path()
          ..moveTo(50 * s, 18 * s)
          ..cubicTo(40 * s, 34 * s, 38 * s, 48 * s, 50 * s, 66 * s)
          ..cubicTo(62 * s, 48 * s, 60 * s, 34 * s, 50 * s, 18 * s);
        final left = Path()
          ..moveTo(50 * s, 66 * s)
          ..cubicTo(32 * s, 58 * s, 22 * s, 46 * s, 18 * s, 28 * s)
          ..cubicTo(32 * s, 34 * s, 42 * s, 44 * s, 50 * s, 66 * s);
        final right = Path()
          ..moveTo(50 * s, 66 * s)
          ..cubicTo(68 * s, 58 * s, 78 * s, 46 * s, 82 * s, 28 * s)
          ..cubicTo(68 * s, 34 * s, 58 * s, 44 * s, 50 * s, 66 * s);
        final base = Path()
          ..moveTo(24 * s, 76 * s)
          ..cubicTo(38 * s, 82 * s, 62 * s, 82 * s, 76 * s, 76 * s);
        canvas.drawPath(center, paint);
        canvas.drawPath(left, paint);
        canvas.drawPath(right, paint);
        canvas.drawPath(base, paint);
      case MantraArtType.sunrise:
        final arc = Path()
          ..moveTo(16 * s, 74 * s)
          ..cubicTo(30 * s, 34 * s, 70 * s, 34 * s, 84 * s, 74 * s);
        _drawDashedPath(canvas, arc, paint, 3 * s, 4 * s);
        canvas.drawCircle(Offset(50 * s, 64 * s), 16 * s, paint);
        canvas.drawLine(Offset(50 * s, 20 * s), Offset(50 * s, 32 * s), paint);
        canvas.drawLine(Offset(26 * s, 32 * s), Offset(33 * s, 41 * s), paint);
        canvas.drawLine(Offset(74 * s, 32 * s), Offset(67 * s, 41 * s), paint);
      case MantraArtType.diya:
        final flame = Path()
          ..moveTo(50 * s, 22 * s)
          ..cubicTo(42 * s, 34 * s, 42 * s, 46 * s, 50 * s, 54 * s)
          ..cubicTo(58 * s, 46 * s, 58 * s, 34 * s, 50 * s, 22 * s);
        final bowl = Path()
          ..moveTo(22 * s, 60 * s)
          ..cubicTo(22 * s, 76 * s, 35 * s, 84 * s, 50 * s, 84 * s)
          ..cubicTo(65 * s, 84 * s, 78 * s, 76 * s, 78 * s, 60 * s)
          ..close();
        canvas.drawPath(flame, paint);
        canvas.drawPath(bowl, paint);
      case MantraArtType.mandalaConcentric:
        canvas.drawCircle(Offset(50 * s, 50 * s), 38 * s, paint);
        _drawDashedCircle(canvas, Offset(50 * s, 50 * s), 22 * s, paint,
            2 * s, 4 * s);
        canvas.drawCircle(Offset(50 * s, 50 * s), 6 * s, paint);
    }
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
    double dash,
    double gap,
  ) {
    final circumference = 2 * math.pi * radius;
    final dashAngle = (dash / circumference) * 2 * math.pi;
    final stepAngle = ((dash + gap) / circumference) * 2 * math.pi;
    final rect = Rect.fromCircle(center: center, radius: radius);
    for (double a = 0; a < 2 * math.pi; a += stepAngle) {
      canvas.drawArc(rect, a, dashAngle, false, paint);
    }
  }

  void _drawDashedPath(
    Canvas canvas,
    Path path,
    Paint paint,
    double dash,
    double gap,
  ) {
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        final next = (d + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(d, next), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_CornerArtPainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.color != color;
}

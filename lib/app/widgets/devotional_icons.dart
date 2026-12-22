import 'package:flutter/material.dart';

import '../core/theme/app_spacing.dart';

/// Small hand-drawn lotus line-art icon from Stitch headers & badges.
class LotusLineIcon extends StatelessWidget {
  const LotusLineIcon({
    super.key,
    required this.color,
    this.size = AppSpacing.iconSm,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _LotusPainter(color),
    );
  }
}

class _LotusPainter extends CustomPainter {
  const _LotusPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.borderIcon * s
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final center = Path()
      ..moveTo(12 * s, 4 * s)
      ..cubicTo(10 * s, 7 * s, 9 * s, 10 * s, 12 * s, 14 * s)
      ..cubicTo(15 * s, 10 * s, 14 * s, 7 * s, 12 * s, 4 * s)
      ..close();

    final left = Path()
      ..moveTo(12 * s, 14 * s)
      ..cubicTo(8 * s, 12 * s, 5 * s, 10 * s, 4 * s, 6 * s)
      ..cubicTo(7 * s, 7 * s, 10 * s, 9 * s, 12 * s, 14 * s)
      ..close();

    final right = Path()
      ..moveTo(12 * s, 14 * s)
      ..cubicTo(16 * s, 12 * s, 19 * s, 10 * s, 20 * s, 6 * s)
      ..cubicTo(17 * s, 7 * s, 14 * s, 9 * s, 12 * s, 14 * s)
      ..close();

    final base = Path()
      ..moveTo(6 * s, 17 * s)
      ..cubicTo(8.5 * s, 18.5 * s, 15.5 * s, 18.5 * s, 18 * s, 17 * s);

    canvas.drawPath(center, paint);
    canvas.drawPath(left, paint);
    canvas.drawPath(right, paint);
    canvas.drawPath(base, paint);
  }

  @override
  bool shouldRepaint(_LotusPainter oldDelegate) => oldDelegate.color != color;
}

/// Small hand-drawn diya flame line-art icon from Stitch Progress header.
class DiyaLineIcon extends StatelessWidget {
  const DiyaLineIcon({
    super.key,
    required this.color,
    this.size = AppSpacing.iconLg,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _DiyaPainter(color),
    );
  }
}

class _DiyaPainter extends CustomPainter {
  const _DiyaPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.borderIcon * s
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final flame = Path()
      ..moveTo(12 * s, 4 * s)
      ..cubicTo(10.5 * s, 6.2 * s, 10.5 * s, 8.5 * s, 12 * s, 10 * s)
      ..cubicTo(13.5 * s, 8.5 * s, 13.5 * s, 6.2 * s, 12 * s, 4 * s)
      ..close();

    final bowl = Path()
      ..moveTo(5 * s, 13 * s)
      ..cubicTo(5 * s, 16.5 * s, 8.1 * s, 19 * s, 12 * s, 19 * s)
      ..cubicTo(15.9 * s, 19 * s, 19 * s, 16.5 * s, 19 * s, 13 * s)
      ..close();

    canvas.drawPath(flame, paint);
    canvas.drawPath(bowl, paint);
    canvas.drawLine(Offset(8 * s, 19 * s), Offset(16 * s, 19 * s), paint);
  }

  @override
  bool shouldRepaint(_DiyaPainter oldDelegate) => oldDelegate.color != color;
}

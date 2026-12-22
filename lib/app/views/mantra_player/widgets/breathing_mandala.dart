import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';

/// Slowly breathing 8-petal lotus mandala matching Stitch `mantra_player`.
///
/// Uses `AppMotion.glowBreathe` (4000ms) from DESIGN.md.
class BreathingMandala extends StatefulWidget {
  const BreathingMandala({
    super.key,
    required this.isPlaying,
    required this.size,
  });

  final bool isPlaying;
  final double size;

  @override
  State<BreathingMandala> createState() => _BreathingMandalaState();
}

class _BreathingMandalaState extends State<BreathingMandala>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.glowBreathe,
  );

  late final Animation<double> _curved = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.glowBreatheCurve,
  );

  @override
  void initState() {
    super.initState();
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(BreathingMandala oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final disableMotion = MediaQuery.of(context).disableAnimations;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _curved,
        builder: (context, child) {
          final t = disableMotion ? 0.0 : _curved.value;
          final scale = AppMotion.breatheScaleMin +
              (AppMotion.breatheScaleMax - AppMotion.breatheScaleMin) * t;
          final opacity = AppMotion.breatheOpacityMin +
              (AppMotion.breatheOpacityMax - AppMotion.breatheOpacityMin) * t;
          return Opacity(
            opacity: opacity,
            child: Transform.scale(scale: scale, child: child),
          );
        },
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              left: -AppSpacing.malaGlowOverflow,
              right: -AppSpacing.malaGlowOverflow,
              top: -AppSpacing.malaGlowOverflow,
              bottom: -AppSpacing.malaGlowOverflow,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppShadows.playerGlow(colors),
                  ),
                ),
              ),
            ),
            CustomPaint(
              size: Size.square(widget.size),
              painter: _MandalaPainter(colors),
            ),
          ],
        ),
      ),
    );
  }
}

class _MandalaPainter extends CustomPainter {
  const _MandalaPainter(this.colors);

  final AppColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 240.0;
    final center = Offset(120 * s, 120 * s);

    // Outer dashed ring
    _drawDashedCircle(
      canvas,
      center,
      108 * s,
      Paint()
        ..color = colors.saffron.withValues(alpha: AppColors.opacityMandalaRing)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9 * s,
      dash: 3 * s,
      gap: 5 * s,
    );

    // Terracotta inner ring
    canvas.drawCircle(
      center,
      92 * s,
      Paint()
        ..color =
            colors.terracotta.withValues(alpha: AppColors.opacityMandalaRing)
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderThin * s,
    );

    // 8 lotus petals
    final petalPaint = Paint()
      ..color = colors.saffron.withValues(alpha: AppColors.opacityMandalaPetal)
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.borderMed * s;

    for (int i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * math.pi / 4);
      final petal = Path()
        ..moveTo(0, -92 * s)
        ..cubicTo(14 * s, -66 * s, 14 * s, -42 * s, 0, -24 * s)
        ..cubicTo(-14 * s, -42 * s, -14 * s, -66 * s, 0, -92 * s)
        ..close();
      canvas.drawPath(petal, petalPaint);
      canvas.restore();
    }

    // Inner sacred geometry circle & soft fill
    canvas.drawCircle(
      center,
      36 * s,
      Paint()
        ..color = (colors.isDark ? colors.surfaceContainerHigh : colors.saffronSoft)
            .withValues(alpha: AppColors.opacityMandalaInnerFill),
    );
    canvas.drawCircle(
      center,
      36 * s,
      Paint()
        ..color = colors.deepSaffron
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderMed * s,
    );
    _drawDashedCircle(
      canvas,
      center,
      22 * s,
      Paint()
        ..color = colors.saffron
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderThin * s,
      dash: 2 * s,
      gap: 3 * s,
    );

    // Center bindu dot
    canvas.drawCircle(center, 6 * s, Paint()..color = colors.marigold);
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    required double dash,
    required double gap,
  }) {
    final circumference = 2 * math.pi * radius;
    final dashAngle = (dash / circumference) * 2 * math.pi;
    final stepAngle = ((dash + gap) / circumference) * 2 * math.pi;
    final rect = Rect.fromCircle(center: center, radius: radius);
    for (double a = 0; a < 2 * math.pi; a += stepAngle) {
      canvas.drawArc(rect, a, dashAngle, false, paint);
    }
  }

  @override
  bool shouldRepaint(_MandalaPainter oldDelegate) =>
      oldDelegate.colors != colors;
}

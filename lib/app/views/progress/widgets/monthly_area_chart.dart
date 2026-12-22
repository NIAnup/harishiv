import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../models/daily_log.dart';
import '../../../widgets/app_surface_card.dart';

/// Month tab card with a smooth saffron area chart matching Stitch SVG.
class MonthlyAreaChartCard extends StatelessWidget {
  const MonthlyAreaChartCard({
    super.key,
    required this.summary,
  });

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.december,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      NumberFormatter.chantsAndMalas(
                        summary.monthTotalChants,
                        summary.monthMalas,
                      ),
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                        fontFeatures: AppTypography.tabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterSm,
                  vertical: AppSpacing.gutterXs,
                ),
                decoration: BoxDecoration(
                  color: colors.marigoldSoft,
                  borderRadius: AppRadius.brFull,
                ),
                child: Text(
                  'Best: ${NumberFormatter.withCommas(summary.monthBest)}',
                  style: AppTypography.labelSm.copyWith(
                    color: colors.onMarigoldSoft,
                    fontFeatures: AppTypography.tabularFigures,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.gutterXs),
            child: SizedBox(
              width: double.infinity,
              height: AppSpacing.monthlyChartHeight,
              child: CustomPaint(
                painter: _MonthlyAreaPainter(colors: colors),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthlyAreaPainter extends CustomPainter {
  const _MonthlyAreaPainter({required this.colors});

  final AppColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 310.0;
    final sy = size.height / 140.0;

    final gridPaint = Paint()
      ..color = colors.outlineVariant
      ..strokeWidth = AppSpacing.borderThin;

    // Dashed reference lines (648 and 324) + solid 0 baseline
    _drawDashedLine(canvas, Offset(28 * sx, 24 * sy), Offset(302 * sx, 24 * sy),
        gridPaint);
    _drawDashedLine(canvas, Offset(28 * sx, 68 * sy), Offset(302 * sx, 68 * sy),
        gridPaint);
    canvas.drawLine(
      Offset(28 * sx, 112 * sy),
      Offset(302 * sx, 112 * sy),
      gridPaint,
    );

    // Axis labels
    _drawText(canvas, '648', Offset(0, 20 * sy), colors.onSurfaceVariant);
    _drawText(canvas, '324', Offset(0, 64 * sy), colors.onSurfaceVariant);
    _drawText(canvas, '0', Offset(12 * sx, 108 * sy), colors.onSurfaceVariant);
    _drawText(canvas, 'Dec 1', Offset(28 * sx, 122 * sy), colors.onSurfaceVariant);
    _drawText(
        canvas, 'Dec 14', Offset(142 * sx, 122 * sy), colors.onSurfaceVariant);
    _drawText(
        canvas, 'Dec 22', Offset(270 * sx, 122 * sy), colors.onSurfaceVariant);

    // Smooth curve matching Stitch SVG
    final linePath = Path()
      ..moveTo(28 * sx, 84 * sy)
      ..cubicTo(55 * sx, 72 * sy, 72 * sx, 52 * sy, 95 * sx, 62 * sy)
      ..cubicTo(118 * sx, 72 * sy, 132 * sx, 32 * sy, 158 * sx, 24 * sy)
      ..cubicTo(182 * sx, 18 * sy, 198 * sx, 58 * sy, 222 * sx, 54 * sy)
      ..cubicTo(246 * sx, 50 * sy, 272 * sx, 38 * sy, 302 * sx, 48 * sy);

    final areaPath = Path.from(linePath)
      ..lineTo(302 * sx, 112 * sy)
      ..lineTo(28 * sx, 112 * sy)
      ..close();

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          colors.saffron.withValues(alpha: AppColors.opacityAreaTop),
          colors.saffron.withValues(alpha: AppColors.opacityAreaBottom),
        ],
      ).createShader(Rect.fromLTWH(0, 20 * sy, size.width, 92 * sy));

    canvas.drawPath(areaPath, areaPaint);

    canvas.drawPath(
      linePath,
      Paint()
        ..color = colors.saffron
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderChartLine
        ..strokeCap = StrokeCap.round,
    );

    // Peak dot (marigold milestone)
    final peakCenter = Offset(158 * sx, 24 * sy);
    canvas.drawCircle(peakCenter, 5 * sx, Paint()..color = colors.marigold);
    canvas.drawCircle(
      peakCenter,
      5 * sx,
      Paint()
        ..color = colors.surface
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSpacing.borderIcon,
    );
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    final total = (end.dx - start.dx).abs();
    const dash = 3.0;
    const gap = 4.0;
    double x = 0;
    while (x < total) {
      final next = (x + dash).clamp(0.0, total);
      canvas.drawLine(
        Offset(start.dx + x, start.dy),
        Offset(start.dx + next, start.dy),
        paint,
      );
      x += dash + gap;
    }
  }

  void _drawText(Canvas canvas, String text, Offset offset, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTypography.chartAxis.copyWith(color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(_MonthlyAreaPainter oldDelegate) =>
      oldDelegate.colors != colors;
}

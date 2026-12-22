import 'package:flutter/material.dart';

/// Motion timing and curve tokens from DESIGN.md.
class AppMotion {
  AppMotion._();

  static const Duration beadTap = Duration(milliseconds: 150);
  static const Duration surfaceEnter = Duration(milliseconds: 280);
  static const Duration glowBreathe = Duration(milliseconds: 4000);

  static const Curve beadTapCurve = Curves.easeOut;
  static const Curve surfaceEnterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve glowBreatheCurve = Curves.easeInOut;

  static const double tapScaleActive = 0.97;
  static const double buttonScaleActive = 0.95;
  static const double breatheScaleMin = 1.0;
  static const double breatheScaleMax = 1.04;
  static const double breatheOpacityMin = 0.85;
  static const double breatheOpacityMax = 1.0;
}

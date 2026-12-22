import 'package:flutter/material.dart';

/// Corner radius tokens from DESIGN.md.
class AppRadius {
  AppRadius._();

  static const double xs = 3;
  static const double heatmapCell = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double full = 9999;

  static const BorderRadius brHeatmap = BorderRadius.all(
    Radius.circular(heatmapCell),
  );
  static const BorderRadius brXs = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius brSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius brTopSm = BorderRadius.vertical(
    top: Radius.circular(sm),
  );
  static const BorderRadius brMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius brLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius brXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius brFull = BorderRadius.all(Radius.circular(full));
}

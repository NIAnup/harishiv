/// Spacing rhythm and layout dimensions from DESIGN.md & Stitch specs.
class AppSpacing {
  AppSpacing._();

  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterPanel = 14;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 20;

  // Component sizing tokens
  static const double minTouchTarget = 48;
  static const double navItemHeight = 56;
  static const double navIconSize = 24;
  static const double iconSm = 16;
  static const double iconCheck = 18;
  static const double iconMd = 20;
  static const double iconLg = 22;
  static const double iconXl = 24;
  static const double iconPlayLg = 32;
  static const double badgeSize = 40;
  static const double backupBadgeSize = 44;
  static const double celebrationBadgeSize = 36;
  static const double playButtonSize = 64;
  static const double lowerTapPadHeight = 76;

  // Borders & strokes
  static const double borderHairline = 0.75;
  static const double borderThin = 1.0;
  static const double borderMed = 1.25;
  static const double borderIcon = 1.5;
  static const double borderChartLine = 2.5;

  // Layout constraints
  static const double mobileMaxWidth = 390;
  static const double modalMaxWidth = 350;
  static const double resetModalMaxWidth = 340;
  static const double bottomScrollPadding = 104;

  // Mala ring geometry (Jap screen)
  static const double malaRingSize = 308;
  static const double malaRingSizeSmall = 264;
  static const double malaCenterSize = 196;
  static const double malaCenterSizeSmall = 168;
  static const double malaGlowOverflow = 32;
  static const double sunriseArtWidth = 360;
  static const double sunriseArtHeight = 140;

  // Mantra Player geometry
  static const double mandalaSize = 224;
  static const double mandalaSizeSmall = 184;
  static const double progressBarHeight = 8;

  // Mantra card corner illustration
  static const double cornerArtSize = 112;
  static const double cornerArtOffsetSm = -12;
  static const double cornerArtOffsetMd = -16;

  // Progress chart dimensions
  static const double weeklyChartHeight = 180;
  static const double weeklyBarMaxHeight = 120;
  static const double weeklyBarMaxWidth = 24;
  static const double monthlyChartHeight = 140;
  static const double heatmapLegendSize = 12;

  // Switch dimensions
  static const double switchTrackWidth = 56;
  static const double switchTrackHeight = 32;
  static const double switchThumbSize = 24;
  static const double switchThumbOffset = 4;

  // Responsive breakpoint for small phones
  static const double smallPhoneHeight = 760;
  static const double smallPhoneWidth = 370;

  // Visual pill inner heights (wrapped in minTouchTarget=48 hit boxes)
  static const double compactPillHeight = 40;
  static const double mediumPillHeight = 44;
  static const double statusPillHeight = 36;
}

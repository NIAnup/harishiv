import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/mantra.dart';
import '../../../widgets/app_icon_button.dart';
import '../../../widgets/app_pill_button.dart';
import 'mantra_corner_art.dart';

/// Soft-sand devotional card displaying a mantra with subtle corner line art.
class MantraCard extends StatelessWidget {
  const MantraCard({
    super.key,
    required this.mantra,
    required this.isSelected,
    required this.onPlay,
    required this.onSelect,
  });

  final Mantra mantra;
  final bool isSelected;
  final VoidCallback onPlay;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: AppRadius.brLg,
      ),
      child: Stack(
        children: [
          MantraCornerArt(type: mantra.artType),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.gutterXl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.section),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mantra.devanagari,
                        style: AppTypography.devanagariLg.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      if (mantra.title.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.gutterXs),
                        Text(
                          mantra.title,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  mantra.description,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppIconButton(
                      icon: Icons.play_arrow_rounded,
                      semanticLabel:
                          'Play ${mantra.title.isNotEmpty ? mantra.title : mantra.devanagari}',
                      backgroundColor: colors.surface,
                      iconColor: colors.activeAccentText,
                      borderColor: colors.outlineVariant,
                      iconSize: AppSpacing.iconXl,
                      onPressed: onPlay,
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Flexible(
                      child: AppPillButton(
                        label: isSelected
                            ? AppStrings.selectedForJap
                            : AppStrings.useForJap,
                        icon: isSelected ? Icons.check_rounded : null,
                        variant: isSelected
                            ? AppPillVariant.saffron
                            : AppPillVariant.primary,
                        onPressed: onSelect,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

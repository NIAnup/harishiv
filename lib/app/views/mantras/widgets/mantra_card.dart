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
///
/// Custom mantras show calm Edit and Delete actions (≥ 48px targets).
class MantraCard extends StatelessWidget {
  const MantraCard({
    super.key,
    required this.mantra,
    required this.isSelected,
    required this.onPlay,
    required this.onSelect,
    this.onEdit,
    this.onDelete,
  });

  final Mantra mantra;
  final bool isSelected;
  final VoidCallback onPlay;
  final VoidCallback onSelect;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final label = mantra.displayTitle;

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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: mantra.isCustom ? AppSpacing.gutterXs : AppSpacing.section,
                        ),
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
                                style: (mantra.isCustom
                                        ? AppTypography.devanagariTitle
                                        : AppTypography.titleMd)
                                    .copyWith(color: colors.onSurface),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    if (mantra.isCustom &&
                        (onEdit != null || onDelete != null))
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (onEdit != null)
                            AppIconButton(
                              icon: Icons.edit_outlined,
                              semanticLabel: AppStrings.a11yEditMantra,
                              backgroundColor: colors.surface,
                              iconColor: colors.onSurfaceVariant,
                              borderColor: colors.outlineVariant,
                              iconSize: AppSpacing.iconMd,
                              onPressed: onEdit!,
                            ),
                          if (onEdit != null && onDelete != null)
                            const SizedBox(width: AppSpacing.gutterXs),
                          if (onDelete != null)
                            AppIconButton(
                              icon: Icons.delete_outline_rounded,
                              semanticLabel: AppStrings.a11yDeleteMantra,
                              backgroundColor: colors.surface,
                              iconColor: colors.onSurfaceVariant,
                              borderColor: colors.outlineVariant,
                              iconSize: AppSpacing.iconMd,
                              onPressed: onDelete!,
                            ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  mantra.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (mantra.hasLocalAudio) ...[
                  const SizedBox(height: AppSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterSm,
                      vertical: AppSpacing.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: AppRadius.brFull,
                      border: Border.all(
                        color: colors.outlineVariant,
                        width: AppSpacing.borderThin,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.music_note_rounded,
                          size: AppSpacing.iconSm,
                          color: colors.activeAccentText,
                        ),
                        const SizedBox(width: AppSpacing.gutterXs),
                        Flexible(
                          child: Text(
                            mantra.localAudioName ?? AppStrings.audioSavedBadge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.gutterLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppIconButton(
                      icon: Icons.play_arrow_rounded,
                      semanticLabel: 'Play $label',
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
                        horizontalPadding: AppSpacing.gutterXl,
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

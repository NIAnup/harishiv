import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/number_formatter.dart';

/// Displays real seekable progress for asset audio, or a calm speech status pill
/// for TTS mode (never fakes a duration or seek bar for speech).
class PlayerProgressBar extends StatelessWidget {
  const PlayerProgressBar({
    super.key,
    required this.isSpeech,
    required this.hasRealDuration,
    required this.isCompleted,
    required this.position,
    required this.duration,
    required this.onSeek,
    this.voiceLabel,
  });

  final bool isSpeech;
  final bool hasRealDuration;
  final bool isCompleted;
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration> onSeek;
  final String? voiceLabel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (isSpeech) {
      final label = isCompleted
          ? AppStrings.playbackCompleteLabel
          : (voiceLabel != null
              ? '${AppStrings.speakingAloudLabel} · $voiceLabel'
              : AppStrings.speakingAloudLabel);
      return Center(
        child: Container(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.statusPillHeight,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterLg,
            vertical: AppSpacing.gutterXs,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: AppRadius.brFull,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isCompleted
                    ? Icons.check_circle_outline_rounded
                    : Icons.record_voice_over_outlined,
                size: AppSpacing.iconSm,
                color: colors.activeAccentText,
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              Flexible(
                child: Text(
                  label,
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
      );
    }

    if (!hasRealDuration) {
      if (!isCompleted) return const SizedBox.shrink();
      return Center(
        child: Text(
          AppStrings.playbackCompleteLabel,
          style: AppTypography.labelSm.copyWith(color: colors.activeAccentText),
        ),
      );
    }

    final totalMs = duration.inMilliseconds.toDouble();
    final currentMs = position.inMilliseconds.toDouble().clamp(0.0, totalMs);

    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: AppSpacing.progressBarHeight,
            activeTrackColor: colors.saffron,
            inactiveTrackColor: colors.surfaceContainerHigh,
            thumbColor: colors.deepSaffron,
            overlayColor: colors.saffronSoft,
            trackShape: const RoundedRectSliderTrackShape(),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
          ),
          child: Slider(
            value: currentMs,
            min: 0,
            max: totalMs,
            onChanged: (value) =>
                onSeek(Duration(milliseconds: value.round())),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterSm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                NumberFormatter.durationMmSs(position.inSeconds),
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                  fontFeatures: AppTypography.tabularFigures,
                ),
              ),
              Text(
                NumberFormatter.durationMmSs(duration.inSeconds),
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                  fontFeatures: AppTypography.tabularFigures,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

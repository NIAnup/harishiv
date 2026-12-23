import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../viewmodels/jap/jap_bloc.dart';
import '../../viewmodels/jap/jap_event.dart';
import '../../viewmodels/jap/jap_state.dart';
import '../../widgets/devotional_icons.dart';
import 'widgets/celebration_banner.dart';
import 'widgets/eyes_closed_tap_pad.dart';
import 'widgets/jap_controls_row.dart';
import 'widgets/jap_stats_bar.dart';
import 'widgets/mala_ring_painter.dart';
import 'widgets/reset_mala_dialog.dart';
import 'widgets/sunrise_arc_painter.dart';

class JapView extends StatefulWidget {
  const JapView({super.key});

  @override
  State<JapView> createState() => _JapViewState();
}

class _JapViewState extends State<JapView> {
  bool _centerPressed = false;

  void _onChantTap(JapState state) {
    if (state.session.vibrationEnabled) {
      HapticFeedback.selectionClick();
    }
    context.read<JapBloc>().add(const JapBeadTapped());
  }

  void _showResetDialog() {
    final bloc = context.read<JapBloc>();
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => ResetMalaDialog(
        onConfirm: () => bloc.add(const JapResetConfirmed()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final mq = MediaQuery.of(context);
    final isSmall = mq.size.height < AppSpacing.smallPhoneHeight ||
        mq.size.width < AppSpacing.smallPhoneWidth;
    final ringSize =
        isSmall ? AppSpacing.malaRingSizeSmall : AppSpacing.malaRingSize;
    final centerSize =
        isSmall ? AppSpacing.malaCenterSizeSmall : AppSpacing.malaCenterSize;

    return BlocBuilder<JapBloc, JapState>(
      builder: (context, state) {
        final session = state.session;
        final mantra = state.activeMantra;

        return SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.mobileMaxWidth,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          const Positioned(
                            top: 0,
                            child: SunriseArcHeaderArt(),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.pageMargin,
                              AppSpacing.gutterXl,
                              AppSpacing.pageMargin,
                              AppSpacing.gutterLg,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Top Header: Selected Mantra
                                _JapHeader(
                                  devanagari: mantra.devanagari,
                                  title: mantra.title,
                                  isCustom: mantra.isCustom,
                                ),

                                if (state.showCelebration) ...[
                                  const SizedBox(height: AppSpacing.gutterMd),
                                  CelebrationBanner(
                                    onDismiss: () => context
                                        .read<JapBloc>()
                                        .add(const JapCelebrationDismissed()),
                                  ),
                                ],

                                SizedBox(
                                  height: isSmall
                                      ? AppSpacing.gutterMd
                                      : AppSpacing.gutterLg,
                                ),

                                // Hero: 108-Bead Mala Ring
                                SizedBox(
                                  width: ringSize,
                                  height: ringSize,
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    alignment: Alignment.center,
                                    children: [
                                      // Sunrise radial glow
                                      Positioned(
                                        left: -AppSpacing.malaGlowOverflow,
                                        right: -AppSpacing.malaGlowOverflow,
                                        top: -AppSpacing.malaGlowOverflow,
                                        bottom: -AppSpacing.malaGlowOverflow,
                                        child: IgnorePointer(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient:
                                                  AppShadows.sunriseGlow(colors),
                                            ),
                                          ),
                                        ),
                                      ),
                                      // 108-bead ring & mandala lines
                                      IgnorePointer(
                                        child: CustomPaint(
                                          size: Size.square(ringSize),
                                          painter: MalaRingPainter(
                                            currentBead: session.currentBead,
                                            totalBeads:
                                                session.totalBeadsPerMala,
                                            colors: colors,
                                          ),
                                        ),
                                      ),
                                      // Center circular tap area
                                      Semantics(
                                        button: true,
                                        label: AppStrings.a11yTapBead,
                                        child: GestureDetector(
                                          onTapDown: (_) => setState(
                                            () => _centerPressed = true,
                                          ),
                                          onTapUp: (_) {
                                            setState(
                                              () => _centerPressed = false,
                                            );
                                            _onChantTap(state);
                                          },
                                          onTapCancel: () => setState(
                                            () => _centerPressed = false,
                                          ),
                                          child: AnimatedScale(
                                            scale: _centerPressed
                                                ? AppMotion.tapScaleActive
                                                : 1.0,
                                            duration: AppMotion.beadTap,
                                            curve: AppMotion.beadTapCurve,
                                            child: Container(
                                              width: centerSize,
                                              height: centerSize,
                                              decoration: BoxDecoration(
                                                color: colors.surfaceContainer,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: colors.outlineVariant,
                                                  width: AppSpacing.borderThin,
                                                ),
                                                boxShadow:
                                                    AppShadows.centerTap(colors),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    '${session.currentBead}',
                                                    style: AppTypography
                                                        .displayLgMobile
                                                        .copyWith(
                                                      color: colors.onSurface,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: AppSpacing.gutterXs,
                                                  ),
                                                  Text(
                                                    AppStrings.of108Beads,
                                                    style: AppTypography.bodyMd
                                                        .copyWith(
                                                      color: colors
                                                          .onSurfaceVariant,
                                                      fontFeatures: AppTypography
                                                          .tabularFigures,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: AppSpacing.gutterSm,
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal:
                                                          AppSpacing.gutterMd,
                                                      vertical:
                                                          AppSpacing.gutterXs,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: colors.saffron,
                                                      borderRadius:
                                                          AppRadius.brFull,
                                                    ),
                                                    child: Text(
                                                      AppStrings.tapToChant,
                                                      style: AppTypography
                                                          .labelSm
                                                          .copyWith(
                                                        color: colors.onSaffron,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(
                                  height: isSmall
                                      ? AppSpacing.gutterMd
                                      : AppSpacing.gutterLg,
                                ),

                                // Quiet Practice Stats + Controls + Lower Tap Pad
                                Column(
                                  children: [
                                    JapStatsBar(
                                      malas: session.malasCompletedToday,
                                      todayTotal: session.todayTotal,
                                      dailyGoal: session.dailyGoalChants,
                                      streakDays: session.streakDays,
                                    ),
                                    const SizedBox(height: AppSpacing.gutterMd),
                                    JapControlsRow(
                                      soundEnabled: session.soundEnabled,
                                      vibrationEnabled:
                                          session.vibrationEnabled,
                                      onUndo: () => context
                                          .read<JapBloc>()
                                          .add(const JapUndoRequested()),
                                      onReset: _showResetDialog,
                                      onToggleSound: () => context
                                          .read<JapBloc>()
                                          .add(const JapSoundToggled()),
                                      onToggleVibration: () => context
                                          .read<JapBloc>()
                                          .add(const JapVibrationToggled()),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterMd),
                                    EyesClosedTapPad(
                                      onTap: () => _onChantTap(state),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _JapHeader extends StatelessWidget {
  const _JapHeader({
    required this.devanagari,
    required this.title,
    required this.isCustom,
  });

  final String devanagari;
  final String title;
  final bool isCustom;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: [
        const SizedBox(height: AppSpacing.gutterXs),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterMd,
            vertical: AppSpacing.gutterXs,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: AppRadius.brFull,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              LotusLineIcon(
                color: colors.activeAccentText,
                size: AppSpacing.iconSm,
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              Text(
                AppStrings.morningPractice,
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Text(
          devanagari,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.devanagariLg.copyWith(
            color: colors.onSurface,
          ),
        ),
        if (title.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.gutterXs),
          Text(
            title,
            textAlign: TextAlign.center,
            style: (isCustom ? AppTypography.devanagariMd : AppTypography.bodyMd)
                .copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}

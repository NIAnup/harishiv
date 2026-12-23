import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../models/mantra.dart';
import '../../repositories/mantra_playback_repository.dart';
import '../../repositories/mantra_repository.dart';
import '../../viewmodels/mantra_player/mantra_player_bloc.dart';
import '../../viewmodels/mantra_player/mantra_player_event.dart';
import '../../viewmodels/mantra_player/mantra_player_state.dart';
import '../../widgets/app_icon_button.dart';
import 'widgets/breathing_mandala.dart';
import 'widgets/playback_status_banner.dart';
import 'widgets/player_progress_bar.dart';
import 'widgets/player_transport_row.dart';
import 'widgets/speed_repeat_panel.dart';

class MantraPlayerView extends StatelessWidget {
  const MantraPlayerView({
    super.key,
    this.initialMantra,
    this.autoPlay = true,
  });

  final Mantra? initialMantra;
  final bool autoPlay;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MantraPlayerBloc(
        mantraRepository: context.read<MantraRepository>(),
        playbackRepository: context.read<MantraPlaybackRepository>(),
        initialMantra: initialMantra,
      )..add(MantraPlayerStarted(autoPlay: autoPlay)),
      child: const _MantraPlayerBody(),
    );
  }
}

class _MantraPlayerBody extends StatefulWidget {
  const _MantraPlayerBody();

  @override
  State<_MantraPlayerBody> createState() => _MantraPlayerBodyState();
}

class _MantraPlayerBodyState extends State<_MantraPlayerBody>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      context.read<MantraPlayerBloc>().add(const MantraPlayerAppBackgrounded());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final mq = MediaQuery.of(context);
    final isSmall = mq.size.height < AppSpacing.smallPhoneHeight ||
        mq.size.width < AppSpacing.smallPhoneWidth;
    final mandalaSize =
        isSmall ? AppSpacing.mandalaSizeSmall : AppSpacing.mandalaSize;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.mobileMaxWidth,
            ),
            child: BlocBuilder<MantraPlayerBloc, MantraPlayerState>(
              builder: (context, state) {
                final mantra = state.currentMantra;
                final bloc = context.read<MantraPlayerBloc>();
                final headerTitle = mantra.displayTitle;

                return LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.pageMargin),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Top Contextual Bar
                              Row(
                                children: [
                                  AppIconButton(
                                    icon: Icons.arrow_back_rounded,
                                    semanticLabel: AppStrings.a11yBackToMantras,
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                  ),
                                  const SizedBox(width: AppSpacing.gutterSm),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          AppStrings.nowChanting,
                                          style: AppTypography.labelSm.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                        ),
                                        Text(
                                          headerTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: (mantra.isCustom
                                                  ? AppTypography.devanagariTitle
                                                  : AppTypography.titleMd)
                                              .copyWith(
                                            color: colors.onSurface,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.gutterSm),
                                  Container(
                                    constraints: const BoxConstraints(
                                      minHeight: AppSpacing.statusPillHeight,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.gutterMd,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: state.isCompleted
                                          ? colors.marigoldSoft
                                          : colors.surfaceContainer,
                                      borderRadius: AppRadius.brFull,
                                    ),
                                    child: Text(
                                      state.repeatProgressLabel,
                                      style: AppTypography.labelSm.copyWith(
                                        color: state.isCompleted
                                            ? colors.onMarigoldSoft
                                            : colors.onSurface,
                                        fontFeatures:
                                            AppTypography.tabularFigures,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: AppSpacing.gutterLg),

                              // Mandala + Mantra text
                              Column(
                                children: [
                                  BreathingMandala(
                                    isPlaying: state.isPlaying,
                                    size: mandalaSize,
                                  ),
                                  const SizedBox(height: AppSpacing.gutterLg),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.gutterXs,
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          mantra.displayPlayerDevanagari,
                                          textAlign: TextAlign.center,
                                          style: AppTypography.devanagariPlayer
                                              .copyWith(
                                            color: colors.onSurface,
                                          ),
                                        ),
                                        if (mantra.transliteration != null &&
                                            mantra.transliteration!
                                                .isNotEmpty) ...[
                                          const SizedBox(
                                            height: AppSpacing.gutterSm,
                                          ),
                                          Text(
                                            mantra.transliteration!,
                                            textAlign: TextAlign.center,
                                            style: AppTypography.bodyMd
                                                .copyWith(
                                              color: colors.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                        const SizedBox(
                                          height: AppSpacing.gutterMd,
                                        ),
                                        Text(
                                          mantra.displayMeaning,
                                          textAlign: TextAlign.center,
                                          style: AppTypography.bodyMd.copyWith(
                                            color: colors.onSurface,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: AppSpacing.gutterLg),

                              // Error / Interruption feedback + Playback controls
                              Column(
                                children: [
                                  if (state.error != null ||
                                      state.interruptionNotice != null) ...[
                                    PlaybackStatusBanner(
                                      error: state.error,
                                      interruptionNotice:
                                          state.interruptionNotice,
                                      onFallbackToSpeech: () => bloc.add(
                                        const MantraPlayerFallbackSpeechRequested(),
                                      ),
                                      onRetry: () => bloc.add(
                                        const MantraPlayerRetryRequested(),
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterMd),
                                  ],
                                  PlayerProgressBar(
                                    isSpeech: state.isSpeech,
                                    hasRealDuration: state.hasRealDuration,
                                    isCompleted: state.isCompleted,
                                    position: state.position,
                                    duration: state.duration,
                                    voiceLabel: state.voiceLabel,
                                    onSeek: (pos) => bloc.add(
                                      MantraPlayerSeekRequested(pos),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterLg),
                                  PlayerTransportRow(
                                    isPlaying: state.isPlaying,
                                    isPaused: state.isPaused,
                                    isLoading: state.isLoading,
                                    onPrevious: () => bloc.add(
                                      const MantraPlayerPreviousRequested(),
                                    ),
                                    onTogglePlay: () => bloc.add(
                                      const MantraPlayerPlayToggled(),
                                    ),
                                    onNext: () => bloc.add(
                                      const MantraPlayerNextRequested(),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterLg),
                                  SpeedRepeatPanel(
                                    selectedSpeed: state.speed,
                                    selectedRepeat: state.repeatTarget,
                                    onSpeedSelected: (speed) => bloc.add(
                                      MantraPlayerSpeedSelected(speed),
                                    ),
                                    onRepeatSelected: (repeat) => bloc.add(
                                      MantraPlayerRepeatSelected(repeat),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

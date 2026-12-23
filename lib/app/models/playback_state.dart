import 'package:equatable/equatable.dart';

import 'mantra.dart';

enum PlaybackSourceMode {
  none,
  assetAudio,
  localAudio,
  speech,
}

enum PlaybackStatus {
  idle,
  loading,
  playing,
  paused,
  completed,
  error,
}

enum PlaybackErrorKind {
  missingAudioAsset,
  missingHindiVoice,
  missingEnglishVoice,
  playbackFailed,
}

class PlaybackError extends Equatable {
  const PlaybackError({
    required this.kind,
    required this.title,
    required this.message,
    this.canFallbackToSpeech = false,
  });

  final PlaybackErrorKind kind;
  final String title;
  final String message;
  final bool canFallbackToSpeech;

  @override
  List<Object?> get props => [kind, title, message, canFallbackToSpeech];
}

class PlaybackSnapshot extends Equatable {
  const PlaybackSnapshot({
    this.activeMantra,
    this.mode = PlaybackSourceMode.none,
    this.status = PlaybackStatus.idle,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.speed = 1.0,
    this.repeatTarget = 108,
    this.currentRepeat = 1,
    this.voiceLabel,
    this.error,
    this.interruptionNotice,
  });

  final Mantra? activeMantra;
  final PlaybackSourceMode mode;
  final PlaybackStatus status;
  final Duration position;
  final Duration duration;
  final double speed;
  final int repeatTarget;
  final int currentRepeat;
  final String? voiceLabel;
  final PlaybackError? error;
  final String? interruptionNotice;

  bool get isPlaying => status == PlaybackStatus.playing;
  bool get isPaused => status == PlaybackStatus.paused;
  bool get isLoading => status == PlaybackStatus.loading;
  bool get isSpeech => mode == PlaybackSourceMode.speech;
  bool get isAudioFile =>
      mode == PlaybackSourceMode.assetAudio ||
      mode == PlaybackSourceMode.localAudio;
  bool get hasRealDuration => isAudioFile && duration > Duration.zero;

  double get progressFraction {
    if (!hasRealDuration) return 0;
    return (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);
  }

  PlaybackSnapshot copyWith({
    Mantra? activeMantra,
    PlaybackSourceMode? mode,
    PlaybackStatus? status,
    Duration? position,
    Duration? duration,
    double? speed,
    int? repeatTarget,
    int? currentRepeat,
    String? voiceLabel,
    PlaybackError? error,
    String? interruptionNotice,
    bool clearError = false,
    bool clearNotice = false,
    bool clearVoiceLabel = false,
  }) {
    return PlaybackSnapshot(
      activeMantra: activeMantra ?? this.activeMantra,
      mode: mode ?? this.mode,
      status: status ?? this.status,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      speed: speed ?? this.speed,
      repeatTarget: repeatTarget ?? this.repeatTarget,
      currentRepeat: currentRepeat ?? this.currentRepeat,
      voiceLabel: clearVoiceLabel ? null : (voiceLabel ?? this.voiceLabel),
      error: clearError ? null : (error ?? this.error),
      interruptionNotice: clearNotice
          ? null
          : (interruptionNotice ?? this.interruptionNotice),
    );
  }

  @override
  List<Object?> get props => [
        activeMantra,
        mode,
        status,
        position,
        duration,
        speed,
        repeatTarget,
        currentRepeat,
        voiceLabel,
        error,
        interruptionNotice,
      ];
}

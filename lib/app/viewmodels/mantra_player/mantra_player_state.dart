import 'package:equatable/equatable.dart';

import '../../models/mantra.dart';

class MantraPlayerState extends Equatable {
  const MantraPlayerState({
    required this.mantras,
    required this.currentIndex,
    this.isPlaying = true,
    this.elapsedSeconds = 18,
    this.speed = 1.0,
    this.repeatTarget = 108,
    this.repeatCompleted = 14,
  });

  final List<Mantra> mantras;
  final int currentIndex;
  final bool isPlaying;
  final int elapsedSeconds;
  final double speed;
  final int repeatTarget;
  final int repeatCompleted;

  Mantra get currentMantra => mantras[currentIndex];
  int get durationSeconds => currentMantra.durationSeconds;

  double get progressFraction {
    if (durationSeconds <= 0) return 0;
    return (elapsedSeconds / durationSeconds).clamp(0.0, 1.0);
  }

  MantraPlayerState copyWith({
    List<Mantra>? mantras,
    int? currentIndex,
    bool? isPlaying,
    int? elapsedSeconds,
    double? speed,
    int? repeatTarget,
    int? repeatCompleted,
  }) {
    return MantraPlayerState(
      mantras: mantras ?? this.mantras,
      currentIndex: currentIndex ?? this.currentIndex,
      isPlaying: isPlaying ?? this.isPlaying,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      speed: speed ?? this.speed,
      repeatTarget: repeatTarget ?? this.repeatTarget,
      repeatCompleted: repeatCompleted ?? this.repeatCompleted,
    );
  }

  @override
  List<Object?> get props => [
        mantras,
        currentIndex,
        isPlaying,
        elapsedSeconds,
        speed,
        repeatTarget,
        repeatCompleted,
      ];
}

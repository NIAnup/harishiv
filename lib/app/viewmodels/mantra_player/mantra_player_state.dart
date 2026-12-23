import 'package:equatable/equatable.dart';

import '../../models/mantra.dart';
import '../../models/playback_state.dart';

class MantraPlayerState extends Equatable {
  const MantraPlayerState({
    required this.mantras,
    required this.currentIndex,
    this.snapshot = const PlaybackSnapshot(),
  });

  final List<Mantra> mantras;
  final int currentIndex;
  final PlaybackSnapshot snapshot;

  Mantra get currentMantra => mantras[currentIndex];
  bool get isPlaying => snapshot.isPlaying;
  bool get isPaused => snapshot.isPaused;
  bool get isLoading => snapshot.isLoading;
  bool get isSpeech => snapshot.isSpeech;
  bool get hasRealDuration => snapshot.hasRealDuration;
  bool get isCompleted => snapshot.status == PlaybackStatus.completed;
  double get progressFraction => snapshot.progressFraction;
  Duration get position => snapshot.position;
  Duration get duration => snapshot.duration;
  double get speed => snapshot.speed;
  int get repeatTarget => snapshot.repeatTarget;
  int get currentRepeat => snapshot.currentRepeat;
  String? get voiceLabel => snapshot.voiceLabel;
  PlaybackError? get error => snapshot.error;
  String? get interruptionNotice => snapshot.interruptionNotice;

  String get repeatProgressLabel => '$currentRepeat of $repeatTarget';

  MantraPlayerState copyWith({
    List<Mantra>? mantras,
    int? currentIndex,
    PlaybackSnapshot? snapshot,
  }) {
    return MantraPlayerState(
      mantras: mantras ?? this.mantras,
      currentIndex: currentIndex ?? this.currentIndex,
      snapshot: snapshot ?? this.snapshot,
    );
  }

  @override
  List<Object?> get props => [mantras, currentIndex, snapshot];
}

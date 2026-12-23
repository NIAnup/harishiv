import 'package:equatable/equatable.dart';

import '../../models/playback_state.dart';

sealed class MantraPlayerEvent extends Equatable {
  const MantraPlayerEvent();

  @override
  List<Object?> get props => [];
}

final class MantraPlayerStarted extends MantraPlayerEvent {
  const MantraPlayerStarted({this.autoPlay = true});
  final bool autoPlay;

  @override
  List<Object?> get props => [autoPlay];
}

final class MantraPlayerPlayToggled extends MantraPlayerEvent {
  const MantraPlayerPlayToggled();
}

final class MantraPlayerFallbackSpeechRequested extends MantraPlayerEvent {
  const MantraPlayerFallbackSpeechRequested();
}

final class MantraPlayerRetryRequested extends MantraPlayerEvent {
  const MantraPlayerRetryRequested();
}

final class MantraPlayerStopRequested extends MantraPlayerEvent {
  const MantraPlayerStopRequested();
}

final class MantraPlayerNextRequested extends MantraPlayerEvent {
  const MantraPlayerNextRequested();
}

final class MantraPlayerPreviousRequested extends MantraPlayerEvent {
  const MantraPlayerPreviousRequested();
}

final class MantraPlayerSeekRequested extends MantraPlayerEvent {
  const MantraPlayerSeekRequested(this.position);
  final Duration position;

  @override
  List<Object?> get props => [position];
}

final class MantraPlayerSpeedSelected extends MantraPlayerEvent {
  const MantraPlayerSpeedSelected(this.speed);
  final double speed;

  @override
  List<Object?> get props => [speed];
}

final class MantraPlayerRepeatSelected extends MantraPlayerEvent {
  const MantraPlayerRepeatSelected(this.repeatTarget);
  final int repeatTarget;

  @override
  List<Object?> get props => [repeatTarget];
}

final class MantraPlayerAppBackgrounded extends MantraPlayerEvent {
  const MantraPlayerAppBackgrounded();
}

final class MantraPlayerSnapshotUpdated extends MantraPlayerEvent {
  const MantraPlayerSnapshotUpdated(this.snapshot);
  final PlaybackSnapshot snapshot;

  @override
  List<Object?> get props => [snapshot];
}

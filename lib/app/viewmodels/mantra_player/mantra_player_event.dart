import 'package:equatable/equatable.dart';

sealed class MantraPlayerEvent extends Equatable {
  const MantraPlayerEvent();

  @override
  List<Object?> get props => [];
}

final class MantraPlayerPlayToggled extends MantraPlayerEvent {
  const MantraPlayerPlayToggled();
}

final class MantraPlayerNextRequested extends MantraPlayerEvent {
  const MantraPlayerNextRequested();
}

final class MantraPlayerPreviousRequested extends MantraPlayerEvent {
  const MantraPlayerPreviousRequested();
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

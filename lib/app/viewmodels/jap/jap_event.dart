import 'package:equatable/equatable.dart';

import '../../models/mantra.dart';

sealed class JapEvent extends Equatable {
  const JapEvent();

  @override
  List<Object?> get props => [];
}

final class JapStarted extends JapEvent {
  const JapStarted();
}

final class JapBeadTapped extends JapEvent {
  const JapBeadTapped();
}

final class JapUndoRequested extends JapEvent {
  const JapUndoRequested();
}

final class JapResetConfirmed extends JapEvent {
  const JapResetConfirmed();
}

final class JapCelebrationDismissed extends JapEvent {
  const JapCelebrationDismissed();
}

final class JapSoundToggled extends JapEvent {
  const JapSoundToggled();
}

final class JapVibrationToggled extends JapEvent {
  const JapVibrationToggled();
}

final class JapMantraChanged extends JapEvent {
  const JapMantraChanged(this.mantra);
  final Mantra mantra;

  @override
  List<Object?> get props => [mantra];
}

final class JapDailyGoalUpdated extends JapEvent {
  const JapDailyGoalUpdated(this.dailyGoalChants);
  final int dailyGoalChants;

  @override
  List<Object?> get props => [dailyGoalChants];
}

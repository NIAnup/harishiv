import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/mantra.dart';
import '../../repositories/mantra_repository.dart';
import 'mantra_player_event.dart';
import 'mantra_player_state.dart';

class MantraPlayerBloc extends Bloc<MantraPlayerEvent, MantraPlayerState> {
  MantraPlayerBloc({
    required MantraRepository mantraRepository,
    Mantra? initialMantra,
  }) : super(_createInitial(mantraRepository, initialMantra)) {
    on<MantraPlayerPlayToggled>(_onPlayToggled);
    on<MantraPlayerNextRequested>(_onNext);
    on<MantraPlayerPreviousRequested>(_onPrevious);
    on<MantraPlayerSpeedSelected>(_onSpeedSelected);
    on<MantraPlayerRepeatSelected>(_onRepeatSelected);
  }

  static const List<double> speedOptions = [0.75, 1.0, 1.25];
  static const List<int> repeatOptions = [11, 21, 108];

  static MantraPlayerState _createInitial(
    MantraRepository repository,
    Mantra? initialMantra,
  ) {
    final mantras = repository.getMantras();
    final targetId = initialMantra?.id ?? 'gayatri';
    final index = mantras.indexWhere((m) => m.id == targetId);
    final resolvedIndex = index >= 0 ? index : 0;
    final duration = mantras[resolvedIndex].durationSeconds;
    return MantraPlayerState(
      mantras: mantras,
      currentIndex: resolvedIndex,
      elapsedSeconds: duration == 42 ? 18 : (duration * 2) ~/ 5,
    );
  }

  void _onPlayToggled(
    MantraPlayerPlayToggled event,
    Emitter<MantraPlayerState> emit,
  ) {
    emit(state.copyWith(isPlaying: !state.isPlaying));
  }

  void _onNext(
    MantraPlayerNextRequested event,
    Emitter<MantraPlayerState> emit,
  ) {
    final nextIndex = (state.currentIndex + 1) % state.mantras.length;
    final nextDuration = state.mantras[nextIndex].durationSeconds;
    emit(
      state.copyWith(
        currentIndex: nextIndex,
        elapsedSeconds: (nextDuration * 2) ~/ 5,
        repeatCompleted: 1,
      ),
    );
  }

  void _onPrevious(
    MantraPlayerPreviousRequested event,
    Emitter<MantraPlayerState> emit,
  ) {
    final prevIndex =
        (state.currentIndex - 1 + state.mantras.length) % state.mantras.length;
    final prevDuration = state.mantras[prevIndex].durationSeconds;
    emit(
      state.copyWith(
        currentIndex: prevIndex,
        elapsedSeconds: (prevDuration * 2) ~/ 5,
        repeatCompleted: 1,
      ),
    );
  }

  void _onSpeedSelected(
    MantraPlayerSpeedSelected event,
    Emitter<MantraPlayerState> emit,
  ) {
    emit(state.copyWith(speed: event.speed));
  }

  void _onRepeatSelected(
    MantraPlayerRepeatSelected event,
    Emitter<MantraPlayerState> emit,
  ) {
    final completed = switch (event.repeatTarget) {
      11 => 4,
      21 => 7,
      _ => 14,
    };
    emit(
      state.copyWith(
        repeatTarget: event.repeatTarget,
        repeatCompleted: completed,
      ),
    );
  }
}

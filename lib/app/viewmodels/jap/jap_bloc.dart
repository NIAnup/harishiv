import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/jap_repository.dart';
import '../../repositories/mantra_repository.dart';
import 'jap_event.dart';
import 'jap_state.dart';

class JapBloc extends Bloc<JapEvent, JapState> {
  JapBloc({
    required JapRepository japRepository,
    required MantraRepository mantraRepository,
  })  : _japRepository = japRepository,
        _mantraRepository = mantraRepository,
        super(
          JapState(
            session: japRepository.getCurrentSession(),
            activeMantra: _resolveActiveMantra(mantraRepository),
          ),
        ) {
    on<JapStarted>(_onStarted);
    on<JapBeadTapped>(_onBeadTapped);
    on<JapUndoRequested>(_onUndoRequested);
    on<JapResetConfirmed>(_onResetConfirmed);
    on<JapCelebrationDismissed>(_onCelebrationDismissed);
    on<JapSoundToggled>(_onSoundToggled);
    on<JapVibrationToggled>(_onVibrationToggled);
    on<JapMantraChanged>(_onMantraChanged);
    on<JapDailyGoalUpdated>(_onDailyGoalUpdated);
  }

  final JapRepository _japRepository;
  final MantraRepository _mantraRepository;

  static _resolveActiveMantra(MantraRepository repo) {
    final selectedId = repo.getSelectedMantraId();
    final mantras = repo.getMantras();
    return mantras.firstWhere(
      (m) => m.id == selectedId,
      orElse: () => mantras.first,
    );
  }

  void _onStarted(JapStarted event, Emitter<JapState> emit) {
    emit(
      state.copyWith(
        session: _japRepository.getCurrentSession(),
        activeMantra: _resolveActiveMantra(_mantraRepository),
      ),
    );
  }

  void _onBeadTapped(JapBeadTapped event, Emitter<JapState> emit) {
    final current = state.session;
    final total = current.totalBeadsPerMala;
    int nextBead;
    int nextMalas = current.malasCompletedToday;
    bool showCelebration = state.showCelebration;

    if (current.currentBead >= total) {
      nextBead = 1;
      showCelebration = false;
    } else {
      nextBead = current.currentBead + 1;
    }

    final nextTodayTotal = current.todayTotal + 1;
    if (nextBead == total) {
      nextMalas += 1;
      showCelebration = true;
    }

    final updated = current.copyWith(
      currentBead: nextBead,
      malasCompletedToday: nextMalas,
      todayTotal: nextTodayTotal,
    );
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated, showCelebration: showCelebration));
  }

  void _onUndoRequested(JapUndoRequested event, Emitter<JapState> emit) {
    final current = state.session;
    if (current.currentBead <= 0) return;

    final updated = current.copyWith(
      currentBead: current.currentBead - 1,
      todayTotal: current.todayTotal > 0 ? current.todayTotal - 1 : 0,
    );
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated, showCelebration: false));
  }

  void _onResetConfirmed(JapResetConfirmed event, Emitter<JapState> emit) {
    final updated = state.session.copyWith(currentBead: 0);
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated, showCelebration: false));
  }

  void _onCelebrationDismissed(
    JapCelebrationDismissed event,
    Emitter<JapState> emit,
  ) {
    emit(state.copyWith(showCelebration: false));
  }

  void _onSoundToggled(JapSoundToggled event, Emitter<JapState> emit) {
    final updated = state.session.copyWith(
      soundEnabled: !state.session.soundEnabled,
    );
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated));
  }

  void _onVibrationToggled(JapVibrationToggled event, Emitter<JapState> emit) {
    final updated = state.session.copyWith(
      vibrationEnabled: !state.session.vibrationEnabled,
    );
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated));
  }

  void _onMantraChanged(JapMantraChanged event, Emitter<JapState> emit) {
    final updated = state.session.copyWith(mantraId: event.mantra.id);
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated, activeMantra: event.mantra));
  }

  void _onDailyGoalUpdated(
    JapDailyGoalUpdated event,
    Emitter<JapState> emit,
  ) {
    final updated = state.session.copyWith(
      dailyGoalChants: event.dailyGoalChants,
    );
    _japRepository.saveSession(updated);
    emit(state.copyWith(session: updated));
  }
}

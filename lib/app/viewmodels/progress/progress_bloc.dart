import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/jap_repository.dart';
import 'progress_event.dart';
import 'progress_state.dart';

class ProgressBloc extends Bloc<ProgressEvent, ProgressState> {
  ProgressBloc({required JapRepository japRepository})
      : _japRepository = japRepository,
        super(ProgressState(summary: japRepository.getProgressSummary())) {
    on<ProgressTimeframeSelected>(_onTimeframeSelected);
    on<ProgressOfflineEntryAdded>(_onOfflineEntryAdded);
  }

  final JapRepository _japRepository;

  void _onTimeframeSelected(
    ProgressTimeframeSelected event,
    Emitter<ProgressState> emit,
  ) {
    emit(state.copyWith(timeframe: event.timeframe));
  }

  void _onOfflineEntryAdded(
    ProgressOfflineEntryAdded event,
    Emitter<ProgressState> emit,
  ) {
    if (event.malas <= 0) return;
    final updated = _japRepository.addOfflineEntry(
      mantraTitle: event.mantraTitle,
      mantraDevanagari: event.mantraDevanagari,
      malas: event.malas,
    );
    emit(state.copyWith(summary: updated));
  }
}

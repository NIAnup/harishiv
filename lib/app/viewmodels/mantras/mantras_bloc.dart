import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/mantra_repository.dart';
import 'mantras_event.dart';
import 'mantras_state.dart';

class MantrasBloc extends Bloc<MantrasEvent, MantrasState> {
  MantrasBloc({required MantraRepository mantraRepository})
      : _mantraRepository = mantraRepository,
        super(
          MantrasState(
            mantras: mantraRepository.getMantras(),
            selectedMantraId: mantraRepository.getSelectedMantraId(),
          ),
        ) {
    on<MantrasLoaded>(_onLoaded);
    on<MantrasSelected>(_onSelected);
    on<MantrasCustomAdded>(_onCustomAdded);
    on<MantrasCustomUpdated>(_onCustomUpdated);
    on<MantrasCustomDeleted>(_onCustomDeleted);
  }

  final MantraRepository _mantraRepository;

  Future<void> _onLoaded(
    MantrasLoaded event,
    Emitter<MantrasState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    await _mantraRepository.load();
    emit(
      state.copyWith(
        mantras: _mantraRepository.getMantras(),
        selectedMantraId: _mantraRepository.getSelectedMantraId(),
        isLoading: false,
      ),
    );
  }

  Future<void> _onSelected(
    MantrasSelected event,
    Emitter<MantrasState> emit,
  ) async {
    await _mantraRepository.selectMantra(event.mantraId);
    emit(state.copyWith(selectedMantraId: event.mantraId));
  }

  Future<void> _onCustomAdded(
    MantrasCustomAdded event,
    Emitter<MantrasState> emit,
  ) async {
    if (event.title.trim().isEmpty || event.mantraText.trim().isEmpty) return;
    await _mantraRepository.addCustomMantra(
      title: event.title,
      mantraText: event.mantraText,
      transliteration: event.transliteration,
      meaning: event.meaning,
      sourceAudioPath: event.sourceAudioPath,
      audioFileName: event.audioFileName,
    );
    emit(state.copyWith(mantras: _mantraRepository.getMantras()));
  }

  Future<void> _onCustomUpdated(
    MantrasCustomUpdated event,
    Emitter<MantrasState> emit,
  ) async {
    if (event.title.trim().isEmpty || event.mantraText.trim().isEmpty) return;
    await _mantraRepository.updateCustomMantra(
      id: event.id,
      title: event.title,
      mantraText: event.mantraText,
      transliteration: event.transliteration,
      meaning: event.meaning,
      sourceAudioPath: event.sourceAudioPath,
      audioFileName: event.audioFileName,
      removeAudio: event.removeAudio,
    );
    emit(state.copyWith(mantras: _mantraRepository.getMantras()));
  }

  Future<void> _onCustomDeleted(
    MantrasCustomDeleted event,
    Emitter<MantrasState> emit,
  ) async {
    final fallbackId = await _mantraRepository.deleteCustomMantra(event.id);
    emit(
      state.copyWith(
        mantras: _mantraRepository.getMantras(),
        selectedMantraId: fallbackId,
      ),
    );
  }
}

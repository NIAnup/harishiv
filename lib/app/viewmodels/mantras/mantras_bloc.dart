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
    on<MantrasSelected>(_onSelected);
    on<MantrasCustomAdded>(_onCustomAdded);
  }

  final MantraRepository _mantraRepository;

  void _onSelected(MantrasSelected event, Emitter<MantrasState> emit) {
    _mantraRepository.selectMantra(event.mantraId);
    emit(state.copyWith(selectedMantraId: event.mantraId));
  }

  void _onCustomAdded(MantrasCustomAdded event, Emitter<MantrasState> emit) {
    final title = event.devanagariOrTitle.trim();
    if (title.isEmpty) return;
    _mantraRepository.addCustomMantra(
      devanagariOrTitle: title,
      note: event.note,
    );
    emit(state.copyWith(mantras: _mantraRepository.getMantras()));
  }
}

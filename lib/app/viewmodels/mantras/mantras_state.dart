import 'package:equatable/equatable.dart';

import '../../models/mantra.dart';

class MantrasState extends Equatable {
  const MantrasState({
    required this.mantras,
    required this.selectedMantraId,
  });

  final List<Mantra> mantras;
  final String selectedMantraId;

  Mantra get selectedMantra => mantras.firstWhere(
        (m) => m.id == selectedMantraId,
        orElse: () => mantras.first,
      );

  MantrasState copyWith({
    List<Mantra>? mantras,
    String? selectedMantraId,
  }) {
    return MantrasState(
      mantras: mantras ?? this.mantras,
      selectedMantraId: selectedMantraId ?? this.selectedMantraId,
    );
  }

  @override
  List<Object?> get props => [mantras, selectedMantraId];
}

import 'package:equatable/equatable.dart';

import '../../models/mantra.dart';

class MantrasState extends Equatable {
  const MantrasState({
    required this.mantras,
    required this.selectedMantraId,
    this.isLoading = false,
  });

  final List<Mantra> mantras;
  final String selectedMantraId;
  final bool isLoading;

  List<Mantra> get builtInMantras =>
      mantras.where((m) => !m.isCustom).toList(growable: false);

  List<Mantra> get customMantras =>
      mantras.where((m) => m.isCustom).toList(growable: false);

  Mantra get selectedMantra => mantras.firstWhere(
        (m) => m.id == selectedMantraId,
        orElse: () => mantras.first,
      );

  MantrasState copyWith({
    List<Mantra>? mantras,
    String? selectedMantraId,
    bool? isLoading,
  }) {
    return MantrasState(
      mantras: mantras ?? this.mantras,
      selectedMantraId: selectedMantraId ?? this.selectedMantraId,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [mantras, selectedMantraId, isLoading];
}

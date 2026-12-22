import 'package:equatable/equatable.dart';

sealed class MantrasEvent extends Equatable {
  const MantrasEvent();

  @override
  List<Object?> get props => [];
}

final class MantrasSelected extends MantrasEvent {
  const MantrasSelected(this.mantraId);
  final String mantraId;

  @override
  List<Object?> get props => [mantraId];
}

final class MantrasCustomAdded extends MantrasEvent {
  const MantrasCustomAdded({
    required this.devanagariOrTitle,
    this.note,
  });

  final String devanagariOrTitle;
  final String? note;

  @override
  List<Object?> get props => [devanagariOrTitle, note];
}

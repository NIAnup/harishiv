import 'package:equatable/equatable.dart';

enum ProgressTimeframe { week, month, year }

sealed class ProgressEvent extends Equatable {
  const ProgressEvent();

  @override
  List<Object?> get props => [];
}

final class ProgressTimeframeSelected extends ProgressEvent {
  const ProgressTimeframeSelected(this.timeframe);
  final ProgressTimeframe timeframe;

  @override
  List<Object?> get props => [timeframe];
}

final class ProgressOfflineEntryAdded extends ProgressEvent {
  const ProgressOfflineEntryAdded({
    required this.mantraTitle,
    required this.mantraDevanagari,
    required this.malas,
  });

  final String mantraTitle;
  final String mantraDevanagari;
  final int malas;

  @override
  List<Object?> get props => [mantraTitle, mantraDevanagari, malas];
}

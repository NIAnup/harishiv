import 'package:equatable/equatable.dart';

import '../../models/daily_log.dart';
import 'progress_event.dart';

class ProgressState extends Equatable {
  const ProgressState({
    required this.summary,
    this.timeframe = ProgressTimeframe.week,
  });

  final ProgressSummary summary;
  final ProgressTimeframe timeframe;

  ProgressState copyWith({
    ProgressSummary? summary,
    ProgressTimeframe? timeframe,
  }) {
    return ProgressState(
      summary: summary ?? this.summary,
      timeframe: timeframe ?? this.timeframe,
    );
  }

  @override
  List<Object?> get props => [summary, timeframe];
}

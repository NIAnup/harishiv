import 'package:equatable/equatable.dart';

import '../../models/jap_session.dart';
import '../../models/mantra.dart';

class JapState extends Equatable {
  const JapState({
    required this.session,
    required this.activeMantra,
    this.showCelebration = false,
  });

  final JapSession session;
  final Mantra activeMantra;
  final bool showCelebration;

  JapState copyWith({
    JapSession? session,
    Mantra? activeMantra,
    bool? showCelebration,
  }) {
    return JapState(
      session: session ?? this.session,
      activeMantra: activeMantra ?? this.activeMantra,
      showCelebration: showCelebration ?? this.showCelebration,
    );
  }

  @override
  List<Object?> get props => [session, activeMantra, showCelebration];
}

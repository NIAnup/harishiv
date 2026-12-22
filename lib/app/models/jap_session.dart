import 'package:equatable/equatable.dart';

class JapSession extends Equatable {
  const JapSession({
    required this.mantraId,
    required this.currentBead,
    required this.malasCompletedToday,
    required this.todayTotal,
    required this.dailyGoalChants,
    required this.streakDays,
    this.soundEnabled = true,
    this.vibrationEnabled = true,
    this.totalBeadsPerMala = 108,
  });

  final String mantraId;
  final int currentBead;
  final int malasCompletedToday;
  final int todayTotal;
  final int dailyGoalChants;
  final int streakDays;
  final bool soundEnabled;
  final bool vibrationEnabled;
  final int totalBeadsPerMala;

  JapSession copyWith({
    String? mantraId,
    int? currentBead,
    int? malasCompletedToday,
    int? todayTotal,
    int? dailyGoalChants,
    int? streakDays,
    bool? soundEnabled,
    bool? vibrationEnabled,
    int? totalBeadsPerMala,
  }) {
    return JapSession(
      mantraId: mantraId ?? this.mantraId,
      currentBead: currentBead ?? this.currentBead,
      malasCompletedToday: malasCompletedToday ?? this.malasCompletedToday,
      todayTotal: todayTotal ?? this.todayTotal,
      dailyGoalChants: dailyGoalChants ?? this.dailyGoalChants,
      streakDays: streakDays ?? this.streakDays,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      totalBeadsPerMala: totalBeadsPerMala ?? this.totalBeadsPerMala,
    );
  }

  @override
  List<Object?> get props => [
        mantraId,
        currentBead,
        malasCompletedToday,
        todayTotal,
        dailyGoalChants,
        streakDays,
        soundEnabled,
        vibrationEnabled,
        totalBeadsPerMala,
      ];
}

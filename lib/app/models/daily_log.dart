import 'package:equatable/equatable.dart';

class DailyBarEntry extends Equatable {
  const DailyBarEntry({
    required this.dayLabel,
    required this.chants,
    this.isPeak = false,
    this.isToday = false,
    this.isLow = false,
  });

  final String dayLabel;
  final int chants;
  final bool isPeak;
  final bool isToday;
  final bool isLow;

  @override
  List<Object?> get props => [dayLabel, chants, isPeak, isToday, isLow];
}

class MonthlyChartPoint extends Equatable {
  const MonthlyChartPoint({
    required this.label,
    required this.chants,
    this.isPeak = false,
  });

  final String label;
  final int chants;
  final bool isPeak;

  @override
  List<Object?> get props => [label, chants, isPeak];
}

class DailyLogEntry extends Equatable {
  const DailyLogEntry({
    required this.id,
    required this.date,
    required this.mantraTitle,
    required this.mantraDevanagari,
    required this.chants,
    required this.malas,
    this.isOffline = false,
  });

  final String id;
  final DateTime date;
  final String mantraTitle;
  final String mantraDevanagari;
  final int chants;
  final int malas;
  final bool isOffline;

  @override
  List<Object?> get props => [
        id,
        date,
        mantraTitle,
        mantraDevanagari,
        chants,
        malas,
        isOffline,
      ];
}

class ProgressSummary extends Equatable {
  const ProgressSummary({
    required this.weekTotalChants,
    required this.weekMalas,
    required this.weekPeak,
    required this.weeklyBars,
    required this.monthTotalChants,
    required this.monthMalas,
    required this.monthBest,
    required this.monthPoints,
    required this.yearTotalChants,
    required this.yearMalas,
    required this.yearActiveDays,
    required this.heatmapLevels,
    required this.totalAllTimeChants,
    required this.totalAllTimeMalas,
    required this.bestDayChants,
    required this.bestDaySubtitle,
    required this.longestStreakDays,
    required this.currentStreakDays,
    required this.entries,
  });

  final int weekTotalChants;
  final int weekMalas;
  final int weekPeak;
  final List<DailyBarEntry> weeklyBars;

  final int monthTotalChants;
  final int monthMalas;
  final int monthBest;
  final List<MonthlyChartPoint> monthPoints;

  final int yearTotalChants;
  final int yearMalas;
  final int yearActiveDays;
  final List<int> heatmapLevels; // 98 entries (14 weeks x 7 days), values 0..3

  final int totalAllTimeChants;
  final int totalAllTimeMalas;
  final int bestDayChants;
  final String bestDaySubtitle;
  final int longestStreakDays;
  final int currentStreakDays;

  final List<DailyLogEntry> entries;

  ProgressSummary copyWith({
    int? totalAllTimeChants,
    int? totalAllTimeMalas,
    List<DailyLogEntry>? entries,
  }) {
    return ProgressSummary(
      weekTotalChants: weekTotalChants,
      weekMalas: weekMalas,
      weekPeak: weekPeak,
      weeklyBars: weeklyBars,
      monthTotalChants: monthTotalChants,
      monthMalas: monthMalas,
      monthBest: monthBest,
      monthPoints: monthPoints,
      yearTotalChants: yearTotalChants,
      yearMalas: yearMalas,
      yearActiveDays: yearActiveDays,
      heatmapLevels: heatmapLevels,
      totalAllTimeChants: totalAllTimeChants ?? this.totalAllTimeChants,
      totalAllTimeMalas: totalAllTimeMalas ?? this.totalAllTimeMalas,
      bestDayChants: bestDayChants,
      bestDaySubtitle: bestDaySubtitle,
      longestStreakDays: longestStreakDays,
      currentStreakDays: currentStreakDays,
      entries: entries ?? this.entries,
    );
  }

  @override
  List<Object?> get props => [
        weekTotalChants,
        weekMalas,
        weekPeak,
        weeklyBars,
        monthTotalChants,
        monthMalas,
        monthBest,
        monthPoints,
        yearTotalChants,
        yearMalas,
        yearActiveDays,
        heatmapLevels,
        totalAllTimeChants,
        totalAllTimeMalas,
        bestDayChants,
        bestDaySubtitle,
        longestStreakDays,
        currentStreakDays,
        entries,
      ];
}

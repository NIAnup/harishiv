import '../models/daily_log.dart';
import '../models/jap_session.dart';

abstract class JapRepository {
  JapSession getCurrentSession();
  ProgressSummary getProgressSummary();
  void saveSession(JapSession session);
  ProgressSummary addOfflineEntry({
    required String mantraTitle,
    required String mantraDevanagari,
    required int malas,
  });
}

/// Sample in-memory implementation matching Stitch data exactly.
class SampleJapRepository implements JapRepository {
  JapSession _session = const JapSession(
    mantraId: 'shiva',
    currentBead: 54,
    malasCompletedToday: 3,
    todayTotal: 378,
    dailyGoalChants: 540,
    streakDays: 14,
  );

  late ProgressSummary _summary = ProgressSummary(
    weekTotalChants: 2646,
    weekMalas: 24,
    weekPeak: 540,
    weeklyBars: const [
      DailyBarEntry(dayLabel: 'Mon', chants: 432),
      DailyBarEntry(dayLabel: 'Tue', chants: 324),
      DailyBarEntry(dayLabel: 'Wed', chants: 540, isPeak: true),
      DailyBarEntry(dayLabel: 'Thu', chants: 216, isLow: true),
      DailyBarEntry(dayLabel: 'Fri', chants: 432),
      DailyBarEntry(dayLabel: 'Sat', chants: 324),
      DailyBarEntry(dayLabel: 'Sun', chants: 378, isToday: true),
    ],
    monthTotalChants: 9828,
    monthMalas: 91,
    monthBest: 648,
    monthPoints: const [
      MonthlyChartPoint(label: 'Dec 1', chants: 204),
      MonthlyChartPoint(label: 'Dec 6', chants: 364),
      MonthlyChartPoint(label: 'Dec 10', chants: 312),
      MonthlyChartPoint(label: 'Dec 14', chants: 648, isPeak: true),
      MonthlyChartPoint(label: 'Dec 18', chants: 424),
      MonthlyChartPoint(label: 'Dec 22', chants: 468),
    ],
    yearTotalChants: 18468,
    yearMalas: 171,
    yearActiveDays: 112,
    heatmapLevels: const [
      0, 1, 2, 2, 1, 2, 3, 1, 2, 2, 0, 1, 2, 2,
      2, 2, 3, 2, 1, 2, 2, 1, 1, 2, 2, 2, 3, 2,
      0, 1, 1, 2, 2, 2, 1, 2, 2, 3, 2, 2, 1, 2,
      2, 1, 2, 2, 3, 2, 2, 1, 2, 2, 2, 1, 2, 3,
      2, 2, 1, 2, 2, 2, 1, 0, 1, 2, 2, 3, 2, 2,
      2, 2, 2, 1, 2, 3, 2, 2, 1, 2, 2, 2, 2, 3,
      2, 3, 2, 2, 1, 2, 2, 2, 2, 3, 2, 2, 2, 2,
    ],
    totalAllTimeChants: 18468,
    totalAllTimeMalas: 171,
    bestDayChants: 648,
    bestDaySubtitle: '6 malas · Dec 14',
    longestStreakDays: 21,
    currentStreakDays: 14,
    entries: [
      DailyLogEntry(
        id: 'log_1',
        date: DateTime(2026, 12, 22),
        mantraTitle: 'Om Namah Shivaya',
        mantraDevanagari: 'ॐ नमः शिवाय',
        chants: 378,
        malas: 3,
      ),
      DailyLogEntry(
        id: 'log_2',
        date: DateTime(2026, 12, 21),
        mantraTitle: 'Gayatri Mantra',
        mantraDevanagari: 'ॐ भूर्भुवः स्वः तत्सवितुर्वरेण्यं',
        chants: 324,
        malas: 3,
      ),
      DailyLogEntry(
        id: 'log_3',
        date: DateTime(2026, 12, 20),
        mantraTitle: 'Hare Krishna Mahamantra',
        mantraDevanagari: 'हरे कृष्ण हरे कृष्ण कृष्ण कृष्ण हरे हरे',
        chants: 432,
        malas: 4,
      ),
      DailyLogEntry(
        id: 'log_4',
        date: DateTime(2026, 12, 19),
        mantraTitle: 'Shri Ram Jai Ram Jai Jai Ram',
        mantraDevanagari: 'श्री राम जय राम जय जय राम',
        chants: 216,
        malas: 2,
        isOffline: true,
      ),
      DailyLogEntry(
        id: 'log_5',
        date: DateTime(2026, 12, 14),
        mantraTitle: 'Om Namah Shivaya',
        mantraDevanagari: 'ॐ नमः शिवाय',
        chants: 648,
        malas: 6,
      ),
    ],
  );

  @override
  JapSession getCurrentSession() => _session;

  @override
  ProgressSummary getProgressSummary() => _summary;

  @override
  void saveSession(JapSession session) {
    _session = session;
  }

  @override
  ProgressSummary addOfflineEntry({
    required String mantraTitle,
    required String mantraDevanagari,
    required int malas,
  }) {
    final chants = malas * 108;
    final newEntry = DailyLogEntry(
      id: 'offline_${DateTime.now().microsecondsSinceEpoch}',
      date: DateTime(2026, 12, 22),
      mantraTitle: mantraTitle,
      mantraDevanagari: mantraDevanagari,
      chants: chants,
      malas: malas,
      isOffline: true,
    );
    _summary = _summary.copyWith(
      totalAllTimeChants: _summary.totalAllTimeChants + chants,
      totalAllTimeMalas: _summary.totalAllTimeMalas + malas,
      entries: [newEntry, ..._summary.entries],
    );
    return _summary;
  }
}

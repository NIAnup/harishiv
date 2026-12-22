/// Simple date and day-label formatting helpers.
class DateFormatter {
  DateFormatter._();

  static const List<String> _monthsShort = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _weekdaysShort = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static String shortMonthDay(DateTime date) {
    return '${_monthsShort[date.month - 1]} ${date.day}';
  }

  static String weekdayShort(DateTime date) {
    return _weekdaysShort[date.weekday - 1];
  }

  static String relativeDayLabel(DateTime date, DateTime today) {
    final d = DateTime(date.year, date.month, date.day);
    final t = DateTime(today.year, today.month, today.day);
    final diff = t.difference(d).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${shortMonthDay(date)}, ${date.year}';
  }
}

/// Formats chant counts, malas, and durations without percentages.
class NumberFormatter {
  NumberFormatter._();

  /// Formats integer with thousands separators (e.g. `18468` -> `18,468`).
  static String withCommas(int value) {
    final negative = value < 0;
    final digits = value.abs().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final posFromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }
    return negative ? '-${buffer.toString()}' : buffer.toString();
  }

  /// Pluralizes `mala` / `malas`.
  static String malasLabel(int malas) {
    return '${withCommas(malas)} ${malas == 1 ? 'mala' : 'malas'}';
  }

  /// Formats `"540 chants · 5 malas"`.
  static String chantsAndMalas(int chants, int malas) {
    return '${withCommas(chants)} chants · ${malasLabel(malas)}';
  }

  /// Formats seconds as `m:ss` (e.g. `18` -> `0:18`).
  static String durationMmSs(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final mins = safe ~/ 60;
    final secs = safe % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }
}

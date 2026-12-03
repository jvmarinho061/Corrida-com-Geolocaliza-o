abstract final class RunFormatter {
  static String kilometers(double value) =>
      value.toStringAsFixed(1).replaceFirst('.0', '').replaceFirst('.', ',');

  static String percentage(double fraction) => '${(fraction * 100).round()}%';

  static String pace(Duration? pace) {
    if (pace == null) return '--';
    return '${pace.inMinutes}:${_twoDigits(pace.inSeconds % 60)}';
  }

  static String minutes(Duration duration) {
    if (duration.inHours == 0) return '${duration.inMinutes}';
    return '${duration.inHours}h ${_twoDigits(duration.inMinutes % 60)}';
  }

  static String _twoDigits(int value) => value.toString().padLeft(2, '0');
}

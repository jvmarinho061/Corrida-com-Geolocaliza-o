abstract final class DateFormatter {
  static const _weekdays = ['SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB', 'DOM'];
  static const _months = [
    'janeiro',
    'fevereiro',
    'março',
    'abril',
    'maio',
    'junho',
    'julho',
    'agosto',
    'setembro',
    'outubro',
    'novembro',
    'dezembro',
  ];

  /// Recebe o dia no padrão de [DateTime.weekday]: 1 (segunda) a 7 (domingo).
  static String weekday(int weekday) => _weekdays[weekday - 1];

  static String month(DateTime date) => _months[date.month - 1];

  /// Ex.: `SÁB, 21 NOV`.
  static String shortDate(DateTime date) =>
      '${weekday(date.weekday)}, ${_dayAndMonth(date)}';

  /// Ex.: `16–22 NOV` ou `30 NOV–6 DEZ`.
  static String period(DateTime start, DateTime end) {
    final startLabel = start.month == end.month
        ? '${start.day}'
        : _dayAndMonth(start);
    return '$startLabel–${_dayAndMonth(end)}';
  }

  static String relativeDateTime(DateTime date, {required DateTime today}) {
    final isToday =
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
    final time = '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';
    return '${isToday ? 'Hoje' : _dayAndMonth(date)}, $time';
  }

  static String _dayAndMonth(DateTime date) =>
      '${date.day} ${month(date).substring(0, 3).toUpperCase()}';

  static String _twoDigits(int value) => value.toString().padLeft(2, '0');
}

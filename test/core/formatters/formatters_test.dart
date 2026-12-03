import 'package:flutter_test/flutter_test.dart';
import 'package:project/core/formatters/date_formatter.dart';
import 'package:project/core/formatters/run_formatter.dart';

void main() {
  test('formata distância com vírgula e sem decimal desnecessário', () {
    expect(RunFormatter.kilometers(18.4), '18,4');
    expect(RunFormatter.kilometers(25), '25');
    expect(RunFormatter.kilometers(10.04), '10');
  });

  test('formata ritmo e duração', () {
    expect(RunFormatter.pace(const Duration(minutes: 5, seconds: 4)), '5:04');
    expect(RunFormatter.pace(null), '--');
    expect(RunFormatter.minutes(const Duration(minutes: 15)), '15');
    expect(RunFormatter.minutes(const Duration(minutes: 65)), '1h 05');
  });

  test('formata período dentro do mês e entre meses', () {
    expect(
      DateFormatter.period(DateTime(2026, 11, 16), DateTime(2026, 11, 22)),
      '16–22 NOV',
    );
    expect(
      DateFormatter.period(DateTime(2026, 11, 30), DateTime(2026, 12, 6)),
      '30 NOV–6 DEZ',
    );
  });

  test('usa "Hoje" somente para o dia atual', () {
    final today = DateTime(2026, 11, 21);
    expect(
      DateFormatter.relativeDateTime(
        DateTime(2026, 11, 21, 7, 12),
        today: today,
      ),
      'Hoje, 07:12',
    );
    expect(
      DateFormatter.relativeDateTime(DateTime(2026, 11, 19, 18), today: today),
      '19 NOV, 18:00',
    );
  });
}

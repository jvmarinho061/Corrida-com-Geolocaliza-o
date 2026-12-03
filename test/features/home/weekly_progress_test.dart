import 'package:flutter_test/flutter_test.dart';
import 'package:project/features/home/domain/run.dart';
import 'package:project/features/home/domain/weekly_progress.dart';

void main() {
  final monday = DateTime(2026, 11, 16);

  Run run(int day, double km, int minutes) => Run(
    title: 'Corrida',
    startedAt: DateTime(2026, 11, day, 7),
    distanceKm: km,
    duration: Duration(minutes: minutes),
  );

  test('soma as corridas e agrupa por dia', () {
    final week = WeeklyProgress(
      startDate: monday,
      targetKm: 20,
      runs: [run(16, 2, 10), run(16, 3, 15), run(22, 5, 35)],
    );

    expect(week.distanceKm, 10);
    expect(week.dailyDistancesKm, [5, 0, 0, 0, 0, 0, 5]);
    expect(week.goal.progress, 0.5);
    expect(week.averagePace, const Duration(minutes: 6));
    expect(week.endDate, DateTime(2026, 11, 22));
  });

  test('semana sem corridas não tem ritmo médio', () {
    final week = WeeklyProgress(
      startDate: monday,
      targetKm: 20,
      runs: const [],
    );

    expect(week.distanceKm, 0);
    expect(week.averagePace, isNull);
  });
}

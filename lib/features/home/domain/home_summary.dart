import 'distance_goal.dart';
import 'run.dart';
import 'weekly_progress.dart';

class HomeSummary {
  const HomeSummary({
    required this.runnerName,
    required this.today,
    required this.week,
    required this.monthlyGoal,
    this.lastRun,
  });

  final String runnerName;
  final DateTime today;
  final WeeklyProgress week;
  final DistanceGoal monthlyGoal;
  final Run? lastRun;
}

import 'dart:math';

import 'package:flutter/widgets.dart';

import '../../../../core/formatters/date_formatter.dart';
import '../../../../core/formatters/run_formatter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class WeeklyDistanceChart extends StatelessWidget {
  const WeeklyDistanceChart({
    super.key,
    required this.dailyDistancesKm,
    required this.highlightedWeekday,
  });

  /// Distâncias de segunda a domingo.
  final List<double> dailyDistancesKm;
  final int highlightedWeekday;

  @override
  Widget build(BuildContext context) {
    final longestKm = dailyDistancesKm.reduce(max);

    return Row(
      spacing: 8,
      children: [
        for (final (index, distanceKm) in dailyDistancesKm.indexed)
          Expanded(
            child: _DayColumn(
              weekday: index + 1,
              distanceKm: distanceKm,
              longestKm: longestKm,
              isHighlighted: index + 1 == highlightedWeekday,
            ),
          ),
      ],
    );
  }
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({
    required this.weekday,
    required this.distanceKm,
    required this.longestKm,
    required this.isHighlighted,
  });

  static const _trackHeight = 55.0;
  static const _longestBarHeight = 52.0;
  static const _emptyBarHeight = 3.0;

  final int weekday;
  final double distanceKm;
  final double longestKm;
  final bool isHighlighted;

  double get _barHeight {
    if (distanceKm == 0) return _emptyBarHeight;
    return max(_emptyBarHeight, distanceKm / longestKm * _longestBarHeight);
  }

  Color get _barColor {
    if (distanceKm == 0) return AppColors.chartBarEmpty;
    return isHighlighted ? AppColors.accent : AppColors.chartBar;
  }

  @override
  Widget build(BuildContext context) {
    final label = DateFormatter.weekday(weekday);

    return Semantics(
      label: '$label, ${RunFormatter.kilometers(distanceKm)} km',
      excludeSemantics: true,
      child: Column(
        spacing: 5,
        children: [
          Container(
            width: 27,
            height: _trackHeight,
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              color: AppColors.chartTrack,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Container(
              height: _barHeight,
              decoration: BoxDecoration(
                color: _barColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Text(
            label,
            maxLines: 1,
            style: isHighlighted
                ? AppTextStyles.chartLabel.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  )
                : AppTextStyles.chartLabel,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../../../core/formatters/run_formatter.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/weekly_progress.dart';

class WeeklyStatsSection extends StatelessWidget {
  const WeeklyStatsSection({super.key, required this.week});

  final WeeklyProgress week;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 9,
      children: [
        const SectionHeader(title: 'Estatísticas', detail: 'Nesta semana'),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: _StatCard(
                icon: AppIcons.paceGauge,
                label: 'Ritmo médio',
                value: RunFormatter.pace(week.averagePace),
                unit: '/km',
              ),
            ),
            Expanded(
              child: _StatCard(
                icon: AppIcons.stopwatch,
                label: 'Tempo correndo',
                value: RunFormatter.minutes(week.duration),
                unit: 'min',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  final AppIcons icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Row(
            spacing: 6,
            children: [
              AppIcon(icon),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label,
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: 4,
            children: [
              Text(value, style: AppTextStyles.metric),
              Text(unit, style: AppTextStyles.label),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../../../core/formatters/date_formatter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.runnerName, required this.today});

  final String runnerName;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 9,
      children: [
        Row(
          children: [
            const AppIcon(AppIcons.paceSymbol),
            const SizedBox(width: 6),
            const Expanded(child: Text('PACE', style: AppTextStyles.brand)),
            Text(DateFormatter.shortDate(today), style: AppTextStyles.date),
          ],
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(child: _Greeting(runnerName: runnerName)),
            const _RunButton(),
          ],
        ),
      ],
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.runnerName});

  final String runnerName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          'Olá, $runnerName.',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.headline,
        ),
        const Text('Cada quilômetro conta.', style: AppTextStyles.body),
      ],
    );
  }
}

class _RunButton extends StatelessWidget {
  const _RunButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          AppIcon(AppIcons.play),
          Text('Correr', style: AppTextStyles.button),
        ],
      ),
    );
  }
}

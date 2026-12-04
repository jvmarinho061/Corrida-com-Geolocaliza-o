import 'package:flutter/widgets.dart';

import '../theme/app_text_styles.dart';
import 'app_icon.dart';

class PaceWordmark extends StatelessWidget {
  const PaceWordmark({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      spacing: 6,
      children: [
        AppIcon(AppIcons.paceSymbol),
        Expanded(child: Text('PACE', style: AppTextStyles.brand)),
      ],
    );
  }
}

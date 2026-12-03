import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import 'app_icon.dart';

class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    required this.padding,
    required this.radius,
  });

  final AppIcons icon;
  final double padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: AppColors.accentContainer,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: AppIcon(icon),
    );
  }
}

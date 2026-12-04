import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import 'app_card.dart';

class TrackCard extends StatelessWidget {
  const TrackCard({
    super.key,
    required this.child,
    required this.padding,
    this.trackOpacity = 1,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double trackOpacity;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 22,
      color: AppColors.surfaceHighlight,
      borderColor: AppColors.surfaceHighlightBorder,
      child: Stack(
        children: [
          Positioned(
            top: -6.5,
            right: -25,
            child: Opacity(
              opacity: trackOpacity,
              child: SvgPicture.asset(
                'assets/icons/track_lines.svg',
                excludeFromSemantics: true,
              ),
            ),
          ),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

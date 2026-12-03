import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

enum AppDestination {
  home('Início', AppIcons.home),
  activity('Atividade', AppIcons.activity),
  goals('Metas', AppIcons.target),
  profile('Perfil', AppIcons.profile);

  const AppDestination(this.label, this.icon);

  final String label;
  final AppIcons icon;
}

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key, required this.selected});

  final AppDestination selected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.navigationBackground,
        border: Border(top: BorderSide(color: AppColors.surfaceBorder)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 15),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 11, 12, 0),
          child: Row(
            children: [
              for (final destination in AppDestination.values)
                Expanded(
                  child: _NavigationItem(
                    destination: destination,
                    isSelected: destination == selected,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({required this.destination, required this.isSelected});

  final AppDestination destination;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.accent : AppColors.textSecondary;

    return Semantics(
      selected: isSelected,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 3,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.accentContainer : null,
              borderRadius: BorderRadius.circular(8),
            ),
            child: AppIcon(destination.icon, color: color),
          ),
          Text(
            destination.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.navigation.copyWith(
              color: color,
              fontWeight: isSelected ? FontWeight.w600 : null,
            ),
          ),
        ],
      ),
    );
  }
}

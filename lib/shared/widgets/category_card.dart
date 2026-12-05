import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'app_network_image.dart';

/// Reusable circular food category item matching the clean avatar + label layout.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.image,
    required this.title,
    this.isSelected = false,
    this.onTap,
    this.width = 74,
  });

  final String image;
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$title category',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                width: 62,
                height: 62,
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(
                    color:
                        isSelected ? AppColors.coralAccent : AppColors.border,
                    width: isSelected ? 2.2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.18)
                          : AppColors.cardShadow,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: AppNetworkImage(
                  imageUrl: image,
                  width: 56,
                  height: 56,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 11.5,
                  height: 1.15,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.primaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

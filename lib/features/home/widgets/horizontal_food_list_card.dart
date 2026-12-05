import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/models/food_item_model.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../../shared/widgets/food_item_card.dart';

/// Horizontal dish list card matching the lower "Popular Right Now" rows
/// (e.g. Paneer Tikka Platter, Farmhouse Pizza).
class HorizontalFoodListCard extends StatelessWidget {
  const HorizontalFoodListCard({
    super.key,
    required this.dish,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onAddTap,
    this.onTap,
  });

  final FoodItemModel dish;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onAddTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 10,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  AppNetworkImage(
                    imageUrl: dish.imageUrl,
                    width: 88,
                    height: 88,
                    borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                  ),
                  if (dish.badgeLabel != null && dish.badgeLabel!.isNotEmpty)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.coralAccent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          dish.badgeLabel!,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        DietaryIndicator(isVeg: dish.isVeg),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            dish.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleSmall?.copyWith(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: onFavoriteToggle,
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 18,
                              color: isFavorite
                                  ? AppColors.primary
                                  : AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.successLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            dish.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '• ${dish.prepTime}',
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 11.5,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '₹${dish.price.toStringAsFixed(0)}',
                          style: textTheme.titleMedium?.copyWith(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryText,
                          ),
                        ),
                        if (dish.originalPrice != null) ...[
                          const SizedBox(width: 6),
                          Text(
                            '₹${dish.originalPrice!.toStringAsFixed(0)}',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                        const Spacer(),
                        Material(
                          color: AppColors.coralAccent,
                          borderRadius: BorderRadius.circular(999),
                          child: InkWell(
                            onTap: onAddTap,
                            borderRadius: BorderRadius.circular(999),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              child: Text(
                                'Add +',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

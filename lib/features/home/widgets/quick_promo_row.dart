import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

/// Side-by-side quick offer strip right below the hero banner.
class QuickPromoRow extends StatelessWidget {
  const QuickPromoRow({
    super.key,
    required this.onDiscountTap,
    required this.onFreeDeliveryTap,
  });

  final VoidCallback onDiscountTap;
  final VoidCallback onFreeDeliveryTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PromoChipCard(
            icon: Icons.percent_rounded,
            title: '20% Off',
            subtitle: 'Desserts',
            backgroundColor: AppColors.promoTint,
            subtitleColor: AppColors.primary,
            onTap: onDiscountTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _PromoChipCard(
            icon: Icons.local_shipping_outlined,
            title: 'Free Delivery',
            subtitle: 'Above ₹299',
            backgroundColor: AppColors.white,
            subtitleColor: AppColors.secondaryText,
            onTap: onFreeDeliveryTap,
          ),
        ),
      ],
    );
  }
}

class _PromoChipCard extends StatelessWidget {
  const _PromoChipCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.subtitleColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color subtitleColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            border: Border.all(
              color: backgroundColor == AppColors.white
                  ? AppColors.border
                  : AppColors.primary.withValues(alpha: 0.14),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: Icon(
                  icon,
                  size: 17,
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryText,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: subtitleColor,
                      ),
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

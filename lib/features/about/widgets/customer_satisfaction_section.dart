import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';

/// Customer satisfaction highlight metrics and call-to-action card.
class CustomerSatisfactionSection extends StatelessWidget {
  const CustomerSatisfactionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.darkPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.favorite_rounded,
                color: AppColors.white,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                'Customer Satisfaction',
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Thousands of happy diners rely on Hungry Red every week for reliable service, verified kitchens, and responsive care.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.white.withValues(alpha: 0.9),
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.22),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MetricColumn(value: '4.9★', label: 'Avg Rating'),
                _MetricColumn(value: '25 min', label: 'Avg Delivery'),
                _MetricColumn(value: '99.2%', label: 'On-Time Rate'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          CustomButton(
            title: 'Have Feedback? Contact Us',
            backgroundColor: AppColors.white,
            textColor: AppColors.darkPrimary,
            icon: Icons.chat_bubble_outline_rounded,
            width: double.infinity,
            onPressed: () => context.go(AppRoutes.contact),
          ),
        ],
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: AppColors.white.withValues(alpha: 0.88),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/section_title.dart';

/// Application introduction and Our Story card section.
class AboutStorySection extends StatelessWidget {
  const AboutStorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Our Story',
          subtitle: 'How Hungry Red started from a simple dinner table idea',
          icon: Icons.auto_stories_rounded,
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Freshness First • Built for Food Lovers',
                  style: TextStyle(
                    color: AppColors.darkPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Hungry Red was born out of frustration with cold deliveries, cluttered menus, and hidden fees. We set out to build a food discovery and delivery experience that respects both culinary craft and your valuable time.',
                style: textTheme.bodyLarge?.copyWith(fontSize: 14.5),
              ),
              const SizedBox(height: 12),
              Text(
                'From wood-fired sourdough pizzas and slow-cooked biryanis to artisan desserts and morning brews, we partner closely with passionate local kitchens so every bite arrives just the way the chef intended.',
                style: textTheme.bodyMedium?.copyWith(fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

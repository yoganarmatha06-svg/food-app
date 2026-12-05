import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';

/// Displays Our Mission and Our Vision side-by-side on wider screens or stacked on mobile.
class MissionVisionSection extends StatelessWidget {
  const MissionVisionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    const missionCard = _PillarCard(
      icon: Icons.rocket_launch_rounded,
      title: 'Our Mission',
      description:
          'To make authentic, chef-crafted meals effortlessly accessible within minutes—supporting local restaurants while delighting every doorstep.',
      accentColor: AppColors.primary,
    );

    const visionCard = _PillarCard(
      icon: Icons.visibility_rounded,
      title: 'Our Vision',
      description:
          'To become the most trusted food delivery companion by combining smart logistics, transparent pricing, and sustainable kitchen partnerships.',
      accentColor: AppColors.darkPrimary,
    );

    if (isMobile) {
      return const Column(
        children: [
          missionCard,
          SizedBox(height: 14),
          visionCard,
        ],
      );
    }

    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: missionCard),
        SizedBox(width: 16),
        Expanded(child: visionCard),
      ],
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: textTheme.bodyMedium?.copyWith(fontSize: 13.8),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/section_title.dart';

class _BenefitItem {
  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

/// Features & Benefits grid answering "Why Choose Hungry Red?".
class WhyChooseSection extends StatelessWidget {
  const WhyChooseSection({super.key});

  static const List<_BenefitItem> _benefits = [
    _BenefitItem(
      icon: Icons.bolt_rounded,
      title: 'Lightning-Fast Dispatch',
      description:
          'Smart kitchen routing ensures an average doorstep delivery under 25 minutes.',
    ),
    _BenefitItem(
      icon: Icons.verified_rounded,
      title: 'Curated Hygiene Kitchens',
      description:
          'Every partner restaurant passes strict quality, packaging, and freshness audits.',
    ),
    _BenefitItem(
      icon: Icons.local_offer_rounded,
      title: 'Honest Deals & Zero Surprises',
      description:
          'Transparent pricing with daily member offers and free-delivery perks.',
    ),
    _BenefitItem(
      icon: Icons.eco_rounded,
      title: 'Spill-Proof Eco Packaging',
      description:
          'Insulated, recyclable boxes keep hot dishes steaming and cold drinks chilled.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.isMobile(context) ? 1 : 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Why Choose Hungry Red?',
          subtitle: 'Built around speed, freshness, and delightful dining',
          icon: Icons.star_rounded,
        ),
        const SizedBox(height: 14),
        if (columns == 1)
          Column(
            children: _benefits
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _BenefitTile(item: item),
                  ),
                )
                .toList(),
          )
        else
          Column(
            children: [
              for (var i = 0; i < _benefits.length; i += 2) ...[
                if (i > 0) const SizedBox(height: 14),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _BenefitTile(item: _benefits[i])),
                      const SizedBox(width: 14),
                      Expanded(
                        child: i + 1 < _benefits.length
                            ? _BenefitTile(item: _benefits[i + 1])
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
      ],
    );
  }
}

class _BenefitTile extends StatelessWidget {
  const _BenefitTile({required this.item});

  final _BenefitItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

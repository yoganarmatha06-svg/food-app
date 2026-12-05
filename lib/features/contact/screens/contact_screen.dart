import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../widgets/contact_form_section.dart';
import '../widgets/contact_info_section.dart';

/// Contact Us screen with validated inquiry form and direct support channels.
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPad = Responsive.horizontalPadding(context);
    final isWide = !Responsive.isMobile(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: 'Contact Us',
        subtitle: 'We love hearing from foodies & partners',
        showBrandBadge: true,
      ),
      body: Responsive.centeredContainer(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPad,
            vertical: AppConstants.spacingLg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Heading & Short Description
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Us',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Questions about an order, feedback on a dish, or interested in partnering your restaurant with Hungry Red? Reach out anytime.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.primaryText,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spacingXl),
              if (isWide)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: ContactFormSection()),
                    SizedBox(width: 20),
                    Expanded(flex: 2, child: ContactInfoSection()),
                  ],
                )
              else
                const Column(
                  children: [
                    ContactFormSection(),
                    SizedBox(height: AppConstants.spacingXl),
                    ContactInfoSection(),
                  ],
                ),
              const SizedBox(height: AppConstants.spacingXl),
            ],
          ),
        ),
      ),
    );
  }
}

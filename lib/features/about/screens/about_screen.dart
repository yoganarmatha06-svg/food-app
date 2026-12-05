import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../widgets/about_hero_section.dart';
import '../widgets/about_story_section.dart';
import '../widgets/customer_satisfaction_section.dart';
import '../widgets/mission_vision_section.dart';
import '../widgets/why_choose_section.dart';

/// About Us screen introducing Hungry Red's story, mission, vision, and values.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPad = Responsive.horizontalPadding(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: 'About Us',
        subtitle: AppConstants.appTagline,
        showBrandBadge: true,
      ),
      body: Responsive.centeredContainer(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPad,
            vertical: AppConstants.spacingLg,
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AboutHeroSection(),
              SizedBox(height: AppConstants.spacingXl),
              AboutStorySection(),
              SizedBox(height: AppConstants.spacingXl),
              MissionVisionSection(),
              SizedBox(height: AppConstants.spacingXl),
              WhyChooseSection(),
              SizedBox(height: AppConstants.spacingXl),
              CustomerSatisfactionSection(),
              SizedBox(height: AppConstants.spacingXl),
            ],
          ),
        ),
      ),
    );
  }
}

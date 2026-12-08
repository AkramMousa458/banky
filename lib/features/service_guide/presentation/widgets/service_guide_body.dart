import 'package:banky/features/service_guide/presentation/widgets/guide_benefits_section.dart';
import 'package:banky/features/service_guide/presentation/widgets/guide_footer_cta_section.dart';
import 'package:banky/features/service_guide/presentation/widgets/guide_hero_card.dart';
import 'package:banky/features/service_guide/presentation/widgets/guide_steps_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Scrollable body of the Service Guide Screen composed of modular UI sections.
class ServiceGuideBody extends StatelessWidget {
  const ServiceGuideBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const GuideHeroCard(),
          SizedBox(height: 20.h),
          const GuideStepsSection(),
          SizedBox(height: 20.h),
          const GuideBenefitsSection(),
          SizedBox(height: 18.h),
          const GuideFooterCtaSection(),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}

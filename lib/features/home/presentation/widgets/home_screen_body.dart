import 'package:banky/features/home/presentation/widgets/home_booking_status_section.dart';
import 'package:banky/features/home/presentation/widgets/home_featured_services_section.dart';
import 'package:banky/features/home/presentation/widgets/home_footer_section.dart';
import 'package:banky/features/home/presentation/widgets/home_hero_booking_card.dart';
import 'package:banky/features/home/presentation/widgets/home_how_it_works_section.dart';
import 'package:banky/features/home/presentation/widgets/home_quick_access_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Scrollable body of the Home Screen composed of modular UI sections.
class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const HomeHeroBookingCard(),
          SizedBox(height: 16.h),
          const HomeBookingStatusSection(),
          SizedBox(height: 20.h),
          const HomeQuickAccessSection(),
          SizedBox(height: 20.h),
          const HomeFeaturedServicesSection(),
          SizedBox(height: 16.h),
          const HomeHowItWorksSection(),
          SizedBox(height: 18.h),
          const HomeFooterSection(),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}

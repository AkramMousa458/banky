import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/features/service_guide/presentation/widgets/service_guide_body.dart';
import 'package:flutter/material.dart';

/// Service Guide Screen presenting step-by-step booking instructions.
class ServiceGuideScreen extends StatelessWidget {
  const ServiceGuideScreen({super.key});
  static const String routeName = '/service-guide';

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: const BookingAppBar(
        showBackButton: true,
        isHome: false,
        titleKey: 'guide_app_bar_title',
        subtitleKey: 'guide_app_bar_subtitle',
      ),
      body: const ServiceGuideBody(),
    );
  }
}

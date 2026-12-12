import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_navigator.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/service_guide/presentation/screens/service_guide_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Single CTA into the Service Guide (replaces the old 3-step mini card).
class HomeHowItWorksSection extends StatelessWidget {
  const HomeHowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return CustomSectionCard(
      onTap: () => pushNamedOrPage(
        context: context,
        routeName: ServiceGuideScreen.routeName,
        page: const ServiceGuideScreen(),
      ),
      backgroundColor: isDark ? AppColors.darkCard : AppColors.surfaceMuted,
      borderColor: isDark ? AppColors.darkInputFill : AppColors.lightBorder,
      boxShadow: const [],
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded, size: 20.sp, color: primaryText),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              translate('home_how_it_works'),
              style: AppStyles.textstyle14Bold.copyWith(
                fontSize: 13.5.sp,
                color: primaryText,
              ),
            ),
          ),
          Text(
            translate('home_user_guide'),
            style: AppStyles.textstyle12.copyWith(
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.skyBlue,
            ),
          ),
          Icon(Icons.chevron_right_rounded, size: 18.sp, color: AppColors.skyBlue),
        ],
      ),
    );
  }
}

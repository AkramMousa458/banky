import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/service_guide/presentation/screens/service_guide_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Three-step onboarding explainer card showing how the booking flow works.
class HomeHowItWorksSection extends StatelessWidget {
  const HomeHowItWorksSection({super.key});

  void _openServiceGuide(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(ServiceGuideScreen.routeName);
      return;
    }
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ServiceGuideScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return CustomSectionCard(
      backgroundColor: isDark ? AppColors.darkCard : AppColors.surfaceMuted,
      borderColor: isDark ? AppColors.darkInputFill : AppColors.lightBorder,
      boxShadow: const [],
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18.sp,
                color: primaryText,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  translate('home_how_it_works'),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 13.5.sp,
                    color: primaryText,
                  ),
                ),
              ),
              InkWell(
                onTap: () => _openServiceGuide(context),
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        translate('home_user_guide'),
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.skyBlue,
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 16.sp,
                        color: AppColors.skyBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _HowItWorksStep(stepNumber: '1', labelKey: 'home_step_1'),
              ),
              Expanded(
                child: _HowItWorksStep(stepNumber: '2', labelKey: 'home_step_2'),
              ),
              Expanded(
                child: _HowItWorksStep(stepNumber: '3', labelKey: 'home_step_3'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HowItWorksStep extends StatelessWidget {
  final String stepNumber;
  final String labelKey;

  const _HowItWorksStep({required this.stepNumber, required this.labelKey});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Column(
      children: [
        CustomIconContainer(
          isCircle: true,
          size: 34.w,
          backgroundColor: isDark ? AppColors.darkInputFill : AppColors.white,
          child: Text(
            stepNumber,
            style: AppStyles.textstyle14Bold.copyWith(
              fontSize: 13.sp,
              color: primaryText,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            translate(labelKey),
            textAlign: TextAlign.center,
            style: AppStyles.textstyle12.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: primaryText,
            ),
          ),
        ),
      ],
    );
  }
}

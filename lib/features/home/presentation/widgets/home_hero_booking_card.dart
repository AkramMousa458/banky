import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Hero welcome card with digital service badge, welcome headline, and primary booking CTA.
class HomeHeroBookingCard extends StatelessWidget {
  const HomeHeroBookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return CustomSectionCard(
      borderRadius: 24.r,
      padding: EdgeInsets.all(18.w),
      borderColor: isDark
          ? AppColors.darkInputFill
          : AppColors.skyBlueBright.withValues(alpha: 0.18),
      gradient: LinearGradient(
        begin: AlignmentDirectional.topEnd,
        end: AlignmentDirectional.bottomStart,
        colors: isDark
            ? [AppColors.navySoft, AppColors.darkCard]
            : [AppColors.heroGradientTop, AppColors.white],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomStatusBadge(
                      text: 'home_fast_digital_service',
                      backgroundColor: AppColors.skyBlueSoft,
                      textColor: AppColors.skyBlue,
                      dotColor: AppColors.skyBlueBright,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      translate('home_welcome_title'),
                      style: AppStyles.textstyle20Bold.copyWith(
                        fontSize: 20.sp,
                        height: 1.3,
                        color: primaryText,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      translate('home_welcome_subtitle'),
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.6,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              CustomIconContainer(
                size: 56.w,
                borderRadius: 16.r,
                backgroundColor: AppColors.navy,
                icon: Icons.admin_panel_settings_outlined,
                iconColor: AppColors.skyBlueBright,
                iconSize: 28.sp,
                badgeDotColor: AppColors.skyBlueBright,
              ),
            ],
          ),
          SizedBox(height: 18.h),
          const _HeroBookNowButton(),
        ],
      ),
    );
  }
}

class _HeroBookNowButton extends StatelessWidget {
  const _HeroBookNowButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.18),
            blurRadius: 14.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          children: [
            PositionedDirectional(
              top: 0,
              bottom: 0,
              start: 0,
              child: Container(width: 4.w, color: AppColors.skyBlueBright),
            ),
            Material(
              color: AppColors.transparent,
              child: InkWell(
                onTap: () {
                  final router = GoRouter.maybeOf(context);
                  if (router != null) {
                    context.push(BranchSelectionScreen.routeName);
                    return;
                  }
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BranchSelectionScreen(),
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 14.h,
                  ),
                  child: Row(
                    children: [
                      CustomIconContainer(
                        size: 42.w,
                        borderRadius: 12.r,
                        backgroundColor: AppColors.navySoft,
                        icon: Icons.calendar_month_outlined,
                        iconColor: AppColors.skyBlueBright,
                        iconSize: 20.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translate('home_book_now'),
                              style: AppStyles.textstyle16.copyWith(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              translate('home_book_now_subtitle'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppStyles.textstyle12.copyWith(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.white.withValues(alpha: 0.72),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      CustomIconContainer(
                        isCircle: true,
                        size: 34.w,
                        backgroundColor: AppColors.navySoft,
                        icon: Icons.arrow_forward_rounded,
                        iconColor: AppColors.skyBlueBright,
                        iconSize: 18.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

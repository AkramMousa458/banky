import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Displays the user's current booking state and quick link to booking history.
class HomeBookingStatusSection extends StatelessWidget {
  const HomeBookingStatusSection({super.key});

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
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 18.sp,
                color: AppColors.skyBlue,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  translate('home_current_booking_status'),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 14.sp,
                    color: primaryText,
                  ),
                ),
              ),
              InkWell(
                onTap: () => BaseScreen.changeTab(context, 1),
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Text(
                    translate('home_view_history'),
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.skyBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkInputFill : AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Row(
              children: [
                CustomIconContainer(
                  size: 42.w,
                  borderRadius: 12.r,
                  backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
                  icon: Icons.event_busy_outlined,
                  iconColor: primaryText,
                  iconSize: 20.sp,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translate('home_no_upcoming_appointments'),
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 12.5.sp,
                          fontWeight: FontWeight.w700,
                          color: primaryText,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        translate('home_no_upcoming_subtitle'),
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w400,
                          color: secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                CustomStatusBadge(
                  text: 'home_available_now',
                  backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
                  borderColor: isDark
                      ? AppColors.darkInputFill
                      : AppColors.lightBorder,
                  textColor: primaryText,
                  borderRadius: 10.r,
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

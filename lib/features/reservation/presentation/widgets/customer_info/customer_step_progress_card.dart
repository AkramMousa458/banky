import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Step 4 progress card displaying final-stage badge and full progress bar.
class CustomerStepProgressCard extends StatelessWidget {
  const CustomerStepProgressCard({super.key});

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
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CustomIconContainer(
                isCircle: true,
                size: 28.w,
                backgroundColor: AppColors.navy,
                child: Text(
                  '4',
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  translate('res_step_4_card_title'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 13.sp,
                    color: primaryText,
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              CustomStatusBadge(
                text: 'res_final_stage_badge',
                backgroundColor: AppColors.skyBlueSoft,
                textColor: AppColors.skyBlue,
                borderRadius: 10.r,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                textStyle: AppStyles.textstyle10.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.skyBlue,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            height: 5.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.navy, AppColors.skyBlue],
              ),
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  translate('res_step_4_card_footer'),
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryText,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  translate('res_confirm_immediately'),
                  textAlign: TextAlign.end,
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.skyBlue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

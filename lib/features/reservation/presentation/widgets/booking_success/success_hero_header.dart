import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Animated confirmation emblem, success headline, and SMS confirmation subtitle.
class SuccessHeroHeader extends StatelessWidget {
  final String phoneNumber;
  final bool smsSent;

  const SuccessHeroHeader({
    super.key,
    required this.phoneNumber,
    required this.smsSent,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final displayPhone = phoneNumber.trim().isNotEmpty
        ? phoneNumber.trim().replaceAll(' ', '')
        : '01012345678';

    return Column(
      children: [
        Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 88.w,
                  height: 88.w,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.skyBlue.withValues(alpha: 0.16)
                        : AppColors.skyBlueSoft,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 60.w,
                  height: 60.w,
                  decoration: const BoxDecoration(
                    color: AppColors.navy,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.check_circle_outline_rounded,
                    size: 28.sp,
                    color: AppColors.skyBlueBright,
                  ),
                ),
                PositionedDirectional(
                  top: 2.h,
                  start: 2.w,
                  child: Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: const BoxDecoration(
                      color: AppColors.skyBlueBright,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            )
            .animate()
            .scale(
              begin: const Offset(0.85, 0.85),
              duration: 380.ms,
              curve: Curves.easeOutBack,
            )
            .fadeIn(duration: 280.ms),
        SizedBox(height: 18.h),
        Text(
          translate('res_success_headline'),
          textAlign: TextAlign.center,
          style: AppStyles.textstyle22.copyWith(
            fontSize: 21.sp,
            fontWeight: FontWeight.w800,
            color: primaryText,
          ),
        ),
        SizedBox(height: 8.h),
        if (smsSent)
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6.w,
            runSpacing: 4.h,
            children: [
              Text(
                translate('res_success_sms_sent'),
                textAlign: TextAlign.center,
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.55,
                  color: secondaryText,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkInputFill
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  displayPhone,
                  textDirection: TextDirection.ltr,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),
              ),
            ],
          )
        else
          Text(
            translate('res_success_ticket_saved'),
            textAlign: TextAlign.center,
            style: AppStyles.textstyle12.copyWith(
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w400,
              height: 1.55,
              color: secondaryText,
            ),
          ),
      ],
    );
  }
}

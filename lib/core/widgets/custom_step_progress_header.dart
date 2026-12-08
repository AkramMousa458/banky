import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Segmented step progress header displaying step label, trailing status, and active bars.
class CustomStepProgressHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String stepLabelKey;
  final String trailingLabelKey;
  final bool showLeadingDot;
  final Color? activeColor;
  final Color? stepTextColor;

  const CustomStepProgressHeader({
    super.key,
    required this.currentStep,
    this.totalSteps = 4,
    required this.stepLabelKey,
    required this.trailingLabelKey,
    this.showLeadingDot = false,
    this.activeColor,
    this.stepTextColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveActive = activeColor ?? AppColors.navy;
    final inactiveColor = isDark
        ? AppColors.darkInputFill
        : AppColors.lightBorder;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (showLeadingDot) ...[
              Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: AppColors.skyBlueBright,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
            ],
            Expanded(
              child: Text(
                translate(stepLabelKey),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: stepTextColor ?? AppColors.skyBlue,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              translate(trailingLabelKey),
              style: AppStyles.textstyle12.copyWith(
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w500,
                color: secondaryText,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            for (int index = 0; index < totalSteps; index++) ...[
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: 4.5.h,
                  decoration: BoxDecoration(
                    color: index < currentStep
                        ? effectiveActive
                        : inactiveColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              if (index != totalSteps - 1) SizedBox(width: 6.w),
            ],
          ],
        ),
      ],
    );
  }
}

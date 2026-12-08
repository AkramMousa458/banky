import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _GuideStepData {
  final String number;
  final IconData icon;
  final String labelKey;
  final String titleKey;
  final String descKey;

  const _GuideStepData({
    required this.number,
    required this.icon,
    required this.labelKey,
    required this.titleKey,
    required this.descKey,
  });
}

/// Displays the four sequential appointment booking steps.
class GuideStepsSection extends StatelessWidget {
  const GuideStepsSection({super.key});

  static const List<_GuideStepData> _steps = [
    _GuideStepData(
      number: '1',
      icon: Icons.location_on_outlined,
      labelKey: 'guide_step_1_label',
      titleKey: 'guide_step_1_title',
      descKey: 'guide_step_1_desc',
    ),
    _GuideStepData(
      number: '2',
      icon: Icons.calendar_today_outlined,
      labelKey: 'guide_step_2_label',
      titleKey: 'guide_step_2_title',
      descKey: 'guide_step_2_desc',
    ),
    _GuideStepData(
      number: '3',
      icon: Icons.badge_outlined,
      labelKey: 'guide_step_3_label',
      titleKey: 'guide_step_3_title',
      descKey: 'guide_step_3_desc',
    ),
    _GuideStepData(
      number: '4',
      icon: Icons.qr_code_scanner_rounded,
      labelKey: 'guide_step_4_label',
      titleKey: 'guide_step_4_title',
      descKey: 'guide_step_4_desc',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 3.5.w,
              height: 18.h,
              decoration: BoxDecoration(
                color: AppColors.skyBlueBright,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                translate('guide_steps_title'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.textstyle16.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            CustomStatusBadge(
              text: 'guide_steps_count',
              backgroundColor: isDark
                  ? AppColors.darkInputFill
                  : AppColors.buttonMuted,
              textColor: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ],
        ),
        SizedBox(height: 14.h),
        for (int i = 0; i < _steps.length; i++) ...[
          _GuideStepCard(step: _steps[i]),
          if (i != _steps.length - 1) SizedBox(height: 12.h),
        ],
      ],
    );
  }
}

class _GuideStepCard extends StatelessWidget {
  final _GuideStepData step;

  const _GuideStepCard({required this.step});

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconContainer(
            size: 42.w,
            borderRadius: 12.r,
            backgroundColor: AppColors.skyBlueSoft,
            icon: step.icon,
            iconColor: AppColors.skyBlue,
            iconSize: 20.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate(step.labelKey),
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.skyBlue,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  translate(step.titleKey),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 14.sp,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  translate(step.descKey),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.55,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          CustomIconContainer(
            isCircle: true,
            size: 24.w,
            backgroundColor: isDark
                ? AppColors.darkInputFill
                : AppColors.surfaceMuted,
            child: Text(
              step.number,
              style: AppStyles.textstyle10.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: secondaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

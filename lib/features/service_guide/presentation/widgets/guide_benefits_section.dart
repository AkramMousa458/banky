import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _GuideBenefitData {
  final IconData icon;
  final String titleKey;
  final String descKey;

  const _GuideBenefitData({
    required this.icon,
    required this.titleKey,
    required this.descKey,
  });
}

/// Highlights the key benefits of electronic appointment booking.
class GuideBenefitsSection extends StatelessWidget {
  const GuideBenefitsSection({super.key});

  static const List<_GuideBenefitData> _benefits = [
    _GuideBenefitData(
      icon: Icons.access_time_rounded,
      titleKey: 'guide_benefit_1_title',
      descKey: 'guide_benefit_1_desc',
    ),
    _GuideBenefitData(
      icon: Icons.account_balance_outlined,
      titleKey: 'guide_benefit_2_title',
      descKey: 'guide_benefit_2_desc',
    ),
    _GuideBenefitData(
      icon: Icons.swap_horiz_rounded,
      titleKey: 'guide_benefit_3_title',
      descKey: 'guide_benefit_3_desc',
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
            Icon(
              Icons.workspace_premium_outlined,
              size: 19.sp,
              color: AppColors.skyBlue,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                translate('guide_benefits_title'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.textstyle16.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        for (int i = 0; i < _benefits.length; i++) ...[
          _GuideBenefitCard(benefit: _benefits[i]),
          if (i != _benefits.length - 1) SizedBox(height: 10.h),
        ],
      ],
    );
  }
}

class _GuideBenefitCard extends StatelessWidget {
  final _GuideBenefitData benefit;

  const _GuideBenefitCard({required this.benefit});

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
      borderRadius: 16.r,
      padding: EdgeInsets.all(14.w),
      backgroundColor: isDark ? AppColors.darkCard : AppColors.surfaceMuted,
      boxShadow: const [],
      child: Row(
        children: [
          CustomIconContainer(
            isCircle: true,
            size: 40.w,
            backgroundColor: isDark ? AppColors.darkInputFill : AppColors.white,
            icon: benefit.icon,
            iconColor: isDark ? AppColors.skyBlueBright : AppColors.navy,
            iconSize: 19.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate(benefit.titleKey),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 13.5.sp,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  translate(benefit.descKey),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                    color: secondaryText,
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

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Dark navy hero header card introducing the appointment booking guide.
class GuideHeroCard extends StatelessWidget {
  const GuideHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSectionCard(
      borderRadius: 22.r,
      padding: EdgeInsets.all(20.w),
      borderColor: AppColors.navySoft,
      gradient: const LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [AppColors.navy, AppColors.navySoft],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomStatusBadge(
            text: 'guide_badge',
            leadingIcon: Icons.verified_outlined,
            iconColor: AppColors.skyBlueBright,
            backgroundColor: AppColors.white.withValues(alpha: 0.12),
            borderColor: AppColors.white.withValues(alpha: 0.14),
            textColor: AppColors.white,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          ),
          SizedBox(height: 16.h),
          Text(
            translate('guide_hero_title'),
            style: AppStyles.textstyle20Bold.copyWith(
              fontSize: 20.sp,
              height: 1.35,
              color: AppColors.white,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            translate('guide_hero_subtitle'),
            style: AppStyles.textstyle12.copyWith(
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w400,
              height: 1.6,
              color: AppColors.white.withValues(alpha: 0.8),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Icon(
                Icons.bolt_rounded,
                size: 16.sp,
                color: AppColors.skyBlueBright,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  translate('guide_hero_note'),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.skyBlueBright,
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

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Important reminder banner, primary start-booking CTA button, and 24/7 availability note.
class GuideFooterCtaSection extends StatelessWidget {
  const GuideFooterCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Column(
      children: [
        CustomSectionCard(
          borderRadius: 14.r,
          padding: EdgeInsets.all(14.w),
          backgroundColor: isDark
              ? AppColors.darkInputFill
              : AppColors.buttonMuted,
          boxShadow: const [],
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18.sp,
                color: isDark ? AppColors.skyBlueBright : AppColors.navy,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  translate('guide_important_note'),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.55,
                    color: primaryText,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 18.h),
        CustomButton(
          text: 'guide_start_booking',
          height: 52.h,
          borderRadius: 14.r,
          backgroundColor: AppColors.navy,
          textColor: AppColors.white,
          trailingIcon: Icon(
            Icons.arrow_forward_rounded,
            size: 18.sp,
            color: AppColors.white,
          ),
          onPressed: () {
            final router = GoRouter.maybeOf(context);
            if (router != null) {
              context.push(BranchSelectionScreen.routeName);
              return;
            }
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BranchSelectionScreen()),
            );
          },
        ),
        SizedBox(height: 10.h),
        Text(
          translate('guide_availability_note'),
          textAlign: TextAlign.center,
          style: AppStyles.textstyle12.copyWith(
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            color: secondaryText,
          ),
        ),
      ],
    );
  }
}

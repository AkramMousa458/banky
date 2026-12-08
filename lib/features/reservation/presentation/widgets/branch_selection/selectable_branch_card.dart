import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Selectable branch radio card displaying branch icon, nearest badge, address, and check indicator.
class SelectableBranchCard extends StatelessWidget {
  final BranchModel branch;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableBranchCard({
    super.key,
    required this.branch,
    required this.isSelected,
    required this.onTap,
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

    return CustomSectionCard(
      onTap: onTap,
      borderRadius: 18.r,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      borderWidth: isSelected ? 1.5 : 1,
      borderColor: isSelected
          ? AppColors.skyBlueBright
          : (isDark ? AppColors.darkInputFill : AppColors.lightBorder),
      child: Row(
        children: [
          CustomIconContainer(
            size: 46.w,
            borderRadius: 12.r,
            backgroundColor: isSelected
                ? AppColors.skyBlueSoft
                : (isDark ? AppColors.darkInputFill : AppColors.surfaceMuted),
            icon: branch.icon,
            iconColor: isSelected ? AppColors.navy : primaryText,
            iconSize: 22.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6.w,
                  runSpacing: 4.h,
                  children: [
                    Text(
                      translate(branch.nameKey),
                      style: AppStyles.textstyle14Bold.copyWith(
                        fontSize: 14.sp,
                        color: primaryText,
                      ),
                    ),
                    if (branch.isNearest)
                      CustomStatusBadge(
                        text: 'res_nearest_branch_badge',
                        backgroundColor: AppColors.skyBlueSoft,
                        textColor: AppColors.skyBlue,
                        borderRadius: 12.r,
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        textStyle: AppStyles.textstyle10.copyWith(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.skyBlue,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  translate(branch.shortAddressKey),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.navy
                  : (isDark ? AppColors.darkInputFill : AppColors.buttonMuted),
            ),
            alignment: Alignment.center,
            child: isSelected
                ? Icon(Icons.check_rounded, size: 15.sp, color: AppColors.white)
                : null,
          ),
        ],
      ),
    );
  }
}

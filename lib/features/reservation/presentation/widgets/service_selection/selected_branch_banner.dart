import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Compact summary banner showing the branch selected in Step 1 with a Change button.
class SelectedBranchBanner extends StatelessWidget {
  final BranchModel branch;
  final VoidCallback onChangePressed;

  const SelectedBranchBanner({
    super.key,
    required this.branch,
    required this.onChangePressed,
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
      borderRadius: 16.r,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      boxShadow: const [],
      child: Row(
        children: [
          CustomIconContainer(
            size: 38.w,
            borderRadius: 10.r,
            backgroundColor: AppColors.skyBlueSoft,
            icon: Icons.storefront_outlined,
            iconColor: AppColors.skyBlue,
            iconSize: 20.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate('res_selected_branch_label'),
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    color: secondaryText,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '${translate(branch.nameKey)} (${translate(branch.areaKey)})',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 13.sp,
                    color: primaryText,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Material(
            color: AppColors.skyBlueSoft,
            borderRadius: BorderRadius.circular(10.r),
            child: InkWell(
              onTap: onChangePressed,
              borderRadius: BorderRadius.circular(10.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                child: Text(
                  translate('res_change'),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.skyBlue,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

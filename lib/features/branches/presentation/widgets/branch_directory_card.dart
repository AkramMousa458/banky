import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/branches/data/models/branch_directory_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Directory card showing branch status, address, working hours, VIP lounge badge, and direct booking CTA.
class BranchDirectoryCard extends StatelessWidget {
  final BranchDirectoryItem item;
  final VoidCallback onBookPressed;

  const BranchDirectoryCard({
    super.key,
    required this.item,
    required this.onBookPressed,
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
    final mutedSurface = isDark
        ? AppColors.darkInputFill
        : AppColors.surfaceMuted;

    final branch = item.branch;

    return CustomSectionCard(
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomIconContainer(
                size: 46.w,
                borderRadius: 12.r,
                backgroundColor: branch.isNearest
                    ? AppColors.skyBlueSoft
                    : mutedSurface,
                icon: branch.icon,
                iconColor: branch.isNearest ? AppColors.navy : primaryText,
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
                          branch.displayName,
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
                            borderRadius: 10.r,
                            padding: EdgeInsets.symmetric(
                              horizontal: 7.w,
                              vertical: 3.h,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14.sp,
                          color: secondaryText,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            branch.displayAddress,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyles.textstyle12.copyWith(
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w400,
                              color: secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              CustomStatusBadge(
                text: 'branches_status_open',
                dotColor: AppColors.statusOpenGreen,
                backgroundColor: AppColors.statusOpenGreen.withValues(
                  alpha: 0.12,
                ),
                textColor: AppColors.statusOpenGreen,
                borderRadius: 10.r,
              ),
              CustomStatusBadge(
                text: item.waitStatusKey,
                leadingIcon: Icons.schedule_rounded,
                backgroundColor: mutedSurface,
                textColor: secondaryText,
                iconColor: AppColors.skyBlue,
                borderRadius: 10.r,
              ),
              if (item.hasVipLounge)
                CustomStatusBadge(
                  text: 'branches_vip_lounge',
                  leadingIcon: Icons.workspace_premium_outlined,
                  backgroundColor: AppColors.vipBadgeBackground,
                  textColor: AppColors.vipText,
                  iconColor: AppColors.vipText,
                  borderRadius: 10.r,
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 15.sp,
                color: secondaryText,
              ),
              SizedBox(width: 5.w),
              Expanded(
                child: Text(
                  translate(item.workingHoursKey),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w500,
                    color: secondaryText,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              CustomButton(
                text: 'branches_book_here',
                width: 144.w,
                height: 38.h,
                borderRadius: 10.r,
                backgroundColor: AppColors.navy,
                textColor: AppColors.white,
                textStyle: AppStyles.textstyle12.copyWith(
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
                trailingIcon: Icon(
                  Icons.arrow_forward_rounded,
                  size: 15.sp,
                  color: AppColors.white,
                ),
                onPressed: onBookPressed,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

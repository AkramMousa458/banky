import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Selectable banking service card with icon, description, optional badge, and radio indicator.
class SelectableServiceCard extends StatelessWidget {
  final BookingServiceModel service;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableServiceCard({
    super.key,
    required this.service,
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

    final Color iconBg = isSelected
        ? AppColors.navy
        : (service.isVip
              ? AppColors.vipIconBackground.withValues(alpha: 0.45)
              : (isDark ? AppColors.darkInputFill : AppColors.surfaceMuted));
    final Color iconColor = isSelected
        ? AppColors.white
        : (service.isVip ? AppColors.vipText : primaryText);

    return CustomSectionCard(
      onTap: onTap,
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      borderWidth: isSelected ? 1.5 : 1,
      borderColor: isSelected
          ? AppColors.skyBlueBright
          : (isDark ? AppColors.darkInputFill : AppColors.lightBorder),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconContainer(
            size: 46.w,
            borderRadius: 12.r,
            backgroundColor: iconBg,
            icon: service.icon,
            iconColor: iconColor,
            iconSize: 22.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.displayName,
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 14.5.sp,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  service.displayDescription,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: secondaryText,
                  ),
                ),
                if (service.isVip || service.durationBadge != null) ...[
                  SizedBox(height: 8.h),
                  CustomStatusBadge(
                    text: service.isVip
                        ? 'res_srv_vip_badge'
                        : service.durationBadge!,
                    translateText: service.isVip,
                    leadingIcon: service.isVip
                        ? Icons.workspace_premium_outlined
                        : Icons.access_time_rounded,
                    backgroundColor: service.isVip
                        ? AppColors.vipBadgeBackground
                        : (isDark
                              ? AppColors.darkInputFill
                              : AppColors.surfaceMuted),
                    textColor: service.isVip
                        ? AppColors.vipText
                        : (isSelected ? AppColors.skyBlue : secondaryText),
                    iconColor: service.isVip
                        ? AppColors.vipText
                        : (isSelected ? AppColors.skyBlue : secondaryText),
                    borderRadius: 10.r,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    textStyle: AppStyles.textstyle10.copyWith(
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w700,
                      color: service.isVip
                          ? AppColors.vipText
                          : (isSelected ? AppColors.skyBlue : secondaryText),
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22.w,
              height: 22.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppColors.navy
                    : (isDark
                          ? AppColors.darkInputFill
                          : AppColors.buttonMuted),
                border: isSelected
                    ? Border.all(color: AppColors.navy, width: 2)
                    : null,
              ),
              alignment: Alignment.center,
              child: isSelected
                  ? Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

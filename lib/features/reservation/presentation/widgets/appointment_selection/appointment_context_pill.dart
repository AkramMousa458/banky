import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Compact context bar summarizing the previously chosen branch and banking service.
class AppointmentContextPill extends StatelessWidget {
  final BranchModel branch;
  final BookingServiceModel service;

  const AppointmentContextPill({
    super.key,
    required this.branch,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return CustomSectionCard(
      borderRadius: 14.r,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      backgroundColor: isDark ? AppColors.darkCard : AppColors.surfaceMuted,
      boxShadow: const [],
      child: Row(
        children: [
          CustomIconContainer(
            size: 32.w,
            borderRadius: 9.r,
            backgroundColor: AppColors.skyBlueSoft,
            icon: Icons.apartment_rounded,
            iconColor: AppColors.navy,
            iconSize: 17.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              '${translate(branch.nameKey)}  •  ${translate(service.titleKey)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.textstyle12.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

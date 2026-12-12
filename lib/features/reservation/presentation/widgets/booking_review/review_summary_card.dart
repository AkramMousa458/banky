import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Comprehensive booking summary card for the Review screen displaying branch, service, time, applicant, and code.
class ReviewSummaryCard extends StatelessWidget {
  final ReservationDraft draft;

  const ReviewSummaryCard({super.key, required this.draft});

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
    final dividerColor = isDark
        ? AppColors.darkInputFill
        : AppColors.lightBorder;

    final displayName = draft.customerName.trim().isNotEmpty
        ? draft.customerName.trim()
        : translate('res_full_name_hint');
    final displayPhone = draft.phoneNumber.trim().isNotEmpty
        ? draft.phoneNumber.trim()
        : translate('res_mobile_hint');

    return CustomSectionCard(
      borderRadius: 22.r,
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 5.h,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.skyBlueBright, AppColors.navy],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomIconContainer(
                        size: 42.w,
                        borderRadius: 12.r,
                        backgroundColor: mutedSurface,
                        icon: Icons.account_balance_rounded,
                        iconColor: primaryText,
                        iconSize: 20.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translate('res_selected_branch_title'),
                              style: AppStyles.textstyle10.copyWith(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w500,
                                color: secondaryText,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              draft.branch.displayName,
                              style: AppStyles.textstyle14Bold.copyWith(
                                fontSize: 14.5.sp,
                                color: primaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      CustomStatusBadge(
                        text: draft.branch.displayArea,
                        translateText: false,
                        backgroundColor: mutedSurface,
                        textColor: secondaryText,
                        borderRadius: 10.r,
                        padding: EdgeInsets.symmetric(
                          horizontal: 9.w,
                          vertical: 4.h,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: mutedSurface,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16.sp,
                          color: isDark
                              ? AppColors.skyBlueBright
                              : AppColors.navy,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            draft.branch.displayAddress,
                            style: AppStyles.textstyle12.copyWith(
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w500,
                              color: secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Divider(height: 1, color: dividerColor),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomIconContainer(
                        size: 42.w,
                        borderRadius: 12.r,
                        backgroundColor: AppColors.skyBlueSoft,
                        icon: Icons.support_agent_rounded,
                        iconColor: AppColors.skyBlue,
                        iconSize: 21.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translate('res_service_type_title'),
                              style: AppStyles.textstyle10.copyWith(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w500,
                                color: secondaryText,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              draft.service.displayName,
                              style: AppStyles.textstyle14Bold.copyWith(
                                fontSize: 14.sp,
                                color: primaryText,
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Text(
                              draft.service.displayDescription,
                              style: AppStyles.textstyle12.copyWith(
                                fontSize: 11.sp,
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
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Divider(height: 1, color: dividerColor),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _DateTimeBox(
                            icon: Icons.calendar_today_outlined,
                            labelKey: 'res_visit_date_title',
                            value: draft.date.displayFullDate,
                            subLabel: translate('res_official_working_day'),
                            backgroundColor: mutedSurface,
                            primaryText: primaryText,
                            secondaryText: secondaryText,
                            isDark: isDark,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _DateTimeBox(
                            icon: Icons.access_time_rounded,
                            labelKey: 'res_selected_time_title',
                            value: draft.timeSlot.displayTime,
                            subLabel: translate(draft.timeSlot.periodShortKey),
                            backgroundColor: mutedSurface,
                            primaryText: primaryText,
                            secondaryText: secondaryText,
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Divider(height: 1, color: dividerColor),
                  ),
                  Row(
                    children: [
                      CustomIconContainer(
                        size: 40.w,
                        borderRadius: 12.r,
                        backgroundColor: mutedSurface,
                        icon: Icons.badge_outlined,
                        iconColor: primaryText,
                        iconSize: 20.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translate('res_applicant_details_title'),
                              style: AppStyles.textstyle10.copyWith(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w500,
                                color: secondaryText,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              displayName,
                              style: AppStyles.textstyle14Bold.copyWith(
                                fontSize: 13.5.sp,
                                color: primaryText,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              displayPhone,
                              textDirection: TextDirection.ltr,
                              style: AppStyles.textstyle12.copyWith(
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.w500,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CustomIconContainer(
                        isCircle: true,
                        size: 28.w,
                        backgroundColor: AppColors.skyBlueSoft,
                        icon: Icons.check_rounded,
                        iconColor: AppColors.navy,
                        iconSize: 16.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: mutedSurface,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  Icon(
                    Icons.qr_code_2_rounded,
                    size: 18.sp,
                    color: secondaryText,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      translate('res_digital_booking_code'),
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w500,
                        color: secondaryText,
                      ),
                    ),
                  ),
                  Text(
                    draft.digitalCode,
                    textDirection: TextDirection.ltr,
                    style: AppStyles.textstyle14Bold.copyWith(
                      fontSize: 13.sp,
                      letterSpacing: 0.6,
                      color: primaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTimeBox extends StatelessWidget {
  final IconData icon;
  final String labelKey;
  final String value;
  final String subLabel;
  final Color backgroundColor;
  final Color primaryText;
  final Color secondaryText;
  final bool isDark;

  const _DateTimeBox({
    required this.icon,
    required this.labelKey,
    required this.value,
    required this.subLabel,
    required this.backgroundColor,
    required this.primaryText,
    required this.secondaryText,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 15.sp,
                color: isDark ? AppColors.skyBlueBright : AppColors.navy,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  translate(labelKey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w500,
                    color: secondaryText,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: AppStyles.textstyle14Bold.copyWith(
              fontSize: 12.5.sp,
              color: primaryText,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            subLabel,
            style: AppStyles.textstyle10.copyWith(
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}

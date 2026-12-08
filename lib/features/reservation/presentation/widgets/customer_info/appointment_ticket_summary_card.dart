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

/// Navy-headed appointment summary card displayed below the customer details form.
class AppointmentTicketSummaryCard extends StatelessWidget {
  final ReservationDraft draft;

  const AppointmentTicketSummaryCard({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return CustomSectionCard(
      borderRadius: 20.r,
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.navy,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              child: Row(
                children: [
                  Icon(
                    Icons.confirmation_number_outlined,
                    size: 18.sp,
                    color: AppColors.skyBlueBright,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      translate('res_ticket_summary_title'),
                      style: AppStyles.textstyle14Bold.copyWith(
                        fontSize: 13.5.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  CustomStatusBadge(
                    text: 'res_provisionally_confirmed',
                    backgroundColor: AppColors.navySoft,
                    textColor: AppColors.white,
                    borderRadius: 12.r,
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 4.h,
                    ),
                    textStyle: AppStyles.textstyle10.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(
                children: [
                  _SummaryDetailRow(
                    icon: Icons.account_balance_rounded,
                    labelKey: 'res_selected_branch_title',
                    value: translate(draft.branch.nameKey),
                    isDark: isDark,
                  ),
                  SizedBox(height: 12.h),
                  _SummaryDetailRow(
                    icon: Icons.support_agent_rounded,
                    labelKey: 'res_transaction_type_title',
                    value: translate(draft.service.titleKey),
                    isDark: isDark,
                  ),
                  SizedBox(height: 12.h),
                  _SummaryDetailRow(
                    icon: Icons.event_available_rounded,
                    labelKey: 'res_selected_datetime_title',
                    value:
                        '${translate(draft.date.fullDateKey)} - ${translate(draft.timeSlot.timeKey)}',
                    valueColor: AppColors.skyBlue,
                    isDark: isDark,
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

class _SummaryDetailRow extends StatelessWidget {
  final IconData icon;
  final String labelKey;
  final String value;
  final Color? valueColor;
  final bool isDark;

  const _SummaryDetailRow({
    required this.icon,
    required this.labelKey,
    required this.value,
    this.valueColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Row(
      children: [
        CustomIconContainer(
          size: 36.w,
          borderRadius: 10.r,
          backgroundColor: isDark
              ? AppColors.darkInputFill
              : AppColors.skyBlueSoft,
          icon: icon,
          iconColor: isDark ? AppColors.skyBlueBright : AppColors.navy,
          iconSize: 18.sp,
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                translate(labelKey),
                style: AppStyles.textstyle10.copyWith(
                  fontSize: 10.5.sp,
                  fontWeight: FontWeight.w500,
                  color: secondaryText,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: AppStyles.textstyle14Bold.copyWith(
                  fontSize: 13.sp,
                  color: valueColor ?? primaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

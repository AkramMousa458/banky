import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Modal bottom sheet displaying the full confirmed booking summary from the Success screen.
class BookingDetailsBottomSheet extends StatelessWidget {
  final ReservationDraft draft;

  const BookingDetailsBottomSheet({super.key, required this.draft});

  static Future<void> show(BuildContext context, ReservationDraft draft) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BookingDetailsBottomSheet(draft: draft),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final displayName = draft.customerName.trim().isNotEmpty
        ? draft.customerName.trim()
        : translate('res_full_name_hint');
    final displayPhone = draft.phoneNumber.trim().isNotEmpty
        ? draft.phoneNumber.trim()
        : translate('res_mobile_hint');

    return Container(
      padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 20.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 42.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkInputFill
                      : AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    translate('res_view_booking_details'),
                    style: AppStyles.textstyle18.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                    ),
                  ),
                ),
                CustomStatusBadge(
                  text: draft.referenceNumber,
                  translateText: false,
                  backgroundColor: AppColors.skyBlueSoft,
                  textColor: AppColors.navy,
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _DetailLine(
              label: translate('res_applicant_details_title'),
              value: '$displayName • $displayPhone',
              primaryText: primaryText,
              secondaryText: secondaryText,
            ),
            _DetailLine(
              label: translate('res_branch_name_label'),
              value:
                  '${translate(draft.branch.nameKey)} (${translate(draft.branch.areaKey)})',
              primaryText: primaryText,
              secondaryText: secondaryText,
            ),
            _DetailLine(
              label: translate('res_service_type_label'),
              value: translate(draft.service.titleKey),
              primaryText: primaryText,
              secondaryText: secondaryText,
            ),
            _DetailLine(
              label: translate('res_appointment_datetime_label'),
              value:
                  '${translate(draft.date.fullDateKey)} - ${translate(draft.timeSlot.timeKey)}',
              primaryText: primaryText,
              secondaryText: secondaryText,
            ),
            _DetailLine(
              label: translate('res_digital_booking_code'),
              value: draft.digitalCode,
              primaryText: primaryText,
              secondaryText: secondaryText,
              isLast: true,
            ),
            SizedBox(height: 18.h),
            CustomButton(
              text: 'res_close',
              height: 48.h,
              borderRadius: 14.r,
              backgroundColor: AppColors.navy,
              textColor: AppColors.white,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;
  final Color primaryText;
  final Color secondaryText;
  final bool isLast;

  const _DetailLine({
    required this.label,
    required this.value,
    required this.primaryText,
    required this.secondaryText,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.textstyle10.copyWith(
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            color: secondaryText,
          ),
        ),
        SizedBox(height: 3.h),
        Text(
          value,
          style: AppStyles.textstyle14Bold.copyWith(
            fontSize: 13.sp,
            color: primaryText,
          ),
        ),
        if (!isLast) ...[
          SizedBox(height: 10.h),
          Divider(
            height: 1,
            color: isDark ? AppColors.darkInputFill : AppColors.lightBorder,
          ),
          SizedBox(height: 10.h),
        ],
      ],
    );
  }
}

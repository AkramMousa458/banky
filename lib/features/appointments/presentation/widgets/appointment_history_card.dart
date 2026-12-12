import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Card displaying a single appointment record with status badge, branch, service, date/time, and action CTA.
class AppointmentHistoryCard extends StatelessWidget {
  final AppointmentHistoryModel appointment;
  final VoidCallback onPrimaryAction;

  const AppointmentHistoryCard({
    super.key,
    required this.appointment,
    required this.onPrimaryAction,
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

    final statusVisual = _statusStyle(appointment.status, isDark);
    final isUpcoming = appointment.status == AppointmentStatus.upcoming;

    return CustomSectionCard(
      borderRadius: 18.r,
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CustomStatusBadge(
                text: appointment.referenceCode,
                translateText: false,
                backgroundColor: mutedSurface,
                textColor: primaryText,
                borderRadius: 8.r,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                textStyle: AppStyles.textstyle10.copyWith(
                  fontSize: 10.5.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
              if (appointment.isVip) ...[
                SizedBox(width: 6.w),
                CustomStatusBadge(
                  text: 'home_vip_badge',
                  backgroundColor: AppColors.vipBadgeBackground,
                  textColor: AppColors.vipText,
                  borderRadius: 8.r,
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  textStyle: AppStyles.textstyle10.copyWith(
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.vipText,
                  ),
                ),
              ],
              const Spacer(),
              CustomStatusBadge(
                text: statusVisual.labelKey,
                dotColor: statusVisual.dotColor,
                backgroundColor: statusVisual.bgColor,
                textColor: statusVisual.textColor,
                borderRadius: 12.r,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomIconContainer(
                size: 42.w,
                borderRadius: 12.r,
                backgroundColor: appointment.isVip
                    ? AppColors.vipIconBackground.withValues(alpha: 0.45)
                    : (isDark
                          ? AppColors.darkInputFill
                          : AppColors.skyBlueSoft),
                icon: Icons.account_balance_rounded,
                iconColor: appointment.isVip
                    ? AppColors.vipText
                    : (isDark ? AppColors.skyBlueBright : AppColors.navy),
                iconSize: 20.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.branchName,
                      style: AppStyles.textstyle14Bold.copyWith(
                        fontSize: 14.sp,
                        color: primaryText,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      appointment.serviceTitle,
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.skyBlue,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      appointment.branchAddress,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textstyle10.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
            decoration: BoxDecoration(
              color: mutedSurface,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 14.sp,
                  color: secondaryText,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    appointment.dateLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      color: primaryText,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  Icons.access_time_rounded,
                  size: 14.sp,
                  color: AppColors.skyBlue,
                ),
                SizedBox(width: 5.w),
                Text(
                  appointment.timeLabel,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.skyBlue,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          CustomButton(
            text: isUpcoming ? 'appt_view_ticket' : 'appt_rebook',
            height: 42.h,
            borderRadius: 12.r,
            backgroundColor: isUpcoming ? AppColors.navy : mutedSurface,
            textColor: isUpcoming ? AppColors.white : primaryText,
            textStyle: AppStyles.textstyle12.copyWith(
              fontSize: 12.5.sp,
              fontWeight: FontWeight.w700,
              color: isUpcoming ? AppColors.white : primaryText,
            ),
            icon: Icon(
              isUpcoming ? Icons.qr_code_2_rounded : Icons.refresh_rounded,
              size: 17.sp,
              color: isUpcoming ? AppColors.skyBlueBright : primaryText,
            ),
            onPressed: onPrimaryAction,
          ),
        ],
      ),
    );
  }

  ({String labelKey, Color bgColor, Color textColor, Color dotColor})
  _statusStyle(AppointmentStatus status, bool isDark) {
    switch (status) {
      case AppointmentStatus.upcoming:
        return (
          labelKey: 'appt_status_upcoming',
          bgColor: AppColors.skyBlueSoft,
          textColor: AppColors.skyBlue,
          dotColor: AppColors.skyBlueBright,
        );
      case AppointmentStatus.completed:
        return (
          labelKey: 'appt_status_completed',
          bgColor: AppColors.statusOpenGreen.withValues(alpha: 0.14),
          textColor: AppColors.statusOpenGreen,
          dotColor: AppColors.statusOpenGreen,
        );
      case AppointmentStatus.cancelled:
        return (
          labelKey: 'appt_status_cancelled',
          bgColor: AppColors.error500.withValues(alpha: 0.12),
          textColor: AppColors.error500,
          dotColor: AppColors.error500,
        );
    }
  }
}

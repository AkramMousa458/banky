import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_string.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/endpoint.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_qr_code_view.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/core/widgets/custom_ticket_divider.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Certified electronic ticket card with copyable reference code, details, perforated divider, and QR code.
class SuccessETicketCard extends StatelessWidget {
  final ReservationDraft draft;

  const SuccessETicketCard({super.key, required this.draft});

  Future<void> _copyReference(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: draft.referenceNumber));
    if (!context.mounted) return;
    CustomSnackBar.showSuccess(context, 'res_copied_to_clipboard');
  }

  String? get _bookingQrImageUrl {
    final reference = draft.referenceNumber.trim();
    if (reference.isEmpty) return null;
    return '${AppString.baseUrl}${Endpoint.bookingQr(reference)}';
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
    final mutedSurface = isDark
        ? AppColors.darkInputFill
        : AppColors.surfaceMuted;

    return CustomSectionCard(
      borderRadius: 22.r,
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.navy,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 18.sp,
                    color: AppColors.skyBlueBright,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      translate('res_certified_eticket'),
                      style: AppStyles.textstyle14Bold.copyWith(
                        fontSize: 13.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  CustomStatusBadge(
                    text: 'res_nbe_name',
                    backgroundColor: AppColors.navySoft,
                    textColor: AppColors.white.withValues(alpha: 0.9),
                    borderRadius: 10.r,
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 4.h,
                    ),
                    textStyle: AppStyles.textstyle10.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 10.h),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: mutedSurface,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                translate('res_reference_number'),
                                style: AppStyles.textstyle10.copyWith(
                                  fontSize: 10.5.sp,
                                  fontWeight: FontWeight.w500,
                                  color: secondaryText,
                                ),
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                draft.referenceNumber,
                                textDirection: TextDirection.ltr,
                                style: AppStyles.textstyle20Bold.copyWith(
                                  fontSize: 20.sp,
                                  letterSpacing: 0.8,
                                  color: primaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Material(
                          color: isDark ? AppColors.darkCard : AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                          child: InkWell(
                            onTap: () => _copyReference(context),
                            borderRadius: BorderRadius.circular(10.r),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 8.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.darkInputFill
                                      : AppColors.lightBorder,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.copy_rounded,
                                    size: 15.sp,
                                    color: AppColors.skyBlue,
                                  ),
                                  SizedBox(width: 5.w),
                                  Text(
                                    translate('res_copy'),
                                    style: AppStyles.textstyle12.copyWith(
                                      fontSize: 11.5.sp,
                                      fontWeight: FontWeight.w700,
                                      color: primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _TicketDetailRow(
                    icon: Icons.storefront_outlined,
                    labelKey: 'res_branch_name_label',
                    value: draft.branch.displayName,
                    subtitle: draft.branch.displayAddress,
                    isDark: isDark,
                  ),
                  SizedBox(height: 14.h),
                  _TicketDetailRow(
                    icon: Icons.manage_accounts_outlined,
                    labelKey: 'res_service_type_label',
                    value: draft.service.displayName,
                    isDark: isDark,
                  ),
                  SizedBox(height: 14.h),
                  _TicketDetailRow(
                    icon: Icons.event_available_rounded,
                    labelKey: 'res_appointment_datetime_label',
                    value:
                        '${draft.date.displayFullDate} - ${draft.timeSlot.displayTime}',
                    valueColor: AppColors.skyBlue,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
            const CustomTicketDivider(),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 18.h),
              child: Column(
                children: [
                  CustomQrCodeView(
                    data: draft.referenceNumber,
                    imageUrl: _bookingQrImageUrl,
                    size: 136.w,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    translate('res_qr_caption'),
                    textAlign: TextAlign.center,
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w500,
                      color: secondaryText,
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

class _TicketDetailRow extends StatelessWidget {
  final IconData icon;
  final String labelKey;
  final String value;
  final String? subtitle;
  final Color? valueColor;
  final bool isDark;

  const _TicketDetailRow({
    required this.icon,
    required this.labelKey,
    required this.value,
    this.subtitle,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomIconContainer(
          size: 38.w,
          borderRadius: 10.r,
          backgroundColor: isDark
              ? AppColors.darkInputFill
              : AppColors.skyBlueSoft,
          icon: icon,
          iconColor: isDark ? AppColors.skyBlueBright : AppColors.navy,
          iconSize: 19.sp,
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
                  fontSize: 13.5.sp,
                  color: valueColor ?? primaryText,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 2.h),
                Text(
                  subtitle!,
                  style: AppStyles.textstyle10.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryText,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

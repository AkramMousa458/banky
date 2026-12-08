import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_success/booking_details_bottom_sheet.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_success/success_eticket_card.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_success/success_hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Booking Success screen displaying confirmed e-ticket, QR code, and post-booking actions.
class BookingSuccessScreen extends StatelessWidget {
  final ReservationDraft? draft;

  const BookingSuccessScreen({super.key, this.draft});

  static const String routeName = '/reservation-success';

  void _backToHome(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.go(BaseScreen.routeName);
      return;
    }
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveDraft = draft ?? ReservationDraft.initial();
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: BookingAppBar(
        showBackButton: true,
        titleKey: 'res_app_bar_success_title',
        subtitleKey: 'res_app_bar_subtitle',
        onBackPressed: () => _backToHome(context),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SuccessHeroHeader(
              phoneNumber: effectiveDraft.phoneNumber,
              smsSent: effectiveDraft.sendSmsNotification,
            ),
            SizedBox(height: 22.h),
            SuccessETicketCard(draft: effectiveDraft),
            SizedBox(height: 14.h),
            CustomInfoBanner(
              messageKey: 'res_kiosk_notice',
              icon: Icons.info_outline_rounded,
              iconColor: isDark ? AppColors.skyBlueBright : AppColors.navy,
              backgroundColor: isDark
                  ? AppColors.darkCard
                  : AppColors.surfaceMuted,
            ),
            SizedBox(height: 18.h),
            CustomButton(
              text: 'res_view_booking_details',
              height: 52.h,
              borderRadius: 14.r,
              backgroundColor: AppColors.navy,
              textColor: AppColors.white,
              icon: Icon(
                Icons.receipt_long_outlined,
                size: 19.sp,
                color: AppColors.white,
              ),
              onPressed: () =>
                  BookingDetailsBottomSheet.show(context, effectiveDraft),
            ),
            SizedBox(height: 10.h),
            CustomButton(
              text: 'res_back_to_home',
              height: 50.h,
              borderRadius: 14.r,
              backgroundColor: isDark
                  ? AppColors.darkInputFill
                  : AppColors.buttonMuted,
              textColor: primaryText,
              icon: Icon(
                Icons.home_outlined,
                size: 19.sp,
                color: primaryText,
              ),
              onPressed: () => _backToHome(context),
            ),
            SizedBox(height: 10.h),
            TextButton.icon(
              onPressed: () =>
                  CustomSnackBar.showInfo(context, 'res_calendar_added'),
              icon: Icon(
                Icons.calendar_month_outlined,
                size: 17.sp,
                color: AppColors.skyBlue,
              ),
              label: Text(
                translate('res_add_to_calendar'),
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.skyBlue,
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/booking_review_cubit.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_review/review_sms_toggle_tile.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_review/review_summary_card.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Booking Review screen presenting full appointment summary, arrival rules, and SMS toggle.
class BookingReviewScreen extends StatefulWidget {
  final ReservationDraft? draft;

  const BookingReviewScreen({super.key, this.draft});

  static const String routeName = '/reservation-review';

  @override
  State<BookingReviewScreen> createState() => _BookingReviewScreenState();
}

class _BookingReviewScreenState extends State<BookingReviewScreen> {
  late ReservationDraft _draft;
  late bool _sendSms;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
    _sendSms = _draft.sendSmsNotification;
  }

  void _onEditBooking() {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.go(BaseScreen.routeName);
      router.push(BranchSelectionScreen.routeName, extra: _draft);
      return;
    }
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _openSuccess(ReservationDraft confirmedDraft) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(BookingSuccessScreen.routeName, extra: confirmedDraft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookingSuccessScreen(draft: confirmedDraft),
      ),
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

    return BlocProvider(
      create: (_) => locator<BookingReviewCubit>(),
      child: BlocListener<BookingReviewCubit, BookingReviewState>(
        listener: (context, state) {
          if (state is BookingReviewFailure) {
            CustomSnackBar.showError(context, state.message);
            return;
          }
          if (state is BookingReviewSuccess) {
            final booking = state.booking;
            final confirmedDraft = _draft.copyWith(
              sendSmsNotification: _sendSms,
              referenceNumber: booking.reference,
              digitalCode: booking.reference,
              customerName: booking.fullName,
              phoneNumber: booking.phone,
              nationalId: booking.nationalId ?? _draft.nationalId,
            );
            _openSuccess(confirmedDraft);
          }
        },
        child: Scaffold(
          backgroundColor: isDark
              ? AppColors.darkScaffold
              : AppColors.lightScaffold,
          appBar: const BookingAppBar(
            showBackButton: true,
            titleKey: 'res_app_bar_review_title',
            subtitleKey: 'res_app_bar_subtitle',
          ),
          body: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CustomStatusBadge(
                      text: 'res_review_step_badge',
                      leadingIcon: Icons.verified_outlined,
                      backgroundColor: AppColors.skyBlueSoft,
                      textColor: AppColors.skyBlue,
                      iconColor: AppColors.skyBlue,
                      borderRadius: 12.r,
                    ),
                    const Spacer(),
                    Text(
                      translate('res_ready_to_issue'),
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w500,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                const ReservationHeaderTitle(
                  titleKey: 'res_review_headline',
                  subtitleKey: 'res_review_subtitle',
                ),
                SizedBox(height: 16.h),
                ReviewSummaryCard(draft: _draft),
                SizedBox(height: 14.h),
                CustomInfoBanner(
                  titleKey: 'res_arrival_instructions_title',
                  messageKey: 'res_arrival_instructions_body',
                  icon: Icons.info_outline_rounded,
                  wrapIconInCircle: true,
                  iconColor: AppColors.vipText,
                  iconBackgroundColor: AppColors.vipBadgeBackground,
                  backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
                ),
                SizedBox(height: 12.h),
                ReviewSmsToggleTile(
                  value: _sendSms,
                  onChanged: (value) => setState(() => _sendSms = value),
                ),
                SizedBox(height: 18.h),
                BlocBuilder<BookingReviewCubit, BookingReviewState>(
                  builder: (context, state) {
                    final isSubmitting = state is BookingReviewSubmitting;
                    return CustomButton(
                      text: 'res_confirm_final_booking',
                      height: 52.h,
                      borderRadius: 14.r,
                      backgroundColor: AppColors.navy,
                      textColor: AppColors.white,
                      isLoading: isSubmitting,
                      icon: Icon(
                        Icons.check_circle_outline_rounded,
                        size: 19.sp,
                        color: AppColors.skyBlueBright,
                      ),
                      onPressed: isSubmitting
                          ? () {}
                          : () => context
                                .read<BookingReviewCubit>()
                                .confirmBooking(
                                  draft: _draft,
                                  sendSms: _sendSms,
                                ),
                    );
                  },
                ),
                SizedBox(height: 10.h),
                TextButton.icon(
                  onPressed: _onEditBooking,
                  icon: Icon(
                    Icons.edit_calendar_outlined,
                    size: 17.sp,
                    color: primaryText,
                  ),
                  label: Text(
                    translate('res_edit_booking_details'),
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: primaryText,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

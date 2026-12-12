import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_navigator.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_confirmation_dialog.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/booking_success_cubit.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_success/booking_details_bottom_sheet.dart';
import 'package:banky/features/reservation/presentation/widgets/booking_success/success_eticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Booking Success screen with e-ticket and post-booking actions.
class BookingSuccessScreen extends StatelessWidget {
  final ReservationDraft? draft;

  const BookingSuccessScreen({super.key, this.draft});

  static const String routeName = '/reservation-success';

  void _backToHome(BuildContext context) {
    goNamedOrPopToRoot(context: context, routeName: BaseScreen.routeName);
  }

  Future<void> _confirmCancel(
    BuildContext context,
    ReservationDraft effectiveDraft,
  ) async {
    final reference = effectiveDraft.referenceNumber.trim();
    if (reference.isEmpty) {
      CustomSnackBar.showError(context, 'notFound');
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (_) {
        return CustomConfirmationDialog(
          title: translate('res_cancel_booking_title'),
          message: translate('res_cancel_booking_message'),
          confirmButtonText: translate('res_cancel_booking_confirm'),
          cancelButtonText: translate('res_cancel_booking_keep'),
          isDestructive: true,
          onConfirm: () {
            context.read<BookingSuccessCubit>().cancelBooking(
              reference: reference,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveDraft = draft ?? ReservationDraft.initial();
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final canCancel = effectiveDraft.referenceNumber.trim().isNotEmpty;

    return BlocProvider(
      create: (_) => locator<BookingSuccessCubit>(),
      child: BlocListener<BookingSuccessCubit, BookingSuccessState>(
        listener: (context, state) {
          if (state is BookingSuccessCancelFailure) {
            CustomSnackBar.showError(
              context,
              state.message.isEmpty ? 'unexpectedError' : state.message,
            );
            return;
          }
          if (state is BookingSuccessCancelled) {
            CustomSnackBar.showSuccess(context, 'res_cancel_booking_success');
            _backToHome(context);
          }
        },
        child: Scaffold(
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
                SuccessETicketCard(draft: effectiveDraft),
                SizedBox(height: 18.h),
                CustomButton(
                  text: 'res_view_booking_details',
                  height: 52.h,
                  borderRadius: 14.r,
                  backgroundColor: AppColors.navy,
                  textColor: AppColors.white,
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
                  onPressed: () => _backToHome(context),
                ),
                if (canCancel) ...[
                  SizedBox(height: 10.h),
                  BlocBuilder<BookingSuccessCubit, BookingSuccessState>(
                    builder: (context, state) {
                      final isCancelling = state is BookingSuccessCancelling;
                      return CustomButton(
                        text: 'res_cancel_booking',
                        height: 50.h,
                        borderRadius: 14.r,
                        isLoading: isCancelling,
                        backgroundColor: AppColors.error500.withValues(
                          alpha: isDark ? 0.22 : 0.12,
                        ),
                        textColor: AppColors.error500,
                        onPressed: isCancelling
                            ? () {}
                            : () => _confirmCancel(context, effectiveDraft),
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

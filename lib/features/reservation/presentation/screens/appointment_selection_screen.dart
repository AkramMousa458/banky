import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/manager/appointment_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/screens/customer_info_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/appointment_context_pill.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/date_selector_strip.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/time_slot_grid_section.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Step 3 of 4: Appointment Date and Time Slot Selection screen.
class AppointmentSelectionScreen extends StatefulWidget {
  final ReservationDraft? draft;

  const AppointmentSelectionScreen({super.key, this.draft});

  static const String routeName = '/reservation-appointment';

  @override
  State<AppointmentSelectionScreen> createState() =>
      _AppointmentSelectionScreenState();
}

class _AppointmentSelectionScreenState
    extends State<AppointmentSelectionScreen> {
  late final ReservationDraft _draft;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
  }

  void _onContinue(AppointmentSelectionSuccess state) {
    final selectedSlot = state.selectedSlot;
    if (selectedSlot == null || !selectedSlot.isAvailable) {
      CustomSnackBar.showWarning(context, 'res_select_slot_error');
      return;
    }
    final updatedDraft = _draft.copyWith(
      date: state.selectedDate,
      timeSlot: selectedSlot,
    );
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(CustomerInfoScreen.routeName, extra: updatedDraft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CustomerInfoScreen(draft: updatedDraft),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return BlocProvider(
      create: (_) => locator<AppointmentSelectionCubit>()
        ..loadDates(
          branchId: _draft.branch.apiId,
          serviceId: _draft.service.id,
          preferredDateId: _draft.date.id.isNotEmpty ? _draft.date.id : null,
          preferredSlotId: _draft.timeSlot.id.isNotEmpty
              ? _draft.timeSlot.id
              : null,
        ),
      child: Scaffold(
        backgroundColor: isDark
            ? AppColors.darkScaffold
            : AppColors.lightScaffold,
        appBar: const BookingAppBar(
          showBackButton: true,
          titleKey: 'res_app_bar_appointment_title',
          subtitleKey: 'res_app_bar_subtitle',
        ),
        body: BlocBuilder<AppointmentSelectionCubit, AppointmentSelectionState>(
          builder: (context, state) {
            if (state is AppointmentSelectionLoading ||
                state is AppointmentSelectionInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is AppointmentSelectionFailure) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message.isEmpty
                            ? translate('res_load_failed')
                            : state.message,
                        textAlign: TextAlign.center,
                        style: AppStyles.textstyle14,
                      ),
                      SizedBox(height: 16.h),
                      CustomButton(
                        text: 'retry',
                        height: 46.h,
                        borderRadius: 12.r,
                        backgroundColor: AppColors.navy,
                        textColor: AppColors.white,
                        onPressed: () => context
                            .read<AppointmentSelectionCubit>()
                            .loadDates(
                              branchId: _draft.branch.apiId,
                              serviceId: _draft.service.id,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is! AppointmentSelectionSuccess) {
              return const SizedBox.shrink();
            }
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CustomStepProgressHeader(
                          currentStep: 3,
                          stepLabelKey: 'res_step_3_of_4',
                          trailingLabelKey: 'res_step_3_trailing',
                          activeColor: AppColors.skyBlue,
                        ),
                        SizedBox(height: 14.h),
                        AppointmentContextPill(
                          branch: _draft.branch,
                          service: _draft.service,
                        ),
                        SizedBox(height: 20.h),
                        DateSelectorStrip(
                          dates: state.dates,
                          selectedDate: state.selectedDate,
                          onSelected: (date) => context
                              .read<AppointmentSelectionCubit>()
                              .selectDate(
                                date: date,
                                branchId: _draft.branch.apiId,
                                serviceId: _draft.service.id,
                              ),
                        ),
                        SizedBox(height: 22.h),
                        if (state.isLoadingSlots)
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.h),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else
                          TimeSlotGridSection(
                            morningSlots: state.morningSlots,
                            afternoonSlots: state.afternoonSlots,
                            selectedSlot: state.selectedSlot,
                            onSelected: (slot) => context
                                .read<AppointmentSelectionCubit>()
                                .selectSlot(slot),
                          ),
                        if (state.failureMessage != null) ...[
                          SizedBox(height: 12.h),
                          Text(
                            state.failureMessage!,
                            style: AppStyles.textstyle12.copyWith(
                              color: AppColors.error500,
                            ),
                          ),
                        ],
                        SizedBox(height: 20.h),
                        CustomInfoBanner(
                          messageKey: 'res_appointment_footer_note',
                          backgroundColor: isDark
                              ? AppColors.darkCard
                              : AppColors.surfaceMuted,
                        ),
                        SizedBox(height: 12.h),
                      ],
                    ),
                  ),
                ),
                ReservationFooterContainer(
                  child: CustomButton(
                    text: 'res_continue',
                    height: 52.h,
                    borderRadius: 14.r,
                    backgroundColor: AppColors.navy,
                    textColor: AppColors.white,
                    trailingIcon: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18.sp,
                      color: AppColors.white,
                    ),
                    onPressed: () => _onContinue(state),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

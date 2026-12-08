import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/custom_snack_bar.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_info_banner.dart';
import 'package:banky/core/widgets/custom_step_progress_header.dart';
import 'package:banky/features/reservation/data/datasources/reservation_mock_data.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/customer_info_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/appointment_context_pill.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/date_selector_strip.dart';
import 'package:banky/features/reservation/presentation/widgets/appointment_selection/time_slot_grid_section.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_footer_container.dart';
import 'package:flutter/material.dart';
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
  late ReservationDraft _draft;
  late AppointmentDateModel _selectedDate;
  TimeSlotModel? _selectedSlot;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft ?? ReservationDraft.initial();
    _selectedDate = _draft.date;
    _selectedSlot = _draft.timeSlot;
  }

  void _onContinue() {
    if (_selectedSlot == null || !_selectedSlot!.isAvailable) {
      CustomSnackBar.showWarning(context, 'res_select_slot_error');
      return;
    }

    final updatedDraft = _draft.copyWith(
      date: _selectedDate,
      timeSlot: _selectedSlot,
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

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffold
          : AppColors.lightScaffold,
      appBar: const BookingAppBar(
        showBackButton: true,
        titleKey: 'res_app_bar_appointment_title',
        subtitleKey: 'res_app_bar_subtitle',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
                    dates: ReservationMockData.dates,
                    selectedDate: _selectedDate,
                    onSelected: (date) => setState(() => _selectedDate = date),
                  ),
                  SizedBox(height: 22.h),
                  TimeSlotGridSection(
                    morningSlots: ReservationMockData.morningSlots,
                    afternoonSlots: ReservationMockData.afternoonSlots,
                    selectedSlot: _selectedSlot,
                    onSelected: (slot) => setState(() => _selectedSlot = slot),
                  ),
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
              onPressed: _onContinue,
            ),
          ),
        ],
      ),
    );
  }
}

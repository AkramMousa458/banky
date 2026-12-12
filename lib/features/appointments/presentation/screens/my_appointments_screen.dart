import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:banky/features/appointments/presentation/manager/appointments_cubit.dart';
import 'package:banky/features/appointments/presentation/widgets/appointment_history_card.dart';
import 'package:banky/features/appointments/presentation/widgets/appointments_filter_chips.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:banky/features/reservation/presentation/widgets/reservation_header_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// My Appointments tab screen displaying all upcoming, completed, and cancelled branch bookings.
class MyAppointmentsScreen extends StatefulWidget {
  const MyAppointmentsScreen({super.key});

  @override
  State<MyAppointmentsScreen> createState() => _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends State<MyAppointmentsScreen> {
  AppointmentStatus? _selectedFilter;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _openNewBooking(BuildContext context, {String? serviceId}) {
    final draft = ReservationDraft.initial(preselectedServiceId: serviceId);
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(BranchSelectionScreen.routeName, extra: draft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BranchSelectionScreen(initialDraft: draft),
      ),
    );
  }

  Future<void> _openTicket(
    BuildContext context,
    AppointmentHistoryModel appointment,
  ) async {
    final booking = await context
        .read<AppointmentsCubit>()
        .fetchBookingDetails(appointment.referenceCode);
    final draft = ReservationDraft(
      selectedRegionId: booking?.branch?.regionId ?? '',
      branch:
          booking?.branch ??
          BranchModel.placeholder().copyWith(
            id: appointment.branchId,
            nameAr: appointment.branchName,
            nameEn: appointment.branchName,
            addressAr: appointment.branchAddress,
          ),
      service:
          booking?.service ??
          BookingServiceModel(
            id: appointment.serviceId,
            nameAr: appointment.serviceTitle,
            nameEn: appointment.serviceTitle,
            descriptionAr: '',
            averageMinutes: 0,
            isVip: appointment.isVip,
          ),
      date: AppointmentDateModel(
        id: appointment.date,
        dayNameAr: '',
        dayNameEn: '',
        dayNumber: '',
        monthYearLabel: '',
      ),
      timeSlot: TimeSlotModel(
        id: appointment.timeLabel,
        time: appointment.timeLabel,
        period: TimePeriod.morning,
      ),
      customerName: appointment.fullName,
      phoneNumber: appointment.phone,
      referenceNumber: appointment.referenceCode,
      digitalCode: appointment.referenceCode,
    );
    if (!context.mounted) return;
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(BookingSuccessScreen.routeName, extra: draft);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => BookingSuccessScreen(draft: draft)),
    );
  }

  List<AppointmentHistoryModel> _filterAppointments(
    List<AppointmentHistoryModel> appointments,
  ) {
    if (_selectedFilter == null) return appointments;
    return appointments
        .where((item) => item.status == _selectedFilter)
        .toList(growable: false);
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
      create: (_) => locator<AppointmentsCubit>()..loadAppointments(),
      child: BlocListener<AppointmentsCubit, AppointmentsState>(
        listener: (context, state) {
          if (state is AppointmentsSuccess &&
              state.phone.isNotEmpty &&
              _phoneController.text.trim().isEmpty) {
            _phoneController.text = state.phone;
          }
        },
        child: Scaffold(
          backgroundColor: isDark
              ? AppColors.darkScaffold
              : AppColors.lightScaffold,
          appBar: const BookingAppBar(
            titleKey: 'appt_app_bar_title',
            subtitleKey: 'appt_app_bar_subtitle',
          ),
          body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
            builder: (context, state) {
              if (state is AppointmentsLoading ||
                  state is AppointmentsInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is AppointmentsFailure) {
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
                              .read<AppointmentsCubit>()
                              .loadAppointments(),
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (state is! AppointmentsSuccess) {
                return const SizedBox.shrink();
              }
              final appointments = _filterAppointments(state.appointments);
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ReservationHeaderTitle(
                    titleKey: 'appt_header_title',
                    subtitleKey: 'appt_header_subtitle',
                  ),
                  SizedBox(height: 14.h),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: translate('appt_enter_phone_hint'),
                      filled: true,
                      fillColor: isDark
                          ? AppColors.darkInputFill
                          : AppColors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomButton(
                    text: 'appt_load_by_phone',
                    height: 44.h,
                    borderRadius: 12.r,
                    backgroundColor: AppColors.navy,
                    textColor: AppColors.white,
                    onPressed: () => context
                        .read<AppointmentsCubit>()
                        .loadAppointments(
                          phoneOverride: _phoneController.text.trim(),
                        ),
                  ),
                  SizedBox(height: 14.h),
                  AppointmentsFilterChips(
                    selectedFilter: _selectedFilter,
                    onSelected: (status) =>
                        setState(() => _selectedFilter = status),
                  ),
                  SizedBox(height: 16.h),
                  if (appointments.isEmpty)
                    CustomSectionCard(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 28.h,
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.event_note_outlined,
                            size: 36.sp,
                            color: secondaryText,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            translate('appt_empty_title'),
                            textAlign: TextAlign.center,
                            style: AppStyles.textstyle14Bold.copyWith(
                              fontSize: 14.sp,
                              color: primaryText,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            translate('appt_empty_subtitle'),
                            textAlign: TextAlign.center,
                            style: AppStyles.textstyle12.copyWith(
                              fontSize: 12.sp,
                              color: secondaryText,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          CustomButton(
                            text: 'appt_book_new',
                            height: 46.h,
                            borderRadius: 12.r,
                            backgroundColor: AppColors.navy,
                            textColor: AppColors.white,
                            onPressed: () => _openNewBooking(context),
                          ),
                        ],
                      ),
                    )
                  else
                    for (int i = 0; i < appointments.length; i++) ...[
                      AppointmentHistoryCard(
                        appointment: appointments[i],
                        onPrimaryAction: () {
                          if (appointments[i].status ==
                              AppointmentStatus.upcoming) {
                            _openTicket(context, appointments[i]);
                          } else {
                            _openNewBooking(
                              context,
                              serviceId: appointments[i].serviceId,
                            );
                          }
                        },
                      ),
                      if (i != appointments.length - 1) SizedBox(height: 12.h),
                    ],
                  SizedBox(height: 16.h),
                ],
              ),
            );
            },
          ),
        ),
      ),
    );
  }
}

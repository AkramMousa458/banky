import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_navigator.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/service_locator.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/app_async_body.dart';
import 'package:banky/core/widgets/booking_app_bar.dart';
import 'package:banky/core/widgets/custom_button.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:banky/features/appointments/presentation/manager/appointments_cubit.dart';
import 'package:banky/features/appointments/presentation/widgets/appointment_history_card.dart';
import 'package:banky/features/appointments/presentation/widgets/appointments_filter_chips.dart';
import 'package:banky/features/reservation/data/models/appointment_draft_mapper.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// My Appointments tab screen for upcoming, completed, and cancelled bookings.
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
    pushNamedOrPage(
      context: context,
      routeName: BranchSelectionScreen.routeName,
      extra: draft,
      page: BranchSelectionScreen(initialDraft: draft),
    );
  }

  Future<void> _openTicket(
    BuildContext context,
    AppointmentHistoryModel appointment,
  ) async {
    final booking = await context
        .read<AppointmentsCubit>()
        .fetchBookingDetails(appointment.referenceCode);
    final draft = AppointmentDraftMapper.fromHistory(
      appointment: appointment,
      booking: booking,
    );
    if (!context.mounted) return;
    pushNamedOrPage(
      context: context,
      routeName: BookingSuccessScreen.routeName,
      extra: draft,
      page: BookingSuccessScreen(draft: draft),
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
              return AppAsyncBody(
                isLoading:
                    state is AppointmentsLoading || state is AppointmentsInitial,
                failureMessage: state is AppointmentsFailure
                    ? state.message
                    : null,
                onRetry: () =>
                    context.read<AppointmentsCubit>().loadAppointments(),
                child: state is AppointmentsSuccess
                    ? _AppointmentsBody(
                        appointments: _filterAppointments(state.appointments),
                        phoneController: _phoneController,
                        selectedFilter: _selectedFilter,
                        primaryText: primaryText,
                        secondaryText: secondaryText,
                        isDark: isDark,
                        onFilterSelected: (status) =>
                            setState(() => _selectedFilter = status),
                        onOpenTicket: (item) => _openTicket(context, item),
                        onOpenNewBooking: (serviceId) =>
                            _openNewBooking(context, serviceId: serviceId),
                      )
                    : const SizedBox.shrink(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AppointmentsBody extends StatelessWidget {
  final List<AppointmentHistoryModel> appointments;
  final TextEditingController phoneController;
  final AppointmentStatus? selectedFilter;
  final Color primaryText;
  final Color secondaryText;
  final bool isDark;
  final ValueChanged<AppointmentStatus?> onFilterSelected;
  final ValueChanged<AppointmentHistoryModel> onOpenTicket;
  final ValueChanged<String?> onOpenNewBooking;

  const _AppointmentsBody({
    required this.appointments,
    required this.phoneController,
    required this.selectedFilter,
    required this.primaryText,
    required this.secondaryText,
    required this.isDark,
    required this.onFilterSelected,
    required this.onOpenTicket,
    required this.onOpenNewBooking,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: translate('appt_enter_phone_hint'),
              filled: true,
              fillColor: isDark ? AppColors.darkInputFill : AppColors.white,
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
            onPressed: () => context.read<AppointmentsCubit>().loadAppointments(
              phoneOverride: phoneController.text.trim(),
            ),
          ),
          SizedBox(height: 14.h),
          AppointmentsFilterChips(
            selectedFilter: selectedFilter,
            onSelected: onFilterSelected,
          ),
          SizedBox(height: 16.h),
          if (appointments.isEmpty)
            CustomSectionCard(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 28.h),
              child: Column(
                children: [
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
                    onPressed: () => onOpenNewBooking(null),
                  ),
                ],
              ),
            )
          else
            for (int i = 0; i < appointments.length; i++) ...[
              AppointmentHistoryCard(
                appointment: appointments[i],
                onPrimaryAction: () {
                  if (appointments[i].status == AppointmentStatus.upcoming) {
                    onOpenTicket(appointments[i]);
                  } else {
                    onOpenNewBooking(appointments[i].serviceId);
                  }
                },
              ),
              if (i != appointments.length - 1) SizedBox(height: 12.h),
            ],
        ],
      ),
    );
  }
}

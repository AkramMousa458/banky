import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:banky/core/widgets/custom_status_badge.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:banky/features/appointments/presentation/manager/appointments_cubit.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:banky/features/reservation/data/models/booking_service_model.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Displays the user's current booking state from the bookings API.
class HomeBookingStatusSection extends StatelessWidget {
  const HomeBookingStatusSection({super.key});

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

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return CustomSectionCard(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 18.sp,
                color: AppColors.skyBlue,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  translate('home_current_booking_status'),
                  style: AppStyles.textstyle14Bold.copyWith(
                    fontSize: 14.sp,
                    color: primaryText,
                  ),
                ),
              ),
              InkWell(
                onTap: () => BaseScreen.changeTab(context, 1),
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Text(
                    translate('home_view_history'),
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.skyBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          BlocBuilder<AppointmentsCubit, AppointmentsState>(
            builder: (context, state) {
              if (state is AppointmentsLoading ||
                  state is AppointmentsInitial) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 18.h),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              }
              if (state is AppointmentsFailure) {
                return _StatusCard(
                  isDark: isDark,
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  icon: Icons.error_outline_rounded,
                  title: state.message.isEmpty
                      ? translate('res_load_failed')
                      : state.message,
                  subtitle: translate('home_no_upcoming_subtitle'),
                  badgeKey: 'retry',
                  onTap: () => context.read<AppointmentsCubit>().loadAppointments(
                    upcoming: true,
                  ),
                );
              }
              if (state is! AppointmentsSuccess) {
                return const SizedBox.shrink();
              }
              final upcoming = state.appointments
                  .where(
                    (item) => item.status == AppointmentStatus.upcoming,
                  )
                  .toList(growable: false);
              if (upcoming.isEmpty) {
                return _StatusCard(
                  isDark: isDark,
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  icon: Icons.event_busy_outlined,
                  title: translate('home_no_upcoming_appointments'),
                  subtitle: translate('home_no_upcoming_subtitle'),
                  badgeKey: 'home_available_now',
                );
              }
              final appointment = upcoming.first;
              return _StatusCard(
                isDark: isDark,
                primaryText: primaryText,
                secondaryText: secondaryText,
                icon: Icons.event_available_rounded,
                title: appointment.branchName.isEmpty
                    ? appointment.referenceCode
                    : appointment.branchName,
                subtitle:
                    '${appointment.serviceTitle} • ${appointment.dateLabel} - ${appointment.timeLabel}',
                badgeKey: 'appt_status_upcoming',
                badgeUsesPrimaryStyle: false,
                onTap: () => _openTicket(context, appointment),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final bool isDark;
  final Color primaryText;
  final Color secondaryText;
  final IconData icon;
  final String title;
  final String subtitle;
  final String badgeKey;
  final bool badgeUsesPrimaryStyle;
  final VoidCallback? onTap;

  const _StatusCard({
    required this.isDark,
    required this.primaryText,
    required this.secondaryText,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badgeKey,
    this.badgeUsesPrimaryStyle = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkInputFill : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          CustomIconContainer(
            size: 42.w,
            borderRadius: 12.r,
            backgroundColor: isDark ? AppColors.darkCard : AppColors.white,
            icon: icon,
            iconColor: primaryText,
            iconSize: 20.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w400,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          CustomStatusBadge(
            text: badgeKey,
            backgroundColor: badgeUsesPrimaryStyle
                ? (isDark ? AppColors.darkCard : AppColors.white)
                : AppColors.skyBlueSoft,
            borderColor: badgeUsesPrimaryStyle
                ? (isDark ? AppColors.darkInputFill : AppColors.lightBorder)
                : null,
            textColor: badgeUsesPrimaryStyle ? primaryText : AppColors.skyBlue,
            borderRadius: 10.r,
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          ),
        ],
      ),
    );

    if (onTap == null) return card;

    return Material(
      color: AppColors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: card,
      ),
    );
  }
}

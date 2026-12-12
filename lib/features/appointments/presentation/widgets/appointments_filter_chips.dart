import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/appointments/data/models/appointment_history_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Horizontal filter chips for All, Upcoming, Completed, and Cancelled appointments.
class AppointmentsFilterChips extends StatelessWidget {
  final AppointmentStatus? selectedFilter;
  final ValueChanged<AppointmentStatus?> onSelected;

  const AppointmentsFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    final filters = <({AppointmentStatus? status, String labelKey})>[
      (status: null, labelKey: 'appt_filter_all'),
      (status: AppointmentStatus.upcoming, labelKey: 'appt_filter_upcoming'),
      (status: AppointmentStatus.completed, labelKey: 'appt_filter_completed'),
      (status: AppointmentStatus.cancelled, labelKey: 'appt_filter_cancelled'),
    ];

    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final item = filters[index];
          final isSelected = item.status == selectedFilter;

          return Material(
            color: isSelected
                ? AppColors.navy
                : (isDark ? AppColors.darkCard : AppColors.white),
            borderRadius: BorderRadius.circular(24.r),
            child: InkWell(
              onTap: () => onSelected(item.status),
              borderRadius: BorderRadius.circular(24.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.navy
                        : (isDark
                              ? AppColors.darkInputFill
                              : AppColors.lightBorder),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  translate(item.labelKey),
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 12.sp,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.white
                        : (isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

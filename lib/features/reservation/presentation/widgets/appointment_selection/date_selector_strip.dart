import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Horizontal strip of selectable appointment dates with month label header.
class DateSelectorStrip extends StatelessWidget {
  final List<AppointmentDateModel> dates;
  final AppointmentDateModel selectedDate;
  final ValueChanged<AppointmentDateModel> onSelected;

  const DateSelectorStrip({
    super.key,
    required this.dates,
    required this.selectedDate,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 17.sp,
              color: isDark ? AppColors.skyBlueBright : AppColors.navy,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                translate('res_available_dates'),
                style: AppStyles.textstyle16.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
            ),
            Text(
              translate(selectedDate.monthYearKey),
              style: AppStyles.textstyle12.copyWith(
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w500,
                color: secondaryText,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 92.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            separatorBuilder: (_, _) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final date = dates[index];
              final isSelected = date.id == selectedDate.id;

              return Material(
                color: isSelected
                    ? AppColors.navy
                    : (isDark ? AppColors.darkCard : AppColors.white),
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: date.isAvailable ? () => onSelected(date) : null,
                  borderRadius: BorderRadius.circular(16.r),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 78.w,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.navy
                            : (isDark
                                  ? AppColors.darkInputFill
                                  : AppColors.lightBorder),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translate(date.dayNameKey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.textstyle10.copyWith(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? AppColors.white.withValues(alpha: 0.78)
                                : secondaryText,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          date.dayNumber,
                          style: AppStyles.textstyle20Bold.copyWith(
                            fontSize: 19.sp,
                            color: isSelected ? AppColors.white : primaryText,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          translate(
                            isSelected
                                ? 'res_selected_status'
                                : 'res_available_status',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.textstyle10.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? AppColors.skyBlueBright
                                : AppColors.skyBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/reservation/data/models/appointment_slot_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Morning and afternoon time slot picker organized in responsive 3-column grids.
class TimeSlotGridSection extends StatelessWidget {
  final List<TimeSlotModel> morningSlots;
  final List<TimeSlotModel> afternoonSlots;
  final TimeSlotModel? selectedSlot;
  final ValueChanged<TimeSlotModel> onSelected;

  const TimeSlotGridSection({
    super.key,
    required this.morningSlots,
    required this.afternoonSlots,
    required this.selectedSlot,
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
              Icons.access_time_rounded,
              size: 18.sp,
              color: isDark ? AppColors.skyBlueBright : AppColors.navy,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                translate('res_available_slots'),
                style: AppStyles.textstyle16.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
            ),
            Text(
              translate('res_cairo_time'),
              style: AppStyles.textstyle12.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
                color: secondaryText,
              ),
            ),
          ],
        ),
        SizedBox(height: 14.h),
        _PeriodSlotGroup(
          icon: Icons.wb_sunny_outlined,
          iconColor: AppColors.warning500,
          labelKey: 'res_morning_period',
          slots: morningSlots,
          selectedSlot: selectedSlot,
          onSelected: onSelected,
        ),
        SizedBox(height: 18.h),
        _PeriodSlotGroup(
          icon: Icons.wb_twilight_rounded,
          iconColor: AppColors.skyBlue,
          labelKey: 'res_afternoon_period',
          slots: afternoonSlots,
          selectedSlot: selectedSlot,
          onSelected: onSelected,
        ),
      ],
    );
  }
}

class _PeriodSlotGroup extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String labelKey;
  final List<TimeSlotModel> slots;
  final TimeSlotModel? selectedSlot;
  final ValueChanged<TimeSlotModel> onSelected;

  const _PeriodSlotGroup({
    required this.icon,
    required this.iconColor,
    required this.labelKey,
    required this.slots,
    required this.selectedSlot,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16.sp, color: iconColor),
            SizedBox(width: 6.w),
            Expanded(
              child: Text(
                translate(labelKey),
                style: AppStyles.textstyle12.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: secondaryText,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = 10.w;
            final itemWidth = (constraints.maxWidth - spacing * 2) / 3;

            return Wrap(
              spacing: spacing,
              runSpacing: 10.h,
              children: slots.map((slot) {
                final isSelected = selectedSlot?.id == slot.id;
                return SizedBox(
                  width: itemWidth,
                  child: _TimeSlotPill(
                    slot: slot,
                    isSelected: isSelected,
                    onTap: slot.isAvailable ? () => onSelected(slot) : null,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _TimeSlotPill extends StatelessWidget {
  final TimeSlotModel slot;
  final bool isSelected;
  final VoidCallback? onTap;

  const _TimeSlotPill({
    required this.slot,
    required this.isSelected,
    this.onTap,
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

    final Color bgColor;
    final Color borderColor;
    if (!slot.isAvailable) {
      bgColor = isDark ? AppColors.darkInputFill : AppColors.buttonMuted;
      borderColor = isDark ? AppColors.darkInputFill : AppColors.lightBorder;
    } else if (isSelected) {
      bgColor = AppColors.navy;
      borderColor = AppColors.navy;
    } else {
      bgColor = isDark ? AppColors.darkCard : AppColors.white;
      borderColor = isDark ? AppColors.darkInputFill : AppColors.lightBorder;
    }

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: borderColor),
          ),
          alignment: Alignment.center,
          child: slot.isAvailable
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        translate(slot.timeKey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 12.sp,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w600,
                          color: isSelected ? AppColors.white : primaryText,
                        ),
                      ),
                    ),
                    if (isSelected) ...[
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.check_circle_outline_rounded,
                        size: 14.sp,
                        color: AppColors.skyBlueBright,
                      ),
                    ],
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      translate(slot.timeKey),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.lineThrough,
                        color: secondaryText,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      translate('res_unavailable'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textstyle10.copyWith(
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.error500,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

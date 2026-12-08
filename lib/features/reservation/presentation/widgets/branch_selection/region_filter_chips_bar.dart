import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/features/reservation/data/models/branch_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Horizontal scrollable region filter chips for Step 1 branch selection.
class RegionFilterChipsBar extends StatelessWidget {
  final List<RegionFilterModel> regions;
  final String selectedRegionId;
  final ValueChanged<String> onSelected;

  const RegionFilterChipsBar({
    super.key,
    required this.regions,
    required this.selectedRegionId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: regions.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final region = regions[index];
          final isSelected = region.id == selectedRegionId;

          return Material(
            color: isSelected
                ? AppColors.navy
                : (isDark ? AppColors.darkCard : AppColors.white),
            borderRadius: BorderRadius.circular(24.r),
            child: InkWell(
              onTap: () => onSelected(region.id),
              borderRadius: BorderRadius.circular(24.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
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
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected) ...[
                      Icon(
                        Icons.location_on_outlined,
                        size: 15.sp,
                        color: AppColors.white,
                      ),
                      SizedBox(width: 5.w),
                    ],
                    Text(
                      translate(region.labelKey),
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 12.sp,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? AppColors.white
                            : (isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.lightTextPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

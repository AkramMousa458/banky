import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Sticky bottom action container for reservation steps with safe area padding.
class ReservationFooterContainer extends StatelessWidget {
  final Widget child;

  const ReservationFooterContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkInputFill : AppColors.lightBorder,
          ),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: 0.04),
                  blurRadius: 12.r,
                  offset: Offset(0, -4.h),
                ),
              ],
      ),
      child: SafeArea(top: false, child: child),
    );
  }
}

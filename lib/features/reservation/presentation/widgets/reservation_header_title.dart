import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Section headline and supporting subtitle used at the top of reservation steps.
class ReservationHeaderTitle extends StatelessWidget {
  final String titleKey;
  final String subtitleKey;

  const ReservationHeaderTitle({
    super.key,
    required this.titleKey,
    required this.subtitleKey,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translate(titleKey),
          style: AppStyles.textstyle20Bold.copyWith(
            fontSize: 20.sp,
            height: 1.3,
            color: primaryText,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          translate(subtitleKey),
          style: AppStyles.textstyle12.copyWith(
            fontSize: 12.5.sp,
            fontWeight: FontWeight.w400,
            height: 1.55,
            color: secondaryText,
          ),
        ),
      ],
    );
  }
}

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Toggle card allowing the user to opt in or out of receiving SMS ticket details.
class ReviewSmsToggleTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ReviewSmsToggleTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return CustomSectionCard(
      onTap: () => onChanged(!value),
      borderRadius: 16.r,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      boxShadow: const [],
      child: Row(
        children: [
          Icon(
            Icons.notifications_active_outlined,
            size: 19.sp,
            color: AppColors.skyBlue,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              translate('res_send_sms_toggle'),
              style: AppStyles.textstyle12.copyWith(
                fontSize: 12.5.sp,
                fontWeight: FontWeight.w600,
                color: primaryText,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeTrackColor: AppColors.skyBlue,
            activeThumbColor: AppColors.white,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

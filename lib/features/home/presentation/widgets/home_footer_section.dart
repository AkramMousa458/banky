import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Bottom support and trust footer displaying the call center hotline and security badge.
class HomeFooterSection extends StatelessWidget {
  const HomeFooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.phone_outlined,
                  size: 16.sp,
                  color: secondaryText,
                ),
                SizedBox(width: 6.w),
                Flexible(
                  child: Text(
                    translate('home_call_center'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w500,
                      color: primaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 16.sp,
                  color: AppColors.skyBlue,
                ),
                SizedBox(width: 6.w),
                Flexible(
                  child: Text(
                    translate('home_official_secure'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.skyBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_section_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable informational/instruction banner with optional title, leading icon, and muted styling.
class CustomInfoBanner extends StatelessWidget {
  final String messageKey;
  final bool translateMessage;
  final String? titleKey;
  final IconData icon;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final bool wrapIconInCircle;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const CustomInfoBanner({
    super.key,
    required this.messageKey,
    this.translateMessage = true,
    this.titleKey,
    this.icon = Icons.info_outline_rounded,
    this.backgroundColor,
    this.borderColor,
    this.iconColor,
    this.iconBackgroundColor,
    this.wrapIconInCircle = false,
    this.padding,
    this.borderRadius,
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
    final effectiveIconColor =
        iconColor ?? (isDark ? AppColors.skyBlueBright : AppColors.navy);

    final iconWidget = wrapIconInCircle
        ? Container(
            width: 30.w,
            height: 30.w,
            decoration: BoxDecoration(
              color:
                  iconBackgroundColor ??
                  (isDark ? AppColors.darkInputFill : AppColors.skyBlueSoft),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 17.sp, color: effectiveIconColor),
          )
        : Padding(
            padding: EdgeInsets.only(top: 1.h),
            child: Icon(icon, size: 18.sp, color: effectiveIconColor),
          );

    return CustomSectionCard(
      borderRadius: borderRadius ?? 14.r,
      padding: padding ?? EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      backgroundColor:
          backgroundColor ??
          (isDark ? AppColors.darkCard : AppColors.surfaceMuted),
      borderColor:
          borderColor ??
          (isDark ? AppColors.darkInputFill : AppColors.lightBorder),
      boxShadow: const [],
      child: Row(
        crossAxisAlignment: titleKey != null
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          iconWidget,
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (titleKey != null) ...[
                  Text(
                    translate(titleKey!),
                    style: AppStyles.textstyle14Bold.copyWith(
                      fontSize: 13.sp,
                      color: primaryText,
                    ),
                  ),
                  SizedBox(height: 3.h),
                ],
                Text(
                  translateMessage ? translate(messageKey) : messageKey,
                  style: AppStyles.textstyle12.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: titleKey != null ? secondaryText : secondaryText,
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

import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable pill badge for status labels, tags, distances, and VIP chips.
class CustomStatusBadge extends StatelessWidget {
  final String text;
  final bool translateText;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final Color? dotColor;
  final IconData? leadingIcon;
  final Color? iconColor;
  final EdgeInsetsGeometry? padding;

  final double? borderRadius;
  final TextStyle? textStyle;

  const CustomStatusBadge({
    super.key,
    required this.text,
    this.translateText = true,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.dotColor,
    this.leadingIcon,
    this.iconColor,
    this.padding,
    this.borderRadius,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveBg =
        backgroundColor ??
        (isDark ? AppColors.darkInputFill : AppColors.surfaceMuted);
    final effectiveTextColor =
        textColor ??
        (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary);

    return Container(
      padding:
          padding ?? EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: BorderRadius.circular(borderRadius ?? 20.r),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 6.w,
              height: 6.w,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 6.w),
          ] else if (leadingIcon != null) ...[
            Icon(
              leadingIcon,
              size: 14.sp,
              color: iconColor ?? effectiveTextColor,
            ),
            SizedBox(width: 6.w),
          ],
          Flexible(
            child: Text(
              translateText ? translate(text) : text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  textStyle ??
                  AppStyles.textstyle12.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: effectiveTextColor,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

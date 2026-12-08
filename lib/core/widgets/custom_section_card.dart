import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable rounded surface card with optional gradient, border, shadow, and tap callback.
class CustomSectionCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color? borderColor;
  final double borderWidth;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;

  const CustomSectionCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.gradient,
    this.borderColor,
    this.borderWidth = 1,
    this.boxShadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveRadius = borderRadius ?? 20.r;
    final effectiveBg =
        backgroundColor ?? (isDark ? AppColors.darkCard : AppColors.white);
    final effectiveBorder =
        borderColor ??
        (isDark ? AppColors.darkInputFill : AppColors.lightBorder);

    final decoration = BoxDecoration(
      color: gradient == null ? effectiveBg : null,
      gradient: gradient,
      borderRadius: BorderRadius.circular(effectiveRadius),
      border: Border.all(color: effectiveBorder, width: borderWidth),
      boxShadow:
          boxShadow ??
          (isDark
              ? null
              : [
                  BoxShadow(
                    color: AppColors.navy.withValues(alpha: 0.04),
                    blurRadius: 16.r,
                    offset: Offset(0, 4.h),
                  ),
                ]),
    );

    final content = Padding(
      padding: padding ?? EdgeInsets.all(16.w),
      child: child,
    );

    if (onTap == null) {
      return Container(decoration: decoration, child: content);
    }

    return Container(
      decoration: decoration,
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(effectiveRadius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(effectiveRadius),
          child: content,
        ),
      ),
    );
  }
}

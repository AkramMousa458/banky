import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable rounded square or circular icon container with optional corner indicator dot.
class CustomIconContainer extends StatelessWidget {
  final IconData? icon;
  final Widget? child;
  final double? size;
  final double? iconSize;
  final double? borderRadius;
  final bool isCircle;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final Color? badgeDotColor;
  final VoidCallback? onTap;

  const CustomIconContainer({
    super.key,
    this.icon,
    this.child,
    this.size,
    this.iconSize,
    this.borderRadius,
    this.isCircle = false,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.badgeDotColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveSize = size ?? 42.w;
    final effectiveBg =
        backgroundColor ??
        (isDark ? AppColors.darkInputFill : AppColors.surfaceMuted);
    final effectiveIconColor =
        iconColor ??
        (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary);

    final container = Container(
      width: effectiveSize,
      height: effectiveSize,
      decoration: BoxDecoration(
        color: effectiveBg,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle
            ? null
            : BorderRadius.circular(borderRadius ?? 12.r),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      alignment: Alignment.center,
      child:
          child ??
          Icon(icon, size: iconSize ?? 20.sp, color: effectiveIconColor),
    );

    final interactive = onTap == null
        ? container
        : Material(
            color: AppColors.transparent,
            shape: isCircle ? const CircleBorder() : null,
            borderRadius: isCircle
                ? null
                : BorderRadius.circular(borderRadius ?? 12.r),
            child: InkWell(
              onTap: onTap,
              customBorder: isCircle ? const CircleBorder() : null,
              borderRadius: isCircle
                  ? null
                  : BorderRadius.circular(borderRadius ?? 12.r),
              child: container,
            ),
          );

    if (badgeDotColor == null) return interactive;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        interactive,
        PositionedDirectional(
          bottom: -3.h,
          end: -3.w,
          child: Container(
            width: 14.w,
            height: 14.w,
            decoration: BoxDecoration(
              color: badgeDotColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark ? AppColors.darkCard : AppColors.white,
                width: 2.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

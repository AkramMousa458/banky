import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/assets.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Top header bar for the Home Screen displaying brand logo, title, and utility actions.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(68.h);

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkInputFill : AppColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            children: [
              Image.asset(
                Assets.logo,
                height: 36.h,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => CustomIconContainer(
                  size: 36.w,
                  borderRadius: 10.r,
                  backgroundColor: AppColors.navy,
                  icon: Icons.account_balance_rounded,
                  iconColor: AppColors.white,
                  iconSize: 18.sp,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      translate('home_app_bar_title'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: primaryText,
                      ),
                    ),
                    Text(
                      translate('home_app_bar_subtitle'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textstyle10.copyWith(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Material(
                color: isDark ? AppColors.darkInputFill : AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(10.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 11.w,
                      vertical: 8.h,
                    ),
                    child: Text(
                      isArabic ? 'EN' : 'AR',
                      style: AppStyles.textstyle12.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: primaryText,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              CustomIconContainer(
                isCircle: true,
                size: 34.w,
                backgroundColor: AppColors.transparent,
                borderColor: isDark
                    ? AppColors.darkInputFill
                    : AppColors.lightBorder,
                icon: Icons.help_outline_rounded,
                iconColor: primaryText,
                iconSize: 18.sp,
                onTap: () {},
              ),
              SizedBox(width: 8.w),
              CustomIconContainer(
                isCircle: true,
                size: 34.w,
                backgroundColor: AppColors.navy,
                icon: Icons.person_outline_rounded,
                iconColor: AppColors.white,
                iconSize: 18.sp,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

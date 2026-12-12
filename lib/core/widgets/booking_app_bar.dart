import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/app_styles.dart';
import 'package:banky/core/utils/assets.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:banky/core/widgets/booking_help_dialog.dart';
import 'package:banky/core/widgets/custom_icon_container.dart';
import 'package:banky/core/widgets/language_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Shared top app bar for booking screens with optional back navigation, logo, title, and utility actions.
class BookingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String titleKey;
  final String subtitleKey;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final bool isHome;

  const BookingAppBar({
    super.key,
    this.titleKey = 'home_app_bar_title',
    this.subtitleKey = 'home_app_bar_subtitle',
    this.isHome = true,
    this.showBackButton = false,
    this.onBackPressed,
  });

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
              if (showBackButton) ...[
                CustomIconContainer(
                  size: 34.w,
                  isCircle: true,
                  backgroundColor: AppColors.transparent,
                  icon: Icons.arrow_back_rounded,
                  iconColor: primaryText,
                  iconSize: 20.sp,
                  onTap:
                      onBackPressed ?? () => Navigator.of(context).maybePop(),
                ),
                SizedBox(width: 6.w),
              ],
              if (!isHome) ...[
                Expanded(
                  child: Text(
                    translate(titleKey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.textstyle12.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
              ],
              if (isHome) ...[
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 42.w,
                    maxHeight: 36.h,
                  ),
                  child: Image.asset(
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
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translate(titleKey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.textstyle12.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: primaryText,
                        ),
                      ),
                      Text(
                        translate(subtitleKey),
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
                  color: isDark
                      ? AppColors.darkInputFill
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(10.r),
                  child: InkWell(
                    onTap: () => LanguageToggleButton.toggle(context),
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
                  onTap: () => BookingHelpDialog.show(context),
                ),
                SizedBox(width: 8.w),
                // CustomIconContainer(
                //   isCircle: true,
                //   size: 34.w,
                //   backgroundColor: AppColors.navy,
                //   icon: Icons.person_outline_rounded,
                //   iconColor: AppColors.white,
                //   iconSize: 18.sp,
                //   onTap: () {},
                // ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
